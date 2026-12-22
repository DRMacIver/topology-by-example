/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactFiniteDichotomy
public import TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Tactic.TypeStar

/-!
# Small cofinal families of compact subsets

Cofinality below the dominating number suffices for finite selections from
countable k-covers. Cofinality below the bounding number, even locally on
countable sets, gives upper bounds modulo finite for compact-finite sets
in compactly coherent Lindelöf spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.CoverGames

open CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X] {ι : Type}

/-- A k-Lindelöf space is k-Menger if it has a cofinal family of compact
sets of cardinality less than the dominating number. -/
theorem kMenger_of_small_cofinality (h : CountableSubcover .compact X)
    (C : ι → Set X) (hc : ∀ i, IsCompact (C i))
    (hco : ∀ K : Set X, IsCompact K → ∃ i, K ⊆ C i) (hι : #ι < dominatingNumber) :
    Wins .compact .fin .sequence X := by
  classical
  have select (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .compact (U n)) :
      ∃ F : ℕ → Set (Set X), (∀ n, F n ⊆ U n ∧ (F n).Finite) ∧ Covers .compact (⋃ n, F n) := by
    have thin (n : ℕ) : ∃ V : ℕ → Set X, range V ⊆ U n ∧ Covers .compact (range V) := by
      obtain ⟨W, hw, hct, hcov⟩ := h.out _ (hu n)
      obtain ⟨v, hv, -⟩ := hcov _ isCompact_empty
      obtain ⟨V, rfl⟩ := hct.exists_eq_range ⟨v, hv⟩
      exact ⟨V, hw, hcov⟩
    choose V hv hcov using thin
    have index (i : ι) (n : ℕ) : ∃ j, C i ⊆ V n j := by
      obtain ⟨_, ⟨j, rfl⟩, hs⟩ := hcov n _ (hc i)
      exact ⟨j, hs⟩
    choose f hf using index
    obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt
      (F := range f) (Cardinal.mk_range_le.trans_lt hι)
    refine ⟨fun n ↦ V n '' Iic (g n),
      fun n ↦ ⟨(image_subset_range _ _).trans (hv n), (finite_Iic _).image _⟩, ?_⟩
    intro K hk
    obtain ⟨i, hi⟩ := hco K hk
    have hex : ∃ n, f i n ≤ g n := by
      by_contra! hh
      exact hg _ (mem_range_self i) (Eventually.of_forall fun n ↦ (hh n).le)
    obtain ⟨n, hn⟩ := hex
    exact ⟨_, mem_iUnion.mpr ⟨n, mem_image_of_mem (V n) (mem_Iic.mpr hn)⟩, hi.trans (hf i n)⟩
  choose! F hf hw using select
  refine ⟨F, ?_, fun U hu ↦ ⟨hf U hu, hw U hu⟩⟩
  intro U V n he
  rw [show U = V from funext fun i ↦ he i trivial]

variable [CompactlyCoherentSpace X] [LindelofSpace X]

/-- It suffices to bound the cofinality of compact traces on each countable
subset by a cardinal strictly below the bounding number. -/
theorem compactFinite.directed_of_small_traces
    (ht : ∀ Y : Set X, Y.Countable → ∃ (ι : Type) (C : ι → Set X),
      #ι < boundingNumber ∧ (∀ i, IsCompact (C i)) ∧
      ∀ K : Set X, IsCompact K → ∃ i, Y ∩ K ⊆ C i) :
    DirectedModFinite (compactFinite X) := by
  classical
  intro D hd
  let Y := ⋃ n, D n
  have hy : Y.Countable := countable_iUnion fun n ↦ compactFinite.countable (hd n)
  let E := hy.finiteExhaustion
  obtain ⟨ι, C, hι, hc, hco⟩ := ht Y hy
  have hdir : Directed (· ⊆ ·) E :=
    fun m n ↦ ⟨max m n, E.mono (le_max_left _ _), E.mono (le_max_right _ _)⟩
  have bound (i : ι) (n : ℕ) : ∃ m, D n ∩ C i ⊆ E m := by
    have hf := hd n _ (hc i)
    have hsub : D n ∩ C i ⊆ ⋃ m, E m :=
      inter_subset_left.trans ((subset_iUnion D n).trans E.iUnion_eq.symm.subset)
    rw [← hf.coe_toFinset] at hsub ⊢
    exact hdir.exists_mem_subset_of_finset_subset_biUnion hsub
  choose f hf using bound
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
    (F := range f) (Cardinal.mk_range_le.trans_lt hι)
  let B := ⋃ n, D n \ E (g n)
  refine ⟨B, ?_, fun n ↦ (E.finite (g n)).subset ?_⟩
  · intro K hk
    obtain ⟨i, hi⟩ := hco K hk
    obtain ⟨m, hm⟩ := eventually_atTop.mp (hg _ (mem_range_self i))
    refine ((finite_Iio m).biUnion (fun n _ ↦ hd n K hk)).subset ?_
    intro x hx
    obtain ⟨n, hn, he⟩ := mem_iUnion.mp hx.1
    have hxi : x ∈ C i := hi ⟨mem_iUnion.mpr ⟨n, hn⟩, hx.2⟩
    have hlt : n < m := lt_of_not_ge fun hmn ↦ he (E.mono (hm n hmn) (hf i n ⟨hn, hxi⟩))
    exact mem_iUnion₂.mpr ⟨n, hlt, hn, hx.2⟩
  intro x hx
  exact by_contra fun he ↦ hx.2 (mem_iUnion.mpr ⟨n, hx.1, he⟩)

/-- If compacta have cofinality below the bounding number, compact-finite
sets form a P-ideal in every compactly coherent Lindelöf space. -/
theorem compactFinite.directed_of_small_cofinality (C : ι → Set X) (hc : ∀ i, IsCompact (C i))
    (hco : ∀ K : Set X, IsCompact K → ∃ i, K ⊆ C i) (hι : #ι < boundingNumber) :
    DirectedModFinite (compactFinite X) := by
  refine directed_of_small_traces fun _ _ ↦ ⟨ι, C, hι, hc, fun K hk ↦ ?_⟩
  obtain ⟨i, hi⟩ := hco K hk
  exact ⟨i, inter_subset_right.trans hi⟩

end TopologyByExample.CoverGames
