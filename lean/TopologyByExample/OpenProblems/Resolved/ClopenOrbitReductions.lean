/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.TinyBundle063
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Operators.Sum

/-!
# Clopen orbit reductions

In a compact homogeneous space, disconnectedness gives a finite clopen cover by
sets movable off themselves. Successive swaps eliminate all fixed points. If the
space is connected, two copies can be interchanged and the square of any
homeomorphism preserves both summands.

Select a compact homogeneous orbit retaining the original metrizability and
separability flags. Another orbit may be needed to retain failure of strong local
homogeneity. The two pieces then cannot mix since only one is strongly locally
homogeneous. Add one isolated point to force a fixed point or a pair to allow a
fixed-point-free action. For nondiscrete Hausdorff spaces with a torsion
homeomorphism group, countable dense homogeneity is equivalent to nonseparability.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.ClopenOrbitReductions

open HomeoGroups CdhLocallyCompact HomeomorphismProfiles

variable {X : Type} [TopologicalSpace X]

private theorem shrink (g : X ≃ₜ X) (hg : IsClopen {x | g x = x}) {U : Set X}
    (hu : IsClopen U) (f : X ≃ₜ X) (hd : Disjoint U (f '' U)) :
    ∃ h : X ≃ₜ X, IsClopen {x | h x = x} ∧ {x | h x = x} ⊆ {x | g x = x} \ U := by
  classical
  let T := U ∩ {x | g x = x}
  let B := f '' T
  have ht : IsClopen T := hu.inter hg
  have hb : IsClopen B := ⟨f.isClosedMap T ht.isClosed, f.isOpenMap T ht.isOpen⟩
  have hd' : Disjoint T B := hd.mono inter_subset_left (image_mono inter_subset_left)
  let s := T.piecewise f (B.piecewise f.symm id)
  have hs : Continuous s := Continuous.piecewise (by simp [ht.frontier_eq]) f.continuous
    (Continuous.piecewise (by simp [hb.frontier_eq]) f.symm.continuous continuous_id)
  have h1 (x) (hx : x ∈ T) : s x = f x := piecewise_eq_of_mem _ _ _ hx
  have h2 (x) (hx : x ∈ B) : s x = f.symm x := by
    simp [s, disjoint_right.mp hd' hx, hx]
  have h3 (x) (hx : x ∉ T) (hy : x ∉ B) : s x = x := by simp [s, hx, hy]
  have hi : Involutive s := by
    intro x
    by_cases hx : x ∈ T
    · rw [h1 x hx, h2 _ (mem_image_of_mem _ hx), f.symm_apply_apply]
    by_cases hy : x ∈ B
    · obtain ⟨y, hy, rfl⟩ := hy
      rw [h2 _ (mem_image_of_mem _ hy), f.symm_apply_apply, h1 _ hy]
    rw [h3 x hx hy, h3 x hx hy]
  let e : X ≃ₜ X := ⟨⟨s, s, hi, hi⟩, hs, hs⟩
  have he : {x | (g.trans e) x = x} = {x | g x = x} \ (T ∪ B) := by
    ext x
    change s (g x) = x ↔ g x = x ∧ x ∉ T ∪ B
    constructor
    · intro h
      have h' : g x = s x := (hi _).symm.trans (congrArg s h)
      by_cases hx : x ∈ T
      · have : f x = x := (h1 x hx).symm.trans (h'.symm.trans hx.2)
        exact (disjoint_left.mp hd' hx ⟨x, hx, this⟩).elim
      by_cases hy : x ∈ B
      · obtain ⟨y, hy, rfl⟩ := hy
        rw [h2 _ (mem_image_of_mem _ hy), f.symm_apply_apply] at h'
        exact (hx ((g.injective (h'.trans (show g y = y from hy.2).symm)).symm ▸ hy)).elim
      exact ⟨h'.trans (h3 x hx hy), fun h ↦ h.elim hx hy⟩
    · rintro ⟨hx, hy⟩
      rw [hx]
      exact h3 x (fun h ↦ hy (.inl h)) (fun h ↦ hy (.inr h))
  refine ⟨g.trans e, he.symm ▸ hg.diff (ht.union hb), ?_⟩
  rw [he]
  exact fun _ hx ↦ ⟨hx.1, fun hu ↦ hx.2 (.inl ⟨hu, hx.1⟩)⟩

private theorem connected_of_hfpp [CompactSpace X] [HomogeneousSpace X]
    [HomeomorphismFixedPointProperty X] : PreconnectedSpace X := by
  classical
  by_contra h
  rw [preconnectedSpace_iff_clopen] at h
  push Not at h
  obtain ⟨S, hs, h₀, h₁⟩ := h
  obtain ⟨x, hx⟩ := h₀
  obtain ⟨y, hy⟩ := ssubset_univ_iff_nonempty_compl.mp (ssubset_univ_iff.mpr h₁)
  have aux (z : X) : ∃ U : Set X, IsClopen U ∧ z ∈ U ∧
      ∃ f : X ≃ₜ X, Disjoint U (f '' U) := by
    obtain ⟨f, hf⟩ := HomogeneousSpace.out z x
    obtain ⟨g, hg⟩ := HomogeneousSpace.out z y
    refine ⟨(f ⁻¹' S) ∩ (g ⁻¹' Sᶜ), (hs.preimage f.continuous).inter
      (hs.compl.preimage g.continuous), ⟨by simpa [hf] using hx, by simpa [hg] using hy⟩,
      g.trans f.symm, ?_⟩
    rw [disjoint_left]
    rintro _ ha ⟨b, hb, rfl⟩
    exact hb.2 (by simpa using (show f ((g.trans f.symm) b) ∈ S from ha.1))
  choose U hu hx hf using aux
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U (fun i ↦ (hu i).isOpen)
    (fun i _ ↦ mem_iUnion.mpr ⟨i, hx i⟩)
  have claim (t : Finset X) : ∃ g : X ≃ₜ X, IsClopen {x | g x = x} ∧
      ∀ i ∈ t, ∀ x ∈ U i, g x ≠ x := by
    induction t using Finset.induction_on with
    | empty => exact ⟨Homeomorph.refl X, by simpa using (isClopen_univ (X := X)), by simp⟩
    | @insert a t _ ih =>
      obtain ⟨g, hg, hgt⟩ := ih
      obtain ⟨f, hfa⟩ := hf a
      obtain ⟨k, hk, hk'⟩ := shrink g hg (hu a) f hfa
      refine ⟨k, hk, fun i hi x hxi he ↦ ?_⟩
      rcases Finset.mem_insert.mp hi with rfl | hi
      · exact (hk' he).2 hxi
      exact hgt i hi x hxi (hk' he).1
  obtain ⟨g, _, hg⟩ := claim s
  obtain ⟨z, hz⟩ := HomeomorphismFixedPointProperty.out g
  obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp (hs (mem_univ z))
  exact hg i hi z hzi hz

private theorem torsion_part [TorsionHomeomorphismGroup X] {Y : Type} [TopologicalSpace Y]
    {i : X → Y} (hi : IsEmbedding i) (g : Y ≃ₜ Y)
    (hg : ∀ y, y ∈ range i ↔ g y ∈ range i) :
    ∃ n : ℕ, 0 < n ∧ ∀ y ∈ range i, (g : Y → Y)^[n] y = y := by
  have : TorsionHomeomorphismGroup (range i) :=
    (Homeomorph.torsionHomeomorphismGroup_iff hi.toHomeomorph).mp inferInstance
  let h : range i ≃ₜ range i := g.subtype hg
  obtain ⟨n, hn, he⟩ := TorsionHomeomorphismGroup.out h
  have hs : Semiconj (Subtype.val : range i → Y) h g := fun _ ↦ rfl
  refine ⟨n, hn, fun y hy ↦ ?_⟩
  simpa [he] using (hs.iterate_right n ⟨y, hy⟩).symm

private theorem torsion_double [Nonempty X] [PreconnectedSpace X]
    [TorsionHomeomorphismGroup X] : TorsionHomeomorphismGroup (X ⊕ X) := by
  classical
  refine ⟨fun g ↦ ?_⟩
  let L := range (Sum.inl : X → X ⊕ X)
  let k := g.trans g
  have hg : ∀ z, z ∈ L ↔ k z ∈ L := by
    have pre (i : X → X ⊕ X) (hi : Continuous i) :
        i ⁻¹' (g ⁻¹' L) = ∅ ∨ i ⁻¹' (g ⁻¹' L) = univ :=
      isClopen_iff.mp (isClopen_range_inl.preimage (g.continuous.comp hi))
    have hl := pre Sum.inl continuous_inl
    have hr := pre Sum.inr continuous_inr
    have hor : (∀ z, z ∈ L ↔ g z ∈ L) ∨ (∀ z, z ∉ L ↔ g z ∈ L) := by
      obtain ⟨x⟩ := ‹Nonempty X›
      rcases hl with hl | hl <;> rcases hr with hr | hr
      · obtain ⟨z, hz⟩ := g.surjective (Sum.inl x)
        have h : g z ∈ L := ⟨x, hz.symm⟩
        cases z with
        | inl z => exact (show z ∈ (∅ : Set X) by rw [← hl]; exact h).elim
        | inr z => exact (show z ∈ (∅ : Set X) by rw [← hr]; exact h).elim
      · right
        rintro (z | z)
        · change Sum.inl z ∉ L ↔ z ∈ Sum.inl ⁻¹' (g ⁻¹' L)
          rw [hl]
          simp [L]
        · change Sum.inr z ∉ L ↔ z ∈ Sum.inr ⁻¹' (g ⁻¹' L)
          rw [hr]
          simp [L]
      · left
        rintro (z | z)
        · change Sum.inl z ∈ L ↔ z ∈ Sum.inl ⁻¹' (g ⁻¹' L)
          rw [hl]
          simp [L]
        · change Sum.inr z ∈ L ↔ z ∈ Sum.inr ⁻¹' (g ⁻¹' L)
          rw [hr]
          simp [L]
      · obtain ⟨z, hz⟩ := g.surjective (Sum.inr x)
        have h : g z ∉ L := by simp [L, hz]
        cases z with
        | inl z => exact (h (show z ∈ Sum.inl ⁻¹' (g ⁻¹' L) by rw [hl]; trivial)).elim
        | inr z => exact (h (show z ∈ Sum.inr ⁻¹' (g ⁻¹' L) by rw [hr]; trivial)).elim
    intro z
    rcases hor with h | h
    · exact (h z).trans (h (g z))
    · exact (not_not.symm.trans (h z).not).trans (h (g z))
  have hr (z : X ⊕ X) : z ∈ range Sum.inr ↔ z ∉ L := by cases z <;> simp [L]
  obtain ⟨m, hm, hl⟩ := torsion_part IsEmbedding.inl k hg
  obtain ⟨n, hn, hr⟩ := torsion_part (IsEmbedding.inr (X := X) (Y := X)) k
    (fun z ↦ (hr z).trans ((hg z).not.trans (hr (k z)).symm))
  refine ⟨2 * (m * n), by positivity, funext fun z ↦ ?_⟩
  rw [iterate_mul]
  change (k : X ⊕ X → X ⊕ X)^[m * n] z = z
  cases z with
  | inl x =>
    rw [iterate_mul]
    exact iterate_fixed (hl _ (mem_range_self x)) _
  | inr y =>
    rw [mul_comm, iterate_mul]
    exact iterate_fixed (hr _ (mem_range_self y)) _

private theorem slh_cover
    (h : ∀ x : X, ∃ U : Set X, x ∈ U ∧ IsClopen U ∧ StronglyLocallyHomogeneousSpace U) :
    StronglyLocallyHomogeneousSpace X := by
  classical
  refine ⟨fun x W hw hx ↦ ?_⟩
  obtain ⟨U, hxU, hu, hU⟩ := h x
  let e : U ⊕ ↥(Uᶜ) ≃ₜ X := (Equiv.Set.sumCompl U).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨hu.isOpen.isOpenMap_subtypeVal,
      hu.compl.isOpen.isOpenMap_subtypeVal⟩)
  obtain ⟨V, hv, hvx, hsub, hmove⟩ :=
    StronglyLocallyHomogeneousSpace.out (⟨x, hxU⟩ : U) (Subtype.val ⁻¹' W)
      (hw.preimage continuous_subtypeVal) hx
  refine ⟨Subtype.val '' V, hu.isOpen.isOpenMap_subtypeVal _ hv,
    ⟨_, hvx, rfl⟩, image_subset_iff.mpr hsub, ?_⟩
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  obtain ⟨g, hg, hfix⟩ := hmove a ha b hb
  refine ⟨(e.symm.trans (g.sumCongr (Homeomorph.refl _))).trans e, ?_, ?_⟩
  · change e ((g.sumCongr _) (e.symm (e (Sum.inl a)))) = b.val
    rw [e.symm_apply_apply]
    exact congrArg Subtype.val hg
  · intro z h
    obtain ⟨w, rfl⟩ := e.surjective z
    simp only [Homeomorph.trans_apply, e.symm_apply_apply]
    cases w with
    | inr y => rfl
    | inl y =>
      exact congrArg Subtype.val (hfix y fun hy ↦ h ⟨y, hy, rfl⟩)

private theorem preserve_left {Y : Type} [TopologicalSpace Y] [HomogeneousSpace X]
    [StronglyLocallyHomogeneousSpace Y] (hn : ¬StronglyLocallyHomogeneousSpace X)
    (f : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : f '' range Sum.inl = range Sum.inl := by
  have aux (g : (X ⊕ Y) ≃ₜ (X ⊕ Y)) (x : X) : g (Sum.inl x) ∈ range Sum.inl := by
    cases he : g (Sum.inl x) with
    | inl z => exact mem_range_self _
    | inr z =>
      exfalso
      apply hn
      suffices StronglyLocallyHomogeneousSpace (X ⊕ Y) from (sum_slh_iff.mp this).1
      refine slh_cover fun w ↦ ?_
      have hw : ∃ e : (X ⊕ Y) ≃ₜ (X ⊕ Y), w ∈ e '' range Sum.inr := by
        cases w with
        | inr y => exact ⟨Homeomorph.refl _, _, mem_range_self y, rfl⟩
        | inl a =>
          obtain ⟨k, hk⟩ := HomogeneousSpace.out x a
          refine ⟨g.symm.trans (k.sumCongr (Homeomorph.refl Y)), _, mem_range_self z, ?_⟩
          rw [Homeomorph.trans_apply, ← he, g.symm_apply_apply]
          exact congrArg Sum.inl hk
      obtain ⟨e, hw⟩ := hw
      have hr : IsClopen (range (Sum.inr : Y → X ⊕ Y)) := isClopen_range_inr
      exact ⟨_, hw, ⟨e.isClosedMap _ hr.isClosed, e.isOpenMap _ hr.isOpen⟩,
        (Homeomorph.stronglyLocallyHomogeneousSpace_iff
          ((IsEmbedding.inr (X := X) (Y := Y)).toHomeomorph.trans (e.image _))).mp
            inferInstance⟩
  ext z
  constructor
  · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
    exact aux f x
  · rintro ⟨x, rfl⟩
    exact ⟨_, aux f.symm x, f.apply_symm_apply _⟩

private theorem cdh_iff [T2Space X] [TorsionHomeomorphismGroup X]
    (hd : ¬ DiscreteTopology X) :
    CountableDenseHomogeneousSpace X ↔ ¬ SeparableSpace X := by
  constructor
  · intro hc hs
    exact hd separable_t1_cdh_torsion_discrete
  · intro hs
    exact ⟨fun D _ hc hd _ _ ↦ (hs ⟨⟨D, hc, hd⟩⟩).elim⟩

private theorem orbit_clopen [OpenOrbitsSpace X] (x : X) : IsClopen (orbit x) :=
  CdhOrbits.isClopen_of_invariant fun g _ ↦ (map_mem_orbit_iff g).symm

private theorem choose_orbit [T2Space X] [CompactSpace X] [OpenOrbitsSpace X]
    (hd : ¬ DiscreteTopology X) :
    ∃ p : X, ¬ DiscreteTopology (orbit p) ∧ (MetrizableSpace (orbit p) ↔ MetrizableSpace X) ∧
      (SeparableSpace (orbit p) ↔ SeparableSpace X) := by
  classical
  by_cases hm : MetrizableSpace X
  · have h : ¬ ∀ p : X, DiscreteTopology (orbit p) := by
      intro h
      apply hd
      refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
      have ho := (orbit_clopen x).isOpen.isOpenMap_subtypeVal _
        (isOpen_discrete ({⟨x, mem_orbit_self x⟩} : Set (orbit x)))
      simpa using ho
    obtain ⟨p, hp⟩ := not_forall.mp h
    exact ⟨p, hp, iff_of_true inferInstance hm, iff_of_true inferInstance inferInstance⟩
  have ho := orbit_clopen (X := X)
  have hk (x : X) : CompactSpace (orbit x) :=
    isCompact_iff_compactSpace.mp (ho x).isClosed.isCompact
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover orbit (fun x ↦ (ho x).isOpen)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_orbit_self x⟩)
  have he : ⋃ x : t, orbit x.val = univ := by
    rw [eq_univ_iff_forall]
    intro x
    obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (ht (mem_univ x))
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, hx⟩
  have aux : ∃ p : X, ¬ MetrizableSpace (orbit p) ∧
      (SeparableSpace (orbit p) ↔ SeparableSpace X) := by
    by_cases hs : SeparableSpace X
    · have hn : ¬ ∀ p : X, MetrizableSpace (orbit p) := by
        intro h
        have hi (x : t) : SecondCountableTopology (orbit x.val) := by
          have := h x
          have := hk x
          infer_instance
        have := secondCountableTopology_of_countable_cover (U := fun x : t ↦ orbit x.val)
          (fun x ↦ (ho x).isOpen) he
        exact hm (metrizableSpace_of_t3_secondCountable X)
      obtain ⟨p, hp⟩ := not_forall.mp hn
      exact ⟨p, hp, iff_of_true (ho p).isOpen.isOpenEmbedding_subtypeVal.separableSpace hs⟩
    · have hn : ¬ ∀ p : X, SeparableSpace (orbit p) := by
        intro h
        apply hs
        rw [← isSeparable_univ_iff, ← he]
        exact IsSeparable.iUnion fun x ↦ IsSeparable.of_subtype _
      obtain ⟨p, hp⟩ := not_forall.mp hn
      refine ⟨p, fun _ ↦ hp ?_, iff_of_false hp hs⟩
      have := hk p
      infer_instance
  obtain ⟨p, hp, hsep⟩ := aux
  exact ⟨p, fun _ ↦ hp inferInstance, iff_of_false hp hm, hsep⟩

private theorem orbit_free [T2Space X] [CompactSpace X] [OpenOrbitsSpace X]
    [TorsionHomeomorphismGroup X] {p : X} (hd : ¬ DiscreteTopology (orbit p)) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ CompactSpace Y ∧
      TorsionHomeomorphismGroup Y ∧ HomogeneousSpace Y ∧ ¬ HasIsolatedPoint Y ∧
      ¬ HomeomorphismFixedPointProperty Y ∧ Nonempty Y ∧ ¬ AbelianHomeomorphismGroup Y ∧
      (MetrizableSpace Y ↔ MetrizableSpace (orbit p)) ∧
      (SeparableSpace Y ↔ SeparableSpace (orbit p)) ∧
      (StronglyLocallyHomogeneousSpace Y ↔ StronglyLocallyHomogeneousSpace (orbit p)) := by
  classical
  let C := orbit p
  have ho := orbit_clopen p
  have hne : Nonempty C := ⟨⟨p, mem_orbit_self p⟩⟩
  have hh : HomogeneousSpace C := CdhOrbits.homogeneous_orbit p
  have hc : CompactSpace C := isCompact_iff_compactSpace.mp ho.isClosed.isCompact
  let e : C ⊕ ↥(Cᶜ) ≃ₜ X := (Equiv.Set.sumCompl C).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨ho.isOpen.isOpenMap_subtypeVal,
      ho.compl.isOpen.isOpenMap_subtypeVal⟩)
  have : TorsionHomeomorphismGroup (C ⊕ ↥(Cᶜ)) :=
    (Homeomorph.torsionHomeomorphismGroup_iff e).mpr inferInstance
  have ht : TorsionHomeomorphismGroup C :=
    (sum_torsion_reflects (X := C) (Y := ↥(Cᶜ))).1
  have hi : ¬ HasIsolatedPoint C := fun _ ↦ hd PolishSpaces.homogeneous_hasIsolatedPoint_discrete
  have ha : ¬ AbelianHomeomorphismGroup C := by
    intro _
    have : Finite C := compact_t2_homogeneous_abelian_finite
    exact hd inferInstance
  by_cases h : HomeomorphismFixedPointProperty C
  · have : PreconnectedSpace C := connected_of_hfpp
    refine ⟨C ⊕ C, inferInstance, inferInstance, inferInstance, torsion_double,
      PolishSpaces.sum_homogeneous_of_homogeneous_self,
      fun h ↦ (PolishSpaces.sum_hasIsolatedPoint_iff.mp h).elim hi hi, ?_, inferInstance,
      fun _ ↦ ha (sum_abelian_reflects (X := C) (Y := C)).1,
      metrizableSpace_sum_iff.trans (iff_of_eq (and_self _)),
      separableSpace_sum_iff.trans (iff_of_eq (and_self _)),
      sum_slh_iff.trans (iff_of_eq (and_self _))⟩
    intro hf
    obtain ⟨z, hz⟩ := HomeomorphismFixedPointProperty.out (Homeomorph.sumComm C C)
    cases z <;> cases hz
  exact ⟨C, inferInstance, inferInstance, hc, ht, hh, hi, h, hne, ha, Iff.rfl, Iff.rfl, Iff.rfl⟩

