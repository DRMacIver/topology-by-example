/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
import Mathlib.Topology.ClopenBox
import TopologyByExample.OpenProblems.Resolved.RigidHomeo
import TopologyByExample.Spaces.RigidSplit.Measure
import TopologyByExample.OpenProblems.Resolved.RigidMoves

/-!
# A homogeneous zero-dimensional compact space that is not M-compact

A compact Hausdorff space is M-compact if its homeomorphism group with the compact-open topology is
a minimal topological group. Let `K` be the group of sequences of integers modulo two with
the points of a rigid subgroup doubled. This is a homogeneous zero-dimensional compact Hausdorff
space. It is not metrizable, because uncountably many pairs of points have the same projection
and a clopen set separates finitely many of these pairs only.

Every homeomorphism of `K` preserves the Haar measure of the projections of clopen sets. So the
homeomorphism group acts by isometries on the clopen sets, where the distance of two sets is the
measure of the symmetric difference. The topology of pointwise convergence of this action is a
Hausdorff group topology that is coarser than the compact-open topology. It is strictly coarser:
there are homeomorphisms that interchange a point of a clopen set and a point of the complement and
fix all points outside a set of arbitrarily small measure.

The question is Question 4.30 in the survey of D. Dikranjan and M. Megrelishvili, *Minimality
conditions in topological groups*, in *Recent Progress in General Topology III*.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Function Filter Topology
open scoped ENNReal symmDiff

namespace TopologyByExample.OpenProblems.Resolved.RigidMinimal

open RigidGroup _root_.TopologyByExample.RigidSplit

theorem isClopen_image (g : Split ≃ₜ Split) {C : Set Split} (hC : IsClopen C) :
    IsClopen (g '' C) :=
  ⟨g.isClosedMap C hC.isClosed, g.isOpenMap C hC.isOpen⟩

theorem isClopen_symmDiff {C D : Set Split} (hC : IsClopen C) (hD : IsClopen D) :
    IsClopen (C ∆ D) := by
  rw [Set.symmDiff_def, sdiff_eq, sdiff_eq]
  exact (hC.inter hD.compl).union (hD.inter hC.compl)

/-- Homeomorphisms preserve the measure of clopen sets. -/
theorem size_image (g : Split ≃ₜ Split) {C : Set Split} (hC : IsClopen C) :
    size (g '' C) = size C := by
  refine le_antisymm ?_ (size_le_image hC g.continuous.continuousOn g.injective.injOn)
  have h := size_le_image (isClopen_image g hC) g.symm.continuous.continuousOn
    g.symm.injective.injOn
  rwa [← image_comp, show (g.symm : Split → Split) ∘ g = id from
    funext g.symm_apply_apply, image_id] at h

