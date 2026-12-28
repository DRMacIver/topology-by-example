/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.HeightModel
public import TopologyByExample.Forcing.LadderRows.Supplies
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.PartitionForcing.LowerBound
import TopologyByExample.Forcing.PartitionForcing.SouslinIterate

/-!
# Ladder uniformisation preserves Souslin trees

Choose an elementary submodel of height outside the index set of the ladders. A directed
family of conditions meeting the dense sets of the submodel has a lower bound, its union.
Every ladder on which the union needs to guess a colouring is below the height. Thus the
family already contains a condition guessing that colouring on that ladder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PPointLimit ProperIteration PartitionForcing PartitionForcing.Different

variable {M : CTM.{u}} {T E L : ZFSet.{u}}

/-- For a proper poset it suffices to verify the meeting property at submodels
whose heights lie in a fixed stationary set. -/
theorem PartitionForcing.preservesSouslin_of_stationary_meeting {Q : ForcingPoset M.carrier}
    (hQ : IsProperIn M.carrier Q) (hT : IsStationaryIn M.carrier T)
    (meet : ∀ θ N, Model M.carrier θ N → Model.height M.carrier N ∈ T →
      Q.P ∈ N → Q.le ∈ N → MeetingAt M.carrier Q N) :
    PreservesSouslin M Q := by
  intro G hG B hB hBS
  refine souslin_of_bounded M hG hB hBS (proper_preserves_aleph1 M _ hQ hG)
    fun _ _ hE hp ↦ exists_bounded_of_meeting M (fun xs hxs ↦ ?_) hB hBS hE hp
  obtain ⟨a, ha, hf, he⟩ := exists_isFiniteIn_of_finite (M := M.carrier) (K := {x | x ∈ xs})
    (List.finite_toSet xs) hxs
  obtain ⟨θ, hθ, hr, hθ1, hH⟩ := exists_regular_uncountable_cardinal_with ha
  obtain ⟨N, hN, haN, hNT⟩ := exists_model_height hθ hr hθ1 ha
    (heredCardLtIn_isTransitive hθ hr.1 _ hH) (isCountableIn_of_isFiniteIn ha hf) hT
  exact ⟨θ, N, hN, fun x hx ↦ haN ((he x).mpr hx), meet θ N hN hNT⟩

namespace LadderPoset

