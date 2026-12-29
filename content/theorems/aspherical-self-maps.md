---
name: Self-maps when every fundamental group endomorphism is trivial or inner
kind: general
concerns:
  properties: [cw-complex, compact, path-connected, aspherical]
status: lean
lean: TopologyByExample.CWComplexes.TrivialOrInner.selfMap
---
## Statement

Let $X$ be a path connected compact [CW-complex](../properties/cw-complex.md)
which is [aspherical](../properties/aspherical.md). Suppose each
endomorphism of $\pi_1(X)$ is trivial or inner. Then every continuous
map $f\colon X\to X$ is homotopic to a constant or to the identity.

## Proof

Let $p\colon E\to X$ be the universal covering. Lifting the cells
gives $E$ a CW structure, and $E$ is simply connected and aspherical,
hence [contractible](cw-simply-connected-aspherical-implies-contractible.md).
Its covering group $G$ is isomorphic to $\pi_1(X)$.

Lift $fp$ to $A\colon E\to E$. Fix $e\in E$. For $g\in G$ there is
a unique $\rho(g)\in G$ such that
$A(ge)=\rho(g)A(e)$. Since the two sides are lifts of $fp$ as $e$
varies, uniqueness of lifts gives
$$
A(gy)=\rho(g)A(y)\qquad(y\in E).
$$
Applying this twice and using freeness shows that $\rho$ is an
endomorphism. If $\rho$ is trivial then $A=Bp$ for a continuous
$B\colon X\to E$. Thus $f=pB$ factors through a contractible space.

Otherwise $\rho(g)=ugu^{-1}$ for some $u\in G$. Replacing $A$ by
$u^{-1}A$ makes it equivariant. We show that this gives a homotopy
of $f$ to the identity.

Choose a contraction $D$ of $E$, starting at the identity. Take
finitely many evenly covered open sets $U_i$ and continuous functions
$r_i\colon X\to[0,1]$ supported in $U_i$, with the sets
$\{r_i=1\}$ covering $X$. These exist by compactness and normality.
Choose one sheet over each $U_i$ and take its translates as the
other sheets. For $p(y)\in U_i$ let $g_i(y)$
carry the chosen sheet to the one containing $y$. It is locally
constant and $g_i(gy)=g g_i(y)$.

For fixed $y$ deform a second point $z$ in stages, using at stage $i$
the map
$$
z\longmapsto g_i(y)\,D\bigl(t\,r_i(p(y)),g_i(y)^{-1}z\bigr)
\quad(0\le t\le1).
$$
Outside $p^{-1}(U_i)$ leave $z$ unchanged. The support condition gives
continuity, and all stages commute with simultaneous translations of
$y,z$. At a stage with $r_i(p(y))=1$ the final value forgets the
incoming $z$. Thus after all stages the result depends only on $y$.
Starting from $z=A(y)$ and from $z=y$ gives two equivariant homotopies
with a common endpoint. Projecting to $X$ gives the assertion.
$\blacksquare$
