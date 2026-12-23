/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoveredNodes.StageBook
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Crosswalk.AssertDecl
import all TopologyByExample.Forcing.Iteration.FiniteSupport
import all TopologyByExample.Forcing.FSRandom.BoundingStep
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.HechlerSouslin.Book
import all TopologyByExample.Forcing.HechlerQSet.Book
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Names for relations and lower bounds in the next stage

Let a stage of a finite support iteration be given. A set `U` of pairs `(q, z)` in the ground model,
where `q` is a condition of the stage and `z` a pair of countable ordinals, describes the relation
of all `z` such that `(q, z) ∈ U` for some `q` in the generic filter. We show that this relation has
a name in the list of the names used by the iteration.

We also give a criterion for finitely many conditions of the next stage to have a lower bound.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel

variable {M : CTM.{u}}

/-- **Names from sets.** A set of pairs `(q, z)` in the ground model gives a name for the relation
of all `z` which are put into it by a condition of the generic filter. -/
theorem exists_setName (B : Book M) {α U : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hU : U ∈ M.carrier)
    (hm : ∀ q r z, (B.poset (B.index_lt hα)).Le r q → ZFSet.pair q z ∈ U →
      ZFSet.pair r z ∈ U) :
    ∃ F ∈ fsNicePreorders M.carrier, ∀ K, IsGeneric (B.poset (B.index_lt hα)) K → ∀ z,
      z ∈ B.listed (B.index_lt hα) F K ↔
        z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧ ∃ q ∈ K, ZFSet.pair q z ∈ U := by
  let P := B.poset (B.index_lt hα)
  have hPM := P.P_mem
  have hle := P.le_mem
  have hAn := antichainsIn_mem P
  have hZ := prod_mem (aleph1In_mem (M := M.carrier)) (aleph1In_mem (M := M.carrier))
  have hP₂ : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem aleph2In_mem
  let T (z a : ZFSet.{u}) : Prop := a ∈ antichainsIn M.carrier P ∧ (∀ q ∈ a, ZFSet.pair q z ∈ U) ∧
    ∀ d ∈ P.P, ZFSet.pair d z ∈ U → ∃ q ∈ a, ∃ w ∈ P.P, ZFSet.pair w d ∈ P.le ∧
      ZFSet.pair w q ∈ P.le
  have hT : Definable2 M.carrier T := by unfold T; zfdef
  obtain ⟨F, hF, hFf, hFT⟩ := exists_selector_of_definable hZ (cntSubsetsIn_mem hP₂) hT
    fun z hz ↦ by
      have hzM := trans hZ hz
      have hD : ZFSet.sep (fun q ↦ ZFSet.pair q z ∈ U) P.P ∈ M.carrier :=
        sep_mem_of_definable (by zfdef) hPM
      obtain ⟨a, ha, had, hmax⟩ := exists_max_antichain_in_subset P hD ZFSet.sep_subset
      obtain ⟨haM, haa⟩ := (mem_antichainsIn P).mp ha
      refine ⟨a, (mem_cntSubsetsIn hP₂).mpr ⟨haM, fun q hq ↦ ?_, ?_⟩, ha, fun q hq ↦
        (ZFSet.mem_sep.mp (had hq)).2, fun d hd hdz ↦ hmax d (ZFSet.mem_sep.mpr ⟨hd, hdz⟩)⟩
      · exact fsDomain_mono (B.index_mem (B.index_lt hα)) aleph2In_mem
          (B.index_subset (B.index_lt hα)) (haa.1 hq)
      · exact fsIter_hasCCC M B.mem B.func _ (B.index_lt hα) a haM haa
  refine ⟨F, (mem_funsIn hZ (cntSubsetsIn_mem hP₂)).mpr ⟨hF, hFf⟩, fun K hK z ↦ ?_⟩
  unfold listed fsEvalRel
  refine ZFSet.mem_sep.trans (and_congr_right fun hz ↦ ?_)
  obtain ⟨hFz, h1, h2⟩ := hFT z hz
  obtain ⟨haM, haa⟩ := (mem_antichainsIn P).mp hFz
  constructor
  · rintro ⟨t, ht, htK⟩
    exact ⟨t, (mem_genericSet hK.subset).mp htK, h1 t ht⟩
  · rintro ⟨q, hq, hqU⟩
    obtain ⟨w, hw, t, ht, hwt⟩ := FSBook.meets hK hq haM fun v hv hvq ↦ h2 v hv (hm _ _ _ hvq hqU)
    exact ⟨t, ht, (mem_genericSet hK.subset).mpr (hK.upward hw (haa.1 ht) hwt)⟩

