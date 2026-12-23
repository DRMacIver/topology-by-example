/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Spaces.RigidGapCompact
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.HahnMazurkiewicz
import TopologyByExample.Theorems.LeafBundle029

/-!
# Local structure and size of compact bouquets of rigid squares

For any family of heights take the one-point compactification of the sum of the correspondingly
punctured rigid squares. Every neighbourhood of the point at infinity contains all but finitely
many of the squares. This makes the bouquet locally path connected, Fréchet–Urysohn and completely
normal, however many squares there are.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace unitInterval OnePoint Filter
open Cardinal hiding univ

namespace TopologyByExample.ThinBouquet.Compact.Indexed

open PuncturedRigidSquareSum (puncture puncture_injective Fiber connected_fiber)

variable {J : Type} (t : J → I)

local instance : T2Space RigidSquare := RigidSquare.t2Space
local instance : CompactSpace RigidSquare := RigidSquare.compactSpace
local instance : MetrizableSpace RigidSquare := RigidSquare.metrizableSpace
local instance : LocallyConnectedSpace RigidSquare := RigidSquare.locallyConnectedSpace
local instance : PathPreconnectedSpace RigidSquare := RigidSquare.pathPreconnectedSpace

local instance fiber_lc (i : J) : LocallyCompactSpace (Fiber (t i)) :=
  isOpen_compl_singleton.locallyCompactSpace

local instance branches_lc : WeaklyLocallyCompactSpace (Branches t) := by
  constructor
  rintro ⟨j, x⟩
  obtain ⟨K, hK, hx⟩ := exists_compact_mem_nhds x
  exact ⟨Sigma.mk j '' K, hK.image continuous_sigmaMk, isOpenMap_sigmaMk.image_mem_nhds hx⟩

private theorem metrizable_branches : MetrizableSpace (Branches t) := by
  let := RigidSquare.isCompletelyMetrizableSpace
  let : ∀ i, IsCompletelyMetrizableSpace (Fiber (t i)) :=
    fun _ ↦ isOpen_compl_singleton.isCompletelyMetrizableSpace
  infer_instance

private noncomputable def recover (i : J) : OnePoint (Fiber (t i)) ≃ₜ RigidSquare :=
  OnePoint.equivOfIsEmbeddingOfRangeEq _ Subtype.val IsEmbedding.subtypeVal Subtype.range_val

/-- The copy of the whole square with index i. -/
private noncomputable def square (i : J) : RigidSquare → Space t :=
  OnePoint.map (Sigma.mk i) ∘ (recover t i).symm

private theorem square_continuous (i : J) : Continuous (square t i) := by
  refine (OnePoint.continuous_map continuous_sigmaMk ?_).comp (recover t i).symm.continuous
  rw [Filter.coclosedCompact_eq_cocompact, Filter.coclosedCompact_eq_cocompact]
  exact IsClosedEmbedding.sigmaMk.tendsto_cocompact

private theorem square_base (i : J) : square t i (puncture (t i)) = ∞ := by
  change square t i (recover t i ∞) = _
  simp only [square, comp_apply, Homeomorph.symm_apply_apply, map_infty]

private theorem square_value (i : J) (x : Fiber (t i)) :
    square t i x.val = (⟨i, x⟩ : Branches t) := by
  change square t i (recover t i x) = _
  simp only [square, comp_apply, Homeomorph.symm_apply_apply, map_some]

private theorem square_cases (i : J) (x : RigidSquare) :
    x = puncture (t i) ∨ ∃ y : Fiber (t i), y.val = x := by
  by_cases h : x = puncture (t i)
  · exact Or.inl h
  · exact Or.inr ⟨⟨x, h⟩, rfl⟩

private theorem square_eq {i j : J} {x y : RigidSquare} (h : square t i x = square t j y) :
    (x = puncture (t i) ∧ y = puncture (t j)) ∨ (i = j ∧ x = y) := by
  rcases square_cases t i x with rfl | ⟨x, rfl⟩ <;> rcases square_cases t j y with rfl | ⟨y, rfl⟩
  · exact Or.inl ⟨rfl, rfl⟩
  · rw [square_base, square_value] at h
    exact (coe_ne_infty _ h.symm).elim
  · rw [square_base, square_value] at h
    exact (coe_ne_infty _ h).elim
  · rw [square_value, square_value] at h
    obtain ⟨rfl, he⟩ := Sigma.mk.inj_iff.mp (coe_injective h)
    exact Or.inr ⟨rfl, congrArg Subtype.val (eq_of_heq he)⟩

