---
name: Local π-bases
status: lean
lean: TopologyByExample.KojmanShelah.piCharacter_eq
---
## Statement

The $\pi$-character of $X$ is $\aleph_\omega$.

## Proof

The [character](character.md) gives the upper bound. For $k\in S$,
the [coordinate argument](tightness.md) shows that
$A_k=\{y\in X:y(k)<\omega_k\}$ is dense, since every point outside
$A_k$ belongs to its closure. Fix a point $x$ outside $A_k$ and choose
a point of $A_k$ in every member of a local $\pi$-base at $x$. These
points accumulate at $x$. As in the same argument, fewer than $\aleph_k$
points cannot suffice. The bound holds for every $k\in S$. $\blacksquare$
