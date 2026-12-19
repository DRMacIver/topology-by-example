/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeBlowUp
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.LiphamCompactCone
import TopologyByExample.Theorems.TinyBundle044

/-!
# Cone blow-ups with prescribed category

A countable core in a separable metric space allows one to replace a point off
the core by a totally disconnected fibre. Category is preserved in both directions
because the two spaces share a dense open subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.LiphamCategoryCones

universe u

/-- A metric model with the prescribed Baire property and a countable core.
The point to be replaced can be chosen anywhere off the core. -/
structure Model (b : Bool) where
  /-- Underlying space. -/
  M : Type
  [metric : MetricSpace M]
  [sep : SeparableSpace M]
  [nt : Nontrivial M]
  [bic : BiconnectedSpace M]
  /-- A countable set meeting the intersection of any two large connected sets. -/
  core : Set M
  /-- Countability of the core. -/
  count : core.Countable
  /-- Intersection property. -/
  meet : CoreIntersection M core
  /-- Stability under finite deletions. -/
  survives : ∀ E : Set M, E.Finite → IsPreconnected Eᶜ
  /-- The required category. -/
  category : BaireSpace M ↔ b = true

attribute [instance] Model.metric Model.sep Model.nt Model.bic

variable {b : Bool}

/-- A chosen point off the core of the model. -/
def Model.point (m : Model b) : m.M := (exists_notMem_of_countable m.count).choose

variable (D : Type u) [TopologicalSpace D]

open Classical in
/-- The underlying type and topology chosen together. -/
def bundle (b : Bool) : Σ X : Type u, TopologicalSpace X :=
  if h : Nonempty (Model b) ∧ Nonempty D ∧ SeparableSpace D then
    let m := Classical.choice h.1
    have := h.2.1
    have := h.2.2
    ⟨ConeBlowUp m.M m.point D, inferInstance⟩
  else ⟨D, inferInstance⟩

/-- Cone blow-up with a given category and fibre. If no model or no dense
sequence in the fibre is available, return the fibre itself. -/
def Space (b : Bool) (D : Type u) [TopologicalSpace D] := (bundle D b).1

instance (b : Bool) : TopologicalSpace (Space b D) := (bundle D b).2

/-- Properties shared by the two cone constructions. -/
structure Properties (b : Bool) (Z : Type u) [TopologicalSpace Z] : Prop where
  /-- Nondegeneracy. -/
  nt : Nontrivial Z
  /-- Singletons are closed. -/
  t1 : T1Space Z
  /-- Biconnectedness. -/
  bic : BiconnectedSpace Z
  /-- There is no dispersion point. -/
  free : ¬HasDispersionPoint Z
  /-- The lifted core disperses the space. -/
  disp : HasCountableDispersionSet Z
  /-- The graph has a countable dense set. -/
  sep : SeparableSpace Z
  /-- Category agrees with the model. -/
  category : BaireSpace Z ↔ b = true
  /-- The projection rules out σ-compactness. -/
  sigma : ¬SigmaCompactSpace Z
  /-- The graph contains disjoint nonempty open sets. -/
  localConn : ¬LocallyConnectedSpace Z
  /-- The graph is locally metrizable. -/
  symm : HomogeneousSpace Z → LocallyMetrizableSpace D
  /-- Transfer of Hausdorffness. -/
  t2 : T2Space Z ↔ T2Space D
  /-- Transfer of regularity. -/
  reg : RegularSpace Z ↔ RegularSpace D
  /-- Transfer of complete regularity. -/
  creg : CompletelyRegularSpace Z ↔ CompletelyRegularSpace D
  /-- Transfer of normality. -/
  normal : NormalSpace Z ↔ NormalSpace D
  /-- Transfer of perfect normality. -/
  perfect : PerfectlyNormalSpace Z ↔ PerfectlyNormalSpace D
  /-- Transfer of first countability. -/
  first : FirstCountableTopology Z ↔ FirstCountableTopology D
  /-- Transfer of second countability. -/
  second : SecondCountableTopology Z ↔ SecondCountableTopology D
  /-- Transfer of the Lindelöf property. -/
  lind : LindelofSpace Z ↔ LindelofSpace D
  /-- The fibre is closed. -/
  para : ParacompactSpace Z → ParacompactSpace D
  /-- A compact fibre can be covered by finitely many members of any open cover. -/
  compact : CompactSpace D → ParacompactSpace Z

