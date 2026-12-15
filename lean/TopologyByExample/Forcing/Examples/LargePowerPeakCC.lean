/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerPeakCodes -- Domain codes
import TopologyByExample.Forcing.Examples.ModelProfiles
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The ℵ₃ chain condition for Add(ω₂, κ)

In a family of ℵ₃ conditions, the union of all domains has size
at most ℵ₃. Inject that union into the power set of ω₂. Code each
condition by a cutoff separating its domain and the collection of
truncated codes at which it assigns zero. Equal codes force agreement
on common coordinates, hence compatibility. If 2^ℵ₁ = ℵ₂ the set of
available codes has size at most ℵ₂.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem isTrace (i j k : ℕ) :
    Delta0Pred M (fun ρ => ρ i = ρ j ∩ ρ k) := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  refine ((Delta0Pred.subset hT hN i j).and ((Delta0Pred.subset hT hN i k).and
    (Delta0Pred.ball hT j
      ((Delta0Pred.mem hN 0 (k+1)).imp (Delta0Pred.mem hN 0 (i+1)))))).of_iff fun ρ _ => ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨a, b, c⟩ => ZFSet.ext fun z =>
    ⟨fun hz => ZFSet.mem_inter.mpr ⟨a hz, b hz⟩, fun hz =>
      (ZFSet.mem_inter.mp hz).elim (c z)⟩, fun h => by
        rw [h]
        exact ⟨fun _ hz => (ZFSet.mem_inter.mp hz).1, fun _ hz => (ZFSet.mem_inter.mp hz).2,
          fun _ hz hz' => ZFSet.mem_inter.mpr ⟨hz, hz'⟩⟩⟩

private def Codes (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (aleph2In M) (smallSubsetsIn M (smallSubsetsIn M (aleph2In M)))

private theorem codes_mem : Codes M ∈ M :=
  TransitiveModel.prod_mem aleph2In_mem (smallSubsetsIn_mem (smallSubsetsIn_mem aleph2In_mem))

/-- The power of ℵ₁ is at most ℵ₂, inside the model. -/
abbrev PowerOneLeTwoIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M)

theorem powerOneLeTwoIn_of_gch (hGCH : GCHIn M) : PowerOneLeTwoIn M :=
  hGCH _ aleph1In_mem isCardinalIn_aleph1In (omega_subset_alephNatIn 1)

/-- A power set of any infinite cardinal at least ℵ₁ absorbs the ℵ₁ power. -/
theorem powerSet_absorbs_aleph1 {δ κ : ZFSet.{u}}
    (hδ : δ ∈ M) (hc : IsCardinalIn M δ) (h1δ : aleph1In M ⊆ δ)
    (hκ : κ ∈ M) (hL : HasInjectionIn M κ (TransitiveModel.powersetIn M δ))
    (hU : HasInjectionIn M (TransitiveModel.powersetIn M δ) κ) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) κ) κ := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := TransitiveModel.powersetIn_mem hδ
  have hD := TransitiveModel.prod_mem h1 hδ
  have hProd := hasInjectionIn_prod_of_bounds hδ hc
    (fun _ h ↦ h1δ (omega_subset_alephNatIn 1 h)) h1 hδ
    (hasInjectionIn_of_subset h1 h1δ) (hasInjectionIn_refl hδ)
  exact hasInjectionIn_trans (TransitiveModel.funsIn_mem h1 hκ)
    (TransitiveModel.funsIn_mem h1 hP) hκ (hasInjectionIn_funsIn_right h1 hκ hP hL)
    (hasInjectionIn_trans (TransitiveModel.funsIn_mem h1 hP)
      (TransitiveModel.powersetIn_mem hD) hκ (hasInjectionIn_funsIn_powersetIn h1 hδ)
      (hasInjectionIn_trans (TransitiveModel.powersetIn_mem hD) hP hκ
        (hasInjectionIn_powersetIn_of_hasInjectionIn hD hδ hProd) hU))

private theorem codes_bound (hp : PowerOneLeTwoIn M) :
    HasInjectionIn M (Codes M) (aleph2In M) := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hpow := powerSet_absorbs_aleph1 h1 isCardinalIn_aleph1In (fun _ h ↦ h) h2
    (hasInjectionIn_cardSuccIn_powersetIn h1) hp
  have hω₂ : ZFSet.omega.{u} ⊆ aleph2In M := omega_subset_alephNatIn 2
  have hs := hasInjectionIn_smallSubsetsIn h2 isCardinalIn_aleph2In hω₂ hpow
    h2 (hasInjectionIn_refl h2)
  have hss := hasInjectionIn_smallSubsetsIn h2 isCardinalIn_aleph2In hω₂ hpow
    (smallSubsetsIn_mem h2) hs
  exact hasInjectionIn_prod_of_bounds h2 isCardinalIn_aleph2In hω₂ h2
    (smallSubsetsIn_mem (smallSubsetsIn_mem h2)) (hasInjectionIn_refl h2) hss

