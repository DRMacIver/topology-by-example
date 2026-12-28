/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.SmallDiagonalLimits
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.DeltaSetSpaceFibres
public import TopologyByExample.Theorems.WeaklySigmaDiscreteSum
import Mathlib.Tactic.TypeStar

/-!
# A duplicate with uncountably many isolated copies of each point

The closed original copy is a retract. An original point has so many
copies that each of its Gδ neighbourhoods contains an isolated point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.UncountableDuplicate

/-- The labels of the isolated copies carry the discrete topology. -/
abbrev Tag (X : Type*) := WithDiscreteTopology (X × ℝ)

/-- Forget the topology on the labels. -/
abbrev label {X : Type*} : Tag X ≃ X × ℝ := WithTopology.equiv _ _

/-- The original copy lies over infinity, and each tag occurs only over
the point named by its first coordinate. -/
def carrier (X : Type*) : Set (X × OnePoint (Tag X)) :=
  {p | ∀ d : Tag X, p.2 = ↑d → p.1 = (label d).1}

/-- The duplicate as a subspace of the product. -/
abbrev Space (X : Type*) := ↥(carrier X)

variable {X : Type*}

/-- Project to the original space. -/
def proj (p : Space X) : X := p.val.1

/-- The second projection records the isolated copy or infinity. -/
def tag (p : Space X) : OnePoint (Tag X) := p.val.2

/-- The original point above x. -/
def root (x : X) : Space X := ⟨(x, ∞), fun d h ↦ (infty_ne_coe d h).elim⟩

/-- The isolated copy with label d. -/
def leaf (d : Tag X) : Space X :=
  ⟨((label d).1, ↑d), fun _ h ↦ congrArg (fun t ↦ (label t).1) (coe_injective h)⟩

/-- A finite tag determines its point uniquely. -/
theorem eq_leaf {p : Space X} {d : Tag X} (h : tag p = ↑d) : p = leaf d :=
  Subtype.ext (Prod.ext (p.property d h) h)

/-- Every point is original or isolated. -/
theorem cases_point (p : Space X) : (∃ x, p = root x) ∨ ∃ d, p = leaf d := by
  cases h : tag p using OnePoint.rec with
  | infty => exact Or.inl ⟨proj p, Subtype.ext (Prod.ext rfl h)⟩
  | coe d => exact Or.inr ⟨d, eq_leaf h⟩

instance [Nonempty X] : Nonempty (Space X) := ⟨root (Classical.arbitrary X)⟩

variable [TopologicalSpace X]

/-- The first projection is continuous. -/
theorem continuous_proj : Continuous (proj : Space X → X) :=
  continuous_fst.comp continuous_subtypeVal

/-- The tag projection is continuous. -/
theorem continuous_tag : Continuous (tag : Space X → OnePoint (Tag X)) :=
  continuous_snd.comp continuous_subtypeVal

/-- The original points form a closed copy of X. -/
theorem embedding : IsClosedEmbedding (root : X → Space X) := by
  have hr : Continuous (root : X → Space X) :=
    (continuous_id.prodMk continuous_const).subtype_mk _
  refine ⟨IsEmbedding.of_leftInverse (fun _ ↦ rfl) continuous_proj hr, ?_⟩
  have he : range (root : X → Space X) = tag ⁻¹' {∞} := by
    ext p
    exact ⟨by rintro ⟨x, rfl⟩; rfl, fun h ↦
      ⟨proj p, Subtype.ext (Prod.ext rfl (show tag p = ∞ from h).symm)⟩⟩
  rw [he]
  exact isClosed_infty.preimage continuous_tag

omit [TopologicalSpace X] in
private theorem open_tag (d : Tag X) : IsOpen ({↑d} : Set (OnePoint (Tag X))) := by
  simpa using (isOpenMap_coe ({d} : Set (Tag X)) (isOpen_discrete _))

/-- Each leaf is clopen. -/
theorem clopen_leaf (d : Tag X) : IsClopen ({leaf d} : Set (Space X)) := by
  have he : {leaf d} = tag ⁻¹' {↑d} := by
    ext p
    exact ⟨by rintro rfl; rfl, eq_leaf⟩
  rw [he]
  exact ⟨isClosed_singleton.preimage continuous_tag, (open_tag d).preimage continuous_tag⟩

