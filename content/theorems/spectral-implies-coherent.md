---
name: Spectral spaces are coherent
kind: implication
hypotheses:
- spectral
conclusion: coherent
status: lean
lean: TopologyByExample.Spectral.coherent
---
## Statement

Spectral spaces are coherent.

## Proof

Let $K,L$ be compact saturated sets. The family of compact open supersets of $K\cap L$ contains the whole space and is closed under finite intersections. Its intersection is exactly $K\cap L$. Indeed, a point outside $K$ is excluded by some open superset of $K$ by saturation. Inside that superset, finitely many compact basic open sets cover $K$, and their union still excludes the point. The same holds for $L$.

Since the space is sober it is well-filtered. Given an open cover of $K\cap L$, the union of its members thus contains one of the compact open supersets above. A finite subcover of that superset covers $K\cap L$. $\blacksquare$
