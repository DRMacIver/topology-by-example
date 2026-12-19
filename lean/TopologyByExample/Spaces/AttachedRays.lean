/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AttachedRay.Topology
public import TopologyByExample.Spaces.AttachedRay.CW
public import TopologyByExample.Spaces.AttachedRay.Homology
public import TopologyByExample.Spaces.AttachedRay.Obstructions
public import TopologyByExample.Theorems.SphereProductHomology
public import TopologyByExample.Theorems.WedgeHomology
public import TopologyByExample.Theorems.CWAcyclicProducts
public import TopologyByExample.Theorems.CutPoints

/-!
# Rays of acyclic complexes, Moore spaces and mixed attachments

The order complex model of the binary icosahedral presentation has trivial reduced
homology and nontrivial fundamental group. The suspended projective plane is
simply connected and has integral homology torsion. The wedge combining these
examples has trivial first homology and is rationally acyclic. Products with
odd spheres give zero Euler characteristic in all three cases.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.AttachedRay

open CWComplexes CWManifolds SphereGadgets

/-- Parameters for the family of rays with a compact path connected CW attachment. -/
structure Attachment where
  /-- The space to be repeated. -/
  carrier : Type
  /-- Its topology. -/
  [topology : TopologicalSpace carrier]
  /-- Each attachment is compact. -/
  compact : CompactSpace carrier
  /-- Each attachment is a CW complex. -/
  cw : CWComplexSpace carrier
  /-- Each attachment is nonempty and path connected. -/
  path : PathConnectedSpace carrier

attribute [instance] Attachment.topology Attachment.compact Attachment.cw Attachment.path

/-- The acyclic binary icosahedral complex. -/
def icosahedral : Attachment :=
  ⟨PoincareMinusBall.Space, PoincareMinusBall.compact, PoincareMinusBall.cw,
    inferInstance⟩

/-- A Moore space for the group of order two in degree two. -/
def moore : Attachment :=
  ⟨SuspendedPlane, SuspendedPlane.compact, SuspendedPlane.cwComplexSpace,
    SuspendedPlane.rational.pathConnected⟩

/-- Two icosahedral complexes wedged with a suspended projective plane. -/
def mixed : Attachment :=
  ⟨SuspendedWedge.Space, SuspendedWedge.compact, SuspendedWedge.cw,
    SuspendedWedge.pathConnected⟩

variable (A : Attachment)

/-- A chosen zero-cell of a CW structure on the attachment. -/
abbrev vertex := GraphStick.point A.carrier

/-- The ray for this attachment. -/
abbrev ray := Space (vertex A)

instance : T2Space A.carrier := A.cw.t2

theorem nontrivial : Nontrivial (ray A) := by
  refine ⟨includeAt (vertex A) 0 (vertex A), includeAt (vertex A) 1 (vertex A), fun h ↦ ?_⟩
  have he : ((0 : ℕ) : ℝ) = ((1 : ℕ) : ℝ) := congrArg (fun x ↦ x.val.1) h
  norm_num at he

/-- A point strictly inside the first edge separates the two adjacent copies. -/
theorem cut : HasCutPoint (ray A) := by
  let p : ray A := ⟨(1 / 2, vertex A), by norm_num, Or.inl rfl⟩
  let f : ray A → ℝ := fun z ↦ z.val.1
  have hf : Continuous f := by unfold f; fun_prop
  have he (z : ray A) (hz : f z = 1 / 2) : z = p := by
    refine Subtype.ext (Prod.ext hz ?_)
    rcases z.property.2 with h | ⟨n, hn⟩
    · exact h
    change z.val.1 = 1 / 2 at hz
    have hlt : (n : ℝ) < 1 := by linarith
    have : n < 1 := by exact_mod_cast hlt
    have : n = 0 := by omega
    subst n
    norm_num at hn
    linarith
  refine ⟨⟨p, fun hc ↦ ?_⟩⟩
  have h₀ : 0 ∈ f '' ({p}ᶜ : Set (ray A)) := by
    refine ⟨includeAt (vertex A) 0 (vertex A), fun h ↦ ?_, by simp [f, includeAt]⟩
    have : ((0 : ℕ) : ℝ) = 1 / 2 := congrArg f (show _ = p from h)
    norm_num at this
  have h₁ : 1 ∈ f '' ({p}ᶜ : Set (ray A)) := by
    refine ⟨includeAt (vertex A) 1 (vertex A), fun h ↦ ?_, by simp [f, includeAt]⟩
    have : ((1 : ℕ) : ℝ) = 1 / 2 := congrArg f (show _ = p from h)
    norm_num at this
  obtain ⟨z, hz, h⟩ := (hc.image f hf.continuousOn).ordConnected.out h₀ h₁
    (show (1 / 2 : ℝ) ∈ Set.Icc 0 1 by constructor <;> norm_num)
  exact hz (he z h)

