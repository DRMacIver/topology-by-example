/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Spaces.TinyBundle005
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.SparseTwin044

/-!
# `TopologyByExample.Spaces.TangoraProperties`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.TangoraConnected
section _Consolidated_001

/-!
# The connected sets in Tangora's example

Every connected Euclidean open set remains connected after the refinement. The complements of the
two rational classes, however, are both closed and totally disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter TopologicalSpace
open scoped Topology
namespace TopologyByExample.Tangora

/-- Each core contains a dense subset of the usual line consisting of rational points. -/
theorem exists_dense_core (x : ℝ) : ∃ d : Set ℝ, Dense d ∧ d ⊆ core x ∧ d ⊆ rational := by
  rcases core_cases x with h | h | h
  · exact ⟨dyadic, dense_dyadic, (core_of_dyadic h).ge, dyadic_subset_rational⟩
  · exact ⟨other, dense_other, (core_of_other h).ge, sdiff_subset⟩
  · exact ⟨dyadic, dense_dyadic, (core_of_irrational h) ▸
      dyadic_subset_rational.trans (subset_insert _ _), dyadic_subset_rational⟩

/-- Near each point of an open set its closure contains the irrationals of a usual neighbourhood. -/
theorem exists_open_irrationals_subset_closure {s : Set Tangora} (hs : IsOpen s)
    {x : Tangora} (hx : x ∈ s) : ∃ U : Set ℝ, IsOpen U ∧ toReal x ∈ U ∧
      ∀ c ∈ U, c ∉ rational → toReal.symm c ∈ closure s := by
  obtain ⟨U, ⟨hxU, hU⟩, hsub⟩ := (nhds_basis x).mem_iff.1 (hs.mem_nhds hx)
  obtain ⟨d, hd, hdc, hdr⟩ := exists_dense_core (toReal x)
  refine ⟨U, hU, hxU, fun c hc hci ↦ ?_⟩
  apply (mem_closure_iff_nhds_basis (nhds_basis _)).2
  intro W hW
  obtain ⟨p, ⟨hpU, hpW⟩, hpd⟩ := hd.inter_open_nonempty (U ∩ W) (hU.inter hW.2) ⟨c, hc, hW.1⟩
  refine ⟨toReal.symm p, hsub ⟨hpU, hdc hpd⟩, hpW, ?_⟩
  simpa [core_of_irrational hci] using (Or.inr (hdr hpd) : p = c ∨ p ∈ rational)