private theorem free_core [T2Space X] [CompactSpace X] [OpenOrbitsSpace X]
    [TorsionHomeomorphismGroup X] (hd : ¬ DiscreteTopology X) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ CompactSpace Y ∧
      TorsionHomeomorphismGroup Y ∧ OpenOrbitsSpace Y ∧ ¬ HasIsolatedPoint Y ∧
      ¬ HomeomorphismFixedPointProperty Y ∧ Nonempty Y ∧ ¬ AbelianHomeomorphismGroup Y ∧
      (MetrizableSpace Y ↔ MetrizableSpace X) ∧ (SeparableSpace Y ↔ SeparableSpace X) ∧
      (StronglyLocallyHomogeneousSpace Y ↔ StronglyLocallyHomogeneousSpace X) := by
  classical
  obtain ⟨p, hp, hm, hs⟩ := choose_orbit hd
  obtain ⟨Y, t, ht, hc, htor, hh, hi, hf, hne, ha, hmet, hsep, hsl⟩ := orbit_free hp
  have hmo := hmet.trans hm
  have hso := hsep.trans hs
  have hoo : OpenOrbitsSpace Y := homogeneous_openOrbits
  have hsub : StronglyLocallyHomogeneousSpace X → StronglyLocallyHomogeneousSpace Y := by
    intro hx
    let C := orbit p
    have ho := orbit_clopen p
    let e : C ⊕ ↥(Cᶜ) ≃ₜ X := (Equiv.Set.sumCompl C).toHomeomorphOfContinuousOpen
      (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
      (isOpenMap_sum.mpr ⟨ho.isOpen.isOpenMap_subtypeVal,
        ho.compl.isOpen.isOpenMap_subtypeVal⟩)
    exact hsl.mpr (sum_slh_iff.mp ((Homeomorph.stronglyLocallyHomogeneousSpace_iff e).mpr hx)).1
  by_cases h : StronglyLocallyHomogeneousSpace Y → StronglyLocallyHomogeneousSpace X
  · exact ⟨Y, t, ht, hc, htor, hoo, hi, hf, hne, ha, hmo, hso, h, hsub⟩
  push Not at h
  obtain ⟨hy, hx⟩ := h
  have hbad : ¬ ∀ q : X, StronglyLocallyHomogeneousSpace (orbit q) := fun h ↦
    hx (slh_cover fun q ↦ ⟨_, mem_orbit_self q, orbit_clopen q, h q⟩)
  obtain ⟨q, hq⟩ := not_forall.mp hbad
  obtain ⟨Z, u, htZ, hcZ, htorZ, hhZ, hiZ, hfZ, hneZ, haZ, hmetZ, hsepZ, hslZ⟩ :=
    orbit_free (p := q) (fun _ ↦ hq discrete_slh)
  have hnZ : ¬StronglyLocallyHomogeneousSpace Z := mt hslZ.mp hq
  have : OpenOrbitsSpace Z := homogeneous_openOrbits
  refine ⟨Z ⊕ Y, inferInstance, inferInstance, inferInstance,
    sum_torsion_of_inv (preserve_left hnZ), sum_openOrbits,
    fun h ↦ (PolishSpaces.sum_hasIsolatedPoint_iff.mp h).elim hiZ hi,
    sum_not_hfpp_of_both hfZ hf, inferInstance,
    fun _ ↦ haZ (sum_abelian_reflects (X := Z) (Y := Y)).1, ?_, ?_,
    iff_of_false (fun h ↦ hnZ (sum_slh_iff.mp h).1) hx⟩
  · rw [metrizableSpace_sum_iff, hmo, hmetZ]
    exact ⟨And.right, fun h ↦ ⟨inferInstance, h⟩⟩
  · rw [separableSpace_sum_iff, hso, hsepZ]
    exact ⟨And.right, fun h ↦ ⟨(orbit_clopen q).isOpen.isOpenEmbedding_subtypeVal.separableSpace,
      h⟩⟩

private theorem vary_hfpp [T2Space X] [CompactSpace X] [OpenOrbitsSpace X]
    [TorsionHomeomorphismGroup X] (hd : ¬ DiscreteTopology X) (b : Prop) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), T2Space Z ∧ CompactSpace Z ∧ ¬ PreconnectedSpace Z ∧
      (MetrizableSpace Z ↔ MetrizableSpace X) ∧ ¬ AbelianHomeomorphismGroup Z ∧
      TorsionHomeomorphismGroup Z ∧ ¬ HomogeneousSpace Z ∧ OpenOrbitsSpace Z ∧
      (HomeomorphismFixedPointProperty Z ↔ b) ∧
      (StronglyLocallyHomogeneousSpace Z ↔ StronglyLocallyHomogeneousSpace X) ∧
      (CountableDenseHomogeneousSpace Z ↔ CountableDenseHomogeneousSpace X) := by
  obtain ⟨Y, t, ht, hc, htor, ho, hi, hf, hne, ha, hm, hs, hl⟩ := free_core hd
  have aux : ∃ (D : Type) (_ : TopologicalSpace D), Nonempty D ∧ Finite D ∧
      DiscreteTopology D ∧ (HomeomorphismFixedPointProperty D ↔ b) := by
    by_cases hb : b
    · exact ⟨Unit, inferInstance, inferInstance, inferInstance, inferInstance,
        iff_of_true ⟨fun _ ↦ ⟨(), Subsingleton.elim _ _⟩⟩ hb⟩
    refine ⟨Unit ⊕ Unit, inferInstance, inferInstance, inferInstance, inferInstance,
      iff_of_false ?_ hb⟩
    intro _
    obtain ⟨z, hz⟩ := HomeomorphismFixedPointProperty.out (Homeomorph.sumComm Unit Unit)
    cases z <;> cases hz
  obtain ⟨D, u, hneD, hfin, hdis, hfp⟩ := aux
  have : FiniteHomeomorphismGroup D := finite_finiteHomeomorphismGroup
  have : TorsionHomeomorphismGroup D := finiteHomeomorphismGroup_torsionHomeomorphismGroup
  have : StronglyLocallyHomogeneousSpace D := discrete_slh
  have : OpenOrbitsSpace D := slh_openOrbits
  have hinv := sum_preserves_inl_of_noIso_discrete (Y := D) hi
  have htorZ := sum_torsion_of_inv hinv
  have hnd : ¬DiscreteTopology (Y ⊕ D) := by
    intro _
    obtain ⟨y⟩ := hne
    apply hi
    refine ⟨y, ?_⟩
    have hey : (Sum.inl : Y → Y ⊕ D) ⁻¹' {Sum.inl y} = {y} := by ext; simp
    rw [← hey]
    exact (isOpen_discrete _).preimage continuous_inl
  refine ⟨Y ⊕ D, inferInstance, inferInstance, inferInstance, not_preconnectedSpace_sum, ?_,
    fun _ ↦ ha (sum_abelian_reflects (X := Y) (Y := D)).1, htorZ,
    sum_not_homogeneous_of_inv hinv, sum_openOrbits, ?_, ?_, ?_⟩
  · rw [metrizableSpace_sum_iff, hm]
    exact and_iff_left inferInstance
  · refine Iff.trans ?_ hfp
    constructor
    · exact fun h ↦ by
        by_contra h'
        exact sum_not_hfpp_of_both hf h' h
    · exact fun _ ↦ sum_hfpp_of_right_of_inv hinv
  · rw [sum_slh_iff, hl]
    exact and_iff_left inferInstance
  · rw [cdh_iff hnd, cdh_iff hd, separableSpace_sum_iff, hs]
    exact (and_iff_left (inferInstance : SeparableSpace D)).not

