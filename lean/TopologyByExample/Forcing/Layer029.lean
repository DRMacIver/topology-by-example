/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.Iteration.CountableSupport
public import TopologyByExample.Forcing.Layer025
public import TopologyByExample.Forcing.Layer028

/-!
# `TopologyByExample.Forcing.Layer029`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Examples.LargePowerPeakCodes
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularAligned
section _Consolidated_002

/-!
# Alignment of finite tuples with partially specified branches

At every changed slot the two vertices are disjoint from the opposite
support. The equality patterns coincide and the corresponding branches
agree wherever both values have been prescribed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

/-- Two partial assignments agree wherever both are defined. -/
def Agree (p q : ZFSet.{u}) : Prop :=
  ∀ z b c, ZFSet.pair z b ∈ p → ZFSet.pair z c ∈ q → b = c

/-- The vertices of a tuple and the vertices whose bits have been specified. -/
def vertices (x p : ZFSet.{u}) : ZFSet.{u} := ran x ∪ dom (dom p)

/-- Control conditions needed for amalgamating the partial assignments. -/
structure Aligned (n x y p q : ZFSet.{u}) : Prop where
  agree : Agree p q
  left : ∀ i ∈ n, apply x i ≠ apply y i → apply x i ∉ vertices y q
  right : ∀ i ∈ n, apply x i ≠ apply y i → apply y i ∉ vertices x p
  pattern : ∀ i ∈ n, ∀ j ∈ n, apply x i = apply x j ↔ apply y i = apply y j
  bits : ∀ i ∈ n, ∀ γ b c, ZFSet.pair (ZFSet.pair (apply x i) γ) b ∈ p →
    ZFSet.pair (ZFSet.pair (apply y i) γ) c ∈ q → b = c

end TopologyByExample.Forcing.Singular

end
end _Consolidated_002

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularBoundCcc
section _Consolidated_003

/-!
# Countable powers in a ccc extension

Each countable sequence of ordinals in the extension takes its values in
the range of an old sequence, by the countable approximation lemma.
For each old sequence there are at most continuum many functions into
its range. This gives a bound on the countable powers of cardinals
above the new continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem definable2_sequences_on_range :
    Definable2 M (fun g F ↦ F = TransitiveModel.funsIn M ZFSet.omega (ran g)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hR : DefinablePred M (fun ρ ↦ ρ 0 = ran (ρ 1)) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
        (∀ z ∈ ρ 0, z ∈ ran (ρ 1)) ∧ (∀ z ∈ ran (ρ 1), z ∈ ρ 0)) :=
      (PureDelta0.ball 0 (PureDelta0.mem_ran 0 2)).and
        (PureDelta0.ball_ran 1 (PureDelta0.mem 0 1))
    refine (hRaw.toDefinablePred (M := M)).of_iff fun _ _ ↦ ?_
    exact ⟨fun ⟨h, h'⟩ ↦ ZFSet.ext fun z ↦ ⟨h z, h' z⟩,
      fun h ↦ h ▸ ⟨fun _ hz ↦ hz, fun _ hz ↦ hz⟩⟩
  have hf : DefinablePred M (fun ρ ↦
      ∀ f ∈ M, f ∈ ρ 2 ↔ ZFSet.IsFunc ZFSet.omega (ρ 0) f) :=
    DefinablePred.all (((Delta0Pred.mem hNe 0 3).iff
      ((Delta0Pred.isFunc hT hNe 0 2 1).spec hW)).toDefinable)
  have hDef : DefinablePred M (fun ρ ↦ ∃ S ∈ M, S = ran (ρ 0) ∧
      ∀ f ∈ M, f ∈ ρ 1 ↔ ZFSet.IsFunc ZFSet.omega S f) := DefinablePred.ex (hR.and hf)
  refine hDef.of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨_, hs, rfl, h⟩
    ext f
    rw [TransitiveModel.mem_funsIn hW hs]
    exact ⟨fun hx ↦ ⟨hT (hρ 1) hx, (h f (hT (hρ 1) hx)).mp hx⟩,
      fun ⟨hxM, hx⟩ ↦ (h f hxM).mpr hx⟩
  · intro h
    refine ⟨_, ran_mem (hρ 0), rfl, fun f hx ↦ ?_⟩
    rw [h, TransitiveModel.mem_funsIn hW (ran_mem (hρ 0))]
    exact and_iff_right hx

