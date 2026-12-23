/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoveredNodes.CentredBook
import TopologyByExample.Forcing.CoveredNodes.Delta
import TopologyByExample.Forcing.MixedIteration.Stages
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.CoherentTree.Antichains
import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.TreeIteration.SouslinPreserve
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Centred families at limit stages of finite support iterations

Let `α` be a nonzero limit stage of a finite support iteration. Suppose that all earlier stages have
the property `HasCentred` for a class of models. We show that stage `α` has the property. Given an
uncountable family of conditions, thin it in the ground model such that the supports form a
`Δ`-system. Its root lies below some `β < α`. The property of stage `β` gives an uncountable
subfamily of the restrictions to `β` whose finite subsets have lower bounds. Such a lower bound can
be continued by the remaining parts of the conditions, since their supports are disjoint. The
argument is the same for all cofinalities of `α`, and it does not use any property of the class.

* `HasCentred.limit`: the property passes to limit stages.
* `exists_centred_companions_of_succ`: listed iterations all of whose stages have the property. Only
  the successor stages are left as a hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs SubOstaszewski
open TopologyByExample.Forcing.CompactLSpaces

variable {M : CTM.{u}} {Nice : CTM.{u} → Prop} {α : ZFSet.{u}}

/-- A nonzero stage which is not the successor of an element of `ω₂` is closed under successors. -/
private theorem succ_mem_of_limit (B : Book M) (hα : B.Index α)
    (hs : ∀ β ∈ aleph2In M.carrier, α ≠ insert β β) {β : ZFSet.{u}} (hβ : β ∈ α) :
    insert β β ∈ α := by
  have hβ₂ := B.index_subset hα hβ
  have hαo := B.index_ordinal hα
  rcases (isOrdinal_aleph2In.mem (succ_mem_aleph2In hβ₂)).mem_trichotomous hαo with h | h | h
  · exact h
  · exact (hs β hβ₂ h.symm).elim
  · rcases ZFSet.mem_insert_iff.mp h with rfl | h
    · exact (ZFSet.mem_irrefl _ hβ).elim
    · exact (ZFSet.mem_irrefl α (hαo.isTransitive _ hβ h)).elim

/-- **Thinning the supports.** An uncountable family of conditions of a limit stage has in the
ground model an uncountable subfamily such that the supports of two different members have only
elements of a fixed `β ∈ α` in common. -/
private theorem exists_thin (B : Book M) (hα : B.Index α) (h0 : α ≠ ∅)
    (hl : ∀ β ∈ α, insert β β ∈ α) {f I : ZFSet.{u}} (hf : f ∈ M.carrier)
    (hff : ZFSet.IsFunc (aleph1In M.carrier) (fsDomain M.carrier α) f) (hI : I ∈ M.carrier)
    (hIO : I ⊆ aleph1In M.carrier) (hIu : IsCofinalAleph1In M.carrier I) :
    ∃ U ∈ M.carrier, U ⊆ I ∧ IsCofinalAleph1In M.carrier U ∧ ∃ β ∈ α,
      ∀ i ∈ U, ∀ j ∈ U, i ≠ j → dom (apply f i) ∩ dom (apply f j) ⊆ β := by
  have hαM := B.index_mem hα
  have hfi := isFunction_of_isFunc hff
  have hP := fsDomain_mem (M := M.carrier) hαM
  obtain ⟨d, hd, hdf, hds⟩ := Singular.select_rel hI (nsvFinSubsetsIn_mem hαM)
    (R := fun i s ↦ ∃ p ∈ fsDomain M.carrier α, ZFSet.pair i p ∈ f ∧ dom p = s)
    ((DefinablePred.bex_const trans hP
      ((Delta0Pred.pair_mem_const trans nonempty hf 1 0).toDefinable.and
        (pureDelta0_dom_eq 0 2).toDefinablePred)).of_iff fun _ _ ↦ Iff.rfl) fun i hi ↦ by
      have hp := apply_mem_codomain hff (hIO hi)
      obtain ⟨hpM, hps, -, hpn⟩ := (mem_fsDomain hαM).mp hp
      exact ⟨dom (apply f i), (mem_nsvFinSubsetsIn hαM).mpr ⟨dom_mem hpM, fun δ hδ ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hδ
        exact (ZFSet.pair_mem_prod.mp (hps hy)).1, hpn⟩, _, hp,
          pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hIO hi), rfl⟩
  have hda {i : ZFSet.{u}} (hi : i ∈ I) : apply d i = dom (apply f i) := by
    obtain ⟨p, -, hp, he⟩ := hds _ _
      (pair_apply_mem (isFunction_of_isFunc hdf) ((dom_eq_of_isFunc hdf).symm ▸ hi))
    rw [← he, apply_eq_of_mem hfi hp]
  obtain ⟨U, hU, hUI, hUc, r, hr, hrf, hrs, hΔ⟩ := exists_uncountable_delta_subset hI hαM hd
    (not_isCountableIn_of_cofinal hI hIO hIu) hdf
  obtain ⟨β, hβ, hrβ⟩ := b3_exists_bound_fin_limit (B.index_ordinal hα) h0 hl hr hrs hrf
  refine ⟨U, hU, hUI, isCofinal_of_uncountable hU (fun i hi ↦ hIO (hUI hi)) hUc, β, hβ,
    fun i hi j hj hij ↦ ?_⟩
  rw [← hda (hUI hi), ← hda (hUI hj), hΔ i hi j hj hij]
  exact hrβ

