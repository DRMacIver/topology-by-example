/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin047

/-!
# `TopologyByExample.Theorems.SparseTwin055`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CountableBaireCoherence
section _Consolidated_001

/-!
# Hausdorff separation in countable coherent Baire spaces with compact open bases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableCoherentCore

variable {X : Type*} [TopologicalSpace X] [T1Space X] [Countable X] [BaireSpace X]

private theorem isolated {U : Set X} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ x ∈ U, IsOpen ({x} : Set X) := by
  let I := {x : X // ¬IsOpen ({x} : Set X)}
  have hd (i : I) : Dense ({i.val}ᶜ : Set X) := by
    apply dense_iff_inter_open.mpr
    intro V hv hn
    by_contra h
    have he : V ⊆ {i.val} := by
      intro y hy
      by_contra hh
      exact h ⟨y, hy, hh⟩
    obtain ⟨y, hy⟩ := hn
    exact i.property (Subset.antisymm he (singleton_subset_iff.mpr
      ((show y = i.val from he hy) ▸ hy)) ▸ hv)
  obtain ⟨x, hx, hx'⟩ := dense_iff_inter_open.mp
    (dense_iInter_of_isOpen (fun i : I ↦ isOpen_compl_singleton) hd) U ho hn
  exact ⟨x, hx, by_contra fun h ↦ mem_iInter.mp hx' (⟨x, h⟩ : I) rfl⟩

/-- Countable coherent Baire T₁ spaces with a compact open basis are Hausdorff. -/
theorem t2Space_of_baire [CoherentSpace X] [PrespectralSpace X] : T2Space X := by
  constructor
  intro x y hxy
  by_contra h
  have : Nonempty X := ⟨x⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have aux (n : ℕ) : ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧
      IsCompact (U ∩ V) ∧ e n ∉ U ∩ V := by
    have step (a b : X) (h : a ≠ b) : ∃ K : Set X, IsOpen K ∧ a ∈ K ∧ IsCompact K ∧ b ∉ K := by
      obtain ⟨K, ⟨ho, hk⟩, ha, hs⟩ :=
        PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
          (show a ∈ ({b}ᶜ : Set X) from h) isOpen_compl_singleton
      exact ⟨K, ho, ha, hk, fun hb ↦ hs hb rfl⟩
    by_cases hn : x = e n
    · obtain ⟨K, ho, hy, hk, hn⟩ := step y (e n) (hn ▸ hxy.symm)
      exact ⟨univ, K, isOpen_univ, ho, trivial, hy, by simpa, fun h ↦ hn h.2⟩
    obtain ⟨K, ho, hx, hk, hn⟩ := step x (e n) hn
    exact ⟨K, univ, ho, isOpen_univ, hx, trivial, by simpa, fun h ↦ hn h.1⟩
  choose U V hu hv hx hy hc hn using aux
  have step (n : ℕ) : ∃ z, (∀ i ≤ n, z ∈ U i ∩ V i) ∧ IsOpen ({z} : Set X) := by
    let A := ⋂ i ∈ Finset.range (n+1), U i
    let B := ⋂ i ∈ Finset.range (n+1), V i
    have ha : IsOpen A := isOpen_biInter_finset fun i _ ↦ hu i
    have hb : IsOpen B := isOpen_biInter_finset fun i _ ↦ hv i
    have hab : (A ∩ B).Nonempty := by
      by_contra hm
      exact h ⟨A, B, ha, hb, mem_iInter₂.mpr fun i _ ↦ hx i, mem_iInter₂.mpr fun i _ ↦ hy i,
        disjoint_left.mpr fun z hz hz' ↦ hm ⟨z, hz, hz'⟩⟩
    obtain ⟨z, ⟨hz, hz'⟩, ho⟩ := isolated (ha.inter hb) hab
    exact ⟨z, fun i hi ↦ ⟨mem_iInter₂.mp hz i (Finset.mem_range.mpr (by omega)),
      mem_iInter₂.mp hz' i (Finset.mem_range.mpr (by omega))⟩, ho⟩
  choose s hs ho using step
  obtain ⟨φ, hφ, ht⟩ := exists_subsequence_converging_at_cluster_points s
  let t := s ∘ φ
  have hev (i : ℕ) : ∀ᶠ n in atTop, t n ∈ U i ∩ V i :=
    (hφ.eventually (eventually_ge_atTop i)).mono fun n h ↦ hs (φ n) i h
  obtain ⟨z, _, hz⟩ := (hc 0).exists_mapClusterPt_of_frequently (hev 0).frequently
  obtain ⟨i, rfl⟩ := he z
  have sat (A : Set X) : IsSaturated A :=
    isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
      have : a = b := by simpa [SpecLE] using hab
      exact this ▸ ha
  have hK := CoherentSpace.isCompact_inter _ _ (hc i) (sat _)
    (ht _ hz).isCompact_insert_range (sat _)
  obtain ⟨w, hw, hw'⟩ := hK.exists_mapClusterPt_of_frequently
    ((hev i).mono fun n h ↦ ⟨h, Or.inr (mem_range_self n)⟩).frequently
  rcases hw.2 with rfl | ⟨n, rfl⟩
  · exact hn i hw.1
  obtain ⟨j, hj⟩ := he (t n)
  have heq := (ht _ hw').eventually ((ho (φ n)).mem_nhds (mem_singleton (t n)))
  obtain ⟨m, hm, hm'⟩ := (heq.and (hev j)).exists
  exact hn j (hj.symm ▸ (show t m = t n from hm) ▸ hm')

end TopologyByExample.CountableCoherentCore

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CountableCompactBasis
section _Consolidated_002

/-!
# Compact open sets in countable coherent core-compact d-spaces

Interpolate pairs of open sets, deciding membership of one point at each step.
The union of the inner sets equals the intersection of the outer sets. The former
description yields openness, the latter compactness by the directed cluster argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CountableCoherentCore

variable {X : Type*} [TopologicalSpace X] [Countable X] [CoreCompactSpace X]

/-- In a countable core-compact space, an open neighbourhood can be refined to an
open intersection of a sequence of open sets, each way below its predecessor. -/
theorem exists_open_intersection {x : X} {U : Set X} (hx : x ∈ U) (ho : IsOpen U) :
    ∃ A : ℕ → Set X, A 0 = U ∧ (∀ n, IsOpen (A n)) ∧ (∀ n, WayBelowOpen (A (n + 1)) (A n)) ∧
      x ∈ ⋂ n, A n ∧ IsOpen (⋂ n, A n) := by
  have : Nonempty X := ⟨x⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ ho x hx
  let P := {p : Set X × Set X // IsOpen p.1 ∧ IsOpen p.2 ∧ WayBelowOpen p.1 p.2}
  let L (p : P) := p.val.1
  let R (p : P) := p.val.2
  have step (n : ℕ) (p : P) :
      ∃ q : P, L p ⊆ L q ∧ WayBelowOpen (R q) (R p) ∧ (e n ∈ R q → e n ∈ L q) := by
    obtain ⟨B, hb, h₁, h₂⟩ := CoreCompactSpace.interpolate p.property.2.1 p.property.2.2
    by_cases h : e n ∈ B
    · obtain ⟨C, hc, h₃, h₄⟩ := CoreCompactSpace.interpolate p.property.2.1 h₂
      exact ⟨⟨(B, C), hb, hc, h₃⟩, h₁.1, h₄, fun _ ↦ h⟩
    exact ⟨⟨(L p, B), p.property.1, hb, h₁⟩, subset_rfl, h₂, fun he ↦ (h he).elim⟩
  choose nextPair hL hR hdec using step
  let s : ℕ → P := Nat.rec ⟨(V, U), hv, ho, hw⟩ nextPair
  have hm : Monotone (fun i ↦ L (s i)) := monotone_nat_of_le_succ fun i ↦ hL i (s i)
  have ha : Antitone (fun i ↦ R (s i)) := antitone_nat_of_succ_le fun i ↦ (hR i (s i)).1
  have eq : (⋂ n, R (s n)) = ⋃ n, L (s n) := by
    ext y
    constructor
    · intro hy
      obtain ⟨i, rfl⟩ := he y
      exact mem_iUnion.mpr ⟨i + 1, hdec i (s i) (mem_iInter.mp hy (i + 1))⟩
    · intro hy
      obtain ⟨i, hi⟩ := mem_iUnion.mp hy
      exact mem_iInter.mpr fun j ↦ ha (le_max_right i j)
        ((s (max i j)).property.2.2.1 (hm (le_max_left i j) hi))
  refine ⟨fun n ↦ R (s n), rfl, fun n ↦ (s n).property.2.1, fun n ↦ hR n (s n), ?_, ?_⟩
  · rw [eq]
    exact mem_iUnion.mpr ⟨0, hxv⟩
  · rw [eq]
    exact isOpen_iUnion fun n ↦ (s n).property.1

/-- Countable coherent core-compact d-spaces have a basis of compact open sets. -/
theorem prespectralSpace_of_dSpace [CoherentSpace X] [DSpace X] : PrespectralSpace X where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x U hx ho ↦ ?_
    obtain ⟨A, h0, ha, hw, hmem, hopen⟩ := exists_open_intersection hx ho
    refine ⟨⋂ n, A n, ⟨hopen, ?_⟩, hmem, (iInter_subset A 0).trans_eq h0⟩
    rw [← sInter_range]
    apply isCompact_sInter_of_wayBelow (range_nonempty A)
    · rintro _ ⟨n, rfl⟩
      exact ha n
    · rintro _ ⟨n, rfl⟩
      exact WayBelowOpen.mono (sInter_subset_of_mem (mem_range_self (n + 1))) (hw n) subset_rfl

end TopologyByExample.CountableCoherentCore

end
end _Consolidated_002
