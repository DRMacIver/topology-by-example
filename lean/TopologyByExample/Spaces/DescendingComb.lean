/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness

/-!
# A descending comb with a pair of leaves at each level

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A descending chain with two private maximal elements above each vertex. -/
inductive DescendingComb
  | spine (n : ℕ)
  | leaf (n : ℕ) (b : Bool)

namespace DescendingComb

instance : Nontrivial DescendingComb := ⟨spine 0, spine 1, by simp⟩

instance : Countable DescendingComb := by
  let f : DescendingComb → ℕ × Option Bool
    | spine n => (n, none)
    | leaf n b => (n, some b)
  apply Function.Injective.countable (f := f)
  rintro (_ | _) (_ | _) h <;> simp_all [f]

/-- The index of a spine vertex or its leaves. -/
def level : DescendingComb → ℕ
  | spine n | leaf n _ => n

/-- The order defining the upper set topology. -/
def below : DescendingComb → DescendingComb → Prop
  | spine n, z => level z ≤ n
  | leaf n b, z => leaf n b = z

instance : PartialOrder DescendingComb where
  le := below
  le_refl x := by cases x <;> simp [below, level]
  le_trans x y z := by
    cases x with
    | leaf n b =>
      intro h g
      change leaf n b = y at h
      subst y
      exact g
    | spine =>
      cases y with
      | spine => exact fun h g ↦ Nat.le_trans g h
      | leaf => exact fun h g ↦ (show _ = z from g) ▸ h
  le_antisymm x y := by
    cases x with
    | leaf => exact fun h _ ↦ h
    | spine =>
      cases y with
      | leaf => exact fun _ h ↦ Eq.symm h
      | spine => exact fun h g ↦ congrArg spine (Nat.le_antisymm g h)

instance : TopologicalSpace DescendingComb := Topology.upperSet _
instance : Topology.IsUpperSet DescendingComb := ⟨rfl⟩

instance : T0Space DescendingComb where
  t0 _ _ h := le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp h.symm.specializes)
    (Topology.IsUpperSet.specializes_iff_le.mp h.specializes)

private theorem cone (x : DescendingComb) : IsOpen (Ici x) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

instance : LocallyFiniteSpace DescendingComb where
  out x := by
    refine ⟨Ici x, (cone x).mem_nhds self_mem_Ici, ?_⟩
    let F := Iic (level x)
    have hf : F.Finite := finite_Iic _
    refine ((hf.image spine).union ((hf.prod (finite_univ (α := Bool))).image
      (fun p ↦ leaf p.1 p.2))).subset ?_
    intro y hy
    have h : level y ≤ level x := by
      cases x with
      | spine n => exact hy
      | leaf n b => exact le_of_eq (congrArg level (Eq.symm hy))
    cases y with
    | spine n => exact .inl ⟨n, h, rfl⟩
    | leaf n b => exact .inr ⟨(n, b), ⟨h, trivial⟩, rfl⟩

instance : UltraconnectedSpace DescendingComb where
  closure_inter_closure_nonempty x y := by
    rw [Topology.IsUpperSet.closure_singleton, Topology.IsUpperSet.closure_singleton]
    exact ⟨spine (max (level x) (level y)), le_max_left (level x) (level y),
      le_max_right (level x) (level y)⟩

private theorem comparable {x y z : DescendingComb} (hx : x ≤ z) (hy : y ≤ z) :
    x ≤ y ∨ y ≤ x := by
  cases x with
  | leaf n b =>
    have he : leaf n b = z := hx
    exact .inr (he.symm ▸ hy)
  | spine n =>
    cases y with
    | leaf m b =>
      have he : leaf m b = z := hy
      exact .inl (he.symm ▸ hx)
    | spine m => exact le_total m n

instance : CompletelyNormalSpace DescendingComb where
  completely_normal s t hs ht := by
    rw [Topology.IsUpperSet.nhdsSet_eq_principal_upperClosure,
      Topology.IsUpperSet.nhdsSet_eq_principal_upperClosure, Filter.disjoint_principal_principal]
    apply disjoint_left.mpr
    rintro _ ⟨x, hx, hxz⟩ ⟨y, hy, hyz⟩
    rcases comparable hxz hyz with h | h
    · exact disjoint_left.mp ht hx (closure_mono (singleton_subset_iff.mpr hy)
        (by rw [Topology.IsUpperSet.closure_singleton]; exact h))
    exact disjoint_left.mp hs (closure_mono (singleton_subset_iff.mpr hx)
      (by rw [Topology.IsUpperSet.closure_singleton]; exact h)) hy

private theorem regular (x : DescendingComb) : IsRegularOpen (Ici x) := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (cone x))
  intro y hy
  have aux (n : ℕ) (b : Bool) (h : y ≤ leaf n b) : x ≤ leaf n b := by
    have ht := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp isOpen_interior h hy
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (interior_subset ht) _
      (cone (leaf n b)) self_mem_Ici
    have he : leaf n b = z := hz
    exact he.symm ▸ hz'
  cases y with
  | leaf n b => exact aux n b le_rfl
  | spine n =>
    cases x with
    | spine m => exact aux n true (le_refl n)
    | leaf m b =>
      have h : leaf m b = leaf n (!b) := aux n (!b) (le_refl n)
      simp at h

instance : SemiregularSpace DescendingComb := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  exact fun x U hx hu ↦ ⟨_, regular x, self_mem_Ici,
    fun _ hy ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu hy hx⟩

/-- Every refinement covering the spine uses infinitely many members containing its top. -/
theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace DescendingComb := by
  classical
  intro h
  let U (n : ℕ) := Ici (spine n)
  have hc : ⋃₀ range U = univ := by
    rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨level x, le_refl (level x)⟩
  obtain ⟨V, hv, hu, hf, hr⟩ := h.pointFinite_refinement _ (countable_range U)
    (forall_mem_range.mpr fun n ↦ cone _) hc
  have bound (v : V) : ∃ n, v.val ⊆ U n := by
    obtain ⟨_, ⟨n, rfl⟩, hs⟩ := hr _ v.property
    exact ⟨n, hs⟩
  choose f hs using bound
  obtain ⟨n, hn⟩ := ((hf (spine 0)).image f).bddAbove
  obtain ⟨v, hv', hm⟩ :=
    mem_sUnion.mp (hu.symm ▸ mem_univ (spine (n + 1)) : spine (n + 1) ∈ ⋃₀ V)
  have hz : spine 0 ∈ v := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (hv v hv')
    (show spine (n + 1) ≤ spine 0 from Nat.zero_le _) hm
  have ha : n + 1 ≤ f ⟨v, hv'⟩ := hs ⟨v, hv'⟩ (show spine (n + 1) ∈ v from hm)
  exact Nat.not_succ_le_self n (ha.trans (hn ⟨⟨v, hv'⟩, hz, rfl⟩))

end DescendingComb
end TopologyByExample
