---
name: Infinite compact Hausdorff F-spaces contain a copy of $\beta\mathbb{N}$
kind: implication
hypotheses:
- f-space
- compact
- t2
- ~finite
conclusion: contains-beta-nat
status: lean
lean: TopologyByExample.CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat
---
## Statement

Every infinite [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [F-space](../properties/f-space.md) [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md).

## Proof

An infinite Hausdorff space contains a sequence $(x_n)$ separated by pairwise disjoint open sets $U_n \ni x_n$. Extend $n \mapsto x_n$ continuously to $\beta f : \beta\mathbb{N} \to X$. For distinct ultrafilters $p, q \in \beta\mathbb{N}$, pick $A \in p$ with $A^c \in q$. Forming continuous bump sums $F_A$ and $F_{A^c}$ supported on $\bigcup_{n \in A} U_n$ and $\bigcup_{n \notin A} U_n$ yields disjoint cozero sets whose closures contain $\beta f(p)$ and $\beta f(q)$ respectively; since $X$ is an F-space, $\beta f(p) \ne \beta f(q)$. Thus $\beta f$ is a continuous injection from a compact space into a Hausdorff space, hence an embedding. $\blacksquare$
