/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TotallySeparatedInversion
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar

/-!
# Compression in disconnected metrizable spaces

In a locally compact zero-dimensional metrizable space without isolated points,
any two nonempty compact clopen subspaces are homeomorphic. In the noncompact case
we can compress a small neighbourhood into a proper clopen subset and fill the
gap from outside any prescribed compact set. This obstructs compact-open inversion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

private noncomputable def partitionHomeo {A B F : Set X}
    (ha : IsOpen A) (hb : IsOpen B) (hf : IsOpen F)
    (hab : Disjoint A B) (he : F = (A ∪ B)ᶜ) : ((A ⊕ B) ⊕ F) ≃ₜ X := by
  let f : ((A ⊕ B) ⊕ F) → X :=
    Sum.elim (Sum.elim Subtype.val Subtype.val) Subtype.val
  have hbij : Function.Bijective f := by
    constructor
    · rintro ((⟨a, ha'⟩ | ⟨b, hb'⟩) | ⟨c, hc⟩) ((⟨x, hx⟩ | ⟨y, hy⟩) | ⟨z, hz⟩) h
      all_goals simp only [f, Sum.elim_inl, Sum.elim_inr] at h
      all_goals subst_vars
      all_goals try rfl
      · exact (disjoint_left.mp hab ha' hy).elim
      · exact (hz (Or.inl ha')).elim
      · exact (disjoint_left.mp hab hx hb').elim
      · exact (hz (Or.inr hb')).elim
      · exact (hc (Or.inl hx)).elim
      · exact (hc (Or.inr hy)).elim
    · intro x
      by_cases hx : x ∈ A
      · exact ⟨.inl (.inl ⟨x, hx⟩), rfl⟩
      by_cases hy : x ∈ B
      · exact ⟨.inl (.inr ⟨x, hy⟩), rfl⟩
      exact ⟨.inr ⟨x, by rw [he]; exact not_or.mpr ⟨hx, hy⟩⟩, rfl⟩
  exact (Equiv.ofBijective f hbij).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_sum_dom.mpr
      ⟨continuous_subtypeVal, continuous_subtypeVal⟩, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨isOpenMap_sum.mpr
      ⟨ha.isOpenMap_subtypeVal, hb.isOpenMap_subtypeVal⟩, hf.isOpenMap_subtypeVal⟩)

private theorem smallCompactClopen [LocallyCompactSpace X] [ZeroDimensionalSpace X]
    {x : X} {U : Set X} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ A : Set X, IsClopen A ∧ IsCompact A ∧ x ∈ A ∧ A ⊆ U := by
  obtain ⟨K, hk, hxk⟩ := exists_compact_mem_nhds x
  obtain ⟨A, ha, hxa, hsub⟩ := exists_isClopen_mem_of_isOpen (ho.inter isOpen_interior)
    ⟨hx, mem_interior_iff_mem_nhds.mpr hxk⟩
  exact ⟨A, ha, hk.of_isClosed_subset ha.isClosed (fun _ h ↦ interior_subset (hsub h).2),
    hxa, fun _ h ↦ (hsub h).1⟩

private theorem compactClopenCantor [MetrizableSpace X] [ZeroDimensionalSpace X]
    (hni : ¬ HasIsolatedPoint X) {A : Set X} (ha : IsClopen A) (hc : IsCompact A)
    (hne : A.Nonempty) : Nonempty (A ≃ₜ (ℕ → Bool)) := by
  let _ : MetricSpace X := metrizableSpaceMetric X
  have : CompactSpace A := isCompact_iff_compactSpace.mp hc
  have : Nonempty A := hne.to_subtype
  apply PolishSpaces.nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint
  rintro ⟨⟨x, hx⟩, ho⟩
  have hi := ha.isOpen.isOpenMap_subtypeVal _ ho
  rw [image_singleton] at hi
  exact hni ⟨x, hi⟩

private theorem compress [MetrizableSpace X] [ZeroDimensionalSpace X]
    (hni : ¬ HasIsolatedPoint X) {A B : Set X} {x : X} (ha : IsClopen A)
    (hca : IsCompact A) (hx : x ∈ A) (hb : IsClopen B) (hcb : IsCompact B)
    (hne : B.Nonempty) (hab : Disjoint A B) :
    ∃ h : X ≃ₜ X, MapsTo h A A ∧ (∀ y ∉ A ∪ B, h y = y) ∧ h.symm x ∈ B := by
  have hax : ¬ A ⊆ {x} := fun h ↦ hni ⟨x, (Subset.antisymm h (singleton_subset_iff.mpr hx)) ▸
    ha.isOpen⟩
  obtain ⟨z, hz, hzx⟩ := not_subset.mp hax
  obtain ⟨D, hd, hzD, hs⟩ := exists_isClopen_mem_of_isOpen
    (ha.isOpen.inter (isClosed_singleton (x := x)).isOpen_compl) ⟨hz, hzx⟩
  have hda : D ⊆ A := fun _ h ↦ (hs h).1
  have hn : x ∉ D := fun h ↦ (hs h).2 rfl
  let E := (A ∪ B) ∩ Dᶜ
  have he : IsClopen E := (ha.union hb).inter hd.compl
  have hxE : x ∈ E := ⟨Or.inl hx, hn⟩
  obtain ⟨a⟩ := compactClopenCantor hni ha hca ⟨x, hx⟩
  obtain ⟨b⟩ := compactClopenCantor hni hb hcb hne
  obtain ⟨d⟩ := compactClopenCantor hni hd (hca.of_isClosed_subset hd.isClosed hda) ⟨z, hzD⟩
  obtain ⟨e⟩ := compactClopenCantor hni he
    ((hca.union hcb).of_isClosed_subset he.isClosed inter_subset_left) ⟨x, hxE⟩
  let F := (A ∪ B)ᶜ
  have hf : IsOpen F := (ha.union hb).compl.isOpen
  have hde : Disjoint D E := disjoint_left.mpr fun _ hu hv ↦ hv.2 hu
  have heq : F = (D ∪ E)ᶜ := by unfold F E; grind
  let f := partitionHomeo ha.isOpen hb.isOpen hf hab rfl
  let g := partitionHomeo hd.isOpen he.isOpen hf hde heq
  let l := a.trans d.symm
  let r := b.trans e.symm
  let h := f.symm.trans ((Homeomorph.sumCongr (l.sumCongr r) (Homeomorph.refl F)).trans g)
  have act (y) : h (f y) = g ((Homeomorph.sumCongr (l.sumCongr r) (Homeomorph.refl F)) y) := by
    simp [h]
  refine ⟨h, ?_, ?_, ?_⟩
  · intro y hy
    rw [show y = f (.inl (.inl ⟨y, hy⟩)) from rfl, act]
    exact hda (l ⟨y, hy⟩).property
  · intro y hy
    exact act (.inr ⟨y, hy⟩)
  · obtain ⟨w, hw⟩ := r.surjective ⟨x, hxE⟩
    have hp : h (f (.inl (.inr w))) = x := by
      rw [act]
      change (r w).val = x
      rw [hw]
    rw [h.symm_apply_eq.mpr hp.symm]
    exact w.property

/-- In a metrizable locally compact zero-dimensional space without isolated points the
compact-open group property implies compactness. -/
theorem compact_of_metrizable_zeroDimensional_compactOpenHomeoGroup
    [MetrizableSpace X] [LocallyCompactSpace X] [ZeroDimensionalSpace X]
    [h : CompactOpenHomeoGroup X] (hni : ¬ HasIsolatedPoint X) : CompactSpace X := by
  by_contra hnc
  have : NoncompactSpace X := not_compactSpace_iff.mp hnc
  have hn : Nonempty X := by
    by_contra he
    have : IsEmpty X := not_nonempty_iff.mp he
    exact hnc inferInstance
  obtain ⟨x⟩ := hn
  obtain ⟨W, hw, hcw, hx, _⟩ := smallCompactClopen isOpen_univ (mem_univ x)
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let O := Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f {x} W}
  have ho : IsOpen O :=
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hw.isOpen).preimage
      continuous_induced_dom
  obtain ⟨S, hs, he⟩ := isOpen_induced_iff.mp (ho.preimage h.continuous_symm)
  have hi : Homeomorph.refl X ∈ Homeomorph.symm ⁻¹' O := by simp [O, MapsTo, hx]
  rw [← he] at hi
  obtain ⟨K, V, hk, hv, hxv, test⟩ := compactOpenControl x hs hi
  obtain ⟨A, ha, hca, hxa, hsub⟩ := smallCompactClopen (hv.inter hw.isOpen) ⟨hxv, hx⟩
  obtain ⟨y, hy⟩ := nonempty_compl.mpr (hk.union hcw).ne_univ
  obtain ⟨B, hb, hcb, hyb, hbsub⟩ :=
    smallCompactClopen (hk.union hcw).isClosed.isOpen_compl hy
  have hab : Disjoint A B := disjoint_left.mpr fun _ hu ht ↦
    hbsub ht (Or.inr (hsub hu).2)
  obtain ⟨g, hg, fix, hinv⟩ := compress hni ha hca hxa hb hcb ⟨y, hyb⟩ hab
  have hgO : g ∈ Homeomorph.symm ⁻¹' O := by
    rw [← he]
    apply test
    intro z hz
    by_cases hza : z ∈ A
    · exact Or.inr ⟨(hsub hza).1, (hsub (hg hza)).1⟩
    exact Or.inl (fix z (not_or.mpr ⟨hza, fun hzb ↦ hbsub hzb (Or.inl hz)⟩))
  exact hbsub hinv (Or.inr ((show MapsTo g.symm {x} W from hgO) (mem_singleton x)))

/-- A disconnected strongly 2-homogeneous metrizable space with a compact-open topological
homeomorphism group is compact or discrete. -/
theorem compact_of_metrizable_stronglyTwoHomogeneous_compactOpenHomeoGroup
    [MetrizableSpace X] [StronglyTwoHomogeneousSpace X] [CompactOpenHomeoGroup X]
    (hd : ¬ PreconnectedSpace X) (hnd : ¬ DiscreteTopology X) : CompactSpace X := by
  have : TotallySeparatedSpace X := stronglyTwoHomogeneous_not_connected_totallySeparated hd
  have : BihomogeneousSpace X := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace X := PolishSpaces.bihomogeneous_homogeneous
  have : LocallyCompactSpace X :=
    locallyCompact_of_totallySeparated_homogeneous_compactOpenHomeoGroup
  have : StronglyLocallyHomogeneousSpace X :=
    slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected hd
  have : ZeroDimensionalSpace X := slh_totallySeparated_zeroDimensional
  apply compact_of_metrizable_zeroDimensional_compactOpenHomeoGroup
  rintro ⟨x, hx⟩
  apply hnd
  rw [discreteTopology_iff_isOpen_singleton]
  intro y
  obtain ⟨e, he⟩ := HomogeneousSpace.out x y
  simpa [he] using e.isOpenMap _ hx

end TopologyByExample.HomeoGroups
