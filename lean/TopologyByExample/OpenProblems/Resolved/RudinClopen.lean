/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RudinFusion

/-!
# Clopen sets of Rudin's Dowker space and its points of cofinality `ω₁`

Let `R` be Rudin's Dowker space and `T` its subspace of points all of whose coordinates have
cofinality `ω₁`. The subspace is dense. If `C` is a clopen subset of `R` and `C ∩ T` is covered by
countably many open subsets `G n` of `T`, then `C` is covered by clopen subsets `E n` of `R` with
`E n ∩ T ⊆ G n`. The proof uses the open partitions of the realcompactification of `R`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Resolved.RudinFusion

open RudinDowker RudinRealcompactification

/-- Each point of the realcompactification has a neighbourhood whose trace is contained in a given
clopen set or in its complement. -/
theorem exists_trace_subset {C : Set RudinDowker.Space} (hC : IsClopen C)
    (p : RudinRealcompactification.Space) :
    ∃ U, IsOpen U ∧ p ∈ U ∧ (inclusion ⁻¹' U ⊆ C ∨ inclusion ⁻¹' U ⊆ Cᶜ) := by
  obtain ⟨l, hl, hfree⟩ := exists_pair_free_cone p.coord p.cofinalities
    (fun a b => a ∈ C ∧ b ∉ C) (by
      intro x
      by_cases hx : x ∈ C
      · exact ⟨C, hC.isOpen, hx, fun a _ b hb h => h.2 hb⟩
      · exact ⟨Cᶜ, hC.compl.isOpen, hx, fun a ha b _ h => ha h.1⟩)
  refine ⟨_, RudinRealcompactification.isOpen_box l p.coord, fun n => ⟨hl n, le_rfl⟩, ?_⟩
  by_contra! h
  obtain ⟨⟨b, hb, hbC⟩, ⟨a, ha, haC⟩⟩ := And.imp not_subset.mp not_subset.mp h
  exact hfree a b (fun n => (ha n).2) (fun n => (hb n).2) (fun n => (ha n).1) (fun n => (hb n).1)
    ⟨notMem_compl_iff.mp haC, hbC⟩

/-- The points of cofinality `ω₁` as points of Rudin's space. -/
noncomputable def toRudin (t : smallPoints) : RudinDowker.Space :=
  (smallPoints_subset_range t.property).choose

/-- The map to Rudin's space is the identity on coordinates. -/
theorem inclusion_toRudin (t : smallPoints) : inclusion (toRudin t) = t.val :=
  (smallPoints_subset_range t.property).choose_spec

/-- The map to Rudin's space is continuous. -/
theorem continuous_toRudin : Continuous toRudin := by
  refine isEmbedding_inclusion.isInducing.continuous_iff.mpr ?_
  exact continuous_subtypeVal.congr fun t => (inclusion_toRudin t).symm

/-- The points of cofinality `ω₁` are dense in the realcompactification. -/
theorem dense_smallPoints : Dense smallPoints := by
  refine dense_iff_inter_open.mpr fun U hU ⟨p, hp⟩ => ?_
  obtain ⟨g, hg, hgU⟩ := RudinRealcompactification.exists_box_self_subset hU hp
  let b : ℕ → Ordinal.{0} := fun n => ordinal (g n) + ω₁
  have hb (n : ℕ) : b n ≤ ordinal (p.coord n) :=
    add_omegaOne_le_of_uncountable_cofinality (ordinal_lt_ordinal.2 (hg n).1) (p.cofinalities n)
  have hbc (n : ℕ) : (b n).cof = Cardinal.aleph ((0 : ℕ) + 1) := by
    simp only [b, Ordinal.cof_add _ (Ordinal.omega_pos _).ne', Cardinal.cof_omega_one,
      Nat.cast_zero, zero_add]
  let q : RudinRealcompactification.Space :=
    ⟨fun n => coordinate n (b n) ((hb n).trans (ordinal_le _)), fun n => by
      rw [ordinal_coordinate, hbc n]
      exact Cardinal.aleph0_lt_aleph.2 (by positivity)⟩
  refine ⟨q, hgU fun n => ⟨?_, ?_⟩, mem_smallPoints.mpr fun n => ?_⟩
  · rw [← ordinal_lt_ordinal]
    simp only [q, ordinal_coordinate]
    exact lt_add_of_pos_right _ (Ordinal.omega_pos _)
  · rw [← ordinal_le_ordinal]
    simp only [q, ordinal_coordinate]
    exact hb n
  · simp only [q, ordinal_coordinate]
    exact hbc n

