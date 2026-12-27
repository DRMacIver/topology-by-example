/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Lattice
public import TopologyByExample.Forcing.Cardinals.Hessenberg
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Poset.Inclusion

/-!
# Forcing with finite approximations and promises

Let `S` be a set of approximations which contains `∅`, let `ℱ` be a set and let `E` be a relation.
A condition is a pair `(s, F)` of an approximation `s` and a finite set `F ⊆ ℱ` of promises. An
extension of `(s, F)` has a larger approximation and more promises, and each new element `z` of the
approximation satisfies `E z f` for all `f ∈ F`.

Mathias–Prikry forcing for a family `ℱ` of subsets of `ω` and Hechler forcing for a family `ℱ` of
functions are of this form.

* `finitePromisePoset_isSigmaCentred`: the poset is σ-centred if `S` is countable.
* `exists_promise_union`: a filter which meets the evident dense sets gives a union of
  approximations which satisfies each promise in `ℱ` outside of one approximation.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S ℱ : ZFSet.{u}}
  {E : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Conditions `(s, F)` with `s ∈ S` and `F` a finite subset of `ℱ`. A condition `(s, F)` extends
`(t, G)` if `t ⊆ s`, `G ⊆ F` and `E z f` for all `z ∈ s \ t` and `f ∈ G`. -/
def finitePromisePoset (hS : S ∈ M) (h0 : ∅ ∈ S) (hℱ : ℱ ∈ M) (hE : Definable2 M E) :
    ForcingPoset M :=
  .ofRelation (A := ZFSet.prod S (finSubsetsIn M ℱ)) (o := ZFSet.pair ∅ ∅)
    (R := fun p q ↦ ∀ s ∈ S, ∀ F ∈ finSubsetsIn M ℱ, ∀ t ∈ S, ∀ G ∈ finSubsetsIn M ℱ,
      p = ZFSet.pair s F → q = ZFSet.pair t G →
        t ⊆ s ∧ G ⊆ F ∧ ∀ z ∈ s, z ∉ t → ∀ f ∈ G, E z f)
    (prod_mem hS (finSubsetsIn_mem hℱ))
    (ZFSet.pair_mem_prod.mpr ⟨h0, (mem_finSubsetsIn hℱ).mpr
      ⟨empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩⟩)
    (by have := finSubsetsIn_mem hℱ; zfdef [hE])
    (by
      rintro p - s - F - t - G - rfl h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ h h' ↦ (h' h).elim⟩)
    (by
      rintro p q r - hq - hpq hqr s hs F hF t ht G hG rfl rfl
      obtain ⟨u, hu, H, hH, rfl⟩ := ZFSet.mem_prod.mp hq
      obtain ⟨h1, h2, h3⟩ := hpq s hs F hF u hu H hH rfl rfl
      obtain ⟨h4, h5, h6⟩ := hqr u hu H hH t ht G hG rfl rfl
      refine ⟨h4.trans h1, h5.trans h2, fun z hz hzt f hf ↦ ?_⟩
      by_cases hzu : z ∈ u
      · exact h6 z hzu hzt f hf
      · exact h3 z hz hzu f (h5 hf))
    (by
      rintro p - s - F - t - G - rfl h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨ZFSet.empty_subset _, ZFSet.empty_subset _, fun _ _ _ f hf ↦
        (ZFSet.notMem_empty f hf).elim⟩)

variable {hS : S ∈ M} {h0 : ∅ ∈ S} {hℱ : ℱ ∈ M} {hE : Definable2 M E}

