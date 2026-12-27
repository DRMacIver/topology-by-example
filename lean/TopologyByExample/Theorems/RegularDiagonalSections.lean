/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle010
public import Mathlib.Topology.Constructions.SumProd

/-!
# Shrinking sections of a regular Gδ diagonal

A cluster point of a sequence of open sets is forced by the diagonal
whenever one coordinate converges. The consequence for constant first
coordinates gives local bases in regular feebly compact spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RegularDiagonals

open Set Topology Filter

/-- Open neighbourhoods of the diagonal whose closures intersect in the diagonal. -/
structure Tests (X : Type*) [TopologicalSpace X] where
  /-- The sequence of open sets. -/
  test : ℕ → Set (X × X)
  /-- The tests are open. -/
  isOpen : ∀ n, IsOpen (test n)
  /-- Every pair of equal points passes. -/
  contains : ∀ n, diagonal X ⊆ test n
  /-- Passing the closed tests forces equality. -/
  exact : (⋂ n, closure (test n)) = diagonal X

/-- The cluster-point formulation of feeble compactness. -/
abbrev Feeble (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (∀ n, (U n).Nonempty) →
    ∃ x, ∀ V ∈ 𝓝 x, ∃ᶠ n in atTop, (V ∩ U n).Nonempty

variable {X : Type*} [TopologicalSpace X]

theorem feeble_of_pseudocompact [CompletelyRegularSpace X] [PseudocompactSpace X] :
    Feeble X := by
  intro U ho hne
  by_contra h
  have hf : LocallyFinite U := by
    intro x
    obtain ⟨V, hv, hn⟩ := not_forall₂.mp (not_exists.mp h x)
    obtain ⟨k, hk⟩ := eventually_atTop.mp (not_frequently.mp hn)
    refine ⟨V, hv, (finite_Iio k).subset ?_⟩
    rintro n ⟨y, hy, hy'⟩
    exact lt_of_not_ge fun hn ↦ hk n hn ⟨y, hy', hy⟩
  exact infinite_univ ((finite_nonempty_locallyFinite_open hf ho).subset fun n _ ↦ hne n)

namespace Tests

variable (D : Tests X)

/-- Intersection of the first n+1 tests. -/
def initial (n : ℕ) : Set (X × X) := ⋂ j ∈ Iic n, D.test j

theorem open_initial (n : ℕ) : IsOpen (D.initial n) :=
  (finite_Iic n).isOpen_biInter fun i _ ↦ D.isOpen i

theorem contains_initial (n : ℕ) : diagonal X ⊆ D.initial n :=
  fun _ h ↦ mem_iInter₂.mpr fun j _ ↦ D.contains j h

theorem initial_anti : Antitone D.initial := fun _ _ h _ hp ↦
  mem_iInter₂.mpr fun j hj ↦ mem_iInter₂.mp hp j (le_trans hj h)

theorem cluster (hf : Feeble X) {y : ℕ → X} {x : X} (hy : Tendsto y atTop (𝓝 x))
    (V : ℕ → Set X) (ho : ∀ n, IsOpen (V n)) (hne : ∀ n, (V n).Nonempty)
    (ht : ∀ n, ∀ z ∈ V n, (y n, z) ∈ D.initial n) :
    ∀ W ∈ 𝓝 x, ∃ᶠ n in atTop, (W ∩ V n).Nonempty := by
  obtain ⟨z, hz⟩ := hf V ho hne
  have he : (x,z) ∈ diagonal X := by
    rw [← D.exact, mem_iInter]
    intro j
    refine mem_closure_iff.mpr fun U hu hp ↦ ?_
    obtain ⟨A, B, ha, hb, hx, hz', hs⟩ := isOpen_prod_iff.mp hu x z hp
    obtain ⟨k, hk⟩ := eventually_atTop.mp (hy.eventually (ha.mem_nhds hx))
    obtain ⟨n, hn, p, hp, hv⟩ := frequently_atTop.mp (hz B (hb.mem_nhds hz')) (max j k)
    exact ⟨(y n,p), hs ⟨hk n (le_trans (le_max_right _ _) hn), hp⟩,
      mem_iInter₂.mp (ht n p hv) j (le_trans (le_max_left _ _) hn)⟩
  exact (show z = x from (mem_diagonal_iff.mp he).symm) ▸ hz

/-- Vertical section after finitely many tests. -/
def vertical (n : ℕ) (x : X) : Set X := {y | (x,y) ∈ D.initial n}

theorem open_vertical (n : ℕ) (x : X) : IsOpen (D.vertical n x) :=
  (D.open_initial n).preimage (continuous_const.prodMk continuous_id)

theorem mem_vertical (n : ℕ) (x : X) : D.vertical n x ∈ 𝓝 x :=
  (D.open_vertical n x).mem_nhds (D.contains_initial n rfl)

theorem shrinks [RegularSpace X] (hf : Feeble X) {x : X} {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ n, D.vertical n x ⊆ U := by
  obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset hu
  by_contra hn
  let V (n : ℕ) := D.vertical n x \ K
  have hne (n : ℕ) : (V n).Nonempty := by
    obtain ⟨p, hp, hu⟩ := Set.not_subset.mp (not_exists.mp hn n)
    exact ⟨p, hp, fun h ↦ hu (hs h)⟩
  obtain ⟨n, p, hp, -, hnp⟩ := (D.cluster hf tendsto_const_nhds V
    (fun n ↦ (D.open_vertical n x).sdiff hc) hne (fun _ _ h ↦ h.1) K hk).exists
  exact hnp hp

theorem tendsto_of_vertical [RegularSpace X] (hf : Feeble X) {x : X} {y : ℕ → X}
    (hy : ∀ n, y n ∈ D.vertical n x) : Tendsto y atTop (𝓝 x) := by
  refine tendsto_def.mpr fun U hu ↦ ?_
  obtain ⟨n, hn⟩ := D.shrinks hf hu
  exact eventually_atTop.mpr ⟨n, fun k hk ↦ hn (D.initial_anti hk (hy k))⟩

end Tests

end TopologyByExample.RegularDiagonals
