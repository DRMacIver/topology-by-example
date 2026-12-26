/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Colour
public import TopologyByExample.Forcing.Examples.OCAModel
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Proper.CountableCover
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.Examples.OCAModel

/-!
# Names of countable sets and closed sets of finite sequences

Each countable subset `W` of a ground set `Z` in a ccc extension has a countable name `R`, a
relation between conditions and elements of `Z` (`exists_countable_name`). For a condition `p` the
shadow of `R` at `p` is the set of all elements which `R` relates to conditions compatible with
`p`. If the poset has countable traces then there are only countably many shadows.

The poset of finite homogeneous sets for an open colouring is ccc if its points avoid certain sets,
the bad slices of countable sets of finite sequences. We show that if a point belongs to the bad
slice of `W` then it belongs to the bad slice of the shadow of `R` at some condition in the filter
(`exists_bad_shadow`). So the points which avoid the bad slices of the sets of the ground model
also avoid those of the sets of the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.KeptPair

open TransitiveModel CoherentTree HechlerSouslin

section Name

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {R W Z : ZFSet.{u}}

/-- A countable set of the extension has a countable name. -/
theorem exists_countable_name (hP : HasCCC M.carrier P) (hG : IsGeneric P G) (hZ : Z ∈ M.carrier)
    (hW : W ∈ (M.extend P hG).carrier) (hWZ : W ⊆ Z)
    (hWc : IsCountableIn (M.extend P hG).carrier W) :
    ∃ R ∈ M.carrier, R ⊆ ZFSet.prod P.P Z ∧ IsCountableIn M.carrier R ∧
      ∀ u, u ∈ W ↔ ∃ a ∈ G, ZFSet.pair a u ∈ R := by
  obtain ⟨C, hC, hCc, hWC⟩ :=
    proper_countable_cover M P (isProperIn_of_hasCCC P hP) hG hZ hW hWZ hWc
  obtain ⟨E, hE, hm, hEW⟩ := exists_decisions M P hG hW hZ
  have hPP := P.P_mem
  have hle := P.le_mem
  let D := C ∩ Z
  have hD : D ∈ M.carrier := inter_mem hC hZ
  have hDc : IsCountableIn M.carrier D := isCountableIn_of_subset hD hC
    (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hCc
  have hA := antichainsIn_mem P
  -- a maximal antichain of conditions for each element
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := M.carrier) (P := fun u A ↦
      (∀ a ∈ A, ZFSet.pair a u ∈ E) ∧ ∀ p ∈ P.P, ZFSet.pair p u ∈ E → ∃ a ∈ A, ∃ r ∈ P.P,
        ZFSet.pair r p ∈ P.le ∧ ZFSet.pair r a ∈ P.le) hD hA (by zfdef) fun u hu ↦ by
    have huM := trans hD hu
    have hS : ZFSet.sep (fun p ↦ ZFSet.pair p u ∈ E) P.P ∈ M.carrier :=
      sep_mem_of_definable (by zfdef) hPP
    obtain ⟨A, hA, hAS, hAm⟩ := exists_max_antichain_in_subset P hS ZFSet.sep_subset
    exact ⟨A, hA, fun a ha ↦ (ZFSet.mem_sep.mp (hAS ha)).2, fun p hp h ↦
      hAm p (ZFSet.mem_sep.mpr ⟨hp, h⟩)⟩
  have hfi := isFunction_of_isFunc hff
  have hfa {u : ZFSet.{u}} (hu : u ∈ D) : ZFSet.pair u (apply f u) ∈ f :=
    pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hu)
  have hAu {u : ZFSet.{u}} (hu : u ∈ D) : apply f u ∈ antichainsIn M.carrier P :=
    (ZFSet.pair_mem_prod.mp (hff.1 (hfa hu))).2
  let R := ZFSet.sep (fun z ↦ ∃ a ∈ P.P, ∃ u ∈ D, z = ZFSet.pair a u ∧
    ∃ A ∈ antichainsIn M.carrier P, ZFSet.pair u A ∈ f ∧ a ∈ A) (ZFSet.prod P.P Z)
  have hR : R ∈ M.carrier := sep_mem_of_definable (by zfdef) (prod_mem hPP hZ)
  have hRi {a u : ZFSet.{u}} (hu : u ∈ D) (ha : a ∈ apply f u) : ZFSet.pair a u ∈ R := by
    have haP := ((mem_antichainsIn P).mp (hAu hu)).2.1 ha
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haP, (ZFSet.mem_inter.mp hu).2⟩, a, haP, u,
      hu, rfl, _, hAu hu, hfa hu, ha⟩
  have hRo {a u : ZFSet.{u}} (h : ZFSet.pair a u ∈ R) : u ∈ D ∧ a ∈ apply f u := by
    obtain ⟨-, a', -, u', hu', he, A, -, h1, h2⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hu', (apply_eq_of_mem hfi h1).symm ▸ h2⟩
  have hrf : ran f ∈ M.carrier := ran_mem hf
  have hU : ZFSet.sUnion (ran f) ∈ M.carrier := sUnion_mem hrf
  have hUc : IsCountableIn M.carrier (ZFSet.sUnion (ran f)) := by
    refine isCountableIn_sUnion_of_isCountableIn hrf (SouslinPair.countable_of_relation hrf hD hDc
      (R := fun A u ↦ ZFSet.pair u A ∈ f) (by zfdef) (fun A hA ↦ ?_)
        fun A _ A' _ u _ h h' ↦ hfi.2 _ _ _ h h') fun A hA ↦ ?_
    · obtain ⟨u, hu⟩ := mem_ran.mp hA
      exact ⟨u, (ZFSet.pair_mem_prod.mp (hff.1 hu)).1, hu⟩
    · obtain ⟨u, hu⟩ := mem_ran.mp hA
      obtain ⟨hAM, hAa⟩ := (mem_antichainsIn P).mp (ZFSet.pair_mem_prod.mp (hff.1 hu)).2
      exact hP A hAM hAa
  refine ⟨R, hR, ZFSet.sep_subset, isCountableIn_of_subset hR (prod_mem hU hD) (fun z hz ↦ ?_)
    (isCountableIn_prod hU hD hUc hDc), fun u ↦ ⟨fun hu ↦ ?_, fun ⟨a, ha, h⟩ ↦ ?_⟩⟩
  · obtain ⟨a, -, u, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
    obtain ⟨hu, ha⟩ := hRo hz
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨u, hfa hu⟩, ha⟩, hu⟩
  · have huD : u ∈ D := ZFSet.mem_inter.mpr ⟨hWC hu, hWZ hu⟩
    obtain ⟨p, hp, hpu⟩ := (hEW u (hWZ hu)).mp hu
    have hAM := ((mem_antichainsIn P).mp (hAu huD)).1
    generalize hAe : apply f u = A at *
    obtain ⟨q, hq, ⟨a, ha, hqa⟩, -⟩ := hG.meets_definable_denseBelow hp
      (Q := fun q ↦ ∃ a ∈ A, ZFSet.pair q a ∈ P.le) (by zfdef) fun q hq hqp ↦ by
        obtain ⟨a, ha, r, hr, h1, h2⟩ := (hfs u huD).2 q hq (hm _ _ _ hqp hpu)
        exact ⟨r, hr, h1, a, hAe ▸ ha, h2⟩
    have haP : a ∈ P.P := (ZFSet.pair_mem_prod.mp (P.le_subset hqa)).2
    exact ⟨a, hG.upward hq haP hqa, hRi huD (hAe.symm ▸ ha)⟩
  · obtain ⟨hu, ha'⟩ := hRo h
    exact (hEW u (ZFSet.mem_inter.mp hu).2).mpr ⟨a, ha, (hfs u hu).1 a ha'⟩

end Name

/-! ### Shadows -/

/-- The elements which `R` relates to conditions compatible with `p`. -/
@[expose] noncomputable def shadow {K : Set ZFSet.{u}} [TransitiveModel K] (Q : ForcingPoset K)
    (Z R p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun u ↦ ∃ a ∈ Q.P, ZFSet.pair a u ∈ R ∧ ∃ r ∈ Q.P, ZFSet.pair r a ∈ Q.le ∧
    ZFSet.pair r p ∈ Q.le) Z

section Shadow

variable {K : Set ZFSet.{u}} [TransitiveModel K] {Q : ForcingPoset K} {R Z p : ZFSet.{u}}

/-- The shadows of a countable relation are countable sets of the model. -/
theorem shadow_mem (hZ : Z ∈ K) (hR : R ∈ K) (hRc : IsCountableIn K R) (hp : p ∈ Q.P) :
    shadow Q Z R p ∈ cntSubsetsIn K Z := by
  have hPP := Q.P_mem
  have hle := Q.le_mem
  have hpK := trans hPP hp
  have hS : shadow Q Z R p ∈ K := by
    unfold shadow
    exact sep_mem_of_definable (by zfdef) hZ
  refine (mem_cntSubsetsIn hZ).mpr ⟨hS, ZFSet.sep_subset,
    SouslinPair.countable_of_relation hS hR hRc (R := fun u z ↦ ∃ a ∈ Q.P, z = ZFSet.pair a u)
      (by zfdef) (fun u hu ↦ ?_) ?_⟩
  · obtain ⟨-, a, ha, h, -⟩ := ZFSet.mem_sep.mp hu
    exact ⟨_, h, a, ha, rfl⟩
  · rintro u - u' - z - ⟨a, -, rfl⟩ ⟨a', -, he⟩
    exact (ZFSet.pair_inj.mp he).2

/-- If the poset has countable traces then all shadows occur before some countable ordinal in an
enumeration of the countable sets. -/
theorem exists_shadow_bound (hQ : HasCountableTraces K Q) (hZ : Z ∈ K) (hR : R ∈ K)
    (hRc : IsCountableIn K R) {e : ZFSet.{u}} (he : e ∈ K)
    (hef : ZFSet.IsFunc (aleph1In K) (cntSubsetsIn K Z) e)
    (hes : ∀ W ∈ cntSubsetsIn K Z, ∃ δ ∈ aleph1In K, apply e δ = W) :
    ∃ β ∈ aleph1In K, ∀ p ∈ Q.P, ∃ δ ∈ β, apply e δ = shadow Q Z R p := by
  have hPP := Q.P_mem
  have hle := Q.le_mem
  have hC : cntSubsetsIn K Z ∈ K := cntSubsetsIn_mem hZ
  let A := ZFSet.sep (fun a ↦ ∃ u ∈ Z, ZFSet.pair a u ∈ R) Q.P
  have hA : A ∈ K := sep_mem_of_definable (by zfdef) hPP
  have hAc : IsCountableIn K A := by
    refine SouslinPair.countable_of_relation hA hR hRc (R := fun a z ↦ ∃ u ∈ Z, z = ZFSet.pair a u)
      (by zfdef) (fun a ha ↦ ?_) ?_
    · obtain ⟨-, u, hu, h⟩ := ZFSet.mem_sep.mp ha
      exact ⟨_, h, u, hu, rfl⟩
    · rintro a - a' - z - ⟨u, -, rfl⟩ ⟨u', -, he⟩
      exact (ZFSet.pair_inj.mp he).1
  obtain ⟨L, hL, hLP, hLc, hLt⟩ := hQ A hA ZFSet.sep_subset hAc
  have hei := isFunction_of_isFunc hef
  obtain ⟨β, hβ, h⟩ := exists_countable_bound hL hLc (R := fun p δ ↦ ∃ W ∈ cntSubsetsIn K Z,
      ZFSet.pair δ W ∈ e ∧ ∀ u ∈ Z, u ∈ W ↔ ∃ a ∈ Q.P, ZFSet.pair a u ∈ R ∧ ∃ r ∈ Q.P,
        ZFSet.pair r a ∈ Q.le ∧ ZFSet.pair r p ∈ Q.le) (by zfdef) fun p hp ↦ by
    obtain ⟨δ, hδ, h⟩ := hes _ (shadow_mem hZ hR hRc (hLP hp))
    have hm := pair_apply_mem hei ((dom_eq_of_isFunc hef).symm ▸ hδ)
    refine ⟨δ, hδ, _, (ZFSet.pair_mem_prod.mp (hef.1 hm)).2, hm, fun u hu ↦ ?_⟩
    rw [h]
    exact ZFSet.mem_sep.trans (and_iff_right hu)
  refine ⟨β, hβ, fun p hp ↦ ?_⟩
  obtain ⟨q, hq, hpq⟩ := hLt p hp
  obtain ⟨δ, hδ, W, hW, hδW, hWu⟩ := h q hq
  refine ⟨δ, hδ, (apply_eq_of_mem hei hδW).trans (ZFSet.ext fun u ↦ ?_)⟩
  refine ⟨fun hu ↦ ?_, fun hu ↦ ?_⟩
  · have huZ := ((mem_cntSubsetsIn hZ).mp hW).2.1 hu
    obtain ⟨a, ha, hau, hc⟩ := (hWu u huZ).mp hu
    exact ZFSet.mem_sep.mpr ⟨huZ, a, ha, hau,
      (hpq a (ZFSet.mem_sep.mpr ⟨ha, u, huZ, hau⟩)).mpr hc⟩
  · obtain ⟨huZ, a, ha, hau, hc⟩ := ZFSet.mem_sep.mp hu
    exact (hWu u huZ).mpr ⟨a, ha, hau, (hpq a (ZFSet.mem_sep.mpr ⟨ha, u, huZ, hau⟩)).mp hc⟩

/-- A point in the bad slice of a set with name `R` belongs to the bad slice of the shadow of `R`
at a condition in the filter. -/
private theorem exists_bad_shadow {G : Set ZFSet.{u}} (hG : IsGeneric Q G)
    {X B W n k z V x : ZFSet.{u}} (hX : X ∈ K) (hB : B ∈ K) (hx : x ∈ K) (hR : R ∈ K)
    (hW : ∀ u, u ∈ W ↔ u ∈ finSeqs X ∧ ∃ a ∈ G, ZFSet.pair a u ∈ R)
    (hn : n ∈ ZFSet.omega.{u}) (hk : k ∈ n) (hVK : V ∈ K) (hzK : z ∈ K)
    (hV : ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V) (hz : ZFSet.IsFunc k X z)
    (h : oca_badSlicePred X B W n k z V x) :
    ∃ p ∈ G, oca_badSlicePred X B (shadow Q (finSeqs X) R p) n k z V x := by
  have hPP := Q.P_mem
  have hle := Q.le_mem
  have hw : (ZFSet.omega : ZFSet.{u}) ∈ K := omega_mem
  have hF : finSeqs ZFSet.omega.{u} ∈ K := finSeqs_mem_of_mem hw
  have hFX : finSeqs X ∈ K := finSeqs_mem_of_mem hX
  have hnK := trans hw hn
  have hkK := trans hnK hk
  let Hit (u : ZFSet.{u}) : Prop := oca_inW'Raw X B n k z V u ∧ ∃ y ∈ ran u, ZFSet.pair k y ∈ u ∧
    ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair s t ∈ B ∧ s ⊆ y ∧
      t ⊆ x
  have hHit : Definable1 K Hit := by
    have h1 := (oca_inW'Raw_pureDelta0.{u} 0 1 2 3 4 5 6 7).and
      (PureDelta0.bex_ran 0 ((PureDelta0.pair_mem 3 0 1).and (PureDelta0.bex 7 (PureDelta0.bex 8
        ((PureDelta0.pair_mem 1 0 10).and ((PureDelta0.subset 1 2).and
          (PureDelta0.subset 0 11)))))))
    exact (h1.toDefinable1 (M := K) [n, k, z, V, X, finSeqs ZFSet.omega, B, x]
      (by simp [hnK, hkK, hzK, hVK, hX, hF, hB, hx])).of_iff fun _ _ ↦ Iff.rfl
  let U := ZFSet.sep Hit (finSeqs X)
  have hU : U ∈ K := sep_mem_of_definable hHit hFX
  have hHi {W' u : ZFSet.{u}} (hu : u ∈ W') : Hit u ↔ oca_inW' X B W' n k z V u ∧
      OCAOpenPair B (apply u k) x := by
    refine and_congr_left' (oca_inW'Raw_iff hu hn hk hV hz) |>.trans (and_congr_right fun hin ↦ ?_)
    have huF := hin.2.1
    refine ⟨fun ⟨y, _, hky, hy⟩ ↦ apply_eq_of_mem (isFunction_of_isFunc huF) hky ▸ hy, fun h ↦ ?_⟩
    have hkp := pair_apply_mem (isFunction_of_isFunc huF) ((dom_eq_of_isFunc huF).symm ▸ hk)
    exact ⟨_, mem_ran.mpr ⟨k, hkp⟩, hkp, h⟩
  -- a condition which decides whether the name meets the set `U`
  obtain ⟨p, hp, hdec, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun p ↦ (∃ a ∈ Q.P, ∃ u ∈ U, ZFSet.pair a u ∈ R ∧ ZFSet.pair p a ∈ Q.le) ∨
      ∀ a ∈ Q.P, ∀ u ∈ U, ZFSet.pair a u ∈ R → ∀ r ∈ Q.P, ZFSet.pair r a ∈ Q.le →
        ZFSet.pair r p ∉ Q.le) (by zfdef) fun q hq _ ↦ by
      by_cases h : ∃ a ∈ Q.P, ∃ u ∈ U, ZFSet.pair a u ∈ R ∧ ∃ r ∈ Q.P, ZFSet.pair r a ∈ Q.le ∧
        ZFSet.pair r q ∈ Q.le
      · obtain ⟨a, ha, u, hu, hau, r, hr, h1, h2⟩ := h
        exact ⟨r, hr, h2, .inl ⟨a, ha, u, hu, hau, h1⟩⟩
      · push Not at h
        exact ⟨q, hq, Q.le_refl q hq, .inr h⟩
  have hdec := hdec.resolve_left fun ⟨a, ha, u, hu, hau, hpa⟩ ↦ by
    obtain ⟨huF, hu⟩ := ZFSet.mem_sep.mp hu
    have huW : u ∈ W := (hW u).mpr ⟨huF, a, hG.upward hp ha hpa, hau⟩
    exact h.2 ⟨u, huW, (hHi huW).mp hu⟩
  refine ⟨p, hp, fun s hs hsx ↦ ?_, fun ⟨u, hu, hin⟩ ↦ ?_⟩
  · obtain ⟨u, hu, hin, hsu⟩ := h.1 s hs hsx
    obtain ⟨huF, a, ha, hau⟩ := (hW u).mp hu
    obtain ⟨r, hr, hra, hrp⟩ := hG.directed ha hp
    have : u ∈ shadow Q (finSeqs X) R p :=
      ZFSet.mem_sep.mpr ⟨huF, a, hG.subset ha, hau, r, hG.subset hr, hra, hrp⟩
    exact ⟨u, this, ⟨this, hin.2⟩, hsu⟩
  · obtain ⟨huF, a, ha, hau, r, hr, hra, hrp⟩ := ZFSet.mem_sep.mp hu
    exact hdec a ha u (ZFSet.mem_sep.mpr ⟨huF, (hHi hu).mpr hin⟩) hau r hr hra hrp

end Shadow

end TopologyByExample.Forcing.KeptPair
