---
name: 'Norm-shell dispersion extension of the $2^{\mathfrak{c}}$-measure-algebra Stone space by the sequence-split complete Erdős space'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SeqDispersionFamily.MeasureLargeBaire
  module: TopologyByExample.Spaces.SeqDispersionFamily
forms:
  subject: 'the norm-shell dispersion extension of the $2^{\mathfrak{c}}$-measure-algebra Stone space by the sequence-split complete Erdős space'
---
## Definition

Let $K$ be [the Stone space $K$ of the measure algebra of $\{0,1\}^{2^{\mathfrak{c}}}$](../measure-algebra-two-to-c/index.md), let $B$ be the sequence-split modification of [complete Erdős space](../complete-erdos-space/index.md) with its continuous norm function $\nu : B \to [0, \infty)$ pulled back from complete Erdős space, and form the product $P = K \times B$ with $\tilde{\nu}(k, b) = \nu(b)$.

Adjoin a single point $\infty$ to $P$, setting $Y = P \cup \{\infty\}$. Declare $U \subseteq Y$ to be open if $U \cap P$ is open in $P$ and, whenever $\infty \in U$, there exists a closed set $F \subseteq \mathbb{R}$ of finite Lebesgue measure such that $P \setminus U \subseteq \tilde{\nu}^{-1}(F)$.

## Description

The space $Y$ is [Hausdorff](t2.md), [regular](regular.md), [Lindelöf](lindelof.md), satisfies the [countable chain condition](countable-chain-condition.md), [not separable](separable.md), [sequentially discrete](sequentially-discrete.md), has a [dispersion point](has-dispersion-point.md), [not locally connected](locally-connected.md), [of second category](second-category.md), [not $\sigma$-compact](sigma-compact.md), [contains $\beta\mathbb{N}$](contains-beta-nat.md), and has [cardinality strictly greater than $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md).