/-- A clopen orbit reduction between TBE-OP-6041 and TBE-OP-6036. -/
public theorem op6041_iff_op6036 :
    HomeomorphismProfile00001100001110001110000 ↔
      HomeomorphismProfile00001100001100001110000 := by
  constructor
  · rintro ⟨X, _, _, _, _, hm, _, _, _, _, _, hl, hd⟩
    obtain ⟨Z, t, ht, hc, hp, hmet, ha, htor, hh, ho, hf, hsl, hcd⟩ :=
      vary_hfpp (X := X) (fun _ ↦ hl discrete_slh) False
    exact ⟨Z, t, ht, hc, hp, mt hmet.mp hm, ha, htor, hh, ho,
      hf.mp, mt hsl.mp hl, mt hcd.mp hd⟩
  · rintro ⟨X, _, _, _, _, hm, _, _, _, _, _, hl, hd⟩
    obtain ⟨Z, t, ht, hc, hp, hmet, ha, htor, hh, ho, hf, hsl, hcd⟩ :=
      vary_hfpp (X := X) (fun _ ↦ hl discrete_slh) True
    exact ⟨Z, t, ht, hc, hp, mt hmet.mp hm, ha, htor, hh, ho,
      hf.mpr trivial, mt hsl.mp hl, mt hcd.mp hd⟩

