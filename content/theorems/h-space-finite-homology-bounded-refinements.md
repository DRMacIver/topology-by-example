---
name: Finite homology of H-spaces under bounded refinements
kind: general
concerns: {properties: [path-connected, h-space, semilocally-contractible, finite-dimensional, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.CWComplexes.hSpace_hasEuler_of_supports
---
## Statement

Suppose $X$ is a [path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md). Suppose there is a positive integer
$b$ with the following property. For each finite family of singular
simplices of the same dimension and each choice of open neighbourhoods $W_x$ of the points $x\in X$,
there are finitely many open sets covering the images of the simplices,
each contained in some $W_x$, with no point in more than $b$ of them.

Over every field $k$ the total singular homology of $X$ is finite
dimensional. In particular, its Euler characteristic over $k$ is defined.

## Proof

Write $H=\bigoplus_n H_n(X;k)$. The point class $1$ spans $H_0$ and
is the unit for the multiplication induced by the H-space structure.
Write $\Delta:H\to H\otimes H$ for the diagonal and $\varepsilon$
for the augmentation. The diagonal preserves multiplication, using
the graded sign in the multiplication of tensors.

For a linear functional $u$ on $H$ with $u(1)=0$, the two cap operators
we use are
$$
L_u=(u\otimes\mathrm{id})\Delta,\qquad
R_u=(\mathrm{id}\otimes u)\Delta.
$$
Here we evaluate the indicated tensor factor without a sign.
Let $F_0=0$ and let $F_{j+1}$ consist of those classes whose images
under all these operators lie in $F_j$.

### A bound on the number of caps

We show $F_b=H$. Start with a cycle of a single degree, and take the
neighbourhoods $W_x$ to have nullhomotopic inclusions in $X$.
Choose the finite family $A_1,\ldots,A_m$ given by the hypothesis.
After enough barycentric subdivisions each simplex of the cycle lies
in at least one $A_i$. Indeed, on each of the finitely many standard
simplices the inverse images give an open cover with a Lebesgue number.

Suppose each simplex in a cycle $z$ lies in at least $j$ members,
where $j>0$. Choose $j$ such indices for each simplex and group
together the terms with the same choice $S$, writing $z=\sum_S z_S$.
Every simplex occurring in $\partial z_S$ lies in the intersection
$A_S$ of the sets indexed by $S$. It must occur in some
$\partial z_T$ with $T\ne S$, since the boundaries sum to zero.
It therefore lies in at least $j+1$ members.

To see how to use these boundaries, represent $u$ by a functional
$\varphi$ on chains which vanishes on boundaries. On chains in $A_S$
it is of the form $\psi_S\partial$. Indeed, it vanishes on cycles
there since the inclusion is nullhomotopic and $u(1)=0$. Thus
$\partial c\mapsto\varphi(c)$ is well defined on the boundaries
there and extends linearly to all chains.

Let $\delta$ be a natural chain diagonal, and let $\tau$ act as
$(-1)^n$ in degree $n$. The tensor differential is
$\partial\otimes\mathrm{id}+\tau\otimes\partial$. Applying it to
$\delta z_S$ shows that, modulo boundaries,
$$
\begin{aligned}
(\varphi\otimes\mathrm{id})\delta z_S
  &\equiv(\psi_S\otimes\mathrm{id})\delta(\partial z_S),\\
(\mathrm{id}\otimes\varphi)\delta z_S
  &\equiv\tau(\mathrm{id}\otimes\psi_S)\delta(\partial z_S).
\end{aligned}
$$
For the first identity the discarded term is the boundary of
$-(\psi_S\tau\otimes\mathrm{id})\delta z_S$. For the second it is
the boundary of $\tau(\mathrm{id}\otimes\psi_S)\delta z_S$.
Naturality under inclusions allows the substitution
$\varphi=\psi_S\partial$ on the appropriate tensor factor.

Summing over $S$ gives cycles representing the two caps of $[z]$.
By naturality again, applying the diagonal to a simplex keeps both
factors within its image. Thus each simplex on the right lies in at
least $j+1$ members. Starting with $j=1$, after $b$ caps the resulting
chain must be zero. This proves the claim by linearity.

### The space of primitive classes

Choose $r$ least with $F_r=H$ and take $x\notin F_{r-1}$.
Let $V$ be the finite-dimensional graded subspace spanned by $1$ and
the first factors in a finite decomposition of $\Delta x$ into
homogeneous simple tensors. Every primitive class lies in $V$.

Indeed, otherwise, since primitivity holds degree by degree, there
would be a homogeneous class $w\notin V$ of degree $m$ with
$\Delta w=w\otimes1+1\otimes w$. Necessarily $m>0$. Choose $u$
supported in degree $m$ with $u(w)=1$ and $u(V)=0$. Multiplying the
two diagonals gives
$$
 L_u(wx)=x+(-1)^m wL_u(x)=x.
$$
In the first term only first factors of degree zero contribute, giving
$x$ by the counit identity. In the second, moving $w$ past a first
factor of degree $m$ gives the displayed sign, and $L_u(x)=0$ by
construction. But $wx\in F_r$, contradicting $x\notin F_{r-1}$.

### Finite dimensionality

Induct on $j$. If $F_j$ is finite dimensional, put $E=F_j+k1$.
For $y\in F_{j+1}$ the reduced diagonal
$$
 \Delta y-1\otimes y-y\otimes1
$$
lies in $E\otimes E$. In fact, evaluating the first factor by any
functional $v$ gives
$L_{v-v(1)\varepsilon}(y)-v(y)1\in E$, and the analogous statement
holds for the second factor. These tests put the tensor in both
$H\otimes E$ and $E\otimes H$, whose intersection is $E\otimes E$.

The kernel of this reduced diagonal consists of primitive classes,
already confined to the finite-dimensional space $V$. Its image on
$F_{j+1}$ is also finite dimensional, proving the induction step.
Now $H=F_b$ is finite dimensional. Only finitely many degrees can
contribute to the alternating sum of Betti numbers. $\blacksquare$
