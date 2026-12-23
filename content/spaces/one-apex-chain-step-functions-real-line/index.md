---
name: Chain with one apex over the step functions with values in the real line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.StepChain ℝ {true}"
  module: TopologyByExample.Spaces.JonesChains
forms:
  subject: the chain with one apex over the step functions with values in the real line
---
## Definition

Let $S(\mathbb R)$ be the [space of step functions](../../glossary/step-functions-omega-one.md) with values in $\mathbb R$, and let $p,q\in \mathbb R$ be different points. For a countable ordinal $a$ the function $s_a^{p,q}\in S(\mathbb R)$ has the value $p$ on $[0,a]$ and the value $q$ on $(a,\omega_1]$. Fix an injective map $j$ from $[0,\omega_1)\times\{0,1\}$ to $[0,\omega_1)$. The points $z_{b,l}=s_{j(b,l)}^{p,q}$ with $b<\omega_1$ and $l\in\{0,1\}$ form a [thick family](../../theorems/step-functions-thick-family.md). The chain filter is $\{S(\mathbb R)\}$. So the copies converge to the apex.

The space is the [chain](../../glossary/chain-along-thick-family.md) $C_A(S(\mathbb R))$ along this thick family with the one apex $A=\{+\infty\}$. It consists of copies $Z_n$ of $S(\mathbb R)$ for $n\in\mathbb Z$ and of the one apex. The copies $Z_n$ and $Z_{n+1}$ are glued along uncountably many points.

## Description

The space is [regular](regular.md) and [functionally Hausdorff](functionally-hausdorff.md), but it is [not completely regular](completely-regular.md). It satisfies the [countable chain condition](countable-chain-condition.md) and is [metacompact](metacompact.md), but it is neither [separable](separable.md) nor [countably paracompact](countably-paracompact.md).

It is [path connected](path-connected.md) and [locally path connected](locally-path-connected.md), and it has [no countable dispersion set](has-countable-dispersion-set.md). It is a [Fréchet–Urysohn space](frechet-urysohn.md) that is [not first countable](first-countable.md), and it is [not pseudocompact](pseudocompact.md). It has [cardinality $\mathfrak c$](cardinality-c.md), and it is [meagre in itself](second-category.md).
