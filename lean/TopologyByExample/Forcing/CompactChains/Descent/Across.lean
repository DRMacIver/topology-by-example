/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Compare.Cells
public import TopologyByExample.Forcing.CompactChains.Descent.Run
public import TopologyByExample.Forcing.PointChains.CodingLink

/-!
# Relating the data of two coded compact point orders

The largest condition carries the relation, list, levels and set
of reals. Decoding it on both sides thus provides the alignment
needed for the cells. The support of each corresponding condition
is unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open FarRelationRows TransitiveModel TreePoset PPointLimit NoNewReals PointProduct.Single
open PartitionTight hiding reals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
variable {C θ K p q p' q' f g f' g' : ZFSet.{u}}
variable {B : Bridge P C θ K G H}
variable {Q : ForcingPoset (M.extend P B.source).carrier}
variable {Q' : ForcingPoset (M.extend P B.target).carrier}

/-- Correspondence on the two coded orders. -/
structure Across (B : Bridge P C θ K G H) {Q : ForcingPoset (M.extend P B.source).carrier}
    {Q' : ForcingPoset (M.extend P B.target).carrier} (U : Presentation Q) (D : Presentation Q') :
    Prop where
  alignment : Align P C θ K G H U.R U.k U.I D.R D.k D.I
  carrier : Link P K G H Q.P Q'.P
  order : Link P K G H Q.le Q'.le

namespace Across

variable {U : Presentation Q} {D : Presentation Q'}

theorem of_orders (U : Presentation Q) (D : Presentation Q')
    (hP : Link P K G H Q.P Q'.P) (hL : Link P K G H Q.le Q'.le)
    (h1 : aleph1In (M.extend P B.source).carrier = aleph1In M.carrier)
    (h2 : aleph1In (M.extend P B.target).carrier = aleph1In M.carrier)
    (hg : GenFor P K G) (hh : GenFor P K H) : Across B U D := by
  have hm := (B.decoding_of_coding U.coding D.coding hP).2
  have hp := (B.unpair hm).2
  obtain ⟨h₁, h₂⟩ := B.unpair hp
  obtain ⟨hR, hk⟩ := B.unpair h₁
  obtain ⟨hI, hr⟩ := B.unpair h₂
  exact ⟨⟨B, h1, h2, hg, hh, hR, hk, hI, hr⟩, hP, hL⟩

variable (F : Across B U D)

include F

theorem symm : Across B.symm D U :=
  ⟨F.alignment.symm, F.carrier.symm, F.order.symm⟩

theorem support_link (hp : p ∈ Q.P) (hl : Link P K G H p p') :
    Link P K G H (sup (apply U.π p)) (sup (apply D.π p')) := by
  have hc := B.decoded_of_coding U.coding D.coding F.carrier hp hl
  have hp' := (B.mem_iff hl F.carrier).mp hp
  have hm := U.coding.copy.map_mem hp
  have hm' := D.coding.copy.map_mem hp'
  rw [eq_mk hm, eq_mk hm'] at hc
  exact (B.unpair (B.unpair hc).1).1

private theorem support_sub (hp : p ∈ Q.P) (hl : Link P K G H p p') :
    sup (apply U.π p) ⊆ sup (apply D.π p') := by
  have hm := U.coding.copy.map_mem hp
  have hK := U.coding.map_model B.left (B.mem_left F.carrier) hp (B.mem_left hl)
  have hs := (PointSetting.pars_mem_model B.left hm hK).2.2.1
  obtain ⟨-, hsub, hc⟩ := (mem_ctbl aleph1In_mem).mp (mem_conds hm).1
  intro y hy
  exact (B.mem_iff (F.alignment.fixed
    (ZFSet.mem_inter.mpr ⟨B.left.countable_subset hs hc hy, hsub hy⟩)) (F.support_link hp hl)).mp hy

theorem support_eq (hp : p ∈ Q.P) (hl : Link P K G H p p') :
    sup (apply U.π p) = sup (apply D.π p') :=
  ZFSet.ext fun _ ↦ ⟨fun h ↦ F.support_sub hp hl h,
    fun h ↦ F.symm.support_sub ((B.mem_iff hl F.carrier).mp hp) hl.symm h⟩

theorem request (hp : p ∈ Q.P) (hl : Link P K G H p p') (hq : q ∈ Q.P)
    (hl' : Link P K G H q q') (hf : Link P K G H f f') (hg : Link P K G H g g')
    (hr : Request (M.extend P B.source).carrier U.k (sup (apply U.π p)) (sup (apply U.π q)) f g) :
    Request (M.extend P B.target).carrier D.k (sup (apply D.π p')) (sup (apply D.π q')) f' g' := by
  have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have hn : ∃ x, x ∈ ({∅} : ZFSet.{u}) := ⟨∅, h0⟩
  have hd : BDef ({∅} : ZFSet.{u}) (fun ρ ↦ (ρ 0 = ∅ → ρ 1 = ∅) ∧ (ρ 1 = ∅ → ρ 0 = ∅) ∧
      ∀ α ∈ ρ 2, ∀ W ∈ ρ 3, ZFSet.pair α W ∈ ρ 1 → ZFSet.pair α W ∈ ρ 0 ∧
        ∀ η ∈ ρ 4, η ∉ ρ 5 → ZFSet.pair η W ∈ ρ 6) := by bdef hn
  have A := F.alignment
  exact (B.bounded hd (.cons hf (.cons hg (.cons A.one (.cons A.reals
    (.cons (F.support_link hq hl') (.cons (F.support_link hp hl) (.cons A.list .nil)))))))).mp hr

end Across

end TopologyByExample.Forcing.CompactPoints.Cells
