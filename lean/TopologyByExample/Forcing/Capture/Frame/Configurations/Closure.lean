/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.QPieces
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Extend
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.CohenSymmetry.Bounds
public import TopologyByExample.Forcing.Model.DependentChoice

/-!
# Closing a set under an operation on finite subsets

The resulting set belongs to the model and admits induction for arbitrary
predicates, including those from a later model. If the starting set is
countable the closure remains countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices
open Capture.Trace (Domain Small)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {K U A B f E : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A finite set of elements of an internal set belongs to the model. -/
theorem small_mem (hu : U ∈ V) (he : Small U E) : E ∈ V :=
  trans (finSubsetsIn_mem hu) ((Capture.Coding.fin_iff hu).mpr he)

/-- An operation with one value for every finite input. -/
def Operation (U : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ E, Small U E → ∃! y, y ∈ U ∧ R E y

/-- One application of the operation to each finite set of arguments. -/
def Step (U : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) (A B : ZFSet.{u}) : Prop :=
  ∀ y, y ∈ B ↔ y ∈ A ∨ y ∈ U ∧ ∃ E, Small A E ∧ R E y

/-- Step formation is first-order. -/
theorem def_step (hu : U ∈ V) (hr : Definable2 V R) : Definable2 V (Step U R) := by
  have hd : Definable2 V fun A B ↦ ∀ y ∈ V, y ∈ B ↔ y ∈ A ∨
      y ∈ U ∧ ∃ E ∈ V, E ⊆ A ∧ IsFiniteIn V E ∧ R E y := by
    zfdef [definable1_isFiniteIn, hr]
  refine hd.of_iff fun ρ hρ ↦ ?_
  have he (y) : (y ∈ ρ 0 ∨ y ∈ U ∧ ∃ E ∈ V, E ⊆ ρ 0 ∧ IsFiniteIn V E ∧ R E y) ↔
      (y ∈ ρ 0 ∨ y ∈ U ∧ ∃ E, Small (ρ 0) E ∧ R E y) := by
    refine or_congr Iff.rfl (and_congr Iff.rfl ?_)
    constructor
    · rintro ⟨E, -, hs, hf, h⟩
      exact ⟨E, ⟨IsFiniteIn.finite hf, hs⟩, h⟩
    rintro ⟨E, hs, h⟩
    have hev := small_mem (hρ 0) hs
    exact ⟨E, hev, hs.2, isFiniteIn_of_finite hev hs.1, h⟩
  refine ⟨fun h y ↦ ?_, fun h y _ ↦ (h y).trans (he y).symm⟩
  refine ⟨fun hy ↦ (he y).mp ((h _ (trans (hρ 1) hy)).mp hy), fun hy ↦ ?_⟩
  have hv : y ∈ V := hy.elim (fun h ↦ trans (hρ 0) h) (fun h ↦ trans hu h.1)
  exact (h _ hv).mpr ((he y).mpr hy)

/-- Take a step and retain countability when applicable. -/
theorem take_step (hu : U ∈ V) (hr : Definable2 V R) (ho : Operation U R)
    (ha : A ∈ powersetIn V U) :
    ∃ B ∈ powersetIn V U, Step U R A B ∧ (IsCountableIn V A → IsCountableIn V B) := by
  obtain ⟨ha, hs⟩ := (mem_powersetIn hu).mp ha
  have hi := finSubsetsIn_mem ha
  have hm {E} (he : Small A E) : Small U E := ⟨he.1, fun _ h ↦ hs (he.2 h)⟩
  obtain ⟨f, hf, hff, h⟩ := exists_selector_of_definable hi hu hr fun E he ↦
    (ho _ (hm ((Capture.Coding.fin_iff ha).mp he))).exists
  have hsv : ran f ⊆ U := by
    intro y hy
    obtain ⟨_, h⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hff.1 h)).2
  refine ⟨A ∪ ran f, (mem_powersetIn hu).mpr ⟨union_mem ha (ran_mem hf),
    fun _ he ↦ (ZFSet.mem_union.mp he).elim (fun h ↦ hs h) (fun h ↦ hsv h)⟩,
    fun y ↦ ?_, fun hc ↦ isCountableIn_union ha (ran_mem hf) hc
      (isCountableIn_ran hi (Capture.Coding.fin_countable ha hc) hf hff)⟩
  rw [ZFSet.mem_union]
  refine or_congr Iff.rfl ⟨fun hy ↦ ⟨hsv hy, ?_⟩, ?_⟩
  · obtain ⟨E, he, rfl⟩ := (CohenSymmetry.range_iff hff).mp hy
    exact ⟨_, (Capture.Coding.fin_iff ha).mp he, h _ he⟩
  rintro ⟨hy, E, he, hR⟩
  have hi := (Capture.Coding.fin_iff ha).mpr he
  have eq := (ho _ (hm he)).unique ⟨apply_mem_codomain hff hi, h _ hi⟩ ⟨hy, hR⟩
  exact (CohenSymmetry.range_iff hff).mpr ⟨_, hi, eq⟩

/-- The value of a step is unique. -/
theorem Step.unique {C : ZFSet.{u}} (h : Step U R A B) (h' : Step U R A C) : B = C :=
  ZFSet.ext fun y ↦ (h y).trans (h' y).symm

/-- The stages of the closure form an internal increasing sequence. -/
theorem stages (hu : U ∈ V) (hr : Definable2 V R) (ho : Operation U R)
    (hk : K ∈ V) (hs : K ⊆ U) :
    ∃ f ∈ V, ZFSet.IsFunc ZFSet.omega (powersetIn V U) f ∧ apply f ∅ = K ∧
      (∀ n : ℕ, Step U R (apply f (zfNat n)) (apply f (zfNat (n+1)))) ∧
      (∀ i j : ℕ, i ≤ j → apply f (zfNat i) ⊆ apply f (zfNat j)) ∧
      (IsCountableIn V K → IsCountableIn V (ZFSet.sUnion (ran f))) := by
  have hd : Definable3 V fun _ A B ↦ Step U R A B := by zfdef [def_step hu hr]
  obtain ⟨f, hf, hff, h0, h⟩ := exists_sequence_of_definable (powersetIn_mem hu)
    ((mem_powersetIn hu).mpr ⟨hk, hs⟩) hd fun _ _ _ ha ↦ by
      obtain ⟨B, hb, h, -⟩ := take_step hu hr ho ha
      exact ⟨_, hb, h⟩
  have ht (n : ℕ) : Step U R (apply f (zfNat n)) (apply f (zfNat (n+1))) :=
    h _ (zfNat_mem_omega n)
  refine ⟨_, hf, hff, h0, ht, fun i j hle ↦ ?_, fun hc ↦ ?_⟩
  · induction hle with
    | refl => exact fun _ h ↦ h
    | step h ih => exact fun _ hy ↦ (ht _ _).mpr (.inl (ih hy))
  refine isCountableIn_sUnion_of_isCountableIn (ran_mem hf)
    (isCountableIn_ran omega_mem isCountableIn_omega hf hff) fun A ha ↦ ?_
  obtain ⟨m, hm, rfl⟩ := (CohenSymmetry.range_iff hff).mp ha
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
  clear hm ha
  induction n with
  | zero => exact h0.symm ▸ hc
  | succ n ih =>
    obtain ⟨B, -, hb, h⟩ := take_step hu hr ho (apply_mem_codomain hff (zfNat_mem_omega n))
    exact hb.unique (ht n) ▸ h ih

end TopologyByExample.Forcing.CaptureFrame
