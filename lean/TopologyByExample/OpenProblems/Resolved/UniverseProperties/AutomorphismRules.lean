/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
public import TopologyByExample.Theorems.TrivialAutomorphisms.Towers
import TopologyByExample.OpenProblems.Resolved.Helpers.OcaTrivial
import TopologyByExample.OpenProblems.Resolved.RemainderNontrivialUnderCH
import TopologyByExample.OpenProblems.Resolved.RemainderTrivialUnderOCA
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations

/-!
# Automorphisms of `P(ℕ)/Fin` and autohomeomorphisms of `ℕ*`

By Stone duality an automorphism of the sets of natural numbers modulo finite sets gives an
autohomeomorphism of `βℕ \ ℕ`. If the autohomeomorphism is trivial, then the automorphism is given
by preimages under a self-map of `ℕ`. So a nontrivial automorphism gives a nontrivial
autohomeomorphism. Conversely, if every automorphism is induced by a relation with finite rows, then
all autohomeomorphisms are trivial (`AutomorphismsInduced.tr`). The open colouring axiom
implies that all are trivial, and the continuum hypothesis gives a nontrivial one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample

open OpenProblems OpenProblems.Solutions OcaTrivial

namespace SetTheory.LiftsOrderAut

variable {Φ : Set ℕ → Set ℕ}

private theorem star_le (h : LiftsOrderAut Φ) {X Y : Set ℕ} :
    star X ⊆ star Y ↔ star (Φ X) ⊆ star (Φ Y) := by
  rw [Stone.star_subset_iff, Stone.star_subset_iff, h.le_iff]

private theorem star_surj (h : LiftsOrderAut Φ) (Y : Set ℕ) : ∃ X, star (Φ X) = star Y := by
  obtain ⟨X, hX⟩ := h.surj Y
  refine ⟨X, subset_antisymm ?_ ?_⟩ <;> rw [Stone.star_subset_iff] <;> refine hX.subset ?_
  · exact fun n hn h ↦ hn.2 (h.mp hn.1)
  · exact fun n hn h ↦ hn.2 (h.mpr hn.1)

private theorem star_inter (h : LiftsOrderAut Φ) (X Y : Set ℕ) :
    star (Φ (X ∩ Y)) = star (Φ X) ∩ star (Φ Y) := by
  refine subset_antisymm (subset_inter (h.star_le.mp ?_) (h.star_le.mp ?_)) ?_
  · exact Stone.star_inter X Y ▸ inter_subset_left
  · exact Stone.star_inter X Y ▸ inter_subset_right
  · obtain ⟨W, hW⟩ := h.star_surj (Φ X ∩ Φ Y)
    rw [Stone.star_inter] at hW
    rw [← hW, ← h.star_le, Stone.star_inter]
    exact subset_inter (h.star_le.mpr (hW ▸ inter_subset_left))
      (h.star_le.mpr (hW ▸ inter_subset_right))

