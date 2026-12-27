/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Set.Card
public import Mathlib.Order.Interval.Set.Infinite
public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.LargeCardinals.Supercompact

/-!
# Constant finite choices on a normal ultrafilter

Let `U` be a normal fine ultrafilter on the sets of size less than `κ` contained in `λ`, inside a
transitive model. If for almost every `S` there is a finite subset of `S` with some property
definable from `S`, then one finite set works for almost every `S`. The same holds for finite
sets of assignments of bits to coordinates in `S`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.FanReflection

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry
open TopologyByExample.Forcing (isOrdinal_omega)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ lam U W : ZFSet.{u}}

/-- The property holds for almost all small subsets of `λ`. -/
def Often (M : Set ZFSet.{u}) [TransitiveModel M] (κ lam U : ZFSet.{u})
    (P : ZFSet.{u} → Prop) : Prop :=
  ZFSet.sep P (pKappaLambdaIn M κ lam) ∈ U

/-- The data of a normal fine ultrafilter on small subsets of an ordinal. -/
structure Setting (M : Set ZFSet.{u}) [TransitiveModel M] (κ lam U : ZFSet.{u}) : Prop where
  /-- The cardinal belongs to the model. -/
  kappa : κ ∈ M
  /-- The index set belongs to the model. -/
  lambda : lam ∈ M
  /-- The cardinal is uncountable. -/
  omega : ZFSet.omega.{u} ∈ κ
  /-- The ultrafilter. -/
  normal : IsNormalFineKappaCompleteUltrafilterIn M κ lam U

namespace Setting

variable (h : Setting M κ lam U)
include h

theorem small_mem : pKappaLambdaIn M κ lam ∈ M := pKappaLambdaIn_mem h.kappa h.lambda

theorem mono {P Q : ZFSet.{u} → Prop} (hP : Often M κ lam U P) (hQ : Definable1 M Q)
    (hs : ∀ S ∈ pKappaLambdaIn M κ lam, P S → Q S) : Often M κ lam U Q :=
  h.normal.mem_of_superset h.kappa h.lambda hP (sep_mem_of_definable hQ h.small_mem)
    ZFSet.sep_subset fun _ hS ↦ by
      obtain ⟨hS, hp⟩ := ZFSet.mem_sep.mp hS
      exact ZFSet.mem_sep.mpr ⟨hS, hs _ hS hp⟩

theorem and {P Q : ZFSet.{u} → Prop} (hP : Often M κ lam U P) (hQ : Often M κ lam U Q) :
    Often M κ lam U (fun S ↦ P S ∧ Q S) := by
  have he : ZFSet.sep (fun S ↦ P S ∧ Q S) (pKappaLambdaIn M κ lam) =
      ZFSet.sep P (pKappaLambdaIn M κ lam) ∩ ZFSet.sep Q (pKappaLambdaIn M κ lam) := by
    ext S
    simp only [ZFSet.mem_sep, ZFSet.mem_inter]
    tauto
  unfold Often
  rw [he]
  exact h.normal.inter_mem _ hP _ hQ

theorem not {P : ZFSet.{u} → Prop} (hd : Definable1 M P) (hP : ¬Often M κ lam U P) :
    Often M κ lam U (fun S ↦ ¬P S) := by
  have he : ZFSet.sep (fun S ↦ ¬P S) (pKappaLambdaIn M κ lam) =
      pKappaLambdaIn M κ lam \ ZFSet.sep P (pKappaLambdaIn M κ lam) := by
    ext S
    simp only [ZFSet.mem_sep, ZFSet.mem_sdiff]
    tauto
  unfold Often
  rw [he]
  exact (h.normal.sdiff_mem_iff h.kappa h.lambda
    (sep_mem_of_definable hd h.small_mem) ZFSet.sep_subset).mpr hP

theorem exists_mem {P : ZFSet.{u} → Prop} (hP : Often M κ lam U P) :
    ∃ S ∈ pKappaLambdaIn M κ lam, P S := by
  obtain ⟨S, hS⟩ := h.normal.nonempty_of_mem hP
  exact ⟨S, ZFSet.mem_sep.mp hS⟩

