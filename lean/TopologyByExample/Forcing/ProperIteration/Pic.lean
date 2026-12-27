/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
import TopologyByExample.Forcing.Submodels.BoundedSeparation

/-!
# Shelah's isomorphism condition on a forcing poset

Let `h : K₁ ≅ K₂` be an isomorphism of countable elementary submodels which fixes the poset `Q`.
The isomorphism condition asks, below every `p ∈ K₁ ∩ Q`, for a `(K₁, Q)`-generic condition `q`
such that everything below both `q` and a condition `a ∈ K₁` is below `h a`. So `q` forces that
`h` maps the part of the generic filter in `K₁` into the generic filter.

The condition implies properness, and it holds for every proper poset all of whose conditions are
hereditarily countable, because `h` then fixes the conditions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

/-- An isomorphism `h ∈ V` between two countable elementary submodels of `H(θ)`. -/
structure IsoPair (V : Set ZFSet.{u}) [TransitiveModel V] (θ K₁ K₂ h : ZFSet.{u}) : Prop where
  /-- The cardinal belongs to the model. -/
  mem : θ ∈ V
  /-- The cardinal is regular. -/
  regular : IsRegularCardinalIn V θ
  /-- The cardinal is above `ω₁`. -/
  large : aleph1In V ∈ θ
  /-- The first submodel. -/
  left : IsCountableElemSubmodel V K₁ (heredCardLtIn V θ)
  /-- The second submodel. -/
  right : IsCountableElemSubmodel V K₂ (heredCardLtIn V θ)
  /-- The isomorphism belongs to the model. -/
  map_mem : h ∈ V
  /-- It is an isomorphism for the membership relation. -/
  iso : IsMemIso K₁ K₂ h

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K₁ K₂ h : ZFSet.{u}}

/-- Every common extension of `q` and a condition `a ∈ K` extends `h a`. -/
def Moves (Q : ForcingPoset V) (K h q : ZFSet.{u}) : Prop :=
  ∀ a ∈ K, a ∈ Q.P → ∀ v, Q.Le v q → Q.Le v a → Q.Le v (apply h a)

