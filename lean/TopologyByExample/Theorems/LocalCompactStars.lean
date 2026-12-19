/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle057
public import TopologyByExample.Theorems.CompactnessVariants

/-!
# Locally relatively compact para-Lindelöf spaces are strongly paracompact

A locally countable refinement of a cover by relatively compact open sets has
countable stars. Its intersection graph provides clopen Lindelöf pieces, to
which the compact exhaustion theorem applies separately.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LocalCompactStars

variable {X : Type*} [TopologicalSpace X]

private theorem countable_star {V : Set (Set X)}
    (h : ∀ x, ∃ t ∈ 𝓝 x, {v ∈ V | (v ∩ t).Nonempty}.Countable)
    {u : Set X} (hc : IsCompact (closure u)) : {v ∈ V | (v ∩ u).Nonempty}.Countable := by
  choose t ht hs using h
  obtain ⟨F, -, hf⟩ := hc.elim_nhds_subcover t (fun x _ ↦ ht x)
  refine (F.finite_toSet.countable.biUnion
    (t := fun x _ ↦ {v ∈ V | (v ∩ t x).Nonempty}) fun x _ ↦ hs x).mono ?_
  rintro v ⟨hv, x, hx, hu⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hf (subset_closure hu))
  exact mem_iUnion₂.mpr ⟨y, hy, hv, x, hx, hxy⟩

private def stable (V : Set (Set X)) (s : Set X) : Prop :=
  ∀ v ∈ V, ∀ y ∈ v, ∀ z ∈ v, y ∈ s → z ∈ s

private def profile (V : Set (Set X)) (x : X) : Set (Set X) :=
  {s | stable V s ∧ x ∈ s}

omit [TopologicalSpace X] in
private theorem profile_eq {V : Set (Set X)} {v : Set X} (hv : v ∈ V) {x y : X}
    (hx : x ∈ v) (hy : y ∈ v) : profile V x = profile V y := by
  exact Subset.antisymm (fun _ h ↦ ⟨h.1, h.1 _ hv x hx y hy h.2⟩)
    (fun _ h ↦ ⟨h.1, h.1 _ hv y hy x hx h.2⟩)

