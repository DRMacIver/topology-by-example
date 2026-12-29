/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoherentChoices.Amalgamate

/-!
# Countable responses in the properness game

For each possible restriction, if its differences are not tame, take a witness
to this at some countable ordinal. It suffices to choose a response avoiding
each of the countably many finite lists of exceptions below the witness.
At each stage we repeat this for all dense sets already played, using the
countably many possible restrictions coded by previous responses.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function PaperOmegaStar

namespace TopologyByExample.OpenProblems.Resolved.CoherentChoices

open TopologyByExample.SetTheory

variable {E : W → Set W}

/-- A countable menu of responses defeating every tame family of forbidden differences. -/
theorem exists_menu (D : Set (Cond E)) (F : Finset W) (C : Finset Label) :
    ∃ S : Set (Cond E), S.Countable ∧
      ((¬ Tame E (differences D F C)) → ∀ A : Family, Tame E A →
        ∃ s ∈ S, s ∈ D ∧ F ⊆ s.stem ∧ C ⊆ s.labels ∧ s.stem \ F ∉ A) := by
  classical
  by_cases ht : Tame E (differences D F C)
  · exact ⟨∅, countable_empty, fun hn ↦ (hn ht).elim⟩
  obtain ⟨β, hβ⟩ := not_forall.mp ht
  let J := {d : Finset W | Below d β}
  have hc : J.Countable := countable_finsets (omegaOne_iio_countable β)
  have : Countable J := hc
  have h (d : J) : ∃ s ∈ D, F ⊆ s.stem ∧ C ⊆ s.labels ∧ Below (s.stem \ F) β ∧
      ¬ Hits E β d.val (s.stem \ F) := by
    by_contra! hn
    apply hβ
    refine ⟨d.val, ?_⟩
    rintro _ ⟨s, hs, hf, hc, rfl⟩ hb
    exact hn s hs hf hc hb
  choose f hf using h
  refine ⟨range f, countable_range f, fun _ A hA ↦ ?_⟩
  obtain ⟨d, hd⟩ := hA β
  let j : J := ⟨d.filter (· < β), fun _ hx ↦ (Finset.mem_filter.mp hx).2⟩
  obtain ⟨hs, hf, hc', hb, hn⟩ := hf j
  refine ⟨f j, mem_range_self _, hs, hf, hc', fun ha ↦ ?_⟩
  obtain ⟨x, hx, hx'⟩ := hd _ ha hb
  exact hn ⟨x, hx, hx'.imp_right (fun hy ↦ Finset.mem_filter.mpr ⟨hy, hb x hx⟩)⟩

/-- Pick one of the countable menus. -/
def menu (D : Set (Cond E)) (F : Finset W) (C : Finset Label) : Set (Cond E) :=
  (exists_menu D F C).choose

/-- A record of a response, including the residual promises from each label. -/
def record (p : Cond E) : Set Family :=
  insert p.promises ((pointCode '' (p.stem : Set W)) ∪
    ⋃ N ∈ (p.labels : Set Label), insert (labelCode N)
      (range N ∪ (fun A ↦ residual A (outside N p.stem)) '' range N))

theorem countable_record (p : Cond E) : (record p).Countable := by
  apply Countable.insert
  refine (p.stem.finite_toSet.countable.image _).union ?_
  apply p.labels.finite_toSet.countable.biUnion
  exact fun N _ ↦ ((countable_range N).union ((countable_range N).image _)).insert _

theorem stores_of_record {p : Cond E} {M : Label} (h : record p ⊆ range M) : Stores M p := by
  refine ⟨h (mem_insert _ _), fun x hx ↦ h (mem_insert_of_mem _ (.inl
    (mem_image_of_mem _ hx))), fun N hN ↦ ?_⟩
  have h' : insert (labelCode N) (range N ∪
      (fun A ↦ residual A (outside N p.stem)) '' range N) ⊆ range M :=
    fun _ hx ↦ h (mem_insert_of_mem _ (.inr (mem_iUnion₂.mpr ⟨N, hN, hx⟩)))
  exact ⟨⟨h' (mem_insert _ _), fun _ hx ↦ h' (mem_insert_of_mem _ (.inl hx))⟩,
    fun _ hx ↦ h' (mem_insert_of_mem _ (.inr (mem_image_of_mem _ hx)))⟩

/-- Respond to `D` for every possible restriction coded by the data `H`. -/
def batch (H : Set Family) (D : Set (Cond E)) : Set (Cond E) :=
  ⋃ F ∈ {F : Finset W | ∀ x ∈ F, pointCode x ∈ H},
    ⋃ C ∈ {C : Finset Label | ∀ N ∈ C, labelCode N ∈ H}, menu D F C

theorem countable_batch {H : Set Family} (hH : H.Countable) (D : Set (Cond E)) :
    (batch H D).Countable := by
  apply (countable_finsets (hH.preimage pointCode.injective)).biUnion
  intro F _
  apply (countable_finsets (hH.preimage labelCode.injective)).biUnion
  exact fun C _ ↦ (exists_menu D F C).choose_spec.1

/-- The cumulative strategy, with the latest move first. -/
def answer (p : Cond E) : List (Set (Cond E)) → Set (Cond E)
  | [] => {p}
  | d :: L =>
    let S := answer p L
    S ∪ ⋃ D ∈ {D | D ∈ d :: L}, batch (⋃ s ∈ S, record s) D

