/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StoneCechHomeoFixed
public import TopologyByExample.Theorems.PairDensity
public import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Spaces.StoneCechNaturals

/-!
# Homeomorphisms and dense sets of Stone–Čech compactifications

The principal ultrafilters are exactly the isolated points. Their permutations
extend uniquely to homeomorphisms, and counting these permutations rules out
a finite set of orbit representatives for the compactification of the naturals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Topology TopologicalSpace Set Cardinal

namespace TopologyByExample.StoneCechNaturals

private theorem isolated {α : Type*} (x : α) : IsOpen ({pure x} : Set (Ultrafilter α)) := by
  have hv : ({pure x} : Set (Ultrafilter α)) = {u | {x} ∈ u} := by
    ext u
    constructor
    · rintro rfl
      exact Ultrafilter.mem_pure.mpr rfl
    intro hu
    obtain ⟨a, ha, rfl⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton x) hu
    exact congrArg pure (mem_singleton_iff.mp ha)
  rw [hv]
  exact ultrafilter_isOpen_basic _

local notation "B" => Ultrafilter ℕ

private theorem preserves (h : B ≃ₜ B) (n : ℕ) : h (pure n) ∈ range (pure : ℕ → B) := by
  have ho := h.isOpenMap _ (isolated n)
  rw [image_singleton] at ho
  exact (show Dense (range (pure : ℕ → B)) from denseRange_pure).mem_of_isOpen_singleton ho

/-- Extend permutations of the discrete dense set. -/
def extend (e : Equiv.Perm ℕ) : B ≃ₜ B where
  toFun := Ultrafilter.map e
  invFun := Ultrafilter.map e.symm
  left_inv := fun u ↦ by rw [Ultrafilter.map_map, e.symm_comp_self, Ultrafilter.map_id]
  right_inv := fun u ↦ by rw [Ultrafilter.map_map, e.self_comp_symm, Ultrafilter.map_id]
  continuous_toFun := NovakInvolution.continuous_map e
  continuous_invFun := NovakInvolution.continuous_map e.symm

private theorem apply_pure (e : Equiv.Perm ℕ) (n : ℕ) :
    extend e (pure n) = pure (e n) := Ultrafilter.map_pure _ _

/-- Restriction to principal ultrafilters uniquely determines a permutation. -/
theorem bijective_extend : Function.Bijective extend := by
  constructor
  · intro e d h
    ext n
    apply Ultrafilter.pure_injective
    rw [← apply_pure, ← apply_pure, h]
  intro h
  choose f hf using preserves h
  choose g hg using preserves h.symm
  have hl : Function.LeftInverse g f := fun n ↦ Ultrafilter.pure_injective (by
    rw [hg, hf, h.symm_apply_apply])
  have hr : Function.RightInverse g f := fun n ↦ Ultrafilter.pure_injective (by
    rw [hf, hg, h.apply_symm_apply])
  let e : Equiv.Perm ℕ := ⟨f, g, hl, hr⟩
  refine ⟨e, Homeomorph.ext fun u ↦ ?_⟩
  exact congrFun (denseRange_pure.equalizer (extend e).continuous h.continuous
    (funext fun n ↦ (apply_pure e n).trans (hf n))) u

/-- There are exactly continuum many homeomorphisms. -/
theorem homeo_card : #(B ≃ₜ B) = 𝔠 := by
  rw [← mk_congr (Equiv.ofBijective extend bijective_extend), mk_perm_eq_two_power, mk_nat,
    two_power_aleph0]

/-- The homeomorphism group is uncountable. -/
theorem uncountable_homeo : ¬CountableHomeomorphismGroup B := by
  intro h
  exact aleph0_lt_continuum.not_ge (homeo_card ▸ mk_le_aleph0_iff.mpr h.out)

/-- Translation on the integers extends to a homeomorphism of infinite order. -/
theorem not_torsion : ¬TorsionHomeomorphismGroup B := by
  let e := Equiv.intEquivNat
  let σ := e.symm.trans ((Equiv.addRight (1 : ℤ)).trans e)
  intro h
  obtain ⟨n, hn, he⟩ := h.out (extend σ)
  have step (m : ℕ) : (extend σ : B → B)^[m] (pure (e 0)) = pure (e m) := by
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Function.iterate_succ_apply', ih, apply_pure]
      simp [σ]
  have h0 := step n
  rw [he, id_eq] at h0
  have := e.injective (Ultrafilter.pure_injective h0)
  omega

