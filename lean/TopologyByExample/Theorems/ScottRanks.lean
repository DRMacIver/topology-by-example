/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CountableScottSobriety
import all TopologyByExample.Theorems.CountableScottSobriety

/-!
# Countable ranks for sequences in Scott spaces

Following He and Zhang (arXiv:2610.17759, Lemma 4.1 and Theorem 4.13),
we use compactness to find a common lower bound of arbitrarily late terms
inside an open set. This lets us realise each countable rank in each layer
of a suitable sequence of subsets of a closed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.SecondScott

variable {X : Type*} [TopologicalSpace X] (M : ℕ → Set X)

/-- Use strict ordinal comparison for recursion on the rank. -/
local instance : WellFoundedRelation OmegaOne := ⟨(· < ·), wellFounded_lt⟩

/-- A point survives rank `α` if at each smaller rank it lies below surviving
points of arbitrarily late layers. -/
def survivors (α : OmegaOne) : Set X :=
  {x | ∀ β < α, ∀ n : ℕ, ∃ j ≥ n, ∃ y ∈ M j ∩ survivors β, SpecLE x y}
termination_by α
decreasing_by assumption

/-- Surviving a given rank provides extensions at every smaller rank. -/
theorem extend {α : OmegaOne} {x : X} (hx : x ∈ survivors M α) :
    ∀ β < α, ∀ n : ℕ, ∃ j ≥ n, ∃ y ∈ M j ∩ survivors M β, SpecLE x y := by
  rw [survivors] at hx
  exact hx

/-- The survivors decrease with the rank. -/
theorem survivors_antitone : Antitone (survivors M) := by
  intro α β h x hx
  rw [survivors]
  exact fun γ hγ ↦ extend M hx γ (hγ.trans_le h)

private theorem lower_bound [ScottTopologySpace X] {K U : Set X}
    (hk : IsCompact K) (ho : IsOpen U) (hs : K ⊆ U) (a : ℕ → X) (ha : ∀ n, a n ∈ K) :
    ∃ d ∈ U, ∀ n : ℕ, ∃ j ≥ n, SpecLE d (a j) := by
  by_contra! h
  have hcov : K ⊆ ⋃ k, CountableScott.avoid U a k := by
    intro d hd
    obtain ⟨k, hk⟩ := h d (hs hd)
    exact mem_iUnion.mpr ⟨k, hs hd, hk⟩
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover _ (CountableScott.isOpen_avoid ho a h) hcov
  obtain ⟨n, hn⟩ := s.finite_toSet.bddAbove
  obtain ⟨k, hk, hm⟩ := mem_iUnion₂.mp (hs (ha n))
  exact hm.2 n (hn hk) (specLE_refl _)

/-- Every layer contains survivors of every countable rank if the layers lie
in a closed set and, locally above each layer, the tail is trapped in a
compact set. -/
theorem survivors_nonempty [ScottTopologySpace X] (K : ℕ → Set X)
    (hk : ∀ i, IsCompact (K i)) (hm : ∀ i, (M i).Nonempty)
    (A : Set X) (hA : IsClosed A) (hsub : ∀ i, M i ⊆ A)
    (ht : ∀ i, ∃ U : Set X, IsOpen U ∧ (∀ x ∈ U ∩ A, ∃ y ∈ M i, SpecLE y x) ∧
      ∃ j, K j ⊆ U ∧ ∀ᶠ n in atTop, M n ⊆ K j)
    (α : OmegaOne) : ∀ i, (M i ∩ survivors M α).Nonempty := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro i
    rcases (Iio α).eq_empty_or_nonempty with he | hne
    · obtain ⟨x, hx⟩ := hm i
      refine ⟨x, hx, ?_⟩
      rw [survivors]
      exact fun β hβ ↦ False.elim (he.subset (show β ∈ Iio α from hβ))
    obtain ⟨U, ho, hu, j, hju, ht⟩ := ht i
    obtain ⟨N, hN⟩ := eventually_atTop.1 ht
    let r (n : ℕ) := (Finset.Iic n).sup (OmegaOne.enumIio α)
    have hr (n : ℕ) : r n < α :=
      (Finset.sup_lt_iff (bot_lt_of_lt hne.choose_spec)).mpr fun k _ ↦ OmegaOne.enumIio_lt hne k
    choose a ha using fun n ↦ ih (r n) (hr n) (N + n)
    obtain ⟨d, hd, hda⟩ := lower_bound (hk j) ho hju a
      (fun n ↦ hN (N + n) (Nat.le_add_right _ _) (ha n).1)
    obtain ⟨k, -, hk⟩ := hda 0
    have hdA : d ∈ A := closure_minimal (singleton_subset_iff.mpr (hsub _ (ha k).1)) hA hk
    obtain ⟨x, hx, hxd⟩ := hu d ⟨hd, hdA⟩
    refine ⟨x, hx, ?_⟩
    rw [survivors]
    intro β hβ n
    obtain ⟨l, hl⟩ := OmegaOne.exists_enumIio_eq hβ
    obtain ⟨k, hk, hdk⟩ := hda (max n l)
    have hle : β ≤ r k := hl ▸ Finset.le_sup (f := OmegaOne.enumIio α)
      (Finset.mem_Iic.mpr (le_trans (le_max_right _ _) hk))
    exact ⟨N + k, by omega, a k, ⟨(ha k).1, survivors_antitone M hle (ha k).2⟩, hxd.trans hdk⟩

end TopologyByExample.SecondScott
