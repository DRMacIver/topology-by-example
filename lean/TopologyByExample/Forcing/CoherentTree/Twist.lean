/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.ProductChain
public import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# Coding the product with a fixed poset by relations on ℵ₁

Fix a poset `T` of size at most ℵ₁ and a surjection from ω₁ onto `ω₁ × T`. A preorder `R` on ω₁ and
the order of `T` together give a preorder on ω₁, the twist of `R`, which has an uncountable
antichain if and only if the product of `R` and `T` has one. The twist is computed by a function
which belongs to the ground model, and so it can be applied to names.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

/-- A poset of a model, considered in a larger model. -/
@[expose] def _root_.TopologyByExample.Forcing.ForcingPoset.lift {M N : Set ZFSet.{u}}
    [TransitiveModel M] [TransitiveModel N] (T : ForcingPoset M) (h : M ⊆ N) : ForcingPoset N where
  P := T.P
  le := T.le
  one := T.one
  P_mem := h T.P_mem
  le_mem := h T.le_mem
  one_mem := h T.one_mem
  one_mem_P := T.one_mem_P
  le_subset := T.le_subset
  le_refl := T.le_refl
  le_trans := T.le_trans
  le_one := T.le_one

/-- The relation `R` on `W` has no uncountable antichain in `N`. -/
@[expose] def RelThin (N : Set ZFSet.{u}) [TransitiveModel N] (W R : ZFSet.{u}) : Prop :=
  ∀ A ∈ N, A ⊆ W → (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ W,
    ¬ (ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R)) → IsCountableIn N A

section Transfer

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] {W R Φ : ZFSet.{u}}

/-- A map from `W` to a poset without uncountable antichains, such that elements with compatible
values are compatible for `R`, shows that `R` has no uncountable antichain. -/
theorem relThin_of_thinIn {Q : ForcingPoset M} (hQ : ThinIn N Q) (hP : Q.P ∈ N) (hΦ : Φ ∈ N)
    (hf : ZFSet.IsFunc W Q.P Φ)
    (h : ∀ ξ ∈ W, ∀ η ∈ W, ∀ p q, ZFSet.pair ξ p ∈ Φ → ZFSet.pair η q ∈ Φ → Q.Compat p q →
      ∃ ζ ∈ W, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R) : RelThin N W R := by
  intro A hA hAW hanti
  have hB : ZFSet.sep (fun q ↦ ∃ ξ ∈ A, ZFSet.pair ξ q ∈ Φ) Q.P ∈ N :=
    sep_mem_of_definable ((Delta0Pred.bex_const trans hA
      (Delta0Pred.pair_mem_const trans nonempty hΦ 0 1)).toDefinable.of_iff fun _ _ ↦ Iff.rfl) hP
  have key {ξ η p q} (hξ : ξ ∈ A) (hη : η ∈ A) (hp : ZFSet.pair ξ p ∈ Φ)
      (hq : ZFSet.pair η q ∈ Φ) (hc : Q.Compat p q) : ξ = η := by
    by_contra hne
    obtain ⟨ζ, hζ, h1⟩ := h ξ (hAW hξ) η (hAW hη) p q hp hq hc
    exact hanti ξ hξ η hη hne ζ hζ h1
  refine SouslinPair.countable_of_relation (R := fun ξ q ↦ ZFSet.pair ξ q ∈ Φ) hA hB
    (hQ _ hB ZFSet.sep_subset fun p hp q hq hne hc ↦ hne ?_)
    ((Delta0Pred.pair_mem_const trans nonempty hΦ 0 1).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
    (fun ξ hξ ↦ ?_) fun ξ hξ η hη q hq h1 h2 ↦ ?_
  · obtain ⟨-, ξ, hξ, h1⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨-, η, hη, h2⟩ := ZFSet.mem_sep.mp hq
    obtain rfl := key hξ hη h1 h2 hc
    exact (isFunction_of_isFunc hf).2 _ _ _ h1 h2
  · obtain ⟨q, hq, -⟩ := hf.2 ξ (hAW hξ)
    exact ⟨q, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hf.1 hq)).2, ξ, hξ, hq⟩, hq⟩
  · have hqP := (ZFSet.mem_sep.mp hq).1
    exact key hξ hη h1 h2 ⟨q, hqP, Q.le_refl q hqP, Q.le_refl q hqP⟩