/-- Every new countable sequence in an old set takes values in the range
of some old countable sequence in that set. -/
theorem ccc_sequence_in_range (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {κ f : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hf : f ∈ TransitiveModel.funsIn (M.extend P hG).carrier ZFSet.omega κ) :
    ∃ g ∈ TransitiveModel.funsIn M.carrier ZFSet.omega κ,
      f ∈ TransitiveModel.funsIn (M.extend P hG).carrier ZFSet.omega (ran g) := by
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  obtain ⟨hfM, hfunc⟩ := (TransitiveModel.mem_funsIn (hMN hW) (hMN hκ)).mp hf
  obtain ⟨F, hFM, hFn, hDom, hCount, hCover⟩ := ccc_countable_approx M P hc hG hW hκ hfM hfunc
  let S := ZFSet.sUnion (ran F)
  have hS : S ∈ M.carrier := TransitiveModel.sUnion_mem (ran_mem hFM)
  have hcount : IsCountableIn M.carrier S := hasInjectionIn_sUnion_of_indexed_countable hW
    hasInjectionIn_omega_prod_omega hFM hFn hDom (fun n hn ↦ (hCount n hn).2)
  have hsub : S ⊆ κ := by
    intro y hy
    obtain ⟨T, ht, hyt⟩ := ZFSet.mem_sUnion.mp hy
    obtain ⟨n, hn⟩ := mem_ran.mp ht
    have hnW : n ∈ ZFSet.omega := hDom ▸ mem_dom.mpr ⟨T, hn⟩
    exact (hCount n hnW).1 ((apply_eq_of_mem hFn hn).symm ▸ hyt)
  have hmem (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) : apply f n ∈ S :=
    ZFSet.mem_sUnion.mpr ⟨apply F n,
      mem_ran.mpr ⟨n, pair_apply_mem hFn (by rw [hDom]; exact hn)⟩, hCover n hn⟩
  obtain ⟨g, hg, hr⟩ := exists_funsIn_ran_eq_of_isCountableIn hS hκ hsub hcount
    (hmem _ ZFSet.omega_zero)
  refine ⟨g, hg, ?_⟩
  rw [hr]
  refine (TransitiveModel.mem_funsIn (hMN hW) (hMN hS)).mpr ⟨hfM, ⟨?_, hfunc.2⟩⟩
  intro p hp
  obtain ⟨n, hn, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfunc.1 hp)
  exact ZFSet.pair_mem_prod.mpr
    ⟨hn, (apply_eq_of_mem (isFunction_of_isFunc hfunc) hp) ▸ hmem n hn⟩

private theorem sequences_on_countable {S : ZFSet.{u}} (hS : S ∈ M)
    (hc : IsCountableIn M S) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega S)
      (TransitiveModel.powersetIn M ZFSet.omega) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have hF := TransitiveModel.funsIn_mem hW hW
  have hP := TransitiveModel.powersetIn_mem hW
  refine hasInjectionIn_trans (TransitiveModel.funsIn_mem hW hS) hF hP
    (hasInjectionIn_funsIn_right hW hS hW hc) ?_
  refine hasInjectionIn_trans hF (TransitiveModel.powersetIn_mem hWW) hP
    (hasInjectionIn_of_subset hF ?_)
    (hasInjectionIn_powersetIn_of_hasInjectionIn hWW hW hasInjectionIn_omega_prod_omega)
  intro f hf
  obtain ⟨hfM, hfunc⟩ := (TransitiveModel.mem_funsIn hW hW).mp hf
  exact (TransitiveModel.mem_powersetIn hWW).mpr ⟨hfM, hfunc.1⟩