theorem finitePromisePoset_le_iff {s F t G : ZFSet.{u}} :
    (finitePromisePoset hS h0 hℱ hE).Le (ZFSet.pair s F) (ZFSet.pair t G) ↔
      s ∈ S ∧ F ∈ finSubsetsIn M ℱ ∧ t ∈ S ∧ G ∈ finSubsetsIn M ℱ ∧
        t ⊆ s ∧ G ⊆ F ∧ ∀ z ∈ s, z ∉ t → ∀ f ∈ G, E z f := by
  refine ForcingPoset.mem_relation.trans ?_
  rw [ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hs, hF⟩, ⟨ht, hG⟩, h⟩
    exact ⟨hs, hF, ht, hG, h s hs F hF t ht G hG rfl rfl⟩
  · rintro ⟨hs, hF, ht, hG, h⟩
    refine ⟨⟨hs, hF⟩, ⟨ht, hG⟩, fun s' _ F' _ t' _ G' _ h1 h2 ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact h

/-- Conditions with the same approximation have a common extension with that approximation. -/
theorem finitePromisePoset_isSigmaCentred (hSc : IsCountableIn M S) :
    IsSigmaCentredIn M (finitePromisePoset hS h0 hℱ hE) := by
  have hFin := finSubsetsIn_mem hℱ
  refine isSigmaCentredIn_of_stems hS hSc
    (R := fun s p ↦ ∃ F ∈ finSubsetsIn M ℱ, p = ZFSet.pair s F) (by zfdef) (fun p hp ↦ ?_)
    fun s hs A hA hAs ↦ ?_
  · obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ⟨s, hs, F, hF, rfl⟩
  · obtain ⟨hAM, -, hAf⟩ := (mem_finSubsetsIn (prod_mem hS hFin)).mp hA
    let U := ZFSet.sep (fun f ↦ ∃ F ∈ finSubsetsIn M ℱ, ZFSet.pair s F ∈ A ∧ f ∈ F) ℱ
    have hsM := trans hS hs
    have hU : U ∈ M := sep_mem_of_definable (by zfdef) hℱ
    have hUf : U ∈ finSubsetsIn M ℱ := by
      refine (mem_finSubsetsIn hℱ).mpr ⟨hU, ZFSet.sep_subset, isFiniteIn_of_finite hU
        ((Set.Finite.biUnion hAf.finite (t := fun p ↦ {f | ∃ F, p = ZFSet.pair s F ∧ f ∈ F})
          fun p hp ↦ ?_).subset fun f hf ↦ ?_)⟩
      · obtain ⟨F, hF, rfl⟩ := hAs p hp
        refine ((mem_finSubsetsIn hℱ).mp hF).2.2.finite.subset ?_
        rintro f ⟨F', h, hf⟩
        exact (ZFSet.pair_inj.mp h).2 ▸ hf
      · obtain ⟨-, F, hF, hp, hf⟩ := ZFSet.mem_sep.mp hf
        exact Set.mem_biUnion hp ⟨F, rfl, hf⟩
    refine ⟨ZFSet.pair s U, ZFSet.pair_mem_prod.mpr ⟨hs, hUf⟩, fun p hp ↦ ?_⟩
    obtain ⟨F, hF, rfl⟩ := hAs p hp
    exact finitePromisePoset_le_iff.mpr ⟨hs, hUf, hs, hF, fun _ h ↦ h, fun f hf ↦ ZFSet.mem_sep.mpr
      ⟨((mem_finSubsetsIn hℱ).mp hF).2.1 hf, F, hF, hp, hf⟩, fun _ h h' ↦ (h' h).elim⟩

