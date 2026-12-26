/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.CohenEscape.Statement
public import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.CohenEscape.Density
import TopologyByExample.Forcing.CohenEscape.Gaps
import TopologyByExample.Forcing.CohenEscape.Support
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.Proper.CountableWitnesses

/-!
# Evading `ℵ₁` rules at the same time

For every family of `ℵ₁` rules there are `ℵ₁` functions on the natural numbers such that, whatever
countable set of ordinals the rules are applied to, one of the functions escapes all the rules that
are total on this set. This holds after adding `ℵ₂` Cohen reals: the functions are read off
coordinates outside the support of a name for the family of rules, and a countable set of ordinals
depends on countably many coordinates.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenEvade

open TransitiveModel CohenEscape CohenSymmetry

/-- For every family of rules there is a sequence of functions of length `ω₁` such that for every
bounded set of countable ordinals one of the functions escapes every rule which is total on it. -/
def EvadeIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ R ∈ M, ∃ g ∈ funsIn M (aleph1In M) (omegaFunsIn M),
    ∀ X ∈ M, ∀ δ ∈ aleph1In M, X ⊆ δ →
      ∃ a ∈ aleph1In M, ∀ t ∈ aleph1In M,
        (∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, Offers R X t n k) →
        ∀ N ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, n ∉ N ∧
          ∃ k ∈ ZFSet.omega, Offers R X t n k ∧ k ∈ apply (apply g a) n

variable {M : Set ZFSet.{u}} [TransitiveModel M] {G : Set ZFSet.{u}} {X H δ j : ZFSet.{u}}

/-- A bounded set has a reading in which only the indices below the bound have witnesses. -/
private theorem bounded_reading (hX : Reading M G (aleph1In M) X H) (hδ : δ ∈ aleph1In M)
    (hs : X ⊆ δ) :
    ∃ F, Reading M G (aleph1In M) X F ∧ ∀ i ∈ aleph1In M, i ∉ δ → ∀ p, p ∉ apply F i := by
  have h₁ : aleph1In M ∈ M := aleph1In_mem
  have hsub : δ ⊆ aleph1In M := isOrdinal_aleph1In.isTransitive _ hδ
  have hf := hX.func
  let F := restrict H δ ∪ ZFSet.prod (aleph1In M \ δ) {∅}
  have hF : F ∈ M := union_mem (restrict_mem hX.mem (trans h₁ hδ))
    (prod_mem (sdiff_mem h₁ (trans h₁ hδ)) (singleton_mem (empty_mem M)))
  have hin (i p : ZFSet.{u}) : ZFSet.pair i p ∈ F ↔
      (ZFSet.pair i p ∈ H ∧ i ∈ δ) ∨ (i ∈ aleph1In M ∧ i ∉ δ) ∧ p = ∅ := by
    simp only [F, ZFSet.mem_union, pair_mem_restrict, ZFSet.pair_mem_prod, ZFSet.mem_sdiff,
      ZFSet.mem_singleton]
  have hempty : (∅ : ZFSet.{u}) ∈ antichainsIn M (Add M) :=
    (mem_antichainsIn _).mpr ⟨empty_mem M, fun p hp ↦ (ZFSet.notMem_empty p hp).elim,
      fun p hp ↦ (ZFSet.notMem_empty p hp).elim⟩
  have hfun : ZFSet.IsFunc (aleph1In M) (antichainsIn M (Add M)) F := by
    refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
    · rcases ZFSet.mem_union.mp hz with h | h
      · exact hf.1 (mem_restrict.mp h).1
      · obtain ⟨i, hi, p, hp, rfl⟩ := ZFSet.mem_prod.mp h
        rw [ZFSet.mem_singleton] at hp
        subst hp
        exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sdiff.mp hi).1, hempty⟩
    · by_cases h : i ∈ δ
      · refine ⟨apply H i, (hin _ _).mpr (.inl ⟨graph hf hi, h⟩), fun p hp ↦ ?_⟩
        rcases (hin _ _).mp hp with hp | hp
        · exact (apply_eq_of_mem (isFunction_of_isFunc hf) hp.1).symm
        · exact (hp.1.2 h).elim
      · refine ⟨∅, (hin _ _).mpr (.inr ⟨⟨hi, h⟩, rfl⟩), fun p hp ↦ ?_⟩
        rcases (hin _ _).mp hp with hp | hp
        · exact (h hp.2).elim
        · exact hp.2
  have hlow : ∀ i ∈ δ, apply F i = apply H i := fun i hi ↦
    apply_eq_of_mem (isFunction_of_isFunc hfun) ((hin _ _).mpr (.inl ⟨graph hf (hsub hi), hi⟩))
  have hhigh : ∀ i ∈ aleph1In M, i ∉ δ → apply F i = ∅ := fun i hi h ↦
    apply_eq_of_mem (isFunction_of_isFunc hfun) ((hin _ _).mpr (.inr ⟨⟨hi, h⟩, rfl⟩))
  refine ⟨F, ⟨h₁, (mem_funsIn h₁ (antichainsIn_mem (Add M))).mpr ⟨hF, hfun⟩, fun i hi ↦ ?_⟩,
    fun i hi h p hp ↦ ?_⟩
  · by_cases h : i ∈ δ
    · rw [hlow i h]
      exact hX.read i hi
    · rw [hhigh i hi h]
      exact ⟨fun hx ↦ (h (hs hx)).elim, fun ⟨p, hp, _⟩ ↦ (ZFSet.notMem_empty p hp).elim⟩
  · rw [hhigh i hi h] at hp
    exact ZFSet.notMem_empty p hp

