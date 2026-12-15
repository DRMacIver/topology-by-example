/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerPeakClosed
public import TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Short codes for small families of subsets of ω₂

The set of first differences of members of a family of size ≤ ℵ₁
has size ≤ ℵ₁. By regularity a single initial segment of ω₂ thus
distinguishes all members of the family. Under GCH the available
initial segments, viewed as small subsets of ω₂, number at most ℵ₂.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Subsets of size at most ℵ₁, computed in M. -/
def smallSubsetsIn (M : Set ZFSet.{u}) [TransitiveModel M] (a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (SmallIn M) (TransitiveModel.powersetIn M a)

theorem smallSubsetsIn_mem {a : ZFSet.{u}} (ha : a ∈ M) :
    smallSubsetsIn M a ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_smallIn (TransitiveModel.powersetIn_mem ha)

theorem mem_smallSubsetsIn {a x : ZFSet.{u}} (ha : a ∈ M) :
    x ∈ smallSubsetsIn M a ↔ x ∈ M ∧ x ⊆ a ∧ SmallIn M x := by
  unfold smallSubsetsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn ha, and_assoc]

private theorem definable2_rangeOf : Definable2 M (fun f S => S = ran f) := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 1, z ∈ ran (ρ 0)) ∧ (∀ z ∈ ran (ρ 0), z ∈ ρ 1)) :=
    (PureDelta0.ball 1 (PureDelta0.mem_ran 0 1)).and
      (PureDelta0.ball_ran 0 (PureDelta0.mem 0 2))
  refine (hRaw.toDefinablePred (M := M)).of_iff fun _ _ => ?_
  exact ⟨fun ⟨h, h'⟩ => ZFSet.ext fun z => ⟨h z, h' z⟩,
    fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩


/-- If κ^ℵ₁ = κ then the set of small subsets of a set of size ≤ κ also has size ≤ κ. -/
theorem hasInjectionIn_smallSubsetsIn {κ X : ZFSet.{u}}
    (hκM : κ ∈ M) (hκ : IsCardinalIn M κ) (hWκ : ZFSet.omega ⊆ κ)
    (hpow : HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) κ) κ)
    (hX : X ∈ M) (hXκ : HasInjectionIn M X κ) : HasInjectionIn M (smallSubsetsIn M X) κ := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hF := TransitiveModel.funsIn_mem h1 hX
  have hFκ := hasInjectionIn_trans hF (TransitiveModel.funsIn_mem h1 hκM) hκM
    (hasInjectionIn_funsIn_right h1 hX hκM hXκ) hpow
  obtain ⟨R, hRM, hFn, hDom, hApp⟩ := mkFuncIn_mem hF
    (fun f hf => ran_mem (TransitiveModel.trans hF hf)) definable2_rangeOf
  have hSurj : HasSurjectionIn M (TransitiveModel.funsIn M (aleph1In M) X) (ran R) := by
    rw [← hDom]
    refine ⟨R, hRM, hFn.isFunc_dom_ran, fun S hS => ?_⟩
    obtain ⟨f, hf⟩ := mem_ran.mp hS
    exact ⟨f, mem_dom.mpr ⟨S, hf⟩, hf⟩
  have hRκ := hasInjectionIn_trans (ran_mem hRM) hF hκM
    (hasInjectionIn_of_hasSurjectionIn (ran_mem hRM) hF hSurj) hFκ
  have hSing := TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)
  have hSingκ : HasInjectionIn M ({(∅ : ZFSet.{u})} : ZFSet.{u}) κ :=
    hasInjectionIn_of_subset hSing fun x hx =>
      (ZFSet.mem_singleton.mp hx) ▸ hWκ ZFSet.omega_zero
  have hSub : smallSubsetsIn M X ⊆ {∅} ∪ ran R := by
    intro A hA
    obtain ⟨hAM, hAX, hSmall⟩ := (mem_smallSubsetsIn hX).mp hA
    rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, ha⟩
    · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_singleton.mpr rfl))
    obtain ⟨f, hfM, hf, hs⟩ := hasSurjectionIn_of_hasInjectionIn hAM h1 ha hSmall
    have hr : ran f = A := by
      ext z
      constructor
      · intro hz
        obtain ⟨x, hp⟩ := mem_ran.mp hz
        exact (ZFSet.pair_mem_prod.mp (hf.1 hp)).2
      · intro hz
        obtain ⟨x, _, hp⟩ := hs z hz
        exact mem_ran.mpr ⟨x, hp⟩
    have hfF : f ∈ TransitiveModel.funsIn M (aleph1In M) X := by
      refine (TransitiveModel.mem_funsIn h1 hX).mpr ⟨hfM, fun z hz => ?_, hf.2⟩
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hAX hy⟩
    refine ZFSet.mem_union.mpr (Or.inr (mem_ran.mpr ⟨f, ?_⟩))
    rw [← hr, ← hApp f hfF]
    exact pair_apply_mem hFn (by rw [hDom]; exact hfF)
  exact hasInjectionIn_trans (smallSubsetsIn_mem hX) (TransitiveModel.union_mem hSing (ran_mem hRM))
    hκM (hasInjectionIn_of_subset (smallSubsetsIn_mem hX) hSub)
    (hasInjectionIn_union_of_card hκM hκ hWκ hSing (ran_mem hRM) hSingκ hRκ)


