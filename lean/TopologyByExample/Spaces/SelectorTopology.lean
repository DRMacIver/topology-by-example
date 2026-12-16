/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Order.Zorn

/-!
# A Noetherian space failing the fourth α-property

A maximal almost disjoint family of partial selectors obstructs convergence
of diagonals. Every block has the cofinite topology or a coarser topology.
The whole space outside any nonempty open set lies in finitely many blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SelectorTopology

/-- The rows of a countable array, with one distinguished point. -/
@[ext]
structure Point where
  /-- The row number. -/
  row : ℕ
  /-- The position in the row. -/
  slot : ℕ

instance : Countable Point := by
  apply Function.Injective.countable (f := fun p : Point ↦ (p.row, p.slot))
  rintro ⟨i, j⟩ ⟨k, l⟩
  simp

instance : Nontrivial Point := ⟨⟨0, 0⟩, ⟨0, 1⟩, by simp⟩

/-- The simultaneous limit of the positive rows. -/
def hub : Point := ⟨0, 0⟩

/-- Almost disjoint families of partial selectors avoiding the limit. -/
def Good (F : Set (Set Point)) : Prop :=
  (∀ A ∈ F, hub ∉ A ∧ A.InjOn Point.row) ∧ F.Pairwise (fun A B ↦ (A ∩ B).Finite)

/-- Existence of a maximal such family. -/
theorem maximal : ∃ F, Maximal Good F := by
  refine zorn_subset {F | Good F} ?_
  intro c hc hch
  refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
  · rintro A ⟨s, hs, ha⟩
    exact (hc hs).1 A ha
  · rintro A ⟨s, hs, ha⟩ B ⟨t, ht, hb⟩ hne
    rcases hch.total hs ht with h | h
    · exact (hc ht).2 (h ha) hb hne
    · exact (hc hs).2 ha (h hb) hne

/-- Fix a maximal family of partial selectors. -/
def blocks := maximal.choose

private theorem good : Good blocks := maximal.choose_spec.1

private theorem meets {A : Set Point} (ha : hub ∉ A) (hi : A.InjOn Point.row)
    (hin : A.Infinite) : ∃ B ∈ blocks, (A ∩ B).Infinite := by
  by_contra! h
  have hg : Good (insert A blocks) := by
    constructor
    · rintro B (rfl | hb)
      · exact ⟨ha, hi⟩
      exact good.1 B hb
    · rintro B (rfl | hb) C (rfl | hc) hne
      · exact (hne rfl).elim
      · exact h C hc
      · rw [inter_comm]; exact h B hb
      exact good.2 hb hc hne
  have hm : A ∈ blocks := maximal.choose_spec.2 hg (subset_insert _ _) (mem_insert _ _)
  exact hin (by simpa using h A hm)

/-- Nonempty opens have small complements and relatively cofinite traces where they meet a block. -/
def OpenPred (U : Set Point) : Prop :=
  (U.Nonempty → ∃ F ⊆ blocks, F.Finite ∧ Uᶜ ⊆ ⋃₀ F) ∧
    ∀ B ∈ blocks, (B ∩ U).Nonempty → (B \ U).Finite

instance : TopologicalSpace Point where
  IsOpen := OpenPred
  isOpen_univ := ⟨fun _ ↦ ⟨∅, empty_subset _, finite_empty, by simp⟩, by simp⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun ⟨x, hx, hy⟩ ↦ ?_, fun B hb ⟨x, hx, hy, hz⟩ ↦ ?_⟩
    · obtain ⟨F, hf, hf', hfU⟩ := hu.1 ⟨x, hx⟩
      obtain ⟨G, hg, hg', hgV⟩ := hv.1 ⟨x, hy⟩
      exact ⟨F ∪ G, union_subset hf hg, hf'.union hg', by
        rw [sUnion_union, compl_inter]; exact union_subset_union hfU hgV⟩
    rw [sdiff_inter]
    exact (hu.2 B hb ⟨x, hx, hy⟩).union (hv.2 B hb ⟨x, hx, hz⟩)
  isOpen_sUnion S h := by
    refine ⟨fun ⟨x, U, hu, hx⟩ ↦ ?_, fun B hb ⟨x, hx, U, hu, hU⟩ ↦ ?_⟩
    · obtain ⟨F, hf, hf', hU⟩ := (h U hu).1 ⟨x, hx⟩
      exact ⟨F, hf, hf', (compl_subset_compl.mpr (subset_sUnion_of_mem hu)).trans hU⟩
    exact ((h U hu).2 B hb ⟨x, hx, hU⟩).subset (sdiff_subset_sdiff_right
      (subset_sUnion_of_mem hu))

