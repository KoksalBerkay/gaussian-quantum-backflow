import Init
import Init.Omega

theorem sinc_bound_numerator : (960000 : Int) - 11^4 = 945359 := by decide
theorem gaussian_bound_numerator : (400 : Int) - 11^2 = 279 := by decide
theorem product_bound : (2:Int)*400*960000 < 3*279*945359 := by decide
theorem negative_rayleigh_numerator : (9:Int)+21-40 = -10 := by decide
theorem negative_rayleigh_ratio : (10:Int)*400*9 = 10*3600 := by decide
theorem improved_lower_coefficient : (73:Int)*7 = 511 ∧ (5000:Int)*22 = 110000 := by decide
theorem trace_factor : (4:Int)*16 = 64 := by decide

#print axioms sinc_bound_numerator
#print axioms gaussian_bound_numerator
#print axioms product_bound
#print axioms negative_rayleigh_numerator
#print axioms negative_rayleigh_ratio
#print axioms improved_lower_coefficient
#print axioms trace_factor

-- The order-27 Taylor numerator, with the absolute order-28 remainder.
def heights : List Int := [84, 47, 16, -6, -19, -24, -22, -16, -9, -1, 5, 9, 9, 8, 5, 2, -1, -3, -4, -4, -3, -1, 0, 1, 2, 2, 1, 1, 0, -1]
def jumps (v : List Int) := (0 :: v).zipWith (· - ·) (v ++ [0])
def rowMoment (v : List Int) (h : Nat) : Int :=
  ((jumps v).zip ((jumps v).drop h)).zipIdx.foldl
    (fun a z => a - 2 * z.1.1 * z.1.2 * (2 * (z.2 : Int) + h)) 0

def coeffs (v : List Int) := (List.range 30).map fun i => (rowMoment v (i+1), i+1)
def numerator (c : List (Int × Nat)) (k : Nat) : Int :=
  c.foldl (fun a z => a + z.1 * (z.2 : Int)^(2*k+2)) 0
def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fac n
def denom (k : Nat) := (2*k+1)*(2*k+2)*10^(2*k+3)*fac k
def scale : Nat := fac 58 * 10^59
def total (c b : List (Int × Nat)) : Int :=
  (List.range 29).foldl (fun a k =>
    a + (-1 : Int)^k * numerator (if k == 28 then b else c) k *
        ((scale / denom k : Nat) : Int)) 0

theorem norm_certificate : heights.foldl (fun a x => a + x*x) 0 = 11660 := by decide
theorem common_denominator : (List.range 29).all (fun k =>
    0 < denom k && scale % denom k == 0) = true := by decide

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000
def signedRows : List (Int × Nat) := [(-21042, 1), (-7444, 2), (4916, 3), (14556, 4), (19476, 5), (17920, 6), (13230, 7), (7392, 8), (-2788, 9), (-9048, 10), (-14112, 11), (-10892, 12), (-10864, 13), (-4532, 14), (-544, 15), (4996, 16), (7358, 17), (8588, 18), (7626, 19), (4016, 20), (-2612, 21), (-1052, 22), (-3924, 23), (-7084, 24), (-3870, 25), (1984, 26), (-2616, 27), (4468, 28), (7166, 29), (-5040, 30)]
theorem signed_rows : coeffs heights = signedRows := by decide +kernel
def unsignedRows : List (Int × Nat) := [(-6814, 1), (15124, 2), (17760, 3), (-2828, 4), (-8744, 5), (-13592, 6), (-7226, 7), (7048, 8), (20892, 9), (328, 10), (-6956, 11), (-6700, 12), (-8244, 13), (1580, 14), (9928, 15), (8540, 16), (-3042, 17), (-5324, 18), (-6870, 19), (-1296, 20), (7228, 21), (7628, 22), (-2568, 23), (-5420, 24), (-3126, 25), (4032, 26), (-884, 27), (4940, 28), (-7166, 29), (5040, 30)]
theorem unsigned_rows : coeffs (heights.map (fun x => (x.natAbs : Int))) = unsignedRows := by decide +kernel

theorem certificate : 5000 * total signedRows unsignedRows < -73 * 1166 * (scale : Int) := by
  decide +kernel

#print axioms norm_certificate
#print axioms common_denominator
#print axioms signed_rows
#print axioms unsigned_rows
#print axioms certificate
