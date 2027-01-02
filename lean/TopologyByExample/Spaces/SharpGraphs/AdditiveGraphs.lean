/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SharpGraphs.TrivialField
public import TopologyByExample.Spaces.SharpGraphs.ZeroModels
import TopologyByExample.Spaces.SharpGraphs.NoCut

/-!
# Uniquely homogeneous graphs of additive functions

We name the spaces that the diagonal construction gives for the zero quadratic function. They are
graphs of additive functions on a dense subspace of the bounded families indexed by `D`, with values
in a vector space `U`, or on the union of such a subspace and one of its translates. The graph is
metrizable if and only if `U` is.

The method goes back to J. van Mill, *A topological group having no homeomorphisms other than
translations*, Trans. Amer. Math. Soc. 280 (1983), 491–498.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.SharpGraphs

section

variable {F : Type} [NormedField F] [TrivialNorm F]
  {M' : Type} [AddCommGroup M'] [Module F M'] [TopologicalSpace M'] {M : Submodule F M'}
  {K U : Type} {k₀ : K}
  [AddCommGroup U] [Module F U] [TopologicalSpace U]
  {q : Quadratic F M U} {A : K → Type} {a : ∀ k, A k → M} {w : A k₀ → U}

omit [TrivialNorm F] in
/-- The neighbourhoods of zero in the target are the images of the neighbourhoods of the base
point. -/
theorem map_nhds_origin (S : Skeleton M K k₀ U q.Q a w) (refl : K → Prop) :
    map (fun x : Sharp S refl ↦ x.val.2) (𝓝 origin) = 𝓝 (0 : U) := by
  refine le_antisymm ?_ fun s hs ↦ ?_
  · have h := (continuous_snd.comp continuous_subtypeVal).tendsto (origin : Sharp S refl)
    rw [comp_apply, origin_val] at h
    exact h
  · rw [mem_map, nhds_induced, origin_val, mem_comap] at hs
    obtain ⟨O, hO, hOs⟩ := hs
    rw [show (0 : Ambient F M K U) = (0, 0) from rfl, mem_nhds_prod_iff] at hO
    obtain ⟨P, hP, B, hB, hPB⟩ := hO
    refine mem_of_superset hB fun u hu ↦ ?_
    obtain ⟨x, hx, hxP, rfl⟩ := exists_small S refl u hP
    exact hOs (show (⟨x, hx⟩ : Sharp S refl).val ∈ O from hPB ⟨hxP, hu⟩)

omit [TrivialNorm F] in
/-- If a graph is metrizable, then so is the target. -/
theorem metrizableSpace_target [IsTopologicalAddGroup U] [T2Space U]
    (S : Skeleton M K k₀ U q.Q a w) (refl : K → Prop) [MetrizableSpace (Sharp S refl)] :
    MetrizableSpace U := by
  have h1 : (𝓝 (origin : Sharp S refl)).IsCountablyGenerated :=
    have : PseudoMetrizableSpace (Sharp S refl) := MetrizableSpace.toPseudoMetrizableSpace
    PseudoMetrizableSpace.firstCountableTopology.nhds_generated_countable _
  have h : (𝓝 (0 : U)).IsCountablyGenerated := by
    rw [← map_nhds_origin S refl]
    exact map.isCountablyGenerated _ _
  let := IsTopologicalAddGroup.rightUniformSpace U
  have := isUniformAddGroup_of_addCommGroup (G := U)
  have := IsUniformAddGroup.uniformity_countably_generated (α := U)
  exact UniformSpace.metrizableSpace

end

section

variable (F : Type) [NormedField F] [TrivialNorm F] [Countable F]

instance : Fact (#PUnit.{1} ≤ 𝔠) := ⟨mk_le_aleph0.trans aleph0_le_continuum⟩

omit [TrivialNorm F] in
instance : Fact (#(fineTarget F) ≤ 𝔠) := ⟨mk_fineTarget_le⟩

omit [TrivialNorm F] in
/-- The families of finite support indexed by the real line are not metrizable in the product
topology. -/
theorem not_metrizableSpace_fineTarget : ¬ MetrizableSpace (fineTarget F) := by
  intro h
  obtain ⟨S⟩ := nonempty_zeroSkeleton F Unit (fineTarget F) mk_fineTarget_le
  exact not_metrizable_fine S (fun _ ↦ False) inferInstance

end

variable (F D U : Type) [NormedField F] [TrivialNorm F] [CompleteSpace F] [Countable F]
  [TopologicalSpace D] [DiscreteTopology D] [Countable D]
  [AddCommGroup U] [Module F U] [TopologicalSpace U] [IsTopologicalAddGroup U] [T2Space U]
  [ContinuousConstSMul F U] [PathConnectedSpace U] [Fact (#U ≤ 𝔠)] (r : Bool)

/-- A chosen outcome of the diagonal construction for the zero quadratic function. -/
noncomputable def additiveSkeleton : ZeroSkeleton F D U :=
  Classical.choice (nonempty_zeroSkeleton F D U Fact.out)

/-- The graph of an additive function on a dense subspace of a vector space, or on the union of the
subspace and a translate if `r` is true. -/
def AdditiveGraph : Type := Sharp (additiveSkeleton F D U) fun _ ↦ r = true

namespace AdditiveGraph

instance : TopologicalSpace (AdditiveGraph F D U r) :=
  inferInstanceAs (TopologicalSpace (Sharp (additiveSkeleton F D U) fun _ ↦ r = true))

instance : Nonempty (AdditiveGraph F D U r) :=
  ⟨(origin : Sharp (additiveSkeleton F D U) fun _ ↦ r = true)⟩

instance : T2Space (AdditiveGraph F D U r) :=
  inferInstanceAs (T2Space (Sharp (additiveSkeleton F D U) fun _ ↦ r = true))

/-- The graph is metrizable if the target is. -/
instance metrizableSpace [MetrizableSpace U] : MetrizableSpace (AdditiveGraph F D U r) :=
  inferInstanceAs (MetrizableSpace (Sharp (additiveSkeleton F D U) fun _ ↦ r = true))

omit [TrivialNorm F] [CompleteSpace F] [DiscreteTopology D] [ContinuousConstSMul F U]
  [PathConnectedSpace U] in
/-- The graph is not metrizable if the target is not. -/
theorem not_metrizableSpace (h : ¬ MetrizableSpace U) :
    ¬ MetrizableSpace (AdditiveGraph F D U r) := fun h' ↦
  have : MetrizableSpace (Sharp (additiveSkeleton F D U) fun _ ↦ r = true) := h'
  h (metrizableSpace_target (additiveSkeleton F D U) fun _ ↦ r = true)

omit [TrivialNorm F] [CompleteSpace F] [Countable F] [DiscreteTopology D] [Countable D]
  [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U] [PathConnectedSpace U]
  [Fact (#U ≤ 𝔠)] in
private theorem hc : Compatible (zeroForm F D U) (fun _ ↦ r = true) () := compatible_zero _

variable {F r}

omit [TrivialNorm F] [CompleteSpace F] [DiscreteTopology D] [IsTopologicalAddGroup U]
  [ContinuousConstSMul F U] [PathConnectedSpace U] in
private theorem ha (h : r = true ∨ ∀ t : F, t ≠ 0 → t = 1) :
    Anchored (additiveSkeleton F D U) fun _ ↦ r = true :=
  fun _ ↦ h.imp id .inl

private theorem hr (h : r = false) (_ : Unit) : ¬ r = true := by
  rw [h]
  exact Bool.false_ne_true

/-- The space is uniquely homogeneous if a translate is added, or if the field has two
elements. -/
theorem uniquelyHomogeneous (h : r = true ∨ ∀ t : F, t ≠ 0 → t = 1) :
    UniquelyHomogeneousSpace (AdditiveGraph F D U r) :=
  SharpGraphs.uniquelyHomogeneous (hc F D U r) (ha D U h)

/-- The homeomorphism group is then a topological group in the compact-open topology. -/
theorem compactOpen (h : r = true ∨ ∀ t : F, t ≠ 0 → t = 1) :
    CompactOpenHomeoGroup (AdditiveGraph F D U r) :=
  compactOpen_of_polar_eq_zero (hc F D U r) (ha D U h) fun _ _ ↦ rfl

/-- In positive characteristic the homeomorphism group is then periodic. -/
theorem torsion (h : r = true ∨ ∀ t : F, t ≠ 0 → t = 1) (hn : ∃ n : ℕ, 0 < n ∧ (n : F) = 0) :
    TorsionHomeomorphismGroup (AdditiveGraph F D U r) := by
  obtain ⟨n, hn, h'⟩ := hn
  exact SharpGraphs.torsion (hc F D U r) (ha D U h) hn h'

/-- Over the field with two elements the homeomorphism group is abelian if no translate is added. -/
theorem abelian (h : ∀ t : F, t ≠ 0 → t = 1) (h' : r = false) :
    AbelianHomeomorphismGroup (AdditiveGraph F D U r) :=
  SharpGraphs.abelian (hc F D U r) (ha D U (.inr h)) (hr h')

omit [TrivialNorm F] [CompleteSpace F] [DiscreteTopology D] [PathConnectedSpace U] in
/-- If a translate is added and the characteristic is not two, then the homeomorphism group is not
abelian. -/
theorem not_abelian (h : r = true) (h2 : (2 : F) ≠ 0) :
    ¬ AbelianHomeomorphismGroup (AdditiveGraph F D U r) :=
  SharpGraphs.not_abelian (S := additiveSkeleton F D U) (hc F D U r) (k := ()) h h2

/-- If a translate is added and the characteristic is not two, then the space is not
bihomogeneous. -/
theorem not_bihomogeneous (h : r = true) (h2 : (2 : F) ≠ 0) :
    ¬ BihomogeneousSpace (AdditiveGraph F D U r) :=
  SharpGraphs.not_bihomogeneous (hc F D U r) (ha D U (.inl h)) h2

omit [TrivialNorm F] [CompleteSpace F] [DiscreteTopology D] [PathConnectedSpace U] in
/-- In characteristic two without a translate any two points are interchanged by a
homeomorphism. -/
theorem bihomogeneous (h : r = false) (h2 : (2 : F) = 0) :
    BihomogeneousSpace (AdditiveGraph F D U r) :=
  SharpGraphs.bihomogeneous (S := additiveSkeleton F D U) (hc F D U r) (hr h) h2

omit [TrivialNorm F] [CompleteSpace F] [DiscreteTopology D] [ContinuousConstSMul F U]
  [PathConnectedSpace U] in
/-- The graph of an additive function on a subspace is a topological group. -/
theorem admitsTopologicalGroup (h : r = false) :
    AdmitsTopologicalGroupStructure (AdditiveGraph F D U r) :=
  SharpGraphs.admitsTopologicalGroup (S := additiveSkeleton F D U) (hr h) fun _ ↦ rfl

variable (F r)

omit [TrivialNorm F] [DiscreteTopology D] [IsTopologicalAddGroup U] [ContinuousConstSMul F U]
  [PathConnectedSpace U] in
/-- The space is not compact. -/
theorem not_compactSpace : ¬ CompactSpace (AdditiveGraph F D U r) :=
  SharpGraphs.not_compactSpace (additiveSkeleton F D U) _

omit [TrivialNorm F] [CompleteSpace F] [DiscreteTopology D] [PathConnectedSpace U] in
/-- The homeomorphism group is uncountable. -/
theorem not_countableHomeo : ¬ CountableHomeomorphismGroup (AdditiveGraph F D U r) :=
  SharpGraphs.not_countableHomeo (S := additiveSkeleton F D U) (hc F D U r)

/-- The space is uncountable. -/
instance uncountable : Uncountable (AdditiveGraph F D U r) :=
  uncountable_sharp (additiveSkeleton F D U) _

/-- The space is connected. -/
instance preconnectedSpace : PreconnectedSpace (AdditiveGraph F D U r) :=
  preconnectedSpace_of_compatible (S := additiveSkeleton F D U) (hc F D U r)

omit [TrivialNorm F] [CompleteSpace F] [DiscreteTopology D] [PathConnectedSpace U] in
/-- In characteristic zero the homeomorphism group is not periodic. -/
theorem not_torsion [CharZero F] : ¬ TorsionHomeomorphismGroup (AdditiveGraph F D U r) :=
  SharpGraphs.not_torsion (S := additiveSkeleton F D U) (hc F D U r)

/-- For a finite index set `D` and a second countable target the space is separable. -/
instance separableSpace [Finite D] [SecondCountableTopology U] :
    SeparableSpace (AdditiveGraph F D U r) :=
  separable_graph (graph (additiveSkeleton F D U) fun _ ↦ r = true)

omit [IsTopologicalAddGroup U] [ContinuousConstSMul F U] [PathConnectedSpace U] in
/-- For an infinite index set `D` the space is not separable. -/
theorem not_separableSpace [Infinite D] : ¬ SeparableSpace (AdditiveGraph F D U r) :=
  SharpGraphs.not_separableSpace (additiveSkeleton F D U) _ not_separable_top

end AdditiveGraph

end TopologyByExample.SharpGraphs
