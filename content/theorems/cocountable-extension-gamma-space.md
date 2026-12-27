---
name: The γ property on co-countable extensions
kind: transfer
operator: cocountable-extension
clauses:
  - [~result.gamma-space, arg1.gamma-space]
  - [~result.gamma-space, arg2.gamma-space]
  - [~arg1.gamma-space, ~arg2.strategically-rothberger, result.gamma-space]
  - [~arg1.strategically-rothberger, ~arg2.gamma-space, result.gamma-space]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.CocountableExtension.gamma_iff
lean_proof: >-
  ⟨fun h ↦ TopologyByExample.SelectionPrinciples.OmegaGamma.left_of_sum (TopologyByExample.CocountableExtension.gamma_iff.mp h),
  fun h ↦ TopologyByExample.SelectionPrinciples.OmegaGamma.left_of_sum ((TopologyByExample.SelectionPrinciples.OmegaGamma.invariant (Homeomorph.sumComm X Y)).mp (TopologyByExample.CocountableExtension.gamma_iff.mp h)),
  fun h k ↦ TopologyByExample.CocountableExtension.gamma_iff.mpr (TopologyByExample.SelectionPrinciples.OmegaGamma.sum_strategic h k),
  fun h k ↦ TopologyByExample.CocountableExtension.gamma_iff.mpr ((TopologyByExample.SelectionPrinciples.OmegaGamma.invariant (Homeomorph.sumComm Y X)).mp (TopologyByExample.SelectionPrinciples.OmegaGamma.sum_strategic k h))⟩
---
## Statement

Let $X$ be nonempty. The [co-countable extension](../operators/cocountable-extension.md)
$C(X,N)$ has [the γ property](../properties/gamma-space.md)
if and only if the [sum](../operators/sum.md) $X\sqcup N$ has it.
In particular, both $X$ and $N$ must have the property. It
suffices that one has the property and the other is
[strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

The base together with one copy of $N$ is a closed copy of the sum,
so the forward direction follows from
[inheritance by closed subspaces](gamma-space-inducing-closed-range.md).

Suppose $S=X\sqcup N$ is a γ-space. It is
[ω-Rothberger](gamma-space-implies-omega-rothberger.md) and hence
ω-Lindelöf. For an open $\omega$-cover of the extension take the
[test map](cocountable-extension-omega-test.md) into $S\times\mathbb N$.
That product [has the γ property](product-countable-gamma-space.md).
Take distinct members of a γ-subcover of the test cover in sequence.
Pull them back and enlarge the preimages to members of the original
cover. Each point belongs to all but finitely many terms. All terms
are proper, so no term can repeat infinitely often, giving a γ-cover.

The assertions about the individual spaces follow from
[reflection to summands](sum-reflects-gamma-space.md) and
[preservation by a strategic summand](sum-strategic-gamma-space.md). $\blacksquare$
