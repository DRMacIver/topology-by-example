/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import TopologyByExample.OpenProblems.Resolved.QagtPartQ2
import TopologyByExample.Theorems.Consolidated.DoubleMidset
import all TopologyByExample.Theorems.PolishProductDimension

/-!
# Avoiding zero-dimensional sets in symmetric products

In a product of two nondegenerate continua every point outside a closed totally
disconnected set has a compact connected neighbourhood missing it. A clopen
separation of two nearby vertical sections would allow a circle-valued map
with different lifting behaviour on them. The neighbourhood property descends
along the finite-to-one map from a power to the corresponding symmetric product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Function Real
open TopologyByExample.PolishSpaces

namespace TopologyByExample.OpenProblems.Resolved.Aposyndesis

variable {Z : Type} [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]

/-- Separate two closed sets, making the circle map constant near the obstacle. -/
private theorem argument {A L R : Set Z} (hA : IsClosed A) (ht : IsTotallyDisconnected A)
    (hl : IsClosed L) (hr : IsClosed R) (hd : Disjoint L R) :
    ∃ (g : Z → ℝ) (K : Set Z), Continuous g ∧ EqOn g (fun _ => 0) L ∧
      EqOn g (fun _ => 2 * π) R ∧ IsClosed K ∧ Disjoint K A ∧
      ∀ z ∉ K, Circle.exp (g z) = 1 := by
  have : CompactSpace A := isCompact_iff_compactSpace.mp hA.isCompact
  have : TotallyDisconnectedSpace A := totallyDisconnectedSpace_subtype_iff.mpr ht
  let i : A → Z := Subtype.val
  obtain ⟨B, hb, hbl, hbr⟩ := exists_clopen_of_closed_subset_open
    (hl.preimage (show Continuous i from continuous_subtypeVal))
    (hr.isOpen_compl.preimage (show Continuous i from continuous_subtypeVal))
    (preimage_mono (disjoint_left.mp hd : L ⊆ Rᶜ))
  have hl' : IsClosed (L ∪ i '' B) :=
    hl.union (hA.isClosedEmbedding_subtypeVal.isClosedMap _ hb.isClosed)
  have hr' : IsClosed (R ∪ i '' Bᶜ) :=
    hr.union (hA.isClosedEmbedding_subtypeVal.isClosedMap _ hb.compl.isClosed)
  have hd' : L ∪ i '' B ⊆ (R ∪ i '' Bᶜ)ᶜ := by
    rintro z (hz | ⟨a, ha, rfl⟩) (hw | ⟨b, hb', he⟩)
    · exact disjoint_left.mp hd hz hw
    · exact hb' (hbl (show i b ∈ L from he ▸ hz))
    · exact hbr ha hw
    · exact hb' ((show b = a from Subtype.ext he).symm ▸ ha)
  obtain ⟨U, hu, hUl, hUr⟩ := normal_exists_closure_subset hl' hr'.isOpen_compl hd'
  obtain ⟨V, hv, hVr, hVu⟩ := normal_exists_closure_subset hr' isClosed_closure.isOpen_compl
    (show R ∪ i '' Bᶜ ⊆ (closure U)ᶜ from fun _ h h' => hUr h' h)
  obtain ⟨f, hf, hf', _⟩ := exists_continuous_zero_one_of_isClosed isClosed_closure
    isClosed_closure (show Disjoint (closure U) (closure V) from
      disjoint_left.mpr fun _ h h' => hVu h' h)
  refine ⟨fun z => 2 * π * f z, (U ∪ V)ᶜ, continuous_const.mul f.continuous,
    fun z hz => ?_, fun z hz => ?_, (hu.union hv).isClosed_compl,
    disjoint_left.mpr fun z hz ha => ?_, fun z hz => ?_⟩
  · simp only [show f z = 0 from hf (subset_closure (hUl (.inl hz))), mul_zero]
  · simp only [show f z = 1 from hf' (subset_closure (hVr (.inl hz))), mul_one]
  · by_cases h : (⟨z, ha⟩ : A) ∈ B
    · exact hz (.inl (hUl (.inr ⟨_, h, rfl⟩)))
    · exact hz (.inr (hVr (.inr ⟨⟨z, ha⟩, h, rfl⟩)))
  · rcases not_not.mp hz with h | h
    · simp only [show f z = 0 from hf (subset_closure h), mul_zero, Circle.exp_zero]
    · simp only [show f z = 1 from hf' (subset_closure h), mul_one, Circle.exp_two_pi]

omit [CompactSpace Z] [T2Space Z] in
/-- Retain a circle map on a relatively clopen subset of a closed support. -/
private theorem restrict_map {K : Set Z} (hk : IsClosed K) {B : Set K} (hb : IsClopen B)
    {f : Z → Circle} (hf : Continuous f) (h : ∀ z ∉ K, f z = 1) :
    ∃ F : C(Z, Circle), (∀ z : K, z ∈ B → F z = f z) ∧
      (∀ z : K, z ∉ B → F z = 1) ∧ ∀ z, f z = 1 → F z = 1 := by
  classical
  let E := (Subtype.val : K → Z) '' B
  let H := (Subtype.val : K → Z) '' Bᶜ ∪ {z | f z = 1}
  have he : IsClosed E := hk.isClosedEmbedding_subtypeVal.isClosedMap _ hb.isClosed
  have hh : IsClosed H := (hk.isClosedEmbedding_subtypeVal.isClosedMap _ hb.compl.isClosed).union
    (isClosed_eq hf continuous_const)
  have hc : E ∪ H = univ := by
    refine eq_univ_of_forall fun z => ?_
    by_cases hz : z ∈ K
    · by_cases hb : (⟨z, hz⟩ : K) ∈ B
      · exact .inl ⟨_, hb, rfl⟩
      · exact .inr (.inl ⟨⟨z, hz⟩, hb, rfl⟩)
    · exact .inr (.inr (h z hz))
  let F (z : Z) := if z ∈ E then f z else 1
  have h1 (z : Z) (hz : f z = 1) : F z = 1 := by simp [F, hz]
  have h2 (z : K) (hz : z ∉ B) : F z = 1 := by
    apply ite_eq_right
    rintro ⟨w, hw, hwz⟩
    exact hz ((show w = z from Subtype.ext hwz) ▸ hw)
  refine ⟨⟨F, continuousOn_univ.mp ?_⟩, fun z hz => ite_eq_left ⟨z, hz, rfl⟩, h2, h1⟩
  rw [← hc]
  refine (continuousOn_union_iff_of_isClosed he hh).mpr ⟨hf.continuousOn.congr
    (fun _ hz => ite_eq_left hz), (continuousOn_const (c := (1 : Circle))).congr ?_⟩
  rintro z (⟨w, hw, rfl⟩ | hz)
  · exact h2 w hw
  · exact h1 z hz

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- If the argument makes a full turn along every vertical section, two whole
sections cannot be separated in any compact set carrying its support. -/
private theorem join_sections [ConnectedSpace X] [CompactSpace Y] [ConnectedSpace Y]
    (K : Set Z) (hk : IsClosed K) (g : Z → ℝ) (hg : Continuous g)
    (hs : ∀ z ∉ K, Circle.exp (g z) = 1) (e : X × Y → Z) (he : Continuous e)
    (a b : Y) (ha : ∀ x, g (e (x, a)) = 0) (hb : ∀ x, g (e (x, b)) = 2 * π)
    (p q : X) (hp : ∀ y, e (p, y) ∈ K) (hq : ∀ y, e (q, y) ∈ K) :
    e (q, a) ∈ connectedComponentIn K (e (p, a)) := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk.isCompact
  rw [connectedComponentIn_eq_image (hp a), connectedComponent_eq_iInter_isClopen]
  refine ⟨⟨_, hq a⟩, mem_iInter.mpr ?_, rfl⟩
  rintro ⟨B, hB, hpB⟩
  by_contra hqB
  obtain ⟨F, hf, hf', h1⟩ := restrict_map hk hB (Circle.exp.continuous.comp hg) hs
  let G : C(X × Y, Circle) := ⟨F ∘ e, F.continuous.comp he⟩
  have hc := clopen_based_lifts a b G
    (fun x => h1 _ (by simp only [comp_apply, ha, Circle.exp_zero]))
    (fun x => h1 _ (by simp only [comp_apply, hb, Circle.exp_two_pi]))
  have hv (x : X) (hx : ∀ y, e (x, y) ∈ K) :
      Continuous (fun y => (⟨e (x, y), hx y⟩ : K)) :=
    (he.comp (continuous_const.prodMk continuous_id)).subtype_mk _
  have hq' : HasBasedLift a b (fun y => G (q, y)) := by
    have hfull := (hB.compl.preimage (hv q hq)).eq_univ ⟨a, hqB⟩
    exact ⟨fun _ => 0, continuous_const, rfl, rfl, fun y =>
      Circle.exp_zero.trans (hf' ⟨_, hq y⟩ (hfull.symm.subset (mem_univ y))).symm⟩
  have hp' : HasBasedLift a b (fun y => G (p, y)) :=
    (hc.eq_univ ⟨q, hq'⟩).symm.subset (mem_univ p)
  have hfull := (hB.preimage (hv p hp)).eq_univ ⟨a, hpB⟩
  have hpp : (fun y => G (p, y)) = (fun y => Circle.exp (g (e (p, y)))) :=
    funext fun y => hf ⟨_, hp y⟩ (hfull.symm.subset (mem_univ y))
  exact no_based_lift (fun y => g (e (p, y)))
    (hg.comp (he.comp (continuous_const.prodMk continuous_id))) (ha p) (hb p) (hpp ▸ hp')

section Product

variable [CompactSpace X] [T2Space X] [ConnectedSpace X]
  [CompactSpace Y] [T2Space Y] [ConnectedSpace Y] [Nontrivial Y]

omit [CompactSpace X] [T2Space X] in
/-- Horizontal pairs in a whole rectangle can be joined by continua in a fixed
closed set avoiding the obstacle. -/
private theorem horizontal (e : X × Y ≃ₜ Z) {p : X} {q : Y} {A : Set Z}
    (ha : IsClosed A) (ht : IsTotallyDisconnected A) (hp : e (p, q) ∉ A) :
    ∃ K : Set Z, IsClosed K ∧ Disjoint K A ∧ ∃ U ∈ 𝓝 p, ∃ W ∈ 𝓝 q,
      ∀ x ∈ U, ∀ y ∈ W, e (x, y) ∈ connectedComponentIn K (e (p, y)) := by
  obtain ⟨r, hr⟩ := exists_ne q
  obtain ⟨D, hd, hdc, hda⟩ :=
    exists_mem_nhds_isClosed_subset (ha.isOpen_compl.mem_nhds hp)
  obtain ⟨U, V, hu, hpu, hv, hqv, hdv⟩ := mem_nhds_prod_iff'.mp
    (Filter.inter_mem (e.continuous.continuousAt hd)
      ((isClosed_singleton (x := r)).isOpen_compl.preimage continuous_snd |>.mem_nhds
        (show (p, q) ∈ Prod.snd ⁻¹' ({r}ᶜ : Set Y) from hr.symm)))
  have hv' : V ≠ univ := by
    intro he
    exact (hdv (show (p, r) ∈ U ×ˢ V from ⟨hpu, he.symm.subset (mem_univ _)⟩)).2 rfl
  have hd' : closure U ×ˢ closure V ⊆ e ⁻¹' D := by
    rw [← closure_prod_eq]
    exact closure_minimal (fun z hz => (hdv hz).1) (hdc.preimage e.continuous)
  obtain ⟨W, hw, hwc, hwv⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds hqv)
  let t (z : Z) := (e.symm z).2
  have hc : Continuous t := continuous_snd.comp e.symm.continuous
  obtain ⟨g, M, hg, hg0, hg1, hm, hma, hgc⟩ := argument ha ht (hwc.preimage hc)
    (hv.isClosed_compl.preimage hc) (disjoint_left.mpr fun _ h h' => h' (hwv h))
  refine ⟨M ∪ D, hm.union hdc, disjoint_union_left.mpr ⟨hma, disjoint_left.mpr hda⟩,
    U, hu.mem_nhds hpu, W, hw, fun x hx y hy => ?_⟩
  let C := connectedComponentIn (closure V) y
  have hcy : y ∈ closure V := subset_closure (hwv hy)
  have hcc : IsConnected C := isConnected_connectedComponentIn_iff.mpr hcy
  have : ConnectedSpace C := isConnected_iff_connectedSpace.mp hcc
  have : CompactSpace C := by
    have : CompactSpace (closure V) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
    apply isCompact_iff_compactSpace.mp
    dsimp only [C]
    rw [connectedComponentIn_eq_image hcy]
    exact isClosed_connectedComponent.isCompact.image continuous_subtypeVal
  obtain ⟨b, hb, _, hb'⟩ := DoubleMidset.boundary_bumping hv hv' hcy
  let f (z : X × C) := e (z.1, z.2.val)
  have hf : Continuous f :=
    e.continuous.comp (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))
  have hfull (u : X) (hu' : u ∈ U) (v : C) : f (u, v) ∈ M ∪ D :=
    .inr (hd' ⟨subset_closure hu', connectedComponentIn_subset _ _ v.property⟩)
  refine join_sections _ (hm.union hdc) g hg (fun z hz => hgc z (fun h => hz (.inl h)))
    f hf ⟨y, mem_connectedComponentIn hcy⟩ ⟨b, hb⟩ (fun z => hg0 ?_) (fun z => hg1 ?_)
    p x (hfull p hpu) (hfull x hx)
  · simpa only [mem_preimage, t, f, Homeomorph.symm_apply_apply] using hy
  · simpa only [mem_preimage, mem_compl_iff, t, f, Homeomorph.symm_apply_apply] using hb'

variable [Nontrivial X]

/-- Closed totally disconnected sets can be avoided by connected compact neighbourhoods
at every other point in a product of two nondegenerate continua. -/
public theorem rectangle {A : Set (X × Y)} (ha : IsClosed A) (ht : IsTotallyDisconnected A)
    (z : X × Y) (hz : z ∉ A) :
    ∃ M : Set (X × Y), IsCompact M ∧ IsConnected M ∧ z ∈ interior M ∧ Disjoint M A := by
  rcases z with ⟨p, q⟩
  obtain ⟨K, hk, hka, U, hu, W, hw, hh⟩ :=
    horizontal (Homeomorph.refl _) (p := p) (q := q) ha ht hz
  obtain ⟨L, hl, hla, V, hv, T, ht, hv'⟩ :=
    horizontal (Homeomorph.prodComm Y X) (p := q) (q := p) ha ht hz
  let S := K ∪ L
  have hs : IsClosed S := hk.union hl
  have hmem : (p, q) ∈ S := .inl
    (connectedComponentIn_subset _ _ (hh p (mem_of_mem_nhds hu) q (mem_of_mem_nhds hw)))
  refine ⟨connectedComponentIn S (p, q), ?_, isConnected_connectedComponentIn_iff.mpr hmem,
    mem_interior_iff_mem_nhds.mpr ?_, Disjoint.mono_left (connectedComponentIn_subset _ _)
      (disjoint_union_left.mpr ⟨hka, hla⟩)⟩
  · have : CompactSpace S := isCompact_iff_compactSpace.mp hs.isCompact
    rw [connectedComponentIn_eq_image hmem]
    exact isClosed_connectedComponent.isCompact.image continuous_subtypeVal
  · refine mem_nhds_prod_iff.mpr ⟨U, hu, W ∩ V, Filter.inter_mem hw hv, ?_⟩
    rintro ⟨x, y⟩ ⟨hx, hy, hy'⟩
    have hy'' : (p, y) ∈ connectedComponentIn S (p, q) :=
      connectedComponentIn_mono _ subset_union_right (hv' y hy' p (mem_of_mem_nhds ht))
    rw [connectedComponentIn_eq hy'']
    exact connectedComponentIn_mono _ subset_union_left (hh x hx y hy)

omit [CompactSpace Z] in
private theorem quotient (f : X × Y → Z) (hf : Continuous f) (hs : Surjective f)
    (hfin : ∀ z, (f ⁻¹' {z}).Finite) {A : Set Z} (ha : IsClosed A) (hd : CoveringDimLe 0 A)
    (p : Z) (hp : p ∉ A) :
    ∃ M : Set Z, IsCompact M ∧ IsConnected M ∧ p ∈ interior M ∧ Disjoint M A := by
  have : TotallySeparatedSpace A := by
    refine totallySeparatedSpace_iff_exists_isClopen.mpr fun a b hab => ?_
    obtain ⟨U, hu, hua, hub⟩ :=
      Solutions.TbeOp2421.exists_isClopen_of_coveringDimLe_zero hd isClosed_singleton
        isClosed_singleton (disjoint_singleton.mpr hab)
    exact ⟨U, hu, hua rfl, fun h => disjoint_left.mp hub h rfl⟩
  have ht : IsTotallyDisconnected A := totallyDisconnectedSpace_subtype_iff.mp inferInstance
  have ht' : IsTotallyDisconnected (f ⁻¹' A) := by
    intro B hb hc
    have hbs := ht (f '' B) (image_subset_iff.mpr hb) (hc.image f hf.continuousOn)
    rcases B.eq_empty_or_nonempty with rfl | ⟨b, hb'⟩
    · exact subsingleton_empty
    exact hc.isDiscrete_iff_subsingleton.mp ((hfin (f b)).subset
      fun z hz => hbs (mem_image_of_mem f hz) (mem_image_of_mem f hb')).isDiscrete
  let P := f ⁻¹' {p}
  have : Finite P := (hfin p).to_subtype
  have hrect (x : P) := rectangle (ha.preimage hf) ht' x.val
    (fun h => hp ((show f x.val = p from x.property) ▸ (show f x.val ∈ A from h)))
  choose M hm hc hmem hma using hrect
  let N := ⋃ x : P, f '' M x
  have hN : p ∈ interior N := by
    let U := ⋃ x : P, interior (M x)
    have hu : IsOpen U := isOpen_iUnion fun _ => isOpen_interior
    have hp' : p ∉ f '' Uᶜ := by
      rintro ⟨x, hx, he⟩
      exact hx (mem_iUnion.mpr ⟨⟨x, he⟩, hmem ⟨x, he⟩⟩)
    refine mem_interior_iff_mem_nhds.mpr (Filter.mem_of_superset
      ((hu.isClosed_compl.isCompact.image hf).isClosed.isOpen_compl.mem_nhds hp') ?_)
    intro z hz
    obtain ⟨x, rfl⟩ := hs z
    have hx : x ∈ U := not_not.mp fun h => hz ⟨x, h, rfl⟩
    obtain ⟨a, ha⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨a, mem_image_of_mem f (interior_subset ha)⟩
  refine ⟨N, isCompact_iUnion fun x => (hm x).image hf, ⟨⟨p, interior_subset hN⟩,
    isPreconnected_iUnion ⟨p, mem_iInter.mpr fun x => ⟨x.val, interior_subset (hmem x),
      x.property⟩⟩ (fun x => ((hc x).image f hf.continuousOn).isPreconnected)⟩, hN, ?_⟩
  refine disjoint_left.mpr fun z hz hza => ?_
  obtain ⟨x, y, hy, rfl⟩ := mem_iUnion.mp hz
  exact disjoint_left.mp (hma x) hy hza

end Product

open SymmetricProducts

/-- TBE-OP-4215. Higher symmetric products are aposyndetic with respect to every
closed zero-dimensional set. -/
public theorem op4215 :
    Opit2Ch18To37.MartinezMontejanoHigherSymmetricProductZeroDimAposyndetic := by
  intro T _ n hn h A p ha hd hp
  obtain ⟨ht, hc, hcon, hsep⟩ := h.1
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 2 := ⟨n - 2, by omega⟩
  let Y := Fin (m + 1) → T
  let g (z : T × Y) : Fin (m + 2) → T := Fin.cons z.1 z.2
  have hg : Continuous g := by
    refine continuous_pi fun i => ?_
    cases i using Fin.cases with
    | zero => simpa only [g, Fin.cons_zero] using (continuous_fst : Continuous (@Prod.fst T Y))
    | succ j =>
      simp only [g, Fin.cons_succ]
      exact (continuous_apply j).comp continuous_snd
  have hs : Surjective g := by
    intro u
    exact ⟨(u 0, Fin.tail u), Fin.cons_self_tail u⟩
  refine quotient (tuple ∘ g) (continuous_tuple.comp hg) (surjective_tuple.comp hs) ?_ ha hd p hp
  intro B
  refine ((pts_finite B).prod (Set.Finite.pi' fun _ : Fin (m + 1) => pts_finite B)).subset ?_
  intro z hz
  have hsub : range (g z) ⊆ pts B :=
    (pts_tuple (g z)).symm.subset.trans (congrArg pts (show tuple (g z) = B from hz)).subset
  exact ⟨hsub ⟨0, Fin.cons_zero _ _⟩, fun i => hsub ⟨i.succ, Fin.cons_succ _ _ _⟩⟩

end TopologyByExample.OpenProblems.Resolved.Aposyndesis
