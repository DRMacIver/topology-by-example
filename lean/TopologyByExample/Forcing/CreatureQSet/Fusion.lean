/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Step
public import TopologyByExample.Forcing.Model.Sections
import Mathlib.Order.Filter.Finite

/-!
# Fusion in countable elementary submodels

Let `N` be a countable elementary submodel which contains a suitable parameter. If for every
condition in `N` there are steps with prescribed properties, whose descriptions belong to `N`, then
there is a sequence of such steps in `N` whose intersection is a condition. The parameter contains a
function which chooses the steps, and a relation which gives, for the sequence of steps chosen for
all levels, a countable ordinal such that the functions with larger index are almost never fixed.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing PartitionForcing.Different PPointLimit

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Nonempty countable sets have enumerations in which every element occurs infinitely often. -/
theorem exists_repeating {V : Set ZFSet.{u}} [TransitiveModel V] {X x₀ : ZFSet.{u}} (hX : X ∈ V)
    (hc : IsCountableIn V X) (hx₀ : x₀ ∈ X) : ∃ ν ∈ V, ZFSet.IsFunc ZFSet.omega X ν ∧
      ∀ x ∈ X, ∀ m : ℕ, ∃ k ≥ m, ZFSet.pair (zfNat k) x ∈ ν := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := prod_mem hX hω
  obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hP hω
    (ZFSet.pair_mem_prod.mpr ⟨hx₀, ZFSet.omega_zero⟩)
    (isCountableIn_prod hX hω hc (hasInjectionIn_refl hω))
  let ν := ZFSet.pairSep (fun k x ↦ ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair k (ZFSet.pair x i) ∈ f)
    ZFSet.omega X
  have hν {k x} : ZFSet.pair k x ∈ ν ↔
      ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair k (ZFSet.pair x i) ∈ f := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨i, hi, h⟩ ↦ ?_⟩
    · rintro ⟨_, -, _, -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · obtain ⟨hk, hx⟩ := ZFSet.pair_mem_prod.mp (hff.1 h)
      exact ⟨k, hk, x, (ZFSet.pair_mem_prod.mp hx).1, rfl, i, hi, h⟩
  refine ⟨ν, pairSep_mem (by zfdef) hω hX, ⟨fun z hz ↦ ?_, fun k hk ↦ ?_⟩, fun x hx m ↦ ?_⟩
  · obtain ⟨k, hk, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hk, hx⟩
  · obtain ⟨y, hy, hyu⟩ := hff.2 k hk
    obtain ⟨x, -, i, hi, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hff.1 hy)).2
    refine ⟨x, hν.mpr ⟨i, hi, hy⟩, fun x' hx' ↦ ?_⟩
    obtain ⟨i', -, h'⟩ := hν.mp hx'
    exact (ZFSet.pair_inj.mp (hyu _ h')).1
  · -- Infinitely many numbers are mapped to pairs with first component `x`.
    by_contra hcon
    push Not at hcon
    choose k hk hkf using fun i : ℕ ↦ hfs _ (ZFSet.pair_mem_prod.mpr ⟨hx, zfNat_mem_omega.{u} i⟩)
    choose k' hk' using fun i ↦ mem_omega_iff.mp (hk i)
    have hinj : Function.Injective k' := fun i j h ↦ by
      have h1 := hkf i
      have h2 := hkf j
      rw [hk', h] at h1
      rw [hk'] at h2
      have := (isFunction_of_isFunc hff).2 _ _ _ h1 h2
      exact zfNat_injective (ZFSet.pair_inj.mp this).2
    have hlt (i : ℕ) : k' i < m := by
      by_contra hge
      exact hcon (k' i) (not_lt.mp hge) (hν.mpr ⟨_, zfNat_mem_omega i, (hk' i) ▸ hkf i⟩)
    exact not_injective_infinite_finite (fun i ↦ (⟨k' i, hlt i⟩ : Fin m)) fun i j h ↦
      hinj (congrArg Fin.val h)

namespace Params

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Params M} {T Y C Γ 𝔉 : ZFSet.{u}}

/-- The labels in the conditions chosen for the description `z` and all levels, at the nodes where
there are enough of them. -/
private def InSteps (D : Params M) (V : Set ZFSet.{u}) [TransitiveModel V] (T Y 𝔉 z y : ZFSet.{u}) :
    Prop :=
  ∃ l ∈ ZFSet.omega.{u}, ∃ R ∈ D.conds V T Y, ZFSet.pair (ZFSet.pair z l) R ∈ 𝔉 ∧ ∃ t ∈ R,
    ∃ d ∈ lab R t, y = ZFSet.pair l (ZFSet.pair t d) ∧
      ZFSet.pair (dom t) (ZFSet.pair ∅ (lab R t)) ∈ D.β

private theorem definable_inSteps (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) (h𝔉 : 𝔉 ∈ V) :
    Definable2 V fun z y ↦ D.InSteps V T Y 𝔉 z y := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h0 : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  have hβ := hMV D.β_mem
  have hC := D.conds_mem hMV hT hY
  unfold InSteps
  zfdef
  all_goals exact .lab (.var _) (.var _)

/-- The descriptions of steps: a condition, a set of indices, an exponent and a requirement. -/
private def descriptions (D : Params M) (V : Set ZFSet.{u}) [TransitiveModel V]
    (T Y C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (D.conds V T Y) (ZFSet.prod (powersetIn V (aleph1In M)) (ZFSet.prod ZFSet.omega C))

private theorem descriptions_mem (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) (hC : C ∈ V) :
    D.descriptions V T Y C ∈ V :=
  prod_mem (D.conds_mem hMV hT hY) (prod_mem (powersetIn_mem (hMV aleph1In_mem))
    (prod_mem omega_mem hC))

/-- There is a function which chooses steps. -/
private theorem exists_choice (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V)
    (hC : C ∈ V) (hΓ : Γ ∈ V) : ∃ 𝔉 ∈ V,
      ZFSet.IsFunc (ZFSet.prod (D.descriptions V T Y C) ZFSet.omega) (D.conds V T Y) 𝔉 ∧
      ∀ S ∈ D.conds V T Y, ∀ a ∈ powersetIn V (aleph1In M), ∀ n : ℕ, ∀ c ∈ C, ∀ l : ℕ,
        (∃ S' ∈ V, D.Layer T Y S a n l S' ∧ ZFSet.pair c (ZFSet.pair (zfNat l) S') ∈ Γ) →
        ∃ S', ZFSet.pair (ZFSet.pair (ZFSet.pair S (ZFSet.pair a (ZFSet.pair (zfNat n) c)))
            (zfNat l)) S' ∈ 𝔉 ∧
          D.Layer T Y S a n l S' ∧ ZFSet.pair c (ZFSet.pair (zfNat l) S') ∈ Γ := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hCV := D.conds_mem hMV hT hY
  have hAV : powersetIn V (aleph1In M) ∈ V := powersetIn_mem (hMV aleph1In_mem)
  have hst := definable_layerOn (D := D) hMV hT hY
  let R (z S' : ZFSet.{u}) : Prop := ∀ S ∈ D.conds V T Y, ∀ a ∈ powersetIn V (aleph1In M),
    ∀ n ∈ ZFSet.omega.{u}, ∀ c ∈ C, ∀ l ∈ ZFSet.omega.{u},
      z = ZFSet.pair (ZFSet.pair S (ZFSet.pair a (ZFSet.pair n c))) l →
        (∃ S₁ ∈ D.conds V T Y, D.LayerOn V T Y S a n l S₁ ∧
          ZFSet.pair c (ZFSet.pair l S₁) ∈ Γ) →
        D.LayerOn V T Y S a n l S' ∧ ZFSet.pair c (ZFSet.pair l S') ∈ Γ
  have hR : Definable2 V R := by
    unfold R
    zfdef [hst]
    · exact hst.reindex fun | 0 => 5 | 1 => 4 | 2 => 3 | 3 => 1 | _ => 0
    · exact hst.reindex fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 0 | _ => 6
  obtain ⟨𝔉, h𝔉, h𝔉f, h𝔉s⟩ := exists_selector_of_definable
    (prod_mem (descriptions_mem (D := D) hMV hT hY hC) hω) hCV hR fun z hz ↦ by
      by_cases h : ∃ S a n c l S₁, z = ZFSet.pair (ZFSet.pair S (ZFSet.pair a (ZFSet.pair n c))) l ∧
          S₁ ∈ D.conds V T Y ∧ D.LayerOn V T Y S a n l S₁ ∧ ZFSet.pair c (ZFSet.pair l S₁) ∈ Γ
      · obtain ⟨S, a, n, c, l, S₁, rfl, hS₁, h1, h2⟩ := h
        refine ⟨S₁, hS₁, fun S' _ a' _ n' _ c' _ l' _ he _ ↦ ?_⟩
        obtain ⟨he₁, rfl⟩ := ZFSet.pair_inj.mp he
        obtain ⟨rfl, he₂⟩ := ZFSet.pair_inj.mp he₁
        obtain ⟨rfl, he₃⟩ := ZFSet.pair_inj.mp he₂
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₃
        exact ⟨h1, h2⟩
      · exact ⟨_, (mem_conds hMV).mpr ⟨hMV D.full_mem, .inl rfl⟩,
          fun S _ a _ n _ c _ l _ he ⟨S₁, hS₁, h1, h2⟩ ↦
            (h ⟨S, a, n, c, l, S₁, he, hS₁, h1, h2⟩).elim⟩
  refine ⟨𝔉, h𝔉, h𝔉f, fun S hS a ha n c hc l ⟨S₁, hS₁V, h1, h2⟩ ↦ ?_⟩
  have hSt := ((mem_conds_of_valid hMV hv).mp hS).2.tree
  have hz : ZFSet.pair (ZFSet.pair S (ZFSet.pair a (ZFSet.pair (zfNat n) c))) (zfNat l) ∈
      ZFSet.prod (D.descriptions V T Y C) ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hS, ZFSet.pair_mem_prod.mpr ⟨ha,
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hc⟩⟩⟩, zfNat_mem_omega l⟩
  have h := h𝔉s _ hz S hS a ha _ (zfNat_mem_omega n) c hc _ (zfNat_mem_omega l) rfl
    ⟨S₁, (mem_conds_of_valid hMV hv).mpr ⟨hS₁V, h1.cond⟩, (layerOn_iff hv hMV hSt).mpr ⟨hS₁V, h1⟩,
      h2⟩
  exact ⟨_, pair_apply_mem (isFunction_of_isFunc h𝔉f) ((dom_eq_of_isFunc h𝔉f).symm ▸ hz),
    ((layerOn_iff hv hMV hSt).mp h.1).2, h.2⟩

/-- The assignment given by the chosen conditions. -/
private def stepLabels (D : Params M) (V : Set ZFSet.{u}) [TransitiveModel V]
    (T Y 𝔉 z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (D.InSteps V T Y 𝔉 z) (ZFSet.prod ZFSet.omega (ZFSet.prod D.full ZFSet.omega))

private theorem mem_stepLabels (hMV : M ⊆ V) (hv : D.Valid V) {z : ZFSet.{u}}
    (h𝔉 : IsFunction 𝔉) {i : ℕ} {t : ZFSet.{u}} {R : ZFSet.{u}}
    (hR : R ∈ D.conds V T Y) (hz : ZFSet.pair (ZFSet.pair z (zfNat i)) R ∈ 𝔉) (d : ℕ) :
    d ∈ labels (D.stepLabels V T Y 𝔉 z) i t ↔
      t ∈ R ∧ d ∈ nums (lab R t) ∧ D.BigAt (lh t) 0 (nums (lab R t)) := by
  have hc := ((mem_conds_of_valid hMV hv).mp hR).2.tree
  have hβ (ht : t ∈ R) : ZFSet.pair (dom t) (ZFSet.pair ∅ (lab R t)) ∈ D.β ↔
      D.BigAt (lh t) 0 (nums (lab R t)) := by
    rw [dom_eq (hc.seq ht)]
    refine (D.mem_β (lh t) 0 _).trans (and_iff_right fun d hd ↦ ?_)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hd).1
    exact zfNat_mem_iff.mpr (lt_of_lab hc.sub ht hd)
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨ht, hd, hb⟩ ↦ ⟨?_, _, zfNat_mem_omega i, R, hR, hz, t, ht, _,
    hd, rfl, (hβ ht).mpr hb⟩⟩
  · rintro ⟨-, l, hl, R', hR', hz', t', ht', d', hd', he, hb⟩
    obtain ⟨rfl, he₁⟩ := ZFSet.pair_inj.mp he
    obtain ⟨he₂, he₃⟩ := ZFSet.pair_inj.mp he₁
    subst he₂ he₃
    obtain rfl := h𝔉.2 _ _ _ hz' hz
    exact ⟨ht', hd', (hβ ht').mp hb⟩
  · exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i,
      ZFSet.pair_mem_prod.mpr ⟨hc.sub ht, zfNat_mem_omega d⟩⟩

private theorem stepLabels_mem (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) (h𝔉 : 𝔉 ∈ V)
    {z : ZFSet.{u}} (hz : z ∈ V) : D.stepLabels V T Y 𝔉 z ∈ V := by
  have hd := definable_inSteps (D := D) hMV hT hY h𝔉
  exact sep_mem_of_definable (by zfdef [hd])
    (prod_mem omega_mem (prod_mem (hMV D.full_mem) omega_mem))

/-- The assignment has few fixed values. -/
private theorem tame_stepLabels (hMV : M ⊆ V) (hv : D.Valid V) {I z : ZFSet.{u}}
    (h𝔉 : ZFSet.IsFunc (ZFSet.prod I ZFSet.omega) (D.conds V T Y) 𝔉) (hz : z ∈ I) :
    D.Tame T (D.stepLabels V T Y 𝔉 z) := by
  have hfn := isFunction_of_isFunc h𝔉
  have key (i : ℕ) : ∃ R ∈ D.conds V T Y, ZFSet.pair (ZFSet.pair z (zfNat i)) R ∈ 𝔉 := by
    have hzi := ZFSet.pair_mem_prod.mpr ⟨hz, zfNat_mem_omega.{u} i⟩
    exact ⟨_, apply_mem_codomain h𝔉 hzi, pair_apply_mem hfn ((dom_eq_of_isFunc h𝔉).symm ▸ hzi)⟩
  refine ⟨fun i t _ d hd ↦ ?_, fun i t _ hjT hne ↦ ?_⟩
  · obtain ⟨R, hR, hzR⟩ := key i
    obtain ⟨ht, hd, -⟩ := (mem_stepLabels hMV hv hfn hR hzR d).mp hd
    exact lt_of_lab ((mem_conds_of_valid hMV hv).mp hR).2.sub ht hd
  · obtain ⟨R, hR, hzR⟩ := key i
    obtain ⟨d, hd⟩ := hne
    obtain ⟨ht, -, hb⟩ := (mem_stepLabels hMV hv hfn hR hzR d).mp hd
    have : labels (D.stepLabels V T Y 𝔉 z) i t = nums (lab R t) := Set.ext fun d ↦
      (mem_stepLabels hMV hv hfn hR hzR d).trans ⟨fun h ↦ h.2.1, fun h ↦ ⟨ht, h, hb⟩⟩
    exact this ▸ hb.card_fixed

/-- There is a relation which gives indices beyond which the functions are not fixed. -/
private theorem exists_bounds (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V)
    {I : ZFSet.{u}} (hI : I ∈ V) (h𝔉V : 𝔉 ∈ V)
    (h𝔉 : ZFSet.IsFunc (ZFSet.prod I ZFSet.omega) (D.conds V T Y) 𝔉) : ∃ Ξ ∈ V,
      (∀ z ∈ I, ∃ ξ ∈ aleph1In M, ZFSet.pair z ξ ∈ Ξ) ∧ ∀ z ξ, ZFSet.pair z ξ ∈ Ξ →
        ∀ α ∈ aleph1In M, ξ ⊆ α → ∀ᶠ j : ℕ in Filter.atTop,
          Misses D.x α (D.fixedValues T (D.stepLabels V T Y 𝔉 z)) (zfNat j) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h1V : aleph1In M ∈ V := hMV aleph1In_mem
  have hx := hMV D.family.mem
  have hF := prod_mem hω (prod_mem (hMV D.full_mem) hω)
  have hfix := definable_fixedValues (D := D) hMV hT
  have hd := definable_inSteps (D := D) hMV hT hY h𝔉V
  let Q (z ξ : ZFSet.{u}) : Prop := ∃ K ∈ V, (∀ y ∈ V, y ∈ K ↔
      y ∈ ZFSet.prod ZFSet.omega (ZFSet.prod D.full ZFSet.omega) ∧ D.InSteps V T Y 𝔉 z y) ∧
    ∀ α ∈ aleph1In M, ξ ⊆ α → ∃ k ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, k ⊆ j →
      ∀ v ∈ ZFSet.omega.{u}, ZFSet.pair α (ZFSet.pair j v) ∈ D.x →
        ZFSet.pair j v ∉ D.fixedValues T K
  have hQd : Definable2 V Q := by unfold Q; zfdef [hfix, hd]
  have hK {z : ZFSet.{u}} (hz : z ∈ I) := stepLabels_mem (D := D) hMV hT hY h𝔉V (trans hI hz)
  refine ⟨ZFSet.pairSep Q I (aleph1In M), pairSep_mem hQd hI h1V, fun z hz ↦ ?_,
    fun z ξ hzξ ↦ ?_⟩
  · obtain ⟨ξ, hξ, h⟩ := (tame_stepLabels hMV hv h𝔉 hz).exists_index hv hMV hT (hK hz)
    exact ⟨ξ, hξ, ZFSet.mem_pairSep.mpr ⟨z, hz, ξ, hξ, rfl, _, hK hz, fun y _ ↦ ZFSet.mem_sep,
      misses_iff.mpr h⟩⟩
  · obtain ⟨_, hz, _, -, he, K, hKV, hKi, h⟩ := ZFSet.mem_pairSep.mp hzξ
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have : K = D.stepLabels V T Y 𝔉 z := ZFSet.ext fun y ↦
      ⟨fun hy ↦ ZFSet.mem_sep.mpr ((hKi y (trans hKV hy)).mp hy),
        fun hy ↦ (hKi y (trans (hK hz) hy)).mpr (ZFSet.mem_sep.mp hy)⟩
    exact this ▸ misses_iff.mp h

/-- Make one choice for every description and starting level. Choices from the
submodel remain in it, and points indexed above it eventually avoid the fixed
values, uniformly in the starting level up to the current level. -/
private theorem exists_choice_param (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V)
    (hC : C ∈ V) (hΓ : Γ ∈ V) : ∃ π ∈ V, ∀ θ N, Model V θ N → π ∈ N → ∃ 𝔉 ∈ V,
      ZFSet.IsFunc (ZFSet.prod (D.descriptions V T Y C) ZFSet.omega) (D.conds V T Y) 𝔉 ∧
      (∀ S ∈ D.conds V T Y, ∀ a ∈ powersetIn V (aleph1In M), ∀ n : ℕ, ∀ c ∈ C, ∀ l : ℕ,
        (∃ S' ∈ V, D.Layer T Y S a n l S' ∧ ZFSet.pair c (ZFSet.pair (zfNat l) S') ∈ Γ) →
        ∃ S', ZFSet.pair (ZFSet.pair (ZFSet.pair S (ZFSet.pair a (ZFSet.pair (zfNat n) c)))
            (zfNat l)) S' ∈ 𝔉 ∧
          D.Layer T Y S a n l S' ∧ ZFSet.pair c (ZFSet.pair (zfNat l) S') ∈ Γ) ∧
      (∀ {z S' : ZFSet.{u}} {l : ℕ}, z ∈ N ∩ D.descriptions V T Y C →
        ZFSet.pair (ZFSet.pair z (zfNat l)) S' ∈ 𝔉 → S' ∈ N) ∧
      ∀ z ∈ N ∩ D.descriptions V T Y C, ∀ α ∈ aleph1In M, Model.height V N ⊆ α →
        ∀ᶠ j : ℕ in Filter.atTop,
          Misses D.x α (D.fixedValues T (D.stepLabels V T Y 𝔉 z)) (zfNat j) := by
  have hCV := D.conds_mem hMV hT hY
  obtain ⟨𝔉, h𝔉V, h𝔉, h𝔉s⟩ := exists_choice (D := D) hv hMV hT hY hC hΓ
  have hfn := isFunction_of_isFunc h𝔉
  let I := D.descriptions V T Y C
  have hI : I ∈ V := descriptions_mem hMV hT hY hC
  obtain ⟨Ξ, hΞ, hΞe, hΞs⟩ := exists_bounds hv hMV hT hY hI h𝔉V h𝔉
  refine ⟨ZFSet.pair 𝔉 (ZFSet.pair Ξ (D.conds V T Y)), pair_mem h𝔉V (pair_mem hΞ hCV),
    fun θ N hN hπ ↦ ?_⟩
  obtain ⟨h𝔉N, hπ'⟩ := hN.unpair hπ
  obtain ⟨hΞN, hCN⟩ := hN.unpair hπ'
  have hωN : ZFSet.omega ⊆ N :=
    elemSubmodel_omega_subset hN.mem hN.regular hN.omega hN.elem.2.2 ⟨_, hCN⟩
  have hnN (n : ℕ) : zfNat.{u} n ∈ N := hωN (zfNat_mem_omega n)
  refine ⟨𝔉, h𝔉V, h𝔉, h𝔉s, ?_, ?_⟩
  · intro z S' l hz hS'
    obtain ⟨S₁, hS₁, h⟩ := hN.pick (hN.section_mem hCN h𝔉N
      (hN.pair (ZFSet.mem_inter.mp hz).1 (hnN l)))
      ⟨S', ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (h𝔉.1 hS')).2, hS'⟩⟩
    exact hfn.2 _ _ _ hS' (ZFSet.mem_sep.mp h).2 ▸ hS₁
  · intro z hz α hα hδα
    obtain ⟨hzN, hzI⟩ := ZFSet.mem_inter.mp hz
    obtain ⟨ξ₁, hξ₁, hξΞ⟩ := hΞe _ hzI
    obtain ⟨ξ, hξN, hξ⟩ := hN.pick (hN.section_mem (hN.aleph1 hCN) hΞN hzN)
      ⟨ξ₁, ZFSet.mem_sep.mpr ⟨hv.aleph1 ▸ hξ₁, hξΞ⟩⟩
    obtain ⟨hξ1, hξΞ⟩ := ZFSet.mem_sep.mp hξ
    exact hΞs _ ξ hξΞ α hα fun _ hx ↦ hδα
      ((isOrdinal_aleph1In.mem hN.height_mem).isTransitive.subset_of_mem
        (ZFSet.mem_inter.mpr ⟨hξN, hξ1⟩) hx)

/-- A requirement preserving finite sets of indices within the submodel can
also be met there with right labels available for any external finite set.
The starting level must now be sufficiently late for those external indices. -/
theorem exists_offer_param (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V)
    (hC : C ∈ V) (hΓ : Γ ∈ V) : ∃ π ∈ V, ∀ θ N, Model V θ N → π ∈ N →
      ∀ S ∈ N, D.IsCond T Y S → ∀ c ∈ N, c ∈ C → ∀ n : ℕ,
        (∀ b ∈ V, b ⊆ aleph1In M → {α | α ∈ b}.Finite → ∃ k, ∀ l ≥ k, ∃ S' ∈ V,
          D.Step T Y S b n l S' ∧ ZFSet.pair c (ZFSet.pair (zfNat l) S') ∈ Γ) →
        ∀ a : ZFSet.{u}, a ⊆ aleph1In M → {α | α ∈ a}.Finite → ∃ k, ∀ l ≥ k, ∃ S' ∈ N,
          D.Layer T Y S a n l S' ∧ ZFSet.pair c (ZFSet.pair (zfNat l) S') ∈ Γ := by
  obtain ⟨π, hπ, h⟩ := exists_choice_param (D := D) hv hMV hT hY hC hΓ
  refine ⟨π, hπ, fun θ N hN hπN S hSN hS c hcN hc n hstep a ha haf ↦ ?_⟩
  obtain ⟨𝔉, -, h𝔉, h𝔉s, hmem, hmiss⟩ := h θ N hN hπN
  let b := a ∩ N
  have hb : b ⊆ aleph1In M := fun _ h ↦ ha (ZFSet.mem_inter.mp h).1
  have hbf : {α | α ∈ b}.Finite := haf.subset fun _ h ↦ (ZFSet.mem_inter.mp h).1
  have hbN := hN.finite_mem hSN hbf fun _ h ↦ (ZFSet.mem_inter.mp h).2
  have hbA := (mem_powersetIn (hMV aleph1In_mem)).mpr ⟨hN.trans hbN, hb⟩
  have hSC := (mem_conds_of_valid hMV hv).mpr ⟨hN.trans hSN, hS⟩
  have hnN := elemSubmodel_omega_subset hN.mem hN.regular hN.omega hN.elem.2.2
    ⟨_, hSN⟩ (zfNat_mem_omega n)
  let z := ZFSet.pair S (ZFSet.pair b (ZFSet.pair (zfNat n) c))
  have hz : z ∈ N ∩ D.descriptions V T Y C :=
    ZFSet.mem_inter.mpr ⟨hN.pair hSN (hN.pair hbN (hN.pair hnN hcN)),
      ZFSet.pair_mem_prod.mpr ⟨hSC, ZFSet.pair_mem_prod.mpr ⟨hbA,
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hc⟩⟩⟩⟩
  obtain ⟨k, hk⟩ := hstep b (hN.trans hbN) hb hbf
  let K := D.stepLabels V T Y 𝔉 z
  have hfree : ∀ᶠ j : ℕ in Filter.atTop, ∀ α ∈ haf.toFinset, α ∉ N → D.Free T K α j := by
    refine (Filter.eventually_all_finset _).mpr fun α hα ↦ ?_
    by_cases hin : α ∈ N
    · exact .of_forall fun _ h ↦ (h hin).elim
    have hα' := ha (haf.mem_toFinset.mp hα)
    have hδα : Model.height V N ⊆ α := by
      have hδ := isOrdinal_aleph1In.mem (show Model.height V N ∈ aleph1In M from
        hv.aleph1 ▸ hN.height_mem)
      have ho := isOrdinal_aleph1In.mem hα'
      rcases hδ.mem_trichotomous ho with h | rfl | h
      exacts [ho.isTransitive.subset_of_mem h, fun _ h ↦ h, (hin (ZFSet.mem_inter.mp h).1).elim]
    exact (hmiss z hz α hα' hδα).mono fun _ h _ ↦ free_of_misses hα' h
  obtain ⟨k', hk'⟩ := Filter.eventually_atTop.mp hfree
  refine ⟨max k k', fun l hl ↦ ?_⟩
  obtain ⟨r, hr, hs, hΓr⟩ := hk l (by omega)
  obtain ⟨q, hq, hL, hΓq⟩ := h𝔉s S hSC b hbA n c hc l ⟨r, hr, hs.layer, hΓr⟩
  have hqN := hmem hz hq
  have hqC := (mem_conds_of_valid hMV hv).mpr ⟨hN.trans hqN, hL.cond⟩
  refine ⟨q, hqN, ⟨hL.toStep, fun t ht hlt hj α hα ↦ ?_⟩, hΓq⟩
  by_cases hin : α ∈ N
  · exact hL.offers t ht hlt hj α (ZFSet.mem_inter.mpr ⟨hα, hin⟩)
  have hbig := hL.big t ht hlt hj
  have he : labels K l t = nums (lab q t) := Set.ext fun d ↦
    (mem_stepLabels hMV hv (isFunction_of_isFunc h𝔉) hqC hq d).trans
      ⟨fun h ↦ h.2.1, fun h ↦ ⟨ht, h, hbig.mono (Nat.zero_le _)⟩⟩
  apply exists_right_of_not_fixes
  rw [← he]
  exact hk' _ (by omega) α (haf.mem_toFinset.mpr hα) hin hj _ hlt _ (hL.cond.sub ht) rfl
    (he ▸ hbig.nonempty)

/-- The result of a fusion in `N`: a sequence of steps in `N` with intersection `q`. -/
structure IsFusion (D : Params M) (T Y N Γ 𝒞 p q : ZFSet.{u}) (𝒯 : ℕ → ZFSet.{u}) (ℓ : ℕ → ℕ) :
    Prop where
  zero : 𝒯 0 = p
  mono : StrictMono ℓ
  sub : ∀ n, q ⊆ 𝒯 n
  mem : ∀ n, 𝒯 n ∈ N
  cond : ∀ n, D.IsCond T Y (𝒯 n)
  low : ∀ n, ∀ t ∈ 𝒯 n, lh t ≤ ℓ (n + 1) → t ∈ q
  req : ∀ n, ∃ c, ZFSet.pair (zfNat n) c ∈ 𝒞 ∧
    ZFSet.pair c (ZFSet.pair (zfNat (ℓ (n + 1))) (𝒯 (n + 1))) ∈ Γ

/-- The first elements in an enumeration form a finite set. -/
private theorem finite_initial {δ e : ZFSet.{u}} (h : ∀ i α, ZFSet.pair i α ∈ e → α = apply e i)
    (n : ℕ) : {z | z ∈ ZFSet.sep (fun α ↦ ∃ i ∈ zfNat.{u} n, ZFSet.pair i α ∈ e) δ}.Finite := by
  refine ((Set.finite_lt_nat n).image fun i ↦ apply e (zfNat i)).subset fun α hα ↦ ?_
  obtain ⟨i, hi, hiα⟩ := (ZFSet.mem_sep.mp hα).2
  obtain ⟨i, hi', rfl⟩ := mem_zfNat_nat_iff.mp hi
  exact ⟨i, hi', (h _ _ hiα).symm⟩

/-- **Fusion.** There is a parameter such that in countable elementary submodels containing it
steps with given properties can be combined. -/
theorem exists_layer_fusion_param (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V)
    (hC : C ∈ V) (hΓ : Γ ∈ V) : ∃ π ∈ V, ∀ θ N, Model V θ N → π ∈ N → ∀ 𝒞 ∈ V, ∀ p ∈ N,
      D.IsCond T Y p → (∀ n : ℕ, ∀ S ∈ N, D.IsCond T Y S →
        (S = p ∨ ∃ c ∈ C, ∃ l ∈ ZFSet.omega, ZFSet.pair c (ZFSet.pair l S) ∈ Γ) →
        ∀ a ∈ N, a ⊆ aleph1In M →
        {z | z ∈ a}.Finite → ∃ c ∈ N, c ∈ C ∧ ZFSet.pair (zfNat n) c ∈ 𝒞 ∧ ∃ l₀, ∀ l ≥ l₀,
          ∃ S' ∈ V, D.Layer T Y S a n l S' ∧ ZFSet.pair c (ZFSet.pair (zfNat l) S') ∈ Γ) →
      ∃ q ∈ V, D.IsCond T Y q ∧ ∃ 𝒯 ℓ, D.IsFusion T Y N Γ 𝒞 p q 𝒯 ℓ := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h1V : aleph1In M ∈ V := hMV aleph1In_mem
  have hCV := D.conds_mem hMV hT hY
  have hAV : powersetIn V (aleph1In M) ∈ V := powersetIn_mem h1V
  obtain ⟨π, hπ, h⟩ := exists_choice_param (D := D) hv hMV hT hY hC hΓ
  refine ⟨π, hπ, fun θ N hN hπN 𝒞 h𝒞 p hpN hp hreq ↦ ?_⟩
  obtain ⟨𝔉, h𝔉V, h𝔉, h𝔉s, h𝔉mem, hmiss⟩ := h θ N hN hπN
  have hfn := isFunction_of_isFunc h𝔉
  let I := D.descriptions V T Y C
  have hI : I ∈ V := descriptions_mem hMV hT hY hC
  have hNV : N ∈ V := hN.elem.1
  have hωN : ZFSet.omega ⊆ N :=
    elemSubmodel_omega_subset hN.mem hN.regular hN.omega hN.elem.2.2 ⟨_, hpN⟩
  have hnN (n : ℕ) : zfNat.{u} n ∈ N := hωN (zfNat_mem_omega n)
  -- The descriptions in the submodel.
  let IN := N ∩ I
  have hINV : IN ∈ V := inter_mem hNV hI
  have hdesc {S a c : ZFSet.{u}} (n : ℕ) (hSN : S ∈ N) (hS : D.IsCond T Y S) (haN : a ∈ N)
      (ha : a ⊆ aleph1In M) (hcN : c ∈ N) (hc : c ∈ C) :
      ZFSet.pair S (ZFSet.pair a (ZFSet.pair (zfNat n) c)) ∈ IN :=
    ZFSet.mem_inter.mpr ⟨hN.pair hSN (hN.pair haN (hN.pair (hnN n) hcN)),
      ZFSet.pair_mem_prod.mpr ⟨(mem_conds_of_valid hMV hv).mpr ⟨hN.trans hSN, hS⟩,
        ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn h1V).mpr ⟨hN.trans haN, ha⟩,
          ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hc⟩⟩⟩⟩
  -- The countable ordinal of the submodel.
  let δ := Model.height V N
  have hδ : δ ∈ aleph1In V := hN.height_mem
  have hδ' : δ ∈ aleph1In M := hv.aleph1 ▸ hδ
  have hδs : δ ⊆ aleph1In M := isOrdinal_aleph1In.isTransitive.subset_of_mem hδ'
  have hδN : δ ⊆ N := fun _ h ↦ (ZFSet.mem_inter.mp h).1
  have h0δ : (∅ : ZFSet.{u}) ∈ δ :=
    ZFSet.mem_inter.mpr ⟨hnN 0, omega_subset_aleph1In ZFSet.omega_zero⟩
  obtain ⟨e, he, hef, hepr, heq, hes⟩ := exists_enumeration hδ h0δ
  let b (n : ℕ) : ZFSet.{u} := ZFSet.sep (fun α ↦ ∃ i ∈ zfNat.{u} n, ZFSet.pair i α ∈ e) δ
  have hbδ (n : ℕ) : b n ⊆ δ := ZFSet.sep_subset
  have hbf (n : ℕ) : {z | z ∈ b n}.Finite := finite_initial (fun _ _ h ↦ heq h) n
  have hbN (n : ℕ) : b n ∈ N := hN.finite_mem hpN (hbf n) fun z hz ↦ hδN (hbδ n hz)
  have hbs (n : ℕ) : b n ⊆ aleph1In M := fun _ h ↦ hδs (hbδ n h)
  obtain ⟨c₀, hc₀N, hc₀, -⟩ := hreq 0 p hpN hp (.inl rfl) _ (hbN 0) (hbs 0) (hbf 0)
  -- An enumeration of the descriptions, and a function bounding the exceptions.
  obtain ⟨ν, hν, hνf, hνs⟩ := exists_repeating hINV (isCountableIn_of_subset hINV hNV
    (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hN.elem.2.1) (hdesc 0 hpN hp (hbN 0) (hbs 0) hc₀N hc₀)
  have hνr (m : ℕ) : ZFSet.pair (zfNat m) (apply ν (zfNat m)) ∈ ν ∧ apply ν (zfNat m) ∈ IN :=
    ⟨pair_apply_mem (isFunction_of_isFunc hνf) ((dom_eq_of_isFunc hνf).symm ▸ zfNat_mem_omega m),
      apply_mem_codomain hνf (zfNat_mem_omega m)⟩
  have hd := definable_inSteps (D := D) hMV hT hY h𝔉V
  have hFV := prod_mem hω (prod_mem (hMV D.full_mem) hω)
  let KK := ZFSet.pairSep (fun m y ↦ ∃ z ∈ IN, ZFSet.pair m z ∈ ν ∧ D.InSteps V T Y 𝔉 z y)
    ZFSet.omega (ZFSet.prod ZFSet.omega (ZFSet.prod D.full ZFSet.omega))
  have hKK : KK ∈ V := pairSep_mem (by zfdef [hd]) hω hFV
  have hKs (m : ℕ) : sectionOf KK (zfNat m) = D.stepLabels V T Y 𝔉 (apply ν (zfNat m)) := by
    refine ZFSet.ext fun y ↦ mem_sectionOf.trans ⟨fun hy ↦ ?_, fun hy ↦ ?_⟩
    · obtain ⟨_, -, _, hy, he', z, hz, hmz, h⟩ := ZFSet.mem_pairSep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      rw [(isFunction_of_isFunc hνf).2 _ _ _ (hνr m).1 hmz]
      exact ZFSet.mem_sep.mpr ⟨hy, h⟩
    · obtain ⟨hy, h⟩ := ZFSet.mem_sep.mp hy
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega m, _, hy, rfl, _, (hνr m).2, (hνr m).1, h⟩
  obtain ⟨g, hg, hgf, hgd⟩ := exists_dominating (D := D) hv hMV hT hKK hδ' (fun m ↦ by
      rw [hKs]
      exact tame_stepLabels hMV hv h𝔉 (ZFSet.mem_inter.mp (hνr m).2).2) fun m α hα hδα ↦ by
    rw [hKs]
    exact hmiss _ (hνr m).2 α hα hδα
  -- The recursion.
  have hst := definable_layerOn (D := D) hMV hT hY
  let R (n x y : ZFSet.{u}) : Prop := ∃ l ∈ ZFSet.omega.{u}, ∃ S ∈ D.conds V T Y,
    ∃ l' ∈ ZFSet.omega.{u}, ∃ S' ∈ D.conds V T Y, x = ZFSet.pair l S ∧ y = ZFSet.pair l' S' ∧
      l ∈ l' ∧ ∃ m ∈ ZFSet.omega.{u}, n ⊆ m ∧ (∀ k ∈ ZFSet.omega.{u}, ZFSet.pair m k ∈ g → k ⊆ l') ∧
      ∃ z ∈ IN, ZFSet.pair m z ∈ ν ∧ ZFSet.pair (ZFSet.pair z l') S' ∈ 𝔉 ∧
      ∃ a ∈ powersetIn V (aleph1In M), (∀ i ∈ n, ∀ α ∈ δ, ZFSet.pair i α ∈ e → α ∈ a) ∧
        D.LayerOn V T Y S a n l' S' ∧
        ∃ c ∈ C, ZFSet.pair n c ∈ 𝒞 ∧ ZFSet.pair c (ZFSet.pair l' S') ∈ Γ
  have hδV := trans h1V hδ'
  have hR : Definable3 V R := by
    unfold R
    zfdef [hst]
    exact hst.reindex fun | 0 => 5 | 1 => 0 | 2 => 7 | 3 => 4 | _ => 3
  -- Only the initial condition and outputs of requirements can occur in the recursion.
  let A := ZFSet.prod ZFSet.omega (ZFSet.sep (fun S ↦ S = p ∨
    ∃ c ∈ C, ∃ l ∈ ZFSet.omega, ZFSet.pair c (ZFSet.pair l S) ∈ Γ) (N ∩ D.conds V T Y))
  have hpV := hN.trans hpN
  have hA : A ∈ V := prod_mem hω (sep_mem_of_definable (by zfdef) (inter_mem hNV hCV))
  have hpA : ZFSet.pair ∅ p ∈ A := ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero,
    ZFSet.mem_sep.mpr ⟨ZFSet.mem_inter.mpr ⟨hpN,
      (mem_conds_of_valid hMV hv).mpr ⟨hpV, hp⟩⟩, .inl rfl⟩⟩
  obtain ⟨f, hf, hff, hf0, hfs⟩ := exists_sequence_of_definable hA hpA hR fun n hn x hx ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨l, hl, S, hS, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
    obtain ⟨hS, hprior⟩ := ZFSet.mem_sep.mp hS
    obtain ⟨hSN, hSC⟩ := ZFSet.mem_inter.mp hS
    have hSc := ((mem_conds_of_valid hMV hv).mp hSC).2
    obtain ⟨c, hcN, hc, hnc, l₀, hl₀⟩ := hreq n S hSN hSc hprior _ (hbN n) (hbs n) (hbf n)
    have hz := hdesc n hSN hSc (hbN n) (hbs n) hcN hc
    obtain ⟨m, hm, hmz⟩ := hνs _ hz n
    obtain ⟨k, hk⟩ := mem_omega_iff.mp (apply_mem_codomain hgf (zfNat_mem_omega m))
    have hbA : b n ∈ powersetIn V (aleph1In M) :=
      (mem_powersetIn h1V).mpr ⟨hN.trans (hbN n), hbs n⟩
    obtain ⟨S', hS', hstep, hΓ'⟩ := h𝔉s S hSC _ hbA n c hc (max (l + 1) (max l₀ k))
      (hl₀ _ (by omega))
    have hS'N := h𝔉mem hz hS'
    have hS'C := (mem_conds_of_valid hMV hv).mpr ⟨hN.trans hS'N, hstep.cond⟩
    refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, ZFSet.mem_sep.mpr
      ⟨ZFSet.mem_inter.mpr ⟨hS'N, hS'C⟩, .inr ⟨c, hc, _, zfNat_mem_omega _, hΓ'⟩⟩⟩,
      _, zfNat_mem_omega l, S, hSC, _, zfNat_mem_omega _, S', hS'C, rfl, rfl,
      zfNat_mem_iff.mpr (by omega), _, zfNat_mem_omega m, zfNat_subset_iff.mpr hm,
      fun k' _ hk' ↦ ?_, _, hz, hmz, hS', _, hbA,
      fun i hi α hα hiα ↦ ZFSet.mem_sep.mpr ⟨hα, i, hi, hiα⟩,
      (layerOn_iff hv hMV hSc.tree).mpr ⟨hN.trans hS'N, hstep⟩, c, hc, hnc, hΓ'⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc hgf) hk', hk]
    exact zfNat_subset_iff.mpr (by omega)
  have hfn' (n : ℕ) : ∃ (l : ℕ) (S : ZFSet.{u}), S ∈ N ∧ D.IsCond T Y S ∧
      apply f (zfNat n) = ZFSet.pair (zfNat l) S := by
    obtain ⟨l, hl, S, hS, h⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hff (zfNat_mem_omega n))
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
    obtain ⟨hSN, hSC⟩ := ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hS).1
    exact ⟨l, S, hSN, ((mem_conds_of_valid hMV hv).mp hSC).2, h⟩
  choose ℓ 𝒯 h𝒯N h𝒯 hf𝒯 using hfn'
  have h𝒯0 : 𝒯 0 = p := (ZFSet.pair_inj.mp ((hf𝒯 0).symm.trans hf0)).2
  have hsteps (n : ℕ) : ℓ n < ℓ (n + 1) ∧ (∃ m ≥ n, (∀ k, ZFSet.pair (zfNat m) (zfNat k) ∈ g →
      k ≤ ℓ (n + 1)) ∧ ZFSet.pair (ZFSet.pair (apply ν (zfNat m)) (zfNat (ℓ (n + 1))))
        (𝒯 (n + 1)) ∈ 𝔉) ∧ (∃ a, b n ⊆ a ∧ D.Layer T Y (𝒯 n) a n (ℓ (n + 1)) (𝒯 (n + 1))) ∧
      ∃ c, ZFSet.pair (zfNat n) c ∈ 𝒞 ∧
        ZFSet.pair c (ZFSet.pair (zfNat (ℓ (n + 1))) (𝒯 (n + 1))) ∈ Γ := by
    have h := hfs _ (zfNat_mem_omega n)
    rw [show insert (zfNat.{u} n) (zfNat n) = zfNat (n + 1) from rfl, hf𝒯, hf𝒯] at h
    obtain ⟨l, -, S, -, l', -, S', -, he1, he2, hll, m, hm, hnm, hgm, z, -, hmz, hS', a, -, hba,
      hstep, c, -, hc, hcΓ⟩ := h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    refine ⟨zfNat_mem_iff.mp hll, ⟨m, zfNat_subset_iff.mp hnm, fun k hk ↦
      zfNat_subset_iff.mp (hgm _ (zfNat_mem_omega k) hk), ?_⟩, ⟨a, fun α hα ↦ ?_,
      ((layerOn_iff hv hMV (h𝒯 n).tree).mp hstep).2⟩, c, hc, hcΓ⟩
    · rwa [apply_eq_of_mem (isFunction_of_isFunc hνf) hmz]
    · obtain ⟨hα, i, hi, hiα⟩ := ZFSet.mem_sep.mp hα
      exact hba i hi α hα hiα
  have hℓ : StrictMono ℓ := strictMono_nat_of_lt_succ fun n ↦ (hsteps n).1
  have hstep (n : ℕ) : D.Layer T Y (𝒯 n) (b n) n (ℓ (n + 1)) (𝒯 (n + 1)) := by
    obtain ⟨a, hba, h⟩ := (hsteps n).2.2.1
    exact { h with offers := fun t ht hl hjT α hα ↦ h.offers t ht hl hjT α (hba hα) }
  -- The intersection.
  let q := ZFSet.sep (fun t ↦ ∀ n ∈ ZFSet.omega.{u}, ∀ x ∈ A, ZFSet.pair n x ∈ f →
    ∀ l ∈ ZFSet.omega.{u}, ∀ S ∈ D.conds V T Y, x = ZFSet.pair l S → t ∈ S) p
  have hqV : q ∈ V := sep_mem_of_definable (by zfdef) (hN.trans hpN)
  have hq (t : ZFSet.{u}) : t ∈ q ↔ ∀ n, t ∈ 𝒯 n := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, h⟩ n ↦ ?_, fun h ↦ ⟨h𝒯0 ▸ h 0,
      fun n hn x _ hnx l _ S _ he ↦ ?_⟩⟩
    · have hn := zfNat_mem_omega.{u} n
      exact h _ hn _ (apply_mem_codomain hff hn) (pair_apply_mem (isFunction_of_isFunc hff)
        ((dom_eq_of_isFunc hff).symm ▸ hn)) _ (zfNat_mem_omega (ℓ n)) _
        ((mem_conds_of_valid hMV hv).mpr ⟨hN.trans (h𝒯N n), h𝒯 n⟩) (hf𝒯 n)
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have := (apply_eq_of_mem (isFunction_of_isFunc hff) hnx).symm.trans (hf𝒯 n)
      exact (ZFSet.pair_inj.mp (he.symm.trans this)).2 ▸ h n
  have hbα (α : ZFSet.{u}) (hα : α ∈ δ) : ∃ i, ∀ n ≥ i, α ∈ b n := by
    obtain ⟨i, rfl⟩ := hes α hα
    exact ⟨i + 1, fun n hn ↦ ZFSet.mem_sep.mpr ⟨hα, _, zfNat_mem_iff.mpr (by omega), hepr i⟩⟩
  have hfree (α : ZFSet.{u}) (hα : α ∈ aleph1In M) (hαδ : α ∉ δ) : ∃ i, ∀ n ≥ i,
      ∀ t ∈ 𝒯 (n + 1), ℓ (n + 1) ≤ lh t → zfNat (lh t) ∈ T →
        ¬D.Fixes α (lh t) (nums (lab (𝒯 (n + 1)) t)) := by
    have hs : δ ⊆ α := by
      have hoα := isOrdinal_aleph1In.mem hα
      rcases (isOrdinal_aleph1In.mem hδ').mem_trichotomous hoα with h | h | h
      exacts [hoα.isTransitive.subset_of_mem h, h ▸ fun _ h ↦ h, absurd h hαδ]
    obtain ⟨i, hi⟩ := Filter.eventually_atTop.mp (hgd α hα hs)
    refine ⟨i, fun n hn t ht hl hjT ↦ ?_⟩
    obtain ⟨m, hm, hgm, hS'⟩ := (hsteps n).2.1
    obtain ⟨k, hk⟩ := mem_omega_iff.mp (apply_mem_codomain hgf (zfNat_mem_omega m))
    have hkg := pair_apply_mem (isFunction_of_isFunc hgf)
      ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_omega.{u} m)
    rw [hk] at hkg
    have hbig := (hstep n).big t ht hl hjT
    have hSC := (mem_conds_of_valid hMV hv).mpr ⟨hN.trans (h𝒯N (n + 1)), h𝒯 (n + 1)⟩
    have he : labels (sectionOf KK (zfNat m)) (ℓ (n + 1)) t = nums (lab (𝒯 (n + 1)) t) := by
      rw [hKs]
      exact Set.ext fun d ↦ (mem_stepLabels hMV hv hfn hSC hS' d).trans ⟨fun h ↦ h.2.1,
        fun h ↦ ⟨ht, h, hbig.mono (Nat.zero_le _)⟩⟩
    exact he ▸ hi m (hn.trans hm) k hkg (lh t) ((hgm k hkg).trans hl) hjT _ hl t
      ((h𝒯 (n + 1)).sub ht) rfl (he ▸ hbig.nonempty)
  obtain ⟨hqc, hql⟩ := isCond_of_layers (h𝒯 0) hℓ hstep hbα hfree hq
  exact ⟨q, hqV, hqc, 𝒯, ℓ, h𝒯0, hℓ, fun n t ht ↦ (hq t).mp ht n, h𝒯N, h𝒯, hql,
    fun n ↦ (hsteps n).2.2.2⟩

/-- Fusion for steps all of whose successors are right for the given indices. -/
theorem exists_fusion_param (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V)
    (hC : C ∈ V) (hΓ : Γ ∈ V) : ∃ π ∈ V, ∀ θ N, Model V θ N → π ∈ N → ∀ 𝒞 ∈ V, ∀ p ∈ N,
      D.IsCond T Y p → (∀ n : ℕ, ∀ S ∈ N, D.IsCond T Y S → ∀ a ∈ N, a ⊆ aleph1In M →
        {z | z ∈ a}.Finite → ∃ c ∈ N, c ∈ C ∧ ZFSet.pair (zfNat n) c ∈ 𝒞 ∧ ∃ l₀, ∀ l ≥ l₀,
          ∃ S' ∈ V, D.Step T Y S a n l S' ∧ ZFSet.pair c (ZFSet.pair (zfNat l) S') ∈ Γ) →
      ∃ q ∈ V, D.IsCond T Y q ∧ ∃ 𝒯 ℓ, D.IsFusion T Y N Γ 𝒞 p q 𝒯 ℓ := by
  obtain ⟨π, hπ, h⟩ := exists_layer_fusion_param (D := D) hv hMV hT hY hC hΓ
  refine ⟨π, hπ, fun θ N hm hπN 𝒞 h𝒞 p hpN hp hreq ↦ h θ N hm hπN 𝒞 h𝒞 p hpN hp ?_⟩
  intro n S hSN hS _ a haN ha haf
  obtain ⟨c, hcN, hc, hnc, l₀, hl⟩ := hreq n S hSN hS a haN ha haf
  refine ⟨c, hcN, hc, hnc, l₀, fun l h ↦ ?_⟩
  obtain ⟨S', hV, hs, h'⟩ := hl l h
  exact ⟨_, hV, hs.layer, h'⟩

end Params

end TopologyByExample.Forcing.CreatureQSet
