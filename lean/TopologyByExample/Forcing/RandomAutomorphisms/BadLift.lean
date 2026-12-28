/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Lifts
public import TopologyByExample.Forcing.RandomAutomorphisms.SmallSupport
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Definability.PureBridges

/-!
# Forcing a noninduced automorphism

If an automorphism is not induced, one condition forces this and names its restriction to
the ground model. Membership in each of the values on old sets can then be decided using
a fixed set of coordinates of size at most the old continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller Forcing.RandomColumns

/-- A lift of an automorphism which has no inducing relation in `V`. -/
structure BadLift (V : Set ZFSet.{u}) [TransitiveModel V] (F : ZFSet.{u}) : Prop where
  mem : F ∈ V
  func : ZFSet.IsFunc (powersetIn V ZFSet.omega) (powersetIn V ZFSet.omega) F
  lifts : LiftsAut (powersetIn V ZFSet.omega) ZFSet.omega F
  fails : ∀ G ∈ V, G ⊆ ZFSet.prod ZFSet.omega ZFSet.omega →
    ¬ InducesMap (powersetIn V ZFSet.omega) ZFSet.omega F G

theorem BadLift.modLift {V : Set ZFSet.{u}} [TransitiveModel V] {F : ZFSet.{u}} (h : BadLift V F) :
    ModLift (realsIn V) (mapOf F) := (liftsAut_iff h.func).mp h.lifts

private def Table (w p F D R : ZFSet.{u}) : Prop :=
  ∀ x ∈ D, ∀ n ∈ w, ZFSet.pair x n ∈ R ↔ ∃ y ∈ p, ZFSet.pair x y ∈ F ∧ n ∈ y

private def HasTable (V : Set ZFSet.{u}) (w p F D R : ZFSet.{u}) : Prop :=
  (∀ x ∈ V, x ∈ p ↔ x ⊆ w) ∧ Table w p F D R ∧ ZFSet.IsFunc p p F ∧ LiftsAut p w F ∧
    ∀ G ∈ V, (∀ z ∈ G, ∃ a ∈ w, ∃ b ∈ w, z = ZFSet.pair a b) → ¬ InducesMap p w F G

private theorem hasTable_def : PureFormula fun V : Set ZFSet.{u} ↦ fun ρ ↦
    HasTable V (ρ 4) (ρ 3) (ρ 0) (ρ 2) (ρ 1) := by
  have ht : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Table (ρ 4) (ρ 3) (ρ 0) (ρ 2) (ρ 1)) :=
    .ball 2 (.ball 5 ((PureDelta0.pair_mem 1 0 3).iff
      (.bex 5 ((PureDelta0.pair_mem 2 0 3).and (.mem 1 0)))))
  exact .and (.all (.iff (PureDelta0.mem 0 4).toPureFormula
    (PureDelta0.subset 0 5).toPureFormula))
    (.and ht.toPureFormula (.and (PureDelta0.isFunc 3 3 0).toPureFormula
      (.and liftsAut_def.toPureFormula (.all (.imp
        (PureDelta0.ball 0 (.bex 6 (.bex 7 (.isPair 1 0 2)))).toPureFormula
        (.not inducesMap_def.toPureFormula))))))

section Table

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D R F : ZFSet.{u}}

private theorem BadLift.exists_table (h : BadLift V F) (hD : D ∈ V) :
    ∃ R ∈ V, HasTable V ZFSet.omega (powersetIn V ZFSet.omega) F D R := by
  have hp : powersetIn V ZFSet.omega ∈ V := powersetIn_mem omega_mem
  have hf := h.mem
  let T (x n : ZFSet.{u}) := ∃ y ∈ powersetIn V ZFSet.omega, ZFSet.pair x y ∈ F ∧ n ∈ y
  refine ⟨_, pairSep_mem (P := T) (by unfold T; zfdef) hD omega_mem, fun x hx ↦ ?_,
    fun x hx n hn ↦ ?_, h.func, h.lifts, fun G hG hg ↦ h.fails G hG fun z hz ↦ ?_⟩
  · rw [mem_powersetIn omega_mem, and_iff_right hx]
  · rw [pair_mem_pairSep, and_iff_right hx, and_iff_right hn]
  · exact ZFSet.mem_prod.mpr (hg z hz)

