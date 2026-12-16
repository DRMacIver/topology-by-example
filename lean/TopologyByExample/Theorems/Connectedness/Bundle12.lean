/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
public import Mathlib.Data.Nat.Factorization.Basic
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle10
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle11
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
public import TopologyByExample.Spaces.RealAndMetric.Bundle01
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle06
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.RealAndMetric.Bundle06
public import TopologyByExample.Spaces.RealAndMetric.Bundle07
public import TopologyByExample.Theorems.CompactHausdorff.Bundle08
import all TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.General.Bundle26
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
import all TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.Polish.Bundle06
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.SetTheoretic.Bundle07

/-!
# `TopologyByExample.Theorems.Connectedness.Bundle12`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.ClopenDispersionTreeDimension
section _Consolidated_001

/-!
# Finite and countable dimension of the clopen dispersion tree

`ClopenDispersionTree.Space` is covered by six zero-dimensional subspaces:
* the dispersion point `point`,
* the countable image of the glued core nodes, and
* four bulk pieces corresponding to the four zero-dimensional quadrants `(ℚ / ℝ \ ℚ)²`
  inside each seed copy (which are clopen and pairwise disjoint outside the core).

By `TopologyByExample.PolishSpaces.finiteDimensional_of_finite_zero_cover`,
`ClopenDispersionTree.Space` is finite-dimensional, and by
`TopologyByExample.PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional`
it is also countable-dimensional.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.ClopenDispersionTree

open PolishSpaces MetricAmalgam

private def realPart : Bool → Set ℝ
  | true => range ((↑) : ℚ → ℝ)
  | false => (range ((↑) : ℚ → ℝ))ᶜ

private theorem iUnion_realPart : (⋃ b : Bool, realPart b) = univ := by
  ext x
  simp only [mem_iUnion, mem_univ, iff_true]
  by_cases hx : x ∈ range ((↑) : ℚ → ℝ)
  · exact ⟨true, hx⟩
  · exact ⟨false, hx⟩

private theorem zeroDimensional_of_isInducing {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Topology.IsInducing f) [ZeroDimensionalSpace Y] :
    ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro x
  rw [hf.nhds_eq_comap]
  refine ((zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp
    (inferInstance : ZeroDimensionalSpace Y) (f x)).comap f).to_hasBasis ?_ ?_
  · rintro C ⟨hC, hfxC⟩
    exact ⟨f ⁻¹' C, ⟨hC.preimage hf.continuous, hfxC⟩, Subset.rfl⟩
  · rintro C ⟨hC, hxC⟩
    obtain ⟨U, hUo, rfl⟩ := isOpen_induced_iff.mp (hf.eq_induced ▸ hC.isOpen)
    obtain ⟨D, ⟨hD, hfxD⟩, hDU⟩ :=
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp
        (inferInstance : ZeroDimensionalSpace Y) (f x)).mem_iff.mp (hUo.mem_nhds hxC)
    exact ⟨D, ⟨hD, hfxD⟩, preimage_mono hDU⟩

private theorem zeroDimensional_realPart (b : Bool) : ZeroDimensionalSpace (realPart b) := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro x
  apply (Metric.nhds_basis_ball).to_hasBasis
  · intro ε hε
    have hdense : Dense (realPart (!b)) := by
      cases b
      · simpa [realPart, DenseRange] using (Rat.denseRange_cast (𝕜 := ℝ))
      · simpa [realPart] using (countable_range ((↑) : ℚ → ℝ)).dense_compl (𝕜 := ℝ)
    obtain ⟨a, ha_mem, ha_lt, ha_gt⟩ := hdense.exists_between (sub_lt_self x.val hε)
    obtain ⟨c, hc_mem, hc_gt, hc_lt⟩ := hdense.exists_between (lt_add_of_pos_right x.val hε)
    have hnot_a : a ∉ realPart b := by
      cases b <;> simpa [realPart] using ha_mem
    have hnot_c : c ∉ realPart b := by
      cases b <;> simpa [realPart] using hc_mem
    let W : Set (realPart b) := Subtype.val ⁻¹' Ioo a c
    have hWopen : IsOpen W := isOpen_Ioo.preimage continuous_subtypeVal
    have hWeq : W = Subtype.val ⁻¹' Icc a c := by
      ext y
      constructor
      · exact fun hy ↦ ⟨hy.1.le, hy.2.le⟩
      · intro hy
        refine ⟨lt_of_le_of_ne hy.1 ?_, lt_of_le_of_ne hy.2 ?_⟩
        · rintro rfl; exact hnot_a y.property
        · rintro rfl; exact hnot_c y.property
    have hWclosed : IsClosed W := hWeq ▸ isClosed_Icc.preimage continuous_subtypeVal
    refine ⟨W, ⟨⟨hWclosed, hWopen⟩, ⟨ha_gt, hc_gt⟩⟩, ?_⟩
    intro y hy
    change dist y.val x.val < ε
    rw [Real.dist_eq, abs_lt]
    exact ⟨by linarith [hy.1], by linarith [hy.2]⟩
  · rintro W ⟨hW, hxW⟩
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hW.isOpen x hxW
    exact ⟨ε, hε, hball⟩

private def seedCoord (x : Seed) : ℝ × ℝ :=
  let y := ClopenTransversalSeed.normalizedHomeomorph x
  (y.val.1.val, y.val.2)

private theorem isEmbedding_seedCoord : Topology.IsEmbedding seedCoord := by
  have h1 : Topology.IsEmbedding (fun p : Conj5ThinSeed.Ambient ↦ (p.1.val, p.2)) :=
    Topology.IsEmbedding.prodMap Topology.IsEmbedding.subtypeVal Topology.IsEmbedding.id
  exact h1.comp (Topology.IsEmbedding.subtypeVal.comp
    ClopenTransversalSeed.normalizedHomeomorph.isEmbedding)

private def seedPart (ab : Bool × Bool) : Set Seed :=
  seedCoord ⁻¹' (realPart ab.1 ×ˢ realPart ab.2)

private theorem zeroDimensional_seedPart (ab : Bool × Bool) :
    ZeroDimensionalSpace (seedPart ab) := by
  have _ : ZeroDimensionalSpace (realPart ab.1) := zeroDimensional_realPart ab.1
  have _ : ZeroDimensionalSpace (realPart ab.2) := zeroDimensional_realPart ab.2
  have _ : ZeroDimensionalSpace (realPart ab.1 ×ˢ realPart ab.2) :=
    (Homeomorph.zeroDimensionalSpace_iff (Homeomorph.Set.prod _ _)).2 inferInstance
  let f : seedPart ab → (realPart ab.1 ×ˢ realPart ab.2) :=
    fun x ↦ ⟨seedCoord x.val, x.property⟩
  have hcomp : Topology.IsInducing (Subtype.val ∘ f) :=
    isEmbedding_seedCoord.isInducing.comp Topology.IsInducing.subtypeVal
  have hf : Topology.IsInducing f :=
    Topology.IsInducing.of_comp
      ((isEmbedding_seedCoord.continuous.comp continuous_subtypeVal).subtype_mk _)
      continuous_subtypeVal hcomp
  exact zeroDimensional_of_isInducing hf

private def coverPiece : Option (Option (Bool × Bool)) → Set Space
  | none => {point}
  | some none =>
      {z : Space | ∃ h : z ≠ point,
        (punctureHomeomorph.symm ⟨z, h⟩).val ∈ range (core port isometry_port)}
  | some (some ab) =>
      {z : Space | ∃ h : z ≠ point,
        (punctureHomeomorph.symm ⟨z, h⟩).val ∉ range (core port isometry_port) ∧
        ∃ s : Node, ∃ x ∈ seedPart ab, ofSeed s x = (punctureHomeomorph.symm ⟨z, h⟩).val}

private theorem iUnion_coverPiece : (⋃ i, coverPiece i) = univ := by
  ext z
  simp only [mem_iUnion, mem_univ, iff_true]
  by_cases hz : z = point
  · exact ⟨none, hz⟩
  · let y := (punctureHomeomorph.symm ⟨z, hz⟩).val
    by_cases hcore : y ∈ range (core port isometry_port)
    · exact ⟨some none, hz, hcore⟩
    · obtain ⟨s, x, hx⟩ := exists_ofSeed y
      obtain ⟨a, ha⟩ := mem_iUnion.mp (iUnion_realPart ▸ mem_univ (seedCoord x).1)
      obtain ⟨b, hb⟩ := mem_iUnion.mp (iUnion_realPart ▸ mem_univ (seedCoord x).2)
      exact ⟨some (some (a, b)), hz, hcore, s, x, ⟨ha, hb⟩, hx⟩

