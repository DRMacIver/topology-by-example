/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Sections
public import TopologyByExample.Wip.LiphamComplexity.Mixing
public import TopologyByExample.Theorems.PolishBiconnectedVL.MetricIdentification
import TopologyByExample.Theorems.DescriptiveSetTheory.KondoUniformization

/-!
# An intermediate carrier of proper analytic complexity

We apply history recording to Rodrigues's construction. The verifications of
mixing, graph pairs and test-family data adapt the proofs of
`exists_analytic_M0` and `nonempty_testFamilyData` in the original formalization
by Antigravity. The extra conclusion concerns this choice of the induction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

open PolishBiconnectedVL
open DescriptiveSetTheory (analyticSet_union analyticSet_preimage_of_measurable)

namespace History

attribute [local instance] instTopologicalSpaceFinsetNat instDiscreteTopologyFinsetNat
  instMeasurableSpaceKInd instBorelSpaceKInd instPolishSpaceTaskParam instMeasurableSpaceTaskParam
  instBorelSpaceTaskParam

local instance : PolishSpace Cantor := {}

private theorem read_deleted {a : Cantor} {u : K}
    (h : u ∈ (pair a).carrier \ D) : a ∈ LSet u := by
  obtain ⟨⟨x, t⟩, he⟩ : u ∈ range openChart := by
    rcases h.1 with ⟨y, hy⟩ | ⟨y, hy⟩ <;> exact ⟨_, hy⟩
  obtain ⟨j, hj, hj'⟩ := exists_decoder_of_mem_codePair_sdiff_D (he ▸ h)
  exact ⟨⟨(x, t), he⟩, j, by rwa [← he, heightOf_openChart], by rwa [← he, heightOf_openChart]⟩

