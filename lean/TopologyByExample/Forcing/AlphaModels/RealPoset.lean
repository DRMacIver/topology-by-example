/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Poset
public import TopologyByExample.Forcing.PartitionTight.Uniform
public import TopologyByExample.Forcing.RandomGuess.PureArith
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.IndependentSplitting.Centring
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Closure

/-!
# Posets of sets of natural numbers

A `RealPoset` is a preorder on a class of sets of natural numbers, where the class and the order are
given by bounded formulas. In each transitive model it has the conditions which belong to the model.
Under the continuum hypothesis these can be coded by countable ordinals, and the property of being a
coded copy of the order is first-order. So there are finite support iterations of length `ω₂` whose
iterands are copies of the poset at the respective stage (`RealPoset.exists_book`), if the poset is
`σ`-centred: the conditions have stems, which are natural numbers, and any two conditions with the
same stem have a common extension with this stem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionTight RandomGuess Hechler CreatureQSet CanjarIteration

/-- A preorder on sets of natural numbers which is given by bounded formulas, with stems. -/
structure RealPoset where
  /-- The sets which are conditions. -/
  Cond : Set ℕ → Prop
  /-- The first condition is stronger than the second. -/
  Le : Set ℕ → Set ℕ → Prop
  /-- The condition has a given stem. -/
  Stem : Set ℕ → ℕ → Prop
  par_cond : PAr.{u} fun G _ (_ : ℕ) ↦ Cond G
  par_le : PAr.{u} fun G U (_ : ℕ) ↦ Le G U
  par_stem : PAr.{u} fun G _ n ↦ Stem G n
  refl : ∀ {G}, Cond G → Le G G
  trans : ∀ {G U V}, Cond G → Cond U → Cond V → Le G U → Le U V → Le G V
  empty : Cond ∅
  le_empty : ∀ {G}, Cond G → Le G ∅
  exists_stem : ∀ {G}, Cond G → ∃ n, Stem G n
  /-- A common extension of two conditions with the same stem. -/
  join : Set ℕ → Set ℕ → Set ℕ
  ar_join : ∀ {𝒩 : Set (Set ℕ)}, ArithClosed 𝒩 → ∀ {G U}, G ∈ 𝒩 → U ∈ 𝒩 → join G U ∈ 𝒩
  join_spec : ∀ {G U n}, Cond G → Cond U → Stem G n → Stem U n →
    Cond (join G U) ∧ Stem (join G U) n ∧ Le (join G U) G ∧ Le (join G U) U

namespace RealPoset

variable (Q : RealPoset.{u})

