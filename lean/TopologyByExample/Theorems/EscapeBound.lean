/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapeBasic
import TopologyByExample.Theorems.EscapeExpand
import TopologyByExample.Theorems.EscapeSelection

/-!
# Bounding the number of derivatives by covering dimension

For each step and each basic open set meeting the next derivative, select
a point adherent to the image of the current derivative in that basic set.
Group their closures by step. Every open expansion of the resulting closed
sets must intersect over the image if the last derivative is nonempty.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.Escape

variable {X M : Type*} [TopologicalSpace X] [TopologicalSpace M]

/-- In dimension at most `d` there are at most `d+2` nonempty
terms, counting the source itself. -/
theorem empty_iterate [SecondCountableTopology M] {d : ℕ} (hd : CoveringDimLe X d)
    {f : M → X} (hf : Continuous f) (D : ℕ → Set X) (ha : Antitone D) (hc : ∀ n, IsClosed (D n))
    (he : ∀ x, ∃ n, x ∉ D n) (hp : ∀ x : X, ∃ n, Disjoint (closure {x}) (D n)) :
    (bad f D)^[d + 2] univ = ∅ := by
  let H (k : ℕ) := (bad f D)^[k] univ
  have next (k : ℕ) : H (k + 1) = bad f D (H k) := Function.iterate_succ_apply' _ _ _
  obtain ⟨B, hB, -, hb⟩ := exists_countable_basis M
  let I := {p : Fin (d + 2) × B // (H (p.1.val + 1) ∩ p.2.val).Nonempty}
  have : Countable B := hB.to_subtype
  let A (p : I) := closure (f '' (H p.val.1.val ∩ p.val.2.val))
  have hits (p : I) (n : ℕ) : (A p ∩ D n).Nonempty := by
    obtain ⟨t, ht, htb⟩ := p.property
    rw [next] at ht
    exact ht.2 _ (hb.isOpen p.val.2.property) htb n
  obtain ⟨F, hclosed, hdis, hmeet⟩ := select D ha hc he hp A hits (fun p ↦ p.val.1)
  obtain ⟨U, hu, hsub, hmiss⟩ := expand hd F hclosed hdis
  have step (i : Fin (d + 2)) (V : Set M) (hv : IsOpen V) (h : (H (i.val + 1) ∩ V).Nonempty) :
      (H i.val ∩ (V ∩ f ⁻¹' U i)).Nonempty := by
    obtain ⟨x, hx, hxv⟩ := h
    obtain ⟨b, hbb, hxb, hbv⟩ := hb.exists_subset_of_mem_open hxv hv
    let p : I := ⟨(i, ⟨b, hbb⟩), x, hx, hxb⟩
    obtain ⟨y, hy, hyf⟩ := hmeet p
    obtain ⟨_, hz, t, ht, rfl⟩ := mem_closure_iff.mp hy _ (hu i) (hsub i hyf)
    exact ⟨t, ht.1, hbv ht.2, hz⟩
  have descend (k : ℕ) (hk : k ≤ d + 2) (V : Set M) (hv : IsOpen V)
      (h : (H k ∩ V).Nonempty) : ∃ t ∈ V, ∀ i : Fin (d + 2), i.val < k → f t ∈ U i := by
    induction k generalizing V with
    | zero =>
      obtain ⟨t, _, ht⟩ := h
      exact ⟨t, ht, fun _ hi ↦ (Nat.not_lt_zero _ hi).elim⟩
    | succ k ih =>
      let j : Fin (d + 2) := ⟨k, hk⟩
      obtain ⟨t, ht, ht'⟩ := ih (Nat.le_of_succ_le hk) _
        (hv.inter ((hu j).preimage hf)) (step j V hv h)
      refine ⟨t, ht.1, fun i hi ↦ ?_⟩
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with hl | hl
      · exact ht' i hl
      · rw [show i = j from Fin.ext hl]
        exact ht.2
  refine eq_empty_iff_forall_notMem.mpr fun t ht ↦ ?_
  obtain ⟨s, _, hs⟩ := descend _ le_rfl univ isOpen_univ ⟨t, ht, mem_univ _⟩
  exact hmiss (f s) fun i ↦ hs i i.isLt

end TopologyByExample.Escape
