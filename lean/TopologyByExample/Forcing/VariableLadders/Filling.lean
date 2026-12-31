/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Stages
public import TopologyByExample.Forcing.VariableLadders.Finite

/-!
# Filling the new strip in a countable model

Only the indicated rectangle changes. In particular the earlier
part is unchanged, and no later ladder positions are affected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}}
variable {a b B p q r K β γ θ c y v : ZFSet.{u}}

/-- All assignments outside a bounded interval of one strip are old. -/
def Near (a β p q : ZFSet.{u}) : Prop :=
  ∀ z ∈ q, z ∈ p ∨ z ∈ ZFSet.prod (ZFSet.prod {a} β) ZFSet.omega

theorem Near.mark (hn : Near a β p q) (hx : VariableLadders.mark c y v ∈ q) :
    VariableLadders.mark c y v ∈ p ∨ c = a ∧ y ∈ β :=
  (hn _ hx).imp_right fun hy ↦ by
    obtain ⟨hc, h⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp hy).1
    exact ⟨ZFSet.mem_singleton.mp hc, h⟩

theorem Near.before (hn : Near a β p q) : part V q a ⊆ part V p a := by
  intro z hz
  obtain ⟨h, u, hu, v, rfl⟩ := mem_restrict.mp hz
  obtain ⟨c, hc, y, hy, rfl⟩ := ZFSet.mem_prod.mp hu
  exact mark_part.mpr ⟨(hn.mark h).resolve_right (fun he ↦
    ZFSet.mem_irrefl _ (he.1 ▸ hc : a ∈ a)), hc, hy⟩

theorem Near.bound (hn : Near a β p q) (hp : Below p β) : Below q β :=
  fun _ _ _ hx ↦ (hn.mark hx).elim (hp _ _ _) And.right

theorem Near.on_stage (hn : Near a β p q) (hp : p ⊆ entries V b) (ha : a ∈ b)
    (hβ : β ∈ aleph1In V) : q ⊆ entries V b := by
  intro z hz
  refine (hn _ hz).elim (hp ·) fun hx ↦ ?_
  obtain ⟨u, hu, v, hv, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨c, hc, y, hy, rfl⟩ := ZFSet.mem_prod.mp hu
  obtain rfl := ZFSet.mem_singleton.mp hc
  exact mem_entries.mpr ⟨⟨ha, isOrdinal_aleph1In.subset_of_mem hβ hy⟩, hv⟩

namespace Run

variable (h : Run M D B)

/-- A model with fillings of every bounded interval on a single strip. -/
def Fills (K : ZFSet.{u}) : Prop :=
  ∀ a ∈ aleph2In M.carrier, a ∈ K → ∀ β ∈ Model.height M.carrier K,
    ∀ p ∈ h.order.P, p ∈ K → ∃ q ∈ K, q ∈ h.order.P ∧ p ⊆ q ∧ Near a β p q ∧ Filled q a β

theorem fills : WithParameter M.carrier h.Fills := by
  let W := aleph1In M.carrier
  let L := aleph2In M.carrier
  let R (z q : ZFSet.{u}) : Prop := ∃ a ∈ L, ∃ β ∈ W, ∃ p ∈ h.order.P, z = mark a β p ∧
    p ⊆ q ∧ Near a β p q ∧ Filled q a β
  have hl : L ∈ M.carrier := aleph2In_mem
  have hw : W ∈ M.carrier := aleph1In_mem
  have hp := h.order.P_mem
  have hc := WithParameter.reflects (prod_mem (prod_mem hl hw) hp) hp
    (A := R) (by unfold R Near Filled; zfdef)
  refine hc.imp fun _ _ hk hs a ha haK β hβ p hp' hpK ↦ ?_
  obtain ⟨hβK, hβ'⟩ := ZFSet.mem_inter.mp hβ
  have hm := trans hl ha
  obtain ⟨q, hq, hpq, hn, hf⟩ := (h.legal.mp hp').cover_near h.valid
    (singleton_mem hm) (isCountableIn_singleton hm)
    (fun _ hx ↦ ZFSet.mem_singleton.mp hx ▸ ha) hβ'
  have hz : mark a β p ∈ ZFSet.prod (ZFSet.prod L W) h.order.P :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hβ'⟩, hp'⟩
  obtain ⟨u, hu, hu', _, _, _, _, _, _, he, ht⟩ := hs _ hz (hk.pair (hk.pair haK hβK) hpK)
    ⟨q, h.legal.mpr hq, a, ha, β, hβ', p, hp', rfl, hpq, hn, hf a (ZFSet.mem_singleton.mpr rfl)⟩
  obtain ⟨rfl, rfl, rfl⟩ := tri_inj.mp he
  exact ⟨u, hu, hu', ht⟩

end Run

end TopologyByExample.Forcing.VariableLadders
