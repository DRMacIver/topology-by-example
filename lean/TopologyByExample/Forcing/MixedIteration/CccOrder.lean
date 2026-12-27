/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Pure
public import TopologyByExample.Forcing.QSetIteration.Stage
import TopologyByExample.Forcing.Cardinals.DefinableInjection
import TopologyByExample.Forcing.Definability.PureNotions
import TopologyByExample.Forcing.Iteration.FiniteSupport.SigmaCentred
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Orders on `ω₁` with the countable chain condition

The iterands of a finite support iteration of length `ω₂` are given by relations on `ω₁`. We define
the relations which are preorders with greatest element `∅` and with the countable chain condition
(`Book.IsCccOrder`). This is a first-order property (`Book.cccForm_iff`). The iteration uses its
relation at a stage exactly if this relation has the property in each extension (`Book.good_iff`).
Each ccc poset of size at most `ℵ₁` is the image of such an order (`Book.exists_isCccOrder`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel

variable {M : CTM.{u}}

/-- The relation `R` is a preorder on `O` with greatest element `∅`, and it satisfies the countable
chain condition in `N`. -/
structure IsCccOrder (N : Set ZFSet.{u}) [TransitiveModel N] (O R : ZFSet.{u}) : Prop where
  /-- The relation is reflexive. -/
  refl : ∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R
  /-- The empty set is the greatest element. -/
  top : ∀ ξ ∈ O, ZFSet.pair ξ ∅ ∈ R
  /-- The relation is transitive. -/
  trans : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R
  /-- Sets of pairwise incompatible elements are countable. -/
  ccc : ∀ A ∈ N, A ⊆ O → (∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ ∃ z ∈ O, ZFSet.pair z x ∈ R ∧
    ZFSet.pair z y ∈ R) → IsCountableIn N A

/-- The iteration uses its relation at a stage if and only if this is always a preorder with the
countable chain condition. -/
theorem good_iff (B : Book M) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    B.Good α ↔ ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      IsCccOrder (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hα K) := by
  have hi := B.index_lt hα
  have hF := name_mem (B := B) hα
  have hpre := fsIter_isPreorder_iff M B.mem B.func hi hF
  constructor
  · rintro ⟨h1, h2⟩ K hK
    obtain ⟨a, b, c⟩ := hpre.mp h1 K hK
    exact ⟨a, b, c, fun A hA hAO h ↦ (fsIter_isCCC_iff M B.mem B.func hi hF h1
      (fsIter_hasCCC M B.mem B.func _ hi)).mp h2 K hK A hA ⟨hAO, h⟩⟩
  · intro h
    have h1 := hpre.mpr fun K hK ↦ ⟨(h K hK).refl, (h K hK).top, (h K hK).trans⟩
    exact ⟨h1, (fsIter_isCCC_iff M B.mem B.func hi hF h1
      (fsIter_hasCCC M B.mem B.func _ hi)).mpr fun K hK A hA hAa ↦
        (h K hK).ccc A hA hAa.1 hAa.2⟩

/-- The full relation has the countable chain condition. -/
theorem isCccOrder_full {N : Set ZFSet.{u}} [TransitiveModel N] :
    IsCccOrder N (aleph1In N) (ZFSet.prod (aleph1In N) (aleph1In N)) := by
  have h0 : ∅ ∈ aleph1In N := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  refine ⟨fun ξ h ↦ ZFSet.pair_mem_prod.mpr ⟨h, h⟩, fun ξ h ↦ ZFSet.pair_mem_prod.mpr ⟨h, h0⟩,
    fun ξ η ζ h1 h2 ↦ ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp h1).1,
      (ZFSet.pair_mem_prod.mp h2).2⟩, fun A hA hAO ha ↦ ?_⟩
  refine SouslinPair.countable_of_relation hA omega_mem isCountableIn_omega (R := fun _ n ↦ n = ∅)
    (by zfdef) (fun _ _ ↦ ⟨∅, ZFSet.omega_zero, rfl⟩) fun x hx y hy _ _ _ _ ↦ ?_
  by_contra hne
  exact ha x hx y hy hne ⟨∅, h0, ZFSet.pair_mem_prod.mpr ⟨h0, hAO hx⟩,
    ZFSet.pair_mem_prod.mpr ⟨h0, hAO hy⟩⟩

