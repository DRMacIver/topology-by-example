---
name: Particular point layers with a limit
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ParticularPointLayers.Space
  module: TopologyByExample.Spaces.ParticularPointLayers
forms:
  subject: the space of particular point layers with a limit
---
## Definition

Take disjoint layers $L_n=\{c_n\}\cup\{x_{n,r}:r\in\mathbb R\}$ for
$n\in\mathbb N$ and one further point $\infty$. Give $L_n$ the
[particular point topology](../particular-point-uncountable/index.md)
with centre $c_n$. Its nonempty open sets are precisely the subsets
containing $c_n$.

A set is open if it meets each layer in a relatively open set and,
whenever it contains $\infty$, it contains some tail
$$
T_n=\{\infty\}\cup\bigcup_{m\ge n} L_m.
$$
The tails decrease with $n$ and meet each layer in the whole layer or
the empty set. Each $L_n$ is clopen, since its complement contains $T_{n+1}$
and consists of $\infty$ and all the other layers.

## Description

The centres form a [countable dense set](separable.md) of
[isolated points](dense-isolated-points.md). The space is
[first countable](first-countable.md) and [$T_{1/2}$](t-half.md).
It has a [σ-locally finite $k$-network](sigma-locally-finite-k-network.md),
yet $\infty$ has [no Lindelöf neighbourhood](locally-lindelof.md).
