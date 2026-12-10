/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2703.Fusion
public import TopologyByExample.OpenProblems.Solutions.TbeOp2703.SumMetric

/-!
# The Vietoris hyperspace of the metric sum is Baire

Let `e k : X k → Y` (for `k` in a finite type) be continuous, injective, open and closed maps
with pairwise disjoint ranges, and let `M ⊆ Y` be a finite set of isolated points outside these
ranges. Then `F ↦ ⋃ k, e k '' F k ∪ M` is a continuous open map from the product of the Vietoris
hyperspaces of the `X k` to the Vietoris hyperspace of `Y` (`continuous_chart`, `isOpenMap_chart`).

Every nonempty Vietoris open subset of the hyperspace of the metric sum `Whole` meets the range of
such a chart: a finite set of witnesses lies in finitely many blocks and finitely many isolated
points. The product of finitely many block hyperspaces is Baire (`baireSpace_blocks`), so the
Vietoris hyperspace of `Whole` is Baire (`baireSpace_vietoris_whole`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2703

open Set Function Topology WijsmanBaire

noncomputable section

/-- A space is a Baire space if every nonempty open set meets the range of a continuous open
map from a Baire space. -/
theorem baireSpace_of_local {T : Type*} [TopologicalSpace T]
    (h : ∀ V : Set T, IsOpen V → V.Nonempty → ∃ (Z : Type) (_ : TopologicalSpace Z)
      (_ : BaireSpace Z) (g : Z → T), Continuous g ∧ IsOpenMap g ∧ (range g ∩ V).Nonempty) :
    BaireSpace T := by
  refine ⟨fun G hGo hGd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro V hVo hVne
  obtain ⟨Z, _, _, g, hgc, hgo, _, ⟨z, rfl⟩, hz⟩ := h V hVo hVne
  have hd : ∀ n, Dense (g ⁻¹' G n) := by
    intro n
    rw [dense_iff_inter_open]
    intro U hUo hUne
    obtain ⟨_, ⟨u, hu, rfl⟩, hG⟩ :=
      (hGd n).inter_open_nonempty _ (hgo U hUo) (hUne.image g)
    exact ⟨u, hu, hG⟩
  obtain ⟨w, hwV, hwG⟩ := (dense_iInter_of_isOpen_nat
    (fun n ↦ (hGo n).preimage hgc) hd).inter_open_nonempty _ (hVo.preimage hgc) ⟨z, hz⟩
  exact ⟨g w, hwV, by simpa using hwG⟩

section Chart

variable {Y : Type*} [TopologicalSpace Y] [T1Space Y] {ι : Type} [Finite ι]
  {X : ι → Type*} [∀ k, TopologicalSpace (X k)] (e : ∀ k, X k → Y) (M : Set Y)

/-- The union of the images of closed sets in finitely many pieces, together with `M`. -/
@[expose] def chart (hcl : ∀ k, IsClosedMap (e k)) (hM : M.Finite) (hne : Nonempty ι ∨ M.Nonempty)
    (F : ∀ k, VietorisHyperspace (X k)) : VietorisHyperspace Y :=
  ⟨(⋃ k, e k '' (F k).val) ∪ M,
    (isClosed_iUnion_of_finite fun k ↦ hcl k _ (F k).property.1).union hM.isClosed, by
      rcases hne with hι | hM
      · obtain ⟨k⟩ := hι
        exact ((F k).property.2.image (e k)).mono (subset_union_left.trans' (subset_iUnion
          (fun k ↦ e k '' (F k).val) k))
      · exact hM.mono subset_union_right⟩

variable {e M}

theorem chart_val (hcl : ∀ k, IsClosedMap (e k)) (hM : M.Finite)
    (hne : Nonempty ι ∨ M.Nonempty) (F : ∀ k, VietorisHyperspace (X k)) :
    (chart e M hcl hM hne F).val = (⋃ k, e k '' (F k).val) ∪ M := rfl

theorem continuous_chart (hc : ∀ k, Continuous (e k)) (hcl : ∀ k, IsClosedMap (e k))
    (hM : M.Finite) (hne : Nonempty ι ∨ M.Nonempty) : Continuous (chart e M hcl hM hne) := by
  refine continuous_generateFrom_iff.2 ?_
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · have eq : chart e M hcl hM hne ⁻¹' {A | A.val ⊆ U} =
        {_F | M ⊆ U} ∩ ⋂ k, (fun F : ∀ k, VietorisHyperspace (X k) ↦ F k) ⁻¹'
          {A | A.val ⊆ e k ⁻¹' U} := by
      ext F
      simp only [mem_preimage, mem_ofPred_eq, chart_val, union_subset_iff, iUnion_subset_iff,
        image_subset_iff, mem_inter_iff, mem_iInter]
      exact and_comm
    rw [eq]
    exact isOpen_const.inter (isOpen_iInter_of_finite fun k ↦
      (isOpen_upper (hU.preimage (hc k))).preimage (continuous_apply k))
  · have eq : chart e M hcl hM hne ⁻¹' {A | (A.val ∩ U).Nonempty} =
        {_F | (M ∩ U).Nonempty} ∪ ⋃ k, (fun F : ∀ k, VietorisHyperspace (X k) ↦ F k) ⁻¹'
          {A | (A.val ∩ e k ⁻¹' U).Nonempty} := by
      ext F
      simp only [mem_preimage, mem_ofPred_eq, chart_val, union_inter_distrib_right, iUnion_inter,
        union_nonempty, nonempty_iUnion, mem_union, mem_iUnion, ← image_inter_preimage,
        image_nonempty]
      exact or_comm
    rw [eq]
    exact isOpen_const.union (isOpen_iUnion fun k ↦
      (isOpen_lower (hU.preimage (hc k))).preimage (continuous_apply k))

theorem isOpenMap_chart (hc : ∀ k, Continuous (e k)) (hinj : ∀ k, Injective (e k))
    (ho : ∀ k, IsOpenMap (e k)) (hcl : ∀ k, IsClosedMap (e k))
    (hd : Pairwise fun j k ↦ Disjoint (range (e j)) (range (e k)))
    (hM : M.Finite) (hMo : ∀ m ∈ M, IsOpen ({m} : Set Y)) (hMd : ∀ k, Disjoint M (range (e k)))
    (hne : Nonempty ι ∨ M.Nonempty) : IsOpenMap (chart e M hcl hM hne) := by
  intro W hW
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨F, hF, rfl⟩
  obtain ⟨u, hu, hsub⟩ := isOpen_pi_iff'.mp hW F hF
  choose U₀ 𝒱 hU₀ hFU hfin hV hin using fun k ↦ exists_basic_nhd (hu k).1 (hu k).2
  let O : Set Y := (⋃ k, e k '' U₀ k) ∪ M
  have hMopen : IsOpen M := by
    rw [← biUnion_of_singleton M]
    exact isOpen_biUnion hMo
  have hO : IsOpen O := (isOpen_iUnion fun k ↦ ho k _ (hU₀ k)).union hMopen
  let 𝒩 : Set (VietorisHyperspace Y) := {B | B.val ⊆ O} ∩
    (⋂ k, {B | (B.val ∩ range (e k)).Nonempty}) ∩
    (⋂ k, ⋂ V ∈ 𝒱 k, {B | (B.val ∩ e k '' V).Nonempty}) ∩
    ⋂ m ∈ M, {B | (B.val ∩ {m}).Nonempty}
  have h𝒩 : IsOpen 𝒩 := by
    refine (((isOpen_upper hO).inter (isOpen_iInter_of_finite fun k ↦
      isOpen_lower (by rw [← image_univ]; exact ho k _ isOpen_univ))).inter
      (isOpen_iInter_of_finite fun k ↦ (hfin k).isOpen_biInter fun V hV' ↦
        isOpen_lower (ho k _ (hV k V hV').1))).inter
      (hM.isOpen_biInter fun m hm ↦ isOpen_lower (hMo m hm))
  refine Filter.mem_of_superset (h𝒩.mem_nhds ?_) ?_
  · refine ⟨⟨⟨?_, mem_iInter.mpr fun k ↦ ?_⟩, mem_iInter.mpr fun k ↦ mem_iInter₂.mpr
      fun V hV' ↦ ?_⟩, mem_iInter₂.mpr fun m hm ↦ ⟨m, subset_union_right hm, rfl⟩⟩
    · change (chart e M hcl hM hne F).val ⊆ O
      rw [chart_val]
      exact union_subset_union (iUnion_mono fun k ↦ image_mono (hFU k)) le_rfl
    · obtain ⟨x, hx⟩ := (F k).property.2
      exact ⟨e k x, subset_union_left (mem_iUnion_of_mem k ⟨x, hx, rfl⟩), x, rfl⟩
    · obtain ⟨x, hx, hxV⟩ := (hV k V hV').2
      exact ⟨e k x, subset_union_left (mem_iUnion_of_mem k ⟨x, hx, rfl⟩), x, hxV, rfl⟩
  · rintro B ⟨⟨⟨hBO, hBr⟩, hBV⟩, hBM⟩
    have hBr' (k : ι) : (e k ⁻¹' B.val).Nonempty := by
      obtain ⟨_, hy, x, rfl⟩ := mem_iInter.mp hBr k
      exact ⟨x, hy⟩
    let F' : ∀ k, VietorisHyperspace (X k) := fun k ↦
      ⟨e k ⁻¹' B.val, B.property.1.preimage (hc k), hBr' k⟩
    refine ⟨F', hsub fun k _ ↦ hin k (F' k) ?_ fun V hV' ↦ ?_, ?_⟩
    · intro x hx
      rcases hBO hx with hx | hx
      · obtain ⟨j, y, hy, hyx⟩ := mem_iUnion.mp hx
        by_cases hjk : j = k
        · subst hjk
          exact hinj j hyx ▸ hy
        · exact absurd (⟨y, hyx⟩ : e k x ∈ range (e j))
            (disjoint_left.mp (hd hjk) |> fun h hh ↦ h hh ⟨x, rfl⟩)
      · exact absurd ⟨x, rfl⟩ (disjoint_left.mp (hMd k) hx)
    · obtain ⟨_, hy, x, hxV, rfl⟩ := mem_iInter₂.mp (mem_iInter.mp hBV k) V hV'
      exact ⟨x, hy, hxV⟩
    · apply Subtype.ext
      rw [chart_val]
      apply Subset.antisymm
      · refine union_subset (iUnion_subset fun k ↦ image_preimage_subset _ _) fun m hm ↦ ?_
        obtain ⟨_, hy, rfl⟩ := mem_iInter₂.mp hBM m hm
        exact hy
      · intro y hy
        rcases hBO hy with hy' | hy'
        · obtain ⟨k, x, -, rfl⟩ := mem_iUnion.mp hy'
          exact subset_union_left (mem_iUnion_of_mem k ⟨x, hy, rfl⟩)
        · exact subset_union_right hy'

end Chart

/-! ### The metric sum -/

/-- The inclusion of a component into the sum is a closed map. -/
theorem isClosedMap_inc (i : ℕ) : IsClosedMap (inc i) := by
  intro C hC
  apply closed_of_traces
  intro j
  by_cases hji : j = i
  · subst hji
    have : inc j ⁻¹' (inc j '' C) = C := (sigma_mk_injective).preimage_image C
    rw [this]
    exact hC
  · have : inc j ⁻¹' (inc i '' C) = ∅ := by
      ext x
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro y _ h
      exact hji (congrArg Sigma.fst h).symm
    rw [this]
    exact isClosed_empty

/-- A block point of the sum. -/
def blockIncl (i : ℕ) (x : Block i) : Whole := inc i (auxIncl x)

theorem continuous_blockIncl (i : ℕ) : Continuous (blockIncl i) :=
  (inc_openEmbedding i).continuous.comp continuous_auxIncl

theorem injective_blockIncl (i : ℕ) : Injective (blockIncl i) :=
  (inc_openEmbedding i).injective.comp auxIncl_injective

theorem isOpenMap_blockIncl (i : ℕ) : IsOpenMap (blockIncl i) :=
  (inc_openEmbedding i).isOpenMap.comp isOpenMap_auxIncl

theorem isClosedMap_blockIncl (i : ℕ) : IsClosedMap (blockIncl i) :=
  (isClosedMap_inc i).comp fun _ hF ↦ isClosed_image_auxIncl hF

/-- The Vietoris hyperspace of the metric sum is a Baire space. -/
theorem baireSpace_vietoris_whole : BaireSpace (VietorisHyperspace Whole) := by
  classical
  refine baireSpace_of_local fun V hV ⟨A, hA⟩ ↦ ?_
  obtain ⟨U₀, 𝒱, -, hAU, hfin, h𝒱, hin⟩ := exists_basic_nhd hV hA
  have := hfin.to_subtype
  choose w hwA hwV using fun V : ↥𝒱 ↦ (h𝒱 V.val V.property).2
  obtain ⟨w₀, hw₀⟩ := A.property.2
  let Wt : Set Whole := insert w₀ (range w)
  have hWt : Wt.Finite := (finite_range w).insert w₀
  have hWtA : Wt ⊆ A.val := insert_subset hw₀ (range_subset_iff.mpr hwA)
  let IsBlock (y : Whole) : Prop := y.2 ∈ range auxIncl
  let J : Set ℕ := Sigma.fst '' {y | y ∈ Wt ∧ IsBlock y}
  let M : Set Whole := {y | y ∈ Wt ∧ ¬ IsBlock y}
  have hJ : J.Finite :=
    (hWt.subset (t := {y | y ∈ Wt ∧ IsBlock y}) fun _ h ↦ h.1).image _
  have := hJ.to_subtype
  let e : ∀ k : ↥J, Block k.val → Whole := fun k ↦ blockIncl k.val
  have hM : M.Finite := hWt.subset (t := M) fun _ h ↦ h.1
  have hne : Nonempty ↥J ∨ M.Nonempty := by
    by_cases hb : IsBlock w₀
    · exact Or.inl ⟨⟨w₀.1, w₀, ⟨mem_insert _ _, hb⟩, rfl⟩⟩
    · exact Or.inr ⟨w₀, mem_insert _ _, hb⟩
  have hcl : ∀ k, IsClosedMap (e k) := fun k ↦ isClosedMap_blockIncl k.val
  have hd : Pairwise fun j k : ↥J ↦ Disjoint (range (e j)) (range (e k)) := by
    intro j k hjk
    rw [disjoint_left]
    rintro _ ⟨x, rfl⟩ ⟨y, hy⟩
    exact hjk (Subtype.ext (congrArg Sigma.fst hy).symm)
  have hMo : ∀ m ∈ M, IsOpen ({m} : Set Whole) := by
    rintro ⟨i, y⟩ hm
    rcases auxSpace_cases y with ⟨x, rfl⟩ | ⟨p, rfl⟩
    · exact absurd ⟨x, rfl⟩ hm.2
    · have : ({⟨i, auxPt p⟩} : Set Whole) = inc i '' {auxPt p} := by
        rw [image_singleton]; rfl
      rw [this]
      exact (inc_openEmbedding i).isOpenMap _ (isOpen_singleton_auxPt p)
  have hMd : ∀ k, Disjoint M (range (e k)) := by
    intro k
    rw [disjoint_left]
    rintro m hm ⟨x, rfl⟩
    exact (hm : _ ∧ _).2 ⟨x, rfl⟩
  refine ⟨∀ k : ↥J, VietorisHyperspace (Block k.val), inferInstance,
    baireSpace_blocks (fun k : ↥J ↦ k.val), chart e M hcl hM hne,
    continuous_chart (fun k ↦ continuous_blockIncl k.val) hcl hM hne,
    isOpenMap_chart (fun k ↦ continuous_blockIncl k.val) (fun k ↦ injective_blockIncl k.val)
      (fun k ↦ isOpenMap_blockIncl k.val) hcl hd hM hMo hMd hne, ?_⟩
  -- the chart of the witnesses
  have hFne (k : ↥J) : ({x | e k x ∈ Wt} : Set (Block k.val)).Nonempty := by
    rcases k with ⟨k, ⟨⟨i, y⟩, ⟨hy, ⟨x, hx⟩⟩, rfl⟩⟩
    refine ⟨x, ?_⟩
    change (⟨i, auxIncl x⟩ : Whole) ∈ Wt
    rw [hx]
    exact hy
  let F : ∀ k : ↥J, VietorisHyperspace (Block k.val) := fun k ↦
    ⟨{x | e k x ∈ Wt}, ((hWt.preimage (injective_blockIncl k.val).injOn)).isClosed, hFne k⟩
  have hval : (chart e M hcl hM hne F).val = Wt := by
    rw [chart_val]
    apply Subset.antisymm
    · exact union_subset (iUnion_subset fun k ↦ image_subset_iff.mpr fun x hx ↦ hx)
        fun m hm ↦ hm.1
    · rintro ⟨i, y⟩ hy
      by_cases hb : IsBlock ⟨i, y⟩
      · obtain ⟨x, hx⟩ := hb
        let k : ↥J := ⟨i, ⟨i, y⟩, ⟨hy, x, hx⟩, rfl⟩
        have he : e k x = ⟨i, y⟩ := by
          change (⟨i, auxIncl x⟩ : Whole) = ⟨i, y⟩
          rw [hx]
        have hxk : e k x ∈ Wt := by rw [he]; exact hy
        exact subset_union_left (mem_iUnion_of_mem k ⟨x, hxk, he⟩)
      · exact subset_union_right ⟨hy, hb⟩
  refine ⟨_, mem_range_self F, hin _ ?_ fun V' hV' ↦ ?_⟩
  · rw [hval]
    exact hWtA.trans hAU
  · rw [hval]
    exact ⟨w ⟨V', hV'⟩, mem_insert_of_mem _ (mem_range_self _), hwV ⟨V', hV'⟩⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2703
