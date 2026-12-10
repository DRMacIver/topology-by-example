/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Solutions.TbeOp4648.FiniteProjections
public import TopologyByExample.OpenProblems.Solutions.TbeOp4648.CompleteGauge
import Mathlib.Tactic

/-!
# TBE-OP-4648: a complete uniform space without a complete pseudometric subgage

We prove `disproved : ¬ PearlTopologyProceedings1.PearlU03CompleteUniformHasCompletePseudoSubgage`,
a negative answer to Borges's Problem U3 in Pearl's *Problems from Topology Proceedings* (2003),
read as the catalogue reads it (the printed hypothesis is that `(X, U)` is "topologically
complete"; the witness is a complete uniform space).

Let `S` be a countable dense subset of `ℂ` containing `0` and `1`, and embed `S` in a product of
copies of `ℂ` by `z ↦ (z, (1 / (z - a))_{a ∉ S})`. The image `X`, with the product uniformity, is
closed (it is cut out by the equations `(v₀ - a) vₐ = 1`), hence complete. Any entourage
depends on finitely many coordinates, which extend continuously to the plane minus finitely many
points, a connected space in which `S` is dense; so every partition of `X` into two sets
separated by an entourage is trivial. A complete pseudometric on the countable set `X` has, by
the Baire category theorem, a zero-distance class containing a ball, and this class is separated
from its complement by an entourage of the pseudometric; so every pseudometric of a generating
subgage vanishes identically, which is impossible since `X` is Hausdorff. No published source
recording this answer was found; the argument may well be known or folklore.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.PearlTopologyProceedings1

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4648

/-- Borges's complete uniform space question has a counterexample on a countable Hausdorff
space. -/
theorem disproved : ¬ PearlU03CompleteUniformHasCompletePseudoSubgage := by
  classical
  intro h
  obtain ⟨D, hDcount, hD⟩ := exists_countable_dense ℂ
  let S := insert (0 : ℂ) (insert 1 D)
  have hS : Dense S := hD.mono ((subset_insert 1 D).trans (subset_insert 0 _))
  have : Countable S := ((hDcount.insert 1).insert 0).to_subtype
  have : Countable (PoleSpace S) := (polePoint_surjective S).countable
  let x₀ : PoleSpace S := polePoint ⟨0, mem_insert _ _⟩
  let x₁ : PoleSpace S := polePoint ⟨1, mem_insert_of_mem _ (mem_insert _ _)⟩
  have : Nonempty (PoleSpace S) := ⟨x₀⟩
  obtain ⟨θ, hp, hbase⟩ := h (PoleSpace S) inferInstance
  have hzero (p) (hpθ : p ∈ θ) (x y : PoleSpace S) : p x y = 0 := by
    obtain ⟨hdiag, hp₀, hsym, htri, hcomp⟩ := hp p hpθ
    obtain ⟨a, r, hr, hclass⟩ := exists_isolated_class p hdiag hsym htri hcomp
    let C := {z | p z a = 0}
    have hsmall : {v : PoleSpace S × PoleSpace S | p v.1 v.2 < r} ∈ uniformity (PoleSpace S) :=
      (hbase _).mpr ⟨{p}, r, hr, by simpa using hpθ, fun v hv ↦ hv p (by simp)⟩
    have hsame := pole_uniform_partition hS C
      (mem_of_superset hsmall (fun v hv ↦ hclass v.1 v.2 hv))
    have hxa : p x a = 0 := hsame a x (hdiag a)
    have hya : p y a = 0 := hsame a y (hdiag a)
    apply le_antisymm _ (hp₀ x y)
    simpa [hxa, hsym a y, hya] using htri x a y
  let proj (x : PoleSpace S) := x.val none
  have hproj : UniformContinuous proj :=
    (Pi.uniformContinuous_proj (fun _ : Index S ↦ ℂ) none).comp uniformContinuous_subtypeVal
  let E := {v : PoleSpace S × PoleSpace S | dist (proj v.1) (proj v.2) < 1}
  have hE : E ∈ uniformity (PoleSpace S) := hproj (Metric.dist_mem_uniformity zero_lt_one)
  obtain ⟨F, ε, hε, hF, hFE⟩ := (hbase E).mp hE
  have he : (x₀, x₁) ∈ E := hFE (fun p hpF ↦ (hzero p (hF p hpF) x₀ x₁).trans_lt hε)
  change dist (0 : ℂ) 1 < 1 at he
  simp at he

end TopologyByExample.OpenProblems.Solutions.TbeOp4648