/-- Each poset with the countable chain condition of size at most `ℵ₁` is the image of an order on
`ω₁` with the countable chain condition. -/
theorem exists_isCccOrder {N : Set ZFSet.{u}} [TransitiveModel N] (Q : ForcingPoset N)
    (hQ : HasInjectionIn N Q.P (aleph1In N)) (hQc : HasCCC N Q) :
    ∃ π ∈ N, ∃ R ∈ N, ZFSet.IsFunc (aleph1In N) Q.P π ∧ apply π ∅ = Q.one ∧
      (∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p) ∧
      R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
      (∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
        ZFSet.pair ξ η ∈ R ↔ Q.Le (apply π ξ) (apply π η)) ∧ IsCccOrder N (aleph1In N) R := by
  have h0 : ∅ ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨π, hπ, hπf, hπ0, hπs⟩ := b3_transfer_sc_surj Q hQ
  obtain ⟨R, hR, hRs, hRπ⟩ := b3_transfer_sc_pullback_le Q hπ hπf
  have hπi := isFunction_of_isFunc hπf
  have hm {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) : apply π ξ ∈ Q.P := apply_mem_codomain hπf hξ
  have hg {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) : ZFSet.pair ξ (apply π ξ) ∈ π :=
    pair_apply_mem hπi ((dom_eq_of_isFunc hπf).symm ▸ hξ)
  refine ⟨π, hπ, R, hR, hπf, hπ0, hπs, hRs, hRπ,
    fun ξ hξ ↦ (hRπ ξ hξ ξ hξ).mpr (Q.le_refl _ (hm hξ)),
    fun ξ hξ ↦ (hRπ ξ hξ ∅ h0).mpr (hπ0.symm ▸ Q.le_one _ (hm hξ)), fun ξ η ζ h1 h2 ↦ ?_,
    fun A hA hAO hAa ↦ ?_⟩
  · obtain ⟨hξ, hη⟩ := ZFSet.pair_mem_prod.mp (hRs h1)
    have hζ := (ZFSet.pair_mem_prod.mp (hRs h2)).2
    exact (hRπ ξ hξ ζ hζ).mpr (Q.le_trans ((hRπ ξ hξ η hη).mp h1) ((hRπ η hη ζ hζ).mp h2))
  -- the images of the members of `A` form an antichain
  let C := ZFSet.sep (fun p ↦ ∃ ξ ∈ A, ZFSet.pair ξ p ∈ π) Q.P
  have hC : C ∈ N := sep_mem_of_definable (by zfdef) Q.P_mem
  refine SouslinPair.countable_of_relation hA hC (hQc C hC ⟨ZFSet.sep_subset, ?_⟩)
    (R := fun ξ p ↦ ZFSet.pair ξ p ∈ π) (by zfdef)
      (fun ξ hξ ↦ ⟨_, ZFSet.mem_sep.mpr ⟨hm (hAO hξ), ξ, hξ, hg (hAO hξ)⟩, hg (hAO hξ)⟩) ?_
  · rintro p hp q hq hne ⟨r, hr, h1, h2⟩
    obtain ⟨-, ξ, hξ, hξp⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨-, η, hη, hηq⟩ := ZFSet.mem_sep.mp hq
    obtain rfl := apply_eq_of_mem hπi hξp
    obtain rfl := apply_eq_of_mem hπi hηq
    obtain ⟨ζ, hζ, rfl⟩ := hπs r hr
    exact hAa ξ hξ η hη (fun h ↦ hne (h ▸ rfl)) ⟨ζ, hζ, (hRπ ζ hζ ξ (hAO hξ)).mpr h1,
      (hRπ ζ hζ η (hAO hη)).mpr h2⟩
  · intro ξ hξ η hη p _ h1 h2
    by_contra hne
    have hr := Q.le_refl _ (hm (hAO hξ))
    refine hAa ξ hξ η hη hne ⟨ξ, hAO hξ, (hRπ _ (hAO hξ) _ (hAO hξ)).mpr hr,
      (hRπ _ (hAO hξ) _ (hAO hη)).mpr ?_⟩
    rwa [apply_eq_of_mem hπi h2, ← apply_eq_of_mem hπi h1]

