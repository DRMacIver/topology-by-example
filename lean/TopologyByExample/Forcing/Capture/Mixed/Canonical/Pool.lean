/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Operations
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Formula
public import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Bounding the names needed for a second forcing

For an arbitrary name for the set of conditions, any name forced
to belong to it can be replaced locally by a subset of the product
of the second generation of subnames with the first forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureCanonical

open TransitiveModel TreePoset CaptureFormula CaptureIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {P : ForcingPoset V} {R : Requirement.{u}} {G : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}

/-- Names appearing two levels down. -/
def base (a : ZFSet.{u}) := dom (ZFSet.sUnion (dom a))

/-- Names formed from that base, together with the chosen top name. -/
def reservoir (V : Set ZFSet.{u}) [TransitiveModel V] (A a t : ZFSet.{u}) :=
  insert t (powersetIn V (ZFSet.prod (base a) A))

/-- The second generation is an internal set. -/
theorem base_mem (ha : a ∈ V) : base a ∈ V := dom_mem (sUnion_mem (dom_mem ha))

/-- The reservoir is an internal set. -/
theorem reservoir_mem (hA : A ∈ V) (ha : a ∈ V) (ht : t ∈ V) : reservoir V A a t ∈ V :=
  insert_mem ht (powersetIn_mem (prod_mem (base_mem ha) hA))

/-- A description by a chain of two memberships. -/
theorem mem_base : x ∈ base a ↔ ∃ y p q, ZFSet.pair y p ∈ a ∧ ZFSet.pair x q ∈ y := by
  simp only [base, mem_dom, ZFSet.mem_sUnion]
  exact ⟨fun ⟨q, y, ⟨p, hp⟩, hq⟩ ↦ ⟨y, p, q, hp, hq⟩,
    fun ⟨y, p, q, hp, hq⟩ ↦ ⟨q, y, ⟨p, hp⟩, hq⟩⟩

/-- The elements of the second generation are names. -/
theorem name_base (ha : IsName A a) (hx : x ∈ base a) : IsName A x := by
  obtain ⟨y, p, q, hp, hq⟩ := mem_base.mp hx
  exact ((ha.of_pair_mem hp).1.of_pair_mem hq).1

/-- Every element of the reservoir is a name. -/
theorem reservoir_names (hA : A ∈ V) (hm : a ∈ V) (ha : IsName A a) (ht : IsName A t)
    (hx : x ∈ reservoir V A a t) : IsName A x := by
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
  · exact ht
  have hs := ((mem_powersetIn (prod_mem (base_mem hm) hA)).mp hx).2
  refine isName_iff.mpr fun z hz ↦ ?_
  obtain ⟨y, hy, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
  exact ⟨_, _, rfl, hp, name_base ha hy⟩

/-- All elements of an interpreted condition can be named using the base. -/
theorem base_covers (hy : y ∈ val G a) (hx : x ∈ y) :
    ∃ z ∈ base a, val G z = x := by
  obtain ⟨b, p, hb, -, rfl⟩ := mem_val.mp hy
  obtain ⟨z, q, hz, -, hv⟩ := mem_val.mp hx
  exact ⟨_, mem_base.mpr ⟨_, _, _, hb, hz⟩, hv⟩

/-- Fullness of the reservoir. -/
theorem full {P : ForcingPoset M.carrier} (ha : Name P a) (ht : Name P t)
    (hp : p ∈ P.P) (hx : x ∈ M.carrier) (hn : IsName P.P x) (hf : ForcesMem P p x a) :
    ∃ y ∈ reservoir M.carrier P.P a t, ForcesEq P p y x := by
  let y := ZFSet.pairSep (fun b q ↦ ForcesMem P q b x) (base a) P.P
  have hb := base_mem ha.mem
  have hy : y ∈ M.carrier :=
    pairSep_mem (by zfdef [definable3_forcesMem P]) hb P.P_mem
  have hr : y ∈ reservoir M.carrier P.P a t := ZFSet.mem_insert_of_mem _
    ((mem_powersetIn (prod_mem hb P.P_mem)).mpr ⟨hy, Filling.pairSep_subset⟩)
  have hyn := reservoir_names P.P_mem ha.mem ha.isName ht.isName hr
  refine ⟨_, hr, (forcesEq_iff_forall_generic M P hp hy hx hyn hn).mpr fun G hg hp' ↦ ?_⟩
  have hm := (forcesMem_iff_forall_generic M P hp hx ha.mem hn ha.isName).mp hf G hg hp'
  ext z
  constructor
  · intro hz
    obtain ⟨b, q, hq, hv, rfl⟩ := mem_val.mp hz
    obtain ⟨hb', -, hf'⟩ := pair_mem_pairSep.mp hq
    exact (truth_mem hg (trans hb hb') hx (name_base ha.isName hb') hn).mpr ⟨_, hv, hf'⟩
  intro hz
  obtain ⟨b, hb', rfl⟩ := base_covers hm hz
  obtain ⟨q, hq, hv⟩ := (truth_mem hg (trans hb hb') hx (name_base ha.isName hb') hn).mp hz
  exact mem_val.mpr ⟨b, q, pair_mem_pairSep.mpr ⟨hb', hg.subset hq, hv⟩, hq, rfl⟩

/-- A uniform membership test for a reservoir. -/
theorem pool_test : Uniform.{u} fun V _ ρ ↦
    ρ 0 ∈ powersetIn V (ZFSet.prod (base (ρ 1)) (ρ 2)) := by
  have hd : Uniform.{u} fun _ _ ρ ↦ ∀ z ∈ ρ 0, ∃ x ∈ base (ρ 1), ∃ p ∈ ρ 2,
      z = ZFSet.pair x p := by unfold base; uform [Term.domain]
  refine hd.of_iff fun _ _ ρ hρ ↦ ?_
  rw [mem_powersetIn (prod_mem (base_mem (hρ 1)) (hρ 2)), and_iff_right (hρ 0)]
  exact forall_congr' fun _ ↦ forall_congr' fun _ ↦ ZFSet.mem_prod.symm

end TopologyByExample.Forcing.CaptureCanonical
