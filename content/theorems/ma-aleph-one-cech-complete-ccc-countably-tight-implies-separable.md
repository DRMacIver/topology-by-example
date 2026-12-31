---
name: Under $\mathsf{MA}(\aleph_1)$, Čech-complete ccc spaces of countable tightness are separable
kind: implication
hypotheses: [cech-complete, countable-chain-condition, countable-tightness]
conclusion: separable
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.Independence.cech_separable
---
## Statement

Assume [Martin's axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md).
Every [Čech-complete](../properties/cech-complete.md) space with the
[countable chain condition](../properties/countable-chain-condition.md)
and [countable tightness](../properties/countable-tightness.md) is
[separable](../properties/separable.md).

## Proof

The [compact proof](ma-aleph-one-compact-t2-ccc-countably-tight-implies-separable.md)
works with one extra requirement at each stage. Take neighbourhood covers
$(\mathcal A_\alpha)_{\alpha<\omega_1}$ such that an ultrafilter containing
a member of each cover converges. The
[Čech completeness criterion](cech-complete-cover-criterion.md) gives a
countable sequence of these, which we repeat to fill the index set.

Suppose $X$ is nonseparable. Choose a nonempty open $O$ with no nonempty
separable open subset. Otherwise a maximal disjoint family of nonempty
separable open sets would have dense union and be countable.

At stage $\alpha$ choose a countable sample $E_\alpha$ in $O$ meeting
every nonempty intersection in $O$ of finitely many earlier open sets
$U_{\beta n}$. The closure of the samples through stage $\alpha$ has
empty interior in $O$. Choose a countable family of open sets
$U_{\alpha n}$ with dense union in $O$, with closures in $O$ avoiding
this closed set, and **each contained in a member of $\mathcal A_\alpha$**.
Indeed every nonempty open subset of $O$ contains such an open set by
regularity, so take a maximal disjoint family. The samples may be chosen
inside a dense set prescribed at the start of their stage.

Order finite sets of pairs $(\alpha,n)$ by extension, requiring the
corresponding intersection $V$ in $O$ to be nonempty. Incompatible
conditions give disjoint open sets, so the order is ccc. Conditions
mentioning $\alpha$ are dense for each $\alpha$. Use Martin's axiom to
obtain a filter meeting all these requirements.

Put $D=\bigcup_\alpha E_\alpha$. Each $V$ meets $D$ by construction
at a later stage. The sets $V\cap D$ from the filter form a filter base
on $X$. Extend it to an ultrafilter. It contains one $U_{\alpha n}$ for
each $\alpha$, so converges to a point $z$. This point belongs to
$\overline D$, yet for every $\alpha$ it lies in the closure of some
$U_{\alpha n}$ and thus outside the closure of the samples through
$\alpha$. Every countable subset of $D$ lies in some such initial
segment, contradicting countable tightness. $\blacksquare$