/-- A map from `W` onto a poset, such that elements which are compatible for `R` have compatible
values, shows that the poset has no uncountable antichain if `R` has none. -/
theorem thinIn_of_relThin {Q : ForcingPoset M} (hR : RelThin N W R) (hW : W ∈ N) (hΦ : Φ ∈ N)
    (hf : ZFSet.IsFunc W Q.P Φ) (hs : ∀ q ∈ Q.P, ∃ ξ ∈ W, ZFSet.pair ξ q ∈ Φ)
    (h : ∀ ζ ∈ W, ∀ ξ ∈ W, ∀ η ∈ W, ∀ p q, ZFSet.pair ξ p ∈ Φ → ZFSet.pair η q ∈ Φ →
      ZFSet.pair ζ ξ ∈ R → ZFSet.pair ζ η ∈ R → Q.Compat p q) : ThinIn N Q := by
  intro A hA hAQ hanti
  obtain ⟨F, hF, hFf, hFΦ⟩ := exists_selector_of_definable hA hW
    (P := fun a ξ ↦ ZFSet.pair ξ a ∈ Φ)
    ((Delta0Pred.pair_mem_const trans nonempty hΦ 1 0).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
    fun a ha ↦ hs a (hAQ ha)
  have hFn := isFunction_of_isFunc hFf
  have hB : ZFSet.sep (fun ξ ↦ ∃ a ∈ A, ZFSet.pair a ξ ∈ F) W ∈ N :=
    sep_mem_of_definable ((Delta0Pred.bex_const trans hA
      (Delta0Pred.pair_mem_const trans nonempty hF 0 1)).toDefinable.of_iff fun _ _ ↦ Iff.rfl) hW
  have hv {a ξ} (ha : a ∈ A) (h : ZFSet.pair a ξ ∈ F) : ZFSet.pair ξ a ∈ Φ := by
    have := hFΦ a ha
    rwa [apply_eq_of_mem hFn h] at this
  refine SouslinPair.countable_of_relation (R := fun a ξ ↦ ZFSet.pair a ξ ∈ F) hA hB
    (hR _ hB ZFSet.sep_subset fun ξ hξ η hη hne ζ hζ h1 ↦ ?_)
    ((Delta0Pred.pair_mem_const trans nonempty hF 0 1).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
    (fun a ha ↦ ?_) fun a ha b hb ξ _ h1 h2 ↦ ?_
  · obtain ⟨hξW, a, ha, hξ⟩ := ZFSet.mem_sep.mp hξ
    obtain ⟨hηW, b, hb, hη⟩ := ZFSet.mem_sep.mp hη
    refine hanti a ha b hb (fun he ↦ hne ?_)
      (h ζ hζ ξ hξW η hηW a b (hv ha hξ) (hv hb hη) h1.1 h1.2)
    subst he
    exact hFn.2 _ _ _ hξ hη
  · obtain ⟨ξ, hξ, -⟩ := hFf.2 a ha
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hFf.1 hξ)).2, a, ha, hξ⟩, hξ⟩
  · exact (isFunction_of_isFunc hf).2 _ _ _ (hv ha h1) (hv hb h2)

end Transfer

variable {M : Set ZFSet.{u}} [TransitiveModel M] {T : ForcingPoset M} {θ Λ : ZFSet.{u}}
  {f g : ZFSet.{u} → ZFSet.{u}}