assert_standard_axioms op6041_iff_op6036

/-- A clopen orbit reduction between TBE-OP-6042 and TBE-OP-6037. -/
public theorem op6042_iff_op6037 :
    HomeomorphismProfile00001100001110001110100 ↔
      HomeomorphismProfile00001100001100001110100 := by
  constructor
  · rintro ⟨X, _, _, _, _, hm, _, _, _, _, _, hl⟩
    obtain ⟨Z, t, ht, hc, hp, hmet, ha, htor, hh, ho, hf, hsl, hcd⟩ :=
      vary_hfpp (X := X) (fun _ ↦ hl discrete_slh) False
    exact ⟨Z, t, ht, hc, hp, hmet.mpr hm, ha, htor, hh, ho,
      hf.mp, mt hsl.mp hl⟩
  · rintro ⟨X, _, _, _, _, hm, _, _, _, _, _, hl⟩
    obtain ⟨Z, t, ht, hc, hp, hmet, ha, htor, hh, ho, hf, hsl, hcd⟩ :=
      vary_hfpp (X := X) (fun _ ↦ hl discrete_slh) True
    exact ⟨Z, t, ht, hc, hp, hmet.mpr hm, ha, htor, hh, ho,
      hf.mpr trivial, mt hsl.mp hl⟩

