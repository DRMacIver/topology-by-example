---
name: Chain with two apices over the step functions with values in the Baire space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.StepChain (ℕ → ℕ) Set.univ"
  module: TopologyByExample.Spaces.JonesChains
forms:
  subject: the chain with two apices over the step functions with values in the Baire space
---
## Definition

Let $B=\mathbb N^{\mathbb N}$ be the [Baire space](../baire-space/index.md), the power of the discrete space $\mathbb N$. Let $S(B)$ be the [space of step functions](../../glossary/step-functions-omega-one.md) with values in $B$, and let $p,q\in B$ be different points. For a countable ordinal $a$ the function $s_a^{p,q}\in S(B)$ has the value $p$ on $[0,a]$ and the value $q$ on $(a,\omega_1]$. Fix an injective map $j$ from $[0,\omega_1)\times\{0,1\}$ to $[0,\omega_1)$. The points $z_{b,l}=s_{j(b,l)}^{p,q}$ with $b<\omega_1$ and $l\in\{0,1\}$ form a [thick family](../../theorems/step-functions-thick-family.md). The chain filter is $\{S(B)\}$. So the copies converge to the apices.

The space is the [chain](../../glossary/chain-along-thick-family.md) $C_A(S(B))$ along this thick family with the two apices $A=\{-\infty,+\infty\}$. It consists of copies $Z_n$ of $S(B)$ for $n\in\mathbb Z$ and of the two apices. The copies $Z_n$ and $Z_{n+1}$ are glued along uncountably many points.

## Description

The space is a [regular](regular.md) [Hausdorff](t2.md) space, but it is [not functionally Hausdorff](functionally-hausdorff.md): every continuous real function has the same value at the two apices. It satisfies the [countable chain condition](countable-chain-condition.md) and is [metacompact](metacompact.md), but it is neither [separable](separable.md) nor [countably paracompact](countably-paracompact.md).

It is [totally disconnected](totally-disconnected.md). It is a [Fréchet–Urysohn space](frechet-urysohn.md) that is [not first countable](first-countable.md), and it is [not pseudocompact](pseudocompact.md). It has [cardinality $\mathfrak c$](cardinality-c.md), and it is [meagre in itself](second-category.md).
