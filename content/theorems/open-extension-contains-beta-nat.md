---
name: An open extension preserves containing a copy of beta N
kind: transfer
operator: open-extension
clauses:
  - [~arg1.contains-beta-nat, result.contains-beta-nat]
status: lean
lean: TopologyByExample.openExtension_containsBetaNat
---
## Statement

If $X$ [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md), then so does $X^{\triangledown}$.

## Proof

The canonical inclusion $X \hookrightarrow X^{\triangledown}$ is an open embedding, so composing a topological embedding $\beta\mathbb{N} \hookrightarrow X$ with the inclusion yields an embedding $\beta\mathbb{N} \hookrightarrow X^{\triangledown}$. $\blacksquare$
