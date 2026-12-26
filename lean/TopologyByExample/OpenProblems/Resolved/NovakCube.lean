/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.NovakTightness
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Topology.ExtremallyDisconnected

/-!
# Countable rows over a cube

Suppose a subspace of βℕ meets every infinite closed set. We project a minimal
closed subset of βℕ onto a binary cube with an auxiliary sequence of coordinates.
Every projection fibre with only finitely many auxiliary coordinates specified
meets the subspace. A dense sequence in the target therefore lifts, even if we
force the bits above a variable threshold to be one. Indeed, on each fixed
coordinate the constraint eventually disappears. Minimality makes the lifted
row dense in the same closed set for every choice of thresholds.

The surjection and the spare-coordinate argument are adapted from
`TopologyByExample.Spaces.NovakTightness`.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.NovakRows

private abbrev U := Ultrafilter ℕ
private abbrev Bits := (ℕ → Bool) → Bool
private abbrev Target := Bits × (ℕ → U)

private theorem cube_map (Y : Type) [TopologicalSpace Y] [T2Space Y] [CompactSpace Y]
    [Nonempty Y] [SeparableSpace Y] :
    ∃ f : U → Y, Continuous f ∧ Function.Surjective f := by
  obtain ⟨f, ⟨hf, he⟩, -⟩ := StoneCechNaturals.existsUnique_continuous_comp_pure_eq
    (denseSeq Y)
  refine ⟨f, hf, fun x ↦ ?_⟩
  have hx := denseRange_denseSeq Y x
  rw [← he] at hx
  exact closure_minimal (range_comp_subset_range _ _) (isCompact_range hf).isClosed hx

private theorem lift_point {S : Set U}
    (hS : ∀ L : Set U, IsClosed L → L.Infinite → ∃ x ∈ S, x ∈ L)
    {f : U → Target} (hf : Continuous f) {K : Set U} (hk : IsClosed K)
    (ho : f '' K = univ) (b : Bits) (t : ℕ → U) (n : ℕ) :
    ∃ x : S, x.val ∈ K ∧ (f x.val).1 = b ∧ ∀ i < n, (f x.val).2 i = t i := by
  classical
  let L := K ∩ (f ⁻¹' (Prod.fst ⁻¹' {b})) ∩
    (⋂ i : ℕ, ⋂ _ : i < n, {x | (f x).2 i = t i})
  have hL : IsClosed L := (hk.inter
    (isClosed_singleton.preimage hf.fst)).inter (isClosed_iInter fun i ↦
      isClosed_iInter fun _ ↦ isClosed_eq ((continuous_apply i).comp hf.snd) continuous_const)
  have hi : L.Infinite := by
    intro h
    apply NovakAccumulation.principals_infinite
    apply (h.image (fun x ↦ (f x).2 n)).subset
    intro z _
    have hz : (b, Function.update t n z) ∈ f '' K := ho ▸ trivial
    obtain ⟨x, hx, hxz⟩ := hz
    refine ⟨x, ⟨⟨hx, congrArg Prod.fst hxz⟩, ?_⟩, ?_⟩
    · exact mem_iInter.mpr fun i ↦ mem_iInter.mpr fun hi ↦ by
        change (f x).2 i = t i
        rw [hxz]
        exact Function.update_of_ne hi.ne _ _
    · change (f x).2 n = z
      rw [hxz]
      exact Function.update_self _ _ _
  obtain ⟨x, hx, ⟨⟨hkx, he⟩, ht⟩⟩ := hS L hL hi
  exact ⟨⟨x, hx⟩, hkx, he, fun i hi ↦ mem_iInter.mp (mem_iInter.mp ht i) hi⟩

