/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinTopology

/-!
# Clopen tails at the anchors

At a fixed label the incident edges form a neighbourhood of their
anchor. Away from it one can exclude all these edges by a cutoff.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Filter Topology PiNat TwinPatches Space

variable (G : Graph)

/-- The anchor and all incident vertices of its label at or above a threshold. -/
def tail (a : G.base.extra) (i : Bool) (n : ℕ) : Set G.Space :=
  {x | match x with
    | old y => y = G.anchor a i
    | node e j => G.Incident e a ∧ n ≤ G.level e ∧ j = i}

theorem old_tail {a : G.base.extra} {i : Bool} {n : ℕ} {x : G.base.Space} :
    old x ∈ G.tail a i n ↔ x = G.anchor a i := Iff.rfl

theorem node_tail {e : G.Edge} {j : Bool} {a : G.base.extra} {i : Bool} {n : ℕ} :
    node e j ∈ G.tail a i n ↔ G.Incident e a ∧ n ≤ G.level e ∧ j = i := Iff.rfl

theorem tail_open (a : G.base.extra) (i : Bool) (n : ℕ) : IsOpen (G.tail a i n) := by
  rw [G.open_iff]
  refine ⟨G.anchor_open _ _, fun b j hb ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := G.anchor_injective (G.old_tail.mp hb)
  exact ⟨n, fun _ he hn ↦ G.node_tail.mpr ⟨he, hn, rfl⟩⟩

theorem exclude {a b : G.base.extra} (h : a ≠ b) :
    ∃ n, ∀ e : G.Edge, G.Incident e b → n ≤ G.level e → ¬G.Incident e a := by
  refine ⟨firstDiff a.val b.val + 1, fun e hb hn ha ↦ ?_⟩
  exact Nat.not_succ_le_self _
    ((mem_cylinder_iff_le_firstDiff (show a.val ≠ b.val from fun he ↦ h (Subtype.ext he)) _).mp
      (G.incident_close e _ hn hb ha))

theorem tail_closed (a : G.base.extra) (i : Bool) (n : ℕ) : IsClosed (G.tail a i n) := by
  apply isOpen_compl_iff.mp
  rw [G.open_iff, preimage_compl]
  refine ⟨(isClosed_singleton (x := G.anchor a i)).isOpen_compl, fun b j hb ↦ ?_⟩
  by_cases hab : a = b
  · subst b
    exact ⟨0, fun e _ _ hh ↦ hb (G.old_tail.mpr (congrArg _ (G.node_tail.mp hh).2.2))⟩
  obtain ⟨m, hm⟩ := G.exclude hab
  exact ⟨m, fun e he hl hh ↦ hm e he hl (G.node_tail.mp hh).1⟩

theorem tail_nhds (a : G.base.extra) (i : Bool) (n : ℕ) :
    G.tail a i n ∈ 𝓝 (old (G.anchor a i)) :=
  (G.tail_open a i n).mem_nhds (G.old_tail.mpr rfl)

end TopologyByExample.IncidentTwins.Graph
