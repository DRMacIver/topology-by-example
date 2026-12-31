/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Paths

/-!
# Basic clopen sets on the space of paths

At each countable ordinal there is a coordinate with values in ω + 1 for each
active node. The tests for individual finite values and their complements generate
the topology. The bases below a given height are defined for partial tables too.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H F x p s a b c d i n A B : ZFSet.{u}}

/-- The coordinate at node `s` of level `a` read from the table `H`. -/
def read (H a s x : ZFSet.{u}) := apply (apply (apply H a) s) x

/-- Test for an isolated value of a coordinate. -/
def test (K H a s i : ZFSet.{u}) := ZFSet.sep (fun x ↦ read H a s x = i) K

/-- A test or the complement of a test. -/
def Lit (K H a s i A : ZFSet.{u}) : Prop :=
  A = test K H a s i ∨ A = K \ test K H a s i

/-- All single tests available before the indicated height. -/
def lits (V : Set ZFSet.{u}) [TransitiveModel V] (H a : ZFSet.{u}) :=
  ZFSet.sep (fun A ↦ ∃ b ∈ a, ∃ s ∈ nodes V b, ∃ i ∈ ZFSet.omega,
    Lit (paths V) H b s i A) (powersetIn V (paths V))

/-- A conjunction of tests in a fixed space. The empty conjunction gives the whole space. -/
def meet (K d : ZFSet.{u}) := ZFSet.sep (fun x ↦ ∀ A ∈ d, x ∈ A) K

/-- The basic clopen sets determined by the coordinates below `a`. -/
def base (V : Set ZFSet.{u}) [TransitiveModel V] (H a : ZFSet.{u}) :=
  ZFSet.sep (fun B ↦ ∃ d ∈ finSubsetsIn V (lits V H a), B = meet (paths V) d)
    (powersetIn V (paths V))

