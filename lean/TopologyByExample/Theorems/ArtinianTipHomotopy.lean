/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianTipOverlap
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Retraction onto the two-pole extension of the first factor

Project all ordinary fibres onto a fibre in the common part.
First lower their bases to the common part. Then a contraction
of that part moves them continuously, leaving both tips fixed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TipProduct

universe u

variable {F Y : Type u} [TopologicalSpace F] [TopologicalSpace Y]

open ContinuousMap TwoPoleExtension
open scoped unitInterval

private def retract (b : Bool ≃ closedPoints Y) : C(TipProduct F Y, TwoPoleExtension F) where
  toFun
    | old a => base a.1
    | tip t => pole (b.symm t)
  continuous_toFun :=
    continuous_of_parts (openEmbedding.continuous.comp continuous_fst) fun a t _ ↦
      specializes_iff_forall_open.mpr fun _ hu ht ↦ hu.2 (b.symm t) ht a.1

private def includeAt (b : Bool ≃ closedPoints Y) (c : common Y) :
    C(TwoPoleExtension F, TipProduct F Y) where
  toFun
    | base x => old (x, c.val)
    | pole j => tip (b j)
  continuous_toFun := continuous_def.mpr fun _ hu ↦
    ⟨hu.1.preimage (continuous_id.prodMk continuous_const),
      fun j hj x ↦ hu.2 (b j) hj (x, c.val) (c.property _)⟩

private def lower (r : C(Base Y, common Y)) : C(TipProduct F Y, TipProduct F Y) where
  toFun
    | old a => old (a.1, (r a.2).val)
    | tip t => tip t
  continuous_toFun := continuous_of_parts (old_open.continuous.comp
    (continuous_fst.prodMk (continuous_subtypeVal.comp (r.continuous.comp continuous_snd))))
    fun a _ _ ↦ across.mpr ((r a.2).property _)

private theorem along (b : Bool ≃ closedPoints Y) (c : common Y)
    (r : C(Base Y, common Y)) (h : r.Homotopic (ContinuousMap.const _ c)) :
    (lower (F := F) r).Homotopic ((includeAt b c).comp (retract b)) := by
  obtain ⟨H⟩ := h
  let G : C((F × Base Y) × I, TipProduct F Y) :=
    ⟨fun x ↦ old (x.1.1, (H (x.2, x.1.2)).val),
      old_open.continuous.comp ((continuous_fst.fst).prodMk
        (continuous_subtypeVal.comp (H.continuous.comp
          (continuous_snd.prodMk continuous_fst.snd))))⟩
  let L : TipProduct F Y → C(I, TipProduct F Y)
    | old a => G.curry a
    | tip t => ContinuousMap.const I (tip t)
  have hc : Continuous L := by
    refine continuous_of_parts G.curry.continuous ?_
    intro a t _
    rw [← ContinuousMap.specializes_coe, specializes_pi]
    exact fun s ↦ across.mpr ((H (s, a.2)).property t)
  refine ⟨{
    toFun := fun x ↦ L x.2 x.1
    continuous_toFun := (hc.comp continuous_snd).eval continuous_fst
    map_zero_left := ?_
    map_one_left := ?_ }⟩
  · rintro (a | t)
    · exact congrArg (fun z : common Y ↦ old (a.1, z.val)) (H.apply_zero a.2)
    rfl
  rintro (a | t)
  · exact congrArg (fun z : common Y ↦ old (a.1, z.val)) (H.apply_one a.2)
  exact congrArg tip (b.apply_symm_apply t).symm

/-- If the common part is ultraconnected and has greatest predecessors,
the two-pole extension of the first factor is a retract and the inclusion
is a homotopy equivalence. -/
theorem homotopy [ArtinianSpace Y] [UltraconnectedSpace (common Y)]
    (b : Bool ≃ closedPoints Y) (c : common Y) (h : HasProjection Y) :
    ∃ e : TipProduct F Y ≃ₕ TwoPoleExtension F, ∀ z, e (e.symm z) = z := by
  obtain ⟨r, hr, hh⟩ := contract c h
  have he (z : TwoPoleExtension F) : retract b (includeAt b c z) = z := by
    cases z with
    | base _ => rfl
    | pole j => exact congrArg pole (b.symm_apply_apply j)
  have hd : (lower (F := F) r).Homotopic (ContinuousMap.id _) := by
    refine SpecializationContractions.homotopic_of_specializes ?_
    rintro (a | t)
    · exact old_open.isEmbedding.isInducing.specializes_iff.mpr
        (specializes_prod.mpr ⟨specializes_rfl, hr a.2⟩)
    exact specializes_rfl
  exact ⟨{
    toFun := retract b
    invFun := includeAt b c
    left_inv := (along b c r hh).symm.trans hd
    right_inv := by rw [show (retract b).comp (includeAt b c) = ContinuousMap.id _
      from ContinuousMap.ext he] }, he⟩

end TopologyByExample.TipProduct
