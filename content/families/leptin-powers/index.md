---
name: 'Powers of Leptin groups'
aliases: ['Leptin powers']
parameters: 'an uncountable set $I$ of columns and a nonempty countable set $J$ of rows'
conditions:
  - id: first
    statement: '$|I|=\aleph_1$'
    lean: '#I = ℵ₁'
  - id: large
    statement: '$|I|=2^{\mathfrak c}$'
    lean: '#I = 2 ^ 𝔠'
  - id: finite
    statement: '$J$ is finite'
    lean: 'Finite J'
  - id: infinite
    statement: '$J$ is infinite'
    lean: 'Infinite J'
lean:
  binders: '(I J : Type) [Uncountable I] [Nonempty J] [Countable J]'
  space: 'TopologyByExample.Leptin.Power I J'
  module: TopologyByExample.Spaces.LeptinExamples
forms:
  subject: 'a power of a Leptin group'
references:
  - source: galindo-recoder-tkachenko-2010
    locator: 'p. 2, §3 pp. 4–5 and the opening of §7'
    note: 'For the finite-support Boolean group with countable tests on the first uncountable ordinal and its discrete bidual. We allow any uncountable column set and take ordinary countable powers.'
---
## Definition

Let $I$ be uncountable. Give the [Boolean group](values/group.md)
$H_I=[I]^{<\omega}$ of finite subsets of $I$ the topology of
agreement on countable sets. In particular, $H_{\omega_1}$ is
Leptin's example.

For a nonempty countable set $J$ put $Y=H_I^J$ with the product
topology. Think of $x\in Y$ as a binary array with rows indexed by
$J$ and columns by $I$. Its occupied cells in row $j$ have column
set $x_j$. Each row has only finitely many occupied cells.

Write $W(x,R,A)$ for the arrays agreeing with $x$ on $R\times A$.
As $R$ ranges over finite sets of rows and $A$ over countable sets
of columns, these sets form a neighbourhood base at $x$.
Indeed, any finite list of row tests can use the union of the
tested column sets.

## Description

The [bidual](results/bidual.md) recovers the same arrays with
[discrete rows](results/convergence.md). Every $Y$ is
[Lindelöf](values/lindelof.md) and
[ultraparacompact](values/ultraparacompact.md).
The [P-space property](results/p-space.md) and
[covering games](results/strategy.md) distinguish finite
powers from countably infinite ones.
[Complete normality](results/separation.md) requires both
finitely many rows and exactly $\aleph_1$ columns.

The [stability theorem](results/stability.md) bounds the network
weights of continuous images even after multiplying $Y$ by a
Lindelöf $\Sigma$-space.
