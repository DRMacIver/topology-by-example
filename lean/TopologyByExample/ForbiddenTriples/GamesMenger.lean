/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
import Mathlib.Data.Set.FiniteExhaustion

/-!
# From Menger selections to closed discrete kernels

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ForbiddenTriples

open CoverGames

universe u

variable (X : Type u) [TopologicalSpace X]

/-- Menger selections give a bound on the indices used in each row of a cover array. -/
private theorem menger_bounds (h : Wins .point .fin .sequence X) (V : ℕ → ℕ → Set X)
    (ho : ∀ n i, IsOpen (V n i)) (hc : ∀ n x, ∃ i, x ∈ V n i) :
    ∃ b : ℕ → ℕ, ∀ x, ∃ n i, i ≤ b n ∧ x ∈ V n i := by
  classical
  have hl (n : ℕ) : Legal .point (range (V n)) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr (ho n), fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨i, hi⟩ := hc n x
    exact ⟨_, mem_range_self i, singleton_subset_iff.mpr hi⟩
  obtain ⟨F, _, hw⟩ := h.out
  obtain ⟨hs, hcov⟩ := hw _ hl
  choose! f hf using fun n v (hv : v ∈ F (fun n ↦ range (V n)) n) ↦ (hs n).1 hv
  choose b hb using fun n ↦ (Set.Finite.image (f n) (hs n).2).bddAbove
  refine ⟨b, fun x ↦ ?_⟩
  obtain ⟨v, hv, hx⟩ := hcov {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  exact ⟨n, f n v, hb n (mem_image_of_mem _ hn), (hf n v hn).symm ▸ hx rfl⟩

/-- For a tree of increasing open covers on a Menger space, some path through the tree
covers the whole space. At depth n and bound k the finite set B(n,k) contains the states
reachable using only indices at most k. The auxiliary cover at depth n + 1 asks for
a bound at depth n and simultaneous coverage at all states reachable under that bound. -/
private theorem menger_path {Y : Type*} (h : Wins .point .fin .sequence X)
    (a : Y) (step : Y → ℕ → Y) (U : Y → ℕ → Set X)
    (ho : ∀ d i, IsOpen (U d i)) (hmono : ∀ d, Monotone (U d))
    (hc : ∀ d x, ∃ i, x ∈ U d i) :
    ∃ (D : ℕ → Y) (b : ℕ → ℕ), D 0 = a ∧ (∀ n, D (n + 1) = step (D n) (b n)) ∧
      ∀ x, ∃ n, x ∈ U (D n) (b n) := by
  classical
  let B (n k : ℕ) : Set Y :=
    Nat.rec (motive := fun _ ↦ Set Y) {a} (fun _ S ↦ ⋃ d ∈ S, step d '' Iic k) n
  have hB (n k : ℕ) : B (n + 1) k = ⋃ d ∈ B n k, step d '' Iic k := rfl
  have hf (n k : ℕ) : (B n k).Finite := by
    induction n with
    | zero => exact finite_singleton _
    | succ n ih => exact ih.biUnion fun d _ ↦ (finite_Iic k).image (step d)
  have hb (n : ℕ) : Monotone (B n) := by
    induction n with
    | zero => exact fun _ _ _ ↦ Subset.rfl
    | succ n ih =>
      intro i j hij
      rw [hB, hB]
      exact iUnion₂_mono' fun d hd ↦ ⟨d, ih hij hd, image_mono (Iic_subset_Iic.mpr hij)⟩
  let V : ℕ → ℕ → Set X :=
    Nat.rec (motive := fun _ ↦ ℕ → Set X) (fun _ ↦ univ)
      (fun n W k ↦ ⋃ i ∈ Iic k, W i ∩ ⋂ d ∈ B n i, U d k)
  have hv (n k : ℕ) : V (n + 1) k = ⋃ i ∈ Iic k, V n i ∩ ⋂ d ∈ B n i, U d k := rfl
  have hvo (n k : ℕ) : IsOpen (V n k) := by
    induction n generalizing k with
    | zero => exact isOpen_univ
    | succ n ih =>
      rw [hv]
      exact isOpen_biUnion fun i _ ↦ (ih i).inter ((hf n i).isOpen_biInter fun d _ ↦ ho d k)
  have hvc (n : ℕ) (x : X) : ∃ k, x ∈ V n k := by
    induction n with
    | zero => exact ⟨0, mem_univ x⟩
    | succ n ih =>
      obtain ⟨i, hi⟩ := ih
      choose f hmem using fun d ↦ hc d x
      obtain ⟨j, hj⟩ := ((hf n i).image f).bddAbove
      refine ⟨max i j, mem_iUnion₂.mpr ⟨i, mem_Iic.mpr (le_max_left i j), hi, mem_iInter₂.mpr ?_⟩⟩
      intro d hd
      exact hmono d ((hj (mem_image_of_mem _ hd)).trans (le_max_right _ _)) (hmem d)
  obtain ⟨b, hbound⟩ := menger_bounds X h (fun n ↦ V (n + 1))
    (fun n ↦ hvo (n + 1)) (fun n ↦ hvc (n + 1))
  let D : ℕ → Y := Nat.rec a (fun n d ↦ step d (b n))
  refine ⟨D, b, rfl, fun n ↦ rfl, fun x ↦ ?_⟩
  by_contra! hx
  have hreach (n k : ℕ) (hmem : x ∈ V n k) : D n ∈ B n k := by
    induction n generalizing k with
    | zero => exact mem_singleton a
    | succ n ih =>
      rw [hv] at hmem
      obtain ⟨i, hik, hi, hu⟩ := mem_iUnion₂.mp hmem
      have hd := ih i hi
      have hlt : b n < k := lt_of_not_ge fun hle ↦
        hx n (hmono _ hle (mem_iInter₂.mp hu _ hd))
      rw [hB]
      exact mem_iUnion₂.mpr ⟨D n, hb n hik hd, mem_image_of_mem _ hlt.le⟩
  obtain ⟨n, k, hle, hm⟩ := hbound x
  rw [hv] at hm
  obtain ⟨i, _, hi, hu⟩ := mem_iUnion₂.mp hm
  exact hx n (hmono _ hle (mem_iInter₂.mp hu _ (hreach n i hi)))

/-- In a T₁ Menger space, add finitely many centers outside the part already covered
at each step of a covering play. No later center enters any earlier neighbourhood. -/
theorem k6_1 (ht : T1Space X) (h : Wins .point .fin .sequence X)
    (hn : ¬ VanDouwenDSpace X) : False := by
  classical
  have := menger_lindelof h
  apply hn
  intro N hN
  let A (D : Set X) := ⋃ d ∈ D, N d
  have ho (D : Set X) : IsOpen (A D) := isOpen_biUnion fun d _ ↦ (hN d).2
  have hm : Monotone A := fun _ _ h ↦ iUnion₂_mono' fun d hd ↦ ⟨d, h hd, Subset.rfl⟩
  have pick (D : Set X) : ∃ S ⊆ (A D)ᶜ, S.Countable ∧ (A D)ᶜ ⊆ A S :=
    (ho D).isClosed_compl.isLindelof.elim_countable_subcover_image (c := N)
      (fun y _ ↦ (hN y).2) fun y hy ↦ mem_iUnion₂.mpr ⟨y, hy, (hN y).1⟩
  choose S hs hc hcov using pick
  let E (D : Set X) := (hc D).finiteExhaustion
  let add (D : Set X) (i : ℕ) := D ∪ E D i
  let U (D : Set X) (i : ℕ) := A (add D i)
  have hmono (D : Set X) : Monotone (U D) :=
    fun _ _ hi ↦ hm (union_subset_union Subset.rfl ((E D).mono hi))
  have cover (D : Set X) (x : X) : ∃ i, x ∈ U D i := by
    by_cases hx : x ∈ A D
    · exact ⟨0, hm subset_union_left hx⟩
    obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.mp (hcov D hx)
    obtain ⟨i, hi⟩ := mem_iUnion.mp ((E D).iUnion_eq.ge hd)
    exact ⟨i, mem_iUnion₂.mpr ⟨d, Or.inr hi, hxd⟩⟩
  obtain ⟨D, b, he, hadd, hall⟩ :=
    menger_path X h ∅ add U (fun _ _ ↦ ho _) hmono cover
  have hfin (n : ℕ) : (D n).Finite := by
    induction n with
    | zero => rw [he]; exact finite_empty
    | succ n ih => rw [hadd]; exact ih.union ((E _).finite _)
  have hd : Monotone D := monotone_nat_of_le_succ fun n ↦ by
    rw [hadd]
    exact subset_union_left
  have eventual (x : X) : ∃ n, x ∈ A (D n) := by
    obtain ⟨n, hx⟩ := hall x
    exact ⟨n + 1, by rw [hadd]; exact hx⟩
  let K := ⋃ n, D n
  have hkd : IsClosed K ∧ IsDiscrete K := by
    apply isClosed_and_discrete_iff.mpr
    intro x
    obtain ⟨n, hx⟩ := eventual x
    have bound (m : ℕ) : D m ∩ A (D n) ⊆ D n := by
      induction m with
      | zero => rw [he]; simp
      | succ m ih =>
        intro y hy
        rcases le_total m n with hle | hle
        · rcases hle.eq_or_lt with rfl | hlt
          · rw [hadd] at hy
            rcases hy.1 with hy' | hy'
            · exact hy'
            exact (hs _ ((E _).iUnion_eq.le (mem_iUnion.mpr ⟨_, hy'⟩)) hy.2).elim
          exact hd hlt hy.1
        rw [hadd] at hy
        rcases hy.1 with hy' | hy'
        · exact ih ⟨hy', hy.2⟩
        exact (hs _ ((E _).iUnion_eq.le (mem_iUnion.mpr ⟨_, hy'⟩)) (hm (hd hle) hy.2)).elim
    apply disjoint_principal_right.mpr
    have he := ((hfin n).sdiff (t := {x})).isClosed.isOpen_compl.mem_nhds
      (show x ∈ (D n \ {x})ᶜ from fun h ↦ h.2 rfl)
    filter_upwards [mem_nhdsWithin_of_mem_nhds ((ho _).mem_nhds hx),
      mem_nhdsWithin_of_mem_nhds he, self_mem_nhdsWithin] with y hy hne hxy
    intro hyK
    obtain ⟨m, hm⟩ := mem_iUnion.mp hyK
    exact hne ⟨bound m ⟨hm, hy⟩, hxy⟩
  refine ⟨K, hkd.1, hkd.2, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := eventual x
  exact hm (subset_iUnion D n) hn

end TopologyByExample.ForbiddenTriples
