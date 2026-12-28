/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinBasis
public import TopologyByExample.Spaces.IsolatedTwinExceptions

/-!
# Countable clopen refinements

Cylinders suffice except over the countably many codes common to
all the projected closures. Individual cuts handle the exceptions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins.Data

open Set Topology PiNat TwinPatches

variable (D : Data)

theorem refinement (h : D.Selective) {F : ℕ → Set D.Space}
    (hf : ∀ n, IsClosed (F n)) (he : ⋂ n, F n = ∅) :
    ∃ W : Set (Set D.Space), W.Countable ∧
      (∀ U ∈ W, IsClopen U ∧ ∃ n, Disjoint U (F n)) ∧
      ∀ x, ∃ U ∈ W, x ∈ U := by
  let B := ⋂ n, closure (D.code '' F n)
  have hcut (x : D.Space) : ∃ k, ∃ n, Disjoint (D.cut x k) (F n) := by
    have hx : x ∉ ⋂ n, F n := he.symm ▸ notMem_empty _
    obtain ⟨n, hn⟩ := not_forall.mp (fun e ↦ hx (mem_iInter.mpr e))
    obtain ⟨k, _, hk⟩ := (D.cut_basis x).mem_iff.mp ((hf n).isOpen_compl.mem_nhds hn)
    exact ⟨k, n, disjoint_left.mpr fun _ ha ↦ hk ha⟩
  choose j hj using hcut
  let A := D.code ⁻¹' B
  let E := {U : Set Code | (∃ a : Code, ∃ m, U = cylinder a m) ∧
    ∃ n, Disjoint (D.code ⁻¹' U) (F n)}
  have hc : A.Countable := D.countable_preimage (D.common h hf he)
  have hd : E.Countable := cylinders_countable.mono fun _ hU ↦ hU.1
  refine ⟨(fun x ↦ D.cut x (j x)) '' A ∪ (fun U ↦ D.code ⁻¹' U) '' E,
    (hc.image _).union (hd.image _), ?_, ?_⟩
  · rintro _ (⟨x, -, rfl⟩ | ⟨U, ⟨⟨a, m, rfl⟩, hu⟩, rfl⟩)
    · exact ⟨D.cut_clopen _ _, hj x⟩
    exact ⟨(cyl_clopen a m).preimage D.continuous_code, hu⟩
  intro x
  by_cases hx : D.code x ∈ B
  · exact ⟨_, Or.inl ⟨x, hx, rfl⟩, D.cut_mem x _⟩
  obtain ⟨n, hn⟩ := not_forall.mp (fun e ↦ hx (mem_iInter.mpr e))
  obtain ⟨m, hm⟩ := cyl_mem (isClosed_closure.isOpen_compl.mem_nhds hn)
  refine ⟨_, Or.inr ⟨cylinder (D.code x) m, ⟨⟨_, _, rfl⟩, n, ?_⟩, rfl⟩,
    self_mem_cylinder _ _⟩
  exact disjoint_left.mpr fun y hy hy' ↦ hm hy (subset_closure (mem_image_of_mem _ hy'))

end TopologyByExample.IsolatedTwins.Data