private def Encodes (M : Set ZFSet.{u}) [TransitiveModel M] (D e p c : ZFSet.{u}) : Prop :=
  ∃ δ ∈ aleph2In M, ∃ E ∈ smallSubsetsIn M (smallSubsetsIn M (aleph2In M)),
    c = ZFSet.pair δ E ∧ ∀ x ∈ D, ∀ X ∈ ran e, ZFSet.pair x X ∈ e →
      ∀ b ∈ zfNat.{u} 2, ZFSet.pair x b ∈ p → (b = ∅ ↔ ∃ Z ∈ E, Z = X ∩ δ)

private theorem encodes_def {D e : ZFSet.{u}} (hD : D ∈ M) (heM : e ∈ M) :
    Definable2 M (Encodes M D e) := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hb : zfNat.{u} 2 ∈ M := hT TransitiveModel.omega_mem (zfNat_mem_omega 2)
  exact (Delta0Pred.bex_const hT h2
    (Delta0Pred.bex_const hT (smallSubsetsIn_mem (smallSubsetsIn_mem h2))
      ((Delta0Pred.isPair hT hN 1 0 3).and (Delta0Pred.ball_const hT hD
        (Delta0Pred.ball_const hT (ran_mem heM)
          ((Delta0Pred.pair_mem_const hT hN heM 1 0).imp (Delta0Pred.ball_const hT hb
            ((Delta0Pred.pair_mem hT hN 2 0 5).imp ((Delta0Pred.isEmpty hT hN 0).iff
              (Delta0Pred.bex hT 3 (isTrace 0 2 5))))))))))).toDefinable

