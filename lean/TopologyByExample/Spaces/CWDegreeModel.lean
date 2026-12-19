/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSeam
public import TopologyByExample.Spaces.CWDegreeCircles
import TopologyByExample.Theorems.PromotedAsphericalUnionVanKampen

/-!
# A torus attachment with a two-sheeted covering

Glue a product of a circle and the Higman model to a torus. The
overlap maps to the torus by a double cover on the first coordinate.
Then attach another Higman model along the horizontal circle. Projection
onto that circle splits its inclusion before the last attachment.

This construction is adapted from `FiniteT0FastDegreeModel`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FinitePoset.DoubleCylinder.Degree

open Pi1Cert Pi1Cert.Examples HigmanAspherical Function CWComplexes

/-- The acyclic Higman space. -/
abbrev H := hopCode.Space

/-- The map into the product with the Higman space. -/
def f := product (OrderHom.id : C₈ →o C₈) FreeSeam.attachment

/-- The two-sheeted torus covering. -/
def g := product d (OrderHom.id : C₄ →o C₄)

/-- The initial cylinder with the torus as one end. -/
abbrev Base := DoubleCylinder f g

/-- The horizontal attaching circle in the second target. -/
def attach : C₄ →o Base :=
  ⟨fun x ↦ right (x, ⟨0, by decide⟩), fun _ _ h ↦ ⟨h, le_rfl⟩⟩

/-- The second attachment kills the remaining generator of first homology. -/
abbrev Model := DoubleCylinder attach FreeSeam.attachment

local instance : PathConnectedSpace C₄ := circle4_pathConnectedSpace
local instance : PathConnectedSpace C₈ := connected8
local instance : PathConnectedSpace Base := connected f g

private theorem identity {X : Type} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
    (x : X) : Injective (FundamentalGroup.map (continuousMap (OrderHom.id : X →o X)) x) := by
  have h (p : FundamentalGroup X x) :
      FundamentalGroup.map (continuousMap (OrderHom.id : X →o X)) x p = p := by
    obtain ⟨q⟩ := p
    refine Quotient.inductionOn q fun γ ↦ ?_
    rfl
  exact fun u v e ↦ (h u).symm.trans (e.trans (h v))

private theorem base_aspherical : AsphericalSpace Base := by
  have circle4_aspherical : AsphericalSpace C₄ :=
    asphericalSpace_of_heightAtMostOne (by decide +kernel)
  have circle8_aspherical : AsphericalSpace C₈ :=
    asphericalSpace_of_heightAtMostOne (by decide +kernel)
  have : AsphericalSpace (C₈ × H) := prod_aspherical_iff.mpr ⟨circle8_aspherical, inferInstance⟩
  have : AsphericalSpace (C₄ × C₄) := prod_aspherical_iff.mpr
    ⟨circle4_aspherical, circle4_aspherical⟩
  have : AsphericalSpace (C₈ × C₄) :=
    prod_aspherical_iff.mpr ⟨circle8_aspherical, circle4_aspherical⟩
  let a : C₈ := ⟨0, by decide⟩
  let b : C₄ := ⟨0, by decide⟩
  have inj :=
    AsphericalUnion.fundamentalGroup_map_injective (continuousMap d) covering a
  exact aspherical f g (a, b)
    (product_injective _ _ _ _ (identity a) (FreeSeam.attachment_injective b))
    (product_injective _ _ _ _ inj (identity b))

private def project : C(Base, C₄) where
  toFun
    | left x => d x.1
    | right y => y.1
    | mid a => d a.1
  continuous_toFun := by
    apply Topology.IsUpperSet.monotone_iff_continuous.mp
    rintro (x | y | a) (u | v | b) h <;>
      first | exact False.elim h | exact h.1 | exact d.monotone h.1

/-- Both ends are connected and the attaching circle is nonempty. -/
theorem model_connected : PathConnectedSpace Model := connected _ _

/-- The inclusions of the gluing circles and torus induce injections on fundamental groups. -/
theorem model_aspherical : AsphericalSpace Model := by
  have := base_aspherical
  have : AsphericalSpace C₄ :=
    asphericalSpace_of_heightAtMostOne (by decide +kernel)
  let x : C₄ := ⟨0, by decide⟩
  refine aspherical _ _ x ?_ (FreeSeam.attachment_injective x)
  have h : LeftInverse (FundamentalGroup.map project (attach x))
      (FundamentalGroup.map (continuousMap attach) x) := by
    intro ⟨p⟩
    refine Quotient.inductionOn p fun γ ↦ ?_
    rfl
  exact h.injective

end TopologyByExample.FinitePoset.DoubleCylinder.Degree
