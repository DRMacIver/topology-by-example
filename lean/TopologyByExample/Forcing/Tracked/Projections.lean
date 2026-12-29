/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Project

/-!
# Reflecting absence of isolated points to a countable height

A countable family of basic sets requires only a countable height to
distinguish two projections in each set meeting the given subspace.
At a limit closed under these bounds, this works for all basic sets
at that height, since every test occurs at an earlier stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H G A a b : ZFSet.{u}}

private def Available (V : Set ZFSet.{u}) [TransitiveModel V] (H a A : ZFSet.{u}) : Prop :=
  ∃ b ∈ a, ∃ s ∈ branches V, dom s ⊆ b ∧ ∃ i ∈ ZFSet.omega, A ⊆ paths V ∧
    ((∀ x ∈ paths V, x ∈ A ↔ read H b s x = i) ∨
     (∀ x ∈ paths V, x ∈ A ↔ read H b s x ≠ i))

private theorem available_iff (hH : H ∈ V) (ha : a ∈ V) :
    Available V H a A ↔ A ∈ lits V H a := by
  simp only [Available, mem_lits hH ha, mem_nodes, lit_iff, and_assoc]

private theorem definable_available (hH : H ∈ V) :
    Definable2 V (Available V H) := by
  have hR := branches_mem (V := V)
  have hK := paths_mem (V := V)
  have hw := omega_mem (M := V)
  unfold Available read
  zfdef

private def DistinctAt (G d b : ZFSet.{u}) : Prop :=
  (∃ x ∈ G, ∀ A ∈ d, x ∈ A) →
    ∃ x ∈ G, ∃ y ∈ G, (∀ A ∈ d, x ∈ A ∧ y ∈ A) ∧ restrict x b ≠ restrict y b

private theorem definable_distinctAt (hG : G ∈ V) : Definable2 V (DistinctAt G) := by
  unfold DistinctAt
  zfdef

private theorem exists_distinctAt (hH : H ∈ V) (hGV : G ∈ V) (hG : G ⊆ paths V)
    (h : ∀ x ∈ G, ∀ A ∈ base V H (aleph1In V), x ∈ A → ∃ y ∈ G, y ∈ A ∧ y ≠ x)
    (ha : a ∈ aleph1In V) :
    ∃ b ∈ aleph1In V, ∀ d ∈ finSubsetsIn V (lits V H a), ∃ c ∈ b, DistinctAt G d c := by
  have haV := trans aleph1In_mem ha
  have hL := lits_mem hH haV
  refine exists_countable_bound (finSubsetsIn_mem hL)
    (isCountableIn_finSubsetsIn hL (countable_lits hH ha))
    (definable_distinctAt hGV) ?_
  intro d hd
  by_cases he : ∃ x ∈ G, ∀ A ∈ d, x ∈ A
  · obtain ⟨x, hx, hx'⟩ := he
    have hm := base_mono hH haV aleph1In_mem (isOrdinal_aleph1In.isTransitive _ ha)
      ((mem_base hH haV).mpr ⟨d, hd, rfl⟩)
    obtain ⟨y, hy, hy', hn⟩ := h x hx _ hm (mem_meet.mpr ⟨hG hx, hx'⟩)
    have hpx := mem_paths.mp (hG hx)
    have hpy := mem_paths.mp (hG hy)
    have hne : restrict x (aleph1In V) ≠ restrict y (aleph1In V) := by
      rw [hpx.full hpx.dom_sub, hpy.full hpy.dom_sub]
      exact Ne.symm hn
    obtain ⟨b, hb, _, _, hne'⟩ := first_difference hpx hpy aleph1In_mem isOrdinal_aleph1In hne
    exact ⟨_, isLimitOrdinal_aleph1In.2.2 b hb, fun _ ↦ ⟨x, hx, y, hy,
      fun A hA ↦ ⟨hx' A hA, (mem_meet.mp hy').2 A hA⟩,
      fun he ↦ hne' (value_congr hpx hpy he (ZFSet.mem_insert _ _))⟩⟩
  · exact ⟨_, omega_mem_aleph1In, fun h ↦ (he h).elim⟩

