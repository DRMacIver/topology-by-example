/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Trace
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
public import TopologyByExample.Forcing.Iteration.FiniteSupport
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
import TopologyByExample.Forcing.Definability.Choice

/-!
# Reading a small subset in an earlier extension

Following Vinicius de Oliveira Rodrigues, *Teoria dos Conjuntos* (26 November 2026),
[Theorem 16.4.10, pp. 468–469](https://vo-rodrigues.github.io/settheory/settheory.pdf#page=478),
choose in the final extension one stage witnessing each positive membership. A bound on
this function suffices to recover the subset from an initial part of the generic.

The bound can depend on the generic. No size condition on the ambient ground set is
needed. The abstract capture lemma separates the final cofinality hypothesis from the
support argument and applies to both library iterations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageCapture

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
  {G : Set ZFSet.{u}} {A X δ : ZFSet.{u}}

/-- No function in the indicated model from X to the limit can be cofinal. -/
def BoundedMaps (N : Set ZFSet.{u}) (X δ : ZFSet.{u}) : Prop :=
  ∀ f ∈ N, ZFSet.IsFunc X δ f → ∃ β ∈ δ, ∀ x ∈ X, apply f x ∈ β

/-- The usual size hypothesis when the limit is a regular uncountable cardinal. -/
theorem boundedMaps_of_regular (hδ : δ ∈ M) (hr : IsRegularCardinalIn M δ)
    (hw : ZFSet.omega ∈ δ) (hx : X ∈ M) (hs : ∃ κ ∈ δ, HasInjectionIn M X κ) :
    BoundedMaps M X δ := by
  intro f hf hfunc
  obtain ⟨κ, hk, hi⟩ := hs
  obtain ⟨β, hb, h⟩ := exists_bound_lt_of_regular hδ hr hw (ran_mem hf)
    (fun _ hz ↦ by
      obtain ⟨x, h⟩ := mem_ran.mp hz
      exact (ZFSet.pair_mem_prod.mp (hfunc.1 h)).2)
    ⟨κ, hk, hasInjectionIn_trans (ran_mem hf) hx (trans hδ hk)
      (hasInjectionIn_ran_of_func hx hf hfunc) hi⟩
  exact ⟨β, hb, fun x hx ↦ h _ (mem_ran.mpr ⟨x, pair_apply_mem
    (isFunction_of_isFunc hfunc) ((dom_eq_of_isFunc hfunc).symm ▸ hx)⟩)⟩

/-- Select a bound for the positive witnesses. A transitive model which contains enough
of the generic can then reconstruct X. No bound is needed on the size of A. -/
theorem capture (hg : IsGeneric P G) (hδ : δ ∈ M)
    (ha : A ∈ M) (hx : X ∈ genericExtension M P.P G) (hxa : X ⊆ A)
    (hs : BoundedMaps (genericExtension M P.P G) X δ)
    {C : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 (genericExtension M P.P G) C)
    (hc : ∀ p ∈ G, ∃ α ∈ δ, C p α) :
    ∃ β ∈ δ, ∀ (N : Set ZFSet.{u}) [TransitiveModel N], M ⊆ N →
      ∀ H ∈ N, (∀ p ∈ H, p ∈ G) →
        (∀ p ∈ G, ∀ α ∈ β, C p α → p ∈ H) → X ∈ N := by
  let := transitiveModel_genericExtension hg
  have hsub := subset_genericExtension P hg.one_mem
  obtain ⟨R, hr, he⟩ := ForcingPoset.exists_readRelation hg ha hx
  have hread (x : ZFSet.{u}) : x ∈ X ↔ x ∈ A ∧ ∃ p ∈ G, ZFSet.pair p x ∈ R := by
    rw [← ForcingPoset.mem_readRelation hg.subset, he, ZFSet.mem_inter]
    exact ⟨fun h ↦ ⟨hxa h, h⟩, And.right⟩
  let B (x α : ZFSet.{u}) := ∃ p ∈ genericSet P G, ZFSet.pair p x ∈ R ∧ C p α
  have hB : Definable2 (genericExtension M P.P G) B := by
    refine (DefinablePred.bex_const trans (genericSet_mem_genericExtension P hg.toIsFilter)
      ((Delta0Pred.pair_mem_const trans nonempty (hsub hr) 0 1).toDefinable.and
        (hd.reindex (fun | 0 => 0 | _ => 2)))).of_iff fun _ _ ↦ ?_
    simp only [B, Function.comp_apply, envCons_zero, envCons_succ]
  have ht : ∀ x ∈ X, ∃ α ∈ δ, B x α := by
    intro x h
    obtain ⟨_, p, hp, hw⟩ := (hread x).mp h
    obtain ⟨α, hα, hc'⟩ := hc p hp
    exact ⟨α, hα, p, (mem_genericSet hg.subset).mpr hp, hw, hc'⟩
  obtain ⟨f, hf, hfunc, hsel⟩ := exists_selector_of_definable hx (hsub hδ) hB ht
  obtain ⟨β, hb, hb'⟩ := hs f hf hfunc
  refine ⟨β, hb, ?_⟩
  intro N inst hN H hh hHG hcov
  have eq : X = ZFSet.sep (fun x ↦ ∃ p ∈ H, ZFSet.pair p x ∈ R) A := by
    ext x
    rw [ZFSet.mem_sep]
    constructor
    · intro h
      obtain ⟨p, hp, hw, hs'⟩ := hsel x h
      exact ⟨hxa h, p, hcov p ((mem_genericSet hg.subset).mp hp) _ (hb' x h) hs', hw⟩
    rintro ⟨h, p, hp, hw⟩
    exact (hread x).mpr ⟨h, p, hHG p hp, hw⟩
  rw [eq]
  exact sep_mem_of_definable (P := fun x ↦ ∃ p ∈ H, ZFSet.pair p x ∈ R)
    (Delta0Pred.bex_const trans hh
      (Delta0Pred.pair_mem_const trans nonempty (hN hr) 0 1)).toDefinable (hN ha)

/-- Apply the same argument to orders presented by partial functions, using that
the domain of each actual condition is countable in the original model. -/
theorem capture_partial (hg : IsGeneric P G) (hδ : δ ∈ M)
    (hr : IsRegularCardinalIn M δ) (hw : ZFSet.omega ∈ δ)
    (ha : A ∈ M) (hx : X ∈ genericExtension M P.P G) (hxa : X ⊆ A)
    (hs : BoundedMaps (genericExtension M P.P G) X δ)
    (hc : ∀ p ∈ G, dom p ⊆ δ ∧ IsCountableIn M (dom p)) :
    ∃ β ∈ δ, ∀ (N : Set ZFSet.{u}) [TransitiveModel N], M ⊆ N →
      ∀ H ∈ N, (∀ p ∈ H, p ∈ G) →
        (∀ p ∈ G, dom p ⊆ β → p ∈ H) → X ∈ N := by
  let := transitiveModel_genericExtension hg
  have hd : Definable2 (genericExtension M P.P G) (fun p α ↦ dom p ⊆ α) := by
    refine ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).toDefinable2 []
      (by simp)).of_iff fun _ _ ↦ ?_
    simp only [envCons_zero, envCons_succ]
    rfl
  obtain ⟨β, hb, h⟩ := capture hg hδ ha hx hxa hs hd fun p hp ↦
    exists_bound_lt_of_regular hδ hr hw (dom_mem (trans P.P_mem (hg.subset hp)))
      (hc _ hp).1 ⟨_, hw, (hc _ hp).2⟩
  refine ⟨β, hb, ?_⟩
  intro N inst hN H hh hHG hcov
  exact h N hN H hh hHG fun p hp α hα he ↦
    hcov p hp fun _ hξ ↦ (hr.1.1.mem hb).isTransitive _ hα (he hξ)

