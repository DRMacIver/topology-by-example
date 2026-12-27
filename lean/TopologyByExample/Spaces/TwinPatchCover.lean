/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchLimits

/-!
# Clopen refinements from the code projection

Lift cylinders away from the exceptional codes. Over the remaining
countable family of codes clopen subsets of sheets supply the refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches.System

open Set PiNat Topology

variable {M : System} {F : ℕ → Set M.Space}

/-- A countable clopen refinement of the complements. -/
def Refines (M : System) (F : ℕ → Set M.Space) : Prop :=
    ∃ W : Set (Set M.Space), W.Countable ∧
      (∀ U ∈ W, IsClopen U ∧ ∃ n, Disjoint U (F n)) ∧
      ∀ x, ∃ U ∈ W, x ∈ U

/-- Every countable open cover has a countable clopen refinement. -/
def Refinement (M : System) : Prop :=
  ∀ F : ℕ → Set M.Space, (∀ n, IsClosed (F n)) → ⋂ n, F n = ∅ → M.Refines F

theorem clopen_cover (hf : ∀ n, IsClosed (F n)) (he : ⋂ n, F n = ∅)
    (hc : (⋂ n, closure (M.code '' F n)).Countable) : M.Refines F := by
  let B := ⋂ n, closure (M.code '' F n)
  have hcut (x : Point) : ∃ k, ∃ n, Disjoint (M.cut x k) (F n) := by
    have hx : M.point x ∉ ⋂ n, F n := he.symm ▸ notMem_empty _
    obtain ⟨n, hn⟩ := not_forall.mp (fun e ↦ hx (mem_iInter.mpr e))
    obtain ⟨k, hk⟩ := M.open_iff.mp (hf n).isOpen_compl x hn
    exact ⟨k, n, disjoint_left.mpr fun _ h ↦ hk h⟩
  choose j hj using hcut
  let A := B ×ˢ (univ : Set Bool)
  let D := {U : Set Code | (∃ a : Code, ∃ m, U = cylinder a m) ∧
    ∃ n, Disjoint (M.code ⁻¹' U) (F n)}
  have hc : A.Countable := hc.prod countable_univ
  have hd : D.Countable := cylinders_countable.mono fun _ hU ↦ hU.1
  refine ⟨(fun x ↦ M.cut x (j x)) '' A ∪ (fun U ↦ M.code ⁻¹' U) '' D,
    (hc.image _).union (hd.image _), ?_, ?_⟩
  · rintro _ (⟨x, -, rfl⟩ | ⟨U, ⟨⟨a, m, rfl⟩, hu⟩, rfl⟩)
    · exact ⟨⟨(M.cut_compact _ _).isClosed, M.open_cut _ _⟩, hj x⟩
    · exact ⟨(cyl_clopen a m).preimage M.continuous_code, hu⟩
  intro x
  by_cases hx : M.code x ∈ B
  · exact ⟨_, Or.inl ⟨x.val, ⟨hx, mem_univ _⟩, rfl⟩, M.cut_mem x.val _⟩
  obtain ⟨n, hn⟩ := not_forall.mp (fun e ↦ hx (mem_iInter.mpr e))
  obtain ⟨m, hm⟩ := cyl_mem (isClosed_closure.isOpen_compl.mem_nhds hn)
  refine ⟨_, Or.inr ⟨cylinder (M.code x) m, ⟨⟨_, _, rfl⟩, n, ?_⟩, rfl⟩,
    self_mem_cylinder _ _⟩
  exact disjoint_left.mpr fun y hy hy' ↦ hm hy (subset_closure (mem_image_of_mem _ hy'))

end TopologyByExample.TwinPatches.System
