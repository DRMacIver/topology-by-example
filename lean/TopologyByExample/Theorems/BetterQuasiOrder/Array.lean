/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BetterQuasiOrder.Index

/-!
# Countable-range Borel arrays

Use countable-range Borel functions on the Ellentuck space so that all
pointwise relabellings and eventually constant limits remain arrays.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BetterQuasiOrder

variable {Q S : Type*}

/-- A discrete-valued Borel array with countable range. -/
structure BorelArray (f : Ellentuck → Q) : Prop where
  countable : (range f).Countable
  fibre : ∀ q, MeasurableSet {X | f X = q}

namespace BorelArray

variable {f : Ellentuck → Q} {g : Ellentuck → S}

/-- Constant labellings are arrays. -/
theorem const (q : Q) : BorelArray (fun _ ↦ q) := by
  refine ⟨(countable_singleton q).mono (by rintro _ ⟨_, rfl⟩; rfl), fun x ↦ ?_⟩
  by_cases h : q = x <;> simp [h]

/-- The first member is an array. -/
theorem head : BorelArray first := by
  refine ⟨to_countable _, fun n ↦ ?_⟩
  exact (isClosed_singleton.preimage continuous_first).measurableSet

/-- Test an arbitrary property of the values of an array. -/
theorem test (hf : BorelArray f) (p : Q → Prop) : MeasurableSet {X | p (f X)} := by
  have hc : {x | x ∈ range f ∧ p x}.Countable := hf.countable.mono fun _ h ↦ h.1
  refine (MeasurableSet.biUnion hc (f := fun x ↦ {X | f X = x}) (fun x _ ↦ hf.fibre x)).congr ?_
  ext X
  rw [mem_iUnion₂]
  exact ⟨fun ⟨x, h, he⟩ ↦ show p (f X) from (show f X = x from he).symm ▸ h.2,
    fun h ↦ ⟨f X, ⟨mem_range_self X, h⟩, rfl⟩⟩

/-- Relabel an array by an arbitrary function. -/
theorem map (hf : BorelArray f) (h : Q → S) : BorelArray (fun X ↦ h (f X)) :=
  ⟨(hf.countable.image h).mono (by rintro _ ⟨X, rfl⟩; exact ⟨_, mem_range_self X, rfl⟩),
    fun q ↦ hf.test (fun v ↦ h v = q)⟩

/-- Combine two arrays. -/
theorem pair (hf : BorelArray f) (hg : BorelArray g) : BorelArray (fun X ↦ (f X, g X)) := by
  refine ⟨(hf.countable.prod hg.countable).mono ?_, ?_⟩
  · rintro _ ⟨X, rfl⟩
    exact ⟨mem_range_self _, mem_range_self _⟩
  · rintro ⟨q, s⟩
    simp only [Prod.mk.injEq]
    exact (hf.fibre q).inter (hg.fibre s)

/-- Precompose with the shift. -/
theorem shifted (hf : BorelArray f) : BorelArray (fun X ↦ f (shift X)) :=
  ⟨hf.countable.mono (by rintro _ ⟨X, rfl⟩; exact mem_range_self _),
    fun q ↦ continuous_shift.measurable (hf.fibre q)⟩

/-- Update an array on a subcone. -/
theorem replace {h : Ellentuck → Q} (hf : BorelArray f) (hh : BorelArray h)
    (A : Ellentuck) [DecidablePred (· ≤ A)] :
    BorelArray (fun X ↦ if X ≤ A then h X else f X) := by
  refine ⟨(hh.countable.union hf.countable).mono ?_, ?_⟩
  · rintro _ ⟨X, rfl⟩
    dsimp only
    split
    · exact .inl (mem_range_self _)
    · exact .inr (mem_range_self _)
  · intro q
    have hc := (isOpen_cone A).measurableSet
    refine ((hc.inter (hh.fibre q)).union (hc.compl.inter (hf.fibre q))).congr ?_
    ext X
    by_cases he : X ≤ A <;> simp [he]

/-- Countable pointwise limits with eventual equality preserve the array property. -/
theorem stable {a : ℕ → Ellentuck → Q} (ha : ∀ i, BorelArray (a i))
    (h : ∀ X, ∃ i, ∀ j ≥ i, a j X = f X) : BorelArray f := by
  refine ⟨(countable_iUnion (fun i ↦ (ha i).countable)).mono ?_, ?_⟩
  · rintro _ ⟨X, rfl⟩
    obtain ⟨i, hi⟩ := h X
    exact mem_iUnion.mpr ⟨i, X, hi i le_rfl⟩
  · intro q
    have hm : MeasurableSet (⋃ i, ⋂ j ≥ i, {X | a j X = q}) :=
      MeasurableSet.iUnion fun _ ↦ MeasurableSet.iInter fun j ↦
        MeasurableSet.iInter fun _ ↦ (ha j).fibre q
    refine hm.congr ?_
    ext X
    simp only [mem_iUnion, mem_iInter, mem_ofPred_eq]
    obtain ⟨i, hi⟩ := h X
    constructor
    · rintro ⟨k, hk⟩
      exact (hi (max i k) (le_max_left _ _)).symm.trans (hk _ (le_max_right _ _))
    · exact fun he ↦ ⟨i, fun j hj ↦ (hi j hj).trans he⟩

/-- Thin to a cone on which a fixed relation always or never holds at a shift. -/
theorem compare (hf : BorelArray f) (r : Q → Q → Prop) (A : Ellentuck) :
    ∃ B ≤ A, (∀ X ≤ B, r (f X) (f (shift X))) ∨ ∀ X ≤ B, ¬ r (f X) (f (shift X)) :=
  homogeneous A ((hf.pair hf.shifted).test fun p ↦ r p.1 p.2)

end BorelArray

end TopologyByExample.BetterQuasiOrder
