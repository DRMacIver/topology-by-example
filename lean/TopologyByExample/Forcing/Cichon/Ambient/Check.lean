/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Ambient.Ordinals
public import TopologyByExample.Forcing.Cichon.Reflection.Base
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition

/-!
# Check names in an elementary hull

Use the approximation tables of `Forcing.Proper.CheckNames` to obtain a
visible certificate for the value of a check name. The certificate is
bounded, so the collapsed table certifies the collapsed check name.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection.Hull

universe u

/-- The graph on a transitive set containing x supplies a full approximation. -/
private theorem check_table (one x : ZFSet.{u}) :
    ∃ f, IsCheckApprox one f ∧ x ∈ dom f := by
  let T := tc ({x} : ZFSet.{u})
  let F := funGraph T fun y => check one y.val
  have hmem {y : ZFSet.{u}} (hy : y ∈ T) : ZFSet.pair y (check one y) ∈ F :=
    pair_mem_funGraph.mpr ⟨hy, rfl⟩
  have hd : dom F = T := by
    ext y
    exact ⟨fun h => (pair_mem_funGraph.mp (mem_dom.mp h).choose_spec).choose,
      fun h => mem_dom.mpr ⟨_, hmem h⟩⟩
  have ht : T.IsTransitive := isTransitive_tc _
  refine ⟨F, ⟨isFunction_funGraph _, hd.symm ▸ ht, ?_⟩, hd.symm ▸
    subset_tc _ (ZFSet.mem_singleton.mpr rfl)⟩
  intro z _ w _ hw
  obtain ⟨hz, rfl⟩ := pair_mem_funGraph.mp hw
  constructor
  · intro u hu
    obtain ⟨a, ha, rfl⟩ := mem_check.mp hu
    have hv := hmem (ht z hz ha)
    exact ⟨a, ha, _, mem_ran.mpr ⟨_, hv⟩, hv, rfl⟩
  · intro a ha
    have hv := hmem (ht z hz ha)
    exact ⟨_, mem_ran.mpr ⟨_, hv⟩, hv, mem_check.mpr ⟨a, ha, rfl⟩⟩

variable (s : Hull.{u}) {one x : ZFSet.{u}}

/-- A visible table need only cover the chosen input. -/
private theorem visible_table (ho : one ∈ s.carrier) (hx : x ∈ s.carrier) :
    ∃ f ∈ s.carrier, IsCheckApprox one f ∧ x ∈ dom f :=
  s.witness ((pureDelta0_isCheckApprox 1 0).and (PureDelta0.mem_dom 2 0))
    (envCons one fun _ => x) (by rintro (_ | _) <;> [exact ho; exact hx])
    (check_table one x)

/-- The check name of a visible parameter belongs to the hull. -/
theorem check_mem (ho : one ∈ s.carrier) (hx : x ∈ s.carrier) :
    check one x ∈ s.carrier := by
  obtain ⟨f, hf, ht, hd⟩ := s.visible_table ho hx
  have hv : ∃ y ∈ s.carrier, ZFSet.pair x y ∈ f :=
    s.witness (PureDelta0.pair_mem 1 0 2) (envCons x fun _ => f)
      (by rintro (_ | _) <;> [exact hx; exact hf]) (mem_dom.mp hd)
  obtain ⟨y, hy, hxy⟩ := hv
  rw [← ht.apply_eq hd, apply_eq_of_mem ht.1 hxy]
  exact hy

/-- Collapsing a check name amounts to checking the collapsed parameter. -/
theorem collapse_check (ho : one ∈ s.carrier) (hx : x ∈ s.carrier) :
    s.π (check one x) = check (s.π one) (s.π x) := by
  obtain ⟨f, hf, ht, hd⟩ := s.visible_table ho hx
  have ht' : IsCheckApprox (s.π one) (s.π f) :=
    (s.delta (pureDelta0_isCheckApprox 1 0) (envCons f fun _ => one)
      (by rintro (_ | _) <;> [exact hf; exact ho])).mpr ht
  have hxy : ZFSet.pair x (check one x) ∈ f := by
    rw [← ht.apply_eq hd]
    exact pair_apply_mem ht.1 hd
  have hxy' := (s.pair_iff hx (s.check_mem ho hx)).mpr hxy
  exact (apply_eq_of_mem ht'.1 hxy').symm.trans (ht'.apply_eq (mem_dom.mpr ⟨_, hxy'⟩))

end TopologyByExample.Forcing.Reflection.Hull
