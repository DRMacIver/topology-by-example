/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Avoiding the members of a point-countable cover

Suppose a countable set of a prescribed kind can be chosen in each
neighbourhood of infinity, with a possibly different prescription at
each index. In a locally relatively compact meta-Lindelöf space, we
can make such choices that eventually lie inside each neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- A point-countable open cover by relatively compact sets. -/
private theorem point_countable_cover [LocallyRelativelyCompactSpace X] [hm : MetaLindelofSpace X] :
    ∃ V : Set (Set X), (∀ U ∈ V, IsOpen U ∧ IsCompact (closure U)) ∧
      (⋃₀ V = univ) ∧ ∀ x : X, {U ∈ V | x ∈ U}.Countable := by
  let U : Set (Set X) := {s | IsOpen s ∧ IsCompact (closure s)}
  have hu : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨s, ho, hx, hc⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
    exact mem_sUnion.mpr ⟨s, ⟨ho, hc⟩, hx⟩
  obtain ⟨V, hv, hp⟩ := hm.refineCover U (fun _ hs ↦ hs.1) hu
  refine ⟨V 0, ?_, (hv 0).cover, hp⟩
  intro s hs
  obtain ⟨t, ht, hst⟩ := (hv 0).refines s hs
  exact ⟨(hv 0).isOpen _ hs, ht.2.of_isClosed_subset isClosed_closure (closure_mono hst)⟩

/-- Enumerate neighbourhoods that avoid the relatively compact open sets
meeting a given countable subset. -/
private theorem enumerate_hits {V : Set (Set X)}
    (hv : ∀ U ∈ V, IsOpen U ∧ IsCompact (closure U))
    (hp : ∀ x : X, {U ∈ V | x ∈ U}.Countable)
    {S : Set (OnePoint X)} (hs : S.Countable) :
    ∃ E : ℕ → Set (OnePoint X), (∀ n, E n ∈ 𝓝 ∞) ∧
      ∀ U ∈ V, (S ∩ ((↑) '' U)).Nonempty → ∃ k, E k ⊆ ((↑) '' U)ᶜ := by
  let C := ((↑) : X → OnePoint X) ⁻¹' S
  let D := ⋃ x ∈ C, {U ∈ V | x ∈ U}
  have hd : D.Countable := (hs.preimage coe_injective).biUnion fun x _ ↦ hp x
  let W (U : Set X) := ((↑) '' closure U : Set (OnePoint X))ᶜ
  obtain ⟨E, he⟩ := ((hd.image W).insert univ).exists_eq_range (insert_nonempty _ _)
  refine ⟨E, fun n ↦ ?_, ?_⟩
  · have hm : E n ∈ insert univ (W '' D) := he.symm ▸ mem_range_self n
    rcases hm with hn | ⟨U, hu, hn⟩
    · rw [hn]
      exact univ_mem
    obtain ⟨x, -, hU, -⟩ := mem_iUnion₂.mp hu
    rw [← hn]
    exact (isOpen_compl_image_coe.mpr ⟨isClosed_closure, (hv _ hU).2⟩).mem_nhds
      infty_notMem_image_coe
  rintro U hu ⟨_, hsx, x, hx, rfl⟩
  have hm : W U ∈ insert univ (W '' D) :=
    .inr ⟨U, mem_iUnion₂.mpr ⟨x, hsx, hu, hx⟩, rfl⟩
  rw [he] at hm
  obtain ⟨k, hk⟩ := hm
  exact ⟨k, hk.symm ▸ compl_subset_compl.mpr (image_mono subset_closure)⟩

