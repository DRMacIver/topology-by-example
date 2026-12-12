/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Rigidity

/-!
# Meeting one request in the orbit construction

An open-set request supplies a generator in a prescribed label fibre. A code request
either settles the formula on the whole fresh region or puts a counterexample into the
kernel, excluding its image if necessary.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

/-- A nonempty basic open set. -/
abbrev Window := {U : Base // U.val.Nonempty}

/-- Each open-set request is repeated continuum many times. -/
abbrev Request := Code ⊕ (Window × (Label × Label) × ℝ)

/-- One generator and at most one additional point to avoid. -/
abbrev Move := Motion × Option Plane

/-- The forbidden set contributed by a move. -/
def ban (m : Move) : Set Plane := {y | m.2 = some y}

/-- The orbit avoids the chosen ordered pairs. -/
def Avoid (H : Subgroup Motion) (B : Set Plane) : Prop := ∀ g ∈ H, pt g ∉ B

/-- A code gives a map from the label kernel to the group. -/
def Represents (c : Code) (K : Subgroup Motion) : Prop :=
  ∀ g ∈ K, g.2 = 1 → ∃ h ∈ K, Describes c (pt g) (pt h)

/-- Any such map has a single formula. -/
def Resolved (c : Code) (K : Subgroup Motion) : Prop :=
  Represents c K → ∃ a : K × Bool, ∀ g ∈ K, g.2 = 1 → readCode c (pt g) = formula a (pt g)

/-- Conditions on the final group that a single move must guarantee. -/
def Meets (r : Request) (H : Subgroup Motion) (m : Move) : Prop :=
  match r with
  | .inl c => ∀ K : Subgroup Motion, H ≤ K → m.1 ∈ K → Good K → Avoid K (ban m) → Resolved c K
  | .inr p => pt m.1 ∈ p.1.val.val ∧ m.1.2 = p.2.1 ∧ m.1 ≠ 1 ∧
      ∀ a ∈ H, a ≠ 1 → m.1 * a ≠ a * m.1

/-- The inductive invariant immediately after a step. -/
def Valid (H : Subgroup Motion) (B : Set Plane) (m : Move) : Prop :=
  Good (Subgroup.closure (insert m.1 (H : Set Motion))) ∧
  Avoid (Subgroup.closure (insert m.1 (H : Set Motion))) (B ∪ ban m)

variable {H : Subgroup Motion} {B : Set Plane} {c : Code}

theorem ban_none (g : Motion) : ban (g, none) = ∅ := by ext; simp [ban]

theorem ban_some (g : Motion) (x : Plane) : ban (g, some x) = {x} := by
  ext
  simp [ban, eq_comm]

theorem region_misses {x : Plane} (hx : x ∈ region H B) : ∀ g ∈ H, act g x ∉ B :=
  fun g hg he ↦ (hx false).2.2 g hg _ he rfl

theorem valid_none (g : Motion) (h : Good (Subgroup.closure (insert g (H : Set Motion))))
    (ha : Avoid (Subgroup.closure (insert g (H : Set Motion))) B) :
    Valid H B (g, none) := by
  simpa only [Valid, ban_none, union_empty] using And.intro h ha

theorem stage_open (h : Good H) (ha : Avoid H B) (hH : #H < 𝔠) (hB : #B < 𝔠)
    (w : Window) (d : Label × Label) (i : ℝ) :
    ∃ m, Valid H B m ∧ Meets (.inr (w, d, i)) H m := by
  obtain ⟨x, hx, hmem⟩ := (h.dense_region hH hB).exists_mem_open
    ((TopologicalSpace.isBasis_countableBasis Plane).isOpen w.val.property) w.property
  obtain ⟨g, he, hd, hg, hga, hgc⟩ := h.extend hH hB ha hx (region_misses hx) d
  refine ⟨(g, none), valid_none g hg hga, he.symm ▸ hmem, hd, ?_, hgc⟩
  intro eg
  change g = 1 at eg
  rw [eg, pt_one] at he
  rw [← he] at hx
  exact (hx false).2.1 1 H.one_mem (frac_one _ _)

theorem stage_code (h : Good H) (ha : Avoid H B) (hH : #H < 𝔠) (hB : #B < 𝔠)
    (c : Code) : ∃ m, Valid H B m ∧ Meets (.inl c) H m := by
  by_cases hd : region H B ⊆ domain c
  swap
  · obtain ⟨x, hx, hn⟩ := not_subset.mp hd
    obtain ⟨g, he, hg, h', ha', -⟩ := h.extend hH hB ha hx (region_misses hx) 1
    refine ⟨(g, none), valid_none g h' ha', ?_⟩
    intro K _ hmem _ _ hr
    obtain ⟨a, -, had⟩ := hr g hmem hg
    exact (hn ⟨pt a, he ▸ had⟩).elim
  by_cases hp : ∀ x ∈ region H B, ∃ a : H × Bool, readCode c x = formula a x
  · obtain ⟨a, hs⟩ := formula_global h hH hB hd hp
    have he : Subgroup.closure (insert (1 : Motion) (H : Set Motion)) = H := by
      rw [insert_eq_of_mem H.one_mem, Subgroup.closure_eq]
    refine ⟨(1, none), valid_none 1 (by rwa [he]) (by rwa [he]), ?_⟩
    intro K hle _ hk _ hr
    let b : K × Bool := (⟨a.1.val, hle a.1.property⟩, a.2)
    refine ⟨b, ?_⟩
    intro g hg hg'
    obtain ⟨y, -, hy⟩ := hr g hg hg'
    have hcont : ContinuousAt (formula b) (pt g) := by
      unfold formula
      split
      · exact continuousAt_act _ (hk.den_pt b.1.property hg)
      · exact continuousAt_const
    exact readCode_eq_of_dense (h.dense_region hH hB) hd hs ⟨_, hy⟩ hcont
  push Not at hp
  obtain ⟨x, hx, hn⟩ := hp
  let y := readCode c x
  have hy : Avoid H (insert y B) := by
    intro g hg
    rintro (he | hb)
    · exact hn (⟨g, hg⟩, false) he.symm
    exact ha g hg hb
  have hmiss : ∀ g ∈ H, act g x ∉ insert y B := by
    intro g hg
    rintro (he | hb)
    · exact hn (⟨g, hg⟩, true) he.symm
    exact region_misses hx g hg hb
  have hcard : #↥(insert y B) < 𝔠 := mk_insert_le.trans_lt (add_lt_of_lt
    aleph0_lt_continuum.le hB (one_lt_aleph0.trans aleph0_lt_continuum))
  obtain ⟨g, he, hg, h', ha', -⟩ := h.extend hH hcard hy hx hmiss 1
  refine ⟨(g, some y), ⟨h', ?_⟩, ?_⟩
  · rw [ban_some, union_comm, singleton_union]
    exact ha'
  intro K _ hmem _ hak hr
  obtain ⟨a, hka, had⟩ := hr g hmem hg
  rw [he] at had
  exact (hak a hka (by rw [ban_some]; exact mem_singleton_iff.mpr had.read_eq.symm)).elim

theorem stage (h : Good H) (ha : Avoid H B) (hH : #H < 𝔠) (hB : #B < 𝔠)
    (r : Request) : ∃ m, Valid H B m ∧ Meets r H m := by
  rcases r with c | ⟨w, d, i⟩
  · exact stage_code h ha hH hB c
  · exact stage_open h ha hH hB w d i

end TopologyByExample.OpenProblems.Solutions.TbeOp2656
