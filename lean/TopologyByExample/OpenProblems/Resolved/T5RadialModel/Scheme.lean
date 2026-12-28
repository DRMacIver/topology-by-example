/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.TreePoset.Definable
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Promises
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Coding
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Names
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Places

/-!
# First-order descriptions of simultaneous forcing orders

The local smallness predicate and the three parameter tables are the
only inputs that depend on the kind of promise used.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.StageChoice

open TransitiveModel

open ENS TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C L : ZFSet.{u}}

/-- A description without dependent records, suitable for use inside formulas. -/
def Describes (V : Set ZFSet.{u}) [TransitiveModel V] (X U rules tag : ZFSet.{u})
    (small : ZFSet.{u} → ZFSet.{u} → Prop) (C L : ZFSet.{u}) : Prop :=
  (∀ p ∈ V, p ∈ C ↔ IsCountableIn V p ∧ ∀ t ∈ p,
    (t ∈ X ∧ small t p) ∨
    ∃ u ∈ U, ∃ f ∈ powersetIn V (ZFSet.prod (aleph1In V) (powersetIn V X)),
      ∃ a ∈ powersetIn V X, t = ZFSet.pair X (ZFSet.pair tag (ZFSet.pair (ZFSet.pair u f) a)) ∧
      (∀ r ∈ f, ZFSet.pair u r ∈ rules) ∧
      ∀ α ∈ aleph1In V, ∃ β ∈ aleph1In V, α ∈ β ∧
        ∃ z ∈ powersetIn V X, ZFSet.pair β z ∈ f ∧ ∀ w ∈ p, w ∈ z → w ∈ a) ∧
  ∀ z ∈ V, z ∈ L ↔ ∃ p ∈ C, ∃ q ∈ C, z = ZFSet.pair p q ∧ q ⊆ p

/-- Every entry satisfying its test already belongs to the base. -/
theorem test_entry (D : Scheme V) {p t : ZFSet.{u}} (h : D.Test t p) : t ∈ D.entries := by
  rcases h with ⟨ht, _⟩ | ⟨u, hu, f, hf, a, ha, rfl, _⟩
  · exact ZFSet.mem_union.mpr (.inl ht)
  exact ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl,
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hf⟩, ha⟩⟩⟩))

/-- The description identifies exactly the forcing attached to the given scheme. -/
theorem describes_iff (D : Scheme V) (hc : C ∈ V) (hl : L ∈ V) :
    Describes V D.X D.U D.rules D.tag D.small C L ↔
      D.system.poset.P = C ∧ D.system.poset.le = L := by
  have h : Describes V D.X D.U D.rules D.tag D.small D.system.conds D.system.order := by
    constructor
    · intro p hp
      rw [D.system.mem_conds]
      exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨hp, fun t ht ↦ test_entry D (h.2 t ht), h⟩⟩
    intro z _
    exact ⟨fun hz ↦ (ZFSet.mem_sep.mp hz).2, fun ⟨p, hp, q, hq, he, hs⟩ ↦
      ZFSet.mem_sep.mpr ⟨ZFSet.mem_prod.mpr ⟨_, hp, _, hq, he⟩, _, hp, _, hq, he, hs⟩⟩
  refine ⟨fun hd ↦ ?_, fun ⟨he, hu⟩ ↦ he ▸ hu ▸ h⟩
  have ext {x y : ZFSet.{u}} (hx : x ∈ V) (hy : y ∈ V) (he : ∀ a ∈ V, a ∈ x ↔ a ∈ y) :
      x = y := ZFSet.ext fun a ↦ ⟨fun ha ↦ (he a (trans hx ha)).mp ha,
        fun ha ↦ (he a (trans hy ha)).mpr ha⟩
  have he := ext D.system.conds_mem hc fun a ha ↦ (h.1 a ha).trans (hd.1 a ha).symm
  subst C
  exact ⟨rfl, ext D.system.order_mem hl fun a ha ↦ (h.2 a ha).trans (hd.2 a ha).symm⟩

/-- A coordinate with a legal singleton has label below the rank of the poset. -/
theorem label_lt (D : Scheme V) {i x : ZFSet.{u}} (hi : ZFSet.IsOrdinal i)
    (hx : ZFSet.pair i x ∈ D.X) (hs : D.small (ZFSet.pair i x) {ZFSet.pair i x}) :
    i ∈ D.system.poset.P.rank.toZFSet := by
  have hm := trans D.points hx
  have ht := (D.point_iff hx).mpr hs
  have hp : ({ZFSet.pair i x} : ZFSet.{u}) ∈ D.system.poset.P :=
    D.system.mem_conds.mpr ⟨singleton_mem hm,
      fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ test_entry D ht, isCountableIn_singleton hm,
      fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ ht⟩
  have hu : i.rank < ({ZFSet.pair i x} : ZFSet.{u}).rank :=
    rank_lt_of_pair_mem_left (ZFSet.mem_singleton.mpr rfl)
  exact hi.toZFSet_rank_eq ▸ Ordinal.toZFSet_mem_toZFSet_iff.mpr
    (hu.trans (ZFSet.rank_lt_of_mem hp))

/-- Construct a presentation from a uniform relation on carrier and order. -/
theorem present {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop)
    (hr : Uniform fun V _ ρ ↦ R V (ρ 1) (ρ 0))
    (ha : ∀ N : CTM.{u}, ∃ C ∈ N.carrier, ∃ L ∈ N.carrier, R N.carrier C L)
    (hs : ∀ (N : CTM.{u}) (C L : ZFSet.{u}), C ∈ N.carrier → L ∈ N.carrier →
      R N.carrier C L → ∃ Q : ForcingPoset N.carrier, Q.P = C ∧ Q.le = L ∧ Q.one = ∅ ∧ Φ N Q) :
    Nonempty (Presentation Φ) := by
  obtain ⟨φ, hφ⟩ := hr
  have he (N : CTM.{u}) (C L : ZFSet.{u}) (hc : C ∈ N.carrier) (hl : L ∈ N.carrier) :
      Realize N.carrier φ (assignment C L) ↔ R N.carrier C L := by
    refine hφ N.carrier (assignment C L) ?_
    rintro (_ | _ | i)
    exacts [hl, hc, empty_mem _]
  refine ⟨φ, fun N ↦ ?_, fun N C L hc hl h ↦ hs N C L hc hl ((he N C L hc hl).mp h)⟩
  obtain ⟨C, hc, L, hl, h⟩ := ha N
  exact ⟨_, hc, _, hl, (he N C L hc hl).mpr h⟩

end TopologyByExample.Forcing.StageChoice
