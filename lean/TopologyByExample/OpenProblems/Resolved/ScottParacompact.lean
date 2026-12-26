/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02

/-!
# A Scott space is paracompact if and only if it is locally relatively compact

Let `X` carry the Scott topology of its specialisation preorder. Unions of classes of minimal
points are closed. Each of the two conditions makes every point lie above a minimal one, by Zorn's
lemma. In a compact closed set there are then only finitely many classes of minimal points. If the
space is locally relatively compact, then the closures of the principal upper sets of the minimal
points form a locally finite family, which gives locally finite refinements. If the space is
paracompact, then a locally finite refinement of the cover by sets containing one class of minimal
points each gives neighbourhoods whose closures are compact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ScottParacompact

variable {X : Type} [TopologicalSpace X]

private instance : Std.Refl (SpecLE (X := X)) := ⟨specLE_refl⟩

/-- One point from each class of minimal points of the specialisation preorder. -/
private def Reps (X : Type) [TopologicalSpace X] : Set X :=
  {m | (∀ y, SpecLE y m → SpecLE m y) ∧ (SeparationQuotient.mk m).out = m}

private theorem out_le (x : X) : SpecLE (SeparationQuotient.mk x).out x ∧
    SpecLE x (SeparationQuotient.mk x).out := by
  have h : Inseparable (SeparationQuotient.mk x).out x :=
    SeparationQuotient.mk_eq_mk.mp (Quotient.out_eq _)
  exact ⟨specLE_iff_specializes.mpr h.specializes', specLE_iff_specializes.mpr h.specializes⟩

