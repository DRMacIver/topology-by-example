---
name: 'Four cardinal functions of $C_p(X)$'
kind: general
concerns: {properties: [t1, completely-regular, countable-pi-character]}
status: lean
lean: TopologyByExample.PrueferFunction.four_invariants
---
## Statement

Let $X$ be an infinite completely regular $T_1$ space. The weight,
character, $\pi$-weight and $\pi$-character of the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X)=C_p(X,\mathbb R)$ all equal $|X|$.

## Proof

Basic open sets given by rational intervals at finitely many
coordinates bound the weight by $|X|$. Both character and
$\pi$-weight are at most the weight and at least the
$\pi$-character.

Take a local $\pi$-base $\mathcal B$ at the constant one function.
For each $U\in\mathcal B$ choose $g_U\in U$ and a finite set
$S_U$ such that agreement with $g_U$ there ensures membership in $U$.
For each $x\in X$ some $U\in\mathcal B$ lies in $\{g:g(x)\ne0\}$.
Then $x\in S_U$, since we could otherwise
[interpolate](pointwise-function-space-interpolation.md) zero at $x$
while leaving the values on $S_U$ unchanged.
Thus $\bigcup_{U\in\mathcal B}S_U=X$. Since $X$ is infinite, this
gives $|\mathcal B|\ge |X|$. $\blacksquare$
