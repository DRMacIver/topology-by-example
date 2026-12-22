/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import TopologyByExample.Theorems.BiconnectedObstructions

/-!
# Biconnected limit point compact spaces are countably compact

Every biconnected space in which every infinite subset has an accumulation point is countably
compact, with no separation axiom needed.

Suppose for contradiction that an increasing countable open cover `(U n)` has no finite
subcover. Extracting a strictly increasing sequence of indices `(m i)` and distinct points
`a i ∈ U (m (i + 1)) \ U (m i)`, an accumulation point `z₀` of `{a i | i ≥ 0}` lies in some
`U (m r)`, which meets `{a i}` only in `{a i | i < r}`; finiteness forces `z₀ ∈ closure {a k₀}`
for some `k₀ < r` with `z₀ ≠ a k₀`. An accumulation point `z₁` of `{a j | j ≥ r}` lies outside
`U (m r)` and similarly satisfies `z₁ ∈ closure {a k₁}` for some `k₁ ≥ r` with `z₁ ≠ a k₁`.
Then `{a k₀, z₀} ⊆ U (m r)` and `{a k₁, z₁} ⊆ (U (m r))ᶜ` are disjoint nondegenerate connected
sets, contradicting biconnectedness.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem isPreconnected_pair_of_closure {x z : X} (h : z ∈ closure ({x} : Set X)) :
    IsPreconnected ({x, z} : Set X) :=
  isPreconnected_singleton.subset_closure (singleton_subset_iff.2 (mem_insert _ _)) (by
    rintro y (rfl | rfl)
    · exact subset_closure rfl
    · exact h)

private theorem exists_mem_closure_of_accPt_finite {s : Set X} {U : Set X} {z : X}
    (hU : IsOpen U) (hzU : z ∈ U) (hz : AccPt z (𝓟 s)) (hfin : (s ∩ U).Finite) :
    ∃ x ∈ s ∩ U, x ≠ z ∧ z ∈ closure ({x} : Set X) := by
  by_contra hnone
  push Not at hnone
  let F : Set X := (s ∩ U) \ {z}
  have hFfin : F.Finite := hfin.sdiff
  have hnhds : ∀ x : F, ∃ W ∈ 𝓝 z, x.val ∉ W := by
    intro x
    have hcl : z ∉ closure ({x.val} : Set X) := hnone x.val x.property.1 x.property.2
    rw [mem_closure_iff_nhds] at hcl
    push Not at hcl
    obtain ⟨W, hW, hdisj⟩ := hcl
    exact ⟨W, hW, fun hxW ↦ (eq_empty_iff_forall_notMem.mp hdisj) x.val ⟨hxW, rfl⟩⟩
  choose W hW hxW using hnhds
  have : Finite F := hFfin.to_subtype
  let V : Set X := U ∩ ⋂ x : F, W x
  have hV : V ∈ 𝓝 z :=
    inter_mem (hU.mem_nhds hzU) (Filter.iInter_mem.mpr fun x ↦ hW x)
  rw [accPt_iff_nhds] at hz
  obtain ⟨y, ⟨hyV, hys⟩, hyz⟩ := hz V hV
  have hyF : y ∈ F := ⟨⟨hys, hyV.1⟩, hyz⟩
  exact hxW ⟨y, hyF⟩ (mem_iInter.mp hyV.2 ⟨y, hyF⟩)

