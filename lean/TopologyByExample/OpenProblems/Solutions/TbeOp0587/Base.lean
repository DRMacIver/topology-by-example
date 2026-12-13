/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import Mathlib.Topology.Sets.VietorisTopology

/-!
# Compact sets with a shared sequence of marked points

For a label set D each object consists of one nonempty compact set per label and a sequence
of points belonging to all the sets. The incidence condition cuts out a closed subspace
when the underlying space is Hausdorff. Continuous maps act by direct image and by
composition on the marks.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0587

open TopologicalSpace Topology Set Function

/-- Nonempty compact sets with a common sequence of marked points. -/
abbrev Obj (D X : Type) [TopologicalSpace X] :=
  {z : (D → NonemptyCompacts X) × (ℕ → X) // ∀ (i : D) (n : ℕ), z.2 n ∈ z.1 i}

/-- Direct image on compact sets and pointwise image on marks. The catalogue asks for
a total operation even on discontinuous functions, where we use the first mark. -/
noncomputable def act (D : Type) {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (z : Obj D X) : Obj D Y := by
  classical
  exact if hf : Continuous f then
    ⟨(fun i ↦ NonemptyCompacts.map f hf (z.val.1 i), f ∘ z.val.2),
      fun i n ↦ ⟨z.val.2 n, z.property i n, rfl⟩⟩
  else
    ⟨(fun _ ↦ {f (z.val.2 0)}, fun _ ↦ f (z.val.2 0)), fun _ _ ↦ by simp⟩

variable {D X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- The compact coordinate of a direct image. -/
theorem act_sets (hf : Continuous f) (z : Obj D X) (i : D) :
    (act D f z).val.1 i = NonemptyCompacts.map f hf (z.val.1 i) := by
  simp [act, hf]

/-- The marked points of a direct image. -/
theorem act_marks (hf : Continuous f) (z : Obj D X) (n : ℕ) :
    (act D f z).val.2 n = f (z.val.2 n) := by
  simp [act, hf]

/-- Direct image is continuous in the Vietoris and product topologies. -/
theorem continuous_act (D : Type) (hf : Continuous f) : Continuous (act D f) := by
  apply IsEmbedding.subtypeVal.continuous_iff.mpr
  apply Continuous.prodMk
  · refine continuous_pi fun i ↦ ?_
    simp only [act_sets hf]
    exact hf.nonemptyCompacts_map.comp ((continuous_apply i).comp continuous_subtypeVal.fst)
  · refine continuous_pi fun n ↦ ?_
    simp only [act_marks hf]
    exact hf.comp ((continuous_apply n).comp continuous_subtypeVal.snd)

/-- In a compact Hausdorff space, all the incidence constraints are closed. -/
theorem compactSpace_obj (D X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    CompactSpace (Obj D X) := by
  suffices hc : IsClosed {z : (D → NonemptyCompacts X) × (ℕ → X) |
      ∀ (i : D) (n : ℕ), z.2 n ∈ z.1 i} from hc.isClosedEmbedding_subtypeVal.compactSpace
  simp only [Set.ofPred_forall]
  refine isClosed_iInter fun i ↦ isClosed_iInter fun n ↦ ?_
  let g : (D → NonemptyCompacts X) × (ℕ → X) → X × NonemptyCompacts X :=
    fun z ↦ (z.2 n, z.1 i)
  have hg : Continuous g := by unfold g; fun_prop
  exact NonemptyCompacts.isClosed_setOfPred_mem.preimage hg

end TopologyByExample.OpenProblems.Solutions.TbeOp0587
