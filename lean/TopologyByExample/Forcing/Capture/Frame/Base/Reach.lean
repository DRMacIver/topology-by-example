/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Calculus

/-!
# Finite recursions on configurations

The graph of a run up to any given finite stage is a configuration. Its last
state is characterized by a first-order formula asking for predecessors all
the way back to the initial state.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}

variable {z n a b : ZFSet.{u}}

/-- The finite configurations over `S`, with finiteness checked externally. -/
def Small (S z : ZFSet.{u}) : Prop := {x | x ∈ z}.Finite ∧ z ⊆ S

namespace Small

/-- A finite configuration belongs to the domain. -/
theorem mem (hz : Small S z) (h : Domain S) : z ∈ S := h.finite hz.1 hz.2

/-- The empty set is a finite configuration. -/
theorem empty : Small S ∅ := ⟨by simp, fun _ he ↦ (ZFSet.notMem_empty _ he).elim⟩

/-- Insert one more element. -/
theorem insert (hz : Small S z) (hx : x ∈ S) : Small S (insert x z) :=
  ⟨(hz.1.insert x).subset (fun _ he ↦ ZFSet.mem_insert_iff.mp he),
    fun _ he ↦ (ZFSet.mem_insert_iff.mp he).elim (fun he ↦ he.symm ▸ hx) (fun he ↦ hz.2 he)⟩

/-- Take a subset. -/
theorem subset (hz : Small S z) (ha : a ⊆ z) : Small S a :=
  ⟨hz.1.subset fun _ he ↦ ha he, fun _ he ↦ hz.2 (ha he)⟩

/-- The union of two finite configurations is finite. -/
theorem union (ha : Small S a) (hb : Small S b) : Small S (a ∪ b) :=
  ⟨(ha.1.union hb.1).subset (fun _ he ↦ ZFSet.mem_union.mp he),
    fun _ he ↦ (ZFSet.mem_union.mp he).elim (fun he ↦ ha.2 he) (fun he ↦ hb.2 he)⟩

end Small

/-- Insertion on the domain expressed through its elements. -/
theorem insert_ternary (h : Algebra S B) :
    Ternary S B (fun x y z ↦ insert x y = z) := by
  have h' : Ternary S B (fun x y z ↦ ∀ t ∈ S, (t = x ∨ t ∈ y) ↔ t ∈ z) := by trace_def h
  refine Read.of_iff h.toDomain h' fun ρ hρ ↦ ?_
  change (∀ t ∈ S, (t = ρ 0 ∨ t ∈ ρ 1) ↔ t ∈ ρ 2) ↔ insert (ρ 0) (ρ 1) = ρ 2
  constructor
  · intro he
    ext t
    rw [ZFSet.mem_insert_iff]
    by_cases ht : t ∈ S
    · exact he t ht
    exact iff_of_false (fun hk ↦ ht (hk.elim (fun e ↦ e.symm ▸ hρ 0)
      (fun h' ↦ h.trans (hρ 1) h'))) (fun hk ↦ ht (h.trans (hρ 2) hk))
  · intro he t _
    rw [← he, ZFSet.mem_insert_iff]

