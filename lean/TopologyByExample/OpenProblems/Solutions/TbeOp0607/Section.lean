/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0607.Compact

/-!
# The Hattori section and countable dense homogeneity

We compute the topology on the upper representatives directly from the rays generating
the compactification topology. An ambient matching which preserves a dense subspace
restricts to a matching on that subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp0149

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0607

variable {Y : Set Cantor}

open QagtPartQ3

theorem upper_ray (A : Set ℝ) {x : ℝ} (hx : x ∈ Aᶜ) : IsOpen[hattoriTop A] (Ici x) := by
  let := hattoriTop A
  refine isOpen_iff_forall_mem_open.mpr fun y hy ↦ ?_
  have h : y < y + 1 := lt_add_one y
  exact ⟨Ico x (y + 1), Ico_subset_Ici_self, isOpen_generateFrom_of_mem
    (Or.inr ⟨x, hx, y + 1, lt_of_le_of_lt hy h, rfl⟩), hy, h⟩

theorem finer (A : Set ℝ) {U : Set ℝ} (h : IsOpen U) : IsOpen[hattoriTop A] U :=
  isOpen_generateFrom_of_mem (Or.inl h)

/-- The topology induced by the right representatives is the Hattori topology. -/
theorem lift_embedding (A : Set ℝ) :
    @Topology.IsEmbedding ℝ _ (hattoriTop A) (hattoriCompTop A) (liftReal A) := by
  have inj : Function.Injective (liftReal A) := by
    intro x y he
    simpa [liftReal] using he
  have fo (b : ℝ) := finer A (isOpen_Iio (a := b))
  have go (b : ℝ) := finer A (isOpen_Ioi (a := b))
  have eu (U : Set ℝ) (hU : IsOpen U) (x : ℝ) (hx : x ∈ U) :=
    mem_nhds_iff_exists_Ioo_subset.mp (hU.mem_nhds hx)
  let := hattoriTop A
  let := hattoriCompTop A
  refine ⟨⟨le_antisymm ?_ ?_⟩, inj⟩
  · rw [induced_generateFrom_eq]
    apply le_generateFrom
    rintro _ ⟨_, (⟨y, rfl⟩ | ⟨y, rfl⟩), rfl⟩
    · rcases y with _ | (_ | ⟨⟨y, b⟩, _⟩)
      · simp [liftReal, hattoriCompLt, preimage]
      · simp [liftReal, hattoriCompLt, preimage]
      · convert fo y using 1
        ext
        simp [liftReal, hattoriCompLt]
    · rcases y with _ | (_ | ⟨⟨y, b⟩, hy⟩)
      · simp [liftReal, hattoriCompLt, preimage]
      · simp [liftReal, hattoriCompLt, preimage]
      · cases b
        · have hn : y ∈ Aᶜ := fun h ↦ Bool.false_ne_true (hy h)
          convert upper_ray A hn using 1
          ext
          simp [liftReal, hattoriCompLt, le_iff_lt_or_eq]
        · convert go y using 1
          ext
          simp [liftReal, hattoriCompLt]
  · let T := induced (liftReal A) (hattoriCompTop A)
    have below (b : ℝ) : IsOpen[T] (Iio b) := by
      refine isOpen_induced_iff.mpr ⟨_, open_below A (liftReal A b), ?_⟩
      ext
      simp [liftReal, hattoriCompLt]
    have above (a : ℝ) : IsOpen[T] (Ioi a) := by
      refine isOpen_induced_iff.mpr ⟨_, open_above A (liftReal A a), ?_⟩
      ext
      simp [liftReal, hattoriCompLt]
    apply le_generateFrom
    rintro U (hU | ⟨a, ha, b, -, rfl⟩)
    · refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
      obtain ⟨a, b, h, h'⟩ := eu _ hU _ hx
      exact ⟨_, h', (above a).inter (below b), h⟩
    · have ha' : IsOpen[T] (Ici a) := by
        let l : HattoriCompCarrier A :=
          some (some ⟨(a, false), fun h ↦ (ha h).elim⟩)
        refine isOpen_induced_iff.mpr ⟨_, open_above A l, ?_⟩
        ext
        simp [liftReal, hattoriCompLt, l, le_iff_lt_or_eq]
      exact ha'.inter (below b)

private theorem section_iff (hY : NoEventuallyConst Y)
    {p : Space Y} {z : HattoriCompCarrier (ordinary Y)} (hp : Represents p z) :
    p ∈ sectionSet Y ↔ z ∈ range (liftReal (ordinary Y)) := by
  constructor
  · rintro ⟨hr, hn⟩
    have hz := hp.2.mp hr
    rcases z with _ | (_ | ⟨⟨x, b⟩, hx⟩)
    · exact (hn ((proj_zero_iff hY).mp hp.1)).elim
    · exact False.elim hz
    · change b = true at hz
      subst b
      exact ⟨x, rfl⟩
  · rintro ⟨x, rfl⟩
    refine ⟨hp.2.mpr rfl, fun h ↦ ?_⟩
    exact (scale_mem x).1.ne (((proj_zero_iff hY).mpr h).symm.trans hp.1)

