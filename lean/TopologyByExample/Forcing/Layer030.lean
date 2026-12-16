/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Examples.ModelProfiles
public import TopologyByExample.Forcing.Layer008
public import TopologyByExample.Forcing.Layer029

/-!
# `TopologyByExample.Forcing.Layer030`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Examples.LargePowerPeakCC
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularCopy
section _Consolidated_002

/-!
# Copying prescribed bits between aligned tuples

Keep all prescribed ones and copy each one at a level below δ to the
corresponding vertex in the opposite tuple. At level δ give value one to
the right tuple alone. The alignment conditions ensure that no prescribed
zero becomes one, that the corresponding vertices agree below δ, and that
distinct corresponding vertices split at δ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {n x y p q s δ : ZFSet.{u}}

/-- A prescribed one on the right gives a one on the left. -/
def CopyBit (n x y s δ z : ZFSet.{u}) : Prop :=
  ∃ i ∈ n, ∃ γ ∈ δ, z = ZFSet.pair (apply x i) γ ∧
    ZFSet.pair (ZFSet.pair (apply y i) γ) (zfNat 1) ∈ s

/-- The new assignment of ones, with special treatment at δ. -/
def MarkBit (n x y s δ z : ZFSet.{u}) : Prop :=
  ZFSet.pair z (zfNat 1) ∈ s ∨ z ∈ ZFSet.prod (ran y) {δ} ∨
    CopyBit n x y s δ z ∨ CopyBit n y x s δ z

theorem definable_copyBit {M : Set ZFSet.{u}} [TransitiveModel M] {A : ZFSet.{u}}
    (hn : n ∈ M) (hx : x ∈ M) (hy : y ∈ M) (hs : s ∈ M) (hd : δ ∈ M)
    (fx : ZFSet.IsFunc n A x) (fy : ZFSet.IsFunc n A y) : Definable1 M (CopyBit n x y s δ) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have hw := ht TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have heq : DefinablePred M (fun ρ ↦ ∃ i ∈ n, ∃ γ ∈ δ, ∃ a ∈ M, ∃ b ∈ M, ∃ t ∈ M,
      ZFSet.pair i a ∈ x ∧ ZFSet.pair i b ∈ y ∧ ρ 0 = ZFSet.pair a γ ∧
      t = ZFSet.pair b γ ∧ ZFSet.pair t (zfNat 1) ∈ s) :=
    DefinablePred.bex_const ht hn (DefinablePred.bex_const ht hd
      (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
        ((Delta0Pred.pair_mem_const ht he hx 4 2).toDefinable.and
          ((Delta0Pred.pair_mem_const ht he hy 4 1).toDefinable.and
            ((Delta0Pred.isPair ht he 2 3 5).toDefinable.and
              ((Delta0Pred.isPair ht he 1 3 0).toDefinable.and
                ((Delta0Pred.pair_mem_const ht he hs 1 0).spec hw).toDefinable))))))))
  refine heq.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨i, hi, γ, hγ, a, _, b, _, t, _, ha, hb, h, rfl, hm⟩
    refine ⟨i, hi, γ, hγ, ?_⟩
    rw [apply_eq_of_mem (isFunction_of_isFunc fx) ha, apply_eq_of_mem (isFunction_of_isFunc fy) hb]
    exact ⟨h, hm⟩
  · rintro ⟨i, hi, γ, hγ, h, hm⟩
    have hix : i ∈ dom x := (dom_eq_of_isFunc fx).symm ▸ hi
    have hiy : i ∈ dom y := (dom_eq_of_isFunc fy).symm ▸ hi
    have hxm := apply_mem hx (ht hn hi)
    have hym := apply_mem hy (ht hn hi)
    exact ⟨i, hi, γ, hγ, _, hxm, _, hym, _, TransitiveModel.pair_mem hym (ht hd hγ),
      pair_apply_mem (isFunction_of_isFunc fx) hix, pair_apply_mem (isFunction_of_isFunc fy) hiy,
      h, rfl, hm⟩

theorem definable_markBit {M : Set ZFSet.{u}} [TransitiveModel M] {A : ZFSet.{u}}
    (hn : n ∈ M) (hx : x ∈ M) (hy : y ∈ M) (hs : s ∈ M) (hd : δ ∈ M)
    (fx : ZFSet.IsFunc n A x) (fy : ZFSet.IsFunc n A y) : Definable1 M (MarkBit n x y s δ) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have hw := ht TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have hp := TransitiveModel.prod_mem (ran_mem hy) (TransitiveModel.singleton_mem hd)
  exact ((Delta0Pred.pair_mem_const ht he hs 1 0).spec hw).toDefinable.or
    ((Delta0Pred.mem_const hp 0).toDefinable.or
      ((definable_copyBit hn hx hy hs hd fx fy).or (definable_copyBit hn hy hx hs hd fy fx)))

