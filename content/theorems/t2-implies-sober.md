---
name: Hausdorff spaces are sober
kind: implication
hypotheses: [t2]
conclusion: sober
status: lean
lean: TopologyByExample.soberSpace_of_t2Space
---
## Statement

Every [Hausdorff](../properties/t2.md) space is [sober](../properties/sober.md).

## Proof

Let $X$ be a Hausdorff space. Every Hausdorff space is T₀. Let $F \subseteq X$ be a nonempty irreducible closed subset and choose $x \in F$. If $y \in F$ with $y \ne x$, disjoint open neighbourhoods $U \ni x$ and $V \ni y$ yield proper closed subsets $F \setminus U$ and $F \setminus V$ whose union is $F$, contradicting irreducibility. Thus $F = \{x\} = \overline{\{x\}}$, and $x$ is the unique generic point of $F$. $\blacksquare$
