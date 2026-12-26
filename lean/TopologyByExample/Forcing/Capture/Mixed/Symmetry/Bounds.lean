/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Interface
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Maximal
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Tokens
public import TopologyByExample.Forcing.Capture.Mixed.Horizontal.Guided
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Internal.HTheta

/-!
# Support bounds and small codes for the symmetric preparation

Under CH, the symmetric preparation `R = symPrep M.carrier κ hκ` has the `ℵ₂`-chain
condition and adds no new countable subsets of ground sets. Consequently:

1. Let `F j z p` be definable, and suppose that for every `j < ω₂` at most `ℵ₁` many `z` satisfy
   `F j z p` for some condition `p`. Then a single function `f : ω₂ → ω₂` in the ground model is
   such that the conditions with support in `f j` decide `F j z` for every `z`
   (`exists_bound_fn`).
2. Every horizontal condition (a countable partial function into `letters × ω₁` or
   `letters`) and every token-indexed pattern condition (a countable partial function
   from `tokSet ⊆ P(ω₁)` into `letters`) is a `CaptureSymmetry.Simple` code.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel TreePoset CapturePatterns CaptureHorizontal

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {B C D E F K S T U X Y Z a b c d e f g h i j k p q r s t u v w x y z α β γ κ π : ZFSet.{u}}
  {G G' : Set ZFSet.{u}}

/-! ### Support bounds via `ℵ₂`-cc -/

/-- A maximal antichain in `symPrep` under CH has size at most `ℵ₁`. -/
theorem size_antichain_symPrep (hCH : CHIn V) (hκ : κ ∈ V)
    {A : ZFSet.{u}} (hA : A ∈ antichainsIn V (symPrep V κ hκ)) :
    HasInjectionIn V A (aleph1In V) := by
  obtain ⟨hAm, hanti⟩ := (mem_antichainsIn (symPrep V κ hκ)).mp hA
  exact symPrep_cc hCH hκ A hAm hanti

/-- The supports of at most `ℵ₁` many conditions lie in one subset of `κ` of size at
most `ℵ₁`. -/
theorem exists_common_support {hκ : κ ∈ V} {A : ZFSet.{u}} (hA : A ∈ V)
    (hs : A ⊆ (symPrep V κ hκ).P) (hc : HasInjectionIn V A (aleph1In V)) :
    ∃ S ∈ V, S ⊆ κ ∧ HasInjectionIn V S (aleph1In V) ∧ ∀ p ∈ A, symSupport p ⊆ S := by
  have hP := powersetIn_mem hκ
  obtain ⟨F, hF, hf, h⟩ := exists_selector_of_definable hA hP (definable_symSupport (V := V))
    fun p hp ↦ ⟨_, (mem_powersetIn hκ).mpr
      ⟨symSupport_mem (TransitiveModel.trans hA hp), (symSupport_spec (hs hp)).1⟩, rfl⟩
  have hfn := isFunction_of_isFunc hf
  refine ⟨ZFSet.sUnion (ran F), sUnion_mem (ran_mem hF), fun α hα ↦ ?_,
    hasInjectionIn_sUnion_of_indexed_card aleph1In_mem isCardinalIn_aleph1In
      omega_subset_aleph1In hA hc hF hfn (dom_eq_of_isFunc hf) fun p hp ↦ ?_,
    fun p hp α hα ↦ ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr
      ⟨p, pair_apply_mem hfn ((dom_eq_of_isFunc hf).symm ▸ hp)⟩, (h p hp).symm ▸ hα⟩⟩
  · obtain ⟨S, hS, hα⟩ := ZFSet.mem_sUnion.mp hα
    obtain ⟨p, hp⟩ := mem_ran.mp hS
    exact ((mem_powersetIn hκ).mp (ZFSet.pair_mem_prod.mp (hf.1 hp)).2).2 hα
  · rw [h p hp]
    exact hasInjectionIn_trans (symSupport_mem (TransitiveModel.trans hA hp)) omega_mem
      aleph1In_mem (symSupport_spec (hs hp)).2
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

/-- A generic filter meets every definable predense class. -/
theorem exists_mem_of_predense {P : ForcingPoset V} {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {D : ZFSet.{u} → Prop} (hD : Definable1 V D)
    (h : ∀ p ∈ P.P, ∃ q ∈ P.P, P.Compat p q ∧ D q) : ∃ q ∈ G, D q := by
  have hP := P.P_mem
  have hL := P.le_mem
  have hd : Definable1 V fun p ↦ ∃ q ∈ P.P, P.Le p q ∧ D q := by
    unfold ForcingPoset.Le; zfdef [hD]
  obtain ⟨p, hp, ⟨q, hq, hpq, hd⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd
    fun p hp _ ↦ by
      obtain ⟨q, hq, ⟨w, hw, hwp, hwq⟩, hd⟩ := h p hp
      exact ⟨w, hw, hwp, q, hq, hwq, hd⟩
  exact ⟨q, hG.upward hp hq hpq, hd⟩

/-- A condition decides `F` if it satisfies `F` or no stronger condition does. -/
def Settles (R : ForcingPoset V) (F : ZFSet.{u} → Prop) (q : ZFSet.{u}) : Prop :=
  F q ∨ ∀ w ∈ R.P, R.Le w q → ¬ F w

/-- Let `F z p` be definable and let `U` be a set of size at most `ℵ₁`. For some `β < ω₂`, the
conditions with support in `β` decide `F z` for every `z ∈ U`. -/
theorem exists_support_bound (hCH : CHIn M.carrier) {F : ZFSet.{u} → ZFSet.{u} → Prop}
    (hF : Definable2 M.carrier F) {U : ZFSet.{u}} (hU : U ∈ M.carrier)
    (hs : HasInjectionIn M.carrier U (aleph1In M.carrier)) :
    ∃ β ∈ aleph2In M.carrier, ∀ z ∈ U, ∀ p ∈ (fullPrep M).P, ∃ q ∈ (fullPrep M).P,
      (fullPrep M).Compat p q ∧ symSupport q ⊆ β ∧ Settles (fullPrep M) (F z) q := by
  let R := fullPrep M
  have hP := R.P_mem
  have hL := R.le_mem
  have hA := antichainsIn_mem R
  let T (z A : ZFSet.{u}) : Prop := A ∈ antichainsIn M.carrier R ∧
    (∀ p ∈ R.P, ∃ q ∈ A, R.Compat p q) ∧ ∀ q ∈ A, Settles R (F z) q
  have hT : Definable2 M.carrier T := by
    unfold T Settles ForcingPoset.Compat ForcingPoset.Le; zfdef [hF]
  obtain ⟨B, hB, hc⟩ := collection_of_definable hT hU fun z hz ↦ by
    have hzm := TransitiveModel.trans hU hz
    obtain ⟨A, hA, hs, hm⟩ := exists_max_antichain_in_subset R
      (S := ZFSet.sep (Settles R (F z)) R.P)
      (sep_mem_of_definable (by unfold Settles ForcingPoset.Le; zfdef [hF]) hP) ZFSet.sep_subset
    refine ⟨A, ((mem_antichainsIn R).mp hA).1, hA, fun p hp ↦ ?_,
      fun q hq ↦ (ZFSet.mem_sep.mp (hs hq)).2⟩
    obtain ⟨q, hq, hqp, hd⟩ : ∃ q ∈ R.P, R.Le q p ∧ Settles R (F z) q := by
      by_cases h : ∃ q ∈ R.P, R.Le q p ∧ F z q
      · exact let ⟨q, hq, h, hf⟩ := h; ⟨q, hq, h, .inl hf⟩
      · exact ⟨p, hp, .refl hp, .inr fun q hq hl hf ↦ h ⟨q, hq, hl, hf⟩⟩
    obtain ⟨r, hr, w, hw, hwq, hwr⟩ := hm q (ZFSet.mem_sep.mpr ⟨hq, hd⟩)
    exact ⟨r, hr, w, hw, hwq.trans hqp, hwr⟩
  obtain ⟨f, hf, hfun, h⟩ := exists_selector_of_definable hU hB hT hc
  have hfn := isFunction_of_isFunc hfun
  have hr {z} (hz : z ∈ U) : apply f z ∈ ran f :=
    mem_ran.mpr ⟨z, pair_apply_mem hfn ((dom_eq_of_isFunc hfun).symm ▸ hz)⟩
  have hsub : ZFSet.sUnion (ran f) ⊆ R.P := fun p hp ↦ by
    obtain ⟨A, hA, hpA⟩ := ZFSet.mem_sUnion.mp hp
    obtain ⟨z, hz⟩ := mem_ran.mp hA
    exact ((mem_antichainsIn R).mp (h z (ZFSet.pair_mem_prod.mp (hfun.1 hz)).1).1).2.1
      ((apply_eq_of_mem hfn hz).symm ▸ hpA)
  obtain ⟨S, hS, hSs, hSi, hSp⟩ := exists_common_support (sUnion_mem (ran_mem hf)) hsub
    (hasInjectionIn_sUnion_of_indexed_card aleph1In_mem isCardinalIn_aleph1In
      omega_subset_aleph1In hU hs hf hfn (dom_eq_of_isFunc hfun)
      fun z hz ↦ size_antichain_symPrep hCH aleph2In_mem (h z hz).1)
  obtain ⟨β, hβ, hSβ⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hS hSs hSi
  refine ⟨β, hβ, fun z hz p hp ↦ ?_⟩
  obtain ⟨q, hq, hpq⟩ := (h z hz).2.1 p hp
  have hq' := ZFSet.mem_sUnion.mpr ⟨_, hr hz, hq⟩
  exact ⟨q, hsub hq', hpq, (hSp q hq').trans hSβ, (h z hz).2.2 q hq⟩

/-- Let `F j z p` be definable, and suppose that for every `j < ω₂` at most `ℵ₁` many `z` satisfy
`F j z p` for some condition `p`. Then one function `f : ω₂ → ω₂` in the ground model is such that
the conditions with support in `f j` decide `F j z` for every `z`. -/
theorem exists_bound_fn (hCH : CHIn M.carrier) {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hF : Definable3 M.carrier F)
    (hs : ∀ j ∈ aleph2In M.carrier, ∃ U ∈ M.carrier,
      HasInjectionIn M.carrier U (aleph1In M.carrier) ∧
      ∀ z ∈ M.carrier, ∀ p ∈ (fullPrep M).P, F j z p → z ∈ U) :
    ∃ f ∈ M.carrier, (aleph2In M.carrier).IsFunc (aleph2In M.carrier) f ∧
      ∀ j ∈ aleph2In M.carrier, ∀ z ∈ M.carrier, ∀ p ∈ (fullPrep M).P,
        ∃ q ∈ (fullPrep M).P, (fullPrep M).Compat p q ∧ symSupport q ⊆ apply f j ∧
          Settles (fullPrep M) (F j z) q := by
  let R := fullPrep M
  have hP := R.P_mem
  have hL := R.le_mem
  have hκ := aleph2In_mem (M := M.carrier)
  have hd : Definable2 M.carrier fun j β ↦ ∀ z ∈ M.carrier, ∀ p ∈ R.P, ∃ q ∈ R.P,
      R.Compat p q ∧ (∃ s ∈ M.carrier, s = symSupport q ∧ s ⊆ β) ∧ Settles R (F j z) q := by
    unfold Settles ForcingPoset.Compat ForcingPoset.Le
    zfdef [hF, definable_symSupport (V := M.carrier)]
  obtain ⟨f, hf, hfun, h⟩ := exists_selector_of_definable hκ hκ hd fun j hj ↦ by
    have hjm := TransitiveModel.trans hκ hj
    obtain ⟨U, hU, hUs, hz⟩ := hs j hj
    obtain ⟨β, hβ, h⟩ := exists_support_bound hCH (F := F j) (by zfdef [hF]) hU hUs
    refine ⟨β, hβ, fun z hzm p hp ↦ ?_⟩
    by_cases hzU : z ∈ U
    · obtain ⟨q, hq, hpq, hs, hd⟩ := h z hzU p hp
      exact ⟨q, hq, hpq, ⟨_, symSupport_mem (TransitiveModel.trans hP hq), rfl, hs⟩, hd⟩
    · refine ⟨R.one, R.one_mem_P, ⟨p, hp, .refl hp, R.le_one p hp⟩,
        ⟨_, symSupport_mem (TransitiveModel.trans hP R.one_mem_P), rfl,
          (symSupport_one (hκ := hκ)).symm ▸ ZFSet.empty_subset _⟩,
        .inr fun w hw _ hF ↦ hzU (hz z hzm w hw hF)⟩
  refine ⟨f, hf, hfun, fun j hj z hz p hp ↦ ?_⟩
  obtain ⟨q, hq, hpq, ⟨_, -, rfl, hs⟩, hd⟩ := h j hj z hz p hp
  exact ⟨q, hq, hpq, hs, hd⟩

/-! ### `Simple` codes for horizontal and pattern conditions -/

/-- Every countable partial function from `ω₂` into `ω₁ × ω₁` is simple. -/
theorem simple_real_cond {p : ZFSet.{u}}
    (hm : p ∈ V) (hsub : p ⊆ ZFSet.prod (aleph2In V) (ZFSet.prod (aleph1In V) (aleph1In V)))
    (hc : IsCountableIn V p) : Simple V p :=
  Simple.countable hm hc fun z hz ↦ by
    obtain ⟨α, hα, e, he, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
    obtain ⟨n, hn, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
    exact (Simple.ordinal hα).pair
      ((Simple.ordinal (isOrdinal_aleph2In.mem_trans hn aleph1In_mem_aleph2In)).pair
        (Simple.ordinal (isOrdinal_aleph2In.mem_trans hξ aleph1In_mem_aleph2In)))

/-- Every countable partial function from `ω₂` into `ω₁` is simple. -/
theorem simple_disc_cond {q : ZFSet.{u}}
    (hm : q ∈ V) (hsub : q ⊆ ZFSet.prod (aleph2In V) (aleph1In V))
    (hc : IsCountableIn V q) : Simple V q :=
  Simple.countable hm hc fun z hz ↦ by
    obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
    exact (Simple.ordinal hα).pair
      (Simple.ordinal (isOrdinal_aleph2In.mem_trans hn aleph1In_mem_aleph2In))

/-- Every countable partial function from `P(ω₁)` into `ω₁` is simple. -/
theorem simple_pat_cond {t : ZFSet.{u}}
    (hm : t ∈ V)
    (hsub : t ⊆ ZFSet.prod (powersetIn V (aleph1In V)) (aleph1In V))
    (hc : IsCountableIn V t) : Simple V t :=
  Simple.countable hm hc fun z hz ↦ by
    obtain ⟨X, hX, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
    obtain ⟨hXm, hXsub⟩ := (mem_powersetIn aleph1In_mem).mp hX
    exact (Simple.subset hXm hXsub).pair
      (.ordinal (isOrdinal_aleph2In.mem_trans hn aleph1In_mem_aleph2In))

end TopologyByExample.Forcing.CaptureSymmetry