private theorem outside {B : Set Point} (hb : B ∈ blocks) : Bᶜ ∈ 𝓝 hub := by
  refine IsOpen.mem_nhds (s := Bᶜ) ?_ (good.1 B hb).1
  refine ⟨fun _ ↦ ⟨{B}, singleton_subset_iff.mpr hb, finite_singleton _, by simp⟩,
    fun A ha ⟨x, hx, hy⟩ ↦ ?_⟩
  rw [sdiff_compl]
  exact good.2 ha hb fun h ↦ hy (h ▸ hx)

private theorem compact_aux (s : Set Point)
    (h : ∀ U : Set Point, IsOpen U → (s ∩ U).Nonempty → IsCompact (s \ U)) :
    IsCompact s := by
  classical
  rcases s.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  obtain ⟨J, hj⟩ := (h _ (ho i) ⟨x, hx, hi⟩).elim_finite_subcover U ho
    (sdiff_subset.trans hc)
  refine ⟨insert i J, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, hU⟩ := mem_iUnion₂.mp (hj ⟨hy, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hU⟩

private theorem compact_in_block {B s : Set Point} (hb : B ∈ blocks) (hs : s ⊆ B) :
    IsCompact s := by
  refine compact_aux s fun U hu ⟨x, hx, hy⟩ ↦ ?_
  exact (((show OpenPred U from hu).2 B hb ⟨x, hs hx, hy⟩).subset
    (sdiff_subset_sdiff_left hs)).isCompact

/-- Every subset of the selector space is compact. -/
theorem noetherian : NoetherianSpace Point := by
  apply noetherianSpace_iff_isCompact.mpr
  intro s
  refine compact_aux s fun U hu ⟨x, _, hx⟩ ↦ ?_
  obtain ⟨F, hf, hfin, hsub⟩ := (show OpenPred U from hu).1 ⟨x, hx⟩
  have he : s \ U = ⋃ B ∈ F, (s \ U) ∩ B := by
    rw [← inter_iUnion₂, ← sUnion_eq_biUnion, inter_eq_self_of_subset_left]
    exact fun _ hy ↦ hsub hy.2
  rw [he]
  exact hfin.isCompact_biUnion fun B hb ↦ compact_in_block (hf hb) inter_subset_right

private def line (n : ℕ) : Set Point := {p | p.row = n + 1}

private theorem line_limit (n : ℕ) : Alpha.Converges hub (line n) := by
  intro U hu
  obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, hf, hfin, hsub⟩ := (show OpenPred V from ho).1 ⟨_, hm⟩
  have h (B : Set Point) (hb : B ∈ F) : (line n ∩ B).Finite := by
    apply Set.Subsingleton.finite
    intro p hp q hq
    exact (good.1 B (hf hb)).2 hp.2 hq.2
      ((show p.row = n + 1 from hp.1).trans (show q.row = n + 1 from hq.1).symm)
  apply (hfin.biUnion h).subset
  intro p hp
  obtain ⟨B, hb, hm⟩ := hsub (show p ∈ Vᶜ from fun h ↦ hp.2 (hv h))
  exact mem_iUnion₂.mpr ⟨B, hb, hp.1, hm⟩

/-- No converging set can meet infinitely many of the rows. -/
theorem not_four : ¬Alpha.Space .four Point := by
  intro h
  have hi (n : ℕ) : (line n).Infinite := by
    let f (m : ℕ) : Point := ⟨n + 1, m⟩
    exact (infinite_range_of_injective (f := f) (by intro x y h; exact congrArg Point.slot h)).mono
      (range_subset_iff.mpr fun _ ↦ rfl)
  obtain ⟨A, _, _, _, ha, hc⟩ := h.out hub line
    (fun n ↦ ⟨to_countable _, hi n, line_limit n⟩) (by simp)
  let I := {n | (line n ∩ A).Nonempty}
  have hI : I.Infinite := hc
  choose f hf using fun n : I ↦ n.property
  have hr (n : I) : (f n).row = n.val + 1 := (hf n).1
  have hinj {i j : I} (he : (f i).row = (f j).row) : i = j :=
    Subtype.ext (Nat.succ.inj ((hr i).symm.trans (he.trans (hr j))))
  have h0 : hub ∉ range f := by
    rintro ⟨n, hn⟩
    have := hr n
    rw [hn] at this
    exact Nat.succ_ne_zero _ this.symm
  have h1 : (range f).InjOn Point.row := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he
    exact congrArg f (hinj he)
  let : Infinite I := hI.to_subtype
  obtain ⟨B, hb, hB⟩ := meets h0 h1
    (infinite_range_of_injective (fun _ _ h ↦ hinj (congrArg Point.row h)))
  have hfin := ha _ (outside hb)
  rw [sdiff_compl] at hfin
  exact hB (hfin.subset (inter_subset_inter_left _ (range_subset_iff.mpr fun i ↦ (hf i).2)))

end TopologyByExample.SelectorTopology