/-- Compactness follows by viewing the duplicate as a closed subspace. -/
theorem compact [T1Space X] [CompactSpace X] : CompactSpace (Space X) := by
  have hc : IsClosed (carrier X) := by
    have he : carrier X = ⋂ d : Tag X,
        Prod.fst ⁻¹' {(label d).1} ∪ Prod.snd ⁻¹' ({↑d} : Set (OnePoint (Tag X)))ᶜ := by
      ext p
      simp only [carrier, mem_ofPred_eq, mem_iInter, mem_union, mem_preimage,
        mem_singleton_iff, mem_compl_iff]
      exact forall_congr' fun d ↦ ⟨fun h ↦ or_iff_not_imp_right.mpr fun e ↦ h (not_not.mp e),
        fun h e ↦ h.resolve_right (not_not.mpr e)⟩
    rw [he]
    exact isClosed_iInter fun d ↦ (isClosed_singleton.preimage continuous_fst).union
      ((open_tag d).isClosed_compl.preimage continuous_snd)
  exact isCompact_iff_compactSpace.mp hc.isCompact

/-- Hausdorffness is inherited from the ambient product. -/
theorem t2 [T2Space X] : T2Space (Space X) := inferInstance

private theorem finite_omissions {U : Set (Space X)} (ho : IsOpen U) {x : X}
    (hx : root x ∈ U) : {r : ℝ | leaf (label.symm (x, r)) ∉ U}.Finite := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  have h := hv.preimage (show Continuous (fun z : OnePoint (Tag X) ↦ (x, z)) from
    continuous_const.prodMk continuous_id)
  have hk := (isOpen_iff_of_mem (show ∞ ∈ _ from hx)).mp h
  have hi : Function.Injective (fun r : ℝ ↦ label.symm (x, r)) :=
    fun _ _ e ↦ congrArg Prod.snd (label.symm.injective e)
  apply (hk.2.finite_of_discrete.preimage hi.injOn).subset
  intro r hr hm
  apply hr
  change ((label (label.symm (x, r))).1, ↑(label.symm (x, r))) ∈ V
  rw [Equiv.apply_symm_apply]
  exact hm

/-- Every row of leaves is uncountable and converges cofinitely to its root. -/
theorem not_smallDiagonal [Nonempty X] : ¬ SmallDiagonal (Space X) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  let f (r : ℝ) := leaf (label.symm (x, r))
  have hi : Function.Injective f := fun _ _ he ↦
    congrArg Prod.snd (label.symm.injective (coe_injective (congrArg tag he)))
  have ht : Tendsto f cocountable (𝓝 (root x)) :=
    (nhds_basis_opens _).tendsto_right_iff.mpr fun _ hv ↦
      mem_cocountable.mpr (finite_omissions hv.2 hv.1).countable
  exact not_countable (h.countable_of_tendsto ht hi)

/-- A nonempty Gδ always meets a private row of leaves. -/
theorem exists_leaf {A : Set (Space X)} (hg : IsGδ A) (ha : A.Nonempty) :
    ∃ d, leaf d ∈ A := by
  obtain ⟨p, hp⟩ := ha
  rcases cases_point p with ⟨x, rfl⟩ | ⟨d, rfl⟩
  · obtain ⟨U, ho, rfl⟩ := hg.eq_iInter_nat
    let B := ⋃ n, {r : ℝ | leaf (label.symm (x, r)) ∉ U n}
    have hc : B.Countable := countable_iUnion fun n ↦
      (finite_omissions (ho n) (mem_iInter.mp hp n)).countable
    have hne : B ≠ univ := fun he ↦ not_countable_univ (he ▸ hc)
    obtain ⟨r, hr⟩ := (ne_univ_iff_exists_notMem B).mp hne
    exact ⟨label.symm (x, r), mem_iInter.mpr fun n ↦
      by_contra fun h ↦ hr (mem_iUnion.mpr ⟨n, h⟩)⟩
  exact ⟨d, hp⟩

/-- The duplicate is always almost P. -/
theorem almostP : AlmostPSpace (Space X) := by
  intro A hg ha
  obtain ⟨d, hd⟩ := exists_leaf hg ha
  exact ⟨leaf d, interior_maximal (singleton_subset_iff.mpr hd) (clopen_leaf d).isOpen rfl⟩

/-- The leaves are dense. -/
theorem dense_leaves : Dense (range (leaf : Tag X → Space X)) := by
  refine dense_iff_inter_open.mpr fun U ho hu ↦ ?_
  obtain ⟨d, hd⟩ := exists_leaf ho.isGδ hu
  exact ⟨_, hd, mem_range_self _⟩

/-- Isolated points are dense. -/
theorem denseIsolated : DenseIsolatedPoints (Space X) :=
  dense_leaves.mono (by rintro _ ⟨d, rfl⟩; exact (clopen_leaf d).isOpen)

/-- The nowhere dense original copy must be discrete in a nodec duplicate. -/
theorem discrete_of_nodec (h : NodecSpace (Space X)) : DiscreteTopology X := by
  have hn : IsNowhereDense (range (root : X → Space X)) := by
    apply (DenseIsolatedPoints.nowhereDense_compl denseIsolated dense_leaves).mono
    rintro _ ⟨x, rfl⟩ ⟨d, he⟩
    exact coe_ne_infty d (congrArg tag he)
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  have hc := h _ (hn.mono (image_subset_range root ({x} : Set X)ᶜ))
  have ho := (hc.preimage embedding.continuous).isOpen_compl
  rwa [preimage_image_eq _ embedding.injective, compl_compl] at ho

