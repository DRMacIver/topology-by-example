/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.IdealRefinement
public import TopologyByExample.Theorems.TinyBundle050
import TopologyByExample.Theorems.LeafBundle031
import TopologyByExample.Theorems.TinyBundle027
import Mathlib.Topology.NatEmbedding

/-!
# Refinements by a maximal codense ideal

An ideal of subsets of a space is codense if no member contains a nonempty open set. Let `M` be
maximal among the codense ideals of `X`. We refine the topology by the members of `M`, except that
at the points of an exceptional set `T` in `M` only some of the members of `M` are used.

Suppose that every connected subset of `X` is dense or nowhere dense, and that `T` is totally
disconnected. A connected subset `A` with two points of the refinement is then dense, and its
complement is in `M`: otherwise some nonempty open set `U` meets `A` in a member of `M`, and a
point of `A ∩ U` outside `T` is isolated in `A`. Two such sets always meet, so the refinement is
widely connected and biconnected.

## Main statements

* `TopologyByExample.exists_isMaxCodense`: codense ideals extend to maximal ones.
* `TopologyByExample.LocalRefinement`: the refinement by an ideal at each point.
* `TopologyByExample.LocalRefinement.IsLocal.biconnectedSpace`: biconnectedness.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

universe u

open IdealRefinement (Codense mem_mono union_mem empty_mem)

/-! ### Maximal codense ideals -/

section Maximal

variable {X : Type u} [TopologicalSpace X]

/-- A codense ideal that is maximal: if a set is not a member, then its union with some member
contains a nonempty open set. -/
structure IsMaxCodense (M : Order.Ideal (Set X)) : Prop where
  /-- The ideal is codense. -/
  codense : Codense M
  /-- A set that is not a member contains, together with some member, a nonempty open set. -/
  mem_or : ∀ S : Set X, S ∈ M ∨ ∃ E ∈ M, ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ U ⊆ E ∪ S

/-- Every codense ideal is contained in a maximal one. -/
theorem exists_isMaxCodense {I : Order.Ideal (Set X)} (hI : Codense I) :
    ∃ M : Order.Ideal (Set X), I ≤ M ∧ IsMaxCodense M := by
  obtain ⟨M, hIM, hM⟩ := zorn_le_nonempty₀ {J : Order.Ideal (Set X) | Codense J}
    (fun c hc hch J hJ ↦ by
      have hd : ∀ {E F : Set X}, (∃ K ∈ c, E ∈ K) → (∃ K ∈ c, F ∈ K) → ∃ K ∈ c, E ∈ K ∧ F ∈ K := by
        rintro E F ⟨K, hK, hE⟩ ⟨L, hL, hF⟩
        rcases hch.total hK hL with h | h
        · exact ⟨L, hL, h hE, hF⟩
        · exact ⟨K, hK, hE, h hF⟩
      let N : Order.Ideal (Set X) :=
        { carrier := {E | ∃ K ∈ c, E ∈ K}
          lower' := fun E F h ⟨K, hK, hE⟩ ↦ ⟨K, hK, K.lower h hE⟩
          nonempty' := ⟨∅, J, hJ, empty_mem⟩
          directed' := fun E hE F hF ↦ by
            obtain ⟨K, hK, h1, h2⟩ := hd hE hF
            exact ⟨E ∪ F, ⟨K, hK, union_mem h1 h2⟩, subset_union_left, subset_union_right⟩ }
      exact ⟨N, fun E ⟨K, hK, hE⟩ U hU hne ↦ hc hK E hE U hU hne, fun K hK E hE ↦ ⟨K, hK, hE⟩⟩)
    I hI
  refine ⟨M, hIM, hM.prop, fun S ↦ or_iff_not_imp_right.2 fun h ↦ ?_⟩
  let N : Order.Ideal (Set X) :=
    { carrier := {A | ∃ E ∈ M, A ⊆ E ∪ S}
      lower' := fun A B h ⟨E, hE, hA⟩ ↦ ⟨E, hE, h.trans hA⟩
      nonempty' := ⟨∅, ∅, empty_mem, empty_subset _⟩
      directed' := by
        rintro A ⟨E, hE, hA⟩ B ⟨F, hF, hB⟩
        refine ⟨A ∪ B, ⟨E ∪ F, union_mem hE hF, union_subset (hA.trans ?_) (hB.trans ?_)⟩,
          subset_union_left, subset_union_right⟩
        · exact union_subset_union_left _ subset_union_left
        · exact union_subset_union_left _ subset_union_right }
  have hN : Codense N := by
    rintro A ⟨E, hE, hA⟩ U hU hne
    by_contra hn
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hn
    exact h ⟨E, hE, U, hU, hne, hn.trans hA⟩
  exact hM.le_of_ge hN (fun E hE ↦ ⟨E, hE, subset_union_left⟩) ⟨∅, empty_mem, subset_union_right⟩

variable {M : Order.Ideal (Set X)}