/-- An infinite cardinal bounding both the old sequences and the new continuum
bounds all new sequences in the ccc extension. -/
theorem ccc_count_sequences (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {κ θ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hθ : θ ∈ (M.extend P hG).carrier)
    (hs : IsCardinalIn (M.extend P hG).carrier θ) (hω : ZFSet.omega ⊆ θ)
    (hR : HasInjectionIn (M.extend P hG).carrier
      (TransitiveModel.powersetIn (M.extend P hG).carrier ZFSet.omega) θ)
    (ho : HasInjectionIn (M.extend P hG).carrier
      (TransitiveModel.funsIn M.carrier ZFSet.omega κ) θ) :
    HasInjectionIn (M.extend P hG).carrier
      (TransitiveModel.funsIn (M.extend P hG).carrier ZFSet.omega κ) θ := by
  let N := (M.extend P hG).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have hOld := hMN (TransitiveModel.funsIn_mem TransitiveModel.omega_mem hκM)
  have hNew := TransitiveModel.funsIn_mem hW (hMN hκM)
  obtain ⟨F, hFM, hFn, hDom, hApp⟩ := mkFuncIn_mem hOld
    (fun g hg ↦ TransitiveModel.funsIn_mem hW (ran_mem (TransitiveModel.trans hOld hg)))
    definable2_sequences_on_range
  refine hasInjectionIn_trans hNew (TransitiveModel.sUnion_mem (ran_mem hFM)) hθ
    (hasInjectionIn_of_subset hNew ?_)
    (hasInjectionIn_sUnion_of_indexed_card hθ hs hω hOld ho hFM hFn hDom ?_)
  · intro f hf
    obtain ⟨g, hg, he⟩ := ccc_sequence_in_range M P hc hG hκM hf
    refine ZFSet.mem_sUnion.mpr ⟨apply F g,
      mem_ran.mpr ⟨g, pair_apply_mem hFn (by rw [hDom]; exact hg)⟩, ?_⟩
    rw [hApp g hg]
    exact he
  · intro g hg
    rw [hApp g hg]
    have hgN := TransitiveModel.trans hOld hg
    have hfun := ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem hκM).mp hg).2
    have hCount := hasInjectionIn_ran_of_func hW hgN hfun
    have hPow := TransitiveModel.powersetIn_mem hW
    exact hasInjectionIn_trans (TransitiveModel.funsIn_mem hW (ran_mem hgN)) hPow hθ
      (sequences_on_countable (ran_mem hgN) hCount) hR

/-- In a ccc extension, the old bound suffices above the new continuum. -/
theorem bound_ccc (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (ho : OldBound M.carrier) : Bound (M.extend P hG).carrier := by
  intro κ hκ hk hω hR _
  have hκM := (isOrdinal_mem_genericExtension_iff hG hk.1).mp hκ
  have hSucc := cardSuccIn_mem hκ
  have hs := isCardinalIn_cardSuccIn hκ
  have hsub := hs.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκ hk.1)
  exact ccc_count_sequences M P hc hG hκM hSucc hs (fun _ hz ↦ hsub (hk.1.isTransitive _ hω hz))
    (hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hκ hSucc
      hR (hasInjectionIn_of_subset hκ hsub))
    (oldBound_extension M P hG ho hκM hk hω)

assert_standard_axioms ccc_count_sequences
assert_standard_axioms bound_ccc

end TopologyByExample.Forcing.Singular

end
end _Consolidated_003

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.Omega1Chain
section _Consolidated_004

/-!
# The `ω₁`-chain builder

Below any condition `p` of `sqPoset M`, and for any definable property `Good ξ y` of a stage `ξ`
and a condition `y` that every condition above `p` can be extended to satisfy, there is a
descending `ω₁`-chain `c` in `M` of conditions below `p` with `Good ξ (c ξ)` for every `ξ`, with
strictly increasing tops and with the set of earlier tops recorded at each nonzero limit stage. The
chain is in the form `BoundData`, so the canonical bound applies to all of it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section Omega1Chain

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The step of the chain builder from a base condition `b` that dominates all earlier values. -/
theorem chainStep_of_base {p ξ r b y : ZFSet.{u}} {Good : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : ZFSet.IsFunc ξ (sqCondSet M) r) (hb : IsSqCond M b) (hbM : b ∈ M) (hpb : p ⊆ b)
    (hearlier : ∀ η ∈ ξ, apply r η ⊆ b ∧ sqTop (apply r η) ∈ zfSucc (sqTop b))
    (hlimc : IsLimitOrdinal ξ → LimClause M ξ r b)
    (hy : IsSqCond M y) (hyb : sqExt b ⊆ y) (hgood : Good ξ y) :
    ChainStep M p Good ξ r y := by
  obtain ⟨_, hextM, hbext, hexttop⟩ := isSqCond_sqExt hb hbM
  refine ⟨hy, hpb.trans (hbext.trans hyb), fun η hη v _ hv => ?_, fun hl T hT htop S hS hU => ?_,
    hgood⟩
  · have hvv : v = apply r η := (apply_eq_of_mem (isFunction_of_isFunc hr) hv).symm
    subst hvv
    have hcond := (chain_cond hr hη).2
    refine ⟨(hearlier η hη).1.trans (hbext.trans hyb), fun x _ hx z _ hz => ?_⟩
    rw [(topRel_iff hcond).mp hx, (topRel_iff hy).mp hz]
    have h1 := (hearlier η hη).2
    rw [← hexttop] at h1
    exact (isSqCond_sqExt hb hbM).1.top_subset_of_subset hy hyb h1
  · exact hyb (hbext (hlimc hl T hT htop S hS hU))

