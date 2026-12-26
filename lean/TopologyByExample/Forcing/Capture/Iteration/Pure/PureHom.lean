/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Region
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Rules
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Complement

/-!
# Pure truth as a Boolean homomorphism

Project the constant column of a regular open. The result can equally be
computed by projecting any code for that Boolean value. Binary meets are
always preserved. With pure decisions the map also preserves complements,
so gives a Boolean homomorphism between the ground completions. These
homomorphisms compose along nested intervals of a sound mixing iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CaptureEvents

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j k f T E t : ZFSet.{u}} {G : Set ZFSet.{u}}

private theorem in_unit : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl

private theorem unit_mem (M : CTM.{u}) : ({∅} : ZFSet.{u}) ∈ M.carrier :=
  singleton_mem (empty_mem _)

/-- The constant code for a regular open realizes its Boolean value in each column. -/
theorem region_code_value {P : ForcingPoset M.carrier} (a : P.completion)
    (hT : T ∈ M.carrier) (ht : t ∈ T) :
    (region_code hT (P.openRegion a)).value (trans hT ht) = a := by
  refine ForcingPoset.eq_of_point fun G hG ↦ ?_
  rw [Code.point_value, hG.happens_openCode a ht]

namespace Iter

variable (I : C.Iter f i) (J : C.Iter f j)

/-- Project a regular open to the earlier cut by pure truth. -/
def pureValue (a : J.augmented.completion) : I.augmented.completion :=
  (I.region_open J (J.augmented.openRegion a)).value (empty_mem _)

/-- Interpret a projected regular open at an earlier generic. -/
theorem point_pureValue (hG : IsGeneric I.augmented G) (a : J.augmented.completion) :
    hG.point (I.pureValue J a) ↔
      Happens (C.rho f i j {∅} (ZFSet.prod (J.augmented.openCode a.val) {∅})) G ∅ :=
  Code.point_value _ _ hG

/-- Projecting any representative of a Boolean value gives the same answer. -/
theorem pureValue_value (h : i ⊆ j) (hT : T ∈ M.carrier) (ht : t ∈ T)
    (hE : Code J.augmented T E) :
    I.pureValue J (hE.value (trans hT ht)) = (I.rho_code J hT hE.mem).value (trans hT ht) := by
  refine ForcingPoset.eq_of_point fun G hG ↦ ?_
  rw [I.point_pureValue J hG, Code.point_value]
  refine I.rho_iff J h hG (unit_mem M) in_unit (region_code (unit_mem M) (J.augmented.openRegion _))
    hT ht hE fun H hH ↦ ?_
  rw [hH.happens_openCode _ in_unit, Code.point_value]

/-- The two-answer amalgamation lemma gives preservation of binary meets. -/
theorem pureValue_inf (h : i ⊆ j) (a b : J.augmented.completion) :
    I.pureValue J (a ⊓ b) = I.pureValue J a ⊓ I.pureValue J b := by
  refine ForcingPoset.eq_of_point fun G hG ↦ ?_
  rw [map_inf, I.point_pureValue J hG, I.point_pureValue J hG, I.point_pureValue J hG]
  refine I.rho_and J h hG (unit_mem M) in_unit (region_code (unit_mem M) (J.augmented.openRegion a))
    (unit_mem M) in_unit (region_code (unit_mem M) (J.augmented.openRegion b))
    (unit_mem M) in_unit (region_code (unit_mem M) (J.augmented.openRegion (a ⊓ b))) fun H hH ↦ ?_
  rw [hH.happens_openCode _ in_unit, hH.happens_openCode _ in_unit,
    hH.happens_openCode _ in_unit, map_inf]
  rfl

/-- At a single cut, pure truth is the identity. -/
theorem pureValue_self (a : I.augmented.completion) : I.pureValue I a = a := by
  refine ForcingPoset.eq_of_point fun G hG ↦ ?_
  rw [I.point_pureValue I hG, I.rho_self hG (unit_mem M) in_unit
    (region_code (unit_mem M) (I.augmented.openRegion a)), hG.happens_openCode _ in_unit]

