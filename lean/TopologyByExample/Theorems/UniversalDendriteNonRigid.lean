/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniversalDendrite
import Mathlib.Tactic.TypeStar

/-!
# Non-rigidity of Ważewski's universal dendrite

We prove that Ważewski's universal dendrite (`UniversalDendriteConstruction.Space`) is not rigid
(`UniversalDendriteConstruction.not_rigidSpace`): in fact, for any two distinct branch points
`a, b ∈ retainedPorts`, a back-and-forth construction on rooted finite arc hulls yields a
homeomorphism `h : Space ≃ₜ Space` with `h a = b`.

## Method

A `BFStage a b` consists of two finite subsets `V₁, V₂ ⊆ retainedPorts` together with a
homeomorphism `e : finiteArcHull a V₁ ≃ₜ finiteArcHull b V₂` sending `a ↦ b` and preserving
membership in `retainedPorts` in both directions.
1. For any new point `q ∈ retainedPorts \ finiteArcHull a V₁`, its first-point gate `p` on
   `finiteArcHull a V₁` is either one of `insert a V₁` or an interior point of some arc
   `arcHull a v` (which then has at least three puncture components: those of `a`, `v`, and `q`),
   so in either case `p ∈ retainedPorts` by `branch_iff_retainedPort`.
2. Since `e p ∈ retainedPorts` has infinitely many puncture components, `exists_short_arc_avoiding`
   supplies an arbitrarily short arc `g'` from `e p` to a new port `q' ∈ retainedPorts` avoiding
   `finiteArcHull b V₂` except at `e p`.
3. `exists_interval_homeomorph_countable_dense` matches the countable dense sets of interior ports
   along the gate arc and `g'`, extending `e` to a homeomorphism of `finiteArcHull a (insert q V₁)`
   onto `finiteArcHull b (insert q' V₂)` that moves the forward retraction by less than `ε`.
4. Alternating finite forward and backward sweeps over `δ`-dense finite subsets of `retainedPorts`
   produces two uniformly Cauchy sequences `fₙ, gₙ : C(Space, Space)` whose uniform limits `f, g`
   are mutual inverses with `f a = b ≠ a`.

## References

* T. Ważewski, *Sur les courbes de Jordan ne renfermant aucune courbe simple fermée de Jordan*,
  Ann. Soc. Polon. Math. 2 (1923), 49–170.
* J. J. Charatonik, *Monotone mappings of universal dendrites*, Topology Appl. 38 (1991),
  163–187.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Filter Topology TopologicalSpace unitInterval Metric
open TopologyByExample.DendriteTheory

namespace TopologyByExample.UniversalDendriteConstruction

theorem noCircle : NoSimpleClosedCurve Space := dendriteSpace.2.2.2.2

private theorem retainedPorts_meets : MeetsSubcontinua retainedPorts := fun _ hCc hC hCn =>
  retainedPorts_meets_subcontinuum hCc hC hCn

section BackAndForth

private local instance instMetricSpaceSpace : MetricSpace Space := metrizableSpaceMetric Space

private local instance instLocallyPathConnectedSpaceSpace : LocallyPathConnectedSpace Space :=
  LocallyConnectedPaths.locallyPathConnectedSpace

private local instance instInjectivelyPathConnectedSpaceSpace : InjectivelyPathConnectedSpace Space
    :=
  Peano.injectivelyPathConnectedSpace

private theorem retainedPorts_dense : Dense retainedPorts := by
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨x, hxU⟩ := hUne
  obtain ⟨y, hyx⟩ := exists_ne x
  obtain ⟨V, ⟨hVo, hxV, hVc⟩, hVU⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (hUo.mem_nhds hxU)
  have hVex : ∃ z ∈ V, z ≠ x := by
    by_contra h
    push Not at h
    have hVeq : V = {x} := Subset.antisymm h (singleton_subset_iff.2 hxV)
    have hclopen : IsClopen ({x} : Set Space) := ⟨isClosed_singleton, hVeq ▸ hVo⟩
    have huniv := hclopen.eq_univ ⟨x, rfl⟩
    have hy : y ∈ ({x} : Set Space) := huniv ▸ mem_univ y
    exact hyx hy
  obtain ⟨z, hzV, hzx⟩ := hVex
  obtain ⟨f, hf⟩ := InjectivelyPathConnectedSpace.exists_injective_path x z hzx.symm
  have hfr : range f ⊆ V := by
    rw [range_eq_arcHull noCircle f hf]
    exact arcHull_subset hVc.isPreconnected hxV hzV
  have hnon : ¬ (range f).Subsingleton := by
    intro hs
    exact hzx (hs ⟨1, f.target⟩ ⟨0, f.source⟩)
  obtain ⟨p, hp, hpP⟩ := retainedPorts_meets (range f) (isCompact_range f.continuous)
    (isPreconnected_range f.continuous) hnon
  exact ⟨p, hVU (hfr hp), hpP⟩

private theorem finiteArcHull_subset_iUnion (a : Space) (V : Finset Space) :
    finiteArcHull a V ⊆ {a} ∪ ⋃ v ∈ V, arcHull a v := by
  classical
  induction V using Finset.induction with
  | empty =>
    rw [finiteArcHull_empty]
    exact subset_union_left
  | @insert w s _ ih =>
    intro x hx
    rw [finiteArcHull_insert] at hx
    rcases hx with hx | hx
    · exact Or.inr (mem_iUnion₂.2 ⟨w, Finset.mem_insert_self w s, hx⟩)
    · rcases ih hx with h1 | h2
      · exact Or.inl h1
      · obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.1 h2
        exact Or.inr (mem_iUnion₂.2 ⟨u, Finset.mem_insert_of_mem hu, hxu⟩)

