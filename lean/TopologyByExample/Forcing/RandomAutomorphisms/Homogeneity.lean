/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnModels.RandomValues
public import TopologyByExample.Forcing.RandomAutomorphisms.CoinMaps
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Unpredictable.Extend
import all TopologyByExample.Forcing.ColumnModels.RandomValues
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.RandomExtension.PartitionGeneric
import all TopologyByExample.Forcing.RandomExtension.PartitionReading
import all TopologyByExample.Forcing.RandomSouslin.QSet
import all TopologyByExample.Forcing.RandomSouslin.Random
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import all TopologyByExample.Forcing.Universe.Partition

/-!
# Homogeneity of random forcing

Each generic filter for adding `κ` random reals is given by a sequence `x` of coin tosses. A map of
sequences of coin tosses which preserves the null sets, and whose values on generic sequences are
defined by a formula, maps generic sequences to generic sequences. So the following changes of a
generic sequence give generic sequences with the same extension:

* a permutation of the coordinates which belongs to the ground model;
* the addition of a real `R` of the extension to the coordinates in the range of an injection
  `a : ω → κ` of the ground model, if `R` is read from coordinates outside this range.

A name in which only conditions with support in `S` occur has the same value for two sequences which
agree on `S`.

* `exists_point`: generic filters are given by sequences of coin tosses.
* `isGeneric_of_quasiMeasurePreserving`: the general principle.
* `isGeneric_permute`, `model_permute`: permutations.
* `isGeneric_translate`, `model_translate`: translations.
* `val_eq_of_agree`: names with support in a set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.RandomColumns Forcing.RandomPartition
open Forcing.BorelIn MeasureTheory

/-! ### Conditions and sequences -/

/-- The function `g` gives a branch of the tree of the condition `p`. -/
private def Branch (w g p : ZFSet.{u}) : Prop :=
  ∃ e T, p = ZFSet.pair e T ∧ ∀ n ∈ w, ∃ t ∈ T, dom t = n ∧ Follows g e t

private theorem branch_def (w g p : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Branch (ρ w) (ρ g) (ρ p)) :=
  .bex_pair p (.ball (w + 2) (.bex 1 ((rnd_pureDelta0_domEq 0 1).and
    (pureDelta0_follows (g + 4) 3 0))))

variable {M : CTM.{u}} {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hω : ZFSet.omega.{u} ⊆ κ)
  {x y : ZFSet.{u} → Bool} {S e p q : ZFSet.{u}}

private theorem follows_iff (he : IsInjection ZFSet.omega κ e) {t : ZFSet.{u}}
    (ht : t ∈ rndBinSeqs) {n : ℕ} (hn : dom t = zfNat n) :
    Follows (graph x κ) e t ↔ t = word (along x e) n := by
  refine ⟨fun h ↦ ?_, fun h ↦ h ▸ follows_word he x n⟩
  obtain ⟨z, m, rfl⟩ := exists_word ht
  obtain rfl : m = n := zfNat_injective ((dom_word z m).symm.trans hn)
  refine word_eq_iff.mpr fun i hi ↦ bit_injective ?_
  exact (pair_mem_graph.mp (h.apply (pair_along he i) (pair_mem_word.mpr ⟨i, hi, rfl, rfl⟩))).2

private theorem branch_iff (hp : p ∈ (randomPoset M.carrier κ hκ hω).P) :
    Branch ZFSet.omega (graph x κ) p ↔ x ∈ randomSet p := by
  obtain ⟨e, T, rfl⟩ := exists_eq_cond hκ hω hp
  obtain ⟨-, hei, -, -, hT, -⟩ := (cond_iff hκ hω).mp hp
  constructor
  · rintro ⟨e', T', he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine ⟨_, _, rfl, fun n ↦ ?_⟩
    obtain ⟨t, ht, hd, hf⟩ := h _ (zfNat_mem_omega n)
    rw [(follows_iff hei (hT.1.1 ht) hd).mp hf] at ht
    exact ht
  · rintro ⟨e', T', he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine ⟨_, _, rfl, fun n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, h n, dom_word (along x e) n, follows_word hei x n⟩