theorem infinite_generators (h : ¬AbelianFundamentalGroupSpace A.carrier) :
    ¬FinitelyGeneratedFundamentalGroupSpace (ray A) :=
  not_fg_pi1 (vertex A) fun _ ↦ h simplyConnected_abelianFundamentalGroup

/-- The three-sphere factor gives vanishing Euler characteristic. -/
theorem euler_three (h : RationallyAcyclicSpace (ray A)) :
    EulerCharacteristicZeroSpace (ray A × ThreeSphere) :=
  SphereProductHomology.euler threeSphereHomeomorphEuclSphere3 (by decide)

/-- Vanishing in degree one survives multiplication by the three-sphere. -/
theorem first_three (h : TrivialFirstHomologySpace (ray A)) :
    TrivialFirstHomologySpace (ray A × ThreeSphere) :=
  trivialFirstHomology_prod_sphere (j := 1) threeSphereHomeomorphEuclSphere3

section Icosahedral

local instance : AcyclicSpace (ray icosahedral) := by
  have : AcyclicSpace icosahedral.carrier := PoincareMinusBall.acyclic
  exact acyclic _

local instance : RationallyAcyclicSpace (ray icosahedral) := acyclic_rationallyAcyclic
local instance : TorsionFreeHomologySpace (ray icosahedral) := acyclic_torsionFreeHomology
local instance : FinitelyGeneratedHomologySpace (ray icosahedral) :=
  acyclic_finitelyGeneratedHomology

/-- Euler characteristic zero for the product with a circle. -/
theorem circle_euler : EulerCharacteristicZeroSpace (ray icosahedral × Circle) :=
  SphereProductHomology.euler circleHomeomorphEuclSphereOne (by decide)

/-- Finite total homology for the product with a circle. -/
theorem circle_fg : FinitelyGeneratedHomologySpace (ray icosahedral × Circle) :=
  SphereProductHomology.fg circleHomeomorphEuclSphereOne

/-- Torsion-free homology for the product with a circle. -/
theorem circle_tf : TorsionFreeHomologySpace (ray icosahedral × Circle) :=
  torsionFreeHomology_prod_sphere circleHomeomorphEuclSphereOne

/-- Finite total homology for the product with the three-sphere. -/
theorem three_fg : FinitelyGeneratedHomologySpace (ray icosahedral × ThreeSphere) :=
  SphereProductHomology.fg threeSphereHomeomorphEuclSphere3

/-- Torsion-free homology for the product with the three-sphere. -/
theorem three_tf : TorsionFreeHomologySpace (ray icosahedral × ThreeSphere) :=
  torsionFreeHomology_prod_sphere threeSphereHomeomorphEuclSphere3