/-- `θ` codes a surjection `ξ ↦ (f ξ, g ξ)` from ω₁ onto `ω₁ × T`, and `Λ` maps `(ξ, η)` to
`(f ξ, f η)` if `g ξ` is below `g η`, and is undefined at `(ξ, η)` otherwise. -/
structure IsCode (T : ForcingPoset M) (θ Λ : ZFSet.{u}) (f g : ZFSet.{u} → ZFSet.{u}) : Prop where
  /-- The surjection belongs to the model. -/
  mem : θ ∈ M
  /-- The partial function belongs to the model. -/
  mem' : Λ ∈ M
  /-- The surjection is a function. -/
  isFunc : ZFSet.IsFunc (aleph1In M) (ZFSet.prod (aleph1In M) T.P) θ
  /-- The first coordinates. -/
  fst : ∀ ξ ∈ aleph1In M, f ξ ∈ aleph1In M
  /-- The second coordinates. -/
  snd : ∀ ξ ∈ aleph1In M, g ξ ∈ T.P
  /-- The least element is mapped to the largest condition. -/
  fst_empty : f ∅ = ∅
  /-- The least element is mapped to the largest condition. -/
  snd_empty : g ∅ = T.one
  /-- The map is surjective. -/
  surj : ∀ a ∈ aleph1In M, ∀ s ∈ T.P, ∃ ξ ∈ aleph1In M, f ξ = a ∧ g ξ = s
  /-- The values of the surjection. -/
  graph : ∀ ξ ∈ aleph1In M, ∀ x, ZFSet.pair ξ x ∈ θ ↔ x = ZFSet.pair (f ξ) (g ξ)
  /-- The values of the partial function. -/
  twist : ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ∀ w, ZFSet.pair (ZFSet.pair ξ η) w ∈ Λ ↔
    w = ZFSet.pair (f ξ) (f η) ∧ T.Le (g ξ) (g η)

