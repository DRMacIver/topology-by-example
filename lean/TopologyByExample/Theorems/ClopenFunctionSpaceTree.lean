/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Ring.BooleanRing
public import Mathlib.Topology.Compactness.LocallyFinite
public import Mathlib.Topology.ContinuousMap.Algebra
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.Theorems.ClopenDispersionTreePorts
public import TopologyByExample.Theorems.ClopenTransversalSeedPorts

/-!
# `TopologyByExample.Theorems.ClopenFunctionSpaceTree`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClopenFunctionSpaceReflection
section _Consolidated_001

/-!
# Binary function spaces of compact clopen reflections

A continuous reflection with a continuous section, through which every binary
function factors, identifies the compact-open binary function spaces. A compact
second-countable Hausdorff reflection gives a countable discrete Polish function
space, even when the original space is not locally compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.ClopenFunctionSpace

variable {X K : Type*} [TopologicalSpace X] [TopologicalSpace K]

/-- Binary continuous maps from a compact space form a discrete compact-open space. -/
theorem discreteTopology_binary [CompactSpace K] : DiscreteTopology C(K, Bool) := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro f
  have he : {f} = ⋂ b : Bool, {g : C(K, Bool) | MapsTo g (f ⁻¹' {b}) {b}} := by
    ext g
    simp only [mem_singleton_iff, mem_iInter, mem_ofPred_eq]
    constructor
    · rintro rfl b x hx
      exact hx
    · intro h
      apply ContinuousMap.ext
      intro x
      exact h (f x) rfl
  rw [he]
  apply isOpen_iInter_of_finite
  intro b
  apply ContinuousMap.isOpen_setOfPred_mapsTo
  · exact (isClosed_singleton.preimage f.continuous).isCompact
  · exact isOpen_discrete _

/-- Binary maps on a compact second-countable Hausdorff space form a countable space. -/
theorem countable_binary [CompactSpace K] [SecondCountableTopology K] [T2Space K] :
    Countable C(K, Bool) := by
  let := discreteTopology_binary (K := K)
  exact separableSpace_iff_countable.mp inferInstance

/-- Binary maps on a compact second-countable Hausdorff space form a Polish space. -/
theorem polishSpace_binary [CompactSpace K] [SecondCountableTopology K] [T2Space K] :
    PolishSpace C(K, Bool) := by
  let := discreteTopology_binary (K := K)
  let := countable_binary (K := K)
  infer_instance

/-- Restriction to a section identifies binary maps with maps on an exact reflection. -/
def binaryFunctionHomeomorph (p : C(X, K)) (s : C(K, X))
    (hs : Function.LeftInverse p s)
    (hf : ∀ f : C(X, Bool), ∀ x, f x = f (s (p x))) : C(X, Bool) ≃ₜ C(K, Bool) where
  toFun f := f.comp s
  invFun g := g.comp p
  left_inv f := by ext x; exact (hf f x).symm
  right_inv g := by ext x; exact congrArg g (hs x)
  continuous_toFun := ContinuousMap.continuous_precomp s
  continuous_invFun := ContinuousMap.continuous_precomp p

/-- An exact compact reflection makes the binary function space discrete. -/
theorem discreteTopology_of_reflection [CompactSpace K]
    (p : C(X, K)) (s : C(K, X)) (hs : Function.LeftInverse p s)
    (hf : ∀ f : C(X, Bool), ∀ x, f x = f (s (p x))) : DiscreteTopology C(X, Bool) := by
  let := discreteTopology_binary (K := K)
  exact (binaryFunctionHomeomorph p s hs hf).isEmbedding.discreteTopology

/-- An exact compact second-countable Hausdorff reflection makes binary maps countable. -/
theorem countable_of_reflection [CompactSpace K] [SecondCountableTopology K] [T2Space K]
    (p : C(X, K)) (s : C(K, X)) (hs : Function.LeftInverse p s)
    (hf : ∀ f : C(X, Bool), ∀ x, f x = f (s (p x))) : Countable C(X, Bool) := by
  let := countable_binary (K := K)
  exact (binaryFunctionHomeomorph p s hs hf).injective.countable

/-- An exact compact second-countable Hausdorff reflection makes binary maps Polish. -/
theorem polishSpace_of_reflection [CompactSpace K] [SecondCountableTopology K] [T2Space K]
    (p : C(X, K)) (s : C(K, X)) (hs : Function.LeftInverse p s)
    (hf : ∀ f : C(X, Bool), ∀ x, f x = f (s (p x))) : PolishSpace C(X, Bool) := by
  let := polishSpace_binary (K := K)
  exact (binaryFunctionHomeomorph p s hs hf).isClosedEmbedding.polishSpace

end TopologyByExample.ClopenFunctionSpace

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.ClopenFunctionSpaceSeed
section _Consolidated_002

/-!
# Binary function spaces of the Cantor-transversal seed

The actual seed and the seed with its upper ports removed have countable discrete
Polish binary function spaces, through their surviving compact Cantor section.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ClopenTransversalSeed

open Conj5ThinSeed ClopenFunctionSpace

/-- Binary maps on the seed are exactly binary maps on its Cantor reflection. -/
def binaryMapHomeomorph : C(Space, Bool) ≃ₜ C(Horizontal, Bool) :=
  binaryFunctionHomeomorph ⟨projection, continuous_projection⟩
    ⟨sectionMap, continuous_sectionMap⟩ projection_sectionMap
    (fun f ↦ binary_factor f f.continuous)

/-- Binary maps on the seed with upper ports removed have the same reflection. -/
def puncturedBinaryMapHomeomorph : C(Punctured, Bool) ≃ₜ C(Horizontal, Bool) :=
  binaryFunctionHomeomorph
    ⟨fun x ↦ projection x.val, continuous_projection.comp continuous_subtypeVal⟩
    ⟨puncturedSectionMap, continuous_puncturedSectionMap⟩ (fun _ ↦ rfl)
    (fun f ↦ punctured_binary_factor f f.continuous)

instance : DiscreteTopology C(Space, Bool) := by
  let : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
  let := discreteTopology_binary (K := Horizontal)
  exact binaryMapHomeomorph.isEmbedding.discreteTopology

instance : Countable C(Space, Bool) := by
  let : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
  let := countable_binary (K := Horizontal)
  exact binaryMapHomeomorph.injective.countable

instance : PolishSpace C(Space, Bool) := by infer_instance

instance : DiscreteTopology C(Punctured, Bool) := by
  let : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
  let := discreteTopology_binary (K := Horizontal)
  exact puncturedBinaryMapHomeomorph.isEmbedding.discreteTopology

instance : Countable C(Punctured, Bool) := by
  let : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
  let := countable_binary (K := Horizontal)
  exact puncturedBinaryMapHomeomorph.injective.countable

instance : PolishSpace C(Punctured, Bool) := by infer_instance

end TopologyByExample.ClopenTransversalSeed

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.ClopenFunctionSpaceCover
section _Consolidated_003

/-!
# Compact-open function spaces on locally finite closed covers

Restriction identifies the compact-open function space with the closed set of
compatible tuples of functions on a locally finite closed cover. In particular,
a countable such cover by pieces with Polish function spaces has a Polish
function space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.ClopenFunctionSpace

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Compatible continuous functions on the members of a cover. -/
def compatible (S : ι → Set X) : Set (∀ i, C(S i, Y)) :=
  {f | ∀ i j x (hi : x ∈ S i) (hj : x ∈ S j), f i ⟨x, hi⟩ = f j ⟨x, hj⟩}

/-- Compatibility is a closed condition when the target is Hausdorff. -/
theorem isClosed_compatible [T2Space Y] (S : ι → Set X) : IsClosed (compatible (Y := Y) S) := by
  simp only [compatible, ofPred_forall]
  refine isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun x ↦
    isClosed_iInter fun hi ↦ isClosed_iInter fun hj ↦ ?_
  exact isClosed_eq
    ((continuous_eval_const (⟨x, hi⟩ : S i)).comp (continuous_apply i))
    ((continuous_eval_const (⟨x, hj⟩ : S j)).comp (continuous_apply j))

/-- The compatible tuple obtained by restriction of a global function. -/
def restriction (S : ι → Set X) (f : C(X, Y)) : compatible (Y := Y) S :=
  ⟨fun i ↦ f.restrict (S i), fun _ _ _ _ _ ↦ rfl⟩

/-- Restriction is continuous for the compact-open topologies. -/
theorem continuous_restriction (S : ι → Set X) : Continuous (restriction (Y := Y) S) := by
  apply Continuous.subtype_mk
  exact continuous_pi fun i ↦ ContinuousMap.continuous_restrict (S i)

/-- Choose a piece containing a point in a covered space. -/
def coveringIndex (S : ι → Set X) (hcov : ⋃ i, S i = univ) (x : X) : ι :=
  (mem_iUnion.mp (hcov.symm ▸ mem_univ x)).choose

omit [TopologicalSpace X] in
/-- The selected covering piece contains the point. -/
theorem mem_coveringIndex (S : ι → Set X) (hcov : ⋃ i, S i = univ) (x : X) :
    x ∈ S (coveringIndex S hcov x) :=
  (mem_iUnion.mp (hcov.symm ▸ mem_univ x)).choose_spec

/-- The pointwise glued function from compatible data on a cover. -/
def glueFun (S : ι → Set X) (hcov : ⋃ i, S i = univ)
    (f : compatible (Y := Y) S) (x : X) : Y :=
  f.val (coveringIndex S hcov x) ⟨x, mem_coveringIndex S hcov x⟩

/-- Gluing recovers the given function on each piece. -/
theorem glueFun_eq (S : ι → Set X) (hcov : ⋃ i, S i = univ)
    (f : compatible (Y := Y) S) (i : ι) (x : S i) :
    glueFun S hcov f x = f.val i x :=
  f.property _ _ x.val _ x.property

/-- Compatible functions on a locally finite closed cover glue continuously. -/
theorem continuous_glueFun (S : ι → Set X) (hcov : ⋃ i, S i = univ)
    (hlf : LocallyFinite S) (hcl : ∀ i, IsClosed (S i)) (f : compatible (Y := Y) S) :
    Continuous (glueFun S hcov f) := by
  apply hlf.continuous hcov hcl
  intro i
  apply continuousOn_iff_continuous_domRestrict.mpr
  exact (f.val i).continuous.congr (fun x ↦ (glueFun_eq S hcov f i x).symm)

/-- Gluing compatible functions as a bundled continuous map. -/
def glue (S : ι → Set X) (hcov : ⋃ i, S i = univ)
    (hlf : LocallyFinite S) (hcl : ∀ i, IsClosed (S i))
    (f : compatible (Y := Y) S) : C(X, Y) :=
  ⟨glueFun S hcov f, continuous_glueFun S hcov hlf hcl f⟩

/-- Gluing is continuous for the compact-open topologies. -/
theorem continuous_glue (S : ι → Set X) (hcov : ⋃ i, S i = univ)
    (hlf : LocallyFinite S) (hcl : ∀ i, IsClosed (S i)) :
    Continuous (glue (Y := Y) S hcov hlf hcl) := by
  apply ContinuousMap.continuous_compactOpen.mpr
  intro K hK U hU
  let I := {i | (S i ∩ K).Nonempty}
  have hI : I.Finite := hlf.finite_nonempty_inter_compact hK
  have he : {f : compatible (Y := Y) S | MapsTo (glue S hcov hlf hcl f) K U} =
      ⋂ i ∈ I, {f : compatible (Y := Y) S |
        MapsTo (f.val i) ((Subtype.val : S i → X) ⁻¹' K) U} := by
    ext f
    simp only [mem_iInter, mem_ofPred_eq]
    constructor
    · intro hf i _ x hx
      rw [← glueFun_eq S hcov f i x]
      exact hf hx
    · intro hf x hx
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ x)
      have heq := glueFun_eq S hcov f i ⟨x, hi⟩
      change glueFun S hcov f x ∈ U
      rw [heq]
      exact hf i ⟨x, hi, hx⟩ hx
  rw [he]
  apply hI.isOpen_biInter
  intro i _
  have hKi : IsCompact ((Subtype.val : S i → X) ⁻¹' K) :=
    (hcl i).isClosedEmbedding_subtypeVal.isCompact_preimage hK
  have hc : Continuous (fun f : compatible (Y := Y) S ↦ f.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  exact (ContinuousMap.isOpen_setOfPred_mapsTo hKi hU).preimage hc

/-- A locally finite closed cover identifies functions with compatible tuples. -/
def coverHomeomorph (S : ι → Set X) (hcov : ⋃ i, S i = univ)
    (hlf : LocallyFinite S) (hcl : ∀ i, IsClosed (S i)) :
    C(X, Y) ≃ₜ compatible (Y := Y) S where
  toFun := restriction S
  invFun := glue S hcov hlf hcl
  left_inv f := by
    ext x
    rfl
  right_inv f := by
    apply Subtype.ext
    funext i
    apply ContinuousMap.ext
    intro x
    exact glueFun_eq S hcov f i x
  continuous_toFun := continuous_restriction S
  continuous_invFun := continuous_glue S hcov hlf hcl

/-- Polish function spaces on a countable locally finite closed cover give a Polish
global compact-open function space. -/
theorem polishSpace_of_closed_cover [Countable ι] [T2Space Y]
    (S : ι → Set X) (hcov : ⋃ i, S i = univ) (hlf : LocallyFinite S)
    (hcl : ∀ i, IsClosed (S i)) [∀ i, PolishSpace C(S i, Y)] : PolishSpace C(X, Y) := by
  let := (isClosed_compatible (Y := Y) S).polishSpace
  exact (coverHomeomorph (Y := Y) S hcov hlf hcl).isClosedEmbedding.polishSpace

end TopologyByExample.ClopenFunctionSpace

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.ClopenFunctionSpaceTree
section _Consolidated_004

/-!
# Polish binary function spaces on the clopen-transversal tree

The tree's closed seed pieces form a countable locally finite cover. Their
binary function spaces are countable discrete, and the compact-open space of
global binary functions is the closed space of compatible tuples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped BooleanRingOfBooleanAlgebra

namespace TopologyByExample.ClopenDispersionTree

open ClopenFunctionSpace

/-- Normalizing the seed metric preserves its Polish binary function space. -/
theorem polishSpace_binary_seed : PolishSpace C(Seed, Bool) := by
  let e := ClopenTransversalSeed.normalizedHomeomorph.arrowCongr (Homeomorph.refl Bool)
  exact e.isClosedEmbedding.polishSpace

/-- Each closed seed piece has a Polish binary function space. -/
theorem polishSpace_binary_piece (s : Node) : PolishSpace C(range (ofSeed s), Bool) := by
  let : PolishSpace C(Seed, Bool) := polishSpace_binary_seed
  let e : range (ofSeed s) ≃ₜ Seed := (isometry_ofSeed s).isEmbedding.toHomeomorph.symm
  exact (e.arrowCongr (Homeomorph.refl Bool)).isClosedEmbedding.polishSpace

instance : PolishSpace C(Tree, Bool) := by
  let (s : Node) := polishSpace_binary_piece s
  exact polishSpace_of_closed_cover (fun s ↦ range (ofSeed s)) iUnion_range_ofSeed
    locallyFinite_ofSeed isClosed_range_ofSeed

/-- Binary functions on the tree form a Polish group under pointwise addition modulo two. -/
theorem polish_binary_function_group_tree :
    PolishSpace C(Tree, Bool) ∧ IsTopologicalAddGroup C(Tree, Bool) :=
  ⟨inferInstance, inferInstance⟩

/-- Every surviving punctured-seed piece has a Polish binary function space. -/
theorem polishSpace_binary_punctured_piece (s : Node) :
    PolishSpace C(range (puncturedOfSeed s), Bool) := by
  let e : range (puncturedOfSeed s) ≃ₜ ClopenTransversalSeed.Punctured :=
    (isEmbedding_puncturedOfSeed s).toHomeomorph.symm
  exact (e.arrowCongr (Homeomorph.refl Bool)).isClosedEmbedding.polishSpace

instance : PolishSpace C(PuncturedTree, Bool) := by
  let (s : Node) := polishSpace_binary_punctured_piece s
  exact polishSpace_of_closed_cover (fun s ↦ range (puncturedOfSeed s))
    iUnion_range_puncturedOfSeed locallyFinite_puncturedOfSeed isClosed_range_puncturedOfSeed

/-- Binary functions on the punctured tree form a Polish group under addition modulo two. -/
theorem polish_binary_function_group_puncturedTree :
    PolishSpace C(PuncturedTree, Bool) ∧ IsTopologicalAddGroup C(PuncturedTree, Bool) :=
  ⟨inferInstance, inferInstance⟩

end TopologyByExample.ClopenDispersionTree

end
end _Consolidated_004
