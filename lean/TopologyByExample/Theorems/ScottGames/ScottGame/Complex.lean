/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.CountableSets
public import TopologyByExample.Spaces.CccComplexSpace

/-!
# The Corson compacta associated with a failed cover

The complexes of finite sets allowed a little above a given threshold
satisfy the project's countable chain condition. At each higher
threshold one even has an infinite subfamily with a common extension
in the associated Corson compactum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame

open SequentialScott.Tokens CorsonCcc

namespace CoverFamilies

variable {H : CoverFamilies} {E : Set OmegaOne} {s : ℚ}

/-- Compactness of each level expressed using finite subsets. -/
theorem of_finite (h : ∀ F : Finset OmegaOne, ↑F ⊆ E → H.allow s ↑F) : H.allow s E := by
  classical
  let f := Ultrafilter.of (atTop : Filter (Finset E))
  let g (F : Finset E) := F.image Subtype.val
  apply H.restrict le_rfl _ (H.limit f (fun F ↦ ↑(g F)) fun i ↦ h (g i) (by
    intro a ha
    obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp ha
    exact b.property))
  intro a ha
  let b : E := ⟨a, ha⟩
  exact ((eventually_ge_atTop ({b} : Finset E)).filter_mono
    (Ultrafilter.of_le _)).mono fun _ h ↦ Finset.mem_image.mpr
      ⟨b, h (Finset.mem_singleton_self b), rfl⟩

/-- The finite sets allowed with a strictly positive margin. -/
def faces (H : CoverFamilies) (s : ℚ) : Set (Finset OmegaOne) :=
  {F | ∃ t, s < t ∧ H.allow t ↑F}

theorem below {b : CccComplexSpace (H.faces s)} : H.allow s {i | b.val i = true} := by
  apply of_finite
  intro F hF
  obtain ⟨t, ht, hh⟩ := b.property F (fun _ hi ↦ hF hi)
  exact H.restrict ht.le Subset.rfl hh

theorem complex (hs : ∀ t D, H.allow t D → D.Countable) (s : ℚ) :
    IsCccComplex (H.faces s) where
  hereditary := by
    rintro F G ⟨t, ht, hg⟩ h
    exact ⟨t, ht, H.restrict le_rfl h hg⟩
  singleton_mem a := ⟨s + 1, by simp, by simpa using H.one (s + 1) a⟩
  countable_of_homogeneous B hb := by
    apply hs s B
    apply of_finite
    intro F hF
    obtain ⟨_, ht, h⟩ := hb F hF
    exact H.restrict ht.le Subset.rfl h
  ccc := by
    classical
    intro A ha hn
    have : ∃ t : ℚ, s < t ∧ {F ∈ A | H.allow t ↑F}.Infinite := by
      by_contra! he
      have h : A ⊆ ⋃ t : {t : ℚ // s < t}, {F ∈ A | H.allow t.val ↑F} := by
        intro F hF
        obtain ⟨t, ht, hh⟩ := ha hF
        exact mem_iUnion.mpr ⟨⟨t, ht⟩, hF, hh⟩
      exact hn ((countable_iUnion fun t ↦ (he _ t.property).countable).mono h)
    obtain ⟨t, ht, hi⟩ := this
    obtain ⟨u, hu, hu'⟩ := exists_between ht
    let e := hi.natEmbedding _
    obtain ⟨T, _, hi', hT⟩ := H.thin hu' (fun n ↦ ↑(e n).val)
      (fun n ↦ (e n).property.2) univ infinite_univ
    obtain ⟨i, hti⟩ := hi'.nonempty
    obtain ⟨j, htj, hne⟩ := hi'.exists_gt i
    refine ⟨(e i).val, (e i).property.1, (e j).val, (e j).property.1,
      fun h ↦ hne.ne (e.injective (Subtype.ext h)), (e i).val ∪ (e j).val,
      ⟨u, hu, H.restrict le_rfl ?_ hT⟩, Finset.subset_union_left, Finset.subset_union_right⟩
    rw [Finset.coe_union]
    exact union_subset (subset_iUnion₂_of_subset i hti Subset.rfl)
      (subset_iUnion₂_of_subset j htj Subset.rfl)

end CoverFamilies

theorem ccc_complex_of_failure (h : ¬Sobriety) : ExistsCccComplex := by
  obtain ⟨H, hs⟩ := failure_iff_sparse.mp h
  exact ⟨OmegaOne, H.faces 0, inferInstance, CoverFamilies.complex hs 0⟩

theorem corson_of_failure (h : ¬Sobriety) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      CorsonCompactSpace X ∧ TopologicalCcc X ∧ ¬ MetrizableSpace X :=
  existsCccComplex_iff_not_metrizableSpace.mp (ccc_complex_of_failure h)

end TopologyByExample.ScottGame