/-- The set `W` with all pairs related and the largest element `∅`. -/
private def fullPoset (W : ZFSet.{u}) (hW : W ∈ M) (h0 : ∅ ∈ W) : ForcingPoset M where
  P := W
  le := ZFSet.prod W W
  one := ∅
  P_mem := hW
  le_mem := prod_mem hW hW
  one_mem := empty_mem M
  one_mem_P := h0
  le_subset _ h := h
  le_refl _ hp := ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩
  le_trans _ _ _ h h' := ZFSet.pair_mem_prod.mpr
    ⟨(ZFSet.pair_mem_prod.mp h).1, (ZFSet.pair_mem_prod.mp h').2⟩
  le_one _ hp := ZFSet.pair_mem_prod.mpr ⟨hp, h0⟩

/-- Every poset of size at most ℵ₁ has a code. -/
theorem exists_isCode (T : ForcingPoset M) (hT : HasInjectionIn M T.P (aleph1In M)) :
    ∃ θ Λ f g, IsCode T θ Λ f g := by
  have h1 := aleph1In_mem (M := M)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  let P := b3ProdPoset (fullPoset (aleph1In M) h1 h0) T
  obtain ⟨θ, hθ, hf, he, hs⟩ := b3_transfer_sc_surj P (hasInjectionIn_trans
    (prod_mem h1 T.P_mem) (prod_mem h1 h1) h1
    (hasInjectionIn_prod_map h1 T.P_mem h1 h1 (hasInjectionIn_of_subset h1 fun _ h ↦ h) hT)
    (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In))
  have hv (ξ) (hξ : ξ ∈ aleph1In M) : ∃ a ∈ aleph1In M, ∃ s ∈ T.P, apply θ ξ = ZFSet.pair a s :=
    ZFSet.mem_prod.mp (apply_mem_codomain hf hξ)
  choose! f hf1 g hg1 hfg using hv
  have hgr (ξ) (hξ : ξ ∈ aleph1In M) (x) : ZFSet.pair ξ x ∈ θ ↔ x = ZFSet.pair (f ξ) (g ξ) := by
    rw [← hfg ξ hξ]
    refine ⟨fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc hf) h).symm, ?_⟩
    rintro rfl
    exact pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hξ)
  have h00 : ZFSet.pair (f ∅) (g ∅) = ZFSet.pair ∅ T.one := (hfg ∅ h0).symm.trans he
  let L (z w : ZFSet.{u}) := ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ a ∈ aleph1In M,
    ∃ b ∈ aleph1In M, ∃ s ∈ T.P, ∃ t ∈ T.P, z = ZFSet.pair ξ η ∧ w = ZFSet.pair a b ∧
      (∃ x ∈ ZFSet.prod (aleph1In M) T.P, x = ZFSet.pair a s ∧ ZFSet.pair ξ x ∈ θ) ∧
      (∃ x ∈ ZFSet.prod (aleph1In M) T.P, x = ZFSet.pair b t ∧ ZFSet.pair η x ∈ θ) ∧
      ZFSet.pair s t ∈ T.le
  have hL : Definable2 M L := by
    refine (Delta0Pred.bex_const trans h1 (Delta0Pred.bex_const trans h1
      (Delta0Pred.bex_const trans h1 (Delta0Pred.bex_const trans h1
      (Delta0Pred.bex_const trans T.P_mem (Delta0Pred.bex_const trans T.P_mem
      ((Delta0Pred.isPair trans nonempty 5 4 6).and ((Delta0Pred.isPair trans nonempty 3 2 7).and
      ((Delta0Pred.bex_const trans (prod_mem h1 T.P_mem)
        ((Delta0Pred.isPair trans nonempty 4 2 0).and
          (Delta0Pred.pair_mem_const trans nonempty hθ 6 0))).and
      ((Delta0Pred.bex_const trans (prod_mem h1 T.P_mem)
        ((Delta0Pred.isPair trans nonempty 3 1 0).and
          (Delta0Pred.pair_mem_const trans nonempty hθ 5 0))).and
      (Delta0Pred.pair_mem_const trans nonempty T.le_mem 1 0))))))))))).toDefinable.of_iff
        fun _ _ ↦ Iff.rfl
  refine ⟨θ, _, f, g, hθ, pairSep_mem hL (prod_mem h1 h1) (prod_mem h1 h1), hf, hf1, hg1,
    (ZFSet.pair_inj.mp h00).1, (ZFSet.pair_inj.mp h00).2, fun a ha s hs' ↦ ?_, hgr,
    fun ξ hξ η hη w ↦ ?_⟩
  · obtain ⟨ξ, hξ, h⟩ := hs (ZFSet.pair a s) (ZFSet.pair_mem_prod.mpr ⟨ha, hs'⟩)
    have := ZFSet.pair_inj.mp ((hfg ξ hξ).symm.trans h)
    exact ⟨ξ, hξ, this.1, this.2⟩
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, -, _, -, he, ξ', hξ', η', hη', a, ha, b, hb, s, hs, t, ht, e₁, e₂,
      ⟨_, -, rfl, h1⟩, ⟨_, -, rfl, h2⟩, hst⟩
    obtain ⟨e₃, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (e₃.trans e₁)
    rw [e₂]
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hgr _ hξ' _).mp h1)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hgr _ hη' _).mp h2)
    exact ⟨rfl, hst⟩
  · rintro ⟨rfl, hst⟩
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, _, ZFSet.pair_mem_prod.mpr ⟨hf1 ξ hξ, hf1 η hη⟩,
      rfl, ξ, hξ, η, hη, _, hf1 ξ hξ, _, hf1 η hη, _, hg1 ξ hξ, _, hg1 η hη, rfl, rfl,
      ⟨_, ZFSet.pair_mem_prod.mpr ⟨hf1 ξ hξ, hg1 ξ hξ⟩, rfl, (hgr ξ hξ _).mpr rfl⟩,
      ⟨_, ZFSet.pair_mem_prod.mpr ⟨hf1 η hη, hg1 η hη⟩, rfl, (hgr η hη _).mpr rfl⟩, hst⟩

/-- The twist of the relation `R` on `W` by the partial function `Λ`. -/
def twistRel (W Λ R : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ w ∈ R, ZFSet.pair z w ∈ Λ) (ZFSet.prod W W)

namespace IsCode

variable (hC : IsCode T θ Λ f g)

include hC