/-- A directed set of conditions in the submodel meeting all its dense sets has a lower
bound if the model height lies off the ladder index set. -/
theorem System.lowerBound {V : Set ZFSet.{u}} [TransitiveModel V] {θ N : ZFSet.{u}}
    (S : System V E L) (hN : Model V θ N) (hE : Model.height V N ∉ E)
    (hP : (ladderPoset V (param (aleph1In V) E L)).P ∈ N) :
    let Q := ladderPoset V (param (aleph1In V) E L)
    ∀ U ∈ V, U ⊆ Q.P ∩ N →
      (∀ a ∈ U, ∀ b ∈ U, ∃ c ∈ U, Q.Le c a ∧ Q.Le c b) →
      (∀ d ∈ N, d ⊆ Q.P → Q.IsDense d → ∃ a ∈ U, a ∈ d) →
      ∃ q, ∀ a ∈ U, Q.Le q a := by
  intro Q U hU hs hdir hdense
  let q := ZFSet.sUnion U
  have hqV : q ∈ V := sUnion_mem hU
  have hrP {r} (hr : r ∈ U) := (ZFSet.mem_inter.mp (hs hr)).1
  have hrg {r} (hr : r ∈ U) := (S.mem_conds.mp (hrP hr)).2
  have hrq {r} (hr : r ∈ U) : r ⊆ q := fun _ ht ↦ ZFSet.mem_sUnion.mpr ⟨_, hr, ht⟩
  have hqs : q ⊆ N := fun _ ht ↦ by
    obtain ⟨r, hr, ht⟩ := ZFSet.mem_sUnion.mp ht
    exact hN.countable_subset (ZFSet.mem_inter.mp (hs hr)).2 (hrg hr).2 ht
  have hqN {f y k} (h : cell f y k ∈ q) :
      f ∈ N ∧ y ∈ Model.height V N ∧ Colour (aleph1In V) f := by
    obtain ⟨hf, hyk⟩ := hN.unpair (hqs h)
    obtain ⟨r, hr, ht⟩ := ZFSet.mem_sUnion.mp h
    obtain ⟨_, _, _, he, -, hc, hy, -⟩ := S.exists_cell (hrP hr) ht
    obtain ⟨rfl, rfl, rfl⟩ := cell_inj.mp he
    exact ⟨hf, ZFSet.mem_inter.mpr ⟨(hN.unpair hyk).1, hy⟩, hc⟩
  have hqg : Good (aleph1In V) E L q := by
    refine ⟨fun t ht ↦ ?_, fun f y hy k hk k' hk' h h' ↦ ?_, fun f y k h z hz ↦ ?_,
      fun f d hd ⟨y₀, hy₀, _, _, h₀⟩ ha ↦ ?_⟩
    · obtain ⟨_, hr, ht⟩ := ZFSet.mem_sUnion.mp ht
      exact (hrg hr).1.sub t ht
    · obtain ⟨r, hr, h⟩ := ZFSet.mem_sUnion.mp h
      obtain ⟨s, hs, h'⟩ := ZFSet.mem_sUnion.mp h'
      obtain ⟨_, ht, htr, hts⟩ := hdir r hr s hs
      exact (hrg ht).1.uniq f y hy k hk k' hk' ((le_iff.mp htr).2.2 h) ((le_iff.mp hts).2.2 h')
    · obtain ⟨_, hr, h⟩ := ZFSet.mem_sUnion.mp h
      obtain ⟨k', hk', h'⟩ := (hrg hr).1.down f y k h z hz
      exact ⟨k', hk', hrq hr h'⟩
    · obtain ⟨hfN, -, hfc⟩ := hqN h₀
      have hdδ : d ∈ Model.height V N := by
        rcases lt_trichotomy_aleph1 (S.sub hd) hN.height_mem with h | h | h
        · exact h
        · exact (hE (h ▸ hd)).elim
        · obtain ⟨_, _, ht⟩ := ha _ h
          exact (ZFSet.mem_irrefl _ (hqN ht).2.1).elim
      obtain ⟨D, hDN, hDs, hDd, hD⟩ := dense_def S hN hP hfN hfc hdδ
      obtain ⟨r, hr, hrD⟩ := hdense D hDN hDs hDd
      have hdef := hD r hrD
      obtain ⟨m, hm, hg⟩ := (hrg hr).1.guess f d hd ⟨y₀, hy₀, hdef y₀ hy₀⟩ hdef
      exact ⟨m, hm, fun i hi hmi y hy hL k hk hfk ↦ hrq hr (hg i hi hmi y hy hL k hk hfk)⟩
  exact ⟨q, fun _ hr ↦ le_iff.mpr ⟨S.mem_conds.mpr ⟨hqV, hqg,
    isCountableIn_of_subset hqV hN.elem.1 hqs hN.elem.2.1⟩, hrP hr, hrq hr⟩⟩

/-- The ladder forcing meets countably many dense sets at any height outside the
index set of the ladders. -/
theorem System.meetingAt {V : Set ZFSet.{u}} [TransitiveModel V] {θ N : ZFSet.{u}}
    (S : System V E L) (hN : Model V θ N) (hE : Model.height V N ∉ E)
    (hP : (ladderPoset V (param (aleph1In V) E L)).P ∈ N)
    (hL : (ladderPoset V (param (aleph1In V) E L)).le ∈ N) :
    MeetingAt V (ladderPoset V (param (aleph1In V) E L)) N :=
  meetingAt_of_lower hN hP hL (S.lowerBound hN hE hP)

/-- Uniformising a ladder system on a costationary set preserves Souslin trees. -/
theorem System.preservesSouslin (S : System M.carrier E L) (hT : IsStationaryIn M.carrier T)
    (hTE : ∀ δ ∈ T, δ ∉ E) :
    PreservesSouslin M (ladderPoset M.carrier (param (aleph1In M.carrier) E L)) :=
  preservesSouslin_of_stationary_meeting (S.totallyProper (Set.Subset.rfl)).isProperIn hT
    fun _ _ hN hNT ↦ S.meetingAt hN (hTE _ hNT)

/-- The iterand preserves Souslin trees as long as the first uncountable ordinal is unchanged
and a fixed set of heights outside the ladder system remains stationary. -/
theorem System.supplies_preservesSouslin {κ : ZFSet.{u}} (S : System M.carrier E L)
    (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) (hTE : ∀ δ ∈ T, δ ∉ E) :
    Supplies (S.spec hκ ho) fun N Q ↦ aleph1In N.carrier = aleph1In M.carrier →
      IsStationaryIn N.carrier T → PreservesSouslin N Q :=
  S.supplies hκ ho fun _ hMN h1 hT ↦ by
    rw [← h1]
    exact (S.up hMN h1).preservesSouslin hT hTE

end LadderPoset

end TopologyByExample.Forcing
