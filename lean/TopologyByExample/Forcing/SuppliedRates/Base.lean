/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TestSystems.Supply
public import TopologyByExample.Forcing.MeasuredModel.Ground
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Uniform
import TopologyByExample.Forcing.TreePoset.Model

/-!
# Good submodels for tests with values at all stages of an iteration

In a model of the continuum hypothesis there are systems of tests with values, indexed by the
countable ordinals, such that each elementary submodel which contains some parameter is good for the
system with the index `N ∩ ω₁`. We show that the family of these systems is a set of the model. Thus
good submodels exist at all stages of an iteration whose iterands have the one-step property for all
systems of the family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SuppliedRates

open TransitiveModel PPointLimit PartitionTight PartitionForcing RandomGuess MeasuredQSet
open MeasuredModel RandomKept Encodable

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {κ β l r ι z₀ : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ} {S : CSIterSpec M κ} {G : Set ZFSet.{u}}

/-- The systems of tests with values given by the points and slaloms of the countable stages. -/
@[expose] def baseSystems (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ) :
    Set TestSystem.{u} := {T | ∃ δ ∈ aleph1In V, T = baseSystem V U δ}

/-- The sets of tests with values have hereditarily small size. -/
theorem baseSystem_mem_hered {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {U : ZFSet.{u} → Set ℕ} {δ : ZFSet.{u}} (hA : (MeasuredModel.baseSystem V U δ).A ∈ W)
    (hl : l ∈ W) (hr : IsRegularCardinalIn W l) (h1 : aleph1In W ∈ l) :
    (MeasuredModel.baseSystem V U δ).A ∈ heredCardLtIn W l ∧
      (MeasuredModel.baseSystem V U δ).B ∈ heredCardLtIn W l := by
  have hωl : ZFSet.omega ∈ l := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  have hω := omega_mem_heredCardLtIn hl hr.1 hωl
  exact ⟨subset_mem_heredCardLtIn_of_mem hl hr.1 hA hω (natSet_subset _),
    subset_mem_heredCardLtIn_of_mem hl hr.1 (empty_mem W) hω (ZFSet.empty_subset _)⟩

/-- The sets of bad tests are uniformly arithmetical in the codes of the stages. -/
private theorem uar_bad : UAr V fun _ U (n : ℕ) ↦
    ∃ t : Test, encode t = n ∧ Bad (ptY U) (slalom U) t := by
  have hp : Primrec₂ Nat.pair := Primrec₂.natPair
  have hpre : UAr V fun _ U (c : Str) ↦ Pre (row U 0) c := by
    simp only [Pre, row, Set.mem_ofPred_eq]
    uarith [hp]
  have hslot : UAr V fun _ U (p : ℕ × ℕ) ↦ p.2 ∈ slalom U p.1 := by
    simp only [slalom, slot, row, Set.mem_ofPred_eq]
    uarith [hp]
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Str → Prop, UAr V Q ∧
    ∀ G U s, s = seg (ptY U) s.length ↔ Q G U s := ⟨_, hpre, fun _ _ _ ↦ pre_iff.symm⟩
  obtain ⟨Q', hQ', h'⟩ : ∃ Q : Set ℕ → Set ℕ → ℕ × ℕ → Prop, UAr V Q ∧
    ∀ G U q v, v ∈ slalom U q ↔ Q G U (q, v) := ⟨_, hslot, fun _ _ _ _ ↦ Iff.rfl⟩
  have : UAr V fun G U (n : ℕ) ↦ ∃ t : Test, encode t = n ∧ ((∃ s : Str, s ∈ t.1 ∧ Q G U s) ∨
      ∃ (q : ℕ) (s : Str) (v : ℕ), (q, s, v) ∈ t.2 ∧ Q G U s ∧ ¬ Q' G U (q, v)) := by
    uarith [hQ, hQ']
  refine this.of_iff fun G U n ↦ exists_congr fun t ↦ and_congr_right fun _ ↦ ?_
  simp only [Bad, h G U, h' G U]

/-- **The family of systems is a set of the model.** -/
theorem exists_family (h : IsBase V ι r U) : ∃ F ∈ V, ∀ b s k,
    ZFSet.pair b (ZFSet.pair s k) ∈ F ↔
      ∃ T ∈ baseSystems V U, b = T.bad ∧ s = T.hit ∧ k = T.K := by
  obtain ⟨P, hP, hPb⟩ := uar_bad (V := V)
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have h0 := empty_mem V
  have hp := powersetIn_mem hω
  have hr := h.mem
  have hF := sep_mem_of_definable (P := fun z ↦ ∃ b ∈ powersetIn V ZFSet.omega, ∃ δ ∈ aleph1In V,
    z = ZFSet.pair b (ZFSet.pair ∅ δ) ∧ ∃ w ∈ powersetIn V ZFSet.omega, ZFSet.pair δ w ∈ r ∧
      ∀ n ∈ ZFSet.omega.{u}, n ∈ b ↔ P w w n) (by zfdef [hP])
    (prod_mem hp (prod_mem (singleton_mem h0) h1))
  refine ⟨_, hF, fun b s k ↦ ZFSet.mem_sep.trans ⟨?_, ?_⟩⟩
  · rintro ⟨-, b', hb, δ, hδ, he, w, hw, hwr, hn⟩
    obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    refine ⟨_, ⟨k, hδ, rfl⟩, ?_, rfl, rfl⟩
    obtain ⟨hU, hw'⟩ := h.real k hδ
    obtain rfl : natSet (U k) = w := hw' ▸ apply_eq_of_mem (isFunction_of_isFunc h.func) hwr
    have hbω := ((mem_powersetIn hω).mp hb).2
    ext z
    constructor
    · intro hz
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hbω hz)
      obtain ⟨a, ha, hb⟩ := (hPb _ _ hU hU n).mp ((hn _ (zfNat_mem_omega n)).mp hz)
      obtain rfl : n = a := by simpa using ha
      exact zfNat_mem_natSet.mpr hb
    · intro hz
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hz)
      exact (hn _ (zfNat_mem_omega n)).mpr
        ((hPb _ _ hU hU n).mpr ⟨n, by simp, zfNat_mem_natSet.mp hz⟩)
  · rintro ⟨_, ⟨δ, hk, rfl⟩, rfl, rfl, rfl⟩
    have hb : (baseSystem V U k).bad ∈ powersetIn V ZFSet.omega :=
      (mem_powersetIn hω).mpr ⟨(h.isIn hk).bad, natSet_subset _⟩
    obtain ⟨hU, hw⟩ := h.real k hk
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨hb, ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.mem_singleton.mpr rfl, hk⟩⟩, _, hb, k, hk, rfl, natSet (U k),
      hw ▸ apply_mem_codomain h.func hk, ?_, fun n hn ↦ ?_⟩
    · rw [← hw]
      exact pair_apply_mem (isFunction_of_isFunc h.func) ((dom_eq_of_isFunc h.func).symm ▸ hk)
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      refine zfNat_mem_natSet.trans (Iff.trans ?_ (hPb _ _ hU hU n).symm)
      simp

/-- **Good submodels for tests with values at all stages.** Suppose that `l` is a regular cardinal
at all stages, and that at each stage the iterand has the one-step property for all systems of the
family, where the parameter consists of a set `z₀` of the ground model and of the set `H(l)` in the
sense of the stage. Then there are good submodels at all stages. The one-step property has to be
shown only for stages with good submodels. -/
theorem suppliedR_base_of_supplied (h : IsBase M.carrier ι r U) (hprop : CSIterAllProper M S)
    (hz₀ : z₀ ∈ M.carrier) (hl : l ∈ M.carrier)
    (hcard : ∀ γ (hγ : γ ∈ κ) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K),
        IsCardinalIn (M.extend _ hK).carrier l)
    (hstep : ∀ γ (hγ : γ ∈ κ) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K),
        SuppliedR (M.extend _ hK).carrier (baseSystems M.carrier U) rates →
          ∀ δ ∈ aleph1In M.carrier, OneStepR (M.extend _ hK) (baseSystem M.carrier U δ) rates
            ((csIterStageQ M S hγ).eval hK)
              (ZFSet.pair z₀ (heredCardLtIn (M.extend _ hK).carrier l)))
    (hβ : β ∈ insert κ κ) (hG : IsGeneric (csIterPoset M S hβ) G) :
    SuppliedR (M.extend _ hG).carrier (baseSystems M.carrier U) rates := by
  obtain ⟨F, hF, hFc⟩ := exists_family h
  obtain ⟨O, hO, J, hJ, hm⟩ := exists_mergesR M.carrier
  obtain ⟨z₁, hz₁, hN⟩ := h.exists_param ∅ (empty_mem _)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier :=
    isOrdinal_aleph1In.isTransitive.mem_trans ZFSet.omega_zero omega_mem_aleph1In
  have hfam : Family M (baseSystems M.carrier U) (baseSystem M.carrier U ∅) rates F O J
      (zfNat (encode (([], []) : Test))) z₁ :=
    { set_mem := hF
      coded := hFc
      eq := by
        rintro _ ⟨δ, -, rfl⟩
        rfl
      isIn := by
        rintro _ ⟨δ, hδ, rfl⟩
        exact h.isIn hδ
      isIn' := h.isIn h0
      rates_mem := rates_mem _
      up_mem := hO
      index_mem := hJ
      merges := by
        rintro _ ⟨δ, -, rfl⟩
        exact hm _ _ _
      test_mem := mem_valueTests_A.mpr ⟨_, rfl⟩
      test_small := ⟨rate 0, mem_rates.mpr ⟨0, rfl⟩, fun m ↦ mem_rate.mpr (small_empty 0 m)⟩
      param_mem := hz₁
      good := fun θ N hm hz ↦ by
        obtain ⟨-, -, -, -, -, h1, h2⟩ := hN θ N hm hz
        exact ⟨_, ⟨_, hm.height_mem, rfl⟩, h1, h2⟩ }
  refine suppliedR_iterate hfam hprop hz₀ hl hcard (fun γ hγ K hK hs ↦ ?_) hβ hG
  rintro _ ⟨δ, hδ, rfl⟩
  exact hstep γ hγ K hK hs δ hδ