private theorem zeroDimensional_coverPiece (i : Option (Option (Bool × Bool))) :
    ZeroDimensionalSpace (coverPiece i) := by
  cases i with
  | none =>
    have : Subsingleton (coverPiece none) := by
      refine ⟨fun a b ↦ Subtype.ext ?_⟩
      exact a.property.trans b.property.symm
    infer_instance
  | some o =>
    cases o with
    | none =>
      -- Countable subset of a second-countable regular T₁ space is zero-dimensional.
      have hcnt : Countable (coverPiece (some none)) := by
        let g : coverPiece (some none) → Node := fun z ↦
          z.property.2.choose.val
        have hg : Function.Injective g := by
          intro a b hab
          have ha := a.property.2.choose_spec
          have hb := b.property.2.choose_spec
          have hcore_eq : a.property.2.choose = b.property.2.choose := by
            rcases ha' : a.property.2.choose with ⟨na⟩
            rcases hb' : b.property.2.choose with ⟨nb⟩
            simp only [g, ha', hb'] at hab
            subst hab
            rfl
          have hy : (punctureHomeomorph.symm ⟨a.val, a.property.1⟩).val =
              (punctureHomeomorph.symm ⟨b.val, b.property.1⟩).val :=
            ha.symm.trans (by rw [hcore_eq]; exact hb)
          have hsub : (⟨a.val, a.property.1⟩ : {z : Space // z ≠ point}) =
              ⟨b.val, b.property.1⟩ :=
            punctureHomeomorph.symm.injective (Subtype.ext hy)
          exact Subtype.ext (congrArg (Subtype.val : {z : Space // z ≠ point} → Space) hsub)
        exact Function.Injective.countable hg
      rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
      intro x
      apply (Metric.nhds_basis_ball).to_hasBasis
      · intro ε hε
        have hcnt_dist : (range (dist x)).Countable := countable_range (dist x)
        obtain ⟨r, hr_not, hr_gt, hr_lt⟩ :=
          (hcnt_dist.dense_compl (𝕜 := ℝ)).exists_between hε
        have hball_eq : Metric.ball x r = Metric.closedBall x r := by
          ext y
          simp only [Metric.mem_ball, Metric.mem_closedBall]
          exact ⟨le_of_lt, fun hle ↦
            lt_of_le_of_ne hle fun heq ↦ hr_not ⟨y, (dist_comm x y).trans heq⟩⟩
        refine ⟨Metric.ball x r,
          ⟨⟨hball_eq ▸ Metric.isClosed_closedBall, Metric.isOpen_ball⟩,
            Metric.mem_ball_self hr_gt⟩,
          Metric.ball_subset_ball hr_lt.le⟩
      · rintro W ⟨hW, hxW⟩
        obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hW.isOpen x hxW
        exact ⟨ε, hε, hball⟩
    | some ab =>
      rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
      intro z
      refine (nhds_basis_opens z).to_hasBasis ?_ ?_
      swap
      · rintro W ⟨hW, hzW⟩
        exact ⟨W, ⟨hzW, hW.isOpen⟩, Subset.rfl⟩
      rintro U ⟨hzU, hUo⟩
      obtain ⟨hz_ne, hz_ncore, s, x, hx_part, hx_eq⟩ := z.property
      -- Define the bulk clopen slice of `coverPiece (some (some ab))` at node `s`.
      let bulkSet : Set Tree :=
        range (ofPiece port isometry_port s) \ range (core port isometry_port)
      have hbulk_open : IsOpen bulkSet := isOpen_bulk port isometry_port s
      have hbulk_eq : ∀ t : Node, ∀ a : Seed, ofSeed t a ∈ bulkSet → t = s := by
        intro t a ⟨⟨w, hw⟩, hncore⟩
        by_contra hts
        exact hncore (ofPiece_eq_of_ne_mem_core port isometry_port hts hw.symm)
      -- Pull back `bulkSet` to `coverPiece (some (some ab))`.
      let toTree : coverPiece (some (some ab)) → Tree :=
        fun w ↦ (punctureHomeomorph.symm ⟨w.val, w.property.1⟩).val
      have htoTree_cont : Continuous toTree := by
        have hinc : Continuous (fun w : coverPiece (some (some ab)) ↦
            (⟨w.val, w.property.1⟩ : {z : Space // z ≠ point})) :=
          continuous_subtypeVal.subtype_mk _
        exact continuous_subtypeVal.comp (punctureHomeomorph.symm.continuous.comp hinc)
      let slice : Set (coverPiece (some (some ab))) := toTree ⁻¹' bulkSet
      have hslice_open : IsOpen slice := hbulk_open.preimage htoTree_cont
      have hslice_closed : IsClosed slice := by
        have hseq : slice = toTree ⁻¹' range (ofSeed s) := by
          ext w
          constructor
          · intro hw
            obtain ⟨_, _, t, a, _, hta⟩ := w.property
            have hts : t = s := hbulk_eq t a (hta ▸ hw)
            exact ⟨a, hts ▸ hta⟩
          · rintro ⟨a, ha⟩
            exact ⟨⟨UnitSum.inl a, ha⟩, w.property.2.1⟩
        rw [hseq]
        exact (isClosed_range_ofSeed s).preimage htoTree_cont
      have hz_slice : z ∈ slice := ⟨⟨UnitSum.inl x, hx_eq⟩, hz_ncore⟩
      -- Map `seedPart ab` into `Tree` via `ofSeed s`, and pull back `U`.
      have _ : ZeroDimensionalSpace (seedPart ab) := zeroDimensional_seedPart ab
      let mapToSpace : seedPart ab → Space := fun a ↦
        ClosedSetMetricCollapse.mk collapseSet (ofSeed s a.val)
      have hmap_cont : Continuous mapToSpace :=
        (ClosedSetMetricCollapse.continuous_mk collapseSet).comp
          ((isometry_ofSeed s).continuous.comp continuous_subtypeVal)
      -- Get an open set `V ⊆ Space` such that `U = Subtype.val ⁻¹' V`.
      obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hUo
      have hxV : mapToSpace ⟨x, hx_part⟩ ∈ V := by
        have hmk : mapToSpace ⟨x, hx_part⟩ = z.val := by
          have hp := punctureHomeomorph.apply_symm_apply ⟨z.val, hz_ne⟩
          have hval :
              (punctureHomeomorph (punctureHomeomorph.symm ⟨z.val, hz_ne⟩)).val = z.val :=
            congrArg Subtype.val hp
          rw [← hval]
          dsimp [mapToSpace]
          rw [hx_eq]
          rfl
        rw [hmk]
        exact hzU
      obtain ⟨C, ⟨hCclopen, hxC⟩, hCV⟩ :=
        (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp (zeroDimensional_seedPart ab)
          ⟨x, hx_part⟩).mem_iff.mp ((hVo.preimage hmap_cont).mem_nhds hxV)
      -- Push `C` forward to `slice` (using `ofSeed s` being an isometry/embedding).
      -- Write `C = Subtype.val ⁻¹' D` for some open `D ⊆ Seed` and `Cᶜ = Subtype.val ⁻¹' E`.
      obtain ⟨D, hDo, hCD⟩ := isOpen_induced_iff.mp hCclopen.isOpen
      obtain ⟨E, hEo, hCE⟩ := isOpen_induced_iff.mp hCclopen.isClosed.isOpen_compl
      -- `ofSeed s` is an isometry; in `slice`, `toTree w ∈ range (ofSeed s)`.
      let invSeed : slice → Seed := fun w ↦
        (show toTree w.val ∈ range (ofSeed s) from by
          obtain ⟨_, _, t, a, _, hta⟩ := w.val.property
          have hts : t = s := hbulk_eq t a (hta ▸ w.property)
          exact ⟨a, hts ▸ hta⟩).choose
      have hofSeed_inv : ∀ w : slice, ofSeed s (invSeed w) = toTree w.val := fun w ↦
        (show toTree w.val ∈ range (ofSeed s) from by
          obtain ⟨_, _, t, a, _, hta⟩ := w.val.property
          have hts : t = s := hbulk_eq t a (hta ▸ w.property)
          exact ⟨a, hts ▸ hta⟩).choose_spec
      have hinv_part : ∀ w : slice, invSeed w ∈ seedPart ab := by
        intro w
        obtain ⟨_, _, t, a, ha, hta⟩ := w.val.property
        have hts : t = s := hbulk_eq t a (hta ▸ w.property)
        subst hts
        have haeq : invSeed w = a := (isometry_ofSeed t).injective ((hofSeed_inv w).trans hta.symm)
        exact haeq ▸ ha
      have hinv_cont : Continuous invSeed := by
        have hcomp : Continuous (ofSeed s ∘ invSeed) := by
          have heq : (ofSeed s ∘ invSeed) = toTree ∘ Subtype.val := funext hofSeed_inv
          rw [heq]
          exact htoTree_cont.comp continuous_subtypeVal
        exact ((isometry_ofSeed s).isEmbedding.continuous_iff).mpr hcomp
      let W : Set (coverPiece (some (some ab))) :=
        {w | ∃ hw : w ∈ slice, ⟨invSeed ⟨w, hw⟩, hinv_part ⟨w, hw⟩⟩ ∈ C}
      have hWopen : IsOpen W := by
        have hWeq : W = Subtype.val '' (invSeed ⁻¹' D) := by
          ext w
          constructor
          · rintro ⟨hw, hwC⟩
            refine ⟨⟨w, hw⟩, ?_, rfl⟩
            change ⟨invSeed ⟨w, hw⟩, hinv_part ⟨w, hw⟩⟩ ∈ Subtype.val ⁻¹' D
            rw [hCD]
            exact hwC
          · rintro ⟨⟨w, hw⟩, hwD, rfl⟩
            refine ⟨hw, ?_⟩
            rw [← hCD]
            exact hwD
        rw [hWeq]
        exact hslice_open.isOpenEmbedding_subtypeVal.isOpenMap _ (hDo.preimage hinv_cont)
      have hWclosed : IsClosed W := by
        rw [← isOpen_compl_iff]
        have hWceq : Wᶜ = sliceᶜ ∪ Subtype.val '' (invSeed ⁻¹' E) := by
          ext w
          constructor
          · intro hw
            by_cases hs : w ∈ slice
            · right
              refine ⟨⟨w, hs⟩, ?_, rfl⟩
              change ⟨invSeed ⟨w, hs⟩, hinv_part ⟨w, hs⟩⟩ ∈ Subtype.val ⁻¹' E
              rw [hCE]
              exact fun hC ↦ hw ⟨hs, hC⟩
            · exact Or.inl hs
          · rintro (hns | ⟨⟨w, hs⟩, hwE, rfl⟩) ⟨hs', hC⟩
            · exact hns hs'
            · have hnotC : ⟨invSeed ⟨w, hs⟩, hinv_part ⟨w, hs⟩⟩ ∈ Cᶜ := hCE ▸ hwE
              exact hnotC hC
        rw [hWceq]
        exact hslice_closed.isOpen_compl.union
          (hslice_open.isOpenEmbedding_subtypeVal.isOpenMap _ (hEo.preimage hinv_cont))
      refine ⟨W, ⟨⟨hWclosed, hWopen⟩, ⟨hz_slice, ?_⟩⟩, ?_⟩
      · have hxinv : invSeed ⟨z, hz_slice⟩ = x :=
          (isometry_ofSeed s).injective ((hofSeed_inv ⟨z, hz_slice⟩).trans hx_eq.symm)
        simpa [hxinv] using hxC
      · rintro w ⟨hw, hwC⟩
        have hmap_eq : mapToSpace ⟨invSeed ⟨w, hw⟩, hinv_part ⟨w, hw⟩⟩ = w.val := by
          have hp := punctureHomeomorph.apply_symm_apply ⟨w.val, w.property.1⟩
          have hval : (punctureHomeomorph (punctureHomeomorph.symm ⟨w.val, w.property.1⟩)).val =
              w.val := congrArg Subtype.val hp
          rw [← hval]
          dsimp [mapToSpace]
          rw [hofSeed_inv ⟨w, hw⟩]
          rfl
        have := hCV hwC
        simpa [hmap_eq] using this

/-- `ClopenDispersionTree.Space` is finite-dimensional (`TBE-OP-5554`). -/
instance instFiniteDimensionalSpace : FiniteDimensionalSpace Space :=
  finiteDimensional_of_finite_zero_cover coverPiece iUnion_coverPiece zeroDimensional_coverPiece

/-- `ClopenDispersionTree.Space` is countable-dimensional (`TBE-OP-5553`). -/
instance instCountableDimensionalSpace : CountableDimensionalSpace Space :=
  finiteDimensional_secondCountable_regular_countableDimensional

end TopologyByExample.ClopenDispersionTree

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.LocalOrder
section _Consolidated_002

/-!
# Locally orderable spaces

No locally orderable space admits a continuous injection from the plane. Otherwise
an orderable neighbourhood would contain a copy of a circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set TopologicalSpace Function

namespace TopologyByExample

/-- Each point has a neighbourhood carrying the order topology of some linear order. -/
class LocallyOrderableSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- The neighbourhood and its compatible order. -/
  out : ∀ x : X, ∃ U ∈ 𝓝 x, ∃ o : LinearOrder U, @OrderTopology U _ o.toPreorder

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace LocallyOrderableSpace

/-- Transport an orderable neighbourhood along an open embedding. -/
theorem image {f : X → Y} (hf : IsOpenEmbedding f) [h : LocallyOrderableSpace X] (x : X) :
    ∃ U ∈ 𝓝 (f x), ∃ o : LinearOrder U, @OrderTopology U _ o.toPreorder := by
  obtain ⟨U, hu, ho⟩ := h.out x
  exact ⟨f '' U, hf.image_mem_nhds.mpr hu,
    (Homeomorph.linearlyOrderable_iff (hf.isEmbedding.homeomorphImage U)).mp ho⟩

private theorem of_homeomorph (e : X ≃ₜ Y) [LocallyOrderableSpace X] : LocallyOrderableSpace Y :=
  ⟨e.surjective.forall.mpr (image e.isOpenEmbedding)⟩

/-- A linearly orderable space is locally orderable. -/
theorem of_orderable (h : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    LocallyOrderableSpace X :=
  ⟨fun _ ↦ ⟨univ, Filter.univ_mem,
    (Homeomorph.linearlyOrderable_iff (Homeomorph.Set.univ X)).mpr h⟩⟩

/-- A linearly ordered space with its order topology is Hausdorff. -/
theorem locally_hausdorff [h : LocallyOrderableSpace X] : LocallyHausdorffSpace X := by
  constructor
  intro x
  obtain ⟨U, hu, o, ho⟩ := h.out x
  exact ⟨U, hu, inferInstance⟩

/-- A countable metrizable neighbourhood is orderable by the zero-dimensional theorem. -/
theorem of_countable_metrizable [h : LocallyCountableSpace X] [k : LocallyMetrizableSpace X] :
    LocallyOrderableSpace X := by
  constructor
  intro x
  obtain ⟨U, hu, hc⟩ := h.out x
  obtain ⟨V, hv, hm⟩ := k.out x
  have : Countable (U ∩ V : Set X) := (hc.mono inter_subset_left).to_subtype
  have : MetrizableSpace (U ∩ V : Set X) :=
    (IsEmbedding.inclusion inter_subset_right).metrizableSpace
  exact ⟨_, Filter.inter_mem hu hv,
    PolishSpaces.zeroDimensional_secondCountable_t1_linearlyOrderable⟩

/-- Both summands are open. -/
theorem sum [LocallyOrderableSpace X] [LocallyOrderableSpace Y] :
    LocallyOrderableSpace (X ⊕ Y) := by
  constructor
  rintro (x | y)
  · exact image IsOpenEmbedding.inl x
  · exact image IsOpenEmbedding.inr y

/-- A plane mapped continuously and injectively into a space obstructs local orderability. -/
theorem not_of_plane {f : ℝ × ℝ → X} (hf : Continuous f) (hi : Injective f) :
    ¬LocallyOrderableSpace X := by
  intro h
  obtain ⟨U, hu, ho⟩ := h.out (f 0)
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.mp (hf.continuousAt.preimage_mem_nhds hu)
  let b := OpenPartialHomeomorph.univBall (0 : ℝ × ℝ) r
  have bs : ∀ y, y ∈ b.source := by simp [b]
  have binj : Injective b := fun _ _ e ↦ b.injOn (bs _) (bs _) e
  have bu (y : ℝ × ℝ) : f (b y) ∈ U := by
    apply hb
    rw [← OpenPartialHomeomorph.univBall_target _ hr]
    exact b.map_source (bs y)
  let g : Circle → ℝ × ℝ := fun z ↦ Complex.equivRealProdCLM z.val
  have cg : Continuous g := Complex.equivRealProdCLM.continuous.comp continuous_subtypeVal
  have ig : Injective g := Complex.equivRealProdCLM.injective.comp Subtype.val_injective
  let j : Circle → U := fun z ↦ ⟨f (b (g z)), bu (g z)⟩
  have cj : Continuous j :=
    (hf.comp ((OpenPartialHomeomorph.continuous_univBall _ _).comp cg)).subtype_mk _
  have ij : Injective j := fun _ _ e ↦ ig (binj (hi (congrArg Subtype.val e)))
  obtain ⟨o, ht⟩ := ho
  exact CompactHausdorff.not_linearlyOrderable_of_circle_embedding j
    (cj.isClosedEmbedding ij).isEmbedding ⟨o, ht⟩

end LocallyOrderableSpace

/-- Local orderability is preserved under homeomorphisms. -/
theorem Homeomorph.locallyOrderableSpace_iff (e : X ≃ₜ Y) :
    LocallyOrderableSpace X ↔ LocallyOrderableSpace Y :=
  ⟨fun _ ↦ LocallyOrderableSpace.of_homeomorph e,
    fun _ ↦ LocallyOrderableSpace.of_homeomorph e.symm⟩

namespace LocalOrder

open LocallyOrderableSpace

/-- The plane contains a circle in every neighbourhood. -/
theorem plane : ¬LocallyOrderableSpace (ℝ × ℝ) :=
  not_of_plane continuous_id injective_id

/-- The Hilbert cube contains the plane. -/
theorem hilbertCube : ¬LocallyOrderableSpace (ℕ → unitInterval) := by
  obtain ⟨f, hf⟩ := HilbertCube.exists_isEmbedding (ℝ × ℝ)
  exact not_of_plane hf.continuous hf.injective

/-- A stereographic chart in the sphere. -/
theorem sphere : ¬LocallyOrderableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  obtain ⟨e⟩ := Sphere.nonempty_onePoint_plane_homeomorph
  have h := e.isEmbedding.comp OnePoint.isOpenEmbedding_coe.isEmbedding
  exact not_of_plane h.continuous h.injective

/-- A product of two punctured circles in the torus. -/
theorem torus : ¬LocallyOrderableSpace (Circle × Circle) := by
  obtain ⟨e⟩ := Circle.nonempty_onePoint_real_homeomorph
  have h := e.isEmbedding.comp OnePoint.isOpenEmbedding_coe.isEmbedding
  exact not_of_plane (h.prodMap h).continuous (h.prodMap h).injective

/-- An affine chart in the real projective plane. -/
theorem projectivePlane : ¬LocallyOrderableSpace RealProjectivePlane := by
  let e := Homeomorph.finTwoArrow.symm.trans
    ((PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 2 ↦ ℝ)).symm.toHomeomorph.trans
      CWManifolds.rp2OpenUHomeomorph.symm)
  have h := IsEmbedding.subtypeVal.comp e.isEmbedding
  exact not_of_plane h.continuous h.injective

/-- The open strip in a half-open strip. -/
theorem halfPlane : ¬LocallyOrderableSpace (ℝ × Ico (0 : ℝ) 1) := by
  let e := (SeparatedRealSubsets.intervalReal 0 1 zero_lt_one).symm
  have h := (IsEmbedding.inclusion Ioo_subset_Ico_self).comp e.isEmbedding
  have k := (IsEmbedding.id (X := ℝ)).prodMap h
  exact not_of_plane k.continuous k.injective

open BoxRealPower in
/-- Two free coordinates in the box product. -/
theorem boxRealPower : ¬LocallyOrderableSpace BoxRealPower.Space := by
  let f : ℝ × ℝ → Space := fun z ↦ ⟨fun n ↦ if n = 0 then z.1 else if n = 1 then z.2 else 0⟩
  apply not_of_plane (f := f)
  · apply basis.continuous_iff.mpr
    rintro _ ⟨U, hU, rfl⟩
    by_cases h : ∀ n, n ≠ 0 → n ≠ 1 → (0 : ℝ) ∈ U n
    · have he : f ⁻¹' box U = U 0 ×ˢ U 1 := by
        ext z
        constructor
        · intro hz
          exact ⟨by simpa [f] using hz 0, by simpa [f] using hz 1⟩
        · intro hz n
          by_cases h0 : n = 0
          · simpa [f, h0] using hz.1
          by_cases h1 : n = 1
          · simpa [f, h1] using hz.2
          simp only [f, ite_eq_right h0, ite_eq_right h1]
          exact h n h0 h1
      rw [he]
      exact (hU 0).prod (hU 1)
    · have he : f ⁻¹' box U = ∅ := by
        apply eq_empty_of_forall_notMem
        intro z hz
        exact h fun n h0 h1 ↦ by simpa [f, h0, h1] using hz n
      rw [he]
      exact isOpen_empty
  · intro z w he
    exact Prod.ext (by simpa [f] using congrArg (fun x ↦ x.coord 0) he)
      (by simpa [f] using congrArg (fun x ↦ x.coord 1) he)


private theorem of_denseTrace {e : X ≃ ℝ} {D : Set ℝ} (h : RealExtension.DenseTrace e D)
    (k : ∀ x, e ⁻¹' insert (e x) D ∈ 𝓝 x) : LocallyOrderableSpace X := by
  constructor
  intro x
  let U := e ⁻¹' insert (e x) D
  let f : U → ℝ := e ∘ Subtype.val
  have hi : Injective f := e.injective.comp Subtype.val_injective
  have hf : IsInducing f := by
    apply isInducing_iff_nhds.mpr
    intro y
    refine le_antisymm (Filter.map_le_iff_le_comap.mp
      (h.continuous.comp continuous_subtypeVal).continuousAt) ?_
    rw [nhds_subtype_eq_comap]
    intro S hs
    obtain ⟨T, ht, hts⟩ := Filter.mem_comap.mp hs
    obtain ⟨V, hv, hvt⟩ := h.exists_subset _ T ht
    have hx : ∀ᶠ z in 𝓝 (f y), z = e x → e x ∈ e '' T := by
      by_cases he : e x ∈ e '' T
      · exact Filter.Eventually.of_forall fun _ _ ↦ he
      have hne : f y ≠ e x := fun hy ↦ he ⟨_, mem_of_mem_nhds ht, hy⟩
      exact (eventually_ne_nhds hne).mono fun _ hz eq ↦ (hz eq).elim
    refine Filter.mem_comap.mpr ⟨_, Filter.inter_mem hv hx, fun z hz ↦ hts ?_⟩
    rcases z.property with he | hd
    · exact (e.injective.mem_set_image).mp (show e z.val ∈ e '' T from
        by rw [show e z.val = e x from he]; exact hz.2 he)
    · exact hvt ⟨hd, hz.1⟩
  let := LinearOrder.lift' f hi
  refine ⟨U, k x, inferInstance, ⟨hf.eq_induced.trans ?_⟩⟩
  refine (induced_orderTopology f (fun {_ _} ↦ Iff.rfl) ?_).topology_eq_generate_intervals
  intro a b hab
  obtain ⟨z, hz, hz'⟩ := h.dense.exists_between hab
  exact ⟨⟨e.symm z, .inr (by simpa using hz)⟩, by simpa [f] using hz'⟩

/-- The irrationals together with the centre form an orderable neighbourhood. -/
theorem pointedIrrational : LocallyOrderableSpace PointedIrrationalExtension := by
  apply of_denseTrace PointedIrrationalExtension.denseTrace
  exact fun x ↦ PointedExtension.mem_nhds_iff'.mpr
    ⟨.inl rfl, univ, Filter.univ_mem, fun _ hz ↦ .inr hz.1⟩

open TopologyByExample.KTopology in
/-- Each point of the deleted sequence is isolated within that sequence. -/
theorem kTopology : LocallyOrderableSpace KTopology := by
  apply of_denseTrace (e := toReal) (D := kSetᶜ)
  · refine ⟨continuous_toReal, countable_kSet.dense_compl ℝ, ?_⟩
    intro x s hs
    obtain ⟨V, hvs, hv, hxv⟩ := mem_nhds_iff.mp hs
    obtain ⟨W, hw, B, hb, rfl⟩ := KTopology.isOpen_iff.mp hv
    exact ⟨W, hw.mem_nhds hxv.1, fun _ hz ↦ hvs ⟨hz.2, fun h ↦ hz.1 (hb h)⟩⟩
  · intro x
    by_cases hx : toReal x ∈ kSet
    · rw [nhds_eq_of_mem hx]
      exact Filter.preimage_mem_comap ((eventually_mem_kSet_imp_eq hx).mono fun y hy ↦
        or_iff_not_imp_left.mpr fun hne h ↦ hne (hy h))
    exact Filter.mem_of_superset (isOpen_compl_kSet.mem_nhds hx) fun _ hz ↦ .inr hz

/-- The two sheets are open orderable subspaces. -/
theorem doubled : LocallyOrderableSpace OmegaOnePlusOneDoubledEndpoint := by
  have := of_orderable OmegaOnePlusOne.linearlyOrderable
  constructor
  intro x
  obtain ⟨a, i, rfl⟩ := WithOrigins.exists_mk x
  exact LocallyOrderableSpace.image (WithOrigins.isOpenEmbedding_chart i) a

private theorem clopen_basis [T1Space X] (x : X) (h : ∀ y : X, y ≠ x → IsOpen {y}) :
    ZeroDimensionalSpace X := by
  apply zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
  apply isTopologicalBasis_of_isOpen_of_nhds (s := {s : Set X | IsClopen s}) (fun _ k ↦ k.2)
  intro y U hy hu
  by_cases he : y = x
  · subst y
    refine ⟨U, ⟨isOpen_compl_iff.mp ?_, hu⟩, hy, Subset.rfl⟩
    exact isOpen_iff_mem_nhds.mpr fun z hz ↦ Filter.mem_of_superset
      ((h z (fun e ↦ hz (e.symm ▸ hy))).mem_nhds (mem_singleton _)) (singleton_subset_iff.mpr hz)
  exact ⟨{y}, ⟨isClosed_singleton, h y he⟩, mem_singleton _, singleton_subset_iff.mpr hy⟩

open IrregularLattice in
/-- The standard basic neighbourhoods are countable with at most one nonisolated point. -/
theorem irregular : LocallyMetrizableSpace IrregularLattice := by
  constructor
  intro x
  obtain ⟨U, hu, hi⟩ : ∃ U ∈ 𝓝 x, ∀ y ∈ U, y ≠ x → IsOpen ({y} : Set IrregularLattice) := by
    cases x with
    | corner =>
      refine ⟨cornerNhd 0, (isOpen_cornerNhd _).mem_nhds corner_mem_cornerNhd, ?_⟩
      rintro (_ | j | ⟨i,k⟩) hy he
      · exact (he rfl).elim
      · exact (base_notMem_cornerNhd hy).elim
      · exact isOpen_singleton_iso i k
    | base i =>
      refine ⟨baseNhd i 0, (isOpen_baseNhd _ _).mem_nhds (by simp), ?_⟩
      rintro (_ | j | ⟨a,k⟩) hy he
      · exact (corner_notMem_baseNhd hy).elim
      · exact (he (congrArg base (base_mem_baseNhd.mp hy))).elim
      · exact isOpen_singleton_iso a k
    | iso i k =>
      exact ⟨_, (isOpen_singleton_iso i k).mem_nhds (mem_singleton _),
        fun _ hy he ↦ (he hy).elim⟩
  refine ⟨U, hu, ?_⟩
  have : ZeroDimensionalSpace U := by
    apply clopen_basis ⟨x, mem_of_mem_nhds hu⟩
    intro y he
    have hh := (hi y y.property (fun e ↦ he (Subtype.ext e))).preimage
      (continuous_subtypeVal (p := (· ∈ U)))
    have eq : (Subtype.val : U → IrregularLattice) ⁻¹' {y.val} = {y} := by
      ext z
      exact Subtype.val_injective.eq_iff
    rwa [eq] at hh
  infer_instance

open Filter

private theorem small_ray {A B : Type*} [TopologicalSpace B] [LinearOrder B] [OrderTopology B]
    {p : B} {f : A → B} (hf : Injective f) (ht : Tendsto f cofinite (𝓝 p)) :
    (f ⁻¹' Iio p).Countable := by
  have hfin (a : A) (ha : f a < p) : (f ⁻¹' Iic (f a)).Finite := by
    have k := mem_cofinite.mp (ht (Ioi_mem_nhds ha))
    simpa [← preimage_compl] using k
  let n : (f ⁻¹' Iio p) → ℕ := fun a ↦ (f ⁻¹' Iic (f a)).ncard
  have h (a b : f ⁻¹' Iio p) (hab : f a < f b) : n a < n b :=
    ncard_lt_ncard ⟨preimage_mono (Iic_subset_Iic.mpr hab.le),
      fun k ↦ hab.not_ge (k (show b.val ∈ f ⁻¹' Iic (f b) from le_rfl))⟩ (hfin b b.property)
  apply countable_coe_iff.mp
  apply Injective.countable (f := n)
  intro a b he
  rcases lt_trichotomy (f a) (f b) with h' | h' | h'
  · exact ((h a b h').ne he).elim
  · exact Subtype.ext (hf h')
  · exact ((h b a h').ne he.symm).elim

open scoped _root_.OnePoint

private theorem not_of_fort [DiscreteTopology X] [Uncountable X]
    {f : OnePoint X → Y} (hc : Continuous f) (hi : Injective f) :
    ¬LocallyOrderableSpace Y := by
  intro h
  obtain ⟨U, hu, o, ho⟩ := h.out (f ∞)
  let V := f ⁻¹' U
  have hv : V ∈ 𝓝 (∞ : OnePoint X) := hc.continuousAt.preimage_mem_nhds hu
  let p : V := ⟨∞, mem_of_mem_nhds hv⟩
  let g : V → U := fun v ↦ ⟨f v, v.property⟩
  have hg : Injective g := fun _ _ e ↦ Subtype.ext (hi (congrArg Subtype.val e))
  have ht : Tendsto g cofinite (𝓝 (g p)) := by
    have cg : Continuous g := (hc.comp continuous_subtypeVal).subtype_mk _
    refine (cg.tendsto p).mono_left ?_
    rw [nhds_subtype_eq_comap]
    exact (Subtype.val_injective.tendsto_cofinite.mono_right
      FortSpaces.nhds_infty_le_cofinite).le_comap
  have hl := small_ray hg ht
  have hr := small_ray (B := Uᵒᵈ) (f := g) (p := g p) hg ht
  have hV : Countable V := by
    apply countable_univ_iff.mp
    refine ((hl.union hr).insert p).mono fun z _ ↦ ?_
    rcases lt_trichotomy (g z) (g p) with h | h | h
    · exact .inr (.inl h)
    · exact .inl (hg h)
    · exact .inr (.inr h)
  have hVc := mem_cofinite.mp (FortSpaces.nhds_infty_le_cofinite hv)
  have hX := (countable_coe_iff.mp hV).union hVc.countable
  rw [union_compl_self] at hX
  have := countable_univ_iff.mp hX
  exact not_countable (OnePoint.coe_injective.countable : Countable X)

/-- No orderable neighbourhood of the point at infinity exists in an uncountable Fort space. -/
theorem fort [DiscreteTopology X] [Uncountable X] : ¬LocallyOrderableSpace (OnePoint X) :=
  not_of_fort continuous_id injective_id

/-- Restrict to the Fort space obtained by retaining just one point at infinity. -/
theorem modifiedFort : ¬LocallyOrderableSpace (ModifiedFort ℝ) := by
  let _ : TopologicalSpace ℝ := ⊥
  have : DiscreteTopology ℝ := ⟨rfl⟩
  have h := ModifiedFort.isOpenEmbedding_ofOnePoint (X := ℝ) false
  exact not_of_fort h.continuous h.injective

end LocalOrder

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.LocalMoreObstructions
section _Consolidated_003

/-!
# Obstructions to metrizable and orderable neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore


variable {X : Type*} [TopologicalSpace X]

private theorem refine_local {s : Set X} [RegularSpace s] {x : X} (hs : s ∈ 𝓝 x)
    {U : Set X} (hu : U ∈ 𝓝 x) : ∃ V ∈ 𝓝 x, ∀ y ∈ s, y ∈ closure V → y ∈ U := by
  let p : s := ⟨x, mem_of_mem_nhds hs⟩
  obtain ⟨K, hk, hc, hsub⟩ := exists_mem_nhds_isClosed_subset
    ((continuous_subtypeVal.tendsto p) hu)
  rw [nhds_subtype_eq_comap] at hk
  obtain ⟨V, hv, hV⟩ := mem_comap.mp hk
  refine ⟨V ∩ s, inter_mem hv hs, fun y hy h ↦ hsub (show (⟨y, hy⟩ : s) ∈ K from ?_)⟩
  rw [← hc.closure_eq, closure_subtype]
  apply closure_mono (s := V ∩ s) _ h
  exact fun z hz ↦ ⟨⟨z, hz.2⟩, hV hz.1, rfl⟩


open DeletedDiscPlane in
private theorem deleted {S : Set ℝ} (h₀ : 0 ∉ S)
    (hS : ∀ a b, a ∉ S → b ∉ S → a + b ∉ S) (hp : ∀ t > 0, t ∈ S) :
    ¬ LocallyMetrizableSpace (DeletedDiscPlane S) := by
  intro h
  let o : DeletedDiscPlane S := ofPlane (0, 0)
  obtain ⟨s, hs, hm⟩ := h.out o
  obtain ⟨r, hr, hsub⟩ := (hasBasis_nhds h₀ hS o).mem_iff.mp hs
  let q : DeletedDiscPlane S := ofPlane (0, r / 2)
  have hs' : s ∈ 𝓝 q := by
    have he : IsOpen (disc (0, 0) r ∩ {z : ℝ × ℝ | 0 < z.2}) :=
      (isOpen_disc _ _).inter (isOpen_lt continuous_const continuous_snd)
    have hq : q.toPlane ∈ disc (0, 0) r ∩ {z : ℝ × ℝ | 0 < z.2} := by
      simp only [disc, q, toPlane_ofPlane, mem_inter_iff, mem_ofPred_eq]
      constructor <;> nlinarith
    refine mem_of_superset ((isOpen_preimage_toPlane he).mem_nhds hq) ?_
    intro x hx
    exact hsub ⟨x.toPlane, ⟨hx.1, notMem_deleted_of_ne (ne_of_gt hx.2)⟩, rfl⟩
  obtain ⟨V, hv, hh⟩ := refine_local hs'
    ((hasBasis_nhds h₀ hS q).mem_of_mem (i := 1) zero_lt_one)
  obtain ⟨t, ht, hV⟩ := (hasBasis_nhds h₀ hS q).mem_iff.mp hv
  let a := min (r / 2) (t / 2)
  have ha : 0 < a := lt_min (half_pos hr) (half_pos ht)
  let z : ℝ × ℝ := (a, r / 2)
  have hz : (ofPlane z : DeletedDiscPlane S) ∈ s := by
    refine hsub ⟨z, ⟨?_, notMem_deleted_of_ne (half_pos hr).ne'⟩, rfl⟩
    change (a - 0)^2 + (r / 2 - 0)^2 < r^2
    have h' : a ≤ r / 2 := min_le_left _ _
    nlinarith
  have hd : z ∈ disc q.toPlane t := by
    change (a - 0)^2 + (r / 2 - r / 2)^2 < t^2
    have h' : a ≤ t / 2 := min_le_right _ _
    nlinarith
  obtain ⟨w, hw, he⟩ := hh _ hz (closure_mono hV
    (subset_closure_nbhd h₀ hS _ _ ⟨z, hd, rfl⟩))
  have he' : w = z := congrArg toPlane he
  subst w
  exact hw.2 ⟨rfl, by simpa [z, q] using hp a ha⟩

/-- Every neighbourhood contains points with locally unavoidable deleted diameters. -/
theorem diameter : ¬LocallyMetrizableSpace DeletedDiameter :=
  deleted DeletedDiameter.zero_notMem DeletedDiameter.add_notMem fun _ h ↦ h.ne'

/-- The same obstruction already occurs for the deleted positive radius. -/
theorem radius : ¬LocallyMetrizableSpace DeletedRadius :=
  deleted DeletedRadius.zero_notMem DeletedRadius.add_notMem fun _ h ↦ h

open ArithProgSpace GolombSpace in
/-- At one, a new prime modulus prevents regularity inside any fixed neighbourhood. -/
theorem golomb : ¬LocallyMetrizableSpace GolombSpace := by
  intro h
  obtain ⟨s, hs, hm⟩ := h.out one
  obtain ⟨a, ⟨ha, -⟩, hsub⟩ := (hasBasis_nhds one).mem_iff.mp hs
  change 0 < a at ha
  obtain ⟨p, hpa, hp⟩ := Nat.exists_infinite_primes (a + 1)
  have hpa' := hp.coprime_iff_not_dvd.mpr (Nat.not_dvd_of_pos_of_lt ha hpa)
  obtain ⟨V, hv, hh⟩ := refine_local hs ((hasBasis_nhds one).mem_of_mem
    (i := p) ⟨hp.pos, Nat.coprime_one_right _⟩)
  obtain ⟨b, ⟨hb, -⟩, hV⟩ := (hasBasis_nhds one).mem_iff.mp hv
  change 0 < b at hb
  obtain ⟨k, d, hd, he⟩ := Nat.exists_eq_pow_mul_and_not_dvd hb.ne' p hp.ne_one
  have hc := hpa'.mul_right (hp.coprime_iff_not_dvd.mpr hd)
  have hd' : 0 < d := Nat.pos_of_ne_zero (fun h ↦ hd (h ▸ dvd_zero _))
  obtain ⟨y, hy, hyp, hya⟩ := exists_pos_modEq_modEq (u := 0) (v := 1)
    hp.pos (Nat.mul_pos ha hd') (by rw [hc.gcd_eq_one]; exact Nat.modEq_one)
  have hys : mk (M := golombModuli) y hy ∈ s :=
    hsub (hya.of_dvd (dvd_mul_right _ _))
  have hyc : mk (M := golombModuli) y hy ∈ closure (prog b one) := by
    refine (mem_closure_iff_nhds_basis' (hasBasis_nhds _)).mpr fun c ⟨hc, hcy⟩ ↦ ?_
    have hcp : Nat.Coprime c p :=
      Nat.Coprime.coprime_dvd_right (Nat.modEq_zero_iff_dvd.mp hyp) hcy
    have hgd : Nat.gcd c b ∣ d :=
      ((Nat.Coprime.coprime_dvd_left (Nat.gcd_dvd_left c b) hcp).pow_right k).dvd_of_dvd_mul_left
        (he ▸ Nat.gcd_dvd_right c b)
    obtain ⟨z, hz, hzc, hzb⟩ := exists_pos_modEq_modEq (u := y) (v := 1) hc hb
      (hya.of_dvd (hgd.trans (dvd_mul_left _ _)))
    exact ⟨mk z hz, hzc, hzb⟩
  have hn : y ≡ 1 [MOD p] := hh _ hys (closure_mono hV hyc)
  exact hp.not_dvd_one (Nat.modEq_zero_iff_dvd.mp (hn.symm.trans hyp))

/-- Separable metrizable open sets have countable bases, and countably many suffice. -/
theorem second_of_local [LindelofSpace X] [SeparableSpace X] [h : LocallyMetrizableSpace X] :
    SecondCountableTopology X := by
  have ex (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ SecondCountableTopology U := by
    obtain ⟨s, hs, hm⟩ := h.out x
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hs
    have : MetrizableSpace U := (IsEmbedding.inclusion hu).metrizableSpace
    have := ho.isOpenEmbedding_subtypeVal.separableSpace
    let := pseudoMetrizableSpaceUniformity U
    have := pseudoMetrizableSpaceUniformity_countably_generated U
    exact ⟨U, ho, hx, UniformSpace.secondCountable_of_separable U⟩
  choose U ho hm hc using ex
  obtain ⟨J, hJ, hcov⟩ := isLindelof_univ.elim_countable_subcover U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm _⟩)
  have := hJ.to_subtype
  have (i : J) : SecondCountableTopology (U i.val) := hc _
  refine secondCountableTopology_of_countable_cover (U := fun i : J ↦ U i)
    (fun i ↦ ho _) (univ_subset_iff.mp ?_)
  intro x hx
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (hcov hx)
  exact mem_iUnion.mpr ⟨⟨j, hj⟩, hxj⟩

/-- The line factor is separable and Lindelöf but has no countable base. -/
theorem sorgenfrey : ¬LocallyMetrizableSpace (SorgenfreyLine × SorgenfreyLine) := by
  intro h
  have := (LocallyMetrizableSpace.prod_iff.mp h).1
  exact SorgenfreyLine.not_secondCountableTopology second_of_local

/-- The first row embeds an uncountable Fort space. -/
theorem thomas : ¬LocallyOrderableSpace ThomasPlank :=
  LocalOrder.not_of_fort (ThomasPlank.isOpenEmbedding_mkNat 0).continuous
    (ThomasPlank.isOpenEmbedding_mkNat 0).injective


open StrongParallelLine in
/-- Arbitrarily near a lower point, the upper line cannot be shrunk regularly. -/
theorem strong_parallel : ¬LocallyOrderableSpace StrongParallelLine := by
  intro h
  obtain ⟨s, hs, o, ho⟩ := h.out (lower 1 zero_lt_one)
  obtain ⟨l, hl, hsub⟩ := exists_Ioc_of_mem_nhds hs
  obtain ⟨x, hx, hlx, hx', -⟩ := exists_upper_mem_Ioc hl
  have hxs : s ∈ 𝓝 (StrongParallelLine.upper x hx) := by
    refine mem_of_superset ((isOpen_preimage (isOpen_Ioo (a := l)
      (b := DoubleArrow.lower 1 zero_lt_one))).mem_nhds ?_) (preimage_mono Ioo_subset_Ioc_self
        |>.trans hsub)
    exact ⟨DoubleArrow.lt_of_proj_lt (by simpa using hlx),
      DoubleArrow.lt_of_proj_lt (by simpa using hx')⟩
  obtain ⟨V, hv, hh⟩ := refine_local hxs (isOpen_upperLine.mem_nhds upper_mem_upperLine)
  obtain ⟨u, hu, hV⟩ := exists_Ico_of_mem_nhds hv
  obtain ⟨z, hxz, hzu⟩ := exists_between (DoubleArrow.lt_proj_of_upper_lt hu)
  have hz : 0 < z := (unitInterval.nonneg _).trans_lt hxz
  have hz' : lower z hz ∈ s := hsub ⟨DoubleArrow.lt_of_proj_lt (by
    simpa using hlx.trans hxz), (DoubleArrow.lt_of_proj_lt (by
      simpa using hzu.trans_le unitInterval.le_one')).le⟩
  apply lower_notMem_upperLine (hh _ hz' ?_)
  rw [mem_closure_iff_nhds]
  intro T hT
  obtain ⟨b, hb, ht⟩ := exists_Ioc_of_mem_nhds hT
  have h₁ : DoubleArrow.upper x hx < DoubleArrow.lower z hz :=
    DoubleArrow.lt_of_proj_lt (by simpa using hxz)
  obtain ⟨w, hw, -, -, hw'⟩ := exists_upper_mem_Ioc (max_lt hb h₁)
  refine ⟨StrongParallelLine.upper w hw, ht ⟨(le_max_left _ _).trans_lt hw'.1, hw'.2⟩,
    hV ⟨⟨(le_max_right _ _).trans hw'.1.le, hw'.2.trans_lt ?_⟩, upper_mem_upperLine⟩⟩
  exact DoubleArrow.lt_of_proj_lt (by simpa using hzu)

open FortissimoCardinalities Cardinal in
/-- A neighbourhood would still have cardinality aleph two, too large for
both proper sides at the exceptional point to have countable initial segments. -/
theorem fortissimo : ¬LocallyOrderableSpace (Fortissimo AlephTwo) := by
  intro h
  let q : Fortissimo AlephTwo := Fortissimo.point
  obtain ⟨s, hs, o, ho⟩ := h.out q
  let p : s := ⟨q, mem_of_mem_nhds hs⟩
  have small (U : Set (Fortissimo AlephTwo)) (hu : U ∈ 𝓝 q) : Uᶜ.Countable := by
    rw [← Fortissimo.image_some_preimage_some (s := Uᶜ) (by simpa using mem_of_mem_nhds hu),
      preimage_compl]
    exact ((Fortissimo.mem_nhds_point_iff.mp hu).2).image _
  have comp (U : Set s) (hu : U ∈ 𝓝 p) : Uᶜ.Countable := by
    rw [nhds_subtype_eq_comap] at hu
    obtain ⟨V, hv, hsub⟩ := mem_comap.mp hu
    exact ((small V hv).preimage Subtype.val_injective).mono (compl_subset_compl.mpr hsub)
  have hl : #(Iio p) ≤ ℵ₁ := by
    apply small_initial
    intro a ha
    simpa using comp _ (Ioi_mem_nhds ha)
  have hr : #(Ioi p) ≤ ℵ₁ := by
    apply small_initial (p := OrderDual.toDual p)
    intro a ha
    have hv := comp _ (Iio_mem_nhds (show p < OrderDual.ofDual a from ha))
    rw [compl_Iio] at hv
    exact hv
  have hcard : #s ≤ ℵ₁ := by
    have he : insert p (Iio p ∪ Ioi p) = Set.univ := by
      ext x
      simpa only [mem_insert_iff, mem_union, mem_Iio, mem_Ioi, mem_univ, iff_true,
        or_iff_not_imp_left] using (show x ≠ p → ¬x < p → p < x from
          fun he hn ↦ lt_of_le_of_ne (le_of_not_gt hn) he.symm)
    have h' := mk_insert_le (a := p) (s := Iio p ∪ Ioi p)
    rw [he, mk_univ] at h'
    exact h'.trans ((add_le_add_left ((mk_union_le _ _).trans
      ((add_le_add hl hr).trans (add_eq_self aleph0_lt_aleph_one.le).le)) _).trans
        (add_one_eq aleph0_lt_aleph_one.le).le)
  have hh := (mk_union_le s sᶜ).trans ((add_le_add hcard
    ((le_aleph0_iff_set_countable.mpr (small _ hs)).trans aleph0_lt_aleph_one.le)).trans
    (add_eq_self aleph0_lt_aleph_one.le).le)
  rw [union_compl_self, mk_univ, alephTwo_cardinal] at hh
  exact (aleph_lt_aleph.mpr (by norm_num : (1 : Ordinal) < 2)).not_ge hh

end TopologyByExample.LocalMore

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.LocalMorePlanks
section _Consolidated_004

/-!
# Orderable neighbourhoods on deleted planks and the Mysior plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore

open _root_.OnePoint

private theorem row {X : Type} [TopologicalSpace X] (p : X) (n : ℕ) :
    IsOpenEmbedding (fun x : X ↦ (⟨(x, n), by simp⟩ :
      ↥({(p, ∞)}ᶜ : Set (X × OnePoint ℕ)))) := by
  let f : X → ↥({(p, ∞)}ᶜ : Set (X × OnePoint ℕ)) := fun x ↦ ⟨(x, n), by simp⟩
  change IsOpenEmbedding f
  refine ⟨IsEmbedding.of_comp ((continuous_id.prodMk continuous_const).subtype_mk _)
    (continuous_fst.comp continuous_subtypeVal) IsEmbedding.id, ?_⟩
  have hr : range f = {d | d.val.2 = (n : OnePoint ℕ)} := by
    ext ⟨⟨z, k⟩, hp⟩
    constructor
    · rintro ⟨w, hw⟩
      cases hw
      rfl
    · rintro rfl
      exact ⟨z, rfl⟩
  rw [hr]
  exact (FortSpaces.isOpen_singleton_coe n).preimage (continuous_snd.comp continuous_subtypeVal)

private instance : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))

private instance : FirstCountableTopology (OnePoint ℕ) := by
  refine ⟨fun y ↦ ?_⟩
  cases y with
  | coe n =>
    rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (FortSpaces.isOpen_singleton_coe n)]
    infer_instance
  | infty =>
    rw [OnePoint.nhds_infty_eq, coclosedCompact_eq_cocompact, cocompact_eq_cofinite]
    infer_instance

open DeletedTychonoffPlank in
/-- Finite rows are orderable. Off the last column, countable metrizable
neighbourhoods suffice. -/
theorem tych : LocallyOrderableSpace DeletedTychonoffPlank := by
  constructor
  rintro ⟨⟨x, y⟩, hp⟩
  cases y with
  | coe n =>
    have := LocallyOrderableSpace.of_orderable OmegaOnePlusOne.linearlyOrderable
    exact LocallyOrderableSpace.image (row ∞ n) x
  | infty =>
    cases x with
    | infty => exact (hp rfl).elim
    | coe a =>
      have : LocallyCountableSpace OmegaOne := OmegaOne.locallyCountable
      have : LocallyCountableSpace (OnePoint ℕ) := LocallyCountableSpace.of_countable
      have : LocallyCountableSpace (OmegaOne × OnePoint ℕ) := LocallyCountableSpace.prod
      have : LocallyMetrizableSpace (OmegaOne × OnePoint ℕ) :=
        LocallyMetrizableSpace.of_locally_countable
      have : LocallyOrderableSpace (OmegaOne × OnePoint ℕ) :=
        LocallyOrderableSpace.of_countable_metrizable
      have he : IsOpenEmbedding (fun p : OmegaOne × OnePoint ℕ ↦ mkCoe p.1 p.2) :=
        IsOpenEmbedding.of_comp _ isOpen_compl_singleton.isOpenEmbedding_subtypeVal
          (OnePoint.isOpenEmbedding_coe.prodMap IsOpenEmbedding.id)
      exact LocallyOrderableSpace.image he (a, ∞)

open Prod.Lex Cardinal

private theorem final_blocks {I X : Type} [LinearOrder I] [Nonempty I] [TopologicalSpace X]
    (p : X) (g : I × ℤ → X) (hi : Function.Injective g) (hp : ∀ a, g a ≠ p)
    (hr : ∀ x, x = p ∨ ∃ a, g a = x) (ho : ∀ a, IsOpen {g a})
    (h₁ : ∀ i : I, ∀ᶠ x in 𝓝 p, ∀ a, g a = x → i < a.1)
    (h₂ : ∀ U ∈ 𝓝 p, ∃ i : I, ∀ a, i ≤ a.1 → g a ∈ U) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  let A := WithTop (I ×ₗ ℤ)
  let : TopologicalSpace A := Preorder.topology A
  have : OrderTopology A := ⟨rfl⟩
  let f : A → X := WithTop.recTopCoe p (fun x ↦ g (ofLex x))
  have hf : Function.Bijective f := by
    constructor
    · intro a b
      induction a using WithTop.recTopCoe <;> induction b using WithTop.recTopCoe
      · exact fun _ ↦ rfl
      · exact fun h ↦ (hp _ h.symm).elim
      · exact fun h ↦ (hp _ h).elim
      · exact fun h ↦ congrArg WithTop.some (ofLex.injective (hi h))
    · intro x
      rcases hr x with rfl | ⟨a, rfl⟩
      · exact ⟨⊤, rfl⟩
      · exact ⟨↑(toLex a), rfl⟩
  have he (a : A) : map f (𝓝 a) = 𝓝 (f a) := by
    induction a using WithTop.recTopCoe with
    | top =>
      change map f (𝓝 (⊤ : A)) = 𝓝 p
      refine le_antisymm ?_ ?_
      · intro U hu
        obtain ⟨i, h⟩ := h₂ U hu
        apply mem_map.mpr
        refine mem_of_superset (Ioi_mem_nhds (WithTop.coe_lt_top (toLex (i, (0 : ℤ))))) ?_
        intro b hb
        induction b using WithTop.recTopCoe with
        | top => exact show p ∈ U from mem_of_mem_nhds hu
        | coe b =>
          obtain ⟨⟨j, z⟩, rfl⟩ := toLex.surjective b
          apply h (j, z)
          rcases toLex_lt_toLex.mp (WithTop.coe_lt_coe.mp hb) with h | ⟨h, -⟩
          · exact h.le
          · exact le_of_eq h
      · intro U hu
        obtain ⟨b, hb, hs⟩ := nhds_top_basis.mem_iff.mp (mem_map.mp hu)
        obtain ⟨b, rfl⟩ := WithTop.ne_top_iff_exists.mp hb.ne
        obtain ⟨⟨j, z⟩, rfl⟩ := toLex.surjective b
        filter_upwards [h₁ j] with x hx
        rcases hr x with rfl | ⟨a, rfl⟩
        · exact hs hb
        · exact hs (show (↑(toLex a) : A) ∈ Ioi (↑(toLex (j, z)) : A) from
            WithTop.coe_lt_coe.mpr (toLex_lt_toLex.mpr (.inl (hx a rfl))))
    | coe a =>
      obtain ⟨⟨i, z⟩, rfl⟩ := toLex.surjective a
      have hs : IsOpen ({↑(toLex (i, z))} : Set A) := by
        suffices ({↑(toLex (i, z))} : Set A) = Ioo (↑(toLex (i, z-1))) (↑(toLex (i, z+1))) by
          rw [this]
          exact isOpen_Ioo
        change ({↑(toLex (i,z))} : Set (WithTop (I ×ₗ ℤ))) =
          Ioo (↑(toLex (i,z-1))) (↑(toLex (i,z+1)))
        ext b
        induction b using WithTop.recTopCoe with
        | top => simp
        | coe b =>
          obtain ⟨⟨j, t⟩, rfl⟩ := toLex.surjective b
          simp only [mem_singleton_iff, WithTop.coe_eq_coe, toLex.injective.eq_iff,
            Prod.mk.injEq, mem_Ioo, WithTop.coe_lt_coe, toLex_lt_toLex]
          rcases lt_trichotomy i j with h | rfl | h
          · simp [h.ne, h.ne', h.not_gt]
          · simp only [lt_self_iff_false, true_and, false_or]
            omega
          · simp [h.ne, h.ne', h.not_gt]
      rw [(isOpen_singleton_iff_nhds_eq_pure _).mp hs, map_pure]
      exact ((isOpen_singleton_iff_nhds_eq_pure _).mp (ho (i, z))).symm
  let e := (Equiv.ofBijective f hf).toHomeomorphOfContinuousOpen
    (continuous_iff_continuousAt.mpr fun a ↦ (he a).le)
    (isOpenMap_iff_nhds_le.mpr fun a ↦ (he a).ge)
  exact (Homeomorph.linearlyOrderable_iff e).mp ⟨inferInstance, inferInstance⟩

private theorem fort_order : LocallyOrderableSpace (Fortissimo OmegaOne) := by
  have hcard : #(OmegaOne × ℤ) = #OmegaOne := by
    rw [mk_prod, mk_int, lift_id, lift_id, mul_aleph0_eq (aleph0_le_mk OmegaOne)]
  obtain ⟨e⟩ := Cardinal.eq.mp hcard
  apply LocallyOrderableSpace.of_orderable
  refine final_blocks Fortissimo.point (fun a ↦ Fortissimo.some (e a))
    (Fortissimo.some_injective.comp e.injective) (fun a ↦ by simp)
    ?_ (fun a ↦ Fortissimo.isOpen_singleton_some _) ?_ ?_
  · intro x
    cases x with
    | point => exact .inl rfl
    | coe x => exact .inr ⟨e.symm x, by simp⟩
  · intro i
    apply Fortissimo.mem_nhds_point_iff.mpr
    refine ⟨fun a h ↦ (by cases h), ?_⟩
    apply (((OmegaOne.countable_Iic i).prod (countable_univ (α := ℤ))).image e).mono
    intro x hx
    change ¬∀ a, Fortissimo.some (e a) = Fortissimo.some x → i < a.1 at hx
    push Not at hx
    obtain ⟨a, ha, h⟩ := hx
    exact ⟨a, ⟨h, trivial⟩, Fortissimo.some_injective ha⟩
  · intro U hu
    obtain ⟨-, hc⟩ := Fortissimo.mem_nhds_point_iff.mp hu
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hc.image (Prod.fst ∘ e.symm))
    refine ⟨Order.succ b, fun a ha ↦ by_contra fun h ↦ ?_⟩
    exact (Order.lt_succ b).not_ge (ha.trans (hb ⟨e a, h, by simp⟩))

open DeletedDieudonnePlank in
/-- Each finite row is an orderable fortissimo space and each ordinary
column a convergent sequence with its limit. -/
theorem dieudonne : LocallyOrderableSpace DeletedDieudonnePlank := by
  constructor
  rintro ⟨⟨x, y⟩, hp⟩
  cases y with
  | coe n =>
    have := fort_order
    exact LocallyOrderableSpace.image (row Fortissimo.point n) x
  | infty =>
    cases x with
    | point => exact (hp rfl).elim
    | coe a =>
      have : LocallyCountableSpace (OnePoint ℕ) := LocallyCountableSpace.of_countable
      have : LocallyMetrizableSpace (OnePoint ℕ) := LocallyMetrizableSpace.of_locally_countable
      have : LocallyOrderableSpace (OnePoint ℕ) := LocallyOrderableSpace.of_countable_metrizable
      have he : IsOpenEmbedding (mkSome a) := by
        refine ⟨IsEmbedding.of_comp (continuous_mkSome a)
          (continuous_snd.comp continuous_subtypeVal) IsEmbedding.id, ?_⟩
        have hr : range (mkSome a) = {d : DeletedDieudonnePlank | d.val.1 = a} := by
          ext ⟨⟨z, k⟩, hp⟩
          constructor
          · rintro ⟨w, hw⟩
            cases hw
            rfl
          · rintro rfl
            exact ⟨k, rfl⟩
        rw [hr]
        exact (Fortissimo.isOpen_singleton_some a).preimage
          (continuous_fst.comp continuous_subtypeVal)
      exact LocallyOrderableSpace.image he ∞


open MysiorPlane in
/-- Order successive shells of a basic neighbourhood in discrete blocks. -/
theorem mysior : LocallyOrderableSpace MysiorPlane := by
  classical
  constructor
  intro y
  by_cases hy : vertical y = 0
  swap
  · refine ⟨{y}, (MysiorPlane.isOpen_singleton hy).mem_nhds rfl, ?_⟩
    have : DiscreteTopology (↥({y} : Set MysiorPlane)) := inferInstance
    exact PolishSpaces.discrete_countable_linearlyOrderable
  obtain ⟨x, rfl⟩ : ∃ x, y = axis x := ⟨_, eq_axis_of_vertical_eq_zero hy⟩
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have hr (n) : 0 < r n := by unfold r; positivity
  have hd : StrictAnti r := by
    intro i j hij
    exact one_div_lt_one_div_of_lt (by positivity) (by exact_mod_cast Nat.succ_lt_succ hij)
  let X := ↥(basic x (r 0))
  let p : X := ⟨axis x, axis_mem_basic _ (hr _)⟩
  let W (n : ℕ) : Set X := Subtype.val ⁻¹' basic x (r n)
  have hw : Antitone W := fun _ _ h ↦ preimage_mono (basic_mono x (hd.antitone h))
  have hb (U : Set X) (hu : U ∈ 𝓝 p) : ∃ n, W n ⊆ U := by
    rw [nhds_subtype_eq_comap] at hu
    obtain ⟨V, hv, h⟩ := mem_comap.mp hu
    obtain ⟨ε, hε, he⟩ := (hasBasis_axis x).mem_iff.mp hv
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    exact ⟨n, (preimage_mono ((basic_mono x hn.le).trans he)).trans h⟩
  let S (n : ℕ) : Set X := W n \ W (n+1)
  have hn {n} (z : S n) : z.val ≠ p := fun he ↦
    z.property.2 (he.symm ▸ (show p ∈ W (n+1) from axis_mem_basic x (hr _)))
  have he (n) : Nonempty ((ℝ × ℤ) ≃ S n) := by
    apply Cardinal.eq.mp
    rw [mk_prod, lift_id, lift_id, mk_int, mul_aleph0_eq (aleph0_le_mk ℝ), mk_real]
    refine le_antisymm ?_ ((mk_set_le _).trans ((mk_set_le _).trans_eq
      (show #MysiorPlane = 𝔠 from cardinality_continuum)))
    rw [← mk_Ioo_real (hd (Nat.lt_succ_self n))]
    let f (t : Ioo (r (n+1)) (r n)) : S n := by
      have ht := (hr _).trans t.property.1
      have h : point x t ∈ basic x (r n) :=
        .inl ⟨rfl, (abs_of_pos ht).trans_lt t.property.2⟩
      refine ⟨⟨_, basic_mono x (hd.antitone (Nat.zero_le _)) h⟩, h, fun h' ↦ ?_⟩
      exact t.property.1.not_ge ((le_abs_self _).trans
        (abs_vertical_lt_of_mem_basic h').le)
    exact mk_le_of_injective (f := f) fun a b h ↦ Subtype.ext
      (congrArg (fun t : S n ↦ vertical t.val.val) h)
  let e := fun n ↦ Classical.choice (he n)
  let g (a : (ℕ ×ₗ ℝ) × ℤ) : X := (e (ofLex a.1).1 ((ofLex a.1).2, a.2)).val
  have hg (a) : g a ∈ S (ofLex a.1).1 := (e _ _).property
  refine ⟨_, (isOpen_basic x (hr 0)).mem_nhds (axis_mem_basic _ (hr _)),
    final_blocks p g ?_ (fun a ↦ hn (e _ _)) ?_ ?_ ?_ ?_⟩
  · rintro ⟨a, t⟩ ⟨b, u⟩ h
    obtain ⟨⟨i, k⟩, rfl⟩ := toLex.surjective a
    obtain ⟨⟨j, l⟩, rfl⟩ := toLex.surjective b
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact ((hg (toLex (i, k), t)).2 (hw hij (h.symm ▸ (hg (toLex (j, l), u)).1))).elim
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj ((e i).injective
        (show e i (k, t) = e i (l, u) from Subtype.ext h))
      rfl
    · exact ((hg (toLex (j, l), u)).2 (hw hji (h ▸ (hg (toLex (i, k), t)).1))).elim
  · intro z
    by_cases h : z = p
    · exact .inl h
    obtain ⟨n, hn'⟩ := hb {z}ᶜ (isOpen_compl_singleton.mem_nhds (Ne.symm h))
    have hex : ∃ m, z ∉ W (m+1) := ⟨n, fun hh ↦ hn' (hw (Nat.le_succ _) hh) rfl⟩
    have hz : z ∈ W (Nat.find hex) := by
      cases heq : Nat.find hex with
      | zero => exact z.property
      | succ m => exact not_not.mp (Nat.find_min hex (show m < Nat.find hex by omega))
    obtain ⟨⟨a, b⟩, ha⟩ := (e _).surjective ⟨z, hz, Nat.find_spec hex⟩
    exact .inr ⟨(toLex (Nat.find hex, a), b), congrArg Subtype.val ha⟩
  · intro a
    have h : vertical (g a).val ≠ 0 := by
      intro h'
      have hy' := eq_axis_of_vertical_eq_zero h'
      have hx := (axis_mem_basic_iff (hr 0)).mp (hy' ▸ (g a).property :
        axis (horizontal (g a).val) ∈ basic x (r 0))
      exact hn (e _ _) (Subtype.ext (hy'.trans (congrArg axis hx)))
    rw [show ({g a} : Set X) = Subtype.val ⁻¹' {(g a).val} by
      ext z; exact Subtype.ext_iff]
    exact (MysiorPlane.isOpen_singleton h).preimage
      (continuous_subtypeVal (p := (· ∈ basic x (r 0))))
  · intro i
    obtain ⟨⟨n, t⟩, rfl⟩ := toLex.surjective i
    have hw' : W (n+1) ∈ 𝓝 p := ((isOpen_basic _ (hr _)).preimage
      continuous_subtypeVal).mem_nhds (axis_mem_basic _ (hr _))
    filter_upwards [hw'] with z hz a ha
    obtain ⟨⟨m, u⟩, h⟩ := toLex.surjective a.1
    have hlt : n < (ofLex a.1).1 := by
      by_contra! hh
      exact (hg a).2 (hw (Nat.succ_le_succ hh) (ha.symm ▸ hz))
    rw [← h] at hlt ⊢
    exact toLex_lt_toLex.mpr (.inl hlt)
  · intro U hu
    obtain ⟨n, h⟩ := hb U hu
    refine ⟨toLex (n, 0), fun a ha ↦ h (hw ?_ (hg a).1)⟩
    obtain ⟨⟨m, u⟩, hm⟩ := toLex.surjective a.1
    rw [← hm] at ha ⊢
    exact le_of_not_gt fun h' ↦ ha.not_gt (toLex_lt_toLex.mpr (.inl h'))

end TopologyByExample.LocalMore

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.LocalMoreRays
section _Consolidated_005

/-!
# Compatible local orders from ray coordinates

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore


variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [LinearOrder Y]
  [OrderTopology Y] [DenselyOrdered Y]

private theorem order_on {s : Set X} (p : X) (f : X → Y) (hf : Continuous f) (hi : InjOn f s)
    (ordinary : ∀ x ∈ s, x ≠ p → ∀ U ∈ 𝓝 x, f '' (s ∩ U) ∈ 𝓝 (f x))
    (special : p ∈ s → ∀ U ∈ 𝓝 p, ∃ V ∈ 𝓝 (f p), ∀ z ∈ s, f z ∈ V → z ∈ U)
    (left : p ∈ s → ∀ b < f p, ∃ z ∈ s, f z ∈ Ioo b (f p))
    (right : p ∈ s → ∀ b > f p, ∃ z ∈ s, f z ∈ Ioo (f p) b) :
    ∃ o : LinearOrder s, @OrderTopology s _ o.toPreorder := by
  let g : s → Y := f ∘ Subtype.val
  have hinj : Function.Injective g := fun _ _ h ↦ Subtype.ext (hi (Subtype.property _)
    (Subtype.property _) h)
  have he : IsInducing g := by
    apply isInducing_iff_nhds.mpr
    intro x
    refine le_antisymm (((hf.comp continuous_subtypeVal).tendsto x).le_comap) ?_
    rw [nhds_subtype_eq_comap]
    intro A ha
    obtain ⟨U, hu, hsub⟩ := mem_comap.mp ha
    by_cases h : x.val = p
    · rw [show g x = f p by simp [g, h]]
      rw [h] at hu
      obtain ⟨V, hv, hv'⟩ := special (h ▸ x.property) U hu
      exact mem_comap.mpr ⟨V, hv, fun z hz ↦ hsub (hv' z z.property hz)⟩
    refine mem_comap.mpr ⟨_, ordinary _ x.property h U hu, ?_⟩
    rintro z ⟨y, ⟨hy, hy'⟩, he⟩
    exact hsub (show z.val ∈ U from (hi hy z.property he) ▸ hy')
  let := LinearOrder.lift' g hinj
  refine ⟨inferInstance, ⟨he.eq_induced.trans ?_⟩⟩
  refine (induced_orderTopology' g (fun {_ _} ↦ Iff.rfl) ?_ ?_).topology_eq_generate_intervals
  · rintro ⟨x, hx⟩ b (hb : b < f x)
    have ht : ∃ z ∈ s, f z ∈ Ioo b (f x) := by
      by_cases h : x = p
      · subst x; exact left hx b hb
      have hh : f x ∈ closure (Ioo b (f x)) := by rw [closure_Ioo hb.ne]; exact ⟨hb.le, le_rfl⟩
      obtain ⟨_, ⟨z, ⟨hz, -⟩, rfl⟩, h'⟩ :=
        mem_closure_iff_nhds.mp hh _ (ordinary x hx h _ univ_mem)
      exact ⟨z, hz, h'⟩
    obtain ⟨z, hz, hl, hr⟩ := ht
    exact ⟨⟨z, hz⟩, hr, hl.le⟩
  · rintro ⟨x, hx⟩ b (hb : f x < b)
    have ht : ∃ z ∈ s, f z ∈ Ioo (f x) b := by
      by_cases h : x = p
      · subst x; exact right hx b hb
      have hh : f x ∈ closure (Ioo (f x) b) := by rw [closure_Ioo hb.ne]; exact ⟨le_rfl, hb.le⟩
      obtain ⟨_, ⟨z, ⟨hz, -⟩, rfl⟩, h'⟩ :=
        mem_closure_iff_nhds.mp hh _ (ordinary x hx h _ univ_mem)
      exact ⟨z, hz, h'⟩
    obtain ⟨z, hz, hl, hr⟩ := ht
    exact ⟨⟨z, hz⟩, hl, hr.le⟩

omit [LinearOrder Y] [OrderTopology Y] [DenselyOrdered Y] in
private theorem ordinary_of_open {Z : Type*} [TopologicalSpace Z] {e : Z → X}
    {f : X → Y} (he : Continuous e) (ho : IsOpenMap (f ∘ e)) {s : Set X} (hs : IsOpen s)
    {x : X} (hx : x ∈ s) (hr : x ∈ range e) (U : Set X) (hu : U ∈ 𝓝 x) :
    f '' (s ∩ U) ∈ 𝓝 (f x) := by
  obtain ⟨z, rfl⟩ := hr
  refine mem_of_superset (ho.image_mem_nhds (he.tendsto z (inter_mem (hs.mem_nhds hx) hu))) ?_
  rintro _ ⟨y, hy, rfl⟩
  exact ⟨e y, hy, rfl⟩


open DeletedSequenceOfIntervals in
/-- Away from zero use the punctured line. At zero use the complement
of the deleted intervals, with zero approached from both sides. -/
theorem intervals : LocallyOrderableSpace DeletedSequenceOfIntervals := by
  constructor
  intro x
  let p := toReal.symm 0
  obtain ⟨s, hs, hx, hp⟩ : ∃ s, IsOpen s ∧ x ∈ s ∧
      (p ∈ s → s = toReal ⁻¹' aSetᶜ) := by
    by_cases h : x = p
    · subst x
      exact ⟨_, isOpen_compl_aSet, toReal_symm_zero_notMem, fun _ ↦ rfl⟩
    · exact ⟨_, isOpen_preimage_toReal (isOpen_compl_singleton (x := (0 : ℝ))),
        fun he ↦ h (toReal.injective he), fun k ↦ (k rfl).elim⟩
  refine ⟨s, hs.mem_nhds hx, order_on p toReal continuous_toReal toReal.injective.injOn
    ?_ ?_ ?_ ?_⟩
  · intro y hy hn U hu
    have h : toReal y ≠ 0 := fun he ↦ hn (toReal.injective he)
    rw [toReal.image_eq_preimage_symm]
    exact preimage_mem_nhds h (by simpa using inter_mem (hs.mem_nhds hy) hu)
  · intro h U hu
    obtain ⟨r, hr, ht⟩ := nhds_zero_basis.mem_iff.mp hu
    exact ⟨Ioo (-r) r, Ioo_mem_nhds (neg_lt_zero.mpr hr) hr,
      fun z hz hv ↦ ht ⟨hv, (hp h ▸ hz : z ∈ toReal ⁻¹' aSetᶜ)⟩⟩
  · intro h b hb
    obtain ⟨t, ht, ht'⟩ := exists_between (show b < 0 from hb)
    rw [hp h]
    exact ⟨toReal.symm t, fun hn ↦ (pos_of_mem_aSet hn).not_ge ht'.le, ht, ht'⟩
  · intro h b hb
    obtain ⟨t, ht, ht', hlt⟩ := exists_pos_mem_of_mem_nhds
      ((isOpen_preimage_toReal (isOpen_Iio (a := b))).mem_nhds hb)
    rw [hp h]
    exact ⟨toReal.symm t, ht', ht, hlt⟩

open ModifiedTelophase in
/-- At infinity, deleting one endpoint and the corresponding parity leaves
a cofinal subset of the extended nonnegative reals. -/
theorem modified_telo : LocallyOrderableSpace ModifiedTelophase := by
  constructor
  intro p
  rcases eq_top_or_eq_emb p with ⟨i, rfl⟩ | ⟨x, rfl⟩
  · have cases' (z) (hz : z ∈ S i) : z = top i ∨ ∃ t, z = emb t := by
      rcases eq_top_or_eq_emb z with ⟨j, rfl⟩ | h
      · by_cases h : j = i
        · exact .inl (by rw [h])
        have he : j = !i := by cases j <;> cases i <;> simp_all
        exact (top_not_mem_S i (he ▸ hz)).elim
      exact .inr h
    refine ⟨S i, (isOpen_S i).mem_nhds (top_mem_S i),
      order_on (top i) coord continuous_coord ?_ ?_ ?_ ?_ ?_⟩
    · intro a ha b hb he
      rcases cases' _ ha with rfl | ⟨u, rfl⟩ <;>
        rcases cases' _ hb with rfl | ⟨v, rfl⟩ <;> simp_all only
          [coord_top, coord_emb, ENNReal.coe_ne_top, ENNReal.coe_inj, ENNReal.top_ne_coe]
    · intro z hz he
      exact ordinary_of_open (f := coord) continuous_emb ENNReal.isOpenEmbedding_coe.isOpenMap
        (isOpen_S i) hz (by simpa only [mem_range, eq_comm] using (cases' _ hz).resolve_left he)
    · intro _ U hu
      obtain ⟨a, ha⟩ := exists_of_mem_nhds_top hu
      refine ⟨Ioi (a : ENNReal), Ioi_mem_nhds ENNReal.coe_lt_top, ?_⟩
      intro z hz hk
      rcases cases' z hz with rfl | ⟨t, rfl⟩
      · exact mem_of_mem_nhds hu
      · exact ha _ (ENNReal.coe_lt_coe.mp hk) ((emb_mem_S_iff _ _).mp hz)
    · intro _ b hb
      obtain ⟨a, rfl⟩ := WithTop.ne_top_iff_exists.mp (show b ≠ ⊤ from hb.ne)
      obtain ⟨y, hy, -, hn⟩ := exists_btwn_ne_nat (lt_add_one a)
      exact ⟨emb y, emb_mem_S_of_ne hn i, ENNReal.coe_lt_coe.mpr hy, ENNReal.coe_lt_top⟩
    · exact fun _ _ h ↦ (not_top_lt h).elim
  · have := LocallyOrderableSpace.of_orderable (X := NNReal) ⟨inferInstance, inferInstance⟩
    exact LocallyOrderableSpace.image isOpenEmbedding_emb x

open AlteredLongRay LongRay Prod.Lex in
/-- The positive portions of the ordinal blocks and the top point form
an orderable neighbourhood. -/
theorem altered : LocallyOrderableSpace AlteredLongRay := by
  constructor
  intro p
  rcases eq_infty_or_exists p with rfl | ⟨x, rfl⟩
  · obtain ⟨e, he, he'⟩ := ClosedLongRay.exists_homeomorph_withTop
    let f := e ∘ toClosedLongRay
    have htop : f infty = ⊤ := he'
    have hcoe (z : LongRay) : f (ofLongRay z) = z := he _
    have hopen : IsOpenMap (f ∘ ofLongRay) := by
      rw [show f ∘ ofLongRay = WithTop.some from funext hcoe]
      exact WithTop.isOpenEmbedding_coe.isOpenMap
    refine ⟨U ⊥, (isOpen_U _).mem_nhds (mem_insert _ _),
      order_on infty f (e.continuous.comp continuous_toClosedLongRay)
        (e.injective.comp toClosedLongRay_injective).injOn ?_ ?_ ?_ ?_⟩
    · intro z hz hn
      obtain ⟨y, rfl⟩ := (eq_infty_or_exists z).resolve_left hn
      exact ordinary_of_open continuous_ofLongRay hopen (isOpen_U _) hz (mem_range_self _)
    · intro _ V hv
      obtain ⟨a, -, ha⟩ := hasBasis_nhds_infty.mem_iff.mp hv
      let y : LongRay := toLex (a, icoZero)
      refine ⟨Ioi (y : WithTop LongRay), Ioi_mem_nhds (by rw [htop]; exact WithTop.coe_lt_top _),
        fun z hz hh ↦ ha ?_⟩
      rcases hz with rfl | ⟨b, hb, rfl⟩
      · exact mem_insert _ _
      · rw [mem_Ioi, hcoe, WithTop.coe_lt_coe] at hh
        refine ofLongRay_mem_U.mpr ⟨?_, hb.2⟩
        obtain ⟨⟨c, t⟩, rfl⟩ := toLex.surjective b
        rcases toLex_lt_toLex.mp hh with h | ⟨h, -⟩
        · exact h.le
        · exact le_of_eq h
    · intro _ b hb
      rw [htop] at hb
      obtain ⟨b, rfl⟩ := WithTop.ne_top_iff_exists.mp hb.ne
      obtain ⟨⟨a, t⟩, rfl⟩ := toLex.surjective b
      let z : LongRay := toLex (Order.succ a, icoHalf)
      have hz : toLex (a, t) < z := toLex_lt_toLex.mpr (.inl (Order.lt_succ _))
      refine ⟨ofLongRay z, ofLongRay_mem_U.mpr
        (upper_anti bot_le (toLex_half_mem_upper _)), ?_⟩
      rw [hcoe, htop]
      exact ⟨WithTop.coe_lt_coe.mpr hz, WithTop.coe_lt_top _⟩
    · intro _ b hb
      rw [htop] at hb
      exact (not_top_lt hb).elim
  · have := LocallyOrderableSpace.of_orderable (X := LongRay) ⟨inferInstance, inferInstance⟩
    exact LocallyOrderableSpace.image isOpenEmbedding_ofLongRay x

end TopologyByExample.LocalMore

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.LocalMoreThin
section _Consolidated_006

/-!
# Connected subsets with empty interior in orderable neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore


private theorem has_interior {X : Type*} [LinearOrder X] [TopologicalSpace X] [OrderTopology X]
    {s : Set X} (hs : IsPreconnected s) (hi : s.Infinite) :
    ∃ x ∈ s, s ∈ 𝓝 x := by
  classical
  have between {a b c : X} (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) (h : a < b)
      (h' : b < c) : ∃ x ∈ s, s ∈ 𝓝 x :=
    ⟨b, hb, mem_of_superset (Ioo_mem_nhds h h')
      (Ioo_subset_Icc_self.trans (hs.ordConnected.out ha hc))⟩
  obtain ⟨a, ha, b, hb, hab⟩ : ∃ a ∈ s, ∃ b ∈ s, a < b := by
    obtain ⟨a, ha⟩ := hi.nonempty
    obtain ⟨b, hb, h⟩ := hi.exists_notMem_finset {a}
    rcases lt_or_gt_of_ne (show b ≠ a by simpa using h) with h | h
    · exact ⟨_, hb, _, ha, h⟩
    · exact ⟨_, ha, _, hb, h⟩
  obtain ⟨c, hc, h⟩ := hi.exists_notMem_finset {a, b}
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at h
  rcases lt_or_gt_of_ne h.1 with h' | h'
  · exact between hc ha hb h' hab
  rcases lt_or_gt_of_ne h.2 with h'' | h''
  · exact between ha hc hb h' h''
  · exact between ha hb hc hab h''

private theorem thin {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T1Space X]
    [LocallyConnectedSpace X] (x : X) [(𝓝[≠] x).NeBot] {f : X → Y} (hf : Continuous f)
    (hi : Function.Injective f) (h : ∀ᶠ z in 𝓝 x, range f ∉ 𝓝 (f z)) :
    ¬ LocallyOrderableSpace Y := by
  intro hl
  obtain ⟨U, hu, o, ho⟩ := hl.out (f x)
  obtain ⟨W, hw, hc, hs⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    (inferInstance : LocallyConnectedSpace X) x _
      (inter_mem (hf.continuousAt.preimage_mem_nhds (interior_mem_nhds.mpr hu)) h)
  let g : W → U := fun z ↦ ⟨f z, interior_subset (hs z.property).1⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  have hinj : Function.Injective g := fun _ _ e ↦ Subtype.ext (hi (congrArg Subtype.val e))
  have : PreconnectedSpace W := isPreconnected_iff_preconnectedSpace.mp hc
  have : Infinite W := (infinite_of_mem_nhds x hw).to_subtype
  obtain ⟨_, ⟨z, rfl⟩, hz⟩ := has_interior (isPreconnected_range hg)
    (infinite_range_of_injective hinj)
  rw [nhds_subtype_eq_comap] at hz
  obtain ⟨V, hv, hsV⟩ := mem_comap.mp hz
  apply (hs z.property).2
  refine mem_of_superset (inter_mem hv (mem_interior_iff_mem_nhds.mp (hs z.property).1)) ?_
  rintro y ⟨h₁, h₂⟩
  obtain ⟨w, he⟩ := hsV (show (⟨y, h₂⟩ : U) ∈ _ from h₁)
  exact ⟨w.val, congrArg Subtype.val he⟩

open AlexandroffDuplicate in
/-- The inner circle has no relative interior at any point of the duplicate. -/
theorem concentric : ¬ LocallyOrderableSpace ConcentricCircles := by
  have := Circle.nontrivial
  apply thin (1 : Circle) continuous_inner (fun _ _ h ↦ inner_inj.mp h)
  apply Eventually.of_forall
  intro y hy
  obtain ⟨W, hw, hs⟩ := mem_nhds_inner_iff.mp hy
  obtain ⟨z, hz, hn⟩ := (infinite_of_mem_nhds y hw).exists_notMem_finset {y}
  obtain ⟨w, he⟩ := hs (outer z) hz (fun he ↦ hn (by simp [outer_inj.mp he]))
  exact inner_ne_outer _ _ he

open NestedRectangles in
/-- The vertical limit line has empty interior even near its midpoint. -/
theorem nested : ¬ LocallyOrderableSpace NestedRectangles := by
  let f : ℝ → NestedRectangles := fun t ↦ ⟨(1, t), .inl (show |(1 : ℝ)| = 1 from abs_one)⟩
  have hc : Continuous f := (continuous_const.prodMk continuous_id).subtype_mk _
  have hi : Function.Injective f := fun _ _ h ↦ congrArg
    (fun z : NestedRectangles ↦ z.val.2) h
  apply thin 0 hc hi
  filter_upwards [Ioo_mem_nhds (show (-1 : ℝ) < 0 by norm_num) one_pos] with t ht
  intro h
  let g : ℕ → NestedRectangles := fun n ↦ ⟨(halfWidth n, t), .inr <|
    mem_iUnion.mpr ⟨n, .inl ⟨abs_of_pos (halfWidth_pos n),
      (abs_lt.mpr ht).le.trans (by simp)⟩⟩⟩
  have hg : Tendsto g atTop (𝓝 (f t)) :=
    tendsto_subtype_rng.mpr (tendsto_halfWidth.prodMk_nhds tendsto_const_nhds)
  obtain ⟨n, u, hu⟩ := (hg.eventually (eventually_mem_set.mpr h)).exists
  exact (halfWidth_lt_one n).ne' (congrArg (fun z : NestedRectangles ↦ z.val.1) hu)

end TopologyByExample.LocalMore

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.LocalOrderMonotone
section _Consolidated_007

/-!
# Monotone normality from connected ordered charts

Well-order the underlying set. On each side of a point in an ordered
chart, stop before the first point of that side in the well-order.
Two intersecting neighbourhoods violating cross membership would have
to pass each other's stopping points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.LocalOrderMonotone

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private def Inside [LinearOrder X] (x : X) (U : Set X) (z p : X) : Prop :=
  (∃ K O : Set X, IsClosed K ∧ IsOpen O ∧ z ∈ O ∧ O ⊆ K ∧ K ⊆ U ∧
    ∀ t ∈ K, t ∉ O → t = x ∨ t = p) ∧
  ∃ S : Set X, IsPreconnected S ∧ x ∈ S ∧ z ∈ S ∧ S ⊆ U ∧ ∀ t ∈ S, t ≠ x → p < t

private theorem cross [LinearOrder X] {x y z p q : X} {U V : Set X}
    (hp : Inside x U z p) (hq : Inside y V z q) (hx : x ∉ V) (hy : y ∉ U) : q < p := by
  obtain ⟨K, O, hk, ho, hz, hok, hku, hb⟩ := hp.1
  obtain ⟨S, hs, hys, hzs, hsv, hlt⟩ := hq.2
  have h : ∃ t ∈ S, t ∈ K ∧ t ∉ O := by
    by_contra! hn
    have hcov : S ⊆ O ∪ Kᶜ := fun t ht ↦ or_iff_not_imp_right.mpr fun hn' ↦
      hn t ht (not_not.mp hn')
    obtain ⟨t, _, hto, htk⟩ := hs O Kᶜ ho hk.isOpen_compl hcov ⟨z, hzs, hz⟩
      ⟨y, hys, fun h ↦ hy (hku h)⟩
    exact htk (hok hto)
  obtain ⟨t, hts, htk, hto⟩ := h
  rcases hb t htk hto with rfl | rfl
  · exact (hx (hsv hts)).elim
  exact hlt _ hts fun h ↦ hy (h ▸ hku htk)

private theorem interval [LinearOrder Y] [OrderTopology Y] [PreconnectedSpace Y]
    (a b : Y) (hab : a ≤ b) : IsPreconnected (Icc a b) := by
  let f (t : Y) := max a (min b t)
  have hf : Continuous f := continuous_const.max (continuous_const.min continuous_id)
  have he : f '' univ = Icc a b := by
    apply Subset.antisymm
    · rintro _ ⟨t, _, rfl⟩
      exact ⟨le_max_left _ _, max_le hab (min_le_left _ _)⟩
    exact fun t ht ↦ ⟨t, trivial, by simp only [f, min_eq_right ht.2,
      max_eq_right ht.1]⟩
  exact he ▸ isPreconnected_univ.image f hf.continuousOn

private theorem side [T2Space X] [LinearOrder X] (wf : WellFounded ((· < ·) : X → X → Prop))
    [LinearOrder Y] [OrderTopology Y] [ConnectedSpace Y]
    {f : Y → X} (hf : IsOpenEmbedding f) {U : Set X} (hu : range f ⊆ U) (a : Y) :
    ∀ᶠ b in 𝓝 a, a < b → ∃ p, Inside (f a) U (f b) p := by
  by_cases h : (f '' Ioi a).Nonempty
  · obtain ⟨d, had, he⟩ := wf.min_mem (f '' Ioi a) h
    filter_upwards [isOpen_Iio.mem_nhds (show a ∈ Iio d from had)] with b hb hab
    refine ⟨f d, ⟨f '' Icc a d, f '' Ioo a d,
      ((isCompact_Icc_of_preconnected a d).image hf.continuous).isClosed,
      hf.isOpenMap _ isOpen_Ioo, ⟨b, ⟨hab, hb⟩, rfl⟩, image_mono Ioo_subset_Icc_self,
      (image_subset_range _ _).trans hu, ?_⟩, f '' Icc a b,
      (interval a b hab.le).image f hf.continuous.continuousOn,
      mem_image_of_mem _ (left_mem_Icc.mpr hab.le),
      mem_image_of_mem _ (right_mem_Icc.mpr hab.le), (image_subset_range _ _).trans hu, ?_⟩
    · rintro _ ⟨t, ht, rfl⟩ hn
      by_cases ha : a = t
      · exact .inl (congrArg f ha.symm)
      right
      exact congrArg f (ht.2.eq_or_lt.resolve_right fun htd ↦
        hn ⟨t, ⟨lt_of_le_of_ne ht.1 ha, htd⟩, rfl⟩)
    rintro _ ⟨t, ht, rfl⟩ hne
    have hat : a < t := lt_of_le_of_ne ht.1 fun h ↦ hne (congrArg f h.symm)
    have htd : t < d := lt_of_le_of_lt ht.2 hb
    refine lt_of_le_of_ne ?_ (fun h ↦ htd.ne (hf.injective h.symm))
    rw [he]
    exact le_of_not_gt (wf.not_lt_min _ (mem_image_of_mem f hat))
  exact Eventually.of_forall fun b hb ↦ (h ⟨f b, b, hb, rfl⟩).elim

private theorem small [T2Space X] [LinearOrder X] (wf : WellFounded ((· < ·) : X → X → Prop))
    [LinearOrder Y] [OrderTopology Y] [ConnectedSpace Y]
    {f : Y → X} (hf : IsOpenEmbedding f) {U : Set X} (hu : range f ⊆ U) (a : Y) :
    {z | z = f a ∨ ∃ p, Inside (f a) U z p} ∈ 𝓝 (f a) := by
  rw [← hf.map_nhds_eq]
  apply mem_map.mpr
  have hr := side wf hf hu a
  have : ConnectedSpace Yᵒᵈ := (inferInstance : ConnectedSpace Y)
  have hl := side (Y := Yᵒᵈ) wf (f := f) hf hu a
  filter_upwards [hr, hl] with b hb hb'
  rcases lt_trichotomy a b with hab | hab | hab
  · exact .inr (hb hab)
  · exact .inl (congrArg f hab.symm)
  exact .inr (hb' hab)

universe u

private theorem chart {Z : Type u} [TopologicalSpace Z] [LocallyConnectedSpace Z]
    [LocallyOrderableSpace Z] (x : Z) (U : Set Z) (ho : IsOpen U) (hx : x ∈ U) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (_ : LinearOrder Y),
      OrderTopology Y ∧ ConnectedSpace Y ∧
        ∃ f : Y → Z, IsOpenEmbedding f ∧ range f ⊆ U ∧ x ∈ range f := by
  obtain ⟨V, hv, o, ht⟩ := LocallyOrderableSpace.out x
  obtain ⟨W, ⟨hw, hxw, hc⟩, hs⟩ := (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp
    (inter_mem (ho.mem_nhds hx) hv)
  let B := (Subtype.val : V → Z) ⁻¹' W
  have he : Subtype.val '' B = W := image_preimage_eq_of_subset (by
    rw [Subtype.range_coe]
    exact hs.trans inter_subset_right)
  have hB : IsPreconnected B := IsInducing.subtypeVal.isPreconnected_image.mp
    (he.symm ▸ hc.isPreconnected)
  have : OrdConnected B := hB.ordConnected
  have : ConnectedSpace B := isConnected_iff_connectedSpace.mp
    ⟨⟨⟨x, mem_of_mem_nhds hv⟩, hxw⟩, hB⟩
  let f : B → Z := Subtype.val ∘ Subtype.val
  have hr : range f = W := (range_comp _ _).trans (by rw [Subtype.range_coe, he])
  have hf : IsOpenEmbedding f :=
    ⟨IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal, hr.symm ▸ hw⟩
  exact ⟨B, inferInstance, inferInstance, inferInstance, inferInstance, f, hf,
    hr.subset.trans (hs.trans inter_subset_left), hr.symm ▸ hxw⟩

/-- Every Hausdorff locally connected locally orderable space is monotonically normal. -/
theorem monotone [T2Space X] [LocallyConnectedSpace X] [LocallyOrderableSpace X] :
    MonotonicallyNormalSpace X := by
  classical
  let _ : LinearOrder X := linearOrderOfSTO WellOrderingRel
  have wf : WellFounded ((· < ·) : X → X → Prop) := IsWellOrder.wf (r := WellOrderingRel)
  let μ (x : X) (U : Set X) := interior {z | z = x ∨ ∃ p, Inside x U z p}
  refine ⟨⟨μ, fun x U ho hx ↦ ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr ?_⟩, ?_⟩⟩
  · obtain ⟨Y, t, o, ht, hc, f, hf, hu, a, rfl⟩ := chart x U ho hx
    exact small wf hf hu a
  intro x U _ _ y V _ _ h
  obtain ⟨z, hz, hz'⟩ := h
  have sub {a : X} {S : Set X} (ha : a ∈ S) : μ a S ⊆ S := by
    intro t ht
    rcases interior_subset ht with h | ⟨p, hp⟩
    · exact h ▸ ha
    obtain ⟨_, _, _, _, hto, ho, hs, _⟩ := hp.1
    exact hs (ho hto)
  by_contra! hn
  rcases interior_subset hz with rfl | ⟨p, hp⟩
  · exact hn.1 (sub (by assumption) hz')
  rcases interior_subset hz' with rfl | ⟨q, hq⟩
  · exact hn.2 (sub (by assumption) hz)
  exact (cross hp hq hn.1 hn.2).asymm (cross hq hp hn.2 hn.1)

end TopologyByExample.LocalOrderMonotone

end

end _Consolidated_007
