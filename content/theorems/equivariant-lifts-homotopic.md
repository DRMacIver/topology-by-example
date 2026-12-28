---
name: Maps with lifts equivariant for the same homomorphism
kind: general
concerns:
  properties: [compact, contractible, aspherical, fixed-point-property]
status: lean
lean: TopologyByExample.CWComplexes.CoverComparison.homotopic_of_lifts
---
## Statement

Let $p\colon E\to X$ and $q\colon F\to Y$ be
[quotient coverings](flat-bundle-cover.md) by groups $G,H$.
Suppose $X$ is compact Hausdorff and $F$ is
[contractible](../properties/contractible.md). Fix a homomorphism
$\varphi\colon G\to H$.

Suppose continuous maps $f_0,f_1\colon X\to Y$ have continuous lifts
$A_0,A_1\colon E\to F$ satisfying
$$
q A_j=f_jp,\qquad A_j(gx)=\varphi(g)A_j(x).
$$
Then $f_0$ and $f_1$ are homotopic.

## Proof

We deform both lifts equivariantly to a common endpoint.

*Local deformations.* Choose finitely many open sets $U_i\subseteq X$
with continuous functions $r_i\colon X\to[0,1]$ supported in $U_i$
such that the sets $\{r_i=1\}$ cover $X$. Require $p^{-1}(U_i)$
to be the disjoint union of translates of one open sheet.
Indeed each point lies in such a $U$ by projecting a neighbourhood
disjoint from all its nonidentity translates. Normality gives a
function supported in $U$ and equal to one near the point.
Compactness gives finitely many choices.

Let $D\colon[0,1]\times F\to F$ be a contraction starting at the
identity. For $p(x)\in U_i$ let $g_i(x)$ be the element carrying
the chosen sheet to the one containing $x$. It is locally constant,
with $g_i(gx)=g g_i(x)$. Put $h_i(x)=\varphi(g_i(x))$.
At stage $i$ deform $z\in F$ by
$$
L_i(t,x,z)=h_i(x)\,D\bigl(t\,r_i(p(x)),h_i(x)^{-1}z\bigr).
$$
Outside $p^{-1}(U_i)$ leave $z$ fixed. This is continuous by the
support condition. It satisfies
$L_i(t,gx,\varphi(g)z)=\varphi(g)L_i(t,x,z)$.

*Common endpoint.* Perform the stages in order, starting with
$z=A_j(x)$. For each $x$ there is a stage with $r_i(p(x))=1$.
At the end of this stage the output is independent of the incoming
value, so the two deformations have the same endpoint. Equivariance
makes their projections constant on the fibres of
$\mathrm{id}_{[0,1]}\times p$, an open quotient map. The projected
homotopies therefore descend to $X$ and join the maps to the same
endpoint. $\blacksquare$
