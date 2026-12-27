/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Product.Extension
public import TopologyByExample.Forcing.Capture.Iteration.Locate.Freezing
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Composition
public import TopologyByExample.Forcing.Capture.Iteration.Succ.Pull

/-!
# Additional coordinates ignored by a Borel name

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLocate

open TransitiveModel

open CaptureEvents CaptureStart CapturePatterns CaptureTraces
open CaptureVertices (def_app app_mem graph countable_range)

variable {M N : CTM.{u}} {G H J : Set ZFSet.{u}}
  {X T A B D E F K L Y p q r x y z t u w a b c i j k n m s f g ξ η α β δ d e U : ZFSet.{u}}

open CaptureIteration CaptureIteration.Plan

variable {P Q : ForcingPoset M.carrier}

/-- The event on the product that ignores the second factor. -/
def plain (P Q : ForcingPoset M.carrier) (T E : ZFSet.{u}) :=
  ZFSet.pairSep (fun z t ↦ ∃ p ∈ P.P, ∃ w ∈ Q.P, z = ZFSet.pair p w ∧ At E p t)
    (prodPoset P Q).P T

/-- Forming the event is internal. -/
theorem plain_mem (P Q : ForcingPoset M.carrier) (ht : T ∈ M.carrier) :
    ∀ E ∈ M.carrier, plain P Q T E ∈ M.carrier := by
  have hp := P.P_mem
  have hq := Q.P_mem
  exact fun _ he ↦ pairSep_mem (by zfdef [def_at]) (prodPoset P Q).P_mem ht

/-- Forming the event is definable. -/
theorem plain_def (P Q : ForcingPoset M.carrier) (ht : T ∈ M.carrier) :
    Definable2 M.carrier fun F E ↦ F = plain P Q T E := by
  refine definable_op₁ _ (plain_mem P Q ht) ?_
  have hp := P.P_mem
  have hq := Q.P_mem
  have hx := (prodPoset P Q).P_mem
  have h : Definable2 M.carrier fun x E ↦ ∃ z ∈ (prodPoset P Q).P, ∃ t ∈ T,
      x = ZFSet.pair z t ∧ ∃ p ∈ P.P, ∃ w ∈ Q.P, z = ZFSet.pair p w ∧ At E p t := by
    zfdef [def_at]
  exact h.of_iff fun _ _ ↦ ZFSet.mem_pairSep.symm

/-- Only the first coordinate matters. -/
theorem at_plain (he : Code P T E) (hw : w ∈ Q.P) :
    At (plain P Q T E) (ZFSet.pair p w) t ↔ At E p t := by
  rw [At, plain, pair_mem_pairSep]
  constructor
  · rintro ⟨-, -, q, -, v, -, e, h⟩
    exact (ZFSet.pair_inj.mp e).1.symm ▸ h
  intro ha
  obtain ⟨hp, ht⟩ := he.parts ha
  exact ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hw⟩, ht, p, hp, w, hw, rfl, ha⟩

/-- Openness of the new code. -/
theorem plain_code (Q : ForcingPoset M.carrier) (ht : T ∈ M.carrier) (he : Code P T E) :
    Code (prodPoset P Q) T (plain P Q T E) := by
  refine ⟨plain_mem P Q ht _ he.mem, Filling.pairSep_subset, ?_⟩
  intro p q t h ha
  obtain ⟨u, -, b, hb, rfl⟩ := ZFSet.mem_prod.mp h.mem_right
  obtain ⟨v, -, w, hw, rfl⟩ := ZFSet.mem_prod.mp h.mem_left
  exact (at_plain he hw).mpr (he.down (prodPoset_le_iff.mp h).1 ((at_plain he hb).mp ha))

/-- Forcing is also independent of the second coordinate. -/
theorem plain_reads (Q : ForcingPoset M.carrier) (he : Code P T E) :
    Reads P Q T (plain P Q T E) E y := by
  intro w hw _ p _ t _
  constructor
  · intro hf q hq hl
    obtain ⟨r, hr, hrl, ha⟩ := hf _ (ZFSet.pair_mem_prod.mpr ⟨hq, hw⟩)
      (prodPoset_le_iff.mpr ⟨hl, .refl hw⟩)
    obtain ⟨v, hv, z, hz, rfl⟩ := ZFSet.mem_prod.mp hr
    exact ⟨_, hv, (prodPoset_le_iff.mp hrl).1, (at_plain he hz).mp ha⟩
  intro hf z hz hl
  obtain ⟨q, hq, v, hv, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨r, hr, hrq, ha⟩ := hf q hq (prodPoset_le_iff.mp hl).1
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hr, hv⟩, prodPoset_le_iff.mpr ⟨hrq, .refl hv⟩,
    (at_plain he hv).mpr ha⟩

/-- Truth on the product at any two generics. -/
theorem happens_plain (he : Code P T E) (hh : IsGeneric Q H) :
    Happens (plain P Q T E) (joint G H) t ↔ Happens E G t := by
  constructor
  · rintro ⟨_, ⟨p, hp, b, hb, rfl⟩, ha⟩
    exact ⟨_, hp, (at_plain he (hh.subset hb)).mp ha⟩
  rintro ⟨p, hp, ha⟩
  exact ⟨_, mem_joint.mpr ⟨hp, hh.one_mem⟩, (at_plain he Q.one_mem_P).mpr ha⟩

/-- The product extension contains the first extension. -/
theorem inclusion (hg : IsGeneric P G) (hh : IsGeneric Q H)
    (hj : IsGeneric (prodPoset P Q) (joint G H)) :
    (M.extend _ hg).carrier ⊆ (M.extend _ hj).carrier := by
  rw [joint_extension hg (second_generic hg hh hj)]
  exact subset_genericExtension _ (second_generic hg hh hj).one_mem

/-- Lift a Borel name to the product. -/
theorem plain_borel (Q : ForcingPoset M.carrier)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (he : Borel P X m E) :
    Borel (prodPoset P Q) X m (plain P Q (tuples M.carrier X m) E) := by
  refine Borel.of_happens (plain_code Q (tuples_mem _ hx _ (trans omega_mem hm)) he.toCode)
    hx hm fun J hj ↦ ?_
  obtain ⟨G, H, hg, hh, rfl⟩ := split_generic hj
  exact (CaptureSucc.test_up (inclusion hg hh hj) (subset_genericExtension _ hg.one_mem hx) hm
    (he.happens hx hm hg)).of_iff fun _ _ ↦ (happens_plain he.toCode hh).symm

end TopologyByExample.Forcing.CaptureLocate
