---
name: The fuzzy slalom compactum
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FuzzySlalom.Space
  module: TopologyByExample.Spaces.FuzzySlalom
references:
  - source: borodulin-nadzieja-inamdar-2017-measures-slaloms
    locator: "§3, especially Theorems 3.5 and 3.6"
    note: "slalom-chain compacta; here fuzzy membership values replace binary indicators"
forms:
  subject: the fuzzy slalom compactum
---
## Definition

Let $(A_\alpha)_{\alpha < \kappa}$ be the $\subseteq^*$-increasing uncatchable chain of small
slaloms used in the [slalom compactum](../slalom-compactum/index.md), where a slalom assigns to
each $n \in \mathbb{N}$ a finite subset of $\mathbb{N}$ of size at most $n$ and is *small* if
$|A(n)| / n \to 0$. A *fuzzy small slalom* is a function $f : \mathbb{N} \times \mathbb{N} \to [0, 1]$
whose support $\{(n, i) : f(n, i) > 0\}$ is contained in some small slalom. For each fuzzy small
slalom $f$, define a point $\Psi(f) \in [0, 1]^{(\mathbb{N} \times \mathbb{N}) \sqcup \kappa}$ by
$$
\Psi(f)(n, i) = f(n, i), \qquad
\Psi(f)(\alpha) = \inf_{n \in \mathbb{N},\; i \in A_\alpha(n)} f(n, i) \quad (\alpha < \kappa).
$$
The **fuzzy slalom compactum** $X$ is the closure of $\{\Psi(f) : f \text{ fuzzy small slalom}\}$
in the product cube $[0, 1]^{(\mathbb{N} \times \mathbb{N}) \sqcup \kappa}$.

## Description

As a closed subspace of $[0, 1]^{(\mathbb{N} \times \mathbb{N}) \sqcup \kappa}$, $X$ is
[compact](compact.md) and [Hausdorff](t2.md). Pointwise minimum and the coordinatewise homotopy
$(x, y, t) \mapsto \min(y, \min(1, x + t))$ commute with infima over each $A_\alpha$, so $X$ is
both [arc connected](arc-connected.md) and [locally arc connected](locally-arc-connected.md).
Merging two rational-valued fuzzy small slaloms that agree on a sufficiently long initial segment
via pointwise maximum establishes the
[countable chain condition](countable-chain-condition.md), whereas the uncatchability of the chain
implies that $X$ is [not separable](separable.md). Finally, over fixed base coordinates
$b : \mathbb{N} \times \mathbb{N} \to [0, 1]$, the deficit of $x(\alpha)$ below
$\inf_{(n, i) \in A_\alpha} b(n, i)$ is antitone in $\alpha < \kappa$, yielding both
[cardinality continuum](cardinality-c.md) and [sequential compactness](sequentially-compact.md).
