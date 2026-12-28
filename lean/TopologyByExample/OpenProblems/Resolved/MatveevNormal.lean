/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MatveevCompress
import Mathlib.Tactic.Choose

/-!
# Normality of the space with a discrete boundary

For each of two disjoint closed sets, compress the patches in the
complement of the other set. Cut the two sequences down to opposite
sides of one clopen cylinder, using a coordinate which distinguishes
their boundary parts. We can now enlarge each closed set in each
layer by the corresponding clopen patch without losing disjointness.
Separate these enlarged closed sets in the compact Hausdorff cube.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.Matveev

private def glue (F : Set X) (U : ℕ → Set K) : Set X :=
  {x | Sum.elim (fun d ↦ top d ∈ F) (fun p : ℕ × K ↦ p.2 ∈ U p.1) x}

private theorem glue_open {F : Set X} {U : ℕ → Set K} (ho : ∀ n, IsOpen (U n))
    (P : Patch) (hp : ∀ d, top d ∈ F → pt d ∈ interior (closure (⋃ n, P.B n)))
    {C : Set K} (hc : IsClopen C) (hc' : ∀ d, top d ∈ F → pt d ∈ C)
    (hu : ∀ n, P.B n ∩ C ⊆ U n) :
    IsOpen (glue F U) := by
  let Q : Patch := ⟨fun _ ↦ C, fun _ ↦ hc, monotone_const⟩
  refine (open_iff _).mpr ⟨ho, fun d hd ↦ ?_⟩
  exact ⟨P.meet Q, hu, P.meet_dense Q (hp d hd) (Q.inside (n := 0) (hc' d hd))⟩

private theorem subset_glue {F : Set X} {U : ℕ → Set K} (hu : ∀ n, trace F n ⊆ U n) :
    F ⊆ glue F U := by
  intro x hx
  rcases cases x with ⟨d, rfl⟩ | ⟨n, k, rfl⟩
  · exact hx
  exact hu n hx

public instance : NormalSpace X where
  normal F G hf hg hd := by
    obtain ⟨P, hp, hp'⟩ := compress Gᶜ hg.isOpen_compl
    obtain ⟨Q, hq, hq'⟩ := compress Fᶜ hf.isOpen_compl
    let A := top ⁻¹' F
    let C := marker A ∅
    have hc : IsClopen C := clopen_marker _ _
    have hfg := Set.disjoint_left.mp hd
    have hgf := Set.disjoint_left.mp hd.symm
    let S (n) := trace F n ∪ (P.B n ∩ C)
    let T (n) := trace G n ∪ (Q.B n ∩ Cᶜ)
    have hs (n) : IsClosed (S n) :=
      (hf.preimage (continuous_layer n)).union ((P.clopen n).isClosed.inter hc.isClosed)
    have ht (n) : IsClosed (T n) :=
      (hg.preimage (continuous_layer n)).union ((Q.clopen n).isClosed.inter hc.compl.isClosed)
    have hst (n) : Disjoint (S n) (T n) := by
      refine Set.disjoint_left.mpr ?_
      rintro k (hk | hk) (hl | hl)
      · exact hfg hk hl
      · exact hq n hl.1 hk
      · exact hp n hk.1 hl
      exact hl.2 hk.2
    choose U V hu hv hsu htv hd' using fun n ↦ normal_separation (hs n) (ht n) (hst n)
    refine ⟨glue F U, glue G V, ?_, ?_, ?_, ?_, ?_⟩
    · exact glue_open hu P (fun d h ↦ hp' d (hfg h)) hc
        (fun d h ↦ (pt_marker A ∅ d).mpr h) (fun n ↦ subset_union_right.trans (hsu n))
    · exact glue_open hv Q (fun d h ↦ hq' d (hgf h)) hc.compl
        (fun d h he ↦ hgf h ((pt_marker A ∅ d).mp he))
        (fun n ↦ subset_union_right.trans (htv n))
    · exact subset_glue fun n ↦ subset_union_left.trans (hsu n)
    · exact subset_glue fun n ↦ subset_union_left.trans (htv n)
    · refine Set.disjoint_left.mpr fun x hx hy ↦ ?_
      rcases cases x with ⟨d, rfl⟩ | ⟨n, k, rfl⟩
      · exact hfg hx hy
      exact Set.disjoint_left.mp (hd' n) hx hy

end TopologyByExample.OpenProblems.Resolved.Matveev
