/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.PrefixApprox

/-!
# Near-homeomorphism of projections with countably many factors

If each factor separately can be absorbed with arbitrary precision then
all can be absorbed simultaneously. The finite-stage maps are onto, and
the limit is a closed embedding with dense image.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.Banach.Shrinking

variable {X : Type*} [MetricSpace X] {Y : ℕ → Type*} [∀ i, MetricSpace (Y i)]

namespace PrefixMap

attribute [local instance] productMetric

/-- Maps depending on an initial segment of arbitrary finite length. -/
def Encodes (f : X × (∀ i, Y i) → X) : Prop := ∃ n, ∃ p : PrefixMap X Y n, f = p.f

theorem canApproximate (h : ∀ i, IsNearHomeomorphism (@Prod.fst X (Y i))) :
    CanApproximate (Encodes (X := X) (Y := Y)) := by
  rintro _ ⟨n, p, rfl⟩ U ho hd ε he
  obtain ⟨k, hk⟩ := exists_atScale (X := X) (Y := Y) he
  obtain ⟨q, hq⟩ := p.extend_to h (le_max_left n k) ho hd
  exact ⟨q.f, ⟨_, q, rfl⟩, q.cont, hq, hk _ (le_max_right n k) q⟩

variable [CompleteSpace X] [∀ i, CompleteSpace (Y i)] [∀ i, Nonempty (Y i)]

/-- Countably many successive near-homeomorphic projections can be
combined in one near-homeomorphism. -/
theorem near_fst_pi (h : ∀ i, IsNearHomeomorphism (@Prod.fst X (Y i))) :
    IsNearHomeomorphism (@Prod.fst X (∀ i, Y i)) := by
  intro U ho hd
  let y (i) := Classical.arbitrary (Y i)
  have hp : Encodes (@Prod.fst X (∀ i, Y i)) := ⟨0, first y, rfl⟩
  obtain ⟨g, hg, hm, a, ha, ht⟩ := (canApproximate h).exists_isClosedEmbedding hp
    continuous_fst ho hd
  have hden : DenseRange g := Frechet.denseRange_of_uniform_limit ht fun n ↦ by
    obtain ⟨_, p, he⟩ := ha n
    rw [he]
    exact p.right.surjective.denseRange
  have hsurj : Function.Surjective g := fun x ↦
    show x ∈ range g from closure_minimal (Subset.refl _) hg.isClosed_range (hden x)
  exact ⟨hg.isEmbedding.toHomeomorphOfSurjective hsurj, hm⟩

end PrefixMap

end TopologyByExample.Banach.Shrinking