/-- The prescribed values at corresponding slots are consistent. -/
def AgreesOnSlots (n x y s : ZFSet.{u}) : Prop :=
  ∀ i ∈ n, ∀ γ b c, ZFSet.pair (ZFSet.pair (apply x i) γ) b ∈ s →
    ZFSet.pair (ZFSet.pair (apply y i) γ) c ∈ s → b = c

theorem Aligned.agreesOnSlots (h : Aligned n x y p q) (hf : IsFunction (p ∪ q)) :
    AgreesOnSlots n x y (p ∪ q) := by
  intro i hi γ b c hb hc
  by_cases he : apply x i = apply y i
  · rw [he] at hb
    exact hf.2 _ _ _ hb hc
  have hx : ZFSet.pair (ZFSet.pair (apply x i) γ) b ∈ p := by
    rcases ZFSet.mem_union.mp hb with hb | hb
    · exact hb
    exact (h.left i hi he (ZFSet.mem_union.mpr (Or.inr
      (mem_dom.mpr ⟨γ, mem_dom.mpr ⟨b, hb⟩⟩)))).elim
  have hy : ZFSet.pair (ZFSet.pair (apply y i) γ) c ∈ q := by
    rcases ZFSet.mem_union.mp hc with hc | hc
    · exact (h.right i hi he (ZFSet.mem_union.mpr (Or.inr
        (mem_dom.mpr ⟨γ, mem_dom.mpr ⟨c, hc⟩⟩)))).elim
    exact hc
  exact h.bits _ hi _ _ _ hx hy

theorem markBit_preserves (hf : IsFunction s) (ha : AgreesOnSlots n x y s)
    (hd : δ ∉ ran (dom s)) {z b : ZFSet.{u}} (hb : ZFSet.pair z b ∈ s) :
    b = zfNat 1 ↔ MarkBit n x y s δ z := by
  constructor
  · exact fun he ↦ Or.inl (he ▸ hb)
  rintro (h | h | h | h)
  · exact hf.2 _ _ _ hb h
  · obtain ⟨a, _, γ, hγ, rfl⟩ := ZFSet.mem_prod.mp h
    obtain rfl := ZFSet.mem_singleton.mp hγ
    exact (hd (mem_ran.mpr ⟨a, mem_dom.mpr ⟨b, hb⟩⟩)).elim
  · obtain ⟨i, hi, γ, _, rfl, h⟩ := h
    exact ha i hi γ _ _ hb h
  · obtain ⟨i, hi, γ, _, rfl, h⟩ := h
    exact (ha i hi γ _ _ h hb).symm

theorem tuple_mem_ran {A i : ZFSet.{u}} (fx : ZFSet.IsFunc n A x) (hi : i ∈ n) :
    apply x i ∈ ran x :=
  mem_ran.mpr ⟨i, pair_apply_mem (isFunction_of_isFunc fx) ((dom_eq_of_isFunc fx).symm ▸ hi)⟩

theorem Aligned.markBit_below {A i γ : ZFSet.{u}} (h : Aligned n x y p q)
    (fx : ZFSet.IsFunc n A x) (fy : ZFSet.IsFunc n A y)
    (hi : i ∈ n) (hne : apply x i ≠ apply y i) (hγ : γ ∈ δ) :
    MarkBit n x y s δ (ZFSet.pair (apply x i) γ) ↔
      MarkBit n x y s δ (ZFSet.pair (apply y i) γ) := by
  have hx := h.left i hi hne
  have hy := h.right i hi hne
  have hne' : γ ≠ δ := fun he ↦ ZFSet.mem_irrefl δ (he ▸ hγ)
  constructor
  · rintro (h | h | ha | hb)
    · exact Or.inr (Or.inr (Or.inr ⟨i, hi, γ, hγ, rfl, h⟩))
    · exact (hne' (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h).2)).elim
    · obtain ⟨j, hj, k, _, he, hb⟩ := ha
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      rw [(h.pattern i hi j hj).mp he']
      exact Or.inl hb
    · obtain ⟨j, hj, k, _, he, _⟩ := hb
      exact (hx (ZFSet.mem_union.mpr (Or.inl
        ((ZFSet.pair_inj.mp he).1.symm ▸ tuple_mem_ran fy hj)))).elim
  · rintro (h | h | ha | hb)
    · exact Or.inr (Or.inr (Or.inl ⟨i, hi, γ, hγ, rfl, h⟩))
    · exact (hne' (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h).2)).elim
    · obtain ⟨j, hj, k, _, he, _⟩ := ha
      exact (hy (ZFSet.mem_union.mpr (Or.inl
        ((ZFSet.pair_inj.mp he).1.symm ▸ tuple_mem_ran fx hj)))).elim
    · obtain ⟨j, hj, k, _, he, ha⟩ := hb
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      rw [(h.pattern i hi j hj).mpr he']
      exact Or.inl ha

theorem Aligned.markBit_split {A i : ZFSet.{u}} (h : Aligned n x y p q)
    (fy : ZFSet.IsFunc n A y) (hi : i ∈ n) (hne : apply x i ≠ apply y i)
    (hd : δ ∉ ran (dom s)) :
    ¬ (MarkBit n x y s δ (ZFSet.pair (apply x i) δ) ↔
      MarkBit n x y s δ (ZFSet.pair (apply y i) δ)) := by
  intro he
  have hr : MarkBit n x y s δ (ZFSet.pair (apply y i) δ) :=
    Or.inr (Or.inl (ZFSet.pair_mem_prod.mpr ⟨tuple_mem_ran fy hi, ZFSet.mem_singleton.mpr rfl⟩))
  rcases he.mpr hr with h₁ | h₂ | h₃ | h₄
  · exact hd (mem_ran.mpr ⟨_, mem_dom.mpr ⟨_, h₁⟩⟩)
  · exact h.left i hi hne (ZFSet.mem_union.mpr (Or.inl (ZFSet.pair_mem_prod.mp h₂).1))
  · obtain ⟨_, _, k, hk, he, _⟩ := h₃
    exact ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp he).2.symm ▸ hk)
  · obtain ⟨_, _, k, hk, he, _⟩ := h₄
    exact ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp he).2.symm ▸ hk)

