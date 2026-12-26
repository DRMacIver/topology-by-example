/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Seed
public import TopologyByExample.Forcing.Boolean.Canonical

/-!
# Reading a ground forcing from a guide

At a coordinate presenting a ground forcing, reading the guide letter
identifies the successor with the product of the prefix and that forcing
up to dense embedding. At the first coordinate one can omit the prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.Seed

open TransitiveModel CapturePatterns

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
  {P : ForcingPoset V} {f j p q n : ZFSet.{u}} (S : Seed P wide)

/-- Read the ground condition, taking the top element when the coordinate is absent. -/
def read (j p : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if j ∈ dom p then apply S.index (apply (guide p (letters V wide)) j) else P.one

/-- The same ground reading is definable in every larger model. -/
theorem read_def_of_subset {W : Set ZFSet.{u}} [TransitiveModel W] (hv : V ⊆ W) (hj : j ∈ V) :
    Definable2 W (fun p q ↦ q = S.read j p) := by
  have hi := hv S.mem
  have ho := hv P.one_mem
  have hl := hv (letters_mem (V := V) (wide := wide))
  have hj' := hv hj
  have hd : Definable2 W (fun p q ↦
      (j ∈ dom p → q = apply S.index (apply (guide p (letters V wide)) j)) ∧
      (j ∉ dom p → q = P.one)) := by
    zfdef [guideOn_def hl, guideOn_internal hl, apply_def (V := W), apply_internal (V := W)]
  refine hd.of_iff fun ρ _ ↦ ?_
  change _ ↔ ρ 1 = S.read j (ρ 0)
  by_cases h : j ∈ dom (ρ 0) <;> simp only [read, h, ↓reduceIte, not_true_eq_false,
    true_implies, false_implies, not_false_eq_true, and_true, true_and]

/-- Definability of the reading operation. -/
theorem read_def (hj : j ∈ V) : Definable2 V (fun p q ↦ q = S.read j p) :=
  S.read_def_of_subset (Set.Subset.refl _) hj

/-- An absent coordinate contributes the weakest condition. -/
theorem read_of_notMem (hj : j ∉ dom p) : S.read j p = P.one := by
  rw [read, ite_eq_right hj]

/-- The empty graph is sent to the weakest condition. -/
theorem read_empty (j : ZFSet.{u}) : S.read j ∅ = P.one :=
  S.read_of_notMem (fun h ↦ ZFSet.notMem_empty _ (mem_dom.mp h).choose_spec)

/-- A supported coordinate contributes exactly the condition indexed by the letter. -/
theorem read_of_mem {i : ZFSet.{u}} (hp : C.Valid i p) (h : ZFSet.pair j n ∈ guide p C.indices) :
    S.read j p = apply S.index n := by
  have hj := mem_dom.mpr ⟨_, h⟩
  rw [hp.dom_eq] at hj
  rw [read, ite_eq_left hj, apply_eq_of_mem (C.sys.function hp.pattern) h]

/-- Reading a valid condition gives a ground condition. -/
theorem read_mem {i : ZFSet.{u}} (hp : C.Valid i p) : S.read j p ∈ P.P := by
  by_cases h : j ∈ dom p
  · obtain ⟨n, hn, -, -, he, -⟩ := hp.parts h
    rw [S.read_of_mem hp he]
    exact apply_mem_codomain S.fn hn
  rw [S.read_of_notMem h]
  exact P.one_mem_P

section Last

variable (I : C.Iter f (insert j j)) (hf : apply f j = S.row C j)

include hf in
/-- Successor comparison splits into two order comparisons and retention of support. -/
theorem last_iff (hp : p ∈ I.poset.P) (hq : q ∈ I.poset.P) :
    I.poset.Le p q ↔ I.prev.poset.Le (restrict p j) (restrict q j) ∧
      (j ∈ dom q → j ∈ dom p) ∧ P.Le (S.read j p) (S.read j q) := by
  have hp' := I.mem_iff.mp hp
  have hq' := I.mem_iff.mp hq
  rw [I.last_iff hp' hq']
  refine and_congr_right fun _ ↦ ?_
  by_cases h : j ∈ dom q
  · obtain ⟨m, hm, η, hη, hg, he⟩ := hq'.parts h
    simp only [h, true_implies]
    refine and_congr_right fun h' ↦ ?_
    obtain ⟨n, hn, ξ, hξ, hg', he'⟩ := hp'.parts h'
    rw [S.read_of_mem hp' hg', S.read_of_mem hq' hg, he, he']
    exact S.test_iff hf (mem_pool.mpr (hp'.cut I.prev.mem)) hn hξ hm hη
  rw [S.read_of_notMem h]
  exact ⟨fun _ ↦ ⟨fun h' ↦ (h h').elim, P.le_one _ (S.read_mem hp')⟩,
    fun _ h' ↦ (h h').elim⟩

/-- Every letter can be attached to any prefix. -/
theorem attach (hp : p ∈ I.prev.poset.P) (hn : n ∈ C.indices) :
    ∃ q ∈ I.poset.P, restrict q j = p ∧ j ∈ dom q ∧ S.read j q = apply S.index n := by
  have hξ := omega_subset_aleph1In (M := V) ZFSet.omega_zero
  have hp' := I.prev.mem_iff.mp hp
  have h := hp'.push I.last_mem (mem_entries.mpr ⟨hn, hξ⟩)
  exact ⟨_, I.mem_iff.mpr h, push_cut hp', push_dom, S.read_of_mem h (push_guide hn)⟩

private theorem refine_pair (hp : p ∈ I.prev.poset.P) (hq : q ∈ P.P) :
    ∃ r ∈ I.poset.P, restrict r j = p ∧ j ∈ dom r ∧ P.Le (S.read j r) q := by
  obtain ⟨n, hn, hle⟩ := S.dense _ hq
  obtain ⟨r, hr, he, h, he'⟩ := S.attach I hp hn
  exact ⟨r, hr, he, h, he' ▸ hle⟩

private theorem restrict_top (j : ZFSet.{u}) : restrict (∅ : ZFSet.{u}) j = ∅ :=
  ZFSet.ext fun _ ↦ ⟨fun h ↦ (mem_restrict.mp h).1, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩

include hf in
/-- A ground row at any stage presents a product forcing. -/
theorem product : CompleteEmbedding.DenseMap I.poset (prodPoset I.prev.poset P)
    (fun p ↦ ZFSet.pair (restrict p j) (S.read j p)) where
  definable := by
    have hj := I.prev.mem
    have h : Definable2 V (fun p q ↦ ∃ x ∈ V, x = S.read j p ∧ q = ZFSet.pair (restrict p j) x) :=
      by zfdef [S.read_def hj]
    refine h.of_iff fun ρ hρ ↦ ⟨?_, fun he ↦ ⟨_, ?_, rfl, he⟩⟩
    · rintro ⟨x, -, rfl, he⟩
      exact he
    by_cases hm : j ∈ dom (ρ 0)
    · rw [read, ite_eq_left hm]
      exact apply_mem S.mem (apply_mem (guideOn_mem letters_mem (hρ 0)) hj)
    rw [S.read_of_notMem hm]
    exact P.one_mem
  maps := fun _ hp ↦ ZFSet.pair_mem_prod.mpr
    ⟨I.prev.mem_iff.mpr ((I.mem_iff.mp hp).cut I.prev.mem), S.read_mem (I.mem_iff.mp hp)⟩
  one := congrArg₂ ZFSet.pair (restrict_top j) (S.read_empty j)
  mono := by
    intro p q h
    obtain ⟨hl, -, hl'⟩ := (S.last_iff I hf h.mem_left h.mem_right).mp h
    exact prodPoset_le_iff.mpr ⟨hl, hl'⟩
  compatible := by
    rintro p hp q hq ⟨z, hz, hzp, hzq⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨r, hr, he, hj, h⟩ := S.refine_pair I ha hb
    obtain ⟨hap, hbp⟩ := prodPoset_le_iff.mp hzp
    obtain ⟨haq, hbq⟩ := prodPoset_le_iff.mp hzq
    exact ⟨r, hr, (S.last_iff I hf hr hp).mpr ⟨he ▸ hap, fun _ ↦ hj, h.trans hbp⟩,
      (S.last_iff I hf hr hq).mpr ⟨he ▸ haq, fun _ ↦ hj, h.trans hbq⟩⟩
  dense := by
    intro z hz
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨r, hr, he, -, h⟩ := S.refine_pair I ha hb
    exact ⟨r, hr, prodPoset_le_iff.mpr ⟨by rw [he]; exact .refl ha, h⟩⟩

end Last

section First

variable (I : C.Iter f (insert ∅ ∅)) (hf : apply f ∅ = S.row C ∅)

private theorem restrict_zero (p : ZFSet.{u}) : restrict p ∅ = ∅ :=
  ZFSet.ext fun _ ↦ ⟨fun h ↦ by
    obtain ⟨-, _, hx, -⟩ := mem_restrict.mp h
    exact (ZFSet.notMem_empty _ hx).elim, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩

include hf in
/-- The first cut compares by retention of support and the ground order. -/
theorem first_iff (hp : p ∈ I.poset.P) (hq : q ∈ I.poset.P) :
    I.poset.Le p q ↔ (∅ ∈ dom q → ∅ ∈ dom p) ∧ P.Le (S.read ∅ p) (S.read ∅ q) := by
  rw [S.last_iff I hf hp hq, restrict_zero, restrict_zero]
  exact and_iff_right (ForcingPoset.Le.refl I.prev.poset.one_mem_P)

include hf in
/-- At the first cut one obtains a dense embedding directly into the ground forcing. -/
theorem denseMap : CompleteEmbedding.DenseMap I.poset P (S.read ∅) where
  definable := S.read_def (empty_mem _)
  maps := fun _ hp ↦ S.read_mem (I.mem_iff.mp hp)
  one := S.read_empty ∅
  mono := fun h ↦ ((S.first_iff I hf h.mem_left h.mem_right).mp h).2
  compatible := by
    rintro p hp q hq ⟨a, ha, hap, haq⟩
    obtain ⟨r, hr, -, h, hl⟩ := S.refine_pair I I.prev.poset.one_mem_P ha
    exact ⟨r, hr, (S.first_iff I hf hr hp).mpr ⟨fun _ ↦ h, hl.trans hap⟩,
      (S.first_iff I hf hr hq).mpr ⟨fun _ ↦ h, hl.trans haq⟩⟩
  dense := by
    intro q hq
    obtain ⟨r, hr, -, -, h⟩ := S.refine_pair I I.prev.poset.one_mem_P hq
    exact ⟨r, hr, h⟩

end First

end TopologyByExample.Forcing.CaptureIteration.Plan.Seed
