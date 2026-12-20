"""Exact rational certificates for the Gaussian-backflow paper."""
from fractions import Fraction as F
from math import factorial
if not __debug__:
    raise RuntimeError("Run without Python optimization to keep assertions enabled.")

e_lo = F(279,400)
sinc_lo = 1 - F(11,20)**4 / 6
assert sinc_lo == F(945359,960000)
assert e_lo * sinc_lo > F(2,3)
two_box = (F(1,400) + F(21,400)/9 - F(2,180)) / F(10,9)
assert two_box == -F(1,400)

# On [i/10,(i+1)/10) use the indicated integer height.
f=[84,47,16,-6,-19,-24,-22,-16,-9,-1,5,9,9,8,5,2,-1,-3,-4,-4,-3,-1,0,1,2,2,1,1,0,-1]
def moment(v,k):
    g=[-v[0]]+[v[i-1]-v[i] for i in range(1,len(v))]+[v[-1]]
    q=2*k+2
    return F(-sum(x*y*(i+j)*(i-j)**q for i,x in enumerate(g) for j,y in enumerate(g)),
             (q-1)*q*10**(q+1))

# Independent binomial expansion and single-coordinate integration.
def expanded_moment(v,k):
    from math import comb
    integrals=[sum(F(x*((j+1)**(n+1)-j**(n+1)), (n+1)*10**(n+1))
                   for j,x in enumerate(v)) for n in range(2*k+2)]
    return sum((-1)**i * comb(2*k,i) *
               (integrals[2*k-i+1]*integrals[i]+integrals[2*k-i]*integrals[i+1])
               for i in range(2*k+1))
norm2=F(sum(x*x for x in f),10)
assert norm2==1166
for v in [f,list(map(abs,f))]:
    for k in range(37):
        assert moment(v,k)==expanded_moment(v,k)
for N in [27,28,30,32,35]:
    approx=sum((-1)**k*moment(f,k)/factorial(k) for k in range(N+1))
    remainder=moment(list(map(abs,f)),N+1)/factorial(N+1)
    U=(approx+remainder)/norm2
    assert U < -F(73,5000)
    print(f'Taylor order {N}: exact upper Rayleigh certificate below -73/5000')
assert F(73,5000)*F(7,22)==F(511,110000)
assert F(1,24)>0 and 4*6==24
print('two-box certificate and 74 independent exact moment comparisons passed')
