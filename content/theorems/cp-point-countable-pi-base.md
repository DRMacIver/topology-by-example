---
name: 'Finite tests for a point-countable $\pi$-base in $C_p(X)$'
kind: general
concerns: {properties: [t1, completely-regular]}
status: lean
lean: TopologyByExample.PrueferFunction.criterion
references:
  - source: qagt-v35n1-p1-tkachuk
    locator: 'Problem 57, p. 31'
    note: 'Asks for a characterisation for arbitrary Tychonoff domains.'
  - source: tkachuk-point-countable-pi-bases
    locator: 'Theorem 3.12, p. 61, and Problem 4.10, p. 68'
    note: 'Gives a criterion using concentration around finite diagonals when every finite power of the domain is Lindelöf, and asks for one for arbitrary domains.'
---
## Statement

Let $X$ be an infinite completely regular $T_1$ space and put
[$C_p(X)=C_p(X,\mathbb R)$](../operators/pointwise-function-space.md).
A *point-countable $\pi$-base* is a family of nonempty open sets
such that every nonempty open set contains a member and each point
belongs to at most countably many members.

The space $C_p(X)$ admits a point-countable $\pi$-base if and only
if one can choose a finite subset $F_x\subseteq X$ containing $x$
for every $x\in X$ so that
$$
\{x\in X:f|_{F_x}\text{ is injective}\}
$$
is countable for every continuous $f:X\to\mathbb R$.

## Proof

*Finite sets give a $\pi$-base.* For each finite $F\subseteq X$
the set of functions injective on $F$ is open and dense. Indeed,
for distinct $a,b\in F$ the condition $f(a)\ne f(b)$ is open.
Within any nonempty basic open set we can prescribe distinct values
at $a,b$ while respecting the finitely many open constraints, and
[interpolate](pointwise-function-space-interpolation.md) these
values. Intersect the resulting dense open sets for all the pairs.

Choose a [base of size $|X|$](cp-real-weights.md) consisting of
nonempty sets. Assign a different $x$ to each member and intersect
it with the dense open set of functions injective on $F_x$.
This gives a $\pi$-base. Each function lies in at most countably
many of these intersections by the choice of the $F_x$.

*A $\pi$-base gives finite sets.* Let $\mathcal B$ be a
point-countable $\pi$-base. For each $U\in\mathcal B$ fix
$g_U\in U$ and a finite set $S_U\subseteq X$ such that agreement
with $g_U$ on $S_U$ suffices for membership in $U$. For each $x$
choose $U_x\in\mathcal B$ inside $\{g:g(x)\ne0\}$. Then
$x\in S_{U_x}$, since otherwise we could interpolate the value zero
at $x$ while keeping the values of $g_{U_x}$ on $S_{U_x}$.
Put $F_x=S_{U_x}$.

Fix $f\in C_p(X)$. If $f$ is injective on $F_x$, there is a
continuous $q:\mathbb R\to\mathbb R$ such that $q\circ f$ agrees
with $g_{U_x}$ on $F_x$. This again uses finite interpolation.
The map $q\mapsto q\circ f$ is continuous for pointwise convergence.
Thus a fixed countable dense subset $Q$ of $C_p(\mathbb R)$ contains
some $q'$ with $q'\circ f\in U_x$. Such a $Q$ exists because
$C_p(\mathbb R)$ has a
[countable network](pointwise-function-space-countable-network.md).

Only countably many members of $\mathcal B$ meet
$\{q'\circ f:q'\in Q\}$. Each $U$ among them can serve only the
finitely many $x$ belonging to $S_U$. This proves the desired
countability. $\blacksquare$
