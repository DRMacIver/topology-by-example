/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Twist
public import TopologyByExample.Forcing.UniformisingRows.CodedClass
import TopologyByExample.Forcing.LindelofCones.Syntax
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.QSetIteration.Class
import all TopologyByExample.Forcing.UniformisingRows.CodedClass

/-!
# Coded posets whose product with a fixed poset is ccc

Let `H` be a set of relations on `ω₁`. We consider bounded preorders on `ω₁` whose compatibility
relation is the preimage of a member of `H` under some function, and whose product with a fixed
poset is ccc. With a parameter we also allow relations which settle all questions in a given set.
This class of relations is given by a formula, and it passes to smaller models.

* `CompatCoded`: a function codes compatibility by a member of `H`.
* `ProductThin`: the chain condition for the product, written for relations.
* `ProductNice`: the class.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The function `e` codes compatibility in the relation `R` on `W` by a member of `H`. -/
structure CompatCoded (H W R e : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc W W e
  compat : ∃ r ∈ H, ∀ ξ ∈ W, ∀ η ∈ W, Joined W R ξ η ↔
    ∃ a ∈ W, ∃ b ∈ W, ZFSet.pair ξ a ∈ e ∧ ZFSet.pair η b ∈ e ∧ ZFSet.pair a b ∈ r

/-- The pairs `x` and `y` have a common lower bound in the product of the relation `R` on `W` and
the relation `L` on `P`. -/
@[expose] def PairsMeet (W R P L x y : ZFSet.{u}) : Prop :=
  ∃ ρ ∈ W, ∃ t ∈ P, ∃ ξ ∈ W, ∃ η ∈ W, ∃ a ∈ P, ∃ b ∈ P, x = ZFSet.pair ξ a ∧ y = ZFSet.pair η b ∧
    ZFSet.pair ρ ξ ∈ R ∧ ZFSet.pair ρ η ∈ R ∧ ZFSet.pair t a ∈ L ∧ ZFSet.pair t b ∈ L

/-- No antichain of the product of the relations `R` on `W` and `L` on `P` which belongs to `N`
contains the values of an injection of `W` in `N`. -/
@[expose] def ProductThin (N : Set ZFSet.{u}) (W R P L : ZFSet.{u}) : Prop :=
  ∀ A ∈ N, (∀ x ∈ A, ∃ ξ ∈ W, ∃ a ∈ P, x = ZFSet.pair ξ a) →
    (∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ PairsMeet W R P L x y) → ∀ f ∈ N, ¬ IsInjection W A f

/-- The property passes to smaller models. -/
theorem ProductThin.anti {W R P L : ZFSet.{u}} {N N' : Set ZFSet.{u}} (hN : N ⊆ N')
    (h : ProductThin N' W R P L) : ProductThin N W R P L :=
  fun A hA h1 h2 f hf ↦ h A (hN hA) h1 h2 f (hN hf)

/-- The property is the countable chain condition for the product. -/
theorem productThin_iff {N : Set ZFSet.{u}} [TransitiveModel N] {Q T : ForcingPoset N}
    (hQ : Q.P = aleph1In N) :
    ProductThin N (aleph1In N) Q.le T.P T.le ↔ HasCCC N (b3ProdPoset Q T) := by
  have hm {x y : ZFSet.{u}} (hx : x ∈ (b3ProdPoset Q T).P) (hy : y ∈ (b3ProdPoset Q T).P) :
      PairsMeet (aleph1In N) Q.le T.P T.le x y ↔ (b3ProdPoset Q T).Compat x y := by
    obtain ⟨ξ, hξ, a, ha, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨η, hη, b, hb, rfl⟩ := ZFSet.mem_prod.mp hy
    rw [b3ProdPoset_compat_iff hξ ha hη hb]
    constructor
    · rintro ⟨ρ, hρ, t, ht, ξ', -, η', -, a', -, b', -, h1, h2, h3, h4, h5, h6⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact ⟨⟨ρ, hQ ▸ hρ, h3, h4⟩, t, ht, h5, h6⟩
    · rintro ⟨⟨ρ, hρ, h3, h4⟩, t, ht, h5, h6⟩
      exact ⟨ρ, hQ ▸ hρ, t, ht, ξ, hQ ▸ hξ, η, hQ ▸ hη, a, ha, b, hb, rfl, rfl, h3, h4, h5, h6⟩
  constructor
  · intro h A hA hanti
    by_contra hu
    obtain ⟨f, hf, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hu
    refine h A hA (fun x hx ↦ ?_) (fun x hx y hy hne hxy ↦ hanti.2 x hx y hy hne
      ((hm (hanti.1 hx) (hanti.1 hy)).mp hxy)) f hf hfi
    obtain ⟨ξ, hξ, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 hx)
    exact ⟨ξ, hQ ▸ hξ, a, ha, rfl⟩
  · intro h A hA h1 h2 f hf hfi
    have hAP : A ⊆ (b3ProdPoset Q T).P := fun x hx ↦ by
      obtain ⟨ξ, hξ, a, ha, rfl⟩ := h1 x hx
      exact ZFSet.pair_mem_prod.mpr ⟨hQ ▸ hξ, ha⟩
    exact not_isCountableIn_aleph1In (isCountableIn_of_hasInjectionIn aleph1In_mem hA ⟨f, hf, hfi⟩
      (h A hA ⟨hAP, fun x hx y hy hne hxy ↦ h2 x hx y hy hne
        ((hm (hAP hx) (hAP hy)).mpr hxy)⟩))

/-- The class of relations `R` with witness `e`. The parameter `s` says whether relations which
settle all questions in `I` are allowed. -/
@[expose] def ProductNice (H P L I : ZFSet.{u}) (s : Prop) (N : Set ZFSet.{u}) (W R e : ZFSet.{u}) :
    Prop :=
  BoundedPreorder N W R ∧ ProductThin N W R P L ∧ (CompatCoded H W R e ∨ (s ∧ Settles N W I R))

/-- The class passes to smaller models. -/
theorem ProductNice.anti {H P L I W R e : ZFSet.{u}} {s : Prop} {N N' : Set ZFSet.{u}}
    (hN : N ⊆ N') (h : ProductNice H P L I s N' W R e) : ProductNice H P L I s N W R e :=
  ⟨⟨h.1.refl, h.1.top, h.1.trans, fun A hA ↦ h.1.bounded A (hN hA)⟩, h.2.1.anti hN,
    h.2.2.imp id fun ⟨hs, h⟩ ↦ ⟨hs, fun E hE ↦ h E (hN hE)⟩⟩

/-- The parameters of the class as one set. -/
noncomputable def productParam (H P L I W : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair H (ZFSet.pair I (ZFSet.pair (ZFSet.prod W I) (ZFSet.pair P (ZFSet.pair L ∅))))

/-- The parameters belong to a model if they do so one by one. -/
theorem productParam_mem {N : Set ZFSet.{u}} [TransitiveModel N] {H P L I W : ZFSet.{u}}
    (hH : H ∈ N) (hP : P ∈ N) (hL : L ∈ N) (hI : I ∈ N) (hW : W ∈ N) :
    productParam H P L I W ∈ N :=
  pair_mem hH (pair_mem hI (pair_mem (prod_mem hW hI) (pair_mem hP (pair_mem hL (empty_mem N)))))

private theorem pureDelta0_compat (e R W H : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    CompatCoded (ρ H) (ρ W) (ρ R) (ρ e)) :=
  ((PureDelta0.isFunc W W e).and (PureDelta0.bex H (PureDelta0.ball (W + 1)
    (PureDelta0.ball (W + 2) ((PureDelta0.bex (W + 3) ((PureDelta0.pair_mem 0 2 (R + 4)).and
      (PureDelta0.pair_mem 0 1 (R + 4)))).iff (PureDelta0.bex (W + 3) (PureDelta0.bex (W + 4)
        ((PureDelta0.pair_mem 3 1 (e + 5)).and ((PureDelta0.pair_mem 2 0 (e + 5)).and
          (PureDelta0.pair_mem 1 0 4)))))))))).of_iff
            fun _ ↦ ⟨fun h ↦ ⟨h.1, h.2⟩, fun h ↦ ⟨h.func, h.compat⟩⟩

private theorem pureDelta0_meets (W R P L x y : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    PairsMeet (ρ W) (ρ R) (ρ P) (ρ L) (ρ x) (ρ y)) :=
  PureDelta0.bex W (PureDelta0.bex (P + 1) (PureDelta0.bex (W + 2) (PureDelta0.bex (W + 3)
    (PureDelta0.bex (P + 4) (PureDelta0.bex (P + 5) ((PureDelta0.isPair 3 1 (x + 6)).and
      ((PureDelta0.isPair 2 0 (y + 6)).and ((PureDelta0.pair_mem 5 3 (R + 6)).and
        ((PureDelta0.pair_mem 5 2 (R + 6)).and ((PureDelta0.pair_mem 4 1 (L + 6)).and
          (PureDelta0.pair_mem 4 0 (L + 6))))))))))))

private theorem pureFormula_thin (W R P L : ℕ) :
    PureFormula (fun N : Set ZFSet.{u} ↦ fun ρ ↦ ProductThin N (ρ W) (ρ R) (ρ P) (ρ L)) :=
  PureFormula.all (((PureDelta0.ball 0 (PureDelta0.bex (W + 2) (PureDelta0.bex (P + 3)
    (PureDelta0.isPair 1 0 2)))).toPureFormula).imp (((PureDelta0.ball 0 (PureDelta0.ball 1
      ((PureDelta0.eq 1 0).not.imp (pureDelta0_meets (W + 3) (R + 3) (P + 3) (L + 3) 1 0).not)
        )).toPureFormula).imp (PureFormula.all
          ((PureDelta0.isInjection (W + 2) 1 0).not.toPureFormula))))

/-- The class is given by a formula. -/
theorem exists_productNice_formula (s : Prop) :
    ∃ Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Ψ ∧
      ∀ (H P L I W R e : ZFSet.{u}) (N : Set ZFSet.{u}),
        Ψ N (envCons e (FSBook.env R W (productParam H P L I W))) ↔
          ProductNice H P L I s N W R e := by
  -- `∅, L, _, P, _, W × I, _, I, _, H, e, R, W`
  have h1 := pureFormula_preorder.{u}.reindex (fun | 0 => 11 | 3 => 12 | _ => 0)
  have h2 := (pureDelta0_compat.{u} 10 11 12 9).toPureFormula
  have h3 := (pureFormula_prop.{u} s).and (pureFormula_settles.{u}.reindex
    (fun | 0 => 11 | 3 => 12 | 7 => 7 | 10 => 5 | _ => 0))
  have h4 := pureFormula_thin.{u} 12 11 3 1
  refine ⟨_, .bex_pair 3 (.bex_pair 0 (.bex_pair 0 (.bex_pair 0 (.bex_pair 0
    (h1.and (h4.and (h2.or h3))))))), fun H P L I W R e N ↦ ?_⟩
  constructor
  · rintro ⟨_, _, h1, _, _, h2, _, _, h3, _, _, h4, _, _, h5, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h5
    exact ⟨⟨h.1.1, h.1.2.1, h.1.2.2.1, h.1.2.2.2⟩, h.2⟩
  · intro h
    exact ⟨_, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl,
      ⟨h.1.refl, h.1.top, h.1.trans, h.1.bounded⟩, h.2⟩

end TopologyByExample.Forcing