/-- Suppose that each condition `(s, F)` and each `i ∈ I` have an approximation `t ⊇ s` with `R i t`
whose new elements satisfy the promises in `F`. Then a filter which meets the dense sets indexed by
`ℱ × I` gives a set `G` such that any two elements of `G` are in one approximation contained in
`G`, there are approximations `s ⊆ G` with `R i s` for each `i ∈ I`, and for each `f ∈ ℱ` the
elements `z` of `G` outside of some approximation satisfy `E z f`. -/
theorem exists_promise_union {W I : ZFSet.{u}}
    (hf : HasFiltersFor M (finitePromisePoset hS h0 hℱ hE) W) (hW : W ∈ M) (hI : I ∈ M)
    (hi : HasInjectionIn M (ZFSet.prod ℱ I) W) (hℱ0 : ∃ f, f ∈ ℱ) (hI0 : ∃ i, i ∈ I)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (hext : ∀ s ∈ S, ∀ F ∈ finSubsetsIn M ℱ, ∀ i ∈ I, ∃ t ∈ S, s ⊆ t ∧
      (∀ z ∈ t, z ∉ s → ∀ f ∈ F, E z f) ∧ R i t) :
    ∃ G ∈ M, (∀ x ∈ G, ∀ y ∈ G, ∃ s ∈ S, x ∈ s ∧ y ∈ s ∧ s ⊆ G) ∧
      (∀ i ∈ I, ∃ s ∈ S, s ⊆ G ∧ R i s) ∧ ∀ f ∈ ℱ, ∃ s ∈ S, ∀ z ∈ G, z ∉ s → E z f := by
  have hFin := finSubsetsIn_mem hℱ
  obtain ⟨H, hH, hHP, -, -, hdir, hm⟩ := hf.exists_filter hW (prod_mem hℱ hI) hi
    (R := fun j p ↦ ∃ f ∈ ℱ, ∃ i ∈ I, ∃ s ∈ S, ∃ F ∈ finSubsetsIn M ℱ, j = ZFSet.pair f i ∧
      p = ZFSet.pair s F ∧ f ∈ F ∧ R i s) (by zfdef [hR]) fun j hj p hp ↦ by
    obtain ⟨f, hf, i, hi, rfl⟩ := ZFSet.mem_prod.mp hj
    obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨t, ht, hst, htF, hit⟩ := hext s hs F hF i hi
    obtain ⟨hFM, hFs, hFf⟩ := (mem_finSubsetsIn hℱ).mp hF
    have hfM := trans hℱ hf
    have hF' : insert f F ∈ finSubsetsIn M ℱ := (mem_finSubsetsIn hℱ).mpr ⟨insert_mem hfM hFM,
      fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hf) (hFs ·), isFiniteIn_insert hfM hFM hFf⟩
    exact ⟨ZFSet.pair t (insert f F), finitePromisePoset_le_iff.mpr ⟨ht, hF', hs, hF, hst,
      fun _ h ↦ ZFSet.mem_insert_of_mem _ h, htF⟩, f, hf, i, hi, t, ht, _, hF', rfl, rfl,
      ZFSet.mem_insert _ _, hit⟩
  let G := ZFSet.sep (fun z ↦ ∃ s ∈ S, ∃ F ∈ finSubsetsIn M ℱ, ZFSet.pair s F ∈ H ∧ z ∈ s)
    (ZFSet.sUnion S)
  have hG {z} : z ∈ G ↔ ∃ s ∈ S, ∃ F ∈ finSubsetsIn M ℱ, ZFSet.pair s F ∈ H ∧ z ∈ s :=
    ZFSet.mem_sep.trans (and_iff_right_of_imp fun ⟨s, hs, _, _, _, hz⟩ ↦
      ZFSet.mem_sUnion.mpr ⟨s, hs, hz⟩)
  refine ⟨G, sep_mem_of_definable (by zfdef) (sUnion_mem hS), fun x hx y hy ↦ ?_, fun i hi ↦ ?_,
    fun f hf ↦ ?_⟩
  · obtain ⟨s, hs, F, hF, hp, hx⟩ := hG.mp hx
    obtain ⟨t, ht, F', hF', hq, hy⟩ := hG.mp hy
    obtain ⟨r, hr, hrp, hrq⟩ := hdir _ hp _ hq
    obtain ⟨u, hu, B, hB, rfl⟩ := ZFSet.mem_prod.mp (hHP hr)
    exact ⟨u, hu, (finitePromisePoset_le_iff.mp hrp).2.2.2.2.1 hx,
      (finitePromisePoset_le_iff.mp hrq).2.2.2.2.1 hy, fun z hz ↦ hG.mpr ⟨u, hu, B, hB, hr, hz⟩⟩
  · obtain ⟨f, hf⟩ := hℱ0
    obtain ⟨p, hp, f', -, i', -, s, hs, F, hF, he, rfl, -, hR⟩ :=
      hm _ (ZFSet.pair_mem_prod.mpr ⟨hf, hi⟩)
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨s, hs, fun z hz ↦ hG.mpr ⟨s, hs, F, hF, hp, hz⟩, hR⟩
  · obtain ⟨i, hi⟩ := hI0
    obtain ⟨p, hp, f', -, i', -, s, hs, F, hF, he, rfl, hfF, -⟩ :=
      hm _ (ZFSet.pair_mem_prod.mpr ⟨hf, hi⟩)
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
    refine ⟨s, hs, fun z hz hzs ↦ ?_⟩
    obtain ⟨t, ht, F', hF', hq, hz⟩ := hG.mp hz
    obtain ⟨r, hr, hrp, hrq⟩ := hdir _ hp _ hq
    obtain ⟨u, hu, B, hB, rfl⟩ := ZFSet.mem_prod.mp (hHP hr)
    exact (finitePromisePoset_le_iff.mp hrp).2.2.2.2.2.2 z
      ((finitePromisePoset_le_iff.mp hrq).2.2.2.2.1 hz) hzs f hfF

/-- The poset has size at most `κ` if `κ` is an infinite cardinal, `S` is countable and `ℱ` has size
at most `κ`. -/
theorem hasInjectionIn_finitePromisePoset {κ : ZFSet.{u}} (hκ : κ ∈ M) (hκc : IsCardinalIn M κ)
    (hωκ : ZFSet.omega ⊆ κ) (hSc : IsCountableIn M S) (hi : HasInjectionIn M ℱ κ) :
    HasInjectionIn M (finitePromisePoset hS h0 hℱ hE).P κ :=
  hasInjectionIn_prod_of_bounds hκ hκc hωκ hS (finSubsetsIn_mem hℱ)
    (hasInjectionIn_trans hS omega_mem hκ hSc (hasInjectionIn_of_subset omega_mem hωκ))
    (hasInjectionIn_finSubsetsIn hℱ hκ hκc hωκ hi)

end TopologyByExample.Forcing
