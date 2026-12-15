---
name: 'Door spaces are D-spaces'
kind: implication
hypotheses: [door]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_door
---
## Statement

Every [door space](../properties/door.md) is a
[D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Two nonisolated points $p,q$ cannot have disjoint open neighbourhoods
$U,V$. Otherwise $\{p\}\cup(V\setminus\{q\})$ would be open or closed.
In the first case intersect it with $U$ to isolate $p$. In the second,
intersect its complement with $V$ to isolate $q$.

Let $N$ be a neighbourhood assignment. In a discrete space take the
whole space. Otherwise choose a nonisolated point $p$, necessarily
closed. Let $A$ consist of the nonisolated points outside $N(p)$.
No nonempty subset of $A$ is open by the preceding observation,
so every subset is closed. Thus $A\cup\{p\}$ is closed discrete
and its assigned sets cover all the nonisolated points. Adjoin
the uncovered points, a closed set of isolated points, to finish. $\blacksquare$
