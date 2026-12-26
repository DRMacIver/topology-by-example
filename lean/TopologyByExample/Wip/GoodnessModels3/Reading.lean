/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.GoodnessModels3.StageFormula
import TopologyByExample.Forcing.CanjarIteration.Stage
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# The stages with an ultrafilter

The formula for the iterands speaks about ultrafilters, requirements and an order by means of
quantifiers over the sets of a transitive model. We show that it has the intended meaning, and that
under the continuum hypothesis an order with this property exists.

* `isUltra_iff`, `conRaw_iff`, `isSafeStep_iff`, `isTab_iff`: the meaning of the parts;
* `StageSetup.exists_reading`: what is read from the generic filter forms sets in the model;
* `StageSetup.exists_isTreating`: existence;
* `StageSetup.IsTreating.exists_ultrafilter`: the ultrafilter treats all good places.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

open Set

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel IndependentSplitting CccPrecaliber

variable {N : Set ZFSet.{u}} [TransitiveModel N]
variable {A B D O Q R SS at' rq ht e g a α δ fam hit : ZFSet.{u}}

/-! ### Ultrafilters and requirements -/

theorem isUltra_iff (hD : D ∈ N) :
    IsUltra N ZFSet.omega D ↔ IsUltrafilterIn N D ∧ D ⊆ powersetIn N ZFSet.omega := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    have hs {A : ZFSet.{u}} (hA : A ∈ D) := (h1 A hA).1
    refine ⟨⟨hD, fun A hA k hk ↦ ?_, fun A hA A' hA' ↦ ?_, h3, fun A hA hAω ↦ ?_⟩,
      fun A hA ↦ (mem_powersetIn hω).mpr ⟨trans hD hA, hs hA⟩⟩
    · obtain ⟨n, hn, h⟩ := (h1 A hA).2 k hk
      exact ⟨n, hs hA hn, h, hn⟩
    · obtain ⟨C, hC, h⟩ := h2 A hA A' hA'
      suffices A ∩ A' = C from this ▸ hC
      ext n
      rw [ZFSet.mem_inter]
      exact ⟨fun h' ↦ (h n (hs hA h'.1)).mpr h', fun h' ↦ (h n (hs hC h')).mp h'⟩
    · refine (h4 A hA hAω).imp_right fun ⟨C, hC, h⟩ ↦ ?_
      suffices ZFSet.omega \ A = C from this ▸ hC
      ext n
      rw [ZFSet.mem_sdiff]
      exact ⟨fun h' ↦ (h n h'.1).mpr h'.2, fun h' ↦ ⟨hs hC h', (h n (hs hC h')).mp h'⟩⟩
  · rintro ⟨h1, h2⟩
    refine ⟨fun A hA ↦ ⟨((mem_powersetIn hω).mp (h2 hA)).2, fun k hk ↦ ?_⟩, fun A hA A' hA' ↦
      ⟨_, h1.inter A hA A' hA', fun n _ ↦ ZFSet.mem_inter⟩, h1.upward, fun A hA hAω ↦
        (h1.ultra A hA hAω).imp_right fun h ↦ ⟨_, h, fun n hn ↦ ?_⟩⟩
    · obtain ⟨n, -, h3, h4⟩ := h1.often A hA k hk
      exact ⟨n, h4, h3⟩
    · rw [ZFSet.mem_sdiff, and_iff_right hn]

theorem conRaw_iff (hB : B ∈ N) (hBs : B ⊆ powersetIn N ZFSet.omega)
    (hcof : ∀ k ∈ ZFSet.omega.{u}, ZFSet.omega \ k ∈ B) (hR : R ∈ N)
    (hRs : R ⊆ powersetIn N (fins ZFSet.omega)) :
    ConRaw N ZFSet.omega B R ↔ ConIn N B R := by
  constructor
  · rintro ⟨D, hD, h1, h2, h3⟩
    exact conIn_of_ultrafilter ((isUltra_iff hD).mp h1).1 (fun A hA ↦ h2 A hA) h3
  · intro h
    obtain ⟨D, hD, hDs, h2, h3⟩ := h.exists_ultrafilter hB hBs hR hRs hcof
    exact ⟨D, hD.mem, (isUltra_iff hD.mem).mpr ⟨hD, hDs⟩, fun A hA ↦ h2 hA, h3⟩