private theorem exists_piece {V : Set (Set X)} (ho : ∀ v ∈ V, IsOpen v)
    (hc : ⋃₀ V = univ) (hk : ∀ v ∈ V, IsCompact (closure v))
    (hs : ∀ u ∈ V, {v ∈ V | (v ∩ u).Nonempty}.Countable) (x : X) :
    IsClopen {y | profile V y = profile V x} ∧ IsLindelof {y | profile V y = profile V x} := by
  let C := {y | profile V y = profile V x}
  have hclosed : IsClosed C := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro y hy
    obtain ⟨v, hv, hyv⟩ := Refinements.member hc y
    exact ⟨v, fun z hz he ↦ hy ((profile_eq hv hyv hz).trans he), ho _ hv, hyv⟩
  refine ⟨⟨hclosed, isOpen_iff_forall_mem_open.mpr ?_⟩, ?_⟩
  · intro y hy
    obtain ⟨v, hv, hyv⟩ := Refinements.member hc y
    exact ⟨v, fun z hz ↦ (profile_eq hv hz hyv).trans hy, ho _ hv, hyv⟩
  obtain ⟨r, hr, hxr⟩ := Refinements.member hc x
  let step (A : Set (Set X)) := ⋃ u ∈ A, {v ∈ V | (v ∩ u).Nonempty}
  let T (n : ℕ) := step^[n] {r}
  have ht (n : ℕ) : T n ⊆ V ∧ (T n).Countable := by
    induction n with
    | zero => exact ⟨singleton_subset_iff.mpr hr, countable_singleton _⟩
    | succ n ih =>
      rw [show T (n+1) = step (T n) from Function.iterate_succ_apply' _ _ _]
      refine ⟨?_, ih.2.biUnion fun u hu ↦ hs u (ih.1 hu)⟩
      intro v hv
      obtain ⟨u, _, h, -⟩ := mem_iUnion₂.mp hv
      exact h
  let A := ⋃ n, T n
  have ha : A.Countable := countable_iUnion fun n ↦ (ht n).2
  have hsub : A ⊆ V := iUnion_subset fun n ↦ (ht n).1
  have hst : stable V (⋃₀ A) := by
    intro v hv y hy z hz ha
    obtain ⟨u, hu, hyu⟩ := mem_sUnion.mp ha
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    refine mem_sUnion.mpr ⟨v, mem_iUnion.mpr ⟨n+1, ?_⟩, hz⟩
    rw [show T (n+1) = step (T n) from Function.iterate_succ_apply' _ _ _]
    exact mem_iUnion₂.mpr ⟨u, hn, hv, y, hy, hyu⟩
  have hx : ⋃₀ A ∈ profile V x :=
    ⟨hst, mem_sUnion.mpr ⟨r, mem_iUnion.mpr ⟨0, rfl⟩, hxr⟩⟩
  have hL : IsLindelof (⋃ v ∈ A, closure v) :=
    ha.isLindelof_biUnion fun v hv ↦ (hk v (hsub hv)).isLindelof
  refine hL.of_isClosed_subset hclosed ?_
  intro y hy
  have hy' : ⋃₀ A ∈ profile V y := (show profile V y = profile V x from hy).symm ▸ hx
  obtain ⟨v, hv, hyv⟩ := mem_sUnion.mp hy'.2
  exact mem_iUnion₂.mpr ⟨v, hv, subset_closure hyv⟩

private theorem refine_piece [LocallyRelativelyCompactSpace X] {s : Set X}
    (h : IsClopen s) (hl : IsLindelof s) {U : Set (Set X)}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ∃ W : Set (Set X), (∀ w ∈ W, IsOpen w ∧ w ⊆ s ∧ ∃ u ∈ U, w ⊆ u) ∧
      s ⊆ ⋃₀ W ∧ ∀ w ∈ W, {v ∈ W | (v ∩ w).Nonempty}.Finite := by
  have : LindelofSpace s := isLindelof_iff_lindelofSpace.mp hl
  have : LocallyRelativelyCompactSpace s :=
    h.isClosed.isClosedEmbedding_subtypeVal.locallyRelativelyCompactSpace
  have hp : StronglyParacompactSpace s := SatJ.stronglyParacompact_of_lindelof_lrc
  let T := Set.preimage (Subtype.val : s → X) '' U
  have hto : ∀ u ∈ T, IsOpen u := by
    rintro _ ⟨u, hu, rfl⟩
    exact (ho u hu).preimage continuous_subtypeVal
  have htc : ⋃₀ T = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨u, hu, hx⟩ := Refinements.member hc x.val
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hu, hx⟩
  obtain ⟨V, hv, hfin⟩ := hp.refineCover T hto htc
  let f := Set.image (Subtype.val : s → X)
  refine ⟨f '' V 0, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv', rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hsub⟩ := (hv 0).refines _ hv'
    refine ⟨h.isOpen.isOpenMap_subtypeVal _ ((hv 0).isOpen _ hv'), ?_,
      u, hu, image_subset_iff.mpr hsub⟩
    rintro _ ⟨y, -, rfl⟩
    exact y.property
  · intro x hx
    obtain ⟨v, hv', hxv⟩ := Refinements.member (hv 0).cover ⟨x, hx⟩
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hv', ⟨⟨x, hx⟩, hxv, rfl⟩⟩
  · rintro _ ⟨w, hw, rfl⟩
    apply ((hfin w hw).image f).subset
    rintro _ ⟨⟨v, hv', rfl⟩, _, ⟨x, hx, rfl⟩, y, hy, he⟩
    exact ⟨v, ⟨hv', x, hx, (Subtype.ext he : y = x) ▸ hy⟩, rfl⟩

/-- Local relative compactness turns para-Lindelöfness into strong paracompactness. -/
theorem stronglyParacompactSpace [LocallyRelativelyCompactSpace X] [h : ParaLindelofSpace X] :
    StronglyParacompactSpace X := by
  let D := {u : Set X | IsOpen u ∧ IsCompact (closure u)}
  have hd : ⋃₀ D = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨u, hu, hx, hk⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
    exact mem_sUnion.mpr ⟨u, ⟨hu, hk⟩, hx⟩
  obtain ⟨V, hv, hloc⟩ := h.refineCover D (fun _ hu ↦ hu.1) hd
  have hk (v) (hv' : v ∈ V 0) : IsCompact (closure v) := by
    obtain ⟨u, hu, hsub⟩ := (hv 0).refines _ hv'
    exact hu.2.of_isClosed_subset isClosed_closure (closure_mono hsub)
  let C (x : X) := {y | profile (V 0) y = profile (V 0) x}
  let S := range C
  have hs (s : S) : IsClopen s.val ∧ IsLindelof s.val := by
    obtain ⟨x, he⟩ := s.property
    rw [← he]
    exact exists_piece (hv 0).isOpen (hv 0).cover hk
      (fun v hv ↦ countable_star hloc (hk v hv)) x
  have eq (s t : S) (x : X) (hx : x ∈ s.val) (hy : x ∈ t.val) : s = t := by
    obtain ⟨a, ha⟩ := s.property
    obtain ⟨b, hb⟩ := t.property
    rw [← ha] at hx
    rw [← hb] at hy
    have he := (show profile (V 0) x = profile (V 0) a from hx).symm.trans hy
    apply Subtype.ext
    rw [← ha, ← hb]
    exact congrArg (fun z ↦ {y | profile (V 0) y = z}) he
  constructor
  intro U ho hc
  choose W hw hcov hf using fun s : S ↦ refine_piece (hs s).1 (hs s).2 ho hc
  refine ⟨fun _ ↦ ⋃ s, W s, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · intro w hw'
    obtain ⟨s, h⟩ := mem_iUnion.mp hw'
    exact (hw s w h).1
  · apply eq_univ_of_forall
    intro x
    let s : S := ⟨C x, mem_range_self x⟩
    obtain ⟨w, hw', hx⟩ := mem_sUnion.mp (hcov s (show x ∈ s.val from rfl))
    exact mem_sUnion.mpr ⟨w, mem_iUnion.mpr ⟨s, hw'⟩, hx⟩
  · intro w hw'
    obtain ⟨s, h⟩ := mem_iUnion.mp hw'
    exact (hw s w h).2.2
  · intro w hw'
    obtain ⟨s, h⟩ := mem_iUnion.mp hw'
    apply (hf s w h).subset
    rintro v ⟨hv, x, hx, hy⟩
    obtain ⟨t, ht⟩ := mem_iUnion.mp hv
    obtain rfl := eq t s x ((hw t v ht).2.1 hx) ((hw s w h).2.1 hy)
    exact ⟨ht, x, hx, hy⟩

end TopologyByExample.LocalCompactStars
