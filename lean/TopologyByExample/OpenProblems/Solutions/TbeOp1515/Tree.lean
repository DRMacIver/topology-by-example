/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import Mathlib.Topology.MetricSpace.PiNat

/-!
# Branches and two copies of the finite nodes

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1515

open Set Filter Topology TopologicalSpace Function

noncomputable section

/-- Branches of the tree of finite sequences of natural numbers. -/
abbrev Branch := ℕ → ℕ

/-- The two copies of the finite nodes have a common set of infinite branches. -/
inductive Place
  /-- An isolated node specified by its side and finite address. -/
  | node (side : Bool) (s : List ℕ)
  /-- A branch joining the two copies of a ray. -/
  | endPt (r : Branch)

/-- The finite address through level n. -/
@[expose] def initialSegment (r : Branch) (n : ℕ) : List ℕ := List.ofFn (fun i : Fin n ↦ r i)

/-- Distinct branches eventually have different initial segments of every length. -/
theorem eventually_initialSegment_ne {r s : Branch} (h : r ≠ s) :
    ∀ᶠ n in atTop, initialSegment r n ≠ initialSegment s n := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  filter_upwards [eventually_gt_atTop i] with n hn
  intro he
  have hget := congrArg (fun l : List ℕ ↦ l[i]?) he
  exact hi (by simpa [initialSegment, List.getElem?_ofFn, hn] using hget)

/-- The first sequence stores the address. The second adds a single marker at the length of
a finite node, recording both its side and its address. -/
@[expose] def baseCode : Place → Branch × Branch
  | .endPt r => (r, fun _ ↦ 0)
  | .node side s => (fun k ↦ s[k]?.getD 0, fun k ↦
      if k = s.length then Encodable.encode (side, s) + 1 else 0)

/-- The two sequences separate base points. -/
theorem baseCode_injective : Injective baseCode := by
  rintro (⟨side, s⟩ | r) (⟨side', s'⟩ | r') h
  · have he := congrArg (fun p : Branch × Branch ↦ p.2 s.length) h
    by_cases hn : s.length = s'.length
    · have hpair : (side, s) = (side', s') :=
        Encodable.encode_injective (by simpa [baseCode, hn] using he)
      cases hpair
      rfl
    · simp [baseCode, hn] at he
  · have he := congrArg (fun p : Branch × Branch ↦ p.2 s.length) h
    simp [baseCode] at he
  · have he := congrArg (fun p : Branch × Branch ↦ p.2 s'.length) h
    simp [baseCode] at he
  · exact congrArg Place.endPt (congrArg Prod.fst h)

/-- Both rays above one branch converge to its code in the ordinary metrizable product. -/
theorem baseCode_converges (r : Branch) (side : Bool) :
    Tendsto (fun n ↦ baseCode (.node side (initialSegment r n))) atTop
      (𝓝 (baseCode (.endPt r))) := by
  apply Filter.Tendsto.prodMk_nhds <;> apply tendsto_pi_nhds.mpr <;> intro k
  · apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [initialSegment, hn]
  · apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [initialSegment, hn.ne]

end

end TopologyByExample.OpenProblems.Solutions.TbeOp1515

