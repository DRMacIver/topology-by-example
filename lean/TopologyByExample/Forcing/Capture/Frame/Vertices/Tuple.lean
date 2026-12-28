/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Sequence.Finite

/-!
# Finite powers in a transitive model

Finite tuples can be treated both as functions on a natural number in the model and as
families indexed by a finite type. We use the internal representation when forming sets
of tuples and the external one for combinatorial arguments on finite products.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a A B C x p q r n : ZFSet.{u}} {m : ℕ}

/-- Restricting the codomain to any set containing all values. -/
theorem codomain (hf : ZFSet.IsFunc A B p) (hs : ∀ i ∈ A, apply p i ∈ C) :
    ZFSet.IsFunc A C p := by
  refine ⟨fun z hz ↦ ?_, hf.2⟩
  obtain ⟨i, hi, x, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hi, (apply_eq_of_mem (isFunction_of_isFunc hf) hz) ▸ hs i hi⟩

/-- A natural number below the length of a tuple gives an internal index. -/
theorem index_mem (i : Fin m) : zfNat.{u} i.val ∈ zfNat m := zfNat_mem_iff.mpr i.isLt

/-- Every internal index comes from a finite index. -/
theorem index_cases (ha : a ∈ zfNat.{u} m) : ∃ i : Fin m, a = zfNat i.val := by
  obtain ⟨i, hi, h⟩ := mem_zfNat_nat_iff.mp ha
  exact ⟨⟨i, hi⟩, h⟩

/-- An external tuple with the specified codomain gives an internal tuple. -/
theorem tuple_func {f : Fin m → ZFSet.{u}} (hf : ∀ i, f i ∈ A) :
    ZFSet.IsFunc (zfNat m) A (zfFinSeq m f) := by
  refine ⟨fun z hz ↦ ?_, fun a ha ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := mem_zfFinSeq_iff.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨index_mem i, hf i⟩
  obtain ⟨i, rfl⟩ := index_cases ha
  refine ⟨f i, mem_zfFinSeq_iff.mpr ⟨i, rfl⟩, fun y hy ↦ ?_⟩
  obtain ⟨j, hj⟩ := mem_zfFinSeq_iff.mp hy
  obtain ⟨h, hy⟩ := ZFSet.pair_inj.mp hj
  obtain rfl : i = j := Fin.ext (zfNat_injective h)
  exact hy

/-- A tuple of elements of a model belongs to the model. -/
theorem tuple_mem {f : Fin m → ZFSet.{u}} (hf : ∀ i, f i ∈ V) : zfFinSeq m f ∈ V := by
  induction m with
  | zero => exact empty_mem _
  | succ m ih =>
    exact insert_mem (pair_mem (trans omega_mem (zfNat_mem_omega _)) (hf _))
      (ih fun i ↦ hf i.castSucc)

/-- Application of an encoded tuple to an index. -/
@[simp] theorem tuple_apply (f : Fin m → ZFSet.{u}) (i : Fin m) :
    apply (zfFinSeq m f) (zfNat i.val) = f i := by
  have h := tuple_func (A := ran (zfFinSeq m f))
    (fun i ↦ mem_ran.mpr ⟨_, mem_zfFinSeq_iff.mpr ⟨i, rfl⟩⟩ : ∀ i, f i ∈ ran (zfFinSeq m f))
  exact apply_eq_of_mem (isFunction_of_isFunc h) (mem_zfFinSeq_iff.mpr ⟨i, rfl⟩)

/-- All internal finite tuples arise from finite families. -/
theorem tuple_cases (hp : ZFSet.IsFunc (zfNat m) A p) :
    ∃ f : Fin m → ZFSet.{u}, (∀ i, f i ∈ A) ∧ p = zfFinSeq m f := by
  refine ⟨fun i ↦ apply p (zfNat i.val), fun i ↦ apply_mem_codomain hp (index_mem i), ?_⟩
  ext z
  constructor
  · intro hz
    obtain ⟨a, ha, x, -, rfl⟩ := ZFSet.mem_prod.mp (hp.1 hz)
    obtain ⟨i, rfl⟩ := index_cases ha
    exact mem_zfFinSeq_iff.mpr ⟨i, by rw [apply_eq_of_mem (isFunction_of_isFunc hp) hz]⟩
  intro hz
  obtain ⟨i, rfl⟩ := mem_zfFinSeq_iff.mp hz
  exact pair_apply_mem_of_isFunc hp (index_mem i)

/-- Finite tuples with entries in the model's set `A` all belong to the model. -/
theorem func_mem (hn : n ∈ ZFSet.omega) (hA : A ∈ V) (hp : ZFSet.IsFunc n A p) : p ∈ V := by
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨f, hf, rfl⟩ := tuple_cases hp
  exact tuple_mem fun i ↦ trans hA (hf i)

/-- The finite power can be formed inside the model. -/
theorem funs_mem (hn : n ∈ ZFSet.omega) (hA : A ∈ V) : ZFSet.funs n A ∈ V := by
  have hv := trans (omega_mem (M := V)) hn
  have he : ZFSet.funs n A = funsIn V n A := ZFSet.ext fun _ ↦ ZFSet.mem_funs.trans
    ((iff_and_self.mpr (func_mem hn hA)).trans (mem_funsIn hv hA).symm)
  rw [he]
  exact funsIn_mem hv hA

/-- Coordinatewise inclusion of tuples of sets. -/
def Below (n p q : ZFSet.{u}) : Prop := ∀ i ∈ n, apply p i ⊆ apply q i

/-- Coordinatewise inclusion is definable. -/
theorem definable_below : Definable3 V Below := by
  unfold Below
  zfdef

/-- Coordinatewise inclusion is reflexive. -/
theorem Below.refl (n p : ZFSet.{u}) : Below n p p := fun _ _ _ h ↦ h

/-- Coordinatewise inclusion is transitive. -/
theorem Below.trans (h : Below n p q) (h' : Below n q r) : Below n p r :=
  fun _ hi _ h'' ↦ h' _ hi (h _ hi h'')

/-- Test inclusion on encoded tuples by the original finite coordinates. -/
theorem tuple_below {f g : Fin m → ZFSet.{u}} :
    Below (zfNat m) (zfFinSeq m f) (zfFinSeq m g) ↔ ∀ i, f i ⊆ g i := by
  constructor
  · intro h i
    simpa only [tuple_apply] using h _ (index_mem i)
  intro h i hi
  obtain ⟨i, rfl⟩ := index_cases hi
  simpa only [tuple_apply] using h i

end TopologyByExample.Forcing.CaptureVertices