/-- A definable collection of codes, one or more per element of A, yields
an injection into the set B of possible codes if no code is shared. -/
theorem hasInjectionIn_of_uniqueCode {A B : ZFSet.{u}} (hA : A ∈ M) (hB : B ∈ M)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (hex : ∀ x ∈ A, ∃ y ∈ B, R x y)
    (huniq : ∀ x ∈ A, ∀ x' ∈ A, ∀ y ∈ B, R x y → R x' y → x = x') :
    HasInjectionIn M A B := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  let f := ZFSet.sep (fun z => ∃ y ∈ B, ∃ x ∈ A, z = ZFSet.pair y x ∧ R x y)
    (ZFSet.prod B A)
  have hfM : f ∈ M := by
    refine TransitiveModel.sep_mem_of_definable ?_ (TransitiveModel.prod_mem hB hA)
    exact
      (DefinablePred.bex_const hT hB (DefinablePred.bex_const hT hA
      ((Delta0Pred.isPair hT hN 1 0 2).toDefinable.and hR)))
  have hf : IsFunction f := by
    refine ⟨fun z hz => ?_, fun y x x' h h' => ?_⟩
    · obtain ⟨_, a, _, b, _, he, _⟩ := ZFSet.mem_sep.mp hz
      exact ⟨a, b, he⟩
    · obtain ⟨_, _, hy, _, hx, he, hr⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨_, _, _, _, hx', he', hr'⟩ := ZFSet.mem_sep.mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact huniq x hx x' hx' y hy hr hr'
  have hr : ran f = A := by
    ext x
    constructor
    · intro hx
      obtain ⟨y, hy⟩ := mem_ran.mp hx
      exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hy).1).2
    · intro hx
      obtain ⟨y, hy, hr⟩ := hex x hx
      exact mem_ran.mpr ⟨y, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hx⟩, y, hy, x, hx, rfl, hr⟩⟩
  rw [← hr]
  refine hasInjectionIn_trans (ran_mem hfM) (dom_mem hfM) hB
    (hasInjectionIn_ran_of_func (dom_mem hfM) hfM hf.isFunc_dom_ran)
    (hasInjectionIn_of_subset (dom_mem hfM) ?_)
  intro y hy
  obtain ⟨x, hx⟩ := mem_dom.mp hy
  exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hx).1).1

private def firstDifference (β X Y : ZFSet.{u}) : Prop :=
  ¬ (β ∈ X ↔ β ∈ Y) ∧ ∀ α ∈ β, α ∈ X ↔ α ∈ Y

private theorem firstDifference_def (i j k : ℕ) :
    DefinablePred M (fun ρ => firstDifference (ρ i) (ρ j) (ρ k)) := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  exact (((Delta0Pred.mem hN i j).iff (Delta0Pred.mem hN i k)).not.and
    (Delta0Pred.ball hT i
      ((Delta0Pred.mem hN 0 (j+1)).iff (Delta0Pred.mem hN 0 (k+1))))).toDefinable

