---
name: Clopen separation of cozero sets below $2^{\aleph_1}$
kind: general
status: lean
lean: TopologyByExample.ZeroSetFSpace.clopen_of_lt_power
concerns:
  properties: [zero-set-f-space]
---
## Statement

Let $X$ be an [F-space in the zero-set sense](../properties/zero-set-f-space.md)
with $|X|<2^{\aleph_1}$. For any two disjoint
[cozero sets](../glossary/zero-and-cozero-sets.md) $A,B$ in $X$ there is
a clopen set $C$ with $A\subseteq C$ and $B\subseteq X\setminus C$.

## Proof

Consider the pairs $(U,V)$ of disjoint cozero sets containing $A,B$
respectively. Order them by inclusion in both coordinates. A chain
*misses* a point if neither coordinate of any of its pairs contains
that point. We assign an increasing chain to each binary sequence of
length $\omega_1$ so that at most one sequence misses any given point.

*Two extensions of a pair.* For each $(U,V)$ fix disjoint zero sets
$S,T$ containing $U,V$ respectively. Assign to the digits $0$ and $1$
the extensions
$$
(X\setminus T,V) \qquad\text{and}\qquad (U,X\setminus S).
$$
Each is again a disjoint pair of cozero sets. Together the two extensions
cover $X$, since $S\cap T=\varnothing$.

*The chain for a sequence.* Let $\omega_1$ be the
[first uncountable ordinal](../glossary/ordinal-and-cofinality.md).
For each $s\colon\omega_1\to\{0,1\}$ construct a chain by recursion.
Use $(A,B)$ as the starting pair at stage $0$. At each later stage
$\alpha<\omega_1$ take the unions of the previous pairs in each
coordinate as the starting pair. The unions
are disjoint, since any two earlier stages are comparable. They are
cozero sets, since $\alpha$ is countable and
[cozero sets are closed under countable unions](../glossary/zero-and-cozero-sets.md).
Take the extension specified by $s(\alpha)$ as the pair at stage $\alpha$.

*Finding a separator.* Two different sequences have identical pairs
before their first disagreement. At that stage they take the two
extensions of the same pair, so no point is missed by both chains.
If every chain missed a point, choosing one for each sequence would
give $2^{\aleph_1}$ distinct points in $X$. Thus some chain covers $X$.
The unions of its first and second coordinates are disjoint open sets
covering $X$. The first union is therefore clopen and separates $A$
from $B$. $\blacksquare$
