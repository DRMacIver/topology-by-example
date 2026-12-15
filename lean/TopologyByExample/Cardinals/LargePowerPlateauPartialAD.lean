/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerMarkedVec
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Prescribing cellularity in a Lindelöf subspace of the marked cube

Restricting a marked pair to at most one mark gives a closed subspace.
As with a partial Alexandroff duplicate, different allowed marks give
disjoint nonempty open sets. The earlier weight bound from the number
of permitted marks still applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set

namespace TopologyByExample.Cardinals

namespace MarkedCube

variable {I : Type} (A : Set (I → Bool))

/-- Restrict the permitted markings to the empty set or a singleton. -/
def singleMark : Set (carrier univ A) :=
  {p | (↑p.val.marks : Set (I → Bool)).Subsingleton}

theorem isClosed_singleMark : IsClosed (singleMark A) := by
  refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_)
  let U : Set (carrier univ A) := Subtype.val ⁻¹' basic p.val ∅ p.val.marks
  refine ⟨U, fun q hq hq' ↦ hp ?_, (isOpen_basic p.val _ _).preimage continuous_subtypeVal,
    mem_basic _ _ _⟩
  intro x hx y hy
  exact hq' ((hq.2 x hx).mp hx) ((hq.2 y hy).mp hy)

private theorem le_cellularity_singleMark : #A ≤ cellularity (singleMark A) := by
  classical
  let U (a : A) : Set (singleMark A) := {p | a.val ∈ p.val.val.marks}
  have hopen (a : A) : IsOpen (U a) := by
    refine isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_
    let f (q : singleMark A) := q.val.val
    have hf : Continuous f := continuous_subtypeVal.comp continuous_subtypeVal
    refine ⟨f ⁻¹' basic (f p) ∅ {a.val}, fun q hq ↦ ?_,
      (isOpen_basic _ _ _).preimage hf, mem_basic _ _ _⟩
    exact (hq.2 a.val (Finset.mem_singleton_self _)).mp hp
  have hn (a : A) : (U a).Nonempty := by
    let p : carrier univ A := ⟨⟨{a.val}, {a.val}, Finset.Subset.refl _⟩,
      by simp [carrier, a.property]⟩
    have hp : p ∈ singleMark A := by simp [singleMark, p]
    exact ⟨⟨p, hp⟩, Finset.mem_singleton_self _⟩
  have he {a b : A} {p : singleMark A} (ha : p ∈ U a) (hb : p ∈ U b) : a = b :=
    Subtype.ext (p.property ha hb)
  have hi : Function.Injective U := by
    intro a b h
    obtain ⟨p, hp⟩ := hn a
    exact he hp (h ▸ hp)
  rw [← mk_range_eq U hi]
  apply mk_le_cellularity
  · rintro _ ⟨a, rfl⟩
    exact ⟨hopen a, hn a⟩
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
    exact disjoint_left.mpr fun p ha hb ↦ hne (congrArg U (he ha hb))

/-- Prescribed cellularity up to the full size of a cube, keeping the space Lindelöf. -/
theorem vec_singleMark [Infinite I] (hIA : #I ≤ #A) :
    classicSixVec (singleMark A ⊕ FortCard #I) = ![#A, #A, #A, ℵ₀, #I, 2 ^ #I] := by
  have hI := aleph0_le_mk I
  have : LindelofSpace (Point I) := lindelofDegree_eq_aleph0_iff.mp (lindelof_eq I)
  have : LindelofSpace (carrier univ A) :=
    isLindelof_iff_lindelofSpace.mp (isClosed_carrier isClosed_univ A).isLindelof
  have hL := lindelofDegree_eq_aleph0_iff.mpr
    (isLindelof_iff_lindelofSpace.mp (isClosed_singleMark A).isLindelof)
  have hw := (weight_subtype_le (singleMark A)).trans (weight_le univ A hIA)
  have hc := le_cellularity_singleMark A
  have hχ := (character_subtype_le (singleMark A)).trans (character_le univ A)
  have hcd := cellularity_le_density (singleMark A)
  have hdw := density_le_weight (singleMark A)
  have hC := le_antisymm ((hcd.trans hdw).trans hw) hc
  have hD := le_antisymm (hdw.trans hw) (hc.trans hcd)
  have hW := le_antisymm hw ((hc.trans hcd).trans hdw)
  have hm : #(I → Bool) = 2 ^ #I := by rw [mk_arrow, lift_id, lift_id, mk_bool]
  have hcard : card (singleMark A) = 2 ^ #I := by
    have : Infinite (univ : Set (I → Bool)) := aleph0_le_mk_iff.mp (by
      rw [mk_univ, hm]; exact hI.trans (cantor _).le)
    refine le_antisymm ((max_le_max le_rfl (mk_set_le (singleMark A))).trans ?_) ?_
    · change card (carrier univ A) ≤ _
      rw [card_eq univ A, mk_univ, hm]
    · let g (x : I → Bool) : singleMark A :=
        ⟨⟨⟨{x}, ∅, Finset.empty_subset _⟩, by simp [carrier]⟩, by simp [singleMark]⟩
      refine hm.ge.trans ((mk_le_of_injective (f := g) ?_).trans (mk_le_card _))
      exact fun _ _ h ↦ Finset.singleton_injective
        (congrArg (fun p : singleMark A ↦ p.val.val.support) h)
  ext i
  fin_cases i <;> simp [classicSixVec, cellularity_sum, density_sum, weight_sum, lindelofDegree_sum,
    character_sum, card_sum, FortCard.cellularity_eq hI, FortCard.density_eq hI,
    FortCard.weight_eq hI, FortCard.lindelofDegree_eq, FortCard.character_eq hI,
    FortCard.card_eq hI, hC, hD, hW, hL, max_eq_right hχ, hcard,
    max_eq_left hIA, max_eq_left (cantor #I).le]

end MarkedCube

/-- The partial duplicate vector for a prescribed number of disjoint open sets. -/
theorem exists_plateauPartialAD {θ μ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ) (_hc : θ ≤ 𝔠)
    (hμ : θ < μ) (hs : μ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, μ, μ, ℵ₀, θ, 2 ^ θ] := by
  have : Infinite θ.out := aleph0_le_mk_iff.mp (hθ.trans_eq (mk_out θ).symm)
  have hm : #(θ.out → Bool) = 2 ^ θ := by rw [mk_arrow, lift_id, lift_id, mk_bool, mk_out]
  obtain ⟨A, hA⟩ := le_mk_iff_exists_set.mp (hs.trans_eq hm.symm)
  have hi : #θ.out ≤ #A := by rw [mk_out, hA]; exact hμ.le
  have : Infinite (FortCard #θ.out) := FortCard.infinite (aleph0_le_mk _)
  refine ⟨MarkedCube.singleMark A ⊕ FortCard #θ.out, inferInstance, inferInstance,
    inferInstance, ?_⟩
  rw [MarkedCube.vec_singleMark A hi, hA, mk_out]

assert_standard_axioms exists_plateauPartialAD

end TopologyByExample.Cardinals