/-- **Good submodels for tests with values at all stages**, if the iterands have the one-step
property without further assumptions. -/
theorem suppliedR_base (h : IsBase M.carrier ι r U) (hprop : CSIterAllProper M S)
    (hz₀ : z₀ ∈ M.carrier) (hl : l ∈ M.carrier)
    (hreg : ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (csIterPoset M S hβ) G),
      IsRegularCardinalIn (M.extend _ hG).carrier l)
    (hstep : ∀ γ (hγ : γ ∈ κ) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K),
        ∀ δ ∈ aleph1In M.carrier, OneStepR (M.extend _ hK) (baseSystem M.carrier U δ) rates
          ((csIterStageQ M S hγ).eval hK)
            (ZFSet.pair z₀ (heredCardLtIn (M.extend _ hK).carrier l)))
    (hβ : β ∈ insert κ κ) (hG : IsGeneric (csIterPoset M S hβ) G) :
    SuppliedR (M.extend _ hG).carrier (baseSystems M.carrier U) rates :=
  suppliedR_base_of_supplied h hprop hz₀ hl (fun _ _ K hK ↦ (hreg _ _ K hK).1)
    (fun γ hγ K hK _ ↦ hstep γ hγ K hK) hβ hG

end TopologyByExample.Forcing.SuppliedRates
