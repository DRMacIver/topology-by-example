/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Theorems.WedgeHomology
public import TopologyByExample.Theorems.SparseTwin029
import TopologyByExample.Theorems.PolishSpacesAtlasBase
import TopologyByExample.Operators.WedgeCutPoint
import TopologyByExample.Theorems.CutPointCharacterisations

/-!
# Iterating wedges at a vertex

Retain the contraction of a neighbourhood of the vertex after forming a wedge.
This allows iteration of the two-set cover argument for the Euler characteristic
and simple connectivity. The contraction and cover are adapted from
`CWFirstHomology` and `WedgeHomology`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFrame.Wedge

open Set Topology WedgeAt CWComplexes
open scoped unitInterval

/-- A compact CW complex with a chosen vertex, a contracting neighbourhood
and finite orbit data at that vertex. -/
structure Based where
  /-- Underlying set. -/
  X : Type
  /-- Topology of the space. -/
  [top : TopologicalSpace X]
  /-- Hausdorffness. -/
  [t2 : T2Space X]
  /-- Compactness. -/
  [compact : CompactSpace X]
  /-- CW structure. -/
  cells : CWComplex (univ : Set X)
  /-- The chosen zero-cell. -/
  vertex : cells.cell 0
  /-- A contracting neighbourhood. -/
  U : Set X
  /-- The neighbourhood is open. -/
  opened : IsOpen U
  /-- The neighbourhood contains the vertex. -/
  mem : cells.map 0 vertex 0 ∈ U
  /-- The contraction fixes the vertex. -/
  contraction : PointedContraction (⟨cells.map 0 vertex 0, mem⟩ : U)
  /-- Finitely many orbits under the stabilizer of the vertex. -/
  stab : FiniteStabilizerOrbits (cells.map 0 vertex 0)

attribute [instance] Based.top Based.t2 Based.compact

namespace Based

variable (b c : Based)

/-- Point corresponding to the chosen zero-cell. -/
abbrev pt : b.X := b.cells.map 0 b.vertex 0

/-- The two pointed contractions paste to a pointed contraction. -/
def pasteContraction : PointedContraction (regionGlue b.mem c.mem) := by
  let S := wedgeRegion b.pt c.pt b.U c.U
  let F : C(I × b.U, S) := (regionInl c.mem).comp b.contraction.map
  let G : C(I × c.U, S) := (regionInr b.mem).comp c.contraction.map
  have hFG (t : I) : F (t, ⟨b.pt, b.mem⟩) = G (t, ⟨c.pt, c.mem⟩) := by
    change regionInl c.mem (b.contraction.map _) = regionInr b.mem (c.contraction.map _)
    rw [b.contraction.fixed, c.contraction.fixed, regionInr_base]
    rfl
  refine ⟨regionPaste b.mem c.mem F G hFG, ?_, ?_, ?_⟩
  · intro z
    rcases regionInl_or_inr b.mem c.mem z with ⟨a, rfl⟩ | ⟨a, rfl⟩
    · rw [regionPaste_inl]
      exact congrArg (regionInl c.mem) (b.contraction.start a)
    · rw [regionPaste_inr]
      exact (congrArg (regionInr b.mem) (c.contraction.start a)).trans (regionInr_base _ _)
  · intro z
    rcases regionInl_or_inr b.mem c.mem z with ⟨a, rfl⟩ | ⟨a, rfl⟩
    · rw [regionPaste_inl]
      exact congrArg (regionInl c.mem) (b.contraction.finish a)
    · rw [regionPaste_inr]
      exact congrArg (regionInr b.mem) (c.contraction.finish a)
  · intro t
    rw [regionGlue, regionPaste_inl]
    exact congrArg (regionInl c.mem) (b.contraction.fixed t)

/-- The wedge carries the same data at the common vertex. -/
def join : Based where
  X := WedgeAt b.X c.X b.pt c.pt
  t2 := (t2Space_iff isClosed_singleton isClosed_singleton).2 ⟨b.t2, c.t2⟩
  compact := compactSpace_iff.2 ⟨b.compact, c.compact⟩
  cells := cwComplex b.cells c.cells b.vertex c.vertex
  vertex := .inl b.vertex
  U := wedgeRegion b.pt c.pt b.U c.U
  opened := (b.opened.preimage continuous_retractLeft).inter
    (c.opened.preimage continuous_retractRight)
  mem := (regionGlue b.mem c.mem).property
  contraction := b.pasteContraction c
  stab := finiteStabilizerOrbits_inl b.stab c.stab