/-- Finitely many properties hold simultaneously almost everywhere. -/
theorem all_finite {ι : Type*} [Finite ι] {P : ι → ZFSet.{u} → Prop}
    (hP : ∀ i, Often M κ lam U (P i)) : ∃ S ∈ pKappaLambdaIn M κ lam, ∀ i, P i S := by
  have : ∀ s : Set ι, s.Finite → ∃ A ∈ U, ∀ S ∈ A, ∀ i ∈ s, P i S := by
    intro s hs
    induction s, hs using Set.Finite.induction_on with
    | empty => exact ⟨_, h.normal.top_mem, by simp⟩
    | @insert i s _ _ ih =>
      obtain ⟨A, hA, hs⟩ := ih
      refine ⟨_, h.normal.inter_mem _ hA _ (hP i), fun S hS j hj ↦ ?_⟩
      obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hS
      rcases hj with rfl | hj
      · exact (ZFSet.mem_sep.mp h₂).2
      · exact hs S h₁ j hj
  obtain ⟨A, hA, hs⟩ := this Set.univ Set.finite_univ
  obtain ⟨S, hS⟩ := h.normal.nonempty_of_mem hA
  exact ⟨S, (h.normal.mem_subset_pKappaLambda h.kappa h.lambda hA).2 hS,
    fun i ↦ hs S hS i trivial⟩

