/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PropertyDCohenBases
public import Mathlib.Topology.Sequences

/-!
# Separating countable closed sets by testing discrete subsets

Under the countable test principle, property D in a first countable
regular T₁ space suffices for pseudonormality. A failure at the chosen
uniform bound would yield a convergent sequence witnessing the
failure of one of the discrete separations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.PropertyDCohen

open Set Filter Topology TopologicalSpace

variable {X : Type*} [TopologicalSpace X] {q : ℕ → X} {F : Set X}

/-- Property D in its separation formulation. -/
def SeparatesDiscrete (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ D : Set X, IsClosed D → IsDiscrete D → D.Countable →
    ∀ F, IsClosed F → Disjoint D F → SeparatedNhds D F

/-- For each selected family, choose a bound on the basis indices
ensuring that the chosen union misses F even after taking closure. -/
theorem Bases.separate (A : Bases q F) (hd : SeparatesDiscrete X)
    (hq : IsClosed (range q)) (hf : IsClosed F) (hs : Disjoint (range q) F) (a : ℕ → ℕ) :
    ∃ (V : Set X) (t : ℕ → ℕ), Disjoint (closure V) F ∧
      ∀ n ∈ selected A.outside a, A.U n (t n) ⊆ V := by
  obtain ⟨hc, he⟩ := A.discrete hq a
  have hi := image_subset_range q (selected A.outside a)
  obtain ⟨V, W, hv, hw, hv', hw', h⟩ :=
    hd _ hc he ((countable_range _).mono hi) F hf (hs.mono_left hi)
  have ht (n : ℕ) : ∃ k, n ∈ selected A.outside a → A.U n k ⊆ V := by
    by_cases hn : n ∈ selected A.outside a
    · obtain ⟨k, hk⟩ := A.refine n V (hv.mem_nhds (hv' (mem_image_of_mem _ hn)))
      exact ⟨k, fun _ ↦ hk⟩
    exact ⟨0, fun h ↦ (hn h).elim⟩
  choose t ht using ht
  exact ⟨V, t, (h.closure_left hw).mono_right hw', ht⟩

/-- A closed countable set with an enumeration can be separated from F. -/
theorem Bases.separate_range [FirstCountableTopology X] (A : Bases q F)
    (h : Principle) (hd : SeparatesDiscrete X) (hq : IsClosed (range q))
    (hf : IsClosed F) (hs : Disjoint (range q) F) : SeparatedNhds (range q) F := by
  obtain ⟨b, hb⟩ := A.following
  obtain ⟨I, a, ha⟩ := h.selection A.outside b
  choose V t hv ht using fun i ↦ A.separate hd hq hf hs (a i)
  obtain ⟨g, hbg, hg⟩ := ha t
  let W := ⋃ n, A.U n (g n)
  refine ⟨W, (closure W)ᶜ, isOpen_iUnion fun n ↦ A.isOpen n _, isClosed_closure.isOpen_compl,
    ?_, ?_, disjoint_compl_right.mono_left subset_closure⟩
  · rintro _ ⟨n, rfl⟩
    exact mem_iUnion.mpr ⟨n, A.mem n _⟩
  intro x hx hcl
  obtain ⟨w, hw, hlim⟩ := mem_closure_iff_seq_limit.mp hcl
  choose s hs' using fun j ↦ mem_iUnion.mp (hw j)
  have avoid (r : ℕ) : ∀ᶠ j in atTop, w j ∉ A.U r 0 := by
    have hx' := Set.disjoint_right.mp (A.avoid r) hx
    exact (hlim.eventually (isClosed_closure.isOpen_compl.eventually_mem hx')).mono
      fun _ h h' ↦ h (subset_closure h')
  have tend : Tendsto s atTop atTop := by
    refine tendsto_atTop.mpr fun k ↦ ?_
    have aux : ∀ᶠ j in atTop, ∀ r ∈ Iio k, w j ∉ A.U r 0 :=
      (eventually_all_finite (finite_Iio k)).mpr fun r _ ↦ avoid r
    filter_upwards [aux] with j hj
    exact le_of_not_gt fun hlt ↦ hj _ hlt (A.anti _ (Nat.zero_le _) (hs' j))
  have outside (r : ℕ) : ∀ᶠ j in atTop, A.outside r (s j) := by
    filter_upwards [avoid r, tend.eventually_gt_atTop r] with j hj hgt hh
    exact hj (hb _ _ (hbg (s j)) _ hgt hh (hs' j))
  obtain ⟨i, hi⟩ := hg s tend outside
  have hx' := Set.disjoint_right.mp (hv i) hx
  obtain ⟨j, ⟨hj, htg⟩, hj'⟩ := (hi.and_eventually
    (hlim.eventually (isClosed_closure.isOpen_compl.eventually_mem hx'))).exists
  exact hj' (subset_closure (ht i _ hj (A.anti _ htg (hs' j))))

/-- Under the countable test principle, property D and pseudonormality
agree in first countable regular T₁ spaces. -/
theorem Principle.pseudonormal_iff [FirstCountableTopology X] [RegularSpace X] [T1Space X]
    (h : Principle) : PseudonormalSpace X ↔ SeparatesDiscrete X := by
  refine ⟨fun hp _ hc _ hd _ hf hs ↦ hp.out hd hc hf hs, fun hd ↦ ⟨?_⟩⟩
  intro Q F hQ hc hf hs
  rcases Q.eq_empty_or_nonempty with hQ' | hQ'
  · subst Q
    exact ⟨∅, univ, isOpen_empty, isOpen_univ, subset_rfl, subset_univ _, (disjoint_empty _).symm⟩
  obtain ⟨q, rfl⟩ := hQ.exists_eq_range hQ'
  obtain ⟨A⟩ := bases_exist hf hs
  exact A.separate_range h hd hc hf hs

end TopologyByExample.Forcing.PropertyDCohen