private theorem dense_lifts {f : U → Target} (hf : Continuous f) {K : Set U}
    (hk : IsClosed K)
    (hmin : ∀ L : Set K, L ≠ univ → IsClosed L → K.domRestrict f '' L ≠ univ)
    {D : Set U} (hs : D ⊆ K) (hd : Dense (f '' D)) : K ⊆ closure D := by
  let L : Set K := Subtype.val ⁻¹' closure D
  have hc : IsClosed L := isClosed_closure.preimage continuous_subtypeVal
  have he : K.domRestrict f '' L = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨x, hx, hxy⟩ := closure_minimal (image_mono (subset_closure (s := D)) :
      f '' D ⊆ f '' closure D) (isClosed_closure.isCompact.image hf).isClosed (hd y)
    exact ⟨⟨x, closure_minimal hs hk hx⟩, hx, hxy⟩
  have hL : L = univ := by
    by_contra h
    exact hmin L h hc he
  intro x hx
  exact (show (⟨x, hx⟩ : K) ∈ L from hL ▸ trivial)

/-- Every assignment of numerical thresholds on a continuum of bits gives
a countable row accumulating at one and the same zero point. -/
public theorem cube_rows {S : Set (Ultrafilter ℕ)}
    (hS : ∀ L : Set (Ultrafilter ℕ), IsClosed L → L.Infinite → ∃ x ∈ S, x ∈ L) :
    ∃ (p : S) (v : S → (ℕ → Bool) → Bool), Continuous v ∧ (∀ i, v p i = false) ∧
      ∀ g : (ℕ → Bool) → ℕ, ∃ D : Set S, D.Countable ∧ p ∈ closure D ∧
        ∀ d ∈ D, ∃ n, ∀ i, n ≤ g i → v d i = true := by
  have : SeparableSpace U := StoneCechNaturals.separableSpace
  have : SeparableSpace Bits :=
    Solutions.CompactAbelian.separableSpace_pi_of_injective id Function.injective_id
  obtain ⟨f, hf, hs⟩ := cube_map Target
  obtain ⟨K, hK, ho, hmin⟩ := exists_compact_surjective_zorn_subset hf hs
  have hk : IsClosed K := (isCompact_iff_compactSpace.mpr hK).isClosed
  obtain ⟨p, hp, hp0, -⟩ := lift_point hS hf hk ho (fun _ ↦ false) pure 0
  refine ⟨p, fun x ↦ (f x.val).1, hf.fst.comp continuous_subtypeVal,
    fun i ↦ congrFun hp0 i, ?_⟩
  intro g
  obtain ⟨d, hd⟩ := exists_dense_seq Target
  let b (j n : ℕ) : Bits := fun i ↦ if n ≤ g i then true else (d j).1 i
  choose x hx he ht using fun j n ↦ lift_point hS hf hk ho (b j n) (d j).2 n
  let D : Set S := range (fun z : ℕ × ℕ ↦ x z.1 z.2)
  refine ⟨D, countable_range _, ?_, ?_⟩
  · rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
    change p.val ∈ closure (Subtype.val '' D)
    refine dense_lifts hf hk hmin ?_ ?_ hp
    · rintro _ ⟨_, ⟨⟨j, n⟩, rfl⟩, rfl⟩
      exact hx j n
    · have lim (j : ℕ) : Tendsto (fun n ↦ f (x j n).val) atTop (𝓝 (d j)) := by
        rw [nhds_prod_eq, tendsto_prod_iff']
        constructor
        · apply tendsto_pi_nhds.mpr
          intro i
          apply tendsto_const_nhds.congr'
          filter_upwards [eventually_gt_atTop (g i)] with n hn
          rw [he]
          exact (ite_eq_right hn.not_ge).symm
        · apply tendsto_pi_nhds.mpr
          intro i
          apply tendsto_const_nhds.congr'
          filter_upwards [eventually_gt_atTop i] with n hn
          exact (ht j n i hn).symm
      intro y
      refine closure_minimal ?_ isClosed_closure (hd y)
      rintro _ ⟨j, rfl⟩
      refine mem_closure_of_tendsto (lim j) (Eventually.of_forall fun n ↦ ?_)
      exact ⟨_, ⟨x j n, ⟨(j, n), rfl⟩, rfl⟩, rfl⟩
  · rintro _ ⟨⟨j, n⟩, rfl⟩
    refine ⟨n, fun i hi ↦ ?_⟩
    change (f (x j n).val).1 i = true
    rw [he]
    exact ite_eq_left hi

end TopologyByExample.OpenProblems.Resolved.NovakRows