private theorem euclidean_open_colour {s : Set ℝ} (hs : IsOpen s) {u v : Set Tangora}
    (hu : IsOpen u) (hv : IsOpen v) (hd : Disjoint u v) (hc : toReal ⁻¹' s ⊆ u ∪ v) :
    IsOpen (s ∩ (toReal.symm ⁻¹' u)) := by
  apply isOpen_iff_forall_mem_open.2
  intro x hx
  obtain ⟨U, hU, hxU, hUc⟩ := exists_open_irrationals_subset_closure hu hx.2
  refine ⟨s ∩ U, ?_, hs.inter hU, hx.1, hxU⟩
  intro y hy
  refine ⟨hy.1, ?_⟩
  rcases hc (show toReal.symm y ∈ toReal ⁻¹' s from hy.1) with h | h
  · exact h
  obtain ⟨V, hV, hyV, hVc⟩ := exists_open_irrationals_subset_closure hv h
  obtain ⟨z, ⟨hz, hzV⟩, hzi⟩ := dense_compl_rational.inter_open_nonempty ((s ∩ U) ∩ V)
    ((hs.inter hU).inter hV) ⟨y, hy, hyV⟩
  rcases hc (show toReal.symm z ∈ toReal ⁻¹' s from hz.1) with hzu | hzv
  · exact (Set.disjoint_left.1 (hd.symm.closure_left hu) (hVc z hzV hzi) hzu).elim
  · exact (Set.disjoint_left.1 (hd.closure_left hv) (hUc z hz.2 hzi) hzv).elim

/-- The inverse image of every Euclidean open preconnected set is preconnected. -/
theorem isPreconnected_preimage {s : Set ℝ} (hs : IsOpen s) (hp : IsPreconnected s) :
    IsPreconnected (toReal ⁻¹' s) := by
  apply isPreconnected_iff_subset_of_disjoint.2
  intro u v hu hv hcov hd
  let A := toReal ⁻¹' s ∩ u
  let B := toReal ⁻¹' s ∩ v
  have hA : IsOpen A := (hs.preimage continuous_toReal).inter hu
  have hB : IsOpen B := (hs.preimage continuous_toReal).inter hv
  have hAB : Disjoint A B := Set.disjoint_left.2 fun x hx hy ↦
    Set.eq_empty_iff_forall_notMem.1 hd x ⟨hx.1, hx.2, hy.2⟩
  have hcov' : toReal ⁻¹' s ⊆ A ∪ B := fun x hx ↦
    (hcov hx).elim (fun h ↦ Or.inl ⟨hx, h⟩) (fun h ↦ Or.inr ⟨hx, h⟩)
  have h₁ := euclidean_open_colour hs hA hB hAB hcov'
  have h₂ := euclidean_open_colour hs hB hA hAB.symm (union_comm A B ▸ hcov')
  apply (isPreconnected_iff_subset_of_disjoint.1 hp _ _ h₁ h₂ ?_ ?_).imp
    (fun h x hx ↦ (h hx).2.2) (fun h x hx ↦ (h hx).2.2)
  · intro x hx
    exact (hcov' (show toReal.symm x ∈ toReal ⁻¹' s from hx)).imp (⟨hx, ·⟩) (⟨hx, ·⟩)
  · exact eq_empty_iff_forall_notMem.2 fun _ h ↦ Set.disjoint_left.1 hAB h.2.1.2 h.2.2.2

instance : PreconnectedSpace Tangora :=
  ⟨by simpa using isPreconnected_preimage isOpen_univ isPreconnected_univ⟩

instance : Nonempty Tangora := ⟨toReal.symm 0⟩

instance : Nontrivial Tangora := toReal.symm.injective.nontrivial

/-- The two opposite open rays contain disjoint nondegenerate connected subsets. -/
theorem not_biconnectedSpace : ¬ BiconnectedSpace Tangora := by
  intro h
  have h₁ := isPreconnected_preimage (isOpen_Iio (a := (0 : ℝ))) isPreconnected_Iio
  have h₂ := isPreconnected_preimage (isOpen_Ioi (a := (0 : ℝ))) isPreconnected_Ioi
  rcases BiconnectedSpace.subsingleton_or_subsingleton h₁ h₂
      (Set.disjoint_left.2 fun _ hx hy ↦ lt_asymm hx hy) with ha | hb
  · have he := congrArg toReal (ha (x := toReal.symm (-2)) (y := toReal.symm (-1))
        (by change (-2 : ℝ) < 0; norm_num) (by change (-1 : ℝ) < 0; norm_num))
    norm_num at he
  · have he := congrArg toReal (hb (x := toReal.symm 1) (y := toReal.symm 2)
        (by change (0 : ℝ) < 1; norm_num) (by change (0 : ℝ) < 2; norm_num))
    norm_num at he

private theorem totallyDisconnected_compl_of_dense {d : Set ℝ} (hd : Dense d) :
    IsTotallyDisconnected (toReal ⁻¹' dᶜ) := by
  apply isTotallyDisconnected_of_image continuous_toReal.continuousOn toReal.injective
  rw [image_preimage_eq _ toReal.surjective]
  apply isTotallyDisconnected_iff_lt.2
  intro x _ y _ hxy
  obtain ⟨z, hzd, hz⟩ := hd.exists_between hxy
  exact ⟨z, fun h ↦ h hzd, hz⟩

/-- Tangora's space is covered by two closed totally disconnected sets. -/
theorem closed_totallyDisconnected_cover :
    IsClosed (toReal ⁻¹' dyadicᶜ) ∧ IsTotallyDisconnected (toReal ⁻¹' dyadicᶜ) ∧
    IsClosed (toReal ⁻¹' otherᶜ) ∧ IsTotallyDisconnected (toReal ⁻¹' otherᶜ) ∧
    (toReal ⁻¹' dyadicᶜ) ∪ (toReal ⁻¹' otherᶜ) = univ := by
  obtain ⟨a, ha⟩ := dense_dyadic.nonempty
  obtain ⟨b, hb⟩ := dense_other.nonempty
  have hA : IsOpen (toReal ⁻¹' dyadic) := core_of_dyadic ha ▸ isOpen_core a
  have hB : IsOpen (toReal ⁻¹' other) := core_of_other hb ▸ isOpen_core b
  refine ⟨hA.isClosed_compl, totallyDisconnected_compl_of_dense dense_dyadic,
    hB.isClosed_compl, totallyDisconnected_compl_of_dense dense_other, ?_⟩
  apply eq_univ_of_forall
  intro x
  by_cases hx : toReal x ∈ dyadic
  · exact Or.inr (fun h ↦ h.2 hx)
  · exact Or.inl hx

end TopologyByExample.Tangora

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.TangoraProperties
section _Consolidated_002

/-!
# Covering, category and path properties of Tangora's space

The rationals form a countable dense set. Their complement is a closed discrete set of cardinality
continuum, so compact subsets meet it in finitely many points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter TopologicalSpace Topology Cardinal
open scoped Topology
namespace TopologyByExample.Tangora

/-- The irrationals in the refined topology. -/
def irrationals : Set Tangora := toReal ⁻¹' rationalᶜ

/-- The rational points form a countable subset. -/
theorem countable_rationals : (toReal ⁻¹' rational).Countable :=
  (countable_range ((↑) : ℚ → ℝ)).preimage toReal.injective

/-- The rational points are dense in the refined topology. -/
theorem dense_rationals : Dense (toReal ⁻¹' rational) := by
  intro x
  apply (mem_closure_iff_nhds_basis (nhds_basis x)).2
  intro U hU
  obtain ⟨d, hd, hdc, hdr⟩ := exists_dense_core (toReal x)
  obtain ⟨p, hp, hpd⟩ := hd.inter_open_nonempty U hU.2 ⟨_, hU.1⟩
  exact ⟨toReal.symm p, hdr hpd, hp, hdc hpd⟩

instance : SeparableSpace Tangora := ⟨⟨_, countable_rationals, dense_rationals⟩⟩

/-- The irrational points form a closed subset. -/
theorem isClosed_irrationals : IsClosed irrationals := by
  apply IsOpen.isClosed_compl (s := toReal ⁻¹' rational)
  apply isOpen_iff_mem_nhds.2
  intro x hx
  apply (nhds_basis x).mem_iff.2
  refine ⟨univ, ⟨mem_univ _, isOpen_univ⟩, fun _ hz ↦ ?_⟩
  rcases core_cases (toReal x) with h | h | h
  · exact dyadic_subset_rational (core_of_dyadic h ▸ hz.2)
  · exact (show _ ∈ other from core_of_other h ▸ hz.2).1
  · exact (h hx).elim

/-- The subspace of irrational points is discrete. -/
theorem isDiscrete_irrationals : IsDiscrete irrationals := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.2
  intro x hx
  refine ⟨_, isOpen_core (toReal x), ?_⟩
  ext y
  change (toReal y ∈ core (toReal x) ∧ toReal y ∉ rational) ↔ y = x
  rw [core_of_irrational hx]
  constructor
  · rintro ⟨(he | h), hi⟩
    · exact toReal.injective he
    · exact (hi h).elim
  · rintro rfl
    exact ⟨mem_insert _ _, hx⟩

/-- Tangora’s space has cardinality continuum. -/
theorem cardinality : #Tangora = 𝔠 := (mk_congr toReal).trans mk_real

/-- The irrational subspace has cardinality continuum. -/
theorem cardinal_irrationals : #irrationals = 𝔠 := by
  have : Infinite Tangora := toReal.infinite_iff.2 inferInstance
  have h : #(toReal ⁻¹' rational) < #Tangora := by
    have := countable_rationals.to_subtype
    rw [cardinality]
    exact mk_le_aleph0.trans_lt aleph0_lt_continuum
  exact (mk_compl_of_infinite _ h).trans cardinality

/-- There is a closed discrete subset of cardinality continuum. -/
theorem exists_closed_discrete_continuum_le :
    ∃ s : Set Tangora, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  ⟨_, isClosed_irrationals, isDiscrete_irrationals, cardinal_irrationals.ge⟩

/-- Tangora’s space is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Tangora :=
  countablyMetacompactSpace_of_closed_discrete_countable_compl
    isClosed_irrationals isDiscrete_irrationals (by simpa [irrationals] using countable_rationals)

/-- The Euclidean topology witnesses submetrizability. -/
theorem submetrizableSpace : SubmetrizableSpace Tangora := by
  refine ⟨induced toReal inferInstance, continuous_iff_le_induced.1 continuous_toReal, ?_⟩
  exact @IsEmbedding.metrizableSpace Tangora ℝ (induced toReal inferInstance) _ _ _
    (@IsEmbedding.mk Tangora ℝ (induced toReal inferInstance) _ toReal
      (@IsInducing.induced Tangora ℝ _ toReal) toReal.injective)

/-- The unbounded real coordinate obstructs pseudocompactness. -/
theorem not_pseudocompactSpace : ¬ PseudocompactSpace Tangora := by
  intro ⟨h⟩
  obtain ⟨⟨b, hb⟩, -⟩ := h ⟨toReal, continuous_toReal⟩
  exact (hb ⟨toReal.symm (b + 1), toReal.apply_symm_apply _⟩).not_gt (lt_add_one b)

private theorem singleton_not_open (x : Tangora) : ¬ IsOpen ({x} : Set Tangora) := by
  intro h
  rcases isClopen_iff.1 ⟨isClosed_singleton, h⟩ with he | he <;> simp_all

/-- Tangora’s space is a countable union of nowhere dense subsets. -/
theorem meagre_univ : IsMeagre (univ : Set Tangora) := by
  have hi : IsNowhereDense irrationals := isClosed_isNowhereDense_iff_compl.2
    ⟨isClosed_irrationals.isOpen_compl, by simpa [irrationals] using dense_rationals⟩ |>.2
  have hr : IsMeagre (toReal ⁻¹' rational) := by
    rw [← biUnion_of_singleton (toReal ⁻¹' rational)]
    apply isMeagre_biUnion countable_rationals
    intro x _
    apply IsNowhereDense.isMeagre
    have : NeBot (𝓝[≠] x) :=
      ⟨fun h ↦ singleton_not_open x ((isOpen_singleton_iff_punctured_nhds x).2 h)⟩
    change interior (closure {x}) = ∅
    rw [closure_singleton]
    exact interior_singleton x
  simpa [irrationals, ← preimage_union] using hr.union hi.isMeagre

/-- Tangora’s space is not of second category. -/
theorem not_secondCategory : ¬ ¬ IsMeagre (univ : Set Tangora) :=
  fun h ↦ h meagre_univ

/-- Compact subsets contain only finitely many irrational points and therefore are countable. -/
theorem countable_of_isCompact {K : Set Tangora} (hK : IsCompact K) : K.Countable := by
  have hfin := (hK.inter_left isClosed_irrationals).finite
    (isDiscrete_irrationals.mono inter_subset_left)
  apply (hfin.countable.union countable_rationals).mono
  intro x hx
  by_cases h : toReal x ∈ rational
  · exact Or.inr h
  · exact Or.inl ⟨h, hx⟩

private theorem totallyDisconnected_countable {s : Set Tangora} (h : s.Countable) :
    IsTotallyDisconnected s :=
  isTotallyDisconnected_of_image continuous_toReal.continuousOn toReal.injective
    (h.image toReal).isTotallyDisconnected

/-- Every path in Tangora’s space is constant. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace Tangora := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  have h := totallyDisconnected_countable (countable_of_isCompact (isCompact_range p.continuous))
  exact h _ Subset.rfl (isPreconnected_range p.continuous) ⟨0, p.source⟩ ⟨1, p.target⟩

/-- Tangora’s space is not locally connected. -/
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace Tangora := by
  intro h
  obtain ⟨a, ha⟩ := dense_dyadic.nonempty
  let x := toReal.symm a
  have hA : IsOpen (toReal ⁻¹' dyadic) := core_of_dyadic ha ▸ isOpen_core a
  obtain ⟨V, hV, ho, hx, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 h x _
    (hA.mem_nhds (show x ∈ toReal ⁻¹' dyadic from ha))
  have hcnt : V.Countable :=
    countable_rationals.mono (hV.trans (preimage_mono dyadic_subset_rational))
  have hone := totallyDisconnected_countable hcnt V Subset.rfl hc.isPreconnected
  have he : V = {x} := Subset.antisymm (fun _ hy ↦ hone hy hx) (singleton_subset_iff.2 hx)
  exact singleton_not_open x (he ▸ ho)

/-- Tangora’s space has no basis of regular open sets. -/
theorem not_semiregularSpace : ¬ SemiregularSpace Tangora := by
  obtain ⟨c, hc⟩ := dense_compl_rational.nonempty
  let x := toReal.symm c
  intro ⟨h⟩
  obtain ⟨V, hreg, hxV, hsub⟩ := h.isOpen_iff.1 (isOpen_core c) x (mem_core c)
  have ho : IsOpen V := hreg ▸ isOpen_interior
  obtain ⟨U, ⟨hcU, hU⟩, hUV⟩ := (nhds_basis x).mem_iff.1 (ho.mem_nhds hxV)
  have hcl : toReal ⁻¹' U ⊆ closure V := by
    intro y hy
    apply (mem_closure_iff_nhds_basis (nhds_basis y)).2
    intro W hW
    obtain ⟨d, hd, hdc, hdr⟩ := exists_dense_core (toReal y)
    obtain ⟨p, ⟨hpU, hpW⟩, hpd⟩ := hd.inter_open_nonempty (U ∩ W) (hU.inter hW.2) ⟨_, hy, hW.1⟩
    refine ⟨toReal.symm p, hUV ⟨hpU, ?_⟩, hpW, hdc hpd⟩
    exact (core_of_irrational hc) ▸ Or.inr (hdr hpd)
  have hUV' : toReal ⁻¹' U ⊆ V := hreg ▸ interior_maximal hcl (hU.preimage continuous_toReal)
  have hne : (U \ {c}).Nonempty := (dense_compl_singleton c).inter_open_nonempty U hU ⟨_, hcU⟩
  obtain ⟨p, ⟨hpU, hpc⟩, hpi⟩ := dense_compl_rational.inter_open_nonempty (U \ {c})
    (hU.sdiff isClosed_singleton) hne
  have hp := hsub (hUV' (show toReal.symm p ∈ toReal ⁻¹' U from hpU))
  exact ((core_of_irrational hc ▸ hp : p ∈ insert c rational)).elim hpc hpi

end TopologyByExample.Tangora

end
end _Consolidated_002