private theorem exists_code {D e p : ZFSet.{u}} (heM : e ∈ M)
    (he : IsInjection D (TransitiveModel.powersetIn M (aleph2In M)) e)
    (hpM : p ∈ M) (hpD : dom p ⊆ D) (hpSmall : SmallIn M (dom p)) (hp : IsFunction p) :
    ∃ c ∈ Codes M, Encodes M D e p c := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hd := dom_mem hpM
  have heFn := isFunction_of_isFunc he.1
  have hsub : ∀ X ∈ ran e, X ⊆ aleph2In M := by
    intro X hX
    obtain ⟨x, hx⟩ := mem_ran.mp hX
    exact ((TransitiveModel.mem_powersetIn h2).mp (ZFSet.pair_mem_prod.mp (he.1.1 hx)).2).2
  let r := restrict e (dom p)
  have hrM : r ∈ M := restrict_mem heM hd
  have hrD : dom r = dom p := by
    rw [show dom r = dom e ∩ dom p from dom_restrict, dom_eq_of_isFunc he.1]
    exact ZFSet.ext fun x =>
      ⟨fun hx => (ZFSet.mem_inter.mp hx).2, fun hx => ZFSet.mem_inter.mpr ⟨hpD hx, hx⟩⟩
  have hrS := hasInjectionIn_ran_of_func (dom_mem hrM) hrM
    (isFunction_restrict (a := dom p) heFn).isFunc_dom_ran
  change HasInjectionIn M (ran r) (dom r) at hrS
  rw [hrD] at hrS
  have hrSub : ran r ⊆ ran e := fun X hX => by
    obtain ⟨x, hx⟩ := mem_ran.mp hX
    exact mem_ran.mpr ⟨x, (pair_mem_restrict.mp hx).1⟩
  obtain ⟨δ, hδ, hdist⟩ := exists_cutoff_small (ran_mem hrM)
    (hasInjectionIn_trans (ran_mem hrM) hd aleph1In_mem hrS hpSmall) (fun X hX => hsub X (hrSub hX))
  have hδM := hT h2 hδ
  let R := fun Z x => ∃ X ∈ ran e, ZFSet.pair x X ∈ e ∧ Z = X ∩ δ
  have hR : Definable2 M R :=
    (Delta0Pred.bex_const hT (ran_mem heM)
      ((Delta0Pred.pair_mem_const hT hN heM 2 0).and ((isTrace 2 1 0).spec hδM))).toDefinable
  let E := ZFSet.sep (fun Z => ∃ x ∈ dom p, ZFSet.pair x ∅ ∈ p ∧ R Z x)
    (smallSubsetsIn M (aleph2In M))
  have hEM : E ∈ M := by
    refine TransitiveModel.sep_mem_of_definable ?_ (smallSubsetsIn_mem h2)
    exact DefinablePred.bex_const hT hd
      (((Delta0Pred.pair_mem_const hT hN hpM 1 0).spec
        (TransitiveModel.empty_mem M)).toDefinable.and
        (DefinablePred.reindex hR (fun | 0 => 1 | _ => 0)))
  have hEd : HasInjectionIn M E (dom p) := by
    refine hasInjectionIn_of_uniqueCode hEM hd hR ?_ ?_
    · intro Z hZ
      obtain ⟨_, x, hx, _, hr⟩ := ZFSet.mem_sep.mp hZ
      exact ⟨x, hx, hr⟩
    · rintro _ _ _ _ x _ ⟨X, _, hx, rfl⟩ ⟨Y, _, hy, rfl⟩
      rw [heFn.2 _ _ _ hx hy]
  have hE : E ∈ smallSubsetsIn M (smallSubsetsIn M (aleph2In M)) :=
    (mem_smallSubsetsIn (smallSubsetsIn_mem h2)).mpr
      ⟨hEM, ZFSet.sep_subset, hasInjectionIn_trans hEM hd aleph1In_mem hEd hpSmall⟩
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hδ, hE⟩, δ, hδ, E, hE, rfl,
    fun x hx X hX hxX b _ hxb => ?_⟩
  have hxd := mem_dom.mpr ⟨b, hxb⟩
  constructor
  · rintro rfl
    have hXM := hT (ran_mem heM) hX
    have hZM := TransitiveModel.inter_mem hXM hδM
    have hZ : X ∩ δ ∈ smallSubsetsIn M (aleph2In M) :=
      (mem_smallSubsetsIn h2).mpr ⟨hZM, fun _ hz => hsub X hX (ZFSet.mem_inter.mp hz).1,
        smallIn_of_subset hZM hδM (fun _ hz => (ZFSet.mem_inter.mp hz).2)
          (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hδ)⟩
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hZ, x, hxd, hxb, X, hX, hxX, rfl⟩, rfl⟩
  · rintro ⟨Z, hZ, hZX⟩
    obtain ⟨_, y, hyd, hy0, Y, _, hyY, hZY⟩ := ZFSet.mem_sep.mp hZ
    have heq := hdist X (mem_ran.mpr ⟨x, pair_mem_restrict.mpr ⟨hxX, hxd⟩⟩)
      Y (mem_ran.mpr ⟨y, pair_mem_restrict.mpr ⟨hyY, hyd⟩⟩) (hZX.symm.trans hZY)
    subst Y
    have hxy := he.2 x hx y (hpD hyd) X (ZFSet.pair_mem_prod.mp (he.1.1 hxX)).2 hxX hyY
    subst y
    exact hp.2 _ _ _ hxb hy0