/-- If the subspace has no isolated points then at some countable
height every basic open set meeting it contains points with distinct
projections to that height. -/
theorem exists_distinct_projections (hH : H ∈ V) (hGV : G ∈ V) (hG : G ⊆ paths V)
    (h : ∀ x ∈ G, ∀ A ∈ base V H (aleph1In V), x ∈ A → ∃ y ∈ G, y ∈ A ∧ y ≠ x) :
    ∃ a ∈ aleph1In V, ∀ A ∈ base V H a, (∃ x ∈ G, x ∈ A) →
      ∃ x ∈ G, ∃ y ∈ G, x ∈ A ∧ y ∈ A ∧ restrict x a ≠ restrict y a := by
  have hL := lits_mem hH aleph1In_mem
  have hD := finSubsetsIn_mem hL
  let R (a b : ZFSet.{u}) := ∀ d ∈ finSubsetsIn V (lits V H (aleph1In V)),
    (∀ A ∈ d, Available V H a A) → ∃ c ∈ b, DistinctAt G d c
  have hR : Definable2 V R := by
    unfold R
    zfdef [definable_available hH, definable_distinctAt hGV]
  have ht (a) (ha : a ∈ aleph1In V) : ∃ b ∈ aleph1In V, R a b := by
    obtain ⟨b, hb, h⟩ := exists_distinctAt hH hGV hG h ha
    have haV := trans aleph1In_mem ha
    refine ⟨b, hb, fun d hd hs ↦ h d ?_⟩
    exact mem_finSubsetsIn_of_finite (lits_mem hH haV) (finite_of_mem_finSubsetsIn hL hd)
      fun A hA ↦ (available_iff hH haV).mp (hs A hA)
  obtain ⟨C, -, hC, hc⟩ := exists_club_closed hR ht
  obtain ⟨a, ha, -⟩ := hC.2.1 _ omega_mem_aleph1In
  have haV := trans aleph1In_mem (hC.1 ha)
  have ho := isOrdinal_aleph1In.mem (hC.1 ha)
  obtain ⟨h0, hlim⟩ := hc a ha
  have hl : IsLimitOrdinal a := isLimitOrdinal_of_unbounded ho
    (fun he ↦ ZFSet.notMem_empty _ (he ▸ h0)) fun b hb ↦ by
      obtain ⟨c, hc, hbc, -⟩ := hlim b hb
      exact ⟨_, hc, hbc⟩
  refine ⟨_, hC.1 ha, ?_⟩
  rintro A hA ⟨z, hz, hzA⟩
  obtain ⟨b, hb, hB⟩ := base_limit hH haV hl hA
  have hbV := trans haV hb
  obtain ⟨d, hd, rfl⟩ := (mem_base hH hbV).mp hB
  have hL' := lits_mem hH hbV
  have hs := subset_of_mem_finSubsetsIn hL' hd
  have hb1 := isOrdinal_aleph1In.isTransitive.mem_trans hb (hC.1 ha)
  have hd' := mem_finSubsetsIn_of_finite hL (finite_of_mem_finSubsetsIn hL' hd)
    (fun _ hm ↦ lits_mono (isOrdinal_aleph1In.isTransitive _ hb1) (hs hm))
  obtain ⟨c, hc, -, e, he, hr⟩ := hlim _ hb
  obtain ⟨i, hi, hi'⟩ := hr d hd' fun _ hm ↦ (available_iff hH hbV).mpr (hs hm)
  have hia := ho.isTransitive.mem_trans hi (ho.isTransitive.mem_trans he hc)
  obtain ⟨x, hx, y, hy, hm, hn⟩ := hi' ⟨z, hz, (mem_meet.mp hzA).2⟩
  exact ⟨x, hx, y, hy, mem_meet.mpr ⟨hG hx, fun A hA ↦ (hm A hA).1⟩,
    mem_meet.mpr ⟨hG hy, fun A hA ↦ (hm A hA).2⟩,
    fun he ↦ hn (restrict_congr he (ho.isTransitive _ hia))⟩

end TopologyByExample.Forcing.Tracked
