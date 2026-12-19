/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpBoolCover
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Countable clopen families on the domain of a sequential Boolean function space

Sequentiality implies the ω-Lindelöf property by countable tightness and
clopen interpolation. If countable intersections of clopens are open, this
already gives the Fréchet–Urysohn property by evaluating on representatives
of a countable partition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

open CoverGames

variable {X : Type*} [TopologicalSpace X] [ZeroDimensionalSpace X]
    [SequentialSpace (PointwiseFunctionSpace X Bool)]

/-- A sequential Boolean function space forces an ω-Lindelöf zero-dimensional domain. -/
theorem omega_of_sequential_bool : CountableSubcover .omega X :=
  (omega_of_zeroDimensional (X := X) (Y := Bool) inferInstance inferInstance
    CompactHausdorff.sequential_countablyTight).resolve_right
      (not_subsingleton_iff_nontrivial.mpr inferInstance)

/-- In particular the domain is Lindelöf. -/
theorem lindelof_of_sequential_bool : LindelofSpace X :=
  (Homeomorph.lindelofSpace_iff (_root_.Homeomorph.funUnique (Fin 1) X)).mp
    (omega_of_sequential_bool.lindelof_pi _)

/-- Thin a family of clopens to countably many that still catch every finite set.
The whole space is allowed as a member. -/
theorem countable_clopen_choices {α : Type*} (V : α → Set X) (hv : ∀ i, IsClopen (V i))
    (hc : ∀ F : Finset X, ∃ i, (F : Set X) ⊆ V i) :
    ∃ a : ℕ → α, ∀ F : Finset X, ∃ m, (F : Set X) ⊆ V (a m) := by
  obtain ⟨I, hi, hcov⟩ := omega_of_sequential_bool.thin_omega V
    (fun i ↦ (hv i).isOpen) (fun s hs ↦ by simpa only [hs.coe_toFinset] using hc hs.toFinset)
  obtain ⟨i, him, -⟩ := hcov ∅ finite_empty
  have : Nonempty I := ⟨i, him⟩
  have : Countable I := hi.to_subtype
  obtain ⟨a, ha⟩ := exists_surjective_nat I
  refine ⟨fun n ↦ (a n).val, fun F ↦ ?_⟩
  obtain ⟨j, hj, h⟩ := hcov F F.finite_toSet
  obtain ⟨m, hm⟩ := ha ⟨j, hj⟩
  exact ⟨m, by change (F : Set X) ⊆ V (a m).val; rw [hm]; exact h⟩

/-- Either the Boolean function space is already Fréchet–Urysohn, or there
is a decreasing sequence of clopens with nonopen intersection. -/
theorem frechet_or_exists_clopen :
    FrechetUrysohnSpace (PointwiseFunctionSpace X Bool) ∨
      ∃ U : ℕ → Set X, (∀ n, IsClopen (U n)) ∧ Antitone U ∧ ¬ IsOpen (⋂ n, U n) := by
  classical
  refine or_iff_not_imp_right.mpr fun hn ↦ ?_
  have hl : LindelofSpace X := lindelof_of_sequential_bool
  have ht : CountablyTightSpace (PointwiseFunctionSpace X Bool) :=
    CompactHausdorff.sequential_countablyTight
  constructor
  intro A f hf
  obtain ⟨B, hb, hc, h⟩ := ht.out A f hf
  let C := insert f B
  have : Countable C := (hc.insert f).to_subtype
  have : Nonempty C := ⟨f, mem_insert _ _⟩
  obtain ⟨b, hsur⟩ := exists_surjective_nat C
  let W (x : X) (i : ℕ) := (b i).val.toFun ⁻¹' {(b i).val.toFun x}
  let U (x : X) (n : ℕ) := ⋂ i ∈ Finset.range n, W x i
  let D (x : X) := ⋂ n, U x n
  have ho (x : X) : IsOpen (D x) := by
    have hu (n : ℕ) : IsClopen (U x n) := isClopen_biInter_finset fun i _ ↦
      (isClopen_discrete _).preimage (b i).val.toContinuousMap.continuous
    have hm : Antitone (U x) := fun _ _ h _ hy ↦ mem_iInter₂.mpr fun i hi ↦
      mem_iInter₂.mp hy i (Finset.range_mono h hi)
    exact by_contra fun he ↦ hn ⟨U x, hu, hm, he⟩
  obtain ⟨S, hs, hS⟩ := isLindelof_univ.elim_countable_subcover D ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_iInter.mpr fun _ ↦ mem_iInter₂.mpr fun _ _ ↦ rfl⟩)
  have : Countable S := hs.to_subtype
  let j (g : PointwiseFunctionSpace X Bool) (x : S) := g.toFun x.val
  have hj : Continuous j := continuous_pi fun x ↦ continuous_eval x.val
  have hjf := image_closure_subset_closure_image hj (mem_image_of_mem j h)
  obtain ⟨u, hu, ht'⟩ := mem_closure_iff_seq_limit.mp hjf
  choose v hv he using hu
  refine ⟨v, fun n ↦ hb (hv n), isEmbedding_toFun.tendsto_nhds_iff.mpr
    (tendsto_pi_nhds.mpr fun x ↦ ?_)⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hS (mem_univ x))
  have eq (g : PointwiseFunctionSpace X Bool) (hg : g ∈ C) : g.toFun x = j g ⟨y, hy⟩ := by
    obtain ⟨i, hi⟩ := hsur ⟨g, hg⟩
    have hm : x ∈ W y i :=
      mem_iInter₂.mp (mem_iInter.mp hxy (i + 1)) i (Finset.mem_range.mpr (Nat.lt_succ_self i))
    unfold W at hm
    rw [hi] at hm
    exact hm
  change Tendsto (fun n ↦ (v n).toFun x) atTop (𝓝 (f.toFun x))
  rw [eq f (mem_insert _ _)]
  exact (tendsto_pi_nhds.mp ht' ⟨y, hy⟩).congr fun n ↦
    (congrFun (he n).symm _).trans (eq _ (mem_insert_of_mem _ (hv n))).symm

end TopologyByExample.PointwiseFunctionSpace
