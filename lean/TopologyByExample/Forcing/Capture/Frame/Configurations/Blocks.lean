/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Pieces

/-!
# Elementary subsets of finite powers

The coordinate cylinders together with the whole power form a countable
set. For a fixed vertex set and finite arity this collection is the same
in every model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X m A P i j k : ZFSet.{u}}

/-- The elementary subsets used in each chart. -/
def blocks (V : Set ZFSet.{u}) [TransitiveModel V] (X m : ZFSet.{u}) : ZFSet.{u} :=
  insert (tuples V X m) (cylinders V X m)

/-- The elementary sets belong to the model. -/
theorem blocks_mem (hx : X ∈ V) : ∀ m ∈ V, blocks V X m ∈ V :=
  fun _ hm ↦ insert_mem (tuples_mem _ hx _ hm) (cylinders_mem _ hx _ hm)

/-- Formation of the elementary sets is first-order. -/
theorem def_blocks (hx : X ∈ V) : Definable2 V fun B m ↦ B = blocks V X m := by
  refine definable_op₁ _ (blocks_mem hx) ?_
  have hd : Definable2 V fun A m ↦ A = tuples V X m ∨ A ∈ cylinders V X m := by
    zfdef [def_tuples, tuples_mem, def_cylinders, cylinders_mem]
  exact hd.of_iff fun _ _ ↦ ZFSet.mem_insert_iff.symm

/-- An elementary subset is Borel. -/
theorem block_borel (hx : X ∈ V) (hm : m ∈ V) (ha : A ∈ blocks V X m) :
    A ∈ borel V X m := by
  rcases ZFSet.mem_insert_iff.mp ha with rfl | ha
  · exact (borel_closed hx hm).full
  exact cylinder_borel hx hm ha

/-- A cylinder is uniquely specified by its three indices. -/
theorem cylinder_eq (hs : A ⊆ P) (h : Cylinder P A i j k) :
    A = ZFSet.sep (fun t ↦ apply (apply t i) j = k) P := by
  ext t
  rw [ZFSet.mem_sep]
  exact ⟨fun he ↦ ⟨hs he, (h _ (hs he)).mp he⟩, fun he ↦ (h _ he.1).mpr he.2⟩

/-- Membership in the cylinder family expressed without internality hypotheses. -/
theorem cylinder_iff (hx : X ∈ V) (hm : m ∈ V) :
    A ∈ cylinders V X m ↔ ∃ i ∈ m, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      A = ZFSet.sep (fun t ↦ apply (apply t i) j = k) (tuples V X m) := by
  rw [mem_cylinders hx hm]
  constructor
  · rintro ⟨-, hs, i, hi, j, hj, k, hk, h⟩
    exact ⟨_, hi, _, hj, _, hk, cylinder_eq hs h⟩
  rintro ⟨i, hi, j, hj, k, hk, rfl⟩
  exact ⟨(coordinate hx hm hi hj hk).mem hx hm, ZFSet.sep_subset, _, hi, _, hj, _, hk,
    fun _ ht ↦ ZFSet.mem_sep.trans (and_iff_right ht)⟩

/-- Absoluteness of the cylinders at finite arity. -/
theorem cylinders_eq (hx : X ∈ V) (hx' : X ∈ W) (hm : m ∈ ZFSet.omega) :
    cylinders V X m = cylinders W X m := by
  ext A
  rw [cylinder_iff hx (trans omega_mem hm), cylinder_iff hx' (trans omega_mem hm),
    tuples_eq hx hm, tuples_eq hx' hm]

/-- Absoluteness of the elementary subsets. -/
theorem blocks_eq (hx : X ∈ V) (hx' : X ∈ W) (hm : m ∈ ZFSet.omega) :
    blocks V X m = blocks W X m := by
  rw [blocks, blocks, cylinders_eq hx hx' hm, tuples_eq hx hm, tuples_eq hx' hm]

/-- The cylinder family is countable in the model. -/
theorem cylinders_count (hx : X ∈ V) (hm : m ∈ ZFSet.omega) :
    IsCountableIn V (cylinders V X m) := by
  have hv := trans (omega_mem (M := V)) hm
  have ht := tuples_mem _ hx _ hv
  let R A z := ∃ i ∈ m, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    z = ZFSet.pair i (ZFSet.pair j k) ∧ Cylinder (tuples V X m) A i j k
  have hd : Definable2 V R := by unfold R Cylinder; zfdef [def_app, app_mem]
  have hi := prod_mem hv (prod_mem omega_mem omega_mem)
  have hc := cylinders_mem _ hx _ hv
  obtain ⟨f, hf, hff, hh⟩ := exists_selector_of_definable hc hi hd fun A ha ↦ by
    obtain ⟨-, -, i, hi, j, hj, k, hk, h⟩ := (mem_cylinders hx hv).mp ha
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩⟩,
      _, hi, _, hj, _, hk, rfl, h⟩
  refine hasInjectionIn_trans hc hi omega_mem ⟨_, hf, isInjection_of_apply_inj hff ?_⟩
    (isCountableIn_prod hv (prod_mem omega_mem omega_mem) (countable_index hm)
      hasInjectionIn_omega_prod_omega)
  intro A ha B hb he
  obtain ⟨i, -, j, -, k, -, ea, ha'⟩ := hh _ ha
  obtain ⟨i', -, j', -, k', -, eb, hb'⟩ := hh _ hb
  obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp (ea.symm.trans (he.trans eb))
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  exact (cylinder_eq ((mem_cylinders hx hv).mp ha).2.1 ha').trans
    (cylinder_eq ((mem_cylinders hx hv).mp hb).2.1 hb').symm

/-- The elementary subsets are countable in the model. -/
theorem blocks_count (hx : X ∈ V) (hm : m ∈ ZFSet.omega) : IsCountableIn V (blocks V X m) :=
  isCountableIn_insert (tuples_mem _ hx _ (trans omega_mem hm))
    (cylinders_mem _ hx _ (trans omega_mem hm)) (cylinders_count hx hm)

end TopologyByExample.Forcing.CaptureFrame
