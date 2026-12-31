/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PiBases

/-!
# Colouring a set meeting every open closure infinitely often

Give a fresh point to each request from a countable π-base and
a countable list of colours. Every colour then meets the closure
of every nonempty open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace ClosureTests

/-- Choose one different point from each of countably many infinite sets. -/
private theorem representatives {I X : Type*} [Countable I] [Nonempty I] (A : I → Set X)
    (hi : ∀ i, (A i).Infinite) : ∃ f : I ↪ X, ∀ i, f i ∈ A i := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat I
  let B (n : ℕ) := A (invFun e n)
  let earlier (n : ℕ) (g : ∀ j, j < n → X) := range fun i : Fin n ↦ g i i.isLt
  have step (n : ℕ) (g : ∀ j, j < n → X) : ∃ x ∈ B n, x ∉ earlier n g :=
    (hi _).exists_notMem_finite (finite_range _)
  let pick (n : ℕ) (g : ∀ j, j < n → X) := (step n g).choose
  let f (n : ℕ) := Nat.strongRecOn (motive := fun _ ↦ X) n pick
  have spec (n : ℕ) : f n ∈ B n ∧ f n ∉ earlier n (fun j _ ↦ f j) := by
    rw [show f n = pick n (fun j _ ↦ f j) from Nat.strongRecOn_eq pick n]
    exact (step n (fun j _ ↦ f j)).choose_spec
  have apart {j n : ℕ} (h : j < n) : f j ≠ f n :=
    fun h' ↦ (spec n).2 ⟨⟨j, h⟩, h'⟩
  have hf : Injective f := fun i j h ↦ le_antisymm
    (le_of_not_gt fun h' ↦ apart h' h.symm) (le_of_not_gt fun h' ↦ apart h' h)
  refine ⟨⟨f ∘ e, hf.comp he⟩, fun i ↦ ?_⟩
  change f (e i) ∈ A i
  simpa only [B, leftInverse_invFun he i] using (spec (e i)).1

variable {X : Type*} [TopologicalSpace X] {F : Set X}

/-- Closures of nonempty open sets all meet F infinitely often. -/
def Hits (F : Set X) : Prop := ∀ U : Set X, IsOpen U → U.Nonempty → (F ∩ closure U).Infinite

theorem colours [Nonempty X] [hw : CountablePiWeight X] (h : Hits F) :
    ∃ A : ℕ → Set X, (∀ i, A i ⊆ F) ∧ Pairwise (fun i j ↦ Disjoint (A i) (A j)) ∧
      ∀ i U, IsOpen U → U.Nonempty → (A i ∩ closure U).Nonempty := by
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := hw.out
  obtain ⟨V, hv, -⟩ := hr _ isOpen_univ univ_nonempty
  have : Nonempty B := ⟨⟨V, hv⟩⟩
  have : Countable B := hc
  let T (p : ℕ × B) := F ∩ closure (p.2 : Set X)
  obtain ⟨f, hf⟩ := representatives T (fun p ↦ h _ (ho _ p.2.property).1 (ho _ p.2.property).2)
  let A (i : ℕ) := range fun U : B ↦ f (i, U)
  refine ⟨A, ?_, ?_, ?_⟩
  · rintro i _ ⟨U, rfl⟩
    exact (hf (i, U)).1
  · intro i j hij
    apply disjoint_left.mpr
    rintro _ ⟨U, rfl⟩ ⟨W, e⟩
    exact hij (congrArg Prod.fst (f.injective e.symm))
  intro i U hu hn
  obtain ⟨W, hw, hs⟩ := hr _ hu hn
  let w : B := ⟨W, hw⟩
  exact ⟨_, mem_range_self w, closure_mono hs (hf (i, w)).2⟩

theorem dense {A V : Set X}
    (ha : ∀ U, IsOpen U → U.Nonempty → (A ∩ closure U).Nonempty)
    (ho : IsOpen V) (hv : A ⊆ V) : Dense V := by
  apply dense_iff_inter_open.mpr
  intro U hu hn
  obtain ⟨x, hx, hh⟩ := ha U hu hn
  rw [inter_comm]
  exact mem_closure_iff.mp hh V ho (hv hx)

end ClosureTests

end TopologyByExample.LineBridges
