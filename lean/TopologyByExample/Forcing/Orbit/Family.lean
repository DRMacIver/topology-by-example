/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Saturate
public import TopologyByExample.Forcing.Iteration.FiniteSupport
public import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
import TopologyByExample.Forcing.FormulaMeta.Apply

/-!
# Tables of relations indexed by finite changes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel TreePoset CaptureFormula

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X R D π N z j e C A α g h F H S k L : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

theorem term_fsDomain : Term.{u} fun V _ ρ ↦ fsDomain V (ρ 0) := by
  refine Term.of_mem (fun _ _ _ h ↦ fsDomain_mem (h 0)) ?_
  have hp : Uniform.{u} fun V _ ρ ↦ ρ 0 ⊆ ZFSet.prod (ρ 1) (aleph1In V) ∧
      IsFunction (ρ 0) ∧ IsFiniteIn V (dom (ρ 0)) := by uform_auto
  exact hp.of_iff fun _ _ _ h ↦ (and_iff_right (h 0)).symm.trans (mem_fsDomain (h 1)).symm

theorem term_translate : Term.{u} fun _ _ ρ ↦ translate (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  refine Term.of_mem (fun _ _ _ h ↦ translate_mem (h 0) (h 1) (h 2) (h 3)) ?_
  simp only [translate, ZFSet.mem_sep]
  uform_auto

theorem term_hull : Term.{u} fun _ _ ρ ↦ hull (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  refine Term.of_mem (fun _ _ _ h ↦ hull_mem (h 0) (h 1) (h 2) (h 3) (h 4)) ?_
  simp only [hull, ZFSet.mem_sep]
  uform_auto

/-- A table of binary relations, indexed by all finite changes. -/
@[expose] def family (V : Set ZFSet.{u}) [TransitiveModel V]
    (f : ZFSet.{u} → ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun g y ↦ y = f g) (finSubsetsIn V (aleph1In V))
    (powersetIn V (ZFSet.prod (aleph1In V) (aleph1In V)))

theorem family_mem {f : ZFSet.{u} → ZFSet.{u}} (h : Definable2 V fun g y ↦ y = f g) :
    family V f ∈ V :=
  pairSep_mem h (finSubsetsIn_mem aleph1In_mem)
    (powersetIn_mem (prod_mem aleph1In_mem aleph1In_mem))

theorem at_family {f : ZFSet.{u} → ZFSet.{u}} (hg : g ∈ Γ) (hm : f g ∈ V)
    (hs : f g ⊆ ZFSet.prod W W) : apply (family V f) g = f g := by
  refine apply_eq_of_mem ⟨fun p hp ↦ ?_, fun i y z hy hz ↦ ?_⟩
    (pair_mem_pairSep.mpr ⟨hg, (mem_powersetIn (prod_mem aleph1In_mem aleph1In_mem)).mpr
      ⟨hm, hs⟩, rfl⟩)
  · obtain ⟨i, -, y, -, h, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ⟨i, y, h⟩
  exact ((pair_mem_pairSep.mp hy).2.2 : y = f i).trans
    ((pair_mem_pairSep.mp hz).2.2 : z = f i).symm

theorem eval_mem (hf : F ∈ V) (hh : H ∈ V) : fsEvalRel V F H ∈ V :=
  sep_mem_of_definable (by zfdef) (prod_mem aleph1In_mem aleph1In_mem)

theorem term_eval : Term.{u} fun V _ ρ ↦ fsEvalRel V (ρ 0) (ρ 1) := by
  refine Term.of_mem (fun _ _ _ h ↦ eval_mem (h 0) (h 1)) ?_
  simp only [fsEvalRel, ZFSet.mem_sep]
  uform_auto

end TopologyByExample.Forcing.Orbit
