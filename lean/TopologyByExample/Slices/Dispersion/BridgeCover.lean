/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Bridge
public import TopologyByExample.Theorems.Refinements

/-!
# Open cover refinements on a bridge

Restrict one cover to both sides after deleting the join from all but one member.
At each stage replace the sets containing the join by a single set. Each new star is
controlled by finitely many original stars, and order one is preserved pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotBridge

open WedgeAt

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {a : X} {b : Y}

open Refinements

variable {Z : Type*} [TopologicalSpace Z]
  {P : (ℕ → Set (Set X)) → Prop} {Q : (ℕ → Set (Set Y)) → Prop}

private theorem restrict_cover {i : X → Y} {r : Y → X} (hi : Continuous i)
    (hr : Continuous r) (he : Function.LeftInverse r i) (h : CoverRefinable Y Q)
    (hp : ∀ V, Q V → P (fun n ↦ preimage i '' V n)) : CoverRefinable X P := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hq⟩ := h.refineCover (preimage r '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (ho u hu).preimage hr)
    (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  refine ⟨_, fun n ↦ ⟨?_, ?_, ?_⟩, hp V hq⟩
  · rintro _ ⟨v, hv', rfl⟩
    exact ((hv n).isOpen v hv').preimage hi
  · rw [sUnion_image, ← preimage_sUnion, (hv n).cover, preimage_univ]
  · rintro _ ⟨v, hv', rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := (hv n).refines v hv'
    exact ⟨u, hu, fun x hx ↦ he x ▸ show r (i x) ∈ u from hs hx⟩

private theorem restrict_subpara {i : X → Y} {r : Y → X} (hi : Continuous i)
    (hr : Continuous r) (he : Function.LeftInverse r i) (h : SubparacompactSpace Y) :
    SubparacompactSpace X := by
  refine restrict_cover hi hr he h fun V hv x ↦ ?_
  obtain ⟨n, hn⟩ := hv (i x)
  refine ⟨n, (hn.image (preimage i)).anti ?_⟩
  rintro _ ⟨⟨v, hv', rfl⟩, hx⟩
  exact ⟨v, ⟨hv', hx⟩, rfl⟩

private theorem restrict_strong {i : X → Y} {r : Y → X} (hi : Continuous i)
    (hr : Continuous r) (he : Function.LeftInverse r i) (h : StronglyParacompactSpace Y) :
    StronglyParacompactSpace X := by
  refine restrict_cover hi hr he h fun V hv ↦ ?_
  rintro _ ⟨t, ht, rfl⟩
  refine ((hv t ht).image (preimage i)).subset ?_
  rintro _ ⟨⟨v, hv', rfl⟩, x, hx, hx'⟩
  exact ⟨v, ⟨hv', i x, hx, hx'⟩, rfl⟩

private def hub {A : Type*} (x : A) (V : Set (Set A)) := ⋃₀ {v ∈ V | x ∈ v}

open Classical in
private def cell {A B : Type*} (i : A → B) (x : A) (S : Set B) (v : Set A) :=
  if x ∈ v then S else i '' v

private def Trace {A B : Type*} (i : A → B) (x : A) (S : Set B)
    (V : Set (Set A)) (W : Set (Set B)) : Prop :=
  ∀ y t, t ∈ W → i y ∈ t → ∃ v ∈ V, y ∈ v ∧ cell i x S v = t

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem trace_of_cover {i : X → Y} {S : Set Y}
    {V : Set (Set X)} {W : Set (Set Y)} (hi : Function.Injective i)
    (hs : i ⁻¹' S = hub a V)
    (hw : ∀ y t, t ∈ W → i y ∈ t → t = S ∨ t ∈ cell i a S '' V) :
    Trace i a S V W := by
  intro y t ht hy
  by_cases h : t = S
  · subst t
    obtain ⟨v, ⟨hv, ha⟩, hy'⟩ := mem_sUnion.mp (show y ∈ hub a V by rw [← hs]; exact hy)
    exact ⟨v, hv, hy', by simp [cell, ha]⟩
  obtain ⟨v, hv, rfl⟩ := (hw y t ht hy).resolve_left h
  have hn : a ∉ v := fun h' ↦ h (by simp [cell, h'])
  exact ⟨v, hv, hi.mem_set_image.mp (by simpa only [cell, ite_eq_right hn] using hy), rfl⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem Trace.unique {i : X → Y} {S : Set Y} {V : Set (Set X)} {W : Set (Set Y)}
    (h : Trace i a S V W) {x : X} (hx : {v ∈ V | x ∈ v}.Subsingleton) :
    {t ∈ W | i x ∈ t}.Subsingleton := by
  rintro t ⟨ht, hx'⟩ u ⟨hu, hx''⟩
  obtain ⟨v, hv, hy, rfl⟩ := h x t ht hx'
  obtain ⟨w, hw, hz, rfl⟩ := h x u hu hx''
  exact congrArg _ (hx ⟨hv, hy⟩ ⟨hw, hz⟩)

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem Trace.finite {i : X → Y} {S : Set Y} {V : Set (Set X)} {W : Set (Set Y)}
    (h : Trace i a S V W) (hi : Function.Injective i) (hc : ⋃₀ V = univ)
    (hf : ∀ t ∈ V, {v ∈ V | (v ∩ t).Nonempty}.Finite) (t : Set Y) (ht : t ∈ W) :
    {u ∈ W | ∃ x, i x ∈ u ∩ t}.Finite := by
  obtain ⟨v, hv, ha⟩ := member hc a
  let A := {w ∈ V | cell i a S w = t}
  have hA : A.Finite := by
    refine ((hf v hv).insert (i ⁻¹' t)).subset ?_
    rintro w ⟨hw, rfl⟩
    by_cases hn : a ∈ w
    · exact Or.inr ⟨hw, a, hn, ha⟩
    · exact Or.inl (by simp [cell, hn, hi.preimage_image])
  refine ((hA.biUnion fun w hw ↦ hf w hw.1).image (cell i a S)).subset ?_
  rintro u ⟨hu, x, hx, hx'⟩
  obtain ⟨w, hw, hw', he⟩ := h x t ht hx'
  obtain ⟨q, hq, hq', he'⟩ := h x u hu hx
  exact ⟨q, mem_iUnion₂.mpr ⟨w, ⟨hw, he⟩, hq, x, hq', hw'⟩, he'⟩

private def adjust {A : Type*} (U : Set (Set A)) (s w : Set A) :=
  insert w ((fun v ↦ v \ s) '' U)

private theorem adjust_refines {U : Set (Set X)} (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = univ) {s w : Set X} (hs : IsClosed s) (hw : w ∈ U) (hsw : s ⊆ w) :
    OpenRefinement U (adjust U s w) := by
  constructor
  · rintro _ (rfl | ⟨v, hv, rfl⟩)
    · exact ho _ hw
    · exact (ho _ hv).sdiff hs
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
    by_cases h : x ∈ s
    · exact ⟨w, Or.inl rfl, hsw h⟩
    obtain ⟨v, hv, hx⟩ := member hc x
    exact ⟨_, Or.inr (mem_image_of_mem _ hv), hx, h⟩
  · rintro _ (rfl | ⟨v, hv, rfl⟩)
    · exact ⟨_, hw, Subset.rfl⟩
    · exact ⟨v, hv, sdiff_subset⟩

private theorem refine_side {U : Set (Set Z)} {w : Set Z} {i : X → Z}
    (h : CoverRefinable X P) (hi : Continuous i) (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = univ) (hw : w ∈ U) (ha : i a ∈ w) (he : IsClosed {i a}) :
    ∃ V, P V ∧ ∀ n, OpenRefinement (preimage i '' U) (V n) ∧ hub a (V n) ⊆ i ⁻¹' w := by
  have hadj := adjust_refines ho hc he hw (singleton_subset_iff.mpr ha)
  obtain ⟨V, hv, hp⟩ := h.refineCover (preimage i '' adjust U {i a} w)
    (by rintro _ ⟨u, hu, rfl⟩; exact (hadj.isOpen _ hu).preimage hi)
    (by rw [sUnion_image, ← preimage_sUnion, hadj.cover, preimage_univ])
  refine ⟨V, hp, fun n ↦ ⟨⟨(hv n).isOpen, (hv n).cover, ?_⟩, ?_⟩⟩
  · intro v hmem
    obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := (hv n).refines v hmem
    obtain ⟨t, ht, hsub⟩ := hadj.refines u hu
    exact ⟨_, mem_image_of_mem _ ht, hs.trans (preimage_mono hsub)⟩
  · intro x hx
    obtain ⟨v, ⟨hmem, hva⟩, hvx⟩ := mem_sUnion.mp hx
    obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := (hv n).refines v hmem
    rcases hu with rfl | ⟨u, _, rfl⟩
    · exact hs hvx
    · exact ((hs hva).2 rfl).elim

private theorem cell_valid {U : Set (Set Y)} {V : Set (Set X)} {i : X → Y}
    {S : Set Y} (h : OpenRefinement (preimage i '' U) V)
    (ho : ∀ {v}, IsOpen v → a ∉ v → IsOpen (i '' v))
    (hs : IsOpen S) (ht : ∃ w ∈ U, S ⊆ w) {t} (hmem : t ∈ cell i a S '' V) :
    IsOpen t ∧ ∃ w ∈ U, t ⊆ w := by
  obtain ⟨v, hv, rfl⟩ := hmem
  by_cases ha : a ∈ v
  · simpa only [cell, ite_eq_left ha] using And.intro hs ht
  obtain ⟨_, ⟨w, hw, rfl⟩, hsub⟩ := h.refines v hv
  simp only [cell, ite_eq_right ha]
  exact ⟨ho (h.isOpen v hv) ha, w, hw, image_subset_iff.mpr hsub⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem cell_cover {V : Set (Set X)} {i : X → Y} {S : Set Y} (hc : ⋃₀ V = univ)
    (he : i ⁻¹' S = hub a V) (x : X) : i x ∈ ⋃₀ (cell i a S '' V) := by
  obtain ⟨v, hv, hx⟩ := member hc x
  refine mem_sUnion.mpr ⟨_, mem_image_of_mem _ hv, ?_⟩
  by_cases ha : a ∈ v
  · have hy : x ∈ i ⁻¹' S := by rw [he]; exact mem_sUnion.mpr ⟨v, ⟨hv, ha⟩, hx⟩
    simpa only [cell, ite_eq_left ha] using (show i x ∈ S from hy)
  · simpa only [cell, ite_eq_right ha] using mem_image_of_mem i hx

private theorem merge {R : (ℕ → Set (Set (WedgeAt X Y a b))) → Prop}
    (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y))
    (hp : CoverRefinable X P) (hq : CoverRefinable Y Q)
    (hmerge : ∀ V D W (S : ℕ → Set (WedgeAt X Y a b)), P V → Q D →
      (∀ n, ⋃₀ V n = univ) → (∀ n, ⋃₀ D n = univ) →
      (∀ n, Trace inl a (S n) (V n) (W n)) →
      (∀ n, Trace inr b (S n) (D n) (W n)) → R W) :
    CoverRefinable (WedgeAt X Y a b) R := by
  constructor
  intro U ho hc
  obtain ⟨w, hw, hg⟩ := member hc glue
  obtain ⟨V, hV, hv⟩ := refine_side hp WedgeAt.continuous_inl ho hc hw
    (show inl a ∈ w by rwa [inl_base]) (by rw [inl_base]; exact isClosed_singleton_glue ha hb)
  obtain ⟨D, hD, hd⟩ := refine_side hq WedgeAt.continuous_inr ho hc hw
    (show inr b ∈ w by rwa [inr_base]) (by rw [inr_base]; exact isClosed_singleton_glue ha hb)
  let S (n : ℕ) : Set (WedgeAt X Y a b) := inl '' hub a (V n) ∪ inr '' hub b (D n)
  let W n := (cell inl a (S n) '' V n) ∪ (cell inr b (S n) '' D n)
  have hl n : a ∈ hub a (V n) := by
    obtain ⟨v, hmem, hx⟩ := member (hv n).1.cover a
    exact mem_sUnion.mpr ⟨v, ⟨hmem, hx⟩, hx⟩
  have hr n : b ∈ hub b (D n) := by
    obtain ⟨v, hmem, hx⟩ := member (hd n).1.cover b
    exact mem_sUnion.mpr ⟨v, ⟨hmem, hx⟩, hx⟩
  have el n : inl ⁻¹' S n = hub a (V n) := by
    unfold S
    rw [preimage_union, inl_injective.preimage_image,
      inl_preimage_image_inr, ite_eq_left (hr n)]
    exact union_eq_left.mpr (singleton_subset_iff.mpr (hl n))
  have er n : inr ⁻¹' S n = hub b (D n) := by
    unfold S
    rw [preimage_union, inr_injective.preimage_image,
      inr_preimage_image_inl, ite_eq_left (hl n)]
    exact union_eq_right.mpr (singleton_subset_iff.mpr (hr n))
  refine ⟨W, fun n ↦ ?_, hmerge V D W S hV hD (fun n ↦ (hv n).1.cover)
    (fun n ↦ (hd n).1.cover) (fun n ↦ trace_of_cover inl_injective (el n) ?_)
    (fun n ↦ trace_of_cover inr_injective (er n) ?_)⟩
  · have hS : IsOpen (S n) := isOpen_union_image
      (isOpen_sUnion fun v h ↦ (hv n).1.isOpen v h.1)
      (isOpen_sUnion fun v h ↦ (hd n).1.isOpen v h.1) (hl n) (hr n)
    have hsub : ∃ u ∈ U, S n ⊆ u := ⟨w, hw,
      union_subset (image_subset_iff.mpr (hv n).2) (image_subset_iff.mpr (hd n).2)⟩
    have good : ∀ t ∈ W n, IsOpen t ∧ ∃ u ∈ U, t ⊆ u := by
      rintro t (h | h)
      · exact cell_valid (hv n).1 isOpen_image_inl_of_notMem hS hsub h
      · exact cell_valid (hd n).1 isOpen_image_inr_of_notMem hS hsub h
    refine ⟨fun t ht ↦ (good t ht).1, eq_univ_of_forall fun z ↦ ?_, fun t ht ↦ (good t ht).2⟩
    have hz : z ∈ range inl ∪ range inr := range_inl_union_range_inr.symm.subset (mem_univ z)
    rcases hz with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact sUnion_subset_sUnion subset_union_left (cell_cover (hv n).1.cover (el n) x)
    · exact sUnion_subset_sUnion subset_union_right (cell_cover (hd n).1.cover (er n) y)
  · rintro x t (h | ⟨v, _, rfl⟩) hx
    · exact Or.inr h
    by_cases h : b ∈ v
    · exact Or.inl (by simp [cell, h])
    simp only [cell, ite_eq_right h] at hx
    obtain ⟨y, hy, he⟩ := hx
    exact (h ((inl_eq_inr_iff.mp he.symm).2 ▸ hy)).elim
  · rintro y t (⟨v, _, rfl⟩ | h) hy
    · by_cases h : a ∈ v
      · exact Or.inl (by simp [cell, h])
      simp only [cell, ite_eq_right h] at hy
      obtain ⟨x, hx, he⟩ := hy
      exact (h ((inl_eq_inr_iff.mp he).1 ▸ hx)).elim
    exact Or.inr h


/-- At every stage the merged cover preserves order one at each point of either side. -/
theorem wedge_subpara_iff (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y)) :
    SubparacompactSpace (WedgeAt X Y a b) ↔ SubparacompactSpace X ∧ SubparacompactSpace Y := by
  constructor
  · exact fun h ↦ ⟨restrict_subpara WedgeAt.continuous_inl continuous_retractLeft
      retractLeft_inl h, restrict_subpara WedgeAt.continuous_inr continuous_retractRight
      retractRight_inr h⟩
  rintro ⟨hl, hr⟩
  refine merge ha hb hl hr fun V D W S hv hd _ _ h₁ h₂ z ↦ ?_
  have hz : z ∈ range inl ∪ range inr := range_inl_union_range_inr.symm.subset (mem_univ z)
  rcases hz with ⟨x, rfl⟩ | ⟨y, rfl⟩
  · obtain ⟨n, hn⟩ := hv x
    exact ⟨n, (h₁ n).unique hn⟩
  · obtain ⟨n, hn⟩ := hd y
    exact ⟨n, (h₂ n).unique hn⟩

/-- At the join, each new star is contained in the union of finitely many old stars. -/
theorem wedge_strong_iff (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y)) :
    StronglyParacompactSpace (WedgeAt X Y a b) ↔
      StronglyParacompactSpace X ∧ StronglyParacompactSpace Y := by
  constructor
  · exact fun h ↦ ⟨restrict_strong WedgeAt.continuous_inl continuous_retractLeft
      retractLeft_inl h, restrict_strong WedgeAt.continuous_inr continuous_retractRight
      retractRight_inr h⟩
  rintro ⟨hl, hr⟩
  refine merge ha hb hl hr fun V D W S hv hd hc hc' h₁ h₂ t ht ↦ ?_
  have hL := (h₁ 0).finite inl_injective (hc 0) hv t ht
  have hR := (h₂ 0).finite inr_injective (hc' 0) hd t ht
  refine (hL.union hR).subset ?_
  rintro u ⟨hu, z, hz⟩
  have hm : z ∈ range inl ∪ range inr := range_inl_union_range_inr.symm.subset (mem_univ z)
  rcases hm with ⟨x, rfl⟩ | ⟨y, rfl⟩
  · exact Or.inl ⟨hu, x, hz⟩
  · exact Or.inr ⟨hu, y, hz⟩

/-- A finite closed shrinking gives subparacompactness of the interval. -/
theorem interval_subpara : SubparacompactSpace I := by
  constructor
  intro U ho hc
  choose w hw hmem using member hc
  choose v hv hsub hcl using fun x : I ↦ normal_exists_closure_subset isClosed_singleton
    (ho _ (hw x)) (singleton_subset_iff.mpr (hmem x))
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover v hv
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hsub x (mem_singleton x)⟩)
  have hn : (s : Set I).Nonempty := by
    obtain ⟨x, hx, _⟩ := mem_iUnion₂.mp (hs (mem_univ 0))
    exact ⟨x, hx⟩
  obtain ⟨f, hf⟩ := s.finite_toSet.countable.exists_eq_range hn
  refine ⟨fun n ↦ adjust U (closure (v (f n))) (w (f n)), fun n ↦
    adjust_refines ho hc isClosed_closure (hw _) (hcl _), fun y ↦ ?_⟩
  obtain ⟨x, hx, hy⟩ := mem_iUnion₂.mp (hs (mem_univ y))
  obtain ⟨n, rfl⟩ := hf.subset hx
  refine ⟨n, (subsingleton_singleton (a := w (f n))).anti ?_⟩
  rintro _ ⟨(rfl | ⟨u, _, rfl⟩), h⟩
  · exact rfl
  · exact (h.2 (subset_closure hy)).elim

/-- Subparacompactness of the bridge is equivalent to that of both factors. -/
theorem subpara_iff (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y)) :
    SubparacompactSpace (Space a b) ↔ SubparacompactSpace X ∧ SubparacompactSpace Y :=
  distribute interval_subpara (wedge_subpara_iff ha isClosed_singleton)
    (wedge_subpara_iff hb isClosed_singleton) (wedge_subpara_iff (closed_tip ha) (closed_tip hb))

/-- Strong paracompactness of the bridge is equivalent to that of both factors. -/
theorem strong_iff (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y)) :
    StronglyParacompactSpace (Space a b) ↔ StronglyParacompactSpace X ∧
      StronglyParacompactSpace Y :=
  distribute (strong_of_paracompact (X := I)) (wedge_strong_iff ha isClosed_singleton)
    (wedge_strong_iff hb isClosed_singleton) (wedge_strong_iff (closed_tip ha) (closed_tip hb))

end TopologyByExample.PilotBridge