/-- The first-order form of `IsCccOrder`. -/
@[expose] def CccForm (T : Set ZFSet.{u}) (O R w : ZFSet.{u}) : Prop :=
  ((∀ z ∈ R, ∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) ∧ (∀ x ∈ O, ZFSet.pair x x ∈ R) ∧
    (∃ z ∈ O, (∀ y ∈ z, y ∉ z) ∧ ∀ x ∈ O, ZFSet.pair x z ∈ R) ∧
      ∀ x ∈ O, ∀ y ∈ O, ∀ z ∈ O, ZFSet.pair x y ∈ R → ZFSet.pair y z ∈ R → ZFSet.pair x z ∈ R) ∧
    ∀ A ∈ T, A ⊆ O → (∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ ∃ z ∈ O, ZFSet.pair z x ∈ R ∧
      ZFSet.pair z y ∈ R) → HasInjectionIn T A w

theorem cccForm_def (o r w : ℕ) : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
    CccForm T (ρ o) (ρ r) (ρ w) :=
  ((PureDelta0.ball r (.bex (o + 1) (.bex (o + 2) (.isPair 1 0 2)))).and
    ((PureDelta0.ball o (.pair_mem 0 0 (r + 1))).and
      ((PureDelta0.bex o ((PureDelta0.ball 0 (PureDelta0.mem 0 1).not).and
        (.ball (o + 1) (.pair_mem 0 1 (r + 2))))).and
          (.ball o (.ball (o + 1) (.ball (o + 2) ((PureDelta0.pair_mem 2 1 (r + 3)).imp
            ((PureDelta0.pair_mem 1 0 (r + 3)).imp (.pair_mem 2 0 (r + 3)))))))))).toPureFormula.and
    (.all ((PureDelta0.subset 0 (o + 1)).toPureFormula.imp
      ((PureDelta0.ball 0 (.ball 1 ((PureDelta0.eq 1 0).not.imp (PureDelta0.bex (o + 3)
        ((PureDelta0.pair_mem 0 2 (r + 4)).and (.pair_mem 0 1 (r + 4)))).not))).toPureFormula.imp
          (.hasInjectionIn 0 (w + 1)))))

theorem cccForm_iff {T : Set ZFSet.{u}} [TransitiveModel T] {R : ZFSet.{u}} :
    CccForm T (aleph1In M.carrier) R ZFSet.omega ↔
      R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        IsCccOrder T (aleph1In M.carrier) R := by
  have h0 : ∅ ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  constructor
  · rintro ⟨⟨h1, h2, ⟨z, -, hz, h3⟩, h4⟩, h5⟩
    obtain rfl : z = ∅ := (ZFSet.eq_empty z).mpr fun y hy ↦ hz y hy hy
    have hs : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) :=
      fun z hz ↦ ZFSet.mem_prod.mpr (h1 z hz)
    refine ⟨hs, h2, h3, fun ξ η ζ h h' ↦ ?_, h5⟩
    obtain ⟨m1, m2⟩ := ZFSet.pair_mem_prod.mp (hs h)
    exact h4 ξ m1 η m2 ζ (ZFSet.pair_mem_prod.mp (hs h')).2 h h'
  · rintro ⟨hs, h⟩
    exact ⟨⟨fun z hz ↦ ZFSet.mem_prod.mp (hs hz), h.refl, ⟨∅, h0,
      fun _ hy ↦ (ZFSet.notMem_empty _ hy).elim, h.top⟩, fun x _ y _ z _ ↦ h.trans x y z⟩, h.ccc⟩

end TopologyByExample.Forcing.Book
