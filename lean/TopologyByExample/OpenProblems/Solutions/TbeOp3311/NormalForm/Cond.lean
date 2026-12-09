/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3311.NormalForm.Defs
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Data.Fin.Tuple.Basic
public import Mathlib.Data.Finset.Max

/-!
# Basic facts about conditions and good sets

For a nonprincipal ultrafilter `u` on `ℕ` and a condition `C`:

* subsets of good sets are good (`Cond.Good.mono`);
* a good set can be extended by any large enough element of the finitely many sets `C ρ`,
  `ρ ⊆ τ` (`Cond.Good.insert_of_lt`, `Cond.exists_next`);
* there is a strictly increasing sequence all of whose finite sets of values are good
  (`Cond.exists_strictMono_good`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter

namespace TopologyByExample.Bohr.NormalForm

namespace Cond

variable {u : Ultrafilter ℕ} (C : Cond u)

/-- The empty set is good. -/
theorem good_empty : C.Good ∅ := by
  intro β hβ; simp at hβ

variable {C}

/-- Subsets of good sets are good. -/
theorem Good.mono {σ σ' : Finset ℕ} (h : C.Good σ) (hs : σ' ⊆ σ) : C.Good σ' :=
  fun β hβ τ hτ hlt => h β (hs hβ) τ (hτ.trans hs) hlt

/-- Goodness passes to a pointwise larger condition. -/
theorem Good.of_le {D : Cond u} {σ : Finset ℕ} (h : C.Good σ) (hCD : ∀ τ, C τ ⊆ D τ) :
    D.Good σ :=
  fun β hβ τ hτ hlt => hCD τ (h β hβ τ hτ hlt)

/-- A set good for `C ⊓ D` is good for `C`. -/
theorem Good.of_inf_left {D : Cond u} {σ : Finset ℕ} (h : (C ⊓ D).Good σ) : C.Good σ :=
  h.of_le fun _ => Set.inter_subset_left

/-- A set good for `C ⊓ D` is good for `D`. -/
theorem Good.of_inf_right {D : Cond u} {σ : Finset ℕ} (h : (C ⊓ D).Good σ) : D.Good σ :=
  h.of_le fun _ => Set.inter_subset_right

/-- A good set stays good when a larger element of all the sets `C ρ`, `ρ ⊆ τ`, is added. -/
theorem Good.insert_of_lt {τ : Finset ℕ} {β : ℕ} (h : C.Good τ) (hlt : ∀ x ∈ τ, x < β)
    (hβ : ∀ ρ ⊆ τ, β ∈ C ρ) : C.Good (insert β τ) := by
  have key : ∀ γ, γ ≤ β → ∀ ρ ⊆ insert β τ, (∀ x ∈ ρ, x < γ) → ρ ⊆ τ := by
    intro γ hγ ρ hρ hργ x hx
    rcases Finset.mem_insert.1 (hρ hx) with rfl | hx'
    · exact absurd (hργ x hx) (not_lt.2 hγ)
    · exact hx'
  intro γ hγ ρ hρ hργ
  rcases Finset.mem_insert.1 hγ with rfl | hγ'
  · exact hβ ρ (key γ le_rfl ρ hρ hργ)
  · exact h γ hγ' ρ (key γ (hlt γ hγ').le ρ hρ hργ) hργ

/-- The elements of `C τ` larger than `N` form a set in `u`, if `u` is nonprincipal. -/
theorem eventually_next (hu : (u : Filter ℕ) ≤ cofinite) (τ : Finset ℕ) (N : ℕ) :
    ∀ᶠ β in (u : Filter ℕ), N < β ∧ ∀ ρ ⊆ τ, β ∈ C ρ := by
  refine Filter.Eventually.and ?_ ?_
  · exact hu (Nat.cofinite_eq_atTop ▸ eventually_gt_atTop N)
  · have : ∀ ρ ∈ τ.powerset, ∀ᶠ β in (u : Filter ℕ), β ∈ C ρ := fun ρ _ => C.mem ρ
    filter_upwards [(Finset.eventually_all τ.powerset).2 this] with β hβ ρ hρ
    exact hβ ρ (Finset.mem_powerset.2 hρ)

/-- A large element of a given set in the ultrafilter extends a finite set. -/
theorem exists_next (hu : (u : Filter ℕ) ≤ cofinite) (τ : Finset ℕ) (N : ℕ) {U : Set ℕ}
    (hU : U ∈ u) : ∃ β ∈ U, N < β ∧ ∀ ρ ⊆ τ, β ∈ C ρ :=
  let ⟨β, hβ⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU (C.eventually_next hu τ N))
  ⟨β, hβ.1, hβ.2⟩

