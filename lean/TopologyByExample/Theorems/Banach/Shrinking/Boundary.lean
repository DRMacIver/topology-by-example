/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.ProjectionFold
public import TopologyByExample.Theorems.Banach.Shrinking.Straightening

/-!
# Covering the boundary by contracted fibres

The ball is homeomorphic to the square by a map taking its boundary
to the first factor. A closed copy of the product can be straightened
onto this factor after collapsing the fibres above that copy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

universe u

variable {X E : Type u} [NormedAddCommGroup X] [NormedAddCommGroup E]

/-- Every boundary point is obtained by contracting a family of nearby fibres. -/
def CoversBoundary (f : FibreMap X (Disk E)) : Prop :=
  ∀ p : X × Disk E, ‖p.2.val‖ = 1 → Contracts f.g (f.ρ p) p

/-- Given a way to straighten a copy of the base times the fibre,
the contracted fibres can be made to cover the whole boundary. -/
theorem coversBoundary_post
    {f : FibreMap X (Disk E)} {k : X × E → X}
    (hf : ∀ w, Contracts f.g (k w) (k w, centre E))
    (b : Disk E ≃ₜ E × E) (hb : ∀ y, (b y).2 = 0 ↔ ‖y.val‖ = 1)
    (e : X × E × E ≃ₜ X × E × E)
    (he : ∀ x y, e (x, y, 0) = (k (x, y), b (centre E))) :
    let a := (Homeomorph.refl X).prodCongr b
    CoversBoundary (f.post ((a.trans e.symm).trans a.symm)) := by
  intro a p hp
  let w := (p.1, (b p.2).1)
  let m := (a.trans e.symm).trans a.symm
  have h₁ : e (a p) = a (k w, centre E) := by
    change e (p.1, b p.2) = (k w, b (centre E))
    rw [← Prod.eta (b p.2), (hb _).mpr hp]
    exact he _ _
  have h₂ : m (k w, centre E) = p :=
    by
      change a.symm (e.symm (a (k w, centre E))) = p
      rw [← h₁, e.symm_apply_apply, a.symm_apply_apply]
  have h₃ : Contracts (f.post m).g (k w) p := by
    intro V hv
    rw [← h₂] at hv
    exact hf w _ (m.continuous.continuousAt.preimage_mem_nhds hv)
  have hr : (f.post m).ρ p = k w := by
    conv_lhs => rw [← h₃.apply (centre E), (f.post m).recover]
  rw [hr]
  exact h₃

variable [NormedSpace ℝ X] [CompleteSpace X] [NormedSpace ℝ E] [CompleteSpace E]

/-- Move the contracted fibres onto the boundary of the ball with
arbitrary control on the horizontal movement. -/
theorem exists_covering_boundary (hi : ¬ FiniteDimensional ℝ X)
    (hw : Cardinals.weight (X × E) ≤ Cardinals.density X)
    {i : X → E} {j : E → X} (hi' : Continuous i) (hj : Continuous j)
    (hij : Function.LeftInverse j i)
    (b : Disk E ≃ₜ E × E) (hb : ∀ y, (b y).2 = 0 ↔ ‖y.val‖ = 1)
    {U : Set (X × X)} (ho : IsOpen U) (hd : ∀ x, (x, x) ∈ U) :
    ∃ f : FibreMap X (Disk E), CoversBoundary f ∧ ∀ p, (p.1, (f.g p).1) ∈ U := by
  obtain ⟨V, hv, he, hm⟩ := refine_two ho hd
  obtain ⟨W, hw', hwd, hs⟩ := exists_straightening hi' hj hij (hv.preimage continuous_swap)
    (fun x ↦ he x)
  obtain ⟨k, hk, hkc, f, hfc, hf⟩ := exists_projection_fold hi hw (hw'.inter hv)
    (fun x ↦ ⟨hwd x, he x⟩)
  obtain ⟨e, hh, hu⟩ := hs k hk (fun p ↦ (hkc p).1) (b (centre E))
  let a := (Homeomorph.refl X).prodCongr b
  refine ⟨f.post ((a.trans e.symm).trans a.symm), coversBoundary_post hf b hb e hh,
    fun p ↦ hm (hfc p).2 ?_⟩
  have h := hu (e.symm (a (f.g p)))
  rw [e.apply_symm_apply] at h
  exact h

end TopologyByExample.Banach.Shrinking