/-- Nowhere dense sets are members of every maximal codense ideal. -/
theorem IsMaxCodense.mem_of_isNowhereDense (h : IsMaxCodense M) {N : Set X}
    (hN : IsNowhereDense N) : N ∈ M := by
  refine (h.mem_or N).resolve_right ?_
  rintro ⟨E, hE, U, hU, hne, hUE⟩
  have h1 : (U \ closure N).Nonempty := by
    by_contra hn
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hn
    exact (hne.mono (interior_maximal hn hU)).ne_empty hN
  obtain ⟨x, hx, hxE⟩ := h.codense E hE _ (hU.sdiff isClosed_closure) h1
  exact (hUE hx.1).elim hxE fun h ↦ hx.2 (subset_closure h)

/-- A set and its complement are not both members of a codense ideal. -/
theorem IsMaxCodense.compl_notMem [Nonempty X] (h : IsMaxCodense M) {A : Set X} (hA : A ∈ M) :
    Aᶜ ∉ M := fun hc ↦ by
  obtain ⟨x, -, hx⟩ := h.codense _ (union_mem hA hc) univ isOpen_univ univ_nonempty
  exact hx (by rw [union_compl_self]; trivial)

/-- In a `T₁` space without isolated points, a relatively discrete set is nowhere dense. -/
theorem isNowhereDense_of_discreteTopology [T1Space X] [PerfectSpace X] {S : Set X}
    [DiscreteTopology S] : IsNowhereDense S := by
  refine not_nonempty_iff_eq_empty.1 fun hne ↦ ?_
  obtain ⟨x, hx⟩ := hne
  obtain ⟨a, ha, haS⟩ := mem_closure_iff.1 (interior_subset hx) _ isOpen_interior hx
  obtain ⟨W, hW, hWa⟩ := isOpen_induced_iff.1 (isOpen_discrete ({⟨a, haS⟩} : Set S))
  have haW : a ∈ W := by
    have : (⟨a, haS⟩ : S) ∈ Subtype.val ⁻¹' W := hWa ▸ mem_singleton _
    exact this
  have hsub : interior (closure S) ∩ W ⊆ {a} := by
    rintro y ⟨hy, hyW⟩
    rw [← closure_singleton]
    refine mem_closure_iff.2 fun O hO hyO ↦ ?_
    obtain ⟨z, ⟨hzO, hzW⟩, hzS⟩ := mem_closure_iff.1 (interior_subset hy) _ (hO.inter hW) ⟨hyO, hyW⟩
    have hz : (⟨z, hzS⟩ : S) ∈ Subtype.val ⁻¹' W := hzW
    rw [hWa] at hz
    exact ⟨z, hzO, congrArg Subtype.val (mem_singleton_iff.1 hz)⟩
  have heq : interior (closure S) ∩ W = {a} := hsub.antisymm (singleton_subset_iff.2 ⟨ha, haW⟩)
  exact not_isOpen_singleton a (heq ▸ isOpen_interior.inter hW)

/-- In a Hausdorff space without isolated points, every infinite set contains an infinite nowhere
dense set. -/
theorem exists_infinite_isNowhereDense [T2Space X] [PerfectSpace X] {S : Set X}
    (hS : S.Infinite) : ∃ N ⊆ S, N.Infinite ∧ IsNowhereDense N := by
  have := hS.to_subtype
  obtain ⟨s, hs, hd⟩ := exists_infinite_discreteTopology S
  refine ⟨Subtype.val '' s, Subtype.coe_image_subset _ _, hs.image Subtype.val_injective.injOn, ?_⟩
  have : DiscreteTopology (Subtype.val '' s) :=
    (IsEmbedding.subtypeVal.homeomorphImage s).symm.isEmbedding.discreteTopology
  exact isNowhereDense_of_discreteTopology

end Maximal

/-! ### The refinement -/

/-- The set `X`, with the topology in which a neighbourhood of `x` contains an open set of `X`
minus a member of the ideal `J x`. -/
@[ext]
structure LocalRefinement {X : Type u} (J : X → Order.Ideal (Set X)) : Type u where
  /-- The underlying point. -/
  val : X

namespace LocalRefinement

variable {X : Type u} {J : X → Order.Ideal (Set X)}

/-- The identity map from the refinement to the original space. -/
def toBase : LocalRefinement J ≃ X := ⟨val, mk, fun _ ↦ rfl, fun _ ↦ rfl⟩

/-- The refinement of a space with two points has two points. -/
instance [Nontrivial X] : Nontrivial (LocalRefinement J) := (toBase (J := J)).nontrivial

/-- The refinement of a nonempty space is nonempty. -/
instance [Nonempty X] : Nonempty (LocalRefinement J) := (toBase (J := J)).nonempty

variable [TopologicalSpace X]

