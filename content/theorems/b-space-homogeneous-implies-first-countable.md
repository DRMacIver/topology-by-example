---
name: Homogeneous B-spaces are first-countable
kind: implication
hypotheses: [b-space, homogeneous]
conclusion: first-countable
status: lean
lean: TopologyByExample.firstCountableTopology_of_bSpace_of_homogeneous
---
## Statement

Every [homogeneous](../properties/homogeneous.md) [B-space](../properties/b-space.md) is [first-countable](../properties/first-countable.md).

## Proof

Let $x \in X$. Because $X$ is a B-space, the whole space contains an open principal upper set $\uparrow y$ for some $y \in X$. Every open neighbourhood of $y$ contains $\uparrow y$, so $\uparrow y$ is a smallest open neighbourhood of $y$. By homogeneity, pick a homeomorphism $e : X \to X$ with $e(y) = x$. Then $e(\uparrow y)$ is a smallest open neighbourhood of $x$, so $\{e(\uparrow y)\}$ is a countable local basis at $x$. $\blacksquare$
