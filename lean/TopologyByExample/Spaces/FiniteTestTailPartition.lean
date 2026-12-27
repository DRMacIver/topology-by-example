/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestTailClosure
public import TopologyByExample.Spaces.FiniteTestNormal

/-!
# Partitions of an ordinal family of tips

A cut with two cofinal sides cannot be separated. Such cuts occur
even in a countable partition all of whose classes are cofinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Cardinal

variable (D : Data)

open Space

variable {D} {e : OmegaOne ↪ D.Y}

theorem unbounded_colours :
    ∃ f : OmegaOne → ℕ, ∀ n, ¬BddAbove {y | f y = n} := by
  have h : #(OmegaOne × ℕ) ≤ #OmegaOne := by
    rw [mk_prod, lift_id, lift_id, mk_nat]
    have h' : ℵ₀ ≤ #OmegaOne := aleph0_le_mk _
    exact (mul_le_mul' le_rfl h').trans_eq (mul_eq_self h')
  obtain ⟨u⟩ := h
  let f := Prod.snd ∘ Function.invFun u
  refine ⟨f, fun n h ↦ ?_⟩
  obtain ⟨b, hb⟩ := h
  let g (y : OmegaOne) := u (y, n)
  have hs : range g ⊆ Iic b := by
    rintro _ ⟨y, rfl⟩
    exact hb (show f (g y) = n by
      simp only [f, g, Function.comp_apply, Function.leftInverse_invFun u.injective _])
  have hi : Function.Injective g := fun _ _ he ↦ (Prod.mk.inj (u.injective he)).1
  exact not_countable_univ (α := OmegaOne)
    ((((OmegaOne.countable_Iic b).mono hs).preimage hi).mono
      (fun y _ ↦ show y ∈ g ⁻¹' range g from mem_range_self y))

theorem Stabilises.no_cut (hs : D.Stabilises e) {A : Set D.Y}
    (ha : ¬BddAbove (e ⁻¹' A)) (hb : ¬BddAbove (e ⁻¹' Aᶜ)) : ¬ D.LocalCut A := by
  intro h
  obtain ⟨U, V, hu, hv, hU, hV, hd⟩ := D.cut_iff.mp h
  obtain ⟨a, hh⟩ := hs.closure_tail ha hu fun _ hy ↦ hU (mem_image_of_mem _ hy)
  obtain ⟨z, hz, h⟩ := not_bddAbove_iff.mp hb a
  obtain ⟨p, hp, hp'⟩ := mem_closure_iff.mp (hh z h) V hv (hV (mem_image_of_mem _ hz))
  exact disjoint_left.mp hd hp' hp

theorem Stabilises.no_normal (hs : D.Stabilises e) : ¬ NormalSpace D.Space := by
  obtain ⟨f, hf⟩ := unbounded_colours
  let A := e '' {y | f y = 0}
  intro h
  refine hs.no_cut ?_ ?_ (D.normal_iff.mp h A)
  · exact fun he ↦ hf 0 (he.mono (subset_preimage_image _ _))
  intro he
  refine hf 1 (he.mono fun y hy ↦ ?_)
  rintro ⟨z, hz, h⟩
  exact Nat.zero_ne_one ((show f z = 0 from hz).symm.trans
    ((congrArg f (e.injective h)).trans hy))

end TopologyByExample.FiniteTests.Data