assert_standard_axioms op6042_iff_op6037

/-- A clopen orbit reduction between TBE-OP-6043 and TBE-OP-6038. -/
public theorem op6043_iff_op6038 :
    HomeomorphismProfile00001100001110101110000 ↔
      HomeomorphismProfile00001100001100101110000 := by
  constructor
  · rintro ⟨X, _, _, _, _, hm, _, _, _, _, _, hl, hd⟩
    obtain ⟨Z, t, ht, hc, hp, hmet, ha, htor, hh, ho, hf, hsl, hcd⟩ :=
      vary_hfpp (X := X) (fun _ ↦ hl discrete_slh) False
    exact ⟨Z, t, ht, hc, hp, mt hmet.mp hm, ha, htor, hh, ho,
      hf.mp, mt hsl.mp hl, hcd.mpr hd⟩
  · rintro ⟨X, _, _, _, _, hm, _, _, _, _, _, hl, hd⟩
    obtain ⟨Z, t, ht, hc, hp, hmet, ha, htor, hh, ho, hf, hsl, hcd⟩ :=
      vary_hfpp (X := X) (fun _ ↦ hl discrete_slh) True
    exact ⟨Z, t, ht, hc, hp, mt hmet.mp hm, ha, htor, hh, ho,
      hf.mpr trivial, mt hsl.mp hl, hcd.mpr hd⟩