/-- **Lower bounds in the next stage.** Finitely many conditions of the next stage have a lower
bound if in some extension by the present stage their restrictions belong to the generic filter and
their last coordinates have a lower bound in the relation used there. -/
theorem exists_lower (B : Book M) {α ζ : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset (B.index_lt hα)) K) (hζ : ζ ∈ aleph1In M.carrier)
    (C : Finset ZFSet.{u}) (hC : ∀ c ∈ C, c ∈ (B.poset (B.index_succ hα)).P ∧ restrict c α ∈ K ∧
      (α ∈ dom c → ZFSet.pair ζ (apply c α) ∈ B.rel hα K)) :
    ∃ p ∈ (B.poset (B.index_succ hα)).P, ∀ c ∈ C, (B.poset (B.index_succ hα)).Le p c := by
  classical
  have h : ∃ u ∈ K, ∀ c ∈ C, (B.poset (B.index_lt hα)).Le u (restrict c α) ∧ (α ∈ dom c →
      FSNameMem (fsDomain M.carrier α) (fsIterLe M.carrier B.f α) (apply B.f α) u ζ
        (apply c α)) := by
    induction C using Finset.induction_on with
    | empty => exact ⟨_, hK.one_mem, by simp⟩
    | insert c C _ ih =>
      obtain ⟨u, hu, h⟩ := ih fun c hc ↦ hC c (Finset.mem_insert_of_mem hc)
      obtain ⟨-, hc, hcζ⟩ := hC c (Finset.mem_insert_self _ _)
      have ⟨v, hv, h'⟩ : ∃ v ∈ K, α ∈ dom c → FSNameMem (fsDomain M.carrier α)
          (fsIterLe M.carrier B.f α) (apply B.f α) v ζ (apply c α) := by
        by_cases hd : α ∈ dom c
        · obtain ⟨v, hv, h'⟩ := exists_forces_rel hα hK (hcζ hd)
          exact ⟨v, hv, fun _ ↦ h'⟩
        · exact ⟨_, hK.one_mem, fun h ↦ (hd h).elim⟩
      obtain ⟨w, hw, hwu, hwc⟩ := hK.directed hu hc
      obtain ⟨r, hr, hrw, hrv⟩ := hK.directed hw hv
      have hmono {v x ξ} (hrv : (B.poset (B.index_lt hα)).Le r v) (h : FSNameMem
          (fsDomain M.carrier α) (fsIterLe M.carrier B.f α) (apply B.f α) v ξ x) : FSNameMem
            (fsDomain M.carrier α) (fsIterLe M.carrier B.f α) (apply B.f α) r ξ x :=
        fun q hq hqr ↦ h q hq ((B.poset (B.index_lt hα)).le_trans hqr hrv)
      have hru := (B.poset (B.index_lt hα)).le_trans hrw hwu
      refine ⟨r, hr, fun d hd ↦ ?_⟩
      rcases Finset.mem_insert.mp hd with rfl | hd
      · exact ⟨(B.poset (B.index_lt hα)).le_trans hrw hwc, fun hd ↦ hmono hrv (h' hd)⟩
      · exact ⟨(B.poset (B.index_lt hα)).le_trans hru (h d hd).1, fun hd' ↦
          hmono hru ((h d hd).2 hd')⟩
  obtain ⟨u, hu, h⟩ := h
  refine ⟨insert (ZFSet.pair α ζ) u, ?_, fun c hc ↦ insert_le hα (hK.subset hu) hζ (hC c hc).1
    (h c hc).1 fun _ hd ↦ (h c hc).2 hd⟩
  exact (fsIter_succ_extend_le (book := B.f) hα (hK.subset hu) hζ).1

/-- Two iterations with the same values of the bookkeeping function below a stage have the same
stage. -/
theorem poset_congr {B B' : Book M} {α : ZFSet.{u}} (hα : B.Index α)
    (h : ∀ β ∈ α, apply B'.f β = apply B.f β) : B'.poset hα = B.poset hα := by
  have h := fsIterLe_congr hα h
  unfold poset fsIterPoset
  congr 1

/-- **Forcing first-order statements about named relations.** The conditions which force a statement
about two named relations and a member of the ground model form a set of the ground model. -/
theorem exists_forcingSet (B : Book M) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    {Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΘ : PureFormula Θ) {F F₀ c : ZFSet.{u}}
    (hF : F ∈ fsNicePreorders M.carrier) (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
    (hc : c ∈ M.carrier) :
    ∃ Z ∈ M.carrier, Z ⊆ (B.poset (B.index_lt hα)).P ∧ ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
        (Avoid.env (B.listed (B.index_lt hα) F K) (B.listed (B.index_lt hα) F₀ K)
          (aleph1In M.carrier) c) ↔ ∃ q ∈ K, q ∈ Z := by
  obtain ⟨θ, hθ⟩ := FSBook.exists_formula_pair hΘ
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  have hp : ZFSet.pair F₀ c ∈ M.carrier := pair_mem (trans hNM hF₀) hc
  let P := B.poset (B.index_lt hα)
  have hL : Definable1 M.carrier fun q ↦ FSBook.Loc M.carrier θ (ZFSet.pair F₀ c) α
      (fsIterLe M.carrier B.f α) q F :=
    ((((FSBook.definable_loc θ hp 0 1 3 2).spec (trans aleph2In_mem hα)).spec P.le_mem).spec
      (trans hNM hF)).of_iff fun _ _ ↦ Iff.rfl
  refine ⟨_, sep_mem_of_definable hL P.P_mem, ZFSet.sep_subset, fun K hK ↦ ?_⟩
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hG : genericSet P K ∈ (M.extend _ hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hE {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) :=
    fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs hF hG
  refine (hθ _ (trans (M := (M.extend _ hK).carrier)) _ (hs (trans hNM hF)) F₀
    (hs (trans hNM hF₀)) _ hG _ (hs aleph1In_mem) c (hs hc) (hs hp) _ (hE hF) _ (hE hF₀)
      (FSBook.mem_evalRel_iff hF) (FSBook.mem_evalRel_iff hF₀)).symm.trans ?_
  refine (FSBook.realize_iff M B.mem B.func hα θ hp (trans hNM hF) hK).trans ?_
  exact exists_congr fun q ↦ and_congr_right fun hq ↦
    ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨hK.subset hq, hα, h⟩, fun h ↦ (ZFSet.mem_sep.mp h).2.2⟩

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

assert_standard_axioms exists_setName
assert_standard_axioms exists_forcingSet
assert_standard_axioms good_iff
assert_standard_axioms exists_lower

end TopologyByExample.Forcing.Book