/-- The clopen sets with the measure of the symmetric difference as distance. -/
def Shape : Type := {C : Set Split // IsClopen C}

instance : PseudoEMetricSpace Shape where
  edist C D := size (C.val ∆ D.val)
  edist_self C := by
    rw [symmDiff_self]
    exact size_empty
  edist_comm C D := congrArg size (symmDiff_comm _ _)
  edist_triangle C D E :=
    (size_mono (symmDiff_triangle C.val D.val E.val)).trans (size_union_le _ _)

theorem edist_def (C D : Shape) : edist C D = size (C.val ∆ D.val) := rfl

/-- The action of the homeomorphisms on the clopen sets. -/
def act (g : Split ≃ₜ Split) (C : Shape) : Shape := ⟨g '' C.val, isClopen_image g C.property⟩

theorem act_mul (g h : Split ≃ₜ Split) (C : Shape) : act (g * h) C = act g (act h C) :=
  Subtype.ext (image_comp g h C.val)

theorem edist_act (g : Split ≃ₜ Split) (C D : Shape) : edist (act g C) (act g D) = edist C D := by
  rw [edist_def, edist_def]
  change size ((g '' C.val) ∆ (g '' D.val)) = _
  rw [← image_symmDiff g.injective]
  exact size_image g (isClopen_symmDiff C.property D.property)

/-- The topology of pointwise convergence on the clopen sets. -/
abbrev coarse : TopologicalSpace (Split ≃ₜ Split) := .induced act inferInstance

theorem continuous_act (C : Shape) : @Continuous _ _ coarse _ fun g ↦ act g C :=
  let _ := coarse
  (continuous_apply (A := fun _ : Shape ↦ Shape) C).comp (continuous_induced_dom (f := act))

theorem tendsto_shape {ι : Type*} {l : Filter ι} {f : ι → Shape} {C : Shape} {u : ι → ℝ≥0∞}
    (hu : Tendsto u l (𝓝 0)) (h : ∀ i, edist (f i) C ≤ u i) : Tendsto f l (𝓝 C) :=
  tendsto_iff_edist_tendsto_0.2
    (tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hu (fun _ ↦ zero_le) h)

theorem coarse_group : @IsTopologicalGroup (Split ≃ₜ Split) coarse _ := by
  let _ := coarse
  have hd (g : Split ≃ₜ Split) (C : Shape) :
      Tendsto (fun h ↦ edist (act h C) (act g C)) (𝓝 g) (𝓝 0) :=
    tendsto_iff_edist_tendsto_0.1 ((continuous_act C).tendsto g)
  refine @IsTopologicalGroup.mk _ _ _ ⟨?_⟩ ⟨?_⟩
  · refine continuous_induced_rng.2 (continuous_pi fun C ↦ continuous_iff_continuousAt.2 ?_)
    rintro ⟨g, h⟩
    have h1 : Tendsto (fun p : (Split ≃ₜ Split) × (Split ≃ₜ Split) ↦
        edist (act p.2 C) (act h C) + edist (act p.1 (act h C)) (act g (act h C)))
        (𝓝 (g, h)) (𝓝 0) := by
      have := ((hd h C).comp (continuous_snd.tendsto (g, h))).add
        ((hd g (act h C)).comp (continuous_fst.tendsto (g, h)))
      rwa [add_zero] at this
    refine tendsto_shape h1 fun p ↦ ?_
    change edist (act (p.1 * p.2) C) (act (g * h) C) ≤ _
    rw [act_mul, act_mul, ← edist_act p.1 (act p.2 C)]
    exact edist_triangle _ _ _
  · refine continuous_induced_rng.2 (continuous_pi fun C ↦ continuous_iff_continuousAt.2 fun g ↦ ?_)
    refine tendsto_shape (hd g (act g⁻¹ C)) fun h ↦ le_of_eq ?_
    change edist (act h⁻¹ C) (act g⁻¹ C) = _
    have h1 (k : Split ≃ₜ Split) : act k (act k⁻¹ C) = C := by
      rw [← act_mul, mul_inv_cancel]
      exact Subtype.ext (image_id _)
    rw [← edist_act h, h1, h1, edist_comm]

theorem exists_ne {g : Split ≃ₜ Split} (hg : g ≠ 1) : ∃ C : Shape, 0 < edist (act g C) C := by
  obtain ⟨x, hx⟩ : ∃ x, g x ≠ x := by
    by_contra! h
    exact hg (Homeomorph.ext h)
  obtain ⟨C, ⟨hC, hxC⟩, h⟩ := (nhds_basis_isClopen x).mem_iff.1 (isOpen_ne.mem_nhds hx.symm)
  refine ⟨⟨C, hC⟩, size_pos (isClopen_symmDiff (isClopen_image g hC) hC).isOpen ⟨g x, ?_⟩⟩
  exact .inl ⟨⟨x, hxC, rfl⟩, fun h1 ↦ h h1 rfl⟩

theorem coarse_t2 : @T2Space (Split ≃ₜ Split) coarse := by
  let _ := coarse
  have := coarse_group
  refine IsTopologicalGroup.t2Space_of_one_sep fun g hg ↦ ?_
  obtain ⟨C, hC⟩ := exists_ne hg
  refine ⟨{h | edist (act h C) (act 1 C) < edist (act g C) C}, ?_, ?_⟩
  · have h1 := (EMetric.tendsto_nhds.1 ((continuous_act C).tendsto 1)) _ hC
    exact h1
  · intro h1
    have h2 : act 1 C = C := Subtype.ext (image_id _)
    rw [mem_ofPred_eq, h2] at h1
    exact lt_irrefl _ h1

theorem compactOpen : CompactOpenHomeoGroup Split :=
  RigidHomeo.compactOpenHomeoGroup fun _ hC hCo h ↦
    image_eq ⟨hC.isClosed, hCo⟩ h.continuous.continuousOn h.injective.injOn

theorem fine_group : @IsTopologicalGroup (Split ≃ₜ Split) (compactOpenHomeoTopology Split) _ := by
  let _ := compactOpenHomeoTopology Split
  exact @IsTopologicalGroup.mk _ _ _
    ⟨compactOpen.continuous_comp.comp (continuous_snd.prodMk continuous_fst)⟩
    ⟨compactOpen.continuous_symm⟩

/-- The homeomorphisms that map a clopen set onto the same set as a given one form a
neighbourhood in the compact-open topology. -/
theorem eventually_act (g : Split ≃ₜ Split) (C : Shape) :
    ∀ᶠ h in @nhds _ (compactOpenHomeoTopology Split) g, act h C = act g C := by
  let _ := compactOpenHomeoTopology Split
  have hc : Continuous fun h : Split ≃ₜ Split ↦ h.toContinuousMap := continuous_induced_dom
  have h1 : {h : Split ≃ₜ Split | MapsTo h C.val (g '' C.val)} ∈ 𝓝 g := by
    refine ((ContinuousMap.isOpen_setOfPred_mapsTo C.property.isClosed.isCompact ?_).preimage
      hc).mem_nhds (mapsTo_image g C.val)
    exact g.isOpenMap _ C.property.isOpen
  filter_upwards [h1] with h hh
  refine Subtype.ext ?_
  change h '' C.val = g '' C.val
  have h2 := image_eq (u := g.symm ∘ h) C.property
    (g.symm.continuous.comp h.continuous).continuousOn
    (g.symm.injective.comp h.injective).injOn (by
      rintro _ ⟨x, hx, rfl⟩
      obtain ⟨y, hy, h3⟩ := hh hx
      change g.symm (h x) ∈ _
      rwa [← h3, g.symm_apply_apply])
  calc h '' C.val = g '' ((g.symm ∘ h) '' C.val) := by
        rw [← image_comp]
        exact image_congr fun x _ ↦ (g.apply_symm_apply (h x)).symm
    _ = g '' C.val := by rw [h2]

theorem fine_le : compactOpenHomeoTopology Split ≤ coarse := by
  rw [← continuous_id_iff_le]
  let _ := compactOpenHomeoTopology Split
  refine continuous_induced_rng.2 (continuous_pi fun C ↦ continuous_iff_continuousAt.2 fun g ↦ ?_)
  exact tendsto_const_nhds.congr' ((eventually_act g C).mono fun h hh ↦ hh.symm)

theorem coarse_ne : coarse ≠ compactOpenHomeoTopology Split := by
  intro he
  obtain ⟨x, y, hxy⟩ := exists_pair_ne Split
  obtain ⟨C, ⟨hC, hxC⟩, hy⟩ := (nhds_basis_isClopen x).mem_iff.1 (isOpen_ne.mem_nhds hxy)
  have hyC : y ∉ C := fun h ↦ hy h rfl
  have h (n : ℕ) : ∃ g : Split ≃ₜ Split, g x = y ∧
      ∀ D : Shape, edist (act g D) D ≤ (n : ℝ≥0∞)⁻¹ + (n : ℝ≥0∞)⁻¹ := by
    have hn : (0 : ℝ≥0∞) < (n : ℝ≥0∞)⁻¹ := ENNReal.inv_pos.2 (ENNReal.natCast_ne_top n)
    obtain ⟨V, hV, hxV, -, hVs⟩ := exists_small (p := x) univ_mem hn
    obtain ⟨W, hW, hyW, -, hWs⟩ := exists_small (p := y) univ_mem hn
    obtain ⟨g, h1, -, h2⟩ := exists_swap hxy (hV.isOpen.mem_nhds hxV) (hW.isOpen.mem_nhds hyW)
    refine ⟨g, h1, fun D ↦ ?_⟩
    refine (size_mono (D := V ∪ W) ?_).trans ((size_union_le _ _).trans (add_le_add hVs.le hWs.le))
    intro z hz
    by_contra hzVW
    have hz1 : g z = z := h2 z (fun h ↦ hzVW (.inl h)) fun h ↦ hzVW (.inr h)
    rcases hz with ⟨⟨w, hw, hwz⟩, hzD⟩ | ⟨hzD, hz⟩
    · exact hzD (g.injective (hwz.trans hz1.symm) ▸ hw)
    · exact hz ⟨z, hzD, hz1⟩
  choose g hg1 hg2 using h
  have h1 : Tendsto g atTop (@nhds _ coarse 1) := by
    rw [nhds_induced, tendsto_comap_iff, tendsto_pi_nhds]
    intro D
    have h2 : act 1 D = D := Subtype.ext (image_id _)
    rw [h2]
    refine tendsto_shape ?_ fun n ↦ hg2 n D
    have := ENNReal.tendsto_inv_nat_nhds_zero.add ENNReal.tendsto_inv_nat_nhds_zero
    rwa [add_zero] at this
  rw [he] at h1
  obtain ⟨n, hn⟩ := (h1.eventually (eventually_act 1 ⟨C, hC⟩)).exists
  have h3 : g n x ∈ g n '' C := ⟨x, hxC, rfl⟩
  have h4 : g n '' C = id '' C := congrArg Subtype.val hn
  rw [h4, image_id, hg1] at h3
  exact hyC h3

/-- The homeomorphisms as bijective continuous maps. -/
def equiv : @Homeomorph (Split ≃ₜ Split) {h : C(Split, Split) // Bijective h}
    (compactOpenHomeoTopology Split) inferInstance :=
  let _ := compactOpenHomeoTopology Split
  { toFun := fun g ↦ ⟨g.toContinuousMap, g.bijective⟩
    invFun := fun h ↦ Continuous.homeoOfEquivCompactToT2
      (f := Equiv.ofBijective h.val h.property) h.val.continuous
    left_inv := fun _ ↦ Homeomorph.ext fun _ ↦ rfl
    right_inv := fun _ ↦ Subtype.ext (ContinuousMap.ext fun _ ↦ rfl)
    continuous_toFun := continuous_induced_dom.subtype_mk _
    continuous_invFun := continuous_induced_rng.2 continuous_subtypeVal }

theorem not_metrizable : ¬TopologicalSpace.MetrizableSpace Split := by
  intro h
  have : SecondCountableTopology Split := by
    let _ := TopologicalSpace.metrizableSpaceMetric Split
    infer_instance
  have hc : Countable (TopologicalSpace.Clopens Split) :=
    TopologicalSpace.Clopens.countable_iff_secondCountable.2 this
  have h1 : (⋃ D : TopologicalSpace.Clopens Split,
      {t : Seq | ¬(pt t 0 ∈ (D : Set Split) ↔ pt t 1 ∈ (D : Set Split))}).Countable :=
    countable_iUnion fun D ↦ (finite_split D.isClopen).countable
  obtain ⟨x, hx, hxN, -⟩ := exists_mem_cylinder 0 0 h1
  obtain ⟨C, ⟨hC, hxC⟩, hy⟩ := (nhds_basis_isClopen _).mem_iff.1 (isOpen_ne.mem_nhds (pt_ne hx))
  exact hxN (mem_iUnion.2 ⟨⟨C, hC⟩, fun h2 ↦ hy (h2.1 hxC) rfl⟩)

/-- A homogeneous zero-dimensional compact Hausdorff space that is not metrizable need not be
M-compact. -/
public theorem op3299 : ¬RecentProgress3Part1.HomogeneousZeroDimNonMetrizableCompactIsMCompact := by
  intro H
  have h := @H Split _ inferInstance inferInstance inferInstance homogeneous not_metrizable
    (Split ≃ₜ Split) _ (compactOpenHomeoTopology Split) equiv fine_group (fun _ ↦ rfl)
    fun _ _ _ ↦ rfl
  exact coarse_ne (h.2.2 coarse fine_le coarse_group coarse_t2)

end TopologyByExample.OpenProblems.Resolved.RigidMinimal