/-- Incidence of paths with equal projections. -/
def fibres (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.pairSep (fun z x ↦ ∃ p ∈ branches V, ∃ a ∈ aleph1In V,
    z = ZFSet.pair p a ∧ restrict x a = restrict p a)
    (ZFSet.prod (branches V) (aleph1In V)) (ends V)

/-- The compactification defined by the completed table of coordinates. -/
def space (V : Set ZFSet.{u}) [TransitiveModel V] (H : ZFSet.{u}) : Space.{u} :=
  ⟨paths V, ends V, branches V, base V H (aleph1In V), fibres V⟩

/-- Compatibility with the tree at each node. Away from the node the coordinate
is locally constant for the topology already constructed. -/
structure Splits (V : Set ZFSet.{u}) [TransitiveModel V] (H a : ZFSet.{u}) : Prop where
  mem : H ∈ V
  on_node : ∀ b ∈ a, ∀ s ∈ nodes V b, ∀ x ∈ paths V,
    restrict x b = s → read H b s x = apply x b
  off_node : ∀ b ∈ a, ∀ s ∈ nodes V b, ∀ x ∈ paths V,
    restrict x b ≠ s → ∃ A ∈ base V H b, x ∈ A ∧ ∀ y ∈ A, read H b s y = read H b s x

variable {K : ZFSet.{u}}

theorem test_mem (hK : K ∈ V) (hH : H ∈ V) (ha : a ∈ V) (hs : s ∈ V) (hi : i ∈ V) :
    test K H a s i ∈ V := by
  unfold test read
  exact sep_mem_of_definable (by zfdef) hK

theorem mem_test : x ∈ test K H a s i ↔ x ∈ K ∧ read H a s x = i := ZFSet.mem_sep

theorem Lit.sub (h : Lit K H a s i A) : A ⊆ K := by
  rcases h with rfl | rfl
  · exact ZFSet.sep_subset
  · exact fun _ hz ↦ (ZFSet.mem_sdiff.mp hz).1

theorem Lit.same {y : ZFSet.{u}} (h : Lit K H a s i A) (hy : y ∈ K) (hx : x ∈ A)
    (he : read H a s y = read H a s x) : y ∈ A := by
  rcases h with rfl | rfl
  · exact mem_test.mpr ⟨hy, he.trans (mem_test.mp hx).2⟩
  · obtain ⟨hK, hn⟩ := ZFSet.mem_sdiff.mp hx
    exact ZFSet.mem_sdiff.mpr ⟨hy, fun hm ↦ hn
      (mem_test.mpr ⟨hK, he.symm.trans (mem_test.mp hm).2⟩)⟩

theorem lit_iff : Lit K H a s i A ↔ A ⊆ K ∧
    ((∀ x ∈ K, x ∈ A ↔ read H a s x = i) ∨ (∀ x ∈ K, x ∈ A ↔ read H a s x ≠ i)) := by
  refine ⟨fun h ↦ ⟨h.sub, ?_⟩, ?_⟩
  · rcases h with rfl | rfl
    · exact .inl fun x hx ↦ by simp only [mem_test, hx, true_and]
    · exact .inr fun x hx ↦ by simp only [ZFSet.mem_sdiff, mem_test, hx, true_and, ne_eq]
  · rintro ⟨hs, h | h⟩
    · left
      ext x
      rw [mem_test]
      exact ⟨fun hx ↦ ⟨hs hx, (h x (hs hx)).mp hx⟩, fun hx ↦ (h x hx.1).mpr hx.2⟩
    · right
      ext x
      rw [ZFSet.mem_sdiff, mem_test]
      by_cases hx : x ∈ K
      · simp only [hx, true_and, h x hx, ne_eq]
      · exact iff_of_false (fun he ↦ hx (hs he)) (fun he ↦ hx he.1)

theorem lits_mem (hH : H ∈ V) (ha : a ∈ V) : lits V H a ∈ V := by
  have hR := branches_mem (V := V)
  have hK := paths_mem (V := V)
  have hw := omega_mem (M := V)
  have eq : lits V H a = ZFSet.sep (fun A ↦ ∃ b ∈ a, ∃ s ∈ branches V, dom s ⊆ b ∧
      ∃ i ∈ ZFSet.omega, A ⊆ paths V ∧
        ((∀ x ∈ paths V, x ∈ A ↔ read H b s x = i) ∨
          (∀ x ∈ paths V, x ∈ A ↔ read H b s x ≠ i))) (powersetIn V (paths V)) := by
    ext A
    simp only [lits, ZFSet.mem_sep, mem_nodes, lit_iff, and_assoc]
  rw [eq]
  unfold read
  exact sep_mem_of_definable (by zfdef) (powersetIn_mem hK)

theorem mem_lits (hH : H ∈ V) (ha : a ∈ V) : A ∈ lits V H a ↔
    ∃ b ∈ a, ∃ s ∈ nodes V b, ∃ i ∈ ZFSet.omega, Lit (paths V) H b s i A := by
  rw [lits, ZFSet.mem_sep]
  refine and_iff_right_of_imp fun h ↦ ?_
  obtain ⟨b, hb, s, hs, i, hi, hl⟩ := h
  have hm := test_mem paths_mem hH (trans ha hb) (trans (nodes_mem (trans ha hb)) hs)
    (trans omega_mem hi)
  refine (mem_powersetIn paths_mem).mpr ⟨?_, hl.sub⟩
  rcases hl with rfl | rfl
  exacts [hm, sdiff_mem paths_mem hm]

theorem mem_meet : x ∈ meet K d ↔ x ∈ K ∧ ∀ A ∈ d, x ∈ A := ZFSet.mem_sep

theorem meet_mem (hK : K ∈ V) (hd : d ∈ V) : meet K d ∈ V :=
  sep_mem_of_definable (by zfdef) hK

theorem base_mem (hH : H ∈ V) (ha : a ∈ V) : base V H a ∈ V := by
  have hK := paths_mem (V := V)
  have hf := finSubsetsIn_mem (lits_mem hH ha)
  have eq : base V H a = ZFSet.sep (fun B ↦ ∃ d ∈ finSubsetsIn V (lits V H a),
      ∀ x ∈ paths V, x ∈ B ↔ ∀ A ∈ d, x ∈ A) (powersetIn V (paths V)) := by
    ext B
    rw [base, ZFSet.mem_sep, ZFSet.mem_sep]
    apply and_congr_right
    intro hB
    refine exists_congr fun d ↦ and_congr_right fun _ ↦ ⟨?_, ?_⟩
    · rintro rfl x hx
      exact mem_meet.trans (and_iff_right hx)
    · intro h
      exact ZFSet.ext fun x ↦ ⟨fun hx ↦
        have h1 := ((mem_powersetIn hK).mp hB).2 hx
        mem_meet.mpr ⟨h1, (h x h1).mp hx⟩, fun hx ↦
          (h x (mem_meet.mp hx).1).mpr (mem_meet.mp hx).2⟩
  rw [eq]
  exact sep_mem_of_definable (by zfdef) (powersetIn_mem hK)

theorem mem_base (hH : H ∈ V) (ha : a ∈ V) : B ∈ base V H a ↔
    ∃ d ∈ finSubsetsIn V (lits V H a), B = meet (paths V) d := by
  rw [base, ZFSet.mem_sep]
  refine and_iff_right_of_imp ?_
  rintro ⟨d, hd, rfl⟩
  exact (mem_powersetIn paths_mem).mpr
    ⟨meet_mem paths_mem (trans (finSubsetsIn_mem (lits_mem hH ha)) hd), ZFSet.sep_subset⟩

theorem base_sub (h : A ∈ base V H a) : A ⊆ paths V :=
  ((mem_powersetIn paths_mem).mp (ZFSet.mem_sep.mp h).1).2

theorem base_top (hH : H ∈ V) (ha : a ∈ V) : paths V ∈ base V H a := by
  refine (mem_base hH ha).mpr ⟨_, empty_mem_finSubsetsIn (lits_mem hH ha), ?_⟩
  ext x
  simp only [mem_meet, ZFSet.notMem_empty, false_implies, implies_true, and_true]

theorem lits_mono (hs : a ⊆ b) : lits V H a ⊆ lits V H b := by
  intro A hA
  obtain ⟨hm, c, hc, h⟩ := ZFSet.mem_sep.mp hA
  exact ZFSet.mem_sep.mpr ⟨hm, c, hs hc, h⟩

theorem lits_sub (h : A ∈ lits V H a) : A ⊆ paths V :=
  ((mem_powersetIn paths_mem).mp (ZFSet.mem_sep.mp h).1).2

theorem base_mono (hH : H ∈ V) (ha : a ∈ V) (hb : b ∈ V) (hs : a ⊆ b) :
    base V H a ⊆ base V H b := by
  intro B hB
  obtain ⟨d, hd, rfl⟩ := (mem_base hH ha).mp hB
  obtain ⟨hsd, hf⟩ := (mem_finSubsetsIn_iff (lits_mem hH ha)).mp hd
  exact (mem_base hH hb).mpr
    ⟨_, mem_finSubsetsIn_of_finite (lits_mem hH hb) hf (fun _ hz ↦ lits_mono hs (hsd hz)), rfl⟩

theorem lit_basic (hH : H ∈ V) (ha : a ∈ V) (hl : A ∈ lits V H a) : A ∈ base V H a := by
  refine (mem_base hH ha).mpr ⟨_, singleton_mem_finSubsetsIn (lits_mem hH ha) hl, ?_⟩
  ext x
  simp only [mem_meet, ZFSet.mem_singleton, forall_eq]
  exact (and_iff_right_of_imp fun hx ↦ lits_sub hl hx).symm

theorem base_inter (hH : H ∈ V) (ha : a ∈ V) (hA : A ∈ base V H a) (hB : B ∈ base V H a) :
    A ∩ B ∈ base V H a := by
  obtain ⟨d, hd, rfl⟩ := (mem_base hH ha).mp hA
  obtain ⟨e, he, rfl⟩ := (mem_base hH ha).mp hB
  refine (mem_base hH ha).mpr ⟨_, union_mem_finSubsetsIn (lits_mem hH ha) hd he, ?_⟩
  ext x
  simp only [ZFSet.mem_inter, mem_meet, ZFSet.mem_union, or_imp, forall_and]
  tauto

theorem base_compl (hH : H ∈ V) (ha : a ∈ V) (hA : A ∈ base V H a) (hx : x ∈ paths V)
    (he : x ∉ A) : ∃ B ∈ base V H a, x ∈ B ∧ ∀ y ∈ B, y ∉ A := by
  obtain ⟨d, hd, rfl⟩ := (mem_base hH ha).mp hA
  have hn : ¬ ∀ B ∈ d, x ∈ B := fun h ↦ he (mem_meet.mpr ⟨hx, h⟩)
  push Not at hn
  obtain ⟨B, hb, hm⟩ := hn
  obtain ⟨b, hba, s, hs, i, hi, hl⟩ := (mem_lits hH ha).mp
    (subset_of_mem_finSubsetsIn (lits_mem hH ha) hd hb)
  rcases hl with rfl | rfl
  · refine ⟨_, lit_basic hH ha ((mem_lits hH ha).mpr ⟨b, hba, s, hs, i, hi, .inr rfl⟩),
      ZFSet.mem_sdiff.mpr ⟨hx, hm⟩, ?_⟩
    exact fun _ hy h ↦ (ZFSet.mem_sdiff.mp hy).2 ((mem_meet.mp h).2 _ hb)
  · refine ⟨_, lit_basic hH ha ((mem_lits hH ha).mpr ⟨b, hba, s, hs, i, hi, .inl rfl⟩),
      by_contra fun h ↦ hm (ZFSet.mem_sdiff.mpr ⟨hx, h⟩), ?_⟩
    exact fun _ hy h ↦ (ZFSet.mem_sdiff.mp ((mem_meet.mp h).2 _ hb)).2 hy

theorem Splits.sub (h : Splits V H a) (hs : b ⊆ a) : Splits V H b :=
  ⟨h.mem, fun c hc ↦ h.on_node c (hs hc), fun c hc ↦ h.off_node c (hs hc)⟩

end TopologyByExample.Forcing.Tracked