/-- If `a ∈ retainedPorts` and `V ⊆ retainedPorts` is finite, then the first-point gate of any
point `q ∉ finiteArcHull a V` onto `finiteArcHull a V` lies in `retainedPorts`. -/
private theorem gatePoint_mem_retainedPorts {a : Space} (ha : a ∈ retainedPorts)
    {V : Finset Space} (hV : ∀ v ∈ V, v ∈ retainedPorts) {q : Space}
    (hq : q ∉ finiteArcHull a V) :
    (gatePoint (finiteArcHull a V) (isCompact_finiteArcHull noCircle a V).isClosed
      ⟨a, root_mem_finiteArcHull a V⟩ q).val ∈ retainedPorts := by
  set T := finiteArcHull a V
  have hTcl : IsClosed T := (isCompact_finiteArcHull noCircle a V).isClosed
  have hTne : T.Nonempty := ⟨a, root_mem_finiteArcHull a V⟩
  have hTconn : IsPreconnected T := isPreconnected_finiteArcHull noCircle a V
  set p := gateMap T hTcl hTne q
  change p ∈ retainedPorts
  have hpT : p ∈ T := (gateMap_isGate hTcl hTne q).1
  by_cases hpa : p = a
  · exact hpa ▸ ha
  by_cases hpV : p ∈ V
  · exact hV p hpV
  have hex : ∃ v ∈ V, p ∈ arcHull a v := by
    rcases finiteArcHull_subset_iUnion a V hpT with h1 | h2
    · exact absurd h1 hpa
    · obtain ⟨v, hv, hpv⟩ := mem_iUnion₂.1 h2
      exact ⟨v, hv, hpv⟩
  obtain ⟨v, hvV, hpv⟩ := hex
  have hpne_v : p ≠ v := fun h => hpV (h ▸ hvV)
  have hpne_q : p ≠ q := fun h => hq (h ▸ hpT)
  let ca : ConnectedComponents ({p}ᶜ : Set Space) :=
    ConnectedComponents.mk ⟨a, Ne.symm hpa⟩
  let cv : ConnectedComponents ({p}ᶜ : Set Space) :=
    ConnectedComponents.mk ⟨v, Ne.symm hpne_v⟩
  let cq : ConnectedComponents ({p}ᶜ : Set Space) :=
    ConnectedComponents.mk ⟨q, Ne.symm hpne_q⟩
  have hsep : ∀ {x y : Space} (hx : x ≠ p) (hy : y ≠ p), p ∈ arcHull x y →
      ConnectedComponents.mk (⟨x, hx⟩ : ({p}ᶜ : Set Space)) ≠
        ConnectedComponents.mk (⟨y, hy⟩ : ({p}ᶜ : Set Space)) := by
    intro x y hx hy hpxy heq
    have hsub_conn : IsPreconnected (connectedComponent (⟨x, hx⟩ : ({p}ᶜ : Set Space))) :=
      isPreconnected_connectedComponent
    have himg_conn : IsPreconnected
        (Subtype.val '' connectedComponent (⟨x, hx⟩ : ({p}ᶜ : Set Space))) :=
      hsub_conn.image Subtype.val continuous_subtypeVal.continuousOn
    have hx_mem : x ∈ Subtype.val '' connectedComponent (⟨x, hx⟩ : ({p}ᶜ : Set Space)) :=
      ⟨⟨x, hx⟩, mem_connectedComponent, rfl⟩
    have hy_mem : y ∈ Subtype.val '' connectedComponent (⟨x, hx⟩ : ({p}ᶜ : Set Space)) := by
      have h1 : (⟨x, hx⟩ : ({p}ᶜ : Set Space)) ∈
          connectedComponent (⟨y, hy⟩ : ({p}ᶜ : Set Space)) :=
        ConnectedComponents.coe_eq_coe'.1 heq
      have h2 : connectedComponent (⟨x, hx⟩ : ({p}ᶜ : Set Space)) =
          connectedComponent (⟨y, hy⟩ : ({p}ᶜ : Set Space)) :=
        (connectedComponent_eq h1).symm
      exact ⟨⟨y, hy⟩, h2 ▸ mem_connectedComponent, rfl⟩
    have hp_mem : p ∈ Subtype.val '' connectedComponent (⟨x, hx⟩ : ({p}ᶜ : Set Space)) :=
      arcHull_subset himg_conn hx_mem hy_mem hpxy
    obtain ⟨w, -, hwp⟩ := hp_mem
    exact w.property hwp
  have hca_cv : ca ≠ cv := hsep (Ne.symm hpa) (Ne.symm hpne_v) hpv
  have hca_cq : ca ≠ cq := by
    have hpmem : p ∈ arcHull a q := by
      rw [arcHull_comm]
      exact gateMap_mem_arcHull noCircle hTcl hTne hTconn q (root_mem_finiteArcHull a V)
    exact hsep (Ne.symm hpa) (Ne.symm hpne_q) hpmem
  have hcv_cq : cv ≠ cq := by
    have hpmem : p ∈ arcHull v q := by
      rw [arcHull_comm]
      exact gateMap_mem_arcHull noCircle hTcl hTne hTconn q (mem_finiteArcHull hvV)
    exact hsep (Ne.symm hpne_v) (Ne.symm hpne_q) hpmem
  rw [← branch_iff_retainedPort]
  intro htwo
  rcases htwo ca cv cq with h | h | h
  · exact hca_cv h
  · exact hca_cq h
  · exact hcv_cq h

/-- A finite-tree back-and-forth stage between two rooted finite arc hulls with vertices in
`retainedPorts`. -/
private structure BFStage (a b : Space) where
  /-- Finite set of domain vertices in `retainedPorts`. -/
  V₁ : Finset Space
  /-- Finite set of codomain vertices in `retainedPorts`. -/
  V₂ : Finset Space
  /-- All domain vertices are retained ports. -/
  hV₁ : ∀ v ∈ V₁, v ∈ retainedPorts
  /-- All codomain vertices are retained ports. -/
  hV₂ : ∀ v ∈ V₂, v ∈ retainedPorts
  /-- Homeomorphism between the two finite arc hulls. -/
  e : finiteArcHull a V₁ ≃ₜ finiteArcHull b V₂
  /-- The root `a` maps to `b`. -/
  e_root : (e ⟨a, root_mem_finiteArcHull a V₁⟩).val = b
  /-- The homeomorphism preserves `retainedPorts` in both directions. -/
  e_marks : ∀ x : finiteArcHull a V₁, x.val ∈ retainedPorts ↔ (e x).val ∈ retainedPorts

/-- The forward continuous retraction-composition `Space → Space` of a stage. -/
private def BFStage.fwd {a b : Space} (S : BFStage a b) : C(Space, Space) :=
  (⟨Subtype.val, continuous_subtypeVal⟩ : C(finiteArcHull b S.V₂, Space)).comp
    (S.e.toContinuousMap.comp (finiteTreeRetraction noCircle a S.V₁))

/-- Reverse a back-and-forth stage. -/
private def BFStage.symm {a b : Space} (S : BFStage a b) : BFStage b a where
  V₁ := S.V₂
  V₂ := S.V₁
  hV₁ := S.hV₂
  hV₂ := S.hV₁
  e := S.e.symm
  e_root := by
    have h : S.e ⟨a, root_mem_finiteArcHull a S.V₁⟩ = ⟨b, root_mem_finiteArcHull b S.V₂⟩ :=
      Subtype.ext S.e_root
    have := congrArg (fun z => (S.e.symm z).val) h
    simpa only [Homeomorph.symm_apply_apply] using this.symm
  e_marks y := by
    have h := S.e_marks (S.e.symm y)
    simpa only [Homeomorph.apply_symm_apply] using h.symm

/-- The backward continuous retraction-composition `Space → Space` of a stage. -/
private def BFStage.bwd {a b : Space} (S : BFStage a b) : C(Space, Space) := S.symm.fwd

