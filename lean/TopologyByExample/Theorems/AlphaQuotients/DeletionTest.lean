/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.Nowhere
public import TopologyByExample.Theorems.AlphaQuotients.MADTest
import all TopologyByExample.Theorems.PairAlternativeAlpha
import all TopologyByExample.Theorems.AlphaInjection

/-!
# The deletion test for the Fréchet property

It suffices to check the fourth α-property after every countably
infinite deletion of tips. The test can fail dramatically even
on a compactified Ψ-space with the first α-property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

namespace Psi

open Orthogonal

variable {A B : Set (Set ℕ)} {T : Set ℕ}

/-- If α₄ survives deleting the tips indexed by a sequence, every
set meeting each deleted trace infinitely contains an infinite
set orthogonal to the entire original family. -/
theorem orthogonal_of_delete (ha : IsAlmostDisjointFamily A)
    {d : ℕ → Set ℕ} (hi : Injective d) (hd : ∀ n, d n ∈ A)
    (ht : ∀ n, (d n ∩ T).Infinite) (h : Space .four (OnePoint (PsiSpace (A \ range d)))) :
    ∃ Y ⊆ T, Y.Infinite ∧ Avoids A Y := by
  have hb : IsAlmostDisjointFamily (A \ range d) :=
    ⟨fun b h' ↦ ha.infinite_members b h'.1, ha.finite_inter.mono sdiff_subset⟩
  exact transversal_of_four ha ((space_iff hb).mp h) sdiff_subset hi
    (fun n ↦ ⟨hd n, fun hn ↦ hn.2 (mem_range_self n)⟩)
    (fun _ hz ↦ or_iff_not_imp_right.mpr fun hn ↦ ⟨hz, hn⟩) ht

/-- A compactified Ψ-space is Fréchet exactly when the fourth
α-property holds after deleting any countably infinite set of tips. -/
theorem frechet_iff_countable_deletion (ha : IsAlmostDisjointFamily A) :
    FrechetUrysohnSpace (OnePoint (PsiSpace A)) ↔
      ∀ D ⊆ A, D.Countable → D.Infinite → Space .four (OnePoint (PsiSpace (A \ D))) := by
  refine ⟨fun h _ _ _ _ ↦ (strong_subfamily ha h sdiff_subset).alphaFour, fun h ↦ ?_⟩
  apply (frechet_iff_nowhere ha).mpr
  intro T ht
  let r := (show (trace A T).Infinite from ht).natEmbedding _
  let d (n) := (r n).val
  have hi : Injective d := Subtype.val_injective.comp r.injective
  have hd (n) : d n ∈ A := (r n).property.1
  exact orthogonal_of_delete ha hi hd (fun n ↦ (r n).property.2)
    (h _ (range_subset_iff.mpr hd) (countable_range _) (infinite_range_of_injective hi))

/-- The α₄ test over all subfamilies is equivalent. -/
theorem frechet_iff_subfamily (ha : IsAlmostDisjointFamily A) :
    FrechetUrysohnSpace (OnePoint (PsiSpace A)) ↔
      ∀ B ⊆ A, Space .four (OnePoint (PsiSpace B)) :=
  ⟨fun h _ hs ↦ (strong_subfamily ha h hs).alphaFour,
    fun h ↦ (frechet_iff_countable_deletion ha).mpr fun _ _ _ _ ↦ h _ sdiff_subset⟩

open CardinalCharacteristics

/-- For a maximal almost disjoint family the original compactum
has α₁, but deleting *any* countably infinite subfamily destroys α₄. -/
theorem mad_deletion (hm : IsMADFamily A) :
    Space .one (OnePoint (PsiSpace A)) ∧
      ∀ D ⊆ A, D.Countable → D.Infinite → ¬Space .four (OnePoint (PsiSpace (A \ D))) := by
  have ha : TopologyByExample.IsAlmostDisjointFamily A :=
    ⟨hm.2.1.1, fun a ha' b hb h ↦ hm.2.1.2 a ha' b hb h⟩
  constructor
  · apply (space_iff ha).mpr
    apply space_iff_zero.mpr
    intro s hs _
    exact (unextendible hm (hs 0).2.1 ((converges_iff _ _).mp (hs 0).2.2)).elim
  intro D hd hc hi h
  have : Countable D := hc
  have : Infinite D := hi.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ D) := Cardinal.eq.mp (mk_nat.trans (mk_eq_aleph0 _).symm)
  let d := Subtype.val ∘ e
  have he : Injective d := Subtype.val_injective.comp e.injective
  have hd' (n) : d n ∈ A := hd (e n).property
  have hr : range d = D := by
    rw [show d = Subtype.val ∘ e from rfl, range_comp, e.surjective.range_eq,
      image_univ, Subtype.range_coe]
  rw [← hr] at h
  obtain ⟨Y, -, hy, hh⟩ := orthogonal_of_delete (T := univ) ha he hd'
    (fun n ↦ by simpa using ha.infinite_members _ (hd' n)) h
  exact unextendible hm hy hh

end Psi

end TopologyByExample.Alpha