/-- The topology of the refinement. -/
instance : TopologicalSpace (LocalRefinement J) where
  IsOpen W := ∀ x ∈ W, ∃ U : Set X, IsOpen U ∧ toBase x ∈ U ∧
    ∃ E ∈ J (toBase x), U \ E ⊆ toBase.symm ⁻¹' W
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, ∅, empty_mem, fun _ _ ↦ mem_univ _⟩
  isOpen_inter W V hW hV := by
    rintro x ⟨h1, h2⟩
    obtain ⟨U, hU, hx, E, hE, h⟩ := hW x h1
    obtain ⟨U', hU', hx', E', hE', h'⟩ := hV x h2
    exact ⟨U ∩ U', hU.inter hU', ⟨hx, hx'⟩, E ∪ E', union_mem hE hE', fun y hy ↦
      ⟨h ⟨hy.1.1, fun hh ↦ hy.2 (.inl hh)⟩, h' ⟨hy.1.2, fun hh ↦ hy.2 (.inr hh)⟩⟩⟩
  isOpen_sUnion S hS := by
    rintro x ⟨W, hW, hx⟩
    obtain ⟨U, hU, hxU, E, hE, h⟩ := hS W hW x hx
    exact ⟨U, hU, hxU, E, hE, fun y hy ↦ ⟨W, hW, h hy⟩⟩

/-- Open sets contain, around each point `x`, an open set of `X` minus a member of `J x`. -/
theorem isOpen_iff {W : Set (LocalRefinement J)} : IsOpen W ↔
    ∀ x ∈ W, ∃ U : Set X, IsOpen U ∧ toBase x ∈ U ∧
      ∃ E ∈ J (toBase x), U \ E ⊆ toBase.symm ⁻¹' W := Iff.rfl

/-- The refinement is finer than the original topology. -/
theorem continuous_toBase : Continuous (toBase : LocalRefinement J → X) :=
  ⟨fun U hU ↦ isOpen_iff.2 fun _ hx ↦ ⟨U, hU, hx, ∅, empty_mem, fun _ hy ↦ hy.1⟩⟩

/-- A set is closed if it is a member of the ideals at all points outside it. -/
theorem isClosed_of_mem {E : Set X} (hE : ∀ x ∉ E, E ∈ J x) :
    IsClosed (toBase (J := J) ⁻¹' E) := by
  rw [← isOpen_compl_iff]
  exact isOpen_iff.2 fun x hx ↦ ⟨univ, isOpen_univ, mem_univ _, E, hE _ hx, fun _ hy ↦ hy.2⟩

/-- A countable dispersion set of the original space is one of the refinement. -/
theorem hasCountableDispersionSet_of_base (h : HasCountableDispersionSet X) :
    HasCountableDispersionSet (LocalRefinement J) := by
  obtain ⟨D, hD, ht⟩ := h
  refine ⟨toBase ⁻¹' D, hD.preimage toBase.injective, fun A hAD hA x hx y hy ↦
    toBase.injective (ht _ (image_subset_iff.2 hAD) (hA.image _ continuous_toBase.continuousOn)
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))⟩