/-- A homeomorphism between larger hulls extending one between smaller hulls intertwines the
first-point retractions onto the smaller hulls. -/
private theorem gateMap_equiv_comm {a b : Space} (S S' : BFStage a b)
    (h1 : S.V₁ ⊆ S'.V₁) (_h2 : S.V₂ ⊆ S'.V₂)
    (hext : ∀ z : finiteArcHull a S.V₁, ∀ hz : z.val ∈ finiteArcHull a S'.V₁,
      (S'.e ⟨z.val, hz⟩).val = (S.e z).val)
    (x : finiteArcHull a S'.V₁) :
    (S.e (finiteTreeRetraction noCircle a S.V₁ x.val)).val =
      (finiteTreeRetraction noCircle b S.V₂ (S'.e x).val).val := by
  let T₁ := finiteArcHull a S.V₁
  let T₂ := finiteArcHull b S.V₂
  let T₁' := finiteArcHull a S'.V₁
  have hT₁cl : IsClosed T₁ := (isCompact_finiteArcHull noCircle a S.V₁).isClosed
  have hT₂cl : IsClosed T₂ := (isCompact_finiteArcHull noCircle b S.V₂).isClosed
  have hT₁ne : T₁.Nonempty := ⟨a, root_mem_finiteArcHull a S.V₁⟩
  have hT₂ne : T₂.Nonempty := ⟨b, root_mem_finiteArcHull b S.V₂⟩
  have hT₂conn : IsPreconnected T₂ := isPreconnected_finiteArcHull noCircle b S.V₂
  let w : T₁ := finiteTreeRetraction noCircle a S.V₁ x.val
  have hw_gate : IsGate T₁ x.val w.val := gateMap_isGate hT₁cl hT₁ne x.val
  symm
  change gateMap T₂ hT₂cl hT₂ne (S'.e x).val = (S.e w).val
  apply gateMap_eq_of_gate noCircle hT₂cl hT₂ne hT₂conn
  refine ⟨(S.e w).property, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨right_mem_arcHull _ _, (S.e w).property⟩)⟩
  have harc_sub : arcHull x.val w.val ⊆ T₁' :=
    arcHull_subset (isPreconnected_finiteArcHull noCircle a S'.V₁) x.property
      (finiteArcHull_mono a h1 w.property)
  let A : Set T₁' := Subtype.val ⁻¹' arcHull x.val w.val
  have hAconn : IsPreconnected A := by
    have h1' : Subtype.val '' A = arcHull x.val w.val := by
      ext z
      simp only [A, mem_image, mem_preimage, Subtype.exists, exists_and_right, exists_eq_right]
      exact ⟨fun ⟨_, hz⟩ => hz, fun hz => ⟨harc_sub hz, hz⟩⟩
    rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, h1']
    exact isPreconnected_arcHull noCircle x.val w.val
  let img : Set Space := Subtype.val '' (S'.e '' A)
  have himg_conn : IsPreconnected img :=
    (hAconn.image S'.e S'.e.continuous.continuousOn).image Subtype.val
      continuous_subtypeVal.continuousOn
  have hx_img : (S'.e x).val ∈ img :=
    ⟨S'.e x, ⟨x, left_mem_arcHull x.val w.val, rfl⟩, rfl⟩
  have hw_img : (S.e w).val ∈ img := by
    refine ⟨S'.e ⟨w.val, finiteArcHull_mono a h1 w.property⟩,
      ⟨⟨w.val, finiteArcHull_mono a h1 w.property⟩, right_mem_arcHull x.val w.val, rfl⟩, ?_⟩
    exact hext w (finiteArcHull_mono a h1 w.property)
  have harc2_sub : arcHull (S'.e x).val (S.e w).val ⊆ img :=
    arcHull_subset himg_conn hx_img hw_img
  rintro z ⟨hz_arc, hz_T₂⟩
  obtain ⟨u, ⟨v, hvA, rfl⟩, rfl⟩ := harc2_sub hz_arc
  let v₀ : T₁ := S.e.symm ⟨(S'.e v).val, hz_T₂⟩
  have hv_eq : v = ⟨v₀.val, finiteArcHull_mono a h1 v₀.property⟩ := by
    apply S'.e.injective
    apply Subtype.ext
    rw [hext v₀ (finiteArcHull_mono a h1 v₀.property)]
    change (S'.e v).val = (S.e (S.e.symm ⟨(S'.e v).val, hz_T₂⟩)).val
    simp only [Homeomorph.apply_symm_apply]
  have hvT₁ : v.val ∈ T₁ := by
    rw [hv_eq]
    exact v₀.property
  have hvw : v.val = w.val := by
    have hmem : v.val ∈ arcHull x.val w.val ∩ T₁ := ⟨hvA, hvT₁⟩
    rwa [hw_gate.2] at hmem
  have hv_eq_w : v = ⟨w.val, finiteArcHull_mono a h1 w.property⟩ := Subtype.ext hvw
  rw [hv_eq_w, hext w (finiteArcHull_mono a h1 w.property)]
  rfl

/-- Redundant one-point extension when `q` already lies in `finiteArcHull a S.V₁`. -/
private theorem extend_one_mem {a b : Space} (S : BFStage a b) (q : Space)
    (hqP : q ∈ retainedPorts) (hq : q ∈ finiteArcHull a S.V₁) {ε : ℝ} (hε : 0 < ε) :
    ∃ S' : BFStage a b,
      S.V₁ ⊆ S'.V₁ ∧ q ∈ S'.V₁ ∧ S.V₂ ⊆ S'.V₂ ∧
      (∀ x : finiteArcHull a S.V₁, ∀ hx : x.val ∈ finiteArcHull a S'.V₁,
        (S'.e ⟨x.val, hx⟩).val = (S.e x).val) ∧
      dist S'.fwd S.fwd < ε := by
  classical
  have heq : finiteArcHull a (insert q S.V₁) = finiteArcHull a S.V₁ := by
    rw [finiteArcHull_insert]
    exact union_eq_right.mpr (arcHull_subset (isPreconnected_finiteArcHull noCircle a S.V₁)
      (root_mem_finiteArcHull a S.V₁) hq)
  let S' : BFStage a b :=
    { V₁ := insert q S.V₁
      V₂ := S.V₂
      hV₁ := fun v hv => (Finset.mem_insert.1 hv).elim (fun h => h ▸ hqP) (S.hV₁ v)
      hV₂ := S.hV₂
      e := (Homeomorph.setCongr heq).trans S.e
      e_root := S.e_root
      e_marks := fun x => S.e_marks ⟨x.val, heq ▸ x.property⟩ }
  refine ⟨S', Finset.subset_insert q S.V₁, Finset.mem_insert_self q S.V₁, Subset.rfl,
    fun _ _ => rfl, ?_⟩
  have hfwd : S'.fwd = S.fwd := by
    refine ContinuousMap.ext fun x => ?_
    have hr : (finiteTreeRetraction noCircle a (insert q S.V₁) x).val =
        (finiteTreeRetraction noCircle a S.V₁ x).val := by
      symm
      apply gateMap_eq_of_gate noCircle (isCompact_finiteArcHull noCircle a S.V₁).isClosed
        ⟨a, root_mem_finiteArcHull a S.V₁⟩ (isPreconnected_finiteArcHull noCircle a S.V₁)
      have hg := gateMap_isGate (isCompact_finiteArcHull noCircle a (insert q S.V₁)).isClosed
        ⟨a, root_mem_finiteArcHull a (insert q S.V₁)⟩ x
      exact ⟨heq ▸ hg.1, heq ▸ hg.2⟩
    change (S.e ((Homeomorph.setCongr heq)
      (finiteTreeRetraction noCircle a (insert q S.V₁) x))).val =
      (S.e (finiteTreeRetraction noCircle a S.V₁ x)).val
    exact congrArg (fun z => (S.e z).val) (Subtype.ext hr)
  rw [hfwd, dist_self]
  exact hε

/-- Nonredundant one-point extension when `q ∉ finiteArcHull a S.V₁`. -/
private theorem extend_one_notMem {a b : Space} (ha : a ∈ retainedPorts)
    (S : BFStage a b) (q : Space) (hqP : q ∈ retainedPorts) (hq : q ∉ finiteArcHull a S.V₁)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ S' : BFStage a b,
      S.V₁ ⊆ S'.V₁ ∧ q ∈ S'.V₁ ∧ S.V₂ ⊆ S'.V₂ ∧
      (∀ x : finiteArcHull a S.V₁, ∀ hx : x.val ∈ finiteArcHull a S'.V₁,
        (S'.e ⟨x.val, hx⟩).val = (S.e x).val) ∧
      dist S'.fwd S.fwd < ε := by
  classical
  set T₁ := finiteArcHull a S.V₁
  set T₂ := finiteArcHull b S.V₂
  have hT₁cl : IsClosed T₁ := (isCompact_finiteArcHull noCircle a S.V₁).isClosed
  have hT₂cl : IsClosed T₂ := (isCompact_finiteArcHull noCircle b S.V₂).isClosed
  have hT₁ne : T₁.Nonempty := ⟨a, root_mem_finiteArcHull a S.V₁⟩
  have hT₂ne : T₂.Nonempty := ⟨b, root_mem_finiteArcHull b S.V₂⟩
  have hT₁conn : IsPreconnected T₁ := isPreconnected_finiteArcHull noCircle a S.V₁
  have hT₂conn : IsPreconnected T₂ := isPreconnected_finiteArcHull noCircle b S.V₂
  let p : T₁ := gatePoint T₁ hT₁cl hT₁ne q
  have hpP : p.val ∈ retainedPorts := gatePoint_mem_retainedPorts ha S.hV₁ hq
  have hepP : (S.e p).val ∈ retainedPorts := (S.e_marks p).1 hpP
  let : Infinite (ConnectedComponents ({(S.e p).val}ᶜ : Set Space)) :=
    (infinite_components_iff_retainedPort (S.e p).val).2 hepP
  have hT₂_fin : (componentTrace (S.e p).val T₂).Finite := by
    let : CompactSpace T₂ :=
      isCompact_iff_compactSpace.mp (isCompact_finiteArcHull noCircle b S.V₂)
    have hcov : HasFiniteArcCover T₂ := hasFiniteArcCover_finiteArcHull noCircle b S.V₂
    have := hcov.finite_componentTrace_image ⟨Subtype.val, continuous_subtypeVal⟩
      Subtype.val_injective (S.e p).val
    simpa only [ContinuousMap.coe_mk, Subtype.range_coe_subtype, ofPred_mem_eq] using this
  obtain ⟨q', hq'P, hq'ne, g', hg'inj, hg'avoid, hg'small⟩ :=
    exists_short_arc_avoiding noCircle retainedPorts_meets (S.e p).val hT₂_fin hε
  have hg'_gate : IsGate T₂ q' (S.e p).val := by
    refine ⟨(S.e p).property, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨right_mem_arcHull _ _, (S.e p).property⟩)⟩
    rw [arcHull_comm, ← range_eq_arcHull noCircle g' hg'inj]
    exact hg'avoid
  let g : Path p.val q := gateArc T₁ hT₁cl hT₁ne q hq
  have hginj : Function.Injective g := injective_gateArc T₁ hT₁cl hT₁ne q hq
  obtain ⟨φ, hφ0, hφ1, hφP⟩ := exists_interval_homeomorph_countable_dense
    ((countable_retainedPorts.preimage hginj).mono inter_subset_left)
    ((countable_retainedPorts.preimage hg'inj).mono inter_subset_left)
    (retainedPorts_meets.dense_arc_preimage g.toContinuousMap hginj)
    (retainedPorts_meets.dense_arc_preimage g'.toContinuousMap hg'inj)
    inter_subset_right inter_subset_right
  have hcar₁ : finiteArcHull a (insert q S.V₁) = gateAttachmentCarrier T₁ hT₁cl hT₁ne q := by
    rw [finiteArcHull_insert, arcHull_union_eq_gateArc_union noCircle hT₁cl hT₁ne hT₁conn
      (root_mem_finiteArcHull a S.V₁)]
    exact union_comm _ _
  let H₁ : ArcAttachment.Space p ≃ₜ finiteArcHull a (insert q S.V₁) :=
    (gateAttachmentHomeomorph noCircle T₁ hT₁cl hT₁ne q hq).trans
      (Homeomorph.setCongr hcar₁.symm)
  let : CompactSpace T₁ := isCompact_iff_compactSpace.mp (isCompact_finiteArcHull noCircle a S.V₁)
  let f₂base : C(T₁, Space) :=
    (⟨Subtype.val, continuous_subtypeVal⟩ : C(T₂, Space)).comp S.e.toContinuousMap
  let a₂ : C(I, Space) := g'.toContinuousMap.comp φ.toContinuousMap
  have ha₂0 : a₂ 0 = f₂base p := by
    change g' (φ 0) = (S.e p).val
    rw [hφ0]
    exact g'.source
  let F₂ : C(ArcAttachment.Space p, Space) := ArcAttachment.extend p f₂base a₂ ha₂0
  have hF₂inj : Function.Injective F₂ := by
    apply ArcAttachment.injective_extend p f₂base a₂ ha₂0
      (Subtype.val_injective.comp S.e.injective) (hg'inj.comp φ.injective)
    rintro z ⟨⟨x, rfl⟩, ⟨t, ht⟩⟩
    exact hg'avoid ⟨⟨φ t, ht⟩, (S.e x).property⟩
  have hF₂range : range F₂ = finiteArcHull b (insert q' S.V₂) := by
    rw [ArcAttachment.range_extend, finiteArcHull_insert,
      arcHull_union_eq_gateArc_union noCircle hT₂cl hT₂ne hT₂conn
        (root_mem_finiteArcHull b S.V₂), union_comm]
    have hr1 : range f₂base = T₂ := by
      ext z
      simp only [f₂base, mem_range, ContinuousMap.comp_apply, ContinuousMap.coe_mk,
        Homeomorph.coe_toContinuousMap]
      exact ⟨fun ⟨x, hx⟩ => hx ▸ (S.e x).property,
        fun hz => ⟨S.e.symm ⟨z, hz⟩, by simp⟩⟩
    have hr2 : range a₂ = arcHull (gateMap T₂ hT₂cl hT₂ne q') q' := by
      have h1 : range a₂ = range g' := by
        ext z
        simp only [a₂, mem_range, ContinuousMap.comp_apply,
          Homeomorph.coe_toContinuousMap, Path.coe_toContinuousMap]
        exact ⟨fun ⟨t, ht⟩ => ⟨φ t, ht⟩, fun ⟨t, ht⟩ => ⟨φ.symm t, by simpa using ht⟩⟩
      rw [h1, range_eq_arcHull noCircle g' hg'inj,
        gateMap_eq_of_gate noCircle hT₂cl hT₂ne hT₂conn hg'_gate]
    rw [hr1, hr2]
  let H₂ : ArcAttachment.Space p ≃ₜ finiteArcHull b (insert q' S.V₂) :=
    (F₂.continuous.isClosedEmbedding hF₂inj).isEmbedding.toHomeomorph.trans
      (Homeomorph.setCongr hF₂range)
  let e' : finiteArcHull a (insert q S.V₁) ≃ₜ finiteArcHull b (insert q' S.V₂) :=
    H₁.symm.trans H₂
  have he'_base : ∀ x : T₁, ∀ hx : x.val ∈ finiteArcHull a (insert q S.V₁),
      (e' ⟨x.val, hx⟩).val = (S.e x).val := by
    intro x hx
    have hx' : H₁ (ArcAttachment.base p x) = ⟨x.val, hx⟩ :=
      Subtype.ext (gateAttachmentHomeomorph_base noCircle T₁ hT₁cl hT₁ne q hq x)
    change F₂ (H₁.symm _) = (S.e x).val
    rw [← hx', H₁.symm_apply_apply]
    exact ArcAttachment.extend_base p f₂base a₂ ha₂0 x
  have he'_arm : ∀ t : I,
      (e' (H₁ (ArcAttachment.arm p t))).val = g' (φ t) := by
    intro t
    change F₂ (H₁.symm (H₁ (ArcAttachment.arm p t))) = g' (φ t)
    rw [H₁.symm_apply_apply]
    exact ArcAttachment.extend_arm p f₂base a₂ ha₂0 t
  have he'_marks : ∀ z : finiteArcHull a (insert q S.V₁),
      z.val ∈ retainedPorts ↔ (e' z).val ∈ retainedPorts := by
    intro z
    let w := H₁.symm z
    have hw : H₁ w = z := H₁.apply_symm_apply z
    have hcover : w ∈ range (ArcAttachment.base p) ∪ range (ArcAttachment.arm p) :=
      ArcAttachment.range_base_union_range_arm p ▸ mem_univ w
    rcases hcover with ⟨x, hwx⟩ | ⟨t, hwt⟩
    · have hzx : z = ⟨x.val, finiteArcHull_mono a (Finset.subset_insert q S.V₁) x.property⟩ := by
        rw [← hw, ← hwx]
        exact Subtype.ext (gateAttachmentHomeomorph_base noCircle T₁ hT₁cl hT₁ne q hq x)
      rw [hzx, he'_base x _]
      exact S.e_marks x
    · have hzt : z = H₁ (ArcAttachment.arm p t) := by rw [← hw, ← hwt]
      have hzval : z.val = g t := by
        rw [hzt]
        exact gateAttachmentMap_arm T₁ hT₁cl hT₁ne q hq t
      rw [hzt, he'_arm t, ← hzt, hzval]
      by_cases ht0 : t = 0
      · rw [ht0, g.source, hφ0, g'.source]
        exact ⟨fun _ => hepP, fun _ => hpP⟩
      · by_cases ht1 : t = 1
        · rw [ht1, g.target, hφ1, g'.target]
          exact ⟨fun _ => hq'P, fun _ => hqP⟩
        · have htIoo : t ∈ Ioo (0 : I) 1 :=
            ⟨lt_of_le_of_ne bot_le (Ne.symm ht0), lt_of_le_of_ne le_top ht1⟩
          have hφIoo : φ t ∈ Ioo (0 : I) 1 := by
            have h0 : φ t ≠ 0 := fun h => ht0 (φ.injective (h.trans hφ0.symm))
            have h1 : φ t ≠ 1 := fun h => ht1 (φ.injective (h.trans hφ1.symm))
            exact ⟨lt_of_le_of_ne bot_le (Ne.symm h0), lt_of_le_of_ne le_top h1⟩
          constructor
          · intro hgt
            have : φ t ∈ g' ⁻¹' retainedPorts ∩ Ioo 0 1 :=
              hφP ▸ mem_image_of_mem φ ⟨hgt, htIoo⟩
            exact this.1
          · intro hg't
            have hmem : φ t ∈ φ '' (g ⁻¹' retainedPorts ∩ Ioo 0 1) :=
              hφP.symm ▸ ⟨hg't, hφIoo⟩
            obtain ⟨s, hs, hst⟩ := hmem
            exact (φ.injective hst) ▸ hs.1
  let S' : BFStage a b :=
    { V₁ := insert q S.V₁
      V₂ := insert q' S.V₂
      hV₁ := fun v hv => (Finset.mem_insert.1 hv).elim (fun h => h ▸ hqP) (S.hV₁ v)
      hV₂ := fun v hv => (Finset.mem_insert.1 hv).elim (fun h => h ▸ hq'P) (S.hV₂ v)
      e := e'
      e_root := (he'_base ⟨a, root_mem_finiteArcHull a S.V₁⟩ _).trans S.e_root
      e_marks := he'_marks }
  refine ⟨S', Finset.subset_insert q S.V₁, Finset.mem_insert_self q S.V₁,
    Finset.subset_insert q' S.V₂, he'_base, ?_⟩
  apply (ContinuousMap.dist_lt_iff hε).mpr
  intro x
  let z := finiteTreeRetraction noCircle a (insert q S.V₁) x
  let w := H₁.symm z
  have hw : H₁ w = z := H₁.apply_symm_apply z
  have hproj : ArcAttachment.projection p w = finiteTreeRetraction noCircle a S.V₁ x := by
    have h1 : gateMap T₁ hT₁cl hT₁ne (H₁ w).val = (ArcAttachment.projection p w).val :=
      gateMap_gateAttachmentMap noCircle T₁ hT₁cl hT₁ne q hq hT₁conn w
    have h2 := finiteTreeRetraction_comp noCircle a (Finset.subset_insert q S.V₁) x
    apply Subtype.ext
    rw [← h1, hw]
    exact congrArg Subtype.val h2
  have hval : S'.fwd x = F₂ w := rfl
  rw [hval]
  change dist (F₂ w) (S.e (finiteTreeRetraction noCircle a S.V₁ x)).val < ε
  rw [← hproj]
  have hcover : w ∈ range (ArcAttachment.base p) ∪ range (ArcAttachment.arm p) :=
    ArcAttachment.range_base_union_range_arm p ▸ mem_univ w
  rcases hcover with ⟨u, hu⟩ | ⟨t, ht⟩
  · rw [← hu]
    change dist (F₂ (ArcAttachment.base p u)) (S.e u).val < ε
    rw [ArcAttachment.extend_base]
    change dist (S.e u).val (S.e u).val < ε
    rw [dist_self]
    exact hε
  · rw [← ht]
    change dist (F₂ (ArcAttachment.arm p t)) (S.e p).val < ε
    rw [ArcAttachment.extend_arm]
    exact hg'small (φ t)

/-- Extend a back-and-forth stage by adjoining one port `q ∈ retainedPorts` to the domain hull,
moving `fwd` by strictly less than `ε`. -/
private theorem extend_one {a b : Space} (ha : a ∈ retainedPorts)
    (S : BFStage a b) (q : Space) (hqP : q ∈ retainedPorts) {ε : ℝ} (hε : 0 < ε) :
    ∃ S' : BFStage a b,
      S.V₁ ⊆ S'.V₁ ∧ q ∈ S'.V₁ ∧ S.V₂ ⊆ S'.V₂ ∧
      (∀ x : finiteArcHull a S.V₁, ∀ hx : x.val ∈ finiteArcHull a S'.V₁,
        (S'.e ⟨x.val, hx⟩).val = (S.e x).val) ∧
      dist S'.fwd S.fwd < ε := by
  by_cases hq : q ∈ finiteArcHull a S.V₁
  · exact extend_one_mem S q hqP hq hε
  · exact extend_one_notMem ha S q hqP hq hε

/-- Extend a back-and-forth stage to include every point of a finite set `F ⊆ retainedPorts`,
moving `fwd` by strictly less than `ε`. -/
private theorem extend_finset {a b : Space} (ha : a ∈ retainedPorts) (_hb : b ∈ retainedPorts)
    (S : BFStage a b) (F : Finset Space) (hF : ∀ v ∈ F, v ∈ retainedPorts)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ S' : BFStage a b,
      S.V₁ ⊆ S'.V₁ ∧ F ⊆ S'.V₁ ∧ S.V₂ ⊆ S'.V₂ ∧
      (∀ x : finiteArcHull a S.V₁, ∀ hx : x.val ∈ finiteArcHull a S'.V₁,
        (S'.e ⟨x.val, hx⟩).val = (S.e x).val) ∧
      dist S'.fwd S.fwd < ε := by
  classical
  induction F using Finset.induction generalizing S ε with
  | empty =>
    exact ⟨S, Subset.rfl, Finset.empty_subset _, Subset.rfl, fun _ _ => rfl, by simpa using hε⟩
  | @insert q G _ ih =>
    have hqP : q ∈ retainedPorts := hF q (Finset.mem_insert_self q G)
    have hGP : ∀ v ∈ G, v ∈ retainedPorts := fun v hv => hF v (Finset.mem_insert_of_mem hv)
    obtain ⟨S₁, h1V₁, hG₁, h1V₂, h1ext, h1dist⟩ := ih S hGP (ε := ε / 2) (by positivity)
    obtain ⟨S₂, h2V₁, hq₂, h2V₂, h2ext, h2dist⟩ :=
      extend_one ha S₁ q hqP (ε := ε / 2) (by positivity)
    refine ⟨S₂, h1V₁.trans h2V₁, Finset.insert_subset hq₂ (hG₁.trans h2V₁), h1V₂.trans h2V₂,
      fun x hx => ?_, lt_of_le_of_lt (dist_triangle S₂.fwd S₁.fwd S.fwd) (by linarith)⟩
    have h1 := h2ext ⟨x.val, finiteArcHull_mono a h1V₁ x.property⟩ hx
    exact h1.trans (h1ext x (finiteArcHull_mono a h1V₁ x.property))

/-- Choose a finite subset `F ⊆ retainedPorts` whose finite arc hull retracts every point by
strictly less than `ε`. -/
private theorem exists_finset_ports_close (a : Space) {ε : ℝ} (hε : 0 < ε) :
    ∃ F : Finset Space, (∀ v ∈ F, v ∈ retainedPorts) ∧
      ∀ V : Finset Space, F ⊆ V →
        ∀ x : Space, dist (finiteTreeRetraction noCircle a V x).val x < ε := by
  classical
  obtain ⟨δ, hδ, hgate⟩ := exists_small_gate_radius noCircle hε
  have hcover : (univ : Set Space) ⊆ ⋃ p ∈ retainedPorts, ball p δ := by
    intro x _
    obtain ⟨p, hpP, hpB⟩ :=
      retainedPorts_dense.exists_mem_open isOpen_ball ⟨x, mem_ball_self hδ⟩
    exact mem_iUnion₂.2 ⟨p, hpP, by simpa [dist_comm] using hpB⟩
  obtain ⟨F, hFP, hFfin, hFcov⟩ := isCompact_univ.elim_finite_subcover_image
    (fun p _ => isOpen_ball (x := p) (ε := δ)) hcover
  refine ⟨hFfin.toFinset, fun v hv => hFP (hFfin.mem_toFinset.1 hv), fun V hFV x => ?_⟩
  apply hgate _ (isCompact_finiteArcHull noCircle a V).isClosed ⟨a, root_mem_finiteArcHull a V⟩
    (isPreconnected_finiteArcHull noCircle a V) ?_ x
  intro z
  obtain ⟨p, hpF, hzp⟩ := mem_iUnion₂.1 (hFcov (mem_univ z))
  exact ⟨p, mem_finiteArcHull (hFV (hFfin.mem_toFinset.2 hpF)), hzp⟩

/-- A back-and-forth stage with guaranteed retraction precision `1 / 2^(n + 1)` on both sides. -/
private structure FullStage (a b : Space) (n : ℕ) where
  stage : BFStage a b
  dom_close : ∀ x : Space, dist (finiteTreeRetraction noCircle a stage.V₁ x).val x <
    1 / (2 : ℝ) ^ (n + 1)
  cod_close : ∀ y : Space, dist (finiteTreeRetraction noCircle b stage.V₂ y).val y <
    1 / (2 : ℝ) ^ (n + 1)

private theorem exists_initial_fullStage {a b : Space} (ha : a ∈ retainedPorts)
    (hb : b ∈ retainedPorts) : Nonempty (FullStage a b 0) := by
  let S₀ : BFStage a b :=
    { V₁ := ∅
      V₂ := ∅
      hV₁ := fun _ h => absurd h (Finset.notMem_empty _)
      hV₂ := fun _ h => absurd h (Finset.notMem_empty _)
      e :=
        { toFun := fun _ => ⟨b, root_mem_finiteArcHull b ∅⟩
          invFun := fun _ => ⟨a, root_mem_finiteArcHull a ∅⟩
          left_inv := fun x => Subtype.ext (by
            have hx : x.val ∈ ({a} : Set Space) := by
              simpa only [mem_singleton_iff, finiteArcHull_empty] using x.property
            exact hx.symm)
          right_inv := fun y => Subtype.ext (by
            have hy : y.val ∈ ({b} : Set Space) := by
              simpa only [mem_singleton_iff, finiteArcHull_empty] using y.property
            exact hy.symm)
          continuous_toFun := continuous_const
          continuous_invFun := continuous_const }
      e_root := rfl
      e_marks := fun x => by
        have hx : x.val = a := by
          have : x.val ∈ ({a} : Set Space) := by
            simpa only [mem_singleton_iff, finiteArcHull_empty] using x.property
          exact this
        rw [hx]
        exact ⟨fun _ => hb, fun _ => ha⟩ }
  obtain ⟨F₁, hF₁P, hF₁⟩ :=
    exists_finset_ports_close a (ε := 1 / (2 : ℝ) ^ (0 + 1)) (by positivity)
  obtain ⟨S₁, _, hF₁V, _, _, _⟩ := extend_finset ha hb S₀ F₁ hF₁P (ε := 1) zero_lt_one
  obtain ⟨F₂, hF₂P, hF₂⟩ :=
    exists_finset_ports_close b (ε := 1 / (2 : ℝ) ^ (0 + 1)) (by positivity)
  obtain ⟨S₂rev, _, hF₂V, hS₁V₁, _, _⟩ := extend_finset hb ha S₁.symm F₂ hF₂P (ε := 1) zero_lt_one
  exact ⟨{ stage := S₂rev.symm
           dom_close := fun x => hF₁ S₂rev.V₂ (hF₁V.trans hS₁V₁) x
           cod_close := fun y => hF₂ S₂rev.V₁ hF₂V y }⟩

private theorem exists_next_fullStage {a b : Space} (ha : a ∈ retainedPorts)
    (hb : b ∈ retainedPorts) (n : ℕ) (P : FullStage a b n) :
    ∃ Q : FullStage a b (n + 1),
      P.stage.V₁ ⊆ Q.stage.V₁ ∧ P.stage.V₂ ⊆ Q.stage.V₂ ∧
      (∀ x : finiteArcHull a P.stage.V₁, ∀ hx : x.val ∈ finiteArcHull a Q.stage.V₁,
        (Q.stage.e ⟨x.val, hx⟩).val = (P.stage.e x).val) ∧
      dist Q.stage.fwd P.stage.fwd < 1 / (2 : ℝ) ^ n ∧
      dist Q.stage.bwd P.stage.bwd < 1 / (2 : ℝ) ^ n := by
  have hε : (0 : ℝ) < 1 / (2 : ℝ) ^ (n + 2) := by positivity
  obtain ⟨F₁, hF₁P, hF₁⟩ := exists_finset_ports_close a hε
  obtain ⟨S₁, h1V₁, hF₁V, h1V₂, h1ext, _⟩ := extend_finset ha hb P.stage F₁ hF₁P hε
  obtain ⟨F₂, hF₂P, hF₂⟩ := exists_finset_ports_close b hε
  obtain ⟨S₂rev, h2V₂, hF₂V, h2V₁, h2ext, h2dist⟩ := extend_finset hb ha S₁.symm F₂ hF₂P hε
  let S₂ := S₂rev.symm
  have hS₂V₁ : P.stage.V₁ ⊆ S₂.V₁ := h1V₁.trans h2V₁
  have hS₂V₂ : P.stage.V₂ ⊆ S₂.V₂ := h1V₂.trans h2V₂
  have h2ext' : ∀ x : finiteArcHull a S₁.V₁, ∀ hx : x.val ∈ finiteArcHull a S₂.V₁,
      (S₂.e ⟨x.val, hx⟩).val = (S₁.e x).val := by
    intro x hx
    have h := h2ext (S₁.e x) (finiteArcHull_mono b h2V₂ (S₁.e x).property)
    have h' : (S₂rev.e ⟨(S₁.e x).val,
        finiteArcHull_mono b h2V₂ (S₁.e x).property⟩).val = x.val := by
      change (S₂rev.e ⟨(S₁.e x).val, finiteArcHull_mono b h2V₂ (S₁.e x).property⟩).val =
        (S₁.e.symm (S₁.e x)).val at h
      rwa [S₁.e.symm_apply_apply] at h
    have heq : S₂rev.e ⟨(S₁.e x).val, finiteArcHull_mono b h2V₂ (S₁.e x).property⟩ =
        ⟨x.val, hx⟩ := Subtype.ext h'
    have h2 := congrArg (fun z => (S₂rev.e.symm z).val) heq
    rw [S₂rev.e.symm_apply_apply] at h2
    exact h2.symm
  have h12ext : ∀ x : finiteArcHull a P.stage.V₁, ∀ hx : x.val ∈ finiteArcHull a S₂.V₁,
      (S₂.e ⟨x.val, hx⟩).val = (P.stage.e x).val := fun x hx =>
    (h2ext' ⟨x.val, finiteArcHull_mono a h1V₁ x.property⟩ hx).trans
      (h1ext x (finiteArcHull_mono a h1V₁ x.property))
  have h1bwd : dist S₁.bwd P.stage.bwd < 1 / (2 : ℝ) ^ (n + 1) := by
    apply (ContinuousMap.dist_lt_iff (by positivity)).mpr
    intro y
    let u := finiteTreeRetraction noCircle b S₁.V₂ y
    have hcomm := gateMap_equiv_comm P.stage S₁ h1V₁ h1V₂ h1ext (S₁.e.symm u)
    have hu : S₁.e (S₁.e.symm u) = u := S₁.e.apply_symm_apply u
    have hcomp := finiteTreeRetraction_comp noCircle b h1V₂ y
    have hret : (finiteTreeRetraction noCircle a P.stage.V₁ (S₁.bwd y)).val = P.stage.bwd y := by
      have hsub : finiteTreeRetraction noCircle a P.stage.V₁ (S₁.e.symm u).val =
          P.stage.e.symm (finiteTreeRetraction noCircle b P.stage.V₂ y) := by
        apply P.stage.e.injective
        apply Subtype.ext
        rw [P.stage.e.apply_symm_apply]
        rw [hcomm, hu]
        exact congrArg Subtype.val hcomp
      exact congrArg Subtype.val hsub
    have hclose := P.dom_close (S₁.bwd y)
    rw [hret] at hclose
    exact (dist_comm _ _).trans_lt hclose
  have h12fwd : dist S₂.fwd P.stage.fwd < 1 / (2 : ℝ) ^ (n + 1) := by
    apply (ContinuousMap.dist_lt_iff (by positivity)).mpr
    intro x
    let u := finiteTreeRetraction noCircle a S₂.V₁ x
    have h12ext_rev : ∀ y : finiteArcHull b P.stage.V₂, ∀ hy : y.val ∈ finiteArcHull b S₂.V₂,
        (S₂rev.e ⟨y.val, hy⟩).val = (P.stage.e.symm y).val := by
      intro y hy
      have h := h12ext (P.stage.e.symm y) (finiteArcHull_mono a hS₂V₁ (P.stage.e.symm y).property)
      have h' : (S₂.e ⟨(P.stage.e.symm y).val,
          finiteArcHull_mono a hS₂V₁ (P.stage.e.symm y).property⟩).val = y.val := by
        simpa only [Homeomorph.apply_symm_apply] using h
      have heq : S₂.e ⟨(P.stage.e.symm y).val,
          finiteArcHull_mono a hS₂V₁ (P.stage.e.symm y).property⟩ =
          ⟨y.val, hy⟩ := Subtype.ext h'
      have h2 := congrArg (fun z => (S₂rev.e z).val) heq
      change (S₂rev.e (S₂rev.e.symm ⟨(P.stage.e.symm y).val,
          finiteArcHull_mono a hS₂V₁ (P.stage.e.symm y).property⟩)).val =
        (S₂rev.e ⟨y.val, hy⟩).val at h2
      rw [S₂rev.e.apply_symm_apply] at h2
      exact h2.symm
    have hcomm := gateMap_equiv_comm P.stage.symm S₂rev hS₂V₂ hS₂V₁ h12ext_rev (S₂.e u)
    have hcomp := finiteTreeRetraction_comp noCircle a hS₂V₁ x
    have hret : (finiteTreeRetraction noCircle b P.stage.V₂ (S₂.fwd x)).val = P.stage.fwd x := by
      have h1 : (P.stage.e.symm (finiteTreeRetraction noCircle b P.stage.V₂ (S₂.e u).val)).val =
          (finiteTreeRetraction noCircle a P.stage.V₁ (S₂rev.e (S₂.e u)).val).val := hcomm
      have h2 : S₂rev.e (S₂.e u) = u := S₂rev.e.apply_symm_apply u
      rw [h2] at h1
      have h3 : P.stage.e.symm (finiteTreeRetraction noCircle b P.stage.V₂ (S₂.e u).val) =
          finiteTreeRetraction noCircle a P.stage.V₁ x :=
        Subtype.ext (h1.trans (congrArg Subtype.val hcomp))
      have h4 := congrArg (fun z => (P.stage.e z).val) h3
      simpa only [BFStage.fwd, ContinuousMap.comp_apply, Homeomorph.coe_toContinuousMap,
          ContinuousMap.coe_mk, P.stage.e.apply_symm_apply] using h4
    have hclose := P.cod_close (S₂.fwd x)
    rw [hret] at hclose
    exact (dist_comm _ _).trans_lt hclose
  have hpow : (1 : ℝ) / (2 : ℝ) ^ (n + 2) + 1 / (2 : ℝ) ^ (n + 1) < 1 / (2 : ℝ) ^ n := by
    have hpos : (0 : ℝ) < (2 : ℝ) ^ n := by positivity
    rw [pow_succ, pow_succ]
    have h1 : 1 / ((2 : ℝ) ^ n * 2 * 2) + 1 / ((2 : ℝ) ^ n * 2) = 3 / (4 * (2 : ℝ) ^ n) := by
      field_simp
      ring
    rw [h1]
    have h2 : 1 / (2 : ℝ) ^ n = 4 / (4 * (2 : ℝ) ^ n) := by field_simp
    rw [h2]
    exact div_lt_div_of_pos_right (by norm_num) (by positivity)
  have h2bwd : dist S₂.bwd S₁.bwd < 1 / (2 : ℝ) ^ (n + 2) := h2dist
  refine ⟨{ stage := S₂
            dom_close := fun x => hF₁ S₂.V₁ (hF₁V.trans h2V₁) x
            cod_close := fun y => hF₂ S₂.V₂ hF₂V y },
    hS₂V₁, hS₂V₂, h12ext, ?_, ?_⟩
  · have hpos : (0 : ℝ) < 1 / (2 : ℝ) ^ (n + 2) := by positivity
    linarith
  · exact lt_of_le_of_lt (dist_triangle S₂.bwd S₁.bwd P.stage.bwd) (by linarith)

private theorem exists_tendsto_of_geometric {X : Type*} [MetricSpace X] [CompactSpace X]
    (u : ℕ → C(X, X)) (h : ∀ n, dist (u n) (u (n + 1)) ≤ 2 / 2 / 2 ^ n) :
    ∃ f : C(X, X), Tendsto u atTop (𝓝 f) :=
  cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric_two (C := 2) h)

/-- Given any two retained ports `a, b ∈ retainedPorts`, there is a homeomorphism of Ważewski's
universal dendrite sending `a` to `b`. -/
theorem exists_homeomorph_sending {a b : Space} (ha : a ∈ retainedPorts) (hb : b ∈ retainedPorts) :
    ∃ h : Space ≃ₜ Space, h a = b := by
  choose next hV₁ hV₂ hext hfwd hbwd using exists_next_fullStage ha hb
  let P : (n : ℕ) → FullStage a b n := Nat.rec (exists_initial_fullStage ha hb).some next
  let u : ℕ → C(Space, Space) := fun n => (P n).stage.fwd
  let v : ℕ → C(Space, Space) := fun n => (P n).stage.bwd
  obtain ⟨f, hf⟩ := exists_tendsto_of_geometric u fun n => by
    have h := (hfwd n (P n)).le
    rw [dist_comm] at h
    simpa only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, div_self, one_div, ge_iff_le] using h
  obtain ⟨g, hg⟩ := exists_tendsto_of_geometric v fun n => by
    have h := (hbwd n (P n)).le
    rw [dist_comm] at h
    simpa only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, div_self, one_div, ge_iff_le] using h
  have hmono₁ : ∀ m n, m ≤ n → (P m).stage.V₁ ⊆ (P n).stage.V₁ := fun m n hmn => by
    induction n, hmn using Nat.le_induction with
    | base => exact Subset.rfl
    | succ k _ ih => exact ih.trans (hV₁ k (P k))
  have hmono₂ : ∀ m n, m ≤ n → (P m).stage.V₂ ⊆ (P n).stage.V₂ := fun m n hmn => by
    induction n, hmn using Nat.le_induction with
    | base => exact Subset.rfl
    | succ k _ ih => exact ih.trans (hV₂ k (P k))
  have hext_le : ∀ m n (hmn : m ≤ n) (x : finiteArcHull a (P m).stage.V₁),
      ((P n).stage.e ⟨x.val, finiteArcHull_mono a (hmono₁ m n hmn) x.property⟩).val =
        ((P m).stage.e x).val := by
    intro m n hmn
    induction n, hmn using Nat.le_induction with
    | base => intro x; rfl
    | succ k hmk ih =>
      intro x
      exact (hext k (P k) ⟨x.val, finiteArcHull_mono a (hmono₁ m k hmk) x.property⟩
        (finiteArcHull_mono a (hmono₁ m (k + 1) (Nat.le_succ_of_le hmk)) x.property)).trans (ih x)
  have hf_on : ∀ m (x : finiteArcHull a (P m).stage.V₁), f x.val = ((P m).stage.e x).val := by
    intro m x
    have hpt : Tendsto (fun n => u n x.val) atTop (𝓝 (f x.val)) :=
      (ContinuousMap.tendsto_iff_tendstoUniformly.1 hf).tendsto_at x.val
    have hev : ∀ᶠ n in atTop, u n x.val = ((P m).stage.e x).val := by
      filter_upwards [eventually_ge_atTop m] with n hmn
      have hx : x.val ∈ finiteArcHull a (P n).stage.V₁ :=
        finiteArcHull_mono a (hmono₁ m n hmn) x.property
      change ((P n).stage.e (finiteTreeRetraction noCircle a (P n).stage.V₁ x.val)).val = _
      have hret : finiteTreeRetraction noCircle a (P n).stage.V₁ x.val = ⟨x.val, hx⟩ :=
        finiteTreeRetraction_apply noCircle a (P n).stage.V₁ ⟨x.val, hx⟩
      rw [hret]
      exact hext_le m n hmn x
    exact tendsto_nhds_unique hpt (tendsto_const_nhds.congr' (hev.mono fun _ h => h.symm))
  have hg_on : ∀ m (y : finiteArcHull b (P m).stage.V₂), g y.val = ((P m).stage.e.symm y).val := by
    intro m y
    have hpt : Tendsto (fun n => v n y.val) atTop (𝓝 (g y.val)) :=
      (ContinuousMap.tendsto_iff_tendstoUniformly.1 hg).tendsto_at y.val
    have hev : ∀ᶠ n in atTop, v n y.val = ((P m).stage.e.symm y).val := by
      filter_upwards [eventually_ge_atTop m] with n hmn
      have hy : y.val ∈ finiteArcHull b (P n).stage.V₂ :=
        finiteArcHull_mono b (hmono₂ m n hmn) y.property
      change ((P n).stage.e.symm (finiteTreeRetraction noCircle b (P n).stage.V₂ y.val)).val = _
      have hret : finiteTreeRetraction noCircle b (P n).stage.V₂ y.val = ⟨y.val, hy⟩ :=
        finiteTreeRetraction_apply noCircle b (P n).stage.V₂ ⟨y.val, hy⟩
      rw [hret]
      have hx := hext_le m n hmn ((P m).stage.e.symm y)
      have h1 : (P n).stage.e ⟨((P m).stage.e.symm y).val,
          finiteArcHull_mono a (hmono₁ m n hmn) ((P m).stage.e.symm y).property⟩ =
          ⟨y.val, hy⟩ := Subtype.ext (by simpa using hx)
      have h2 := congrArg (fun z => ((P n).stage.e.symm z).val) h1
      simpa only [Homeomorph.symm_apply_apply] using h2.symm
    exact tendsto_nhds_unique hpt (tendsto_const_nhds.congr' (hev.mono fun _ h => h.symm))
  have hdense₁ : Dense (⋃ m, finiteArcHull a (P m).stage.V₁) := by
    rw [Metric.dense_iff]
    intro x r hr
    obtain ⟨m, hm⟩ : ∃ m : ℕ, 1 / (2 : ℝ) ^ (m + 1) < r := by
      obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one hr (by norm_num : (1 : ℝ) / 2 < 1)
      exact ⟨m, by
        have h1 : (1 : ℝ) / (2 : ℝ) ^ (m + 1) = ((1 : ℝ) / 2) ^ (m + 1) := by simp only [one_div,
            inv_pow]
        rw [h1]
        exact (pow_le_pow_of_le_one (by positivity) (by norm_num) (Nat.le_succ m)).trans_lt hm⟩
    let z := finiteTreeRetraction noCircle a (P m).stage.V₁ x
    exact ⟨z.val, mem_ball.2 (((P m).dom_close x).trans hm), mem_iUnion.2 ⟨m, z.property⟩⟩
  have hdense₂ : Dense (⋃ m, finiteArcHull b (P m).stage.V₂) := by
    rw [Metric.dense_iff]
    intro y r hr
    obtain ⟨m, hm⟩ : ∃ m : ℕ, 1 / (2 : ℝ) ^ (m + 1) < r := by
      obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one hr (by norm_num : (1 : ℝ) / 2 < 1)
      exact ⟨m, by
        have h1 : (1 : ℝ) / (2 : ℝ) ^ (m + 1) = ((1 : ℝ) / 2) ^ (m + 1) := by simp only [one_div,
            inv_pow]
        rw [h1]
        exact (pow_le_pow_of_le_one (by positivity) (by norm_num) (Nat.le_succ m)).trans_lt hm⟩
    let z := finiteTreeRetraction noCircle b (P m).stage.V₂ y
    exact ⟨z.val, mem_ball.2 (((P m).cod_close y).trans hm), mem_iUnion.2 ⟨m, z.property⟩⟩
  have hgf : Function.LeftInverse g f := by
    have heq : (fun x => g (f x)) = id :=
      (g.continuous.comp f.continuous).ext_on hdense₁ continuous_id fun x hx => by
        obtain ⟨m, hxm⟩ := mem_iUnion.1 hx
        have h1 : f x = ((P m).stage.e ⟨x, hxm⟩).val := hf_on m ⟨x, hxm⟩
        have h2 : g ((P m).stage.e ⟨x, hxm⟩).val =
            ((P m).stage.e.symm ((P m).stage.e ⟨x, hxm⟩)).val :=
          hg_on m ((P m).stage.e ⟨x, hxm⟩)
        change g (f x) = x
        rw [h1, h2, Homeomorph.symm_apply_apply]
    exact congrFun heq
  have hfg : Function.RightInverse g f := by
    have heq : (fun y => f (g y)) = id :=
      (f.continuous.comp g.continuous).ext_on hdense₂ continuous_id fun y hy => by
        obtain ⟨m, hym⟩ := mem_iUnion.1 hy
        have h1 : g y = ((P m).stage.e.symm ⟨y, hym⟩).val := hg_on m ⟨y, hym⟩
        have h2 : f ((P m).stage.e.symm ⟨y, hym⟩).val =
            ((P m).stage.e ((P m).stage.e.symm ⟨y, hym⟩)).val :=
          hf_on m ((P m).stage.e.symm ⟨y, hym⟩)
        change f (g y) = y
        rw [h1, h2, Homeomorph.apply_symm_apply]
    exact congrFun heq
  refine ⟨{ toFun := f
            invFun := g
            left_inv := hgf
            right_inv := hfg
            continuous_toFun := f.continuous
            continuous_invFun := g.continuous }, ?_⟩
  exact (hf_on 0 ⟨a, root_mem_finiteArcHull a (P 0).stage.V₁⟩).trans (P 0).stage.e_root

end BackAndForth

/-- Ważewski's universal dendrite admits a non-identity self-homeomorphism. -/
theorem exists_nontrivial_homeomorph : ∃ h : Space ≃ₜ Space, h ≠ Homeomorph.refl Space := by
  -- Pick two distinct retained ports in `stage 0 = I`.
  have h01 : (0 : I) ≠ 1 := zero_ne_one
  have h0mem : (0 : I) ∈ range (stage 0).port := by
    change (0 : I) ∈ range rationalIntervalPort
    rw [range_rationalIntervalPort]
    exact ⟨0, by norm_num⟩
  have h1mem : (1 : I) ∈ range (stage 0).port := by
    change (1 : I) ∈ range rationalIntervalPort
    rw [range_rationalIntervalPort]
    exact ⟨1, by norm_num⟩
  obtain ⟨i₀, hi₀⟩ := h0mem
  obtain ⟨i₁, hi₁⟩ := h1mem
  let a : Space := retained 0 ((stage 0).port i₀)
  let b : Space := retained 0 ((stage 0).port i₁)
  have ha : a ∈ retainedPorts := mem_iUnion.2 ⟨0, mem_range_self i₀⟩
  have hb : b ∈ retainedPorts := mem_iUnion.2 ⟨0, mem_range_self i₁⟩
  have hab : a ≠ b := fun h => h01 (hi₀.symm.trans ((injective_retained 0 h).trans hi₁))
  obtain ⟨h, hhab⟩ := exists_homeomorph_sending ha hb
  refine ⟨h, fun heq => hab ?_⟩
  have h1 : h a = a := by rw [heq]; rfl
  exact h1.symm.trans hhab

/-- Ważewski's universal dendrite is not rigid. -/
theorem not_rigidSpace : ¬ RigidSpace Space := by
  intro hrig
  obtain ⟨h, hne⟩ := exists_nontrivial_homeomorph
  exact hne (hrig.out h)

end TopologyByExample.UniversalDendriteConstruction
end
