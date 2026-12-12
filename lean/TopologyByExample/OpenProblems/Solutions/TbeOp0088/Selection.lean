/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0088.Order
public import Mathlib.Analysis.Convex.PartitionOfUnity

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
  · have gp : (g p).val = 0 := by simp [g]
    have gq : (g q).val = 1 := by simp [g, hd.ne']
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
