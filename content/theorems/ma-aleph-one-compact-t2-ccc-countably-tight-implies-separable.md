---
name: Under $\mathsf{MA}(\aleph_1)$, compact Hausdorff ccc countably tight spaces
  are separable
kind: implication
hypotheses:
- compact
- t2
- countable-chain-condition
- countable-tightness
conclusion: separable
status: lean
axioms:
- martins-axiom-aleph-one
lean: TopologyByExample.CompactHausdorff.maAlephOne_compact_t2_ccc_countablyTight_separable
lean_proof: TopologyByExample.CompactHausdorff.maAlephOne_compact_t2_ccc_countablyTight_separable
  h3 a1
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 6 (Juhász), §3
- source: juhasz-1980-cardinal
  locator: §3.18
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md). Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space that satisfies the [countable chain condition](../properties/countable-chain-condition.md) and is [countably tight](../properties/countable-tightness.md) is [separable](../properties/separable.md).

## Proof

Suppose $X$ is nonseparable. A maximal disjoint family of nonempty
separable open sets is countable. Its union cannot be dense, so there is
a nonempty open $O$ containing no nonempty separable open set.

Recursively, for each $\alpha<\omega_1$, choose a countable sample
$E_\alpha\subseteq O$ meeting every nonempty intersection in $O$ of
finitely many of the earlier open sets $U_{\beta n}$, including the empty
intersection $O$. There are only countably many requirements. Each sample
may be taken in any prescribed dense subset of $O$.

Put $D_\alpha=\bigcup_{\beta\le\alpha}E_\beta$. Its closure has empty
interior in $O$, since any open set contained in that closure would have
a countable dense subset. By regularity take a maximal disjoint family
of nonempty open sets whose closures lie in $O\setminus\overline{D_\alpha}$.
Their union is dense in $O$, and the family is countable. Enumerate it
as $(U_{\alpha n})_{n<\omega}$, allowing repetitions.

Order finite sets of pairs $(\alpha,n)$ by extension, requiring the
corresponding intersection $V$ in $O$ to be nonempty. Incompatible
conditions give disjoint open sets, so this order is ccc. For each
$\alpha$ the conditions mentioning $\alpha$ are dense, since some
$U_{\alpha n}$ meets any given $V$. Take a filter meeting these
$\aleph_1$ dense sets.

Write $D=\bigcup_{\alpha<\omega_1}E_\alpha$. Every such $V$ meets $D$
by the choice of a later sample. Directedness and compactness therefore
give a point $z$ common to the closures of $V\cap D$ for conditions
in the filter. Then $z\in\overline D$, but for every $\alpha$ it belongs
to some $\overline{U_{\alpha n}}$ and hence misses $\overline{D_\alpha}$.
Every countable subset of $D$ lies in some $D_\alpha$, contradicting
countable tightness. $\blacksquare$
