/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RegularOpenFiniteness
public import TopologyByExample.Theorems.VolterraSpaces
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Algebra.Order.Floor.Semiring

/-!
# Paths along chains of specializations

In a first countable almost P-space a point has a nonempty open set
of generalizations. When there are finitely many irreducible components,
this gives paths inside open subsets of each component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample

namespace SpecializationPaths

variable {X : Type*} [TopologicalSpace X]

private theorem joined_sequence {x : X} {U : Set X} (ho : IsOpen U)
    (hx : x ∈ U) (y : ℕ → X) (hy : y 0 ∈ U) (hs : ∀ n, y (n + 1) ⤳ y n)
    (hlim : ∀ V, IsOpen V → x ∈ V → ∃ n, y n ∈ V) : JoinedIn U x (y 0) := by
  classical
  have later {n m : ℕ} (h : n ≤ m) : y m ⤳ y n := by
    induction m, h using Nat.le_induction with
    | base => exact specializes_rfl
    | succ i _ ih => exact (hs i).trans ih
  let k (t : I) := ⌈1 / (t : ℝ)⌉₊ - 1
  let g (t : I) := if t = 0 then x else y (k t)
  let T (n : ℕ) := {t : I | (n : ℝ) * (t : ℝ) < 1}
  have ht (n : ℕ) : IsOpen (T n) :=
    isOpen_lt (continuous_const.mul continuous_subtypeVal) continuous_const
  have hiff (n : ℕ) (t : I) (hne : t ≠ 0) : t ∈ T n ↔ n ≤ k t := by
    have hp : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 fun e ↦ hne (Subtype.ext e.symm)
    have hp' : 0 < ⌈1 / (t : ℝ)⌉₊ := Nat.ceil_pos.mpr (one_div_pos.mpr hp)
    change (n : ℝ) * (t : ℝ) < 1 ↔ n ≤ ⌈1 / (t : ℝ)⌉₊ - 1
    rw [← lt_div_iff₀ hp, ← Nat.lt_ceil]
    omega
  have hc : Continuous g := by
    refine continuous_def.mpr fun V hv ↦ isOpen_iff_mem_nhds.mpr fun t hvt ↦ ?_
    by_cases h : t = 0
    · subst t
      obtain ⟨n, hn⟩ := hlim V hv (by simpa [g] using hvt)
      refine mem_of_superset ((ht n).mem_nhds (show (0 : I) ∈ T n by simp [T])) ?_
      intro s hs
      by_cases h : s = 0
      · exact h.symm ▸ hvt
      exact show g s ∈ V by
        rw [show g s = y (k s) from ite_eq_right h]
        exact specializes_iff_forall_open.mp (later ((hiff n _ h).mp hs)) V hv hn
    have hm : y (k t) ∈ V := by simpa [g, h] using hvt
    refine mem_of_superset (((ht (k t)).sdiff isClosed_singleton).mem_nhds
      ⟨(hiff _ t h).mpr le_rfl, h⟩) ?_
    rintro s ⟨hs, hn⟩
    exact show g s ∈ V by
      rw [show g s = y (k s) from ite_eq_right hn]
      exact specializes_iff_forall_open.mp (later ((hiff _ _ hn).mp hs)) V hv hm
  refine ⟨⟨⟨g, hc⟩, by simp [g], by simp [g, k]⟩, fun t ↦ ?_⟩
  change g t ∈ U
  unfold g
  split
  · exact hx
  · exact specializes_iff_forall_open.mp (later (Nat.zero_le _)) U ho hy

private theorem step [FirstCountableTopology X] (h : AlmostPSpace X) {P : Set X}
    (hp : IsOpen P) (hi : IsIrreducible P) (y : P) {V : Set X} (hv : IsOpen V)
    (hn : (P ∩ V).Nonempty) : ∃ z : P, z.val ∈ V ∧ z.val ⤳ y.val := by
  obtain ⟨B, ho, hb⟩ := (nhds_basis_opens y.val).exists_antitone_subbasis
  let D := ⋂ n, B n
  have hm {z : X} (hz : z ∈ D) : z ⤳ y.val := by
    refine specializes_iff_forall_open.mpr fun U hu hy ↦ ?_
    obtain ⟨n, -, hn⟩ := hb.toHasBasis.mem_iff.mp (hu.mem_nhds hy)
    exact hn (mem_iInter.mp hz n)
  obtain ⟨z, hz⟩ := h D (IsGδ.iInter_of_isOpen fun n ↦ (ho n).2)
    ⟨y.val, mem_iInter.mpr fun n ↦ (ho n).1⟩
  have hzp := specializes_iff_forall_open.mp (hm (interior_subset hz)) _ hp y.property
  obtain ⟨w, hw, hwv, hwd⟩ := hi.2 V _ hv isOpen_interior hn ⟨z, hzp, hz⟩
  exact ⟨⟨w, hw⟩, hwv, hm (interior_subset hwd)⟩