private theorem rep_eq {m m' : X} (hm : m ∈ Reps X) (hm' : m' ∈ Reps X) (h : SpecLE m m') :
    m = m' := by
  have : Inseparable m m' := (specLE_iff_specializes.mp (hm'.1 m h)).antisymm
    (specLE_iff_specializes.mp h)
  rw [← hm.2, ← hm'.2, SeparationQuotient.mk_eq_mk.mpr this]

private theorem mem_of_specLE {C : Set X} (hC : IsClosed C) {x y : X} (h : SpecLE x y)
    (hy : y ∈ C) : x ∈ C :=
  closure_minimal (singleton_subset_iff.mpr hy) hC h

private theorem isClosed_below [ScottTopologySpace X] {S : Set X} (hS : S ⊆ Reps X) :
    IsClosed {z | ∃ m ∈ S, SpecLE z m} := by
  rw [← isOpen_compl_iff, ScottTopologySpace.isOpen_iff_isScottOpenSpec]
  refine ⟨isSaturated_iff_forall_specLE.mpr fun x hx y hxy ⟨m, hm, hym⟩ ↦
    hx ⟨m, hm, hxy.trans hym⟩, fun D ⟨d, hd⟩ hdir s hs hsS ↦ ?_⟩
  by_contra hn
  have hD : ∀ e ∈ D, ∃ m ∈ S, SpecLE e m := fun e he ↦ by
    by_contra h
    exact hn ⟨e, he, h⟩
  obtain ⟨m, hm, hdm⟩ := hD d hd
  refine hsS ⟨m, hm, hs.2 m fun e he ↦ ?_⟩
  obtain ⟨f, hf, hdf, hef⟩ := hdir d hd e he
  obtain ⟨m', hm', hfm⟩ := hD f hf
  exact hef.trans (hfm.trans (((hS hm').1 d (hdf.trans hfm)).trans hdm))

private theorem exists_rep {x : X} (h : ∀ C : Set X, IsChain SpecLE C → C.Nonempty →
    (∀ c ∈ C, SpecLE c x) → ∃ l, ∀ c ∈ C, SpecLE l c) : ∃ m ∈ Reps X, SpecLE m x := by
  obtain ⟨m, hm⟩ := exists_maximal_of_chains_bounded (α := {y // SpecLE y x})
    (r := fun a b ↦ SpecLE b.val a.val) (by
      intro c hc
      obtain rfl | ⟨c₀, hc₀⟩ := c.eq_empty_or_nonempty
      · exact ⟨⟨x, specLE_refl x⟩, fun a ha ↦ ha.elim⟩
      obtain ⟨l, hl⟩ := h (Subtype.val '' c) (by
        rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hab
        exact (hc ha hb fun h ↦ hab (congrArg Subtype.val h)).symm) ⟨_, mem_image_of_mem _ hc₀⟩
        (by rintro _ ⟨a, -, rfl⟩; exact a.property)
      exact ⟨⟨l, (hl _ (mem_image_of_mem _ hc₀)).trans c₀.property⟩,
        fun a ha ↦ hl _ (mem_image_of_mem _ ha)⟩)
    (fun h h' ↦ h'.trans h)
  obtain ⟨h₁, h₂⟩ := out_le m.val
  refine ⟨(SeparationQuotient.mk m.val).out, ⟨fun y hy ↦ ?_, ?_⟩, h₁.trans m.property⟩
  · exact h₁.trans (hm ⟨y, (hy.trans h₁).trans m.property⟩ (hy.trans h₁))
  · rw [SeparationQuotient.mk_eq_mk.mpr (SeparationQuotient.mk_eq_mk.mp (Quotient.out_eq _))]

private theorem exists_rep_of_compact {D : Set X} (hD : IsCompact D) (hc : IsClosed D) {x : X}
    (hx : x ∈ D) : ∃ m ∈ Reps X, SpecLE m x := by
  refine exists_rep fun C hC ⟨c₀, hc₀⟩ hle ↦ ?_
  by_contra! hn
  have : Nonempty C := ⟨⟨c₀, hc₀⟩⟩
  obtain ⟨c, hcov⟩ := hD.elim_directed_cover (fun c : C ↦ (closure {c.val})ᶜ)
    (fun _ ↦ isClosed_closure.isOpen_compl)
    (fun z _ ↦ by
      obtain ⟨c, hc, hz⟩ := hn z
      exact mem_iUnion.mpr ⟨⟨c, hc⟩, hz⟩)
    (fun a b ↦ by
      obtain h | h := hC.total a.property b.property
      · exact ⟨a, subset_rfl, compl_subset_compl.mpr
          (closure_minimal (singleton_subset_iff.mpr h) isClosed_closure)⟩
      · exact ⟨b, compl_subset_compl.mpr
          (closure_minimal (singleton_subset_iff.mpr h) isClosed_closure), subset_rfl⟩)
  exact hcov (mem_of_specLE hc (hle _ c.property) hx) (subset_closure rfl)

/-- The open set of points that are not below a representative other than `m`. -/
private def Cell (m : X) : Set X := {z | ∃ m' ∈ Reps X \ {m}, SpecLE z m'}ᶜ

private theorem isOpen_cell [ScottTopologySpace X] (m : X) : IsOpen (Cell m) :=
  (isClosed_below sdiff_subset).isOpen_compl

private theorem mem_cell {m z : X} (hm : m ∈ Reps X) (h : SpecLE m z) : z ∈ Cell m :=
  fun ⟨_, hm', hz⟩ ↦ hm'.2 (rep_eq hm hm'.1 (h.trans hz)).symm

private theorem eq_of_mem_cell {m m' : X} (hm' : m' ∈ Reps X) (h : m' ∈ Cell m) : m' = m := by
  by_contra hne
  exact h ⟨m', ⟨hm', hne⟩, specLE_refl _⟩

private theorem finite_reps [ScottTopologySpace X] {D : Set X} (hD : IsCompact D)
    (hc : IsClosed D) : (Reps X ∩ D).Finite := by
  obtain ⟨t, ht⟩ := hD.elim_finite_subcover (fun m : Reps X ↦ Cell m.val) (fun _ ↦ isOpen_cell _)
    fun z hz ↦ by
      obtain ⟨m, hm, hmz⟩ := exists_rep_of_compact hD hc hz
      exact mem_iUnion.mpr ⟨⟨m, hm⟩, mem_cell hm hmz⟩
  refine (t.finite_toSet.image Subtype.val).subset fun m hm ↦ ?_
  obtain ⟨m', hm', h⟩ := mem_iUnion₂.mp (ht hm.2)
  exact ⟨m', hm', (eq_of_mem_cell hm.1 h).symm⟩

private theorem paracompact [ScottTopologySpace X] [LocallyRelativelyCompactSpace X] :
    ParacompactSpace X := by
  choose U hU hxU hUc using
    LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure (X := X)
  let T : X → Set (Reps X) := fun x ↦ {m | m.val ∈ closure (U x)}
  have hT : ∀ x, (T x).Finite := fun x ↦ by
    refine Finite.of_finite_image (f := Subtype.val) ((finite_reps (hUc x) isClosed_closure).subset
      ?_) Subtype.val_injective.injOn
    rintro _ ⟨m, hm, rfl⟩
    exact ⟨m.property, hm⟩
  let up : X → Set X := fun m ↦ {z | SpecLE m z}
  have hup : ∀ {m : X} {O : Set X}, IsOpen O → m ∈ O → up m ⊆ O := fun hO hm z hz ↦
    specLE_iff_forall_isOpen.mp hz _ hO hm
  have h₁ : LocallyFinite fun m : Reps X ↦ closure (up m.val) := by
    refine fun x ↦ ⟨U x, (hU x).mem_nhds (hxU x), (hT x).subset ?_⟩
    rintro m ⟨z, hz, hzU⟩
    obtain ⟨u, huU, hu⟩ := mem_closure_iff.mp hz (U x) (hU x) hzU
    exact mem_of_specLE isClosed_closure hu (subset_closure huU)
  let V : Reps X → Set X := fun m ↦
    (⋃ m' : {m' : Reps X // Disjoint (closure (up m'.val)) (up m.val)}, closure (up m'.val.val))ᶜ
  have hV : ∀ m, IsOpen (V m) := fun m ↦
    ((h₁.comp_injective Subtype.val_injective).isClosed_iUnion
      fun _ ↦ isClosed_closure).isOpen_compl
  have hVup : ∀ m, up m.val ⊆ V m := fun m z hz hn ↦ by
    obtain ⟨m', hm'⟩ := mem_iUnion.mp hn
    exact disjoint_left.mp m'.property hm' hz
  have h₂ : LocallyFinite V := by
    refine fun x ↦ ⟨U x, (hU x).mem_nhds (hxU x),
      ((hT x).biUnion fun m' _ ↦ hT m'.val).subset ?_⟩
    rintro m ⟨u, huV, hu⟩
    obtain ⟨m', hm', hmu⟩ := exists_rep_of_compact (hUc x) isClosed_closure (subset_closure hu)
    refine mem_biUnion (x := ⟨m', hm'⟩)
      (mem_of_specLE isClosed_closure hmu (subset_closure hu)) ?_
    have hnd : ¬ Disjoint (closure (up m')) (up m.val) := fun hd ↦
      huV (mem_iUnion.mpr ⟨⟨⟨m', hm'⟩, hd⟩, subset_closure hmu⟩)
    obtain ⟨y, hy, hmy⟩ := not_disjoint_iff.mp hnd
    exact mem_of_specLE isClosed_closure hmy (closure_mono (hup (hU m') (hxU m')) hy)
  refine ⟨fun α s hs hcov ↦ ?_⟩
  have ha : ∀ m : X, ∃ a, m ∈ s a := fun m ↦ mem_iUnion.mp (hcov ▸ mem_univ m)
  choose a ha using ha
  refine ⟨Reps X, fun m ↦ V m ∩ s (a m.val), fun m ↦ (hV m).inter (hs _), ?_,
    h₂.subset fun _ ↦ inter_subset_left, fun m ↦ ⟨a m.val, inter_subset_right⟩⟩
  refine eq_univ_of_forall fun z ↦ ?_
  obtain ⟨m, hm, hmz⟩ := exists_rep_of_compact (hUc z) isClosed_closure (subset_closure (hxU z))
  exact mem_iUnion.mpr ⟨⟨m, hm⟩, hVup ⟨m, hm⟩ hmz, hup (hs _) (ha m) hmz⟩

private theorem exists_lower {C : Set X} (hC : IsChain SpecLE C) (hne : C.Nonempty) {S : Set X}
    (hS : S.Finite) : S ⊆ C → ∃ d ∈ C, ∀ c ∈ S, SpecLE d c := by
  refine Set.Finite.induction_on (motive := fun S _ ↦ S ⊆ C → ∃ d ∈ C, ∀ c ∈ S, SpecLE d c)
    S hS ?_ ?_
  · obtain ⟨d, hd⟩ := hne
    exact fun _ ↦ ⟨d, hd, fun c hc ↦ hc.elim⟩
  · intro a S _ _ ih h
    obtain ⟨d, hd, hs⟩ := ih ((subset_insert _ _).trans h)
    have ha := h (mem_insert a S)
    obtain hda | had := hC.total hd ha
    · exact ⟨d, hd, forall_mem_insert.mpr ⟨hda, hs⟩⟩
    · exact ⟨a, ha, forall_mem_insert.mpr ⟨specLE_refl a, fun c hc ↦ had.trans (hs c hc)⟩⟩

private theorem exists_rep_of_paracompact [ParacompactSpace X] (x : X) :
    ∃ m ∈ Reps X, SpecLE m x := by
  refine exists_rep fun C hC hne hle ↦ ?_
  by_contra! hn
  obtain ⟨β, t, ht, hcov, hf, hr⟩ := ParacompactSpace.locallyFinite_refinement C
    (fun c ↦ (closure {c.val})ᶜ) (fun _ ↦ isClosed_closure.isOpen_compl)
    (eq_univ_of_forall fun z ↦ by
      obtain ⟨c, hc, hz⟩ := hn z
      exact mem_iUnion.mpr ⟨⟨c, hc⟩, hz⟩)
  choose c hc using hr
  obtain ⟨d, hd, hdc⟩ := exists_lower hC hne ((hf.point_finite x).image fun b ↦ (c b).val)
    (by rintro _ ⟨b, -, rfl⟩; exact (c b).property)
  obtain ⟨b, hb⟩ := mem_iUnion.mp (hcov ▸ mem_univ d)
  have hxb : x ∈ t b := specLE_iff_forall_isOpen.mp (hle d hd) _ (ht b) hb
  exact hc b hb (hdc _ ⟨b, hxb, rfl⟩)

private theorem locallyRelativelyCompact [ScottTopologySpace X] [ParacompactSpace X] :
    LocallyRelativelyCompactSpace X := by
  obtain ⟨β, t, ht, hcov, hf, hr⟩ := ParacompactSpace.locallyFinite_refinement (Reps X)
    (fun m ↦ Cell m.val) (fun _ ↦ isOpen_cell _) (eq_univ_of_forall fun z ↦ by
      obtain ⟨m, hm, hmz⟩ := exists_rep_of_paracompact z
      exact mem_iUnion.mpr ⟨⟨m, hm⟩, mem_cell hm hmz⟩)
  have hb : ∀ m : X, ∃ b, m ∈ t b := fun m ↦ mem_iUnion.mp (hcov ▸ mem_univ m)
  choose b hb using hb
  have hinj : InjOn b (Reps X) := by
    intro m hm m' hm' h
    obtain ⟨m'', hs⟩ := hr (b m)
    exact (eq_of_mem_cell hm (hs (hb m))).trans (eq_of_mem_cell hm' (hs (h ▸ hb m'))).symm
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨N, hN, hfin⟩ := hf x
  refine ⟨interior N, isOpen_interior, mem_interior_iff_mem_nhds.mpr hN, ?_⟩
  have hA : (Reps X ∩ closure (interior N)).Finite := by
    refine Finite.of_finite_image (hfin.subset ?_) (hinj.mono inter_subset_left)
    rintro _ ⟨m, ⟨-, hm⟩, rfl⟩
    obtain ⟨z, hz, hzN⟩ := mem_closure_iff.mp hm _ (ht (b m)) (hb m)
    exact ⟨z, hz, interior_subset hzN⟩
  refine (IsCompact.saturation hA.isCompact).of_isClosed_subset isClosed_closure fun z hz ↦ ?_
  obtain ⟨m, hm, hmz⟩ := exists_rep_of_paracompact z
  exact mem_saturation_iff.mpr ⟨m, ⟨hm, mem_of_specLE isClosed_closure hmz hz⟩, hmz⟩

/-- Paracompact Scott spaces are locally relatively compact. -/
theorem op11292 : ¬ FrontierMined.RankedTriple0156 := by
  rintro ⟨X, _, hl, _, _⟩
  exact hl locallyRelativelyCompact

/-- Locally relatively compact Scott spaces are paracompact. -/
theorem op11380 : ¬ FrontierMined.RankedTriple0556 := by
  rintro ⟨X, _, _, hp, _⟩
  exact hp paracompact

end TopologyByExample.OpenProblems.Resolved.ScottParacompact
