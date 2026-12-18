---
name: Alexandroff–Urysohn characterisation of Baire space
kind: characterisation
hypotheses: [nowhere-locally-compact, zero-dimensional, polish, ~empty-space-property]
spaces: [baire-space]
status: lean
lean: TopologyByExample.Characterisations.alexandroff_urysohn_baireSpace
---
## Statement

Every nonempty [nowhere locally compact](../properties/nowhere-locally-compact.md), [zero-dimensional](../properties/zero-dimensional.md), [Polish](../properties/polish.md) space is homeomorphic to [Baire space](../spaces/baire-space/index.md).

## Proof

Fix a complete compatible metric $d$ on $X$. Because $X$ is nowhere locally compact and separable metrizable, no nonempty clopen subset is compact; every nonempty clopen subset therefore contains a countably infinite closed discrete subset, and by zero-dimensionality can be partitioned into a countably infinite family of nonempty clopen subsets of diameter at most half the previous bound. Building such partitions recursively yields a Lusin scheme $\{C_s : s \in \mathbb{N}^{<\omega}\}$ of nonempty clopen sets with $\operatorname{diam}(C_s) \to 0$ as $|s| \to \infty$ that partitions $X$ at each level. By completeness of $d$, for every $f \in \mathbb{N}^{\mathbb{N}}$ the intersection $\bigcap_{n \in \mathbb{N}} C_{f|_n}$ is a singleton, and the resulting map $\mathbb{N}^{\mathbb{N}} \to X$ is a homeomorphism. $\blacksquare$
