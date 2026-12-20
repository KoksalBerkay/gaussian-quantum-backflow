# Quantum backflow with finite detector resolution

[Köksal Berkay Denktaş](https://orcid.org/0009-0008-9261-1007) · [Paper (PDF)](paper/Denktas%20-%20Quantum%20backflow%20with%20finite%20detector%20resolution.pdf) · [LaTeX](paper/paper.tex)

Can a detector blur away quantum backflow completely? A free particle with only positive momenta can have negative integrated probability current. In the [Gaussian detector model of Yearsley et al.](https://arxiv.org/abs/1202.1783), increasing the width strictly reduces the greatest possible backflow, yet every finite width still admits it.

## Results

Write a for the dimensionless width and λ(a) for the bottom of the flux spectrum. Maximal backflow is −λ(a). For large a,

$$-\lambda(a)\sim C/a^2,\qquad 511/110000 < C \le 1/(16\pi).$$

The coefficient is the magnitude of the lowest spectral value of a Gaussian spatially averaged current studied by [Eveson, Fewster and Verch](https://arxiv.org/abs/math-ph/0312046). Their numerical work suggests C ≈ 0.00482957. The paper proves bounds and a variational characterization. The decimal is illustrative.

At every positive width the essential spectrum is [0,1]. There are infinitely many discrete negative eigenvalues with finite total absolute value. The sum of the lowest m increases strictly for each fixed m. After multiplication by a², the ordered negative eigenvalues converge to those of the limiting current with vanishing total absolute error.

The proof uses two different averages. Adding Gaussian blur averages conjugations by linear phases. Rescaling the sine quotient averages conjugations by quadratic phases. The second comparison controls trial states that change with the detector width.

The paper leaves open monotonicity of each individual higher eigenvalue. It gives no exact sharp-detector constant and assumes the specific Gaussian smoothing.

## Reproduction

Run `./check.sh` from the repository root with Lean 4.36.0 and Python 3.9 or newer. With elan, [lean-toolchain](lean-toolchain) selects the version. Alternatively use `LEAN=/absolute/path/to/lean ./check.sh`. No Mathlib or third-party Python packages are required.

- [Audit.lean](Audit.lean) checks the integer margins for two intervals, the norm of the 30-step test, the grouped corner coefficients, the common denominator and the order-27 Taylor inequality. The script compares the axiom report to [AXIOMS.txt](AXIOMS.txt).
- [audit.py](audit.py) uses exact fractions, compares two integration formulas for 74 moments, and checks Taylor orders 27, 28, 30, 32 and 35.
- The paper proves the integration identities, Taylor error bound, operator estimates, spectral assertions and limits. Lean checks the finite arithmetic only.

To build the PDF with pdfLaTeX, run the following from the repository root. Output goes to `paper/paper.pdf`. Exact bytes depend on the TeX distribution.

```sh
cd paper
export SOURCE_DATE_EPOCH=1797724800 FORCE_SOURCE_DATE=1
for i in 1 2 3; do
  pdflatex -halt-on-error -interaction=nonstopmode paper.tex || exit 1
done
```

[Citation](CITATION.cff) · [CC BY 4.0](LICENSE)
