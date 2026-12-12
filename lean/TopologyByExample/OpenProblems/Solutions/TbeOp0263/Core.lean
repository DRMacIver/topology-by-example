/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt

/-!
# Stratification and separation for the closed image problem

An increasing stratification supplies an expansion of a subset of an open set whose
closure can overshoot that open set only on the closure of the given subset. We use
this both to separate sets and to expand discrete families.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Op0263

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

/-- It suffices to check the difficult inclusion in the definition of closure preservation. -/
theorem cp_of_subset {B : ι → Set X}
    (h : ∀ J : Set ι, closure (⋃ i ∈ J, B i) ⊆ ⋃ i ∈ J, closure (B i)) :
    IsClosurePreserving B := by
  intro J
  exact Subset.antisymm (h J) (iUnion₂_subset
     fun i hi => closure_mono (fun _ hx => mem_iUnion₂.mpr ⟨i, hi, hx⟩))

/-- The closures in a closure-preserving family have closed subunions. -/
theorem closed_subunion {B : ι → Set X} (h : IsClosurePreserving B) (J : Set ι) :
    IsClosed (⋃ i ∈ J, closure (B i)) := by
  rw [← h J]
  exact isClosed_closure

/-- In a regular space a basic neighborhood can be chosen with closure in the given set. -/
theorem exists_basic [RegularSpace X] {I : ℕ → Type*} {B : ∀ n, I n → Set X}
    (hb : IsTopologicalBasis (⋃ n, range (B n))) {W : Set X} (hW : IsOpen W)
    {x : X} (hx : x ∈ W) : ∃ n i, x ∈ B n i ∧ closure (B n i) ⊆ W := by
  obtain ⟨F, hF, hcF, hFW⟩ := exists_mem_nhds_isClosed_subset (hW.mem_nhds hx)
  obtain ⟨U, hU, hxU, hUF⟩ := hb.mem_nhds_iff.mp hF
  obtain ⟨n, i, rfl⟩ := mem_iUnion.mp hU
  exact ⟨n, i, hxU, (closure_minimal hUF hcF).trans hFW⟩

/-- A stratification, increasing in the natural number as well as in the open set. -/
structure Stratification (X : Type*) [TopologicalSpace X] where
  /-- The open approximants. -/
  s : ℕ → Set X → Set X
  /-- Each approximant is open. -/
  isOpen : ∀ n U, IsOpen (s n U)
  /-- Even its closure lies in the given set. -/
  small : ∀ n U, closure (s n U) ⊆ U
  /-- Open sets are exhausted by their approximants. -/
  cover : ∀ {U}, IsOpen U → ∀ ⦃x⦄, x ∈ U → ∃ n, x ∈ s n U
  /-- Monotonicity in both variables. -/
  mono : ∀ {m n U V}, m ≤ n → U ⊆ V → s m U ⊆ s n V

/-- The finite initial levels of a closure-preserving base give a stratification. -/
theorem stratification_of_m1 (h : IsM1Space X) : Nonempty (Stratification X) := by
  obtain ⟨hreg, _, I, B, hcp, hb⟩ := h
  let L (n : ℕ) (U : Set X) := ⋃ i ∈ {i | closure (B n i) ⊆ U}, B n i
  let s (n : ℕ) (U : Set X) := ⋃ m ∈ Iic n, L m U
  refine ⟨⟨s, ?_, ?_, ?_, ?_⟩⟩
  · intro n U
    exact isOpen_biUnion fun m _ => isOpen_biUnion fun i _ =>
      hb.isOpen (mem_iUnion.mpr ⟨m, i, rfl⟩)
  · intro n U
    have hL : ∀ m, closure (L m U) ⊆ U := by
      intro m
      unfold L
      rw [hcp m]
      exact iUnion₂_subset fun _ hi => hi
    refine (closure_minimal (t := ⋃ m ∈ Iic n, closure (L m U)) ?_ ?_).trans
      (iUnion₂_subset fun m _ => hL m)
    · exact iUnion₂_mono fun _ _ => subset_closure
    · exact (finite_Iic n).isClosed_biUnion fun _ _ => isClosed_closure
  · intro U hU x hx
    obtain ⟨n, i, hxi, hiU⟩ := exists_basic hb hU hx
    exact ⟨n, mem_iUnion₂.mpr ⟨n, mem_Iic.mpr le_rfl, mem_iUnion₂.mpr ⟨i, hiU, hxi⟩⟩⟩
  · intro m n U V hmn hUV
    exact iUnion₂_mono' fun k hk =>
      ⟨k, le_trans hk hmn, iUnion₂_mono' fun i hi => ⟨i, Subset.trans hi hUV, Subset.rfl⟩⟩

