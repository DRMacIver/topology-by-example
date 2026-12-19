/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSeamBase
public import TopologyByExample.Slices.FiniteT0.BundlePart12
import all TopologyByExample.Spaces.KleinOrder
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.Product

/-!
# The two-sheeted circle covering and maps of products

The eight-point crown projects onto the four-point crown by a double
cover. Lifting paths shows that this map is injective on fundamental
groups. Taking products preserves this injectivity, by projecting loops
onto both factors.

This adapts the arguments of `FiniteT0FastProductLoops` and `FiniteT0FastDegreeModel`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FinitePoset.DoubleCylinder

open CategoryTheory Function

variable {A X : Type} [PartialOrder A] [PartialOrder X] [TopologicalSpace A]
    [Topology.IsUpperSet A] [TopologicalSpace X] [Topology.IsUpperSet X]
variable {B Y : Type} [PartialOrder B] [PartialOrder Y] [TopologicalSpace B]
    [Topology.IsUpperSet B] [TopologicalSpace Y] [Topology.IsUpperSet Y]

/-- The product of two order maps. -/
def product (f : A →o B) (g : X →o Y) : A × X →o B × Y :=
  ⟨fun p ↦ (f p.1, g p.2), fun _ _ h ↦ ⟨f.monotone h.1, g.monotone h.2⟩⟩

open Path.Homotopic in
/-- Injectivity on fundamental groups is preserved by products. -/
theorem product_injective (f : A →o B) (g : X →o Y) (a : A) (x : X)
    (hf : Injective (FundamentalGroup.map (continuousMap f) a))
    (hg : Injective (FundamentalGroup.map (continuousMap g) x)) :
    Injective (FundamentalGroup.map (continuousMap (product f g)) (a, x)) := by
  let m := FundamentalGroup.map (continuousMap (product f g)) (a, x)
  have fst (u : FundamentalGroup (A × X) (a, x)) :
      FundamentalGroup.map ContinuousMap.fst (f a, g x) (m u) =
        FundamentalGroup.map (continuousMap f) a (.of (projLeft u.asHom)) := by
    obtain ⟨q⟩ := u
    refine Quotient.inductionOn q fun γ ↦ ?_
    rfl
  have snd (u : FundamentalGroup (A × X) (a, x)) :
      FundamentalGroup.map ContinuousMap.snd (f a, g x) (m u) =
        FundamentalGroup.map (continuousMap g) x (.of (projRight u.asHom)) := by
    obtain ⟨q⟩ := u
    refine Quotient.inductionOn q fun γ ↦ ?_
    rfl
  intro u v huv
  have h₁ := hf ((fst u).symm.trans ((congrArg _ huv).trans (fst v)))
  have h₂ := hg ((snd u).symm.trans ((congrArg _ huv).trans (snd v)))
  apply End.ext
  exact (prod_projLeft_projRight u.asHom).symm.trans
    ((congrArg₂ prod (congrArg End.asHom h₁) (congrArg End.asHom h₂)).trans
      (prod_projLeft_projRight v.asHom))

namespace Degree

open Pi1Cert.Examples

/-- The face order of a two-edge circle. -/
abbrev C₄ := circle4Code.Space

/-- The face order of a four-edge circle. -/
def crown : Code := ⟨[1, 2, 4, 8, 19, 38, 76, 137], by decide +kernel⟩

/-- The eight-point circle with its upper topology. -/
abbrev C₈ := crown.Space

/-- Identify the antipodal vertices and the antipodal edges. -/
def d : C₈ →o C₄ :=
  let p (x : C₈) : C₄ :=
    ⟨x.val % 2 + 2 * (x.val / 4),
      (show ∀ i : C₈, i.val % 2 + 2 * (i.val / 4) < circle4Code.n by decide +kernel) x⟩
  ⟨p, by unfold Monotone; decide +kernel⟩

/-- Each minimal neighbourhood lifts to two disjoint copies. -/
theorem covering : IsCoveringMap (continuousMap d) := by
  change IsCoveringMap d
  apply KleinOrder.orderCover d <;> decide +kernel

/-- The comparability graph of the eight-point circle is connected. -/
theorem connected8 : PathConnectedSpace C₈ :=
  Pi1Cert.pathConnectedSpace ⟨0, [0, 4, 5, 7, 0, 1, 3, 0], [0, 2, 4, 2, 1, 3, 3, 1]⟩
    (by decide +kernel)

end Degree

end TopologyByExample.FinitePoset.DoubleCylinder
