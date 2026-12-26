/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Escape
public import TopologyByExample.OpenProblems.Resolved.TightModel.Selection

/-!
# Selecting a term of each convergent sequence

The escaping tails given by the partition principle have countable incidence near
each marked point. A single use of complete normality gives a selection with the
same incidence bound on Lindelöf sets avoiding the remainder of the marked set.
This is the sequence form of the Souslin argument of Larson and Tall.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

open Filter Forcing.TailSplit

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [CompletelyNormalSpace X] {S : Set Idx} {y : Idx → X}

/-- Select one term per sequence on a club. A Lindelöf set meeting the closure
of the marked family only in marked points contains countably many selected terms,
counting repetitions. -/
theorem select_terms (hs : TailSeparation) (hi : Isolated S y) {z : Idx → ℕ → X}
    (hz : ∀ a ∈ S, Tendsto (z a) atTop (𝓝 (y a))) :
    ∃ C : Set Idx, IsClub C ∧ ∃ k : Idx → ℕ,
      ∀ L : Set X, IsLindelof L → L ∩ closure (y '' S) ⊆ y '' S →
        {a ∈ S ∩ C | z a (k a) ∈ L}.Countable := by
  classical
  obtain ⟨V, hv, C, hc, htail⟩ := sequence_escape hs hi hz
  let D := y '' S
  let U := ⋃ a ∈ S, V a
  have ho : IsOpen U := isOpen_biUnion fun a ha ↦ (hv a ha).1
  have hdu : D ⊆ U := by
    rintro _ ⟨a, ha, rfl⟩
    exact mem_iUnion₂.mpr ⟨a, ha, (hv a ha).2⟩
  let F := Uᶜ \ closure D
  have h₁ : Disjoint (closure D) F := disjoint_left.mpr fun _ hx h ↦ h.2 hx
  have h₂ : Disjoint D (closure F) :=
    (disjoint_compl_right.closure_right ho).mono hdu (closure_mono sdiff_subset)
  obtain ⟨G, H, hg, hh, hdg, hfh, hdis⟩ :=
    separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal h₁ h₂)
  have pick (a : Idx) : ∃ k, a ∈ S ∩ C →
      z a k ∈ G ∧ ∀ b ∈ S, b < a → z a k ∉ V b := by
    by_cases ha : a ∈ S ∩ C
    · obtain ⟨m, hm⟩ := htail a ha
      obtain ⟨n, hn⟩ := tendsto_atTop'.mp (hz a ha.1) _
        (hg.mem_nhds (hdg ⟨a, ha.1, rfl⟩))
      exact ⟨max n m, fun _ ↦ ⟨hn _ (le_max_left _ _), hm _ (le_max_right _ _)⟩⟩
    exact ⟨0, fun h ↦ (ha h).elim⟩
  choose k hk using pick
  refine ⟨C, hc, k, fun L hl hL ↦ ?_⟩
  have hsub : L ∩ closure G ⊆ U := by
    rintro x ⟨hxl, hx⟩
    by_contra hn
    exact disjoint_left.mp (hdis.closure_left hh) hx
      (hfh ⟨hn, fun h ↦ hn (hdu (hL ⟨hxl, h⟩))⟩)
  obtain ⟨B, hb, hbc, hcover⟩ := (hl.inter_right isClosed_closure).elim_countable_subcover_image
    (b := S) (c := V) (fun a ha ↦ (hv a ha).1) hsub
  have hct (a : Idx) : (Iic a).Countable := by
    rw [← insert_Iio]
    exact (countable_coe_iff.mp inferInstance : (Iio a).Countable).insert _
  refine (hbc.biUnion (t := fun a _ ↦ Iic a) fun a _ ↦ hct a).mono ?_
  rintro a ⟨ha, hza⟩
  obtain ⟨b, hbb, hzb⟩ := mem_iUnion₂.mp (hcover ⟨hza, subset_closure (hk a ha).1⟩)
  exact mem_iUnion₂.mpr ⟨b, hbb, le_of_not_gt fun h ↦ (hk a ha).2 b (hb hbb) h hzb⟩

