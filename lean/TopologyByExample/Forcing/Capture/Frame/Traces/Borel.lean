/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Basic
public import TopologyByExample.Forcing.Definability.Operations

/-!
# Borel traces on powers of a set of reals

Use the coordinate cylinders specifying one value of one real as generators.
The definition is uniform in the arity, including arity zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X A B m i j k t : ZFSet.{u}}

/-- The power of `X` of arity `m` as computed in the model. -/
def tuples (V : Set ZFSet.{u}) [TransitiveModel V] (X m : ZFSet.{u}) : ZFSet.{u} :=
  funsIn V m X

/-- Internal formation of powers. -/
theorem tuples_mem : ∀ X ∈ V, ∀ m ∈ V, tuples V X m ∈ V :=
  fun _ hx _ hm ↦ funsIn_mem hm hx

/-- The power operation is first-order. -/
theorem def_tuples : Definable3 V fun Y X m ↦ Y = tuples V X m := by
  refine definable3_operation _ tuples_mem ?_
  have h : Definable3 V fun t X m ↦ ZFSet.IsFunc m X t := by zfdef
  exact h.of_iff fun _ hρ ↦ (and_iff_right (hρ 0)).symm.trans
    (mem_funsIn (hρ 2) (hρ 1)).symm

/-- For finite arity all external tuples belong to the internal power. -/
theorem mem_tuples (hx : X ∈ V) (hm : m ∈ ZFSet.omega) :
    t ∈ tuples V X m ↔ ZFSet.IsFunc m X t :=
  (mem_funsIn (trans omega_mem hm) hx).trans ⟨And.right, fun h ↦ ⟨func_mem hm hx h, h⟩⟩

/-- Finite powers are absolute. -/
theorem tuples_eq (hx : X ∈ V) (hm : m ∈ ZFSet.omega) :
    tuples V X m = ZFSet.funs m X := ZFSet.ext fun _ ↦ (mem_tuples hx hm).trans ZFSet.mem_funs.symm

/-- An elementary cylinder in the domain `P`. -/
def Cylinder (P A : ZFSet.{u}) (i j k : ZFSet.{u}) : Prop :=
  ∀ t ∈ P, t ∈ A ↔ apply (apply t i) j = k

/-- The family of all one-coordinate cylinders. -/
def cylinders (V : Set ZFSet.{u}) [TransitiveModel V] (X m : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun A ↦ ∃ i ∈ m, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    Cylinder (tuples V X m) A i j k) (powersetIn V (tuples V X m))

/-- Membership in the family of cylinders. -/
theorem mem_cylinders (hx : X ∈ V) (hm : m ∈ V) :
    A ∈ cylinders V X m ↔ A ∈ V ∧ A ⊆ tuples V X m ∧
      ∃ i ∈ m, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, Cylinder (tuples V X m) A i j k := by
  rw [cylinders, ZFSet.mem_sep, mem_powersetIn (tuples_mem _ hx _ hm), and_assoc]

/-- The cylinders form an internal family. -/
theorem cylinders_mem : ∀ X ∈ V, ∀ m ∈ V, cylinders V X m ∈ V := by
  intro X hx m hm
  have h := tuples_mem _ hx _ hm
  unfold cylinders Cylinder
  exact sep_mem_of_definable (by zfdef) (powersetIn_mem h)

/-- Formation of the cylinders is first-order. -/
theorem def_cylinders : Definable3 V fun Y X m ↦ Y = cylinders V X m := by
  refine definable3_operation _ cylinders_mem ?_
  have h : Definable3 V fun A X m ↦ A ⊆ tuples V X m ∧
      ∃ i ∈ m, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, Cylinder (tuples V X m) A i j k := by
    unfold Cylinder
    zfdef [def_tuples, tuples_mem]
  exact h.of_iff fun _ hρ ↦ (and_iff_right (hρ 0)).symm.trans
    (mem_cylinders (hρ 1) (hρ 2)).symm

/-- The Borel σ-algebra of a power of the vertex set. -/
def borel (V : Set ZFSet.{u}) [TransitiveModel V] (X m : ZFSet.{u}) : ZFSet.{u} :=
  generated V (tuples V X m) (cylinders V X m)

/-- The Borel family is internal. -/
theorem borel_mem : ∀ X ∈ V, ∀ m ∈ V, borel V X m ∈ V := fun _ hx _ hm ↦
  generated_mem _ (tuples_mem _ hx _ hm) _ (cylinders_mem _ hx _ hm)

/-- Formation of the Borel σ-algebra is first-order. -/
theorem def_borel : Definable3 V fun Y X m ↦ Y = borel V X m := by
  unfold borel
  zfdef [def_generated, generated_mem, def_tuples, tuples_mem, def_cylinders, cylinders_mem]

/-- The Borel σ-algebra has the specified closure properties. -/
theorem borel_closed (hx : X ∈ V) (hm : m ∈ V) : SigmaClosed V (tuples V X m) (borel V X m) :=
  generated_closed (tuples_mem _ hx _ hm) _

/-- Each Borel set is a subset of the tuple space. -/
theorem borel_sub (hx : X ∈ V) (hm : m ∈ V) (ha : A ∈ borel V X m) : A ⊆ tuples V X m :=
  (borel_closed hx hm).sub _ ha

/-- Every internal σ-algebra containing the cylinders contains all Borel sets. -/
theorem borel_le (hx : X ∈ V) (hm : m ∈ V) (hb : B ∈ V)
    (h : SigmaClosed V (tuples V X m) B) (hc : cylinders V X m ⊆ B) : borel V X m ⊆ B :=
  fun _ ha ↦ ((mem_generated (tuples_mem _ hx _ hm)).mp ha).2.2 _ hb h hc

/-- Every cylinder is Borel. -/
theorem cylinder_borel (hx : X ∈ V) (hm : m ∈ V) (ha : A ∈ cylinders V X m) :
    A ∈ borel V X m := by
  obtain ⟨hv, hs, -⟩ := (mem_cylinders hx hm).mp ha
  exact generator (tuples_mem _ hx _ hm) hv hs ha

/-- A predicate with a Borel truth set on the finite power. -/
def Test (V : Set ZFSet.{u}) [TransitiveModel V] (X m : ZFSet.{u})
    (P : ZFSet.{u} → Prop) : Prop :=
  ZFSet.sep P (tuples V X m) ∈ borel V X m

/-- The coordinate tests are Borel. -/
theorem coordinate (hx : X ∈ V) (hm : m ∈ V) (hi : i ∈ m)
    (hj : j ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega) :
    Test V X m (fun t ↦ apply (apply t i) j = k) := by
  have hv := trans hm hi
  have hjv := trans (omega_mem (M := V)) hj
  have hkv := trans (omega_mem (M := V)) hk
  refine cylinder_borel hx hm ((mem_cylinders hx hm).mpr ⟨?_, ZFSet.sep_subset,
    _, hi, _, hj, _, hk, fun _ h ↦ ZFSet.mem_sep.trans (and_iff_right h)⟩)
  exact sep_mem_of_definable (by zfdef) (tuples_mem _ hx _ hm)

end TopologyByExample.Forcing.CaptureTraces