/-- The closed section and the isolated complement preserve and reflect Δ. -/
theorem delta_iff : DeltaSetSpace (Space X) ↔ DeltaSetSpace X := by
  refine DeltaSetSpace.iff_isolated_retract embedding.isEmbedding continuous_proj
    (fun _ ↦ rfl) fun p hp ↦ ?_
  rcases cases_point p with ⟨x, rfl⟩ | ⟨d, rfl⟩
  · exact (hp (mem_range_self _)).elim
  exact (clopen_leaf d).isOpen

private theorem discrete_leaves (D : Set (Space X)) (h : D ⊆ range leaf) : IsDiscrete D := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun p hp ↦ ?_
  obtain ⟨d, rfl⟩ := h hp
  exact ⟨_, (clopen_leaf d).isOpen, inter_eq_self_of_subset_left (singleton_subset_iff.mpr hp)⟩

/-- Adding all leaves as a single layer preserves σ-discreteness. -/
theorem sigmaDiscrete_iff : SigmaDiscreteSpace (Space X) ↔ SigmaDiscreteSpace X := by
  refine ⟨fun _ ↦ SigmaDiscreteSpace.of_injective embedding.continuous embedding.injective,
    fun h ↦ ?_⟩
  obtain ⟨D, he, hd⟩ := h.out
  let E : ℕ → Set (Space X)
    | 0 => range leaf
    | n + 1 => root '' D n
  refine ⟨E, eq_univ_of_forall fun p ↦ ?_, ?_⟩
  · rcases cases_point p with ⟨x, rfl⟩ | ⟨d, rfl⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
      exact mem_iUnion.mpr ⟨n + 1, mem_image_of_mem _ hn⟩
    exact mem_iUnion.mpr ⟨0, mem_range_self _⟩
  rintro (_ | n)
  · exact discrete_leaves _ Subset.rfl
  exact (hd n).image embedding.isEmbedding.isInducing

/-- The original layers can be interleaved with the leaves over them. -/
theorem weaklySigmaDiscrete_iff :
    WeaklySigmaDiscreteSpace (Space X) ↔ WeaklySigmaDiscreteSpace X := by
  refine ⟨fun _ ↦ WeaklySigmaDiscreteSpace.of_injective embedding.continuous embedding.injective,
    fun h ↦ ?_⟩
  obtain ⟨D, hd, hc, he⟩ := h.out
  let E (n : ℕ) : ℕ → Set (Space X)
    | 0 => root '' D n
    | _ + 1 => range leaf ∩ proj ⁻¹' D n
  have cover (p : Space X) (n : ℕ) (hp : proj p ∈ D n) : ∃ j ≤ 1, p ∈ E n j := by
    rcases cases_point p with ⟨x, rfl⟩ | ⟨d, rfl⟩
    · exact ⟨0, Nat.zero_le _, mem_image_of_mem _ hp⟩
    exact ⟨1, le_rfl, mem_range_self d, hp⟩
  refine WeaklySigmaDiscreteSpace.of_layers E ?_ ?_ (eq_univ_of_forall fun p ↦ ?_)
  · rintro n (_ | j)
    · exact (hd n).image embedding.isEmbedding.isInducing
    exact discrete_leaves _ inter_subset_left
  · rintro n (_ | j) p hp
    · change p ∈ closure (root '' D n) at hp
      rw [embedding.closure_image_eq] at hp
      obtain ⟨x, hx, rfl⟩ := hp
      obtain ⟨i, hi, hix⟩ := mem_iUnion₂.mp
        (WeaklySigmaDiscreteSpace.initial_closed_iff D |>.mp hc n hx)
      exact mem_iUnion₂.mpr ⟨i, hi, mem_iUnion₂.mpr ⟨0, le_rfl, mem_image_of_mem _ hix⟩⟩
    have hl : proj p ∈ closure (D n) :=
      continuous_proj.closure_preimage_subset _ (closure_mono inter_subset_right hp)
    obtain ⟨i, hi, hip⟩ := mem_iUnion₂.mp
      (WeaklySigmaDiscreteSpace.initial_closed_iff D |>.mp hc n hl)
    obtain ⟨k, hk, hp⟩ := cover p i hip
    exact mem_iUnion₂.mpr ⟨i, hi, mem_iUnion₂.mpr
      ⟨k, hk.trans (Nat.succ_pos j), hp⟩⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset (mem_univ (proj p)))
  obtain ⟨j, -, hj⟩ := cover p n hn
  exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨j, hj⟩⟩

end TopologyByExample.UncountableDuplicate