theorem cw : CWComplexSpace b.X := ⟨b.t2, ⟨b.cells⟩⟩

theorem join_fpp (hb : FixedPointProperty b.X) (hc : FixedPointProperty c.X) :
    FixedPointProperty (b.join c).X :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr ⟨hb, hc⟩

theorem join_homology (hb : TorsionFreeHomologySpace b.X) (hc : TorsionFreeHomologySpace c.X) :
    TorsionFreeHomologySpace (b.join c).X :=
  torsionFreeHomologySpace_of_contractions hb hc b.opened c.opened b.mem c.mem
    b.contraction c.contraction

private abbrev left := wedgeRegion b.pt c.pt univ c.U
private abbrev right := wedgeRegion b.pt c.pt b.U univ

private theorem open_left : IsOpen (b.left c) :=
  isOpen_univ.inter (c.opened.preimage continuous_retractRight)

private theorem open_right : IsOpen (b.right c) :=
  (b.opened.preimage continuous_retractLeft).inter isOpen_univ

private theorem overlap : ContractibleSpace
    (b.left c ∩ b.right c : Set (WedgeAt b.X c.X b.pt c.pt)) :=
  region_inter (x := b.pt) (y := c.pt) (A := b.U) (B := c.U) ▸
    regionContractible b.mem c.mem b.contraction c.contraction

theorem join_simple (hb : SimplyConnectedSpace b.X) (hc : SimplyConnectedSpace c.X) :
    SimplyConnectedSpace (b.join c).X := by
  have := b.overlap c
  have hleft : SimplyConnectedSpace (b.left c) :=
    (regionHomotopyEquivLeft (x := b.pt) c.mem c.contraction).simplyConnectedSpace_iff.mpr hb
  have hright : SimplyConnectedSpace (b.right c) :=
    (regionSwap.toHomotopyEquiv.trans
      (regionHomotopyEquivLeft (x := c.pt) b.mem b.contraction)).simplyConnectedSpace_iff.mpr hc
  exact @CWManifolds.simplyConnected_of_open_simplyConnected_cover
    (WedgeAt b.X c.X b.pt c.pt) _ _ _ (b.open_left c)
    (b.open_right c) (region_cover b.mem c.mem) hleft hright inferInstance

/-- Mayer–Vietoris subtracts the contribution of the common vertex. -/
theorem join_euler {m n : ℤ} (hb : HasEuler b.X m) (hc : HasEuler c.X n) :
    HasEuler (b.join c).X (m + n - 1) := by
  have := b.overlap c
  refine HasEulerOver.union (b.open_left c) (b.open_right c) (region_cover b.mem c.mem)
    (HasEulerOver.of_equiv ?_ hb) (HasEulerOver.of_equiv ?_ hc) ?_
  · exact homotopyEquivSingularHomologyEquiv ℚ
      (regionHomotopyEquivLeft (x := b.pt) c.mem c.contraction)
  · exact homotopyEquivSingularHomologyEquiv ℚ (regionSwap.toHomotopyEquiv.trans
      (regionHomotopyEquivLeft (x := c.pt) b.mem b.contraction))
  · have : RationallyAcyclicSpace
        (b.left c ∩ b.right c : Set (WedgeAt b.X c.X b.pt c.pt)) :=
      contractible_rationallyAcyclic
    exact HasEulerOver.of_acyclic

/-- The last wedge attachment makes a cut point. -/
theorem join_nonhomogeneous [Nontrivial b.X] [Nontrivial c.X]
    (h : PreconnectedSpace (b.join c).X) : ¬HomogeneousSpace (b.join c).X := by
  intro hh
  have : Nontrivial (b.join c).X := WedgeAt.nontrivial_of_right
  have : HasCutPoint (b.join c).X := {
    toPreconnectedSpace := h
    exists_point := ⟨WedgeAt.glue, not_isPreconnected_compl_glue isClosed_singleton
      isClosed_singleton⟩ }
  obtain ⟨a, _, _, ha, _⟩ := Characterisations.exists_two_nonCutPoints_of_compact_connected_t2
    (not_subsingleton (b.join c).X)
  exact HasCutPoint.cutPointSpace.cut a ha

end Based

end TopologyByExample.CWFrame.Wedge