theorem countable_answer (p : Cond E) (L : List (Set (Cond E))) : (answer p L).Countable := by
  induction L with
  | nil => exact countable_singleton _
  | cons d L ih =>
    rw [answer]
    refine ih.union (((d :: L).finite_toSet.countable).biUnion ?_)
    exact fun D _ ↦ countable_batch (ih.biUnion (fun s _ ↦ countable_record s)) D

/-- The responses along a given play. -/
def stage (p : Cond E) (D : ℕ → Set (Cond E)) (n : ℕ) :=
  answer p ((List.range n).map D).reverse

theorem stage_succ (p : Cond E) (D : ℕ → Set (Cond E)) (n : ℕ) :
    stage p D (n + 1) = stage p D n ∪
      ⋃ d ∈ {d | d ∈ (D n :: ((List.range n).map D).reverse)},
        batch (⋃ s ∈ stage p D n, record s) d := by
  simp only [stage, List.range_succ, List.map_append, List.map_singleton, List.reverse_append,
    List.reverse_singleton, List.singleton_append, answer]

theorem monotone_stage (p : Cond E) (D : ℕ → Set (Cond E)) : Monotone (stage p D) := by
  apply monotone_nat_of_le_succ
  intro n
  rw [stage_succ]
  exact subset_union_left

theorem menu_subset_stage {p : Cond E} {D : ℕ → Set (Cond E)} {n k : ℕ} (hn : n ≤ k)
    {F : Finset W} {C : Finset Label}
    (hF : ∀ x ∈ F, pointCode x ∈ ⋃ s ∈ stage p D k, record s)
    (hC : ∀ N ∈ C, labelCode N ∈ ⋃ s ∈ stage p D k, record s) :
    menu (D n) F C ⊆ stage p D (k + 1) := by
  rw [stage_succ]
  have hd : D n ∈ (D k :: ((List.range k).map D).reverse) := by
    rcases hn.eq_or_lt with rfl | h
    · exact List.mem_cons_self
    · exact List.mem_cons_of_mem _ (List.mem_reverse.mpr
        (List.mem_map.mpr ⟨_, List.mem_range.mpr h, rfl⟩))
  intro s hs
  exact .inr (mem_iUnion₂.mpr ⟨D n, hd, mem_iUnion₂.mpr
    ⟨F, hF, mem_iUnion₂.mpr ⟨C, hC, hs⟩⟩⟩)

open Filter

/-- Add a label coding all the responses to the given play. Any extension has a
restriction whose codes were available at some finite stage. That stage's menu (or
a later one) supplies a compatible response for each dense set. -/
theorem isProper_cond (hE : Coheres E) : IsProper (Cond E) := by
  intro p
  refine ⟨fun L ↦ answer p L.reverse, fun L ↦ countable_answer _ _, fun D hD ↦ ?_⟩
  let H (k : ℕ) := ⋃ s ∈ stage p D k, record s
  have hc (k : ℕ) : (H k).Countable :=
    (countable_answer p _).biUnion fun s _ ↦ countable_record s
  have hp : p ∈ stage p D 0 := mem_singleton _
  have hne : (⋃ k, H k).Nonempty :=
    ⟨p.promises, mem_iUnion.mpr ⟨0, mem_iUnion₂.mpr ⟨p, hp, mem_insert _ _⟩⟩⟩
  obtain ⟨M, hM⟩ := (countable_iUnion hc).exists_eq_range hne
  have hs {k : ℕ} {s : Cond E} (h : s ∈ stage p D k) : Stores M s := by
    apply stores_of_record
    rw [← hM]
    exact fun _ ha ↦ mem_iUnion.mpr ⟨k, mem_iUnion₂.mpr ⟨s, h, ha⟩⟩
  have he {A : Family} (ha : A ∈ range M) : ∀ᶠ k in atTop, A ∈ H k := by
    rw [← hM, mem_iUnion] at ha
    obtain ⟨k, h⟩ := ha
    obtain ⟨s, hsk, hsa⟩ := mem_iUnion₂.mp h
    exact (eventually_ge_atTop k).mono fun _ hk ↦
      mem_iUnion₂.mpr ⟨s, monotone_stage p D hk hsk, hsa⟩
  obtain ⟨q, hpq, hq⟩ := (hs hp).extend
  refine ⟨q, hpq, fun n r hqr ↦ ?_⟩
  let F := inside M r.stem
  let C := earlier M r.labels
  have hF : ∀ᶠ k in atTop, ∀ x ∈ F, pointCode x ∈ H k :=
    (eventually_all_finset F).mpr fun _ hx ↦ he (mem_inside.mp hx).2
  have hC : ∀ᶠ k in atTop, ∀ N ∈ C, labelCode N ∈ H k :=
    (eventually_all_finset C).mpr fun _ hN ↦ he (mem_earlier.mp hN).2.1
  obtain ⟨k, hk, hf, hc'⟩ := ((eventually_ge_atTop n).and (hF.and hC)).exists
  obtain ⟨s, hs', hsd, hfs, hcs, hgood⟩ := (exists_menu (D n) F C).choose_spec.2
    (r.not_tame_differences (hD n) M) _ (r.tame.bad hE)
  have hsk : s ∈ stage p D (k + 1) := menu_subset_stage hk hf hc' hs'
  exact ⟨s, ⟨hsd, mem_iUnion.mpr ⟨k, hsk⟩⟩,
    (hs hsk).compatible (hqr.2.1 hq) hfs hcs hgood⟩

end TopologyByExample.OpenProblems.Resolved.CoherentChoices