/-- The restrictions to `β` of a family of conditions form a family in the model. -/
private theorem exists_restrict (B : Book M) (hα : B.Index α) {β f : ZFSet.{u}} (hβ : β ∈ α)
    (hf : f ∈ M.carrier) (hff : ZFSet.IsFunc (aleph1In M.carrier) (fsDomain M.carrier α) f) :
    ∃ g ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (fsDomain M.carrier β) g ∧
      ∀ i ∈ aleph1In M.carrier, apply g i = restrict (apply f i) β := by
  have hβi := B.index_of_mem hα hβ
  have hβM := B.index_mem hβi
  have hfi := isFunction_of_isFunc hff
  obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel aleph1In_mem (fsDomain_mem (M := M.carrier) hβM)
    (R := fun i q ↦ ∃ p ∈ fsDomain M.carrier α, ZFSet.pair i p ∈ f ∧ q = restrict p β)
    ((DefinablePred.bex_const trans (fsDomain_mem (B.index_mem hα))
      ((Delta0Pred.pair_mem_const trans nonempty hf 1 0).toDefinable.and
        ((Delta0Pred.isRestrict trans nonempty 1 0 3).spec hβM).toDefinable)).of_iff
          fun _ _ ↦ Iff.rfl) fun i hi ↦
      ⟨_, B.restrict_mem_domain hα hβi (B.subset_of_mem hα hβ) (apply_mem_codomain hff hi), _,
        apply_mem_codomain hff hi, pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hi), rfl⟩
  refine ⟨g, hg, hgf, fun i hi ↦ ?_⟩
  obtain ⟨p, -, hp, he⟩ := hgs _ _
    (pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hi))
  rw [he, apply_eq_of_mem hfi hp]

/-- Finitely many conditions whose supports are disjoint from `β` on have a common lower bound if
their restrictions to `β` have one. -/
private theorem exists_common (B : Book M) (hα : B.Index α) {β f : ZFSet.{u}} (hβ : β ∈ α)
    (F : Finset ZFSet.{u}) (hp : ∀ i ∈ F, apply f i ∈ fsDomain M.carrier α)
    (hd : ∀ i ∈ F, ∀ j ∈ F, i ≠ j → dom (apply f i) ∩ dom (apply f j) ⊆ β) {r : ZFSet.{u}}
    (hr : r ∈ fsDomain M.carrier β)
    (hrp : ∀ i ∈ F, (B.poset (B.index_of_mem hα hβ)).Le r (restrict (apply f i) β)) :
    ∃ q ∈ fsDomain M.carrier α, ∀ i ∈ F, (B.poset hα).Le q (apply f i) := by
  -- the numbers below the size of the set enumerate it
  have he (v : ZFSet.{u}) (hv : v ∈ zfNat.{u} F.card) :
      ∃ i, ∃ hi : i ∈ F, zfNat.{u} (F.equivFin ⟨i, hi⟩) = v := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hv)
    refine ⟨F.equivFin.symm ⟨n, zfNat_mem_iff.mp hv⟩, Subtype.property _, ?_⟩
    rw [Subtype.coe_eta, Equiv.apply_symm_apply]
  choose! c hc hcv using he
  obtain ⟨q, hq, -, -, h⟩ := Filling.fsIter_exists_common B.mem B.func hα hβ hr F.card
    (p := fun v ↦ apply f (c v)) (fun v hv ↦ hp _ (hc v hv))
    (fun v hv v' hv' hne ↦ hd _ (hc v hv) _ (hc v' hv') fun h ↦ hne (by
      rw [← hcv v hv, ← hcv v' hv']
      simp only [h])) fun v hv ↦ hrp _ (hc v hv)
  refine ⟨q, hq, fun i hi ↦ ?_⟩
  have hv : zfNat.{u} (F.equivFin ⟨i, hi⟩) ∈ zfNat.{u} F.card :=
    zfNat_mem_iff.mpr (F.equivFin ⟨i, hi⟩).isLt
  have he := F.equivFin.injective (Fin.ext (zfNat_injective (hcv _ hv)))
  have h := h _ hv
  rwa [show c _ = i from congrArg Subtype.val he] at h

