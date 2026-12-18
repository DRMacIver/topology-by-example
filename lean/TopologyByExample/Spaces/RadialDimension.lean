/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.RadialMetric
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesDimDecomp

/-!
# Finite dimension of the radial metric

Written with Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Set Topology

namespace TopologyByExample.RadialMetric

private def line (z : ℂ) : Set ℂ := {w | Coll z w}

private theorem line_unique {x z : ℂ} (hx : x ≠ 0) (hz : z ≠ 0) (h : x ∈ line z) :
    line z = line x := by
  ext w
  change Coll z w ↔ Coll x w
  exact ⟨fun hw ↦ (coll_comm.mp (show Coll z x from h)).trans hw hz,
    fun hw ↦ (show Coll z x from h).trans hw hx⟩

private abbrev Lines := {L : Set ℂ // ∃ z : ℂ, z ≠ 0 ∧ L = line z}

private theorem line_closed (L : Lines) : IsClosed L.val := by
  obtain ⟨L, z, _, rfl⟩ := L
  exact isClosed_eq (continuous_const.mul Complex.continuous_im)
    (continuous_const.mul Complex.continuous_re)

private theorem line_continuous (L : Lines) :
    Continuous (fun x : L.val ↦ toRad x.val) := by
  obtain ⟨L, z, hz, rfl⟩ := L
  apply Isometry.continuous
  apply Isometry.of_dist_eq
  intro x y
  rw [dist_eq, rdist_of_coll, Subtype.dist_eq, dist_eq_norm]
  exact (coll_comm.mp (show Coll z x.val from x.property)).trans y.property hz

private theorem line_open (L : Lines) {V : Set L.val} (ho : IsOpen V) :
    IsOpen ((fun x : L.val ↦ toRad x.val) '' V \ {toRad 0}) := by
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨L, z, hz, rfl⟩ := L
  apply Metric.isOpen_iff.mpr
  rintro _ ⟨⟨⟨x, hx⟩, hxU, rfl⟩, hx0⟩
  have hxn : x ≠ 0 := fun h ↦ hx0 (congrArg toRad h)
  obtain ⟨r, hr, hrU⟩ := Metric.isOpen_iff.mp hu x hxU
  refine ⟨min r ‖x‖, lt_min hr (norm_pos_iff.mpr hxn), ?_⟩
  intro p hp
  obtain ⟨y, rfl⟩ := toRad.surjective p
  change dist (toRad y) (toRad x) < min r ‖x‖ at hp
  rw [dist_eq, lt_min_iff] at hp
  have hy : Coll y x := by
    by_contra h
    rw [rdist_of_not_coll h] at hp
    exact (not_lt_of_ge (le_add_of_nonneg_left (norm_nonneg y))) hp.2
  have hyL : y ∈ line z := (show Coll z x from hx).trans (coll_comm.mp hy) hxn
  refine ⟨⟨⟨y, hyL⟩, hrU ?_, rfl⟩, ?_⟩
  · rw [Metric.mem_ball, dist_eq_norm]
    exact (norm_sub_le_rdist y x).trans_lt hp.1
  · intro he
    have hy0 : y = 0 := toRad.injective he
    rw [hy0, rdist_comm, rdist_zero_right] at hp
    exact lt_irrefl _ hp.2

/-- Shrink a cover on each radial line separately and retain one set for the origin. -/
theorem finiteDimensional : FiniteDimensionalSpace RadialMetric := by
  classical
  have hd : FiniteDimensionalSpace ℂ :=
    (Homeomorph.finiteDimensionalSpace_iff Complex.equivRealProdCLM.toHomeomorph).mpr
      PolishSpaces.plane_finiteDimensional
  obtain ⟨n, hn⟩ := hd.out
  refine ⟨n + 1, fun m U ho hc ↦ ?_⟩
  have hL (L : Lines) : CoveringDimLe L.val n :=
    PolishSpaces.coveringDimLe_of_isClosedEmbedding (line_closed L).isClosedEmbedding_subtypeVal hn
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ (toRad 0) : toRad 0 ∈ ⋃ i, U i)
  let f (L : Lines) : L.val → RadialMetric := fun x ↦ toRad x.val
  choose V hVo hVU hVc hVn using fun L ↦
    hL L m (fun i ↦ f L ⁻¹' U i) (fun i ↦ (ho i).preimage (line_continuous L))
      (by rw [← preimage_iUnion, hc, preimage_univ])
  let W (i : Fin m) := if i = j then U i else ⋃ L, f L '' V L i \ {toRad 0}
  refine ⟨W, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · unfold W
    split
    · exact ho i
    exact isOpen_iUnion fun L ↦ line_open L (hVo L i)
  · unfold W
    split
    · exact Subset.rfl
    exact iUnion_subset fun L ↦ sdiff_subset.trans (image_subset_iff.mpr (hVU L i))
  · obtain ⟨x, rfl⟩ := toRad.surjective x
    by_cases hx : x = 0
    · exact mem_iUnion.mpr ⟨j, by simpa [W, hx] using hj⟩
    let L : Lines := ⟨line x, x, hx, rfl⟩
    let p : L.val := ⟨x, coll_self x⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp ((hVc L).symm ▸ mem_univ p : p ∈ ⋃ i, V L i)
    refine mem_iUnion.mpr ⟨i, ?_⟩
    unfold W
    split
    · exact hVU L i hi
    exact mem_iUnion.mpr ⟨L, ⟨p, hi, rfl⟩, fun he ↦ hx (toRad.injective he)⟩
  · obtain ⟨x, rfl⟩ := toRad.surjective x
    by_cases hx : x = 0
    · have hs : {i | toRad x ∈ W i} ⊆ {j} := by
        intro i hi
        by_contra hne
        change i ≠ j at hne
        change toRad x ∈ W i at hi
        simp only [W, ite_eq_right hne] at hi
        obtain ⟨_, _, h⟩ := mem_iUnion.mp hi
        exact h (congrArg toRad hx)
      exact (ncard_le_ncard hs).trans (by simp)
    let L : Lines := ⟨line x, x, hx, rfl⟩
    let p : L.val := ⟨x, coll_self x⟩
    have hs : {i | toRad x ∈ W i} ⊆ insert j {i | p ∈ V L i} := by
      intro i hi
      by_cases he : i = j
      · exact Or.inl he
      change toRad x ∈ W i at hi
      simp only [W, ite_eq_right he] at hi
      obtain ⟨K, ⟨q, hq, eq⟩, _⟩ := mem_iUnion.mp hi
      have hqx : q.val = x := toRad.injective eq
      have hxK : x ∈ K.val := hqx ▸ q.property
      have hKL : K = L := by
        obtain ⟨z, hz, hK⟩ := K.property
        exact Subtype.ext (hK.trans (line_unique hx hz (hK ▸ hxK)))
      subst K
      exact Or.inr ((show q = p from Subtype.ext hqx) ▸ hq)
    exact (ncard_le_ncard hs).trans ((ncard_insert_le _ _).trans
      (Nat.add_le_add_right (hVn L p) 1))

private theorem zero_piece {A : Set ℂ} (hA : ZeroDimensionalSpace A) :
    ZeroDimensionalSpace (toRad.symm ⁻¹' A) := by
  let Y := toRad.symm ⁻¹' A
  let f : Y → A := fun y ↦ ⟨toRad.symm y.val, y.property⟩
  have hf : Continuous f := (continuous_symm_toRad.comp continuous_subtypeVal).subtype_mk _
  have hbase := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp hA
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  intro x U hx ho
  obtain ⟨r, hr, hU⟩ := Metric.isOpen_iff.mp ho x hx
  let z := (f x).val
  have sub (C : Set A) (hC : C ⊆ Metric.ball (f x) r) (y : Y) (hy : f y ∈ C)
      (hyz : Coll z (f y).val) : y ∈ U := by
    apply hU
    change rdist (f y).val z < r
    rw [rdist_of_coll (coll_comm.mp hyz), ← dist_eq_norm]
    exact hC hy
  by_cases hz : z = 0
  · obtain ⟨C, hc, hxc, hcr⟩ := hbase.exists_subset_of_mem_open
      (Metric.mem_ball_self (x := f x) hr) Metric.isOpen_ball
    exact ⟨f ⁻¹' C, hc.preimage hf, hxc, fun y hy ↦
      sub C hcr y hy (hz.symm ▸ coll_zero_left _)⟩
  let L : Lines := ⟨line z, z, hz, rfl⟩
  let B : Set A := Metric.ball (f x) r \ (Subtype.val ⁻¹' {0})
  have hb : IsOpen B := Metric.isOpen_ball.sdiff (isClosed_singleton.preimage continuous_subtypeVal)
  obtain ⟨C, hc, hxc, hcr⟩ := hbase.exists_subset_of_mem_open
    (show f x ∈ B from ⟨Metric.mem_ball_self hr, hz⟩) hb
  let D : Set Y := (f ⁻¹' C) ∩ ((Subtype.val ∘ f) ⁻¹' L.val)
  have hd : IsClosed D :=
    (hc.isClosed.preimage hf).inter ((line_closed L).preimage (continuous_subtypeVal.comp hf))
  have he : D = (f ⁻¹' C) ∩ (Subtype.val ⁻¹'
      ((fun y : L.val ↦ toRad y.val) '' univ \ {toRad 0})) := by
    ext y
    constructor
    · rintro ⟨hy, hyl⟩
      exact ⟨hy, ⟨⟨(f y).val, hyl⟩, trivial, toRad.apply_symm_apply _⟩,
        fun e ↦ (hcr hy).2 (toRad.injective ((toRad.apply_symm_apply y.val).trans e))⟩
    · rintro ⟨hy, ⟨w, _, hw⟩, _⟩
      have e : (f y).val = w.val := toRad.injective ((toRad.apply_symm_apply y.val).trans hw.symm)
      exact ⟨hy, show (f y).val ∈ L.val from e.symm ▸ w.property⟩
  have hdo : IsOpen D := he.symm ▸ (hc.isOpen.preimage hf).inter
    ((line_open L isOpen_univ).preimage continuous_subtypeVal)
  exact ⟨D, ⟨hd, hdo⟩, ⟨hxc, coll_self z⟩, fun y hy ↦
    sub C (hcr.trans sdiff_subset) y hy.1 hy.2⟩

/-- The radial copies of a countable zero-dimensional cover of the plane still work. -/
theorem countableDimensional : CountableDimensionalSpace RadialMetric := by
  have : FiniteDimensionalSpace ℂ :=
    (Homeomorph.finiteDimensionalSpace_iff Complex.equivRealProdCLM.toHomeomorph).mpr
      PolishSpaces.plane_finiteDimensional
  have h : CountableDimensionalSpace ℂ :=
    PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
  obtain ⟨A, hc, hz⟩ := h.out
  exact ⟨fun n ↦ toRad.symm ⁻¹' A n, by rw [← preimage_iUnion, hc, preimage_univ],
    fun n ↦ zero_piece (hz n)⟩

end TopologyByExample.RadialMetric
