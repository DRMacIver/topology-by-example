---
name: 'A polynomial bound on the boundary of an orbit locus'
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.Unicritical.HasMonicGrowth.exists_norm_leadingCoeff_le_frontier
---
## Statement

Let $d\ge2$ be an integer. Let $A,P$ be complex polynomials with $A$
monic of positive degree and $\deg P<d\deg A$, allowing $P=0$.
Write $A_0=A$, $A_{n+1}=A_n^d+P$ and
$$
 L(P,A)=\{t\in\mathbb C:\sup_n|A_n(t)|<\infty\}.
$$
For every complex polynomial $T$ there is $t\in\partial L(P,A)$
with $|T(t)|$ at least the modulus of its leading coefficient.
Use zero as the leading coefficient of the zero polynomial.

## Proof

First take a monic nonconstant $F$ and a monic $T$. There is $w$ of
modulus one with
$$
 \prod_{T(a)=0}|F(a)-w|\ \ge 1.
$$
Indeed the polynomial $\prod_{T(a)=0}(uF(a)-1)$ has modulus one at
$u=0$, so take $u$ on the unit circle where the modulus is at least
one and put $w=1/u$. Count roots with multiplicity throughout.
Factoring $F-w$ and reversing the order of multiplication gives
$$
 \prod_{T(a)=0}|F(a)-w|=\prod_{F(b)=w}|T(b)|.
$$
Thus $|T|$ reaches at least one on $|F|=1$. Scaling handles every
nonzero $T$.

The tests $|A_{n+1}(t)|\le\max(2,|P(t)|)$ define decreasing compact
sets. Indeed $A_{n+1}$ is monic of degree $d^{n+1}\deg A>\deg P$.
Once a modulus $r$ exceeds the threshold, each further step multiplies
the modulus by at least $r-1>1$, by the reverse triangle inequality.
This also identifies the intersection with $L(P,A)$.

Each test set contains $|A_{n+1}|=1$, so the closed constraint on
$|T|$ has a solution in every test set. Compactness gives a common
solution and the maximum modulus principle puts a maximiser on the
frontier. Applying the argument to $T=1$ gives nonemptiness, which
also settles $T=0$. $\blacksquare$