open ConeBlowUp

variable [Nonempty D] [SeparableSpace D] [T1Space D] [TotallyDisconnectedSpace D]

/-- Transfer properties for a particular model and a point chosen off its core. -/
theorem properties_model (m : Model b) :
    Properties D b (ConeBlowUp m.M m.point D) := by
  have hp : m.point ∉ m.core := (exists_notMem_of_countable m.count).choose_spec
  have hi : Infinite m.M := by
    by_contra! hf
    obtain ⟨x, hx⟩ := exists_notMem_of_countable (countable_univ (α := m.M))
    exact hx trivial
  have hn := neBot_of_not_isOpen (not_isOpen_singleton_of_preconnectedSpace m.point)
  have hb : BiconnectedSpace (ConeBlowUp m.M m.point D) :=
    ConeBlowUp.biconnectedSpace (m.survives _ (finite_singleton _)) hp m.meet
  have e := isClosedEmbedding_fibre (M := m.M) (p := m.point) (D := D)
  refine
    { nt := inferInstance
      t1 := inferInstance
      bic := hb
      free := ConeBlowUp.not_hasDispersionPoint fun q ↦
        m.survives _ ((finite_singleton q).insert m.point)
      disp := ConeBlowUp.hasCountableDispersionSet m.count hp m.meet
      sep := ConeBlowUp.separableSpace
      category := ?_
      sigma := ConeBlowUp.not_sigmaCompactSpace
      localConn := ConeBlowUp.not_locallyConnectedSpace
      symm := ?_
      t2 := ⟨fun _ ↦ e.isEmbedding.t2Space, fun _ ↦ inferInstance⟩
      reg := ⟨fun _ ↦ e.isEmbedding.regularSpace, fun _ ↦ inferInstance⟩
      creg := ⟨fun _ ↦ e.isEmbedding.completelyRegularSpace, fun _ ↦ inferInstance⟩
      normal := ⟨fun _ ↦ e.normalSpace, fun _ ↦ inferInstance⟩
      perfect := ⟨fun _ ↦ e.isInducing.perfectlyNormalSpace, fun _ ↦ inferInstance⟩
      first := ⟨fun _ ↦ e.isEmbedding.firstCountableTopology,
        fun _ ↦ ConeBlowUp.firstCountableTopology⟩
      second := ⟨fun _ ↦ e.isEmbedding.secondCountableTopology, fun _ ↦ by
        have := UniformCone.secondCountableTopology (X := D)
        infer_instance⟩
      lind := ⟨fun _ ↦ ⟨by simpa using e.isLindelof_preimage isLindelof_univ⟩,
        fun _ ↦ ConeBlowUp.lindelofSpace⟩
      para := fun _ ↦ e.paracompactSpace
      compact := fun _ ↦ ConeBlowUp.paracompactSpace_of_compact }
  · rw [← m.category]
    have hg := isOpenEmbedding_graph (M := m.M) (p := m.point) (D := D)
    constructor
    · intro _
      have := hg.baireSpace
      exact baireSpace_of_isOpen_of_dense isOpen_compl_singleton (dense_compl_singleton m.point)
    · intro _
      have := (isOpen_compl_singleton (x := m.point)).baireSpace
      exact baireSpace_of_isInducing_of_denseRange hg.isInducing denseRange_graph
  · intro hh
    constructor
    intro d
    by_contra hn'
    exact ConeBlowUp.not_homogeneousSpace (d := d)
      (fun V hV hd hm ↦ hn' ⟨V, hV.mem_nhds hd, hm⟩) hh

/-- The chosen cone has the model's category and the fibre's separation properties. -/
theorem properties (h : Nonempty (Model b)) : Properties D b (Space b D) := by
  let P (s : Σ X : Type u, TopologicalSpace X) := @Properties D _ b s.1 s.2
  change P (bundle D b)
  have hc : Nonempty (Model b) ∧ Nonempty D ∧ SeparableSpace D :=
    ⟨h, inferInstance, inferInstance⟩
  rw [bundle, dite_eq_left hc]
  exact properties_model D (Classical.choice h)

end TopologyByExample.LiphamCategoryCones