private theorem hasTable_iff {p : ZFSet.{u}} (h : HasTable V ZFSet.omega p F D R)
    (hp : p ∈ V) (hf : F ∈ V) :
    BadLift V F ∧ Table ZFSet.omega (powersetIn V ZFSet.omega) F D R := by
  have he : p = powersetIn V ZFSet.omega := ZFSet.ext fun x ↦ by
    rw [mem_powersetIn omega_mem]
    exact ⟨fun hx ↦ ⟨trans hp hx, (h.1 x (trans hp hx)).mp hx⟩,
      fun hx ↦ (h.1 x hx.1).mpr hx.2⟩
  subst p
  exact ⟨⟨hf, h.2.2.1, h.2.2.2.1,
    fun G hG hg ↦ h.2.2.2.2 G hG fun z hz ↦ ZFSet.mem_prod.mp (hg hz)⟩, h.2.1⟩

private theorem BadLift.read {A : Set ℕ} (h : BadLift V F)
    (ht : Table ZFSet.omega (powersetIn V ZFSet.omega) F D R)
    (hA : A ∈ realsIn V) (ha : st A ∈ D) (n : ℕ) :
    n ∈ mapOf F A ↔ ZFSet.pair (st A) (zfNat n) ∈ R := by
  rw [ht _ ha _ (zfNat_mem_omega n)]
  constructor
  · exact fun hn ↦ ⟨_, st_mem_powersetIn (h.modLift.mem A hA),
      (pair_mem_iff h.func hA).mpr rfl, zfNat_mem_st.mpr hn⟩
  · rintro ⟨y, hy, hf, hn⟩
    obtain ⟨B, -, rfl⟩ := exists_st hy
    rwa [← (pair_mem_iff h.func hA).mp hf, ← zfNat_mem_st]

end Table

/-- One condition certifies failure and describes the action on the old subsets of the
natural numbers throughout its cone. -/
private theorem exists_badLift_name {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h : ¬ AutomorphismsInducedIn (M.extend P hG).carrier) :
    ∃ p ∈ G, ∃ τ ∈ M.carrier, IsName P.P τ ∧ ∃ σ ∈ M.carrier, IsName P.P σ ∧
      ∀ H (hH : IsGeneric P H), p ∈ H → BadLift (M.extend P hH).carrier (val H τ) ∧
        Table ZFSet.omega (powersetIn (M.extend P hH).carrier ZFSet.omega)
          (val H τ) (powersetIn M.carrier ZFSet.omega) (val H σ) := by
  let V := (M.extend P hG).carrier
  have : TransitiveModel V := (M.extend P hG).model
  unfold AutomorphismsInducedIn at h
  push Not at h
  obtain ⟨F, hf, hfunc, hl, hbad⟩ := h
  have hb : BadLift V F := ⟨hf, hfunc, hl, hbad⟩
  have hD : powersetIn M.carrier ZFSet.omega ∈ M.carrier := powersetIn_mem omega_mem
  obtain ⟨R, hr, ht⟩ := hb.exists_table (subset_genericExtension _ hG.one_mem hD)
  obtain ⟨τ, hτ, hτn, rfl⟩ := hf
  obtain ⟨σ, hσ, hσn, rfl⟩ := hr
  obtain ⟨χ, hχ, hχn, hχv⟩ := show powersetIn V ZFSet.omega ∈ V from powersetIn_mem omega_mem
  let ρ : ℕ → ZFSet.{u}
    | 0 => τ | 1 => σ | 2 => check P.one (powersetIn M.carrier ZFSet.omega)
    | 3 => χ | _ => check P.one ZFSet.omega
  have hρ : ∀ i, ρ i ∈ M.carrier := by
    rintro (_ | _ | _ | _ | _)
    exacts [hτ, hσ, check_mem P.one_mem hD, hχ, check_mem P.one_mem omega_mem]
  have hn : ∀ i, IsName P.P (ρ i) := by
    rintro (_ | _ | _ | _ | _)
    exacts [hτn, hσn, isName_check P.one_mem_P _, hχn, isName_check P.one_mem_P _]
  obtain ⟨p, hp, hh⟩ := hasTable_def.exists_forcing M P hG hρ hn (by
    simpa only [Function.comp_apply, ρ, val_check hG.one_mem, hχv] using ht)
  refine ⟨p, hp, τ, hτ, hτn, σ, hσ, hσn, fun H hH hpH ↦ ?_⟩
  have hr := hh H hH hpH
  simp only [Function.comp_apply, ρ, val_check hH.one_mem] at hr
  exact hasTable_iff hr ⟨χ, hχ, hχn, rfl⟩ ⟨τ, hτ, hτn, rfl⟩

