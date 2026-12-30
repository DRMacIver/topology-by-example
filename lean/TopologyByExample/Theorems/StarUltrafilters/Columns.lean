/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Bounds

/-!
# Writing small patterns while retaining membership tests

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints

variable {t : Scale}

variable {K : Type}

/-- A simultaneous assignment of a first coordinate and Boolean columns.
A small list of columns can receive arbitrary values. Conversely the bits
on a small family of atoms can be prescribed using just one column. -/
structure Matrix (t : Scale) (K : Type) where
  /-- The first coordinate of each atom. -/
  first : t.Atom → K
  /-- The bit of each atom in each column. -/
  bit : t.Atom → t.Column → Bool
  realize : ∀ (k : K) (F : Set t.Column), #F ≤ t.bound → ∀ b : t.Column → Bool,
    ∃ a, first a = k ∧ ∀ j ∈ F, bit a j = b j
  read : ∀ (T B : Set t.Atom), #T ≤ t.κ → #B ≤ t.κ → B.Nonempty →
    ∃ j, ∀ a ∈ T, (bit a j = true ↔ a ∈ B)

theorem matrix (t : Scale) [Nonempty K] (hk : #K ≤ #t.Atom) : Nonempty (Matrix t K) := by
  classical
  have : Nonempty (Index t.bound) := by
    apply mk_ne_zero_iff.mp
    rw [mk_index]
    exact (aleph0_pos.trans_le t.bound_infinite).ne'
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (t.mk_request hk)
  let r := invFun e
  have hr : Surjective r := (leftInverse_invFun e.injective).surjective
  let L (a : t.Atom) := (r a).2.1
  let bit (a : t.Atom) (j : t.Column) :=
    if j ∈ range (L a) then (r a).2.2 (invFun (L a) j) else decide (a ∈ range j.1)
  refine ⟨fun a ↦ (r a).1, bit, ?_, ?_⟩
  · intro k F hf b
    rcases F.eq_empty_or_nonempty with rfl | hn
    · obtain ⟨j⟩ := (inferInstance : Nonempty t.Column)
      obtain ⟨a, ha⟩ := hr (k, fun _ ↦ j, fun _ ↦ false)
      exact ⟨a, congrArg Prod.fst ha, fun _ h ↦ h.elim⟩
    obtain ⟨f, rfl⟩ := list_set (hf.trans_eq (mk_index t.bound).symm) hn
    obtain ⟨a, ha⟩ := hr (k, f, b ∘ f)
    refine ⟨a, congrArg Prod.fst ha, fun j hj ↦ ?_⟩
    simp only [bit, L, ha, ite_eq_left hj, Function.comp_apply, invFun_eq hj]
  · intro T B ht hb hne
    obtain ⟨f, rfl⟩ := list_set (hb.trans_eq t.mk_stage.symm) hne
    let G (a : T) := range (Prod.snd ∘ L a.val)
    have hu : #(⋃ a, G a) ≤ t.bound :=
      small_union t.bound_infinite (ht.trans t.stage_le_bound)
        fun _ ↦ mk_range_le.trans_eq (mk_index t.bound)
    have he : ∃ z, z ∉ ⋃ a, G a := by
      by_contra! h
      exact t.many_atoms.not_ge ((mk_univ (α := t.Atom)).ge.trans
        ((mk_le_mk_of_subset (fun z _ ↦ h z)).trans hu))
    obtain ⟨z, hz⟩ := he
    refine ⟨(f, z), fun a ha ↦ ?_⟩
    have hn : (f, z) ∉ range (L a) := by
      rintro ⟨i, hi⟩
      exact hz (mem_iUnion.mpr ⟨⟨a, ha⟩, i, congrArg Prod.snd hi⟩)
    simp only [bit, ite_eq_right hn, decide_eq_true_eq]

end

end TopologyByExample.StarUltrafilters
