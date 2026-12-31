/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Masters

/-!
# Directed families with prescribed prefixes

Given a generic filter on an initial segment of a countable support iteration
restricted to a countable model, construct a directed family of full conditions
in that model projecting into the filter. The upward closure of its projection
to any later stage meets every dense set of the stage in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {θ K U a c g o p q : ZFSet.{u}}

/-- Meet all dense sets while keeping the prescribed prefixes. -/
theorem Filt.exists_directed (hg : Filt S K c g) (hK : Params S o θ K)
    (hc : c ∈ κ) (hcK : c ∈ K) (hgM : g ∈ M.carrier)
    (hp : p ∈ (full S).P) (hpK : p ∈ K) (hpg : restrict p c ∈ g)
    (hq : ∃ q ∈ (full S).P, dom q ⊆ c ∧ LB S q g) :
    ∃ U, DirectedMeeting (full S) K U ∧ p ∈ U ∧ ∀ t ∈ U, restrict t c ∈ g := by
  let A := ZFSet.sep (fun t ↦ ∃ z ∈ g, z = restrict t c) ((full S).P ∩ K)
  have hA : A ∈ M.carrier :=
    sep_mem_of_definable (((PureDelta0.bex 1 (pureDelta0_isRestrict 0 1 3)).toDefinable1
      (M := M.carrier) [g, c] (by simp [hgM, hK.model.trans hcK])).of_iff fun _ _ ↦ Iff.rfl)
      (inter_mem (full S).P_mem hK.model.elem.1)
  have hrest {x} (hx : x ∈ A) : restrict x c ∈ g := by
    obtain ⟨z, hz, he⟩ := (ZFSet.mem_sep.mp hx).2
    exact he ▸ hz
  have hpA : p ∈ A := ZFSet.mem_sep.mpr ⟨ZFSet.mem_inter.mpr ⟨hp, hpK⟩, _, hpg, rfl⟩
  obtain ⟨U, hU, hpU, hs⟩ := exists_directed_within (P := full S) hK.model hA ZFSet.sep_subset hpA
    fun D hD hds hdd x hx ↦ by
      obtain ⟨hxP, hxK⟩ := ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hx).1
      have hd : DenseAt S κ D := ⟨fun _ hd ↦ ⟨hds hd, (spec_of (hds hd)).2.2.1⟩,
        fun x hx _ ↦ hdd x hx⟩
      obtain ⟨y, hyK, hyD, hyx, hyg⟩ := hg.exists_below hK hcK (ZFSet.mem_insert_of_mem _ hc)
        (S.κ_ord.isTransitive _ hc) hD hd hxK hxP (spec_of hxP).2.2.1 (hrest hx) hq
      exact ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.mem_inter.mpr ⟨hds hyD, hyK⟩, _, hyg, rfl⟩, hyD, hyx⟩
  exact ⟨U, hU, hpU, fun _ ht ↦ hrest (hs ht)⟩

/-- The upward closure of the projection of a directed family to a stage. -/
def projected (S : CSIterSpec M κ) (K U a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ dom t ⊆ a ∧ ∃ u ∈ U, (full S).Le u t) K

/-- A condition supported on the chosen stage remains in the projection. -/
theorem DirectedMeeting.mem_projected (h : DirectedMeeting (full S) K U)
    (hp : p ∈ U) (ha : dom p ⊆ a) : p ∈ projected S K U a :=
  ZFSet.mem_sep.mpr ⟨(ZFSet.mem_inter.mp (h.sub hp)).2, ha, p, hp,
    .refl (ZFSet.mem_inter.mp (h.sub hp)).1⟩

/-- The projection remains internal to the ground model. -/
theorem DirectedMeeting.projected_mem (h : DirectedMeeting (full S) K U) (hK : K ∈ M.carrier)
    (ha : a ∈ insert κ κ) : projected S K U a ∈ M.carrier := by
  refine sep_mem_of_definable ?_ hK
  have hR := (pureDelta0_dom_subset 0 1).and (.bex 2 (PureDelta0.pair_mem 0 1 4))
  exact (hR.toDefinable1 (M := M.carrier) [a, U, (full S).le]
    (by simp [csIter_mem_M S ha, h.mem, (full S).le_mem])).of_iff fun _ _ ↦ Iff.rfl

/-- Project a directed family to a generic filter on any stage. -/
theorem DirectedMeeting.filt (h : DirectedMeeting (full S) K U)
    (hK : Params S o θ K) (ha : a ∈ insert κ κ) (hp : p ∈ U) :
    Filt S K a (projected S K U a) := by
  refine ⟨fun t ht ↦ ?_, fun t ht v hv hva htv ↦ ?_, fun D hD hs hd ↦ ?_⟩
  · obtain ⟨htK, hta, u, -, hut⟩ := ZFSet.mem_sep.mp ht
    exact ⟨htK, hut.mem_right, hta⟩
  · obtain ⟨-, -, u, hu, hut⟩ := ZFSet.mem_sep.mp ht
    exact ZFSet.mem_sep.mpr ⟨hv, hva, u, hu, hut.trans htv⟩
  let E := ZFSet.sep (fun t ↦ ∃ d ∈ D, (full S).Le t d) (full S).P
  have hE : E ∈ K := hK.model.sep hK.P_mem (.bex 1 (PureDelta0.pair_mem 1 0 3))
    [D, (full S).le] (by simp [hD, hK.le_mem]) fun _ _ ↦ Iff.rfl
  have hde : (full S).IsDense E := fun x hx ↦ by
    obtain ⟨d, hdD, hdx⟩ := hd _ (restrict_mem_P ha hx) dom_restrict_subset
    obtain ⟨y, -, hyx, hyd⟩ := splice_spec ha hx (hs d hdD).2 hdx
    exact ⟨_, ZFSet.mem_sep.mpr ⟨y, d, hdD, hyd⟩, hyx⟩
  obtain ⟨t, ht, htE, -⟩ := h.meets _ hE ZFSet.sep_subset hde _ hp
  have htK := (ZFSet.mem_inter.mp (h.sub ht)).2
  obtain ⟨d, hdK, hdD, htd⟩ := hK.model.witness (P := fun d ↦ (full S).Le t d) hD
    (PureDelta0.pair_mem 1 0 2) [t, (full S).le] (by simp [htK, hK.le_mem])
    (fun _ _ ↦ Iff.rfl) (ZFSet.mem_sep.mp htE).2
  exact ⟨d, hdD, ZFSet.mem_sep.mpr ⟨hdK, (hs d hdD).2, t, ht, htd⟩⟩

/-- A lower bound of the projections of the original conditions is enough. -/
theorem lb_projected (ha : a ∈ insert κ κ)
    (hl : ∀ u ∈ U, (full S).Le q (restrict u a)) : LB S q (projected S K U a) := by
  intro t ht
  obtain ⟨-, hta, u, hu, hut⟩ := ZFSet.mem_sep.mp ht
  exact (hl u hu).trans (restrict_le_of_dom ha hut hta)

end TopologyByExample.Forcing.NoNewReals