/-- The assignment which gives the first three variables the values `w`, `P`, `p` and all later ones
the value `q`. -/
@[expose] noncomputable def asg (w P p q : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => w
  | 1 => p
  | 2 => q
  | 3 => P
  | _ => w

private theorem pure_asg {F : (ℕ → ZFSet.{u}) → Prop} (hF : PureDelta0 F) (a b c d : ℕ) :
    PureFormula (fun _ ρ ↦ F (asg (ρ a) (ρ b) (ρ c) (ρ d))) := by
  refine ((hF.reindex fun | 0 => a | 1 => c | 2 => d | 3 => b | _ => a).toPureFormula).of_iff
    fun _ _ ρ _ ↦ ?_
  have : (ρ ∘ fun | 0 => a | 1 => c | 2 => d | 3 => b | _ => a : ℕ → ZFSet.{u}) =
      asg (ρ a) (ρ b) (ρ c) (ρ d) := by
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | 2 => rfl
    | 3 => rfl
    | _ + 4 => rfl
  rw [this]

theorem exists_formulas : ∃ C L : (ℕ → ZFSet.{u}) → Prop, PureDelta0 C ∧ PureDelta0 L ∧
    (∀ G U, C (asg ZFSet.omega primSet (natSet G) (natSet U)) ↔ Q.Cond G) ∧
    ∀ G U, L (asg ZFSet.omega primSet (natSet G) (natSet U)) ↔ Q.Le G U := by
  obtain ⟨C, hC, h⟩ := PAr.sentence Q.par_cond
  obtain ⟨L, hL, h'⟩ := PAr.sentence Q.par_le
  exact ⟨C, L, hC, hL, fun G U ↦ h _ rfl rfl G U rfl rfl, fun G U ↦ h' _ rfl rfl G U rfl rfl⟩

end RealPoset

/-- The relation `R` on `O` is a copy of the poset `Q` in the model `N`. The set `e` pairs each
element of `O` with a condition. -/
structure IsRealCopy (Q : RealPoset.{u}) (N : Set ZFSet.{u}) (R O e : ZFSet.{u}) : Prop where
  total : ∀ ξ ∈ O, ∃ G ∈ reals N, Q.Cond G ∧ ZFSet.pair ξ (natSet G) ∈ e
  surj : ∀ G ∈ reals N, Q.Cond G → ∃ ξ ∈ O, ZFSet.pair ξ (natSet G) ∈ e
  zero : ZFSet.pair ∅ ∅ ∈ e
  le_iff : ∀ ξ ∈ O, ∀ η ∈ O, ∀ G ∈ reals N, ∀ U ∈ reals N, Q.Cond G → Q.Cond U →
    ZFSet.pair ξ (natSet G) ∈ e → ZFSet.pair η (natSet U) ∈ e → (ZFSet.pair ξ η ∈ R ↔ Q.Le G U)

namespace RealPoset

variable (Q : RealPoset.{u})

/-- The set `natSet ∅` is empty. -/
theorem natSet_empty : natSet.{u} ∅ = ∅ := (ZFSet.eq_empty _).mpr fun _ h ↦ by
  obtain ⟨-, n, hn, -⟩ := ZFSet.mem_sep.mp h
  exact hn

private def Raw (C L : (ℕ → ZFSet.{u}) → Prop) (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ w ∈ T, ∃ P ∈ T, ∃ e ∈ T, ρ 2 = ZFSet.pair w P ∧
    ((∀ ξ ∈ ρ 1, ∃ p ∈ T, p ⊆ w ∧ C (asg w P p p) ∧ ZFSet.pair ξ p ∈ e) ∧
    ((∀ p ∈ T, p ⊆ w → C (asg w P p p) → ∃ ξ ∈ ρ 1, ZFSet.pair ξ p ∈ e) ∧
    ((∀ z ∈ w, z = ∅ → ZFSet.pair z z ∈ e) ∧
    ∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1, ∀ p ∈ T, ∀ q ∈ T, p ⊆ w → q ⊆ w → C (asg w P p p) → C (asg w P q q) →
      ZFSet.pair ξ p ∈ e → ZFSet.pair η q ∈ e →
        ((ZFSet.pair ξ η ∈ ρ 0 → L (asg w P p q)) ∧ (L (asg w P p q) → ZFSet.pair ξ η ∈ ρ 0)))))

private theorem pure_raw {C L : (ℕ → ZFSet.{u}) → Prop} (hC : PureDelta0 C) (hL : PureDelta0 L) :
    PureFormula (Raw C L) := by
  unfold Raw
  refine pure_ex (pure_ex (pure_ex (PureFormula.and (PureDelta0.isPair 2 1 5).toPureFormula ?_)))
  pure_terms
  all_goals first | exact pure_asg hC _ _ _ _ | exact pure_asg hL _ _ _ _

/-- The first-order property that defines the copies. -/
theorem exists_property : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (R O : ZFSet.{u}),
      (Φ N (FSBook.env R O (ZFSet.pair ZFSet.omega primSet)) ↔ ∃ e ∈ N, IsRealCopy Q N R O e) := by
  obtain ⟨C, L, hC, hL, hCi, hLi⟩ := Q.exists_formulas
  refine ⟨Raw C L, pure_raw hC hL, fun N _ R O ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨w, -, P, -, e, he, hp, h1, h2, h3, h4⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair ZFSet.omega primSet = _ from hp)
    refine ⟨e, he, fun ξ hξ ↦ ?_, fun G hG hGc ↦ ?_, h3 ∅ ZFSet.omega_zero rfl,
      fun ξ hξ η hη G hG U hU hGc hUc h5 h6 ↦ ?_⟩
    · obtain ⟨p, hp, hpw, hpC, h⟩ := h1 ξ hξ
      obtain ⟨G, rfl⟩ := exists_natSet hpw
      exact ⟨G, hp, (hCi G G).mp hpC, h⟩
    · exact h2 _ hG (natSet_subset G) ((hCi G G).mpr hGc)
    · exact (iff_def.mpr (h4 ξ hξ η hη _ hG _ hU (natSet_subset G) (natSet_subset U)
        ((hCi G G).mpr hGc) ((hCi U U).mpr hUc) h5 h6)).trans (hLi G U)
  · rintro ⟨e, he, h⟩
    refine ⟨_, omega_mem, _, primSet_mem, e, he, rfl, fun ξ hξ ↦ ?_, fun p hp hpw hpC ↦ ?_, ?_,
      fun ξ hξ η hη p hp q hq hpw hqw hpC hqC h5 h6 ↦ ?_⟩
    · obtain ⟨G, hG, hGc, h⟩ := h.total ξ hξ
      exact ⟨_, hG, natSet_subset G, (hCi G G).mpr hGc, h⟩
    · obtain ⟨G, rfl⟩ := exists_natSet hpw
      exact h.surj G hp ((hCi G G).mp hpC)
    · rintro _ - rfl
      exact h.zero
    · obtain ⟨G, rfl⟩ := exists_natSet hpw
      obtain ⟨U, rfl⟩ := exists_natSet hqw
      exact iff_def.mp ((h.le_iff ξ hξ η hη G hp U hq ((hCi G G).mp hpC) ((hCi U U).mp hqC)
        h5 h6).trans (hLi G U).symm)

variable {Q} {N : Set ZFSet.{u}} [TransitiveModel N]

private theorem definable_asg {F : (ℕ → ZFSet.{u}) → Prop} (hF : PureDelta0 F) :
    Definable2 N (fun p q ↦ F (asg ZFSet.omega primSet p q)) := by
  have hP : primSet.{u} ∈ N := primSet_mem
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  refine ((hF.reindex fun | 0 => 2 | 1 => 0 | 2 => 1 | 3 => 3 | _ => 2).toDefinable2 (M := N)
    [ZFSet.omega, primSet] (by simp [hP, hw])).of_iff fun ρ _ ↦ ?_
  refine iff_of_eq (congrArg F ?_)
  funext i
  match i with
  | 0 => rfl
  | 1 => rfl
  | 2 => rfl
  | 3 => rfl
  | _ + 4 => rfl

/-- The empty set of natural numbers belongs to each model. -/
theorem empty_mem_reals : ∅ ∈ reals N :=
  show natSet ∅ ∈ N from natSet_empty ▸ empty_mem N

/-- Under the continuum hypothesis the poset has a copy on `ω₁`. -/
theorem exists_isRealCopy (Q : RealPoset.{u}) (hCH : CHIn N) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
      ∃ e ∈ N, IsRealCopy Q N R (aleph1In N) e := by
  obtain ⟨C, L, hC, hL, hCi, hLi⟩ := Q.exists_formulas
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hC' := definable_asg (N := N) hC
  have hL' := definable_asg (N := N) hL
  let F := ZFSet.sep (fun p ↦ C (asg ZFSet.omega primSet p p)) (powersetIn N ZFSet.omega)
  have hFM : F ∈ N := sep_mem_of_definable (by zfdef [hC']) (powersetIn_mem hW)
  have hF {G : Set ℕ} : natSet G ∈ F ↔ G ∈ reals N ∧ Q.Cond G :=
    ZFSet.mem_sep.trans (and_congr ((mem_powersetIn hW).trans (and_iff_left (natSet_subset G)))
      (hCi G G))
  have hF' {p : ZFSet.{u}} (hp : p ∈ F) : ∃ G ∈ reals N, Q.Cond G ∧ p = natSet G := by
    obtain ⟨G, rfl⟩ := exists_natSet ((mem_powersetIn hW).mp (ZFSet.mem_sep.mp hp).1).2
    exact ⟨G, (hF.mp hp).1, (hF.mp hp).2, rfl⟩
  have hz : ∅ ∈ F := natSet_empty.{u} ▸ hF.mpr ⟨empty_mem_reals, Q.empty⟩
  have hFi : HasInjectionIn N F (aleph1In N) := hasInjectionIn_trans hFM (powersetIn_mem hW) h1
    (hasInjectionIn_of_subset hFM ZFSet.sep_subset) hCH
  obtain ⟨e, he, hef, hes, he0⟩ := exists_pointed h1 hFM (omega_subset_aleph1In ZFSet.omega_zero)
    hz (hasSurjectionIn_of_hasInjectionIn hFM h1 hz hFi)
  let R := ZFSet.pairSep (fun ξ η ↦ ∃ p ∈ F, ∃ q ∈ F, ZFSet.pair ξ p ∈ e ∧ ZFSet.pair η q ∈ e ∧
    L (asg ZFSet.omega primSet p q)) (aleph1In N) (aleph1In N)
  have hR : R ∈ N := pairSep_mem (by zfdef [hL']) h1 h1
  refine ⟨R, hR, fun z hz ↦ ?_, e, he, fun ξ hξ ↦ ?_, fun G hG hGc ↦ ?_, he0,
    fun ξ hξ η hη G hG U hU hGc hUc h5 h6 ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨p, hp, -⟩ := hef.2 ξ hξ
    obtain ⟨G, hG, hGc, rfl⟩ := hF' (ZFSet.pair_mem_prod.mp (hef.1 hp)).2
    exact ⟨G, hG, hGc, hp⟩
  · exact hes _ (hF.mpr ⟨hG, hGc⟩)
  · rw [← hLi, ZFSet.mem_pairSep]
    constructor
    · rintro ⟨ξ', -, η', -, he, p, -, q, -, h7, h8, h9⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [(isFunction_of_isFunc hef).2 _ _ _ h5 h7, (isFunction_of_isFunc hef).2 _ _ _ h6 h8]
    · exact fun h ↦ ⟨ξ, hξ, η, hη, rfl, _, hF.mpr ⟨hG, hGc⟩, _, hF.mpr ⟨hU, hUc⟩, h5, h6, h⟩

end RealPoset

namespace IsRealCopy

variable {Q : RealPoset.{u}} {N : Set ZFSet.{u}} {R O e : ZFSet.{u}} (h : IsRealCopy Q N R O e)
include h

/-- The copied relation is reflexive. -/
theorem refl {ξ : ZFSet.{u}} (hξ : ξ ∈ O) : ZFSet.pair ξ ξ ∈ R := by
  obtain ⟨G, hG, hGc, h1⟩ := h.total ξ hξ
  exact (h.le_iff ξ hξ ξ hξ G hG G hG hGc hGc h1 h1).mpr (Q.refl hGc)

/-- The element `∅` is the weakest condition. -/
theorem le_zero [TransitiveModel N] (h0 : ∅ ∈ O) {ξ : ZFSet.{u}} (hξ : ξ ∈ O) :
    ZFSet.pair ξ ∅ ∈ R := by
  obtain ⟨G, hG, hGc, h1⟩ := h.total ξ hξ
  exact (h.le_iff ξ hξ ∅ h0 G hG ∅ RealPoset.empty_mem_reals hGc Q.empty h1
    (RealPoset.natSet_empty.{u} ▸ h.zero)).mpr (Q.le_empty hGc)

/-- The copied relation is transitive. -/
theorem trans {ξ η ζ : ZFSet.{u}} (hξ : ξ ∈ O) (hη : η ∈ O) (hζ : ζ ∈ O)
    (h1 : ZFSet.pair ξ η ∈ R) (h2 : ZFSet.pair η ζ ∈ R) : ZFSet.pair ξ ζ ∈ R := by
  obtain ⟨G, hG, hGc, h3⟩ := h.total ξ hξ
  obtain ⟨U, hU, hUc, h4⟩ := h.total η hη
  obtain ⟨V, hV, hVc, h5⟩ := h.total ζ hζ
  exact (h.le_iff ξ hξ ζ hζ G hG V hV hGc hVc h3 h5).mpr (Q.trans hGc hUc hVc
    ((h.le_iff ξ hξ η hη G hG U hU hGc hUc h3 h4).mp h1)
    ((h.le_iff η hη ζ hζ U hU V hV hUc hVc h4 h5).mp h2))

/-- The poset is `σ`-centred, since conditions with the same stem are compatible. -/
theorem isSigmaCentredIn [TransitiveModel N] {P : ForcingPoset N} (hP : P.P = O) (hR : P.le = R)
    (he : e ∈ N) : IsSigmaCentredIn N P := by
  have hO : O ∈ N := hP ▸ P.P_mem
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hpr : primSet.{u} ∈ N := primSet_mem
  obtain ⟨C, hC, hCi⟩ := PAr.sentence Q.par_cond
  obtain ⟨S, hS, hSi⟩ := Q.par_stem
  let ρ (n p : ZFSet.{u}) : ℕ → ZFSet.{u}
    | 0 => n
    | 1 => p
    | 2 => p
    | 3 => primSet
    | _ => ZFSet.omega
  have hdef {F : (ℕ → ZFSet.{u}) → Prop} (hF : PureDelta0 F) :
      Definable2 N (fun n p ↦ F (ρ n p)) := by
    refine ((hF.reindex fun | 0 => 0 | 1 => 1 | 2 => 1 | 3 => 2 | _ => 3).toDefinable2 (M := N)
      [primSet, ZFSet.omega] (by simp [hpr, hw])).of_iff fun ρ _ ↦ iff_of_eq (congrArg F ?_)
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | 2 => rfl
    | 3 => rfl
    | _ + 4 => rfl
  have hC' := hdef hC
  have hS' := hdef hS
  have hpw := powersetIn_mem hw
  have hci (n : ZFSet.{u}) (G : Set ℕ) : C (ρ n (natSet G)) ↔ Q.Cond G :=
    hCi _ rfl rfl G G rfl rfl
  have hsi (n : ℕ) (G : Set ℕ) : S (ρ (zfNat n) (natSet G)) ↔ Q.Stem G n :=
    (hSi _ rfl rfl G G n rfl rfl rfl).trans (by simp)
  let Z (n p : ZFSet.{u}) := C (ρ n p) ∧ S (ρ n p)
  let I := ZFSet.sep (fun n ↦ ∃ p ∈ powersetIn N ZFSet.omega, Z n p) ZFSet.omega
  have hI : I ∈ N := sep_mem_of_definable (by zfdef [hC', hS']) hw
  let W := ZFSet.pairSep (fun n ξ ↦ ∃ p ∈ powersetIn N ZFSet.omega.{u}, Z n p ∧
    ZFSet.pair ξ p ∈ e) I O
  have hWm {n ξ : ZFSet.{u}} : ZFSet.pair n ξ ∈ W ↔ n ∈ I ∧ ξ ∈ O ∧
      ∃ p ∈ powersetIn N ZFSet.omega.{u}, Z n p ∧ ZFSet.pair ξ p ∈ e := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨n', hn, ξ', hξ, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hn, hξ, h⟩
    · exact fun ⟨hn, hξ, h⟩ ↦ ⟨n, hn, ξ, hξ, rfl, h⟩
  have hreal {p : ZFSet.{u}} (hp : p ∈ powersetIn N ZFSet.omega.{u}) :
      ∃ G ∈ reals N, p = natSet G := by
    obtain ⟨hp, hpw⟩ := (mem_powersetIn hw).mp hp
    obtain ⟨G, rfl⟩ := exists_natSet hpw
    exact ⟨G, hp, rfl⟩
  have hreal' {G : Set ℕ} (hG : G ∈ reals N) : natSet.{u} G ∈ powersetIn N ZFSet.omega :=
    (mem_powersetIn hw).mpr ⟨hG, natSet_subset G⟩
  have hc : IndependentSplitting.IsCentring N O R I W :=
    { index_mem := hI
      mem := pairSep_mem (by zfdef [hC', hS']) hI hO
      countable := hasInjectionIn_of_subset hI ZFSet.sep_subset
      total := fun ξ hξ ↦ by
        obtain ⟨G, hG, hGc, h1⟩ := h.total ξ hξ
        obtain ⟨n, hn⟩ := Q.exists_stem hGc
        have hZ : Z (zfNat n) (natSet G) := ⟨(hci _ G).mpr hGc, (hsi n G).mpr hn⟩
        have hnI : zfNat.{u} n ∈ I := ZFSet.mem_sep.mpr ⟨zfNat_mem_omega n, _, hreal' hG, hZ⟩
        exact ⟨_, hnI, hWm.mpr ⟨hnI, hξ, _, hreal' hG, hZ, h1⟩⟩
      nonempty := fun n hn ↦ by
        obtain ⟨p, hp, hZ⟩ := (ZFSet.mem_sep.mp hn).2
        obtain ⟨G, hG, rfl⟩ := hreal hp
        obtain ⟨ξ, hξ, h1⟩ := h.surj G hG ((hci _ G).mp hZ.1)
        exact ⟨ξ, hξ, hWm.mpr ⟨hn, hξ, _, hp, hZ, h1⟩⟩
      directed := fun n hn ξ hξ η hη h1 h2 ↦ by
        obtain ⟨-, -, p, hp, hpZ, h8⟩ := hWm.mp h1
        obtain ⟨-, -, q, hq, hqZ, h9⟩ := hWm.mp h2
        obtain ⟨G, hG, rfl⟩ := hreal hp
        obtain ⟨U, hU, rfl⟩ := hreal hq
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hn).1
        have hGc := (hci _ G).mp hpZ.1
        have hUc := (hci _ U).mp hqZ.1
        obtain ⟨h3, h4, h5, h6⟩ := Q.join_spec hGc hUc ((hsi n G).mp hpZ.2) ((hsi n U).mp hqZ.2)
        have hJ : Q.join G U ∈ reals N := Q.ar_join arithClosed_reals hG hU
        obtain ⟨ζ, hζ, h7⟩ := h.surj _ hJ h3
        exact ⟨ζ, hζ, hWm.mpr ⟨hn, hζ, _, hreal' hJ, ⟨(hci _ _).mpr h3, (hsi n _).mpr h4⟩, h7⟩,
          (h.le_iff ζ hζ ξ hξ _ hJ G hG h3 hGc h7 h8).mpr h5,
          (h.le_iff ζ hζ η hη _ hJ U hU h3 hUc h7 h9).mpr h6⟩ }
  exact hc.isSigmaCentredIn hP hR

end IsRealCopy

/-- Over a model of the continuum hypothesis there is a finite support iteration of length `ω₂`
whose iterands are copies of the poset. -/
theorem RealPoset.exists_book (Q : RealPoset.{u}) (M : CTM.{u}) (hCH : CHIn M.carrier) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book),
      ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
        ∃ hG : FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α),
          ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
            IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf
              (ZFSet.mem_insert_of_mem _ hα) (apply_mem_codomain hbf hα) hG.1 hK) ∧
            ∃ e ∈ (M.extend _ hK).carrier, IsRealCopy Q (M.extend _ hK).carrier
              (fsEvalRel M.carrier (apply book α) (genericSet (FSBook.before M hb hbf hα) K))
              (aleph1In M.carrier) e := by
  obtain ⟨Φ, hΦ, hspec⟩ := Q.exists_property
  obtain ⟨book, hb, hbf, h⟩ := FSBook.exists_book M hΦ (p := ZFSet.pair ZFSet.omega primSet)
      (pair_mem omega_mem primSet_mem) fun book hb hbf α hα K hK ↦ by
    have hccc := fsIter_hasCCC M hb hbf α (ZFSet.mem_insert_of_mem _ hα)
    have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
      ccc_aleph1In_eq M _ hccc hK
    have hCH' : CHIn (M.extend _ hK).carrier := by
      have := b3_ch_ccc_powerset_omega_bound M _ hccc aleph1In_mem omega_subset_aleph1In
        (b3_hasInjectionIn_funsIn_omega_aleph1_of_ch hCH) (b3_hasInjectionIn_fsDomain_aleph1 hα) hK
      change HasInjectionIn _ (powersetIn _ ZFSet.omega) (aleph1In _)
      rwa [h1]
    obtain ⟨R, hR, hRs, h⟩ := exists_isRealCopy Q hCH'
    rw [h1] at hRs h
    exact ⟨R, hR, hRs, (hspec _ _ _).mpr h⟩
  refine ⟨book, hb, hbf, fun α hα ↦ ?_⟩
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have hF := apply_mem_codomain hbf hα
  have hc (K) (hK : IsGeneric (FSBook.before M hb hbf hα) K) := (hspec _ _ _).mp (h α hα K hK)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) (apply book α) := by
    refine (fsIter_isPreorder_iff M hb hbf hα' hF).mpr fun K hK ↦ ?_
    obtain ⟨e, he, hc⟩ := hc K hK
    refine ⟨fun ξ hξ ↦ hc.refl hξ, fun ξ hξ ↦ hc.le_zero h0 hξ, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact hc.trans hξ hη (mem_fsEvalRel.mp h2).2.1 h1 h2
  have hs (K) (hK : IsGeneric (FSBook.before M hb hbf hα) K) :
      IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf hα' hF hpre hK) := by
    obtain ⟨e, he, hc⟩ := hc K hK
    exact hc.isSigmaCentredIn rfl rfl he
  exact ⟨⟨hpre, (fsIter_isCCC_iff M hb hbf hα' hF hpre (fsIter_hasCCC M hb hbf α hα')).mpr
    fun K hK ↦ isSigmaCentredIn_implies_hasCCC _ (hs K hK)⟩, fun K hK ↦ ⟨hs K hK, hc K hK⟩⟩

end TopologyByExample.Forcing