assert_standard_axioms op6043_iff_op6038

/-- A clopen orbit reduction between TBE-OP-6044 and TBE-OP-6039. -/
public theorem op6044_iff_op6039 :
    HomeomorphismProfile00001100001111001110000 ↔
      HomeomorphismProfile00001100001101001110000 := by
  constructor
  · rintro ⟨X, _, _, _, _, hm, _, _, _, hl, hd⟩
    have : OpenOrbitsSpace X := slh_openOrbits
    obtain ⟨Z, t, ht, hc, hp, hmet, ha, htor, hh, ho, hf, hsl, hcd⟩ :=
      vary_hfpp (X := X) (fun _ ↦ hm inferInstance) False
    exact ⟨Z, t, ht, hc, hp, mt hmet.mp hm, htor, hh,
      hf.mp, hsl.mpr hl, mt hcd.mp hd⟩
  · rintro ⟨X, _, _, _, _, hm, _, _, _, hl, hd⟩
    have : OpenOrbitsSpace X := slh_openOrbits
    obtain ⟨Z, t, ht, hc, hp, hmet, ha, htor, hh, ho, hf, hsl, hcd⟩ :=
      vary_hfpp (X := X) (fun _ ↦ hm inferInstance) True
    exact ⟨Z, t, ht, hc, hp, mt hmet.mp hm, htor, hh,
      hf.mpr trivial, hsl.mpr hl, mt hcd.mp hd⟩

