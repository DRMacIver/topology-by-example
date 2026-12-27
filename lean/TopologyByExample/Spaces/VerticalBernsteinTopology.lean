/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinMotion
public import Mathlib.Topology.UniformSpace.CompactConvergence
public import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# Topology on the motions

Use the compact-open topology for map and inverse simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

namespace Motion

/-- The pair of continuous maps used to control both directions. -/
noncomputable def pair (f : Motion) : C(V, V) × C(V, V) :=
  (⟨f, f.continuous⟩, ⟨⇑(f⁻¹), f⁻¹.continuous⟩)

noncomputable instance : TopologicalSpace Motion := induced pair inferInstance

theorem embed_pair : IsEmbedding pair :=
  ⟨⟨rfl⟩, fun _ _ h ↦ ext fun x ↦ congrArg (fun p : C(V, V) × C(V, V) ↦ p.1 x) h⟩

theorem continuous_pair : Continuous pair := embed_pair.continuous

instance : IsTopologicalGroup Motion where
  continuous_inv := embed_pair.continuous_iff.mpr
    ((continuous_pair.snd.prodMk continuous_pair.fst).congr fun f ↦ by
      change _ = pair f⁻¹
      simp only [pair, inv_inv])
  continuous_mul := by
    have hf := continuous_pair.comp (continuous_fst (X := Motion) (Y := Motion))
    have hg := continuous_pair.comp (continuous_snd (X := Motion) (Y := Motion))
    exact embed_pair.continuous_iff.mpr
      ((hf.fst.compCM hg.fst).prodMk (hg.snd.compCM hf.snd))

theorem continuous_apply {I : Type*} [TopologicalSpace I] {f : I → Motion} {x : I → V}
    (hf : Continuous f) (hx : Continuous x) : Continuous (fun i ↦ f i (x i)) :=
  (continuous_pair.comp hf).fst.eval hx

theorem continuous_iff {I : Type*} [TopologicalSpace I] {f : I → Motion} :
    Continuous f ↔
      Continuous (fun p : I × V ↦ f p.1 p.2) ∧
      Continuous (fun p : I × V ↦ (f p.1)⁻¹ p.2) := by
  constructor
  · intro h
    exact ⟨continuous_apply (h.comp continuous_fst) continuous_snd,
      continuous_apply (h.comp continuous_fst).inv continuous_snd⟩
  · rintro ⟨h, k⟩
    exact embed_pair.continuous_iff.mpr ((ContinuousMap.continuous_of_continuous_uncurry
      (fun i ↦ (pair (f i)).1) h).prodMk
        (ContinuousMap.continuous_of_continuous_uncurry (fun i ↦ (pair (f i)).2) k))

end Motion

end TopologyByExample.VerticalBernstein