/-- Shelah's isomorphism condition: for an isomorphism of countable elementary submodels fixing
the poset, below every condition of the first submodel there is a generic condition which moves
the generic filter along the isomorphism. -/
def IsPicIn (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ θ K₁ K₂ h, IsoPair V θ K₁ K₂ h → powersetIn V Q.P ∈ heredCardLtIn V θ →
    Q.P ∈ K₁ → Q.le ∈ K₁ → apply h Q.P = Q.P → apply h Q.le = Q.le →
    ∀ p ∈ Q.P, p ∈ K₁ → ∃ q, Q.Le q p ∧ IsNGenericIn V Q K₁ q ∧ Moves Q K₁ h q

namespace IsoPair

variable (H : IsoPair V θ K₁ K₂ h)

include H

/-- The cardinal is above `ω`. -/
theorem omega : ZFSet.omega.{u} ∈ θ :=
  H.regular.1.1.isTransitive.mem_trans omega_mem_aleph1In H.large

/-- The sets hereditarily smaller than the cardinal form a transitive class. -/
theorem trans_hered : IsTransitiveClass {z | z ∈ heredCardLtIn V θ} :=
  fun _ _ hu hv ↦ heredCardLtIn_isTransitive H.mem H.regular.1 _ hu hv

/-- The isomorphism maps into the second submodel. -/
theorem image {x : ZFSet.{u}} (hx : x ∈ K₁) : apply h x ∈ K₂ := apply_mem_codomain H.iso.1.1.1 hx

/-- The isomorphism is onto the second submodel. -/
theorem preimage {y : ZFSet.{u}} (hy : y ∈ K₂) : ∃ x ∈ K₁, apply h x = y := by
  obtain ⟨x, hx, he⟩ := H.iso.1.2.2 y hy
  exact ⟨x, hx, apply_eq_of_mem (isFunction_of_isFunc H.iso.1.1.1) he⟩

/-- The isomorphism preserves every bounded statement. -/
theorem transfer {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R) {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ K₁) : R ρ ↔ R (fun i ↦ apply h (ρ i)) := by
  obtain ⟨φ, -, hφ⟩ := hR
  rw [← hφ _ H.trans_hered ρ fun i ↦ H.left.2.2.1 (hρ i), ← H.left.2.2.2 φ ρ hρ,
    H.iso.realize_iff φ ρ hρ, H.right.2.2.2 φ _ fun i ↦ H.image (hρ i),
    hφ _ H.trans_hered _ fun i ↦ H.right.2.2.1 (H.image (hρ i))]

/-- The first submodel contains `ω`. -/
theorem omega_mem_left {x : ZFSet.{u}} (hx : x ∈ K₁) : ZFSet.omega.{u} ∈ K₁ :=
  elemSubmodel_omega_mem H.mem H.regular H.omega H.left.2.2 ⟨_, hx⟩

/-- The isomorphism fixes `ω`. -/
theorem omega_eq (hw : ZFSet.omega.{u} ∈ K₁) : apply h ZFSet.omega = ZFSet.omega := by
  let φ : ZFFormula := ZFFormula.isOmega 0
  let ρ : ℕ → ZFSet.{u} := fun _ ↦ ZFSet.omega
  have hm {x} (hx : x ∈ heredCardLtIn V θ) (σ : ℕ → ZFSet.{u}) :
      Realize {z | z ∈ heredCardLtIn V θ} φ (envCons x σ) ↔ x = ZFSet.omega :=
    realize_isOmega_iff (M := {z | z ∈ heredCardLtIn V θ}) H.trans_hered hx
  have h₁ := (hm (H.left.2.2.1 hw) ρ).mpr rfl
  have he : envCons ZFSet.omega ρ = ρ := by funext i; cases i <;> rfl
  rw [he, ← H.left.2.2.2 φ ρ fun _ ↦ hw, H.iso.realize_iff φ ρ fun _ ↦ hw,
    H.right.2.2.2 φ _ fun _ ↦ H.image hw] at h₁
  refine (hm (H.right.2.2.1 (H.image hw)) fun _ ↦ apply h ZFSet.omega).mp ?_
  convert h₁ using 1
  funext i; cases i <;> rfl

/-- A countable element of the first submodel has countable image. -/
theorem countable_image {x : ZFSet.{u}} (hx : x ∈ K₁) (hc : IsCountableIn V x) :
    IsCountableIn V (apply h x) := by
  have hw := H.omega_mem_left hx
  have hωV : ZFSet.omega.{u} ∈ V := omega_mem
  rcases ZFSet.eq_empty_or_nonempty (apply h x) with he | ⟨b, hb⟩
  · rw [he]
    exact hasInjectionIn_of_subset (empty_mem V) (ZFSet.empty_subset _)
  obtain ⟨a, ha⟩ : ∃ a, a ∈ x := by
    by_contra hn
    have he : x = ∅ := (ZFSet.eq_empty x).mpr fun y hy ↦ hn ⟨y, hy⟩
    subst he
    have hp : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ y ∈ ρ 0, y ∉ ρ 0) :=
      .ball 0 (PureDelta0.mem 0 1).not
    exact (H.transfer hp (ρ := fun _ ↦ ∅) fun _ ↦ hx).mp
      (fun y hy ↦ (ZFSet.notMem_empty y hy).elim) b hb hb
  have hxH := H.left.2.2.1 hx
  have hxV := ((mem_heredCardLtIn H.mem H.regular.1).mp hxH).1
  obtain ⟨f, hf, hs⟩ := hasSurjectionIn_of_hasInjectionIn hxV hωV ha hc
  have hfH : f ∈ heredCardLtIn V θ := subset_mem_heredCardLtIn_of_mem H.mem H.regular.1 hf
    (prod_mem_heredCardLtIn H.mem H.regular H.omega
      (omega_mem_heredCardLtIn H.mem H.regular.1 H.omega) hxH) hs.1.1
  have hS : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsSurjection (ρ 1) (ρ 2) (ρ 0)) :=
    ((PureDelta0.isFunc 1 2 0).and
      (PureDelta0.ball 2 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 2)))).of_iff fun _ ↦ Iff.rfl
  obtain ⟨φ, hφ', hφ⟩ := hS
  let ρ : ℕ → ZFSet.{u} := fun | 0 => ZFSet.omega | _ => x
  have hρ (i) : ρ i ∈ K₁ := by cases i <;> assumption
  obtain ⟨g, hg, hr⟩ := elemSubmodel_witness H.left.2.2 hρ (φ := φ) ⟨f, hfH,
    (hφ _ H.trans_hered _ fun i ↦ by
      rcases i with _ | i
      · exact hfH
      · exact H.left.2.2.1 (hρ i)).mpr hs⟩
  have hg' : IsSurjection ZFSet.omega x g := (hφ _ H.trans_hered _ fun i ↦ by
    rcases i with _ | i
    · exact H.left.2.2.1 hg
    · exact H.left.2.2.1 (hρ i)).mp hr
  have ht := (H.transfer ⟨φ, hφ', hφ⟩ (ρ := envCons g ρ) fun i ↦ by
    rcases i with _ | i
    · exact hg
    · exact hρ i).mp hg'
  have ht' : IsSurjection ZFSet.omega (apply h x) (apply h g) := by
    have := H.omega_eq hw
    simpa only [envCons_zero, envCons_succ, ρ, this] using ht
  have hm := ((mem_heredCardLtIn H.mem H.regular.1).mp (H.right.2.2.1 (H.image hg))).1
  have hm' := ((mem_heredCardLtIn H.mem H.regular.1).mp (H.right.2.2.1 (H.image hx))).1
  exact isCountableIn_of_hasSurjectionIn hm' hωV ⟨_, hm, ht'⟩
    (hasInjectionIn_of_subset hωV fun _ h ↦ h)