/-- There is a strictly increasing sequence all of whose finite sets of values are good. -/
theorem exists_strictMono_good (hu : (u : Filter ℕ) ≤ cofinite) :
    ∃ a : ℕ → ℕ, StrictMono a ∧ ∀ σ : Finset ℕ, (σ : Set ℕ) ⊆ Set.range a → C.Good σ := by
  classical
  have hnext : ∀ τ : Finset ℕ, ∃ β, (∀ x ∈ τ, x < β) ∧ ∀ ρ ⊆ τ, β ∈ C ρ := fun τ => by
    obtain ⟨β, -, hβN, hβ⟩ := C.exists_next hu τ (τ.sup id) Filter.univ_mem
    exact ⟨β, fun x hx => (Finset.le_sup (f := id) hx).trans_lt hβN, hβ⟩
  choose f hf using hnext
  let S : ℕ → Finset ℕ := fun n => Nat.rec ∅ (fun _ T => insert (f T) T) n
  have hS : ∀ n, S (n + 1) = insert (f (S n)) (S n) := fun _ => rfl
  let a : ℕ → ℕ := fun n => f (S n)
  have hmem : ∀ m n, m < n → a m ∈ S n := by
    intro m n hmn
    induction n with
    | zero => exact absurd hmn (Nat.not_lt_zero _)
    | succ n ih =>
      rw [hS]
      rcases Nat.lt_succ_iff_lt_or_eq.1 hmn with h | rfl
      · exact Finset.mem_insert_of_mem (ih h)
      · exact Finset.mem_insert_self _ _
  have hmono : StrictMono a := strictMono_nat_of_lt_succ fun n =>
    (hf (S (n + 1))).1 _ (by rw [hS]; exact Finset.mem_insert_self _ _)
  have hgood : ∀ n, C.Good (S n) := by
    intro n
    induction n with
    | zero => exact C.good_empty
    | succ n ih => rw [hS]; exact ih.insert_of_lt (hf (S n)).1 (hf (S n)).2
  refine ⟨a, hmono, fun σ hσ => ?_⟩
  obtain ⟨N, hN⟩ : ∃ N, ∀ x ∈ σ, ∃ m < N, a m = x := by
    refine ⟨σ.sup id + 1, fun x hx => ?_⟩
    obtain ⟨m, rfl⟩ := hσ (Finset.mem_coe.2 hx)
    exact ⟨m, Nat.lt_succ_of_le ((hmono.id_le m).trans (Finset.le_sup (f := id) hx)), rfl⟩
  refine (hgood N).mono fun x hx => ?_
  obtain ⟨m, hm, rfl⟩ := hN x hx
  exact hmem m N hm

/-- Subtuples of good tuples are good. -/
theorem GoodTup.comp {m n : ℕ} {α : Fin n → ℕ} (h : C.GoodTup α) {ι : Fin m → Fin n}
    (hι : StrictMono ι) : C.GoodTup (α ∘ ι) :=
  ⟨h.1.comp hι, h.2.mono fun x hx => by
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hx
    exact Finset.mem_image_of_mem _ (Finset.mem_univ _)⟩

/-- The range of an extended tuple. -/
theorem image_snoc {m : ℕ} (t : Fin m → ℕ) (β : ℕ) :
    Finset.univ.image (Fin.snoc t β : Fin (m + 1) → ℕ) = insert β (Finset.univ.image t) := by
  ext x
  simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_insert]
  constructor
  · rintro ⟨j, rfl⟩
    refine Fin.lastCases ?_ (fun i => ?_) j
    · simp
    · simp
  · rintro (rfl | ⟨j, rfl⟩)
    · exact ⟨Fin.last m, by simp⟩
    · exact ⟨j.castSucc, by simp⟩

/-- Dropping the last entry of a good tuple gives a good tuple. -/
theorem GoodTup.init {m : ℕ} {α : Fin (m + 1) → ℕ} (h : C.GoodTup α) :
    C.GoodTup (Fin.init α) :=
  h.comp (ι := Fin.castSucc) Fin.strictMono_castSucc

/-- The last entry of a good tuple lies in the condition of the others. -/
theorem GoodTup.last_mem {m : ℕ} {α : Fin (m + 1) → ℕ} (h : C.GoodTup α) :
    α (Fin.last m) ∈ C (Finset.univ.image (Fin.init α)) := by
  refine h.2 _ (Finset.mem_image_of_mem _ (Finset.mem_univ _)) _ ?_ ?_
  · intro x hx
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hx
    exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
  · intro x hx
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hx
    exact h.1 (Fin.castSucc_lt_last j)

/-- Extending a good tuple by a suitable larger element gives a good tuple. -/
theorem GoodTup.snoc {m : ℕ} {t : Fin m → ℕ} {β : ℕ} (h : C.GoodTup t) (hlt : ∀ j, t j < β)
    (hβ : ∀ ρ ⊆ Finset.univ.image t, β ∈ C ρ) : C.GoodTup (Fin.snoc t β : Fin (m + 1) → ℕ) := by
  refine ⟨?_, ?_⟩
  · intro i j hij
    refine Fin.lastCases (fun hij => ?_) (fun j hij => ?_) j hij
    · refine Fin.lastCases (fun hij => absurd hij (lt_irrefl _)) (fun i _ => ?_) i hij
      simpa using hlt i
    · refine Fin.lastCases (fun hij => ?_) (fun i hij => ?_) i hij
      · exact absurd hij (not_lt.2 (Fin.le_last _))
      · simpa using h.1 (Fin.castSucc_lt_castSucc_iff.1 hij)
  · rw [image_snoc]
    refine h.2.insert_of_lt (fun x hx => ?_) hβ
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hx
    exact hlt j

/-- Good tuples of every length exist. -/
theorem exists_goodTup (hu : (u : Filter ℕ) ≤ cofinite) (m : ℕ) :
    ∃ α : Fin m → ℕ, C.GoodTup α := by
  obtain ⟨a, ha, hg⟩ := C.exists_strictMono_good hu
  refine ⟨fun j => a j, ha.comp Fin.val_strictMono, hg _ fun x hx => ?_⟩
  obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hx)
  exact ⟨j, rfl⟩

end Cond

end TopologyByExample.Bohr.NormalForm