theorem isSafeStep_iff (hB : B ∈ N) (hBs : B ⊆ powersetIn N ZFSet.omega)
    (hcof : ∀ k ∈ ZFSet.omega.{u}, ZFSet.omega \ k ∈ B)
    (hht : ∀ q S, ZFSet.pair q S ∈ ht → S ∈ powersetIn N (fins ZFSet.omega)) :
    IsSafeStep N (powersetIn N (fins ZFSet.omega)) ZFSet.omega B Q at' rq ht δ ↔
      IsSafe N B Q at' rq ht δ := by
  refine forall₂_congr fun F _ ↦ forall₂_congr fun y₁ hy₁ ↦ forall₂_congr fun y₂ hy₂ ↦
    forall_congr' fun _ ↦ forall_congr' fun h1 ↦ forall_congr' fun _ ↦ forall_congr' fun h2 ↦ ?_
  have h3 : y₁ ⊆ powersetIn N (fins ZFSet.omega) := fun S hS ↦ (h1 S hS).1
  exact imp_congr (conRaw_iff hB hBs hcof hy₁ h3) (conRaw_iff hB hBs hcof hy₂ fun S hS ↦
    (h2 S hS).elim (h3 ·) fun ⟨d, _, h⟩ ↦ hht d S h)

/-! ### The tables -/

theorem pair_mem_model {x y z : ZFSet.{u}} (hz : z ∈ N) (h : ZFSet.pair x y ∈ z) :
    x ∈ N ∧ y ∈ N := by
  have h1 := trans hz h
  have h2 : ({x, y} : ZFSet.{u}) ∈ N := trans h1 (ZFSet.mem_pair.mpr (.inr rfl))
  exact ⟨trans h2 (ZFSet.mem_pair.mpr (.inl rfl)), trans h2 (ZFSet.mem_pair.mpr (.inr rfl))⟩

theorem isTriple_iff {q x z : ZFSet.{u}} (hx : x ∈ N) (hz : z ∈ N) :
    IsTriple N q x z δ ↔ q = ZFSet.pair (ZFSet.pair x z) δ :=
  ⟨fun ⟨_, _, h1, h2⟩ ↦ h1 ▸ h2, fun h ↦ ⟨_, pair_mem hx hz, rfl, h⟩⟩