/-- After choosing a countable set, schedule its tests at later steps.
At step n use the first n tests issued at each earlier step. -/
private theorem schedule {Y : Type*} [TopologicalSpace Y] {y : Y}
    (P : ℕ → Set Y → Prop)
    (hP : ∀ n, ∀ U ∈ 𝓝 y, ∃ S ⊆ U, S.Countable ∧ P n S)
    (E : {S : Set Y // S.Countable} → ℕ → Set Y)
    (he : ∀ S n, E S n ∈ 𝓝 y) :
    ∃ a : ℕ → {S : Set Y // S.Countable}, (∀ n, P n (a n)) ∧
      ∀ i k, ∀ᶠ n in atTop, (a n).val ⊆ E (a i) k := by
  let B := {S : Set Y // S.Countable}
  let U (n : ℕ) (prev : ∀ m, m < n → B) :=
    ⋂ j : Fin n × Fin (n + 1), E (prev j.1 j.1.isLt) j.2
  have h (n : ℕ) (prev : ∀ m, m < n → B) :
      ∃ s : B, s.val ⊆ U n prev ∧ P n s := by
    obtain ⟨S, hs, hc, hp⟩ := hP n (U n prev) (iInter_mem.mpr fun _ ↦ he _ _)
    exact ⟨⟨S, hc⟩, hs, hp⟩
  choose step hs hp using h
  let a (n : ℕ) : B := Nat.strongRecOn n step
  have ha (n : ℕ) : a n = step n (fun m _ ↦ a m) := Nat.strongRecOn_eq step n
  refine ⟨a, fun n ↦ ?_, fun i k ↦ ?_⟩
  · rw [ha n]
    exact hp _ _
  filter_upwards [eventually_gt_atTop i, eventually_ge_atTop k] with n hi hk
  rw [ha n]
  let j : Fin n × Fin (n + 1) := (⟨i, hi⟩, ⟨k, Nat.lt_succ_of_le hk⟩)
  exact (hs n (fun m _ ↦ a m)).trans (iInter_subset _ j)

/-- Countable choices of any prescribed kinds eventually fit in each
neighbourhood of infinity, provided each choice can be made in any one
neighbourhood. -/
theorem avoid_meta [LocallyRelativelyCompactSpace X] [MetaLindelofSpace X]
    (P : ℕ → Set (OnePoint X) → Prop)
    (hP : ∀ n, ∀ U ∈ 𝓝 (∞ : OnePoint X), ∃ S ⊆ U, S.Countable ∧ P n S) :
    ∃ a : ℕ → Set (OnePoint X), (∀ n, P n (a n)) ∧
      ∀ U ∈ 𝓝 ∞, ∀ᶠ n in atTop, a n ⊆ U := by
  obtain ⟨V, hv, hc, hp⟩ := point_countable_cover (X := X)
  choose E he hm using fun s : {S : Set (OnePoint X) // S.Countable} ↦
    enumerate_hits hv hp s.property
  obtain ⟨a, ha, hd⟩ := schedule P hP E he
  have avoid (U : Set X) (hu : U ∈ V) : ∀ᶠ n in atTop, (a n).val ⊆ ((↑) '' U)ᶜ := by
    by_cases h : ∃ n, ((a n).val ∩ ((↑) '' U)).Nonempty
    · obtain ⟨n, hn⟩ := h
      obtain ⟨k, hk⟩ := hm (a n) U hu hn
      exact (hd n k).mono fun _ hsub ↦ hsub.trans hk
    exact Eventually.of_forall fun i _ hx hy ↦ h ⟨i, _, hx, hy⟩
  refine ⟨fun n ↦ (a n).val, ha, fun W hw ↦ ?_⟩
  obtain ⟨K, hk, hK⟩ := hasBasis_nhds_infty.mem_iff.mp hw
  rw [sUnion_eq_biUnion] at hc
  obtain ⟨F, hf, hfin, hcover⟩ := hk.2.elim_finite_subcover_image (fun U hU ↦ (hv U hU).1)
    (hc ▸ subset_univ K)
  have h : (⋂ U ∈ F, {n | (a n).val ⊆ ((↑) '' U)ᶜ}) ∈ atTop :=
    (biInter_mem hfin).mpr fun U hu ↦ avoid U (hf hu)
  filter_upwards [h] with n hn y hy
  apply hK
  cases y with
  | infty => exact .inr rfl
  | coe x =>
    refine .inl ⟨x, fun hx ↦ ?_, rfl⟩
    obtain ⟨U, hu, hxu⟩ := mem_iUnion₂.mp (hcover hx)
    exact mem_iInter₂.mp hn U hu hy (mem_image_of_mem _ hxu)

end TopologyByExample.Alpha