assert_standard_axioms Aligned.markBit_below

end TopologyByExample.Forcing.Singular

end
end _Consolidated_002

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularSupport
section _Consolidated_003

/-!
# Countable supports and prescribed bits

Countable sets of ordered pairs have countable projections. A definable
bit pattern on a countable set of indices gives a forcing condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem isCountableIn_ran_of_tuple {n A x : ZFSet.{u}} (hn : n ∈ ZFSet.omega)
    (ha : A ∈ M) (hx : x ∈ TransitiveModel.funsIn M n A) : IsCountableIn M (ran x) := by
  have hm := TransitiveModel.trans (M := M) TransitiveModel.omega_mem hn
  obtain ⟨hxm, hf⟩ := (TransitiveModel.mem_funsIn hm ha).mp hx
  refine isCountableIn_of_hasSurjectionIn (ran_mem hxm) hm
    ⟨x, hxm, (isFunction_of_isFunc hf).isFunc_dom_ran |> fun h ↦ ?_, ?_⟩
    (isCountableIn_of_mem_aleph1In (omega_subset_aleph1In hn))
  · rwa [dom_eq_of_isFunc hf] at h
  · intro y hy
    obtain ⟨i, hi⟩ := mem_ran.mp hy
    exact ⟨i, (ZFSet.pair_mem_prod.mp (hf.1 hi)).1, hi⟩

theorem isCountableIn_fields {s A B : ZFSet.{u}} (hs : s ∈ M) (hsb : s ⊆ ZFSet.prod A B)
    (hc : IsCountableIn M s) : IsCountableIn M (dom s) ∧ IsCountableIn M (ran s) := by
  have ht := TransitiveModel.trans (M := M)
  have hu := TransitiveModel.sUnion_mem hs
  have huu := TransitiveModel.sUnion_mem hu
  have huc : IsCountableIn M (ZFSet.sUnion s) := by
    refine isCountableIn_sUnion_of_isCountableIn hs hc (fun z hz ↦ ?_)
    obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsb hz)
    exact isCountableIn_upair (ht hu (ZFSet.mem_sUnion.mpr
      ⟨_, hz, ZFSet.mem_pair.mpr (Or.inl rfl)⟩)) (ht hu (ZFSet.mem_sUnion.mpr
      ⟨_, hz, ZFSet.mem_pair.mpr (Or.inr rfl)⟩))
  have hc' : IsCountableIn M (ZFSet.sUnion (ZFSet.sUnion s)) := by
    refine isCountableIn_sUnion_of_isCountableIn hu huc (fun u h ↦ ?_)
    obtain ⟨z, hz, huz⟩ := ZFSet.mem_sUnion.mp h
    obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsb hz)
    have ha := ht huu (fst_mem_sUnion_sUnion hz)
    rcases ZFSet.mem_pair.mp huz with rfl | rfl
    · exact isCountableIn_singleton ha
    · exact isCountableIn_upair ha (ht huu (snd_mem_sUnion_sUnion hz))
  exact ⟨isCountableIn_of_subset (dom_mem hs) huu
    (fun _ h ↦ fst_mem_sUnion_sUnion (mem_dom.mp h).choose_spec) hc',
    isCountableIn_of_subset (ran_mem hs) huu
    (fun _ h ↦ snd_mem_sUnion_sUnion (mem_ran.mp h).choose_spec) hc'⟩

theorem bit_eq {b c : ZFSet.{u}} (hb : b ∈ zfNat 2) (hc : c ∈ zfNat 2)
    (h : b = zfNat 1 ↔ c = zfNat 1) : b = c := by
  have h01 (x : ZFSet.{u}) (hx : x ∈ zfNat 2) : x = zfNat 1 ∨ x = zfNat 0 := by
    rcases ZFSet.mem_insert_iff.mp hx with he | he
    · exact Or.inl he
    · exact Or.inr (ZFSet.mem_singleton.mp he)
  rcases h01 b hb with rfl | he
  · exact (h.mp rfl).symm
  · rcases h01 c hc with rfl | rfl
    · exact h.mpr rfl
    · exact he

