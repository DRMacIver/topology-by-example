/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Evaluation
public import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Internal.Selector

/-!
# Names for sets of reals and their restriction to a stage

Subsets of a set of the ground model have codes, which are names of a simple form. The codes and
their evaluation are definable, and a small family in an extension has a set of representatives in
the ground model. A sequence of sets of natural numbers can be coded by one relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerReflect

open TransitiveModel

/-! ### Names for subsets of ground sets -/

section

variable {A : Set ZFSet.{u}} [TransitiveModel A] (P : ForcingPoset A)
  {Z x σ : ZFSet.{u}}

/-- The ground names having a single layer above the checks of members of Z. -/
def codes (Z : ZFSet.{u}) :=
  powersetIn A (ZFSet.prod (dom (check P.one Z)) P.P)

/-- These names form a set in the ground model. -/
theorem codes_mem (hz : Z ∈ A) : codes P Z ∈ A :=
  powersetIn_mem (prod_mem (dom_mem (check_mem P.one_mem hz)) P.P_mem)

/-- The defining bound on the pairs occurring in a code. -/
theorem mem_codes (hz : Z ∈ A) :
    σ ∈ codes P Z ↔ σ ∈ A ∧ σ ⊆ ZFSet.prod (dom (check P.one Z)) P.P :=
  mem_powersetIn (prod_mem (dom_mem (check_mem P.one_mem hz)) P.P_mem)

private theorem check_dom {t : ZFSet.{u}} (ht : t ∈ dom (check P.one Z)) :
    ∃ z ∈ Z, t = check P.one z := by
  obtain ⟨p, hp⟩ := mem_dom.mp ht
  obtain ⟨z, hz, he⟩ := mem_check.mp hp
  exact ⟨z, hz, (ZFSet.pair_inj.mp he).1⟩

/-- A code is a forcing name. -/
theorem code_name (hz : Z ∈ A) (hs : σ ∈ codes P Z) : IsName P.P σ := by
  refine isName_iff.mpr fun y hy ↦ ?_
  obtain ⟨t, ht, p, hp, rfl⟩ := ZFSet.mem_prod.mp (((mem_codes P hz).mp hs).2 hy)
  obtain ⟨z, _, rfl⟩ := check_dom P ht
  exact ⟨_, p, rfl, hp, isName_check P.one_mem_P z⟩

/-- Explicit description of a bit in the value of a code. -/
theorem bit {G : Set ZFSet.{u}} (h : P.one ∈ G) (hz : Z ∈ A) (hs : σ ∈ codes P Z)
    {z : ZFSet.{u}} :
    z ∈ val G σ ↔ ∃ p ∈ G, ZFSet.pair (check P.one z) p ∈ σ := by
  refine ⟨fun hz' ↦ ?_, fun ⟨p, hp, he⟩ ↦ mem_val.mpr ⟨_, p, he, hp, val_check h z⟩⟩
  obtain ⟨t, p, ht, hp, rfl⟩ := mem_val.mp hz'
  obtain ⟨y, -, rfl⟩ := check_dom P (ZFSet.pair_mem_prod.mp (((mem_codes P hz).mp hs).2 ht)).1
  exact ⟨p, hp, by rw [val_check h]; exact ht⟩


