---
name: An open extension has a countable dispersion set iff the space does
kind: transfer
operator: open-extension
rule: iff-all
property: has-countable-dispersion-set
status: lean
lean: TopologyByExample.OpenExtension.hasCountableDispersionSet_iff
---
## Statement

$X^{\triangledown}$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md) if and only if $X$ does.

## Proof

Write $p$ for the added point of $X^{\triangledown}$.

*If $X$ has a countable dispersion set.* Let $D \subseteq X$ be countable with $X \setminus D$ [totally disconnected](../properties/totally-disconnected.md). Then $D \cup \{p\}$ is countable in $X^{\triangledown}$, and its complement $X^{\triangledown} \setminus (D \cup \{p\}) = X \setminus D$ is homeomorphic to $X \setminus D$ in $X$ via the embedding $X \hookrightarrow X^{\triangledown}$, hence totally disconnected.

*If $X^{\triangledown}$ has a countable dispersion set.* Let $D \subseteq X^{\triangledown}$ be countable with $X^{\triangledown} \setminus D$ totally disconnected. Then $D \cap X$ is countable in $X$, and its complement $X \setminus (D \cap X)$ embeds as a subset of $X^{\triangledown} \setminus D$, so every connected subset of it has at most one point. $\blacksquare$
