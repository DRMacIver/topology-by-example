/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Transport
public import TopologyByExample.Forcing.FilledTowers.Hechler.Bits

/-!
# Reading a changed bit

The bits used for splitting and testing relative Fσ codes are the
generic choices at the early coin stages. We collect the parameters
for elementary submodels and show that toggling a position changes
the bit read at the corresponding stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel Book

/-- The data used when fixing conditions in a submodel. -/
def Config.parameters (c : Config.{u}) (O : ZFSet.{u}) :=
  [c.A, c.D.E, ZFSet.sUnion c.D.X, c.raw, c.E, invFunc (ZFSet.prod O ZFSet.omega) O c.L.stage]

namespace Follows

variable {M : CTM.{u}} {B : Book M} {c : Config.{u}} (h : Follows c B)

include h

theorem parameters : ∀ x ∈ c.parameters (aleph1In M.carrier), x ∈ M.carrier := by
  have ho := aleph1In_mem (M := M.carrier)
  have hd := invFunc_mem (prod_mem ho omega_mem) ho h.inside.stage
  simp only [Config.parameters, List.forall_mem_cons, h.list.mem, h.ok.E_mem,
    sUnion_mem h.ok.X_mem, h.names, h.codes, hd, List.not_mem_nil, false_implies,
    implies_true, and_self]

/-- A toggle at any position reverses the bit read by the book. -/
theorem bit_changed {U V : Set ZFSet.{u}} {δ m g : ZFSet.{u}}
    (hu : IsGeneric (B.poset B.index_top) U) (hv : IsGeneric (B.poset B.index_top) V)
    (hm : c.Paired B g (aleph2In M.carrier) U V) (hδ : δ ∈ aleph1In M.carrier)
    (hω : m ∈ ZFSet.omega) (ht : Toggle g δ m) :
    let β := apply c.L.stage (ZFSet.pair δ m)
    ¬ (B.StageBit U β ↔ B.StageBit V β) := by
  intro β hb
  have hpair := ZFSet.pair_mem_prod.mpr ⟨hδ, hω⟩
  have hf' := h.free _ hpair
  have ho' : β ∈ aleph1In M.carrier := apply_mem_codomain h.layout.stage.1 hpair
  have hβ := isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In ho'
  have hj := B.index_lt hβ
  have hcoin := h.coin β hβ hf' ho'
  have h₁ := hcoin _ (res_generic B.index_top hj (B.index_subset hj) hu)
  have h₂ := hcoin _ (res_generic B.index_top hj (B.index_subset hj) hv)
  have hflip := h.bit B.index_top hv hm hβ hf' ho'
  have hchange : β ∈ changes (aleph1In M.carrier) c.L.stage g := (h.layout.change hδ hω).mpr ht
  simp only [hchange, iff_true] at hflip
  exact iff_not_self (((WithHechler.bit_iff h₂).symm.trans hb.symm).trans
    ((WithHechler.bit_iff h₁).trans hflip))

end Follows

end TopologyByExample.Forcing.MixedTower.Orbit