/-- Finitely many orbits of size at most continuum cannot exhaust the compactification. -/
theorem infinite_orbits : ¬FinitelyManyOrbitsSpace B := by
  intro h
  obtain ⟨S, hs, he⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  let f : S × (B ≃ₜ B) → B := fun z ↦ z.2 z.1.val
  have hf : Function.Surjective f := by
    intro x
    obtain ⟨s, hS, u, hu⟩ := he x
    exact ⟨(⟨s, hS⟩, u), hu⟩
  have hb := mk_le_of_surjective hf
  rw [UltrafilterCardinalities.stoneCech, mk_prod, homeo_card, lift_uzero, lift_uzero] at hb
  have hc : #S ≤ 𝔠 := (mk_le_aleph0_iff.mpr hs.countable.to_subtype).trans aleph0_le_continuum
  exact (Cardinal.cantor 𝔠).not_ge
    ((hb.trans (mul_le_mul' hc le_rfl)).trans_eq (mul_eq_self aleph0_le_continuum))

/-- Adding one nonprincipal ultrafilter changes the orbit of the dense set. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace B := by
  let D := range (pure : ℕ → B)
  let x := branchUltrafilter (fun _ ↦ true)
  have hx : x ∉ D := by
    rintro ⟨n, hn⟩
    apply notMem_branchUltrafilter_of_finite (fun _ ↦ true) (finite_singleton n)
    rw [show branchUltrafilter _ = _ from hn.symm]
    exact Ultrafilter.mem_pure.mpr rfl
  have hd : Dense D := denseRange_pure
  have hc : D.Countable := countable_range _
  intro h
  obtain ⟨e, he⟩ := h.out D (insert x D) hc hd (hc.insert x) (hd.mono (subset_insert _ _))
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := show x ∈ e '' D by rw [he]; exact mem_insert _ _
  exact hx (hn ▸ preserves e n)

/-- A dense sequence in an interval extends to a continuous surjection. -/
theorem not_rothberger : ¬CoverGames.Wins .point .one .sequence B := by
  let J := Icc (0 : ℝ) 5
  have : Nonempty J := ⟨⟨0, by norm_num [J]⟩⟩
  obtain ⟨g, ⟨hc, he⟩, _⟩ := existsUnique_continuous_comp_pure_eq (denseSeq J)
  have hg : Function.Surjective g := by
    apply range_eq_univ.mp
    apply eq_univ_of_forall
    intro x
    have hd := denseRange_denseSeq J x
    rw [← he] at hd
    exact closure_minimal (range_comp_subset_range _ _) (isCompact_range hc).isClosed hd
  apply CoverGames.not_rothberger_of_interval (continuous_subtypeVal.comp hc)
  intro y hy
  obtain ⟨u, hu⟩ := hg ⟨y, hy⟩
  exact ⟨u, congrArg Subtype.val hu⟩


/-- Each dense set in an ultrafilter space contains all the principal ultrafilters. -/
theorem large_density : ¬Cardinals.density (Ultrafilter (Set ℝ)) ≤ 𝔠 := by
  intro h
  obtain ⟨D, hd, hn⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  let f : Set ℝ → D := fun x ↦ ⟨pure x, hd.mem_of_isOpen_singleton (isolated x)⟩
  have hi : Function.Injective f := fun _ _ he ↦
    Ultrafilter.pure_injective (congrArg Subtype.val he)
  have hle := (mk_le_of_injective hi).trans hn
  rw [mk_set, mk_real] at hle
  exact (Cardinal.cantor 𝔠).not_ge hle

/-- The space of ultrafilters on the power set of the reals is nontrivial. -/
theorem large_nontrivial : Nontrivial (Ultrafilter (Set ℝ)) :=
  Ultrafilter.pure_injective.nontrivial

end TopologyByExample.StoneCechNaturals