/-- Two elements are related by the twist if their coordinates are related. -/
theorem mem_twistRel {R ξ η : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) (hη : η ∈ aleph1In M) :
    ZFSet.pair ξ η ∈ twistRel (aleph1In M) Λ R ↔
      ZFSet.pair (f ξ) (f η) ∈ R ∧ T.Le (g ξ) (g η) := by
  rw [twistRel, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨-, w, hw, h⟩
    obtain ⟨rfl, h'⟩ := (hC.twist ξ hξ η hη w).mp h
    exact ⟨hw, h'⟩
  · exact fun ⟨h, h'⟩ ↦ ⟨⟨hξ, hη⟩, _, h, (hC.twist ξ hξ η hη _).mpr ⟨rfl, h'⟩⟩

/-- The twist of a preorder with the largest element `∅` is such a preorder. -/
theorem twistRel_preorder {R : ZFSet.{u}} (h1 : ∀ ξ ∈ aleph1In M, ZFSet.pair ξ ξ ∈ R)
    (h2 : ∀ ξ ∈ aleph1In M, ZFSet.pair ξ ∅ ∈ R)
    (h3 : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R) :
    (∀ ξ ∈ aleph1In M, ZFSet.pair ξ ξ ∈ twistRel (aleph1In M) Λ R) ∧
    (∀ ξ ∈ aleph1In M, ZFSet.pair ξ ∅ ∈ twistRel (aleph1In M) Λ R) ∧
    ∀ ξ η ζ, ZFSet.pair ξ η ∈ twistRel (aleph1In M) Λ R →
      ZFSet.pair η ζ ∈ twistRel (aleph1In M) Λ R → ZFSet.pair ξ ζ ∈ twistRel (aleph1In M) Λ R := by
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  refine ⟨fun ξ hξ ↦ (hC.mem_twistRel hξ hξ).mpr ⟨h1 _ (hC.fst ξ hξ), T.le_refl _ (hC.snd ξ hξ)⟩,
    fun ξ hξ ↦ (hC.mem_twistRel hξ h0).mpr ?_, fun ξ η ζ h h' ↦ ?_⟩
  · rw [hC.fst_empty, hC.snd_empty]
    exact ⟨h2 _ (hC.fst ξ hξ), T.le_one _ (hC.snd ξ hξ)⟩
  · obtain ⟨hξ, hη⟩ := ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h).1
    obtain ⟨-, hζ⟩ := ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h').1
    have h := (hC.mem_twistRel hξ hη).mp h
    have h' := (hC.mem_twistRel hη hζ).mp h'
    exact (hC.mem_twistRel hξ hζ).mpr ⟨h3 _ _ _ h.1 h'.1, T.le_trans h.2 h'.2⟩

section Extension

variable {N : Set ZFSet.{u}} [TransitiveModel N] (hMN : M ⊆ N) {Q : ForcingPoset N}
  {R φ : ZFSet.{u}}