/-- A single cutoff distinguishes all members of a small family of subsets of ω₂. -/
theorem exists_cutoff_small {A : ZFSet.{u}}
    (hA : A ∈ M) (hsmall : SmallIn M A) (hsub : ∀ X ∈ A, X ⊆ aleph2In M) :
    ∃ δ ∈ aleph2In M, ∀ X ∈ A, ∀ Y ∈ A, X ∩ δ = Y ∩ δ → X = Y := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have h2ord := isOrdinal_aleph2In (M := M)
  let D := ZFSet.sep (fun β => ∃ X ∈ A, ∃ Y ∈ A, firstDifference β X Y) (aleph2In M)
  have hD : D ∈ M := by
    refine TransitiveModel.sep_mem_of_definable ?_ h2
    exact
      (DefinablePred.bex_const hT hA (DefinablePred.bex_const hT hA (firstDifference_def 2 1 0)))
  let R := fun β z => ∃ X ∈ A, ∃ Y ∈ A, z = ZFSet.pair X Y ∧ firstDifference β X Y
  have hR : Definable2 M R :=
    DefinablePred.bex_const hT hA (DefinablePred.bex_const hT hA
      ((Delta0Pred.isPair hT hN 1 0 3).toDefinable.and (firstDifference_def 2 1 0)))
  have hDA : HasInjectionIn M D (ZFSet.prod A A) := by
    refine hasInjectionIn_of_uniqueCode hD (TransitiveModel.prod_mem hA hA) hR ?_ ?_
    · intro β hβ
      obtain ⟨_, X, hX, Y, hY, hd⟩ := ZFSet.mem_sep.mp hβ
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hX, hY⟩, X, hX, Y, hY, rfl, hd⟩
    · rintro α hα β hβ _ _ ⟨X, _, Y, _, rfl, hd⟩ ⟨_, _, _, _, he, hd'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rcases ZFSet.IsOrdinal.mem_trichotomous (h2ord.mem (ZFSet.mem_sep.mp hα).1)
        (h2ord.mem (ZFSet.mem_sep.mp hβ).1) with hlt | heq | hgt
      · exact (hd.1 (hd'.2 _ hlt)).elim
      · exact heq
      · exact (hd'.1 (hd.2 _ hgt)).elim
  have h11 := hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
    hA hA hsmall hsmall
  obtain ⟨hreg, hω⟩ := isRegularCardinalIn_cardSuccIn h1 isCardinalIn_aleph1In
    (omega_subset_alephNatIn 1)
  obtain ⟨δ, hδ, hbound⟩ := exists_bound_lt_of_regular h2 hreg hω hD ZFSet.sep_subset
    ⟨_, mem_cardSuccIn_of_isOrdinal h1 isOrdinal_aleph1In,
      hasInjectionIn_trans hD (TransitiveModel.prod_mem hA hA) h1 hDA h11⟩
  refine ⟨δ, hδ, fun X hX Y hY he => ?_⟩
  by_contra hne
  let S : Set ZFSet.{u} := {β | ¬ (β ∈ X ↔ β ∈ Y)}
  have hS : S.Nonempty := by
    by_contra hh
    exact hne (ZFSet.ext fun β => not_not.mp (fun hn => hh ⟨β, hn⟩))
  let β := ZFSet.mem_wf.min S hS
  have hd : firstDifference β X Y :=
    ⟨ZFSet.mem_wf.min_mem S hS,
      fun α hα => not_not.mp (fun hn => ZFSet.mem_wf.not_lt_min S hn hα)⟩
  have hβ : β ∈ aleph2In M := by
    by_contra hn
    exact hd.1 ⟨fun h => (hn (hsub X hX h)).elim, fun h => (hn (hsub Y hY h)).elim⟩
  have hβδ := hbound β (ZFSet.mem_sep.mpr ⟨hβ, X, hX, Y, hY, hd⟩)
  apply hd.1
  have he' : β ∈ X ∩ δ ↔ β ∈ Y ∩ δ := by rw [he]
  simpa [hβδ] using he'

assert_standard_axioms exists_cutoff_small

end TopologyByExample.Forcing