private theorem eq_bit {b b' : ZFSet.{u}} (hb : b ∈ zfNat 2) (hb' : b' ∈ zfNat 2)
    (he : b = ∅ ↔ b' = ∅) : b = b' := by
  have h : ∀ x ∈ zfNat.{u} 2, x = ∅ ∨ x = zfNat 1 := by
    intro x hx
    change x ∈ insert (zfNat.{u} 1) (insert (∅ : ZFSet.{u}) ∅) at hx
    simp only [ZFSet.mem_insert_iff, ZFSet.notMem_empty, or_false] at hx
    exact hx.symm
  rcases h b hb with h₀ | h₁
  · exact h₀.trans (he.mp h₀).symm
  rcases h b' hb' with h₀ | h₁'
  · exact (he.mpr h₀).trans h₀.symm
  exact h₁.trans h₁'.symm

/-- Under 2^ℵ₁ = ℵ₂ any antichain of Add(ω₂, κ) has size at most ℵ₂. -/
theorem addOmega2Poset_hasKappaCC_of_power (hpower : PowerOneLeTwoIn M)
    {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    HasKappaCC M (addOmega2Poset M κ hκM) (cardSuccIn M (aleph2In M)) := by
  have hT := TransitiveModel.trans (M := M)
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have h3 := cardSuccIn_mem h2
  have h23 := mem_cardSuccIn_of_isOrdinal h2 isOrdinal_aleph2In
  intro A hA hAnti
  refine ⟨_, h23, ?_⟩
  by_contra hno
  obtain ⟨f, hfM, hf⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hA h2 hno
  let B := ran f
  have hBM : B ∈ M := ran_mem hfM
  have hBA : B ⊆ A := fun p hp => by
    obtain ⟨x, hx⟩ := mem_ran.mp hp
    exact (ZFSet.pair_mem_prod.mp (hf.1.1 hx)).2
  let D := dom (ZFSet.sUnion B)
  have hDM : D ∈ M := dom_mem (TransitiveModel.sUnion_mem hBM)
  have h3C := isCardinalIn_cardSuccIn h2
  have h13 : aleph1In M ⊆ cardSuccIn M (aleph2In M) :=
    fun _ hx => h3C.1.isTransitive _ h23
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hx)
  have hD3 : HasInjectionIn M D (cardSuccIn M (aleph2In M)) :=
    hasInjectionIn_dom_sUnion h3 h3C (omega_subset_alephNatIn 3) hBM
      (hasInjectionIn_ran_of_func h3 hfM hf.1) (fun p hp =>
        hasInjectionIn_trans (dom_mem (hT hBM hp)) h1 h3
          ((mem_addOmega2Poset_P hκM).mp (hAnti.1 (hBA hp))).2.2.2
          (hasInjectionIn_of_subset h1 h13))
  obtain ⟨e, heM, he⟩ := hasInjectionIn_trans hDM h3 (TransitiveModel.powersetIn_mem h2) hD3
    (hasInjectionIn_cardSuccIn_powersetIn h2)
  have hsub : ∀ p ∈ B, dom p ⊆ D := by
    intro p hp x hx
    obtain ⟨b, hb⟩ := mem_dom.mp hx
    exact mem_dom.mpr ⟨b, ZFSet.mem_sUnion.mpr ⟨p, hp, hb⟩⟩
  have hBC : HasInjectionIn M B (Codes M) := by
    refine hasInjectionIn_of_uniqueCode hBM codes_mem (encodes_def hDM heM) ?_ ?_
    · intro p hp
      obtain ⟨hpM, _, hfn, hs⟩ := (mem_addOmega2Poset_P hκM).mp (hAnti.1 (hBA hp))
      exact exists_code heM he hpM (hsub p hp) hs hfn
    · rintro p hp q hq _ _ ⟨δ, _, E, _, rfl, hpc⟩ ⟨_, _, _, _, heq, hqc⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      by_contra hpq
      have hpP := hAnti.1 (hBA hp)
      have hqP := hAnti.1 (hBA hq)
      refine hAnti.2 p (hBA hp) q (hBA hq) hpq
        (addOmega2Poset_union_compat hκM hpP hqP (fun x b b' hxb hxb' => ?_))
      have hx := hsub p hp (mem_dom.mpr ⟨b, hxb⟩)
      obtain ⟨X, hxX, _⟩ := he.1.2 x hx
      have hX := mem_ran.mpr ⟨x, hxX⟩
      have hb := (ZFSet.pair_mem_prod.mp (((mem_addOmega2Poset_P hκM).mp hpP).2.1 hxb)).2
      have hb' := (ZFSet.pair_mem_prod.mp (((mem_addOmega2Poset_P hκM).mp hqP).2.1 hxb')).2
      exact eq_bit hb hb'
        ((hpc x hx X hX hxX b hb hxb).trans (hqc x hx X hX hxX b' hb' hxb').symm)
  have hf' : IsInjection (cardSuccIn M (aleph2In M)) B f := by
    refine ⟨⟨?_, hf.1.2⟩, fun x hx y hy z hz => hf.2 x hx y hy z (hBA hz)⟩
    intro pr hpr
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1.1 hpr)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hpr⟩⟩
  exact not_hasInjectionIn_cardSuccIn h2 (hasInjectionIn_trans h3 hBM h2 ⟨f, hfM, hf'⟩
    (hasInjectionIn_trans hBM codes_mem h2 hBC (codes_bound hpower)))

theorem addOmega2Poset_hasKappaCC (hGCH : GCHIn M) {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    HasKappaCC M (addOmega2Poset M κ hκM) (cardSuccIn M (aleph2In M)) :=
  addOmega2Poset_hasKappaCC_of_power (powerOneLeTwoIn_of_gch hGCH) hκM

assert_standard_axioms addOmega2Poset_hasKappaCC_of_power
assert_standard_axioms addOmega2Poset_hasKappaCC

end TopologyByExample.Forcing
