/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer009
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016
import TopologyByExample.Theorems.Consolidated.Dimension
import TopologyByExample.Theorems.Consolidated.GeneralLayer014
import TopologyByExample.Theorems.TailCleanupMainClosures

/-!
# A compact domain of uncountable tightness with a Lindelöf ambient function space

Use the variable-height space of M. Sakai, *A realcompact non-Lindelöf
space X such that Cp(X) is Lindelöf*, Questions Answers Gen. Topology 11
(1993), 123–126, as in TBE-OP-0627. Its ordinal projection covers ω₁.
An additional isolated point maps to the point at infinity. Pulling back
functions gives the required embedding, although the compact target of
the projection fails countable tightness.

A simpler example of the same kind, embedding Cp(ω₁ + 1) in the Lindelöf space
Cp(ω₁), is in V. V. Tkachuk, *A Cp-Theory Problem Book: Topological and Function
Spaces*, Problems S.316 and S.318.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Topology Function OnePoint

namespace TopologyByExample.OpenProblems.Resolved.CpOrdinalPullback

open Solutions

private theorem pullback {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {q : Y → X} (hq : Continuous q) (hs : Surjective q) :
    ∃ e : CpSpace X → CpSpace Y, IsEmbedding e := by
  let T (f : CpSpace X) : CpSpace Y := ⟨f.val ∘ q, f.property.comp hq⟩
  have ht : Continuous T := by
    refine Continuous.subtype_mk (continuous_pi fun y ↦ ?_) _
    exact (continuous_apply (q y)).comp continuous_subtypeVal
  obtain ⟨r, hr⟩ := hs.hasRightInverse
  let S (g : CpSpace Y) (x : X) := g.val (r x)
  have hS : Continuous S :=
    continuous_pi fun x ↦ (continuous_apply (r x)).comp continuous_subtypeVal
  refine ⟨T, IsEmbedding.of_comp ht hS ?_⟩
  have he : S ∘ T = (Subtype.val : CpSpace X → X → ℝ) :=
    funext fun f ↦ funext fun x ↦ congrArg f.val (hr x)
  rw [he]
  exact IsEmbedding.subtypeVal

private theorem extra {Y : Type} [TopologicalSpace Y] [LindelofSpace (CpSpace Y)] :
    LindelofSpace (CpSpace (Y ⊕ Unit)) := by
  have : LindelofSpace (CpSpace Y × ℝ) := Dimension.lindelofSpace_prod_of_sigmaCompactSpace
  let T (p : CpSpace Y × ℝ) : CpSpace (Y ⊕ Unit) :=
    ⟨Sum.elim p.1.val (fun _ ↦ p.2), continuous_sum_dom.mpr ⟨p.1.property, continuous_const⟩⟩
  refine LindelofSpace.of_continuous_surjective (f := T) ?_ ?_
  · refine Continuous.subtype_mk (continuous_pi fun x ↦ ?_) _
    cases x with
    | inl y => exact (continuous_apply y).comp (continuous_subtypeVal.comp continuous_fst)
    | inr _ => exact continuous_snd
  · intro g
    refine ⟨(⟨g.val ∘ Sum.inl, g.property.comp continuous_inl⟩, g.val (.inr ())), ?_⟩
    exact Subtype.ext (funext fun x ↦ by cases x <;> rfl)

/-- TBE-OP-0444. The embedding need not imply countable tightness. -/
public theorem op0444 : ¬ TkachukCpVol4.CompactCpInLindelofCpCountablyTight := by
  intro h
  obtain ⟨φ, hφ⟩ := SakaiOrdinal.exists_height
  have : Nonempty (SakaiOrdinal.X φ) := ⟨⟨(0, φ 0), le_rfl⟩⟩
  have : LindelofSpace (CpSpace (SakaiOrdinal.X φ)) := by
    apply CpReflection.lindelof
    intro F
    obtain ⟨r, hr, -, E, hE⟩ := SakaiOrdinal.exists_reflection φ F
    exact ⟨r, hr, E, hE⟩
  let q : SakaiOrdinal.X φ ⊕ Unit → OnePoint OmegaOne :=
    Sum.elim (fun x ↦ ↑x.val.2) (fun _ ↦ ∞)
  have hq : Continuous q := continuous_sum_dom.mpr
    ⟨OnePoint.continuous_coe.comp (continuous_snd.comp continuous_subtypeVal), continuous_const⟩
  have hs : Surjective q := by
    intro y
    cases y using OnePoint.rec with
    | infty => exact ⟨.inr (), rfl⟩
    | coe i =>
      obtain ⟨a, ha⟩ := hφ i
      exact ⟨.inl ⟨(a, i), ha.ge⟩, rfl⟩
  exact TailCleanupMainClosures.not_countablyTightSpace_onePoint_omegaOne
    (h (OnePoint OmegaOne) (SakaiOrdinal.X φ ⊕ Unit) inferInstance inferInstance inferInstance
      ⟨⟩ extra (pullback hq hs))

end TopologyByExample.OpenProblems.Resolved.CpOrdinalPullback
