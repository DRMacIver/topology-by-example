---
name: Binary branches with the topology of cylinder complements
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BranchComplements.Space
  module: TopologyByExample.Spaces.BranchComplements
forms:
  subject: the space of binary branches with the topology of cylinder complements
---
## Definition

Let $\kappa$ be the least cardinal with $2^\kappa>\mathfrak{c}$,
where $\mathfrak{c}=2^{\aleph_0}$. Such a cardinal exists by Cantor's
theorem. Regard $\kappa$ as the least ordinal of that cardinality.
Let $X$ consist of all *branches*, the functions
$x:\kappa\to\{0,1\}$.

For $\alpha<\kappa$ and a binary string $s$ on $[0,\alpha]$, its
*cylinder* is the set of branches agreeing with $s$ throughout that
segment. Take the complements of these cylinders as an open subbasis.

For each $x\in X$ let $D(x,\alpha)$ be the set of branches whose
first difference from $x$ occurs at $\alpha$. This is a cylinder,
specified by taking the bits of $x$ below $\alpha$ and reversing its
bit at $\alpha$. A neighbourhood base at $x$ consists of the sets
$$
X\setminus\bigcup_{\alpha\in F}D(x,\alpha)
\qquad(F\subseteq\kappa\text{ finite}).
$$
Indeed, any cylinder missing $x$ lies in one $D(x,\alpha)$, where
$\alpha$ is the first coordinate at which its defining string differs
from $x$. Thus any finite intersection of subbasic neighbourhoods of
$x$ contains a neighbourhood of the displayed form.

## Description

This [$T_1$ space](t1.md) is [Fréchet–Urysohn](frechet-urysohn.md)
and has [countable spread](countable-spread.md). Its
[weight is at most $\mathfrak{c}$](weight-at-most-c.md), although
its [cardinality exceeds $\mathfrak{c}$](cardinality-at-most-c.md).
