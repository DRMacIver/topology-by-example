/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalCorner
public import TopologyByExample.Theorems.CompletelyBaire

/-!
# Complete Baireness of the ordinal rectangle with its upper corner

A monotone subsequence of a sequence in the rectangle tends to the pair
of its coordinate suprema. This provides upper bounds in closed sets for
the points chosen from finitely many dense opens at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalCorner

open RankedP

private theorem axis_limit {A : Type} [LinearOrder A] [WellFoundedLT A] {u : ℕ → A}
    (hm : Monotone u) (hb : ∃ b, ∀ n, u n < b) :
    ∃ t, (∀ n, u n ≤ t) ∧ Tendsto (fun n ↦ atVal (u n)) atTop (𝓝 (atVal t)) := by
  obtain ⟨b, hb⟩ := hb
  obtain ⟨t, ht, hmin⟩ := wellFounded_lt.has_min {z | ∀ n, u n ≤ z}
    ⟨b, fun n ↦ (hb n).le⟩
  refine ⟨t, ht, tendsto_def.mpr fun U hu ↦ ?_⟩
  rcases IsUpper.exists_Ioi_subset_of_mem_nhds hu with ⟨y, hy, hs⟩ | he
  · have hn : y ≠ last A := fun h ↦ (atVal_lt_last t).not_ge (h ▸ hy.le)
    obtain ⟨a, rfl⟩ := (last_or_val y).resolve_left hn
    obtain ⟨n, h⟩ : ∃ n, a < u n := by
      by_contra! h
      exact hmin a h (atVal_lt.mp hy)
    filter_upwards [eventually_ge_atTop n] with m hnm
    exact hs (atVal_lt.mpr (h.trans_le (hm hnm)))
  rw [he, preimage_univ]
  exact univ_mem

private theorem bound_subseq {F : Set Space} (hf : IsClosed F) (u : ℕ → F) :
    ∃ x : F, ∀ n, ∃ m ≥ n, u m ≤ x := by
  by_cases h : corner ∈ F
  · refine ⟨⟨corner, h⟩, fun n ↦ ⟨n, le_rfl, ?_⟩⟩
    exact ⟨show WithUpper.ofUpper (u n).val.val.1 ≤ ⊤ from le_top,
      show WithUpper.ofUpper (u n).val.val.2 ≤ ⊤ from le_top⟩
  choose a b he using fun n ↦ of_ne_corner (show (u n).val ≠ corner from
    fun hn ↦ h (hn ▸ (u n).property))
  obtain ⟨g, hg⟩ := (wellQuasiOrdered_le (α := OmegaOne × Height)).exists_monotone_subseq
    (fun n ↦ (a n, b n))
  obtain ⟨r, hr, htr⟩ := axis_limit (u := a ∘ g) (fun i j h ↦ (hg i j h).1)
    (bound_countable _)
  obtain ⟨s, hs, hts⟩ := axis_limit (u := b ∘ g) (fun i j h ↦ (hg i j h).2)
    (bound_height (mk_le_aleph0.trans aleph0_le_continuum) _)
  have hlim : Tendsto (fun n ↦ point (a (g n)) (b (g n))) atTop (𝓝 (point r s)) :=
    tendsto_subtype_rng.mpr (htr.prodMk_nhds hts)
  have hx : point r s ∈ F := hf.mem_of_tendsto hlim
    (Eventually.of_forall fun n ↦ he (g n) ▸ (u (g n)).property)
  refine ⟨⟨point r s, hx⟩, fun n ↦ ⟨g n, g.strictMono.id_le n, ?_⟩⟩
  change (u (g n)).val ≤ point r s
  rw [he]
  exact ⟨atVal_le.mpr (hr n), atVal_le.mpr (hs n)⟩

private theorem prefix_inter {X : Type} [TopologicalSpace X] {U : Set X} (hu : IsOpen U)
    (hn : U.Nonempty) {V : ℕ → Set X} (ho : ∀ n, IsOpen (V n)) (hd : ∀ n, Dense (V n))
    (n : ℕ) : ∃ x ∈ U, ∀ i ≤ n, x ∈ V i := by
  induction n with
  | zero =>
    obtain ⟨x, hx, hv⟩ := (hd 0).inter_open_nonempty U hu hn
    exact ⟨x, hx, fun i hi ↦ (Nat.eq_zero_of_le_zero hi).symm ▸ hv⟩
  | succ n ih =>
    obtain ⟨x, hx, hv⟩ := ih
    let B := U ∩ ⋂ i ∈ Finset.range (n+1), V i
    have hb : IsOpen B := hu.inter (isOpen_biInter_finset fun i _ ↦ ho i)
    obtain ⟨y, ⟨hy, ht⟩, hw⟩ := (hd (n+1)).inter_open_nonempty B hb
      ⟨x, hx, mem_iInter₂.mpr fun i hi ↦ hv i (Nat.le_of_lt_succ (Finset.mem_range.mp hi))⟩
    refine ⟨y, hy, fun i hi ↦ ?_⟩
    rcases hi.eq_or_lt with rfl | h
    · exact hw
    exact mem_iInter₂.mp ht i (Finset.mem_range.mpr h)

/-- Every closed subspace is Baire. -/
theorem completelyBaire : CompletelyBaire Space := by
  intro F hf
  have upper {U : Set F} (hu : IsOpen U) : IsUpperSet U := by
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
    exact fun _ _ h hx ↦ prod_upper hv h hx
  constructor
  intro V ho hd
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  choose u hm hv using prefix_inter hu hn ho hd
  obtain ⟨x, hx⟩ := bound_subseq hf u
  obtain ⟨i, -, hi⟩ := hx 0
  refine ⟨x, upper hu hi (hm i), mem_iInter.mpr fun n ↦ ?_⟩
  obtain ⟨j, hj, ht⟩ := hx n
  exact upper (ho n) ht (hv j n hj)

end TopologyByExample.OrdinalCorner
