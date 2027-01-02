/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.FanClopen
public import TopologyByExample.Forcing.Logic.Traces
public import TopologyByExample.Forcing.Logic.FinitaryChoice

/-!
# A refinement selects finitely many tips per branch

Cover the punctured fan by open sets which omit at least one tip
on every branch whose centre they contain. A locally finite refinement
misses only finitely many tips in total at each centre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

namespace Fan

open scoped SetNotation

variable {M : MembershipModel.{u}}
variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]
variable {w A E D x y p q U V S T : M.Domain}

variable {σ J : M.Domain}

/-- An open set containing a centre must miss one of its tips. -/
abbrev Omits (A U : M.Domain) : Prop :=
  ∀ E ∈ A, centre E ∈ U → ∃ x ∈ E, tip E x ∉ U

omit [M.Has .extensionality] [M.Has .union] [M.Has .powerset] in
theorem Omits.mono (h : Omits A U) (hs : V ⊆ U) : Omits A V := by
  intro E he hc
  obtain ⟨x, hx, hn⟩ := h _ he (hs _ hc)
  exact ⟨x, hx, fun k => hn (hs _ k)⟩

theorem cover (hw : M.Naturals w) (ht : Subspace M (opens w A) (total A) σ)
    (hne : ∀ E ∈ A, ∃ x, x ∈ E) : Covers M (total A) (M.cut σ (Omits A)) := by
  intro p hp
  obtain ⟨E, he, h⟩ := mem_total.mp hp
  rcases h with rfl | ⟨x, hx, rfl⟩
  · obtain ⟨x, hx⟩ := hne _ he
    have ho := (topology hw A).inter (branch_open hw he) (tip_complement hw he hx)
    have hu := ht.of_open ho (fun _ h => branch_sub _ _ _ (mem_meet.mp h).1)
    refine ⟨_, mem_cut.mpr ⟨hu, ?_⟩, mem_meet.mpr ⟨(mem_branch he).mpr (centre_on E),
      mem_diff.mpr ⟨(centre_on E).in_carrier he, ?_⟩⟩⟩
    · intro D _ hc
      obtain rfl := ((mem_branch he).mp (mem_meet.mp hc).1).unique (centre_on D)
      exact ⟨x, hx, fun k =>
        (mem_diff.mp (mem_meet.mp k).2).2 ((M.mem_single _ _).mpr rfl)⟩
    · exact fun h => tip_ne_centre ((M.mem_single _ _).mp h).symm
  · have hs : M.single (tip E x) ⊆ total A := by
      intro p hp
      obtain rfl := (M.mem_single _ _).mp hp
      exact (tip_on hx).mem he
    refine ⟨_, mem_cut.mpr ⟨ht.of_open (tip_open w he hx) hs, ?_⟩, (M.mem_single _ _).mpr rfl⟩
    exact fun _ _ h => (tip_ne_centre ((M.mem_single _ _).mp h).symm).elim

/-- Collect all tips omitted by some member containing the centre. -/
def missed (J E : M.Domain) : M.Domain :=
  M.cut E fun x => ∃ U ∈ J, centre E ∈ U ∧ tip E x ∉ U

omit [M.Has .union] [M.Has .powerset] in
theorem mem_missed : x ∈ missed J E ↔
    x ∈ E ∧ ∃ U ∈ J, centre E ∈ U ∧ tip E x ∉ U := mem_cut

theorem missed_finite (hw : M.Naturals w) (ht : Subspace M (opens w A) (total A) σ)
    (he : E ∈ A) (hj : J ⊆ σ) (hfin : PointFinite M w (total A) J) :
    Finite M w (missed J E) := by
  obtain ⟨D, ⟨hs, hf⟩, hd⟩ := hfin _ ((centre_on E).mem he)
  apply hf.of_fibres hw (fun U x => centre E ∈ U ∧ tip E x ∉ U)
  · intro x hx
    obtain ⟨_, U, hu, hc, k⟩ := mem_missed.mp hx
    exact ⟨U, hd U hu hc, hc, k⟩
  intro U hu
  obtain ⟨V, hv, e⟩ := (ht U).mp (hj _ (hs _ hu))
  by_cases hc : centre E ∈ U
  · obtain ⟨F, ⟨_, hf⟩, k⟩ := (mem_opens.mp hv).2.2 E he (((e _).mp hc).1)
    refine ⟨F, hf, fun x hx h => Classical.byContradiction fun hn => ?_⟩
    have hxe := (mem_missed.mp hx).1
    exact h.2 ((e _).mpr ⟨k _ hxe hn, (tip_on hxe).mem he⟩)
  · exact ⟨M.empty, Finite.zero hw isZero_empty, fun _ _ h => (hc h.1).elim⟩

theorem multiple (hw : M.Naturals w) (ht : Subspace M (opens w A) (total A) σ)
    (hne : ∀ E ∈ A, ∃ x, x ∈ E) (hp : Paracompact M w (total A) σ) :
    ∃ f, Samples M w A f := by
  obtain ⟨J, hj, hc, hl, hr⟩ := hp.refineCovers hw ht.family _
    (fun _ h => (mem_cut.mp h).1) (cover hw ht hne)
  refine samples_of_definable w A (fun E B => B = missed J E) ?_
    (fun _ _ _ _ a b => a.trans b.symm) (by set_definable unfolding missed)
  intro E he
  obtain ⟨V, hv, hcv⟩ := hc _ ((centre_on E).mem he)
  obtain ⟨U, hu, hsub⟩ := hr _ hv
  obtain ⟨x, hx, hn⟩ := (mem_cut.mp hu).2.mono hsub E he hcv
  exact ⟨_, ⟨⟨fun _ h => (mem_missed.mp h).1, missed_finite hw ht he hj hl.pointFinite⟩,
    x, mem_missed.mpr ⟨hx, V, hv, hcv, hn⟩⟩, rfl⟩

end Fan

end Topology

end TopologyByExample.Forcing.MembershipModel