/-- Countable support at any ground regular uncountable length.
The cofinality test is performed in the final extension. -/
theorem countableSupport {V : CTM.{u}} (S : CSIterSpec V δ)
    (hg : IsGeneric (csIterPoset V S (ZFSet.mem_insert _ _)) G)
    (hr : IsRegularCardinalIn V.carrier δ) (hw : ZFSet.omega ∈ δ)
    (ha : A ∈ V.carrier) (hx : X ∈ (V.extend _ hg).carrier) (hxa : X ⊆ A)
    (hs : BoundedMaps (V.extend _ hg).carrier X δ) :
    ∃ β, ∃ hb : β ∈ δ, X ∈ (V.extend _ (csIter_generic_restrict S
      (ZFSet.mem_insert_of_mem _ hb) (ZFSet.mem_insert _ _)
      (S.κ_ord.isTransitive _ hb) hg)).carrier := by
  obtain ⟨β, hb, h⟩ := capture_partial hg S.κ_mem hr hw ha hx hxa hs fun p hp ↦ by
    obtain ⟨_, _, hd, hc, _⟩ := (mem_csIterP_raw S S.κ_mem).mp (hg.subset hp)
    exact ⟨hd, hc⟩
  have hk := csIter_generic_restrict S (ZFSet.mem_insert_of_mem _ hb) (ZFSet.mem_insert _ _)
    (S.κ_ord.isTransitive _ hb) hg
  let := transitiveModel_genericExtension hk
  refine ⟨β, hb, h _ (subset_genericExtension _ hk.one_mem) _
    (genericSet_mem_genericExtension _ hk.toIsFilter)
    (fun _ hp ↦ ((mem_genericSet hk.subset).mp hp).2) ?_⟩
  intro p hp hd
  obtain ⟨hm, hf, _, hc, hall⟩ := (mem_csIterP_raw S S.κ_mem).mp (hg.subset hp)
  exact (mem_genericSet hk.subset).mpr
    ⟨(mem_csIterP_raw S (trans S.κ_mem hb)).mpr ⟨hm, hf, hd, hc, hall⟩, hp⟩

