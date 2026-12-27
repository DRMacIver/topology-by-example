/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.TaggedRowsEncoding
public import TopologyByExample.Spaces.TaggedRowsPair

/-!
# Preventing injections into smaller ordinals

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.TaggedRows

open _root_.TopologyByExample.Forcing.ThinBranch

open Cardinal CohenSymmetry RankedP TopologyByExample.TaggedRows.Matrix

variable {T : Template} {P : ZFSet.{0}} (v : Coding (Condition T) P)

variable {A J : Type} {D I : ZFSet.{0}} (d : Coding A D) (e : Coding J I)

theorem repeated {g : A → J} (hl : max 𝔠 (#J) < #A) : ∃ j, 𝔠 < #{a | g a = j} := by
  by_contra! hn
  let F (j : J) := {a | g a = j}
  have hu : Set.univ ⊆ ⋃ j, F j := fun a _ ↦ Set.mem_iUnion.mpr ⟨g a, rfl⟩
  apply hl.not_ge
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hu).trans ((mk_iUnion_le F).trans
    ((mul_le_mul' (le_max_right _ _) ((ciSup_le' hn).trans (le_max_left _ _))).trans_eq
      (mul_eq_self (aleph0_le_continuum.trans (le_max_left _ _)))))

include d e in
theorem blocks (hl : max 𝔠 (#J) < #A) : Blocks Set.univ I D P (order v) := by
  let H := ZFSet.prod P D
  refine ⟨H, Set.mem_univ _, fun _ hp _ hd ↦ ZFSet.pair_mem_prod.mpr ⟨hp, hd⟩,
    fun Z _ ↦ dense_in v _ fun p ↦ ?_⟩
  let hit (a : A) (q : Condition T) (j : J) := Assign Z (v.enc q) (d.enc a) (e.enc j)
  by_cases h : ∀ a, ∃ q ≤ p, ∃ j, hit a q j
  · choose f hf g hg using h
    obtain ⟨j, hj⟩ := repeated (g := g) hl
    let X := {a | g a = j}
    obtain ⟨a, b, hn, r, hra, hrb⟩ := Condition.pair (fun x : X ↦ f x.val) hj
    refine ⟨r, hra.trans (hf a.val), Or.inr ⟨_, d.mem a.val, _, d.mem b.val,
      d.inj.ne (fun he ↦ hn (Subtype.ext he)), _, e.mem j, _, v.mem (f a.val), _, v.mem (f b.val),
      (mem_order v _ _).mpr hra, (mem_order v _ _).mpr hrb, ?_, ?_⟩⟩
    · exact a.property ▸ hg a.val
    exact b.property ▸ hg b.val
  push Not at h
  obtain ⟨a, h⟩ := h
  refine ⟨p, le_rfl, Or.inl ⟨_, d.mem a, ZFSet.pair_mem_prod.mpr ⟨v.mem _, d.mem _⟩,
    fun q hq hr i hi ↦ ?_⟩⟩
  obtain ⟨q, rfl⟩ := v.onto _ hq
  obtain ⟨j, rfl⟩ := e.onto _ hi
  exact h q ((mem_order v _ _).mp hr) j

end TopologyByExample.Forcing.TaggedRows