/-- Every biconnected limit point compact space is countably compact. -/
theorem countablyCompactSpace_of_biconnectedSpace_of_limitPointCompact [BiconnectedSpace X]
    (hacc : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CountablyCompactSpace X := by
  classical
  by_contra hnc
  have hnc' : ¬IsCountablyCompact (univ : Set X) := fun hc ↦ hnc ⟨hc⟩
  rw [isCountablyCompact_iff_countable_open_cover'] at hnc'
  push Not at hnc'
  obtain ⟨V, hVo, hVcov, hVnofin⟩ := hnc'
  let U : ℕ → Set X := fun n ↦ ⋃ i ≤ n, V i
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hVo i
  have hUmono : Monotone U := fun _ _ hmn ↦
    iUnion_mono fun _ ↦ iUnion_subset fun hi ↦ subset_iUnion_of_subset (hi.trans hmn) subset_rfl
  have hUcov : ∀ x : X, ∃ n, x ∈ U n := fun x ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hVcov (mem_univ x))
    exact ⟨i, mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨le_rfl, hi⟩⟩⟩
  have hUne : ∀ n, ∃ x : X, x ∉ U n := fun n ↦ by
    by_contra hall
    push Not at hall
    apply hVnofin {i | i ≤ n} (finite_le_nat n)
    intro x _
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hall x)
    exact mem_iUnion₂.mpr ⟨i, hi, hxi⟩
  let step : ℕ → ℕ × X := Nat.rec
    (0, (hUne 0).choose)
    (fun _ p ↦
      let m' := max (p.1 + 1) (hUcov p.2).choose
      (m', (hUne m').choose))
  let m : ℕ → ℕ := fun i ↦ (step i).1
  let a : ℕ → X := fun i ↦ (step i).2
  have hm_lt : ∀ i, m i < m (i + 1) := fun i ↦ Nat.lt_of_lt_of_le (Nat.lt_succ_self _)
    (le_max_left _ _)
  have hm_strict : StrictMono m := strictMono_nat_of_lt_succ hm_lt
  have ha_notMem : ∀ i, a i ∉ U (m i) := fun i ↦ by
    cases i with
    | zero => exact (hUne 0).choose_spec
    | succ i => exact (hUne _).choose_spec
  have ha_mem : ∀ i, a i ∈ U (m (i + 1)) := fun i ↦
    hUmono (le_max_right (m i + 1) (hUcov (a i)).choose) (hUcov (a i)).choose_spec
  have ha_notMem_le : ∀ {i j}, i ≤ j → a j ∉ U (m i) := fun hij hmem ↦
    ha_notMem _ (hUmono (hm_strict.monotone hij) hmem)
  have ha_mem_lt : ∀ {i r}, i < r → a i ∈ U (m r) := fun {i _} hir ↦
    hUmono (hm_strict.monotone hir) (ha_mem i)
  have ha_inj : Injective a := by
    intro i j hij
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact ha_notMem_le le_rfl (hij ▸ ha_mem_lt h)
    · exact ha_notMem_le le_rfl (hij.symm ▸ ha_mem_lt h)
  -- First accumulation point from all indices
  let S₀ : Set X := range a
  obtain ⟨z₀, hz₀⟩ := hacc S₀ (infinite_range_of_injective ha_inj)
  obtain ⟨n₀, hn₀⟩ := hUcov z₀
  obtain ⟨r, hr⟩ : ∃ r, n₀ ≤ m r := ⟨n₀, hm_strict.id_le n₀⟩
  have hz₀U : z₀ ∈ U (m r) := hUmono hr hn₀
  have hfin₀ : (S₀ ∩ U (m r)).Finite := by
    refine ((Finset.range r).finite_toSet.image a).subset ?_
    rintro _ ⟨⟨i, rfl⟩, hiU⟩
    by_cases hir : i < r
    · exact ⟨i, Finset.mem_range.mpr hir, rfl⟩
    · exact (ha_notMem_le (le_of_not_gt hir) hiU).elim
  obtain ⟨x₀, ⟨_, hx₀U⟩, hx₀ne, hx₀cl⟩ :=
    exists_mem_closure_of_accPt_finite (hUo (m r)) hz₀U hz₀ hfin₀
  -- Second accumulation point from indices ≥ r
  let S₁ : Set X := a '' Ici r
  have hS₁inf : S₁.Infinite :=
    (Set.infinite_of_injective_forall_mem (f := fun k : ℕ ↦ r + k)
      (fun _ _ h ↦ Nat.add_left_cancel h) (fun k ↦ Nat.le_add_right r k)).image ha_inj.injOn
  obtain ⟨z₁, hz₁⟩ := hacc S₁ hS₁inf
  have hz₁notU : z₁ ∉ U (m r) := by
    intro hz₁U
    rw [accPt_iff_nhds] at hz₁
    obtain ⟨y, ⟨hyU, i, hir, rfl⟩, _⟩ := hz₁ (U (m r)) ((hUo (m r)).mem_nhds hz₁U)
    exact ha_notMem_le hir hyU
  obtain ⟨n₁, hn₁⟩ := hUcov z₁
  obtain ⟨r', hr'⟩ : ∃ r', n₁ ≤ m r' := ⟨n₁, hm_strict.id_le n₁⟩
  have hz₁U' : z₁ ∈ U (m r') := hUmono hr' hn₁
  have hfin₁ : (S₁ ∩ U (m r')).Finite := by
    refine ((Finset.range r').finite_toSet.image a).subset ?_
    rintro _ ⟨⟨i, _, rfl⟩, hiU'⟩
    by_cases hir' : i < r'
    · exact ⟨i, Finset.mem_range.mpr hir', rfl⟩
    · exact (ha_notMem_le (le_of_not_gt hir') hiU').elim
  obtain ⟨x₁, ⟨⟨j, hjr, rfl⟩, _⟩, hx₁ne, hx₁cl⟩ :=
    exists_mem_closure_of_accPt_finite (hUo (m r')) hz₁U' hz₁ hfin₁
  have hx₁notU : a j ∉ U (m r) := ha_notMem_le hjr
  have hdisj : Disjoint ({x₀, z₀} : Set X) {a j, z₁} := by
    rw [disjoint_left]
    rintro p (rfl | rfl) (h | h)
    · exact hx₁notU (h ▸ hx₀U)
    · exact hz₁notU (h ▸ hx₀U)
    · exact hx₁notU (h ▸ hz₀U)
    · exact hz₁notU (h ▸ hz₀U)
  rcases BiconnectedSpace.subsingleton_or_subsingleton
      (isPreconnected_pair_of_closure hx₀cl)
      (isPreconnected_pair_of_closure hx₁cl) hdisj with h | h
  · exact hx₀ne (h (mem_insert _ _) (mem_insert_of_mem _ rfl))
  · exact hx₁ne (h (mem_insert _ _) (mem_insert_of_mem _ rfl))

end TopologyByExample