/-- **Limit stages.** Let `α` be a nonzero stage of a finite support iteration which is not the
successor of an element of `ω₂`. If all earlier stages have the property of centred families for a
class of models, then stage `α` has it. -/
theorem HasCentred.limit (B : Book M) (hα : B.Index α) (h0 : α ≠ ∅)
    (hs : ∀ β ∈ aleph2In M.carrier, α ≠ insert β β)
    (h : ∀ β, ∀ hβ : β ∈ α, HasCentred M Nice (B.poset (B.index_of_mem hα hβ))) :
    HasCentred M Nice (B.poset hα) := by
  intro f hf hff I hI hIO hIu
  obtain ⟨U, hU, hUI, hUu, β, hβ, hd⟩ :=
    exists_thin B hα h0 (fun _ ↦ succ_mem_of_limit B hα hs) hf hff hI hIO hIu
  obtain ⟨g, hg, hgf, hgr⟩ := exists_restrict B hα hβ hf hff
  obtain ⟨N, hN, J, hJ, hJU, hJu, hc⟩ := h β hβ g hg hgf U hU (fun i hi ↦ hIO (hUI hi)) hUu
  refine ⟨N, hN, J, hJ, fun i hi ↦ hUI (hJU hi), hJu, fun F hF ↦ ?_⟩
  have hFO (i) (hi : i ∈ F) : i ∈ aleph1In M.carrier := hIO (hUI (hJU (hF i hi)))
  obtain ⟨r, hr, hrp⟩ := hc F hF
  exact exists_common B hα hβ F (fun i hi ↦ apply_mem_codomain hff (hFO i hi))
    (fun i hi j hj ↦ hd i (hJU (hF i hi)) j (hJU (hF j hj))) hr
    fun i hi ↦ hgr i (hFO i hi) ▸ hrp i hi

/-- **Listed iterations which keep the nodes.** Suppose that each iteration whose first stages have
the property of centred families can be continued by a companion of a given listed relation such
that the next stage has the property. Then there is an iteration as in `Book.exists_companions` all
of whose stages have the property. -/
theorem exists_centred_companions_of_succ {S : ZFSet.{u}} (hS : IsGroundNodes M.carrier S)
    (hGCH : GCHIn M.carrier) {Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΘ : PureFormula Θ)
    {c : ZFSet.{u}} (hc : c ∈ M.carrier)
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
      (∀ β, ∀ hβ : β ∈ insert α α,
        HasCentred M (NodeClass M S) (B.poset (B.index_of_mem (B.index_succ hα) hβ))) →
        ∀ F₀ ∈ fsNicePreorders M.carrier, ∃ B' : Book M,
          (∀ β ∈ α, apply B'.f β = apply B.f β) ∧
          (∀ K, ∀ hK : IsGeneric (B'.poset (B'.index_lt hα)) K, Θ (M.extend _ hK).carrier
            (Avoid.env (B'.rel hα K) (B'.listed (B'.index_lt hα) F₀ K) (aleph1In M.carrier) c)) ∧
          HasCentred M (NodeClass M S) (B'.poset (B'.index_succ hα))) :
    ∃ B : Book M,
      (∀ α, ∀ hα : B.Index α, HasCentred M (NodeClass M S) (B.poset hα)) ∧
      (∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∃ F ∈ fsNicePreorders M.carrier, ∀ K,
        ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
          (Avoid.env (B.rel hα K) (B.listed (B.index_lt hα) F K) (aleph1In M.carrier) c)) ∧
      ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
        ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K,
          ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
            (Avoid.env (B.rel hα K) (B.listed (B.index_lt hα) F K) (aleph1In M.carrier) c) :=
  exists_centred_companions hS hGCH hΘ hc (fun B _ hα h0 hs h ↦ HasCentred.limit B hα h0 hs h) hex

assert_standard_axioms HasCentred.limit
assert_standard_axioms exists_centred_companions_of_succ

end TopologyByExample.Forcing.PnRows