private theorem join_from_closure [FirstCountableTopology X] {P U : Set X}
    (h : ∀ y : P, ∀ V : Set X, IsOpen V → (P ∩ V).Nonempty →
      ∃ z : P, z.val ∈ V ∧ z.val ⤳ y.val) (hu : IsOpen U)
    {x : X} (hx : x ∈ closure P) (hxu : x ∈ U) (y : P) (hy : y.val ∈ U) :
    JoinedIn U x y.val := by
  obtain ⟨B, ho, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  have hn (n : ℕ) : (P ∩ B n).Nonempty := by
    rw [inter_comm]
    exact mem_closure_iff.mp hx _ (ho n).2 (ho n).1
  choose g hg hs using fun n (z : P) ↦ h z _ (ho n).2 (hn n)
  let a : ℕ → P := Nat.rec y g
  refine joined_sequence hu hxu (fun n ↦ (a n).val) hy (fun n ↦ hs n (a n)) ?_
  intro V hv hxv
  obtain ⟨n, -, hn⟩ := hb.toHasBasis.mem_iff.mp (hv.mem_nhds hxv)
  exact ⟨n + 1, hn (hg n (a n))⟩

/-- A dense set of points whose generalizations are still dense gives
local paths within the closures of the irreducible open pieces. -/
theorem locallyPathConnected [FirstCountableTopology X]
    (hc : (irreducibleComponents X).Finite)
    (h : ∀ W : Set X, IsOpen W → IsIrreducible W →
      ∃ P : Set X, closure P = closure W ∧ ∀ y : P, ∀ V : Set X,
        IsOpen V → (P ∩ V).Nonempty → ∃ z : P, z.val ∈ V ∧ z.val ⤳ y.val) :
    LocallyPathConnectedSpace X := by
  rw [locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds]
  intro x U hu hx
  let S := {C ∈ irreducibleComponents X | x ∉ C}
  have hs : IsClosed (⋃₀ S) := (hc.subset (sep_subset _ _)).isClosed_sUnion
    fun C hC ↦ isClosed_of_mem_irreducibleComponents C hC.1
  have hm : x ∈ U \ ⋃₀ S := ⟨hx, fun ⟨_, hC, hx⟩ ↦ hC.2 hx⟩
  refine mem_of_superset ((hu.sdiff hs).mem_nhds hm) ?_
  rintro y ⟨hy, hn⟩
  have hC := irreducibleComponent_mem_irreducibleComponents y
  have hxy : x ∈ irreducibleComponent y :=
    of_not_not fun he ↦ hn ⟨_, ⟨hC, he⟩, mem_irreducibleComponent⟩
  let C := irreducibleComponent y
  let W := (⋃₀ (irreducibleComponents X \ {C}))ᶜ
  have hw : IsOpen W := by
    unfold W
    rw [isOpen_compl_iff]
    exact hc.sdiff.isClosed_sUnion fun D hd ↦ isClosed_of_mem_irreducibleComponents D hd.1
  have he : closure W = C :=
    closure_sUnion_irreducibleComponents_sdiff_singleton hc C hC
  have hi : IsIrreducible W := isIrreducible_iff_closure.mp (he.symm ▸ hC.1)
  obtain ⟨P, hp, hs⟩ := h W hw hi
  have hx' : x ∈ closure P := (hp.trans he).symm ▸ hxy
  have hy' : y ∈ closure P := (hp.trans he).symm ▸ mem_irreducibleComponent
  obtain ⟨z, hz, hzp⟩ := mem_closure_iff.mp hx' U hu hx
  let w : P := ⟨z, hzp⟩
  exact (join_from_closure hs hu hx' hx w hz).trans
    (join_from_closure hs hu hy' hy w hz).symm

end SpecializationPaths

/-- A first countable almost P-space with countably many regular open sets is
locally path connected. -/
theorem AlmostPSpace.locallyPathConnected {X : Type*} [TopologicalSpace X]
    [FirstCountableTopology X] [hc : CountablyManyRegularOpenSets X]
    (h : AlmostPSpace X) : LocallyPathConnectedSpace X :=
  SpecializationPaths.locallyPathConnected (countablyManyRegularOpenSets_iff_components.mp hc)
    fun W hw hi ↦ ⟨W, rfl, fun y _ hv hn ↦ SpecializationPaths.step h hw hi y hv hn⟩

end TopologyByExample
