/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinObstruction

/-!
# Cutoffs on a complete graph

Two codes with equal threshold and equal prefix through that
threshold would violate the cutoff condition on their common edge.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set TwinPatches PiNat UrysohnSeparators

variable (G : Graph)

/-- Every pair of distinct endpoints yields an edge. -/
def Full : Prop := ∀ a b, a ≠ b → G.adj a b

theorem full_countable (hf : G.Full) (hc : G.Cutoffs) : G.base.extra.Countable := by
  obtain ⟨n, hn⟩ := hc
  let C := {s : Set Code | ∃ x : Code, ∃ k, s = cylinder x k}
  have : Countable C := cylinders_countable.to_subtype
  let f := fun a : G.base.extra ↦
    (n a, (⟨cylinder a.val (n a), a.val, n a, rfl⟩ : C))
  suffices Function.Injective f from countable_coe_iff.mp this.countable
  intro a b h
  by_contra he
  have hk : n a = n b := congrArg Prod.fst h
  have hx : cylinder a.val (n a) = cylinder b.val (n b) :=
    congrArg (fun p : ℕ × C ↦ p.2.val) h
  have hm : a.val ∈ cylinder b.val (n b) := hx ▸ self_mem_cylinder _ _
  have hl := hn ⟨(a, b), he, hf a b he⟩
  change firstDiff a.val b.val < max (n a) (n b) at hl
  rw [hk, max_self] at hl
  exact hl.not_ge ((mem_cylinder_iff_le_firstDiff
    (fun e ↦ he (Subtype.ext e)) (n b)).mp hm)

theorem no_strong (hs : G.base.Selective) (hf : G.Full) (ha : ¬G.base.extra.Countable) :
    ¬Strong G.Space := fun h ↦ ha (G.full_countable hf (G.cutoffs_of_strong hs h))

end TopologyByExample.IncidentTwins.Graph
