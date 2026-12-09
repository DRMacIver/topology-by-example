---
name: An open extension is sober iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: sober
status: lean
lean: TopologyByExample.OpenExtension.soberSpace_iff
---
## Statement

$X^{\triangledown}$ is [sober](../properties/sober.md) if and only if $X$ is sober.

## Proof

The nonempty closed subsets of $X^{\triangledown}$ are $\{p\} = \overline{\{p\}}$ and the sets $F \cup \{p\}$ for nonempty closed $F \subseteq X$; such a set is irreducible with generic point $x \in X$ if and only if $F$ is irreducible with generic point $x$ in $X$. $\blacksquare$