theorem exists_bits {A T : ZFSet.{u}} (ha : A ∈ M) (ht : T ∈ M)
    (hs : T ⊆ ZFSet.prod A (aleph1In M)) (hc : IsCountableIn M T)
    {f : ZFSet.{u} → Prop} (hd : Definable1 M f) :
    ∃ p ∈ (addOmega1Poset M A ha).P, dom p = T ∧ ∀ z ∈ T, ∀ b ∈ zfNat 2,
      (ZFSet.pair z b ∈ p ↔ (b = zfNat 1 ↔ f z)) := by
  have htr := TransitiveModel.trans (M := M)
  have h1 := htr TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have h2 := htr TransitiveModel.omega_mem (zfNat_mem_omega 2)
  let p := ZFSet.sep (fun w ↦ ∃ z ∈ T, ∃ b ∈ zfNat 2, w = ZFSet.pair z b ∧
    (b = zfNat 1 ↔ f z)) (ZFSet.prod T (zfNat 2))
  have hp : p ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const htr ht (DefinablePred.bex_const htr h2
      ((Delta0Pred.isPair htr TransitiveModel.nonempty 1 0 2).toDefinable.and
        ((DefinablePred.eq_const h1 0).iff (hd.reindex (fun _ ↦ 1)))))).of_iff
        fun _ _ ↦ by simp only [envCons_zero, envCons_succ, Function.comp_apply])
    (TransitiveModel.prod_mem ht h2)
  have hm {z b} : ZFSet.pair z b ∈ p ↔
      z ∈ T ∧ b ∈ zfNat 2 ∧ (b = zfNat 1 ↔ f z) := by
    constructor
    · intro h
      obtain ⟨_, _, hz, _, hb, he, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hz, hb, h⟩
    · rintro ⟨hz, hb, h⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hb⟩, _, hz, _, hb, rfl, h⟩
  have he : dom p = T := by
    ext z
    rw [mem_dom]
    constructor
    · rintro ⟨b, h⟩
      exact (hm.mp h).1
    · intro hz
      by_cases h : f z
      · exact ⟨_, hm.mpr ⟨hz, zfNat_mem_iff.mpr (show 1 < 2 by decide), iff_of_true rfl h⟩⟩
      · exact ⟨_, hm.mpr ⟨hz, zfNat_mem_iff.mpr (show 0 < 2 by decide),
          iff_of_false (fun e ↦ (Nat.zero_ne_one (zfNat_injective e))) h⟩⟩
  refine ⟨p, (mem_addOmega1Poset_P ha).mpr ⟨hp, ?_, ⟨?_, ?_⟩, he.symm ▸ hc⟩,
    he, fun _ hz _ hb ↦ ⟨fun h ↦ (hm.mp h).2.2, fun h ↦ hm.mpr ⟨hz, hb, h⟩⟩⟩
  · intro w hw
    obtain ⟨z, hz, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hw).1
    exact ZFSet.pair_mem_prod.mpr ⟨hs hz, hb⟩
  · intro w hw
    obtain ⟨z, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hw).1
    exact ⟨z, b, rfl⟩
  · intro z b c hb hc
    exact bit_eq (hm.mp hb).2.1 (hm.mp hc).2.1 ((hm.mp hb).2.2.trans (hm.mp hc).2.2.symm)

end TopologyByExample.Forcing.Singular

end
end _Consolidated_003

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.Density
section _Consolidated_004

/-!
# Density of the poset of initial segments

