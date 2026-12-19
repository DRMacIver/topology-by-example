/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SineFrame
public import TopologyByExample.Spaces.MarkedTreeRoots
public import TopologyByExample.Spaces.ArclessFramePuncture
import TopologyByExample.Spaces.PseudoTreeLabels
public import TopologyByExample.Theorems.IrreducibleBetween
import TopologyByExample.Theorems.TinyBundle058
import TopologyByExample.Theorems.PolishSpacesCompactDim
import TopologyByExample.Operators.TreeDispersion

/-!
# A rigid continuum with a countable dispersion set and only constant paths

Use a minimal continuum joining two points of the iterated radial sine continuum
for the edges of a frame. Every puncture of the frame is connected. Applying the
marked tree construction therefore gives rigidity. The frame is a retract of the
tree, so its fixed-point-free rotation rules out the fixed-point property there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SineTree

open RigidPseudoArcTree

/-- A minimal continuum between the two chosen points. -/
def carrier : Set SineInsertionConstruction.Space :=
  (exists_irreducibleBetween SineFrame.p SineFrame.q).choose

/-- The chosen set is a minimal subcontinuum containing both points. -/
theorem carrier_spec :
    ∃ (_ : IsClosed carrier) (_ : IsConnected carrier)
      (hp : SineFrame.p ∈ carrier) (hq : SineFrame.q ∈ carrier),
      IrreducibleBetween (⟨_, hp⟩ : carrier) ⟨_, hq⟩ :=
  (exists_irreducibleBetween SineFrame.p SineFrame.q).choose_spec

/-- The endpoints in the chosen subcontinuum. -/
def p : carrier := ⟨SineFrame.p, carrier_spec.choose_spec.choose_spec.choose⟩

/-- The other endpoint. -/
def q : carrier := ⟨SineFrame.q, carrier_spec.choose_spec.choose_spec.choose_spec.choose⟩

/-- The two endpoints are distinct. -/
theorem ne : p ≠ q := fun h ↦ SineFrame.ne (congrArg Subtype.val h)

/-- The chosen subcontinuum is irreducible between the two endpoints. -/
theorem minimal : IrreducibleBetween p q :=
  carrier_spec.choose_spec.choose_spec.choose_spec.choose_spec

local instance : CompactSpace carrier := isCompact_iff_compactSpace.mp carrier_spec.choose.isCompact

local instance : ConnectedSpace carrier := isConnected_iff_connectedSpace.mp
  carrier_spec.choose_spec.choose

local instance : PolishSpace carrier := by
  let : IsCompletelyMetrizableSpace carrier :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  let := metrizableSpaceMetric carrier
  infer_instance

local instance : TotallyPathDisconnectedSpace carrier := by
  refine ⟨fun x y h ↦ Subtype.ext ?_⟩
  exact TotallyPathDisconnectedSpace.eq_of_joined _ _ (h.map continuous_subtypeVal)

local instance : HasCountableDispersionSet carrier :=
  countableDispersion_of_continuous_injective continuous_subtypeVal Subtype.val_injective
    SpaceProperties.ArclessDispersion.hasCountableDispersionSet

/-- The frame on these endpoints, with each edge a copy of the minimal continuum. -/
abbrev Frame := ArclessFrame.Space p q

local instance : Nontrivial Frame := ArclessFrame.nontrivial ne
local instance : PolishSpace Frame := ArclessFrame.polishSpace p q

/-- Each frame is Polish. -/
theorem frame_polish : PolishSpace Frame := inferInstance

/-- Each frame is compact. -/
theorem frame_compact : CompactSpace Frame := inferInstance

/-- Each frame is connected. -/
theorem frame_connected : ConnectedSpace Frame := inferInstance

/-- Mark the frame away from one vertex. -/
def marking : Marking Frame :=
  let o := ArclessFrame.vertex p q 0
  let h := Schedule.exists_dense_marks o
  ⟨o, h.choose, h.choose_spec.1, h.choose_spec.2.1, h.choose_spec.2.2,
    ArclessFrame.isPreconnected_puncture ne minimal.eq_true_of_continuous⟩

/-- The marked tree of frames. -/
abbrev Space := marking.Tree

/-- The tree is a nondegenerate continuum. -/
theorem nontrivial : Nontrivial Space := marking.nontrivial

/-- The tree is connected. -/
theorem connected : ConnectedSpace Space := marking.connected

/-- The compatible tuples form a closed subspace of a compact product. -/
theorem compact : CompactSpace Space := compactSpace_attached _ _ _

/-- The compatible tuples form a Polish space. -/
theorem polish : PolishSpace Space := polishSpace_attached _ _ _

/-- Every path is constant on all coordinates. -/
theorem tpd : TotallyPathDisconnectedSpace Space := totallyPathDisconnectedSpace_attached _ _ _

/-- Take a countable dispersion set in every piece. -/
theorem dispersion : HasCountableDispersionSet Space :=
  countableDispersion_attached Schedule.parent_lt (fun _ _ ↦ marking.ne _)

/-- Compactness and countable dispersion give the dimension bound. -/
theorem dimAtMostOne : DimAtMostOneSpace Space := by
  let := compact
  let := polish
  let := dispersion
  exact PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne

/-- The initial copy is a retract and has a fixed-point-free rotation. -/
theorem not_fixed : ¬FixedPointProperty Space := by
  intro h
  apply ArclessFrame.not_fixedPointProperty ne
  refine ⟨fun f hf ↦ ?_⟩
  let e : Frame → Space := stagePiece Schedule.parent_lt marking.base marking.label 0
  have he : Continuous e := continuous_stagePiece _ _
  obtain ⟨z, hz⟩ := h.out (fun z ↦ e (f (z.val 0)))
    (he.comp (hf.comp ((continuous_apply 0).comp continuous_subtypeVal)))
  refine ⟨z.val 0, ?_⟩
  exact (stagePiece_self Schedule.parent_lt 0 _).symm.trans
    (congrArg (fun x : Space ↦ x.val 0) hz)

/-- Distinct puncture counts distinguish the dense set of marks. -/
theorem rigid : RigidSpace Space := marking.rigid

/-- All punctures have finitely many connected components. -/
theorem finite_puncture (x : Space) : Finite (ConnectedComponents ({x}ᶜ : Set Space)) :=
  marking.finite_puncture x

/-- The tree supplies distinct noncut roots for the attachments. -/
theorem exists_roots :
    ∃ r : ℕ → Space, Injective r ∧ ∀ n, IsPreconnected ({r n}ᶜ : Set Space) :=
  marking.exists_roots

end TopologyByExample.SineTree
