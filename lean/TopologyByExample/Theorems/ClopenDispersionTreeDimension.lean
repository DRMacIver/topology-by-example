/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ClopenDispersionTree
public import TopologyByExample.Theorems.FiniteZeroCover
public import TopologyByExample.Theorems.PolishSpacesDimDecomp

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