end Iter

variable {I : C.Iter f i} {J : C.Iter f j} {K : C.Iter f k}

namespace Answers

variable (ha : Answers I J) (h : i ⊆ j)

include ha h in
/-- Pure decisions are precisely what is needed to obtain complementation. -/
theorem pureValue_compl (a : J.augmented.completion) :
    I.pureValue J aᶜ = (I.pureValue J a)ᶜ := by
  have hE := region_code (unit_mem M) (J.augmented.openRegion a)
  have he : hE.value (empty_mem _) = a := region_code_value a (unit_mem M) in_unit
  rw [← he, ← hE.value_opposite (unit_mem M) in_unit,
    I.pureValue_value J h (unit_mem M) in_unit, I.pureValue_value J h (unit_mem M) in_unit]
  refine ForcingPoset.eq_of_point fun G hG ↦ ?_
  rw [Code.point_value, map_compl', Code.point_value]
  exact ha.rho_opposite h (unit_mem M) in_unit hE hG

/-- The Boolean homomorphism of pure decisions on an interval. -/
def pureHom : BoundedLatticeHom J.augmented.completion I.augmented.completion := by
  have hc := ha.pureValue_compl h
  have hi := I.pureValue_inf J h
  have hb : I.pureValue J ⊥ = ⊥ := by
    calc
      _ = I.pureValue J (⊥ ⊓ (⊥ : J.augmented.completion)ᶜ) := by rw [inf_compl_eq_bot]
      _ = ⊥ := by rw [hi, hc, inf_compl_eq_bot]
  exact
    { toFun := I.pureValue J
      map_inf' := hi
      map_sup' := fun a b ↦ by
        apply compl_injective
        rw [← hc, compl_sup, hi, hc, hc, compl_sup]
      map_bot' := hb
      map_top' := by rw [← compl_bot, hc, hb, compl_bot] }

theorem pureHom_apply (a : J.augmented.completion) :
    ha.pureHom h a = I.pureValue J a := rfl

/-- Compute the homomorphism using the original event code. -/
theorem pureHom_value (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code J.augmented T E) :
    ha.pureHom h (hE.value (trans hT ht)) = (I.rho_code J hT hE.mem).value (trans hT ht) :=
  I.pureValue_value J h hT ht hE

/-- Pure truth at the same cut is the identity homomorphism. -/
theorem pureHom_self (ha : Answers I I) :
    ha.pureHom (fun _ h ↦ h) = BoundedLatticeHom.id _ :=
  BoundedLatticeHom.ext I.pureValue_self

end Answers

/-- The Boolean homomorphisms of pure truth compose along three cuts. -/
theorem Mixing.pureHom_comp (B : Mixing K) (hc : C.Sound f k)
    (ha : Answers I J) (hb : Answers J K) (hab : Answers I K)
    (hij : i ⊆ j) (hjk : j ⊆ k) :
    (ha.pureHom hij).comp (hb.pureHom hjk) = hab.pureHom (fun _ hx ↦ hjk (hij hx)) := by
  refine BoundedLatticeHom.ext fun a ↦ ?_
  have hE := region_code (unit_mem M) (K.augmented.openRegion a)
  have he : hE.value (empty_mem _) = a := region_code_value a (unit_mem M) in_unit
  change ha.pureHom hij (hb.pureHom hjk a) = _
  rw [← he, hb.pureHom_value hjk (unit_mem M) in_unit,
    ha.pureHom_value hij (unit_mem M) in_unit, hab.pureHom_value _ (unit_mem M) in_unit]
  refine ForcingPoset.eq_of_point fun G hG ↦ ?_
  rw [Code.point_value, Code.point_value]
  exact B.rho_compose I J hij hjk hc (unit_mem M) in_unit hE hG

end TopologyByExample.Forcing.CaptureIteration.Plan
