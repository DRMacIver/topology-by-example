/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Network
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.Transversal.Network
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaCsNetwork

/-!
# A single thinning for all partial transversals

Make row i homogeneous in the first i + 1 members of a countable
cs*-network. On any set of indices admitting a convergent transversal,
the union of the corresponding thinned rows converges. In particular
all three row ideals agree on this thinning.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha.Transversal

variable {X : Type*} {s : ℕ → Set X}

private theorem homogeneous {S : Set X} (hs : S.Infinite) (v : ℕ → Set X) (i : ℕ) :
    ∃ T ⊆ S, T.Infinite ∧ ∀ j < i, T ⊆ v j ∨ Disjoint T (v j) := by
  induction i with
  | zero => exact ⟨S, Subset.rfl, hs, by simp⟩
  | succ i ih =>
    obtain ⟨T, ht, hi, hh⟩ := ih
    have ex : ∃ R ⊆ T, R.Infinite ∧ (R ⊆ v i ∨ Disjoint R (v i)) := by
      by_cases hin : (T ∩ v i).Infinite
      · exact ⟨_, inter_subset_left, hin, .inl inter_subset_right⟩
      exact ⟨T \ v i, sdiff_subset, (hi.sdiff (not_infinite.mp hin)).mono
        (fun z (hz : z ∈ T \ (T ∩ v i)) ↦ ⟨hz.1, fun hm ↦ hz.2 ⟨hz.1, hm⟩⟩),
        .inr disjoint_sdiff_left⟩
    obtain ⟨R, hr, hin, he⟩ := ex
    refine ⟨R, hr.trans ht, hin, fun j hj ↦ ?_⟩
    rcases (Nat.le_of_lt_succ hj).eq_or_lt with rfl | hlt
    · exact he
    exact (hh j hlt).imp hr.trans fun hd ↦ hd.mono_left hr

variable [TopologicalSpace X] {x : X} {D : Set X} {L : Set (Set X)}

/-- Simultaneous uniformisation. After thinning once, a convergent
transversal through any subfamily forces convergence of its union. -/
theorem NetworkOn.uniform (hw : NetworkOn x D L) (hl : L.Countable)
    (hs : Rows x s) (hd : Pairwise (Disjoint on s)) (her : ∀ i, s i ⊆ D) :
    ∃ t : ℕ → Set X, (∀ i, t i ⊆ s i) ∧ (∀ i, (t i).Infinite) ∧
      ∀ I ∈ rowIdeal .hit x t, Converges x (⋃ i ∈ I, t i) := by
  obtain ⟨v, he⟩ := (hl.insert ∅).exists_eq_range (insert_nonempty _ _)
  choose t ht hi hh using fun i ↦ homogeneous (hs i).2.1 v i
  refine ⟨t, ht, hi, ?_⟩
  rintro I ⟨A, ha, hm⟩ U hu
  obtain ⟨V, hvu, hv, hx⟩ := mem_nhds_iff.mp hu
  let J := {i ∈ I | ¬ t i ⊆ V}
  suffices J.Finite by
    refine (this.biUnion (t := fun i ↦ s i \ U) fun i _ ↦ (hs i).2.2 _ hu).subset ?_
    rintro z ⟨hz, hn⟩
    obtain ⟨i, him, hzi⟩ := mem_iUnion₂.mp hz
    exact mem_iUnion₂.mpr ⟨i, ⟨him, fun h ↦ hn (hvu (h hzi))⟩, ht i hzi, hn⟩
  by_contra hin
  have : Infinite J := Set.Infinite.to_subtype hin
  choose a hat haa using fun i : J ↦ show (t i ∩ A).Nonempty from hm i i.property.1
  have hai : Injective a := by
    intro i j hij
    apply Subtype.ext
    by_contra hn
    exact disjoint_left.mp (hd hn) (ht i (hat i)) (hij.symm ▸ ht j (hat j))
  obtain ⟨W, hW, hwv, hit⟩ := hw V hv hx (range a)
    (range_subset_iff.mpr fun i ↦ her i (ht i (hat i))) (infinite_range_of_injective hai)
    (ha.subset (range_subset_iff.mpr haa))
  obtain ⟨j, rfl⟩ := show W ∈ range v from he ▸ mem_insert_of_mem _ hW
  have hinj : Injective (Subtype.val : J → ℕ) := Subtype.val_injective
  refine hit ((((finite_Iic j).preimage hinj.injOn).image a).subset ?_)
  rintro _ ⟨hz, i, rfl⟩
  refine ⟨i, show i.val ≤ j from le_of_not_gt fun hlt ↦ ?_, rfl⟩
  exact (hh i j hlt).elim (fun h ↦ i.property.2 (h.trans hwv))
    fun h ↦ disjoint_left.mp h (hat i) hz

/-- On the same thinning the three row ideals are equal. -/
theorem NetworkOn.coincide (hw : NetworkOn x D L) (hl : L.Countable)
    (hs : Rows x s) (hd : Pairwise (Disjoint on s)) (her : ∀ i, s i ⊆ D) :
    ∃ t : ℕ → Set X, (∀ i, t i ⊆ s i) ∧ (∀ i, (t i).Infinite) ∧
      ∀ q, rowIdeal q x t = rowIdeal .hit x t := by
  obtain ⟨t, ht, hi, hu⟩ := hw.uniform hl hs hd her
  have hr : Rows x t := fun i ↦ ⟨(hs i).1.mono (ht i), hi i, (hs i).2.2.subset (ht i)⟩
  refine ⟨t, ht, hi, fun q ↦ Subset.antisymm ?_ ?_⟩
  · cases q with
    | cofinite => exact (rowIdeal.cofinite_subset hr).trans rowIdeal.infinite_subset
    | infinite => exact rowIdeal.infinite_subset
    | hit => exact Subset.rfl
  exact fun I hI ↦ ⟨_, hu I hI, fun i him ↦ (q.takes_self (hi i)).mono
    fun _ hz ↦ mem_iUnion₂.mpr ⟨i, him, hz⟩⟩

end TopologyByExample.Alpha.Transversal
