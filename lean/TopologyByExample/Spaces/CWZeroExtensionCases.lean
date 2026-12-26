/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWZeroExtensionBase
public import TopologyByExample.Spaces.CWDihedral
public import TopologyByExample.Spaces.CWDihedralCells
public import TopologyByExample.Spaces.CWDihedralRational
public import TopologyByExample.Spaces.HigmanRealization
public import TopologyByExample.Spaces.KleinHigman
import TopologyByExample.Slices.Dispersion.FiveRoot

/-!
# Six rationally acyclic summands

Use four order complexes and two homogeneous complexes. At a vertex in an
order complex the open star contracts relative to the vertex. In a compact
homogeneous CW complex, a Euclidean chart can be transported to any vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample

open CWComplexes CWManifolds

/-- In a compact homogeneous CW complex, every point has an open
neighbourhood contracting to it relative to it. -/
theorem CWComplexes.exists_pointedContraction_of_homogeneous {X : Type} [TopologicalSpace X]
    [CWComplexSpace X] [CompactSpace X] [h : HomogeneousSpace X] (x : X) :
    ∃ A : Set X, IsOpen A ∧ ∃ hx : x ∈ A, Nonempty (WedgeAt.PointedContraction (⟨x, hx⟩ : A)) := by
  have : Nonempty X := ⟨x⟩
  obtain ⟨U, d, hu, ⟨e⟩⟩ := PilotFive.open_cell X
  obtain ⟨f, hf⟩ := h.out x (e.symm 0).val
  have hx : x ∈ f ⁻¹' U := by
    rw [Set.mem_preimage, hf]
    exact (e.symm 0).property
  exact ⟨_, hu.preimage f.continuous, hx,
    ⟨WedgeAt.chartContraction _ ((f.subtype fun _ ↦ Iff.rfl).trans e)⟩⟩

namespace CWZeroExtension

open CWFrame.Wedge FinitePoset.Pi1Cert.Examples

/-- Attach at a vertex of a nondegenerate, compact, homogeneous, rationally
acyclic CW complex. -/
def homogeneous (X : Type) [TopologicalSpace X] [h : CWComplexSpace X] [CompactSpace X]
    [Nontrivial X] [HomogeneousSpace X] (hr : RationallyAcyclicSpace X) : Summand := by
  have := hr.pathConnected
  let c := h.cw.some
  let i := (cwComplex_exists_zeroCell c (Classical.arbitrary X)).some
  let u := exists_pointedContraction_of_homogeneous (c.map 0 i 0)
  let b : Based := {
    X := X
    t2 := h.t2
    cells := c
    vertex := i
    U := u.choose
    opened := u.choose_spec.1
    mem := u.choose_spec.2.choose
    contraction := u.choose_spec.2.choose_spec.some
    stab := finiteStabilizerOrbits_of_homogeneous _ }
  exact ⟨b, hr, inferInstanceAs (Nontrivial X)⟩

/-- Attach at a vertex of a nondegenerate, rationally acyclic order complex. -/
def ofOrder (X : Type) [TopologicalSpace X] [Finite X] [T0Space X]
    [Nontrivial (FiniteT0.OrderRealization X)] (hr : RationallyAcyclicSpace
      (FiniteT0.OrderRealization X)) : Summand :=
  ⟨@initial X (specializationOrder X) (Fintype.ofFinite X)
    (inferInstanceAs (Nonempty (FiniteT0.OrderRealization X))), hr,
    inferInstanceAs (Nontrivial (FiniteT0.OrderRealization X))⟩

/-- The six choices of rationally acyclic summand. -/
inductive Model
  /-- The real projective plane. -/
  | plane
  /-- A manifold with dihedral fundamental group of order eight. -/
  | dihedral
  /-- The acyclic binary icosahedral complex. -/
  | icosahedral
  /-- Two copies of the binary icosahedral complex joined at a vertex. -/
  | double
  /-- The acyclic order complex of the 84-point Higman order. -/
  | higman
  /-- The Klein bottle attached to the four-block Higman complex. -/
  | klein
  deriving DecidableEq

/-- The fundamental group and homology distinctions among the summands. -/
structure Choice (m : Model) where
  /-- The chosen summand. -/
  c : Summand
  /-- Only the real projective plane has abelian fundamental group. -/
  abelian : AbelianFundamentalGroupSpace c.b.X ↔ m = .plane
  /-- Three of the groups are finite. -/
  finite : FiniteFundamentalGroupSpace c.b.X ↔ m = .plane ∨ m = .dihedral ∨ m = .icosahedral
  /-- The two groups built from Higman's group are torsion-free. -/
  torsionFree : TorsionFreeFundamentalGroupSpace c.b.X ↔ m = .higman ∨ m = .klein
  /-- The first homology vanishes on the three acyclic examples. -/
  first : TrivialFirstHomologySpace c.b.X ↔ m = .icosahedral ∨ m = .double ∨ m = .higman
  /-- The same three examples have torsion-free integral homology. -/
  free : TorsionFreeHomologySpace c.b.X ↔ m = .icosahedral ∨ m = .double ∨ m = .higman

