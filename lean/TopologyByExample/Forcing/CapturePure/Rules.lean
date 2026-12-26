/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CapturePure.Boolean

/-!
# Pure truth for the generators of named events

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k ℓ f p q r a b u w s t T E F Z d δ n m A X Y W L y z v c D : ZFSet.{u}}

open CaptureEvents CapturePatterns

/-- A region gives a code independent of its argument. -/
theorem region_code {P : ForcingPoset M.carrier} (hT : T ∈ M.carrier) (hD : Region P D) :
    Code P T (ZFSet.prod D T) := by
  refine ⟨prod_mem hD.mem hT, ?_, fun p q t hl h ↦ ?_⟩
  · intro z hz
    obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hD.sub hp, ht⟩
  exact ZFSet.pair_mem_prod.mpr ((ZFSet.pair_mem_prod.mp h).imp_left (hD.down hl))

/-- A one-point code for pure truth of a region. -/
def region (C : Plan M.carrier wide) (f i j D : ZFSet.{u}) :=
  C.rho f i j {∅} (ZFSet.prod D {∅})

namespace Iter

variable {G : Set ZFSet.{u}} (I : C.Iter f i) (J : C.Iter f j)
include I J

/-- Pure truth does not change a ground predicate. -/
theorem rho_const (hG : IsGeneric I.augmented G) (ht : t ∈ T) :
    Happens (C.rho f i j T (ZFSet.prod J.augmented.P A)) G t ↔ t ∈ A := by
  constructor
  · rintro ⟨p, hp, he⟩
    have hp' := hG.subset hp
    obtain ⟨u, -, w, -, rfl⟩ := ZFSet.mem_prod.mp hp'
    obtain ⟨a, ha, b, hb, hf, -⟩ := (I.at_rho J hp' ht).mp he
    have h := ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    obtain ⟨_, -, -, h⟩ := hf _ h (.refl h)
    exact (ZFSet.pair_mem_prod.mp h).2
  intro h
  have h₀ : ∅ ∈ I.poset.P := I.poset.one_mem_P
  have hw : ∅ ∈ (C.sys.tail I.mem).P := (C.sys.tail I.mem).one_mem_P
  refine ⟨_, hG.one_mem, (I.at_rho J (ZFSet.pair_mem_prod.mpr ⟨h₀, hw⟩) ht).mpr
    ⟨∅, J.poset.one_mem_P, ∅, (C.sys.tail J.mem).one_mem_P, ?_, ?_, ZFSet.empty_subset _, ?_⟩⟩
  · exact fun _ hq _ ↦ ⟨_, hq, .refl hq, ZFSet.pair_mem_prod.mpr ⟨hq, h⟩⟩
  · rw [(C.empty_valid i).cut_eq (fun _ h ↦ h)]
    exact .refl h₀
  rw [guide_empty]
  exact fun _ hz ↦ (mem_restrict.mp hz).1

/-- Projected regions are open codes. -/
theorem region_open (hD : Region J.augmented D) :
    Code I.augmented {∅} (C.region f i j D) :=
  I.rho_code J (singleton_mem (empty_mem _)) (prod_mem hD.mem (singleton_mem (empty_mem _)))

/-- Projecting a restriction amounts to requiring the projected region and event. -/
theorem rho_mask (h : i ⊆ j) (hG : IsGeneric I.augmented G)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hD : Region J.augmented D)
    (hE : Code J.augmented T E) :
    Happens (C.rho f i j T (mask D T E)) G t ↔
      Happens (C.region f i j D) G ∅ ∧ Happens (C.rho f i j T E) G t := by
  have hs := singleton_mem (empty_mem M.carrier)
  have h₀ : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  refine I.rho_and J h hG hs h₀ (region_code hs hD) hT ht hE hT ht
    (mask_code hT hD hE) ?_
  intro H hH
  rw [happens_mask hH.toIsFilter hD hE]
  exact and_congr_left' (exists_congr fun _ ↦ and_congr_right fun _ ↦
    ⟨fun he ↦ ZFSet.pair_mem_prod.mpr ⟨he, h₀⟩, fun he ↦ (ZFSet.pair_mem_prod.mp he).1⟩)

/-- Projection respects equality in the Boolean algebra. -/
theorem rho_same (h : i ⊆ j) (hG : IsGeneric I.augmented G)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code J.augmented T E)
    (hF : Code J.augmented T F) (he : Same J.augmented T E F J.augmented.one) :
    Happens (C.rho f i j T E) G t ↔ Happens (C.rho f i j T F) G t := by
  refine I.rho_iff J h hG hT ht hE hT ht hF ?_
  intro H hH
  rw [← hE.eval_iff, ← hF.eval_iff, he.eq hT hE hF hH hH.one_mem]

end Iter

end Plan

end TopologyByExample.Forcing.CaptureIteration