/-- The full integral homology calculation for the principal example. -/
theorem three_homology :
    Nonempty (SingularHomology ℤ (ray icosahedral × ThreeSphere) 0 ≃ₗ[ℤ] ℤ) ∧
    Nonempty (SingularHomology ℤ (ray icosahedral × ThreeSphere) 3 ≃ₗ[ℤ] ℤ) ∧
    ∀ n : ℕ, n ≠ 0 → n ≠ 3 →
      Subsingleton (SingularHomology ℤ (ray icosahedral × ThreeSphere) n) := by
  have := threeSphere_pathConnectedSpace
  let e := sphereSwap (B := ray icosahedral) threeSphereHomeomorphEuclSphere3
  have h (n : ℕ) (hn : n ≠ 0) := AcyclicSpace.vanish (X := ray icosahedral) n
    (Nat.pos_of_ne_zero hn)
  obtain ⟨f⟩ := AcyclicProducts.sphere_prod_top ℤ _ h 3 (by decide)
  refine ⟨⟨pathConnectedSingularHomologyZeroEquiv ℤ⟩,
    ⟨(homotopyEquivSingularHomologyEquiv ℤ e.toHomotopyEquiv 3).trans f⟩, fun n h₀ h₃ ↦ ?_⟩
  have := AcyclicProducts.sphere_prod_vanish ℤ _ h 3 n h₀ h₃
  exact (homotopyEquivSingularHomologyEquiv ℤ e.toHomotopyEquiv n).toEquiv.subsingleton

end Icosahedral


open Set Topology in
/-- Every CW structure on a ray of compact complexes has countably many cells
and is locally finite. -/
theorem cells (A : Attachment)
    [c : CWComplex (univ : Set (ray A))] :
    Countable (Σ n, c.cell n) ∧ LocallyFinite (fun i : Σ n, c.cell n ↦
      cwOpenCell i.1 i.2) := by
  have := locallyCompact (vertex A)
  have := secondCountable (vertex A)
  have hf : LocallyFinite (fun i : Σ n, c.cell n ↦
      cwOpenCell i.1 i.2) := by
    intro x
    obtain ⟨L, hl, hn⟩ := exists_compact_mem_nhds x
    refine ⟨L, hn, ?_⟩
    simpa only [inter_comm] using cw_isCompact_finite_openCells hl
  exact ⟨countable_univ_iff.mp (hf.countable_univ fun i ↦ RelCWComplex.openCell_nonempty
    (C := (univ : Set (ray A))) (D := ∅) i.1 i.2), hf⟩

/-- The finite covering dimension bound also applies with the sphere factor. -/
theorem dimension_three : FiniteDimensionalSpace (ray A × ThreeSphere) := by
  have := threeSphere_cwComplexSpace
  have := threeSphere_compactSpace
  exact prod_finiteDimensional _ _

theorem dimension_circle : FiniteDimensionalSpace (ray A × Circle) := by
  have := circle_cwComplexSpace
  exact prod_finiteDimensional _ _

theorem icosahedral_euler : EulerCharacteristicZeroSpace (ray icosahedral × ThreeSphere) := by
  have : AcyclicSpace icosahedral.carrier := PoincareMinusBall.acyclic
  have := acyclic (vertex icosahedral)
  exact euler_three _ acyclic_rationallyAcyclic

theorem icosahedral_first : TrivialFirstHomologySpace (ray icosahedral × ThreeSphere) := by
  have : AcyclicSpace icosahedral.carrier := PoincareMinusBall.acyclic
  have := acyclic (vertex icosahedral)
  exact first_three _ acyclic_trivialFirstHomology

theorem moore_euler : EulerCharacteristicZeroSpace (ray moore × ThreeSphere) := by
  have : RationallyAcyclicSpace moore.carrier := SuspendedPlane.rational
  exact euler_three _ (rational _)

theorem mixed_euler : EulerCharacteristicZeroSpace (ray mixed × ThreeSphere) := by
  have : RationallyAcyclicSpace mixed.carrier := SuspendedWedge.rational
  exact euler_three _ (rational _)

theorem mixed_first : TrivialFirstHomologySpace (ray mixed × ThreeSphere) := by
  have : TrivialFirstHomologySpace mixed.carrier := SuspendedWedge.first
  exact first_three _ (first _)

end TopologyByExample.AttachedRay