attribute [local instance] RealProjectivePlane.nontrivial RealProjectivePlane.compactSpace
  realProjectivePlane_cwComplexSpace realProjectivePlane_homogeneous
  CWDihedral.cw CWDihedral.compact CWDihedral.homogeneous
  HigmanRealization.nontrivial KleinHigman.nontrivial

local instance : Nontrivial CWDihedral.B := by
  by_contra h
  have := not_nontrivial_iff_subsingleton.mp h
  exact CWDihedral.nonabelian subsingleton_abelianFundamentalGroup

local instance : T0Space FinitePoset.DoubleCylinder.KleinAttachment.Model :=
  FinitePoset.t0Space_of_isUpperSet (α := FinitePoset.DoubleCylinder.KleinAttachment.Model)

/-- Realize the six summands with their vertex data. -/
def choose : (m : Model) → Choice m
  | .plane =>
    { c := homogeneous RealProjectivePlane realProjectivePlane_rationallyAcyclic
      abelian := iff_of_true realProjectivePlane_abelianFundamentalGroup rfl
      finite := iff_of_true realProjectivePlane_finiteFundamentalGroup (by decide)
      torsionFree := iff_of_false realProjectivePlane_not_torsionFreeFundamentalGroup (by decide)
      first := iff_of_false realProjectivePlane_not_trivialFirstHomology (by decide)
      free := iff_of_false realProjectivePlane_not_torsionFreeHomology (by decide) }
  | .dihedral =>
    { c := homogeneous CWDihedral.B CWDihedral.rational
      abelian := iff_of_false CWDihedral.nonabelian (by decide)
      finite := iff_of_true CWDihedral.finite (by decide)
      torsionFree := iff_of_false CWDihedral.not_torsionFree (by decide)
      first := iff_of_false CWDihedral.not_trivialFirst (by decide)
      free := iff_of_false CWDihedral.not_torsionFreeHomology (by decide) }
  | .icosahedral =>
    { c := ofOrder icosahedralCode.Space
        (acyclic_rationallyAcyclic (h := PoincareMinusBall.acyclic))
      abelian := iff_of_false IcosahedralWitnesses.K.not_abelian (by decide)
      finite := iff_of_true PoincareMinusBall.finiteFundamentalGroup (by decide)
      torsionFree := iff_of_false IcosahedralWitnesses.K.not_torsionFree (by decide)
      first := iff_of_true (acyclic_trivialFirstHomology (h := PoincareMinusBall.acyclic))
        (by decide)
      free := iff_of_true (acyclic_torsionFreeHomology (h := PoincareMinusBall.acyclic))
        (by decide) }
  | .double =>
    { c := ofOrder WedgeTwoIcosahedral.WedgePoset
        (acyclic_rationallyAcyclic (h := WedgeTwoIcosahedral.acyclic))
      abelian := iff_of_false IcosahedralWitnesses.Wedge.not_abelian (by decide)
      finite := iff_of_false WedgeTwoIcosahedral.not_finiteFundamentalGroup (by decide)
      torsionFree := iff_of_false IcosahedralWitnesses.Wedge.not_torsionFree (by decide)
      first := iff_of_true (acyclic_trivialFirstHomology (h := WedgeTwoIcosahedral.acyclic))
        (by decide)
      free := iff_of_true (acyclic_torsionFreeHomology (h := WedgeTwoIcosahedral.acyclic))
        (by decide) }
  | .higman =>
    { c := ofOrder acyclic84Code.Space HigmanRealization.rational
      abelian := iff_of_false HigmanRealization.nonabelian (by decide)
      finite := iff_of_false HigmanRealization.infinite (by decide)
      torsionFree := iff_of_true HigmanRealization.torsionFree (by decide)
      first := iff_of_true HigmanRealization.trivialFirst (by decide)
      free := iff_of_true HigmanRealization.homology (by decide) }
  | .klein =>
    { c := ofOrder FinitePoset.DoubleCylinder.KleinAttachment.Model KleinHigman.rational
      abelian := iff_of_false KleinHigman.nonabelian (by decide)
      finite := iff_of_false KleinHigman.infinite (by decide)
      torsionFree := iff_of_true KleinHigman.torsionFree (by decide)
      first := iff_of_false KleinHigman.first (by decide)
      free := iff_of_false KleinHigman.torsion (by decide) }

end CWZeroExtension

end TopologyByExample
