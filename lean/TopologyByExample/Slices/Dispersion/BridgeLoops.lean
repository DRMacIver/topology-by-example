/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Factors
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Slices.Dispersion.BridgeHomology

/-!
# Loops when the terminal space has several path components

On the component meeting the bridge, suppose a retraction onto a simply
connected space has a section whose composite with it fixes the component.
Loops there factor through a simply connected bridge. Elsewhere loops remain
in the terminal space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotBridge

open WedgeAt LocalHomotopy

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

private def armMap {y : Y} {z : Z} (f : C(Y, Z)) (he : f y = z) : C(Arm y, Arm z) :=
  ⟨paste (inl ∘ f) inr, continuous_paste (continuous_inl.comp f.continuous)
    continuous_inr (by simp [he])⟩

private theorem armMap_inr {y : Y} {z : Z} (f : C(Y, Z)) (he : f y = z) (t : I) :
    armMap f he (inr t) = inr t :=
  paste_inr (inl ∘ f) inr (by simp [he]) t

private def changeRight (x : X) {y : Y} {z : Z} (f : C(Y, Z)) (he : f y = z) :
    C(Space x y, Space x z) :=
  ⟨paste inl (inr ∘ armMap f he), continuous_paste continuous_inl
    (continuous_inr.comp (armMap f he).continuous)
    (by rw [Function.comp_apply, show armMap f he (tip y) = tip z from armMap_inr f he 1]
        simp)⟩

private theorem changeRight_inr (x : X) {y : Y} {z : Z} (f : C(Y, Z))
    (he : f y = z) (a : Arm y) :
    changeRight x f he (inr a) = inr (armMap f he a) := by
  apply paste_inr inl (inr ∘ armMap f he)
  rw [Function.comp_apply, show armMap f he (tip y) = tip z from armMap_inr f he 1]
  simp

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem wedge_cases {x : X} {y : Y} (v : WedgeAt X Y x y) :
    v ∈ range inl ∪ range inr := by rw [WedgeAt.range_inl_union_range_inr]; trivial

private theorem roundTrip (x : X) {y : Y} {z : Z} (f : C(Y, Z)) (g : C(Z, Y))
    (he : f y = z) (hg : g z = y) (v : Space x y)
    (hv : g (f (projectRight x y v)) = projectRight x y v) :
    changeRight x g hg (changeRight x f he v) = v := by
  rcases wedge_cases v with ⟨u, rfl⟩ | ⟨u, rfl⟩
  · simp [changeRight]
  rw [changeRight_inr, changeRight_inr]
  rcases wedge_cases u with ⟨w, rfl⟩ | ⟨w, rfl⟩
  · simp [projectRight] at hv
    simp [armMap, hv]
  rw [armMap_inr, armMap_inr]

private theorem away (x : X) (y : Y) (v : Space x y) (h : projectRight x y v ≠ y) :
    includeRight x y (projectRight x y v) = v := by
  rcases wedge_cases v with ⟨u, rfl⟩ | ⟨u, rfl⟩
  · apply (h ?_).elim
    change retractLeft (retractRight (inl u : Space x y)) = y
    rw [retractRight_inl, tip, retractLeft_inr]
  rcases wedge_cases u with ⟨w, rfl⟩ | ⟨w, rfl⟩
  · simp [projectRight, includeRight]
  simp [projectRight] at h

/-- Along every path starting at the attachment point the second factor can be
replaced by a simply connected retract. All other loops stay on the right. -/
theorem torsionFree_of_components (x : X) (y : Y) (z : Z) [SimplyConnectedSpace X]
    [SimplyConnectedSpace Z] (f : C(Y, Z)) (g : C(Z, Y)) (he : f y = z) (hg : g z = y)
    (hfix : ∀ u, Joined y u → g (f u) = u)
    (haway : ∀ u, ¬Joined y u → ∀ p : Path u u, p.Homotopic (Path.refl u)) :
    TorsionFreeFundamentalGroupSpace (Space x y) := by
  refine ⟨fun u a _ _ _ ↦ ?_⟩
  suffices h : a.toPath = ⟦Path.refl u⟧ from congrArg FundamentalGroup.fromPath h
  refine Quotient.inductionOn a.toPath fun p ↦ Quotient.sound ?_
  let q := p.map (projectRight x y).continuous
  have hj (t : I) : Joined (projectRight x y u) (q t) := by
    simpa using (show Joined (q 0) (q t) from ⟨q.subpath 0 t⟩)
  by_cases h : Joined y (projectRight x y u)
  · have := simplyConnected x z
    let v := changeRight x f he
    let w := changeRight x g hg
    exact loop_map (p.map v.continuous) p w
      (roundTrip x f g he hg u (hfix _ h)).symm (SimplyConnectedSpace.paths_homotopic _ _)
      fun t ↦ (roundTrip x f g he hg (p t) (hfix _ (h.trans (hj t)))).symm
  have hn (t : I) : q t ≠ y := by
    intro ht
    have k := (hj t).symm
    rw [ht] at k
    exact h k
  exact loop_map q p (includeRight x y) (away x y u (fun e ↦ h (by rw [e]))).symm
    (haway _ h q) fun t ↦ (away x y (p t) (hn t)).symm

end TopologyByExample.PilotBridge
