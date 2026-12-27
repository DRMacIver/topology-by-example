---
name: 'Star covers and sequences in the private sequence extension'
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~result.star-compact, arg1.countably-compact]
  - [~arg1.countably-compact, result.strongly-star-compact]
  - [~result.star-lindelof, arg1.countable-extent]
  - [~arg1.t1, ~arg1.countable-extent, result.strongly-star-lindelof]
  - [~result.sequentially-pseudocompact, arg1.sequentially-compact]
  - [~result.weakly-compact-bounded, arg1.totally-countably-compact]
  - [~result.compact-bounded, ~arg1.kc-space, arg1.omega-bounded]
status: lean
lean: TopologyByExample.FiniteLeafExtension.starLeafTests
---
## Statement

Let $Y$ be the [private sequence extension](../operators/finite-leaf-extension.md) of $X$.

* If $Y$ is [star-compact](../properties/star-compact.md), then
  $X$ is [countably compact](../properties/countably-compact.md).
  If $X$ is countably compact then $Y$ is
  [strongly star-compact](../properties/strongly-star-compact.md).
* If $Y$ is [star-Lindelöf](../properties/star-lindelof.md), then
  $X$ has [countable extent](../properties/countable-extent.md).
  If $X$ is [$T_1$](../properties/t1.md) with countable extent then
  $Y$ is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md).
* [Sequential pseudocompactness](../properties/sequentially-pseudocompact.md)
  of $Y$ gives [sequential compactness](../properties/sequentially-compact.md)
  of $X$. [Weak compact-boundedness](../properties/weakly-compact-bounded.md)
  of $Y$ gives [total countable compactness](../properties/totally-countably-compact.md)
  of $X$.
* If $Y$ is [compact-bounded](../properties/compact-bounded.md) and
  $X$ is [KC](../properties/kc-space.md), then $X$ is
  [ω-bounded](../properties/omega-bounded.md).

## Proof

Choose the first point of the private sequence over each $x$ as its mark $s(x)$.
These clopen singletons give a section of the continuous projection.
Star-compactness implies [pseudocompactness](star-compact-implies-pseudocompact.md),
so the section criteria for
[countable compactness](pseudocompact-section-countably-compact.md)
and [countable extent](star-lindelof-section-countable-extent.md)
give the first two implications from $Y$ to $X$.
For the reverse directions,
[countable compactness passes to $Y$](finite-leaf-extension-countably-compact.md)
and [gives strong star-compactness](countably-compact-implies-strongly-star-compact.md).
If $X$ is $T_1$, then $Y$ is [$T_1$](finite-leaf-extension-t1.md) and
[inherits countable extent](finite-leaf-extension-countable-extent.md), so we have
[countable point selections](countable-extent-closed-discrete-star-selection.md).

For a sequence $(x_n)$ in $X$ use the open singletons of $s(x_n)$.
Sequential pseudocompactness makes a subsequence of marks converge.
Weak compact-boundedness gives a compact set containing infinitely
many terms, and compact-boundedness gives one containing all of them.
Project back to $X$. In the last case each countable set is contained
in a compact set, which in a KC space is closed, so the countable
set has compact closure. $\blacksquare$
