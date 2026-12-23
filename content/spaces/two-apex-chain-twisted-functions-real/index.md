---
name: Chain with two apices over the twisted cylinder functions with real values
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.TwistedChain ℝ Set.univ"
  module: TopologyByExample.Spaces.JonesChains
forms:
  subject: the chain with two apices over the twisted cylinder functions with real values
---
## Definition

Let $T(\mathbb R)$ be the space of [twisted cylinder functions with real values](../twisted-cylinder-functions-real/index.md). The functions $u_t$ with $t\in\mathbb R$ have the value $1$ at the countable sets that contain a certain number $d_t$, and the value $0$ at all others. Fix an injective map $j\colon\mathbb R\times\{0,1\}\to\mathbb R$. The points $z_{r,l}=u_{j(r,l)}$ with $r\in\mathbb R$ and $l\in\{0,1\}$ form a [thick family](../../theorems/twisted-functions-thick-family.md). The chain filter is the [filter of small differences](../../theorems/twisted-functions-small-differences.md) on $T(\mathbb R)$. It has the required properties: every member $O$ contains all but finitely many of the points $z_{r,l}$, so the set $\{z_{r,l}:z_{r,1-l}\notin O\}$ is finite, and the complement of every finite set is a member.

The space is the [chain](../../glossary/chain-along-thick-family.md) $C_A(T(\mathbb R))$ along this thick family with the two apices $A=\{-\infty,+\infty\}$. It consists of copies $Z_n$ of $T(\mathbb R)$ for $n\in\mathbb Z$ and of the two apices. The copies $Z_n$ and $Z_{n+1}$ are glued along uncountably many points.

## Description

The space is a [regular](regular.md) [Hausdorff](t2.md) space, but it is [not functionally Hausdorff](functionally-hausdorff.md): every continuous real function has the same value at the two apices. It satisfies the [countable chain condition](countable-chain-condition.md) and is [metacompact](metacompact.md), but it is neither [separable](separable.md) nor [countably paracompact](countably-paracompact.md).

All compact subsets of the space are [finite](anticompact.md), and the space is [not countably tight](countable-tightness.md). It is [connected](connected.md) and [locally connected](locally-connected.md), and it has [no countable dispersion set](has-countable-dispersion-set.md). It is [not pseudocompact](pseudocompact.md). It has [cardinality $\mathfrak c$](cardinality-c.md), and it is [meagre in itself](second-category.md).
