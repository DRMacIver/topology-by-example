/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.JointCountable
public import TopologyByExample.Forcing.Combinatorics.Club

/-!
# Unboundedly many boxes around every sufficiently late pair

Suppose that for each ordinal we have a basic box containing a pair
from the corresponding level. Countable tightness in the product and
simultaneous closure imply that every pair of a sufficiently high level is
inside boxes indexed by unboundedly many ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I : ZFSet.{u}}
  {D q p s b a δ ξ η α β U W x : ZFSet.{u}}

/-- A sequence of families of basic boxes, each family meeting its assigned
level of both spaces. -/
structure Boxes (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u})
    (R k I p : ZFSet.{u}) (F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- Membership in the sequence of boxes is definable. -/
  definable : Definable3 V F
  /-- At each ordinal a box contains a pair of points in the two levels. -/
  hit : ∀ α ∈ aleph1In V, ∃ x ∈ T.X, ∃ ξ ∈ aleph1In V, T.At p α x ∧ At I ξ α ∧
    ∃ U ∈ T.B, ∃ W ∈ realsIn V, F α U W ∧ x ∈ U ∧ Inside V R k ξ W

/-- A pair is inside boxes with unboundedly many labels. -/
def Frequent (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u}) (R k : ZFSet.{u})
    (F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (x ξ : ZFSet.{u}) : Prop :=
  ∀ γ ∈ aleph1In V, ∃ α ∈ aleph1In V, γ ∈ α ∧ ∃ U ∈ T.B, ∃ W ∈ realsIn V,
    F α U W ∧ x ∈ U ∧ Inside V R k ξ W

namespace Boxes

variable {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
  (H : Boxes V T R k I p F) (hT : T.Good V) (S : Prepared V R k I)

include H hT S

/-- Every pair of sufficiently high levels is in boxes with unboundedly
many different indices. -/
theorem eventually_frequent (hC : T.Close V) (hJ : Joint V T R k I) (hp : p ∈ T.R) :
    ∃ β ∈ aleph1In V, ∀ x ∈ T.X, ∀ ξ ∈ aleph1In V, T.At p β x → At I ξ β →
      Frequent V T R k F x ξ := by
  by_contra! hn
  have hw := aleph1In_mem (M := V)
  have hr := realsIn_mem (V := V)
  have hB := hT.b_mem
  have hX := hT.x_mem
  let E := ZFSet.pairSep (fun x ξ ↦ ¬ Frequent V T R k F x ξ) T.X (aleph1In V)
  have hE : E ∈ V := pairSep_mem
    (by unfold Frequent; zfdef [H.definable, S.setting.definable_inside]) hX hw
  have hs : E ⊆ ZFSet.prod T.X (aleph1In V) := by
    intro z hz
    obtain ⟨x, hx, ξ, hξ, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hξ⟩
  obtain ⟨b, hb, hh⟩ := hJ p hp E hE hs fun β hβ ↦ by
    obtain ⟨x, hx, ξ, hξ, hxb, hξb, hn⟩ := hn β hβ
    exact ⟨x, hx, ξ, hξ, hxb, hξb, pair_mem_pairSep.mpr ⟨hx, hξ, hn⟩⟩
  obtain ⟨d, hd, hds, hdc, c, hc, hcatch⟩ := joint_countable S hT hC hp hE hb hh
  obtain ⟨γ, hγ, hbound⟩ := exists_countable_bound hd hdc (R := fun z γ ↦
    ∀ x ∈ T.X, ∀ ξ ∈ aleph1In V, z = ZFSet.pair x ξ →
    ∀ α ∈ aleph1In V, γ ∈ α → ∀ U ∈ T.B, ∀ W ∈ realsIn V,
      F α U W → x ∈ U → ¬ Inside V R k ξ W)
    (by zfdef [H.definable, S.setting.definable_inside]) fun z hz ↦ by
      obtain ⟨x, -, ξ, -, rfl, hn⟩ := ZFSet.mem_pairSep.mp (hds hz)
      unfold Frequent at hn
      push Not at hn
      obtain ⟨γ, hγ, h⟩ := hn
      refine ⟨γ, hγ, fun y _ η _ e ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
      exact h
  obtain ⟨α, hα, hγα, hcα⟩ := exists_mem_aleph1In_above hγ hc
  obtain ⟨x, hx, ξ, hξ, hxa, hξa, U, hU, W, hW, hF, hxU, hi⟩ := H.hit α hα
  obtain ⟨O, hO, ho, hsh⟩ := shrink_inside S.setting hW hi
  obtain ⟨y, hy, η, hη, hyU, hηO, hyη⟩ :=
    hcatch x hx ξ hξ (hT.at_mono hcα hxa) (S.setting.at_anti hcα hξa) U hU hxU O hO ho
  obtain ⟨γ', hγ', hh⟩ := hbound _ hyη
  exact hh y hy η hη rfl α hα ((isOrdinal_aleph1In.mem hα).isTransitive.mem_trans hγ' hγα)
    U hU W hW hF hyU (hsh η hηO)

end Boxes

end TopologyByExample.Forcing.Tracked
