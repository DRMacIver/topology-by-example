/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.PowerCollapse.Sequences
public import TopologyByExample.Forcing.SplittingCompacta.Internal
public import TopologyByExample.Forcing.TreeNormality.Extension
public import TopologyByExample.Forcing.BorelGuesses.Model
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.JointProfiles.StrongPPointCollapse
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.PowerCollapse.Collapse
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.BorelGuesses.TreeStep
import all TopologyByExample.Forcing.Universe.Realised

/-!
# Borel guesses are missed after the last step

A system of equations on `ω₁` has at most one solution with given finite members, so at most `𝔠`
solutions. So Borel guesses are missed in each model of `2^ℵ₁ > 𝔠`. This passes to each larger model
with the same functions on `ω₁`, and in particular it survives the collapse of the power set of `ω₁`
to `ω₂`. By the preceding file it also holds after forcing with a Souslin tree. The separation
principle and the existence of splitting reals with supports also pass to larger models with the
same functions on `ω₁`.

So each profile with `2^ℵ₁ > 𝔠 = ℵ₂` gives a model in which Borel guesses are missed, with the same
values of the other properties and with either value of `2^ℵ₁ > 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentNormality SplittingCompacta

/-- **Borel guesses are missed if `2^ℵ₁ > 𝔠`.** -/
theorem borelGuessesMissedIn_of_not_powerAleph1EqContinuumIn {M : Set ZFSet.{u}}
    [TransitiveModel M] (h : ¬ PowerAleph1EqContinuumIn M) : BorelGuessesMissedIn M := by
  intro C hC f hf hff
  by_contra! hno
  have hκ : aleph1In M ∈ M := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hP := powersetIn_mem hκ
  have hR := powersetIn_mem hw
  let P (A x : ZFSet.{u}) := ∃ v ∈ powersetIn M (aleph1In M),
    SolvesEquations (aleph1In M) ZFSet.omega C v ∧
      (∀ γ ∈ aleph1In M, ∀ δ ∈ aleph1In M, ZFSet.pair γ δ ∈ f → (γ ∈ A ↔ δ ∈ v)) ∧
        ∀ n ∈ ZFSet.omega, (n ∈ x ↔ n ∈ v)
  have hPd : Definable2 M P := by
    unfold P SolvesEquations
    zfdef
  obtain ⟨F, hF, hFf, hFP⟩ := exists_selector_of_definable hP hR hPd fun A hA ↦ by
    obtain ⟨hA, hAκ⟩ := (mem_powersetIn hκ).mp hA
    obtain ⟨v, hv, hvκ, hs, hAv⟩ := hno A hA hAκ
    exact ⟨v ∩ ZFSet.omega, (mem_powersetIn hw).mpr
      ⟨inter_mem hv hw, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩, v, (mem_powersetIn hκ).mpr ⟨hv, hvκ⟩,
      hs, hAv, fun n hn ↦ by simp [ZFSet.mem_inter, hn]⟩
  refine h ⟨F, hF, hFf, fun A hA B hB x hx hAx hBx ↦ ?_⟩
  have hFF := isFunction_of_isFunc hFf
  obtain ⟨v, -, hv, hAv, hvx⟩ := hFP A hA
  obtain ⟨v', -, hv', hBv, hvx'⟩ := hFP B hB
  rw [apply_eq_of_mem hFF hAx] at hvx
  rw [apply_eq_of_mem hFF hBx] at hvx'
  have hAκ := ((mem_powersetIn hκ).mp hA).2
  have hBκ := ((mem_powersetIn hκ).mp hB).2
  have key (γ) (hγ : γ ∈ aleph1In M) : γ ∈ A ↔ γ ∈ B := by
    obtain ⟨δ, hδ, -⟩ := hff.2 γ hγ
    have hδκ := (ZFSet.pair_mem_prod.mp (hff.1 hδ)).2
    rw [hAv γ hγ δ hδκ hδ, hBv γ hγ δ hδκ hδ]
    exact hv.mem_iff_mem (isLimitOrdinal_aleph1In.2.2 δ hδκ) hv'
      (fun n hn ↦ (hvx n hn).symm.trans (hvx' n hn)) (fun _ _ _ _ ↦ Iff.rfl) δ
      (ZFSet.mem_insert _ _)
  exact ZFSet.ext fun γ ↦ ⟨fun h ↦ (key γ (hAκ h)).mp h, fun h ↦ (key γ (hBκ h)).mpr h⟩

/-- A product of two sets of size at most `ℵ₁` has size at most `ℵ₁`. -/
private theorem inj_prod {M : Set ZFSet.{u}} [TransitiveModel M] {a b : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M)
    (hi : HasInjectionIn M a (aleph1In M)) (hj : HasInjectionIn M b (aleph1In M)) :
    HasInjectionIn M (ZFSet.prod a b) (aleph1In M) :=
  hasInjectionIn_prod_of_bounds aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In ha hb hi hj

/-- The components of an ordered pair in a transitive model belong to it. -/
private theorem mem_of_pair {V : Set ZFSet.{u}} [TransitiveModel V] {a b : ZFSet.{u}}
    (h : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V := by
  have h₂ : ({a, b} : ZFSet.{u}) ∈ V := trans h (by unfold ZFSet.pair; simp)
  exact ⟨trans h₂ (by simp), trans h₂ (by simp)⟩

namespace NoNewAleph1Sequences

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
  (h : NoNewAleph1Sequences M N)
include h

/-- A subset of a member of `M` which has size at most `ℵ₁` in `M` belongs to `M`. -/
private theorem subset_mem {Z Y : ZFSet.{u}} (hZ : Z ∈ M) (hi : HasInjectionIn M Z (aleph1In M))
    (hY : Y ∈ N) (hYZ : Y ⊆ Z) : Y ∈ M :=
  (h.small_mem hY hZ hYZ (h.aleph1In_eq ▸ hasInjectionIn_trans hY (h.subset hZ)
    (h.subset aleph1In_mem) (hasInjectionIn_of_subset hY hYZ) (h.up hi))).1

/-- An extension without new functions on `ω₁` keeps the principle that Borel guesses are
missed. -/
theorem borelGuessesMissedIn (hM : BorelGuessesMissedIn M) : BorelGuessesMissedIn N := by
  intro C hC f hf hff
  have hW : aleph1In M ∈ M := aleph1In_mem
  have hW1 : HasInjectionIn M (aleph1In M) (aleph1In M) := hasInjectionIn_refl hW
  have hWW := prod_mem hW hW
  rw [h.aleph1In_eq] at hff ⊢
  have hC' : C ∩ ZFSet.prod (aleph1In M) (aleph1In M) ∈ M :=
    h.subset_mem hWW (inj_prod hW hW hW1 hW1) (inter_mem hC (h.subset hWW))
      fun _ h ↦ (ZFSet.mem_inter.mp h).2
  obtain ⟨A, hA, hAs, hAu⟩ := hM _ hC' f (h.mem _ hW f hf hff) hff
  refine ⟨A, h.subset hA, hAs, fun v hv hvs hs ↦ hAu v (h.subset_mem hW hW1 hv hvs) hvs
    fun a ha haw ↦ (hs a ha haw).trans (exists_congr fun c ↦ and_congr_right fun hc ↦
      and_congr_left fun _ ↦ ⟨fun hca ↦ ZFSet.mem_inter.mpr ⟨hca, ?_⟩, fun hca ↦
        (ZFSet.mem_inter.mp hca).1⟩)⟩
  exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ ha hc, ha⟩

/-- An extension without new functions on `ω₁` keeps the separation principle. -/
theorem separationPrincipleIn (hM : SeparationPrincipleIn M) : SeparationPrincipleIn N := by
  intro E hE hEm
  have hW : aleph1In M ∈ M := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hW1 : HasInjectionIn M (aleph1In M) (aleph1In M) := hasInjectionIn_refl hW
  have hw1 : HasInjectionIn M ZFSet.omega (aleph1In M) :=
    hasInjectionIn_of_subset hw omega_subset_aleph1In
  have hWw := prod_mem hW hw
  have hWw1 := inj_prod hW hw hW1 hw1
  have hZ := prod_mem hWw hWw
  rw [h.aleph1In_eq] at hEm ⊢
  let E' := E ∩ ZFSet.prod (ZFSet.prod (aleph1In M) ZFSet.omega)
    (ZFSet.prod (aleph1In M) ZFSet.omega)
  have hE' : E' ∈ M := h.subset_mem hZ (inj_prod hWw hWw hWw1 hWw1)
    (inter_mem hE (h.subset hZ)) fun _ h ↦ (ZFSet.mem_inter.mp h).2
  have hR {a i b j} (ha : a ∈ aleph1In M) (hi : i ∈ ZFSet.omega) (hb : b ∈ aleph1In M)
      (hj : j ∈ ZFSet.omega) : Rel₄ E' a i b j ↔ Rel₄ E a i b j :=
    ⟨fun h ↦ (ZFSet.mem_inter.mp h).1, fun h ↦ ZFSet.mem_inter.mpr ⟨h, ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩, ZFSet.pair_mem_prod.mpr ⟨hb, hj⟩⟩⟩⟩
  obtain ⟨A, hA, hAs, hAu⟩ := hM E' hE' fun a ha i hi b hb j hj i' hi' j' hj' h1 h2 h3 ↦
    (hR ha hi' hb hj').mpr (hEm a ha i hi b hb j hj i' hi' j' hj' h1 h2 ((hR ha hi hb hj).mp h3))
  refine ⟨A, h.subset hA, hAs, fun p hp hpf hn ↦ ?_⟩
  obtain ⟨g, hg, hgf, hc⟩ := hAu p (h.mem _ hw p hp hpf) hpf fun a ha b hb hbA i hi j hj h1 h2 ↦
    (hn a ha b hb hbA i hi j hj h1 h2).imp (mt (hR (hAs ha) hi hb hj).mp)
      (mt (hR hb hj (hAs ha) hi).mp)
  refine ⟨g, h.subset hg, hgf, fun d hd hdg γ hγ hγd ↦ ?_⟩
  obtain ⟨j, hj, h'⟩ := hc d hd hdg γ hγ hγd
  exact ⟨j, hj, fun b hb i hi hbi ↦
    mt (hR (isOrdinal_aleph1In.isTransitive _ hd hb) hi hγ hj).mpr (h' b hb i hi hbi)⟩

/-- An extension without new functions on `ω₁` keeps the existence of splitting reals with
supports. -/
theorem supportedSplittingIn (hM : SupportedSplittingIn M) : SupportedSplittingIn N := by
  obtain ⟨K, hK, r, hr, R, hR, hi, hc, hs, hq⟩ := hM
  have hW : aleph1In M ∈ M := aleph1In_mem
  have hWW := prod_mem hW hW
  have hW1 : HasInjectionIn M (aleph1In M) (aleph1In M) := hasInjectionIn_refl hW
  have hsub {E} (hE : IsRel (aleph1In M) E) : E ⊆ ZFSet.prod (aleph1In M) (aleph1In M) :=
    fun z hz ↦ by
      obtain ⟨x, hx, y, hy, rfl⟩ := hE z hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  refine ⟨K, h.subset hK, r, h.subset hr, R, h.subset hR, ?_, ?_, ?_, ?_⟩
  · rw [h.powersetIn_omega_eq]
    exact h.up hi
  · rw [h.aleph1In_eq]
    intro E hE hEr hEc
    obtain ⟨hEM, hEcM⟩ := h.countable_mem hE hWW (hsub hEr) hEc
    obtain ⟨A, hA, hAK, hAc, hAE⟩ := hc E hEM hEr hEcM
    exact ⟨A, h.subset hA, hAK, h.up hAc, hAE⟩
  · rw [h.aleph1In_eq]
    intro A _ B _ C _ X _ L _ Y _ hA hB hC
    have hm {x y : ZFSet.{u}} (hxy : ZFSet.pair x y ∈ R) : x ∈ M ∧ y ∈ M :=
      mem_of_pair (trans hR hxy)
    exact hs A (hm hA).1 B (hm hB).1 C (hm hC).1 X (hm hA).2 L (hm hB).2 Y (hm hC).2 hA hB hC
  · rw [h.aleph1In_eq]
    intro Z hZ hZr
    obtain ⟨a, ha, haf, hst⟩ := hq Z
      (h.subset_mem hWW (inj_prod hW hW hW1 hW1) hZ (hsub hZr)) hZr
    refine ⟨a, h.subset ha, haf, fun f hf hff ↦ ?_⟩
    obtain ⟨δ, hδ, h1, h2, A, hA, E, hE, h3⟩ := hst f (h.mem _ hW f hf hff) hff
    exact ⟨δ, hδ, h1, h2, A, h.subset hA, E, h.subset hE, h3⟩

end NoNewAleph1Sequences

/-- After forcing with a Souslin tree Borel guesses are missed. -/
theorem TreeExtension.borelGuessesMissedIn {W N : CTM.{u}} (h : TreeExtension W N) :
    BorelGuessesMissedIn N.carrier := by
  cases h with
  | mk hS hT hG => exact borelGuessesMissedIn_extend hS hT hG

/-- The last step from a model in which Borel guesses are missed keeps this principle. -/
theorem LastStep.borelGuessesMissedIn {W N : CTM.{u}} (h : LastStep W N)
    (hW : BorelGuessesMissedIn W.carrier) : BorelGuessesMissedIn N.carrier := by
  cases h with
  | refl => exact hW
  | souslinTree hS hT hG => exact borelGuessesMissedIn_extend hS hT hG
  | collapse hG => exact (collapseAleph2_noNewAleph1Sequences W _ hG).borelGuessesMissedIn hW

/-- **Borel guesses are missed with either value of `2^ℵ₁ > 𝔠`.** Let `W` be a model of
`2^ℵ₁ > 𝔠 = ℵ₂` with the profile `v`. After a last step without new functions on `ω₁` Borel guesses
are missed, and the profile is the same up to the value of `2^ℵ₁ > 𝔠`, which is `power`. -/
theorem exists_borelGuessesMissedIn_of_power (power : Bool) {v : UniverseProfile} (W : CTM.{u})
    (hv : v.largePower = true) (h : v.Holds W.carrier) (hc : ContinuumEqAleph2In W.carrier) :
    ∃ N, LastStep W N ∧ NoNewAleph1Sequences W.carrier N.carrier ∧
      ({v with largePower := power} : UniverseProfile).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BorelGuessesMissedIn N.carrier := by
  have hWB := borelGuessesMissedIn_of_not_powerAleph1EqContinuumIn (h.largePower.mp hv)
  cases power
  swap
  · refine ⟨W, .refl, ⟨subset_rfl, fun _ _ _ hf _ ↦ hf⟩, ?_, hc, hWB⟩
    rwa [← hv]
  have hp := h.largePower.mp hv
  obtain ⟨N, hN, h'⟩ := UniverseProfile.exists_of_collapse W hv h hc
  cases hN with
  | refl => exact (Bool.false_ne_true (h'.largePower.mpr hp)).elim
  | souslinTree hS hT hG =>
    exact (Bool.false_ne_true (h'.largePower.mpr
      (mt (souslinTree_powerAleph1EqContinuumIn_iff W hS hT hG).mp hp))).elim
  | collapse hG =>
    have hs := collapseAleph2_noNewAleph1Sequences W _ hG
    exact ⟨_, .collapse hG, hs, h', hs.continuumEqAleph2In hc, hs.borelGuessesMissedIn hWB⟩

assert_standard_axioms LastStep.borelGuessesMissedIn
assert_standard_axioms NoNewAleph1Sequences.separationPrincipleIn
assert_standard_axioms NoNewAleph1Sequences.supportedSplittingIn
assert_standard_axioms exists_borelGuessesMissedIn_of_power

end TopologyByExample.Forcing