Below any condition there is a condition whose top is at least any given `δ < ω₂^M`. The proof is
by induction on `δ`. At successor stages the one-point extension is used. At a limit stage `δ`
there is, in `M`, a surjection `g : ω₁ → δ`; the chain builder is run with the property
`g ξ ⊆ top y`, and the canonical bound of the chain has top at least `δ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section Density

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem ord_mem_zfSucc_of_subset {a b : ZFSet.{u}} (ha : ZFSet.IsOrdinal a)
    (hb : ZFSet.IsOrdinal b) (h : a ⊆ b) : a ∈ zfSucc b := by
  rw [mem_zfSucc]
  rcases ZFSet.IsOrdinal.mem_trichotomous ha hb with h1 | h1 | h1
  · exact Or.inr h1
  · exact Or.inl h1
  · exact (ZFSet.mem_irrefl _ (h h1)).elim

theorem sqPoset_dense_top : ∀ δ : ZFSet.{u}, δ ∈ aleph2In M → ∀ p ∈ sqCondSet M,
    ∃ q ∈ sqCondSet M, p ⊆ q ∧ δ ⊆ sqTop q := by
  intro δ
  induction δ using ZFSet.inductionOn with
  | _ δ ih =>
  intro hδ p hp
  have hδo : ZFSet.IsOrdinal δ := (isOrdinal_aleph2In (M := M)).mem hδ
  have hsub : ∀ y ∈ δ, y ∈ aleph2In M := fun y hy =>
    (isOrdinal_aleph2In (M := M)).isTransitive _ hδ hy
  rcases ordinal_cases hδo with h0 | ⟨γ, hs⟩ | hl
  · exact ⟨p, hp, fun _ h => h, by rw [h0]; exact fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  · have hγ : γ ∈ δ := by rw [hs]; exact mem_zfSucc_self γ
    obtain ⟨q₁, hq₁, hpq₁, hγq₁⟩ := ih γ hγ (hsub γ hγ) p hp
    obtain ⟨hq₁M, hq₁C⟩ := mem_sqCondSet_iff.mp hq₁
    obtain ⟨hC, hM', hsub', htop⟩ := isSqCond_sqExt hq₁C hq₁M
    refine ⟨sqExt q₁, mem_sqCondSet_iff.mpr ⟨hM', hC⟩, hpq₁.trans hsub', ?_⟩
    rw [htop, hs]
    intro z hz
    rcases mem_zfSucc.mp hz with rfl | hz
    · exact ord_mem_zfSucc_of_subset ((isOrdinal_aleph2In (M := M)).mem (hsub _ hγ))
        hq₁C.isOrdinal_top hγq₁
    · exact mem_zfSucc.mpr (Or.inr (hγq₁ hz))
  · have hδM : δ ∈ M := TransitiveModel.trans aleph2In_mem hδ
    have h0δ : (∅ : ZFSet.{u}) ∈ δ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hδo with h | h | h
      · exact h
      · exact (hl.2.1 h.symm).elim
      · exact (ZFSet.notMem_empty _ h).elim
    obtain ⟨g, hgM, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn hδM aleph1In_mem h0δ
      (hasInjectionIn_of_mem_cardSuccIn (M := M) aleph1In_mem hδ)
    let Good : ZFSet.{u} → ZFSet.{u} → Prop := fun ξ y =>
      ∀ w ∈ M, ZFSet.pair ξ w ∈ g → ∀ z ∈ M, TopRel M y z → w ⊆ z
    have hGoodDef : Definable2 M Good := by
      have hT := TransitiveModel.trans (M := M)
      have hNe := TransitiveModel.nonempty (M := M)
      exact (DefinablePred.all ((Delta0Pred.pair_mem_const hT hNe hgM 1 0).toDefinable.imp
        (DefinablePred.all ((definablePred_topRel 3 0).imp
          (Delta0Pred.subset hT hNe 1 0).toDefinable)))).of_iff fun _ _ => by
        simp only [Good, envCons_zero, envCons_succ]
    have hGoodEx : ∀ ξ ∈ aleph1In M, ∀ y₀ ∈ sqCondSet M, p ⊆ y₀ →
        ∃ y ∈ sqCondSet M, y₀ ⊆ y ∧ Good ξ y := by
      intro ξ hξ y₀ hy₀ _
      obtain ⟨w, hw, huniq⟩ := hgSurj.1.2 ξ hξ
      have hwδ : w ∈ δ := (ZFSet.pair_mem_prod.mp (hgSurj.1.1 hw)).2
      obtain ⟨y, hy, hy₀y, hwy⟩ := ih w hwδ (hsub w hwδ) y₀ hy₀
      refine ⟨y, hy, hy₀y, fun w' _ hw' z _ hz => ?_⟩
      have hww : w' = w := huniq w' hw'
      rw [hww, (topRel_iff (mem_sqCondSet_iff.mp hy).2).mp hz]
      exact hwy
    obtain ⟨c, t, D, hpc, hcGood⟩ := exists_omega1_chain hp hGoodDef hGoodEx
    obtain ⟨q, hq, hsubq, htop⟩ := D.exists_bound
    have h0ω₁ : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In (zfNat_mem_omega 0)
    refine ⟨q, hq, (hpc ∅ h0ω₁).trans (hsubq ∅ h0ω₁), ?_⟩
    intro γ hγ
    rw [htop]
    obtain ⟨ξ, hξ, hξγ⟩ := hgSurj.2 γ hγ
    have hcξ := (chain_cond D.c_func hξ).2
    have hγt : γ ⊆ apply t ξ := by
      have := hcGood ξ hξ γ (TransitiveModel.trans hδM hγ) hξγ (apply t ξ)
        (TransitiveModel.trans aleph2In_mem (D.t_mem_aleph2 hξ))
        ((topRel_iff hcξ).mpr (D.t_eq ξ hξ))
      exact this
    have := ord_mem_zfSucc_of_subset (hδo.mem hγ) (D.t_ordinal hξ) hγt
    rcases mem_zfSucc.mp this with rfl | h
    · exact D.t_mem_sup hξ
    · exact D.mem_sup.mpr ⟨ξ, hξ, h⟩

end Density

end TopologyByExample.Forcing

end
end _Consolidated_004

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.Preservation
section _Consolidated_005

/-!
# Preservation of `ω₁` and `ω₂` by the poset of initial segments

The poset `sqPoset M` adds no new functions from `ω₁^M` to a set of `M` (the chain builder decides
all the values of a name along an `ω₁`-chain, and the canonical bound of the chain decides the
function). Consequently it preserves `ω₁` and `ω₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section Preservation

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem sqPoset_le_of_subset {q p : ZFSet.{u}} (hq : q ∈ sqCondSet M) (hp : p ∈ sqCondSet M)
    (h : p ⊆ q) : (sqPoset M).Le q p :=
  le_sqPoset_iff.mpr ⟨hq, hp, h⟩

