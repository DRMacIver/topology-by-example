/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterWords.GroupWords
public import TopologyByExample.OpenProblems.Resolved.FilterWords.Cofinite
public import TopologyByExample.OpenProblems.Resolved.ShearGroup.Probes

/-!
# A group topology defined by compact word images

After collapsing the unselected terms to infinity, use all word
expressions as compact probes in the abstract free group. The final
topology is Hausdorff by comparison with the free topological group on
the cofinite compactification. It is a group topology by the product
test on compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.FilterWords

open TopologicalSpace

open FreeTopGroup PointFilterSpace ShearGroup

variable {I : Type}

/-- Interleave the variables of two expressions. -/
def mix (p : Vars (C I) × Vars (C I)) : Vars (C I)
  | [] => infty
  | false :: s => p.1 s
  | true :: s => p.2 s

theorem continuous_mix : Continuous (mix (I := I)) := by
  apply continuous_pi
  rintro (_ | ⟨b, s⟩)
  · exact continuous_const
  cases b
  · exact (continuous_apply s).comp continuous_fst
  · exact (continuous_apply s).comp continuous_snd

/-- Compact tests for the topology associated with the selected letters. -/
def test (l : Filter I) (A : Set I) (w : Expression (Pt l)) (p : Vars (C I)) :=
  eval w (collapse l A ∘ p)

/-- The final topology for the compact tests. -/
@[instance_reducible]
def wordTop (l : Filter I) (A : Set I) : TopologicalSpace (FreeTopGroup (Pt l)) :=
  ⨆ w, coinduced (test l A w) inferInstance

variable {l : Filter I} {A : Set I}

theorem probes_test :
    @Probes _ _ _ _ (wordTop l A) (test l A) := by
  let : TopologicalSpace (FreeTopGroup (Pt l)) := wordTop l A
  constructor
  · intro g
    obtain ⟨w,hw⟩ := eval_fixed g
    exact ⟨w, fun _ ↦ infty, hw _⟩
  · intro U
    change IsOpen[⨆ w, coinduced (test l A w) inferInstance] U ↔ _
    simp only [isOpen_iSup_iff, isOpen_coinduced]

theorem word_hausdorff : @T2Space _ (wordTop l A) := by
  let : TopologicalSpace (FreeTopGroup (Pt l)) := wordTop l A
  let : T35Space (C I) := t35Space le_rfl
  let f : FreeTopGroup (Pt l) → FreeTopGroup (C I) := fun x ↦ x
  apply T2Space.of_injective_continuous (f := f) (fun _ _ he ↦ he)
  apply probes_test.test
  intro w
  let v : Expression (C I) := w
  have hh : Continuous (fun p : Vars (C I) ↦ collapse (cofinite : Filter I) A ∘ p) :=
    continuous_pi fun i ↦ (cofinite_collapse A).comp (continuous_apply i)
  exact (continuous_eval v).comp hh

theorem word_group [Countable I] :
    @IsTopologicalGroup _ (wordTop l A) _ := by
  let : TopologicalSpace (FreeTopGroup (Pt l)) := wordTop l A
  have : T2Space (FreeTopGroup (Pt l)) := word_hausdorff
  have : CompactSpace (C I) := compact_C I
  have : Countable (Pt l) := inferInstanceAs (Countable (Option I))
  have h : Probes (test l A) := probes_test
  exact { continuous_inv := h.test fun w ↦ h.continuous (.inv w)
          continuous_mul := h.square fun v w ↦
            (h.continuous (.mul v w)).comp continuous_mix }

theorem word_letters (ha : A ∈ l) (hl : l ≤ cofinite) :
    Continuous[_, wordTop l A] (ι : Pt l → FreeTopGroup (Pt l)) := by
  let : TopologicalSpace (FreeTopGroup (Pt l)) := wordTop l A
  apply continuous_of_collapse ha hl
  have h : Probes (test l A) := probes_test
  exact (h.continuous .variableLeaf).comp (continuous_pi fun _ ↦ continuous_id)

theorem free_le_word [Countable I] (ha : A ∈ l) (hl : l ≤ cofinite) :
    FreeTopGroup.instTopologicalSpace ≤ wordTop l A := by
  let t : GroupTopology (FreeTopGroup (Pt l)) := ⟨wordTop l A, word_group⟩
  rw [FreeTopGroup.instTopologicalSpace_eq]
  exact sInf_le ⟨t, word_letters ha hl, rfl⟩

end TopologyByExample.OpenProblems.Resolved.FilterWords
