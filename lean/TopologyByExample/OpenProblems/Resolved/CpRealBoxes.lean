/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.CpRealApprox
import TopologyByExample.OpenProblems.Resolved.CpRealSupport
import TopologyByExample.Theorems.SparseTwin085

/-!
# A realcompact piece inside a uniform ball with prescribed coordinates

Fix the values of a continuous function g on E and a uniform bound r on
the distance from g. These constraints define a closed slice of any
realcompact piece A. If that slice realizes every countable restriction
of every continuous function strictly inside the ball with the prescribed
values, it is dense in the corresponding product of intervals. The
coordinates in the closure of E have singleton intervals. We can now
use countable interpolation in a dense realcompact subspace.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpReal

variable {X : Type} [TopologicalSpace X] [T35Space X]

/-- In a slice meeting all the indicated countable constraints, even a function
which is only locally interpolable on countable sets has to be continuous. -/
public theorem recover (A : Set (CpSpace X)) (hA : RealcompactSpace A)
    (g : CpSpace X) (r : ℝ) (hr : 0 < r) (E : Set X)
    (rich : ∀ (f : CpSpace X) (s : ℝ) (D : Set X), s < r →
      (∀ x, |f.val x - g.val x| ≤ s) → (∀ x ∈ E, f.val x = g.val x) → D.Countable →
      ∃ u ∈ A, (∀ x, |u.val x - g.val x| ≤ r) ∧ (∀ x ∈ E, u.val x = g.val x) ∧
        ∀ x ∈ D, u.val x = f.val x)
    (z : X → ℝ) (hz : ∀ D : Set X, D.Countable → ∃ (f : CpSpace X) (s : ℝ), s < r ∧
      (∀ x, |f.val x - g.val x| ≤ s) ∧ (∀ x ∈ E, f.val x = g.val x) ∧
      ∀ x ∈ D, f.val x = z x) : Continuous z := by
  let B : Set A := {u | (∀ x, |u.val.val x - g.val x| ≤ r) ∧
    ∀ x ∈ E, u.val.val x = g.val x}
  have hi : IsInducing (Subtype.val : CpSpace X → X → ℝ) := ⟨rfl⟩
  have hev (x : X) : Continuous (fun u : A ↦ u.val.val x) :=
    (continuous_apply x).comp (hi.continuous.comp continuous_subtypeVal)
  have hc : IsClosed B := by
    simp only [B, ofPred_and, ofPred_forall]
    exact (isClosed_iInter fun x ↦
      isClosed_le ((hev x).sub continuous_const).abs continuous_const).inter
      (isClosed_iInter fun x ↦ isClosed_iInter fun _ ↦ isClosed_eq (hev x) continuous_const)
  have : RealcompactSpace B := RealcompactSpace.of_closedEmbedding hc.isClosedEmbedding_subtypeVal
  let J (x : X) : Set ℝ := {t | |t - g.val x| ≤ r ∧ (x ∈ closure E → t = g.val x)}
  let p (v : ∀ x, J x) (x : X) := (v x).val
  have hp : IsEmbedding p := IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal
  have box (u : B) (x : X) : u.val.val.val x ∈ J x := by
    refine ⟨u.property.1 x, fun hx ↦ ?_⟩
    exact closure_minimal
      (show E ⊆ {y | u.val.val.val y = g.val y} from fun y hy ↦ u.property.2 y hy)
      (isClosed_eq u.val.val.property g.property) hx
  let i (u : B) (x : X) : J x := ⟨u.val.val.val x, box u x⟩
  have he : IsInducing i := hp.isInducing.of_comp_iff.mp
    ((hi.comp IsInducing.subtypeVal).comp IsInducing.subtypeVal)
  have hd : DenseRange i := by
    intro v
    rw [hp.isInducing.closure_eq_preimage_closure_image]
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨f, s, hs, hf, hg, hU⟩ := approx g r hr E (p v)
      (fun x ↦ (v x).property.1) (fun x ↦ (v x).property.2) U ho hu
    obtain ⟨F, T, ht, hF⟩ := isOpen_pi_iff.mp ho f.val hU
    obtain ⟨u, ha, hb, hu, hw⟩ := rich f s F hs hf hg F.countable_toSet
    let w : B := ⟨⟨u, ha⟩, hb, hu⟩
    refine ⟨p (i w), hF fun x hx ↦ ?_, i w, mem_range_self w, rfl⟩
    change u.val x ∈ T x
    rw [hw x hx]
    exact (ht x hx).2
  have matchZ (D : Set X) (hc : D.Countable) : ∃ w : B, ∀ x ∈ D, w.val.val.val x = z x := by
    obtain ⟨f, s, hs, hf, hg, hD⟩ := hz D hc
    obtain ⟨u, ha, hb, hu, hw⟩ := rich f s D hs hf hg hc
    exact ⟨⟨⟨u, ha⟩, hb, hu⟩, fun x hx ↦ (hw x hx).trans (hD x hx)⟩
  have hJ (x : X) : z x ∈ J x := by
    obtain ⟨w, hw⟩ := matchZ _ (countable_singleton x)
    rw [← hw x (mem_singleton x)]
    exact box w x
  obtain ⟨w, hw⟩ := interpolate (i := i) ⟨he, hd⟩ (fun x ↦ ⟨z x, hJ x⟩) fun D hc ↦ by
    obtain ⟨w, hw⟩ := matchZ D hc
    exact ⟨w, fun x hx ↦ Subtype.ext (hw x hx)⟩
  have heq : w.val.val.val = z := congrArg p hw
  exact heq ▸ w.val.val.property

end TopologyByExample.OpenProblems.Resolved.CpReal
