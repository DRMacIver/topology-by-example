---
name: An open extension is sequential iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: sequential
status: lean
lean: TopologyByExample.OpenExtension.sequentialSpace_iff
---
## Statement

$X^{\triangledown}$ is [sequential](../properties/sequential.md) if and only if $X$ is sequential.

## Proof

Write $p$ for the added point of $X^{\triangledown}$.

*If $X$ is sequential.* Let $S \subseteq X^{\triangledown}$ be sequentially closed. If $S$ is nonempty, pick $a \in S$; the constant sequence $(a)$ converges to $p$, so $p \in S$. Moreover, $S \cap X$ is sequentially closed in $X$ because the inclusion $X \hookrightarrow X^{\triangledown}$ is continuous, so $S \cap X$ is closed in $X$. Thus $S$ is closed in $X^{\triangledown}$.

*If $X^{\triangledown}$ is sequential.* Let $F \subseteq X$ be sequentially closed in $X$, and set $S = F \cup \{p\} \subseteq X^{\triangledown}$. Let $(u_n)$ be a sequence in $S$ converging to $z \in X^{\triangledown}$. If $z = p$, then $z \in S$. If $z \in X$, then because $X$ is open in $X^{\triangledown}$, eventually $u_n \in X$, hence eventually $u_n \in F$; the tail converges to $z$ in the subspace $X$, so $z \in F \subseteq S$. Therefore $S$ is sequentially closed and hence closed in $X^{\triangledown}$, so $F = S \cap X$ is closed in $X$. $\blacksquare$