private theorem exists_map (hφ : φ ∈ N) (hf : ZFSet.IsFunc (aleph1In M) Q.P φ) :
    ∃ Φ ∈ N, ZFSet.IsFunc (aleph1In M) (b3ProdPoset Q (T.lift hMN)).P Φ ∧
      ∀ ξ ∈ aleph1In M, ∀ x, ZFSet.pair ξ x ∈ Φ ↔ x = ZFSet.pair (apply φ (f ξ)) (g ξ) := by
  have h1 := hMN (aleph1In_mem (M := M))
  have hT := hMN T.P_mem
  let L (ξ x : ZFSet.{u}) := ∃ a ∈ aleph1In M, ∃ q ∈ Q.P, ∃ s ∈ T.P, x = ZFSet.pair q s ∧
    (∃ y ∈ ZFSet.prod (aleph1In M) T.P, y = ZFSet.pair a s ∧ ZFSet.pair ξ y ∈ θ) ∧
      ZFSet.pair a q ∈ φ
  have hL : Definable2 N L := by
    refine (Delta0Pred.bex_const trans h1 (Delta0Pred.bex_const trans Q.P_mem
      (Delta0Pred.bex_const trans hT ((Delta0Pred.isPair trans nonempty 1 0 4).and
      ((Delta0Pred.bex_const trans (prod_mem h1 hT) ((Delta0Pred.isPair trans nonempty 3 1 0).and
        (Delta0Pred.pair_mem_const trans nonempty (hMN hC.mem) 4 0))).and
      (Delta0Pred.pair_mem_const trans nonempty hφ 2 1)))))).toDefinable.of_iff fun _ _ ↦ Iff.rfl
  have hfn := isFunction_of_isFunc hf
  have hg (ξ) (hξ : ξ ∈ aleph1In M) (x) :
      ZFSet.pair ξ x ∈ ZFSet.pairSep L (aleph1In M) (ZFSet.prod Q.P T.P) ↔
        x = ZFSet.pair (apply φ (f ξ)) (g ξ) := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨_, -, _, -, he, a, ha, q, hq, s, hs, rfl, ⟨_, -, rfl, h⟩, h'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hC.graph ξ hξ _).mp h)
      rw [apply_eq_of_mem hfn h']
    · rintro rfl
      have ha := hC.fst ξ hξ
      have hs := hC.snd ξ hξ
      have hq := apply_mem_codomain hf ha
      exact ⟨ξ, hξ, _, ZFSet.pair_mem_prod.mpr ⟨hq, hs⟩, rfl, _, ha, _, hq, _, hs, rfl,
        ⟨_, ZFSet.pair_mem_prod.mpr ⟨ha, hs⟩, rfl, (hC.graph ξ hξ _).mpr rfl⟩,
        pair_apply_mem hfn ((dom_eq_of_isFunc hf).symm ▸ ha)⟩
  refine ⟨_, pairSep_mem hL h1 (prod_mem Q.P_mem hT), ⟨fun z hz ↦ ?_, fun ξ hξ ↦
    ⟨_, (hg ξ hξ _).mpr rfl, fun y hy ↦ (hg ξ hξ y).mp hy⟩⟩, hg⟩
  obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩

variable (hφ : φ ∈ N) (hf : ZFSet.IsFunc (aleph1In M) Q.P φ)
  (hs : ∀ q ∈ Q.P, ∃ ξ ∈ aleph1In M, apply φ ξ = q)
  (hR : ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
    ZFSet.pair ξ η ∈ R ↔ Q.Le (apply φ ξ) (apply φ η))

include hφ hf hs hR

/-- If the product of `Q` and `T` is ccc, and `R` is isomorphic to `Q`, then the twist of `R` has
no uncountable antichain. -/
theorem relThin_twistRel (h : HasCCC N (b3ProdPoset Q (T.lift hMN))) :
    RelThin N (aleph1In M) (twistRel (aleph1In M) Λ R) := by
  obtain ⟨Φ, hΦ, hΦf, hv⟩ := hC.exists_map hMN hφ hf
  refine relThin_of_thinIn (fun A hA hAP ha ↦ h A hA ⟨hAP, ha⟩) (ForcingPoset.P_mem _) hΦ hΦf ?_
  intro ξ hξ η hη p q hp hq hc
  obtain rfl := (hv ξ hξ p).mp hp
  obtain rfl := (hv η hη q).mp hq
  obtain ⟨⟨r, hr, h1, h2⟩, t, ht, h3, h4⟩ := (b3ProdPoset_compat_iff
    (apply_mem_codomain hf (hC.fst ξ hξ)) (hC.snd ξ hξ) (apply_mem_codomain hf (hC.fst η hη))
      (hC.snd η hη)).mp hc
  obtain ⟨a, ha, rfl⟩ := hs r hr
  obtain ⟨ζ, hζ, rfl, rfl⟩ := hC.surj a ha t ht
  exact ⟨ζ, hζ, (hC.mem_twistRel hζ hξ).mpr ⟨(hR _ ha _ (hC.fst ξ hξ)).mpr h1, h3⟩,
    (hC.mem_twistRel hζ hη).mpr ⟨(hR _ ha _ (hC.fst η hη)).mpr h2, h4⟩⟩

/-- If the twist of `R` has no uncountable antichain, and `R` is isomorphic to `Q`, then the
product of `Q` and `T` is ccc. -/
theorem prod_hasCCC (h : RelThin N (aleph1In M) (twistRel (aleph1In M) Λ R)) :
    HasCCC N (b3ProdPoset Q (T.lift hMN)) := by
  obtain ⟨Φ, hΦ, hΦf, hv⟩ := hC.exists_map hMN hφ hf
  have := thinIn_of_relThin (Q := b3ProdPoset Q (T.lift hMN)) h (hMN aleph1In_mem) hΦ hΦf
    (fun x hx ↦ ?_) fun ζ hζ ξ hξ η hη p q hp hq h1 h2 ↦ ?_
  · exact fun A hA ha ↦ this A hA ha.1 ha.2
  · obtain ⟨q, hq, s, hs', rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨a, ha, rfl⟩ := hs q hq
    obtain ⟨ξ, hξ, rfl, rfl⟩ := hC.surj a ha s hs'
    exact ⟨ξ, hξ, (hv ξ hξ _).mpr rfl⟩
  · obtain rfl := (hv ξ hξ p).mp hp
    obtain rfl := (hv η hη q).mp hq
    have h1 := (hC.mem_twistRel hζ hξ).mp h1
    have h2 := (hC.mem_twistRel hζ hη).mp h2
    have ha := hC.fst ζ hζ
    exact (b3ProdPoset_compat_iff (apply_mem_codomain hf (hC.fst ξ hξ)) (hC.snd ξ hξ)
      (apply_mem_codomain hf (hC.fst η hη)) (hC.snd η hη)).mpr
      ⟨⟨_, apply_mem_codomain hf ha, (hR _ ha _ (hC.fst ξ hξ)).mp h1.1,
        (hR _ ha _ (hC.fst η hη)).mp h2.1⟩, g ζ, hC.snd ζ hζ, h1.2, h2.2⟩

end Extension

/-- The twist of the full relation has no uncountable antichain if `T` has none. -/
theorem relThin_twistRel_prod {N : Set ZFSet.{u}} [TransitiveModel N] (hMN : M ⊆ N)
    (h : ThinIn N T) :
    RelThin N (aleph1In M) (twistRel (aleph1In M) Λ (ZFSet.prod (aleph1In M) (aleph1In M))) := by
  have h1 := hMN (aleph1In_mem (M := M))
  have hT := hMN T.P_mem
  let L (ξ s : ZFSet.{u}) := ∃ a ∈ aleph1In M, ∃ y ∈ ZFSet.prod (aleph1In M) T.P,
    y = ZFSet.pair a s ∧ ZFSet.pair ξ y ∈ θ
  have hL : Definable2 N L := by
    refine (Delta0Pred.bex_const trans h1 (Delta0Pred.bex_const trans (prod_mem h1 hT)
      ((Delta0Pred.isPair trans nonempty 1 3 0).and
        (Delta0Pred.pair_mem_const trans nonempty (hMN hC.mem) 2 0)))).toDefinable.of_iff
          fun _ _ ↦ Iff.rfl
  have hg (ξ) (hξ : ξ ∈ aleph1In M) (s) :
      ZFSet.pair ξ s ∈ ZFSet.pairSep L (aleph1In M) T.P ↔ s = g ξ := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨_, -, _, -, he, a, ha, _, -, rfl, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact (ZFSet.pair_inj.mp ((hC.graph ξ hξ _).mp h)).2
    · rintro rfl
      exact ⟨ξ, hξ, _, hC.snd ξ hξ, rfl, _, hC.fst ξ hξ, _,
        ZFSet.pair_mem_prod.mpr ⟨hC.fst ξ hξ, hC.snd ξ hξ⟩, rfl, (hC.graph ξ hξ _).mpr rfl⟩
  refine relThin_of_thinIn h hT (pairSep_mem hL h1 hT) ⟨fun z hz ↦ ?_, fun ξ hξ ↦
    ⟨_, (hg ξ hξ _).mpr rfl, fun y hy ↦ (hg ξ hξ y).mp hy⟩⟩ fun ξ hξ η hη p q hp hq hc ↦ ?_
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  obtain rfl := (hg ξ hξ p).mp hp
  obtain rfl := (hg η hη q).mp hq
  obtain ⟨t, ht, h1, h2⟩ := hc
  obtain ⟨ζ, hζ, -, rfl⟩ := hC.surj _ hξ t ht
  exact ⟨ζ, hζ, (hC.mem_twistRel hζ hξ).mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hC.fst ζ hζ, hC.fst ξ hξ⟩, h1⟩, (hC.mem_twistRel hζ hη).mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hC.fst ζ hζ, hC.fst η hη⟩, h2⟩⟩

end IsCode

end TopologyByExample.Forcing.CoherentTree