/-- Normality: an element of `S` with a definable property can be chosen constant. -/
theorem element {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (hS : Often M κ lam U (fun S ↦ ∃ ξ ∈ S, R S ξ)) :
    ∃ ξ ∈ lam, Often M κ lam U (fun S ↦ R S ξ) := by
  have hAM := (h.normal.mem_subset_pKappaLambda h.kappa h.lambda hS).1
  have hd : Definable2 M (fun S ξ ↦ ξ ∈ S ∧ R S ξ) := (DefinablePred.mem nonempty 1 0).and hR
  obtain ⟨F, hF, hf, hs⟩ := exists_selector_of_definable hAM h.lambda hd (fun S hS' ↦ by
    obtain ⟨hS', ξ, hξ, hr⟩ := ZFSet.mem_sep.mp hS'
    exact ⟨ξ, ((mem_pKappaLambdaIn h.lambda).mp hS').2.1 hξ, hξ, hr⟩)
  obtain ⟨α, hα, ha⟩ := h.normal.normal _ hS F hF hf (fun S hS' ↦ (hs S hS').1)
  have hd' : Definable1 M (fun S ↦ R S α) :=
    (hR.reindex (fun | 0 => 1 | _ => 0)).spec (trans h.lambda hα)
  refine ⟨α, hα, h.normal.mem_of_superset h.kappa h.lambda ha
    (sep_mem_of_definable hd' h.small_mem) ZFSet.sep_subset fun S hS' ↦ ?_⟩
  obtain ⟨hS₁, he⟩ := ZFSet.mem_sep.mp hS'
  exact ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hS₁).1, he ▸ (hs S hS₁).2⟩

/-- Countable completeness: an integer with a definable property can be chosen constant. -/
theorem integer {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (hS : Often M κ lam U (fun S ↦ ∃ n ∈ ZFSet.omega, R S n)) :
    ∃ n ∈ ZFSet.omega, Often M κ lam U (fun S ↦ R S n) := by
  have hP := h.small_mem
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hr (n : ZFSet.{u}) (hn : n ∈ M) : Definable1 M (fun S ↦ R S n) :=
    (hR.reindex (fun | 0 => 1 | _ => 0)).spec hn
  have hd : Definable2 M (fun n y ↦ y = ZFSet.sep (fun S ↦ R S n) (pKappaLambdaIn M κ lam)) := by
    refine ((DefinablePred.ball_const ht hP ((DefinablePred.mem hn 0 2).iff
      (hR.reindex (fun | 0 => 0 | _ => 1)))).and
        (DefinablePred.ball ht 1 (DefinablePred.mem_const hP 0))).of_iff fun ρ _ ↦ ?_
    constructor
    · rintro ⟨h₁, h₂⟩
      ext S
      rw [ZFSet.mem_sep]
      exact ⟨fun hS ↦ ⟨h₂ S hS, (h₁ S (h₂ S hS)).mp hS⟩, fun hS ↦ (h₁ S hS.1).mpr hS.2⟩
    · intro he
      constructor
      · intro S hS
        change S ∈ ρ 1 ↔ _
        rw [he, ZFSet.mem_sep, and_iff_right hS]
        rfl
      · intro S hS
        change S ∈ ρ 1 at hS
        rw [he] at hS
        exact (ZFSet.mem_sep.mp hS).1
  have hv (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) :
      ZFSet.sep (fun S ↦ R S n) (pKappaLambdaIn M κ lam) ∈ M :=
    sep_mem_of_definable (hr n (ht omega_mem hn)) hP
  obtain ⟨g, hg, hgf, hgd, hga⟩ := mkFuncIn_mem omega_mem hv hd
  have hgf' : ZFSet.IsFunc ZFSet.omega (powersetIn M (pKappaLambdaIn M κ lam)) g := by
    have := hgf.isFunc_dom_ran
    rw [hgd] at this
    refine ⟨fun z hz ↦ ?_, this.2⟩
    obtain ⟨n, hn, y, _, rfl⟩ := ZFSet.mem_prod.mp (this.1 hz)
    refine ZFSet.pair_mem_prod.mpr ⟨hn, (mem_powersetIn hP).mpr ?_⟩
    rw [← apply_eq_of_mem hgf hz, hga n hn]
    exact ⟨hv n hn, ZFSet.sep_subset⟩
  obtain ⟨n, hn, hu⟩ := h.normal.exists_mem_of_sUnion_mem h.kappa h.lambda h.omega hg hgf' (by
    have he : ZFSet.sep (fun S ↦ ∃ n ∈ ZFSet.omega, S ∈ apply g n) (pKappaLambdaIn M κ lam) =
        ZFSet.sep (fun S ↦ ∃ n ∈ ZFSet.omega, R S n) (pKappaLambdaIn M κ lam) := by
      ext S
      simp only [ZFSet.mem_sep]
      refine and_congr_right fun hS' ↦ exists_congr fun n ↦ and_congr_right fun hn ↦ ?_
      rw [hga n hn, ZFSet.mem_sep, and_iff_right hS']
    exact he ▸ hS)
  exact ⟨n, hn, by rw [hga n hn] at hu; exact hu⟩

end Setting

/-- A definable family of sets, indexed by the small subsets of `λ`, whose elements can be chosen
constant almost everywhere. -/
structure Selects (M : Set ZFSet.{u}) [TransitiveModel M] (κ lam U W : ZFSet.{u})
    (On : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The family is definable. -/
  definable : Definable2 M On
  /-- The elements belong to one set. -/
  bound : W ∈ M
  /-- Constant choices. -/
  constant : ∀ R, Definable2 M R → Often M κ lam U (fun S ↦ ∃ w ∈ W, On S w ∧ R S w) →
    ∃ w ∈ W, Often M κ lam U (fun S ↦ On S w ∧ R S w)

/-- An assignment of a bit to an integer and a coordinate in `S`. -/
def BitOn (S z : ZFSet.{u}) : Prop :=
  ∃ ξ ∈ S, ∃ m ∈ ZFSet.omega, ∃ b ∈ zfNat 2, z = ZFSet.pair (ZFSet.pair ξ m) b

private theorem two_mem : zfNat.{u} 2 ∈ M := trans omega_mem (zfNat_mem_omega 2)

/-- The assignment of a bit, as a definable relation. -/
theorem assign_def (z ξ m b : ℕ) : DefinablePred M (fun ρ ↦
    ρ z = ZFSet.pair (ZFSet.pair (ρ ξ) (ρ m)) (ρ b)) := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  refine (DefinablePred.ex ((Delta0Pred.isPair ht hn (ξ + 1) (m + 1) 0).toDefinable.and
    (Delta0Pred.isPair ht hn 0 (b + 1) (z + 1)).toDefinable)).of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨w, _, h₁, h₂⟩
    change w = ZFSet.pair (ρ ξ) (ρ m) at h₁
    change ρ z = ZFSet.pair w (ρ b) at h₂
    rw [h₂, h₁]
  · exact fun he ↦ ⟨_, pair_mem (hρ ξ) (hρ m), rfl, he⟩

theorem bitOn_def : Definable2 M BitOn :=
  DefinablePred.bex trans 0 (DefinablePred.bex_const trans omega_mem
    (DefinablePred.bex_const trans two_mem (assign_def 4 2 1 0)))

namespace Setting

variable (h : Setting M κ lam U)
include h

theorem selects_mem : Selects M κ lam U lam (fun S w ↦ w ∈ S) where
  definable := DefinablePred.mem nonempty 1 0
  bound := h.lambda
  constant R hR hS := by
    have hd : Definable2 M (fun S w ↦ w ∈ S ∧ R S w) := (DefinablePred.mem nonempty 1 0).and hR
    refine h.element hd (h.mono hS (DefinablePred.bex trans 0
      (hd.reindex (fun | 0 => 1 | _ => 0))) ?_)
    rintro S _ ⟨w, _, hw, hr⟩
    exact ⟨w, hw, hw, hr⟩

theorem selects_bit : Selects M κ lam U
    (ZFSet.prod (ZFSet.prod lam ZFSet.omega) (zfNat 2)) BitOn where
  definable := bitOn_def
  bound := prod_mem (prod_mem h.lambda omega_mem) two_mem
  constant R hR hS := by
    have ht := trans (M := M)
    have hn := nonempty (M := M)
    have hw : ZFSet.omega.{u} ∈ M := omega_mem
    have hd : Definable2 M (fun S w ↦ BitOn S w ∧ R S w) := bitOn_def.and hR
    -- choose the coordinate, the integer and the bit in turn
    have d₃ : DefinablePred M (fun ρ ↦ ρ 1 ∈ ρ 3 ∧ ρ 0 ∈ zfNat 2 ∧
        ∃ z ∈ M, z = ZFSet.pair (ZFSet.pair (ρ 1) (ρ 2)) (ρ 0) ∧ BitOn (ρ 3) z ∧ R (ρ 3) z) :=
      (DefinablePred.mem hn 1 3).and ((DefinablePred.mem_const two_mem 0).and
        (DefinablePred.ex ((assign_def 0 2 3 1).and (hd.reindex (fun | 0 => 4 | _ => 0)))))
    let T (S ξ m b : ZFSet.{u}) := ξ ∈ S ∧ b ∈ zfNat 2 ∧
      ∃ z ∈ M, z = ZFSet.pair (ZFSet.pair ξ m) b ∧ BitOn S z ∧ R S z
    obtain ⟨ξ, hξ, hξ'⟩ := h.element (R := fun S ξ ↦ ∃ m ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega,
        T S ξ m b)
      (DefinablePred.bex_const ht hw (DefinablePred.bex_const ht hw
        (d₃.reindex (fun | 0 => 0 | 1 => 3 | 2 => 1 | _ => 2)))) (by
      refine h.mono hS (DefinablePred.bex ht 0 (DefinablePred.bex_const ht hw
        (DefinablePred.bex_const ht hw
          (d₃.reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | _ => 3))))) ?_
      rintro S _ ⟨z, hz, ⟨ξ, hξ, m, hm, b, hb, rfl⟩, hr⟩
      exact ⟨ξ, hξ, m, hm, b, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb, hξ, hb, _,
        ht (prod_mem (prod_mem h.lambda hw) two_mem) hz, rfl, ⟨ξ, hξ, m, hm, b, hb, rfl⟩, hr⟩)
    have hξM := ht h.lambda hξ
    obtain ⟨m, hm, hm'⟩ := h.integer (R := fun S m ↦ ∃ b ∈ ZFSet.omega, T S ξ m b)
      (DefinablePred.bex_const ht hw
        ((d₃.reindex (fun | 0 => 1 | 1 => 0 | 2 => 3 | _ => 2)).spec hξM)) hξ'
    have hmM := ht hw hm
    obtain ⟨b, hb, hb'⟩ := h.integer (R := fun S b ↦ T S ξ m b)
      (((d₃.reindex (fun | 0 => 3 | 1 => 0 | 2 => 1 | _ => 2)).spec hξM).spec hmM) hm'
    obtain ⟨S, _, _, hb₂, _⟩ := h.exists_mem hb'
    have hz := ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hm⟩, hb₂⟩
    refine ⟨_, hz, h.mono hb' ((hd.reindex (fun | 0 => 1 | _ => 0)).spec
      (ht (prod_mem (prod_mem h.lambda hw) two_mem) hz)) ?_⟩
    rintro S _ ⟨_, _, z, _, rfl, h'⟩
    exact h'

end Setting

/-- A set of at most `k` elements, with respect to injections in the model. -/
theorem hasInjectionIn_zfNat {A : ZFSet.{u}} (hA : A ∈ M) {k : ℕ} :
    HasInjectionIn M A (zfNat k) ↔ {x | x ∈ A}.Finite ∧ Set.ncard {x | x ∈ A} ≤ k := by
  have hI (n : ℕ) : Set.ncard (Set.Iio n) = n := by
    rw [← Finset.coe_range, Set.ncard_coe_finset, Finset.card_range]
  have key {n : ℕ} {B : ZFSet.{u}} (hb : HasBijectionIn M (zfNat n) B) :
      Set.ncard {x | x ∈ B} = n := by
    obtain ⟨f, _, hi, hs⟩ := hb
    have : {x | x ∈ B} = (fun j ↦ apply f (zfNat.{u} j)) '' Set.Iio n := by
      ext x
      constructor
      · intro hx
        obtain ⟨a, ha, hap⟩ := hs.2 x hx
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) ha)
        exact ⟨j, zfNat_mem_iff.mp ha, apply_eq_of_mem (isFunction_of_isFunc hi.1) hap⟩
      · rintro ⟨j, hj, rfl⟩
        exact apply_mem_codomain hi.1 (zfNat_mem_iff.mpr hj)
    rw [this, Set.InjOn.ncard_image, hI]
    intro i hi' j hj he
    exact zfNat_injective (hi.apply_inj (zfNat_mem_iff.mpr hi') (zfNat_mem_iff.mpr hj) he)
  constructor
  · rintro ⟨f, hf, hi⟩
    have hsub : (fun x ↦ apply f x) '' {x | x ∈ A} ⊆ zfNat.{u} '' Set.Iio k := by
      rintro _ ⟨x, hx, rfl⟩
      have hx' := apply_mem_codomain hi.1 hx
      obtain ⟨j, hj⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hx')
      exact ⟨j, zfNat_mem_iff.mp (hj ▸ hx'), hj.symm⟩
    have hinj : Set.InjOn (fun x ↦ apply f x) {x | x ∈ A} :=
      fun x hx y hy he ↦ hi.apply_inj hx hy he
    have hfin := (Set.finite_lt_nat k).image zfNat.{u}
    refine ⟨(hfin.subset hsub).of_finite_image hinj, ?_⟩
    rw [← hinj.ncard_image]
    refine (Set.ncard_le_ncard hsub hfin).trans
      ((Set.ncard_image_le (Set.finite_lt_nat k)).trans ?_)
    exact (hI k).le
  · rintro ⟨hfin, hc⟩
    obtain ⟨n, hb⟩ := isFiniteIn_of_finite hA hfin
    have hn := key hb
    have hM (j : ℕ) : zfNat.{u} j ∈ M := trans omega_mem (zfNat_mem_omega j)
    obtain ⟨f, hf, hi, _⟩ := hasBijectionIn_symm (hM n) hA hb
    exact hasInjectionIn_trans hA (hM n) (hM k) ⟨f, hf, hi⟩
      (hasInjectionIn_of_subset (hM n) (zfNat_subset_iff.mpr (hn ▸ hc)))

/-- Constant choices of single elements give constant choices of finite sets. -/
theorem Selects.finite (h : Setting M κ lam U) {On : ZFSet.{u} → ZFSet.{u} → Prop}
    (ho : Selects M κ lam U W On) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (hS : Often M κ lam U (fun S ↦ ∃ z ∈ M, IsFiniteIn M z ∧
      (∀ w ∈ z, w ∈ W ∧ On S w) ∧ R S z)) :
    ∃ z ∈ M, IsFiniteIn M z ∧ (∀ w ∈ z, w ∈ W) ∧
      Often M κ lam U (fun S ↦ (∀ w ∈ z, On S w) ∧ R S z) := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have dOn : DefinablePred M (fun ρ ↦ ∀ w ∈ ρ 0, w ∈ W ∧ On (ρ 1) w) :=
    DefinablePred.ball ht 0 ((DefinablePred.mem_const ho.bound 0).and
      (ho.definable.reindex (fun | 0 => 2 | _ => 0)))
  -- the statement for sets of bounded size
  have main : ∀ k : ℕ, ∀ R : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 M R →
      Often M κ lam U (fun S ↦ ∃ z ∈ M, HasInjectionIn M z (zfNat k) ∧
        (∀ w ∈ z, w ∈ W ∧ On S w) ∧ R S z) →
      ∃ z ∈ M, IsFiniteIn M z ∧ (∀ w ∈ z, w ∈ W) ∧
        Often M κ lam U (fun S ↦ (∀ w ∈ z, On S w) ∧ R S z) := by
    intro k
    induction k with
    | zero =>
      intro R hR hS
      refine ⟨∅, empty_mem M, isFiniteIn_empty, by simp, ?_⟩
      have hd : Definable1 M (fun S ↦ R S ∅) :=
        (hR.reindex (fun | 0 => 1 | _ => 0)).spec (empty_mem M)
      refine h.mono (h.mono hS hd ?_) ((DefinablePred.top hn).and hd |>.of_iff fun ρ _ ↦ by simp)
        (fun S _ hr ↦ ⟨by simp, hr⟩)
      rintro S _ ⟨z, _, ⟨f, _, hf⟩, _, hr⟩
      have : z = ∅ := by
        ext x
        simp only [ZFSet.notMem_empty, iff_false]
        exact fun hx ↦ ZFSet.notMem_empty _ (apply_mem_codomain hf.1 hx)
      exact this ▸ hr
    | succ k ih =>
      intro R hR hS
      have hd : Definable1 M (fun S ↦ R S ∅) :=
        (hR.reindex (fun | 0 => 1 | _ => 0)).spec (empty_mem M)
      by_cases h0 : Often M κ lam U (fun S ↦ R S ∅)
      · exact ⟨∅, empty_mem M, isFiniteIn_empty, by simp,
          h.mono h0 ((DefinablePred.top hn).and hd |>.of_iff fun ρ _ ↦ by simp)
            (fun S _ hr ↦ ⟨by simp, hr⟩)⟩
      have hkM : zfNat.{u} k ∈ M := ht hw (zfNat_mem_omega k)
      -- the relation after removing one element
      have dIns : DefinablePred M (fun ρ ↦ ∃ y ∈ M, y = insert (ρ 1) (ρ 0) ∧ R (ρ 2) y) :=
        DefinablePred.ex (((PureDelta0.isInsert 2 1 0).toDefinablePred (M := M)).and
          (hR.reindex (fun | 0 => 3 | _ => 0)))
      have dR : Definable2 M (fun S w ↦ ∃ z ∈ M, HasInjectionIn M z (zfNat k) ∧
          (∀ w ∈ z, w ∈ W ∧ On S w) ∧ ∃ y ∈ M, y = insert w z ∧ R S y) :=
        DefinablePred.ex (((DefinablePred.ex
          ((Delta0Pred.isInjection ht hn 2 1 0).toDefinable)).spec hkM).and
            ((dOn.reindex (fun | 0 => 0 | _ => 1)).and
              (dIns.reindex (fun | 0 => 0 | 1 => 2 | _ => 1))))
      obtain ⟨w, hwW, hw'⟩ := ho.constant _ dR (by
        refine h.mono (h.and hS (h.not hd h0)) (DefinablePred.bex_const ht ho.bound
          ((ho.definable.and dR).reindex (fun | 0 => 1 | _ => 0))) ?_
        rintro S _ ⟨⟨z, hz, hi, ho', hr⟩, hne⟩
        obtain ⟨w, hwz⟩ : ∃ w, w ∈ z := by
          by_contra hc
          push Not at hc
          exact hne ((ZFSet.eq_empty z).mpr hc ▸ hr)
        have hwM := ht hz hwz
        have hzM := sdiff_mem hz (singleton_mem hwM)
        have hset : {x | x ∈ z \ {w}} = {x | x ∈ z} \ {w} := by ext x; simp
        obtain ⟨h₁, h₂⟩ := (hasInjectionIn_zfNat hz).mp hi
        refine ⟨w, (ho' w hwz).1, (ho' w hwz).2, z \ {w}, hzM,
          (hasInjectionIn_zfNat hzM).mpr ⟨hset ▸ h₁.sdiff, ?_⟩,
          fun x hx ↦ ho' x (ZFSet.mem_sdiff.mp hx).1, z, hz, ?_, hr⟩
        · have h₃ : Set.ncard ({x | x ∈ z} \ {w}) + 1 = Set.ncard {x | x ∈ z} :=
            Set.ncard_sdiff_singleton_add_one hwz h₁
          rw [hset]
          omega
        · ext x
          by_cases hx : x = w <;> simp [hx, hwz])
      have hwM := ht ho.bound hwW
      have dR' : Definable2 M (fun S z ↦ On S w ∧ ∃ y ∈ M, y = insert w z ∧ R S y) :=
        ((ho.definable.reindex (fun | 0 => 1 | _ => 0)).spec hwM).and
          ((dIns.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)).spec hwM)
      obtain ⟨z, hz, hzf, hzW, hzo⟩ := ih _ dR' (by
        refine h.mono hw' (DefinablePred.ex (((DefinablePred.ex
          ((Delta0Pred.isInjection ht hn 2 1 0).toDefinable)).spec hkM).and
            ((dOn.reindex (fun | 0 => 0 | _ => 1)).and
              (dR'.reindex (fun | 0 => 1 | _ => 0))))) ?_
        rintro S _ ⟨ho', z, hz, hi, hzo, hr⟩
        exact ⟨z, hz, hi, hzo, ho', hr⟩)
      have hy := insert_mem hwM hz
      have dOn' : DefinablePred M (fun ρ ↦ ∀ w ∈ ρ 0, On (ρ 1) w) :=
        DefinablePred.ball ht 0 (ho.definable.reindex (fun | 0 => 2 | _ => 0))
      refine ⟨insert w z, hy, isFiniteIn_insert hwM hz hzf, ?_, h.mono hzo
        ((dOn'.spec hy).and ((hR.reindex (fun | 0 => 1 | _ => 0)).spec hy)) ?_⟩
      · intro x hx
        rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
        · exact hwW
        · exact hzW x hx
      · rintro S _ ⟨h₁, h₂, y, _, rfl, hr⟩
        refine ⟨fun x hx ↦ ?_, hr⟩
        rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
        · exact h₂
        · exact h₁ x hx
  -- the size is constant almost everywhere
  have dInj : Definable2 M (fun S n ↦ ∃ z ∈ M, HasInjectionIn M z n ∧
      (∀ w ∈ z, w ∈ W ∧ On S w) ∧ R S z) :=
    DefinablePred.ex ((DefinablePred.ex ((Delta0Pred.isInjection ht hn 1 3 0).toDefinable)).and
      ((dOn.reindex (fun | 0 => 0 | _ => 1)).and (hR.reindex (fun | 0 => 1 | _ => 0))))
  obtain ⟨n, hnω, hn'⟩ := h.integer dInj (by
    refine h.mono hS (DefinablePred.bex_const ht hw (dInj.reindex (fun | 0 => 1 | _ => 0))) ?_
    rintro S _ ⟨z, hz, hf, ho', hr⟩
    exact ⟨_, zfNat_mem_omega _, z, hz, (hasInjectionIn_zfNat hz).mpr ⟨IsFiniteIn.finite hf, le_rfl⟩,
      ho', hr⟩)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnω
  exact main k R hR hn'

end TopologyByExample.OpenProblems.Resolved.FanReflection
