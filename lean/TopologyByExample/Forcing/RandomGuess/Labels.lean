/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Extension

/-!
# Labels of the fusion

We describe the relations between labels by tables, interpretations and demands.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PPointLimit.Setup PartitionTight

variable {M : CTM.{u}} {κ β : ZFSet.{u}} {S : CSIterSpec M κ} {hβ : β ∈ insert κ κ}
  {T : TestSystem.{u}} {bad : ZFSet.{u} → ZFSet.{u} → Prop}
  {B R O J θ N w e x t s c W D Z F E s' c' W' D' Z' F' E' : ZFSet.{u}} {i : ℕ}

namespace Relative

/-- The components of a pair in the model belong to the model. -/
theorem pair_proj_mem {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ M.carrier) :
    a ∈ M.carrier ∧ b ∈ M.carrier := by
  have h1 : ({a, b} : ZFSet.{u}) ∈ ZFSet.pair a b := by simp [ZFSet.pair]
  have h2 := M.model.trans h h1
  exact ⟨M.model.trans h2 (by simp), M.model.trans h2 (by simp)⟩

/-- The components of the elements of a table belong to the model. -/
theorem triple_mem {u z a : ZFSet.{u}} (hE : E ∈ M.carrier)
    (h : ZFSet.pair u (ZFSet.pair z a) ∈ E) :
    u ∈ M.carrier ∧ z ∈ M.carrier ∧ a ∈ M.carrier := by
  obtain ⟨h1, h2⟩ := pair_proj_mem (trans hE h)
  exact ⟨h1, pair_proj_mem h2⟩

theorem freeV_iff (hE : E ∈ M.carrier) :
    FreeV S hβ bad E Z t ↔ FreeOn (P S hβ) bad E Z t :=
  ⟨fun h w hw z hz a ha ↦ h w hw.mem_left hw z hz a (triple_mem hE ha).2.2 ha,
    fun h w _ hw z hz a _ ↦ h w hw z hz a⟩

/-- Members of a label of the model. -/
structure InM (M : CTM.{u}) (s c W D Z F E : ZFSet.{u}) : Prop where
  s : s ∈ M.carrier
  c : c ∈ M.carrier
  W : W ∈ M.carrier
  D : D ∈ M.carrier
  Z : Z ∈ M.carrier
  F : F ∈ M.carrier
  E : E ∈ M.carrier

theorem sup_iff (hw : ZFSet.IsFunc ZFSet.omega B w) (hi : stage w i ∈ insert κ κ)
    (h : InM M s c W D Z F E) : Sup S hβ T bad w (zfNat i) (labelSet s c W D Z F E) t ↔
      Table (P S hi) grid T.A W E ∧
        Reads T.A (P S hi) (P S hβ) (stage w i) E D (restrict s (stage w i)) s ∧
        FreeOn (P S hβ) bad E Z t := by
  constructor
  · rintro ⟨_, -, _, -, _, -, _, -, _, -, _, -, _, -, he, ⟨k, -, A, -, L, -, h1, h2, h3⟩, h4⟩
    obtain ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩ := lab_inj.mp he
    obtain ⟨rfl, rfl, rfl⟩ := h1.eq hw hi
    exact ⟨tableR_iff.mp h2, h3, (freeV_iff h.E).mp h4⟩
  · rintro ⟨h1, h2, h3⟩
    exact ⟨_, h.s, _, h.c, _, h.W, _, h.D, _, h.Z, _, h.F, _, h.E, rfl, ⟨_, csIter_mem_M S hi, _,
      (P S hi).P_mem, _, (P S hi).le_mem, atS_stage hw hi, tableR_iff.mpr h1, h2⟩,
      (freeV_iff h.E).mpr h3⟩

theorem preAt_iff (hw : ZFSet.IsFunc ZFSet.omega B w) (hi : stage w i ∈ insert κ κ)
    (hi' : stage w (i + 1) ∈ insert κ κ) (h : InM M s c W D Z F E) :
    PreAt S hβ T bad w (zfNat i) (labelSet s c W D Z F E) t ↔
      Table (P S hi) grid T.A W F ∧ Table (P S hi') grid T.A W E ∧
        Reads T.A (P S hi') (P S hβ) (stage w (i + 1)) E D (restrict s (stage w (i + 1))) s ∧
        Reads T.A (P S hi) (P S hi') (stage w i) F E (restrict s (stage w i))
          (restrict s (stage w (i + 1))) ∧ FreeOn (P S hβ) bad F Z t := by
  constructor
  · rintro ⟨_, -, _, -, _, -, _, -, _, -, _, -, _, -, he, ⟨k, -, A, -, L, -, k', -, A', -, L', -,
      h1, h1', h2, h3, h5, h6⟩, h4⟩
    obtain ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩ := lab_inj.mp he
    obtain ⟨rfl, rfl, rfl⟩ := h1.eq hw hi
    have h1' : AtS S w (zfNat (i + 1)) k' A' L' := h1'
    obtain ⟨rfl, rfl, rfl⟩ := h1'.eq hw hi'
    exact ⟨tableR_iff.mp h2, tableR_iff.mp h3, h5, h6, (freeV_iff h.F).mp h4⟩
  · rintro ⟨h1, h2, h3, h4, h5⟩
    have h6 : AtS S w (insert (zfNat i) (zfNat i)) _ _ _ := atS_stage hw hi'
    exact ⟨_, h.s, _, h.c, _, h.W, _, h.D, _, h.Z, _, h.F, _, h.E, rfl, ⟨_, csIter_mem_M S hi, _,
      (P S hi).P_mem, _, (P S hi).le_mem, _, csIter_mem_M S hi', _, (P S hi').P_mem, _,
      (P S hi').le_mem, atS_stage hw hi, h6, tableR_iff.mpr h1, tableR_iff.mpr h2, h3, h4⟩,
      (freeV_iff h.F).mpr h5⟩

theorem ref_iff (hN : N ∈ M.carrier) (h : InM M s c W D Z F E)
    (h' : InM M s' c' W' D' Z' F' E') :
    Ref S hβ T R N e (zfNat i) (labelSet s' c' W' D' Z' F' E') (labelSet s c W D Z F E) ↔
      c' = insert c c ∧ Z ⊆ Z' ∧ SameRows c D D' ∧ Settles D' Z (zfNat i) s' ∧
      ∃ t ∈ N, (∃ j ∈ ZFSet.omega, ZFSet.pair (zfNat i) (ZFSet.pair t j) ∈ e) ∧
        Done T R (P S hβ) t (zfNat i) c D' s' := by
  constructor
  · rintro ⟨_, -, _, -, _, -, _, -, _, -, _, -, _, -, he, _, -, _, -, _, -, _, -, _, -, _, -, he',
      h1, h2, h3, t, ht, h4, h5, h6, h7⟩
    obtain ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩ := lab_inj.mp he
    obtain ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩ := lab_inj.mp he'
    have hs {r y a D₁} (hD : D₁ ∈ M.carrier) (hr : ZFSet.pair r (ZFSet.pair y a) ∈ D₁) :=
      triple_mem hD hr
    refine ⟨rfl, fun z hz ↦ h1 z hz, fun r e he m a ↦ ?_, fun e he m hm hz ↦ ?_, t, ht, h4, h5,
      fun h ↦ h6 (tableR_iff.mpr h), fun ⟨ρ, hρ, h⟩ r m a ↦ ?_⟩
    · constructor
      · intro hr
        obtain ⟨a1, a2, a3⟩ := hs h.D hr
        exact (h2 r a1 e he m (pair_proj_mem a2).2 a a3).mp hr
      · intro hr
        obtain ⟨a1, a2, a3⟩ := hs h'.D hr
        exact (h2 r a1 e he m (pair_proj_mem a2).2 a a3).mpr hr
    · obtain ⟨a, -, h⟩ := h3 e he m hm hz
      exact ⟨a, h⟩
    · have h8 := h7 ⟨ρ, hρ, tableR_iff.mpr h⟩
      constructor
      · intro hr
        obtain ⟨a1, a2, a3⟩ := hs h'.D hr
        exact (h8 r a1 m (pair_proj_mem a2).2 a a3).mp hr
      · intro hr
        obtain ⟨a1, a2, a3⟩ := hs (trans hN ht) hr
        exact (h8 r a1 m a2 a a3).mpr hr
  · rintro ⟨rfl, h1, h2, h3, t, ht, h4, h5⟩
    refine ⟨_, h.s, _, h.c, _, h.W, _, h.D, _, h.Z, _, h.F, _, h.E, rfl, _, h'.s, _, h'.W, _, h'.D,
      _, h'.Z, _, h'.F, _, h'.E, rfl, fun z hz ↦ h1 hz, fun r _ e he m _ a _ ↦ h2 r e he m a,
      fun e he m hm hz ↦ ?_, t, ht, h4, h5.dense, fun h ↦ h5.catch_ (tableR_iff.mp h),
      fun ⟨ρ, hρ, h⟩ r _ m _ a _ ↦ h5.row ⟨ρ, hρ, tableR_iff.mp h⟩ r m a⟩
    obtain ⟨a, h7⟩ := h3 e he m hm hz
    exact ⟨a, (triple_mem h'.D h7).2.2, h7⟩

/-- Labels are determined by a condition, a table and demands in the submodel. -/
theorem exists_of_mem_labels (hN : N ∈ M.carrier) (h : x ∈ labels S hβ T R N) :
    ∃ s ∈ N, ∃ c : ℕ, ∃ W ∈ N, ∃ D ∈ N, ∃ Z ∈ N, ∃ F ∈ N, ∃ E ∈ N,
      x = labelSet s (zfNat c) W D Z F E ∧ s ∈ (P S hβ).P ∧ Rated R W ∧
      Table (P S hβ) grid T.A W D ∧ Demand (zfNat c) Z := by
  obtain ⟨-, s, hs, c, hc, W, hW, D, hD, Z, hZ, F, hF, E, hE, rfl, h1, h2, h3, h4⟩ :=
    ZFSet.mem_sep.mp h
  obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
  refine ⟨s, hs, c, W, hW, D, hD, Z, hZ, F, hF, E, hE, rfl, h1, fun e he ↦ ?_,
    tableR_iff.mp h3, demand_iff.mpr h4⟩
  obtain ⟨ρ, hρ, h5⟩ := h2 e he
  refine ⟨ρ, hρ, fun m a h ↦ ?_⟩
  obtain ⟨h6, h7⟩ := pair_proj_mem (trans (trans hN hW) h)
  exact h5 m (pair_proj_mem h6).2 a h7 h

/-- Labels from a condition, a table and demands in the submodel. -/
theorem mem_labels (hm : Model M.carrier θ N) (hs : s ∈ N) (hsP : s ∈ (P S hβ).P) (hW : W ∈ N)
    (hR : Rated R W) (hD : D ∈ N) (ht : Table (P S hβ) grid T.A W D) (hZ : Z ∈ N)
    (hd : Demand (zfNat i) Z) (hF : F ∈ N) (hE : E ∈ N) :
    labelSet s (zfNat i) W D Z F E ∈ labels S hβ T R N := by
  have pr {a b : ZFSet.{u}} (ha : a ∈ N) (hb : b ∈ N) : ZFSet.pair a b ∈ N :=
    elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2 ha hb
  have hi : zfNat.{u} i ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2
    ⟨_, hs⟩ (zfNat_mem_omega i)
  refine ZFSet.mem_sep.mpr ⟨pr hs (pr hi (pr hW (pr hD (pr hZ (pr hF hE))))), s, hs, _,
    zfNat_mem_omega i, W, hW, D, hD, Z, hZ, F, hF, E, hE, rfl, hsP, fun e he ↦ ?_,
    tableR_iff.mpr ht, demand_iff.mp hd⟩
  obtain ⟨ρ, hρ, h⟩ := hR e he
  exact ⟨ρ, hρ, fun m _ a _ ↦ h m a⟩

end Relative

end TopologyByExample.Forcing.RandomGuess
