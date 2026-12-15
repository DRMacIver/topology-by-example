/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# A hereditarily separable, sequentially discrete refinement of the real line

The space `TopologyByExample.SeqReal`.

Refine the euclidean topology of `ℝ` by declaring open every set `U \ F` with `U` euclidean open and
`F` an arbitrary set whose euclidean closure is countable (for instance any subset of a
convergent sequence together with its limit). Then:

* every set with countable euclidean closure is closed, so a convergent sequence, whose values
  other than its limit form such a set, eventually equals its limit;
* an infinite compact set would contain an injective euclidean-convergent sequence, whose values
  other than the euclidean limit form an infinite closed discrete subset; so compact sets are
  finite and the uncountable space is not σ-compact;
* every subspace `S` is separable: take a countable euclidean-dense subset of `S` together with
  the countable traces `S ∩ (p, q)` for rational `p < q`. If a neighbourhood `(p, q) \ F` of a
  point of `S` missed this set, `S ∩ (p, q)` would be uncountable and contained in the euclidean
  closure of `F`, which is countable.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The real line with the refined topology. -/
def SeqReal : Type := ℝ

namespace SeqReal

/-- The underlying real number. -/
def toR : SeqReal → ℝ := id

theorem toR_injective : Function.Injective toR := fun _ _ h ↦ h

/-- Open sets: around each point, a euclidean open set minus a set with countable closure. -/
instance : TopologicalSpace SeqReal where
  IsOpen O := ∀ x ∈ O, ∃ U F : Set ℝ, IsOpen U ∧ (closure F).Countable ∧ toR x ∈ U ∧
    toR x ∉ F ∧ ∀ y, toR y ∈ U → toR y ∉ F → y ∈ O
  isOpen_univ x _ := ⟨univ, ∅, isOpen_univ, by simp, mem_univ _, notMem_empty _,
    fun y _ _ ↦ mem_univ y⟩
  isOpen_inter s t hs ht x hx := by
    obtain ⟨U, F, hU, hF, hxU, hxF, hs'⟩ := hs x hx.1
    obtain ⟨V, G, hV, hG, hxV, hxG, ht'⟩ := ht x hx.2
    refine ⟨U ∩ V, F ∪ G, hU.inter hV, by rw [closure_union]; exact hF.union hG, ⟨hxU, hxV⟩,
      fun h ↦ h.elim hxF hxG, fun y hy hy' ↦ ⟨hs' y hy.1 fun h ↦ hy' (Or.inl h),
        ht' y hy.2 fun h ↦ hy' (Or.inr h)⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨t, htS, hxt⟩ := hx
    obtain ⟨U, F, hU, hF, hxU, hxF, ht'⟩ := hS t htS x hxt
    exact ⟨U, F, hU, hF, hxU, hxF, fun y hy hy' ↦ ⟨t, htS, ht' y hy hy'⟩⟩

theorem continuous_toR : Continuous toR := by
  refine continuous_def.2 fun U hU x hx ↦ ⟨U, ∅, hU, by simp, hx, notMem_empty _,
    fun y hy _ ↦ hy⟩

/-- A set whose image has countable euclidean closure is closed. -/
theorem isClosed_of_countable_closure {H : Set SeqReal} (hH : (closure (toR '' H)).Countable) :
    IsClosed H := by
  refine ⟨fun x hx ↦ ⟨univ, toR '' H, isOpen_univ, hH, mem_univ _, ?_, fun y _ hy ↦ ?_⟩⟩
  · rintro ⟨z, hz, hzx⟩
    exact hx (toR_injective hzx ▸ hz)
  · exact fun h ↦ hy ⟨y, h, rfl⟩

/-- The values of a euclidean-convergent sequence have countable euclidean closure. -/
theorem countable_closure_range {w : ℕ → ℝ} {a : ℝ} (hw : Tendsto w atTop (𝓝 a)) :
    (closure (range w)).Countable :=
  ((countable_range w).insert a).mono
    (closure_minimal (subset_insert _ _) hw.isCompact_insert_range.isClosed)

theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace SeqReal := by
  refine ⟨fun u x hu ↦ ?_⟩
  let H : Set SeqReal := {y | y ∈ range u ∧ y ≠ x}
  have hH : IsClosed H := isClosed_of_countable_closure ((countable_closure_range
    ((continuous_toR.tendsto x).comp hu)).mono (closure_mono ?_))
  · filter_upwards [hu (hH.isOpen_compl.mem_nhds fun h ↦ h.2 rfl)] with n hn
    by_contra h
    exact hn ⟨⟨n, rfl⟩, h⟩
  · rintro _ ⟨y, ⟨⟨n, rfl⟩, -⟩, rfl⟩
    exact ⟨n, rfl⟩