theorem subset_of_sqPoset_le {q p : ZFSet.{u}} (h : (sqPoset M).Le q p) : p ⊆ q :=
  (le_sqPoset_iff.mp h).2.2

end Preservation

/-- **No new functions `ω₁ → A`.** The poset `sqPoset M` adds no new functions from `ω₁^M` to a
set `A ∈ M`. -/
theorem sqPoset_no_new_funs (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sqPoset M.carrier) G) {A f : ZFSet.{u}} (hAM : A ∈ M.carrier)
    (hfMG : f ∈ (M.extend (sqPoset M.carrier) hG).carrier)
    (hfFunc : ZFSet.IsFunc (aleph1In M.carrier) A f) : f ∈ M.carrier := by
  let poset := sqPoset M.carrier
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hκM : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hfMG' : f ∈ MG := hfMG
  obtain ⟨τ, hτM, hτName, hvalτ⟩ := hfMG
  -- Find `p₀ ∈ G` forcing `IsFunc ω₁ A τ`.
  have hP0 : ∃ p₀ ∈ G, ∀ {G' : Set ZFSet.{u}}, IsGeneric poset G' → p₀ ∈ G' →
      ZFSet.IsFunc (aleph1In M.carrier) A (val G' τ) := by
    let φ : ZFFormula := isFunc 0 1 2
    let σ : ℕ → ZFSet.{u} := fun
      | 0 => check poset.one (aleph1In M.carrier)
      | 1 => check poset.one A
      | 2 => τ
      | _ => ∅
    have hσM : ∀ i, σ i ∈ M.carrier := fun i => by
      rcases i with _ | _ | _ | _ <;>
        first | exact check_mem poset.one_mem hκM | exact check_mem poset.one_mem hAM
              | exact hτM | exact TransitiveModel.empty_mem M.carrier
    have hσName : ∀ i, IsName poset.P (σ i) := fun i => by
      rcases i with _ | _ | _ | _ <;>
        first | exact isName_check poset.one_mem_P _ | exact hτName | exact isName_empty poset.P
    have hEval : Realize MG φ (val G ∘ σ) := by
      have h0 : (val G ∘ σ) 0 = aleph1In M.carrier := by
        simp only [Function.comp_apply, σ]; exact val_check hG.one_mem _
      have h1 : (val G ∘ σ) 1 = A := by
        simp only [Function.comp_apply, σ]; exact val_check hG.one_mem A
      have h2 : (val G ∘ σ) 2 = f := by simp only [Function.comp_apply, σ, hvalτ]
      rw [realize_isFunc (TransitiveModel.trans (M := MG))
        (h0 ▸ hSub hκM) (h1 ▸ hSub hAM) (h2 ▸ hfMG'), h0, h1, h2]
      exact hfFunc
    obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φ hσM hσName).mp hEval
    refine ⟨p₀, hp₀G, fun {G'} hG' hp₀G' => ?_⟩
    have hEval' : Realize (M.extend poset hG').carrier φ (val G' ∘ σ) :=
      (truth_lemma hG' φ hσM hσName).mpr ⟨p₀, hp₀G', hp₀F⟩
    have : TransitiveModel (M.extend poset hG').carrier := (M.extend poset hG').model
    have hSub' : M.carrier ⊆ (M.extend poset hG').carrier :=
      subset_genericExtension poset hG'.one_mem
    have hτG' : val G' τ ∈ (M.extend poset hG').carrier := ⟨τ, hτM, hτName, rfl⟩
    have h0' : (val G' ∘ σ) 0 = aleph1In M.carrier := by
      simp only [Function.comp_apply, σ]; exact val_check hG'.one_mem _
    have h1' : (val G' ∘ σ) 1 = A := by
      simp only [Function.comp_apply, σ]; exact val_check hG'.one_mem A
    have h2' : (val G' ∘ σ) 2 = val G' τ := rfl
    rw [realize_isFunc (TransitiveModel.trans (M := (M.extend poset hG').carrier))
      (h0' ▸ hSub' hκM) (h1' ▸ hSub' hAM) (h2' ▸ hτG'), h0', h1', h2'] at hEval'
    exact hEval'
  obtain ⟨p₀, hp₀G, hp₀Func⟩ := hP0
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := hT poset.P_mem hp₀P
  have hFPM := definable3_forcesCheckPairMem poset hτM
  -- Conditions `q` either incompatible with `p₀` or deciding all values of `τ`.
  let D := ZFSet.sep (fun q =>
      (∀ r ∈ poset.P, poset.Le r q → ¬ poset.Le r p₀) ∨
      (poset.Le q p₀ ∧ ∀ ξ ∈ aleph1In M.carrier, ∃ y ∈ A,
        ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ))
    poset.P
  have hDM : D ∈ M.carrier := by
    have hLeP0 : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) p₀) :=
      (((Delta0Pred.pair_mem_const hT hNe poset.le_mem 1 0).spec hp₀M).reindex
        (fun | 0 => 0 | n => n)).toDefinable.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    have hD1 : Definable1 M.carrier (fun q =>
        (∀ r ∈ poset.P, poset.Le r q → ¬ poset.Le r p₀) ∨
        (poset.Le q p₀ ∧ ∀ ξ ∈ aleph1In M.carrier, ∃ y ∈ A,
          ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ)) :=
      ((DefinablePred.ball_const hT poset.P_mem
        ((Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable.imp
          (hLeP0.reindex (fun | 0 => 0 | n => n)).not)).or
        (hLeP0.and
          (DefinablePred.ball_const hT hκM
            (DefinablePred.bex_const hT hAM
              (hFPM.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    exact TransitiveModel.sep_mem_of_definable hD1 poset.P_mem
  have hDDense : poset.IsDense D := by
    intro s hsP
    by_cases hCompat : ∃ r ∈ poset.P, poset.Le r s ∧ poset.Le r p₀
    · obtain ⟨r, hrP, hrs, hrp₀⟩ := hCompat
      let Good : ZFSet.{u} → ZFSet.{u} → Prop := fun ξ q =>
        ∃ y ∈ A, ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ
      have hGoodDef : Definable2 M.carrier Good :=
        (DefinablePred.bex_const hT hAM
          (hFPM.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ, Good]
      have hGoodEx : ∀ ξ ∈ aleph1In M.carrier, ∀ y₀ ∈ sqCondSet M.carrier, r ⊆ y₀ →
          ∃ y ∈ sqCondSet M.carrier, y₀ ⊆ y ∧ Good ξ y := by
        intro ξ hξ y₀ hy₀P hry₀
        have hpr : poset.Le y₀ r := sqPoset_le_of_subset hy₀P hrP hry₀
        obtain ⟨G', hG', hpG'⟩ := exists_generic M poset hy₀P
        have hp₀G' : p₀ ∈ G' := hG'.upward hpG' hp₀P (poset.le_trans hpr hrp₀)
        obtain ⟨y, hξy, _⟩ := (hp₀Func hG' hp₀G').2 ξ hξ
        have hyA : y ∈ A := (ZFSet.pair_mem_prod.mp ((hp₀Func hG' hp₀G').1 hξy)).2
        have hprM := TransitiveModel.pair_mem (hT hκM hξ) (hT hAM hyA)
        have hValMem : val G' (check poset.one (ZFSet.pair ξ y)) ∈ val G' τ := by
          rw [val_check hG'.one_mem]; exact hξy
        obtain ⟨q₁, hq₁G', hq₁F⟩ := (truth_mem hG' (check_mem poset.one_mem hprM) hτM
          (isName_check poset.one_mem_P _) hτName).mp hValMem
        obtain ⟨q, hqP, hqq₁, hqp⟩ := hG'.compat hq₁G' hpG'
        exact ⟨q, hqP, subset_of_sqPoset_le hqp, y, hyA, hq₁F.mono hqq₁⟩
      obtain ⟨c, t, hD, hpc, hcGood⟩ := exists_omega1_chain hrP hGoodDef hGoodEx
      obtain ⟨q, hqP, hqsub, _⟩ := hD.exists_bound
      have h0κ : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier :=
        omega_subset_aleph1In (zfNat_mem_omega 0)
      have hqr : poset.Le q r :=
        sqPoset_le_of_subset hqP hrP ((hpc ∅ h0κ).trans (hqsub ∅ h0κ))
      refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr ⟨poset.le_trans hqr hrp₀, fun ξ hξ => ?_⟩⟩,
        poset.le_trans hqr hrs⟩
      obtain ⟨y, hyA, hF⟩ := hcGood ξ hξ
      exact ⟨y, hyA, hF.mono (sqPoset_le_of_subset hqP (apply_mem_codomain hD.c_func hξ)
        (hqsub ξ hξ))⟩
    · push Not at hCompat
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, Or.inl hCompat⟩, poset.le_refl s hsP⟩
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense D hDM hDDense
  obtain ⟨hqP, hqCase⟩ := ZFSet.mem_sep.mp hqD
  have hqDec : ∀ ξ ∈ aleph1In M.carrier, ∃ y ∈ A,
      ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ := by
    rcases hqCase with hIncomp | ⟨_, hDec⟩
    · obtain ⟨r, hrP, hrq, hrp₀⟩ := hG.compat hqG hp₀G
      exact (hIncomp r hrP hrq hrp₀).elim
    · exact hDec
  have hqM : q ∈ M.carrier := hT poset.P_mem hqP
  let g := ZFSet.sep (fun z =>
      ∃ ξ ∈ aleph1In M.carrier, ∃ y ∈ A, z = ZFSet.pair ξ y ∧
        ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ)
    (ZFSet.prod (aleph1In M.carrier) A)
  have hgM : g ∈ M.carrier := by
    have hD1 : Definable1 M.carrier (fun z =>
        ∃ ξ ∈ aleph1In M.carrier, ∃ y ∈ A, z = ZFSet.pair ξ y ∧
          ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ) :=
      (DefinablePred.bex_const hT hκM (DefinablePred.bex_const hT hAM
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          ((hFPM.spec hqM).reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hκM hAM)
  have hfg : f = g := by
    ext z; constructor
    · intro hz
      obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
      obtain ⟨y', hy'A, hFy'⟩ := hqDec ξ hξ
      have hprM := TransitiveModel.pair_mem (hT hκM hξ) (hT hAM hy'A)
      have hInF : ZFSet.pair ξ y' ∈ f := by
        rw [← hvalτ, ← val_check hG.one_mem (x := ZFSet.pair ξ y')]
        exact (truth_mem hG (check_mem poset.one_mem hprM) hτM
          (isName_check poset.one_mem_P _) hτName).mpr ⟨q, hqG, hFy'⟩
      have hyEq : y = y' := (isFunction_of_isFunc hfFunc).2 ξ y y' hz hInF
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩, ξ, hξ, y, hy, rfl, hyEq ▸ hFy'⟩
    · intro hz
      obtain ⟨_, ξ, hξ, y, hy, rfl, hFy⟩ := ZFSet.mem_sep.mp hz
      have hprM := TransitiveModel.pair_mem (hT hκM hξ) (hT hAM hy)
      rw [← hvalτ, ← val_check hG.one_mem (x := ZFSet.pair ξ y)]
      exact (truth_mem hG (check_mem poset.one_mem hprM) hτM
        (isName_check poset.one_mem_P _) hτName).mpr ⟨q, hqG, hFy⟩
  exact hfg ▸ hgM

/-- The poset of initial segments preserves `ω₁`. -/
theorem sqPoset_aleph1In_eq (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sqPoset M.carrier) G) :
    aleph1In (M.extend (sqPoset M.carrier) hG).carrier = aleph1In M.carrier :=
  sigmaClosed_aleph1In_eq M (sqPoset M.carrier) sqPoset_isSigmaClosed hG

/-- The poset of initial segments preserves `ω₂`. -/
theorem sqPoset_aleph2In_eq (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sqPoset M.carrier) G) :
    aleph2In (M.extend (sqPoset M.carrier) hG).carrier = aleph2In M.carrier := by
  let poset := sqPoset M.carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have h1eq := sqPoset_aleph1In_eq M hG
  have hSub := subset_genericExtension poset hG.one_mem
  have h2Ord := isOrdinal_aleph2In (M := (M.extend poset hG).carrier)
  rcases ZFSet.IsOrdinal.mem_trichotomous h2Ord (isOrdinal_aleph2In (M := M.carrier)) with
    hlt | heq | hgt
  · exfalso
    obtain ⟨f, hfM, hfinj⟩ := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) aleph1In_mem hlt
    have hno := not_hasInjectionIn_aleph2In_aleph1In (M := (M.extend poset hG).carrier)
    rw [h1eq] at hno
    exact hno ⟨f, hSub hfM, hfinj⟩
  · exact heq
  · exfalso
    have hinj := hasInjectionIn_of_mem_cardSuccIn (M := (M.extend poset hG).carrier)
      (aleph1In_mem (M := (M.extend poset hG).carrier)) hgt
    rw [h1eq] at hinj
    have h0 : (∅ : ZFSet.{u}) ∈ aleph2In M.carrier := zero_mem_aleph2In
    obtain ⟨k, hkMG, hkSurj⟩ := hasSurjectionIn_of_hasInjectionIn
      (M := (M.extend poset hG).carrier) (hSub aleph2In_mem) (hSub aleph1In_mem) h0 hinj
    have hkM : k ∈ M.carrier :=
      sqPoset_no_new_funs M hG aleph2In_mem hkMG hkSurj.1
    exact not_hasInjectionIn_aleph2In_aleph1In (M := M.carrier)
      (hasInjectionIn_of_hasSurjectionIn aleph2In_mem aleph1In_mem ⟨k, hkM, hkSurj⟩)

end TopologyByExample.Forcing

end
end _Consolidated_005