/-- Capture for the finite-support iteration of length the ground ω₂. -/
theorem finiteSupport {book : ZFSet.{u}} (hb : book ∈ M)
    (hf : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hg : IsGeneric (fsIterPoset M book hb hf (aleph2In M) (ZFSet.mem_insert _ _)) G)
    (ha : A ∈ M) (hx : X ∈ genericExtension M (fsDomain M (aleph2In M)) G) (hxa : X ⊆ A)
    (hs : BoundedMaps (genericExtension M (fsDomain M (aleph2In M)) G) X (aleph2In M)) :
    ∃ β ∈ aleph2In M,
      X ∈ genericExtension M (fsDomain M β) {p | p ∈ G ∧ p ∈ fsDomain M β} := by
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hr := isRegularCardinalIn_cardSuccIn (M := M) aleph1In_mem
    isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
  obtain ⟨β, hβ, h⟩ := capture_partial hg h2 hr.1 hr.2 ha hx hxa hs fun p hp ↦ by
    obtain ⟨hm, _, _, hc⟩ := (mem_fsDomain h2).mp (hg.subset hp)
    exact ⟨((mem_fsDomain_iff_dom_subset h2 h2 (fun _ h ↦ h)).mp (hg.subset hp)).2,
      isCountableIn_of_isFiniteIn (dom_mem hm) hc⟩
  have hle := (isOrdinal_aleph2In (M := M)).isTransitive _ hβ
  have hk := fsIter_generic_restrict hb hf (ZFSet.mem_insert _ _)
    (ZFSet.mem_insert_of_mem _ hβ) hle hg
  let : TransitiveModel (genericExtension M (fsDomain M β) {p | p ∈ G ∧ p ∈ fsDomain M β}) :=
    transitiveModel_genericExtension hk
  refine ⟨β, hβ, h _ (subset_genericExtension _ hk.one_mem) _
    (genericSet_mem_genericExtension _ hk.toIsFilter)
    (fun _ hp ↦ ((mem_genericSet hk.subset).mp hp).1) ?_⟩
  exact fun p hp hd ↦ (mem_genericSet hk.subset).mpr
    ⟨hp, (mem_fsDomain_iff_dom_subset (trans h2 hβ) h2 hle).mpr ⟨hg.subset hp, hd⟩⟩

end TopologyByExample.Forcing.StageCapture