/-- An open set disjoint from a set also misses its closure. -/
theorem avoids_closure {U V : Set X} (hu : IsOpen U) (h : U ⊆ Vᶜ) : U ⊆ (closure V)ᶜ :=
  subset_compl_comm.mpr (closure_minimal (subset_compl_comm.mp h) hu.isClosed_compl)

namespace Stratification

variable (S : Stratification X)

/-- The stratification separates a set from the complement of an open superset. -/
def expand (A W : Set X) : Set X :=
  ⋃ n, S.s n W \ closure (S.s n (closure A)ᶜ)

/-- Expansion is open. -/
theorem isOpen_expand (A W : Set X) : IsOpen (S.expand A W) :=
  isOpen_iUnion fun n => (S.isOpen n W).sdiff isClosed_closure

/-- The expansion contains the given set. -/
theorem subset_expand {A W : Set X} (hw : IsOpen W) (h : A ⊆ W) : A ⊆ S.expand A W := by
  intro x hx
  obtain ⟨n, hn⟩ := S.cover hw (h hx)
  exact mem_iUnion.mpr ⟨n, hn, fun ht => S.small n _ ht (subset_closure hx)⟩

/-- The expansion stays in the open set. -/
theorem expand_subset (A W : Set X) : S.expand A W ⊆ W :=
  iUnion_subset fun n => fun _ hx => S.small n W (subset_closure hx.1)

/-- The only possible points of the closure outside the open set are limit points of
the original set. -/
theorem closure_expand_subset (A W : Set X) : closure (S.expand A W) ⊆ W ∪ closure A := by
  intro x hx
  by_contra h
  obtain ⟨n, hn⟩ := S.cover isClosed_closure.isOpen_compl
    (show x ∈ (closure A)ᶜ from fun ha => h (.inr ha))
  obtain ⟨y, ⟨hy, hy'⟩, hyU⟩ := mem_closure_iff.mp hx _
    ((S.isOpen n (closure A)ᶜ).sdiff (isClosed_closure (s := S.s n W)))
    ⟨hn, fun hxw => h (.inl (S.small n W hxw))⟩
  obtain ⟨m, hym, hym'⟩ := mem_iUnion.mp hyU
  rcases le_total m n with hmn | hnm
  · exact hy' (subset_closure (S.mono hmn Subset.rfl hym))
  · exact hym' (subset_closure (S.mono hnm Subset.rfl hy))

/-- Expansions of two closed sets are disjoint if each of the given open sets misses
the opposite closed set. -/
theorem disjoint_expand {A B U V : Set X} (ha : IsClosed A) (hb : IsClosed B)
    (hu : U ⊆ Bᶜ) (hv : V ⊆ Aᶜ) : Disjoint (S.expand A U) (S.expand B V) := by
  unfold expand
  rw [ha.closure_eq, hb.closure_eq]
  refine disjoint_left.mpr ?_
  intro x hx hy
  obtain ⟨m, hm, hm'⟩ := mem_iUnion.mp hx
  obtain ⟨n, hn, hn'⟩ := mem_iUnion.mp hy
  rcases le_total m n with h | h
  · exact hn' (subset_closure (S.mono h hu hm))
  · exact hm' (subset_closure (S.mono h hv hn))

end Stratification

end TopologyByExample.OpenProblems.Op0263
