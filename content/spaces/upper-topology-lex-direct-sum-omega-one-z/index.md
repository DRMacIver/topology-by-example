---
name: 'Upper topology on the lexicographic direct sum of $\omega_1$ copies of $\mathbb{Z}$'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SatW2UpperLexSum.Space
  module: TopologyByExample.Spaces.UpperTopologyLexDirectSum
forms:
  subject: 'the upper topology on the lexicographic direct sum of $\omega_1$ copies of $\mathbb{Z}$'
---
## Definition

Let $G = \bigoplus_{\alpha < \omega_1} \mathbb{Z}$ be the abelian group of finitely supported functions $x \colon \omega_1 \to \mathbb{Z}$ under pointwise addition, and write $e_\alpha \in G$ for the basis element with $e_\alpha(\alpha) = 1$ and $e_\alpha(\beta) = 0$ for $\beta \ne \alpha$. Order $G$ linearly by setting $x < y$ when $x \ne y$ and $x(\alpha) < y(\alpha)$ at the largest countable ordinal $\alpha < \omega_1$ where $x(\alpha) \ne y(\alpha)$.

Give $G$ the upper topology in which a subset $U \subseteq G$ is open if it is an *up-set* ($x \in U$ and $x \le y$ imply $y \in U$) with no least element (for every $x \in U$ there is $y \in U$ with $y < x$). Since $x - e_0 < x$ for every $x$, $G$ itself is open; an arbitrary union of such sets is again an up-set without a least element; and if $U, V$ are open and $x \in U \cap V$ with $y_1 \in U$, $y_2 \in V$ strictly below $x$, then $\max(y_1, y_2) \in U \cap V$ is strictly below $x$. Thus these sets form a topology.

## Description

Every countable subset of $G$ is bounded below by $-e_\beta$ for a countable ordinal $\beta$ exceeding all its supports. Consequently, the space is [sequentially compact](sequentially-compact.md)—hence [countably compact](../../theorems/sequentially-compact-implies-countably-compact.md), [countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md), and [countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md)—while [not compact](compact.md). Translations are order isomorphisms and hence autohomeomorphisms, so the space has [open homeomorphism orbits](open-orbits.md), yet it is [not R₀](r0.md).
