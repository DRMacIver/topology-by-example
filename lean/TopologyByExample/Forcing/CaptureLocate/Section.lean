/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureLocate.Return
import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# Reading a product event at a fixed second filter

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

variable {P Q : ForcingPoset M.carrier}

/-- The product filter obtained from generics in either order. -/
theorem swap_joint (hh : IsGeneric Q H)
    (hg : IsGeneric (P.lift (subset_genericExtension Q hh.one_mem) :
      ForcingPoset (M.extend _ hh).carrier) G) :
    IsGeneric (prodPoset P Q) (joint G H) := by
  obtain ⟨hg', hm⟩ := prod_generic_comm M Q P hh _ rfl rfl rfl hg
  let Q' : ForcingPoset (M.extend _ hg').carrier :=
    Q.lift (subset_genericExtension _ hg'.one_mem)
  obtain ⟨hh', -⟩ := hm Q' rfl rfl rfl
  exact joint_generic hg' hh'

/-- The models obtained by forcing in the two orders agree. -/
theorem swap_extension (hh : IsGeneric Q H)
    (hg : IsGeneric (P.lift (subset_genericExtension Q hh.one_mem) :
      ForcingPoset (M.extend _ hh).carrier) G) :
    (M.extend _ (swap_joint hh hg)).carrier = ((M.extend _ hh).extend _ hg).carrier := by
  obtain ⟨hg', hm⟩ := prod_generic_comm M Q P hh _ rfl rfl rfl hg
  let Q' : ForcingPoset (M.extend _ hg').carrier :=
    Q.lift (subset_genericExtension _ hg'.one_mem)
  obtain ⟨hh', he⟩ := hm Q' rfl rfl rfl
  exact (joint_extension hg' hh').trans he.symm

/-- The open code on the first order obtained by fixing the second filter. -/
def portion (P : ForcingPoset M.carrier) (H : Set ZFSet.{u}) (T E : ZFSet.{u}) :=
  ZFSet.pairSep (fun p t ↦ ∃ w ∈ H, At E (ZFSet.pair p w) t) P.P T

/-- Evaluation of the open code. -/
theorem at_portion : At (portion P H T E) p t ↔ p ∈ P.P ∧ t ∈ T ∧
    ∃ w ∈ H, At E (ZFSet.pair p w) t := Filling.pair_mem_pairSep

/-- The open code is internal to the intermediate extension. -/
theorem portion_code (hh : IsGeneric Q H) (ht : T ∈ M.carrier)
    (he : Code (prodPoset P Q) T E) :
    Code (P.lift (subset_genericExtension Q hh.one_mem) :
      ForcingPoset (M.extend _ hh).carrier) T (portion P H T E) := by
  let N := M.extend _ hh
  have hv : M.carrier ⊆ N.carrier := subset_genericExtension _ hh.one_mem
  have hf : genericSet Q H ∈ N.carrier := genericSet_mem_genericExtension _ hh.toIsFilter
  have hev := hv he.mem
  have hd : Definable2 N.carrier fun p t ↦
      ∃ w ∈ genericSet Q H, At E (ZFSet.pair p w) t := by zfdef [def_at]
  have hd' : Definable2 N.carrier fun p t ↦ ∃ w ∈ H, At E (ZFSet.pair p w) t :=
    hd.of_iff fun _ _ ↦ by simp only [mem_genericSet hh.subset]
  refine Code.of_pred (hv ht) hd' ?_
  rintro _ - _ - hl _ - ⟨w, hw, ha⟩
  exact ⟨_, hw, he.down (prodPoset_le_iff.mpr ⟨hl, .refl (hh.subset hw)⟩) ha⟩

/-- Interpretation with the second filter fixed. -/
theorem happens_portion (hg : IsFilter P G) (ht : t ∈ T) :
    Happens (portion P H T E) G t ↔ Happens E (joint G H) t := by
  constructor
  · rintro ⟨p, hp, ha⟩
    obtain ⟨-, -, w, hw, ha⟩ := at_portion.mp ha
    exact ⟨_, mem_joint.mpr ⟨hp, hw⟩, ha⟩
  rintro ⟨_, ⟨p, hp, w, hw, rfl⟩, ha⟩
  exact ⟨p, hp, at_portion.mpr ⟨hg.subset hp, ht, w, hw, ha⟩⟩

/-- Borel tests remain Borel after fixing the second generic. -/
theorem portion_named (hh : IsGeneric Q H) (hb : Basis M.carrier T K)
    (he : Named (prodPoset P Q) T K E) :
    Named (P.lift (subset_genericExtension Q hh.one_mem) :
      ForcingPoset (M.extend _ hh).carrier) T K (portion P H T E) := by
  refine ⟨portion_code hh hb.domain he.toCode, fun G hg ↦ ?_⟩
  have h := he.test _ (swap_joint hh hg)
  have eq : eval T (portion P H T E) G = eval T E (joint G H) := by
    ext t
    rw [eval, eval, ZFSet.mem_sep, ZFSet.mem_sep]
    exact and_congr_right fun ht ↦ happens_portion (generic_ground hg).toIsFilter ht
  rw [eq]
  have hs : (M.extend _ (swap_joint hh hg)).carrier ⊆
      ((M.extend _ hh).extend _ hg).carrier := (swap_extension hh hg).subset
  have hm : M.carrier ⊆ (M.extend _ (swap_joint hh hg)).carrier :=
    subset_genericExtension _ (swap_joint hh hg).one_mem
  exact (hb.mono hm).extend hs h

end TopologyByExample.Forcing.CaptureLocate
