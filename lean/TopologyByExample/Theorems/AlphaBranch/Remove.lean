/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.OpenCollapse
public import TopologyByExample.Theorems.AlphaRigidity.Boundary
import all TopologyByExample.Spaces.PsiPartitions
import all TopologyByExample.Spaces.TinyBundle007

/-!
# Delete traces by collapsing their tips to infinity

A subfamily of an almost disjoint family gives an open subspace
of its Ψ-space. The induced quotient on the compactifications has
just one possible nontrivial fibre. Deleting countably infinitely
many traces makes this fibre a convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Topology TopologicalSpace OnePoint
open Cardinal hiding univ

namespace TopologyByExample.PsiPartitions.Data

open PsiSpace

variable {I J : Type} {A : Data I} {B : Data J} (h : range B.trace ⊆ range A.trace)

/-- The inclusion of the Ψ-space of a subfamily. -/
def inclusion : B.Space → A.Space
  | nat n => nat n
  | point b => point ⟨b.val, h b.property⟩

/-- The inclusion of the subfamily is an open embedding. -/
theorem openEmbedding_inclusion : IsOpenEmbedding (inclusion h) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ hu b hb ↦ hu ⟨_, h b.property⟩ hb) ?_ ?_
  · intro x y he
    cases x <;> cases y <;> simp only [inclusion, nat.injEq, point.injEq] at he
    · exact congrArg nat he
    · contradiction
    · contradiction
    exact congrArg point (Subtype.ext (congrArg
      (Subtype.val : range A.trace → Set ℕ) he))
  intro U hu a ha
  obtain ⟨z, hz, he⟩ := ha
  cases z with
  | nat n => contradiction
  | point b =>
    obtain rfl : (⟨b.val, h b.property⟩ : range A.trace) = a := point.inj he
    exact (hu b hz).subset fun n hn ↦ ⟨hn.1, fun h' ↦ hn.2 ⟨nat n, h', rfl⟩⟩

/-- The indices whose tips have been deleted. -/
def removed (A : Data I) (B : Data J) := {i | A.trace i ∉ range B.trace}

/-- The deleted tips are exactly the complement of the open inclusion. -/
theorem complement_inclusion : (range (inclusion h))ᶜ = A.tip '' A.removed B := by
  ext z
  constructor
  · intro hz
    rcases A.cases_space z with ⟨n, rfl⟩ | ⟨i, rfl⟩
    · exact (hz ⟨nat n, rfl⟩).elim
    exact ⟨i, fun hi ↦ hz ⟨point ⟨_, hi⟩, rfl⟩, rfl⟩
  rintro ⟨i, hi, rfl⟩ ⟨z, hz⟩
  cases z with
  | nat n => contradiction
  | point b =>
    have he : b.val = A.trace i := congrArg Subtype.val (point.inj hz)
    exact hi (he ▸ b.property)

/-- The quotient obtained by collapsing the removed tips and infinity. -/
def removeTips : A.compactum → B.compactum := OpenCollapse.collapse (inclusion h)

/-- Every compactified Ψ-space maps continuously onto the compactification
for each subfamily. -/
theorem removeTips_continuous : Continuous (removeTips h) := by
  have : T2Space A.Space := A.t2Space
  exact OpenCollapse.continuous (openEmbedding_inclusion h)

/-- The map is surjective. -/
theorem removeTips_surjective : Surjective (removeTips h) :=
  OpenCollapse.surjective (openEmbedding_inclusion h).injective

/-- No point other than infinity can have a nontrivial fibre. -/
theorem removeTips_singletons (y : B.compactum) (hy : y ≠ ∞) :
    ∃ z, removeTips h ⁻¹' {y} = {z} := by
  cases y using OnePoint.rec with
  | infty => contradiction
  | coe y =>
    exact ⟨↑(inclusion h y), Set.ext fun _ ↦
      OpenCollapse.eq_coe_iff (openEmbedding_inclusion h).injective⟩

/-- When countably infinitely many traces are removed, the exceptional
fibre is a copy of the ordinary convergent sequence. -/
theorem removeTips_exceptional (hc : (A.removed B).Countable) (hi : (A.removed B).Infinite) :
    Nonempty (OnePoint ℕ ≃ₜ ↥(removeTips h ⁻¹' {∞})) := by
  have : T2Space A.Space := A.t2Space
  have := hc.to_subtype
  have := hi.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ A.removed B) :=
    Cardinal.eq.mp (mk_nat.trans (mk_eq_aleph0 _).symm)
  let f := Subtype.val ∘ e
  have he : IsClosedEmbedding (A.tip ∘ f) := by
    refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
      ⟨continuous_of_discreteTopology, A.injective_tip.comp
        (Subtype.val_injective.comp e.injective), fun S _ ↦ ?_⟩
    rw [image_comp]
    exact A.isClosed_tips _
  apply OpenCollapse.exceptional he
  rw [complement_inclusion, range_comp, show range f = A.removed B from ?_]
  rw [show f = Subtype.val ∘ e from rfl, range_comp, e.surjective.range_eq,
    image_univ, Subtype.range_coe]

end TopologyByExample.PsiPartitions.Data