/-- The bad lift is fixed on the old sets by a small set of coordinates, below a condition. -/
theorem exists_badLift_supported {M : CTM.{u}} {κ μ : ZFSet.{u}}
    (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ)
    (hμ : μ ∈ M.carrier) (hc : IsCardinalIn M.carrier μ) (hw : ZFSet.omega ⊆ μ)
    (hsize : HasInjectionIn M.carrier (powersetIn M.carrier ZFSet.omega) μ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G)
    (h : ¬ AutomorphismsInducedIn (M.extend _ hG).carrier) :
    ∃ p ∈ G, ∃ τ ∈ M.carrier, IsName (randomPoset M.carrier κ hκ hω).P τ ∧
      ∃ S, Small M.carrier μ S ∧
        (∀ H (hH : IsGeneric (randomPoset M.carrier κ hκ hω) H), p ∈ H →
          BadLift (M.extend _ hH).carrier (val H τ)) ∧
        ∀ x y, Gen hκ hω x → Gen hκ hω y → x ∈ randomSet p → y ∈ randomSet p →
          (∀ ξ ∈ S, x ξ = y ξ) → ∀ A ∈ realsIn M.carrier,
            mapOf (val (pointFilter M hκ hω x) τ) A = mapOf (val (pointFilter M hκ hω y) τ) A := by
  obtain ⟨p, hp, τ, hτ, hn, σ, hσ, hσn, ht⟩ := exists_badLift_name hG h
  have hD : powersetIn M.carrier ZFSet.omega ∈ M.carrier := powersetIn_mem omega_mem
  have hi := hasInjectionIn_prod_of_bounds hμ hc hw hD omega_mem hsize
    (hasInjectionIn_of_subset omega_mem hw)
  obtain ⟨S, hs, he⟩ := exists_support hκ hω hμ hc.1 hw (prod_mem hD omega_mem) hi hσ hσn
  refine ⟨p, hp, τ, hτ, hn, S, hs, fun H hH hpH ↦ (ht H hH hpH).1,
    fun x y hx hy hxp hyp hxy A hA ↦ Set.ext fun n ↦ ?_⟩
  obtain ⟨h1, h2⟩ := ht _ hx ⟨hG.subset hp, hxp⟩
  obtain ⟨h3, h4⟩ := ht _ hy ⟨hG.subset hp, hyp⟩
  rw [h1.read h2 (realsIn_mono (subset_model hκ hω hx) hA) (st_mem_powersetIn hA),
    h3.read h4 (realsIn_mono (subset_model hκ hω hy) hA) (st_mem_powersetIn hA)]
  exact he x y hx hy hxy _ (ZFSet.pair_mem_prod.mpr ⟨st_mem_powersetIn hA, zfNat_mem_omega n⟩)

end TopologyByExample.RandomAutomorphisms
