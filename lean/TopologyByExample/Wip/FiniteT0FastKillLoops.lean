/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastLoopDetection
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Killing loops by attachment

Suppose the images of a list of maps detect abelian representations.
Attaching a space with trivial first homology along the first map makes
the remaining maps sufficient for detection. Iteration terminates with
a space of trivial first homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.DoubleCylinder

open AsphericalUnion CategoryTheory Wedge.IsOpenWedge

variable {A X Y : Type} [PartialOrder A] [PartialOrder X] [PartialOrder Y]
    [TopologicalSpace A] [Topology.IsUpperSet A]
    [TopologicalSpace X] [Topology.IsUpperSet X] [TopologicalSpace Y] [Topology.IsUpperSet Y]

/-- A family detecting all nontrivial abelian representations on loops. -/
@[expose] def Detects (fs : List (A →o X)) : Prop :=
  ∀ (M : Type) [CommGroup M] (F : FundamentalGroupoid X ⥤ SingleObj M),
    (∀ f ∈ fs, TrivialOnLoops (FundamentalGroupoid.map (continuousMap f) ⋙ F)) →
      TrivialOnLoops F

theorem Detects.nil [PathConnectedSpace X] (h : Detects ([] : List (A →o X))) :
    TrivialFirstHomologySpace X :=
  trivialFirstHomology_iff_loops.mpr fun M _ F ↦ h M F (by simp)

variable (f : A →o X) (g : A →o Y)

/-- The first target inside the double cylinder. -/
@[expose] def embed : X →o DoubleCylinder f g where
  toFun := left
  monotone' _ _ h := h

private def other : Y →o DoubleCylinder f g where
  toFun := right
  monotone' _ _ h := h

private theorem attached {M : Type} [CommGroup M] [PathConnectedSpace Y]
    (hy : TrivialFirstHomologySpace Y)
    (F : FundamentalGroupoid (DoubleCylinder f g) ⥤ SingleObj M) :
    TrivialOnLoops (FundamentalGroupoid.map (continuousMap f) ⋙
      FundamentalGroupoid.map (continuousMap (embed f g)) ⋙ F) := by
  let c : C(A, DoubleCylinder f g) :=
    ⟨mid, Topology.IsUpperSet.monotone_iff_continuous.mp (fun _ _ h ↦ h)⟩
  have u : c.Homotopic ((continuousMap (embed f g)).comp (continuousMap f)) :=
    (homotopicRel_of_le (fun x ↦ show f x ≤ f x from le_rfl)).homotopic
  have v : c.Homotopic ((continuousMap (other f g)).comp (continuousMap g)) :=
    (homotopicRel_of_le (fun x ↦ show g x ≤ g x from le_rfl)).homotopic
  have h := (trivialFirstHomology_iff_loops.mp hy M
    (FundamentalGroupoid.map (continuousMap (other f g)) ⋙ F)).pull (continuousMap g)
  rw [← Functor.assoc, ← FundamentalGroupoid.map_comp] at h ⊢
  exact h.homotopic (v.symm.trans u)

variable {f} {fs : List (A →o X)} [PathConnectedSpace A]

theorem Detects.skip (h : Detects (f :: fs)) (a : A)
    (hf : ∀ p, FundamentalGroup.map (continuousMap f) a p = 1) : Detects fs := by
  intro M _ F hs
  apply h M F
  intro k hk
  rcases List.mem_cons.mp hk with rfl | hk
  · apply TrivialOnLoops.of_point a
    intro p
    change loopHom F (continuousMap k a) (FundamentalGroup.map (continuousMap k) a p) = 1
    rw [hf, map_one]
  exact hs k hk

theorem Detects.attach [PathConnectedSpace X] [PathConnectedSpace Y]
    (h : Detects (f :: fs)) (hy : TrivialFirstHomologySpace Y) :
    Detects (fs.map fun k ↦ (embed f g).comp k) := by
  intro M _ F hs
  have := connected f g
  have := pathConnectedSpace_of_homotopyEquiv (first f g).equiv
  have := pathConnectedSpace_of_homotopyEquiv (second f g).equiv
  have := pathConnectedSpace_of_homotopyEquiv
    (homeomorphOfOrderIso (overlap f g)).symm.toHomotopyEquiv
  apply TrivialOnLoops.union (open_left f g) (open_right f g) (cover f g)
  · apply TrivialOnLoops.of_equiv (first f g).equiv.symm
    rw [← Functor.assoc, ← FundamentalGroupoid.map_comp]
    change TrivialOnLoops (FundamentalGroupoid.map (continuousMap (embed f g)) ⋙ F)
    apply h M
    intro k hk
    rcases List.mem_cons.mp hk with rfl | hk
    · exact attached _ _ hy F
    rw [← Functor.assoc, ← FundamentalGroupoid.map_comp]
    exact hs _ (List.mem_map.mpr ⟨k, hk, rfl⟩)
  · apply TrivialOnLoops.of_equiv (second f g).equiv.symm
    exact trivialFirstHomology_iff_loops.mp hy M _

assert_standard_axioms Detects.attach
assert_standard_axioms Detects.skip

end TopologyByExample.FinitePoset.DoubleCylinder
