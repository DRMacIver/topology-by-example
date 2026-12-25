/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Order.Directed

/-!
# Sets closed under a finitary operation with countable values

For an operation which assigns a countable set to each finite set, directed unions of closed sets
are closed, and every set `S` is contained in a closed set of size at most `max #S ℵ₀`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ClosingOff

variable {H : Type} (op : Finset H → Set H)

/-- The sets closed under `op`. -/
def Closed (A : Set H) : Prop := ∀ P : Finset H, (P : Set H) ⊆ A → op P ⊆ A

/-- The least closed set containing `S`. -/
def hull (S : Set H) : Set H := ⋂₀ {A | Closed op A ∧ S ⊆ A}

variable {op}

/-- A directed union of closed sets is closed. -/
theorem closed_iUnion {ι : Type*} [Nonempty ι] {A : ι → Set H} (hA : ∀ i, Closed op (A i))
    (hd : Directed (· ⊆ ·) A) : Closed op (⋃ i, A i) := by
  intro P hP
  obtain ⟨i, hi⟩ := hd.exists_mem_subset_of_finset_subset_biUnion hP
  exact (hA i P hi).trans (subset_iUnion A i)

theorem subset_hull (S : Set H) : S ⊆ hull op S := subset_sInter fun _ h ↦ h.2

theorem closed_hull (S : Set H) : Closed op (hull op S) := fun P hP ↦
  subset_sInter fun _ hA ↦ hA.1 P (hP.trans (sInter_subset_of_mem hA))

theorem hull_subset {S A : Set H} (hA : Closed op A) (h : S ⊆ A) : hull op S ⊆ A :=
  sInter_subset_of_mem ⟨hA, h⟩

theorem hull_mono {S S' : Set H} (h : S ⊆ S') : hull op S ⊆ hull op S' :=
  hull_subset (closed_hull S') (h.trans (subset_hull S'))

/-- The hull of `S` has size at most `max #S ℵ₀`. -/
theorem mk_hull_le (hop : ∀ P, (op P).Countable) (S : Set H) : #(hull op S) ≤ max #S ℵ₀ := by
  let κ := max #S ℵ₀
  have hκ : ℵ₀ ≤ κ := le_max_right _ _
  let step (A : Set H) : Set H := A ∪ ⋃ P : Finset A, op (P.map (Function.Embedding.subtype _))
  have hstep (A : Set H) (hA : #A ≤ κ) : #(step A) ≤ κ := by
    refine (mk_union_le _ _).trans (add_le_of_le hκ hA ?_)
    refine (mk_iUnion_le _).trans (mul_le_of_le hκ ?_ ?_)
    · rcases finite_or_infinite A with h | h
      · have : Finite (Finset A) :=
          Finite.of_injective (fun s : Finset A ↦ (s : Set A)) Finset.coe_injective
        exact (lt_aleph0_iff_finite.2 inferInstance).le.trans hκ
      · rw [mk_finset_of_infinite]
        exact hA
    · exact ciSup_le' fun P ↦ (le_aleph0_iff_set_countable.2 (hop _)).trans hκ
  let A : ℕ → Set H := fun n ↦ step^[n] S
  have hAs (n : ℕ) : A (n + 1) = step (A n) := Function.iterate_succ_apply' step n S
  have hmono : Monotone A := monotone_nat_of_le_succ fun n ↦ by
    rw [hAs]
    exact subset_union_left
  have hA (n : ℕ) : #(A n) ≤ κ := by
    induction n with
    | zero => exact le_max_left _ _
    | succ n ih =>
      rw [hAs]
      exact hstep _ ih
  have hcl : Closed op (⋃ n, A n) := by
    intro P hP
    obtain ⟨n, hn⟩ := hmono.directed_le.exists_mem_subset_of_finset_subset_biUnion hP
    refine Subset.trans ?_ (subset_iUnion A (n + 1))
    rw [hAs]
    refine Subset.trans ?_ subset_union_right
    classical
    refine Subset.trans ?_ (subset_iUnion _ (P.subtype (· ∈ A n)))
    rw [Finset.subtype_map_of_mem fun x hx ↦ hn hx]
  refine (mk_le_mk_of_subset (hull_subset hcl (subset_iUnion A 0))).trans ?_
  refine (mk_iUnion_le _).trans (mul_le_of_le hκ ?_ (ciSup_le' hA))
  rw [mk_nat]
  exact hκ

end TopologyByExample.OpenProblems.Resolved.ClosingOff

end
