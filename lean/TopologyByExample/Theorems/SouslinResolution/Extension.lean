/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card
public import Mathlib.Topology.Instances.ENat
public import Mathlib.Topology.Compactness.Compact

/-!
# Extending locally constant functions, and two choices

Let a compact space have a base of clopen sets, and let `O 0 ⊇ O 1 ⊇ ...` be clopen sets. Suppose
that closed sets `C i` are pairwise disjoint outside the intersection of the `O k`, and that all but
finitely many are contained in `O k`, for each `k`. Then there is a function which is continuous
outside the intersection of the `O k` and takes a prescribed value on each `C i`.

We also prove two statements on choices. Given finite sets `bad k`, the members of a countable set
have levels such that only finitely many members have level at most `k`, and a member of level `l`
belongs to no `bad k` with `k < l`. And given finitely many large sets of natural numbers, we can
colour finitely many numbers such that each set contains many numbers of its colour.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SouslinResolution

/-- **Levels.** -/
theorem exists_level {α : Type*} {S : Set α} (hS : S.Countable) {bad : ℕ → Set α}
    (hb : ∀ k, (S ∩ bad k).Finite) :
    ∃ l : α → ℕ, (∀ a ∈ S, ∀ k < l a, a ∉ bad k) ∧ ∀ k, {a ∈ S | l a ≤ k}.Finite := by
  classical
  obtain ⟨g, hg⟩ := countable_iff_exists_injOn.mp hS
  refine ⟨fun a ↦ Nat.findGreatest (fun l ↦ ∀ k < l, a ∉ bad k) (g a), fun a _ ↦
    Nat.findGreatest_spec (P := fun l ↦ ∀ k < l, a ∉ bad k) (Nat.zero_le (g a)) (by simp),
    fun k ↦ ?_⟩
  have h1 : {a ∈ S | g a ≤ k}.Finite := by
    refine Finite.of_finite_image ((finite_Iic k).subset ?_) (hg.mono fun a ha ↦ ha.1)
    rintro _ ⟨a, ha, rfl⟩
    exact ha.2
  refine (h1.union ((finite_Iic k).biUnion fun i _ ↦ hb i)).subset fun a ⟨ha, hk⟩ ↦ ?_
  by_cases hga : g a ≤ k
  · exact Or.inl ⟨ha, hga⟩
  · have hn : ¬ ∀ i < k + 1, a ∉ bad i := fun h ↦
      (Nat.lt_succ_self k).not_ge ((Nat.le_findGreatest (not_le.mp hga) h).trans hk)
    push Not at hn
    obtain ⟨i, hi, hai⟩ := hn
    exact Or.inr (mem_iUnion₂.mpr ⟨i, Nat.lt_succ_iff.mp hi, ha, hai⟩)

