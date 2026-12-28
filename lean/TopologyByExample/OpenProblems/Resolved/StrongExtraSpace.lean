/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.StrongExtraRows
import TopologyByExample.OpenProblems.Resolved.StrongExtraDense

/-!
# A strongly extraresolvable space without maximal resolvability

Suppose that 2^ℵ₁ is the continuum. Choose a maximal matrix whose
finite patterns all have uncountably many realizations. The ambient
cube has at most continuum many coordinates, so a countable subset
supports continuum many almost disjoint dense sets. Add this subset
to the rows. The new space still has dispersion character ℵ₁ and
still fails maximal resolvability, but now it is strongly extraresolvable.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology
open Cardinal hiding univ
open TopologyByExample.OpenProblems.Opit2Ch01To17

namespace TopologyByExample.OpenProblems.Resolved.StrongExtra

variable {A : Set (Set Row)} {N : Set (A → Bool)}

private theorem somewhere_infinite (hc : range col ⊆ A) (ha : Rich A)
    (S : Set (Space A N)) (hs : ¬ IsNowhereDense S) : ℵ₀ ≤ #S := by
  rw [aleph0_le_mk_set]
  intro hf
  have ho : (interior S).Nonempty := by
    apply Set.ne_empty_iff_nonempty.mp
    rwa [IsNowhereDense, hf.isClosed.closure_eq] at hs
  exact (aleph0_lt_aleph_one.trans_le (dispersion hc ha isOpen_interior ho)).not_ge
    ((mk_le_mk_of_subset interior_subset).trans (mk_le_aleph0_iff.mpr hf.countable))

private theorem strong (hc : range col ⊆ A) (ha : Rich A) (hn : N.Countable)
    (hlt : (ℵ₁ : Cardinal.{0}) < 𝔠) (D : (ℕ → Bool) → Set (A → Bool)) (hd : ∀ i, Dense (D i))
    (hs : ∀ i, D i ⊆ N) (hf : ∀ i j, i ≠ j → (D i ∩ D j).Finite) :
    IsStronglyExtraresolvable (Space A N) := by
  refine ⟨ℕ → Bool, fun i => Subtype.val ⁻¹' D i, fun i => dense_iff_inter_open.mpr ?_,
    ?_, univ, isOpen_univ, ⟨rowIn N ∅, mem_univ _⟩, ?_⟩
  · rintro U ho ⟨y, hy⟩
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
    obtain ⟨x, hx, hx'⟩ := dense_iff_inter_open.mp (hd i) V hv ⟨y.val, hy⟩
    exact ⟨⟨x, .inr (hs i hx')⟩, hx, hx'⟩
  · intro i j hij S h
    apply lt_of_lt_of_le _ (somewhere_infinite hc ha S h)
    rw [← preimage_inter, mk_lt_aleph0_iff]
    exact ((hf i j hij).preimage Subtype.val_injective.injOn).to_subtype
  · rw [mk_univ, mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0]
    exact lt_of_le_of_lt ((mk_union_le _ _).trans (add_le_of_le aleph0_lt_aleph_one.le
      (mk_range_le.trans row_size.le) ((mk_le_aleph0_iff.mpr hn).trans
        aleph0_lt_aleph_one.le))) hlt

/-- The positive consistency direction for TBE-OP-3063. -/
public theorem of_flat_power (h : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) :
    ComfortGarciaFerreiraStronglyExtraresolvableNotMaxResolvable := by
  obtain ⟨A, hc, ha⟩ := matrix
  have hsize : #A ≤ 𝔠 := by
    exact (mk_set_le A).trans (by rw [mk_set, row_size, h])
  have hA : Infinite A := by
    rw [← aleph0_le_mk_iff]
    exact index_uncountable.le.trans (mk_le_of_injective
      (show Function.Injective (fun i => (⟨col i, hc (mem_range_self i)⟩ : A)) from
        fun _ _ he => col_injective (congrArg Subtype.val he)))
  obtain ⟨N, D, hn, hd, hs, hf⟩ := samples A hsize
  have hlt : (ℵ₁ : Cardinal.{0}) < 𝔠 := (Cardinal.cantor ℵ₁).trans_eq h
  refine ⟨Space A N, inferInstance, inferInstance, ?_, strong hc ha.1 hn hlt D hd hs hf,
    not_maximal hc ha hn⟩
  intro x hx
  exact (aleph0_lt_aleph_one.trans_le (dispersion hc ha.1 hx (singleton_nonempty x))).not_ge
    mk_le_aleph0

end TopologyByExample.OpenProblems.Resolved.StrongExtra
