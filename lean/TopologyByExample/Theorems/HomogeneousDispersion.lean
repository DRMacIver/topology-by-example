/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishBiconnectedSeparators
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Countable dispersion sets in homogeneous Lindelöf spaces

If no countable set disperses the space, countably many translates show that
nondegenerate connected sets survive at every open set after any countable deletion.
Biconnectedness then forces every closed separator to be uncountable. For separable
spaces it suffices to consider the boundaries of closures of open sets, of which
there are at most continuum many.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal
open scoped Function

namespace TopologyByExample.HomogeneousDispersion

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A countable deletion cannot remove all nondegenerate connected sets meeting
one open set unless a countable deletion disperses the whole space. -/
theorem survives [HomogeneousSpace X] [LindelofSpace X] (h : ¬HasCountableDispersionSet X)
    {D U : Set X} (hd : D.Countable) (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ C : Set X, C ⊆ Dᶜ ∧ IsPreconnected C ∧ C.Nontrivial ∧ (C ∩ U).Nonempty := by
  obtain ⟨u, hu⟩ := hu
  choose e he using fun x : X ↦ HomogeneousSpace.out x u
  obtain ⟨I, hi, hcov⟩ := isLindelof_univ.elim_countable_subcover
    (fun x ↦ e x ⁻¹' U) (fun x ↦ ho.preimage (e x).continuous)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, show e x x ∈ U by rwa [he]⟩)
  let E := ⋃ x ∈ I, e x ⁻¹' D
  have hc : E.Countable := hi.biUnion fun x _ ↦ hd.preimage (e x).injective
  have hn : ¬IsTotallyDisconnected Eᶜ := fun ht ↦ h ⟨E, hc, ht⟩
  rw [IsTotallyDisconnected] at hn
  push Not at hn
  obtain ⟨B, hb, hbc, hbn⟩ := hn
  obtain ⟨y, hy⟩ := hbn.nonempty
  obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (hcov (mem_univ y))
  refine ⟨e x '' B, ?_, hbc.image _ (e x).continuous.continuousOn,
    hbn.image (e x).injective, _, mem_image_of_mem _ hy, hxy⟩
  rintro _ ⟨z, hz, rfl⟩ hzd
  exact hb hz (mem_iUnion₂.mpr ⟨x, hx, hzd⟩)

variable [BiconnectedSpace X]

private theorem large_boundary (survive : ∀ {D U : Set X}, D.Countable → IsOpen U →
    U.Nonempty → ∃ C : Set X, C ⊆ Dᶜ ∧ IsPreconnected C ∧ C.Nontrivial ∧ (C ∩ U).Nonempty)
    {F : Set X} (hf : IsClosed F) (hi : (interior F).Nonempty) (he : Fᶜ.Nonempty) :
    ¬(F \ interior F).Countable := by
  intro hc
  obtain ⟨A, ha, hac, han, hai⟩ := survive hc isOpen_interior hi
  obtain ⟨B, hb, hbc, hbn, hbe⟩ := survive hc hf.isOpen_compl he
  have cover {C : Set X} (hs : C ⊆ (F \ interior F)ᶜ) : C ⊆ interior F ∪ Fᶜ := by
    intro x hx
    exact or_iff_not_imp_left.mpr fun hn hxf ↦ hs hx ⟨hxf, hn⟩
  have hd : Disjoint (interior F) Fᶜ := disjoint_compl_right.mono_left interior_subset
  have ha' := hac.subset_left_of_subset_union isOpen_interior hf.isOpen_compl hd (cover ha) hai
  have hb' := hbc.subset_right_of_subset_union isOpen_interior hf.isOpen_compl hd (cover hb) hbe
  exact (BiconnectedSpace.subsingleton_or_subsingleton hac hbc (hd.mono ha' hb')).elim
    han.not_subsingleton hbn.not_subsingleton

variable [SeparableSpace X]

omit [BiconnectedSpace X] in
private theorem few_boundaries :
    #{S : Set X | ∃ U : Set X, IsOpen U ∧ S = closure U \ interior (closure U)} ≤ 𝔠 := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  let f (s : Set D) := closure (Subtype.val '' s) \ interior (closure (Subtype.val '' s))
  refine (mk_le_mk_of_subset (t := range f) ?_).trans (mk_range_le.trans ?_)
  · rintro _ ⟨U, ho, rfl⟩
    have he : Subtype.val '' ((Subtype.val : D → X) ⁻¹' U) = U ∩ D := by
      rw [image_preimage_eq_inter_range, Subtype.range_coe]
    have he' : closure (U ∩ D) = closure U :=
      (closure_mono inter_subset_left).antisymm
        (closure_minimal (hd.open_subset_closure_inter ho) isClosed_closure)
    exact ⟨Subtype.val ⁻¹' U, by simp only [f, he, he']⟩
  · rw [mk_set, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero hc.le_aleph0

private def boundaries (X : Type u) [TopologicalSpace X] : Set (Set X) :=
  {S | ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ (closure U)ᶜ.Nonempty ∧
    S = closure U \ interior (closure U)}

omit [BiconnectedSpace X] [SeparableSpace X] in
private theorem connected_of_hits {A : Set X} (hd : Dense A)
    (hit : ∀ S ∈ boundaries X, (A ∩ S).Nonempty) : IsPreconnected A := by
  rintro U V hu hv hcov ⟨x, -, hx⟩ ⟨y, -, hy⟩
  by_contra hn
  have huv : Disjoint U V := disjoint_left.mpr fun z hz hz' ↦
    hn (hd.exists_mem_open (hu.inter hv) ⟨z, hz, hz'⟩)
  have hv' := (huv.closure_left hv).symm.subset_compl_right
  obtain ⟨z, hz, hzc, hzi⟩ := hit _ ⟨U, hu, ⟨x, hx⟩, ⟨y, hv' hy⟩, rfl⟩
  exact (hcov hz).elim (fun h ↦ hzi (interior_maximal subset_closure hu h))
    (fun h ↦ hv' h hzc)

/-- Choose distinct representatives when every set is at least as large
as the entire index type. -/
private theorem representatives {I Y : Type u} (S : I → Set Y) (h : ∀ i, #I ≤ #(S i)) :
    ∃ f : I → Y, Function.Injective f ∧ ∀ i, f i ∈ S i := by
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt I
  have step (i : I) (prev : ∀ j, j < i → Y) :
      ∃ y ∈ S i, ∀ j (hj : j < i), y ≠ prev j hj := by
    let g (j : Iio i) := prev j j.property
    have hlt : #(range g) < #(S i) := mk_range_le.trans_lt ((mk_Iio_lt i hord).trans_le (h i))
    obtain ⟨y, hy, hn⟩ := Set.not_subset.mp
      (show ¬S i ⊆ range g from fun hs ↦ hlt.not_ge (mk_le_mk_of_subset hs))
    exact ⟨y, hy, fun j hj he ↦ hn ⟨⟨j, hj⟩, he.symm⟩⟩
  let f : I → Y := wellFounded_lt.fix fun i prev ↦ (step i prev).choose
  have spec (i : I) : f i ∈ S i ∧ ∀ j, j < i → f i ≠ f j := by
    have he : f i = (step i (fun j _ ↦ f j)).choose := by
      unfold f
      rw [WellFounded.fix_eq]
    rw [he]
    exact (step i (fun j _ ↦ f j)).choose_spec
  refine ⟨f, ?_, fun i ↦ (spec i).1⟩
  intro i j he
  by_contra hne
  exact (lt_or_gt_of_ne hne).elim (fun hlt ↦ (spec j).2 i hlt he.symm)
    (fun hlt ↦ (spec i).2 j hlt he)

/-- Under CH it suffices to show that, in the absence of a countable dispersion set,
nondegenerate connected sets survive countable deletion at every nonempty open set. -/
theorem dispersion_of_survival [T1Space X] (hCH : continuum.{0} = aleph 1)
    (survive : ¬HasCountableDispersionSet X → ∀ {D U : Set X}, D.Countable → IsOpen U →
      U.Nonempty → ∃ C : Set X, C ⊆ Dᶜ ∧ IsPreconnected C ∧ C.Nontrivial ∧ (C ∩ U).Nonempty) :
    HasCountableDispersionSet X := by
  by_contra h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have hsmall : #(boundaries X) ≤ 𝔠 := by
    refine (mk_le_mk_of_subset ?_).trans (few_boundaries (X := X))
    rintro _ ⟨U, ho, -, -, rfl⟩
    exact ⟨U, ho, rfl⟩
  let I := (continuum.{u}).ord.ToType
  have hi : #I = 𝔠 := mk_ord_toType _
  have hsize : #(I × boundaries X) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id, hi]
    exact (mul_le_mul' le_rfl hsmall).trans_eq continuum_mul_self
  have hlarge (S : boundaries X) : 𝔠 ≤ #(S.val \ D : Set X) := by
    have he : continuum.{u} = aleph 1 := by
      simpa only [lift_continuum, lift_aleph, Ordinal.lift_one] using
        congrArg Cardinal.lift.{u} hCH
    rw [he, aleph_one_le_iff, ← not_le, le_aleph0_iff_set_countable]
    intro hsc
    have hs : S.val.Countable := (hsc.union hc).mono (subset_sdiff_union _ _)
    obtain ⟨U, ho, hu, hext, heq⟩ := S.property
    rw [heq] at hs
    exact large_boundary (survive h) isClosed_closure
      (hu.mono (interior_maximal subset_closure ho)) hext hs
  obtain ⟨f, hf, hmem⟩ := representatives (fun p : I × boundaries X ↦ p.2.val \ D)
    (fun p ↦ hsize.trans (hlarge p.2))
  let A (i : I) := D ∪ range (fun S ↦ f (i, S))
  have outside {i j : I} (hne : i ≠ j) (S : boundaries X) : f (j, S) ∉ A i := by
    rintro (hm | ⟨T, ht⟩)
    · exact (hmem (j, S)).2 hm
    · exact hne (congrArg Prod.fst (hf ht))
  have disj : Pairwise (Disjoint on fun i ↦ interior (A i)) := by
    intro i j hij
    refine disjoint_left.mpr fun x hxi hxj ↦ ?_
    have hsub : interior (A i) ∩ interior (A j) ⊆ D := by
      rintro y ⟨hyi, hyj⟩
      obtain hy | ⟨S, rfl⟩ := interior_subset hyj
      · exact hy
      · exact (outside hij S (interior_subset hyi)).elim
    obtain ⟨C, hs, -, -, z, hz, hz'⟩ :=
      survive h hc (isOpen_interior.inter isOpen_interior) ⟨x, hxi, hxj⟩
    exact hs hz (hsub hz')
  have hu : ¬Countable I := by
    intro ht
    exact aleph0_lt_continuum.not_ge (hi.ge.trans mk_le_aleph0)
  have hex : ∃ i, ¬(interior (A i)).Nonempty := by
    by_contra! hn
    exact hu (disj.countable_of_isOpen_disjoint (fun _ ↦ isOpen_interior) hn)
  obtain ⟨i, hi'⟩ := hex
  have : Nontrivial I := not_subsingleton_iff_nontrivial.mp fun hs ↦ hu (by infer_instance)
  obtain ⟨j, hj⟩ := exists_ne i
  have ha : Dense (A i) := hd.mono subset_union_left
  have hb : Dense (A i)ᶜ := interior_eq_empty_iff_dense_compl.mp
    (not_nonempty_iff_eq_empty.mp hi')
  have hac := connected_of_hits ha fun S hs ↦
    ⟨f (i, ⟨S, hs⟩), Or.inr (mem_range_self _), (hmem (i, ⟨S, hs⟩)).1⟩
  have hbc := connected_of_hits hb fun S hs ↦
    ⟨f (j, ⟨S, hs⟩), outside hj.symm _, (hmem (j, ⟨S, hs⟩)).1⟩
  have big {C : Set X} (hdc : Dense C) (hs : C.Subsingleton) : False := by
    have heq : C = Set.univ := hs.isClosed.closure_eq.symm.trans hdc.closure_eq
    exact h ⟨C, hs.countable, by rw [heq, compl_univ]; exact isTotallyDisconnected_empty⟩
  exact (BiconnectedSpace.subsingleton_or_subsingleton hac hbc disjoint_compl_right).elim
    (big ha) (big hb)

/-- Under CH, separable homogeneous Lindelöf biconnected T₁ spaces have
countable dispersion sets. -/
theorem countable_dispersion [T1Space X] [HomogeneousSpace X] [LindelofSpace X]
    (hCH : continuum.{0} = aleph 1) : HasCountableDispersionSet X :=
  dispersion_of_survival hCH fun h ↦ survives h

end TopologyByExample.HomogeneousDispersion
