/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Order.Filter.Cofinite

/-!
# Infinite Noetherian subsets contain cofinite subsets

If a subset `A` of a topological space is infinite and Noetherian as a subspace, a minimal
infinite closed subset `m` of `A` exists, and every proper relatively closed subset of `m` is
finite. Hence every open set meeting `m` contains all but finitely many points of `m`. Such a set
is preconnected, and an injective sequence in it converges to each of its points.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.InfiniteNoetherianSubset

variable {X : Type*} [TopologicalSpace X]

/-- An infinite Noetherian subset contains an infinite subset on which every open set meeting it
is cofinite. -/
theorem exists_cofinite_subset (A : Set X) [NoetherianSpace A] (hA : A.Infinite) :
    ∃ M ⊆ A, M.Infinite ∧ ∀ u : Set X, IsOpen u → (M ∩ u).Nonempty → (M \ u).Finite := by
  have hinf : (univ : Set A).Infinite := by
    rw [infinite_univ_iff]
    exact hA.to_subtype
  obtain ⟨m, hm, hmin⟩ := (wellFounded_lt (α := Closeds A)).has_min
    {c | (c : Set A).Infinite} ⟨⊤, hinf⟩
  refine ⟨Subtype.val '' (m : Set A), by simp, hm.image Subtype.val_injective.injOn, ?_⟩
  rintro u hu ⟨_, ⟨a, ham, rfl⟩, hau⟩
  let c : Closeds A := ⟨(m : Set A) ∩ (Subtype.val ⁻¹' u)ᶜ,
    m.isClosed.inter (hu.preimage continuous_subtypeVal).isClosed_compl⟩
  have hc : ¬ (c : Set A).Infinite := by
    intro hci
    refine hmin c hci (lt_of_le_of_ne (fun x hx ↦ hx.1) fun h ↦ ?_)
    have : a ∈ (c : Set A) := h ▸ ham
    exact this.2 hau
  have heq : Subtype.val '' (m : Set A) \ u = Subtype.val '' (c : Set A) := by
    ext x
    constructor
    · rintro ⟨⟨y, hy, rfl⟩, hyu⟩
      exact ⟨y, ⟨hy, hyu⟩, rfl⟩
    · rintro ⟨y, ⟨hy, hyu⟩, rfl⟩
      exact ⟨⟨y, hy, rfl⟩, hyu⟩
  rw [heq]
  exact (Set.not_infinite.1 hc).image _

/-- An infinite set on which every open set meeting it is cofinite is preconnected. -/
theorem isPreconnected_of_cofinite {M : Set X} (hM : M.Infinite)
    (h : ∀ u : Set X, IsOpen u → (M ∩ u).Nonempty → (M \ u).Finite) : IsPreconnected M := by
  intro u v hu hv _ hMu hMv
  have hfin : ((M \ u) ∪ (M \ v)).Finite := (h u hu hMu).union (h v hv hMv)
  obtain ⟨x, hxM, hx⟩ := (hM.sdiff hfin).nonempty
  refine ⟨x, hxM, ?_, ?_⟩
  · by_contra hxu
    exact hx (Or.inl ⟨hxM, hxu⟩)
  · by_contra hxv
    exact hx (Or.inr ⟨hxM, hxv⟩)

/-- On an infinite set on which every open set meeting it is cofinite, an injective sequence
converges to every point of the set. -/
theorem tendsto_of_cofinite {M : Set X}
    (h : ∀ u : Set X, IsOpen u → (M ∩ u).Nonempty → (M \ u).Finite) {e : ℕ → X}
    (he : Function.Injective e) (heM : ∀ n, e n ∈ M) {x : X} (hx : x ∈ M) :
    Tendsto e atTop (𝓝 x) := by
  rw [← Nat.cofinite_eq_atTop]
  refine (nhds_basis_opens x).tendsto_right_iff.2 fun u ⟨hxu, hu⟩ ↦ ?_
  have hfin := (h u hu ⟨x, hx, hxu⟩).preimage he.injOn
  refine hfin.subset fun n hn ↦ ⟨heM n, hn⟩

end TopologyByExample.InfiniteNoetherianSubset