/-- Some reserved coordinate does not occur in the witnesses for a bounded set. -/
private theorem exists_free (hj : j ∈ M) (hi : IsInjection (aleph1In M) (aleph2In M) j)
    (hX : Reading M G (aleph1In M) X H) (hδ : δ ∈ aleph1In M)
    (hs : ∀ i ∈ aleph1In M, i ∉ δ → ∀ p, p ∉ apply H i) :
    ∃ a ∈ aleph1In M, ∀ i ∈ aleph1In M, ∀ p ∈ apply H i, ∀ m v, ¬Bit p (apply j a) m v := by
  have h₁ : aleph1In M ∈ M := aleph1In_mem
  have hsub : δ ⊆ aleph1In M := isOrdinal_aleph1In.isTransitive _ hδ
  obtain ⟨b, hb, hbf, hbound⟩ := exists_support_bound hj hi hX.nice
  have hr : restrict b δ ∈ M := restrict_mem hb (trans h₁ hδ)
  have hrf := restrict_func hbf hsub
  obtain ⟨β, hβ, hlt⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hr) (fun y hy ↦ by
    obtain ⟨i, hi', rfl⟩ := (range_iff hrf).mp hy
    exact apply_mem_codomain hrf hi')
    (countable_ran_of_isFunction hr (isFunction_of_isFunc hrf) (by
      rw [dom_eq_of_isFunc hrf]
      exact isCountableIn_of_mem_aleph1In hδ))
  refine ⟨β, hβ, fun i hi' p hp m v h ↦ ?_⟩
  by_cases hd : i ∈ δ
  · refine ZFSet.mem_asymm (hbound i hi' β hβ p hp m v h) (hlt _ (mem_ran.mpr ⟨i, ?_⟩))
    exact pair_mem_restrict.mpr ⟨graph hbf hi', hd⟩
  · exact hs i hi' hd p hp

/-- Adding `ℵ₂` Cohen reals gives the evasion principle. -/
private theorem evade_extension (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (Add M.carrier) G) :
    EvadeIn (M.extend (Add M.carrier) hG).carrier := by
  let P := CohenSymmetry.Add M.carrier
  have h1 := ccc_aleph1In_eq M P (cohenPoset_hasCCC aleph2In_mem) hG
  unfold EvadeIn
  rw [h1]
  intro R hR
  obtain ⟨F, hf⟩ := exists_reading M hG records_mem hR
  obtain ⟨j, hj, hi, hfree⟩ := exists_fresh_coordinates records_mem records_small hf.nice
  obtain ⟨π, hπ, hinj⟩ := hasInjectionIn_omega_prod_omega (M := M.carrier)
  obtain ⟨g, hg, hgap⟩ := gap_sequence M hj hi hπ hinj hG
  refine ⟨g, hg, fun X hX δ hδ hXδ ↦ ?_⟩
  obtain ⟨H', hh'⟩ := exists_reading M hG aleph1In_mem hX
  obtain ⟨H, hh, hz⟩ := bounded_reading hh' hδ hXδ
  obtain ⟨a, ha, hbit⟩ := exists_free hj hi hh hδ hz
  refine ⟨a, ha, fun t ht ↦ escape_at hG hf hh hπ hinj (apply_mem_codomain hi.1 ha) ht
    (hfree a ha) (fun i hit ↦ hbit i (isOrdinal_aleph1In.isTransitive _ ht hit)) (hgap a ha)⟩

/-- There is a countable transitive model of the evasion principle. -/
theorem exists_model : ∃ M : CTM.{u}, EvadeIn M.carrier := by
  obtain ⟨M, _⟩ := exists_ctm_ch_constructible.{u}
  let P := CohenSymmetry.Add M.carrier
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  exact ⟨M.extend P hG, evade_extension M hG⟩

end TopologyByExample.Forcing.CohenEvade
