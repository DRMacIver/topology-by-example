/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MandelbrotInterior
public import TopologyByExample.Spaces.MandelbrotExterior
public import TopologyByExample.Theorems.PlaneTopology.ComplexSubspaces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.InteriorEmbeddings
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import TauCetiPlane.Topology.JordanCurve.Basic
import TopologyByExample.Theorems.PolishSpacesExamples
import Mathlib.Topology.Algebra.GroupWithZero
import Mathlib.Topology.Algebra.Group.Units

/-!
# Manifolds and group structures in the parameter plane

Both open parts of the parameter plane admit topological group
structures. The escaping region is a cylinder, whereas the interior
has a discrete factor recording the component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

namespace MandelbrotExterior

/-- The unbounded component of the complement of the boundary is
an open cylinder. -/
theorem homeomorph_cylinder : Nonempty (MandelbrotExterior ≃ₜ Circle × ℝ) := by
  obtain ⟨e⟩ := homeomorph_punctured
  exact ⟨(e.trans (homeomorphUnitSphereProd ℂ)).trans
    ((TauCeti.sphereCircleHomeomorph 0 one_pos).prodCongr Real.expOrderIso.toHomeomorph.symm)⟩

/-- The multiplicative group of nonzero complex numbers models the exterior. -/
theorem admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure MandelbrotExterior := by
  obtain ⟨e⟩ := homeomorph_punctured
  let u : ℂˣ ≃ₜ ({0}ᶜ : Set ℂ) := unitsHomeomorphNeZero
  exact (Homeomorph.admitsTopologicalGroupStructure_iff
    (e.trans u.symm)).mpr ⟨inferInstance, inferInstance⟩

/-- Exterior points have open plane neighbourhoods. -/
theorem manifold : LocalModels.Manifold false MandelbrotExterior :=
  LocalModels.manifold_of_isOpen_complex isOpen

/-- The exterior is not at most one-dimensional. -/
theorem not_dimAtMostOneSpace : ¬DimAtMostOneSpace MandelbrotExterior :=
  not_dimAtMostOneSpace_of_nonempty_interior (by rw [isOpen.interior_eq]; exact ⟨_, three_mem⟩)

end MandelbrotExterior

namespace MandelbrotInterior


/-- Numbering the components by the integers gives the interior a
compatible group structure. -/
theorem admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure MandelbrotInterior := by
  let e : ℤ ≃ₜ ℕ :=
    { toEquiv := Equiv.intEquivNat
      continuous_toFun := continuous_of_discreteTopology
      continuous_invFun := continuous_of_discreteTopology }
  obtain ⟨h⟩ := homeomorph_nat_prod_complex
  exact (Homeomorph.admitsTopologicalGroupStructure_iff
    (h.trans (e.symm.prodCongr (_root_.Homeomorph.refl ℂ)))).mpr
    PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

/-- Interior points have open plane neighbourhoods. -/
theorem manifold : LocalModels.Manifold false MandelbrotInterior :=
  LocalModels.manifold_of_isOpen_complex isOpen_interior

/-- The parameter zero has a planar neighbourhood in the interior. -/
theorem not_dimAtMostOneSpace : ¬DimAtMostOneSpace MandelbrotInterior :=
  not_dimAtMostOneSpace_of_nonempty_interior
    (by rw [interior_interior]; exact ⟨_, zero_mem_interior_mandelbrotSet⟩)

end MandelbrotInterior

end TopologyByExample