private theorem square_injective (i : J) : Injective (square t i) := by
  intro x y h
  rcases square_eq t h with ⟨rfl, rfl⟩ | ⟨-, h⟩
  · rfl
  · exact h

private theorem covered (z : Space t) : z = ∞ ∨ ∃ i x, square t i x = z := by
  induction z using OnePoint.rec with
  | infty => exact Or.inl rfl
  | coe a => exact Or.inr ⟨a.1, a.2.val, square_value t a.1 a.2⟩

/-- A neighbourhood of infinity contains all but finitely many squares. -/
private theorem almost_all {U : Set (Space t)} (hu : U ∈ 𝓝 ∞) :
    {i | ¬range (square t i) ⊆ U}.Finite := by
  obtain ⟨V, hV, ho, hm⟩ := mem_nhds_iff.mp hu
  have hc := ((isOpen_iff_of_mem hm).mp ho).2
  obtain ⟨F, hF⟩ := hc.elim_finite_subcover (fun i ↦ range (Sigma.mk (β := fun j ↦ Fiber (t j)) i))
    (fun _ ↦ isOpen_range_sigmaMk) (fun z _ ↦ mem_iUnion.mpr ⟨z.1, z.2, rfl⟩)
  refine F.finite_toSet.subset fun i hi ↦ ?_
  by_contra hn
  apply hi
  rintro _ ⟨x, rfl⟩
  rcases square_cases t i x with rfl | ⟨y, rfl⟩
  · rw [square_base]
    exact hV hm
  · rw [square_value]
    by_contra hx
    obtain ⟨j, hj, z, hz⟩ := mem_iUnion₂.mp (hF (show (⟨i, y⟩ : Branches t) ∈
      ((↑) ⁻¹' V)ᶜ from fun h ↦ hx (hV h)))
    obtain rfl : j = i := congrArg Sigma.fst hz
    exact hn hj

/-- Any two points lie on two squares sharing the point at infinity. -/
theorem pathPreconnected : PathPreconnectedSpace (Space t) := by
  have h (z : Space t) : Joined ∞ z := by
    rcases covered t z with rfl | ⟨i, x, rfl⟩
    · exact .refl _
    · rw [← square_base t i]
      exact (PathPreconnectedSpace.joined _ _).map (square_continuous t i)
  exact ⟨fun x y ↦ (h x).symm.trans (h y)⟩

/-- At infinity use all of almost every square, and small path connected pieces of the others. -/
theorem locallyPathConnected : LocallyPathConnectedSpace (Space t) := by
  have hl : LocallyInjectivelyPathConnectedSpace RigidSquare :=
    Peano.locallyInjectivelyPathConnectedSpace
  have hp : LocallyPathConnectedSpace RigidSquare := inferInstance
  constructor
  intro z
  refine hasBasis_self.mpr fun U hU ↦ ?_
  induction z using OnePoint.rec with
  | coe a =>
    obtain ⟨i, x⟩ := a
    have ho : IsOpenEmbedding (fun y : Fiber (t i) ↦ ((⟨i, y⟩ : Branches t) : Space t)) :=
      isOpenEmbedding_coe.comp .sigmaMk
    have : LocallyPathConnectedSpace (Fiber (t i)) :=
      isOpen_compl_singleton.locallyPathConnectedSpace
    obtain ⟨V, ⟨hV, hc⟩, hs⟩ := (LocallyPathConnectedSpace.path_connected_basis x).mem_iff.mp
      (ho.continuous.continuousAt.preimage_mem_nhds hU)
    exact ⟨_, ho.isOpenMap.image_mem_nhds hV, hc.image ho.continuous, image_subset_iff.mpr hs⟩
  | infty =>
    have hloc (i : J) : ∃ V : Set RigidSquare, IsOpen V ∧ puncture (t i) ∈ V ∧
        IsPathConnected V ∧ square t i '' V ⊆ U ∧ (range (square t i) ⊆ U → V = univ) := by
      by_cases h : range (square t i) ⊆ U
      · refine ⟨univ, isOpen_univ, trivial, ?_, by rwa [image_univ], fun _ ↦ rfl⟩
        have : PathConnectedSpace RigidSquare :=
          { nonempty := ⟨puncture 0⟩, joined := PathPreconnectedSpace.joined }
        exact isPathConnected_univ
      · obtain ⟨V, ⟨ho, hm, hc⟩, hs⟩ := (isOpen_isPathConnected_basis (puncture (t i))).mem_iff.mp
          ((square_continuous t i).continuousAt.preimage_mem_nhds
            (show U ∈ 𝓝 (square t i (puncture (t i))) by rwa [square_base]))
        exact ⟨V, ho, hm, hc, image_subset_iff.mpr hs, fun h' ↦ (h h').elim⟩
    choose V ho hm hc hs hall using hloc
    let W : Set (Space t) := insert ∞ (⋃ i, square t i '' V i)
    refine ⟨W, ?_, ⟨∞, mem_insert _ _, ?_⟩, ?_⟩
    · have hW : Wᶜ = ⋃ i ∈ {i | ¬range (square t i) ⊆ U}, square t i '' (V i)ᶜ := by
        ext z
        constructor
        · intro hz
          rcases covered t z with rfl | ⟨i, x, rfl⟩
          · exact (hz (mem_insert _ _)).elim
          have hx : x ∉ V i := fun h ↦ hz (Or.inr (mem_iUnion.mpr ⟨i, x, h, rfl⟩))
          refine mem_iUnion₂.mpr ⟨i, fun h ↦ hx ?_, x, hx, rfl⟩
          rw [hall i h]
          trivial
        · rintro hz (hi | hw)
          · obtain ⟨i, -, x, hx, rfl⟩ := mem_iUnion₂.mp hz
            rw [← square_base t i] at hi
            exact hx (square_injective t i hi ▸ hm i)
          · obtain ⟨i, -, x, hx, rfl⟩ := mem_iUnion₂.mp hz
            obtain ⟨j, y, hy, he⟩ := mem_iUnion.mp hw
            rcases square_eq t he with ⟨-, rfl⟩ | ⟨rfl, rfl⟩
            · exact hx (hm i)
            · exact hx hy
      have hcl : IsClosed Wᶜ := by
        rw [hW]
        exact ((almost_all t hU).isCompact_biUnion fun i _ ↦
          (ho i).isClosed_compl.isCompact.image (square_continuous t i)).isClosed
      exact (isClosed_compl_iff.mp hcl).mem_nhds (mem_insert _ _)
    · rintro z (rfl | hz)
      · exact .refl (mem_insert _ _)
      · obtain ⟨i, x, hx, rfl⟩ := mem_iUnion.mp hz
        have h := ((hc i).joinedIn _ (hm i) x hx).map
          (square_continuous t i).continuousOn
        rw [square_base] at h
        exact h.mono fun y hy ↦ Or.inr (mem_iUnion.mpr ⟨i, hy⟩)
    · rintro z (rfl | hz)
      · exact mem_of_mem_nhds hU
      · obtain ⟨i, hi⟩ := mem_iUnion.mp hz
        exact hs i hi

/-- The sum of the punctured squares is metrizable and locally compact. -/
theorem completelyNormal : CompletelyNormalSpace (Space t) :=
  have := metrizable_branches t
  completelyNormalSpace_onePoint

/-- A set accumulating at infinity either does so inside one square, or meets infinitely many
squares. In the second case points in distinct squares converge to infinity. -/
theorem frechetUrysohn : FrechetUrysohnSpace (Space t) := by
  constructor
  intro A z hz
  have inside (i : J) (h : z ∈ closure (A ∩ range (square t i))) : z ∈ seqClosure A := by
    have hc := (square_continuous t i).isClosedMap.closure_image_eq_of_continuous
      (square_continuous t i) (square t i ⁻¹' A)
    rw [image_preimage_eq_inter_range] at hc
    rw [hc] at h
    obtain ⟨x, hx, rfl⟩ := h
    obtain ⟨u, hu, hl⟩ := mem_closure_iff_seq_limit.mp hx
    exact ⟨square t i ∘ u, hu, ((square_continuous t i).tendsto x).comp hl⟩
  induction z using OnePoint.rec with
  | coe a =>
    obtain ⟨i, x⟩ := a
    have ho : IsOpen (((↑) : Branches t → Space t) '' range (Sigma.mk i)) :=
      isOpenEmbedding_coe.isOpenMap _ isOpen_range_sigmaMk
    refine inside i (closure_mono ?_ (ho.inter_closure ⟨mem_image_of_mem _ (mem_range_self x), hz⟩))
    rintro _ ⟨⟨_, ⟨y, rfl⟩, rfl⟩, hy⟩
    exact ⟨hy, y.val, square_value t i y⟩
  | infty =>
    by_cases hm : ∞ ∈ A
    · exact subset_seqClosure hm
    let H := {i | (A ∩ range (square t i)).Nonempty}
    have hsub : A ⊆ ⋃ i ∈ H, A ∩ range (square t i) := by
      intro y hy
      rcases covered t y with rfl | ⟨i, x, rfl⟩
      · exact (hm hy).elim
      · exact mem_iUnion₂.mpr ⟨i, ⟨_, hy, mem_range_self x⟩, hy, mem_range_self x⟩
    by_cases hH : H.Finite
    · have h := closure_mono hsub hz
      rw [hH.closure_biUnion] at h
      obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp h
      exact inside i hi
    · let e := (Set.Infinite.natEmbedding H hH)
      choose a ha using fun n ↦ (e n).property
      refine ⟨a, fun n ↦ (ha n).1, fun U hU ↦ ?_⟩
      have hf : {n | ¬range (square t (e n)) ⊆ U}.Finite :=
        (almost_all t hU).preimage (Subtype.val_injective.comp e.injective).injOn
      rw [← Nat.cofinite_eq_atTop]
      exact mem_map.mpr (hf.subset fun n hn h ↦ hn (h (ha n).2))

/-- If there are uncountably many squares, then infinity has no countable neighbourhood base. -/
theorem not_firstCountable [Uncountable J] : ¬FirstCountableTopology (Space t) := by
  intro h
  obtain ⟨U, hU⟩ := (𝓝 (∞ : Space t)).exists_antitone_basis
  have hc : (⋃ n, {i | ¬range (square t i) ⊆ U n}).Countable :=
    countable_iUnion fun n ↦ (almost_all t (hU.mem n)).countable
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ n, {i | ¬range (square t i) ⊆ U n} := by
    by_contra! hn
    exact not_countable (α := J) (countable_univ_iff.mp (hc.mono fun x _ ↦ hn x))
  obtain ⟨x⟩ := (connected_fiber (t i)).toNonempty
  have hx : square t i x.val ≠ ∞ := by
    rw [square_value]
    exact coe_ne_infty _
  obtain ⟨n, hn⟩ := hU.mem_iff.mp (isOpen_compl_singleton.mem_nhds hx.symm)
  exact hn (not_not.mp (fun h ↦ hi (mem_iUnion.mpr ⟨n, h⟩)) (mem_range_self x.val)) rfl

/-- Uncountably many punctured squares are disjoint nonempty open sets. -/
theorem not_countableChainCondition [Uncountable J] : ¬∀ S : Set (Set (Space t)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro h
  let U (i : J) : Set (Space t) := ((↑) : Branches t → Space t) '' range (Sigma.mk i)
  have hn (i : J) : (U i).Nonempty :=
    ⟨_, _, ⟨(connected_fiber (t i)).toNonempty.some, rfl⟩, rfl⟩
  have hd {i j : J} (hm : (U i ∩ U j).Nonempty) : i = j := by
    obtain ⟨_, ⟨_, ⟨x, rfl⟩, rfl⟩, _, ⟨y, rfl⟩, he⟩ := hm
    exact (congrArg Sigma.fst (coe_injective he)).symm
  have hi : Injective U := fun i j he ↦ hd (by rw [← he, inter_self]; exact hn i)
  refine not_countable (α := J) (countable_univ_iff.mp ?_)
  refine countable_of_injective_of_countable_image hi.injOn (s := univ) ?_
  rw [image_univ]
  apply h
  · rintro _ ⟨i, rfl⟩
    exact ⟨isOpenEmbedding_coe.isOpenMap _ isOpen_range_sigmaMk, hn i⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    exact disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp fun hm ↦
      hne (congrArg U (hd hm)))

/-- One copy of the square has continuum many points, and there are at most continuum many. -/
theorem cardinality [Nonempty J] (hJ : #J ≤ 𝔠) : #(Space t) = 𝔠 := by
  let := RigidSquare.secondCountableTopology
  have hK : #RigidSquare ≤ 𝔠 := cardinal_mk_le_continuum_of_secondCountable_t0
  apply le_antisymm
  · let f : Option (J × RigidSquare) → Space t := fun o ↦ o.elim ∞ fun p ↦ square t p.1 p.2
    have hf : Surjective f := by
      intro z
      rcases covered t z with rfl | ⟨i, x, rfl⟩
      · exact ⟨Option.none, rfl⟩
      · exact ⟨Option.some (i, x), rfl⟩
    refine (mk_le_of_surjective hf).trans ?_
    rw [mk_option, mk_prod, lift_id, lift_id]
    exact add_le_of_le aleph0_le_continuum
      ((mul_le_mul' hJ hK).trans (mul_eq_self aleph0_le_continuum).le)
      (one_le_aleph0.trans aleph0_le_continuum)
  · rw [← mk_Icc_real (zero_lt_one' ℝ)]
    exact mk_le_of_injective
      ((square_injective t (Classical.arbitrary J)).comp puncture_injective)

/-- A copy of the square prevents countable dispersion sets. -/
theorem not_hasCountableDispersionSet [Nonempty J] : ¬HasCountableDispersionSet (Space t) := by
  intro h
  let i := Classical.arbitrary J
  have he := ((square_continuous t i).isClosedEmbedding (square_injective t i)).isEmbedding
  exact RigidSquare.not_hasCountableDispersionSet
    ((Homeomorph.hasCountableDispersionSet_iff he.toHomeomorph).mpr
      (PolishSpaces.hasCountableDispersionSet_subspace _))

/-- The values of a compact bouquet of rigid squares. -/
theorem properties : PathPreconnectedSpace (Space t) ∧ LocallyPathConnectedSpace (Space t) ∧
    CompletelyNormalSpace (Space t) ∧ FrechetUrysohnSpace (Space t) ∧
    (Nonempty J → ¬HasCountableDispersionSet (Space t)) ∧
    (Nonempty J → #J ≤ 𝔠 → #(Space t) = 𝔠) ∧
    (Uncountable J → ¬FirstCountableTopology (Space t) ∧ ¬∀ S : Set (Set (Space t)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  ⟨pathPreconnected t, locallyPathConnected t, completelyNormal t, frechetUrysohn t,
    fun _ ↦ not_hasCountableDispersionSet t, fun _ ↦ cardinality t,
    fun _ ↦ ⟨not_firstCountable t, not_countableChainCondition t⟩⟩

end TopologyByExample.ThinBouquet.Compact.Indexed

namespace TopologyByExample.ThinBouquet.Compact

variable {J : Type} (p : J ↪ Height) (n : ℕ)

/-- The heights are distinct apart from finitely many copies at zero, so there are at most
continuum many arms. -/
theorem cardinality [Nonempty J] : #(Space p n) = 𝔠 := by
  refine Indexed.cardinality (height p n) ?_
  have hJ : #J ≤ 𝔠 := (mk_le_of_injective (Subtype.val_injective.comp p.injective)).trans
    (mk_Icc_real zero_lt_one).le
  rw [mk_sum, lift_id, lift_id]
  exact add_le_of_le aleph0_le_continuum hJ (mk_le_aleph0.trans aleph0_le_continuum)

/-- Uncountably many arms rule out first countability. -/
theorem not_firstCountable [Uncountable J] : ¬FirstCountableTopology (Space p n) :=
  have : Uncountable (J ⊕ Fin n) := Sum.inl_injective.uncountable
  Indexed.not_firstCountable (height p n)

/-- Uncountably many arms rule out the countable chain condition. -/
theorem not_countableChainCondition [Uncountable J] : ¬∀ S : Set (Set (Space p n)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have : Uncountable (J ⊕ Fin n) := Sum.inl_injective.uncountable
  Indexed.not_countableChainCondition (height p n)

end TopologyByExample.ThinBouquet.Compact

namespace TopologyByExample.RepeatedBouquet.Compact

open ThinBouquet.Compact

variable (n : ℕ) [NeZero n]

private theorem uncountable_arms : Uncountable (I × Fin n) := by
  have : Uncountable I := by
    rw [← aleph0_lt_mk_iff, mk_Icc_real zero_lt_one]
    exact aleph0_lt_continuum
  exact (Prod.mk_left_injective (0 : Fin n)).uncountable

/-- The bouquet with n copies at each height has cardinality continuum. -/
theorem cardinality : #(Space n) = 𝔠 := by
  refine Indexed.cardinality (fun j : I × Fin n ↦ j.1) ?_
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' (mk_Icc_real zero_lt_one).le
    (mk_le_aleph0.trans aleph0_le_continuum)).trans (mul_eq_self aleph0_le_continuum).le

/-- The bouquet with n copies at each height is not first countable. -/
theorem not_firstCountable : ¬FirstCountableTopology (Space n) :=
  have := uncountable_arms n
  Indexed.not_firstCountable (fun j : I × Fin n ↦ j.1)

/-- The bouquet with n copies at each height fails the countable chain condition. -/
theorem not_countableChainCondition : ¬∀ S : Set (Set (Space n)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := uncountable_arms n
  Indexed.not_countableChainCondition (fun j : I × Fin n ↦ j.1)

end TopologyByExample.RepeatedBouquet.Compact