/-- Every subset of Z in the extension admits a code. -/
theorem exists_code {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hz : Z ∈ A)
    (hx : x ∈ genericExtension A P.P G) (hsub : x ⊆ Z) :
    ∃ σ ∈ codes P Z, val G σ = x := by
  obtain ⟨τ, ht, htn, rfl⟩ := hx
  let σ := ZFSet.pairSep (fun t p ↦ ForcesMem P p t τ) (dom (check P.one Z)) P.P
  have hd : Definable2 A (fun t p ↦ ForcesMem P p t τ) :=
    ((definable3_forcesMem P).reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).spec ht
  have hs : σ ∈ codes P Z := by
    refine (mem_codes P hz).mpr ⟨pairSep_mem hd (dom_mem (check_mem P.one_mem hz)) P.P_mem,
      fun u hu ↦ ?_⟩
    obtain ⟨t, ht, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hu
    exact ZFSet.pair_mem_prod.mpr ⟨ht, hp⟩
  refine ⟨σ, hs, ZFSet.ext fun z ↦ ?_⟩
  rw [bit P hG.one_mem hz hs]
  constructor
  · rintro ⟨p, hp, he⟩
    obtain ⟨t, hm, p', -, hpair, hf⟩ := ZFSet.mem_pairSep.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have hm' := trans (dom_mem (check_mem P.one_mem hz)) hm
    have hz' := (truth_mem hG hm' ht (isName_check P.one_mem_P z) htn).mpr ⟨p, hp, hf⟩
    rwa [val_check hG.one_mem] at hz'
  · intro hz'
    have hh := (truth_mem hG (check_mem P.one_mem (trans hz (hsub hz'))) ht
      (isName_check P.one_mem_P z) htn).mp
    rw [val_check hG.one_mem] at hh
    obtain ⟨p, hp, hf⟩ := hh hz'
    exact ⟨p, hp, ZFSet.mem_pairSep.mpr ⟨_, mem_dom.mpr ⟨P.one,
      mem_check.mpr ⟨z, hsub hz', rfl⟩⟩, _, hG.subset hp, rfl, hf⟩⟩


/-- On a ground set of names the valuation relation is definable in
any transitive model containing the generic extension. -/
theorem eval_def {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {N : Set ZFSet.{u}} [TransitiveModel N]
    (h : genericExtension A P.P G ⊆ N) {C : ZFSet.{u}} (hc : C ∈ A) :
    Definable2 N (fun σ x ↦ σ ∈ C ∧ IsName P.P σ ∧ val G σ = x) :=
  P.eval_def hG h hc

/-- Valuation restricted to codes of subsets. -/
theorem code_eval_def {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {N : Set ZFSet.{u}} [TransitiveModel N]
    (h : genericExtension A P.P G ⊆ N) (hz : Z ∈ A) :
    Definable2 N (fun σ x ↦ σ ∈ codes P Z ∧ val G σ = x) :=
  (eval_def P hG h (codes_mem P hz)).of_iff fun _ _ ↦
    ⟨fun ⟨hs, _, he⟩ ↦ ⟨hs, he⟩, fun ⟨hs, he⟩ ↦ ⟨hs, code_name P hz hs, he⟩⟩

end

/-! ### Ground relations and representatives of small families -/

section

variable {A N : Set ZFSet.{u}} [TransitiveModel A] [TransitiveModel N]

/-- A ground-definable ternary relation restricted to ground sets is
definable in the larger model. -/
theorem lift_def {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : A ⊆ N) {X Y Z : ZFSet.{u}} (hx : X ∈ A) (hy : Y ∈ A) (hz : Z ∈ A)
    (hd : Definable3 A Q) :
    Definable3 N (fun x y z ↦ x ∈ X ∧ y ∈ Y ∧ z ∈ Z ∧ Q x y z) := by
  let R x p := ∃ y ∈ Y, ∃ z ∈ Z, p = ZFSet.pair y z ∧ Q x y z
  have hr : Definable2 A R := DefinablePred.bex_const trans hy
    (DefinablePred.bex_const trans hz ((PureDelta0.isPair 1 0 3).toDefinablePred.and
      (hd.reindex (fun | 0 => 2 | 1 => 1 | _ => 0))))
  have he := h (pairSep_mem hr hx (prod_mem hy hz))
  refine (DefinablePred.bex_const trans (h (prod_mem hy hz))
    ((PureDelta0.isPair 2 3 0).toDefinablePred.and
      (Delta0Pred.pair_mem_const trans nonempty he 1 0).toDefinable)).of_iff fun ρ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨_, _, rfl, hem⟩
    obtain ⟨x, hxx, p, _, hpe, y, hyy, z, hzz, hq, hh⟩ := ZFSet.mem_pairSep.mp hem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq
    exact ⟨hxx, hyy, hzz, hh⟩
  · rintro ⟨hx, hy, hz, hh⟩
    have hp := ZFSet.pair_mem_prod.mpr ⟨hy, hz⟩
    exact ⟨_, hp, rfl, ZFSet.mem_pairSep.mpr ⟨_, hx, _, hp, rfl, _, hy, _, hz, rfl, hh⟩⟩


/-- Choose a small set of names whose evaluations enumerate a small
family in the generic extension. The names all come from a ground set. -/
theorem representatives (P : ForcingPoset A) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {D : ZFSet.{u}} (hd : D ∈ genericExtension A P.P G)
    (hN : genericExtension A P.P G = N)
    (hs : HasInjectionIn N D (aleph1In N)) :
    ∃ C ∈ A, ∃ S ∈ N, HasInjectionIn N S (aleph1In N) ∧
      (∀ σ ∈ S, σ ∈ C ∧ IsName P.P σ ∧ val G σ ∈ D) ∧
      ∀ d ∈ D, ∃ σ ∈ S, val G σ = d := by
  have hdN : D ∈ N := hN ▸ hd
  obtain ⟨τ, ht, htn, he⟩ := hd
  have hsub : genericExtension A P.P G ⊆ N := hN.subset
  let C := dom τ
  have hc : C ∈ A := dom_mem ht
  have hcN : C ∈ N := hsub (subset_genericExtension P hG.one_mem hc)
  have hR := eval_def P hG hsub hc
  have hh (d) (h : d ∈ D) : ∃ σ ∈ C, σ ∈ C ∧ IsName P.P σ ∧ val G σ = d := by
    rw [← he] at h
    obtain ⟨σ, p, hp, _, hval⟩ := mem_val.mp h
    exact ⟨σ, mem_dom.mpr ⟨p, hp⟩, mem_dom.mpr ⟨p, hp⟩, (htn.of_pair_mem hp).1, hval⟩
  obtain ⟨e, hem, hef, hsel⟩ := exists_selector_of_definable hdN hcN
    (P := fun d σ ↦ σ ∈ C ∧ IsName P.P σ ∧ val G σ = d)
    (hR.reindex (fun | 0 => 1 | _ => 0)) hh
  have hrs : HasInjectionIn N (ran e) D := by
    have hh' := (isFunction_of_isFunc hef).isFunc_dom_ran
    rw [dom_eq_of_isFunc hef] at hh'
    refine hasInjectionIn_of_hasSurjectionIn (ran_mem hem) hdN ⟨e, hem, hh', fun σ hσ ↦ ?_⟩
    obtain ⟨x, hx⟩ := mem_ran.mp hσ
    exact ⟨x, (ZFSet.pair_mem_prod.mp (hef.1 hx)).1, hx⟩
  refine ⟨C, hc, ran e, ran_mem hem, hasInjectionIn_trans (ran_mem hem) hdN aleph1In_mem hrs hs,
    fun σ hσ ↦ ?_, fun d hd ↦ ?_⟩
  · obtain ⟨d, hh⟩ := mem_ran.mp hσ
    have hd := (ZFSet.pair_mem_prod.mp (hef.1 hh)).1
    obtain ⟨h1, h2, h3⟩ := hsel d hd
    rw [← apply_eq_of_mem (isFunction_of_isFunc hef) hh]
    exact ⟨h1, h2, h3.symm ▸ hd⟩
  · exact ⟨_, mem_ran.mpr ⟨d, pair_apply_mem (isFunction_of_isFunc hef)
      ((dom_eq_of_isFunc hef).symm ▸ hd)⟩, (hsel d hd).2.2⟩

end

/-! ### Encoding an ω-sequence of sets of naturals by its rows -/

section

variable {A N : Set ZFSet.{u}} [TransitiveModel A] [TransitiveModel N] {a b x : ZFSet.{u}}

/-- A relation on the natural numbers with rows given by a. -/
def Rows (N : Set ZFSet.{u}) [TransitiveModel N] (x a : ZFSet.{u}) :=
  ∀ i ∈ ZFSet.omega, ∀ y ∈ powersetIn N ZFSet.omega, ZFSet.pair i y ∈ a →
    ∀ n ∈ ZFSet.omega, ZFSet.pair i n ∈ x ↔ n ∈ y

/-- The coding relation is definable in N. -/
theorem rows_def : Definable2 N (Rows N) :=
  DefinablePred.ball_const trans omega_mem
    (DefinablePred.ball_const trans (powersetIn_mem omega_mem)
      ((PureDelta0.pair_mem 1 0 3).toDefinablePred.imp
        (DefinablePred.ball_const trans omega_mem
          ((PureDelta0.pair_mem 2 0 3).iff (PureDelta0.mem 0 1)).toDefinablePred)))

/-- The code belongs to every transitive model containing the sequence. -/
theorem rows_exist (ha : a ∈ A) (hf : ZFSet.IsFunc ZFSet.omega (powersetIn N ZFSet.omega) a) :
    ∃ x ∈ powersetIn A (ZFSet.prod ZFSet.omega ZFSet.omega), Rows N x a := by
  let R i n := ∃ y ∈ ran a, ZFSet.pair i y ∈ a ∧ n ∈ y
  let x := ZFSet.pairSep R ZFSet.omega ZFSet.omega
  have hd : Definable2 A R := DefinablePred.bex_const trans (ran_mem ha)
    ((Delta0Pred.pair_mem_const trans nonempty ha 1 0).toDefinable.and
      (PureDelta0.mem 2 0).toDefinablePred)
  refine ⟨x, (mem_powersetIn (prod_mem omega_mem omega_mem)).mpr
    ⟨pairSep_mem hd omega_mem omega_mem, fun z hz ↦ ?_⟩, fun i hi y _ hy n hn ↦ ?_⟩
  · obtain ⟨i, hi, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩
  · constructor
    · intro he
      obtain ⟨j, _, m, _, he', t, _, ht, hmem⟩ := ZFSet.mem_pairSep.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact (isFunction_of_isFunc hf).2 i t y ht hy ▸ hmem
    · exact fun hv ↦ ZFSet.mem_pairSep.mpr ⟨i, hi, n, hn, rfl, y, mem_ran.mpr ⟨i, hy⟩, hy, hv⟩


/-- A sequence is uniquely determined by the rows. -/
theorem rows_unique (ha : a ∈ funsIn N ZFSet.omega (powersetIn N ZFSet.omega))
    (hb : b ∈ funsIn N ZFSet.omega (powersetIn N ZFSet.omega)) (hra : Rows N x a)
    (hrb : Rows N x b) : a = b := by
  have hh {c} (hc : c ∈ funsIn N ZFSet.omega (powersetIn N ZFSet.omega))
      (hr : Rows N x c) (i) (hi : i ∈ ZFSet.omega) :
      apply c i ⊆ ZFSet.omega ∧
        ∀ n ∈ ZFSet.omega, ZFSet.pair i n ∈ x ↔ n ∈ apply c i := by
    have hf := ((mem_funsIn omega_mem (powersetIn_mem omega_mem)).mp hc).2
    have hv := apply_mem_codomain hf hi
    exact ⟨((mem_powersetIn omega_mem).mp hv).2, hr i hi _ hv
      (pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hi))⟩
  have he : (fun i : ZFSet.omega.{u} ↦ apply a i.val) = fun i ↦ apply b i.val := by
    funext i
    obtain ⟨sa, ea⟩ := hh ha hra _ i.property
    obtain ⟨sb, eb⟩ := hh hb hrb _ i.property
    ext n
    exact ⟨fun hn ↦ (eb n (sa hn)).mp ((ea n (sa hn)).mpr hn),
      fun hn ↦ (ea n (sb hn)).mp ((eb n (sb hn)).mpr hn)⟩
  have h := congrArg (funGraph ZFSet.omega) he
  rwa [funGraph_apply_eq ((mem_funsIn omega_mem (powersetIn_mem omega_mem)).mp ha).2,
    funGraph_apply_eq ((mem_funsIn omega_mem (powersetIn_mem omega_mem)).mp hb).2] at h

end

end TopologyByExample.Forcing.MillerReflect