/-- **Colours.** -/
theorem exists_colour {ι κ : Type*} (s : Finset ι) (A : ι → Set ℕ) (N : ι → ℕ) (v : ι → κ)
    (G : Finset ℕ) (h : ∀ i ∈ s, ((G.card + ∑ i ∈ s, N i : ℕ) : ℕ∞) ≤ (A i).encard) :
    ∃ f : ℕ → Option κ, {t | f t ≠ none}.Finite ∧
      (∀ t, f t ≠ none → t ∉ G ∧ ∃ i ∈ s, t ∈ A i) ∧
      ∀ i ∈ s, (N i : ℕ∞) ≤ {t ∈ A i | f t = some (v i)}.encard := by
  classical
  suffices H : ∃ (f : ℕ → Option κ) (U : Finset ℕ), U.card ≤ ∑ i ∈ s, N i ∧
      (∀ t, f t ≠ none → t ∈ U) ∧ (∀ t, f t ≠ none → t ∉ G ∧ ∃ i ∈ s, t ∈ A i) ∧
      ∀ i ∈ s, (N i : ℕ∞) ≤ {t ∈ A i | f t = some (v i)}.encard by
    obtain ⟨f, U, -, h1, h2, h3⟩ := H
    exact ⟨f, U.finite_toSet.subset h1, h2, h3⟩
  induction s using Finset.induction_on with
  | empty => exact ⟨fun _ ↦ none, ∅, by simp, by simp, by simp, by simp⟩
  | insert j s hj ih =>
    rw [Finset.sum_insert hj] at h ⊢
    obtain ⟨f, U, h0, h1, h2, h3⟩ := ih fun i hi ↦ le_trans (by
      exact_mod_cast Nat.add_le_add_left (Nat.le_add_left _ _) _)
        (h i (Finset.mem_insert_of_mem hi))
    have hle : (N j : ℕ∞) ≤ (A j \ ↑(G ∪ U)).encard := by
      have h4 := (h j (Finset.mem_insert_self j s)).trans
        (encard_le_encard_sdiff_add_encard (A j) (↑(G ∪ U) : Set ℕ))
      rw [encard_coe_eq_coe_finsetCard] at h4
      have h5 : (G ∪ U).card ≤ G.card + ∑ i ∈ s, N i :=
        (Finset.card_union_le G U).trans (Nat.add_le_add_left h0 _)
      by_contra! hlt
      obtain ⟨m, hm⟩ := ENat.ne_top_iff_exists.mp hlt.ne_top
      rw [← hm] at h4 hlt
      have h6 : G.card + (N j + ∑ i ∈ s, N i) ≤ m + (G ∪ U).card := by exact_mod_cast h4
      have h7 : m < N j := by exact_mod_cast hlt
      omega
    obtain ⟨B, hB, hBN⟩ := exists_subset_encard_eq hle
    have hBf : B.Finite := finite_of_encard_eq_coe hBN
    have hBU {t : ℕ} (ht : t ∈ B) : f t = none := by
      by_contra hn
      exact (hB ht).2 (Finset.mem_coe.mpr (Finset.mem_union_right _ (h1 t hn)))
    refine ⟨fun t ↦ if t ∈ B then some (v j) else f t, U ∪ hBf.toFinset, ?_, fun t ht ↦ ?_,
      fun t ht ↦ ?_, fun i hi ↦ ?_⟩
    · refine (Finset.card_union_le _ _).trans ?_
      have : hBf.toFinset.card = N j := by
        have := hBf.encard_eq_coe_toFinset_card
        rw [hBN] at this
        exact_mod_cast this.symm
      omega
    · by_cases hb : t ∈ B
      · simp [hb]
      · exact Finset.mem_union_left _ (h1 t (by simpa [hb] using ht))
    · by_cases hb : t ∈ B
      · exact ⟨fun hG ↦ (hB hb).2 (Finset.mem_coe.mpr (Finset.mem_union_left _ hG)), j,
          Finset.mem_insert_self j s, (hB hb).1⟩
      · obtain ⟨h5, i, hi, h6⟩ := h2 t (by simpa [hb] using ht)
        exact ⟨h5, i, Finset.mem_insert_of_mem hi, h6⟩
    · rcases Finset.mem_insert.mp hi with rfl | hi
      · rw [← hBN]
        exact encard_le_encard fun t ht ↦ ⟨(hB ht).1, by simp [ht]⟩
      · refine (h3 i hi).trans (encard_le_encard fun t ht ↦ ⟨ht.1, ?_⟩)
        have hb : t ∉ B := fun hb ↦ by simpa [hBU hb] using ht.2
        simpa [hb] using ht.2

section Extension

variable {Y : Type*} [TopologicalSpace Y] [CompactSpace Y]
  (hY : ∀ z : Y, ∀ U ∈ 𝓝 z, ∃ K, IsClopen K ∧ z ∈ K ∧ K ⊆ U)

include hY

/-- Disjoint closed sets are separated by a clopen set. -/
theorem exists_isClopen_between {A B : Set Y} (hA : IsClosed A) (hB : IsClosed B)
    (h : Disjoint A B) : ∃ K, IsClopen K ∧ A ⊆ K ∧ Disjoint K B := by
  refine hA.isCompact.induction_on (p := fun A ↦ ∃ K, IsClopen K ∧ A ⊆ K ∧ Disjoint K B)
    ⟨∅, isClopen_empty, subset_rfl, empty_disjoint _⟩
    (fun s t hst ⟨K, h1, h2, h3⟩ ↦ ⟨K, h1, hst.trans h2, h3⟩)
    (fun s t ⟨K, h1, h2, h3⟩ ⟨L, h4, h5, h6⟩ ↦
      ⟨K ∪ L, h1.union h4, union_subset_union h2 h5, h3.union_left h6⟩) fun z hz ↦ ?_
  obtain ⟨K, h1, h2, h3⟩ := hY z Bᶜ (hB.isOpen_compl.mem_nhds (h.notMem_of_mem_left hz))
  exact ⟨K, mem_nhdsWithin_of_mem_nhds (h1.isOpen.mem_nhds h2), K, h1, subset_rfl,
    subset_compl_iff_disjoint_right.mp h3⟩

