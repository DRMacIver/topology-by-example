/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScott.Compactum

/-!
# Countable sets in the space of observations

Outside the embedded compact space every ideal is countable. A single
open set separates the embedded space from any countable set of these
other points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Alpha.SpectralModel

open Record

variable {X : Type*} {T : OmegaOne → Set X} {I : Model T}

/-- The labels mentioned by an ideal of observations. -/
def pool (I : Model T) := ⋃ a ∈ (I : Set (Record T)), a.scope.labels

/-- Every recorded label belongs to the pool. -/
theorem labels_subset_pool {a : Record T} (ha : a ∈ I) : a.scope.labels ⊆ pool I :=
  fun _ hb ↦ mem_iUnion₂.mpr ⟨a, ha, hb⟩

/-- Finitely many labels in the pool occur together. -/
theorem finite_record {F : Set OmegaOne} (hf : F.Finite) (h : F ⊆ pool I) :
    ∃ a ∈ I, F ⊆ a.scope.labels := by
  induction F, hf using Set.Finite.induction_on with
  | empty =>
    obtain ⟨a, ha⟩ := I.nonempty
    exact ⟨a, ha, empty_subset _⟩
  | @insert i F _ _ ih =>
    obtain ⟨a, ha, hi⟩ := mem_iUnion₂.mp (h (mem_insert i F))
    obtain ⟨b, hb, hf⟩ := ih ((subset_insert i F).trans h)
    obtain ⟨c, hc, hac, hbc⟩ := I.directed a ha b hb
    exact ⟨c, hc, insert_subset (labels_mono hac hi) (hf.trans (labels_mono hbc))⟩

/-- Large pools force unbounded levels of observation. -/
theorem high (hu : ¬(pool I).Countable) (n : ℕ) : ∃ b ∈ I, n ≤ b.scope.level := by
  have hi : (pool I).Infinite := fun h ↦ hu h.countable
  obtain ⟨F, hf, hfin, hn⟩ := hi.exists_subset_ncard_eq n
  obtain ⟨b, hb, hs⟩ := finite_record hfin hf
  exact ⟨b, hb, hn.symm.le.trans ((ncard_le_ncard hs b.scope.finite).trans b.scope.size)⟩

/-- An ideal mentioning uncountably many labels observes every label. -/
theorem pool_all (hu : ¬(pool I).Countable) : pool I = univ := by
  refine eq_univ_of_forall fun i ↦ ?_
  obtain ⟨j, hj, hj'⟩ := not_subset.mp (show ¬pool I ⊆ Iic i from fun h ↦
    hu ((OmegaOne.countable_Iic i).mono h))
  obtain ⟨a, ha, hja⟩ := mem_iUnion₂.mp hj
  obtain ⟨n, hn⟩ := (Window.good j).covers i (lt_of_not_ge hj')
  obtain ⟨b, hb, hnb⟩ := high hu n
  obtain ⟨c, hc, hac, hbc⟩ := I.directed a ha b hb
  exact labels_subset_pool hc (c.scope.closed _ (labels_mono hac hja)
    ((Window.good j).mono (hnb.trans (Scope.level_mono (scope_mono hbc))) hn))

variable [TopologicalSpace X] [CompactSpace X]

/-- Ideals with uncountably many labels come from points of the compactum. -/
theorem in_image (hc : ∀ i, IsClopen (T i)) (hu : ¬(pool I).Countable) :
    I ∈ range (encode T) := by
  obtain ⟨x, hx⟩ := exists_extension hc I
  refine ⟨x, le_antisymm ?_ hx⟩
  intro a ha
  obtain ⟨b, hb, hs⟩ := finite_record a.scope.finite (by rw [pool_all hu]; exact subset_univ _)
  obtain ⟨c, hc, hn⟩ := high hu a.scope.level
  obtain ⟨d, hd, hbd, hcd⟩ := I.directed _ hb _ hc
  exact I.lower (le_of_mem (mem_encode.mp ha) (mem_encode.mp (hx hd))
    ⟨hs.trans (labels_mono hbd), hn.trans (Scope.level_mono (scope_mono hcd))⟩) hd

/-- The only possible points of uncountable character are in the image. -/
theorem countable_away (hc : ∀ i, IsClopen (T i)) (hne : I ∉ range (encode T)) :
    (𝓝 I).IsCountablyGenerated := by
  have hu : (pool I).Countable := by_contra fun h ↦ hne (in_image hc h)
  have hI : (I : Set (Record T)).Countable :=
    (countable_records hu T).mono (fun _ ha ↦ labels_subset_pool ha)
  have : Countable I := hI.to_subtype
  exact (basis I).isCountablyGenerated

/-- An open set containing the whole image avoids any prescribed countable
set outside it. -/
theorem separates_countable (hc : ∀ i, IsClopen (T i)) {A : Set (Model T)}
    (ha : A.Countable) :
    ∃ U, IsOpen U ∧ range (encode T) ⊆ U ∧ A ∩ U ⊆ range (encode T) := by
  let B := A \ range (encode T)
  have hb : B.Countable := ha.mono sdiff_subset
  have hu : (⋃ I ∈ B, pool I).Countable :=
    hb.biUnion fun _ hh ↦ by_contra fun h ↦ hh.2 (in_image hc h)
  obtain ⟨i, hi⟩ := ne_univ_iff_exists_notMem _ |>.mp
    (show (⋃ I ∈ B, pool I) ≠ univ from fun h ↦ not_countable_univ (h ▸ hu))
  refine ⟨{I | i ∈ pool I}, ?_, ?_, ?_⟩
  · intro I h
    obtain ⟨a, ha, hia⟩ := mem_iUnion₂.mp h
    exact ⟨a, ha, fun J hj ↦ labels_subset_pool (I := J) hj hia⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨s, hs⟩ := Scope.visible i
    exact labels_subset_pool (read_mem T x s) hs
  rintro I ⟨hia, hiu⟩
  exact by_contra fun hn ↦ hi (mem_iUnion₂.mpr ⟨I, ⟨hia, hn⟩, hiu⟩)

end TopologyByExample.Alpha.SpectralModel
