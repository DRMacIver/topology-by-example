---
name: Twisted cylinder functions with integer values
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.TwistedFunctions ℤ"
  module: TopologyByExample.Spaces.JonesChains
forms:
  subject: the space of twisted cylinder functions with integer values
---
## Definition

The space is the [space of twisted cylinder functions](../../glossary/twisted-cylinder-functions.md) $T(\mathbb Z)$ with values in $\mathbb Z$. Let $\mathcal C$ be the set of all countable subsets of $\mathbb R$. The points of $T(\mathbb Z)$ are functions $f\colon\mathcal C\to\mathbb Z$. Each of them is given by a finite set $F\subseteq\mathbb R$, a function $\varphi$ on the subsets of $F$ and a number $c\notin F$ that is the code of a triple with first component $F$. The value $f(s)$ is $\varphi(F\cap s)$ if $c\notin s$, and it is $\varphi(F\cap s)+1$ if $c\in s$. Different functions have different numbers $c$. The topology is that of pointwise convergence.

## Description

All compact subsets of the space are [finite](anticompact.md). The space is [zero-dimensional](zero-dimensional.md) and [Hausdorff](t2.md).

The space is [completely regular](completely-regular.md). It satisfies the [countable chain condition](countable-chain-condition.md), but it is neither [separable](separable.md) nor [countably tight](countable-tightness.md). It is [metacompact](metacompact.md), but it is neither [countably paracompact](countably-paracompact.md) nor [pseudocompact](pseudocompact.md). It has [cardinality $\mathfrak c$](cardinality-c.md), and it is [meagre in itself](second-category.md).
