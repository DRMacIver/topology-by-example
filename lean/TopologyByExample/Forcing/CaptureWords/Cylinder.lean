/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBorel.Segments
public import TopologyByExample.Forcing.CaptureLists.Pure

/-!
# Events ignoring the pattern factor

An event on the prefix can be read on the product by ignoring
the remaining pattern. In this case support by an arbitrary pattern
is equivalent to ordinary forcing by the first component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureStart
open CaptureLists (Names)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph countable_range)
open PartitionForcing

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L H z v x U S : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {J : C.Iter f j} {I : C.Iter f i}
  {N : Set ZFSet.{u}} [TransitiveModel N] {c h : ℕ → ℕ}

/-- Read a prefix event on the product. -/
def cylinder (J : C.Iter f j) (T E : ZFSet.{u}) :=
  ZFSet.pairSep (fun z t ↦ ∃ p ∈ J.poset.P, ∃ b ∈ (C.sys.tail J.mem).P,
    z = ZFSet.pair p b ∧ At E p t) J.augmented.P T

/-- The lifted name belongs to the model. -/
theorem cylinder_mem (J : C.Iter f j) (ht : T ∈ M.carrier) :
    ∀ E ∈ M.carrier, cylinder J T E ∈ M.carrier := by
  have hp := J.poset.P_mem
  have hb := (C.sys.tail J.mem).P_mem
  exact fun _ he ↦ pairSep_mem (by zfdef [def_at]) J.augmented.P_mem ht

/-- The lifting operation is first-order. -/
theorem def_cylinder (J : C.Iter f j) (ht : T ∈ M.carrier) :
    Definable2 M.carrier fun A E ↦ A = cylinder J T E := by
  refine definable_op₁ _ (cylinder_mem J ht) ?_
  have hp := J.poset.P_mem
  have hb := (C.sys.tail J.mem).P_mem
  have hq := J.augmented.P_mem
  have h : Definable2 M.carrier fun x E ↦ ∃ z ∈ J.augmented.P, ∃ t ∈ T,
      x = ZFSet.pair z t ∧ ∃ p ∈ J.poset.P, ∃ b ∈ (C.sys.tail J.mem).P,
        z = ZFSet.pair p b ∧ At E p t := by zfdef [def_at]
  exact h.of_iff fun _ _ ↦ ZFSet.mem_pairSep.symm

/-- The second component has no effect. -/
theorem at_cylinder (he : Code J.poset T E) (hb : b ∈ (C.sys.tail J.mem).P) :
    At (cylinder J T E) (ZFSet.pair p b) t ↔ At E p t := by
  rw [At, cylinder, Filling.pair_mem_pairSep]
  constructor
  · rintro ⟨-, -, q, -, v, -, e, h⟩
    exact (ZFSet.pair_inj.mp e).1.symm ▸ h
  intro ha
  obtain ⟨hp, ht⟩ := he.parts ha
  exact ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hb⟩, ht, p, hp, b, hb, rfl, ha⟩

/-- The cylinder is a code. -/
theorem cylinder_code (ht : T ∈ M.carrier) (he : Code J.poset T E) :
    Code J.augmented T (cylinder J T E) := by
  refine ⟨cylinder_mem J ht _ he.mem, Filling.pairSep_subset, ?_⟩
  intro p q t h ha
  obtain ⟨u, -, b, hb, rfl⟩ := ZFSet.mem_prod.mp h.mem_right
  obtain ⟨v, -, w, hw, rfl⟩ := ZFSet.mem_prod.mp h.mem_left
  exact (at_cylinder he hw).mpr (he.down (prodPoset_le_iff.mp h).1 ((at_cylinder he hb).mp ha))

/-- A prefix generic reads the same event in any joint generic. -/
theorem happens_cylinder (he : Code J.poset T E) (_hg : IsGeneric J.poset G)
    (hk : IsGeneric (C.sys.tail J.mem) K) :
    Happens (cylinder J T E) (joint G K) t ↔ Happens E G t := by
  constructor
  · rintro ⟨_, ⟨p, hp, b, hb, rfl⟩, ha⟩
    exact ⟨_, hp, (at_cylinder he (hk.subset hb)).mp ha⟩
  rintro ⟨p, hp, ha⟩
  exact ⟨_, mem_joint.mpr ⟨hp, hk.one_mem⟩,
    (at_cylinder he (C.sys.tail J.mem).one_mem_P).mpr ha⟩

/-- Cylinders of Borel names are Borel. -/
theorem cylinder_borel (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Borel J.poset X m E) :
    Borel J.augmented X m (cylinder J (tuples M.carrier X m) E) := by
  refine Borel.of_happens (cylinder_code (tuples_mem _ hx _ (trans omega_mem hm)) he.toCode)
    hx hm fun G hg ↦ ?_
  obtain ⟨L, K, hl, hk, rfl⟩ := split_generic hg
  have hs := (CaptureSucc.joint_fixed hc hl (second_generic hl hk hg)).sub
  exact (CaptureSucc.test_up hs (subset_genericExtension _ hl.one_mem hx) hm
    (he.happens hx hm hl)).of_iff fun _ _ ↦ (happens_cylinder he.toCode hl hk).symm

/-- Support of a cylinder amounts to forcing in the prefix alone. -/
theorem supported_cylinder (he : Code J.poset T E) :
    J.Supported s (cylinder J T E) p t ↔ CaptureEvents.Forces J.poset E p t := by
  constructor
  · rintro ⟨b, hb, -, hf⟩ q hq hl
    have h := prodPoset_le_iff.mpr ⟨hl, (.refl hb : (C.sys.tail J.mem).Le b b)⟩
    obtain ⟨r, hr, hrl, ha⟩ := hf _ h.mem_left h
    obtain ⟨v, hv, w, hw, rfl⟩ := ZFSet.mem_prod.mp hr
    exact ⟨_, hv, (prodPoset_le_iff.mp hrl).1, (at_cylinder he hw).mp ha⟩
  intro hf
  refine ⟨∅, (C.sys.tail J.mem).one_mem_P, ZFSet.empty_subset _, ?_⟩
  intro z hz hl
  obtain ⟨q, hq, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨r, hr, hrq, ha⟩ := hf q hq (prodPoset_le_iff.mp hl).1
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hr, hw⟩, prodPoset_le_iff.mpr ⟨hrq, .refl hw⟩,
    (at_cylinder he hw).mpr ha⟩

end TopologyByExample.Forcing.CaptureWords