/-- The isomorphism fixes every hereditarily countable element of the first submodel. -/
theorem fix {x : ZFSet.{u}} (hx : x ∈ K₁) (hc : x ∈ heredCardLtIn V (aleph1In V)) :
    apply h x = x := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind r ih =>
    obtain ⟨hxV, κ, hκ, hi⟩ := (mem_heredCardLtIn h1 isCardinalIn_aleph1In).mp hc
    have hcx : IsCountableIn V x :=
      hasInjectionIn_trans hxV (trans h1 hκ) omega_mem
        (hasInjectionIn_trans hxV (tc_mem hxV) (trans h1 hκ)
          (hasInjectionIn_of_subset hxV (subset_tc x)) hi) (isCountableIn_of_mem_aleph1In hκ)
    have hs := elemSubmodel_countable_subset H.mem H.regular H.omega H.left.2.2 hx hcx
    have hs' := elemSubmodel_countable_subset H.mem H.regular H.omega H.right.2.2 (H.image hx)
      (H.countable_image hx hcx)
    have hf (y) (hy : y ∈ x) : apply h y = y :=
      ih y.rank (hr ▸ ZFSet.rank_lt_of_mem hy) (hs hy)
        (heredCardLtIn_isTransitive h1 isCardinalIn_aleph1In _ hc hy) rfl
    ext y
    constructor
    · intro hy
      obtain ⟨z, hz, rfl⟩ := H.preimage (hs' hy)
      have hzx := (H.iso.2 z hz x hx).mpr hy
      rwa [hf z hzx]
    · intro hy
      rw [← hf y hy]
      exact (H.iso.2 y (hs hy) x hx).mp hy

end IsoPair

/-- The identity is an isomorphism of a countable elementary submodel. -/
theorem IsoPair.refl {K : ZFSet.{u}} (ht : θ ∈ V) (hr : IsRegularCardinalIn V θ)
    (h1 : aleph1In V ∈ θ) (hK : IsCountableElemSubmodel V K (heredCardLtIn V θ)) :
    ∃ h, IsoPair V θ K K h ∧ ∀ x ∈ K, apply h x = x := by
  have hf := (isBijection_idFunc K).1.1
  have ha (x) (hx : x ∈ K) : apply (idFunc K) x = x :=
    apply_eq_of_mem (isFunction_of_isFunc hf) (pair_mem_idFunc.mpr ⟨hx, rfl⟩)
  have hi : idFunc K ∈ V := idFunc_mem hK.1
  refine ⟨idFunc K, ⟨ht, hr, h1, hK, hK, hi, ⟨⟨hf, ?_⟩, hf, ?_⟩, ?_⟩, ha⟩
  · intro x hx y hy z _ hxz hyz
    rw [← ha x hx, ← ha y hy, apply_eq_of_mem (isFunction_of_isFunc hf) hxz,
      apply_eq_of_mem (isFunction_of_isFunc hf) hyz]
  · intro y hy
    refine ⟨y, hy, ?_⟩
    have := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hy)
    rwa [ha y hy] at this
  · intro x hx y hy
    rw [ha x hx, ha y hy]

/-- The isomorphism condition implies properness. -/
theorem IsPicIn.proper {Q : ForcingPoset V} (hQ : IsPicIn V Q) : IsProperIn V Q := by
  intro θ ht hr h1 hp K hK hP hL p hpP hpK
  obtain ⟨i, hi, ha⟩ := IsoPair.refl ht hr h1 hK
  obtain ⟨q, hq, hg, -⟩ := hQ θ K K i hi hp hP hL (ha _ hP) (ha _ hL) p hpP hpK
  exact ⟨q, hq.mem_left, hq, hg⟩

