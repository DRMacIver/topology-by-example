/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.GoodnessModels2.PatternStep
public import TopologyByExample.Wip.GoodnessModels3.GuessData
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# An ultrafilter in a transitive model which treats all guessed proposals

There is one ultrafilter in the model with the following property at each place at which the guessed
proposals are good, together with all requirements from earlier places. Let `g` be a proposal at the
place and let `z` be a label. If for each index each member of the ultrafilter contains the finite
set of some pair in `g` for this label all of whose points miss the index, then each member of the
ultrafilter contains the finite set of some pair in `g` for this label all of whose points are hit.

* `GuessData.IsTables.isSafe`: good places are safe;
* `GuessData.exists_ultrafilterIn`: the ultrafilter;
* `GuessData.treatsAt`: it treats the proposals in a submodel if these were guessed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel IndependentSplitting

namespace GuessData

variable {d : GuessData.{u}} {N : Set ZFSet.{u}} [TransitiveModel N] {B D K O e h δ : ZFSet.{u}}

/-- A good place is safe. -/
theorem IsTables.isSafe {Q at' rq ht : ZFSet.{u}} (hT : d.IsTables N Q at' rq ht) (hd : d.In N)
    (hBs : B ⊆ powersetIn N ZFSet.omega) (hδ : δ ∈ d.places) (hgood : d.GoodAtPlace B δ) :
    IsSafe N B Q at' rq ht δ := by
  classical
  obtain ⟨hΔ, hΔo, hZ, hF, hI, hJ, hM, hH, hfin, hsub⟩ := hd
  obtain ⟨hQm, hatm, hrqm, hhtm, hhtS⟩ := hT
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hfω : fins ZFSet.omega.{u} ∈ N := fins_mem hω
  have hU : ZFSet.sUnion (ZFSet.sUnion d.family) ∈ N := sUnion_mem (sUnion_mem hF)
  have hV : ZFSet.sUnion (ZFSet.sUnion d.indices) ∈ N := sUnion_mem (sUnion_mem hJ)
  have hY₀ : ZFSet.sUnion (ZFSet.sUnion d.items) ∈ N := sUnion_mem (sUnion_mem hI)
  have hexq {g z δ H : ZFSet.{u}} (hg : ZFSet.pair g δ ∈ d.family) (hz : z ∈ d.labels)
      (hδ : δ ∈ d.places) (hH : ZFSet.pair H δ ∈ d.indices) :
      ∃ S ∈ powersetIn N (fins ZFSet.omega), ZFSet.pair (ZFSet.pair (ZFSet.pair g z) δ) S ∈ rq ∧
        ∀ s ∈ fins ZFSet.omega, s ∈ S ↔ d.InReq g z δ H s := by
    have h1 := trans hU ((mem_field hg).1)
    have h2 := trans hZ hz
    have h3 := trans hΔ hδ
    have h4 := trans hV (mem_field hH).1
    have h5 : ZFSet.sep (d.InReq g z δ H) (fins ZFSet.omega) ∈ N := by
      refine sep_mem_of_definable ?_ hfω
      unfold InReq StemIn
      tvdef
    have h6 : ∀ s ∈ fins ZFSet.omega.{u}, s ∈ ZFSet.sep (d.InReq g z δ H) (fins ZFSet.omega) ↔
        d.InReq g z δ H s := fun s hs ↦ by rw [ZFSet.mem_sep, and_iff_right hs]
    have h7 := (mem_powersetIn hfω).mpr ⟨h5, ZFSet.sep_subset⟩
    exact ⟨_, h7, (hrqm ((hQm hδ).mpr ⟨hg, hz⟩)).mpr ⟨h7, H, hH, h6⟩, h6⟩
  let p (q : ZFSet.{u}) : Proposal {H : ZFSet.{u} // ZFSet.pair H δ ∈ d.indices} ZFSet.{u} :=
    if h : ∃ x : ZFSet.{u} × ZFSet.{u}, q = ZFSet.pair (ZFSet.pair x.1 x.2) δ
      then d.proposal δ h.choose.1 h.choose.2 else fun _ ↦ ∅
  have hp (g z : ZFSet.{u}) : p (ZFSet.pair (ZFSet.pair g z) δ) = d.proposal δ g z := by
    have h : ∃ x : ZFSet.{u} × ZFSet.{u}, ZFSet.pair (ZFSet.pair g z) δ =
      ZFSet.pair (ZFSet.pair x.1 x.2) δ := ⟨(g, z), rfl⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h.choose_spec).1
    simp only [p, dite_eq_left h]
    rw [← h1, ← h2]
  refine isSafe_of_good (p := p) (hit := d.hitSet δ)
    (w := fun H ↦ {y | ¬ZFSet.pair (ZFSet.pair y H.val) δ ∈ d.missing}) hBs ?_ ?_ ?_ ?_ ?_ ?_
  · intro q _ hq H x hx y hy
    obtain ⟨-, g, z, rfl, -⟩ := hatm.mp hq
    rw [hp] at hx
    obtain ⟨σ, Y, -, -, h1, h2⟩ := hx
    exact not_not_intro (h2 y ((h1 y).mpr hy))
  · intro q hqQ hq S _ hS
    obtain ⟨-, g, z, rfl, hg, -⟩ := hatm.mp hq
    obtain ⟨-, H, hH, h1⟩ := (hrqm hqQ).mp hS
    exact ⟨⟨H, hH⟩, by rw [hp, reqSet_eq_req hfin hsub hg hH h1]⟩
  · intro q _ hq H
    obtain ⟨-, g, z, rfl, hg, hz⟩ := hatm.mp hq
    obtain ⟨S, hS, h1, h2⟩ := hexq hg hz hδ H.property
    exact ⟨S, hS, h1, by rw [hp, reqSet_eq_req hfin hsub hg H.property h2]⟩
  · intro q hqQ hq S hS
    obtain ⟨-, g, z, rfl, hg, -⟩ := hatm.mp hq
    rw [hp, reqSet_eq_hits hfin hsub hg ((hhtm hqQ).mp hS).2]
  · have h1 : p '' {q | q ∈ Q ∧ ZFSet.pair q δ ∈ at'} ⊆ d.proposals δ := by
      rintro _ ⟨q, ⟨-, hq⟩, rfl⟩
      obtain ⟨-, g, z, rfl, hg, hz⟩ := hatm.mp hq
      exact ⟨g, z, hg, hz, hp g z⟩
    have h2 : reqSet '' {S | ∃ ξ ∈ δ, ∃ q ∈ Q, ZFSet.pair q ξ ∈ at' ∧
        (ZFSet.pair q S ∈ rq ∨ ZFSet.pair q S ∈ ht)} ⊆ d.earlier δ := by
      rintro _ ⟨S, ⟨ξ, hξ, q, hqQ, hq, hS⟩, rfl⟩
      obtain ⟨-, g, z, rfl, hg, hz⟩ := hatm.mp hq
      refine ⟨ξ, hξ, hS.imp (fun h ↦ ?_) fun h ↦ ?_⟩
      · obtain ⟨-, H, hH, h3⟩ := (hrqm hqQ).mp h
        exact ⟨_, ⟨g, z, hg, hz, rfl⟩, ⟨H, hH⟩, reqSet_eq_req hfin hsub hg hH h3⟩
      · exact ⟨_, ⟨g, z, hg, hz, rfl⟩, (reqSet_eq_hits hfin hsub hg ((hhtm hqQ).mp h).2).symm⟩
    exact fun b hb hbf r hr hrf J hJ ↦ hgood b hb hbf r
      (hr.trans (union_subset_union h2 (Proposal.reqs_mono h1))) hrf J (hJ.trans h1)
  · exact hhtS

/-- If an ultrafilter meets the requirements for the hit points of each proposal at the place `δ`
all of whose other requirements it meets, then it treats the proposals at this place. -/
theorem IsTables.treatedBy {Q at' rq ht : ZFSet.{u}} (hT : d.IsTables N Q at' rq ht) (hd : d.In N)
    (hD : IsUltrafilterIn N D) (hcof : ∀ k ∈ ZFSet.omega.{u}, ZFSet.omega \ k ∈ D)
    (hδ : δ ∈ d.places)
    (hDt : ∀ q ∈ Q, ZFSet.pair q δ ∈ at' →
      (∀ S ∈ powersetIn N (fins ZFSet.omega), ZFSet.pair q S ∈ rq → ∀ A ∈ D, MeetsIn S A) →
        ∀ S ∈ powersetIn N (fins ZFSet.omega), ZFSet.pair q S ∈ ht → ∀ A ∈ D, MeetsIn S A) :
    d.TreatedBy D δ := by
  obtain ⟨hΔ, hΔo, hZ, hF, hI, hJ, hM, hH, hfin, hsub⟩ := hd
  obtain ⟨hQm, hatm, hrqm, hhtm, hhtS⟩ := hT
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hfω : fins ZFSet.omega.{u} ∈ N := fins_mem hω
  have hU : ZFSet.sUnion (ZFSet.sUnion d.family) ∈ N := sUnion_mem (sUnion_mem hF)
  have hV : ZFSet.sUnion (ZFSet.sUnion d.indices) ∈ N := sUnion_mem (sUnion_mem hJ)
  have hY₀ : ZFSet.sUnion (ZFSet.sUnion d.items) ∈ N := sUnion_mem (sUnion_mem hI)
  have hitem := @mem_items d hsub
  have hexh {g z δ : ZFSet.{u}} (hg : ZFSet.pair g δ ∈ d.family) (hz : z ∈ d.labels)
      (hδ : δ ∈ d.places) :
      ∃ S ∈ powersetIn N (fins ZFSet.omega), ZFSet.pair (ZFSet.pair (ZFSet.pair g z) δ) S ∈ ht ∧
        ∀ s ∈ fins ZFSet.omega, s ∈ S ↔ d.InHits g z δ s := by
    have h1 := trans hU ((mem_field hg).1)
    have h2 := trans hZ hz
    have h3 := trans hΔ hδ
    have h5 : ZFSet.sep (d.InHits g z δ) (fins ZFSet.omega) ∈ N := by
      refine sep_mem_of_definable ?_ hfω
      unfold InHits StemIn
      tvdef
    have h6 : ∀ s ∈ fins ZFSet.omega.{u}, s ∈ ZFSet.sep (d.InHits g z δ) (fins ZFSet.omega) ↔
        d.InHits g z δ s := fun s hs ↦ by rw [ZFSet.mem_sep, and_iff_right hs]
    have h7 := (mem_powersetIn hfω).mpr ⟨h5, ZFSet.sep_subset⟩
    exact ⟨_, h7, (hhtm ((hQm hδ).mpr ⟨hg, hz⟩)).mpr ⟨h7, h6⟩, h6⟩
  intro g hg z hz hmet A hA
  have hq := (hQm hδ).mpr ⟨hg, hz⟩
  obtain ⟨S, hS, h1, h2⟩ := hexh hg hz hδ
  obtain ⟨s, hs, h3⟩ := hDt _ hq (hatm.mpr ⟨hδ, g, z, rfl, hg, hz⟩)
    (fun S hS hSr A hA k hk ↦ by
      obtain ⟨-, H, hH, h4⟩ := (hrqm hq).mp hSr
      obtain ⟨s, σ, Y, h5, h6, h7, h8⟩ := hmet H hH _ (hD.inter A hA _ (hcof k hk))
      obtain ⟨h9, h10⟩ := mem_field (hitem hg h5)
      have hsf := (ZFSet.pair_mem_prod.mp (hsub g δ hg h5)).1
      exact ⟨s, (h4 s hsf).mpr ⟨σ, h9, Y, h10, h5, stemIn_iff.mpr h7, h8⟩,
        fun n hn ↦ have h11 := ZFSet.mem_inter.mp (h6 hn)
          ⟨h11.1, (ZFSet.mem_sdiff.mp h11.2).2⟩⟩) S hS h1 A hA ∅ ZFSet.omega_zero
  obtain ⟨H, -, -, σ, -, Y, -, h4, h5, -, h6⟩ :=
    (h2 s (((mem_powersetIn hfω).mp hS).2 hs)).mp hs
  exact ⟨s, σ, Y, h4, fun n hn ↦ (h3 n hn).1, stemIn_iff.mp h5, h6⟩

/-- **An ultrafilter in the model which treats the proposals at all good places.** -/
theorem exists_ultrafilterIn (hd : d.In N) (hB : B ∈ N) (hBs : B ⊆ powersetIn N ZFSet.omega)
    (hcof : ∀ k ∈ ZFSet.omega.{u}, ZFSet.omega \ k ∈ B)
    (hB0 : Consistent (nset '' {A | A ∈ B}) ∅) :
    ∃ D, IsUltrafilterIn N D ∧ D ⊆ powersetIn N ZFSet.omega ∧ B ⊆ D ∧
      ∀ δ ∈ d.places, d.GoodAtPlace B δ → d.TreatedBy D δ := by
  obtain ⟨Q, hQ, at', hat, rq, hrq, ht, hht, hT⟩ := hd.exists_tables
  obtain ⟨D, hD, hDs, hBD, hDt⟩ := exists_ultrafilterIn_treats hd.places hd.ordinal hB hBs hcof
    (conIn_of_consistent (N := N) (fun S hS ↦ (ZFSet.notMem_empty S hS).elim)
      (by simpa using hB0)) hQ hat hrq hht
  exact ⟨D, hD, hDs, hBD, fun δ hδ hgood ↦ hT.treatedBy hd hD (fun k hk ↦ hBD (hcof k hk)) hδ
    (hDt δ hδ (hT.isSafe hd hBs hδ hgood))⟩

/-- If the proposals of a submodel, restricted to the submodel, are among those at the place `δ`,
then a family which treats the proposals at this place treats the proposals in the submodel. -/
theorem treatsAt (hD : d.TreatedBy D δ)
    (hF : ∀ f ∈ K, f ⊆ ZFSet.prod (fins ZFSet.omega) (GoodnessModels.items O) →
      (∀ s σ Y, ZFSet.pair s (ZFSet.pair σ Y) ∈ f → ∀ H ∈ fins O, ∃ Y',
        ZFSet.pair s (ZFSet.pair σ Y') ∈ f ∧ ∀ y' ∈ Y', ∃ y ∈ Y, Grows O H y' y) →
      ∃ g, ZFSet.pair g δ ∈ d.family ∧ ∀ s σ Y, ZFSet.pair s (ZFSet.pair σ Y) ∈ g ↔
        ZFSet.pair s (ZFSet.pair σ Y) ∈ f ∧ Y ∈ K)
    (hI : ∀ H, ZFSet.pair H δ ∈ d.indices → H ∈ fins δ)
    (hM : ∀ y H, Misses O H y → ZFSet.pair H δ ∈ d.indices →
      ZFSet.pair (ZFSet.pair y H) δ ∈ d.missing)
    (hH : ∀ y, ZFSet.pair y δ ∈ d.hitting → Shows O e h δ y) :
    TreatsAt K D {z | z ∈ d.labels} O e h δ := by
  intro f hf hfs hfe z hz hc A hA
  obtain ⟨g, hg, h1⟩ := hF f hf hfs hfe
  obtain ⟨s, σ, Y, h2, h3, h4, h5⟩ := hD g hg z hz (fun H hHi A hA ↦ by
    obtain ⟨s, σ, Y, h2, h3, h4, h5, h6⟩ := hc H (hI H hHi) A hA
    exact ⟨s, σ, Y, (h1 s σ Y).mpr ⟨h3, h2⟩, h4, h5, fun y hy ↦ hM y H (h6 y hy) hHi⟩) A hA
  obtain ⟨h6, h7⟩ := (h1 s σ Y).mp h2
  exact ⟨s, σ, Y, h7, h6, h3, h4, fun y hy ↦ hH y (h5 y hy)⟩

end GuessData

end TopologyByExample.GoodnessModels