private theorem star_compl (h : LiftsOrderAut Φ) (X : Set ℕ) :
    star (Φ Xᶜ) = (star (Φ X))ᶜ := by
  have he : star (Φ ∅) = ∅ := by
    obtain ⟨W, hW⟩ := h.star_surj ∅
    have h0 : star (∅ : Set ℕ) = ∅ := Stone.star_eq_empty_of_finite finite_empty
    exact subset_empty_iff.mp (h0 ▸ hW ▸ h.star_le.mp (h0 ▸ empty_subset _))
  obtain ⟨W, hW⟩ := h.star_surj (Φ X)ᶜ
  rw [Stone.star_compl] at hW
  have hdisj {A B : Set ℕ} (hAB : star (Φ (A ∩ B)) = ∅) : star A ⊆ star Bᶜ := by
    have h1 : star (A ∩ B) = ∅ := subset_empty_iff.mp <| by
      rw [← Stone.star_eq_empty_of_finite (finite_empty (α := ℕ)), h.star_le, hAB]
      exact empty_subset _
    rw [Stone.star_compl]
    rw [Stone.star_inter] at h1
    exact fun U hU hU' ↦ h1.subset ⟨hU, hU'⟩
  refine subset_antisymm (fun U hU hU' ↦ ?_) (hW ▸ h.star_le.mp (hdisj ?_))
  · have h1 : U ∈ star (Φ (Xᶜ ∩ X)) := h.star_inter Xᶜ X ▸ ⟨hU, hU'⟩
    rw [compl_inter_self, he] at h1
    exact h1
  · rw [h.star_inter, hW, compl_inter_self]

/-- The dual map of the automorphism. -/
private noncomputable def dual (h : LiftsOrderAut Φ) (U : BetaNatRemainder) :
    BetaNatRemainder := by
  have huniv : star (Φ univ) = univ := by
    obtain ⟨W, hW⟩ := h.star_surj univ
    rw [Stone.star_univ] at hW
    refine univ_subset_iff.mp (hW ▸ h.star_le.mp ?_)
    rw [Stone.star_univ]
    exact subset_univ _
  refine ⟨Ultrafilter.ofComplNotMemIff
    { sets := {X | U ∈ star (Φ X)}
      univ_sets := by rw [mem_ofPred_eq, huniv]; trivial
      sets_of_superset := fun {X Y} hX hXY ↦ h.star_le.mp
        (Stone.star_subset_iff.mpr (by rw [Set.sdiff_eq_empty.mpr hXY]; exact finite_empty)) hX
      inter_sets := fun {X Y} hX hY ↦ by
        rw [mem_ofPred_eq, h.star_inter]
        exact ⟨hX, hY⟩ } fun X ↦ ?_, ?_⟩
  · change U ∉ star (Φ Xᶜ) ↔ U ∈ star (Φ X)
    rw [h.star_compl, mem_compl_iff, not_not]
  · intro X hX
    have h1 : star univ ⊆ star X := Stone.star_subset_iff.mpr <| by
      simpa [← compl_eq_univ_sdiff] using hX
    exact h.star_le.mp h1 (huniv ▸ mem_univ U)

private theorem mem_dual (h : LiftsOrderAut Φ) {U : BetaNatRemainder} {X : Set ℕ} :
    h.dual U ∈ star X ↔ U ∈ star (Φ X) := Iff.rfl

private theorem ext_star {U V : BetaNatRemainder} (h : ∀ X, U ∈ star X ↔ V ∈ star X) : U = V :=
  Subtype.ext (Ultrafilter.ext h)

/-- An automorphism of the sets of natural numbers modulo finite sets is dual to an
autohomeomorphism of `βℕ \ ℕ`. -/
theorem exists_homeomorph (h : LiftsOrderAut Φ) :
    ∃ H : BetaNatRemainder ≃ₜ BetaNatRemainder, ∀ U X, X ∈ (H U).val ↔ Φ X ∈ U.val := by
  have := Stone.compactSpace_betaNatRemainder
  have hc : Continuous h.dual := by
    refine Continuous.subtype_mk (ultrafilterBasis_is_basis.continuous_iff.mpr ?_) _
    rintro _ ⟨X, rfl⟩
    exact (Stone.isClopen_star (Φ X)).isOpen
  have hinj : Function.Injective h.dual := fun U V hUV ↦ ext_star fun Y ↦ by
    obtain ⟨X, hX⟩ := h.star_surj Y
    rw [← hX, ← h.mem_dual, hUV, h.mem_dual]
  have hsurj : Function.Surjective h.dual := fun V ↦ by
    by_contra hV
    have hcl : IsClosed (range h.dual) := (isCompact_range hc).isClosed
    obtain ⟨O, hO, hOe⟩ := isOpen_induced_iff.mp hcl.isOpen_compl
    obtain ⟨_, ⟨X, rfl⟩, hVX, hXO⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open
      (show V.val ∈ O from hOe.symm.subset hV) hO
    have he : star (Φ X) = ∅ := eq_empty_iff_forall_notMem.mpr fun U hU ↦
      hOe.subset (show h.dual U ∈ _ from hXO (h.mem_dual.mpr hU)) ⟨U, rfl⟩
    have h1 := h.star_compl X
    have h2 : star X ⊆ star Xᶜ := h.star_le.mpr (he ▸ empty_subset _)
    rw [Stone.star_compl] at h2
    exact h2 hVX hVX
  exact ⟨(Equiv.ofBijective _ ⟨hinj, hsurj⟩).toHomeomorphOfIsInducing
    (hc.isClosedEmbedding hinj).isInducing, fun _ _ ↦ Iff.rfl⟩

end SetTheory.LiftsOrderAut

/-- A nontrivial automorphism of the sets of natural numbers modulo finite sets refutes the
triviality of all autohomeomorphisms of `ℕ*`. -/
theorem SetTheory.NontrivialAutomorphism.not_tr (h : SetTheory.NontrivialAutomorphism) :
    ¬ UniverseProperty.Tr := fun ht ↦ by
  obtain ⟨Φ, hΦ, hn⟩ := h
  obtain ⟨H, hH⟩ := hΦ.exists_homeomorph
  obtain ⟨g, hg⟩ := RemainderCH.exists_map_of_isTrivial (ht H)
  obtain ⟨X, hX⟩ := hn g
  have he : star (Φ X) = star (g ⁻¹' X) := Set.ext fun U ↦ by
    rw [Stone.mem_star, ← hH, hg, Ultrafilter.mem_map, Stone.mem_star]
  have h1 := Stone.star_subset_iff.mp he.subset
  have h2 := Stone.star_subset_iff.mp he.symm.subset
  refine hX ((h1.union h2).subset fun n hn ↦ ?_)
  by_cases hm : n ∈ Φ X
  · exact .inl ⟨hm, fun h ↦ hn ⟨fun _ ↦ h, fun _ ↦ hm⟩⟩
  · exact .inr ⟨by_contra fun h ↦ hn ⟨fun h' ↦ (hm h').elim, fun h' ↦ (h h').elim⟩, hm⟩

/-- The statement for transitive models, read in the universe, refutes the triviality of all
autohomeomorphisms of `ℕ*`. -/
theorem Forcing.NontrivialAutomorphismIn.not_tr
    (h : NontrivialAutomorphismIn (Set.univ : Set ZFSet.{0})) : ¬ UniverseProperty.Tr :=
  (univ_iff.mp h).not_tr

namespace TrivialAutomorphisms

/-- If the automorphisms of `P(ℕ)/Fin` are induced by relations with finite rows, then all
autohomeomorphisms of `βℕ \ ℕ` are trivial. -/
theorem AutomorphismsInduced.tr (h : AutomorphismsInduced) : UniverseProperty.Tr := fun g ↦
  let ⟨r, hr, hg⟩ := h _ (liftedAut_phiOf g)
  isTrivial_of_addMap g r hr hg

end TrivialAutomorphisms

namespace UniverseProperty

open UniversePrinciple

/-- Rule `oca => Tr`. -/
theorem OC_imp_Tr (h : OC) : Tr := Forcing.OCAZFC.trivial_autohomeo_of_oca h

/-- Rule `BN => ~Tr`. -/
theorem BN_imp_not_Tr (h : BN) : ¬Tr := fun ht ↦
  have ⟨g, hg⟩ := RemainderCH.exists_not_isTrivial_of_ch (BN_iff.mp h)
  hg (ht g)

end UniverseProperty

end TopologyByExample
