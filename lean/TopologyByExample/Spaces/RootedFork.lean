/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.Disconnectedness

/-!
# A rooted fork with shared and private vertices

The private vertices make the principal upper sets regular open. The shared
vertices witness failure of coherence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

/-- Two incomparable points above a root, with private and shared successors. -/
inductive RootedFork
  /-- The least element. -/
  | root
  /-- A fork point. -/
  | fork (i : Bool)
  /-- The private vertex above a fork point. -/
  | tip (i : Bool)
  /-- A vertex above both fork points. -/
  | shared (n : ℕ)

namespace RootedFork

private def code : RootedFork → Option (Bool ⊕ Bool ⊕ ℕ)
  | root => none
  | fork i => some (.inl i)
  | tip i => some (.inr (.inl i))
  | shared n => some (.inr (.inr n))

instance : Countable RootedFork :=
  Function.Injective.countable (f := code) (by
    intro x y
    cases x <;> cases y <;> simp [code])

/-- The partial order on the fork. -/
@[expose] def below : RootedFork → RootedFork → Prop
  | root, _ => True
  | fork i, fork j | fork i, tip j => i = j
  | fork _, shared _ => True
  | tip i, tip j => i = j
  | shared m, shared n => m = n
  | _, _ => False

instance : PartialOrder RootedFork where
  le := below
  le_refl x := by cases x <;> simp [below]
  le_antisymm x y := by cases x <;> cases y <;> simp [below] <;> grind
  le_trans x y z := by cases x <;> cases y <;> cases z <;> simp [below] <;> grind

instance : TopologicalSpace RootedFork := Topology.upperSet _
instance : Topology.IsUpperSet RootedFork := ⟨rfl⟩

instance : T0Space RootedFork where
  t0 _ _ h := le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp h.symm.specializes)
    (Topology.IsUpperSet.specializes_iff_le.mp h.specializes)

instance : HasFocalPoint RootedFork where
  out := ⟨root, fun y ↦ Topology.IsUpperSet.specializes_iff_le.mpr
    (show root ≤ y from trivial)⟩

private theorem le_iff (x y : RootedFork) : x ≤ y ↔ below x y := Iff.rfl

private theorem cone (x : RootedFork) : IsOpen (Ici x) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private theorem test {x y : RootedFork}
    (h : ∀ z ≥ y, ∃ w : RootedFork, x ≤ w ∧ z ≤ w) : x ≤ y := by
  have ht (i : Bool) (hi : y ≤ tip i) : x ≤ tip i := by
    obtain ⟨w, hw, htw⟩ := h _ hi
    have he : w = tip i := by cases w <;> simp_all only [le_iff, below]
    exact he ▸ hw
  have hs (n : ℕ) (hn : y ≤ shared n) : x ≤ shared n := by
    obtain ⟨w, hw, hsw⟩ := h _ hn
    have he : w = shared n := by cases w <;> simp_all only [le_iff, below]
    exact he ▸ hw
  cases y with
  | tip i => exact ht i le_rfl
  | shared n => exact hs n le_rfl
  | root =>
    have h₁ := ht false trivial
    have h₂ := ht true trivial
    cases x <;> simp [le_iff, below] at h₁ h₂ ⊢ <;> grind
  | fork i =>
    have h₁ := ht i rfl
    have h₂ := hs 0 trivial
    cases x <;> simp_all [le_iff, below]

instance : SemiregularSpace RootedFork where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ (show IsRegularOpen _ from hs).isOpen)
      fun x U hx hu ↦ ⟨Ici x, ?_, self_mem_Ici,
        fun _ hy ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu hy hx⟩
    change interior (closure (Ici x)) = Ici x
    refine Subset.antisymm (fun y hy ↦ test fun z hz ↦ ?_)
      (interior_maximal subset_closure (cone x))
    have hz' := interior_subset (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp isOpen_interior hz hy)
    obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hz' _ (cone z) self_mem_Ici
    exact ⟨w, hw', hw⟩

private def rank : RootedFork → ℕ
  | root => 2
  | fork _ => 1
  | _ => 0

instance : ScatteredSpace RootedFork := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs ↦ ?_
  obtain ⟨x, hx, hm⟩ := (measure rank).wf.has_min s hs
  refine ⟨x, hx, Ici x, (cone x).mem_nhds self_mem_Ici, ?_⟩
  rintro y ⟨hy, hys⟩
  have h : rank x ≤ rank y := le_of_not_gt (hm y hys)
  change x ≤ y at hy
  cases x <;> cases y <;> simp [le_iff, below, rank] at h hy ⊢ <;> grind

/-- The fork points are separated, but share all the common vertices. -/
theorem not_completelyNormal : ¬ CompletelyNormalSpace RootedFork := by
  intro h
  have hd := h.completely_normal (s := {fork false}) (t := {fork true})
    (by rw [Topology.IsUpperSet.closure_singleton, disjoint_singleton_right]
        simp [le_iff, below])
    (by rw [Topology.IsUpperSet.closure_singleton, disjoint_singleton_left]
        simp [le_iff, below])
  rw [nhdsSet_singleton, nhdsSet_singleton, Topology.IsUpperSet.nhds_eq_principal_Ici,
    Topology.IsUpperSet.nhds_eq_principal_Ici, disjoint_principal_principal] at hd
  exact disjoint_left.mp hd (show shared 0 ∈ Ici (fork false) from trivial)
    (show shared 0 ∈ Ici (fork true) from trivial)

/-- The compact saturated fork neighbourhoods intersect in an infinite discrete set. -/
theorem not_coherent : ¬ CoherentSpace RootedFork := by
  intro h
  have hc := h.isCompact_inter _ _ (isCompact_saturation_singleton (fork false))
    (isSaturated_saturation _) (isCompact_saturation_singleton (fork true))
    (isSaturated_saturation _)
  have he (i : Bool) : saturation {fork i} = Ici (fork i) := by
    ext z
    rw [saturation_singleton_eq]
    exact specLE_iff_specializes.trans Topology.IsUpperSet.specializes_iff_le
  rw [he, he] at hc
  have hcov : Ici (fork false) ∩ Ici (fork true) ⊆ ⋃ n, Ici (shared n) := by
    rintro z ⟨h₁, h₂⟩
    cases z with
    | shared n => exact mem_iUnion.mpr ⟨n, self_mem_Ici⟩
    | root => exact (show False from h₁).elim
    | fork i | tip i =>
      have hfi : false = i := h₁
      have hti : true = i := h₂
      exact (Bool.false_ne_true (hfi.trans hti.symm)).elim
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover _ (fun n ↦ cone (shared n)) hcov
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset t
  obtain ⟨n, hn, hn'⟩ := mem_iUnion₂.mp
    (ht (show shared m ∈ Ici (fork false) ∩ Ici (fork true) from ⟨trivial, trivial⟩))
  exact hm ((show n = m from hn') ▸ hn)

end RootedFork
end TopologyByExample