/-- The points of cofinality `ω₁` are dense in Rudin's space. -/
theorem denseRange_toRudin : DenseRange toRudin := by
  refine dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ => ?_
  obtain ⟨V, hV, rfl⟩ := isEmbedding_inclusion.isInducing.isOpen_iff.mp hU
  obtain ⟨q, hqV, hq⟩ := dense_smallPoints.inter_open_nonempty V hV ⟨_, hx⟩
  refine ⟨toRudin ⟨q, hq⟩, ?_, mem_range_self _⟩
  change RudinRealcompactification.inclusion _ ∈ V
  rwa [inclusion_toRudin]

/-- A countable open cover of the trace of a clopen set is refined by clopen sets of the whole
space. -/
theorem exists_clopen_cover {C : Set RudinDowker.Space} (hC : IsClopen C)
    (G : ℕ → Set smallPoints) (hG : ∀ n, IsOpen (G n)) (hCG : toRudin ⁻¹' C ⊆ ⋃ n, G n) :
    ∃ E : ℕ → Set RudinDowker.Space, (∀ n, IsClopen (E n)) ∧ C ⊆ ⋃ n, E n ∧
      ∀ n, toRudin ⁻¹' E n ⊆ G n := by
  let F (n : ℕ) : Set RudinRealcompactification.Space := Subtype.val '' (G n)ᶜ
  have hF (n : ℕ) (t : smallPoints) (ht : t.val ∈ closure (F n)) : t ∉ G n := by
    have h1 : t ∈ closure ((G n)ᶜ) := closure_subtype.mpr ht
    rwa [(hG n).isClosed_compl.closure_eq] at h1
  let W : Option ℕ → Set RudinRealcompactification.Space
    | none => (closure (inclusion '' C))ᶜ
    | some n => (closure (F n))ᶜ
  have hW : ∀ i, IsOpen (W i) := by
    rintro (_ | n)
    · exact isClosed_closure.isOpen_compl
    · exact isClosed_closure.isOpen_compl
  have hcover : ∀ p, ∃ i, p ∈ W i := by
    intro p
    by_contra! h
    obtain ⟨U, hU, hpU, hUC⟩ := exists_trace_subset hC p
    have h1 : p ∈ closure (inclusion '' C) := notMem_compl_iff.mp (h none)
    have h2 : inclusion ⁻¹' U ⊆ C := by
      refine hUC.resolve_right fun h2 => ?_
      obtain ⟨_, hy, x, hx, rfl⟩ := mem_closure_iff.mp h1 U hU hpU
      exact h2 hy hx
    obtain ⟨r, hrU, hr, hrF⟩ := exists_mem_iInter_closure F
      (fun n => by rintro _ ⟨t, -, rfl⟩; exact t.property) p
      (fun n => notMem_compl_iff.mp (h (some n))) U hU hpU
    have h3 : toRudin ⟨r, hr⟩ ∈ C := h2 (by
      change RudinRealcompactification.inclusion _ ∈ U
      rwa [inclusion_toRudin])
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hCG h3)
    exact hF n ⟨r, hr⟩ (hrF n) hn
  obtain ⟨P, hP⟩ := exists_open_partition_refinement W hcover hW
  let E' (n : ℕ) : Set RudinRealcompactification.Space := {x | P.cell x ⊆ W (some n)}
  have hcell {x y : RudinRealcompactification.Space} (h : y ∈ P.cell x) :
      P.cell y = P.cell x := by
    rcases P.eq_or_disjoint y x with h1 | h1
    · exact h1
    · exact absurd h (disjoint_left.mp h1 (P.mem y))
  have hE' (n : ℕ) : IsClopen (E' n) := by
    constructor
    · refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx => ?_)
      refine mem_of_superset ((P.isOpen x).mem_nhds (P.mem x)) fun y hy hyE => hx ?_
      change P.cell x ⊆ _
      rw [← hcell hy]
      exact hyE
    · refine isOpen_iff_mem_nhds.mpr fun x hx => ?_
      refine mem_of_superset ((P.isOpen x).mem_nhds (P.mem x)) fun y hy => ?_
      change P.cell y ⊆ _
      rw [hcell hy]
      exact hx
  refine ⟨fun n => inclusion ⁻¹' E' n,
    fun n => (hE' n).preimage isEmbedding_inclusion.continuous, fun x hx => ?_, fun n t ht => ?_⟩
  · obtain ⟨i, hi⟩ := hP (inclusion x)
    cases i with
    | none => exact absurd (subset_closure (mem_image_of_mem _ hx)) (hi (P.mem _))
    | some n => exact mem_iUnion.mpr ⟨n, hi⟩
  · have h1 : inclusion (toRudin t) ∈ W (some n) := ht (P.mem _)
    rw [inclusion_toRudin] at h1
    by_contra h2
    exact h1 (subset_closure ⟨t, h2, rfl⟩)

end TopologyByExample.OpenProblems.Resolved.RudinFusion
