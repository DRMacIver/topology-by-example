/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChainDeletion
public import TopologyByExample.Theorems.LindelofSigma

/-!
# A tree with no countable network modulo compact sets at the added point

Visit each proposed network member infinitely often. At each visit use
an end extension in that member if possible, keeping an upper bound for
later stages. Every member containing the union therefore meets the chain
of earlier nodes infinitely often.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.ChainDeletion

open TodorcevicCorsonCompact

private def Fits (t : T) (b : ℝ) : Prop :=
  ∃ a < b, ∀ p ∈ t.val, p.1 < a

private theorem fits_extend {t : T} {b : ℝ} (h : Fits t b) :
    ∃ u : T, t < u ∧ Fits u b := by
  obtain ⟨a, ha, ht⟩ := h
  obtain ⟨r, hr, hb⟩ := exists_between ha
  refine ⟨extend t a 0 ht, lt_of_le_of_ne (le_extend _ _ _ ht)
    (ne_extend _ _ _ ht), r, hb, fun p hp ↦ ?_⟩
  rcases mem_insert_iff.mp hp with rfl | hm
  · exact hr
  exact (ht p hm).trans hr

private abbrev Stage := {p : T × ℝ // Fits p.1 p.2}

private theorem step (N : Set T) (p : Stage) :
    ∃ q : Stage, p.val.1 < q.val.1 ∧ q.val.2 < p.val.2 ∧
      ∀ t ∈ N, p.val.1 < t → Fits t p.val.2 → q.val.1 ∈ N := by
  have choose : ∃ u : T, p.val.1 < u ∧ Fits u p.val.2 ∧
      ∀ t ∈ N, p.val.1 < t → Fits t p.val.2 → u ∈ N := by
    by_cases h : ∃ t ∈ N, p.val.1 < t ∧ Fits t p.val.2
    · obtain ⟨t, ht, hpt, hf⟩ := h
      exact ⟨t, hpt, hf, fun _ _ _ _ ↦ ht⟩
    obtain ⟨t, hpt, hf⟩ := fits_extend p.property
    exact ⟨t, hpt, hf, fun u hu hpu hv ↦ (h ⟨u, hu, hpu, hv⟩).elim⟩
  obtain ⟨u, hpu, ⟨a, ha, hu⟩, he⟩ := choose
  obtain ⟨b, hab, hb⟩ := exists_between ha
  exact ⟨⟨(u, b), a, hab, hu⟩, hpu, hb, he⟩

private theorem upper {s : ℕ → T} {b : ℕ → ℝ}
    (hs : StrictMono s) (hb : StrictAnti b) (hf : ∀ n, Fits (s n) (b n)) :
    ∃ t : T, (∀ n, s n < t) ∧ ∀ n, Fits t (b n) := by
  let S := ⋃ n, (s n).val
  have hC : ∀ u ∈ range s, ∀ v ∈ range s, u ≤ v ∨ v ≤ u := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact (le_total i j).imp (fun h ↦ hs.monotone h) (fun h ↦ hs.monotone h)
  have hbd (n : ℕ) (p : ℝ × ℝ) (hp : p ∈ S) : p.1 < b n := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp hp
    obtain ⟨a, ha, h⟩ := hf (max j n)
    exact ((h p ((hs.monotone (le_max_left j n)).1 hj)).trans ha).trans_le
      (hb.antitone (le_max_right j n))
  have hi : S.InjOn Prod.fst := by
    intro p hp q hq he
    obtain ⟨i, hpi⟩ := mem_iUnion.mp hp
    obtain ⟨j, hqj⟩ := mem_iUnion.mp hq
    exact (s (max i j)).property.1 ((hs.monotone (le_max_left _ _)).1 hpi)
      ((hs.monotone (le_max_right _ _)).1 hqj) he
  have hw : (Prod.fst '' S).IsWF := by
    simpa only [biUnion_range, S] using chain_fst_isWF hC
  have hbb : BddAbove (Prod.fst '' S) := by
    refine ⟨b 0, ?_⟩
    rintro _ ⟨p, hp, rfl⟩
    exact (hbd 0 p hp).le
  let t : T := ⟨S, hi, hw, hbb⟩
  have ht (i : ℕ) : s i ≤ t := by
    refine ⟨subset_iUnion (fun j ↦ (s j).val) i, fun p hp q hq ↦ ?_⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hq.1
    rcases le_total i j with hij | hji
    · exact (hs.monotone hij).2 p hp q ⟨hj, hq.2⟩
    exact (hq.2 ((hs.monotone hji).1 hj)).elim
  exact ⟨t, fun n ↦ (hs (Nat.lt_succ_self n)).trans_le (ht _),
    fun n ↦ ⟨b (n + 1), hb (Nat.lt_succ_self n), hbd _⟩⟩

/-- For any sequence of sets of nodes there is a node such that every set in the
sequence containing it contains infinitely many of its predecessors. -/
theorem diagonal (N : ℕ → Set T) :
    ∃ t : T, ∀ i, t ∈ N i → (Iic t ∩ N i).Infinite := by
  choose nextStage ht hb he using step
  let e : Stage := ⟨(emptyNode, 1), 0, zero_lt_one, by simp [emptyNode]⟩
  let p : ℕ → Stage := Nat.rec e fun j v ↦ nextStage (N j.unpair.1) v
  let s (j : ℕ) := (p j).val.1
  have hs : StrictMono s := strictMono_nat_of_lt_succ fun j ↦ ht _ (p j)
  have hr : StrictAnti fun j ↦ (p j).val.2 :=
    strictAnti_nat_of_succ_lt fun j ↦ hb _ (p j)
  obtain ⟨t, hst, hf⟩ := upper hs hr fun j ↦ (p j).property
  refine ⟨t, fun i hi ↦ ?_⟩
  let f (n : ℕ) := s (Nat.pair i n + 1)
  have hinj : Function.Injective f := by
    intro m n h
    exact (Nat.pair_eq_pair.mp (Nat.succ.inj (hs.injective h))).2
  refine (infinite_range_of_injective hinj).mono ?_
  rintro _ ⟨n, rfl⟩
  let j := Nat.pair i n
  have hmem : t ∈ N j.unpair.1 := by simpa only [j, Nat.unpair_pair] using hi
  have hh : f n ∈ N j.unpair.1 := he (N j.unpair.1) (p j) t hmem (hst j) (hf j)
  exact ⟨(hst (j + 1)).le, by simpa only [j, Nat.unpair_pair] using hh⟩

/-- The chain deletion space admits no countable network modulo a compact cover. -/
theorem not_lindelofSigma : ¬LindelofSigma Space := by
  rintro ⟨N, hc, hN⟩
  obtain ⟨M, hm⟩ := countable_iff_exists_subset_range.mp hc
  obtain ⟨t, ht⟩ := diagonal fun i ↦ system.point ⁻¹' M i
  obtain ⟨K, hk, hkc, hv⟩ := hN (system.point t)
  have hthin : Thin (Iic t) := .chain fun _ hu _ hv ↦ tree_comparable hu hv
  let U := (system.point '' Iic t)ᶜ ∪ K
  have ho : IsOpen U := by
    refine system.isOpen_iff.mpr fun _ ↦ Thin.sub ?_ hthin
    intro s hs
    exact system.injective.mem_set_image.mp (not_not.mp fun hn ↦ hs (Or.inl hn))
  obtain ⟨V, hvn, hkv, hvu⟩ := hv U (ho.mem_nhdsSet.mpr subset_union_right)
  obtain ⟨i, rfl⟩ := hm hvn
  refine ht i (hkv hk) ((system.compact_orthogonal hkc _ hthin).subset ?_)
  intro s hs
  exact ⟨(hvu hs.2).resolve_left (fun h ↦ h (mem_image_of_mem _ hs.1)), hs.1⟩

end TopologyByExample.ChainDeletion