/-- A set that is a member of all the ideals is discrete. -/
theorem isDiscrete_of_mem {E : Set X} (hE : ∀ x, E ∈ J x) :
    IsDiscrete (toBase (J := J) ⁻¹' E) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun x _ ↦
    ⟨(toBase ⁻¹' (E \ {toBase x}))ᶜ, (isClosed_of_mem fun y _ ↦
      mem_mono (hE y) sdiff_subset).isOpen_compl, ?_⟩
  ext y
  constructor
  · rintro ⟨h1, h2⟩
    exact by_contra fun h ↦ h1 ⟨h2, fun e ↦ h (toBase.injective e)⟩
  · rintro rfl
    exact ⟨fun h ↦ h.2 rfl, ‹_›⟩

/-- An uncountable set that is a member of all the ideals excludes the Lindelöf property. -/
theorem not_lindelofSpace {E : Set X} (hE : ∀ x, E ∈ J x) (hu : ¬E.Countable) :
    ¬LindelofSpace (LocalRefinement J) := fun h ↦ hu <| by
  have := ((isClosed_of_mem fun x _ ↦ hE x).isLindelof.countable_of_isDiscrete
    (isDiscrete_of_mem hE)).image toBase
  rwa [toBase.surjective.image_preimage] at this

/-- Compact sets are finite if every infinite set contains an infinite member of all the
ideals. -/
theorem anticompactSpace (h : ∀ S : Set X, S.Infinite → ∃ N ⊆ S, N.Infinite ∧ ∀ x, N ∈ J x) :
    AnticompactSpace (LocalRefinement J) := by
  refine ⟨fun K hK ↦ not_infinite.1 fun hi ↦ ?_⟩
  obtain ⟨N, hNK, hN, hNJ⟩ := h (toBase '' K) (hi.image toBase.injective.injOn)
  have h1 : IsCompact (toBase (J := J) ⁻¹' N) :=
    hK.of_isClosed_subset (isClosed_of_mem fun x _ ↦ hNJ x) fun x hx ↦ by
      obtain ⟨y, hy, hyx⟩ := hNK hx
      exact toBase.injective hyx ▸ hy
  have h2 := (h1.finite (isDiscrete_of_mem hNJ)).image toBase
  rw [toBase.surjective.image_preimage] at h2
  exact hN h2

/-! ### The standing assumptions -/

/-- All the ideals are contained in the maximal codense ideal `M`, and outside the closed member
`T` of `M` they are equal to it. -/
structure IsLocal (J : X → Order.Ideal (Set X)) (M : Order.Ideal (Set X)) (T : Set X) : Prop where
  /-- The ideal is a maximal codense ideal. -/
  max : IsMaxCodense M
  /-- The ideals at the points are smaller. -/
  le : ∀ x, J x ≤ M
  /-- Outside the exceptional set the ideals are equal to the maximal one. -/
  eq : ∀ x ∉ T, J x = M
  /-- The exceptional set is closed. -/
  isClosed : IsClosed T
  /-- The exceptional set is a member. -/
  mem : T ∈ M

/-- The case without exceptional points. -/
theorem IsLocal.const {M : Order.Ideal (Set X)} (h : IsMaxCodense M) :
    IsLocal (fun _ ↦ M) M ∅ :=
  ⟨h, fun _ ↦ le_rfl, fun _ _ ↦ rfl, isClosed_empty, empty_mem⟩

namespace IsLocal

variable {M : Order.Ideal (Set X)} {T : Set X} (h : IsLocal J M T)
include h

/-- An open set of `X` that misses the exceptional set stays open after the removal of a member
of the maximal ideal. -/
theorem isOpen_diff {U E : Set X} (hU : IsOpen U) (hUT : Disjoint U T) (hE : E ∈ M) :
    IsOpen (toBase (J := J) ⁻¹' (U \ E)) :=
  isOpen_iff.2 fun _ hx ↦ ⟨U, hU, hx.1, E,
    (h.eq _ (disjoint_left.1 hUT hx.1)).symm ▸ hE, fun _ hy ↦ hy⟩

/-- The refinement by the whole maximal ideal is finer. -/
theorem continuous_ofIdeal : Continuous (fun x : IdealRefinement M ↦
    (toBase.symm (IdealRefinement.toBase x) : LocalRefinement J)) :=
  ⟨fun _ hW ↦ IdealRefinement.isOpen_iff.2 fun _ hx ↦
    have ⟨U, hU, hxU, E, hE, hUE⟩ := isOpen_iff.1 hW _ hx
    ⟨U, hU, hxU, E, h.le _ hE, hUE⟩⟩

/-- Every nonempty open set of the refinement contains a nonempty open set of `X` minus a member
of the maximal ideal. -/
theorem exists_diff_subset {W : Set (LocalRefinement J)} (hW : IsOpen W)
    {x : LocalRefinement J} (hx : x ∈ W) : ∃ U : Set X, IsOpen U ∧ toBase x ∈ U ∧
      ∃ E ∈ M, U \ E ⊆ toBase.symm ⁻¹' W := by
  obtain ⟨U, hU, hxU, E, hE, hUE⟩ := isOpen_iff.1 hW x hx
  exact ⟨U, hU, hxU, E, h.le _ hE, hUE⟩

/-- Connected subsets on which the maximal ideal is codense stay connected. -/
theorem isPreconnected {A : Set X} (hA : IsPreconnected A)
    (hJ : IdealRefinement.CodenseOn M A) : IsPreconnected (toBase (J := J) ⁻¹' A) := by
  have := (IdealRefinement.isPreconnected hA hJ).image _ h.continuous_ofIdeal.continuousOn
  refine (congrArg IsPreconnected ?_).mp this
  exact subset_antisymm (image_subset_iff.2 fun _ hx ↦ hx) fun x hx ↦
    ⟨IdealRefinement.toBase.symm (toBase x), hx, rfl⟩

/-- The refinement of a connected space is connected. -/
theorem preconnectedSpace [PreconnectedSpace X] : PreconnectedSpace (LocalRefinement J) :=
  ⟨by simpa using h.isPreconnected isPreconnected_univ h.max.codense.codenseOn_univ⟩

omit h in
/-- The refinement is strongly connected only if the original space is. -/
theorem not_stronglyConnectedSpace (hX : ¬StronglyConnectedSpace X) :
    ¬StronglyConnectedSpace (LocalRefinement J) := fun hs ↦
  hX ⟨fun f x y ↦ hs.apply_eq_apply (f.comp ⟨_, continuous_toBase (J := J)⟩) (toBase.symm x)
    (toBase.symm y)⟩

/-- The refinement of a pseudocompact space is pseudocompact. -/
theorem pseudocompactSpace [PseudocompactSpace X] : PseudocompactSpace (LocalRefinement J) := by
  have hp : PseudocompactSpace (IdealRefinement M) := h.max.codense.pseudocompactSpace_iff.2 ‹_›
  refine ⟨fun f ↦ ?_⟩
  have := hp.bddAbove_and_bddBelow_range (f.comp ⟨_, h.continuous_ofIdeal⟩)
  rwa [show range (f.comp ⟨_, h.continuous_ofIdeal⟩) = range f from
    ((IdealRefinement.toBase.trans toBase.symm).surjective).range_comp f] at this

omit h in
/-- The refinement is pseudocompact only if the original space is. -/
theorem not_pseudocompactSpace (hX : ¬PseudocompactSpace X) :
    ¬PseudocompactSpace (LocalRefinement J) := fun hp ↦ hX ⟨fun f ↦ by
  have := hp.bddAbove_and_bddBelow_range (f.comp ⟨_, continuous_toBase (J := J)⟩)
  rwa [show range (f.comp ⟨_, continuous_toBase (J := J)⟩) = range f from
    toBase.surjective.range_comp f] at this⟩

omit h in
/-- The refinement of a functionally Hausdorff space is functionally Hausdorff. -/
theorem functionallyHausdorffSpace [FunctionallyHausdorffSpace X] :
    FunctionallyHausdorffSpace (LocalRefinement J) := ⟨fun x y hxy ↦ by
  obtain ⟨f, hx, hy⟩ :=
    FunctionallyHausdorffSpace.exists_continuousMap _ _ (toBase.injective.ne hxy)
  exact ⟨f.comp ⟨_, continuous_toBase (J := J)⟩, hx, hy⟩⟩

/-- The refinement inherits the countable chain condition. -/
theorem countableChainCondition (hX : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable) :
    ∀ S : Set (Set (LocalRefinement J)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro S hS hd
  let e : IdealRefinement M ≃ LocalRefinement J := IdealRefinement.toBase.trans toBase.symm
  have := h.max.codense.ccc_iff.2 hX ((e ⁻¹' ·) '' S) (forall_mem_image.2 fun s hs ↦
      ⟨(hS s hs).1.preimage h.continuous_ofIdeal, (hS s hs).2.preimage e.surjective⟩) (by
    rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne
    exact (hd hs ht fun e ↦ hne (e ▸ rfl)).preimage _)
  exact countable_of_injective_of_countable_image (preimage_injective.2 e.surjective).injOn this

/-! ### Connected subsets -/

/-- The complement of a connected subset with two points is a member of the maximal ideal. -/
theorem compl_mem_of_isPreconnected [T1Space X]
    (hX : ∀ A : Set X, IsPreconnected A → IsNowhereDense A ∨ Dense A)
    (hT : IsTotallyDisconnected T) {A : Set (LocalRefinement J)} (hA : IsPreconnected A)
    (hn : ¬A.Subsingleton) : (toBase '' A)ᶜ ∈ M := by
  have hA' := hA.image _ (continuous_toBase (J := J)).continuousOn
  -- a point that is isolated in `A` is all of `A`
  have key : ∀ a ∈ A, toBase a ∉ T → ∀ E ∈ M, ∀ U : Set X, IsOpen U → toBase a ∈ U →
      U ∩ toBase '' A ⊆ E → False := by
    intro a ha haT E hE U hU haU hUE
    have ho := h.isOpen_diff (hU.inter h.isClosed.isOpen_compl)
      (disjoint_left.2 fun x hx ↦ hx.2) (mem_mono hE (sdiff_subset (t := {toBase a})))
    have hc : IsClosed ({a} : Set (LocalRefinement J)) := by
      have := (isClosed_singleton (x := toBase a)).preimage (continuous_toBase (J := J))
      rwa [← image_singleton, toBase.injective.preimage_image] at this
    have hcov : A ⊆ toBase ⁻¹' ((U ∩ Tᶜ) \ (E \ {toBase a})) ∪ {a}ᶜ := fun x _ ↦ by
      by_cases hxa : x = a
      · subst hxa
        exact .inl ⟨⟨haU, haT⟩, fun h ↦ h.2 rfl⟩
      · exact .inr hxa
    obtain ⟨b, hbA, hba⟩ : ∃ b ∈ A, b ≠ a := by
      by_contra! hb
      exact hn fun x hx y hy ↦ (hb x hx).trans (hb y hy).symm
    obtain ⟨x, hxA, hx, hxa⟩ := hA _ _ ho hc.isOpen_compl hcov
      ⟨a, ha, ⟨haU, haT⟩, fun h ↦ h.2 rfl⟩ ⟨b, hbA, hba⟩
    exact hx.2 ⟨hUE ⟨hx.1.1, mem_image_of_mem _ hxA⟩, fun e ↦ hxa (toBase.injective e)⟩
  rcases hX _ hA' with hnd | hd
  · exfalso
    obtain ⟨a, ha, haT⟩ : ∃ a ∈ A, toBase a ∉ T := by
      by_contra! hAT
      exact hn fun x hx y hy ↦ toBase.injective
        (hT _ (image_subset_iff.2 hAT) hA' (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
    exact key a ha haT _ (h.max.mem_of_isNowhereDense hnd) univ isOpen_univ trivial
      inter_subset_right
  · refine (h.max.mem_or _).resolve_right ?_
    rintro ⟨E, hE, U, hU, hne, hUE⟩
    have hne' : (U ∩ Tᶜ).Nonempty := by
      obtain ⟨x, hx, hxT⟩ := h.max.codense _ h.mem U hU hne
      exact ⟨x, hx, hxT⟩
    obtain ⟨_, hxU, a, ha, rfl⟩ := hd.inter_open_nonempty _
      (hU.inter h.isClosed.isOpen_compl) hne'
    refine key a ha hxU.2 E hE U hU hxU.1 ?_
    rintro _ ⟨hx, hxA⟩
    exact (hUE hx).resolve_right fun h ↦ h hxA

variable [T1Space X] [PreconnectedSpace X]
  (hX : ∀ A : Set X, IsPreconnected A → IsNowhereDense A ∨ Dense A)
  (hT : IsTotallyDisconnected T)
include hX hT

/-- The refinement is widely connected: its connected subsets with two points are dense. -/
theorem widelyConnectedSpace : WidelyConnectedSpace (LocalRefinement J) where
  __ := h.preconnectedSpace
  dense_of_preconnected A hA hn := by
    have hc := h.compl_mem_of_isPreconnected hX hT hA hn
    refine dense_iff_inter_open.2 fun W hW ⟨x, hx⟩ ↦ ?_
    obtain ⟨U, hU, hxU, E, hE, hUE⟩ := h.exists_diff_subset hW hx
    obtain ⟨y, hyU, hy⟩ := h.max.codense _ (union_mem hE hc) U hU ⟨_, hxU⟩
    obtain ⟨z, hz, rfl⟩ := not_notMem.1 fun hh ↦ hy (.inr hh)
    exact ⟨z, hUE ⟨hyU, fun hh ↦ hy (.inl hh)⟩, hz⟩

/-- The refinement is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace (LocalRefinement J) where
  __ := h.preconnectedSpace
  partition_subsingleton A B hA hB hd _ := by
    by_contra! hn
    have hnA : ¬A.Subsingleton := not_subsingleton_iff.2 hn.1
    have hnB : ¬B.Subsingleton := not_subsingleton_iff.2 hn.2
    obtain ⟨a, ha⟩ := hn.1.nonempty
    obtain ⟨x, -, hx⟩ := h.max.codense _ (union_mem (h.compl_mem_of_isPreconnected hX hT hA hnA)
      (h.compl_mem_of_isPreconnected hX hT hB hnB)) univ isOpen_univ ⟨toBase a, trivial⟩
    have h1 : x ∈ toBase '' A := not_notMem.1 fun hh ↦ hx (.inl hh)
    have h2 : x ∈ toBase '' B := not_notMem.1 fun hh ↦ hx (.inr hh)
    exact (disjoint_image_iff toBase.injective).2 hd |>.le_bot ⟨h1, h2⟩

/-- The refinement has no dispersion point. -/
theorem not_hasDispersionPoint [Nontrivial X] : ¬HasDispersionPoint (LocalRefinement J) := by
  have := h.widelyConnectedSpace hX hT
  have : T1Space (LocalRefinement J) :=
    t1Space_of_injective_of_continuous toBase.injective continuous_toBase
  exact WidelyConnectedSpace.not_hasDispersionPoint

omit [PreconnectedSpace X] in
/-- If the complement of a countable set is a member of the maximal ideal, then the set is a
dispersion set. -/
theorem hasCountableDispersionSet {D : Set X} (hD : D.Countable) (hDM : Dᶜ ∈ M) :
    HasCountableDispersionSet (LocalRefinement J) := by
  refine ⟨toBase ⁻¹' D, hD.preimage toBase.injective, fun A hAD hA ↦ by_contra fun hn ↦ ?_⟩
  obtain ⟨a, -⟩ := (not_subsingleton_iff.1 hn).nonempty
  have : Nonempty X := ⟨toBase a⟩
  refine h.max.compl_notMem hDM (mem_mono (h.compl_mem_of_isPreconnected hX hT hA hn) ?_)
  rw [compl_compl]
  rintro x hx ⟨a, ha, rfl⟩
  exact hAD ha hx

end IsLocal

/-! ### Countable sets, category and covers -/

namespace IsLocal

variable {M : Order.Ideal (Set X)} {T : Set X} (h : IsLocal J M T)
include h

/-- A countable member of the maximal ideal with connected complement is not a dispersion set. -/
theorem not_hasCountableDispersionSet
    (hc : ∀ D : Set X, D.Countable → D ∈ M ∧ IsPreconnected Dᶜ ∧ ¬Dᶜ.Subsingleton) :
    ¬HasCountableDispersionSet (LocalRefinement J) := by
  rintro ⟨D, hD, ht⟩
  obtain ⟨h1, h2, h3⟩ := hc _ (hD.image toBase)
  refine h3 fun x hx y hy ↦ toBase.symm.injective (ht _ ?_ (h.isPreconnected h2 ?_) hx hy)
  · exact fun z hz hzD ↦ hz (mem_image_of_mem _ hzD)
  · rintro E hE U hU ⟨z, hz, -⟩
    obtain ⟨y, hy, hyE⟩ := h.max.codense _ (union_mem hE h1) U hU ⟨z, hz⟩
    exact ⟨y, ⟨hy, fun hh ↦ hyE (.inr hh)⟩, fun hh ↦ hyE (.inl hh)⟩

/-- If the complement of a countable set is a member of the maximal ideal, then the refinement is
separable. -/
theorem separableSpace {D : Set X} (hD : D.Countable) (hDM : Dᶜ ∈ M) :
    SeparableSpace (LocalRefinement J) := by
  refine ⟨toBase ⁻¹' D, hD.preimage toBase.injective, dense_iff_inter_open.2 ?_⟩
  rintro W hW ⟨x, hx⟩
  obtain ⟨U, hU, hxU, E, hE, hUE⟩ := h.exists_diff_subset hW hx
  obtain ⟨y, hyU, hy⟩ := h.max.codense _ (union_mem hE hDM) U hU ⟨_, hxU⟩
  exact ⟨toBase.symm y, hUE ⟨hyU, fun hh ↦ hy (.inl hh)⟩, not_notMem.1 fun hh ↦ hy (.inr hh)⟩

/-- The refinement is not semiregular if the maximal ideal has a dense member. -/
theorem not_semiregularSpace [Nonempty X] {E : Set X} (hE : E ∈ M) (hd : Dense E) :
    ¬SemiregularSpace (LocalRefinement J) := by
  intro hs
  obtain ⟨x, -, hx⟩ := h.max.codense _ (union_mem hE h.mem) univ isOpen_univ univ_nonempty
  have ho := h.isOpen_diff h.isClosed.isOpen_compl disjoint_compl_left hE
  obtain ⟨W, hW, hxW, hWE⟩ := hs.isTopologicalBasis.mem_nhds_iff.1
    (ho.mem_nhds (x := toBase.symm x) ⟨fun hh ↦ hx (.inr hh), fun hh ↦ hx (.inl hh)⟩)
  have hWo : IsOpen W := by rw [← show _ = W from hW]; exact isOpen_interior
  obtain ⟨U, hU, hxU, F, hF, hUF⟩ := h.exists_diff_subset hWo hxW
  have h1 : toBase ⁻¹' U ⊆ W := by
    rw [← show _ = W from hW]
    refine interior_maximal (fun y hy ↦ mem_closure_iff.2 fun V hV hyV ↦ ?_)
      (hU.preimage continuous_toBase)
    obtain ⟨U', hU', hyU', F', hF', hUF'⟩ := h.exists_diff_subset hV hyV
    obtain ⟨z, hz, hzF⟩ := h.max.codense _ (union_mem hF hF') _ (hU.inter hU') ⟨_, hy, hyU'⟩
    exact ⟨toBase.symm z, hUF' ⟨hz.2, fun hh ↦ hzF (.inr hh)⟩, hUF ⟨hz.1, fun hh ↦ hzF (.inl hh)⟩⟩
  obtain ⟨z, hzU, hzE⟩ := hd.inter_open_nonempty U hU ⟨_, hxU⟩
  exact (hWE (h1 (a := toBase.symm z) hzU)).2 hzE

/-- The refinement is meagre if countably many members of the maximal ideal cover the space. -/
theorem isMeagre_univ {E : ℕ → Set X} (hE : ∀ n, E n ∈ M) (hc : ⋃ n, E n = univ) :
    IsMeagre (univ : Set (LocalRefinement J)) := by
  have hn : ∀ n, IsNowhereDense (toBase (J := J) ⁻¹' (E n ∪ T)) := fun n ↦ by
    have hcl : IsClosed (toBase (J := J) ⁻¹' (E n ∪ T)) := isClosed_of_mem fun x hx ↦
      (h.eq x fun hh ↦ hx (.inr hh)).symm ▸ union_mem (hE n) h.mem
    rw [hcl.isNowhereDense_iff]
    refine not_nonempty_iff_eq_empty.1 fun ⟨x, hx⟩ ↦ ?_
    obtain ⟨U, hU, hxU, F, hF, hUF⟩ := h.exists_diff_subset isOpen_interior hx
    obtain ⟨y, hy, hyF⟩ :=
      h.max.codense _ (union_mem hF (union_mem (hE n) h.mem)) U hU ⟨_, hxU⟩
    exact hyF (.inr (interior_subset (s := toBase (J := J) ⁻¹' (E n ∪ T))
      (hUF ⟨hy, fun hh ↦ hyF (.inl hh)⟩)))
  refine (isMeagre_iUnion fun n ↦ (hn n).isMeagre).mono fun x _ ↦ ?_
  obtain ⟨n, hx⟩ := mem_iUnion.1 (hc ▸ mem_univ (toBase x) : toBase x ∈ ⋃ n, E n)
  exact mem_iUnion.2 ⟨n, .inl hx⟩

/-- If increasing members of the maximal ideal cover the space, and if the exceptional set is
compact in the refinement, then the refinement is countably metacompact. -/
theorem countablyMetacompactSpace {E : ℕ → Set X} (hE : ∀ n, E n ∈ M)
    (hm : Monotone E) (hc : ⋃ n, E n = univ) (hTc : IsCompact (toBase (J := J) ⁻¹' T)) :
    CountablyMetacompactSpace (LocalRefinement J) := by
  refine countablyMetacompactSpace_of_open_envelopes fun F hF hFm hFe ↦ ?_
  obtain ⟨N, hN⟩ := hTc.elim_directed_family_closed F hF (by simp [hFe])
    hFm.directed_ge
  refine ⟨fun n ↦ if N ≤ n then F n ∪ toBase ⁻¹' (Tᶜ \ E n) else univ, fun n ↦ ?_, fun n ↦ ?_,
    eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  · dsimp only
    split_ifs with hn
    · refine isOpen_iff.2 fun x hx ↦ ?_
      have hxT : toBase x ∉ T :=
        hx.elim (fun hxF hxT ↦ disjoint_left.1 hN hxT (hFm hn hxF)) fun hx ↦ hx.1
      exact ⟨Tᶜ, h.isClosed.isOpen_compl, hxT, E n, (h.eq _ hxT).symm ▸ hE n, fun y hy ↦ .inr hy⟩
    · exact isOpen_univ
  · dsimp only
    split_ifs
    · exact subset_union_left
    · exact subset_univ _
  · obtain ⟨k, hk⟩ := mem_iUnion.1 (hc ▸ mem_univ (toBase x) : toBase x ∈ ⋃ n, E n)
    obtain ⟨m, hmx⟩ : ∃ m, x ∉ F m := by
      by_contra! hh
      exact eq_empty_iff_forall_notMem.1 hFe x (mem_iInter.2 hh)
    have := mem_iInter.1 hx (N ⊔ (k ⊔ m))
    simp only [le_sup_left, ite_true] at this
    rcases this with hh | hh
    · exact hmx (hFm (le_sup_right.trans le_sup_right) hh)
    · exact hh.2 (hm (le_sup_left.trans le_sup_right) hk)

/-- A sequence whose range is a member of all the ideals, and all of whose tails are dense in the
original space, excludes countable paracompactness. -/
theorem not_countablyParacompactSpace [Nonempty X] {q : ℕ → X} (hq : Function.Injective q)
    (hr : ∀ x, range q ∈ J x) (hd : ∀ n, Dense (q '' Ici n)) :
    ¬CountablyParacompactSpace (LocalRefinement J) := by
  intro hp
  obtain ⟨G, hG, hFG, -, hGd⟩ := hp.exists_open_iInter_closure_eq_empty
    (F := fun n ↦ toBase (J := J) ⁻¹' (q '' Ici n))
    (fun n ↦ isClosed_of_mem fun x _ ↦ mem_mono (hr x) (image_subset_range _ _))
    (fun m n hmn ↦ preimage_mono (image_mono (Ici_subset_Ici.2 hmn))) (by
      refine eq_empty_of_forall_notMem fun y hy ↦ ?_
      obtain ⟨k, -, hk⟩ := mem_iInter.1 hy 0
      obtain ⟨m, hm, hmk⟩ := mem_iInter.1 hy (k + 1)
      exact absurd (hq (hmk.trans hk.symm)) (Nat.ne_of_gt hm))
  let x : LocalRefinement J := Classical.arbitrary _
  refine eq_empty_iff_forall_notMem.1 hGd x (mem_iInter.2 fun n ↦
    mem_closure_iff.2 fun W hW hx ↦ ?_)
  obtain ⟨U, hU, hxU, E, hE, hUE⟩ := h.exists_diff_subset hW hx
  obtain ⟨y, hyU, hy⟩ := (hd n).inter_open_nonempty U hU ⟨_, hxU⟩
  obtain ⟨U', hU', hyU', E', hE', hUE'⟩ :=
    h.exists_diff_subset (hG n) (hFG n (a := toBase.symm y) hy)
  obtain ⟨z, hz, hzE⟩ := h.max.codense _ (union_mem hE hE') _ (hU.inter hU') ⟨y, hyU, hyU'⟩
  exact ⟨toBase.symm z, hUE ⟨hz.1, fun hh ↦ hzE (.inl hh)⟩, hUE' ⟨hz.2, fun hh ↦ hzE (.inr hh)⟩⟩

end IsLocal

end LocalRefinement

end TopologyByExample