private theorem exists_eq_graph {g : ZFSet.{u}} (hg : ZFSet.IsFunc κ (zfNat 2) g) :
    ∃ x : ZFSet.{u} → Bool, g = graph x κ := by
  classical
  refine ⟨fun ξ ↦ decide (ZFSet.pair ξ (zfNat 1) ∈ g), ?_⟩
  have h1 {ξ b : ZFSet.{u}} (h : ZFSet.pair ξ b ∈ g) :
      b = bit (decide (ZFSet.pair ξ (zfNat 1) ∈ g)) := by
    rcases eq_zero_or_one_of_mem_two (ZFSet.pair_mem_prod.mp (hg.1 h)).2 with rfl | rfl
    · have : ZFSet.pair ξ (zfNat 1) ∉ g := fun h' ↦
        zfNat_zero_ne_one ((isFunction_of_isFunc hg).2 _ _ _ h h')
      simp only [this, decide_false, bit, Bool.false_eq_true, ite_false]
    · simp [h, bit]
  ext z
  constructor
  · intro hz
    obtain ⟨ξ, hξ, b, -, rfl⟩ := ZFSet.mem_prod.mp (hg.1 hz)
    exact pair_mem_graph.mpr ⟨hξ, h1 hz⟩
  · intro hz
    obtain ⟨ξ, hξ, b, -, rfl⟩ := ZFSet.mem_prod.mp ((graph_isFunc _ κ).1 hz)
    obtain ⟨c, hc, -⟩ := hg.2 ξ hξ
    rwa [(pair_mem_graph.mp hz).2, ← h1 hc]

theorem graph_eq_iff : graph x κ = graph y κ ↔ ∀ ξ ∈ κ, x ξ = y ξ := by
  constructor
  · intro h ξ hξ
    exact bit_injective (pair_mem_graph.mp (h ▸ pair_mem_graph.mpr ⟨hξ, rfl⟩ :
      ZFSet.pair ξ (bit (x ξ)) ∈ graph y κ)).2
  · intro h
    ext z
    constructor <;> intro hz
    · obtain ⟨ξ, hξ, b, -, rfl⟩ := ZFSet.mem_prod.mp ((graph_isFunc _ κ).1 hz)
      exact pair_mem_graph.mpr ⟨hξ, h ξ hξ ▸ (pair_mem_graph.mp hz).2⟩
    · obtain ⟨ξ, hξ, b, -, rfl⟩ := ZFSet.mem_prod.mp ((graph_isFunc _ κ).1 hz)
      exact pair_mem_graph.mpr ⟨hξ, (h ξ hξ).symm ▸ (pair_mem_graph.mp hz).2⟩

/-- Whether a condition belongs to the filter of `x` depends only on the coordinates in its
support. -/
theorem mem_pointFilter_iff_of_agree {T : ZFSet.{u}} (h : ∀ ξ ∈ ran e, x ξ = y ξ) :
    ZFSet.pair e T ∈ pointFilter M hκ hω x ↔ ZFSet.pair e T ∈ pointFilter M hκ hω y := by
  refine and_congr_right fun hp ↦ ?_
  obtain ⟨-, hei, -⟩ := (cond_iff hκ hω).mp hp
  simp only [randomSet_pair]
  have he : along x e = along y e := funext fun i ↦ h _ (mem_ran.mpr ⟨_, pair_along hei i⟩)
  exact forall_congr' fun n ↦ by
    change word (along x e) n ∈ T ↔ word (along y e) n ∈ T
    rw [he]

/-- A name in which only conditions with support in `S` occur has the same value for sequences
which agree on `S`. -/
theorem val_eq_of_agree {A τ : ZFSet.{u}} (hA : ∀ p ∈ A, ∃ e T, p = ZFSet.pair e T ∧ ran e ⊆ S)
    (hτ : IsName A τ) (h : ∀ ξ ∈ S, x ξ = y ξ) :
    val (pointFilter M hκ hω x) τ = val (pointFilter M hκ hω y) τ := by
  refine Unpredictable.val_congr (A := A) (fun p hp ↦ ?_) hτ
  obtain ⟨e, T, rfl, he⟩ := hA p hp
  exact mem_pointFilter_iff_of_agree hκ hω fun ξ hξ ↦ h ξ (he hξ)

/-- Each generic filter is given by a sequence of coin tosses. -/
theorem exists_point {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) :
    ∃ x, G = pointFilter M hκ hω x := by
  obtain ⟨g, hgN, hg⟩ := exists_genericFun M hκ hω hG
  obtain ⟨x, rfl⟩ := exists_eq_graph hg.1
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  refine ⟨x, Set.ext fun p ↦ ⟨fun hp ↦ ⟨hG.subset hp, (branch_iff hκ hω (hG.subset hp)).mp ?_⟩,
    fun ⟨hp, hx⟩ ↦ ?_⟩⟩
  · obtain ⟨e, T, rfl⟩ := exists_eq_cond hκ hω (hG.subset hp)
    exact ⟨e, T, rfl, hg.2 _ ((mem_genericSet hG.subset).mpr hp) e T rfl⟩
  · obtain ⟨e, T, rfl⟩ := exists_eq_cond hκ hω hp
    obtain ⟨heM, hei, -⟩ := (cond_iff hκ hω).mp hp
    obtain ⟨y, hy⟩ := exists_along hgN (hs heM) hg.1 hei.1
    refine mem_of_branch M hκ hω hG hg hgN hp hy fun n ↦ ?_
    rw [← hy.eq_str (graph_isFunc x κ) hei.1 (word_mem _ _) (follows_word hei x n) (dom_word _ n)]
    rw [randomSet_pair] at hx
    exact hx n

/-- The extension given by `y` is contained in each extension which contains the coordinates
of `y`. -/
theorem model_subset (hx : IsGeneric (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω x))
    (hy : IsGeneric (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω y))
    (h : graph y κ ∈ (model M hκ hω hx).carrier) :
    (model M hκ hω hy).carrier ⊆ (model M hκ hω hx).carrier := by
  have hs : M.carrier ⊆ (model M hκ hω hx).carrier := subset_genericExtension _ hx.one_mem
  refine genericExtension_subset_of_mem _ hy.subset hs ?_
  have hP := hs (randomPoset M.carrier κ hκ hω).P_mem
  have he : genericSet (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω y) =
      ZFSet.sep (Branch ZFSet.omega (graph y κ)) (randomPoset M.carrier κ hκ hω).P := by
    ext p
    rw [mem_genericSet hy.subset, ZFSet.mem_sep]
    exact and_congr_right fun hp ↦ (branch_iff hκ hω hp).symm
  rw [he]
  exact sep_mem_of_definable (((branch_def 1 2 0).toDefinable1 [ZFSet.omega, graph y κ] (by
    simp [omega_mem (M := (model M hκ hω hx).carrier), h])).of_iff fun _ _ ↦ Iff.rfl) hP

/-! ### The general principle -/

/-- A sequence whose filter agrees with the filter of `x` agrees with `x` on `κ`. -/
private theorem eq_of_filter (h : ∀ p ∈ (randomPoset M.carrier κ hκ hω).P,
    y ∈ randomSet p ↔ x ∈ randomSet p) : graph y κ = graph x κ := by
  refine graph_eq_iff.mpr fun ξ hξ ↦ ?_
  obtain ⟨p, hp, hc⟩ := exists_isCoin hκ hω hξ
  have := h p hp
  rw [hc.randomSet hκ hω hp] at this
  exact Bool.eq_iff_iff.mpr this

/-- The function `g` is given by the filter `H`, the function `W` is given by `Φ` from `g`, and it
is a branch of `p` and `p'`, but not of any member of `A`. -/
private def Fails (T : Set ZFSet.{u}) (Φ : (ℕ → ZFSet.{u}) → Prop) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ g ∈ T, ∃ W ∈ T, ZFSet.IsFunc (ρ 1) (ρ 7) g ∧ (∀ p ∈ ρ 2, Branch (ρ 6) g p ↔ p ∈ ρ 0) ∧
    Φ (envCons W (envCons g fun n ↦ ρ (n + 8))) ∧ Branch (ρ 6) W (ρ 3) ∧ Branch (ρ 6) W (ρ 4) ∧
      ∀ r ∈ ρ 5, ¬ Branch (ρ 6) W r

private theorem fails_def {Φ : (ℕ → ZFSet.{u}) → Prop} (hΦ : PureDelta0 Φ) :
    PureFormula (fun T ρ ↦ Fails T Φ ρ) := by
  have h1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ p ∈ ρ 4, Branch (ρ 8) (ρ 1) p ↔ p ∈ ρ 2) :=
    .ball 4 ((branch_def 9 2 0).iff (.mem 0 3))
  have h2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ r ∈ ρ 7, ¬ Branch (ρ 8) (ρ 0) r) :=
    .ball 7 (branch_def 9 1 0).not
  have h3 := hΦ.reindex (fun | 0 => 0 | 1 => 1 | n + 2 => n + 10)
  refine (((PureDelta0.isFunc 3 9 1).and (h1.and (h3.and ((branch_def 8 0 5).and
    ((branch_def 8 0 6).and h2))))).toPureFormula.ex.ex).of_iff fun T _ ρ _ ↦ ?_
  refine exists_congr fun g ↦ and_congr_right fun _ ↦ exists_congr fun W ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr_left fun _ ↦ ?_
  refine iff_of_eq (congrArg Φ (funext fun n ↦ ?_))
  match n with
  | 0 => rfl
  | 1 => rfl
  | n + 2 => rfl

