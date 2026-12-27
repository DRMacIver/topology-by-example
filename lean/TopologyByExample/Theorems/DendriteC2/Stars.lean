/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Families
public import TopologyByExample.Theorems.NFoldCells.Cube

/-!
# Independent variation of finitely many arcs

Join initial segments of independent arcs to a fixed core. The lengths of
the initial segments give coordinates on a cube of continua. Restricting
to a smaller parameter cube leaves a nonempty open set unused.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.NFoldCells

namespace TopologyByExample.DendriteC2

variable {X : Type*} [TopologicalSpace X] {V : Set X} {k : ℕ}

/-- A compact connected core with independent outward arcs. -/
structure Star (V : Set X) (k : ℕ) where
  /-- Fixed part of the family. -/
  core : Set X
  /-- Compactness of the core. -/
  compact : IsCompact core
  /-- Connectedness of the core. -/
  connected : IsConnected core
  /-- The core lies in the prescribed set. -/
  subset : core ⊆ V
  /-- The outward arcs. -/
  ray : Fin k → unitInterval → X
  /-- Continuity of the arcs. -/
  continuous : ∀ i, Continuous (ray i)
  /-- Each arc is simple. -/
  injective : ∀ i, Injective (ray i)
  /-- Every arc stays in the prescribed set. -/
  within : ∀ i t, ray i t ∈ V
  /-- The arc meets the core only at its root. -/
  root : ∀ i t, ray i t ∈ core ↔ t = 0
  /-- Different arcs are disjoint. -/
  apart : Pairwise fun i j ↦ Disjoint (range (ray i)) (range (ray j))

namespace Star

variable (s : Star V k)

/-- The part of the i-th arc up to the i-th coordinate. -/
def initial (i : Fin k) (p : Cube k) : Set X :=
  (fun t ↦ s.ray i (min (p i) t)) '' univ

/-- Each initial segment contains its far endpoint. -/
theorem tip (i : Fin k) (p : Cube k) : s.ray i (p i) ∈ s.initial i p :=
  ⟨p i, mem_univ _, by simp⟩

/-- Each initial segment meets the core. -/
theorem meets (i : Fin k) (p : Cube k) : (s.core ∩ s.initial i p).Nonempty :=
  ⟨s.ray i 0, (s.root i 0).mpr rfl, 0, mem_univ _, by
    exact congrArg (s.ray i) (min_eq_right (show (0 : unitInterval) ≤ p i from (p i).property.1))⟩

/-- The moving segments are continuous families of continua. -/
theorem segment (i : Fin k) : Family (s.initial i) := by
  let h (z : Cube k × unitInterval) := s.ray i (min (z.1 i) z.2)
  have hh : Continuous h := (s.continuous i).comp
    (((continuous_apply i).comp continuous_fst).min continuous_snd)
  exact ⟨varies_image isCompact_univ hh,
    fun _ ↦ isCompact_univ.image (hh.comp (continuous_const.prodMk continuous_id)),
    fun _ ↦ isConnected_univ.image _ (hh.comp (continuous_const.prodMk continuous_id)).continuousOn⟩

/-- The continuum specified by a parameter. -/
def set (p : Cube k) := body s.core (fun i ↦ s.initial i p)

/-- The whole family is continuous. -/
theorem family : Family s.set := by
  refine ⟨varies_union (varies_const _) (varies_iUnion fun i ↦ (s.segment i).toVaries),
    fun p ↦ s.compact.union (isCompact_iUnion fun i ↦ (s.segment i).compact p), ?_⟩
  intro p
  obtain ⟨a, ha⟩ := s.connected.nonempty
  refine ⟨⟨a, core_subset ha⟩, isPreconnected_of_forall a ?_⟩
  rintro x (hx | hx)
  · exact ⟨_, core_subset, ha, hx, s.connected.isPreconnected⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  exact ⟨s.core ∪ s.initial i p,
    union_subset core_subset (branch_subset (B := fun j ↦ s.initial j p) i),
    .inl ha, .inr hi, (s.connected.union (s.meets i p) ((s.segment i).connected p)).isPreconnected⟩

/-- The family stays in its bounds. -/
theorem bounded (p) : s.set p ⊆ V := by
  refine union_subset s.subset (iUnion_subset fun i ↦ ?_)
  rintro _ ⟨_, -, rfl⟩
  exact s.within i _

/-- The parameter controls how far the continuum extends down each arc. -/
theorem length_le (p : Cube k) (i : Fin k) {t : unitInterval} (h : s.ray i t ∈ s.set p) :
    t ≤ p i := by
  rcases h with h | h
  · rw [(s.root i t).mp h]
    exact (p i).property.1
  obtain ⟨j, u, -, he⟩ := mem_iUnion.mp h
  have hji : j = i := by
    by_contra hne
    exact disjoint_left.mp (s.apart hne) ⟨_, he⟩ (mem_range_self t)
  subst j
  rw [← s.injective i he]
  exact min_le_left _ _

/-- Different parameters give different continua. -/
theorem distinguishes : Injective s.set := by
  have aux (p q : Cube k) (h : s.set p = s.set q) (i : Fin k) : p i ≤ q i := by
    apply s.length_le
    rw [← h]
    exact branch_subset i (s.tip i p)
  exact fun p q h ↦ funext fun i ↦ le_antisymm (aux p q h i) (aux q p h.symm i)

/-- A reparametrized family avoiding at least one prescribed-region point. -/
theorem shrink [T2Space X] (i : Fin k) :
    ∃ F : Cube k → Set X, Family F ∧ Injective F ∧ (∀ p, s.core ⊆ F p) ∧
      (∀ p, F p ⊆ V) ∧ ∃ x ∈ V, ∀ p, x ∉ F p := by
  let x := s.ray i 1
  let U := {p | s.set p ⊆ {x}ᶜ}
  have hu : IsOpen U := s.family.upper _ isClosed_singleton.isOpen_compl
  have hn : U.Nonempty := by
    refine ⟨fun _ ↦ 0, fun y hy hy' ↦ ?_⟩
    change y = x at hy'
    subst y
    have h : (1 : unitInterval) ≤ 0 := s.length_le (fun _ ↦ 0) i hy
    exact not_le_of_gt (zero_lt_one : (0 : ℝ) < 1) h
  obtain ⟨g, hg, hi, hs⟩ := shrink_cube hu hn
  exact ⟨s.set ∘ g, ⟨s.family.toVaries.comp hg, fun p ↦ s.family.compact _,
    fun p ↦ s.family.connected _⟩, s.distinguishes.comp hi, fun _ ↦ core_subset,
    fun _ ↦ s.bounded _, x, s.within _ _, fun p h ↦ hs p h rfl⟩

end Star

end TopologyByExample.DendriteC2