/-- Selection on a subunion reduces to a stationary family having finite
incidence on an open refinement there, provided sequences witness adherence. -/
theorem selection_of_finite [FrechetUrysohnSpace X] (hs : TailSeparation)
    {Y I : Type} [TopologicalSpace Y] [T1Space Y] {e : Y → X} (he : IsOpenEmbedding e)
    {U : I → Set Y} (hl : ∀ i, IsLindelof (U i))
    (thin : ∀ B : Set I, #B ≤ ℵ₁ → ∀ S : Set Idx, IsStationary S →
      ∀ y : Idx → Y, InjOn y S → (∀ a ∈ S, y a ∈ part U B) →
      (∀ i ∈ B, {a ∈ S | y a ∈ U i}.Countable) →
      ∃ E ⊆ S, IsStationary E ∧ ∀ x ∈ part U B, ∃ V : Set Y,
        IsOpen V ∧ x ∈ V ∧ {a ∈ E | y a ∈ V}.Finite) :
    Selection U := by
  classical
  intro B hb S hS y hy hmem hcnt Z hz
  obtain ⟨E, hes, hE, hfin⟩ := thin B hb S hS y hy hmem hcnt
  let d := e ∘ y
  have near (x : Y) (hx : x ∈ part U B) : ∃ O : Set X, IsOpen O ∧ e x ∈ O ∧
      ∀ b ∈ E, d b ∈ O → y b = x := by
    obtain ⟨V, hv, hxv, hf⟩ := hfin x hx
    let F := y '' {a ∈ E | y a ∈ V} \ {x}
    have hf' : IsClosed F := (hf.image y).sdiff.isClosed
    refine ⟨e '' (V \ F), he.isOpenMap _ (hv.sdiff hf'),
      mem_image_of_mem _ ⟨hxv, fun h ↦ h.2 rfl⟩, ?_⟩
    rintro b hbe ⟨t, ht, heq⟩
    obtain rfl : t = y b := he.isEmbedding.injective heq
    exact of_not_not fun hn ↦ ht.2 ⟨⟨b, ⟨hbe, ht.1⟩, rfl⟩, hn⟩
  have hi : Isolated E d := by
    intro a ha
    obtain ⟨O, hO, hx, hu⟩ := near _ (hmem a (hes ha))
    exact ⟨O, hO, hx, fun b hb' h ↦ hy (hes hb') (hes ha) (hu b hb' h)⟩
  have ht (i) (hi : i ∈ B) : (e '' U i) ∩ closure (d '' E) ⊆ d '' E := by
    rintro _ ⟨⟨x, hx, rfl⟩, hc⟩
    obtain ⟨O, hO, hox, hu⟩ := near x (mem_iUnion₂.mpr ⟨i, hi, hx⟩)
    obtain ⟨_, h, a, ha, rfl⟩ := mem_closure_iff.mp hc O hO hox
    exact ⟨a, ha, congrArg e (hu a ha h)⟩
  have : FrechetUrysohnSpace Y := he.isEmbedding.frechetUrysohnSpace
  have pick (a) : ∃ z : ℕ → Y, a ∈ S → (∀ n, z n ∈ Z a) ∧ Tendsto z atTop (𝓝 (y a)) := by
    by_cases ha : a ∈ S
    · obtain ⟨z, h⟩ := mem_closure_iff_seq_limit.mp (hz _ ha)
      exact ⟨z, fun _ ↦ h⟩
    exact ⟨fun _ ↦ y a, fun h ↦ (ha h).elim⟩
  choose z hzt using pick
  obtain ⟨C, hc, k, hk⟩ := select_terms hs hi (z := fun a ↦ e ∘ z a)
    (fun a ha ↦ (he.continuous.tendsto _).comp (hzt a (hes ha)).2)
  refine ⟨E ∩ C, inter_subset_left.trans hes, CompactHausdorff.isStationary_inter_club hE hc,
    fun a ↦ z a (k a), fun a ha ↦ (hzt a (hes ha.1)).1 _, fun i hi ↦ ?_⟩
  refine (hk _ ((hl i).image he.continuous) (ht i hi)).mono ?_
  exact fun a h ↦ ⟨h.1, mem_image_of_mem e h.2⟩

end TopologyByExample.TightReflection