theorem omega1_subset_aleph2 : aleph1In M ⊆ aleph2In M :=
  (isOrdinal_aleph2In (M := M)).isTransitive _ aleph1In_mem_aleph2In

/-- **The `ω₁`-chain builder.** -/
theorem exists_omega1_chain {p : ZFSet.{u}} (hp : p ∈ sqCondSet M)
    {Good : ZFSet.{u} → ZFSet.{u} → Prop} (hGoodDef : Definable2 M Good)
    (hGoodEx : ∀ ξ ∈ aleph1In M, ∀ y₀ ∈ sqCondSet M, p ⊆ y₀ →
      ∃ y ∈ sqCondSet M, y₀ ⊆ y ∧ Good ξ y) :
    ∃ c t : ZFSet.{u}, BoundData M (aleph1In M) c t ∧ (∀ ξ ∈ aleph1In M, p ⊆ apply c ξ) ∧
      ∀ ξ ∈ aleph1In M, Good ξ (apply c ξ) := by
  have hpM : p ∈ M := (mem_sqCondSet_iff.mp hp).1
  have hpC : IsSqCond M p := (mem_sqCondSet_iff.mp hp).2
  have hStepDef := definable3_chainStep hpM hGoodDef
  have hω₁M : aleph1In M ∈ M := aleph1In_mem
  have hStepEx : ∀ ξ ∈ aleph1In M, ∀ r ∈ M, ZFSet.IsFunc ξ (sqCondSet M) r →
      (∀ β ∈ ξ, ChainStep M p Good β (restrict r β) (apply r β)) →
      ∃ y ∈ sqCondSet M, ChainStep M p Good ξ r y := by
    intro ξ hξ r hrM hr hprev
    have hξo : ZFSet.IsOrdinal ξ := (isOrdinal_aleph1In (M := M)).mem hξ
    have hξω₂ : ξ ∈ aleph2In M := omega1_subset_aleph2 hξ
    -- the base conditions lie above `p`
    have hpr : ∀ η ∈ ξ, p ⊆ apply r η := fun η hη => (hprev η hη).2.1
    -- extend a base condition `b` by a good condition
    have key : ∀ b, IsSqCond M b → b ∈ M → p ⊆ b →
        (∀ η ∈ ξ, apply r η ⊆ b ∧ sqTop (apply r η) ∈ zfSucc (sqTop b)) →
        (IsLimitOrdinal ξ → LimClause M ξ r b) →
        ∃ y ∈ sqCondSet M, ChainStep M p Good ξ r y := by
      intro b hb hbM hpb hear hlimc
      obtain ⟨hbe, hbeM, hbsub, _⟩ := isSqCond_sqExt hb hbM
      obtain ⟨y, hy, hby, hgood⟩ := hGoodEx ξ hξ (sqExt b) (mem_sqCondSet_iff.mpr ⟨hbeM, hbe⟩)
        (hpb.trans hbsub)
      exact ⟨y, hy, chainStep_of_base hr hb hbM hpb hear hlimc (mem_sqCondSet_iff.mp hy).2 hby
        hgood⟩
    rcases ordinal_cases hξo with h0 | ⟨η₀, hs⟩ | hl
    · refine key p hpC hpM (fun _ h => h) (fun η hη => ?_) (fun hl => ?_)
      · rw [h0] at hη; exact (ZFSet.notMem_empty _ hη).elim
      · exact (hl.2.1 h0).elim
    · have hη₀ : η₀ ∈ ξ := by rw [hs]; exact mem_zfSucc_self _
      obtain ⟨hbM, hbC⟩ := chain_cond hr hη₀
      refine key (apply r η₀) hbC hbM (hpr η₀ hη₀) (fun η hη => ?_) (fun hl => ?_)
      · rw [hs, mem_zfSucc] at hη
        rcases hη with rfl | hη
        · exact ⟨fun _ h => h, mem_zfSucc_self _⟩
        · have hηξ : η ∈ ξ := by rw [hs]; exact mem_zfSucc.mpr (Or.inr hη)
          obtain ⟨h1, h2⟩ := ChainStep.earlier hr hprev hηξ hη₀ hη
          exact ⟨h1, mem_zfSucc.mpr (Or.inr h2)⟩
      · have h := hl.2.2 η₀ hη₀
        rw [hs] at h
        exact (ZFSet.mem_irrefl (zfSucc η₀) h).elim
    · obtain ⟨t, D⟩ := exists_boundData hξω₂ hl ((isOrdinal_aleph1In (M := M)).isTransitive _ hξ)
        hrM hr hprev
      have h0ξ : (∅ : ZFSet.{u}) ∈ ξ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hξo with h | h | h
        · exact h
        · exact (hl.2.1 h.symm).elim
        · exact (ZFSet.notMem_empty _ h).elim
      have hsM : ZFSet.sUnion (ran t) ∈ M := TransitiveModel.sUnion_mem (ran_mem D.t_mem)
      refine key (BoundData.boundCond r t) D.bound_isSqCond D.bound_mem
        ((hpr ∅ h0ξ).trans (D.cond_subset_bound h0ξ)) (fun η hη => ?_)
        (fun _ T hT htop S hS hU => ?_)
      · refine ⟨D.cond_subset_bound hη, ?_⟩
        rw [D.bound_top, ← D.t_eq η hη]
        exact mem_zfSucc.mpr (Or.inr (D.t_mem_sup hη))
      · have hFr := isFunction_of_isFunc hr
        have hTeq : T = ran t := by
          ext x
          constructor
          · intro hx
            obtain ⟨η, hη, v, _, hv, hrel⟩ := (htop x (TransitiveModel.trans hT hx)).mp hx
            have hvv : v = apply r η := (apply_eq_of_mem hFr hv).symm
            subst hvv
            exact D.mem_ran_t.mpr ⟨η, hη, by
              rw [D.t_eq η hη]; exact (topRel_iff (chain_cond hr hη).2).mp hrel⟩
          · intro hx
            obtain ⟨η, hη, rfl⟩ := D.mem_ran_t.mp hx
            refine (htop _ (TransitiveModel.trans (ran_mem D.t_mem) hx)).mpr
              ⟨η, hη, apply r η, (chain_cond hr hη).1, pair_apply_mem hFr
                (by rw [dom_eq_of_isFunc hr]; exact hη), ?_⟩
            exact (topRel_iff (chain_cond hr hη).2).mpr (D.t_eq η hη)
        have hSeq : S = ZFSet.sUnion (ran t) := by
          ext z
          constructor
          · intro hz
            have := (hU z (TransitiveModel.trans hS hz)).mp hz
            rw [hTeq] at this
            exact ZFSet.mem_sUnion.mpr this
          · intro hz
            refine (hU z (TransitiveModel.trans hsM hz)).mpr ?_
            rw [hTeq]
            exact ZFSet.mem_sUnion.mp hz
        rw [hTeq, hSeq]
        exact ZFSet.mem_insert _ _
  obtain ⟨c, hcIn, hcStep⟩ := exists_ord_seq_of_step hω₁M (isOrdinal_aleph1In (M := M))
    sqCondSet_mem hp hStepDef hStepEx
  obtain ⟨hcM, hcF⟩ := (TransitiveModel.mem_funsIn hω₁M sqCondSet_mem).mp hcIn
  obtain ⟨t, D⟩ := exists_boundData aleph1In_mem_aleph2In isLimitOrdinal_aleph1In (fun _ h => h)
    hcM hcF hcStep
  exact ⟨c, t, D, fun ξ hξ => (hcStep ξ hξ).2.1, fun ξ hξ => (hcStep ξ hξ).2.2.2.2⟩

end Omega1Chain

end TopologyByExample.Forcing

end
end _Consolidated_004