/-- The complement of the deleted region remains analytic. -/
theorem analytic_compl_deleted {S : Set Cantor} (hs : AnalyticSet Sᶜ) :
    AnalyticSet (deleted S)ᶜ := by
  have he : (deleted S)ᶜ = D ∪ ⋂ j : ℕ, (decoder j ∘ heightOf) ⁻¹' Sᶜ ∪
      {u : K | u ∉ (pair (decoder j (heightOf u))).carrier} := by
    ext u
    constructor
    · intro hu
      by_cases hd : u ∈ D
      · exact Or.inl hd
      refine Or.inr (mem_iInter.mpr fun j ↦ ?_)
      by_cases hj : decoder j (heightOf u) ∈ S
      · exact Or.inr fun h ↦ hu (mem_iUnion₂.mpr ⟨_, hj, h, hd⟩)
      · exact Or.inl hj
    · rintro hu h
      obtain ⟨a, ha, h'⟩ := mem_iUnion₂.mp h
      obtain ⟨-, j, -, hj⟩ := read_deleted h'
      have hm := mem_iInter.mp (hu.resolve_left h'.2) j
      change decoder j (heightOf u) ∉ S ∨ u ∉ (pair (decoder j (heightOf u))).carrier at hm
      rw [hj] at hm
      exact hm.elim (fun he' ↦ he' ha) (fun hn ↦ hn h'.1)
  rw [he]
  refine analyticSet_union countable_D.measurableSet.analyticSet
    (AnalyticSet.iInter fun j ↦ ?_)
  have hd := (measurable_decoder j).comp measurable_heightOf
  have hc := (continuous_snd.comp continuous_subtypeVal).measurable.comp (measurable_pOf.comp hd)
  exact analyticSet_union (analyticSet_preimage_of_measurable hd hs)
    (measurableSet_mem_codePair.preimage ((hd.prodMk hc).prodMk measurable_id)).compl.analyticSet

private theorem dyadic_mem (S : Set Cantor) (x : PolishBiconnectedVL.Cantor) (q : DyadicPt) :
    openChart (x, ⟨q.val, q.property.1, q.property.2.1⟩) ∈ (deleted S)ᶜ := by
  let t : Height := ⟨q.val, q.property.1, q.property.2.1⟩
  intro h
  obtain ⟨a, -, hm, hd⟩ := mem_iUnion₂.mp h
  have hirr : Irrational q.val := by
    rcases hm with ⟨y, hy⟩ | ⟨y, hy⟩
    · have he : (pair a).g₀ y = t := congrArg Prod.snd (openChart_injective hy)
      change openChart (y.val, (pair a).g₀ y) = _ at hy
      have hi := ((pair a).irrational_unmarked y).1 (by rw [hy]; exact hd)
      rw [he] at hi
      exact hi
    · have he : (pair a).g₁ y = t := congrArg Prod.snd (openChart_injective hy)
      change openChart (y.val, (pair a).g₁ y) = _ at hy
      have hi := ((pair a).irrational_unmarked y).2 (by rw [hy]; exact hd)
      rw [he] at hi
      exact hi
  obtain ⟨_, _, k, m, hq⟩ := q.property
  exact hirr ⟨(m : ℚ) / (2 : ℚ) ^ k, by push_cast; exact hq.symm⟩

variable (r : Run indRel)

private theorem task_eq (i : r.Index) : pOf (r.code i) = r.task i := by
  obtain ⟨_, _, h⟩ := r.stage i
  exact h.1

private theorem uncountable_codes : ¬(range r.code).Countable := by
  have he : range r.task ⊆ pOf '' range r.code := by
    rintro _ ⟨i, rfl⟩
    exact ⟨r.code i, mem_range_self i, task_eq r i⟩
  intro hc
  rw [r.onto.range_eq] at he
  exact uncountable_taskParam (countable_univ_iff.mp ((hc.image _).mono he))

private theorem mixing : Mixes (deleted (range r.code))ᶜ := by
  let _ := r.order
  intro F c h₀ h₁
  let p : TaskParam := ⟨(F, c), h₀, h₁⟩
  obtain ⟨i, hi⟩ := r.onto p
  obtain ⟨A, hA, h⟩ := r.stage i
  rw [hi] at h
  refine ⟨kOf (r.code i), ?_, h.2.2.2.1, h.2.1, h.2.2.1⟩
  intro hd
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ := mem_iUnion₂.mp hd
  rcases lt_trichotomy j i with hlt | rfl | hgt
  · obtain ⟨m, hm⟩ := hA j hlt
    have h₅ := h.2.2.2.2.1 m
    dsimp only at h₅
    rw [hm] at h₅
    exact h₅ rfl hj
  · exact h.2.2.2.2.2.1 (read_deleted hj)
  · obtain ⟨B, hB, h'⟩ := r.stage j
    obtain ⟨m, hm⟩ := hB i hgt
    have h₇ := h'.2.2.2.2.2.2 m
    dsimp only at h₇
    rw [hm] at h₇
    exact h₇ rfl (read_deleted hj)

private theorem pair_trace {S : Set Cantor} {a : Cantor} (ha : a ∈ S) :
    (pair a).carrier ∩ (deleted S)ᶜ = (pair a).carrier ∩ D := by
  ext u
  constructor
  · rintro ⟨hu, hc⟩
    exact ⟨hu, of_not_not fun hn ↦ hc (mem_iUnion₂.mpr ⟨a, ha, hu, hn⟩)⟩
  rintro ⟨hu, hd⟩
  refine ⟨hu, fun h ↦ ?_⟩
  obtain ⟨_, _, _, hn⟩ := mem_iUnion₂.mp h
  exact hn hd

private theorem pairs : HasPairs (deleted (range r.code))ᶜ := by
  intro c
  by_cases h : (∃ m, c m = false) ∧ (∃ n, c n = true)
  · let p : TaskParam := ⟨(∅, c), ⟨_, Finset.notMem_empty _, h.1.choose_spec⟩,
      ⟨_, Finset.notMem_empty _, h.2.choose_spec⟩⟩
    obtain ⟨i, hi⟩ := r.onto p
    have he : (pOf (r.code i)).val.2 = c := by rw [task_eq, hi]
    refine ⟨pair (r.code i), pair_trace (mem_range_self i), chosenColor c, ?_⟩
    rw [pair, he]
    exact codePair_monochromatic _ _
  obtain ⟨p⟩ := nonempty_taskParam
  obtain ⟨i, -⟩ := r.onto p
  refine ⟨pair (r.code i), pair_trace (mem_range_self i), c 0, fun n _ ↦ ?_⟩
  cases h₀ : c 0 <;> cases hn : c n
  · rfl
  · exact absurd ⟨⟨0, h₀⟩, ⟨n, hn⟩⟩ h
  · exact absurd ⟨⟨n, hn⟩, ⟨0, h₀⟩⟩ h
  · rfl

/-- The coanalytic code set can be chosen uncountable with all analytic
subsets countable, giving an analytic but noncoanalytic mixing carrier. -/
theorem exists_strict (hv : VidnyanszkyCoanalyticInduction) :
    ∃ S : Set Cantor, AnalyticSet Sᶜ ∧ ¬S.Countable ∧ Comparable S ∧
      AnalyticSet (deleted S)ᶜ ∧ ¬AnalyticSet (deleted S) ∧
      Mixes (deleted S)ᶜ ∧ HasPairs (deleted S)ᶜ := by
  obtain ⟨u⟩ := exists_run hv uncountable_taskParam measurableSet_indRel indRel_cofinal
  have hc := uncountable_codes u
  exact ⟨range u.code, u.coanalytic, hc, u.comparable, analytic_compl_deleted u.coanalytic,
    u.comparable.not_analytic_deleted hc, mixing u, pairs u⟩

/-- This proper analytic carrier can be used in the actual test-family construction. -/
theorem exists_strict_data (hv : VidnyanszkyCoanalyticInduction) :
    ∃ t : TestFamilyData, ¬AnalyticSet t.M₀ᶜ := by
  obtain ⟨S, -, -, -, ha, hn, hm, hp⟩ := exists_strict hv
  have hm' : ∀ (F : Finset ℕ) (c : Colouring),
      (∃ m ∉ F, c m = false) → (∃ n ∉ F, c n = true) →
      ∃ k ∈ (deleted S)ᶜ, (∀ i ∈ F, k ≠ markedPt i) ∧
        k ∈ closure {x : K | ∃ m ∉ F, c m = false ∧ markedPt m = x} ∧
        k ∈ closure {x : K | ∃ n ∉ F, c n = true ∧ markedPt n = x} := by
    intro F c h₀ h₁
    obtain ⟨k, hk, hf, ha₀, ha₁⟩ := hm F c h₀ h₁
    refine ⟨k, hk, hf, ?_, ?_⟩
    · simpa only [@eq_comm K] using ha₀
    · simpa only [@eq_comm K] using ha₁
  obtain ⟨h, ℓ, hc, hl, h₁, h₂⟩ := exists_test_family ha (dyadic_mem S) hm'
  let t : TestFamilyData := ⟨_, ha, dyadic_mem S, hp, h, ℓ, hc, hl,
    fun l ↦ (h₁ l).1, fun l ↦ (h₁ l).2.1,
    fun l ↦ (h₁ l).2.2.1, fun l ↦ (h₁ l).2.2.2, h₂⟩
  exact ⟨t, show ¬AnalyticSet ((deleted S)ᶜ)ᶜ from by rwa [compl_compl]⟩

end History
end TopologyByExample.LiphamComplexity
