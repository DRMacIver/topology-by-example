/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Base
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Topology.Baire.Lemmas

/-!
# Closed relations coding partial continuous functions

At a point of the original domain the closure of the graph has a singleton
section. These sections suffice to test every partial continuous map, even
when its domain is an arbitrary subset.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal Topology Function
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449.Rigid

/-- A closed relation on the square. -/
abbrev Code := {s : Set (Z × Z) // IsClosed s}

/-- The relation has exactly the indicated value at the given point. -/
def Reads (q : Code) (x y : Z) : Prop := (x, y) ∈ q.val ∧ ∀ z, (x, z) ∈ q.val → z = y

/-- A total function agreeing with every singleton section. -/
def eval (q : Code) (x : Z) : Z := by
  classical
  exact if h : ∃ y, (x, y) ∈ q.val then h.choose else (0, 0)

/-- Singleton sections determine the value regardless of the default. -/
theorem Reads.eq {q : Code} {x y : Z} (h : Reads q x y) : eval q x = y := by
  have he : ∃ z, (x, z) ∈ q.val := ⟨y, h.1⟩
  rw [eval, dite_eq_left he]
  exact h.2 _ he.choose_spec

/-- Code a map by closing its graph. -/
def code {s : Set Z} (f : s → Z) : Code :=
  ⟨closure (range fun x : s ↦ (x.val, f x)), isClosed_closure⟩

/-- Continuity on the domain excludes additional values there. -/
theorem reads_code {s : Set Z} {f : s → Z} (hf : Continuous f) (x : s) :
    Reads (code f) x.val (f x) := by
  refine ⟨subset_closure (mem_range_self x), ?_⟩
  intro y hy
  by_contra hne
  obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ := t2_separation (Ne.symm hne)
  obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp (hu.preimage hf)
  have hx : x ∈ Subtype.val ⁻¹' W := he.symm ▸ (show x ∈ f ⁻¹' U from hxu)
  obtain ⟨_, ⟨h1, h2⟩, z, rfl⟩ := mem_closure_iff.mp hy _ (hw.prod hv) ⟨hx, hyv⟩
  have hz : z ∈ Subtype.val ⁻¹' W := h1
  rw [he] at hz
  exact hd.notMem_of_mem_left hz h2

/-- The initial ordinal of the continuum, as a well-ordered type. -/
abbrev Stage := (𝔠 : Cardinal.{0}).ord.ToType

/-- Every stage has fewer than continuum many predecessors. -/
theorem prev_small (i : Stage) : #(Iio i) < 𝔠 := by
  have he : #Stage = 𝔠 := by simp [Stage]
  exact (Cardinal.mk_Iio_lt i (by rw [he, Ordinal.type_toType])).trans_eq he

open TopologicalSpace in
private theorem code_small : #Code ≤ 𝔠 := by
  obtain ⟨B, hb, _, ht⟩ := exists_countable_basis (Z × Z)
  let test := fun q : Code ↦ {U : B | U.val ⊆ q.valᶜ}
  have recover (q : Code) : q.valᶜ = ⋃ U ∈ test q, U.val := by
    refine Subset.antisymm ?_ (iUnion₂_subset fun _ h ↦ h)
    intro x hx
    obtain ⟨U, hu, hxu, hsub⟩ := ht.isOpen_iff.mp q.property.isOpen_compl x hx
    exact mem_iUnion₂.mpr ⟨⟨U, hu⟩, hsub, hxu⟩
  have hin : Injective test := by
    intro p q he
    apply Subtype.ext
    apply compl_injective
    rw [recover p, recover q, he]
  refine (mk_le_of_injective hin).trans ?_
  rw [mk_set]
  exact (power_le_power_left two_ne_zero (le_aleph0_iff_set_countable.mpr hb)).trans
    two_power_aleph0.le

/-- Enumerate all countable sequences of codes, allowing repetitions. -/
theorem enumerate : ∃ Q : Stage → ℕ → Code, Surjective Q := by
  have hi : Nonempty (ℕ → Code) := ⟨fun _ ↦ ⟨∅, isClosed_empty⟩⟩
  obtain ⟨e⟩ : Nonempty ((ℕ → Code) ↪ Stage) := by
    apply (Cardinal.le_def _ _).mp
    rw [mk_arrow, mk_nat, lift_id, lift_id, mk_toType, card_ord]
    exact (power_le_power_right code_small).trans continuum_power_aleph0.le
  exact ⟨_, (leftInverse_invFun e.injective).surjective⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0449.Rigid