theorem isTab_iff {d : GuessData.{u}} (hd : d.In N) (hQ : Q ∈ N) (hat : at' ∈ N) (hrq : rq ∈ N)
    (hht : ht ∈ N) : IsTab N d.places (powersetIn N (fins ZFSet.omega)) ZFSet.omega
      (fins ZFSet.omega) (ZFSet.sUnion (ZFSet.sUnion d.items))
        (ZFSet.sUnion (ZFSet.sUnion d.indices)) d.family d.labels d.indices d.missing d.hitting
          Q at' rq ht ↔ d.IsTables N Q at' rq ht := by
  have hF := hd.family
  constructor
  · rintro ⟨h1, h2, h3, h4, h5⟩
    have hq {x z δ : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair x z) δ ∈ Q) :
        x ∈ N ∧ z ∈ N ∧ δ ∈ N := by
      obtain ⟨h6, h7⟩ := pair_mem_model hQ h
      obtain ⟨h8, h9⟩ := pair_mem_model (singleton_mem h6) (ZFSet.mem_singleton.mpr rfl)
      exact ⟨h8, h9, h7⟩
    refine ⟨fun {x z δ} hδ ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩, fun {q δ} ↦ ⟨fun h ↦ ?_, ?_⟩,
      fun {x z δ S} h ↦ ⟨fun h' ↦ ?_, ?_⟩, fun {x z δ S} h ↦ ⟨fun h' ↦ ?_, ?_⟩, fun q S h ↦ ?_⟩
    · obtain ⟨h6, h7, -⟩ := hq h
      exact (h1 x h6 z h7 δ hδ).mp h
    · exact (h1 x (pair_mem_model hF h.1).1 z (trans hd.labels h.2) δ hδ).mpr h
    · obtain ⟨h6, h7⟩ := pair_mem_model hat h
      obtain ⟨h8, x, hx, z, hz, h9, h10⟩ := (h2 q h6 δ h7).mp h
      exact ⟨h8, x, z, (isTriple_iff hx hz).mp h9, h10⟩
    · rintro ⟨h8, x, z, rfl, h9, h10⟩
      obtain ⟨hx, hδ⟩ := pair_mem_model hF h9
      have hz := trans hd.labels h10
      exact (h2 _ (pair_mem (pair_mem hx hz) hδ) δ hδ).mpr
        ⟨h8, x, hx, z, hz, (isTriple_iff hx hz).mpr rfl, h9, h10⟩
    · obtain ⟨hx, hz, hδ⟩ := hq h
      obtain ⟨h6, H, -, h7⟩ := (h3 _ h x hx z hz δ hδ ((isTriple_iff hx hz).mpr rfl) S
        (pair_mem_model hrq h').2).mp h'
      exact ⟨h6, H, h7⟩
    · rintro ⟨h6, H, h7, h8⟩
      obtain ⟨hx, hz, hδ⟩ := hq h
      exact (h3 _ h x hx z hz δ hδ ((isTriple_iff hx hz).mpr rfl) S (trans
        (requirements_mem (N := N)) h6)).mpr ⟨h6, H, (pair_mem_model hd.indices h7).1, h7, h8⟩
    · obtain ⟨hx, hz, hδ⟩ := hq h
      exact (h4 _ h x hx z hz δ hδ ((isTriple_iff hx hz).mpr rfl) S
        (pair_mem_model hht h').2).mp h'
    · intro h6
      obtain ⟨hx, hz, hδ⟩ := hq h
      exact (h4 _ h x hx z hz δ hδ ((isTriple_iff hx hz).mpr rfl) S (trans
        (requirements_mem (N := N)) h6.1)).mpr h6
    · obtain ⟨h6, h7⟩ := pair_mem_model hht h
      exact h5 q h6 S h7 h
  · rintro ⟨h1, h2, h3, h4, h5⟩
    refine ⟨fun x _ z _ δ hδ ↦ h1 hδ, fun q _ δ _ ↦ h2.trans (and_congr_right fun _ ↦ ?_),
      fun q hq x hx z hz δ _ h S _ ↦ ?_, fun q hq x hx z hz δ _ h S _ ↦ ?_,
        fun q _ S _ h ↦ h5 q S h⟩
    · constructor
      · rintro ⟨x, z, h, h6, h7⟩
        have hx := (pair_mem_model hF h6).1
        have hz := trans hd.labels h7
        exact ⟨x, hx, z, hz, (isTriple_iff hx hz).mpr h, h6, h7⟩
      · rintro ⟨x, hx, z, hz, h, h6⟩
        exact ⟨x, z, (isTriple_iff hx hz).mp h, h6⟩
    · obtain rfl := (isTriple_iff hx hz).mp h
      refine (h3 hq).trans (and_congr_right fun _ ↦ ⟨?_, fun ⟨H, _, h6⟩ ↦ ⟨H, h6⟩⟩)
      exact fun ⟨H, h6, h7⟩ ↦ ⟨H, (pair_mem_model hd.indices h6).1, h6, h7⟩
    · obtain rfl := (isTriple_iff hx hz).mp h
      exact h4 hq

/-! ### The order -/

/-- Under the continuum hypothesis the Mathias–Prikry forcing of an ultrafilter has a copy on
`ω₁`. -/
theorem exists_isOrder (hCH : CHIn N) (hD : D ∈ N) (hDs : D ⊆ powersetIn N ZFSet.omega)
    (hωD : ZFSet.omega ∈ D) : ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ ∃ e ∈ N,
      IsOrder N (aleph1In N) ZFSet.omega (fins ZFSet.omega) D e R := by
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hS : fins ZFSet.omega.{u} ∈ N := fins_mem hωN
  have hP := powersetIn_mem hωN
  have hSU := prod_mem hS hD
  have hSc : IsCountableIn N (fins ZFSet.omega) := by
    rw [fins_eq hωN]
    exact b3_hasInjectionIn_finSubsetsIn hωN hωN (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      isCountableIn_omega
  have hinj : HasInjectionIn N (ZFSet.prod (fins ZFSet.omega) D) (aleph1In N) :=
    hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In omega_subset_aleph1In hS hD
      (hasInjectionIn_trans hS hωN h1 hSc (hasInjectionIn_of_subset hωN omega_subset_aleph1In))
        (hasInjectionIn_trans hD hP h1 (hasInjectionIn_of_subset hD hDs) hCH)
  obtain ⟨e, he, ⟨hef, hes⟩, he0⟩ := CanjarIteration.exists_pointed_enumeration hSU
    (ZFSet.pair_mem_prod.mpr ⟨empty_mem_fins, hωD⟩) hinj
  have huniq {ξ s A t A' : ZFSet.{u}} (h : ZFSet.pair ξ (ZFSet.pair s A) ∈ e)
      (h' : ZFSet.pair ξ (ZFSet.pair t A') ∈ e) : s = t ∧ A = A' :=
    ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h h')
  refine ⟨ZFSet.pairSep (fun η ξ ↦ ∃ t ∈ fins ZFSet.omega, ∃ A' ∈ D, ∃ s ∈ fins ZFSet.omega,
    ∃ A ∈ D, ZFSet.pair η (ZFSet.pair t A') ∈ e ∧ ZFSet.pair ξ (ZFSet.pair s A) ∈ e ∧ s ⊆ t ∧
      (∀ k ∈ t, k ∈ s ∨ k ∈ A) ∧ A' ⊆ A) (aleph1In N) (aleph1In N),
        pairSep_mem (by tvdef) h1 h1, Filling.pairSep_subset, e, he, fun x hx ↦ ?_, fun ξ hξ ↦ ?_,
          fun t ht A hA ↦ ?_, ⟨∅, zero_mem_aleph1, fun x h ↦ (ZFSet.notMem_empty x h).elim, he0⟩,
            fun η hη ξ hξ t ht A' hA' s hs A hA h2 h3 ↦ ?_⟩
  · obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hef.1 hx)
    obtain ⟨t, ht, A, hA, rfl⟩ := ZFSet.mem_prod.mp hy
    exact ⟨ξ, hξ, t, ht, A, hA, _, trans hSU hy, rfl, rfl⟩
  · obtain ⟨y, hy, -⟩ := hef.2 ξ hξ
    obtain ⟨t, ht, A, hA, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 hy)).2
    exact ⟨t, ht, A, hA, hy⟩
  · exact hes _ (ZFSet.pair_mem_prod.mpr ⟨ht, hA⟩)
  · rw [Filling.pair_mem_pairSep]
    constructor
    · rintro ⟨-, -, t', -, B', -, s', -, B, -, h4, h5, h6⟩
      obtain ⟨rfl, rfl⟩ := huniq h2 h4
      obtain ⟨rfl, rfl⟩ := huniq h3 h5
      exact h6
    · exact fun h ↦ ⟨hη, hξ, t, ht, A', hA', s, hs, A, hA, h2, h3, h⟩

namespace IsOrder

variable {w fw s t ξ : ZFSet.{u}} (h : IsOrder N O w fw D e R)
include h

omit [TransitiveModel N] in
theorem mem (hx : ZFSet.pair ξ (ZFSet.pair t A) ∈ e) : ξ ∈ O ∧ t ∈ fw ∧ A ∈ D := by
  obtain ⟨ξ', h1, t', h2, A', h3, _, -, rfl, h4⟩ := h.1 _ hx
  obtain ⟨rfl, h5⟩ := ZFSet.pair_inj.mp h4
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h5
  exact ⟨h1, h2, h3⟩

omit [TransitiveModel N] in
theorem le_iff {η A' : ZFSet.{u}} (h1 : ZFSet.pair η (ZFSet.pair t A') ∈ e)
    (h2 : ZFSet.pair ξ (ZFSet.pair s A) ∈ e) :
    ZFSet.pair η ξ ∈ R ↔ s ⊆ t ∧ (∀ k ∈ t, k ∈ s ∨ k ∈ A) ∧ A' ⊆ A := by
  obtain ⟨h3, h4, h5⟩ := h.mem h1
  obtain ⟨h6, h7, h8⟩ := h.mem h2
  exact h.2.2.2.2 η h3 ξ h6 t h4 A' h5 s h7 A h8 h1 h2

omit [TransitiveModel N] in
theorem zero_mem : ZFSet.pair ∅ (ZFSet.pair ∅ w) ∈ e := by
  obtain ⟨z, -, h1, h2⟩ := h.2.2.2.1
  obtain rfl : z = ∅ := (ZFSet.eq_empty z).mpr fun x hx ↦ by
    by_contra
    exact h1 x hx hx
  exact h2

omit [TransitiveModel N] in
/-- The order is a preorder with largest element `∅`. -/
theorem preorder (hw : ∀ t ∈ fw, t ⊆ w) (hDw : ∀ A ∈ D, A ⊆ w) (hR : R ⊆ ZFSet.prod O O) :
    (∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R) ∧ (∀ ξ ∈ O, ZFSet.pair ξ ∅ ∈ R) ∧
      ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R := by
  refine ⟨fun ξ hξ ↦ ?_, fun ξ hξ ↦ ?_, fun ξ η ζ h1 h2 ↦ ?_⟩
  · obtain ⟨t, -, A, -, h1⟩ := h.2.1 ξ hξ
    exact (h.le_iff h1 h1).mpr ⟨fun _ h ↦ h, fun _ h ↦ .inl h, fun _ h ↦ h⟩
  · obtain ⟨t, ht, A, hA, h1⟩ := h.2.1 ξ hξ
    exact (h.le_iff h1 h.zero_mem).mpr ⟨ZFSet.empty_subset _, fun k hk ↦ .inr (hw t ht hk),
      hDw A hA⟩
  · obtain ⟨hξ, hη⟩ := ZFSet.pair_mem_prod.mp (hR h1)
    obtain ⟨t, -, A, -, h3⟩ := h.2.1 ξ hξ
    obtain ⟨s, -, A', -, h4⟩ := h.2.1 η hη
    obtain ⟨r, -, A'', -, h5⟩ := h.2.1 ζ (ZFSet.pair_mem_prod.mp (hR h2)).2
    obtain ⟨h6, h7, h8⟩ := (h.le_iff h3 h4).mp h1
    obtain ⟨h9, h10, h11⟩ := (h.le_iff h4 h5).mp h2
    exact (h.le_iff h3 h5).mpr ⟨fun _ hx ↦ h6 (h9 hx), fun k hk ↦ (h7 k hk).elim (h10 k)
      fun h ↦ .inr (h11 h), fun _ hx ↦ h11 (h8 hx)⟩

/-- The conditions with the same finite set are directed. -/
theorem isCentring (hfw : fw ∈ N) (hfc : IsCountableIn N fw) (hO : O ∈ N) (hD : D ∈ N)
    (he : e ∈ N) (hw : w ∈ D) (hi : ∀ A ∈ D, ∀ A' ∈ D, A ∩ A' ∈ D) :
    IsCentring N O R fw (ZFSet.pairSep (fun t ξ ↦ ∃ A ∈ D, ZFSet.pair ξ (ZFSet.pair t A) ∈ e)
      fw O) where
  index_mem := hfw
  mem := pairSep_mem (by tvdef) hfw hO
  countable := hfc
  total ξ hξ := by
    obtain ⟨t, ht, A, hA, h1⟩ := h.2.1 ξ hξ
    exact ⟨t, ht, Filling.pair_mem_pairSep.mpr ⟨ht, hξ, A, hA, h1⟩⟩
  nonempty t ht := by
    obtain ⟨ξ, hξ, h1⟩ := h.2.2.1 t ht w hw
    exact ⟨ξ, hξ, Filling.pair_mem_pairSep.mpr ⟨ht, hξ, w, hw, h1⟩⟩
  directed t ht ξ hξ η hη h1 h2 := by
    obtain ⟨-, -, A, hA, h1⟩ := Filling.pair_mem_pairSep.mp h1
    obtain ⟨-, -, A', hA', h2⟩ := Filling.pair_mem_pairSep.mp h2
    obtain ⟨ζ, hζ, h3⟩ := h.2.2.1 t ht _ (hi A hA A' hA')
    exact ⟨ζ, hζ, Filling.pair_mem_pairSep.mpr ⟨ht, hζ, _, hi A hA A' hA', h3⟩,
      (h.le_iff h3 h1).mpr ⟨fun _ h ↦ h, fun _ h ↦ .inl h, fun _ hx ↦ (ZFSet.mem_inter.mp hx).1⟩,
      (h.le_iff h3 h2).mpr ⟨fun _ h ↦ h, fun _ h ↦ .inl h, fun _ hx ↦ (ZFSet.mem_inter.mp hx).2⟩⟩

end IsOrder

/-- The order is the Mathias–Prikry forcing. -/
theorem IsOrder.isMathias (h : IsOrder N O ZFSet.omega (fins ZFSet.omega) D e R)
    {P : ForcingPoset N} (hP : P.P = O) (hle : P.le = R) : IsMathias P D e := by
  subst hP hle
  refine ⟨?_, ?_, fun η ξ t A' s A h1 h2 ↦ h.le_iff h1 h2⟩
  · rw [← fins_eq omega_mem]
    exact h.2.1
  · rw [← fins_eq omega_mem]
    exact h.2.2.1

/-! ### Reading from the generic filter -/

theorem patterns_mem_model (hO : O ∈ N) : patterns O ∈ N :=
  pairSep_mem (by have := fins_mem hO; tvdef) (fins_mem hO) (fins_mem hO)

theorem items_mem_model (hO : O ∈ N) : items O ∈ N :=
  prod_mem (prod_mem omega_mem (fins_mem omega_mem)) (fins_mem (patterns_mem_model hO))

namespace StageSetup

variable {M : CTM.{u}} (S : StageSetup M)

omit [TransitiveModel N] in
/-- The data of a stage belong to the model. -/
theorem data_in (hMN : M.carrier ⊆ N) (hfam : fam ∈ N) (hhit : hit ∈ N)
    (hf : ∀ x δ, ZFSet.pair x δ ∈ fam →
      x ⊆ ZFSet.prod (fins ZFSet.omega) (items (aleph1In M.carrier))) : (S.data fam hit).In N where
  places := hMN aleph1In_mem
  ordinal := isOrdinal_aleph1In
  labels := hMN S.lab_mem
  family := hfam
  items := hMN (items_mem_model aleph1In_mem)
  indices := hMN S.ind_mem
  missing := hMN S.mis_mem
  hitting := hhit
  finite _ _ h := (mem_fins.mp (ZFSet.pair_mem_prod.mp h).2).2
  subset := hf

variable {S}

theorem IsReading.data_in (h : S.IsReading N g α fam hit B) (hMN : M.carrier ⊆ N)
    (hfam : fam ∈ N) (hhit : hit ∈ N) : (S.data fam hit).In N := by
  refine S.data_in hMN hfam hhit fun x δ hx ↦ ?_
  obtain ⟨_, -, _, -, _, -, _, -, _, -, _, -, -, -, -, h1, -⟩ := h
  obtain ⟨h2, h3⟩ := pair_mem_model hfam hx
  exact ((h1 x h2 δ h3).mp hx).2.1

theorem IsReading.base (h : S.IsReading N g α fam hit B) (hB : B ∈ N) :
    B ⊆ powersetIn N ZFSet.omega ∧ (∀ k ∈ ZFSet.omega.{u}, ZFSet.omega \ k ∈ B) ∧
      Consistent (nset '' {A | A ∈ B}) ∅ := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨a, -, _, -, _, -, _, -, _, -, _, -, -, -, -, -, -, h1⟩ := h
  refine ⟨fun A hA ↦ (mem_powersetIn hω).mpr ⟨trans hB hA, ((h1 A (trans hB hA)).mp hA).1⟩,
    fun k hk ↦ (h1 _ (sdiff_mem hω (trans hω hk))).mpr ⟨fun x hx ↦ (ZFSet.mem_sdiff.mp hx).1,
      .inl ⟨k, hk, fun n hn ↦ by rw [ZFSet.mem_sdiff, and_iff_right hn]⟩⟩, ?_⟩
  intro b hb
  exact S.free (fun ξ ↦ ∃ p ∈ g, ZFSet.pair p ξ ∈ a) b
    (hb.trans (image_mono fun A hA ↦ (h1 A (trans hB hA)).mp hA))

variable (S) in
/-- What is read from the filter forms sets in the model. -/
theorem exists_reading (hMN : M.carrier ⊆ N) (hg : g ∈ N) (hα : α ∈ aleph2In M.carrier) :
    ∃ fam ∈ N, ∃ hit ∈ N, ∃ B ∈ N, S.IsReading N g α fam hit B := by
  obtain ⟨a, r, b₁, b₂, h⟩ := S.dat_total α hα
  have hO := hMN (aleph1In_mem (M := M.carrier))
  obtain ⟨-, h1⟩ := pair_mem_model (hMN S.dat_mem) h
  obtain ⟨ha, h2⟩ := pair_mem_model (singleton_mem h1) (ZFSet.mem_singleton.mpr rfl)
  obtain ⟨hr, h3⟩ := pair_mem_model (singleton_mem h2) (ZFSet.mem_singleton.mpr rfl)
  obtain ⟨hb₁, hb₂⟩ := pair_mem_model (singleton_mem h3) (ZFSet.mem_singleton.mpr rfl)
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hfω := fins_mem hω
  have hfO := fins_mem hO
  have hpt : patterns (aleph1In M.carrier) ∈ N := hMN (patterns_mem_model aleph1In_mem)
  have hps := fins_mem hpt
  have hst : stemSet ∈ N := prod_mem hω hfω
  have hJ := prod_mem hfω (hMN (items_mem_model (aleph1In_mem (M := M.carrier))))
  have hPJ := powersetIn_mem hJ
  have hPω := powersetIn_mem hω
  have hind := hMN S.ind_mem
  have hgr := hMN S.gr_mem
  have hsh := hMN S.sh_mem
  have hi₁ := hMN S.ind₁_mem
  have hi₂ := hMN S.ind₂_mem
  refine ⟨ZFSet.pairSep (fun x δ ↦ (∃ ξ ∈ δ, ReadBy (ZFSet.prod (fins ZFSet.omega)
      (items (aleph1In M.carrier))) g r x δ ξ) ∧ CanGrow (fins ZFSet.omega) stemSet
        (fins (patterns (aleph1In M.carrier))) (fins (aleph1In M.carrier)) S.ind S.gr x δ)
          (powersetIn N (ZFSet.prod (fins ZFSet.omega) (items (aleph1In M.carrier))))
            (aleph1In M.carrier), pairSep_mem ?_ hPJ hO,
    ZFSet.pairSep (fun y δ ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair y δ) n ∈ S.sh ∧
      ((∃ p ∈ g, ZFSet.pair (ZFSet.pair p δ) n ∈ b₁) ↔ ∃ p ∈ g, ZFSet.pair p δ ∈ b₂))
        (patterns (aleph1In M.carrier)) (aleph1In M.carrier), pairSep_mem ?_ hpt hO,
    ZFSet.sep (InBase (aleph1In M.carrier) ZFSet.omega S.ind₁ S.ind₂
      (fun ξ ↦ ∃ p ∈ g, ZFSet.pair p ξ ∈ a)) (powersetIn N ZFSet.omega),
        sep_mem_of_definable ?_ hPω, a, ha, r, hr, b₁, hb₁, b₂, hb₂, _, h2, _, h3, rfl, rfl, h,
          fun x hx δ _ ↦ ?_, fun y _ δ _ ↦ ?_, fun A hA ↦ ?_⟩
  · unfold ReadBy CanGrow
    tvdef
  · tvdef
  · unfold InBase
    tvdef
  · rw [Filling.pair_mem_pairSep, mem_powersetIn hJ]
    tauto
  · rw [Filling.pair_mem_pairSep]
    exact and_left_comm
  · rw [ZFSet.mem_sep, mem_powersetIn hω]
    exact ⟨And.right, fun h ↦ ⟨⟨hA, h.1⟩, h⟩⟩

variable (S) in
/-- Under the continuum hypothesis there is an iterand with the property. -/
theorem exists_isTreating (hMN : M.carrier ⊆ N) (hO : aleph1In N = aleph1In M.carrier)
    (hCH : CHIn N) (hg : g ∈ N) (hα : α ∈ aleph2In M.carrier) : ∃ R ∈ N,
      R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧ S.IsTreating N g α R := by
  obtain ⟨fam, hfam, hit, hhit, B, hB, h⟩ := S.exists_reading hMN hg hα
  have hd := h.data_in hMN hfam hhit
  obtain ⟨hBs, hcof, hcon⟩ := h.base hB
  obtain ⟨Q, hQ, at', hat, rq, hrq, ht, hht, hT⟩ := hd.exists_tables
  obtain ⟨D, hD, hDs, hBD, hDt⟩ := exists_ultrafilterIn_treats hd.places hd.ordinal hB hBs hcof
    (conIn_of_consistent (N := N) (fun S hS ↦ (ZFSet.notMem_empty S hS).elim)
      (by simpa using hcon)) hQ hat hrq hht
  have hωD : ZFSet.omega ∈ D := by
    have h1 := hBD (hcof ∅ ZFSet.omega_zero)
    exact hD.upward _ h1 _ omega_mem (fun _ h ↦ h) fun x hx ↦ (ZFSet.mem_sdiff.mp hx).1
  obtain ⟨R, hR, hRs, e, he, hord⟩ := exists_isOrder hCH hD.mem hDs hωD
  rw [hO] at hRs hord
  exact ⟨R, hR, hRs, fam, hfam, hit, hhit, B, hB, h, _, requirements_mem, fun X hX ↦
    (mem_powersetIn (fins_mem omega_mem)).trans (and_iff_right hX), Q, hQ, at', hat, rq, hrq, ht,
      hht, (isTab_iff hd hQ hat hrq hht).mpr hT, D, hD.mem, (isUltra_iff hD.mem).mpr ⟨hD, hDs⟩,
        fun A hA ↦ hBD hA, fun δ hδ hs ↦ hDt δ hδ
          ((isSafeStep_iff hB hBs hcof hT.hits_mem).mp hs), e, he, hord⟩

/-- **The iterand is given by an ultrafilter which treats the proposals at all good places.** -/
theorem IsTreating.exists_ultrafilter (h : S.IsTreating N g α R) (hMN : M.carrier ⊆ N) :
    ∃ fam ∈ N, ∃ hit ∈ N, ∃ B ∈ N, S.IsReading N g α fam hit B ∧ ∃ D,
      IsUltrafilterIn N D ∧ D ⊆ powersetIn N ZFSet.omega ∧ B ⊆ D ∧
      (∀ δ ∈ aleph1In M.carrier, (S.data fam hit).GoodAtPlace B δ →
        (S.data fam hit).TreatedBy D δ) ∧
      ∃ e ∈ N, IsOrder N (aleph1In M.carrier) ZFSet.omega (fins ZFSet.omega) D e R := by
  obtain ⟨fam, hfam, hit, hhit, B, hB, h, SS, hSS, hSm, Q, hQ, at', hat, rq, hrq, ht, hht, hT, D,
    hDN, hD, hBD, hDt, he⟩ := h
  have hd := h.data_in hMN hfam hhit
  obtain ⟨hBs, hcof, -⟩ := h.base hB
  obtain rfl : SS = powersetIn N (fins ZFSet.omega) := ZFSet.ext fun X ↦ by
    rw [mem_powersetIn (fins_mem omega_mem)]
    exact ⟨fun h ↦ ⟨trans hSS h, (hSm X (trans hSS h)).mp h⟩, fun h ↦ (hSm X h.1).mpr h.2⟩
  have hT' := (isTab_iff hd hQ hat hrq hht).mp hT
  obtain ⟨hD, hDs⟩ := (isUltra_iff hDN).mp hD
  exact ⟨fam, hfam, hit, hhit, B, hB, h, D, hD, hDs, fun A hA ↦ hBD A hA, fun δ hδ hgood ↦
    hT'.treatedBy hd hD (fun k hk ↦ hBD _ (hcof k hk)) hδ (hDt δ hδ
      ((isSafeStep_iff hB hBs hcof hT'.hits_mem).mpr (hT'.isSafe hd hBs hδ hgood))), he⟩

end StageSetup

end TopologyByExample.GoodnessModels