/-- The embedding with its range and projection specified. -/
theorem section_embedding (hY : NoEventuallyConst Y) :
    ∃ i : ℝ → Space Y,
      @Topology.IsEmbedding _ _ (hattoriTop (ordinary Y)) _ i ∧
        range i = sectionSet Y ∧ ∀ x, proj (i x) = scale x := by
  let := hattoriCompTop (ordinary Y)
  obtain ⟨e, he⟩ := compact_equiv hY
  let := hattoriTop (ordinary Y)
  refine ⟨e.symm ∘ liftReal (ordinary Y), e.symm.isEmbedding.comp (lift_embedding _), ?_, ?_⟩
  · rw [range_comp, e.image_symm]
    ext p
    exact (section_iff hY (he p)).symm
  · intro x
    have h := (he (e.symm (liftReal (ordinary Y) x))).1
    rw [Homeomorph.apply_symm_apply] at h
    exact h

theorem right_model (hY : NoEventuallyConst Y) {x : Cantor} (hx : x ∈ Y) :
    mk x true ∈ sectionSet Y := by
  refine ⟨⟨side_true _, no_tail hY hx true⟩, fun h ↦ ?_⟩
  have he : x = fun _ ↦ false := congrArg base (show mk x true = first Y from h)
  exact no_tail hY hx false (he ▸ TailEq.refl _)

/-- A countable dense subset in the section, also dense in the ambient space. -/
theorem dense_section (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hne : Y.Nonempty) :
    ∃ T : Set (Space Y), T.Countable ∧ Dense T ∧ T ⊆ sectionSet Y := by
  obtain ⟨x, hx⟩ := hne
  refine ⟨_, (countable_tailClass x).image _, dense_image_mk hY (tailClass_meets_cone x) true,
    ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  exact right_model hY (hs (TailEq.symm hy) hx)

private theorem cdh_of_ambient {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]
    {i : X → Z} (hi : Topology.IsEmbedding i)
    (hsep : ∃ T : Set Z, T.Countable ∧ Dense T ∧ T ⊆ range i)
    (h : ∀ D E : Set Z, Dense D → D.Countable → D ⊆ range i →
      Dense E → E.Countable → E ⊆ range i →
      ∃ f : Z ≃ₜ Z, f '' D = E ∧ ∀ z, f z ∈ range i ↔ z ∈ range i) :
    IsCountablyDenseHomogeneous X := by
  obtain ⟨T, hc, hd, ht⟩ := hsep
  have hdr : DenseRange i := hd.mono ht
  constructor
  · refine ⟨i ⁻¹' T, hc.preimage hi.injective, hi.toIsInducing.dense_iff.mpr ?_⟩
    rw [image_preimage_eq_of_subset ht]
    exact fun x ↦ hd _
  intro D E hD hdD hE hdE
  obtain ⟨f, hf, hh⟩ := h (i '' D) (i '' E) (hdr.dense_image hi.continuous hdD)
    (hD.image _) (image_subset_range _ _) (hdr.dense_image hi.continuous hdE)
    (hE.image _) (image_subset_range _ _)
  let e := hi.toHomeomorph
  let g : range i ≃ₜ range i := f.subtype fun z ↦ (hh z).symm
  let r := (e.trans g).trans e.symm
  have hr (x : X) : i (r x) = f (i x) := congrArg Subtype.val (e.apply_symm_apply (g (e x)))
  refine ⟨r, image_injective.mpr hi.injective ?_⟩
  rw [image_image, ← hf, image_image]
  simp_rw [hr]

theorem line_cdh (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hL : LambdaPrime Y)
    (hne : Y.Nonempty) : @IsCountablyDenseHomogeneous ℝ (hattoriTop (ordinary Y)) := by
  obtain ⟨i, hi, hr, -⟩ := section_embedding hY
  let := hattoriTop (ordinary Y)
  apply cdh_of_ambient hi
  · rw [hr]
    exact dense_section hs hY hne
  · rw [hr]
    exact fun _ _ hd hdc hds he hec hes ↦ match_section hs hY hL hd hdc hds he hec hes

theorem compact_cdh (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hL : LambdaPrime Y) :
    @IsCountablyDenseHomogeneous _ (hattoriCompTop (ordinary Y)) := by
  let := hattoriCompTop (ordinary Y)
  obtain ⟨e, -⟩ := compact_equiv hY
  apply cdh_of_ambient e.symm.isEmbedding
  · have := TbeOp0149.separableSpace hY
    obtain ⟨T, hc, hd⟩ := exists_countable_dense (Space Y)
    exact ⟨T, hc, hd, e.symm.surjective.range_eq.symm ▸ subset_univ _⟩
  · intro D E hd hdc _ he hec _
    obtain ⟨f, hf⟩ := match_dense hs hY hL hd hdc he hec
    exact ⟨f, hf, by simp [e.symm.surjective.range_eq]⟩

theorem not_cantor (hY : NoEventuallyConst Y) (hu : ¬Y.Countable) :
    ¬IsHomeoWith (hattoriCompTop (ordinary Y)) (inferInstance : TopologicalSpace Cantor) := by
  let := hattoriCompTop (ordinary Y)
  obtain ⟨e, -⟩ := compact_equiv hY
  rintro ⟨f, hf, hf'⟩
  let g : HattoriCompCarrier (ordinary Y) ≃ₜ Cantor := ⟨f, hf, hf'⟩
  exact not_metrizableSpace hu (e.trans g).isEmbedding.metrizableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp0607