/-- Every compact subset is finite. -/
theorem finite_of_isCompact {K : Set SeqReal} (hK : IsCompact K) : K.Finite := by
  by_contra hinf
  let v : ℕ → SeqReal := fun n ↦ (Set.Infinite.natEmbedding K hinf n)
  have hvK : ∀ n, v n ∈ K := fun n ↦ (Set.Infinite.natEmbedding K hinf n).property
  have hv : Function.Injective v := fun m n h ↦
    (Set.Infinite.natEmbedding K hinf).injective (Subtype.ext h)
  obtain ⟨a, -, φ, hφ, ha⟩ := (hK.image continuous_toR).tendsto_subseq
    (x := fun n ↦ toR (v n)) fun n ↦ ⟨v n, hvK n, rfl⟩
  let G : Set SeqReal := {y | y ∈ range (v ∘ φ) ∧ toR y ≠ a}
  have hclosed : ∀ H ⊆ G, IsClosed H := fun H hHG ↦ isClosed_of_countable_closure
    ((countable_closure_range ha).mono (closure_mono fun _ ⟨y, hy, hyr⟩ ↦ by
      obtain ⟨⟨n, rfl⟩, -⟩ := hHG hy
      exact ⟨n, hyr⟩))
  have hGK : G ⊆ K := fun _ ⟨⟨n, hn⟩, _⟩ ↦ hn ▸ hvK (φ n)
  have hGc : IsCompact G := hK.of_isClosed_subset (hclosed G subset_rfl) hGK
  have hGfin : G.Finite := by
    obtain ⟨t, ht⟩ := hGc.elim_finite_subcover (fun g : G ↦ (G \ {(g : SeqReal)})ᶜ)
      (fun g ↦ (hclosed _ sdiff_subset).isOpen_compl) fun y hy ↦
        mem_iUnion.2 ⟨⟨y, hy⟩, fun h ↦ h.2 rfl⟩
    refine (t.finite_toSet.image Subtype.val).subset fun y hy ↦ ?_
    obtain ⟨g, hg, hyg⟩ := mem_iUnion₂.1 (ht hy)
    have : y = g := by
      by_contra h
      exact hyg ⟨hy, h⟩
    exact ⟨g, hg, this.symm⟩
  have hGinf : G.Infinite := by
    have hrange : (range (v ∘ φ)).Infinite :=
      infinite_range_of_injective (hv.comp hφ.injective)
    have : range (v ∘ φ) ⊆ G ∪ {y | toR y = a} := fun y hy ↦ by
      by_cases h : toR y = a
      · exact Or.inr h
      · exact Or.inl ⟨hy, h⟩
    have hsub : {y : SeqReal | toR y = a}.Subsingleton := fun y hy z hz ↦
      toR_injective (hy.trans hz.symm)
    exact fun hfin ↦ hrange ((hfin.union hsub.finite).subset this)
  exact hGinf hGfin

theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace SeqReal := by
  intro h
  apply Cardinal.not_countable_real
  have : (⋃ n, compactCovering SeqReal n).Countable :=
    countable_iUnion fun n ↦ (finite_of_isCompact (isCompact_compactCovering SeqReal n)).countable
  rw [iUnion_compactCovering] at this
  exact this

theorem not_countable : ¬ Countable SeqReal := by
  intro h
  exact Cardinal.not_countable_real (@countable_univ ℝ h)

theorem hereditarilySeparableSpace : HereditarilySeparableSpace SeqReal := by
  refine ⟨fun S ↦ ?_⟩
  let S' : Set ℝ := toR '' S
  obtain ⟨D₀, hD₀S, hD₀c, hD₀d⟩ :=
    (TopologicalSpace.IsSeparable.of_separableSpace S').exists_countable_dense_subset
  let J : Set (ℚ × ℚ) := {p | (S' ∩ Ioo (p.1 : ℝ) p.2).Countable}
  let D : Set ℝ := D₀ ∪ ⋃ p ∈ J, S' ∩ Ioo (p.1 : ℝ) p.2
  have hDc : D.Countable := hD₀c.union ((countable_univ.mono (subset_univ J)).biUnion fun p hp ↦ hp)
  have hDS : D ⊆ S' := union_subset hD₀S (iUnion₂_subset fun _ _ ↦ inter_subset_left)
  refine ⟨⟨{s : S | toR s ∈ D}, ?_, ?_⟩⟩
  · have : {s : S | toR s ∈ D} ⊆ (fun s : S ↦ toR s) ⁻¹' D := fun _ h ↦ h
    exact (hDc.preimage (toR_injective.comp Subtype.val_injective)).mono this
  · rw [dense_iff_inter_open]
    rintro W hW ⟨s, hsW⟩
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hW
    obtain ⟨U, F, hU, hF, hsU, hsF, hO'⟩ := hO s hsW
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU _ hsU
    obtain ⟨p, hp₁, hp₂⟩ := exists_rat_btwn (show toR s - ε < toR s by linarith)
    obtain ⟨q, hq₁, hq₂⟩ := exists_rat_btwn (show toR s < toR s + ε by linarith)
    have hI : Ioo (p : ℝ) q ⊆ U := fun r hr ↦ hball (by
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith [hr.1, hr.2])
    have hsI : toR s ∈ Ioo (p : ℝ) q := ⟨hp₂, hq₁⟩
    by_cases hJ : (p, q) ∈ J
    · refine ⟨s, hsW, Or.inr (mem_biUnion hJ ⟨⟨s, s.property, rfl⟩, hsI⟩)⟩
    · have hnot : ¬ (D₀ ∩ Ioo (p : ℝ) q ⊆ F) := by
        intro hsub
        apply hJ
        refine (hF.mono (closure_mono hsub)).mono fun r ⟨hrS, hrI⟩ ↦ ?_
        have hr := hD₀d hrS
        rw [mem_closure_iff_nhds] at hr ⊢
        intro N hN
        obtain ⟨d, hdN, hdD⟩ := hr (N ∩ Ioo (p : ℝ) q)
          (inter_mem hN (isOpen_Ioo.mem_nhds hrI))
        exact ⟨d, hdN.1, hdD, hdN.2⟩
      obtain ⟨d, ⟨hdD, hdI⟩, hdF⟩ := not_subset.1 hnot
      obtain ⟨t, htS, rfl⟩ := hD₀S hdD
      exact ⟨⟨t, htS⟩, hO' t (hI hdI) hdF, Or.inl hdD⟩

end SeqReal

end TopologyByExample