/-- A finite run may contain additional states, each with its own predecessors. -/
def Run (S r : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (a L : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, ∀ y ∈ S, ZFSet.pair i y ∈ L →
    (i = ∅ ∧ y = r) ∨ ∃ j ∈ i, insert j j = i ∧ ∃ x ∈ S, ZFSet.pair j x ∈ L ∧
      R a j (ZFSet.pair x y)

/-- The states reached from the root. -/
def Reached (S r : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (a n y : ZFSet.{u}) : Prop :=
  n ∈ ZFSet.omega ∧ ∃ L ∈ S, Run S r R a L ∧ ZFSet.pair n y ∈ L

variable {r L : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The reachability test belongs to the algebra. -/
theorem reached_ternary (h : Algebra S B) (hw : ZFSet.omega ∈ B) (hr : r ∈ S)
    (hR : Ternary S B R) : Ternary S B (Reached S r R) := by
  have hL : Binary S B (Run S r R) := by
    unfold Run
    trace_def h [insert_ternary h, hR]
  unfold Reached
  trace_def h [hL]

/-- Every state in an actual finite run has a witness in the domain. -/
private theorem build_run (h : Domain S) {f : ℕ → ZFSet.{u}} (hf : ∀ i, f i ∈ S)
    (h0 : f 0 = r) (hstep : ∀ i, R a (zfNat i) (ZFSet.pair (f i) (f (i + 1)))) (k : ℕ) :
    ∃ L, Small S L ∧ Run S r R a L ∧ ZFSet.pair (zfNat k) (f k) ∈ L := by
  induction k with
  | zero =>
    refine ⟨_, Small.empty.insert (h.pair (h.nat (zfNat_mem_omega 0)) (hf 0)),
      fun i _ y _ hp ↦ ?_, ZFSet.mem_insert _ _⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hp)
    exact .inl ⟨rfl, h0⟩
  | succ k ih =>
    obtain ⟨L, hL, hrun, hp⟩ := ih
    refine ⟨_, hL.insert (h.pair (h.nat (zfNat_mem_omega (k + 1))) (hf (k + 1))),
      fun i hi y hy hp' ↦ ?_, ZFSet.mem_insert _ _⟩
    rcases ZFSet.mem_insert_iff.mp hp' with he | hm
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact .inr ⟨_, ZFSet.mem_insert _ _, rfl, _, hf k, ZFSet.mem_insert_of_mem _ hp, hstep k⟩
    rcases hrun i hi y hy hm with hz | ⟨j, hj, he, x, hx, hpx, hr⟩
    · exact .inl hz
    · exact .inr ⟨_, hj, he, _, hx, ZFSet.mem_insert_of_mem _ hpx, hr⟩

private theorem run_unique (h : Run S r R a L) {f : ℕ → ZFSet.{u}} (h0 : f 0 = r)
    (hdet : ∀ i y, y ∈ S → R a (zfNat i) (ZFSet.pair (f i) y) → y = f (i + 1))
    (k : ℕ) : ∀ y ∈ S, ZFSet.pair (zfNat k) y ∈ L → y = f k := by
  induction k with
  | zero =>
    intro y hy hp
    rcases h _ (zfNat_mem_omega 0) y hy hp with hz | ⟨j, hj, -⟩
    · exact hz.2.trans h0.symm
    · exact (ZFSet.notMem_empty _ hj).elim
  | succ k ih =>
    intro y hy hp
    rcases h _ (zfNat_mem_omega (k + 1)) y hy hp with hz | ⟨j, hj, he, x, hx, hpx, hr⟩
    · exact (Nat.succ_ne_zero k (zfNat_injective (hz.1 : zfNat.{u} (k + 1) = zfNat 0))).elim
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hj)
    obtain rfl := Nat.succ.inj (zfNat_injective (he : zfNat.{u} (j + 1) = zfNat (k + 1)))
    rw [ih x hx hpx] at hr
    exact hdet _ y hy hr

/-- The reachability test computes the unique state of a deterministic recursion. -/
theorem reached_iff (h : Domain S) {f : ℕ → ZFSet.{u}} (hf : ∀ i, f i ∈ S)
    (h0 : f 0 = r) (hstep : ∀ i, R a (zfNat i) (ZFSet.pair (f i) (f (i + 1))))
    (hdet : ∀ i y, y ∈ S → R a (zfNat i) (ZFSet.pair (f i) y) → y = f (i + 1))
    {y : ZFSet.{u}} (hy : y ∈ S) (k : ℕ) :
    Reached S r R a (zfNat k) y ↔ y = f k := by
  refine ⟨fun ⟨_, L, _, hr, hp⟩ ↦ run_unique hr h0 hdet k y hy hp, ?_⟩
  rintro rfl
  obtain ⟨L, hL, hrun, hp⟩ := build_run h hf h0 hstep k
  exact ⟨zfNat_mem_omega _, L, hL.mem h, hrun, hp⟩

end Trace

end TopologyByExample.Forcing.Capture