assert_standard_axioms op6044_iff_op6039

/-- A clopen orbit reduction between TBE-OP-6045 and TBE-OP-6040. -/
public theorem op6045_iff_op6040 :
    HomeomorphismProfile00001100001111101110000 ↔
      HomeomorphismProfile00001100001101101110000 := by
  constructor
  · rintro ⟨X, _, _, _, _, hm, _, _, _, hl, hd⟩
    have : OpenOrbitsSpace X := slh_openOrbits
    obtain ⟨Z, t, ht, hc, hp, hmet, ha, htor, hh, ho, hf, hsl, hcd⟩ :=
      vary_hfpp (X := X) (fun _ ↦ hm inferInstance) False
    exact ⟨Z, t, ht, hc, hp, mt hmet.mp hm, htor, hh,
      hf.mp, hsl.mpr hl, hcd.mpr hd⟩
  · rintro ⟨X, _, _, _, _, hm, _, _, _, hl, hd⟩
    have : OpenOrbitsSpace X := slh_openOrbits
    obtain ⟨Z, t, ht, hc, hp, hmet, ha, htor, hh, ho, hf, hsl, hcd⟩ :=
      vary_hfpp (X := X) (fun _ ↦ hm inferInstance) True
    exact ⟨Z, t, ht, hc, hp, mt hmet.mp hm, htor, hh,
      hf.mpr trivial, hsl.mpr hl, hcd.mpr hd⟩

assert_standard_axioms op6045_iff_op6040

end TopologyByExample.OpenProblems.Solutions.ClopenOrbitReductions