/-- A function with given values on finitely many disjoint closed sets. -/
theorem exists_continuous_eq {ι Z : Type*} [TopologicalSpace Z] [Nonempty Z] (s : Finset ι)
    (C : ι → Set Y) (v : ι → Z) (hC : ∀ i ∈ s, IsClosed (C i))
    (hd : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → Disjoint (C i) (C j)) :
    ∃ f : Y → Z, Continuous f ∧ ∀ i ∈ s, ∀ y ∈ C i, f y = v i := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨fun _ ↦ Classical.arbitrary Z, continuous_const, by simp⟩
  | insert j s hj ih =>
    obtain ⟨f, hf, hv⟩ := ih (fun i hi ↦ hC i (Finset.mem_insert_of_mem hi)) fun i hi k hk ↦
      hd i (Finset.mem_insert_of_mem hi) k (Finset.mem_insert_of_mem hk)
    obtain ⟨K, hK, hjK, hKs⟩ := exists_isClopen_between hY (hC j (Finset.mem_insert_self j s))
      (B := ⋃ i ∈ s, C i)
      (s.finite_toSet.isClosed_biUnion fun i hi ↦ hC i (Finset.mem_insert_of_mem hi))
      (disjoint_iUnion₂_right.mpr fun i hi ↦ hd j (Finset.mem_insert_self j s) i
        (Finset.mem_insert_of_mem hi) (ne_of_mem_of_not_mem hi hj).symm)
    refine ⟨K.piecewise (fun _ ↦ v j) f,
      continuous_const.piecewise (by simp [hK.frontier_eq]) hf, fun i hi y hy ↦ ?_⟩
    rcases Finset.mem_insert.mp hi with rfl | hi
    · exact piecewise_eq_of_mem _ _ _ (hjK hy)
    · rw [piecewise_eq_of_notMem _ _ _ fun hyK ↦
        disjoint_left.mp hKs hyK (mem_iUnion₂.mpr ⟨i, hi, hy⟩)]
      exact hv i hi y hy

/-- **Extension of a locally constant function.** -/
theorem exists_continuousAt_eq {ι Z : Type*} [TopologicalSpace Z] [Nonempty Z] {O : ℕ → Set Y}
    (hO : ∀ k, IsClopen (O k)) (hanti : Antitone O) (h0 : O 0 = univ) (C : ι → Set Y) (v : ι → Z)
    (hC : ∀ i, IsClosed (C i)) (hd : ∀ i j, i ≠ j → ∀ k, ∀ y ∉ O k, y ∈ C i → y ∉ C j)
    (hfin : ∀ k, {i | ¬ C i ⊆ O k}.Finite) :
    ∃ f : Y → Z, ∀ k, ∀ y ∉ O k, ContinuousAt f y ∧ ∀ i, y ∈ C i → f y = v i := by
  classical
  have hpiece (k : ℕ) : ∃ f : Y → Z, Continuous f ∧
      ∀ i, ∀ y ∈ C i, y ∉ O k → f y = v i := by
    obtain ⟨f, hf, hv⟩ := exists_continuous_eq hY (hfin k).toFinset (fun i ↦ C i ∩ (O k)ᶜ) v
      (fun i _ ↦ (hC i).inter (hO k).isOpen.isClosed_compl) fun i _ j _ hij ↦
        disjoint_left.mpr fun y hy hy' ↦ hd i j hij k y hy.2 hy.1 hy'.1
    exact ⟨f, hf, fun i y hy hyk ↦ hv i ((hfin k).mem_toFinset.mpr fun h ↦ hyk (h hy)) y ⟨hy, hyk⟩⟩
  choose g hg hgv using hpiece
  let κ (y : Y) : ℕ := if h : ∃ k, y ∉ O k then Nat.find h else 0
  refine ⟨fun y ↦ g (κ y) y, fun k y hy ↦ ?_⟩
  have hex : ∃ k, y ∉ O k := ⟨k, hy⟩
  have hκ : κ y = Nat.find hex := dite_eq_left hex
  have h1 : y ∉ O (κ y) := hκ ▸ Nat.find_spec hex
  have hpos : κ y ≠ 0 := fun h ↦ h1 (by rw [h, h0]; trivial)
  have h2 : y ∈ O (κ y - 1) := by
    by_contra hn
    exact Nat.find_min hex (m := κ y - 1) (by omega) hn
  refine ⟨?_, fun i hi ↦ hgv _ i y hi h1⟩
  refine (hg (κ y)).continuousAt.congr ?_
  filter_upwards [(hO (κ y)).compl.isOpen.mem_nhds h1, (hO (κ y - 1)).isOpen.mem_nhds h2]
    with w hw1 hw2
  have hexw : ∃ k, w ∉ O k := ⟨_, hw1⟩
  have : κ w = κ y := by
    refine (dite_eq_left hexw).trans ((Nat.find_eq_iff hexw).mpr ⟨hw1, fun m hm ↦ ?_⟩)
    exact not_not.mpr (hanti (by omega) hw2)
  rw [this]

end Extension

end TopologyByExample.SouslinResolution
