/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchWindows

/-!
# Closed refinements from the two projections

Use countably many rectangles in the coarser product outside the
exceptional set. At each exceptional point add a single patch cut.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.System

open Set Topology TopologicalSpace PiNat
open TwinPatches (cyl_clopen cyl_mem cylinders_countable)

variable {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y] [Nontrivial Y]
  {M : System Y}
variable [Countable Y] [T2Space Y]

/-- A closed refinement, clopen when the label space is regular. -/
def Refines (M : System Y) (F : ℕ → Set M.Space) : Prop :=
  ∃ W : Set (Set M.Space), W.Countable ∧
    (∀ U ∈ W, IsClosed U ∧ (RegularSpace Y → IsOpen U) ∧ ∃ n, Disjoint U (F n)) ∧
    ∀ x, ∃ U ∈ W, x ∈ U

theorem Rich.refinement (h : M.Rich) {F : ℕ → Set M.Space} (hf : ∀ n, IsClosed (F n))
    (he : ⋂ n, F n = ∅) : M.Refines F := by
  let B := {x : Point Y | x.1 ∈ ⋂ n, M.limits (F n) x.2}
  have hb : B.Countable := h.exception_pairs hf he
  have hcut (x : Point Y) : ∃ k, ∃ n, Disjoint (M.cut x k) (F n) := by
    have hx : M.point x ∉ ⋂ n, F n := he.symm ▸ notMem_empty _
    obtain ⟨n, hn⟩ := not_forall.mp (fun e ↦ hx (mem_iInter.mpr e))
    obtain ⟨k, hk⟩ := M.open_iff.mp (hf n).isOpen_compl x hn
    exact ⟨k, n, disjoint_left.mpr fun _ h ↦ hk h⟩
  choose j hj using hcut
  choose V hv hs hc ho using (closed_label (Y := Y))
  let C := {s : Set Code | ∃ a : Code, ∃ m, s = cylinder a m}
  let R := fun t : Set Code × Y × ℕ ↦ M.code ⁻¹' t.1 ∩ M.label ⁻¹' V t.2.1 t.2.2
  let D := {t : Set Code × Y × ℕ | t.1 ∈ C ∧ ∃ n, Disjoint (R t) (F n)}
  have hd : D.Countable := by
    refine (cylinders_countable.prod (countable_univ (α := Y × ℕ))).mono ?_
    intro t ht
    exact ⟨ht.1, mem_univ _⟩
  refine ⟨(fun x ↦ M.cut x (j x)) '' B ∪ R '' D, (hb.image _).union (hd.image _), ?_, ?_⟩
  · rintro _ (⟨x, -, rfl⟩ | ⟨⟨U, y, m⟩, ⟨⟨a, k, rfl⟩, hu⟩, rfl⟩)
    · exact ⟨(M.cut_compact _ _).isClosed, fun _ ↦ M.open_cut _ _, hj x⟩
    exact ⟨((cyl_clopen a k).1.preimage M.continuous_code).inter
      ((hc y m).preimage M.continuous_label), fun h' ↦
      ((cyl_clopen a k).2.preimage M.continuous_code).inter
        ((ho y m h').preimage M.continuous_label), hu⟩
  intro x
  by_cases hx : x.val ∈ B
  · exact ⟨_, Or.inl ⟨x.val, hx, rfl⟩, M.cut_mem x.val _⟩
  obtain ⟨n, hn⟩ := not_forall.mp (fun e ↦ hx (mem_iInter.mpr e))
  obtain ⟨m, hm⟩ := not_forall.mp (fun e ↦ hn (mem_iInter.mpr e))
  obtain ⟨k, hk⟩ := cyl_mem (isClosed_closure.isOpen_compl.mem_nhds hm)
  refine ⟨_, Or.inr ⟨(cylinder (M.code x) k, M.label x, m),
    ⟨⟨_, _, rfl⟩, n, ?_⟩, rfl⟩, self_mem_cylinder _ _, hv _ _⟩
  exact disjoint_left.mpr fun z hz hn' ↦
    hk hz.1 (subset_closure (mem_image_of_mem M.code ⟨hn', hs _ _ hz.2⟩))

end TopologyByExample.FibrePatches.System