/-- **Generic sequences are mapped to generic sequences** by a map which preserves the null sets,
if its value on each generic sequence is given by a formula with parameters in the ground
model. -/
theorem isGeneric_of_quasiMeasurePreserving {Θ : (ZFSet.{u} → Bool) → ZFSet.{u} → Bool}
    (hΘ : QuasiMeasurePreserving Θ coinMeasure coinMeasure)
    {Φ : (ℕ → ZFSet.{u}) → Prop} (hΦ : PureDelta0 Φ) {σ : ℕ → ZFSet.{u}}
    (hσ : ∀ n, σ n ∈ M.carrier)
    (hmem : ∀ (x) (hx : IsGeneric (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω x)),
      graph (Θ x) κ ∈ (model M hκ hω hx).carrier)
    (hdef : ∀ x, IsGeneric (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω x) → ∀ W,
      Φ (envCons W (envCons (graph x κ) σ)) ↔ W = graph (Θ x) κ)
    (hx : IsGeneric (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω x)) :
    IsGeneric (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω (Θ x)) := by
  let P := randomPoset M.carrier κ hκ hω
  -- a property of almost all sequences holds for the image of `x`
  have key {p p' A : ZFSet.{u}} (hp : p ∈ P.P) (hp' : p' ∈ P.P) (hA : A ∈ M.carrier)
      (hAP : A ⊆ P.P) (h : ∀ᵐ z ∂coinMeasure, z ∈ randomSet p → z ∈ randomSet p' →
        ∃ r ∈ A, z ∈ randomSet r) (h1 : Θ x ∈ randomSet p) (h2 : Θ x ∈ randomSet p') :
      ∃ r ∈ A, Θ x ∈ randomSet r := by
    by_contra hno
    push Not at hno
    let σ' : ℕ → ZFSet.{u} := fun
      | 0 => κ | 1 => P.P | 2 => p | 3 => p' | 4 => A | 5 => ZFSet.omega | 6 => zfNat 2
      | n + 7 => σ n
    have hσ' (n : ℕ) : σ' n ∈ M.carrier := by
      match n with
      | 0 => exact hκ
      | 1 => exact P.P_mem
      | 2 => exact trans P.P_mem hp
      | 3 => exact trans P.P_mem hp'
      | 4 => exact hA
      | 5 => exact omega_mem
      | 6 => exact two_mem
      | n + 7 => exact hσ n
    let τ : ℕ → ZFSet.{u} := envCons (gDot P.P P.one) fun n ↦ check P.one (σ' n)
    have hτ (n : ℕ) : τ n ∈ M.carrier := by
      cases n with
      | zero => exact gDot_mem P
      | succ n => exact check_mem P.one_mem (hσ' n)
    have hτn (n : ℕ) : IsName P.P (τ n) := by
      cases n with
      | zero => exact isName_gDot P.one_mem_P
      | succ n => exact isName_check P.one_mem_P _
    have hv {H : Set ZFSet.{u}} (hH : IsGeneric P H) :
        val H ∘ τ = envCons (genericSet P H) σ' := by
      funext n
      cases n with
      | zero => exact val_gDot hH.toIsFilter
      | succ n => exact val_check hH.one_mem _
    have hF : Fails (M.extend P hx).carrier Φ (val (pointFilter M hκ hω x) ∘ τ) := by
      rw [hv hx]
      refine ⟨graph x κ, graph_mem M hκ hω hx, _, hmem x hx, graph_isFunc x κ, fun q hq ↦ ?_,
        (hdef x hx _).mpr rfl, (branch_iff hκ hω hp).mpr h1, (branch_iff hκ hω hp').mpr h2,
        fun r hr ↦ (branch_iff hκ hω (hAP hr)).not.mpr (hno r hr)⟩
      exact (branch_iff hκ hω hq).trans ((mem_genericSet hx.subset).trans (and_iff_right hq)).symm
    obtain ⟨q, hq, hqF⟩ := (fails_def hΦ).exists_forcing M P hx hτ hτn hF
    -- a typical member of the set of `q`
    have hpos : 0 < coinMeasure.real (randomSet q) := (randomMeasureRep hκ hω).pos q hq.1
    have hae : ∀ᵐ z ∂coinMeasure, z ∉ randomSet q := by
      filter_upwards [RandomColumns.ae_isGeneric M hκ hω, QuasiMeasurePreserving.ae hΘ h]
        with z hz hzA hzq
      have := hqF _ hz ⟨hq.1, hzq⟩
      rw [hv hz] at this
      obtain ⟨g, -, W, -, hg, hgz, hW, h3, h4, h5⟩ := this
      obtain ⟨y, rfl⟩ := exists_eq_graph hg
      have he : graph y κ = graph z κ := eq_of_filter hκ hω fun r hr ↦
        (branch_iff hκ hω hr).symm.trans ((hgz r hr).trans
          ((mem_genericSet hz.subset).trans (and_iff_right hr)))
      have hW : Φ (envCons W (envCons (graph y κ) σ)) := hW
      rw [he] at hW
      obtain rfl := (hdef z hz W).mp hW
      obtain ⟨r, hr, hzr⟩ := hzA ((branch_iff hκ hω hp).mp h3) ((branch_iff hκ hω hp').mp h4)
      exact h5 r hr ((branch_iff hκ hω (hAP hr)).mpr hzr)
    refine hpos.ne' ?_
    rw [measureReal_def, show coinMeasure (randomSet q) = 0 by simpa [ae_iff] using hae,
      ENNReal.toReal_zero]
  have hone (z : ZFSet.{u} → Bool) : z ∈ randomSet P.one :=
    ⟨_, _, rfl, fun n ↦ word_mem (along z (idFunc ZFSet.omega)) n⟩
  refine ⟨⟨fun p hp ↦ hp.1, ⟨P.one_mem_P, hone _⟩, fun p q hp hq h ↦
    ⟨hq, randomSet_mono hκ hω h hp.2⟩, fun p q hp hq ↦ ?_⟩, fun D hD hDd ↦ ?_⟩
  · have hpM := trans P.P_mem hp.1
    have hqM := trans P.P_mem hq.1
    have hle := P.le_mem
    have hA : ZFSet.sep (fun r ↦ ZFSet.pair r p ∈ P.le ∧ ZFSet.pair r q ∈ P.le) P.P ∈
        M.carrier :=
      sep_mem_of_definable (by zfdef) P.P_mem
    obtain ⟨r, hr, hxr⟩ := key hp.1 hq.1 hA ZFSet.sep_subset (by
      filter_upwards [RandomColumns.ae_isGeneric M hκ hω] with z hz h1 h2
      obtain ⟨r, hr, h3, h4⟩ := hz.directed ⟨hp.1, h1⟩ ⟨hq.1, h2⟩
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr.1, h3, h4⟩, hr.2⟩) hp.2 hq.2
    obtain ⟨hr, h3, h4⟩ := ZFSet.mem_sep.mp hr
    exact ⟨r, ⟨hr, hxr⟩, h3, h4⟩
  · obtain ⟨r, hr, hxr⟩ := key P.one_mem_P P.one_mem_P (inter_mem hD P.P_mem)
      (fun _ h ↦ (ZFSet.mem_inter.mp h).2) (by
        filter_upwards [RandomColumns.ae_isGeneric M hκ hω] with z hz _ _
        obtain ⟨r, hr, hrD⟩ := hz.meets_dense D hD hDd
        exact ⟨r, ZFSet.mem_inter.mpr ⟨hrD, hr.1⟩, hr.2⟩) (hone _) (hone _)
    obtain ⟨hrD, hrP⟩ := ZFSet.mem_inter.mp hr
    exact ⟨r, ⟨hrP, hxr⟩, hrD⟩

/-! ### Permutations of the coordinates -/

private theorem pair_apply_of_isFunc {A B f ξ : ZFSet.{u}} (hf : ZFSet.IsFunc A B f)
    (hξ : ξ ∈ A) : ZFSet.pair ξ (apply f ξ) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hξ)

open scoped Classical in
/-- The sequence with value `x (π ξ)` at `ξ ∈ κ`. -/
noncomputable def permute (κ π : ZFSet.{u}) (x : ZFSet.{u} → Bool) (ξ : ZFSet.{u}) : Bool :=
  x (if ξ ∈ κ then apply π ξ else ξ)

theorem permute_apply {π ξ : ZFSet.{u}} (hξ : ξ ∈ κ) : permute κ π x ξ = x (apply π ξ) := by
  rw [permute, ite_eq_left hξ]

private theorem measurePreserving_permute {π : ZFSet.{u}} (hπ : IsInjection κ κ π) :
    MeasurePreserving (permute κ π) coinMeasure coinMeasure := by
  classical
  refine measurePreserving_comp (φ := fun ξ ↦ if ξ ∈ κ then apply π ξ else ξ) fun ξ η h ↦ ?_
  have hm {ξ : ZFSet.{u}} (h : ξ ∈ κ) : apply π ξ ∈ κ := apply_mem_codomain hπ.1 h
  by_cases h1 : ξ ∈ κ <;> by_cases h2 : η ∈ κ <;> simp only [h1, h2, ite_true, ite_false] at h
  · exact hπ.apply_inj h1 h2 h
  · exact (h2 (h ▸ hm h1)).elim
  · exact (h1 (h ▸ hm h2)).elim
  · exact h

private theorem graph_permute_mem {N : Set ZFSet.{u}} [TransitiveModel N] {π : ZFSet.{u}}
    (hπ : IsInjection κ κ π) (hκN : κ ∈ N) (hπN : π ∈ N) (h : graph x κ ∈ N) :
    graph (permute κ π x) κ ∈ N := by
  have h2 : zfNat.{u} 2 ∈ N := two_mem
  have he : graph (permute κ π x) κ = ZFSet.pairSep (fun ξ b ↦ ∃ η ∈ κ, ZFSet.pair ξ η ∈ π ∧
      ZFSet.pair η b ∈ graph x κ) κ (zfNat 2) := by
    refine ZFSet.ext fun z ↦ ?_
    rw [graph, ZFSet.mem_pairSep, ZFSet.mem_pairSep]
    refine exists_congr fun ξ ↦ and_congr_right fun hξ ↦ exists_congr fun b ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
    rw [permute_apply hξ]
    constructor
    · exact fun h ↦ ⟨_, apply_mem_codomain hπ.1 hξ, pair_apply_of_isFunc hπ.1 hξ,
        pair_mem_graph.mpr ⟨apply_mem_codomain hπ.1 hξ, h⟩⟩
    · rintro ⟨η, -, h1, h2⟩
      rw [apply_eq_of_mem (isFunction_of_isFunc hπ.1) h1]
      exact (pair_mem_graph.mp h2).2
  rw [he]
  exact pairSep_mem (by zfdef) hκN h2

/-- An injective change of the coordinates in the ground model gives a generic sequence. -/
theorem isGeneric_permute {π : ZFSet.{u}} (hπM : π ∈ M.carrier) (hπ : IsInjection κ κ π)
    (hx : IsGeneric (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω x)) :
    IsGeneric (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω (permute κ π x)) := by
  have hΦ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.IsFunc (ρ 2) (ρ 3) (ρ 0) ∧
      ∀ ξ ∈ ρ 2, ∀ η ∈ ρ 2, ZFSet.pair ξ η ∈ ρ 4 → ∀ b ∈ ρ 3,
        ZFSet.pair ξ b ∈ ρ 0 ↔ ZFSet.pair η b ∈ ρ 1) :=
    (PureDelta0.isFunc 2 3 0).and (.ball 2 (.ball 3 ((PureDelta0.pair_mem 1 0 6).imp (.ball 5
      ((PureDelta0.pair_mem 2 0 3).iff (.pair_mem 1 0 4))))))
  refine isGeneric_of_quasiMeasurePreserving hκ hω
    (measurePreserving_permute hπ).quasiMeasurePreserving hΦ
    (σ := fun | 0 => κ | 1 => zfNat 2 | _ => π) (fun n ↦ ?_) (fun x hx ↦ ?_) (fun x _ W ↦ ?_) hx
  · match n with
    | 0 => exact hκ
    | 1 => exact two_mem
    | n + 2 => exact hπM
  · have hs : M.carrier ⊆ (model M hκ hω hx).carrier := subset_genericExtension _ hx.one_mem
    exact graph_permute_mem hπ (hs hκ) (hs hπM) (graph_mem M hκ hω hx)
  · change (ZFSet.IsFunc κ (zfNat 2) W ∧ ∀ ξ ∈ κ, ∀ η ∈ κ, ZFSet.pair ξ η ∈ π → ∀ b ∈ zfNat 2,
      ZFSet.pair ξ b ∈ W ↔ ZFSet.pair η b ∈ graph x κ) ↔ _
    have hm {ξ : ZFSet.{u}} (h : ξ ∈ κ) : apply π ξ ∈ κ := apply_mem_codomain hπ.1 h
    constructor
    · rintro ⟨hW, h⟩
      obtain ⟨y, rfl⟩ := exists_eq_graph hW
      refine graph_eq_iff.mpr fun ξ hξ ↦ ?_
      have := (h ξ hξ _ (hm hξ) (pair_apply_of_isFunc hπ.1 hξ) _ (bit_mem (y ξ))).mp
        (pair_mem_graph.mpr ⟨hξ, rfl⟩)
      rw [permute_apply hξ]
      exact bit_injective (pair_mem_graph.mp this).2
    · rintro rfl
      refine ⟨graph_isFunc _ κ, fun ξ hξ η hη h b _ ↦ ?_⟩
      rw [pair_mem_graph, pair_mem_graph, permute_apply hξ,
        apply_eq_of_mem (isFunction_of_isFunc hπ.1) h, and_iff_right hξ, and_iff_right hη]

/-- A permutation of the coordinates in the ground model does not change the extension. -/
theorem model_permute {π : ZFSet.{u}} (hπM : π ∈ M.carrier) (hπ : IsBijection κ κ π)
    (hx : IsGeneric (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω x)) :
    (model M hκ hω (isGeneric_permute hκ hω hπM hπ.1 hx)).carrier =
      (model M hκ hω hx).carrier := by
  have hy := isGeneric_permute hκ hω hπM hπ.1 hx
  have hs : M.carrier ⊆ (model M hκ hω hx).carrier := subset_genericExtension _ hx.one_mem
  have hs' : M.carrier ⊆ (model M hκ hω hy).carrier := subset_genericExtension _ hy.one_mem
  refine (model_subset hκ hω hx hy (graph_permute_mem hπ.1 (hs hκ) (hs hπM)
    (graph_mem M hκ hω hx))).antisymm (model_subset hκ hω hy hx ?_)
  have hκN := hs' hκ
  have hπN := hs' hπM
  have hg := graph_mem M hκ hω hy
  have h2 : zfNat.{u} 2 ∈ (model M hκ hω hy).carrier := two_mem
  have he : graph x κ = ZFSet.pairSep (fun η b ↦ ∃ ξ ∈ κ, ZFSet.pair ξ η ∈ π ∧
      ZFSet.pair ξ b ∈ graph (permute κ π x) κ) κ (zfNat 2) := by
    refine ZFSet.ext fun z ↦ ?_
    rw [graph, ZFSet.mem_pairSep, ZFSet.mem_pairSep]
    refine exists_congr fun η ↦ and_congr_right fun hη ↦ exists_congr fun b ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
    have h (ξ) (hξ : ξ ∈ κ) (h : ZFSet.pair ξ η ∈ π) :
        ZFSet.pair ξ b ∈ graph (permute κ π x) κ ↔ b = bit (x η) := by
      rw [pair_mem_graph, permute_apply hξ, apply_eq_of_mem (isFunction_of_isFunc hπ.1.1) h,
        and_iff_right hξ]
    constructor
    · intro hb
      obtain ⟨ξ, hξη⟩ := hπ.2.2 η hη
      have hξ := (ZFSet.pair_mem_prod.mp (hπ.1.1.1 hξη.2)).1
      exact ⟨ξ, hξ, hξη.2, (h ξ hξ hξη.2).mpr hb⟩
    · rintro ⟨ξ, hξ, h1, h2⟩
      exact (h ξ hξ h1).mp h2
  rw [he]
  exact pairSep_mem (by zfdef) hκN h2

/-! ### Translations -/

open scoped Classical in
/-- Add the set of natural numbers with the code `c` at `x ∘ e` to the coordinates `a n`. -/
noncomputable def translate (a e c : ZFSet.{u}) (x : ZFSet.{u} → Bool) (ξ : ZFSet.{u}) : Bool :=
  x ξ ^^ decide (∃ n ∈ value c (along x e), ZFSet.pair (zfNat n) ξ ∈ a)

variable {a c : ZFSet.{u}}

theorem translate_of_notMem {ξ : ZFSet.{u}} (h : ξ ∉ ran a) : translate a e c x ξ = x ξ := by
  have : ¬ ∃ n ∈ value c (along x e), ZFSet.pair (zfNat n) ξ ∈ a :=
    fun ⟨_, _, hn⟩ ↦ h (mem_ran.mpr ⟨_, hn⟩)
  simp [translate, this]

open scoped Classical in
theorem translate_apply (ha : IsInjection ZFSet.omega κ a) (n : ℕ) :
    translate a e c x (apply a (zfNat n)) =
      (x (apply a (zfNat n)) ^^ decide (n ∈ value c (along x e))) := by
  rw [translate]
  congr 2
  refine propext ⟨fun ⟨m, hm, h⟩ ↦ ?_, fun h ↦ ⟨n, h, pair_along ha n⟩⟩
  have := ha.2 _ (zfNat_mem_omega m) _ (zfNat_mem_omega n) _
    (apply_mem_codomain ha.1 (zfNat_mem_omega n)) h (pair_along ha n)
  exact zfNat_injective this ▸ hm

/-- The translation does not change the coordinates from which the translating set is read. -/
theorem along_translate (he : IsInjection ZFSet.omega κ e) (hd : ∀ ξ ∈ ran e, ξ ∉ ran a) :
    along (translate a e c x) e = along x e :=
  funext fun i ↦ translate_of_notMem (hd _ (mem_ran.mpr ⟨_, pair_along he i⟩))

/-- A translation is an involution. -/
theorem translate_translate (he : IsInjection ZFSet.omega κ e) (hd : ∀ ξ ∈ ran e, ξ ∉ ran a) :
    translate a e c (translate a e c x) = x := by
  funext ξ
  rw [translate, along_translate he hd, translate, Bool.xor_assoc, Bool.xor_self, Bool.xor_false]

private theorem measurableSet_value (n : ℕ) :
    MeasurableSet {x : ZFSet.{u} → Bool | n ∈ value c (along x e)} := by
  have h : {x : ZFSet.{u} → Bool | n ∈ value c (along x e)} =
      ⋃ l, (fun (x : ZFSet.{u} → Bool) (i : Fin l) ↦ x (apply e (zfNat i))) ⁻¹'
        {v | ZFSet.pair (zfNat n) (rndOfFinBool v) ∈ c} := by
    ext x
    simp only [value, Set.mem_ofPred_eq, Set.mem_iUnion, Set.mem_preimage]
    rfl
  rw [h]
  exact .iUnion fun l ↦ measurable_word (fun i : Fin l ↦ apply e (zfNat i)) .of_discrete

private theorem measurePreserving_translate (he : IsInjection ZFSet.omega κ e)
    (hd : ∀ ξ ∈ ran e, ξ ∉ ran a) :
    MeasurePreserving (translate a e c) coinMeasure coinMeasure := by
  classical
  refine measurePreserving_xor (A := {ξ | ξ ∈ ran a})
    (h := fun x ξ ↦ decide (∃ n ∈ value c (along x e), ZFSet.pair (zfNat n) ξ ∈ a))
    (measurable_pi_iff.mpr fun ξ ↦ ?_) (fun x y h ↦ ?_) fun x ξ hξ ↦ ?_
  · refine measurable_to_bool ?_
    have h : (fun x : ZFSet.{u} → Bool ↦ decide (∃ n ∈ value c (along x e),
        ZFSet.pair (zfNat n) ξ ∈ a)) ⁻¹' {true} =
          ⋃ n ∈ {n : ℕ | ZFSet.pair (zfNat n) ξ ∈ a}, {x | n ∈ value c (along x e)} := by
      ext x
      simp [and_comm]
    rw [h]
    exact .biUnion (Set.to_countable _) fun n _ ↦ measurableSet_value n
  · have : along x e = along y e :=
      funext fun i ↦ h _ (hd _ (mem_ran.mpr ⟨_, pair_along he i⟩))
    simp only [this]
  · exact decide_eq_false fun ⟨_, _, hn⟩ ↦ hξ (mem_ran.mpr ⟨_, hn⟩)

/-- The value at `ξ` of the function `g` is changed. -/
private def Flip (w B a e c g ξ : ZFSet.{u}) : Prop :=
  ∃ n ∈ w, ZFSet.pair n ξ ∈ a ∧ ∃ t ∈ B, ZFSet.pair n t ∈ c ∧ Follows g e t

private theorem flip_def (w B a e c g ξ : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Flip (ρ w) (ρ B) (ρ a) (ρ e) (ρ c) (ρ g) (ρ ξ)) :=
  .bex w ((PureDelta0.pair_mem 0 (ξ + 1) (a + 1)).and (.bex (B + 1)
    ((PureDelta0.pair_mem 1 0 (c + 2)).and (pureDelta0_follows (g + 2) (e + 2) 0))))

private theorem flip_iff (he : IsInjection ZFSet.omega κ e) {ξ : ZFSet.{u}} :
    Flip ZFSet.omega rndBinSeqs a e c (graph x κ) ξ ↔
      ∃ n ∈ value c (along x e), ZFSet.pair (zfNat n) ξ ∈ a := by
  constructor
  · rintro ⟨n, hn, h1, t, ht, h2, h3⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨l, hl, -⟩ := exists_dom ht
    rw [(follows_iff he ht hl).mp h3] at h2
    exact ⟨n, ⟨l, h2⟩, h1⟩
  · rintro ⟨n, ⟨l, hl⟩, h⟩
    exact ⟨_, zfNat_mem_omega n, h, _, word_mem _ _, hl, follows_word he x l⟩

private theorem pair_mem_graph_translate (he : IsInjection ZFSet.omega κ e) {ξ b : ZFSet.{u}}
    (hξ : ξ ∈ κ) (hb : b ∈ zfNat.{u} 2) :
    ZFSet.pair ξ b ∈ graph (translate a e c x) κ ↔
      (ZFSet.pair ξ b ∈ graph x κ ↔ ¬ Flip ZFSet.omega rndBinSeqs a e c (graph x κ) ξ) := by
  rw [flip_iff he, pair_mem_graph, pair_mem_graph, and_iff_right hξ, and_iff_right hξ, translate]
  obtain ⟨d, rfl⟩ : ∃ d, b = bit d := by
    rcases eq_zero_or_one_of_mem_two hb with rfl | rfl
    exacts [⟨false, rfl⟩, ⟨true, rfl⟩]
  rw [bit_injective.eq_iff, bit_injective.eq_iff]
  by_cases h : ∃ n ∈ value c (along x e), ZFSet.pair (zfNat n) ξ ∈ a
  · simp only [h, decide_true, not_true_eq_false, iff_false]
    cases d <;> cases x ξ <;> simp
  · simp only [h, decide_false, not_false_eq_true, iff_true, Bool.xor_false]

private theorem graph_translate_mem {N : Set ZFSet.{u}} [TransitiveModel N]
    (he : IsInjection ZFSet.omega κ e) (hκN : κ ∈ N) (haN : a ∈ N) (heN : e ∈ N) (hcN : c ∈ N)
    (h : graph x κ ∈ N) : graph (translate a e c x) κ ∈ N := by
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hF : Definable1 N (Flip ZFSet.omega rndBinSeqs a e c (graph x κ)) :=
    ((flip_def 1 2 3 4 5 6 0).toDefinable1 [ZFSet.omega, rndBinSeqs, a, e, c, graph x κ] (by
      simp [omega_mem (M := N), hB, haN, heN, hcN, h])).of_iff fun _ _ ↦ Iff.rfl
  let Z := ZFSet.sep (Flip ZFSet.omega rndBinSeqs a e c (graph x κ)) κ
  have hZ : Z ∈ N := sep_mem_of_definable hF hκN
  have heq : graph (translate a e c x) κ = ZFSet.pairSep (fun ξ b ↦
      ZFSet.pair ξ b ∈ graph x κ ↔ ¬ ξ ∈ Z) κ (zfNat 2) := by
    refine ZFSet.ext fun z ↦ ?_
    have hz : z ∈ graph (translate a e c x) κ ↔ ∃ ξ ∈ κ, ∃ b ∈ zfNat 2, z = ZFSet.pair ξ b ∧
        ZFSet.pair ξ b ∈ graph (translate a e c x) κ := by
      constructor
      · intro h
        obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((graph_isFunc _ κ).1 h)
        exact ⟨ξ, hξ, b, hb, rfl, h⟩
      · rintro ⟨ξ, -, b, -, rfl, h⟩
        exact h
    rw [hz, ZFSet.mem_pairSep]
    refine exists_congr fun ξ ↦ and_congr_right fun hξ ↦ exists_congr fun b ↦
      and_congr_right fun hb ↦ and_congr_right fun _ ↦ ?_
    rw [pair_mem_graph_translate he hξ hb, ZFSet.mem_sep, and_iff_right hξ]
  rw [heq]
  exact pairSep_mem (by zfdef) hκN two_mem

/-- **Translations give generic sequences.** Let `a` and `e` be injections from `ω` to `κ` in the
ground model with disjoint ranges, and let `c` be a code in the ground model. Then adding the set
with the code `c` at `x ∘ e` to the coordinates in the range of `a` gives a generic sequence. -/
theorem isGeneric_translate (ha : a ∈ M.carrier) (heM : e ∈ M.carrier) (hc : c ∈ M.carrier)
    (he : IsInjection ZFSet.omega κ e) (hd : ∀ ξ ∈ ran e, ξ ∉ ran a)
    (hx : IsGeneric (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω x)) :
    IsGeneric (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω (translate a e c x)) := by
  have hΦ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.IsFunc (ρ 2) (ρ 3) (ρ 0) ∧
      ∀ ξ ∈ ρ 2, ∀ b ∈ ρ 3, ZFSet.pair ξ b ∈ ρ 0 ↔ (ZFSet.pair ξ b ∈ ρ 1 ↔
        ¬ Flip (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 1) ξ)) :=
    (PureDelta0.isFunc 2 3 0).and (.ball 2 (.ball 4 ((PureDelta0.pair_mem 1 0 2).iff
      ((PureDelta0.pair_mem 1 0 3).iff (flip_def 6 7 8 9 10 3 1).not))))
  refine isGeneric_of_quasiMeasurePreserving hκ hω
    (measurePreserving_translate he hd).quasiMeasurePreserving hΦ
    (σ := fun
      | 0 => κ
      | 1 => zfNat 2
      | 2 => ZFSet.omega
      | 3 => rndBinSeqs
      | 4 => a
      | 5 => e
      | _ => c)
    (fun n ↦ ?_) (fun x hx ↦ ?_) (fun x _ W ↦ ?_) hx
  · match n with
    | 0 => exact hκ
    | 1 => exact two_mem
    | 2 => exact omega_mem
    | 3 => exact rndBinSeqs_mem
    | 4 => exact ha
    | 5 => exact heM
    | n + 6 => exact hc
  · have hs : M.carrier ⊆ (model M hκ hω hx).carrier := subset_genericExtension _ hx.one_mem
    exact graph_translate_mem he (hs hκ) (hs ha) (hs heM) (hs hc) (graph_mem M hκ hω hx)
  · change (ZFSet.IsFunc κ (zfNat 2) W ∧ ∀ ξ ∈ κ, ∀ b ∈ zfNat 2, ZFSet.pair ξ b ∈ W ↔
      (ZFSet.pair ξ b ∈ graph x κ ↔ ¬ Flip ZFSet.omega rndBinSeqs a e c (graph x κ) ξ)) ↔ _
    constructor
    · rintro ⟨hW, h⟩
      ext z
      constructor <;> intro hz
      · obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hW.1 hz)
        exact (pair_mem_graph_translate he hξ hb).mpr ((h ξ hξ b hb).mp hz)
      · obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((graph_isFunc _ κ).1 hz)
        exact (h ξ hξ b hb).mpr ((pair_mem_graph_translate he hξ hb).mp hz)
    · rintro rfl
      exact ⟨graph_isFunc _ κ, fun ξ hξ b hb ↦ pair_mem_graph_translate he hξ hb⟩

/-- A translation does not change the extension. -/
theorem model_translate (ha : a ∈ M.carrier) (heM : e ∈ M.carrier) (hc : c ∈ M.carrier)
    (he : IsInjection ZFSet.omega κ e) (hd : ∀ ξ ∈ ran e, ξ ∉ ran a)
    (hx : IsGeneric (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω x)) :
    (model M hκ hω (isGeneric_translate hκ hω ha heM hc he hd hx)).carrier =
      (model M hκ hω hx).carrier := by
  have hy := isGeneric_translate hκ hω ha heM hc he hd hx
  have h (y : ZFSet.{u} → Bool)
      (hy : IsGeneric (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω y)) :
      graph (translate a e c y) κ ∈ (model M hκ hω hy).carrier := by
    have hs : M.carrier ⊆ (model M hκ hω hy).carrier := subset_genericExtension _ hy.one_mem
    exact graph_translate_mem he (hs hκ) (hs ha) (hs heM) (hs hc) (graph_mem M hκ hω hy)
  refine (model_subset hκ hω hx hy (h x hx)).antisymm (model_subset hκ hω hy hx ?_)
  have := h _ hy
  rwa [translate_translate he hd] at this

end TopologyByExample.RandomAutomorphisms
