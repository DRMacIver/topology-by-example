/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Display
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Sufficiency of the mixed test

A row is either concentrated over finitely many labels or uses an
infinite member of the hit ideal. For the former, take an ultrafilter-small
selection in each requested fibre. For the latter, in fibre i take
one point for each of the first i rows which reaches that fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Alpha.Triple

open TopologyByExample.Alpha.Matrix SetTheory PowerMatrices

variable {m : Data} {p : Ultrafilter ℕ} {B H T : Set (Set ℕ)}

private theorem choose_label {A : Set D} (ha : A.Infinite) :
    ∃ i, (used A).Finite → (fibre A i).Infinite := by
  by_cases h : (used A).Finite
  · by_contra! hn
    apply ha
    have hf := h.biUnion fun i _ ↦ (hn i).2.image (Prod.mk i)
    apply hf.subset
    exact fun z hz ↦ mem_iUnion₂.mpr ⟨z.1, mem_image_of_mem _ hz, z.2, hz, rfl⟩
  exact ⟨0, fun hf ↦ (h hf).elim⟩

private theorem concentrated (hp : IsPPointUltrafilter p) (hc : Nested B H T)
    (s : ℕ → Set D) {M : Set ℕ} (hm : M ∈ H) :
    ∃ A, Allowed p B H T A ∧
      ∀ n i, i ∈ M → (fibre (s n) i).Infinite → (s n ∩ A).Infinite := by
  choose C hu ht using fun i ↦ thin_sections hp (fun n ↦ fibre (s n) i)
  let A := {z : D | z.1 ∈ M ∧ z.2 ∈ C z.1}
  refine ⟨A, of_no_large hc (hc.infinite.lower ?_ hm) ?_, fun n i hi hf ↦ ?_⟩
  · rintro _ ⟨z, hz, rfl⟩
    exact hz.1
  · exact fun i e ↦ hu i (Filter.mem_of_superset e fun _ h ↦ h.2)
  apply ((ht i n hf).image (Prod.mk_right_injective i).injOn).mono
  rintro _ ⟨k, hk, rfl⟩
  exact ⟨hk.1, hi, hk.2⟩

private theorem spread (hp : IsPPointUltrafilter p) (hc : Nested B H T)
    (s : ℕ → Set D) {L : Set ℕ} (hl : L ∈ T) :
    ∃ A, Allowed p B H T A ∧ ∀ n, (used (s n) ∩ L).Infinite → (s n ∩ A).Infinite := by
  have ex (i n) : ∃ k, i ∈ used (s n) → (i, k) ∈ s n := by
    by_cases h : i ∈ used (s n)
    · obtain ⟨k, hk⟩ := mem_used.mp h
      exact ⟨k, fun _ ↦ hk⟩
    exact ⟨0, fun he ↦ (h he).elim⟩
  choose f hf using ex
  let A := {z : D | z.1 ∈ L ∧ ∃ n ≤ z.1, f z.1 n = z.2}
  refine ⟨A, of_finite_many hp hc (finite_empty.subset ?_) (hc.hit.lower ?_ hl), fun n hn ↦ ?_⟩
  · intro i hi
    exact hi (((finite_Iic i).image (f i)).subset fun _ he ↦ he.2)
  · rintro _ ⟨z, hz, rfl⟩
    exact hz.1
  intro h
  apply hn
  apply ((finite_Iio n).union (h.image Prod.fst)).subset
  intro i he
  rcases lt_or_ge i n with hi | hi
  · exact .inl hi
  exact .inr ⟨(i, f i n), ⟨hf i n he.1, he.2, n, hi, rfl⟩, rfl⟩

/-- Every compatible infinite-intersection rule works in the model. -/
theorem Built.infiniteHits (h : Built m p B H T) (P : Set ℕ → Prop) (ht : Mixed H T P) :
    Timing.InfiniteHits (Timing.corner m) P := by
  intro s hs
  choose g hg using fun n ↦ choose_label (show (s n : Set D).Infinite from (hs n).2.1)
  obtain ⟨M, hm, L, hl, E, he, hw⟩ :=
    ht g (fun n ↦ used (s n)) fun n ↦ (h.allowed (hs n).2.2).hit
  obtain ⟨A, ha, hA⟩ := concentrated h.point h.nested s hm
  obtain ⟨C, hc, hC⟩ := spread h.point h.nested s hl
  refine ⟨E, (h.merge.row_iff hs (by simp)).mpr
    ⟨_, (h.bound _).mpr (ha.union h.nested hc), ?_⟩, he⟩
  intro n hn
  rcases hw n hn with ⟨hf, hm⟩ | hl
  · exact (hA n (g n) hm (hg n hf)).mono (inter_subset_inter Subset.rfl subset_union_left)
  exact (hC n hl).mono (inter_subset_inter Subset.rfl subset_union_right)

end TopologyByExample.Alpha.Triple
