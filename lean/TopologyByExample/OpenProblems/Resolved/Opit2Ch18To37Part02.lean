/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.Analysis.Convex.PartitionOfUnity
import Mathlib.Tactic
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Analysis.Complex.Circle
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Order.CompletePartialOrder
import Mathlib.Topology.Algebra.Module.ModuleTopology
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.Theorems.Consolidated.TbeOp0058
public import TopologyByExample.Theorems.Consolidated.TbeOp0932
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer015
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0172
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0250
public import TopologyByExample.OpenProblems.Resolved.Helpers.UniformlyPathConnected
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37Part02`

Consolidated from 21 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0058/Induction.lean
section _Consolidated_001

/-!
# Induction on compact subsets of a dendroid

A minimal compact obstruction to a property that persists on a neighborhood
and glues over connected intersections must be indecomposable. A nondegenerate
subcontinuum of a dendroid cannot be indecomposable, since it is arc connected.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace unitInterval
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

variable {X : Type} [MetricSpace X]

private theorem not_indecomposable [CompactSpace X] [ConnectedSpace X]
    [Nontrivial X] (hpath : ∀ x y : X, Joined x y) : ¬ IndecomposableSpace X := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨B, hb, hne, hbase⟩ := exists_countable_basis X
  let : Countable B := hb
  let K (b : B) := connectedComponentIn (b.val)ᶜ x
  have hc (b : B) : IsClosed (K b) := by
    by_cases hx : x ∈ b.valᶜ
    · rw [show K b = _ from connectedComponentIn_eq_image hx]
      exact (hbase.isOpen b.property).isClosed_compl.isClosedMap_subtypeVal _
        isClosed_connectedComponent
    · rw [show K b = ∅ from connectedComponentIn_eq_empty hx]
      exact isClosed_empty
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hcov : ⋃ b, K b = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨p⟩ := hpath x y
    have hp := h.not_surjective_of_locallyConnected p.continuous
    unfold Function.Surjective at hp
    push Not at hp
    obtain ⟨z, hz⟩ := hp
    obtain ⟨U, hu, _, hus⟩ := hbase.exists_subset_of_mem_open
      (show z ∈ (range p)ᶜ from fun ⟨t, e⟩ ↦ hz t e)
      (isCompact_range p.continuous).isClosed.isOpen_compl
    exact mem_iUnion.mpr ⟨⟨U, hu⟩, (isPreconnected_range p.continuous).subset_connectedComponentIn
      p.source_mem_range (show range p ⊆ Uᶜ from fun _ hy e ↦ hus e hy) p.target_mem_range⟩
  obtain ⟨b, hi⟩ := nonempty_interior_of_iUnion_of_closed hc hcov
  have hn : K b ≠ univ := by
    intro e
    have hem : b.val = ∅ := eq_empty_iff_forall_notMem.mpr fun y hy ↦
      connectedComponentIn_subset (b.val)ᶜ x (show y ∈ K b by rw [e]; trivial) hy
    exact hne (hem ▸ b.property)
  exact hi.ne_empty (h.interior_eq_empty (hc b).isCompact isPreconnected_connectedComponentIn hn)

private theorem split_connected (hX : IsDendroid X) {K : Set X} (hk : IsCompact K)
    (hc : IsConnected K) (hne : K.Nontrivial) :
    ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ A ∪ B = K ∧ A ≠ K ∧ B ≠ K ∧
      IsPreconnected (A ∩ B) := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let : ConnectedSpace K := isConnected_iff_connectedSpace.mp hc
  let : Nontrivial K := by
    obtain ⟨x, hx, y, hy, hxy⟩ := hne
    exact ⟨⟨⟨x, hx⟩, ⟨y, hy⟩, fun e ↦ hxy (congrArg Subtype.val e)⟩⟩
  have hpath (x y : K) : Joined x y := by
    by_cases he : x.val = y.val
    · rw [Subtype.ext he]
    obtain ⟨p, hp⟩ := hX.2.1.exists_arc x.val y.val he
    have hs := arc_subset (hereditary hX) hk hc hp
      (p.source.symm ▸ x.property) (p.target.symm ▸ y.property)
    exact ⟨⟨⟨fun t ↦ ⟨p t, hs (mem_range_self t)⟩, p.continuous.subtype_mk _⟩,
      Subtype.ext p.source, Subtype.ext p.target⟩⟩
  have h := not_indecomposable hpath
  unfold IndecomposableSpace at h
  push Not at h
  obtain ⟨A, B, ha, hpa, hb, hpb, hu, hna, hnb⟩ := h
  have hA := ha.image continuous_subtypeVal
  have hB := hb.image continuous_subtypeVal
  have hne' (U : Set K) (hn : U ≠ univ) : Subtype.val '' U ≠ K := by
    intro he
    apply hn
    apply eq_univ_of_forall
    intro x
    obtain ⟨y, hy, e⟩ := (show x.val ∈ Subtype.val '' U from he.symm ▸ x.property)
    exact (Subtype.ext e : y = x) ▸ hy
  exact ⟨_, _, hA.isClosed, hB.isClosed, by rw [← image_union, hu, image_univ, Subtype.range_val],
    hne' A hna, hne' B hnb, hereditary hX _ _ hA
      (hpa.image _ continuous_subtypeVal.continuousOn) hB
      (hpb.image _ continuous_subtypeVal.continuousOn)⟩

private theorem split_disconnected {K : Set X} (hk : IsClosed K) (hn : ¬ IsPreconnected K) :
    ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ A ∪ B = K ∧ A ≠ K ∧ B ≠ K ∧
      IsPreconnected (A ∩ B) := by
  rw [isPreconnected_closed_iff] at hn
  push Not at hn
  obtain ⟨U, V, hu, hv, hs, ⟨x, hx, hxu⟩, ⟨y, hy, hyv⟩, he⟩ := hn
  have he := not_nonempty_iff_eq_empty.mpr he
  refine ⟨K ∩ U, K ∩ V, hk.inter hu, hk.inter hv, ?_, ?_, ?_, ?_⟩
  · rw [← inter_union_distrib_left, inter_eq_self_of_subset_left hs]
  · intro e
    exact he ⟨y, hy, (show y ∈ K ∩ U from e.symm ▸ hy).2, hyv⟩
  · intro e
    exact he ⟨x, hx, hxu, (show x ∈ K ∩ V from e.symm ▸ hx).2⟩
  · apply Set.Subsingleton.isPreconnected
    exact fun _ h ↦ (he ⟨_, h.1.1, h.1.2, h.2.2⟩).elim

/-- Induction by gluing compact pieces along preconnected intersections, for
properties persistent under small enlargement of a closed subset. -/
theorem compact_induction (hX : IsDendroid X) (D : Set X) (hD : IsClosed D)
    (P : Set X → Prop) (hsmall : ∀ K ⊆ D, K.Subsingleton → P K)
    (hpaste : ∀ A B : Set X, A ⊆ D → B ⊆ D → IsClosed A → IsClosed B →
      IsPreconnected (A ∩ B) → P A → P B → P (A ∪ B))
    (hopen : ∀ K ⊆ D, P K → ∃ U, IsOpen U ∧ K ⊆ U ∧ ∀ A ⊆ U, A ⊆ D → P A) : P D := by
  let : CompactSpace X := hX.1.1.2.1
  by_contra hn
  let S := {K | K ⊆ D ∧ IsClosed K ∧ ¬ P K}
  have chain (C : Set (Set X)) (hc : C ⊆ S) (hch : IsChain (· ⊆ ·) C) (hne : C.Nonempty) :
      ∃ L ∈ S, ∀ K ∈ C, L ⊆ K := by
    obtain ⟨K, hk⟩ := hne
    have hs : ⋂₀ C ⊆ D := (sInter_subset_of_mem hk).trans (hc hk).1
    refine ⟨⋂₀ C, ⟨hs, isClosed_sInter (fun _ h ↦ (hc h).2.1), ?_⟩,
      fun _ h ↦ sInter_subset_of_mem h⟩
    intro h
    obtain ⟨U, hu, hsu, hall⟩ := hopen _ hs h
    let : Nonempty C := ⟨⟨K, hk⟩⟩
    let T (A : C) := A.val \ U
    have ht (A : C) : IsClosed (T A) := (hc A.property).2.1.sdiff hu
    have hd : Directed (· ⊇ ·) T := by
      intro A B
      rcases hch.total A.property B.property with e | e
      · exact ⟨A, Subset.rfl, fun _ hx ↦ ⟨e hx.1, hx.2⟩⟩
      · exact ⟨B, fun _ hx ↦ ⟨e hx.1, hx.2⟩, Subset.rfl⟩
    have hne (A : C) : (T A).Nonempty := by
      have hA := hc A.property
      exact not_subset.mp (fun e ↦ hA.2.2 (hall _ e hA.1))
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      T hd hne (fun A ↦ (ht A).isCompact) ht
    exact (mem_iInter.mp hx ⟨K, hk⟩).2
      (hsu (mem_sInter.mpr fun L hl ↦ (mem_iInter.mp hx ⟨L, hl⟩).1))
  obtain ⟨K, hkd, hmin⟩ := zorn_superset_nonempty S chain D ⟨Subset.rfl, hD, hn⟩
  have hk := hmin.1.2.1
  have hnt : K.Nontrivial := not_subsingleton_iff.mp (fun h ↦ hmin.1.2.2 (hsmall _ hkd h))
  obtain ⟨A, B, ha, hb, he, hna, hnb, hpre⟩ :
      ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ A ∪ B = K ∧ A ≠ K ∧ B ≠ K ∧
        IsPreconnected (A ∩ B) := by
    by_cases hc : IsPreconnected K
    · exact split_connected hX hk.isCompact ⟨hnt.nonempty, hc⟩ hnt
    exact split_disconnected hk hc
  have good (L : Set X) (hl : IsClosed L) (hs : L ⊆ K) (hne : L ≠ K) : P L := by
    by_contra hn'
    exact hne (hs.antisymm (hmin.2 (show L ∈ S from ⟨hs.trans hkd, hl, hn'⟩) hs))
  have hak : A ⊆ K := he ▸ subset_union_left
  have hbk : B ⊆ K := he ▸ subset_union_right
  exact hmin.1.2.2 (he ▸ hpaste A B (hak.trans hkd) (hbk.trans hkd) ha hb hpre
    (good A ha hak hna) (good B hb hbk hnb))

end TopologyByExample.OpenProblems.Solutions.TbeOp0058

end
end _Consolidated_001

-- Source: TbeOp0088/Selection.lean
section _Consolidated_002

/-!
# Continuous selections in a vertical strip

Over a hereditarily indecomposable continuum, every open neighborhood of a
connected compact set projecting onto the base contains the graph of a
continuous function. The order principle yields a downward cut in the closed
complement. A partition of unity then interpolates strictly between its sides.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.TierS.Op0088


open Vertical

private abbrev J := Icc (-1 : ℝ) 2

private def botJ : J := ⟨-1, by norm_num⟩
private def topJ : J := ⟨2, by norm_num⟩

variable {X P : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
    [ConnectedSpace X] [TopologicalSpace P] [T2Space P] [CompactSpace P] [ConnectedSpace P]

private def height (p : X × J) : ℝ := p.2.val

omit [T2Space X] [CompactSpace X] [ConnectedSpace X] in
private theorem height_continuous : Continuous (height (X := X)) :=
  continuous_subtypeVal.comp continuous_snd

private theorem exists_cut (hi : HasNestedSubcontinua X)
    {p : P → X} (cp : Continuous p) (sp : Surjective p)
    {k : P → ℝ} (ck : Continuous k) (hk : ∀ y, k y ∈ Icc 0 1)
    {S : Set (X × J)} (cs : IsClosed S)
    (hb : ∀ x, (x, botJ) ∈ S) (ht : ∀ x, (x, topJ) ∈ S)
    (hne : ∀ a ∈ S, ∀ y, a.1 = p y → height a ≠ k y) :
    ∃ C, Cut Prod.fst height S C ∧ (∀ x, (x, botJ) ∈ C) ∧ (∀ x, (x, topJ) ∉ C) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have aux : ∃ C, Cut Prod.fst height S C ∧ (x, botJ) ∈ C ∧ (x, topJ) ∉ C := by
    by_contra! hn
    have he : ∀ C, Cut Prod.fst height S C → ((x, botJ) ∈ C ↔ (x, topJ) ∈ C) :=
      fun C u ↦ ⟨hn C u, fun h ↦ u.down h (hb x) rfl (by change (-1 : ℝ) ≤ 2; norm_num)⟩
    obtain ⟨T, hts, st, h0, h1⟩ := exists_strong continuous_fst height_continuous
      cs (hb x) (ht x) he
    obtain ⟨y, hy⟩ := sp x
    have cK := st.c.isCompact.image continuous_fst
    have hK := st.image continuous_fst height_continuous ⟨_, h0⟩
    have sub : Prod.fst '' T ⊆ p '' univ := by rw [image_univ, sp.range_eq]; exact subset_univ _
    have hym : p y ∈ Prod.fst '' T := ⟨(x, botJ), h0, hy.symm⟩
    obtain ⟨V, _, cv, pv, hyv, ev⟩ := lift_through hi cp isClosed_univ isPreconnected_univ
      sub cK hK (mem_univ y) hym
    have hlt : height (x, botJ) < k y :=
      lt_of_lt_of_le (by change (-1 : ℝ) < 0; norm_num) (hk y).1
    have hlt' := st.order hi continuous_fst cp height_continuous ck cv pv ev.symm
      (fun a ha b _ ↦ hne a (hts ha) b) h0 hyv hy.symm hlt _ h1 y hyv hy.symm
    exact hlt'.not_ge ((hk y).2.trans (by change (1 : ℝ) ≤ 2; norm_num))
  obtain ⟨C, u, hc, hd⟩ := aux
  have side (j : J) (hj : ∀ y, (y, j) ∈ S) : (∀ y, (y, j) ∈ C) ∨ (∀ y, (y, j) ∉ C) := by
    let D := range (fun y : X ↦ (y, j))
    have cf : Continuous (fun y : X ↦ (y, j)) := continuous_id.prodMk continuous_const
    have cov : D ⊆ C ∪ S \ C := by
      rintro _ ⟨y, rfl⟩
      exact (em ((y, j) ∈ C)).imp_right (fun h ↦ ⟨hj y, h⟩)
    have dj : Disjoint C (S \ C) := disjoint_left.mpr fun _ h k ↦ k.2 h
    have or := (isPreconnected_iff_subset_of_fully_disjoint_closed (isCompact_range cf).isClosed).mp
      (isPreconnected_range cf) C _ u.c u.d cov dj
    exact or.imp (fun h y ↦ h (mem_range_self y)) (fun h y ↦ (h (mem_range_self y)).2)
  exact ⟨C, u, (side botJ hb).resolve_right fun h ↦ h x hc,
    (side topJ ht).resolve_left fun h ↦ hd (h x)⟩

omit [ConnectedSpace X] in
private theorem interpolate {C D : Set (X × J)} (cc : IsClosed C) (cd : IsClosed D)
    (hb : ∀ x, (x, botJ) ∈ C) (ht : ∀ x, (x, topJ) ∈ D)
    (hsep : ∀ a ∈ C, ∀ b ∈ D, a.1 = b.1 → height a < height b) :
    ∃ r : X → J, Continuous r ∧ ∀ x, (x, r x) ∉ C ∪ D := by
  let T : X → Set ℝ := fun x ↦ {t | (∀ a ∈ C, a.1 = x → height a < t) ∧
    (∀ b ∈ D, b.1 = x → t < height b)}
  have cv : ∀ x, Convex ℝ (T x) := by
    intro x a ha b hb u v hu hv huv
    exact ⟨fun z hz e ↦ convex_Ioi (𝕜 := ℝ) (height z) (ha.1 z hz e) (hb.1 z hz e) hu hv huv,
      fun z hz e ↦ convex_Iio (𝕜 := ℝ) (height z) (ha.2 z hz e) (hb.2 z hz e) hu hv huv⟩
  have ch : Continuous (height (X := X)) := height_continuous
  have loc (x : X) : ∃ t, ∀ᶠ y in 𝓝 x, t ∈ T y := by
    have cx := isClosed_singleton (x := x) |>.preimage (continuous_fst (Y := J))
    obtain ⟨a, ⟨ha, ax⟩, hm⟩ := (cc.inter cx).isCompact.exists_isMaxOn
      ⟨(x, botJ), hb x, rfl⟩ ch.continuousOn
    obtain ⟨b, ⟨hb, bx⟩, hn⟩ := (cd.inter cx).isCompact.exists_isMinOn
      ⟨(x, topJ), ht x, rfl⟩ ch.continuousOn
    change a.1 = x at ax
    change b.1 = x at bx
    obtain ⟨t, hl, hu⟩ := exists_between (hsep _ ha _ hb (ax.trans bx.symm))
    let L := Prod.fst '' (C ∩ {a | t ≤ height a})
    let U := Prod.fst '' (D ∩ {b | height b ≤ t})
    have cl : IsClosed L :=
      continuous_fst.isClosedMap _ (cc.inter (isClosed_le continuous_const ch))
    have cu : IsClosed U :=
      continuous_fst.isClosedMap _ (cd.inter (isClosed_le ch continuous_const))
    have xl : x ∉ L := by
      rintro ⟨z, ⟨hz, he⟩, ez⟩
      exact hl.not_ge (le_trans he (hm ⟨hz, ez⟩))
    have xu : x ∉ U := by
      rintro ⟨z, ⟨hz, he⟩, ez⟩
      exact hu.not_ge (le_trans (hn ⟨hz, ez⟩) he)
    refine ⟨t, ?_⟩
    filter_upwards [cl.isOpen_compl.mem_nhds xl, cu.isOpen_compl.mem_nhds xu] with y hyl hyu
    exact ⟨fun z hz ez ↦ lt_of_not_ge fun h ↦ hyl ⟨z, ⟨hz, h⟩, ez⟩,
      fun z hz ez ↦ lt_of_not_ge fun h ↦ hyu ⟨z, ⟨hz, h⟩, ez⟩⟩
  obtain ⟨r, hr⟩ := exists_continuous_forall_mem_convex_of_local_const cv loc
  let q : X → J := fun x ↦ ⟨r x, ((hr x).1 _ (hb x) rfl).le, ((hr x).2 _ (ht x) rfl).le⟩
  refine ⟨q, r.continuous.subtype_mk _, fun x hx ↦ ?_⟩
  exact hx.elim (fun h ↦ lt_irrefl (r x) ((hr x).1 _ h rfl))
    (fun h ↦ lt_irrefl (r x) ((hr x).2 _ h rfl))


/-- Given a map from a continuum onto a space with nested subcontinua, any open
neighborhood of the joint image of that map and an interval-valued function
contains the graph of a continuous selection. -/
theorem approximate_selection (hi : HasNestedSubcontinua X)
    {p : P → X} (cp : Continuous p) (sp : Surjective p)
    {k : P → unitInterval} (ck : Continuous k)
    {U : Set (X × unitInterval)} (hu : IsOpen U) (hm : ∀ y, (p y, k y) ∈ U) :
    ∃ r : X → unitInterval, Continuous r ∧ ∀ x, (x, r x) ∈ U := by
  let v : J → unitInterval := fun t ↦ projIcc 0 1 zero_le_one (t : ℝ)
  have cv : Continuous v := continuous_projIcc.comp continuous_subtypeVal
  let w : X × J → X × unitInterval := fun a ↦ (a.1, v a.2)
  have cw : Continuous w := continuous_fst.prodMk (cv.comp continuous_snd)
  let S := (w ⁻¹' U)ᶜ ∪ (Prod.snd ⁻¹' {botJ, topJ})
  have cs : IsClosed S :=
    (hu.preimage cw).isClosed_compl.union (
      ((finite_singleton topJ).insert botJ).isClosed.preimage continuous_snd)
  have hb (x : X) : (x, botJ) ∈ S := Or.inr (Or.inl rfl)
  have ht (x : X) : (x, topJ) ∈ S := Or.inr (Or.inr rfl)
  have hne (a : X × J) (ha : a ∈ S) (y : P) (e : a.1 = p y) :
      height a ≠ (k y).val := by
    intro he
    rcases ha with hn | (hb | ht)
    · have eq : w a = (p y, k y) := Prod.ext e (by
        change projIcc (0 : ℝ) 1 zero_le_one (height a) = k y
        rw [he, projIcc_val])
      exact hn (show w a ∈ U from eq.symm ▸ hm y)
    · have hx : height a = -1 := congrArg Subtype.val (show a.2 = botJ from hb)
      linarith [(k y).property.1]
    · have hx : height a = 2 := congrArg Subtype.val (show a.2 = topJ from ht)
      linarith [(k y).property.2]
  obtain ⟨C, u, h0, h1⟩ := exists_cut hi cp sp (continuous_subtypeVal.comp ck)
    (fun y ↦ (k y).property) cs hb ht hne
  obtain ⟨r, cr, hr⟩ := interpolate u.c u.d h0 (fun x ↦ ⟨ht x, h1 x⟩)
    (fun a ha b hb he ↦ lt_of_not_ge fun h ↦ hb.2 (u.down ha hb.1 he h))
  refine ⟨fun x ↦ v (r x), cv.comp cr, ?_⟩
  intro x
  by_contra hn
  have hs : (x, r x) ∈ S := Or.inl hn
  exact hr x ((em ((x, r x) ∈ C)).imp_right (fun h ↦ ⟨hs, h⟩))


section Chainable

variable {Y : Type} [MetricSpace Y] [CompactSpace Y] [ConnectedSpace Y]

private theorem small_fibers (hi : HasNestedSubcontinua Y)
    {Q : Type} [MetricSpace Q] (hq : IsChainableContinuum Q)
    {p : Q → Y} (cp : Continuous p) (sp : Surjective p)
    {ε : ℝ} (he : 0 < ε) :
    ∃ r : Y → unitInterval, Continuous r ∧ ∀ x y, r x = r y → dist x y < ε := by
  have : CompactSpace Q := hq.1.1.2.1
  have : ConnectedSpace Q := hq.1.1.2.2.1
  obtain ⟨δ, hd, ud⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous cp) (ε / 2) (half_pos he)
  obtain ⟨k, ck, sk, hk⟩ := hq.2 δ hd
  let F := {a : (Y × unitInterval) × Q | a.1.2 = k a.2} ∩
    {a | ε / 2 ≤ dist a.1.1 (p a.2)}
  have cF : IsClosed F :=
    (isClosed_eq (continuous_snd.comp continuous_fst) (ck.comp continuous_snd)).inter
      (isClosed_le continuous_const
        ((continuous_fst.comp continuous_fst).dist (cp.comp continuous_snd)))
  let U := (Prod.fst '' F)ᶜ
  have hu : IsOpen U := (continuous_fst.isClosedMap _ cF).isOpen_compl
  have hm (x : Q) : (p x, k x) ∈ U := by
    rintro ⟨⟨a, y⟩, ⟨he, hle⟩, e⟩
    change a = (p x, k x) at e
    subst a
    exact (ud (hk _ x y he rfl)).not_ge hle
  obtain ⟨r, cr, hr⟩ := approximate_selection hi cp sp ck hu hm
  have hclose (x : Y) (y : Q) (e : r x = k y) : dist x (p y) < ε / 2 :=
    lt_of_not_ge fun h ↦ hr x ⟨((x, r x), y), ⟨e, h⟩, rfl⟩
  refine ⟨r, cr, fun x y e ↦ ?_⟩
  obtain ⟨z, hz⟩ := sk (r x)
  have hx := hclose x z hz.symm
  have hy := hclose y z (hz.trans e).symm
  linarith [dist_triangle_right x y (p z)]

private theorem normalize {r : Y → unitInterval} (cr : Continuous r)
    {a b : Y} (hne : r a ≠ r b) :
    ∃ g : Y → unitInterval, Continuous g ∧ Surjective g ∧ ∀ x y, g x = g y → r x = r y := by
  let f : Y → ℝ := fun x ↦ (r x).val
  have cf : Continuous f := continuous_subtypeVal.comp cr
  obtain ⟨p, hp, hlo⟩ := isCompact_univ.exists_isMinOn ⟨a, mem_univ _⟩ cf.continuousOn
  obtain ⟨q, hq, hhi⟩ := isCompact_univ.exists_isMaxOn ⟨b, mem_univ _⟩ cf.continuousOn
  have hlt : f p < f q := by
    by_contra! h
    exact hne (Subtype.ext (le_antisymm ((hhi (mem_univ a)).trans
      (h.trans (hlo (mem_univ b)))) ((hhi (mem_univ b)).trans (h.trans (hlo (mem_univ a))))))
  have hd := sub_pos.mpr hlt
  let g : Y → unitInterval := fun x ↦ ⟨(f x - f p) / (f q - f p),
    div_nonneg (sub_nonneg.mpr (hlo (mem_univ x))) hd.le,
    (div_le_one hd).mpr (sub_le_sub (hhi (mem_univ x)) le_rfl)⟩
  have cg : Continuous g := ((cf.sub continuous_const).div_const _).subtype_mk _
  refine ⟨g, cg, ?_, ?_⟩
  · have gp : (g p).val = 0 := by simp only [sub_self, zero_div, g]
    have gq : (g q).val = 1 := by simp only [ne_eq, hd.ne', not_false_eq_true, div_self, g]
    intro t
    have ht : t.val ∈ Icc (g p).val (g q).val := by rw [gp, gq]; exact t.property
    obtain ⟨z, _, hz⟩ := isPreconnected_univ.intermediate_value hp hq
      (continuous_subtypeVal.comp cg).continuousOn ht
    exact ⟨z, Subtype.ext hz⟩
  · intro x y e
    have he : (f x - f p) / (f q - f p) = (f y - f p) / (f q - f p) :=
      congrArg Subtype.val e
    exact Subtype.ext (sub_left_inj.mp ((div_left_inj₀ hd.ne').mp he))

omit [CompactSpace Y] [ConnectedSpace Y] in
/-- A weakly chainable hereditarily indecomposable metric continuum is chainable. -/
theorem chainable (hi : IsHereditarilyIndecomposable Y) (hw : IsWeaklyChainableContinuum Y) :
    IsChainableContinuum Y := by
  have : CompactSpace Y := hi.1.2.1
  have : ConnectedSpace Y := hi.1.2.2.1
  have : Nontrivial Y := hi.1.1
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  obtain ⟨hm, Q, d, p, hq, cp, sp⟩ := hw
  refine ⟨hm, ?_⟩
  intro ε he
  obtain ⟨r, cr, hsmall⟩ := small_fibers (nested_of_hi hi) hq cp sp
    (lt_min he (dist_pos.mpr hab))
  have hn : r a ≠ r b := fun h ↦
    (hsmall a b h).not_ge (min_le_right _ _)
  obtain ⟨g, cg, sg, hg⟩ := normalize cr hn
  exact ⟨g, cg, sg, fun _ x y hx hy ↦ (hsmall x y (hg x y (hx.trans hy.symm))).trans_le
    (min_le_left _ _)⟩

end Chainable

end TopologyByExample.OpenProblems.TierS.Op0088

end
end _Consolidated_002

-- Source: TbeOp0710.lean
section _Consolidated_003

/-!
# TBE-OP-0710: path connected homogeneous continua are uniformly path connected

Problem TBE-OP-0710 (Prajs, in *Open Problems in Topology II*, Ch. 37, Question 4) asks whether
every path connected homogeneous metric continuum is uniformly path connected; Prajs's 2016
paper below attributes the question to D. P. Bellamy (*Short paths in homogeneous continua*,
Topology Appl. 26 (1987) 287–291, not read). The answer is yes:

* J. R. Prajs, *Uniformly path connected homogeneous continua*, Topology Proc. 48 (2016)
  299–308, Theorem 2.7 (read in full).

The proof is `UniformlyPathConnected.uniformlyPathConnected_of_homogeneous`; the module docstring
of `UniformlyPathConnected.Main` lists which steps follow the paper and which are the agents'
own replacements. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0710

/-- Every path connected homogeneous metric continuum is uniformly path connected. -/
theorem proved : Opit2Ch18To37.PrajsPathConnectedHomogeneousUniformlyPathConnected := by
  intro X _ hX hhom _
  obtain ⟨⟨hnt, hcpt, -, -⟩, -⟩ := hX
  have : Nonempty X := hnt.to_nonempty
  have : PathConnectedSpace X := ⟨inferInstance, PathPreconnectedSpace.joined⟩
  exact UniformlyPathConnected.uniformlyPathConnected_of_homogeneous hhom

end TopologyByExample.OpenProblems.Solutions.TbeOp0710

end
end _Consolidated_003

-- Source: TbeOp0932.lean
section _Consolidated_004

/-!
# TBE-OP-0932: a metric on the pseudo-arc for which diameter is a Whitney map

We disprove `Opit2Ch18To37.IllanesDiameterWhitneyMapImpliesArc`, Illanes's question (*Open
Problems in Topology II*, Chapter 32, Problem 1) whether the arc is the only continuum admitting
a metric for which the diameter map on the hyperspace `C(X)` of subcontinua is a Whitney map.

The pseudo-arc admits such a metric. Since it is hereditarily indecomposable, intersecting
subcontinua are nested. A Whitney size on it (`WhitneySize`) gives, for each intermediate level
`t`, a continuous decomposition `x ↦ q x` into the subcontinua of size `t` (`Levels`). The
compatible metrics dominating a fixed one, with the uniform distance, form a complete metric
space (`MetricCone`). Adding to such a metric a small multiple of the Hausdorff distance between
the pieces `q x`, `q y` makes diameters increase strictly from every subcontinuum inside one piece
to every subcontinuum meeting several pieces (`Perturb`). For each pair of rational levels the
metrics with strictly increasing diameter on the corresponding compact family of nested pairs
form an open dense set, and the Baire category theorem gives one metric in all of them
(`exists_strict_parameter`). The pseudo-arc is not an arc.

The argument works for any nondegenerate hereditarily indecomposable metric continuum with the
nested-subcontinua property; only the pseudo-arc is used. The question as printed was read only
through a summary of the page. No published source recording this answer was found. It is not
claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0932

private theorem realized_diameter {X Y : Type} [MetricSpace X] [MetricSpace Y]
    (d : MetricKernel X) (e : X ≃ₜ Y) (he : ∀ x y, dist (e x) (e y) = d.val (x, y))
    (K : NonemptyCompacts Y) :
    Metric.diam (K : Set Y) = kernelDiam d (K.map e.symm e.symm.continuous) := by
  let L := K.map e.symm e.symm.continuous
  have hs (x y : Y) : dist x y = d.val (e.symm x, e.symm y) := by
    simpa only [Homeomorph.apply_symm_apply] using he (e.symm x) (e.symm y)
  apply le_antisymm
  · apply Metric.diam_le_of_forall_dist_le_of_nonempty K.nonempty
    intro x hx y hy
    rw [hs]
    exact le_kernelDiam d L (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  · obtain ⟨x, ⟨a, ha, rfl⟩, y, ⟨b, hb, rfl⟩, h⟩ := kernelDiam_attained d L
    exact h.symm.trans_le ((hs a b).symm.trans_le (Metric.dist_le_diam_of_mem
      K.isCompact.isBounded ha hb))

/-- A compatible metric on the nondegenerate pseudo-arc has strictly increasing diameter on
each pair of properly nested subcontinua. The pseudo-arc is not homeomorphic to an arc. -/
theorem disproved : ¬ IllanesDiameterWhitneyMapImpliesArc := by
  obtain ⟨d, hd⟩ := exists_strict_parameter PseudoArcConstruction.hasNestedSubcontinua
    kernelDiam continuous_kernelDiam improve_kernel
  obtain ⟨Y, mY, e, he⟩ := kernel_realization d
  exact disproved_of_model e (kernelDiam d)
    (continuous_kernelDiam.comp (continuous_const.prodMk continuous_id))
    (realized_diameter d e he) hd

end TopologyByExample.OpenProblems.Solutions.TbeOp0932

end
end _Consolidated_004

-- Source: TbeOp0058/Selection.lean
section _Consolidated_005

/-!
# Selecting periodic intervals on a dendroid

The allowed real values at a point form translates of a short open interval
by multiples of a fixed period. Two selections on compact pieces can be
aligned by a single period shift on their connected overlap. An open
neighborhood of that overlap then permits interpolation by Urysohn's lemma.
The period is normalized to thirty for the three-set cover construction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

/-- The union of the integer translates of `(a,b)` with period thirty. -/
def Band (a b t : ℝ) : Prop :=
  ∃ n : ℤ, a + 30 * n < t ∧ t < b + 30 * n

variable {a b s t : ℝ}

/-- Adding a multiple of the period preserves a band. -/
theorem Band.shift (h : Band a b t) (k : ℤ) : Band a b (t + 30 * k) := by
  obtain ⟨n, hn, hn'⟩ := h
  exact ⟨n+k, by push_cast; linarith, by push_cast; linarith⟩

/-- Inclusion for intervals nested within one period. -/
theorem Band.mono {a' b' : ℝ} (h : Band a b t) (hl : a' ≤ a) (hr : b ≤ b') :
    Band a' b' t := by
  obtain ⟨n, hn, hn'⟩ := h
  exact ⟨n, by linarith, by linarith⟩

private theorem align (hw : b - a < 15) (hs : Band a b s) (ht : Band a b t) :
    ∃ k : ℤ, |s - (t + 30 * k)| < 15 := by
  obtain ⟨m, hm, hm'⟩ := hs
  obtain ⟨n, hn, hn'⟩ := ht
  refine ⟨m - n, ?_⟩
  push_cast
  rw [abs_lt]
  constructor <;> linarith

private theorem unique_shift {k l : ℤ} (hk : |s - (t + 30 * k)| < 15)
    (hl : |s - (t + 30 * l)| < 15) : k = l := by
  rw [abs_lt] at hk hl
  rcases lt_trichotomy k l with h | h | h
  · have h' : (k : ℝ) + 1 ≤ l := by exact_mod_cast h
    linarith
  · exact h
  · have h' : (l : ℝ) + 1 ≤ k := by exact_mod_cast h
    linarith

private theorem interpolate (hw : b - a < 15) (hs : Band a b s) (ht : Band a b t)
    (hne : |s - t| < 15) {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) :
    Band a b ((1 - u) * s + u * t) := by
  obtain ⟨m, hm, hm'⟩ := hs
  obtain ⟨n, hn, hn'⟩ := ht
  have he : m - n = 0 := unique_shift (s := s) (t := t)
    (by push_cast; rw [abs_lt]; constructor <;> linarith) (by simpa using hne)
  obtain rfl := sub_eq_zero.mp he
  have aux (x y : ℝ) (hx : x < s) (hy : x < t) (hs' : s < y) (ht' : t < y) :
      x < (1 - u) * s + u * t ∧ (1 - u) * s + u * t < y := by
    rcases le_total s t with h | h
    · constructor <;> nlinarith [hu.1, hu.2]
    · constructor <;> nlinarith [hu.1, hu.2]
  exact ⟨_, aux _ _ hm hn hm' hn'⟩

variable {X : Type} [MetricSpace X] {D : Set X} {R : X → ℝ → Prop}

/-- Membership of a continuous real map in a band is an open condition. -/
theorem open_band (a b : ℝ) {f : X → ℝ} (hf : Continuous f) : IsOpen {x | Band a b (f x)} := by
  rw [isOpen_iff_forall_mem_open]
  rintro x ⟨n, hn, hn'⟩
  exact ⟨f ⁻¹' Ioo (a + 30*n) (b + 30*n), fun _ hy ↦ ⟨n, hy⟩, isOpen_Ioo.preimage hf,
    hn, hn'⟩

private theorem common_shift {E : Set X} (he : IsPreconnected E) {f g : X → ℝ}
    (hf : Continuous f) (hg : Continuous g)
    (h : ∀ x ∈ E, ∃ k : ℤ, |f x - (g x + 30 * k)| < 15) :
    ∃ k : ℤ, ∀ x ∈ E, |f x - (g x + 30 * k)| < 15 := by
  rcases E.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨0, by simp⟩
  obtain ⟨k, hk⟩ := h x hx
  let U (n : ℤ) := {y | |f y - (g y + 30 * n)| < 15}
  have hu (n : ℤ) : IsOpen (U n) :=
    isOpen_lt (hf.sub (hg.add continuous_const)).abs continuous_const
  let W := ⋃ n ∈ ({k} : Set ℤ)ᶜ, U n
  have hd : Disjoint (U k) W := by
    apply disjoint_left.mpr
    intro y hy hyw
    obtain ⟨n, hn, he'⟩ := mem_iUnion₂.mp hyw
    exact hn (unique_shift he' hy)
  have hs : E ⊆ U k ∪ W := by
    intro y hy
    obtain ⟨n, hn⟩ := h y hy
    by_cases e : n = k
    · exact .inl (e ▸ hn)
    · exact .inr (mem_iUnion₂.mpr ⟨n, e, hn⟩)
  have hsub := he.subset_left_of_subset_union (hu k)
    (isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ hu n) hd hs ⟨x, hx, hk⟩
  exact ⟨k, fun _ hy ↦ hsub hy⟩

/-- Every open constraint on a closed subset of a dendroid whose allowed values
are copies of one nonempty interval of width less than half the period admits a
continuous selection on that subset, defined on the whole ambient space. -/
theorem periodic_selection (hX : IsDendroid X) (hD : IsClosed D)
    (hopen : ∀ f : X → ℝ, Continuous f → IsOpen {x | R x (f x)})
    (hspec : ∀ x ∈ D, ∃ a b : ℝ, a < b ∧ b - a < 15 ∧ ∀ t, R x t ↔ Band a b t) :
    ∃ f : X → ℝ, Continuous f ∧ ∀ x ∈ D, R x (f x) := by
  let P (K : Set X) := ∃ f : X → ℝ, Continuous f ∧ ∀ x ∈ K, R x (f x)
  apply compact_induction hX D hD P
  · intro K hs hk
    rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact ⟨fun _ ↦ 0, continuous_const, by simp⟩
    obtain ⟨a, b, hab, _, he⟩ := hspec x (hs hx)
    refine ⟨fun _ ↦ (a+b)/2, continuous_const, ?_⟩
    intro y hy
    rw [hk hy hx]
    exact (he _).mpr ⟨0, by norm_num; linarith, by norm_num; linarith⟩
  · rintro A B ha hb hA hB hc ⟨f, hf, hfa⟩ ⟨g, hg, hgb⟩
    obtain ⟨k, hk⟩ := common_shift hc hf hg (by
      intro x hx
      obtain ⟨a, b, _, hw, he⟩ := hspec x (ha hx.1)
      exact align hw ((he _).mp (hfa x hx.1)) ((he _).mp (hgb x hx.2)))
    let w := fun x ↦ g x + 30 * (k : ℝ)
    have hw : Continuous w := hg.add continuous_const
    have hwb : ∀ x ∈ B, R x (w x) := by
      intro x hx
      obtain ⟨a, b, _, _, he⟩ := hspec x (hb hx)
      exact (he _).mpr (((he _).mp (hgb x hx)).shift k)
    let U := {x | R x (f x)} ∩ {x | R x (w x)} ∩ {x | |f x - w x| < 15}
    have hu : IsOpen U := ((hopen _ hf).inter (hopen _ hw)).inter
      (isOpen_lt (hf.sub hw).abs continuous_const)
    have hd : Disjoint (A \ U) (B \ U) := disjoint_left.mpr fun x h₁ h₂ ↦
      h₁.2 ⟨⟨hfa x h₁.1, hwb x h₂.1⟩, hk x ⟨h₁.1, h₂.1⟩⟩
    obtain ⟨u, hu₀, hu₁, hub⟩ := exists_continuous_zero_one_of_isClosed
      (hA.sdiff hu) (hB.sdiff hu) hd
    refine ⟨fun x ↦ (1 - u x) * f x + u x * w x,
      ((continuous_const.sub u.continuous).mul hf).add (u.continuous.mul hw), ?_⟩
    intro x hx
    by_cases hxu : x ∈ U
    · obtain ⟨a, b, _, hw', he⟩ := hspec x (union_subset ha hb hx)
      exact (he _).mpr (interpolate hw' ((he _).mp hxu.1.1)
        ((he _).mp hxu.1.2) hxu.2 (hub x))
    rcases hx with hx | hx
    · simpa only [show u x = 0 from hu₀ ⟨hx, hxu⟩, sub_zero, one_mul, zero_mul, add_zero]
        using hfa x hx
    · simpa only [show u x = 1 from hu₁ ⟨hx, hxu⟩, sub_self, zero_mul, one_mul, zero_add]
        using hwb x hx
  · rintro K _ ⟨f, hf, h⟩
    exact ⟨_, hopen f hf, fun x hx ↦ h x hx, fun _ hs _ ↦ ⟨f, hf, fun _ hx ↦ hs hx⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0058

end
end _Consolidated_005

-- Source: TbeOp0058/Components.lean
section _Consolidated_006

/-!
# Component graphs and covers with cores

The vertices are the connected components of the disjoint union of the closed
sets in the cover. A finite retraction groups vertices of the same color into
closed sets with compatible connected cores.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

variable {X ι : Type} [MetricSpace X] (F : ι → Set X)

/-- Disjoint union of the covering sets. -/
abbrev Pieces := Σ i, ↥(F i)

/-- Vertices of the compact component graph. -/
abbrev Vertices := ConnectedComponents (Pieces F)

/-- Projection forgetting which member of the cover holds the point. -/
def point (a : Pieces F) : X := a.2.val

/-- Continuity of the projection from the disjoint union. -/
theorem continuous_point : Continuous (point F) :=
  continuous_sigma_iff.mpr fun _ ↦ continuous_subtypeVal

/-- The subcontinuum of the original space represented by a vertex. -/
def piece (v : Vertices F) : Set X := point F '' (ConnectedComponents.mk ⁻¹' {v})

/-- Each vertex represents a connected set. -/
theorem connected_piece (v : Vertices F) : IsConnected (piece F v) := by
  obtain ⟨a, rfl⟩ := ConnectedComponents.surjective_coe v
  rw [piece, connectedComponents_preimage_singleton]
  exact isConnected_connectedComponent.image _ (continuous_point F).continuousOn

/-- Incidence relation with the diagonal included. -/
def touch (v w : Vertices F) : Prop := (piece F v ∩ piece F w).Nonempty

/-- The cover index is constant on each component and varies locally constantly. -/
theorem exists_colors : ∃ c : Vertices F → ι, IsLocallyConstant c ∧
    ∀ a : Pieces F, c (ConnectedComponents.mk a) = a.1 := by
  let : TopologicalSpace ι := ⊥
  let : DiscreteTopology ι := ⟨rfl⟩
  have hc : Continuous (fun a : Pieces F ↦ a.1) :=
    continuous_sigma_iff.mpr fun _ ↦ continuous_const
  exact ⟨hc.connectedComponentsLift, (IsLocallyConstant.iff_continuous _).mpr
    hc.connectedComponentsLift_continuous, fun _ ↦ rfl⟩

variable [Finite ι] [CompactSpace X]

/-- Each vertex represents a compact set. -/
theorem compact_piece (hF : ∀ i, IsClosed (F i)) (v : Vertices F) :
    IsCompact (piece F v) := by
  let : ∀ i, CompactSpace ↥(F i) := fun i ↦ isCompact_iff_compactSpace.mp (hF i).isCompact
  exact (isClosed_singleton.preimage ConnectedComponents.continuous_coe).isCompact.image
    (continuous_point F)

/-- The specified relation is the adjacency relation of a rooted graph with the
geometric properties used in the finite retraction theorem. -/
def HasTreeStructure {V : Type} [TopologicalSpace V] (R : V → V → Prop) : Prop :=
  ∃ G : RootedGraph V, G.adj = R ∧ Nonempty G.Geometry

/-- A component graph with the required geometry yields a finite cover with cores
of the same mesh. -/
theorem cores_of_components {δ : ℝ} (hF : ∀ i, IsClosed (F i))
    (hcov : ∀ x, ∃ i, x ∈ F i)
    (hmesh : ∀ i, ∀ x ∈ F i, ∀ y ∈ F i, dist x y < δ)
    (ht : HasTreeStructure (touch F)) :
    ∃ (κ : Type) (_ : Finite κ) (P D : κ → Set X), CoreCover P D δ := by
  let : ∀ i, CompactSpace ↥(F i) := fun i ↦ isCompact_iff_compactSpace.mp (hF i).isCompact
  obtain ⟨c, hc, hcolor⟩ := exists_colors F
  obtain ⟨G, hg, ⟨g⟩⟩ := ht
  have hd : G.Down {G.root} := by
    rintro x y (rfl : x = G.root) hy
    exact G.minimal y hy
  obtain ⟨f, hf, he⟩ :=
    RootedGraph.exists_retraction g hc (finite_singleton _) hd (mem_singleton _)
  let κ := range f
  let : Finite κ := hf.lc.range_finite
  let q : Pieces F → Vertices F := ConnectedComponents.mk
  let P (i : κ) := point F '' {a : Pieces F | f (q a) = i.val}
  let D (i : κ) := piece F i.val
  have hsub (i : κ) : P i ⊆ F (c i.val) := by
    rintro _ ⟨a, ha, rfl⟩
    rw [← show f (q a) = i.val from ha, hf.color _ (mem_univ _), hcolor a]
    exact a.2.property
  refine ⟨κ, inferInstance, P, D, ?_, ?_, ?_, fun i ↦ compact_piece F hF i.val,
    fun i ↦ connected_piece F i.val, ?_, ?_⟩
  · intro i
    have hp : IsClosed {a : Pieces F | f (q a) = i.val} :=
      (hf.lc.comp_continuous ConnectedComponents.continuous_coe).isClosed_fiber _
    exact (hp.isCompact.image (continuous_point F)).isClosed
  · intro x
    obtain ⟨i, hi⟩ := hcov x
    let a : Pieces F := ⟨i, x, hi⟩
    exact ⟨⟨f (q a), mem_range_self _⟩, a, rfl, rfl⟩
  · exact fun i x hx y hy ↦ hmesh _ x (hsub i hx) y (hsub i hy)
  · rintro ⟨_, v, rfl⟩ _ ⟨a, ha, rfl⟩
    refine ⟨a, ?_, rfl⟩
    change f (q a) = f v
    rw [show q a = f v from ha, he]
  · rintro i j ⟨x, ⟨a, ha, ea⟩, b, hb, eb⟩
    have e : touch F (q a) (q b) := ⟨x, ⟨a, rfl, ea⟩, b, rfl, eb⟩
    have h := hf.edge (q a) (mem_univ _) (q b) (mem_univ _)
    rw [hg, show f (q a) = i.val from ha, show f (q b) = j.val from hb] at h
    exact h e

end TopologyByExample.OpenProblems.Solutions.TbeOp0058

end
end _Consolidated_006

-- Source: TbeOp0088.lean
section _Consolidated_007

/-!
# Weakly chainable hereditarily indecomposable continua

For Lewis's question, a vertical selection argument transfers arbitrarily fine
interval maps to the image. The resulting chainability gives the identification
with the pseudo-arc by Bing's chain argument.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.TierS.Op0088

open Opit2Ch18To37

/-- A weakly chainable hereditarily indecomposable continuum is homeomorphic to
the pseudo-arc. -/
theorem lewis : LewisHereditarilyIndecomposableWeaklyChainableIsPseudoArc := by
  intro X _ hi hw
  have : TopologicalSpace.MetrizableSpace X := hw.1.2
  let _ := TopologicalSpace.metrizableSpaceMetric X
  exact bing hi (chainable hi hw)

end TopologyByExample.OpenProblems.TierS.Op0088

end
end _Consolidated_007

-- Source: TbeOp2900.lean
section _Consolidated_008

/-!
# An open diameter map on every sphere of dimension at least two

Problem TBE-OP-2900 (W. J. Charatonik and A. Samulewicz; A. Illanes, *Hyperspaces of
continua*, Open Problems in Topology II, Ch. 32, Problem 3) asks whether, for every `n ≥ 2`, the
sphere `Sⁿ` admits a compatible metric for which the diameter map from the hyperspace of nonempty
closed sets onto `[0, diam Sⁿ]` is open. It does. The metrics are built by repeated suspension
inside a sup-metric cube, with the suspension of a model `X` embedded by the coordinates
`t ± λ min(t, 1 - t) xⱼ` for a small weight `λ` chosen at each stage. By induction on the
dimension, every finite configuration of diameter `D` can be moved, each point by at most `C h`,
to one of diameter at most `D - h`; every submaximal configuration can be enlarged by moving
points apart in height. Approximating a closed set by a finite net, these two perturbations show
that diameter takes all nearby values on every connected neighbourhood in the hyperspace.

This settles the case of spheres asked about in the catalogue statement; the question for more
general suspensions is not addressed.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

private noncomputable def weight (C : ℝ) := 1 / (128 * (C + 1))

private theorem weight_spec {C : ℝ} (h : 0 ≤ C) :
    0 < weight C ∧ weight C < 1 ∧ weight C * (C + 1) ≤ 1 / 128 := by
  dsimp only [weight]
  have hp : 0 < 128 * (C + 1) := by positivity
  refine ⟨by positivity, (div_lt_one hp).2 (by linarith), ?_⟩
  rw [div_mul_eq_mul_div, div_le_div_iff₀ hp (by norm_num)]
  linarith

private theorem model_exists (n : ℕ) :
    ∃ (J : Type) (_ : Fintype J) (_ : Nonempty J) (S : Set (J → ℝ)) (C : ℝ),
      0 ≤ C ∧ BoundedCoords S ∧ Shrinks S C ∧ Nonempty (S ≃ₜ OnePoint (Fin (n + 1) → ℝ)) := by
  induction n with
  | zero =>
    have hb : BoundedCoords base := by
      intro x hx j
      cases j
      rcases hx with h | h <;> simp [h]
    exact ⟨Bool × Unit, inferInstance, inferInstance, susp circleWeight base, 257, by norm_num,
      bounded_susp hb (by norm_num [circleWeight]) (by norm_num [circleWeight]), circle_shrinks,
      ⟨suspHomeo (by norm_num [circleWeight]) baseHomeo⟩⟩
  | succ n ih =>
    obtain ⟨J, _, _, S, C, hC, hb, hg, ⟨e⟩⟩ := ih
    obtain ⟨hl, hl', hs⟩ := weight_spec hC
    refine ⟨Bool × J, inferInstance, inferInstance, susp (weight C) S, _, ?_,
      bounded_susp hb hl.le hl'.le, shrinks_susp hC hb hg hl hs, ⟨suspHomeo hl e⟩⟩
    dsimp only [motionBound]
    positivity

/-- Every sphere of dimension at least two admits a compatible metric whose diameter map on
the hyperspace of nonempty closed subsets is open. -/
theorem proved : Opit2Ch18To37.CharatonikSamulewiczSphereOpenDiameterMap := by
  intro n hn
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
  obtain ⟨J, _, _, S, C, hC, hb, hg, ⟨e⟩⟩ := model_exists k
  obtain ⟨hl, hl', hs⟩ := weight_spec hC
  let E := suspHomeo hl e
  have := sphereConnected (k + 1)
  have := sphereLocallyConnected ((k + 1) + 1)
  have := E.symm.compactSpace
  have := E.symm.surjective.connectedSpace E.symm.continuous
  have := E.isOpenEmbedding.locallyConnectedSpace
  rw [show 2 + k = k + 1 + 1 by omega]
  exact ⟨susp (weight C) S, inferInstance, ⟨E⟩, open_diameter_susp hl hl' hb
    (shrinks_susp hC hb hg hl hs)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2900

end
end _Consolidated_008

-- Source: TbeOp0939.lean
section _Consolidated_009

/-!
# TBE-OP-0939: path connected homogeneous continua are weakly chainable

Problem TBE-OP-0939 (J. R. Prajs, in *Open Problems in Topology II*, Ch. 37, Question 5) asks
whether every path connected homogeneous metric continuum is weakly chainable, that is, a
continuous image of a chainable continuum. The answer is yes:

* J. R. Prajs, *Pseudo-path connected homogeneous continua*, Adv. Math. 273 (2015) 271–286 (not
  read); the result is attributed to this paper in J. R. Prajs, *Uniformly path connected
  homogeneous continua*, Topology Proc. 48 (2016) 299–308 (read in full).

The chapter notes that uniformly path connected continua are weakly chainable, so that a positive
answer to its Question 4 (Prajs 2016, Theorem 2.7, formalized as
`UniformlyPathConnected.uniformlyPathConnected_of_homogeneous`) gives one to Question 5. The proof
here does not follow the 2015 paper. It takes the compact family of pairs of paths built in the
proof of the 2016 theorem and maps the bucket handle (a chainable continuum) onto the space
(`UniformlyPathConnected.exists_surjective_of_homogeneous`); that step is the agents' own argument.
Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0939

open UniformlyPathConnected

/-- Every path connected homogeneous metric continuum is weakly chainable. -/
theorem proved : Opit2Ch18To37.PrajsPathConnectedHomogeneousWeaklyChainable := by
  intro X _ hX hhom _
  obtain ⟨⟨hnt, hcpt, -, -⟩, hmet⟩ := id hX
  let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  have : Nonempty X := hnt.to_nonempty
  have : PathConnectedSpace X := ⟨inferInstance, PathPreconnectedSpace.joined⟩
  obtain ⟨f, hf, hfs⟩ := exists_surjective_of_homogeneous hhom
  exact ⟨hX, BucketHandle.Space, bucketHandleMetric, f, bucketHandle_chainable, hf, hfs⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0939

end
end _Consolidated_009

-- Source: TbeOp0058/Triple.lean
section _Consolidated_010

/-!
# Removing triple intersections

Place three overlapping arcs evenly around a circle, represented by periodic
bands in the real line. To shrink an open triple covering a closed set, select
values on the part where at most two choices are available. Tight bands around
the corresponding centers and the intervening arcs express these constraints.
The selection extends over the remainder where all three choices are available.
Pulling back the three larger bands gives the desired shrinking.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

variable {X : Type} [MetricSpace X] {U V W Z : Set X}

private def Allowed (U V W : Set X) (x : X) (t : ℝ) : Prop :=
  (x ∈ U ∧ Band (-1) 1 t) ∨ (x ∈ V ∧ Band 9 11 t) ∨ (x ∈ W ∧ Band 19 21 t) ∨
  (x ∈ U ∧ x ∈ V ∧ Band (-1) 11 t) ∨ (x ∈ V ∧ x ∈ W ∧ Band 9 21 t) ∨
  (x ∈ W ∧ x ∈ U ∧ Band 19 31 t)

private theorem open_allowed (hu : IsOpen U) (hv : IsOpen V) (hw : IsOpen W)
    (f : X → ℝ) (hf : Continuous f) : IsOpen {x | Allowed U V W x (f x)} :=
  (hu.inter (open_band (-1) 1 hf)).union <|
    (hv.inter (open_band 9 11 hf)).union <|
    (hw.inter (open_band 19 21 hf)).union <|
    (hu.inter (hv.inter (open_band (-1) 11 hf))).union <|
    (hv.inter (hw.inter (open_band 9 21 hf))).union <|
    hw.inter (hu.inter (open_band 19 31 hf))

omit [MetricSpace X] in
private theorem allowed_spec {x : X} (hx : x ∈ U ∪ V ∪ W) (ht : x ∉ U ∩ V ∩ W) :
    ∃ a b : ℝ, a < b ∧ b - a < 15 ∧ ∀ t, Allowed U V W x t ↔ Band a b t := by
  by_cases hu : x ∈ U <;> by_cases hv : x ∈ V <;> by_cases hw : x ∈ W
  · exact (ht ⟨⟨hu, hv⟩, hw⟩).elim
  · refine ⟨-1, 11, by norm_num, by norm_num, fun t ↦ ?_⟩
    simp only [Allowed, hu, hv, hw, true_and, false_and, false_or, or_false]
    exact ⟨fun h ↦ h.elim (fun h ↦ h.mono le_rfl (by norm_num))
      (fun h ↦ h.elim (fun h ↦ h.mono (by norm_num) le_rfl) id), fun h ↦ .inr (.inr h)⟩
  · refine ⟨19, 31, by norm_num, by norm_num, fun t ↦ ?_⟩
    simp only [Allowed, hu, hv, hw, true_and, false_and, false_or]
    refine ⟨?_, fun h ↦ .inr (.inr h)⟩
    rintro (⟨n, hn, hn'⟩ | h | h)
    · exact ⟨n - 1, by push_cast; linarith, by push_cast; linarith⟩
    · exact h.mono le_rfl (by norm_num)
    · exact h
  · exact ⟨-1, 1, by norm_num, by norm_num, by simp [Allowed, hu, hv, hw]⟩
  · refine ⟨9, 21, by norm_num, by norm_num, fun t ↦ ?_⟩
    simp only [Allowed, hu, hv, hw, true_and, false_and, false_or, or_false]
    exact ⟨fun h ↦ h.elim (fun h ↦ h.mono le_rfl (by norm_num))
      (fun h ↦ h.elim (fun h ↦ h.mono (by norm_num) le_rfl) id), fun h ↦ .inr (.inr h)⟩
  · exact ⟨9, 11, by norm_num, by norm_num, by simp [Allowed, hu, hv, hw]⟩
  · exact ⟨19, 21, by norm_num, by norm_num, by simp [Allowed, hu, hv, hw]⟩
  · simp only [mem_union, hu, hv, or_self, hw] at hx

private theorem band_cover (t : ℝ) : Band (-6) 6 t ∨ Band 4 16 t ∨ Band 14 26 t := by
  let n := ⌊(t + 5) / 30⌋
  have hlo : (n : ℝ) ≤ (t + 5) / 30 := Int.floor_le _
  have hhi : (t + 5) / 30 < n + 1 := Int.lt_floor_add_one _
  by_cases ht : t < 6 + 30 * n
  · exact .inl ⟨n, by linarith, ht⟩
  by_cases ht' : t < 16 + 30 * n
  · exact .inr (.inl ⟨n, by linarith, ht'⟩)
  exact .inr (.inr ⟨n, by linarith, by linarith⟩)

private theorem band_order {t : ℝ} (hu : Band (-6) 6 t) (hv : Band 4 16 t)
    (hw : Band 14 26 t) : False := by
  obtain ⟨i, hi, hi'⟩ := hu
  obtain ⟨j, hj, hj'⟩ := hv
  obtain ⟨k, hk, hk'⟩ := hw
  have hij : i = j := by
    rcases lt_trichotomy i j with h | h | h
    · have : (i : ℝ) + 1 ≤ j := by exact_mod_cast h
      linarith
    · exact h
    · have : (j : ℝ) + 1 ≤ i := by exact_mod_cast h
      linarith
  subst j
  rcases lt_trichotomy i k with h | h | h
  · have : (i : ℝ) + 1 ≤ k := by exact_mod_cast h
    linarith
  · subst k
    linarith
  · have : (k : ℝ) + 1 ≤ i := by exact_mod_cast h
    linarith

omit [MetricSpace X] in
private theorem allowed_cover {x : X} {t : ℝ} (h : Allowed U V W x t) :
    (x ∈ U ∧ Band (-6) 6 t) ∨ (x ∈ V ∧ Band 4 16 t) ∨ (x ∈ W ∧ Band 14 26 t) := by
  rcases h with ⟨hu, h⟩ | ⟨hv, h⟩ | ⟨hw, h⟩ | ⟨hu, hv, n, hn, hn'⟩ |
    ⟨hv, hw, n, hn, hn'⟩ | ⟨hw, hu, n, hn, hn'⟩
  · exact .inl ⟨hu, h.mono (by norm_num) (by norm_num)⟩
  · exact .inr (.inl ⟨hv, h.mono (by norm_num) (by norm_num)⟩)
  · exact .inr (.inr ⟨hw, h.mono (by norm_num) (by norm_num)⟩)
  · by_cases ht : t < 6 + 30 * n
    · exact .inl ⟨hu, n, by linarith, ht⟩
    exact .inr (.inl ⟨hv, n, by linarith, by linarith⟩)
  · by_cases ht : t < 16 + 30 * n
    · exact .inr (.inl ⟨hv, n, by linarith, ht⟩)
    exact .inr (.inr ⟨hw, n, by linarith, by linarith⟩)
  · by_cases ht : t < 26 + 30 * n
    · exact .inr (.inr ⟨hw, n, by linarith, ht⟩)
    exact .inl ⟨hu, n + 1, by push_cast; linarith, by push_cast; linarith⟩

/-- A triple of open sets covering a closed subset of a dendroid can be
shrunk to an open triple still covering that subset and meeting nowhere. -/
theorem shrink_triple (hX : IsDendroid X) (hu : IsOpen U) (hv : IsOpen V)
    (hw : IsOpen W) (hz : IsClosed Z) (hcov : Z ⊆ U ∪ V ∪ W) :
    ∃ A B C : Set X, IsOpen A ∧ IsOpen B ∧ IsOpen C ∧ A ⊆ U ∧ B ⊆ V ∧ C ⊆ W ∧
      Z ⊆ A ∪ B ∪ C ∧ ∀ x ∈ A, x ∈ B → x ∉ C := by
  obtain ⟨f, hf, hs⟩ := periodic_selection hX (hz.sdiff ((hu.inter hv).inter hw))
    (open_allowed hu hv hw) (fun _ hx ↦ allowed_spec (hcov hx.1) hx.2)
  refine ⟨_, _, _, hu.inter (open_band (-6) 6 hf), hv.inter (open_band 4 16 hf),
    hw.inter (open_band 14 26 hf), inter_subset_left, inter_subset_left, inter_subset_left,
    ?_, fun x ha hb hc ↦ band_order ha.2 hb.2 hc.2⟩
  intro x hx
  rw [union_assoc]
  by_cases ht : x ∈ U ∩ V ∩ W
  · rcases band_cover (f x) with h | h | h
    · exact .inl ⟨ht.1.1, h⟩
    · exact .inr (.inl ⟨ht.1.2, h⟩)
    · exact .inr (.inr ⟨ht.2, h⟩)
  exact allowed_cover (hs x ⟨hx, ht⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0058

end
end _Consolidated_010

-- Source: TbeOp0058/Family.lean
section _Consolidated_011

/-!
# Contact graphs of compact families of subcontinua

The family has multiplicity at most two. Along a given member, an intersecting
subcontinuum covered by other members meets only one of them. This gives a
direct comparison of connected intersections in the space and in the graph.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace unitInterval
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

variable {X V : Type} [MetricSpace X] [TopologicalSpace V]

/-- A compact family of subcontinua of multiplicity at most two, with finite
subcovers of every arc. -/
structure Family (X V : Type) [MetricSpace X] [TopologicalSpace V] where
  /-- Subcontinuum assigned to a vertex. -/
  D : V → Set X
  /-- The incidence relation is closed. -/
  closed : IsClosed {p : V × X | p.2 ∈ D p.1}
  /-- Each member is connected and nonempty. -/
  conn : ∀ v, IsConnected (D v)
  /-- No point belongs to three distinct members. -/
  order : ∀ x v w u, x ∈ D v → x ∈ D w → x ∈ D u → v ≠ w → v ≠ u → w = u
  /-- Every arc admits a finite subcover. -/
  arcs : ∀ p : I → X, Continuous p → ∃ A : Set V, A.Finite ∧ range p ⊆ ⋃ v ∈ A, D v

namespace Family

variable (d : Family X V)

/-- Union of the subcontinua indexed by a vertex set. -/
def body (A : Set V) := ⋃ v ∈ A, d.D v

/-- Vertices restricted to `A` whose subcontinua meet `K`. -/
def hits (A : Set V) (K : Set X) := {v | v ∈ A ∧ (d.D v ∩ K).Nonempty}

/-- Contact graph rooted at `o`; ancestors cannot be omitted from a finite connected
vertex set joining a vertex to the root. -/
def required (o y x : V) : Prop :=
  ∀ A : Set V, A.Finite → IsConnected (d.body A) → o ∈ A → x ∈ A → y ∈ A

variable {d} {A B : Set V} {K : Set X} {v w : V} {x : X}

/-- Membership in a union of subcontinua. -/
theorem mem : x ∈ d.body A ↔ ∃ z ∈ A, x ∈ d.D z := by
  simp only [body, mem_iUnion, exists_prop]

/-- Each member is contained in the union. -/
theorem subset (hv : v ∈ A) : d.D v ⊆ d.body A := fun _ hx ↦ mem.mpr ⟨v, hv, hx⟩

/-- Monotonicity of the union. -/
theorem mono (h : A ⊆ B) : d.body A ⊆ d.body B := by
  intro x hx
  obtain ⟨u, hu, hux⟩ := mem.mp hx
  exact mem.mpr ⟨u, h hu, hux⟩

/-- Unions commute with the operation of taking the represented subset. -/
theorem union (d : Family X V) (A B : Set V) : d.body (A ∪ B) = d.body A ∪ d.body B :=
  biUnion_union _ _ _

/-- The union represented by a singleton is its assigned member. -/
theorem singleton (d : Family X V) (v : V) : d.body {v} = d.D v := by simp only [body,
    mem_singleton_iff, iUnion_iUnion_eq_left]

variable [CompactSpace X] [CompactSpace V] [T2Space V]

omit [T2Space V] in
/-- A closed set of vertices represents a compact subset. -/
theorem compact (d : Family X V) (h : IsClosed A) : IsCompact (d.body A) := by
  let U := {p : V × X | p.2 ∈ d.D p.1}
  have he : d.body A = Prod.snd '' (U ∩ Prod.fst ⁻¹' A) := by
    ext z
    rw [mem]
    constructor
    · rintro ⟨u, hu, hz⟩
      exact ⟨(u, z), ⟨hz, hu⟩, rfl⟩
    · rintro ⟨p, ⟨hu, hp⟩, rfl⟩
      exact ⟨p.1, hp, hu⟩
  rw [he]
  exact (d.closed.inter (h.preimage continuous_fst)).isCompact.image continuous_snd

/-- Every member is compact. -/
theorem compact_member (d : Family X V) (u : V) : IsCompact (d.D u) := by
  rw [← d.singleton]
  exact d.compact isClosed_singleton

/-- The vertices in a closed set meeting a compact set form a closed set. -/
theorem closed_hits (d : Family X V) (ha : IsClosed A) (hk : IsClosed K) :
    IsClosed (d.hits A K) := by
  let U := {p : V × X | p.2 ∈ d.D p.1}
  have he : d.hits A K = Prod.fst '' (U ∩ (A ×ˢ K)) := by
    ext u
    constructor
    · rintro ⟨hu, z, hzu, hzk⟩
      exact ⟨(u, z), ⟨hzu, hu, hzk⟩, rfl⟩
    · rintro ⟨p, ⟨h, h'⟩, rfl⟩
      exact ⟨h'.1, p.2, h, h'.2⟩
  rw [he]
  exact ((d.closed.inter (ha.prod hk)).isCompact.image continuous_fst).isClosed

omit [CompactSpace X] [CompactSpace V] [T2Space V] in
/-- A compact set of vertices represents all components meeting a prescribed
connected subset, and their union is connected when they cover it. -/
theorem connected_hits (d : Family X V) (hk : IsConnected K) (hs : K ⊆ d.body A) :
    IsConnected (d.body (d.hits A K)) := by
  have hsub : K ⊆ d.body (d.hits A K) := by
    intro z hz
    obtain ⟨v, hv, hvz⟩ := mem.mp (hs hz)
    exact mem.mpr ⟨v, ⟨hv, z, hvz, hz⟩, hvz⟩
  refine ⟨hk.nonempty.mono hsub, ?_⟩
  apply isPreconnected_of_forall_pair
  intro x hx y hy
  obtain ⟨v, hv, hvx⟩ := mem.mp hx
  obtain ⟨w, hw, hwy⟩ := mem.mp hy
  have hv' := IsConnected.union hv.2 (d.conn v) hk
  have hw' := IsConnected.union hw.2 (d.conn w) hk
  obtain ⟨z, hz⟩ := hk.nonempty
  exact ⟨(d.D v ∪ K) ∪ (d.D w ∪ K),
    union_subset (union_subset (subset hv) hsub) (union_subset (subset hw) hsub),
    .inl (.inl hvx), .inr (.inl hwy),
    IsPreconnected.union z (.inr hz) (.inr hz) hv'.isPreconnected hw'.isPreconnected⟩

variable [TotallySeparatedSpace V]

private theorem unique_member (hX : HereditarilyUnicoherentSpace X)
    (hb : IsClosed B) (hc : IsConnected (d.body B)) (hv : v ∉ B)
    {a b : V} (ha : a ∈ B) (hb' : b ∈ B) (ha' : (d.D v ∩ d.D a).Nonempty)
    (hb'' : (d.D v ∩ d.D b).Nonempty) : a = b := by
  by_contra hn
  obtain ⟨U, hu, hau, hbu⟩ := exists_isClopen_of_totally_separated hn
  obtain ⟨x, hx, hxa⟩ := ha'
  obtain ⟨y, hy, hyb⟩ := hb''
  have h := hX _ _ (d.compact_member v) (d.conn v).isPreconnected (d.compact hb)
    hc.isPreconnected
  have hsub : d.D v ∩ d.body B ⊆ d.body (B ∩ U) ∪ d.body (B \ U) := by
    rintro z ⟨_, hz⟩
    obtain ⟨w, hw, hwz⟩ := mem.mp hz
    by_cases e : w ∈ U
    · exact .inl (mem.mpr ⟨w, ⟨hw, e⟩, hwz⟩)
    · exact .inr (mem.mpr ⟨w, ⟨hw, e⟩, hwz⟩)
  obtain ⟨z, ⟨hz, _⟩, hzu, hzv⟩ := isPreconnected_closed_iff.mp h _ _
    (d.compact (hb.inter hu.isClosed)).isClosed (d.compact (hb.sdiff hu.isOpen)).isClosed hsub
    ⟨x, ⟨hx, subset ha hxa⟩, mem.mpr ⟨a, ⟨ha, hau⟩, hxa⟩⟩
    ⟨y, ⟨hy, subset hb' hyb⟩, mem.mpr ⟨b, ⟨hb', hbu⟩, hyb⟩⟩
  obtain ⟨i, hi, hzi⟩ := mem.mp hzu
  obtain ⟨j, hj, hzj⟩ := mem.mp hzv
  have e := d.order z v i j hz hzi hzj (fun e ↦ hv (e.symm ▸ hi.1))
    (fun e ↦ hv (e.symm ▸ hj.1))
  exact hj.2 (e ▸ hi.2)

/-- If a finite union and a closed union are connected and share an index,
their intersection is precisely the union of the common members. -/
theorem inter_body (hX : HereditarilyUnicoherentSpace X) (ha : A.Finite)
    (hb : IsClosed B) (hca : IsConnected (d.body A)) (hcb : IsConnected (d.body B))
    (hne : (A ∩ B).Nonempty) : d.body A ∩ d.body B = d.body (A ∩ B) := by
  refine Subset.antisymm ?_ (subset_inter (mono inter_subset_left) (mono inter_subset_right))
  rintro x ⟨hx, hy⟩
  obtain ⟨v, hva, hvx⟩ := mem.mp hx
  obtain ⟨w, hwb, hwx⟩ := mem.mp hy
  by_cases hvb : v ∈ B
  · exact mem.mpr ⟨v, ⟨hva, hvb⟩, hvx⟩
  by_cases hwa : w ∈ A
  · exact mem.mpr ⟨w, ⟨hwa, hwb⟩, hwx⟩
  obtain ⟨u, hua, hub⟩ := hne
  have huv : u ≠ v := fun e ↦ hvb (e ▸ hub)
  let L := d.body (A \ {v})
  have hl : IsClosed L := (d.compact (ha.subset sdiff_subset).isClosed).isClosed
  have hsub : d.body A ∩ d.body B ⊆ d.D v ∪ L := by
    intro z hz
    obtain ⟨i, hi, hiz⟩ := mem.mp hz.1
    by_cases he : i = v
    · exact .inl (he ▸ hiz)
    · exact .inr (mem.mpr ⟨i, ⟨hi, he⟩, hiz⟩)
  obtain ⟨y, huy⟩ := (d.conn u).nonempty
  have hc := hX _ _ (d.compact ha.isClosed) hca.isPreconnected (d.compact hb)
    hcb.isPreconnected
  obtain ⟨z, ⟨_, hz⟩, hzv, hzl⟩ := isPreconnected_closed_iff.mp hc _ _
    (d.compact_member v).isClosed hl hsub
    ⟨x, ⟨subset hva hvx, subset hwb hwx⟩, hvx⟩
    ⟨y, ⟨subset hua huy, subset hub huy⟩, mem.mpr ⟨u, ⟨hua, huv⟩, huy⟩⟩
  obtain ⟨i, hi, hzi⟩ := mem.mp hzl
  obtain ⟨j, hj, hzj⟩ := mem.mp hz
  have hjw := unique_member hX hb hcb hvb hj hwb ⟨z, hzv, hzj⟩ ⟨x, hvx, hwx⟩
  subst j
  have hiw := d.order z v i w hzv hzi hzj (Ne.symm hi.2) (fun e ↦ hvb (e.symm ▸ hwb))
  exact (hwa (hiw ▸ hi.1)).elim

/-- The compact contact graph associated with the family. -/
def graph (d : Family X V) (o : V) : RootedGraph V where
  root := o
  adj v w := (d.D v ∩ d.D w).Nonempty
  ancestor := d.required o
  minimal := by
    intro v hv
    exact hv {o} (finite_singleton o) (by rw [singleton]; exact d.conn o) rfl rfl
  closed := by
    let S := {p : (V × V) × X | p.2 ∈ d.D p.1.1 ∧ p.2 ∈ d.D p.1.2}
    have hs : IsClosed S :=
      (d.closed.preimage (continuous_fst.fst.prodMk continuous_snd)).inter
        (d.closed.preimage (continuous_fst.snd.prodMk continuous_snd))
    have he : {z : V × V | (d.D z.1 ∩ d.D z.2).Nonempty} = Prod.fst '' S := by
      ext z
      exact ⟨fun ⟨x, hx⟩ ↦ ⟨(z, x), hx, rfl⟩, by rintro ⟨p, hp, rfl⟩; exact ⟨p.2, hp⟩⟩
    rw [he]
    exact (hs.isCompact.image continuous_fst).isClosed

omit [TotallySeparatedSpace V] [T2Space V] [CompactSpace V] [CompactSpace X] in
/-- Finitely many members join any two vertices. -/
theorem finite_connection (d : Family X V) (hX : IsDendroid X) (v w : V) :
    ∃ A : Set V, A.Finite ∧ IsConnected (d.body A) ∧ v ∈ A ∧ w ∈ A := by
  obtain ⟨x, hx⟩ := (d.conn v).nonempty
  obtain ⟨y, hy⟩ := (d.conn w).nonempty
  have h : Joined x y := by
    by_cases e : x = y
    · exact e ▸ Joined.refl x
    obtain ⟨p, _⟩ := hX.2.1.exists_arc x y e
    exact ⟨p⟩
  obtain ⟨p⟩ := h
  obtain ⟨A, ha, hsub⟩ := d.arcs p p.continuous
  let B := insert v (insert w A)
  have hb : range p ⊆ d.body B :=
    hsub.trans (mono ((subset_insert _ _).trans (subset_insert _ _)))
  exact ⟨d.hits B (range p), ((ha.insert w).insert v).subset (fun _ h ↦ h.1),
    d.connected_hits (isConnected_range p.continuous) hb,
    ⟨mem_insert _ _, x, hx, p.source_mem_range⟩,
    ⟨mem_insert_of_mem _ (mem_insert _ _), y, hy, p.target_mem_range⟩⟩

variable {o : V}

omit [TotallySeparatedSpace V] in
/-- A connected finite union supports a walk between any two of its vertices. -/
theorem walk_of_connected (ha : A.Finite) (hc : IsConnected (d.body A)) (hv : v ∈ A)
    (hw : w ∈ A) (o : V) :
    ∃ n p, (d.graph o).Walk v n p ∧ p n = w ∧ ∀ i ≤ n, p i ∈ A := by
  let R := {u | ∃ n p, (d.graph o).Walk v n p ∧ p n = u ∧ ∀ i ≤ n, p i ∈ A}
  have hvr : v ∈ R := ⟨0, fun _ ↦ v, ⟨rfl, by simp⟩, rfl, fun _ _ ↦ hv⟩
  change w ∈ R
  by_contra hn
  obtain ⟨x, hx⟩ := (d.conn v).nonempty
  obtain ⟨y, hy⟩ := (d.conn w).nonempty
  have hsub : d.body A ⊆ d.body (A ∩ R) ∪ d.body (A \ R) := by
    intro z hz
    obtain ⟨u, hu, huz⟩ := mem.mp hz
    by_cases hr : u ∈ R
    · exact .inl (mem.mpr ⟨u, ⟨hu, hr⟩, huz⟩)
    · exact .inr (mem.mpr ⟨u, ⟨hu, hr⟩, huz⟩)
  obtain ⟨z, _, h₁, h₂⟩ := isPreconnected_closed_iff.mp hc.isPreconnected _ _
    (d.compact (ha.subset inter_subset_left).isClosed).isClosed
    (d.compact (ha.subset sdiff_subset).isClosed).isClosed hsub
    ⟨x, subset hv hx, mem.mpr ⟨v, ⟨hv, hvr⟩, hx⟩⟩
    ⟨y, subset hw hy, mem.mpr ⟨w, ⟨hw, hn⟩, hy⟩⟩
  obtain ⟨a, ⟨_, n, p, hp, he, hpa⟩, hza⟩ := mem.mp h₁
  obtain ⟨b, ⟨hb, hbr⟩, hzb⟩ := mem.mp h₂
  have hadj : (d.graph o).adj (p n) b := by rw [he]; exact ⟨z, hza, hzb⟩
  refine hbr ⟨_, _, hp.snoc hadj, Function.update_self _ _ _, ?_⟩
  intro i hi
  by_cases e : i = n+1
  · rwa [e, Function.update_self]
  rw [Function.update_of_ne e]
  exact hpa _ (by omega)

omit [TotallySeparatedSpace V] in
/-- The finite set of vertices of any walk represents a connected set. -/
theorem connected_walk {n : ℕ} {p : ℕ → V} (hp : (d.graph o).Walk v n p) :
    IsConnected (d.body (p '' Iic n)) := by
  have he : d.body (p '' Iic n) = ⋃ i ∈ Iic n, d.D (p i) := by
    ext z
    simp only [body, mem_image, mem_Iic, iUnion_exists, biUnion_and', iUnion_iUnion_eq_right,
        mem_iUnion, exists_prop]
  rw [he]
  exact IsConnected.biUnion_of_chain nonempty_Iic ordConnected_Iic
    (fun _ _ ↦ d.conn _) (fun i _ hi ↦ hp.2 i hi)

/-- Root paths of the contact graph satisfy the intrinsic tree conditions. -/
theorem paths (d : Family X V) (hX : IsDendroid X) (o : V) : (d.graph o).Paths := by
  constructor
  · intro x
    obtain ⟨A, ha, hc, ho, hx⟩ := d.finite_connection hX o x
    obtain ⟨n, p, hp, he, _⟩ := walk_of_connected ha hc ho hx o
    exact ⟨n, p, hp, he⟩
  · intro x y
    constructor
    · intro h n p hp he
      obtain ⟨i, hi, hiy⟩ := h (p '' Iic n) ((finite_Iic n).image p)
        (connected_walk hp) ⟨0, Nat.zero_le _, hp.1⟩ ⟨n, self_mem_Iic, he⟩
      exact ⟨i, hi, hiy⟩
    · intro h A ha hc ho hx
      obtain ⟨n, p, hp, he, hs⟩ := walk_of_connected ha hc ho hx o
      obtain ⟨i, hi, rfl⟩ := h n p hp he
      exact hs i hi
  · intro x y hxy
    change d.required o x y ∨ d.required o y x
    by_contra hn
    rw [not_or] at hn
    obtain ⟨h₁, h₂⟩ := hn
    unfold required at h₁ h₂
    push Not at h₁ h₂
    obtain ⟨A, ha, hca, hoa, hya, hxa⟩ := h₁
    obtain ⟨B, hb, hcb, hob, hxb, hyb⟩ := h₂
    obtain ⟨z, hzx, hzy⟩ := hxy
    have hz : z ∈ d.body A ∩ d.body B := ⟨subset hya hzy, subset hxb hzx⟩
    rw [inter_body (hereditary hX) ha hb.isClosed hca hcb ⟨o, hoa, hob⟩] at hz
    obtain ⟨u, hu, hzu⟩ := mem.mp hz
    have h := d.order z u x y hzu hzx hzy
      (fun e ↦ hxa (e ▸ hu.1)) (fun e ↦ hyb (e ▸ hu.2))
    exact hxa (h.symm ▸ hya)

end Family
end TopologyByExample.OpenProblems.Solutions.TbeOp0058

end
end _Consolidated_011

-- Source: TbeOp0172/Circle.lean
section _Consolidated_012

/-!
# The adjacency quotient cannot be circle-like

An arbitrarily fine map to the circle would distinguish the disjoint compact
cylinders of any two nonadjacent test vertices. Use a point over the second
cycle as the cut for a real argument on the first. The first-gap argument
forces two nonadjacent neighbors to have overlapping images. No cofinality
assumption on the covering tower is needed for this obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Opit2Ch18To37

namespace CoverTower

variable {T : Tower} (C : CoverTower T) {X : Type} [MetricSpace X]

/-- A circle-like adjacency quotient admits a map to the circle separating the
vertex cylinders for each nonadjacent pair in any one test graph. -/
theorem sheet_separation {B : Graph} {n : ℕ} (f : CEpi (T.obj n) B)
    (q : C.seq.Point → X) (hq : Continuous q)
    (he : ∀ x y, q x = q y ↔ C.seq.Adj x y) (hc : IsCircleLikeContinuum X) :
    ∃ g : C.seq.Point → Circle, Continuous g ∧
      (∀ x y, C.seq.Adj x y → g x = g y) ∧
      ∀ i j, ∀ x ∈ C.sheet f i, ∀ y ∈ C.sheet f j, g x = g y → B.adj i j := by
  have sep (p : B.V × B.V) : ∃ δ : ℝ, 0 < δ ∧
      ∀ x ∈ C.sheet f p.1, ∀ y ∈ C.sheet f p.2, dist (q x) (q y) < δ → B.adj p.1 p.2 := by
    by_cases h : B.adj p.1 p.2
    · exact ⟨1, zero_lt_one, fun _ _ _ _ _ ↦ h⟩
    have hk := (C.sheet_clopen f p.1).isClosed.isCompact.prod
      (C.sheet_clopen f p.2).isClosed.isCompact
    have hd : Continuous (fun z : C.seq.Point × C.seq.Point ↦ dist (q z.1) (q z.2)) :=
      (hq.comp continuous_fst).dist (hq.comp continuous_snd)
    obtain ⟨⟨u, v⟩, ⟨hu, hv⟩, hmin⟩ := hk.exists_isMinOn
      ((C.sheet_nonempty f _).prod (C.sheet_nonempty f _)) hd.continuousOn
    have hn : q u ≠ q v := fun h' ↦ h (C.sheet_adj f hu hv ((he u v).mp h'))
    exact ⟨_, dist_pos.mpr hn, fun x hx y hy hlt ↦
      (hlt.not_ge (hmin (show (x, y) ∈ _ from ⟨hx, hy⟩))).elim⟩
  choose δ hδ hsep using sep
  obtain ⟨p, hp⟩ := Finite.exists_min δ
  obtain ⟨g, hg, -, hg'⟩ := hc.2 _ (hδ p)
  refine ⟨g ∘ q, hg.comp hq, fun x y h ↦ congrArg g ((he x y).mpr h), ?_⟩
  intro i j x hx y hy hxy
  exact hsep (i, j) x hx y hy ((hg' _ _ _ hxy rfl).trans_le (hp _))

/-- On one cycle every real argument respecting adjacency identifies points
lying over a nonadjacent pair. -/
theorem sheet_angle {n : ℕ} (f : CEpi (T.obj n) Test.graph)
    (a : C.seq.Point → ℝ) (ha : ∀ x y, C.seq.Adj x y → a x = a y)
    (hcont : ∀ i, ∀ x ∈ C.sheet f (Test.node false i), ContinuousAt a x) :
    ∃ i j, ¬Test.graph.adj (Test.node false i) (Test.node false j) ∧
      ∃ x ∈ C.sheet f (Test.node false i), ∃ y ∈ C.sheet f (Test.node false j), a x = a y := by
  let U (i : Fin 8) := C.sheet f (Test.node false i)
  let A (i : Fin 8) := a '' U i
  let E (i j : Fin 8) := Test.graph.adj (Test.node false i) (Test.node false j)
  have hA (i : Fin 8) : IsCompact (A i) :=
    (C.sheet_clopen f _).isClosed.isCompact.image_of_continuousOn
      (fun x hx ↦ (hcont i x hx).continuousWithinAt)
  have hn (i : Fin 8) : (A i).Nonempty := (C.sheet_nonempty f _).image _
  have ht : ∀ i j, E i j → ∀ t, t ∉ A i → (∃ z ∈ A i, z < t) → ∃ w ∈ A j, w < t := by
    rintro i j hij t hmiss ⟨_, ⟨x, hx, rfl⟩, hlt⟩
    have hu : IsClopen (U i ∩ a ⁻¹' Iio t) :=
      Angle.clopen_sublevel (C.sheet_clopen f _) (hcont i) hmiss
    have hs (u : C.seq.Point) (h : u ∈ U i) (v : C.seq.Point) (h' : v ∈ U i)
        (hadj : C.seq.Adj u v) :
        u ∈ U i ∩ a ⁻¹' Iio t ↔ v ∈ U i ∩ a ⁻¹' Iio t := by
      simp only [mem_inter_iff, h, h', mem_preimage, ha u v hadj]
    obtain ⟨u, -, hu', v, hv, huv⟩ := C.sheet_hit f hij hu ⟨x, hx, hx, hlt⟩ hs
    exact ⟨_, ⟨v, hv, rfl⟩, by rw [← ha u v huv]; exact hu'.2⟩
  obtain ⟨i, t, hi⟩ := Angle.common_value E A hA hn ht
  obtain ⟨j, k, hj, hk, hjk⟩ := Test.neighbors false i
  obtain ⟨x, hx, hx'⟩ := hi j hj
  obtain ⟨y, hy, hy'⟩ := hi k hk
  exact ⟨j, k, hjk, x, hx, y, hy, hx'.trans hy'.symm⟩

/-- Any metric model of the adjacency quotient over a generic base fails
the circle-like approximation condition. -/
theorem not_circleLike (hT : T.Generic) (h0 : Subsingleton (T.obj 0).V)
    (q : C.seq.Point → X) (hq : Continuous q) (he : ∀ x y, q x = q y ↔ C.seq.Adj x y) :
    ¬IsCircleLikeContinuum X := by
  intro hc
  obtain ⟨n, ⟨f⟩⟩ := Tower.test_graph hT h0 Test.graph
  obtain ⟨g, hg, hadj, hsep⟩ := C.sheet_separation f q hq he hc
  obtain ⟨p, hp⟩ := C.sheet_nonempty f (Test.node true 0)
  let a := Angle.cut (g p) ∘ g
  have hcont (i : Fin 8) (x : C.seq.Point) (hx : x ∈ C.sheet f (Test.node false i)) :
      ContinuousAt a x := by
    have h : g x ≠ g p := fun e ↦ Test.across i 0 (hsep _ _ x hx p hp e)
    exact (Angle.continuousAt_cut h).comp hg.continuousAt
  obtain ⟨i, j, hne, x, hx, y, hy, heq⟩ := C.sheet_angle f a
    (fun x y h ↦ congrArg (Angle.cut (g p)) (hadj x y h)) hcont
  exact hne (hsep _ _ x hx y hy (Angle.injective_cut _ heq))

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_012

-- Source: TbeOp0058/Cuts.lean
section _Consolidated_013

/-!
# Clopen cuts in the contact graph

A connected component of a restricted union that touches two members gives a
walk between them inside that union. Thus separation by connected components
in the original space supplies the clopen cut in the compact vertex space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058.Family

variable {X V : Type} [MetricSpace X] [TopologicalSpace V]

private theorem partition {A B Z : Set X} (hz : IsCompact Z)
    (ha : IsClosed A) (hb : IsClosed B) (haz : A ⊆ Z) (hbz : B ⊆ Z)
    (hn : ∀ K ⊆ Z, IsCompact K → IsConnected K → (K ∩ A).Nonempty → ¬ (K ∩ B).Nonempty) :
    ∃ U W : Set X, IsClosed U ∧ IsClosed W ∧ Disjoint U W ∧ A ⊆ U ∧ B ⊆ W ∧ Z ⊆ U ∪ W := by
  let : CompactSpace Z := isCompact_iff_compactSpace.mp hz
  let q : Z → ConnectedComponents Z := ConnectedComponents.mk
  have hq : Continuous q := ConnectedComponents.continuous_coe
  let M (T : Set X) := q '' (Subtype.val ⁻¹' T)
  have hma : IsClosed (M A) := ((ha.preimage continuous_subtypeVal).isCompact.image hq).isClosed
  have hmb : IsClosed (M B) := ((hb.preimage continuous_subtypeVal).isCompact.image hq).isClosed
  have hsub : M A ⊆ (M B)ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    have hyx : y ∈ connectedComponent x := ConnectedComponents.coe_eq_coe'.mp he
    exact hn (Subtype.val '' connectedComponent x) (by rintro _ ⟨z, _, rfl⟩; exact z.property)
      (isClosed_connectedComponent.isCompact.image continuous_subtypeVal)
      (isConnected_connectedComponent.image _ continuous_subtypeVal.continuousOn)
      ⟨x.val, ⟨x, mem_connectedComponent, rfl⟩, hx⟩ ⟨y.val, ⟨y, hyx, rfl⟩, hy⟩
  obtain ⟨C, hc, hac, hbc⟩ := exists_clopen_of_closed_subset_open hma hmb.isOpen_compl hsub
  refine ⟨Subtype.val '' (q ⁻¹' C), Subtype.val '' (q ⁻¹' Cᶜ),
    ((hc.isClosed.preimage hq).isCompact.image continuous_subtypeVal).isClosed,
    ((hc.compl.isClosed.preimage hq).isCompact.image continuous_subtypeVal).isClosed,
    ?_, ?_, ?_, ?_⟩
  · apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    exact hy ((Subtype.ext he : y = x).symm ▸ hx)
  · exact fun x hx ↦ ⟨⟨x, haz hx⟩, hac ⟨⟨x, haz hx⟩, hx, rfl⟩, rfl⟩
  · exact fun y hy ↦ ⟨⟨y, hbz hy⟩, fun e ↦ hbc e ⟨⟨y, hbz hy⟩, hy, rfl⟩, rfl⟩
  · intro x hx
    by_cases h : q ⟨x, hx⟩ ∈ C
    · exact .inl ⟨⟨x, hx⟩, h, rfl⟩
    · exact .inr ⟨⟨x, hx⟩, h, rfl⟩

variable [CompactSpace X] [CompactSpace V] [T2Space V] [TotallySeparatedSpace V]

/-- A finite connected union suffices to join two members in any closed
connected union that contains them. -/
theorem finite_inside (d : Family X V) (hX : IsDendroid X)
    {B : Set V} (hb : IsClosed B) (hcb : IsConnected (d.body B)) (v w : V)
    (hv : v ∈ B) (hw : w ∈ B) :
    ∃ A ⊆ B, A.Finite ∧ IsConnected (d.body A) ∧ v ∈ A ∧ w ∈ A := by
  obtain ⟨A, ha, hc, h₁, h₂⟩ := d.finite_connection hX v w
  refine ⟨A ∩ B, inter_subset_right, ha.subset inter_subset_left, ?_, ⟨h₁, hv⟩, ⟨h₂, hw⟩⟩
  refine ⟨(d.conn v).nonempty.mono (subset ⟨h₁, hv⟩), ?_⟩
  rw [← inter_body (hereditary hX) ha hb hc hcb ⟨v, h₁, hv⟩]
  exact hereditary hX _ _ (d.compact ha.isClosed) hc.isPreconnected (d.compact hb)
    hcb.isPreconnected

/-- Closed unions containing a root and an endpoint contain all unavoidable vertices. -/
theorem required_closed (d : Family X V) (hX : IsDendroid X)
    {B : Set V} (hb : IsClosed B) (hcb : IsConnected (d.body B)) {o x y : V}
    (ho : o ∈ B) (hx : x ∈ B) (hy : d.required o y x) : y ∈ B := by
  obtain ⟨A, hsub, ha, hc, h₁, h₂⟩ := d.finite_inside hX hb hcb o x ho hx
  exact hsub (hy A ha hc h₁ h₂)

/-- Clopen cuts detect disconnection in every clopen induced contact graph. -/
theorem cuts (d : Family X V) (hX : IsDendroid X) (o : V) : (d.graph o).Cuts := by
  intro A B W ha hb hw haw hbw h
  have ha' : A ⊆ Wᶜ := fun _ e ↦ disjoint_left.mp haw e
  have hb' : B ⊆ Wᶜ := fun _ e ↦ disjoint_left.mp hbw e
  have hn (K : Set X) (hs : K ⊆ d.body (Wᶜ)) (hk : IsCompact K) (hkc : IsConnected K)
      (h₁ : (K ∩ d.body A).Nonempty) (h₂ : (K ∩ d.body B).Nonempty) : False := by
    obtain ⟨x, hx, hxa⟩ := h₁
    obtain ⟨y, hy, hyb⟩ := h₂
    obtain ⟨a, hax, hda⟩ := mem.mp hxa
    obtain ⟨b, hby, hdb⟩ := mem.mp hyb
    obtain ⟨L, hsub, hl, hc, hal, hbl⟩ := d.finite_inside hX
      (d.closed_hits hw.compl.isClosed hk.isClosed) (d.connected_hits hkc hs) a b
      ⟨ha' hax, x, hda, hx⟩ ⟨hb' hby, y, hdb, hy⟩
    obtain ⟨n, p, hp, he, hp'⟩ := walk_of_connected hl hc hal hbl o
    obtain ⟨i, hi, hwi⟩ := h a hax n p hp (he.symm ▸ hby)
    exact (hsub (hp' i hi)).1 hwi
  obtain ⟨U, T, hu, ht, hut, hau, hbt, hcov⟩ := partition (d.compact hw.compl.isClosed)
    (d.compact ha).isClosed (d.compact hb).isClosed (mono ha') (mono hb') hn
  let L := d.hits Wᶜ U
  have hl : IsClosed L := d.closed_hits hw.compl.isClosed hu
  have sub (v : V) (hv : v ∈ L) : d.D v ⊆ U := by
    intro x hx
    rcases hcov (subset hv.1 hx) with hxu | hxt
    · exact hxu
    obtain ⟨z, _, hzu, hzt⟩ :=
      isPreconnected_closed_iff.mp (d.conn v).isPreconnected U T hu ht
        ((subset hv.1).trans hcov) hv.2 ⟨x, hx, hxt⟩
    exact (disjoint_left.mp hut hzu hzt).elim
  have hc : Lᶜ = W ∪ d.hits Wᶜ T := by
    ext v
    constructor
    · intro hv
      by_cases e : v ∈ W
      · exact .inl e
      obtain ⟨x, hx⟩ := (d.conn v).nonempty
      exact .inr ⟨e, x, hx, (hcov (subset (show v ∈ Wᶜ from e) hx)).resolve_left
        fun he ↦ hv ⟨e, x, hx, he⟩⟩
    · rintro (hv | ⟨_, x, hx, hxt⟩) hv'
      · exact hv'.1 hv
      exact disjoint_left.mp hut (sub v hv' hx) hxt
  refine ⟨L, ⟨hl, isClosed_compl_iff.mp ?_⟩, ?_, ?_, ?_⟩
  · rw [hc]
    exact hw.isClosed.union (d.closed_hits hw.compl.isClosed ht)
  · intro v hv
    obtain ⟨x, hx⟩ := (d.conn v).nonempty
    exact ⟨ha' hv, x, hx, hau (subset hv hx)⟩
  · apply disjoint_left.mpr
    intro v hv hv'
    obtain ⟨x, hx⟩ := (d.conn v).nonempty
    exact disjoint_left.mp hut (sub v hv' hx) (hbt (subset hv hx))
  · rintro v hv w hww ⟨x, hx, hy⟩
    exact ⟨fun h₁ ↦ ⟨hww, x, hy, sub _ h₁ hx⟩, fun h₂ ↦ ⟨hv, x, hx, sub _ h₂ hy⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0058.Family

end
end _Consolidated_013

-- Source: TbeOp0058/Rays.lean
section _Consolidated_014

/-!
# Excluding infinite rays in the compact contact graph

The cluster set of a ray must contain a tail of the ray. Indeed a finite
connection to one cluster vertex, together with any closed tail, contains
every root path to the tail. On the other hand, countably many closed sets
cover the vertex space, each meeting the ray only finitely often. These are
obtained by taking connected components away from a member of the ray.
Baire category gives the contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Metric
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

variable {V : Type} [TopologicalSpace V] {G : RootedGraph V}

/-- From any infinite chain of strict descendants, extract a ray that takes
one step at each level. -/
theorem RootedGraph.Paths.ray (t : G.Paths)
    (hn : ¬ WellFounded fun q p ↦ G.ancestor p q ∧ ¬ G.ancestor q p) :
    ∃ a : ℕ → V, Function.Injective a ∧ (∀ n, G.adj (a n) (a (n+1))) ∧
      ∀ i j, i ≤ j → G.ancestor (a i) (a j) := by
  rw [wellFounded_iff_isEmpty_descending_chain, not_isEmpty_iff] at hn
  obtain ⟨⟨b, hb⟩⟩ := hn
  have lt (n : ℕ) : t.height (b n) < t.height (b (n + 1)) :=
    t.lower (hb n).1 (fun e ↦ (hb n).2 (e ▸ t.refl (b n)))
  have hn (n : ℕ) : n ≤ t.height (b n) := by
    induction n with
    | zero => omega
    | succ n ih => exact ih.trans_lt (lt n)
  choose p hp he using fun n ↦ t.shortest (b n)
  let a (n : ℕ) := p n n
  have ha (n : ℕ) : t.height (a n) = n :=
    t.exact_height (hp n) (by rw [he]) n (hn n)
  have hac (n : ℕ) : G.ancestor (a n) (b n) := by
    have e := t.along (hp n) (by rw [he]) n _ (hn n) le_rfl
    rwa [he] at e
  have eq (n : ℕ) : a n = p (n+1) n := by
    have h₁ := t.trans _ _ _ (hac n) (hb n).1
    have h₂ := t.along (hp (n+1)) (by rw [he]) n _ (Nat.le_of_succ_le (hn (n+1))) le_rfl
    rw [he] at h₂
    have h₃ := t.exact_height (hp (n+1)) (by rw [he]) n (Nat.le_of_succ_le (hn (n+1)))
    by_contra hne
    rcases t.chain _ _ _ h₁ h₂ with h | h
    · have h' := t.lower h hne
      rw [h₃, ha] at h'
      exact h'.false
    · have h' := t.lower h (Ne.symm hne)
      rw [h₃, ha] at h'
      exact h'.false
  refine ⟨a, fun i j e ↦ (ha i).symm.trans ((congrArg t.height e).trans (ha j)), ?_, ?_⟩
  · intro n
    rw [eq n]
    exact (hp (n+1)).2 n (hn (n+1))
  · intro i j h
    induction j, h using Nat.le_induction with
    | base => exact t.refl _
    | succ j _ ih =>
      apply t.trans _ _ _ ih
      rw [eq j]
      exact t.along (hp (j+1)) (by rw [he]) j (j+1) (Nat.le_succ j) (hn (j+1))

namespace Family

variable {X : Type} [MetricSpace X] [CompactSpace X] [CompactSpace V] [T2Space V]
    [TotallySeparatedSpace V] (d : Family X V)

omit [TotallySeparatedSpace V] in
/-- Taking the closure of a family with connected union preserves connectedness. -/
theorem connected_closure {A : Set V} (hc : IsConnected (d.body A)) :
    IsConnected (d.body (closure A)) := by
  have hs : closure (d.body A) ⊆ d.body (closure A) :=
    closure_minimal (mono subset_closure) (d.compact isClosed_closure).isClosed
  have he : d.hits (closure A) (closure (d.body A)) = closure A := by
    refine Subset.antisymm (fun _ hx ↦ hx.1) (closure_minimal ?_
      (d.closed_hits isClosed_closure isClosed_closure))
    intro v hv
    obtain ⟨x, hx⟩ := (d.conn v).nonempty
    exact ⟨subset_closure hv, x, hx, subset_closure (subset hv hx)⟩
  have h := d.connected_hits hc.closure hs
  rwa [he] at h

private theorem recurrent (hX : IsDendroid X) (o : V) (a : ℕ → V)
    (hi : Function.Injective a) (he : ∀ n, (d.graph o).adj (a n) (a (n + 1)))
    (ha : ∀ i j, i ≤ j → d.required o (a i) (a j)) :
    ∃ C : Set V, IsClosed C ∧ C.Nonempty ∧
      (∃ N, ∀ i > N, a i ∈ C) ∧ ∀ n, C ⊆ closure (a '' Ici n) := by
  let E (n : ℕ) := closure (a '' Ici n)
  have hn (n : ℕ) : a n ∈ E n := subset_closure ⟨n, self_mem_Ici, rfl⟩
  have hc (n : ℕ) : IsConnected (d.body (E n)) := by
    apply d.connected_closure
    have h : d.body (a '' Ici n) = ⋃ j ∈ Ici n, d.D (a j) := by
      ext z
      simp only [body, mem_image, mem_Ici, iUnion_exists, biUnion_and', iUnion_iUnion_eq_right,
          mem_iUnion, exists_prop]
    rw [h]
    exact IsConnected.biUnion_of_chain nonempty_Ici ordConnected_Ici
      (fun _ _ ↦ d.conn _) (fun j _ _ ↦ he j)
  have hne := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed E
    (fun n ↦ closure_mono (image_mono (Ici_subset_Ici.mpr (Nat.le_succ n))))
    (fun n ↦ ⟨a n, hn n⟩) isClosed_closure.isCompact (fun _ ↦ isClosed_closure)
  refine ⟨⋂ n, E n, isClosed_iInter (fun _ ↦ isClosed_closure), hne, ?_, iInter_subset E⟩
  obtain ⟨y, hy⟩ := hne
  obtain ⟨A, hA, hca, ho, hya⟩ := d.finite_connection hX o y
  obtain ⟨N, hN⟩ := (hA.preimage hi.injOn).bddAbove
  refine ⟨N, ?_⟩
  intro i hni
  apply mem_iInter.mpr
  intro n
  have hc' : IsConnected (d.body (A ∪ E n)) := by
    obtain ⟨x, hx⟩ := (d.conn y).nonempty
    rw [union]
    exact IsConnected.union ⟨x, subset hya hx, subset (mem_iInter.mp hy n) hx⟩ hca (hc n)
  let j := max i n
  have hj : a j ∈ E n := subset_closure ⟨j, show n ≤ j from le_max_right _ _, rfl⟩
  have h := d.required_closed hX (hA.isClosed.union (show IsClosed (E n) from isClosed_closure))
    hc' (.inl ho) (.inr hj) (ha i j (le_max_left _ _))
  exact h.resolve_left fun e ↦ hni.not_ge (hN (show i ∈ a ⁻¹' A from e))

/-- Given a compact connected set through the root, all later contacts are
excluded once a single ray vertex is missed. -/
private theorem bounded_hits (hX : IsDendroid X) (o : V) (a : ℕ → V)
    (ha : ∀ i j, i ≤ j → d.required o (a i) (a j))
    {x : X} (hx : x ∈ d.D o) {K : Set X} (hk : IsCompact K) (hc : IsConnected K)
    (hxk : x ∈ K) {j : ℕ} (hj : Disjoint K (d.D (a j))) :
    ∀ i ≥ j, a i ∉ d.hits univ K := by
  intro i hi h
  have hsub : K ⊆ d.body univ := by
    intro z _
    obtain ⟨A, _, he⟩ := d.arcs (fun _ ↦ z) continuous_const
    exact mono (subset_univ A) (he (mem_range_self 0))
  have h' := d.required_closed hX (d.closed_hits isClosed_univ hk.isClosed)
    (d.connected_hits hc hsub) ⟨mem_univ o, x, hx, hxk⟩ h (ha j i hi)
  obtain ⟨z, hz, hzk⟩ := h'.2
  exact disjoint_left.mp hj hzk hz

private theorem exhaustion (hX : IsDendroid X) (o : V) (a : ℕ → V)
    (hi : Function.Injective a) (ha : ∀ i j, i ≤ j → d.required o (a i) (a j)) :
    ∃ B : ℕ × ℕ → Set V, (∀ i, IsClosed (B i)) ∧ (∀ i, ∀ n ≥ i.1, a n ∉ B i) ∧
      (⋃ i, B i) = univ := by
  obtain ⟨x, hx⟩ := (d.conn o).nonempty
  let T (i : ℕ × ℕ) := {z | 1 / ((i.2 : ℝ) + 1) ≤ infDist z (d.D (a i.1))}
  have ht (i) : IsClosed (T i) := isClosed_le continuous_const (continuous_infDist_pt _)
  let K (i) := connectedComponentIn (T i) x
  have hk (i) : IsClosed (K i) := by
    by_cases e : x ∈ T i
    · rw [show K i = _ from connectedComponentIn_eq_image e]
      exact (ht i).isClosedMap_subtypeVal _ isClosed_connectedComponent
    · rw [show K i = ∅ from connectedComponentIn_eq_empty e]
      exact isClosed_empty
  refine ⟨fun i ↦ d.hits univ (K i), fun i ↦ d.closed_hits isClosed_univ (hk i), ?_, ?_⟩
  · intro i n hn
    by_cases e : x ∈ T i
    · refine d.bounded_hits hX o a ha hx (hk i).isCompact
        (isConnected_connectedComponentIn_iff.mpr e) (mem_connectedComponentIn e) ?_ n hn
      apply disjoint_left.mpr
      intro z hz hz'
      have h : 1 / ((i.2 : ℝ) + 1) ≤ infDist z (d.D (a i.1)) :=
        connectedComponentIn_subset (T i) x hz
      rw [infDist_zero_of_mem hz'] at h
      exact (show (0 : ℝ) < 1 / ((i.2 : ℝ) + 1) by positivity).not_ge h
    · intro h
      obtain ⟨z, _, hz⟩ := h.2
      rw [show K i = ∅ from connectedComponentIn_eq_empty e] at hz
      exact hz.elim
  · apply eq_univ_of_forall
    intro v
    obtain ⟨A, hA, hc, ho, hv⟩ := d.finite_connection hX o v
    obtain ⟨N, hN⟩ := (hA.preimage hi.injOn).bddAbove
    let j := N + 2
    have hdis : Disjoint (d.body A) (d.D (a j)) := by
      apply disjoint_left.mpr
      intro z hz hz'
      have hconn : IsConnected (d.body (A ∪ {a j})) := by
        rw [union, singleton]
        exact IsConnected.union ⟨z, hz, hz'⟩ hc (d.conn _)
      have h := ha (N+1) j (by omega) _ (hA.union (finite_singleton _)) hconn
        (.inl ho) (.inr rfl)
      have e : a (N+1) ∈ A := h.resolve_right fun e ↦
        (show N + 1 ≠ j by omega) (hi (mem_singleton_iff.mp e))
      exact (Nat.lt_succ_self N).not_ge (hN (show N+1 ∈ a ⁻¹' A from e))
    obtain ⟨y, hy, hmin⟩ := (d.compact hA.isClosed).exists_isMinOn hc.nonempty
      (continuous_infDist_pt (d.D (a j))).continuousOn
    have hpos : 0 < infDist y (d.D (a j)) := lt_of_le_of_ne infDist_nonneg fun e ↦
      disjoint_left.mp hdis hy (((d.compact_member _).isClosed.mem_iff_infDist_zero
        (d.conn _).nonempty).mpr e.symm)
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hpos
    have hsub : d.body A ⊆ T (j, k) := fun _ hz ↦ hk.le.trans (hmin hz)
    obtain ⟨z, hz⟩ := (d.conn v).nonempty
    exact mem_iUnion.mpr ⟨(j, k), mem_univ _, z, hz,
      hc.isPreconnected.subset_connectedComponentIn (subset ho hx) hsub (subset hv hz)⟩

variable [ZeroDimensionalSpace V]

/-- No infinite ray occurs in the contact graph. -/
theorem no_ray (hX : IsDendroid X) (o : V) :
    WellFounded fun q p ↦ d.required o p q ∧ ¬ d.required o q p := by
  by_contra hn
  obtain ⟨a, hi, he, ha⟩ := (d.paths hX o).ray hn
  obtain ⟨C, hc, hne, ⟨N, hN⟩, hsub⟩ := d.recurrent hX o a hi he ha
  obtain ⟨B, hb, hmiss, hall⟩ := d.exhaustion hX o a hi ha
  obtain ⟨M, _, hm, ⟨x, hx, hxm⟩, i, hbi⟩ := RootedGraph.clopen_refinement hc isOpen_univ
    ⟨hne.choose, hne.choose_spec, mem_univ _⟩ B hb (by rw [hall]; exact subset_univ _)
  obtain ⟨_, h', n, hn', rfl⟩ :=
    mem_closure_iff.mp (hsub (max (N + 1) i.1) hx) M hm.isOpen hxm
  exact hmiss i n ((le_max_right _ _).trans hn')
    (hbi ⟨hN n (Nat.lt_of_succ_le ((le_max_left _ _).trans hn')), h'⟩)

end Family
end TopologyByExample.OpenProblems.Solutions.TbeOp0058

end
end _Consolidated_014

-- Source: TbeOp0058/OrderTwo.lean
section _Consolidated_015

/-!
# Closed covers of order at most two

Apply the family construction to the components of the members of a closed
cover. A path can be covered by finitely many such components since its
parameter interval is compact and locally connected.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace unitInterval
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

variable {X ι : Type} [MetricSpace X] {F : ι → Set X}

/-- No point belongs to three distinct members. -/
def OrderTwo (F : ι → Set X) : Prop :=
  ∀ x i j k, x ∈ F i → x ∈ F j → x ∈ F k → i ≠ j → i ≠ k → j = k

private theorem piece_order (h : OrderTwo F) (x : X) (v w u : Vertices F)
    (hv : x ∈ piece F v) (hw : x ∈ piece F w) (hu : x ∈ piece F u)
    (hn : v ≠ w) (hn' : v ≠ u) : w = u := by
  obtain ⟨⟨i, a, ha⟩, hv', ea⟩ := hv
  obtain ⟨⟨j, b, hb⟩, hw', eb⟩ := hw
  obtain ⟨⟨k, c, hc⟩, hu', ec⟩ := hu
  change a = x at ea
  change b = x at eb
  change c = x at ec
  subst a b c
  change ConnectedComponents.mk _ = v at hv'
  change ConnectedComponents.mk _ = w at hw'
  change ConnectedComponents.mk _ = u at hu'
  have hij : i ≠ j := by rintro rfl; exact hn (hv'.symm.trans hw')
  have hik : i ≠ k := by rintro rfl; exact hn' (hv'.symm.trans hu')
  obtain rfl := h x i j k ha hb hc hij hik
  exact hw'.symm.trans hu'

private theorem finite_path_cover (hcov : ∀ x, ∃ i, x ∈ interior (F i))
    (p : I → X) (hp : Continuous p) :
    ∃ A : Set (Vertices F), A.Finite ∧ range p ⊆ ⋃ v ∈ A, piece F v := by
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have h (t : I) : ∃ (U : Set I) (v : Vertices F),
      IsOpen U ∧ t ∈ U ∧ ∀ s ∈ U, p s ∈ piece F v := by
    obtain ⟨i, hi⟩ := hcov (p t)
    obtain ⟨U, ⟨hu, ht, hc⟩, hs⟩ := (LocallyConnectedSpace.open_connected_basis t).mem_iff.mp
      ((isOpen_interior.preimage hp).mem_nhds hi)
    let q : U → Pieces F := fun u ↦ ⟨i, p u, interior_subset (hs u.property)⟩
    have hq : Continuous q :=
      continuous_sigmaMk.comp ((hp.comp continuous_subtypeVal).subtype_mk _)
    let : ConnectedSpace U := isConnected_iff_connectedSpace.mp hc
    let a : U := ⟨t, ht⟩
    refine ⟨U, ConnectedComponents.mk (q a), hu, ht, ?_⟩
    intro s hsu
    let b : U := ⟨s, hsu⟩
    refine ⟨q b, ?_, rfl⟩
    apply ConnectedComponents.coe_eq_coe'.mpr
    exact (isConnected_range hq).subset_connectedComponent (mem_range_self a) (mem_range_self b)
  choose U v hu ht hs using h
  obtain ⟨s, hsub⟩ := isCompact_univ.elim_finite_subcover U hu
    (fun t _ ↦ mem_iUnion.mpr ⟨t, ht t⟩)
  refine ⟨v '' s, s.finite_toSet.image _, ?_⟩
  rintro _ ⟨t, rfl⟩
  obtain ⟨u, hu', htu⟩ := mem_iUnion₂.mp (hsub (mem_univ t))
  exact mem_iUnion₂.mpr ⟨v u, ⟨u, hu', rfl⟩, hs u t htu⟩

variable [CompactSpace X] [Finite ι]

/-- The contact graph of the components of a closed cover with no triple
intersections, whose interiors cover the dendroid, has the required geometry. -/
theorem tree_of_orderTwo (hX : IsDendroid X) (hF : ∀ i, IsClosed (F i))
    (hcov : ∀ x, ∃ i, x ∈ interior (F i)) (h : OrderTwo F) :
    HasTreeStructure (touch F) := by
  let : ∀ i, CompactSpace ↥(F i) := fun i ↦ isCompact_iff_compactSpace.mp (hF i).isCompact
  let : SecondCountableTopology (Vertices F) :=
    secondCountable_of_compact_surjection ConnectedComponents.continuous_coe
      ConnectedComponents.surjective_coe
  have hclosed : IsClosed {p : Vertices F × X | p.2 ∈ piece F p.1} := by
    let q : Pieces F → Vertices F × X := fun a ↦ (ConnectedComponents.mk a, point F a)
    have hq : Continuous q := ConnectedComponents.continuous_coe.prodMk (continuous_point F)
    have he : {p : Vertices F × X | p.2 ∈ piece F p.1} = range q := by
      ext ⟨v, x⟩
      constructor
      · rintro ⟨a, ha, hx⟩
        exact ⟨a, Prod.ext ha hx⟩
      · rintro ⟨a, e⟩
        exact ⟨a, congrArg Prod.fst e, congrArg Prod.snd e⟩
    rw [he]
    exact (isCompact_range hq).isClosed
  let d : Family X (Vertices F) :=
    ⟨piece F, hclosed, connected_piece F, piece_order h, finite_path_cover hcov⟩
  obtain ⟨x, _, _⟩ := hX.1.1.1.exists_pair_ne
  obtain ⟨i, hi⟩ := hcov x
  let o : Vertices F := ConnectedComponents.mk (α := Pieces F) ⟨i, x, interior_subset hi⟩
  exact ⟨d.graph o, rfl, ⟨(d.paths hX o).geometry (d.cuts hX o) (d.no_ray hX o)⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0058

end
end _Consolidated_015

-- Source: TbeOp0250.lean
section _Consolidated_016

/-!
# Self-maps of tree-like continua and indecomposable subcontinua

Roman Mańka, *Results and Problems in Fixed Point Theory for Tree-Like Continua*,
Topology Proceedings 39 (2012), 113–130, Theorem 1.4, states the contrapositive
and identifies it as Bellamy's Conjecture 1. Mańka indicates a modification
of his earlier argument in *Association and fixed points* (1976). We give
a self-contained proof using maximal rooted continua and minimal continua
meeting their images. Only hereditary unicoherence is needed after the
tree-nerve argument.

The catalogue treats a fixed point separately because its indecomposable
continua are nondegenerate. An intersection with the image does not assert
invariance of the subcontinuum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0250

variable {X : Type} [TopologicalSpace X]

/-- Lift a proper subcontinuum from a subtype into the ambient space. -/
private theorem lift_part [T2Space X] {W : Set X} (A : Set W)
    (ha : IsCompact A) (hc : IsConnected A) (hn : A ≠ univ) :
    Cont (Subtype.val '' A) ∧ Subtype.val '' A ⊂ W := by
  refine ⟨⟨(ha.image continuous_subtypeVal).isClosed,
    hc.image _ continuous_subtypeVal.continuousOn⟩,
    image_subset_iff.mpr (fun x _ ↦ x.property), ?_⟩
  intro he
  apply hn
  apply eq_univ_of_forall
  intro x
  obtain ⟨y, hy, hxy⟩ := he x.property
  exact Subtype.val_injective hxy ▸ hy

/-- A fixed-point-free self-map of a hereditarily unicoherent continuum
maps some point of a nondegenerate indecomposable subcontinuum back into it. -/
public theorem hit_or_fixed (hu : IsHereditarilyUnicoherent X) {f : X → X} (hf : Continuous f) :
    (∃ x : X, f x = x) ∨
    ∃ W : Set X, IsCompact W ∧ IsConnected W ∧ IsIndecomposableContinuum ↥W ∧
      (f '' W ∩ W).Nonempty := by
  have : CompactSpace X := hu.1.2.1
  have : T2Space X := hu.1.2.2.2
  by_cases hp : ∃ x, f x = x
  · exact .inl hp
  right
  by_contra hn
  apply not_splits hu hf
  intro W hw hh
  obtain ⟨x, hx, hfx⟩ := hh
  have hne := nontrivial_of_mem_mem_ne hfx hx (fun he ↦ hp ⟨x, he⟩)
  have hcw : IsContinuum W := ⟨hne.coe_sort, isCompact_iff_compactSpace.mp hw.closed.isCompact,
    isConnected_iff_connectedSpace.mp hw.conn, inferInstance⟩
  have hd : IsDecomposableContinuum W := by
    by_contra hnd
    exact hn ⟨W, hw.closed.isCompact, hw.conn, ⟨hcw, hnd⟩, f x, mem_image_of_mem f hx, hfx⟩
  obtain ⟨_, A, B, ha, hca, hna, hb, hcb, hnb, he⟩ := hd
  obtain ⟨hA, hsA⟩ := lift_part A ha hca hna
  obtain ⟨hB, hsB⟩ := lift_part B hb hcb hnb
  refine ⟨_, _, hA, hB, hsA, hsB, ?_⟩
  rw [← image_union, he, image_univ, Subtype.range_coe]

/-- TBE-OP-0250, Bellamy's conjecture for tree-like metric continua. -/
public theorem proved : Opit2Ch18To37.BellamyTreeLikeMapHitsIndecomposableSubcontinuum :=
  fun _ _ ht _ hf ↦ hit_or_fixed (hereditary ht) hf

end TopologyByExample.OpenProblems.Solutions.TbeOp0250

end _Consolidated_016

-- Source: TbeOp0058/Dimension.lean
section _Consolidated_017

/-!
# Arbitrarily fine closed covers of a dendroid with no triple intersections

Remove each triple intersection in turn, shrinking the three sets over the
closed part left uncovered by all other members. A final shrinking gives a
closed cover whose interiors still cover the space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Metric
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

variable {X ι : Type} [MetricSpace X] {u : ι → Set X}

private theorem remove_triple (hX : IsDendroid X) (hu : ∀ i, IsOpen (u i))
    (hcov : ∀ x, ∃ i, x ∈ u i) {a b c : ι} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    ∃ v : ι → Set X, (∀ i, IsOpen (v i)) ∧ (∀ i, v i ⊆ u i) ∧
      (∀ x, ∃ i, x ∈ v i) ∧ ∀ x ∈ v a, x ∈ v b → x ∉ v c := by
  classical
  let Z := (⋃ i ∈ ({a, b, c} : Set ι)ᶜ, u i)ᶜ
  have hz : IsClosed Z := (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hu i).isClosed_compl
  have hsub : Z ⊆ u a ∪ u b ∪ u c := by
    intro x hx
    obtain ⟨i, hi⟩ := hcov x
    have : i ∈ ({a, b, c} : Set ι) := by
      by_contra hn
      exact hx (mem_iUnion₂.mpr ⟨i, hn, hi⟩)
    simp only [mem_insert_iff, mem_singleton_iff] at this
    rcases this with rfl | rfl | rfl
    · exact .inl (.inl hi)
    · exact .inl (.inr hi)
    · exact .inr hi
  obtain ⟨A, B, C, hA, hB, hC, ha, hb, hc, hcov', hdis⟩ :=
    shrink_triple hX (hu a) (hu b) (hu c) hz hsub
  let v (i : ι) := if i = a then A else if i = b then B else if i = c then C else u i
  have va : v a = A := by simp only [↓reduceIte, v]
  have vb : v b = B := by simp only [hab.symm, ↓reduceIte, v]
  have vc : v c = C := by simp only [hac.symm, ↓reduceIte, hbc.symm, v]
  refine ⟨v, ?_, ?_, ?_, by rw [va, vb, vc]; exact hdis⟩
  · intro i
    dsimp only [v]
    split_ifs <;> first | assumption | exact hu i
  · intro i
    dsimp only [v]
    split_ifs with hi hi' hi''
    · exact hi.symm ▸ ha
    · exact hi'.symm ▸ hb
    · exact hi''.symm ▸ hc
    · exact Subset.rfl
  · intro x
    by_cases hx : x ∈ Z
    · rcases hcov' hx with (hx | hx) | hx
      · exact ⟨a, va.symm ▸ hx⟩
      · exact ⟨b, vb.symm ▸ hx⟩
      · exact ⟨c, vc.symm ▸ hx⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (not_not.mp hx)
    simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hi
    exact ⟨i, by simpa only [hi.1, ↓reduceIte, hi.2.1, hi.2.2, v] using hxi⟩

private theorem remove_triples (hX : IsDendroid X) (hu : ∀ i, IsOpen (u i))
    (hcov : ∀ x, ∃ i, x ∈ u i) (s : Finset (ι × ι × ι)) :
    ∃ v : ι → Set X, (∀ i, IsOpen (v i)) ∧ (∀ i, v i ⊆ u i) ∧ (∀ x, ∃ i, x ∈ v i) ∧
      ∀ t ∈ s, ∀ x, x ∈ v t.1 → x ∈ v t.2.1 → x ∈ v t.2.2 →
        t.1 ≠ t.2.1 → t.1 ≠ t.2.2 → t.2.1 = t.2.2 := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨u, hu, fun _ ↦ Subset.rfl, hcov, by simp⟩
  | @insert t s _ ih =>
    obtain ⟨v, hv, hs, hc, horder⟩ := ih
    by_cases h : t.1 ≠ t.2.1 ∧ t.1 ≠ t.2.2 ∧ t.2.1 ≠ t.2.2
    · obtain ⟨w, hw, hwv, hwc, hd⟩ := remove_triple hX hv hc h.1 h.2.1 h.2.2
      refine ⟨w, hw, fun i ↦ (hwv i).trans (hs i), hwc, ?_⟩
      intro r hr x hx hy hz
      rcases Finset.mem_insert.mp hr with rfl | hr
      · exact (hd x hx hy hz).elim
      exact horder r hr x (hwv _ hx) (hwv _ hy) (hwv _ hz)
    · refine ⟨v, hv, hs, hc, ?_⟩
      intro r hr x hx hy hz
      rcases Finset.mem_insert.mp hr with rfl | hr
      · intro hab hac
        exact by_contra (fun hbc ↦ h ⟨hab, hac, hbc⟩)
      exact horder r hr x hx hy hz

/-- Every finite open cover of a dendroid has a pointwise shrinking of
multiplicity at most two. -/
theorem shrink_orderTwo [Finite ι] (hX : IsDendroid X) (hu : ∀ i, IsOpen (u i))
    (hcov : ∀ x, ∃ i, x ∈ u i) :
    ∃ v : ι → Set X, (∀ i, IsOpen (v i)) ∧ (∀ i, v i ⊆ u i) ∧
      (∀ x, ∃ i, x ∈ v i) ∧ OrderTwo v := by
  let : Fintype ι := Fintype.ofFinite ι
  obtain ⟨v, hv, hs, hc, horder⟩ := remove_triples hX hu hcov Finset.univ
  exact ⟨v, hv, hs, hc, fun x a b c ↦ horder (a, b, c) (Finset.mem_univ _) x⟩

/-- Dendroids have arbitrarily fine finite closed covers of multiplicity
at most two with interiors covering the space. -/
theorem fine_orderTwo (hX : IsDendroid X) {δ : ℝ} (hδ : 0 < δ) :
    ∃ (ι : Type) (_ : Finite ι) (F : ι → Set X), (∀ i, IsClosed (F i)) ∧
      (∀ x, ∃ i, x ∈ interior (F i)) ∧ (∀ i, ∀ x ∈ F i, ∀ y ∈ F i, dist x y < δ) ∧
      OrderTwo F := by
  let : CompactSpace X := hX.1.1.2.1
  obtain ⟨s, hsub⟩ := isCompact_univ.elim_finite_subcover (fun x : X ↦ ball x (δ / 3))
    (fun _ ↦ isOpen_ball) (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_ball_self (by positivity)⟩)
  let u (i : s) := ball i.val (δ / 3)
  have hcov : ∀ x, ∃ i, x ∈ u i := by
    intro x
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hsub (mem_univ x))
    exact ⟨⟨i, hi⟩, hxi⟩
  obtain ⟨v, hv, hs, hc, horder⟩ := shrink_orderTwo hX (fun _ ↦ isOpen_ball) hcov
  obtain ⟨w, hw, hwo, hwv⟩ := exists_iUnion_eq_closure_subset hv (fun _ ↦ toFinite _)
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hc x))
  refine ⟨s, inferInstance, fun i ↦ closure (w i), fun _ ↦ isClosed_closure, ?_, ?_, ?_⟩
  · intro x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, w i by rw [hw]; trivial)
    exact ⟨i, (hwo i).subset_interior_closure hi⟩
  · intro i x hx y hy
    have hx' : dist x i.val < δ / 3 := hs i (hwv i hx)
    have hy' : dist y i.val < δ / 3 := hs i (hwv i hy)
    linarith [dist_triangle_right x y i.val]
  · intro x i j k hi hj hk
    exact horder x i j k (hwv i hi) (hwv j hj) (hwv k hk)

end TopologyByExample.OpenProblems.Solutions.TbeOp0058

end
end _Consolidated_017

-- Source: TbeOp0172/Example.lean
section _Consolidated_018

/-!
# A homogeneous indecomposable metric continuum that is not circle-like

Take a generic sequence of finite graphs with connected bonding maps, construct
a pointed cofinal tower of finite covers, and identify adjacent threads.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Opit2Ch18To37

/-- A pointed cofinal tower exists over a generic tower with trivial initial stage. -/
theorem exists_towers :
    ∃ T : Tower, T.Generic ∧ Subsingleton (T.obj 0).V ∧ ∃ C : CoverTower T, C.Cofinal := by
  obtain ⟨T,hT,h0⟩ := Tower.exists_generic
  exact ⟨T,hT,h0,CoverTower.exists_cofinal T⟩

/-- Counterexample to circle-likeness in Lewis's Question 10. -/
theorem disproved : ¬ LewisHomogeneousIndecomposableIsCircleLike := by
  intro h
  obtain ⟨T,hT,h0,C,hc⟩ := exists_towers
  let ht : ∀ {x y z : C.seq.Point}, C.seq.Adj x y → C.seq.Adj y z → C.seq.Adj x z :=
    C.adj_trans hT
  let X := C.seq.Space ht
  let _ : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  have hi := CoverTower.indecomp hT hc ht
  exact C.not_circleLike hT h0 (C.seq.q ht) (C.seq.continuous_q ht)
    (fun _ _ => C.seq.q_eq_iff ht) (h X ⟨hi.1,inferInstance⟩ (C.homogeneous hT h0 hc) hi)

end TopologyByExample.OpenProblems.Solutions.TbeOp0172

end
end _Consolidated_018

-- Source: TbeOp0058.lean
section _Consolidated_019

/-!
# Knaster's small-retraction problem for dendroids

Start from a fine finite closed cover of order two with covering interiors.
The components form a compact tree graph. A finite graph retraction respecting
the member of the cover regroups these components into sets with compatible
connected cores. A finite hull inside the dendroid and a constrained extension
onto the hull give a retraction with small fibers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

/-- Every metric dendroid admits an ε-retraction onto a finite subtree
for every positive ε. -/
theorem knaster : KnasterDendroidEpsilonRetractionOntoSubtree := by
  intro X _ hX ε hε
  let : CompactSpace X := hX.1.1.2.1
  obtain ⟨ι, hι, F, hF, hc, hm, ho⟩ := fine_orderTwo hX (show 0 < ε / 4 by positivity)
  have hcov (x : X) : ∃ i, x ∈ F i := by
    obtain ⟨i, hi⟩ := hc x
    exact ⟨i, interior_subset hi⟩
  obtain ⟨κ, hκ, P, D, h⟩ :=
    cores_of_components F hF hcov hm (tree_of_orderTwo hX hF hc ho)
  have hr := h.smallRetraction hX
  rwa [show 4 * (ε / 4) = ε by ring] at hr

end TopologyByExample.OpenProblems.Solutions.TbeOp0058

end
end _Consolidated_019

-- Source: TbeOp0508/Products.lean
section _Consolidated_020

/-!
# Finite subsets with the Hausdorff metric

Use tuples with repetitions for compactness. An open cover of order two gives
a Vietoris cover whose members have multiplicity at most `2 ^ (n * 2)`,
since a set with at most `n` points can meet at most `n * 2` members of the
original cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Metric unitInterval TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0508

/-- Nonempty finite sets with the metric induced from the Hausdorff metric. -/
abbrev FiniteSets (X : Type) [MetricSpace X] (n : ℕ) :=
  {A : NonemptyCompacts X // (A : Set X).Finite ∧ (A : Set X).ncard ≤ n}

namespace FiniteSets

variable {X Y : Type} [MetricSpace X] [MetricSpace Y] {n : ℕ}

/-- Forget both subtype wrappers. -/
abbrev pts (A : FiniteSets X n) : Set X := A.val

/-- Equality is determined by the underlying sets of points. -/
theorem eq_of_pts {A B : FiniteSets X n} (h : pts A = pts B) : A = B :=
  Subtype.ext (NonemptyCompacts.ext h)

/-- The catalogue's symmetric product with its Vietoris topology. -/
noncomputable def homeomorph (X : Type) [MetricSpace X] [CompactSpace X] (n : ℕ) :
    SymmetricProductSpace X n ≃ₜ FiniteSets X n :=
  (vietoris X).subtype fun _ ↦ Iff.rfl

/-- Every finite set of size at most `n` is represented by the range of an `n`-tuple. -/
theorem tuple (A : FiniteSets X n) : ∃ p : Fin n → X, range p = pts A := by
  let : Fintype ↥(pts A) := A.property.1.fintype
  let : Nonempty ↥(pts A) := A.val.nonempty.to_subtype
  have h : Fintype.card ↥(pts A) ≤ Fintype.card (Fin n) := by
    rw [← Nat.card_eq_fintype_card, Nat.card_coe_set_eq, Fintype.card_fin]
    exact A.property.2
  obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le h
  refine ⟨fun i ↦ (Function.invFun e i).val, Subset.antisymm
    (range_subset_iff.mpr fun i ↦ (Function.invFun e i).property) ?_⟩
  intro x hx
  exact ⟨e ⟨x, hx⟩, congrArg Subtype.val (Function.leftInverse_invFun e.injective ⟨x, hx⟩)⟩

private def ofTuple (hn : 1 ≤ n) (p : Fin n → X) : FiniteSets X n :=
  ⟨⟨⟨range p, (finite_range p).isCompact⟩, ⟨_, mem_range_self (⟨0, hn⟩ : Fin n)⟩⟩,
    finite_range p, by
      change (range p).ncard ≤ n
      rw [← image_univ]
      exact (ncard_image_le (f := p)).trans_eq ((ncard_univ _).trans (Nat.card_fin n))⟩

/-- A positive symmetric product of a nonempty space is nonempty. -/
theorem inhabited [Nonempty X] (hn : 1 ≤ n) : Nonempty (FiniteSets X n) :=
  ⟨ofTuple hn (fun _ ↦ Classical.arbitrary X)⟩

/-- Compactness follows by continuously mapping the compact space of tuples onto
the symmetric product. -/
theorem compact [CompactSpace X] (hn : 1 ≤ n) : CompactSpace (FiniteSets X n) := by
  have hc : Continuous (ofTuple (X := X) hn) := by
    apply continuous_induced_rng.mpr
    apply continuous_induced_rng.mpr
    exact TopologicalSpace.vietoris.continuous_range_of_finite
  have hs : Function.Surjective (ofTuple (X := X) hn) := by
    intro A
    obtain ⟨p, hp⟩ := tuple A
    exact ⟨p, eq_of_pts hp⟩
  exact ⟨hs.range_eq ▸ isCompact_range hc⟩

/-- Direct image of a finite subset under a continuous map. -/
def push (f : X → Y) (hf : Continuous f) (A : FiniteSets X n) : FiniteSets Y n :=
  ⟨A.val.map f hf, A.property.1.image _, (ncard_image_le A.property.1).trans A.property.2⟩

/-- Continuity of direct image. -/
theorem continuous_push {f : X → Y} (hf : Continuous f) :
    Continuous (push (n := n) f hf) :=
  (hf.nonemptyCompacts_map.comp continuous_subtypeVal).subtype_mk _

/-- The homotopy induced on finite sets by a homotopy of points. -/
def lift (H : I × X → X) (hc : Continuous H) (p : I × FiniteSets X n) : FiniteSets X n :=
  push (fun x ↦ H (p.1, x)) (hc.comp (continuous_const.prodMk continuous_id)) p.2

/-- Continuity of an induced homotopy, including the time parameter. -/
theorem continuous_lift {H : I × X → X} (hc : Continuous H) :
    Continuous (lift (n := n) H hc) := by
  have h : Continuous (fun p : I × FiniteSets X n ↦ p.2.val) :=
    continuous_snd.subtypeVal
  exact (h.nonemptyCompacts_map' (g := fun p x ↦ H (p.1, x))
    (hc.comp (continuous_fst.fst.prodMk continuous_snd))).subtype_mk _

/-- The Vietoris neighborhood given by a family of subsets. -/
def basic {ι : Type} (V : ι → Set X) : Set (FiniteSets X n) :=
  {A | pts A ⊆ ⋃ i, V i} ∩ ⋂ i, {A | (pts A ∩ V i).Nonempty}

/-- A finite family of open sets gives an open Vietoris neighborhood. -/
theorem isOpen_basic {ι : Type} [Finite ι] {V : ι → Set X} (ho : ∀ i, IsOpen (V i)) :
    IsOpen (basic (n := n) V) :=
  ((NonemptyCompacts.isOpen_subsets_of_isOpen (isOpen_iUnion ho)).preimage
    continuous_subtypeVal).inter (isOpen_iInter_of_finite fun i ↦
      (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen (ho i)).preimage continuous_subtypeVal)

private theorem close {ι : Type} {V : ι → Set X} {η : ℝ}
    (hd : ∀ i, ∀ x ∈ V i, ∀ y ∈ V i, dist x y ≤ η)
    {A B : FiniteSets X n} (ha : A ∈ basic V) (hb : B ∈ basic V) :
    ∀ x ∈ pts A, ∃ y ∈ pts B, dist x y ≤ η := by
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (ha.1 hx)
  obtain ⟨y, hy, hy'⟩ := mem_iInter.mp hb.2 i
  exact ⟨y, hy, hd i _ hi _ hy'⟩

private theorem fine_of_orderTwo {η : ℝ} (hη : 0 < η) {ι : Type} [Finite ι]
    (V : ι → Set X) (ho : ∀ i, IsOpen (V i)) (hc : ∀ x, ∃ i, x ∈ V i)
    (hd : ∀ i, ∀ x ∈ V i, ∀ y ∈ V i, dist x y ≤ η) (ht : TbeOp0058.OrderTwo V) :
    ∃ (J : Type) (_ : Finite J) (U : J → Set (FiniteSets X n)),
      (∀ j, IsOpen (U j)) ∧ (∀ A, ∃ j, A ∈ U j) ∧
      (∀ j, ∀ A ∈ U j, ∀ B ∈ U j, dist A B ≤ η) ∧
      ∀ s : Finset J, ∀ A, (∀ j ∈ s, A ∈ U j) → s.card ≤ 2 ^ (n * 2) := by
  classical
  let : Fintype ι := Fintype.ofFinite _
  let U (s : Finset ι) := basic (n := n) fun i : s ↦ V i.val
  refine ⟨Finset ι, inferInstance, U, fun _ ↦ isOpen_basic fun _ ↦ ho _, ?_, ?_, ?_⟩
  · intro A
    let s := Finset.univ.filter fun i ↦ (pts A ∩ V i).Nonempty
    refine ⟨s, ?_, mem_iInter.mpr fun i ↦ (Finset.mem_filter.mp i.property).2⟩
    intro x hx
    obtain ⟨i, hi⟩ := hc x
    exact mem_iUnion.mpr ⟨⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, x, hx, hi⟩⟩, hi⟩
  · intro s A ha B hb
    exact hausdorffDist_le_of_mem_dist hη.le
      (close (fun i : s ↦ hd i.val) ha hb) (close (fun i : s ↦ hd i.val) hb ha)
  · intro s A hs
    obtain ⟨p, hp⟩ := tuple A
    let F (k : Fin n) := Finset.univ.filter fun i ↦ p k ∈ V i
    have htwo (k : Fin n) : (F k).card ≤ 2 := by
      by_contra! h
      obtain ⟨a, ha, b, hb, c, hc, hab, hac, hbc⟩ := Finset.two_lt_card.mp h
      exact hbc (ht _ _ _ _ (Finset.mem_filter.mp ha).2 (Finset.mem_filter.mp hb).2
        (Finset.mem_filter.mp hc).2 hab hac)
    let t := Finset.univ.biUnion F
    have ht : t.card ≤ n * 2 := by
      calc
        t.card ≤ ∑ k, (F k).card := Finset.card_biUnion_le
        _ ≤ ∑ _k : Fin n, 2 := Finset.sum_le_sum fun _ _ ↦ htwo _
        _ = n * 2 := by simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin,
            Nat.nsmul_eq_mul]
    have hsub : s ⊆ t.powerset := by
      intro J hJ
      apply Finset.mem_powerset.mpr
      intro i hi
      obtain ⟨x, hx, hv⟩ := mem_iInter.mp (hs J hJ).2 (⟨i, hi⟩ : J)
      obtain ⟨k, rfl⟩ := (hp.symm ▸ hx : x ∈ range p)
      exact Finset.mem_biUnion.mpr ⟨k, Finset.mem_univ _, Finset.mem_filter.mpr
        ⟨Finset.mem_univ _, hv⟩⟩
    exact (Finset.card_le_card hsub).trans
      ((Finset.card_powerset _).le.trans (Nat.pow_le_pow_right (by decide) ht))

/-- On a subspace of a dendroid the symmetric product admits arbitrarily fine
covers with a uniform bound on multiplicity. -/
theorem fine (hX : IsDendroid X) (T : Set X) (n : ℕ) :
    Fine (FiniteSets T n) (2 ^ (n * 2)) := by
  intro η hη
  obtain ⟨ι, _, F, _, hcov, hd, ht⟩ := TbeOp0058.fine_orderTwo hX hη
  refine fine_of_orderTwo hη (fun i ↦ Subtype.val ⁻¹' interior (F i))
    (fun _ ↦ isOpen_interior.preimage continuous_subtypeVal) (fun x ↦ hcov x.val)
    (fun i x hx y hy ↦ (hd i _ (interior_subset hx) _ (interior_subset hy)).le) ?_
  exact fun x i j k hi hj hk ↦ ht x.val i j k (interior_subset hi)
    (interior_subset hj) (interior_subset hk)

end FiniteSets

end TopologyByExample.OpenProblems.Solutions.TbeOp0508

end
end _Consolidated_020

-- Source: TbeOp0718/Prescribed.lean
section _Consolidated_021

/-!
# Covers of dendroids with prescribed points in the connected cores

This adapts the component graph argument of TBE-OP-0058, in particular its
OrderTwo and Components modules. We keep the path information in the
construction so that the finite graph retraction can fix every vertex on
the paths from the root to a prescribed finite collection of vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace unitInterval
open TopologyByExample.OpenProblems.Solutions.TbeOp0058

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0718

variable {X ι : Type} [MetricSpace X] {F : ι → Set X}

private theorem piece_order (h : OrderTwo F) (x : X) (v w u : Vertices F)
    (hv : x ∈ piece F v) (hw : x ∈ piece F w) (hu : x ∈ piece F u)
    (hn : v ≠ w) (hn' : v ≠ u) : w = u := by
  obtain ⟨⟨i, a, ha⟩, hv', ea⟩ := hv
  obtain ⟨⟨j, b, hb⟩, hw', eb⟩ := hw
  obtain ⟨⟨k, c, hc⟩, hu', ec⟩ := hu
  change a = x at ea
  change b = x at eb
  change c = x at ec
  subst a b c
  change ConnectedComponents.mk _ = v at hv'
  change ConnectedComponents.mk _ = w at hw'
  change ConnectedComponents.mk _ = u at hu'
  have hij : i ≠ j := by rintro rfl; exact hn (hv'.symm.trans hw')
  have hik : i ≠ k := by rintro rfl; exact hn' (hv'.symm.trans hu')
  obtain rfl := h x i j k ha hb hc hij hik
  exact hw'.symm.trans hu'

private theorem finite_path_cover (hcov : ∀ x, ∃ i, x ∈ interior (F i))
    (p : I → X) (hp : Continuous p) :
    ∃ A : Set (Vertices F), A.Finite ∧ range p ⊆ ⋃ v ∈ A, piece F v := by
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have h (t : I) : ∃ (U : Set I) (v : Vertices F),
      IsOpen U ∧ t ∈ U ∧ ∀ s ∈ U, p s ∈ piece F v := by
    obtain ⟨i, hi⟩ := hcov (p t)
    obtain ⟨U, ⟨hu, ht, hc⟩, hs⟩ := (LocallyConnectedSpace.open_connected_basis t).mem_iff.mp
      ((isOpen_interior.preimage hp).mem_nhds hi)
    let q : U → Pieces F := fun u ↦ ⟨i, p u, interior_subset (hs u.property)⟩
    have hq : Continuous q :=
      continuous_sigmaMk.comp ((hp.comp continuous_subtypeVal).subtype_mk _)
    let : ConnectedSpace U := isConnected_iff_connectedSpace.mp hc
    let a : U := ⟨t, ht⟩
    refine ⟨U, ConnectedComponents.mk (q a), hu, ht, ?_⟩
    intro s hsu
    let b : U := ⟨s, hsu⟩
    refine ⟨q b, ?_, rfl⟩
    apply ConnectedComponents.coe_eq_coe'.mpr
    exact (isConnected_range hq).subset_connectedComponent (mem_range_self a) (mem_range_self b)
  choose U v hu ht hs using h
  obtain ⟨s, hsub⟩ := isCompact_univ.elim_finite_subcover U hu
    (fun t _ ↦ mem_iUnion.mpr ⟨t, ht t⟩)
  refine ⟨v '' s, s.finite_toSet.image _, ?_⟩
  rintro _ ⟨t, rfl⟩
  obtain ⟨u, hu', htu⟩ := mem_iUnion₂.mp (hsub (mem_univ t))
  exact mem_iUnion₂.mpr ⟨v u, ⟨u, hu', rfl⟩, hs u t htu⟩

variable [CompactSpace X] [Finite ι]

/-- The contact graph of the components of a closed cover with no triple
intersections, whose interiors cover the dendroid, has the required geometry. -/
private theorem graph_of_orderTwo (hX : IsDendroid X) (hF : ∀ i, IsClosed (F i))
    (hcov : ∀ x, ∃ i, x ∈ interior (F i)) (h : OrderTwo F) :
    ∃ G : RootedGraph (Vertices F), G.adj = touch F ∧ G.Paths ∧ Nonempty G.Geometry := by
  let : ∀ i, CompactSpace ↥(F i) := fun i ↦ isCompact_iff_compactSpace.mp (hF i).isCompact
  let : SecondCountableTopology (Vertices F) :=
    secondCountable_of_compact_surjection ConnectedComponents.continuous_coe
      ConnectedComponents.surjective_coe
  have hclosed : IsClosed {p : Vertices F × X | p.2 ∈ piece F p.1} := by
    let q : Pieces F → Vertices F × X := fun a ↦ (ConnectedComponents.mk a, point F a)
    have hq : Continuous q := ConnectedComponents.continuous_coe.prodMk (continuous_point F)
    have he : {p : Vertices F × X | p.2 ∈ piece F p.1} = range q := by
      ext ⟨v, x⟩
      constructor
      · rintro ⟨a, ha, hx⟩
        exact ⟨a, Prod.ext ha hx⟩
      · rintro ⟨a, e⟩
        exact ⟨a, congrArg Prod.fst e, congrArg Prod.snd e⟩
    rw [he]
    exact (isCompact_range hq).isClosed
  let d : Family X (Vertices F) :=
    ⟨piece F, hclosed, connected_piece F, piece_order h, finite_path_cover hcov⟩
  obtain ⟨x, _, _⟩ := hX.1.1.1.exists_pair_ne
  obtain ⟨i, hi⟩ := hcov x
  let o : Vertices F := ConnectedComponents.mk (α := Pieces F) ⟨i, x, interior_subset hi⟩
  exact ⟨d.graph o, rfl, d.paths hX o, ⟨(d.paths hX o).geometry (d.cuts hX o) (d.no_ray hX o)⟩⟩

omit [Finite ι] in
/-- Fixing all ancestors of finitely many chosen vertices preserves them in
the image of a color-preserving retraction. -/
private theorem selected_retraction {V : Type} [TopologicalSpace V] [CompactSpace V]
    [TotallySeparatedSpace V] [ZeroDimensionalSpace V] {G : RootedGraph V}
    (t : G.Paths) (g : G.Geometry) {c : V → ι} (hc : IsLocallyConstant c)
    {A : Set V} (ha : A.Finite) :
    ∃ f, G.Good c ({G.root} ∪ ⋃ v ∈ A, {w | G.ancestor w v}) univ f ∧
      (∀ x, f (f x) = f x) ∧ A ⊆ range f := by
  let S := {G.root} ∪ ⋃ v ∈ A, {w | G.ancestor w v}
  have hs : S.Finite := (finite_singleton _).union (ha.biUnion fun v _ ↦ t.finite v)
  have hd : G.Down S := by
    rintro x y (hx | hx) hy
    · have he : x = G.root := hx
      subst x
      exact .inl (G.minimal y hy)
    obtain ⟨v, hv, hxv⟩ := mem_iUnion₂.mp hx
    exact .inr (mem_iUnion₂.mpr ⟨v, hv, t.trans y x v hy hxv⟩)
  obtain ⟨f, hf, he⟩ := RootedGraph.exists_retraction g hc hs hd (.inl rfl)
  exact ⟨f, hf, he, fun v hv ↦ ⟨v, hf.fixes (.inr (mem_iUnion₂.mpr ⟨v, hv, t.refl v⟩))⟩⟩

/-- The union of the cores of a fine finite closed cover can be required to
contain any given finite subset of the dendroid. -/
theorem prescribed_cores (hX : IsDendroid X) {A : Set X} (ha : A.Finite)
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ (κ : Type) (_ : Finite κ) (P D : κ → Set X), CoreCover P D δ ∧ A ⊆ ⋃ i, D i := by
  obtain ⟨η, hη, E, hE, hi, hmesh, ho⟩ := fine_orderTwo hX hδ
  have hcov (x : X) : ∃ i, x ∈ E i := by
    obtain ⟨i, hi'⟩ := hi x
    exact ⟨i, interior_subset hi'⟩
  let : ∀ i, CompactSpace ↥(E i) := fun i ↦ isCompact_iff_compactSpace.mp (hE i).isCompact
  obtain ⟨c, hc, hcolor⟩ := exists_colors E
  obtain ⟨G, hg, t, ⟨g⟩⟩ := graph_of_orderTwo hX hE hi ho
  choose j hj using hcov
  let a (x : X) : Pieces E := ⟨j x, x, hj x⟩
  let q : Pieces E → Vertices E := ConnectedComponents.mk
  obtain ⟨f, hf, he, hfix⟩ := selected_retraction t g hc (ha.image (q ∘ a))
  let κ := range f
  let : Finite κ := hf.lc.range_finite
  let P (i : κ) := point E '' {a : Pieces E | f (q a) = i.val}
  let D (i : κ) := piece E i.val
  have hsub (i : κ) : P i ⊆ E (c i.val) := by
    rintro _ ⟨a, ha, rfl⟩
    rw [← show f (q a) = i.val from ha, hf.color _ (mem_univ _), hcolor a]
    exact a.2.property
  refine ⟨κ, inferInstance, P, D, ?_, ?_⟩
  swap
  · intro x hx
    exact mem_iUnion.mpr ⟨⟨q (a x), hfix (mem_image_of_mem _ hx)⟩, a x, rfl, rfl⟩
  refine ⟨?_, ?_, ?_, fun i ↦ compact_piece E hE i.val,
    fun i ↦ connected_piece E i.val, ?_, ?_⟩
  · intro i
    have hp : IsClosed {a : Pieces E | f (q a) = i.val} :=
      (hf.lc.comp_continuous ConnectedComponents.continuous_coe).isClosed_fiber _
    exact (hp.isCompact.image (continuous_point E)).isClosed
  · intro x
    let a : Pieces E := ⟨j x, x, hj x⟩
    exact ⟨⟨f (q a), mem_range_self _⟩, a, rfl, rfl⟩
  · exact fun i x hx y hy ↦ hmesh _ x (hsub i hx) y (hsub i hy)
  · rintro ⟨_, v, rfl⟩ _ ⟨a, ha, rfl⟩
    refine ⟨a, ?_, rfl⟩
    change f (q a) = f v
    rw [show q a = f v from ha, he]
  · rintro i j ⟨x, ⟨a, ha, ea⟩, b, hb, eb⟩
    have e : touch E (q a) (q b) := ⟨x, ⟨a, rfl, ea⟩, b, rfl, eb⟩
    have h := hf.edge (q a) (mem_univ _) (q b) (mem_univ _)
    rw [hg, show f (q a) = i.val from ha, show f (q b) = j.val from hb] at h
    exact h e

end TopologyByExample.OpenProblems.Solutions.TbeOp0718

end
end _Consolidated_021