/-- A proper poset all of whose conditions are hereditarily countable satisfies the isomorphism
condition. -/
theorem isPicIn_of_countable {Q : ForcingPoset V} (hQ : IsProperIn V Q)
    (hc : Q.P ⊆ heredCardLtIn V (aleph1In V)) : IsPicIn V Q := by
  intro θ K₁ K₂ h H hp hP hL _ _ p hpP hpK
  obtain ⟨q, -, hq, hg⟩ := hQ θ H.mem H.regular H.large hp K₁ H.left hP hL p hpP hpK
  refine ⟨q, hq, hg, fun a ha haP v _ hv ↦ ?_⟩
  rwa [H.fix ha (hc haP)]

/-- A lower bound of the images of a set of conditions of `K₁` which meets every dense subset
belonging to `K₁` moves the generic filter. This is the usual way to verify the isomorphism
condition. -/
theorem moves_of_filter {Q : ForcingPoset V} (H : IsoPair V θ K₁ K₂ h) (hP : Q.P ∈ K₁)
    (hL : Q.le ∈ K₁) (hhL : apply h Q.le = Q.le) {q : ZFSet.{u}}
    {F : Set ZFSet.{u}} (hF : ∀ D ∈ K₁, D ⊆ Q.P → Q.IsDense D → ∃ p ∈ F, p ∈ D ∧ p ∈ K₁)
    (hq : ∀ p ∈ F, Q.Le q p) (hq' : ∀ p ∈ F, Q.Le q (apply h p)) : Moves Q K₁ h q := by
  intro a ha haP v hvq hva
  let D := ZFSet.sep (fun b ↦ ZFSet.pair b a ∈ Q.le ∨
    ∀ c ∈ Q.P, ZFSet.pair c b ∈ Q.le → ZFSet.pair c a ∉ Q.le) Q.P
  have hD : D ∈ K₁ := by
    refine elemSubmodel_sep_mem_of_pureDelta0 H.mem H.regular H.omega H.left hP
      ((PureDelta0.pair_mem 0 1 2).or (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 3).imp
        (PureDelta0.pair_mem 0 2 3).not))) [a, Q.le, Q.P] ?_ fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl) <;> assumption
  have hd : Q.IsDense D := by
    intro b hb
    by_cases he : ∃ c ∈ Q.P, Q.Le c b ∧ Q.Le c a
    · obtain ⟨c, hc, hcb, hca⟩ := he
      exact ⟨c, ZFSet.mem_sep.mpr ⟨hc, .inl hca⟩, hcb⟩
    · exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, .inr fun c hc h₁ h₂ ↦ he ⟨c, hc, h₁, h₂⟩⟩, .refl hb⟩
  obtain ⟨p, hpF, hpD, hpK⟩ := hF D hD ZFSet.sep_subset hd
  obtain ⟨-, hpa | hpa⟩ := ZFSet.mem_sep.mp hpD
  · have ht := (H.transfer (PureDelta0.pair_mem 0 1 2)
      (ρ := fun | 0 => p | 1 => a | _ => Q.le) (by rintro (_ | _ | _) <;> assumption)).mp hpa
    exact hvq.trans ((hq' p hpF).trans (show ZFSet.pair (apply h p) (apply h a) ∈ Q.le by
      rwa [← hhL]))
  · exact (hpa v hvq.mem_left (hvq.trans (hq p hpF)) hva).elim

/-- A lower bound of a set of conditions of `K` meeting every dense subset belonging to `K` is
generic. -/
theorem generic_of_filter {Q : ForcingPoset V} {K q : ZFSet.{u}} {F : Set ZFSet.{u}}
    (hqP : q ∈ Q.P) (hF : ∀ D ∈ K, D ⊆ Q.P → Q.IsDense D → ∃ p ∈ F, p ∈ D ∧ p ∈ K)
    (hq : ∀ p ∈ F, Q.Le q p) : IsNGenericIn V Q K q := by
  refine ⟨hqP, fun D hD hs hd v hv ↦ ?_⟩
  obtain ⟨p, hpF, hpD, hpK⟩ := hF D hD hs hd
  exact ⟨p, ZFSet.mem_inter.mpr ⟨hpD, hpK⟩, v, hv.mem_left, .refl hv.mem_left,
    hv.trans (hq p hpF)⟩

end TopologyByExample.Forcing.ProperIteration
