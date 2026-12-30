/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import all TopologyByExample.OpenProblems.Resolved.TreeCharts
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import TopologyByExample.Theorems.DendriteC2.Median
import Mathlib.Topology.TietzeExtension
import Mathlib.Tactic.Linarith
import all TopologyByExample.OpenProblems.Resolved.TbeOp4241
import TopologyByExample.OpenProblems.Resolved.HyperspaceLocal
import Mathlib.Tactic

/-!
# The space of continuous selections on a dendrite

We identify this space with the single-valued part of a compact space of closed relations.
A relation has nonempty connected fibres, each contained in the continuum at which it is
evaluated. Local connectedness of the domain makes these conditions closed.

To approximate a relation we minimize a continuous objective on the dendrite, then project
the minimizer into the prescribed continuum. The objective tests distance to every
subcontinuum, penalizing departures from the relation. A second term draws the minimizer
toward a continuous function whose graph is increasingly dense. This gives both directions
of Vietoris convergence. The construction also gives a retraction onto the compact space
by allowing small errors in the distance profile of the relation.

Single-valued relations can be enlarged over a sequence of arcs to encode a Hilbert cube
point in the widths of the resulting fibres. Together with the approximation and a scaling
action on the dendrite, this lets us use the compact recognition theorem of TbeOp4241.
Finally a back-and-forth construction using controlled Z-set unknotting matches the
multivalued relations with the pseudo-boundary of the Hilbert cube.


This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.DendriteC2 TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2904


open Unknot unitInterval
open TbeOp4241

noncomputable section

private def Moves {M : Type} [TopologicalSpace M] (S : Set M) : Prop :=
  (∃ H : M × I → M, Continuous H ∧ (∀ x, H (x, 0) = x) ∧
    ∀ x t, t ≠ 0 → H (x, t) ∈ S) ∧
  ∃ J : (S × Cube) × I → M, Continuous J ∧ (∀ x, J (x, 0) = x.1.val) ∧
    (∀ x t, t ≠ 0 → J (x, t) ∉ S) ∧
    ∀ x y t u, t ≠ 0 → u ≠ 0 → J (x, t) = J (y, u) → x.2 = y.2

section

open Metric

variable {M T : Type} [MetricSpace M] [CompactSpace M] [MetricSpace T] [CompactSpace T]

omit [CompactSpace M] in
private lemma weight (A : Set M) (ha : IsClosed A) :
    ∃ w : M → ℝ, Continuous w ∧ (∀ x, 0 ≤ w x) ∧ ∀ x, w x = 0 ↔ x ∈ A := by
  rcases A.eq_empty_or_nonempty with rfl | h
  · exact ⟨fun _ ↦ 1, continuous_const, fun _ ↦ zero_le_one, by simp⟩
  exact ⟨fun x ↦ infDist x A, continuous_infDist_pt _, fun _ ↦ infDist_nonneg,
    fun _ ↦ (ha.mem_iff_infDist_zero h).symm⟩

omit [CompactSpace T] [CompactSpace M] in
private lemma tiny {J : M × I → T} (cj : Continuous J)
    {r : M → ℝ} (cr : Continuous r) (hr : ∀ x, 0 < r x) :
    ∃ u : M → I, Continuous u ∧ (∀ x, u x ≠ 0) ∧
      ∀ x, dist (J (x, u x)) (J (x, 0)) < r x := by
  let B := {p : M × I | r p.1 ≤ dist (J p) (J (p.1, 0))}
  have hb : IsClosed B := isClosed_le (cr.comp continuous_fst)
    (cj.dist (cj.comp (continuous_fst.prodMk continuous_const)))
  classical
  by_cases hn : B.Nonempty
  swap
  · exact ⟨fun _ ↦ 1, continuous_const, fun _ ↦ one_ne_zero,
      fun x ↦ lt_of_not_ge fun h ↦ hn ⟨(x, 1), h⟩⟩
  let w (p : M × I) := infDist p B
  have cw : Continuous w := continuous_infDist_pt _
  have hw (p) : 0 ≤ w p := infDist_nonneg
  have hw' (p) : w p = 0 ↔ p ∈ B := (hb.mem_iff_infDist_zero hn).symm
  let u (x : M) : I := ⟨min 1 (w (x, 0)/2),
    le_min zero_le_one (div_nonneg (hw _) zero_le_two), min_le_left _ _⟩
  have hu (x : M) : 0 < w (x, 0) := lt_of_le_of_ne (hw _) fun he ↦ (hr x).not_ge
    (by simpa only [dist_self] using
      (show r x ≤ dist (J (x, 0)) (J (x, 0)) from (hw' _).mp he.symm))
  refine ⟨u, by unfold u; fun_prop, fun x ↦ ?_, fun x ↦ ?_⟩
  · exact (show (0 : I) < u x from lt_min zero_lt_one (half_pos (hu x))).ne'
  by_contra! hn
  have h : (x, u x) ∈ B := hn
  have hd : w (x, 0) ≤ dist (x, (0 : I)) (x, u x) := infDist_le_dist_of_mem h
  rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg, dist_comm] at hd
  change w (x, 0) ≤ dist (u x : ℝ) 0 at hd
  rw [Real.dist_eq, sub_zero, abs_of_nonneg (u x).property.1] at hd
  exact (half_lt_self (hu x)).not_ge (hd.trans (min_le_right _ _))


private lemma avoid {S : Set M} (h : Moves S) {C : Set M} (hc : IsClosed C)
    (hs : C ⊆ Sᶜ) : IsZSet C := by
  obtain ⟨H, ch, h0, h1⟩ := h.1
  apply z_of_approx hc
  intro ε he
  obtain ⟨t, ct, ht, hm⟩ := tiny ch continuous_const (fun _ ↦ he)
  exact ⟨fun x ↦ H (x, t x), ch.comp (continuous_id.prodMk ct),
    fun x hx ↦ hs hx (h1 _ _ (ht x)), fun x ↦ by simpa only [h0] using hm x⟩

set_option maxHeartbeats 600000 in
-- Assemble the two perturbations on the complement of the fixed set.
private lemma relative {S : Set M} (h : Moves S) (f : T → M) (cf : Continuous f)
    (A : Set T) (ha : IsClosed A) (hi : InjOn f A) (hs : MapsTo f A Sᶜ)
    {ε : ℝ} (he : 0 < ε) :
    ∃ g : T → M, Continuous g ∧ Injective g ∧ IsZSet (range g) ∧
      (∀ x, g x ∉ S) ∧ EqOn g f A ∧ ∀ x, dist (g x) (f x) < ε := by
  classical
  obtain ⟨H, ch, h0, h1⟩ := h.1
  obtain ⟨J, cj, j0, j1, jc⟩ := h.2
  obtain ⟨w, cw, hw, ew⟩ := weight A ha
  obtain ⟨v, cv, hv, ev⟩ := weight _ (ha.isCompact.image cf).isClosed
  let r (x : T) := min (ε / 3) (w x)
  have cr : Continuous r := continuous_const.min cw
  have hr (x : T) : 0 ≤ r x := le_min (by positivity) (hw _)
  have hr' (x : ↥(Aᶜ)) : 0 < r x := lt_min (by positivity)
    (lt_of_le_of_ne (hw _) fun he' ↦ x.property ((ew _).mp he'.symm))
  let F : ↥(Aᶜ) → M := f ∘ Subtype.val
  have cF : Continuous F := cf.comp continuous_subtypeVal
  obtain ⟨t, ct, ht, mt⟩ := tiny (ch.comp (cF.prodMap continuous_id))
    (cr.comp continuous_subtypeVal) hr'
  let G (x : ↥(Aᶜ)) : S := ⟨H (F x, t x), h1 _ _ (ht x)⟩
  have cG : Continuous G := (ch.comp (cF.prodMk ct)).subtype_mk _
  obtain ⟨e, ie⟩ := PiNatEmbed.exists_embedding_to_hilbert_cube (X := T)
  let B (x : ↥(Aᶜ)) := (G x, e x)
  have cb : Continuous B := cG.prodMk (ie.continuous.comp continuous_subtypeVal)
  have nb (x : ↥(Aᶜ)) : 0 < v (G x) := by
    apply lt_of_le_of_ne (hv _)
    intro hh
    obtain ⟨y, hy, hy'⟩ := (ev _).mp hh.symm
    exact hs hy (hy'.symm ▸ (G x).property)
  let V (z : ↥(Aᶜ) × I) := J (B z.1, z.2)
  have cV : Continuous V := cj.comp (cb.prodMap continuous_id)
  obtain ⟨u, cu, hu, mu⟩ := tiny (cV.prodMk (cv.comp cV))
    ((cr.comp continuous_subtypeVal).min (cv.comp (continuous_subtypeVal.comp cG)))
    (fun x ↦ lt_min (hr' x) (nb x))
  let b (x : ↥(Aᶜ)) := V (x, u x)
  have hb (x : ↥(Aᶜ)) : dist (b x) (G x) < r x ∧ dist (v (b x)) (v (G x)) < v (G x) := by
    have hh := mu x
    have h' : V (x, 0) = G x := j0 _
    simp only [comp_apply, Prod.dist_eq, h', max_lt_iff, lt_min_iff] at hh
    exact ⟨hh.1.1, hh.2.2⟩
  have hnb (x : ↥(Aᶜ)) : b x ∉ f '' A := by
    intro hx
    have hh := (hb x).2
    rw [(ev _).mpr hx, Real.dist_eq, zero_sub, abs_neg, abs_of_pos (nb x)] at hh
    exact lt_irrefl _ hh
  let g (x : T) := if hx : x ∈ A then f x else b ⟨x, hx⟩
  have ga : EqOn g f A := fun _ hx ↦ dite_eq_left hx
  have gb (x : T) (hx : x ∉ A) : g x = b ⟨x, hx⟩ := dite_eq_right hx
  have gm (x) : dist (g x) (f x) ≤ 2 * r x := by
    by_cases hx : x ∈ A
    · rw [ga hx, dist_self]
      exact mul_nonneg zero_le_two (hr x)
    let y : ↥(Aᶜ) := ⟨x, hx⟩
    have hh : dist (G y).val (f x) < r x := by
      simpa only [comp_apply, Prod.map_apply, id_eq, h0, F, G, y] using mt y
    rw [gb x hx]
    exact (dist_triangle _ (G y).val _).trans
      ((add_le_add (hb y).1.le hh.le).trans_eq (by ring))
  have cg : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro x
    by_cases hx : x ∈ A
    · rw [ContinuousAt, ga hx, Metric.tendsto_nhds]
      intro η hη
      have hz : r x = 0 := min_eq_right (by rw [(ew _).mpr hx]; positivity) |>.trans
        ((ew _).mpr hx)
      have hlt : 2 * r x + dist (f x) (f x) < η := by simpa [hz]
      filter_upwards [(isOpen_lt ((continuous_const.mul cr).add
        (cf.dist continuous_const)) continuous_const).mem_nhds hlt] with y hy
      exact (dist_triangle _ (f y) _).trans_lt
        ((add_le_add_left (gm y) _).trans_lt hy)
    apply ha.isOpen_compl.continuousOn_iff.mp _ (show x ∈ Aᶜ from hx)
    rw [continuousOn_iff_continuous_domRestrict]
    exact (cV.comp (continuous_id.prodMk cu)).congr fun y ↦ (gb y y.property).symm
  have ng (x) : g x ∉ S := by
    by_cases hx : x ∈ A
    · rw [ga hx]; exact hs hx
    rw [gb x hx]
    exact j1 _ _ (hu _)
  refine ⟨g, cg, ?_, avoid h (isCompact_range cg).isClosed
    (by rintro _ ⟨x, rfl⟩; exact ng x), ng, ga, fun x ↦ (gm x).trans_lt ?_⟩
  · intro x y hxy
    by_cases hx : x ∈ A <;> by_cases hy : y ∈ A
    · exact hi hx hy ((ga hx).symm.trans (hxy.trans (ga hy)))
    · rw [ga hx, gb _ hy] at hxy
      exact (hnb ⟨y, hy⟩ ⟨x, hx, hxy⟩).elim
    · rw [ga hy, gb _ hx] at hxy
      exact (hnb ⟨x, hx⟩ ⟨y, hy, hxy.symm⟩).elim
    rw [gb _ hx, gb _ hy] at hxy
    exact ie.injective (jc _ _ _ _ (hu _) (hu _) hxy)
  linarith only [show r x ≤ ε / 3 from min_le_left _ _, he]


private lemma dense_marks {S : Set M} (h : Moves S) (T : Type)
    [TopologicalSpace T] [CompactSpace T] [MetrizableSpace T] :
    Dense {g : C(T, M) | IsClosedEmbedding g ∧ IsZSet (range g)} := by
  let _ := metrizableSpaceMetric T
  rw [Metric.dense_iff]
  intro f ε he
  obtain ⟨g, cg, gi, gz, -, -, hm⟩ := relative h f f.continuous ∅ isClosed_empty
    (injOn_empty _) (mapsTo_empty _ _) he
  exact ⟨⟨g, cg⟩, (ContinuousMap.dist_lt_iff he).mpr hm, cg.isClosedEmbedding gi, gz⟩

private def Absorbs (S : Set Cube) : Prop :=
  (∀ A, IsClosed A → A ⊆ S → IsZSet A) ∧
    ∀ A C, IsZSet C → IsClosed A → A ⊆ S → ∀ U ∈ 𝓝 (Homeomorph.refl Cube),
      ∃ h ∈ U, EqOn h id A ∧ MapsTo h C S

private lemma absorbs {S : Set M} (h : Moves S) (e : Cube ≃ₜ M) :
    Absorbs ((e ⁻¹' S)ᶜ) := by
  have hz (A : Set Cube) (ha : IsClosed A) (hs : A ⊆ (e ⁻¹' S)ᶜ) : IsZSet A := by
    have h' := avoid h (e.isClosedMap _ ha) (by
      rintro _ ⟨x, hx, rfl⟩; exact hs hx)
    simpa only [Homeomorph.image_symm, preimage_image_eq _ e.injective]
      using transportZ e.symm h'
  refine ⟨hz, fun A C hc ha hs U hu ↦ ?_⟩
  let B := A ∪ C
  have hb : IsZSet B := (hz _ ha hs).union hc
  have : CompactSpace B := isCompact_iff_compactSpace.mp hb.1.isCompact
  let _ := metrizableSpaceMetric Cube
  obtain ⟨D, ε, he, hh⟩ := controlled_unknotting (K := B) hu
  obtain ⟨δ, hd, hm⟩ := compact_control
    (isOpen_close (e.symm.continuous.comp continuous_fst)
      (e.symm.continuous.comp continuous_snd) D ε)
    (fun x ↦ Close.refl _ he _)
  let f : B → M := e ∘ Subtype.val
  obtain ⟨g, cg, gi, gz, gn, ge, gh⟩ := relative h f
    (e.continuous.comp continuous_subtypeVal) (Subtype.val ⁻¹' A)
    (ha.preimage continuous_subtypeVal) (e.injective.comp Subtype.val_injective).injOn
    (fun _ hx ↦ hs hx) hd
  have vg : IsZEmbedding (⟨Subtype.val, continuous_subtypeVal⟩ : C(B, Cube)) :=
    ⟨hb.1.isClosedEmbedding_subtypeVal, by
      change IsZSet (range (Subtype.val : B → Cube)); rwa [Subtype.range_coe]⟩
  obtain ⟨k, hk, hh'⟩ := hh _ _ vg (toZ e.symm cg gi gz) (by
    intro x
    have hl : Close D ε (e.symm (g x)) (e.symm (f x)) := hm _ _ (gh x)
    simpa only [f, comp_apply, Homeomorph.symm_apply_apply, ContinuousMap.coe_mk] using hl)
  have kx (x : Cube) (hx : x ∈ B) : k x = e.symm (g ⟨x, hx⟩) := hh' ⟨x, hx⟩
  exact ⟨k, hk, fun x hx ↦ by
    rw [kx x (Or.inl hx), ge (show (⟨x, Or.inl hx⟩ : B) ∈ Subtype.val ⁻¹' A from hx)]
    exact e.symm_apply_apply x, fun x hx ↦ by
      change e (k x) ∉ S
      rw [kx x (Or.inr hx), e.apply_symm_apply]
      exact gn _⟩


private lemma extend_once {S T : Set Cube} (hs : Absorbs S) (ht : Absorbs T)
    {A B C : Set Cube} (ha : IsClosed A) (hb : IsClosed B) (hc : IsClosed C)
    (_ha' : A ⊆ S) (hb' : B ⊆ T) (hc' : C ⊆ S) (h : Cube ≃ₜ Cube)
    (hf : MapsTo h A T) (_hg : MapsTo h.symm B S) {U : Set (Cube ≃ₜ Cube)}
    (hu : U ∈ 𝓝 h) :
    ∃ k ∈ U, EqOn k h A ∧ EqOn k.symm h.symm B ∧ MapsTo k (A ∪ C) T := by
  have ht' : h '' A ∪ B ⊆ T := union_subset (mapsTo_iff_image_subset.mp hf) hb'
  have hv : (fun k ↦ h.trans k) ⁻¹' U ∈ 𝓝 (Homeomorph.refl Cube) := by
    have hcont : Continuous (fun k : Cube ≃ₜ Cube ↦ h.trans k) :=
      continuous_trans.comp (continuous_const.prodMk continuous_id)
    exact hcont.continuousAt.preimage_mem_nhds (by
      rw [show h.trans (Homeomorph.refl Cube) = h from Homeomorph.ext fun _ ↦ rfl]
      exact hu)
  obtain ⟨f, fU, fe, fm⟩ := ht.2 _ _ ((hs.1 _ hc hc').image h)
    ((h.isClosedMap _ ha).union hb) ht' _ hv
  refine ⟨h.trans f, fU, fun x hx ↦ fe (Or.inl (mem_image_of_mem _ hx)),
    fun y hy ↦ ?_, fun x hx ↦ ?_⟩
  · apply (h.trans f).injective
    simp only [Homeomorph.apply_symm_apply, Homeomorph.trans_apply]
    exact (fe (Or.inr hy)).symm
  rcases hx with hx | hx
  · change f (h x) ∈ T
    rw [fe (Or.inl (mem_image_of_mem _ hx))]
    exact hf hx
  exact fm (mem_image_of_mem _ hx)

private lemma step {S T : Set Cube} (hs : Absorbs S) (ht : Absorbs T)
    {A B C D : Set Cube} (ha : IsClosed A) (hb : IsClosed B)
    (hc : IsClosed C) (hd : IsClosed D)
    (ha' : A ⊆ S) (hb' : B ⊆ T) (hc' : C ⊆ S) (hd' : D ⊆ T)
    (h : Cube ≃ₜ Cube)
    (hf : MapsTo h A T) (hg : MapsTo h.symm B S) {U : Set (Cube ≃ₜ Cube)}
    (hu : U ∈ 𝓝 h) :
    ∃ k ∈ U, EqOn k h A ∧ EqOn k.symm h.symm B ∧ MapsTo k (A ∪ C) T ∧
      MapsTo k.symm (B ∪ D) S := by
  obtain ⟨g, gu, ga, gb, gc⟩ := extend_once hs ht ha hb hc ha' hb' hc' h hf hg
    (interior_mem_nhds.mpr hu)
  have gg : MapsTo g.symm B S := fun x hx ↦ (gb hx).symm ▸ hg hx
  obtain ⟨l, lu, lb, la, ld⟩ := extend_once ht hs hb (ha.union hc) hd hb'
    (union_subset ha' hc') hd' g.symm gg gc
    (continuous_inverse.continuousAt.preimage_mem_nhds (isOpen_interior.mem_nhds gu) :
      Homeomorph.symm ⁻¹' interior U ∈ 𝓝 g.symm)
  exact ⟨l.symm, interior_subset (show l.symm ∈ interior U from lu),
    fun x hx ↦ (la (Or.inl hx)).trans (ga hx), fun x hx ↦ (lb hx).trans (gb hx),
    fun x hx ↦ (la hx).symm ▸ gc hx, ld⟩

private lemma cover {S : Set Cube} (h : IsGδ S) :
    ∃ C : ℕ → Set Cube, C 0 = ∅ ∧ (∀ n, IsClosed (C n)) ∧
      (∀ n, C n ⊆ Sᶜ) ∧ Monotone C ∧ ⋃ n, C n = Sᶜ := by
  obtain ⟨F, ho, hf⟩ := h.eq_iInter_nat
  let C (n : ℕ) := ⋃ i ∈ Finset.range n, (F i)ᶜ
  have sub (n) : C n ⊆ Sᶜ := by
    rw [hf, compl_iInter]
    exact iUnion₂_subset fun i _ ↦ subset_iUnion (fun j ↦ (F j)ᶜ) i
  refine ⟨C, by simp [C], fun n ↦ isClosed_biUnion_finset fun i _ ↦
    (ho i).isClosed_compl, sub, fun n m hnm ↦ ?_, subset_antisymm (iUnion_subset sub) ?_⟩
  · exact iUnion₂_subset fun i hi _ hx ↦ mem_biUnion (Finset.range_mono hnm hi) hx
  rw [hf, compl_iInter]
  exact iUnion_subset fun i _ hx ↦
    mem_iUnion.mpr ⟨i+1, mem_biUnion (Finset.self_mem_range_succ i) hx⟩

private lemma matched {S T : Set Cube} (gs : IsGδ S) (gt : IsGδ T)
    (hs : Absorbs Sᶜ) (ht : Absorbs Tᶜ) : Nonempty (S ≃ₜ T) := by
  obtain ⟨A, a0, ca, sa, ma, ea⟩ := cover gs
  obtain ⟨B, b0, cb, sb, mb, eb⟩ := cover gt
  let _ := upgradeIsCompletelyMetrizable (Cube ≃ₜ Cube)
  let P (n : ℕ) := {h : Cube ≃ₜ Cube // MapsTo h (A n) Tᶜ ∧ MapsTo h.symm (B n) Sᶜ}
  let H : P 0 := ⟨Homeomorph.refl _, by rw [a0, b0]; exact ⟨mapsTo_empty _ _, mapsTo_empty _ _⟩⟩
  have hh (n : ℕ) (g : P n) : ∃ h : P (n+1),
      dist g.val h.val < (1/2 : ℝ)^n ∧ EqOn h.val g.val (A n) ∧
        EqOn h.val.symm g.val.symm (B n) := by
    obtain ⟨k, hk, ha, hb, f, r⟩ := step hs ht (ca n) (cb n) (ca (n+1)) (cb (n+1))
      (sa _) (sb _) (sa _) (sb _) g.val g.property.1 g.property.2
      (ball_mem_nhds _ (show 0 < (1/2:ℝ)^n by positivity))
    exact ⟨⟨k, fun x hx ↦ f (Or.inr hx), fun x hx ↦ r (Or.inr hx)⟩,
      (dist_comm _ _).trans_lt (mem_ball.mp hk), ha, hb⟩
  choose k hk ha hb using hh
  let G : ∀ n, P n := Nat.rec (motive := P) H k
  let g (n) := (G n).val
  have hc : CauchySeq g := cauchySeq_of_le_geometric (1/2) 1 (by norm_num) fun n ↦ by
    rw [one_mul]
    exact (hk n (G n)).le
  obtain ⟨h, hm⟩ := cauchySeq_tendsto_of_complete hc
  have stable (C : ℕ → Set Cube) (mc : Monotone C) (F : (Cube ≃ₜ Cube) → Cube ≃ₜ Cube)
      (cf : Continuous F) (st : ∀ n, EqOn (F (g (n+1))) (F (g n)) (C n))
      (n : ℕ) (x : Cube) (hx : x ∈ C n) : F h x = F (g n) x := by
    apply tendsto_nhds_unique_of_eventuallyEq
      (((continuous_at_point x).comp cf).continuousAt.tendsto.comp hm) tendsto_const_nhds
    filter_upwards [eventually_ge_atTop n] with m hnm
    change F (g m) x = F (g n) x
    induction m, hnm using Nat.le_induction with
    | base => rfl
    | succ m hmn ih => exact (st m (mc hmn hx)).trans ih
  have hh1 : MapsTo h Sᶜ Tᶜ := by
    rw [← ea]
    intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    change (id h) x ∈ Tᶜ
    rw [stable A ma id continuous_id (fun n ↦ ha n (G n)) n x hn]
    exact (G n).property.1 hn
  have hh2 : MapsTo h.symm Tᶜ Sᶜ := by
    rw [← eb]
    intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    rw [stable B mb Homeomorph.symm continuous_inverse (fun n ↦ hb n (G n)) n x hn]
    exact (G n).property.2 hn
  have heq : h '' S = T := by
    ext y
    obtain ⟨x, rfl⟩ := h.surjective y
    rw [show h x ∈ h '' S ↔ x ∈ S from ⟨by rintro ⟨z,hz,hzx⟩; exact h.injective hzx ▸ hz,
      fun hx ↦ mem_image_of_mem _ hx⟩]
    exact not_iff_not.mp ⟨fun hx ↦ hh1 hx, fun hx ↦ by simpa using hh2 hx⟩
  exact ⟨(h.image S).trans (Homeomorph.setCongr heq)⟩


private def interiorQ : Set Cube := {z | ∀ n, (z n : ℝ) ∈ Ioo (0 : ℝ) 1}

private lemma gd_interiorQ : IsGδ interiorQ := by
  rw [show interiorQ = ⋂ n, (fun z : Cube ↦ (z n : ℝ)) ⁻¹' Ioo 0 1 by
    ext z; simp [interiorQ]]
  exact IsGδ.iInter_of_isOpen fun i ↦ isOpen_Ioo.preimage (continuous_apply i).subtypeVal

private def interiorHomeo : interiorQ ≃ₜ (ℕ → ℝ) :=
  let F : interiorQ ≃ₜ (ℕ → Ioo (0 : ℝ) 1) :=
    { toFun := fun x i ↦ ⟨x.val i, x.property i⟩
      invFun := fun y ↦ ⟨fun i ↦ ⟨(y i).val, (y i).property.1.le, (y i).property.2.le⟩,
        fun i ↦ (y i).property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := continuous_pi fun i ↦
        ((continuous_apply i).comp continuous_subtypeVal).subtypeVal.subtype_mk _
      continuous_invFun := (continuous_pi fun i ↦
        (continuous_apply i).subtypeVal.subtype_mk _).subtype_mk _ }
  F.trans (Homeomorph.piCongrRight fun _ ↦ SeparatedRealSubsets.intervalReal 0 1 zero_lt_one)

private lemma moves_interiorQ : Moves interiorQ := by
  let H (z : Cube × I) (i : ℕ) := mix (z.1 i) mid z.2
  have ch : Continuous H := continuous_pi fun _ ↦ by unfold H mix; fun_prop
  let u (t : I) (n : ℕ) := projIcc 0 1 zero_le_one ((n : ℝ) * t)
  let code (y : Cube) (n : ℕ) : I := Nat.casesOn n.unpair.1 0 y
  let J (z : (↥interiorQ × Cube) × I) (i : ℕ) := mix (z.1.1.val i) (code z.1.2 i) (u z.2 i)
  have cj : Continuous J := by
    apply continuous_pi
    intro i
    have hc : Continuous (fun y : Cube ↦ code y i) := by
      unfold code
      cases i.unpair.1
      · exact continuous_const
      exact continuous_apply _
    have hu : Continuous (fun z : I ↦ u z i) := continuous_projIcc.comp (by fun_prop)
    exact (show Continuous (fun r : I × I × I ↦ mix r.1 r.2.1 r.2.2) by
      unfold mix; fun_prop).comp
      ((((continuous_apply i).comp (continuous_subtypeVal (p := (· ∈ interiorQ)))).comp
          continuous_fst.fst).prodMk
        ((hc.comp continuous_fst.snd).prodMk (hu.comp continuous_snd)))
  have htail (t : I) (ht : t ≠ 0) : ∀ᶠ n in atTop, ∀ i (z : ↥interiorQ × Cube),
      J (z, t) (Nat.pair i n) = code z.2 (Nat.pair i n) := by
    have ht' := unitInterval.pos_iff_ne_zero.mpr ht
    obtain ⟨m, hm⟩ := exists_nat_gt (1 / (t : ℝ))
    filter_upwards [eventually_ge_atTop m] with n hn i z
    have hu : u t (Nat.pair i n) = 1 := projIcc_of_right_le zero_le_one
      ((div_le_iff₀ ht').mp (hm.le.trans (by exact_mod_cast hn.trans (Nat.right_le_pair i n))))
    exact (congrArg (mix _ _) hu).trans (mix1 _ _)
  refine ⟨⟨H, ch, fun x ↦ funext fun _ ↦ mix0 _ _, ?_⟩, J, cj, ?_, ?_, ?_⟩
  · intro x t ht i
    have ht' : 0 < (t : ℝ) := unitInterval.pos_iff_ne_zero.mpr ht
    change 0 < (H (x, t) i : ℝ) ∧ (H (x, t) i : ℝ) < 1
    dsimp [H, mix, mid]
    constructor <;> nlinarith [mul_nonneg (sub_nonneg.mpr t.property.2) (x i).property.1,
      mul_nonneg (sub_nonneg.mpr t.property.2) (sub_nonneg.mpr (x i).property.2)]
  · intro x
    funext i
    have hu : u 0 i = 0 := projIcc_of_le_left zero_le_one (by simp)
    exact (congrArg (mix _ _) hu).trans (mix0 _ _)
  · intro x t ht hx
    obtain ⟨n, hn⟩ := (htail t ht).exists
    have h := (hx (Nat.pair 0 n)).1
    simp [hn, code] at h
  intro x y t v ht hv he
  obtain ⟨n, hn, hn'⟩ := ((htail t ht).and (htail v hv)).exists
  funext i
  have h := congrFun he (Nat.pair (i+1) n)
  rw [hn, hn'] at h
  simpa [code] using h

private lemma interior_of_cube {S : Set M} (h : Moves S) (hs : IsGδ S)
    (e : Cube ≃ₜ M) : Nonempty (S ≃ₜ (ℕ → ℝ)) := by
  let _ := metrizableSpaceMetric Cube
  obtain ⟨f⟩ := matched (hs.preimage e.continuous) gd_interiorQ (absorbs h e)
    (absorbs moves_interiorQ (Homeomorph.refl Cube))
  let a : S ≃ₜ ↥(e ⁻¹' S) :=
    (e.symm.image S).trans (Homeomorph.setCongr (congrFun (Homeomorph.image_symm e) S))
  exact ⟨a.trans (f.trans interiorHomeo)⟩

end
end
section
variable {X : Type} [TopologicalSpace X] [DendriteC2.Tree X]

private theorem closed_arc : IsClosed {p : (X × X) × X | p.2 ∈ arcHull p.1.1 p.1.2} := by
  apply isOpen_compl_iff.mp
  rw [isOpen_iff_mem_nhds]
  rintro ⟨⟨x,y⟩,z⟩ hz
  obtain ⟨U, V, hu, hv, hzU, hxyV, hd⟩ := normal_separation isClosed_singleton
    (arc_compact x y).isClosed (disjoint_singleton_left.mpr hz)
  let P := connectedComponentIn V x
  let Q := connectedComponentIn V y
  have ho : IsOpen ((P ×ˢ Q) ×ˢ U) :=
    (hv.connectedComponentIn.prod hv.connectedComponentIn).prod hu
  refine mem_of_superset (ho.mem_nhds (show ((x,y),z) ∈ (P ×ˢ Q) ×ˢ U from
    ⟨⟨mem_connectedComponentIn (hxyV (left_mem_arcHull _ _)),
      mem_connectedComponentIn (hxyV (right_mem_arcHull _ _))⟩, hzU rfl⟩)) ?_
  rintro ⟨⟨a,b⟩,c⟩ ⟨⟨ha,hb⟩,hc⟩ he
  refine disjoint_left.mp hd hc ?_
  rcases arc_via a x b he with h | h
  · exact connectedComponentIn_subset _ _ (arcHull_subset isPreconnected_connectedComponentIn
      ha (mem_connectedComponentIn (hxyV (left_mem_arcHull _ _))) h)
  rcases arc_via x y b h with h | h
  · exact hxyV h
  exact connectedComponentIn_subset _ _ (arcHull_subset isPreconnected_connectedComponentIn
    (mem_connectedComponentIn (hxyV (right_mem_arcHull _ _))) hb h)

private theorem median_continuous (o : X) :
    Continuous (fun p : X × X ↦ median o p.1 p.2) := by
  apply continuous_of_isClosed_graph
  have he : {p : (X × X) × X | median o p.1.1 p.1.2 = p.2} =
      {p | p.2 ∈ arcHull o p.1.1} ∩ {p | p.2 ∈ arcHull o p.1.2} ∩
        {p | p.2 ∈ arcHull p.1.1 p.1.2} := by
    ext ⟨⟨x,y⟩,z⟩
    change median o x y = z ↔ (_ ∧ _) ∧ _
    rw [and_assoc]
    exact ⟨by rintro rfl; exact median_mem _ _ _, fun h ↦ (eq_median h.1 h.2.1 h.2.2).symm⟩
  change IsClosed {p : (X × X) × X | median o p.1.1 p.1.2 = p.2}
  rw [he]
  exact ((closed_arc.preimage
    ((continuous_const.prodMk continuous_fst.fst).prodMk continuous_snd)).inter
    (closed_arc.preimage
      ((continuous_const.prodMk continuous_fst.snd).prodMk continuous_snd))).inter closed_arc


private theorem distance_profile (hX : DendriteSpace X) :
    ∃ d : X → X → ℝ, Continuous (uncurry d) ∧ (∀ x, d x x = 0) ∧ (∀ x y, d x y = d y x) ∧
      ∀ x y z, y ∈ arcHull x z → y ≠ x → d y z < d x z := by
  obtain ⟨o⟩ := (inferInstance : Nonempty X)
  obtain ⟨μ, hc, hm⟩ := TreeMaps.exists_measure hX o
  let d (x z : X) := μ x + μ z - 2 * μ (median o x z)
  have hμ (x y) (hy : y ∈ arcHull o x) : μ y ≤ μ x := by
    by_cases he : y = x
    · exact le_of_eq (congrArg μ he)
    exact (hm x y hy he).le
  have hmem {o x y z : X} (hy : y ∈ arcHull o x) (hz : z ∈ arcHull x y) :
      y ∈ arcHull o z := by
    rcases arc_via o z x hy with h | h
    · exact h
    rw [arcHull_comm] at h
    rw [TreeMaps.arcHull_antisymm hX h hz]
    exact right_mem_arcHull _ _
  refine ⟨d, ((hc.comp continuous_fst).add (hc.comp continuous_snd)).sub
    (continuous_const.mul (hc.comp (median_continuous o))), fun x ↦ ?_, ?_, ?_⟩
  · have h := (median_mem o x x).2.2
    rw [arcHull_self, mem_singleton_iff] at h
    unfold d
    rw [h]
    linarith
  · intro x y
    obtain ⟨h1, h2, h3⟩ := median_mem o x y
    rw [arcHull_comm] at h3
    unfold d
    rw [eq_median h2 h1 h3, add_comm (μ x)]
  intro x y z hy hyx
  let m := median o x z
  obtain ⟨hx, hz, hxz⟩ := median_mem o x z
  change m ∈ arcHull o x at hx
  change m ∈ arcHull o z at hz
  rcases arc_via x m z hy with h | h
  · have he : m = median o y z := eq_median (hmem hx h) hz
      (by
        rw [arcHull_comm]
        apply hmem (x := x) _ h
        rw [arcHull_comm]
        exact hxz)
    have hy' := hm x y (subarc (right_mem_arcHull _ _) hx h) hyx
    change μ y + μ z - 2 * μ (median o y z) < μ x + μ z - 2 * μ m
    rw [← he]
    linarith
  · have he : y = median o y z := eq_median (right_mem_arcHull _ _)
      (subarc hz (right_mem_arcHull _ _) h) (left_mem_arcHull _ _)
    have hm' : m ∈ arcHull o y := hmem hz (by rwa [arcHull_comm])
    change μ y + μ z - 2 * μ (median o y z) < μ x + μ z - 2 * μ m
    rw [← he]
    by_cases hmx : m = x
    · have := hm y m hm' (fun e ↦ hyx (e.symm.trans hmx))
      linarith [hμ x m hx]
    linarith [hm x m hx hmx, hμ y m hm']

variable {P : Type} [TopologicalSpace P]

private theorem continuous_min (K : P → SubcontinuumHyperspace X) (hk : Continuous K)
    (f : P → X → ℝ) (hf : Continuous (uncurry f))
    (hu : ∀ p, ∀ x ∈ (K p).val.val, ∀ y ∈ (K p).val.val, x ≠ y →
      ∃ c ∈ (K p).val.val, f p c < max (f p x) (f p y)) :
    ∃ s : P → X, Continuous s ∧ (∀ p, s p ∈ (K p).val.val) ∧
      ∀ p, IsMinOn (f p) (K p).val.val (s p) := by
  choose s hs hm using fun p ↦ (K p).val.property.1.isCompact.exists_isMinOn
    (K p).val.property.2 (hf.comp (Continuous.prodMk_right p)).continuousOn
  refine ⟨s, continuous_of_isClosed_graph ?_, hs, hm⟩
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  rintro ⟨p,x⟩ (hx : s p ≠ x)
  have hcl : IsClosed {u : P × X | u.2 ∈ (K u.1).val.val} :=
    Hyperspaces.isClosed_mem.preimage
      (continuous_snd.prodMk (continuous_subtypeVal.comp (hk.comp continuous_fst)))
  by_cases hxK : x ∈ (K p).val.val
  · obtain ⟨y, hy, hlt⟩ := hu p (s p) (hs p) x hxK hx
    rw [max_eq_right (show f p (s p) ≤ f p x from hm p hxK)] at hlt
    obtain ⟨a, hya, hax⟩ := _root_.exists_between hlt
    have ho : IsOpen {u : P × X | f u.1 u.2 < a} := isOpen_lt hf continuous_const
    obtain ⟨U, V, hU, hV, hpU, hyV, hs'⟩ := isOpen_prod_iff.mp ho p y hya
    have he : IsOpen {p | ((K p).val.val ∩ V).Nonempty} :=
      (Hyperspaces.isOpen_meets hV).preimage (continuous_subtypeVal.comp hk)
    have hb : IsOpen {u : P × X | a < f u.1 u.2} := isOpen_lt continuous_const hf
    filter_upwards [((hU.inter he).preimage continuous_fst).mem_nhds
      (show (p,x).1 ∈ U ∩ _ from ⟨hpU, y, hy, hyV⟩), hb.mem_nhds hax] with u h h'
    obtain ⟨w, hw, hwV⟩ := h.2
    intro heq
    have hh : f u.1 w < a := hs' (show (u.1, w) ∈ U ×ˢ V from ⟨h.1, hwV⟩)
    exact ((hm u.1 hw).trans_lt hh).not_ge (show a < f u.1 (s u.1) from
      (show s u.1 = u.2 from heq).symm ▸ h').le
  filter_upwards [hcl.isOpen_compl.mem_nhds hxK] with u hu' heq
  apply hu'
  change u.2 ∈ (K u.1).val.val
  rw [← (show s u.1 = u.2 from heq)]
  exact hs _


private theorem extend_family [NormalSpace (P × X)] (hX : DendriteSpace X)
    (K : P → SubcontinuumHyperspace X) (hk : Continuous K)
    {A : Type} [TopologicalSpace A] {e : A → P} (he : IsClosedEmbedding e)
    (s : A → X) (hs : Continuous s) (hm : ∀ x, s x ∈ (K (e x)).val.val) :
    ∃ t : P → X, Continuous t ∧ (∀ p, t p ∈ (K p).val.val) ∧ t ∘ e = s := by
  obtain ⟨d, hd, -, -, hlt⟩ := distance_profile hX
  let F : C(A × X, ℝ) := ⟨_, hd.comp (hs.prodMap continuous_id)⟩
  obtain ⟨G, hG⟩ := ContinuousMap.exists_extension' (he.prodMap IsClosedEmbedding.id) F
  let H (u : P × X) (z : X) := d u.2 z - G (u.1, z)
  have hh : Continuous (uncurry H) :=
    (hd.comp (continuous_fst.snd.prodMk continuous_snd)).sub
      (G.continuous.comp (continuous_fst.fst.prodMk continuous_snd))
  let f (p : P) (x : X) := sSup (H (p, x) '' univ)
  have hf : Continuous (uncurry f) := isCompact_univ.continuous_sSup (f := H) hh
  have hmax (p : P) (x : X) : ∃ z, f p x = H (p, x) z ∧ ∀ y, H (p, x) y ≤ f p x := by
    have hc : Continuous (H (p, x)) := hh.comp (Continuous.prodMk_right _)
    obtain ⟨z, -, hz⟩ := isCompact_univ.exists_sSup_image_eq univ_nonempty hc.continuousOn
    exact ⟨z, hz, fun y ↦ le_csSup (isCompact_univ.image hc).bddAbove
      (mem_image_of_mem _ (mem_univ y))⟩
  have hu (p) (x) (hx : x ∈ (K p).val.val) (y) (hy : y ∈ (K p).val.val) (hxy : x ≠ y) :
      ∃ c ∈ (K p).val.val, f p c < max (f p x) (f p y) := by
    obtain ⟨c, hc, hcx, hcy⟩ := DendriteC2.exists_between hxy
    refine ⟨c, arcHull_subset (K p).property.isPreconnected hx hy hc, ?_⟩
    obtain ⟨z, hz, -⟩ := hmax p c
    rw [hz]
    rcases arc_via x z y hc with h | h
    · obtain ⟨_, -, hb⟩ := hmax p x
      exact ((show H (p, c) z < H (p, x) z by unfold H; dsimp; linarith [hlt x c z h hcx]).trans_le
        (hb z)).trans_le (le_max_left _ _)
    · obtain ⟨_, -, hb⟩ := hmax p y
      rw [arcHull_comm] at h
      exact ((show H (p, c) z < H (p, y) z by unfold H; dsimp; linarith [hlt y c z h hcy]).trans_le
        (hb z)).trans_le (le_max_right _ _)
  obtain ⟨t, ht, htK, htmin⟩ := continuous_min K hk f hf hu
  refine ⟨t, ht, htK, funext fun a ↦ ?_⟩
  change t (e a) = s a
  by_contra hne
  have hg (z) : G (e a, z) = d (s a) z := congrFun hG (a, z)
  obtain ⟨z, hz, -⟩ := hmax (e a) (s a)
  have hz' : f (e a) (s a) = 0 := hz.trans (sub_eq_zero.mpr (hg z).symm)
  obtain ⟨_, -, hb⟩ := hmax (e a) (t (e a))
  have hh' := (hb (s a)).trans ((htmin (e a) (hm a)).trans_eq hz')
  change d (t (e a)) (s a) - G (e a, s a) ≤ 0 at hh'
  rw [hg] at hh'
  exact (hlt _ _ _ (right_mem_arcHull _ _) (Ne.symm hne)).not_ge (sub_nonpos.mp hh')

omit [DendriteC2.Tree X] in
/-- The selection space is an absolute extensor for metrizable spaces. -/
public theorem extend_selections (hX : DendriteSpace X) [MetrizableSpace P]
    {A : Type} [TopologicalSpace A] {e : A → P} (he : IsClosedEmbedding e)
    (s : A → {s : C(SubcontinuumHyperspace X, X) // ∀ K, s K ∈ K.val.val})
    (hs : Continuous s) :
    ∃ t : P → {s : C(SubcontinuumHyperspace X, X) // ∀ K, s K ∈ K.val.val},
      Continuous t ∧ t ∘ e = s := by
  have := tree_of_dendrite hX
  have := hX.2.1
  let S := SubcontinuumHyperspace X
  have : SecondCountableTopology X := by infer_instance
  have : SecondCountableTopology (VietorisHyperspace X) := by infer_instance
  have : SecondCountableTopology S :=
    Hyperspaces.isClosedEmbedding_val.isEmbedding.secondCountableTopology
  have : MetrizableSpace S := by infer_instance
  let φ : A × S → X := fun z ↦ (s z.1).val z.2
  have hφ : Continuous φ := (continuous_subtypeVal.comp (hs.comp continuous_fst)).eval
    continuous_snd
  obtain ⟨u, hu, hm, heq⟩ := extend_family hX (Prod.snd : P × S → S) continuous_snd
    (he.prodMap IsClosedEmbedding.id) φ hφ (fun z ↦ (s z.1).property z.2)
  let T := (⟨u, hu⟩ : C(P × S, X)).curry
  exact ⟨fun p ↦ ⟨T p, fun K ↦ hm (p, K)⟩, T.continuous.subtype_mk _,
    funext fun a ↦ Subtype.ext (ContinuousMap.ext fun K ↦ congrFun heq (a, K))⟩

omit [DendriteC2.Tree X] in
/-- The selection space of a dendrite is Polish. -/
public theorem polish_selections (hX : DendriteSpace X) :
    PolishSpace {s : C(SubcontinuumHyperspace X, X) // ∀ K, s K ∈ K.val.val} := by
  have := tree_of_dendrite hX
  have := hX.2.1
  let _ := metrizableSpaceMetric X
  have : SecondCountableTopology X := by infer_instance
  have : SecondCountableTopology (VietorisHyperspace X) := by infer_instance
  have : SecondCountableTopology (SubcontinuumHyperspace X) :=
    Hyperspaces.isClosedEmbedding_val.isEmbedding.secondCountableTopology
  have hc : IsClosed {s : C(SubcontinuumHyperspace X, X) | ∀ K, s K ∈ K.val.val} := by
    rw [ofPred_forall]
    exact isClosed_iInter fun K ↦ Hyperspaces.isClosed_mem.preimage
      ((continuous_eval_const K).prodMk continuous_const)
  exact hc.polishSpace

end

noncomputable section
open Hyperspaces Metric

private abbrev Cnt (X : Type) [TopologicalSpace X] := SubcontinuumHyperspace X

private abbrev Sel {K X : Type} [TopologicalSpace K] [TopologicalSpace X]
    (R : K → Cnt X) := {s : C(K, X) // ∀ k, s k ∈ (R k).val.val}

section

variable {K X : Type} [MetricSpace K] [CompactSpace K] [Nonempty K] [LocallyConnectedSpace K]
    [MetricSpace X] [CompactSpace X] {R : K → Cnt X}

private def fibre (F : VietorisHyperspace (K × X)) (k : K) : Set X :=
  {x | (k, x) ∈ F.val}

private def Fields (R : K → Cnt X) : Set (VietorisHyperspace (K × X)) :=
  {F | (∀ k, IsConnected (fibre F k)) ∧ ∀ k, fibre F k ⊆ (R k).val.val}

omit [Nonempty K] [LocallyConnectedSpace K] in
private lemma upper {U : Set X} (hu : IsOpen U) :
    IsOpen {p : VietorisHyperspace (K × X) × K | fibre p.1 p.2 ⊆ U} := by
  let B := {z : (VietorisHyperspace (K × X) × K) × X |
    (z.1.2, z.2) ∈ z.1.1.val ∧ z.2 ∉ U}
  have hb : IsClosed B :=
    (isClosed_mem.preimage ((continuous_fst.snd.prodMk continuous_snd).prodMk
      continuous_fst.fst)).inter (hu.isClosed_compl.preimage continuous_snd)
  rw [← isClosed_compl_iff]
  convert (hb.isCompact.image continuous_fst).isClosed using 1
  ext z
  simp [B, fibre, subset_def]

omit [Nonempty K] [LocallyConnectedSpace K] in
private lemma fibre_ne {k : K} : IsClosed
    {F : VietorisHyperspace (K × X) | (fibre F k).Nonempty} := by
  have h := (upper (K := K) (X := X) isOpen_empty).isClosed_compl.preimage
    (continuous_id.prodMk (continuous_const (y := k)))
  convert h using 1
  ext F
  simp [fibre]

omit [Nonempty K] in
private lemma fields_closed (hR : Continuous R) : IsClosed (Fields R) := by
  have ha : IsClosed {F : VietorisHyperspace (K × X) | ∀ k, fibre F k ⊆ (R k).val.val} := by
    let C := {z : K × X | z.2 ∈ (R z.1).val.val}
    have hc : IsClosed C := isClosed_mem.preimage
      (continuous_snd.prodMk (continuous_subtypeVal.comp (hR.comp continuous_fst)))
    convert isClosed_subset hc using 1
    ext F
    simp [fibre, C, subset_def]
  unfold Fields
  rw [ofPred_and]
  refine IsClosed.inter ?_ ha
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro F h
  obtain ⟨k, hk⟩ := not_forall.mp h
  by_cases hn : (fibre F k).Nonempty
  swap
  · exact mem_of_superset (fibre_ne.isOpen_compl.mem_nhds hn)
      fun G hg hc ↦ hg (hc k).nonempty
  have hnp : ¬ IsPreconnected (fibre F k) := fun hp ↦ hk ⟨hn, hp⟩
  unfold IsPreconnected at hnp
  push Not at hnp
  obtain ⟨U,V,hu,hv,hs,⟨x,hx,hx'⟩,⟨y,hy,hy'⟩,hd⟩ := hnp
  have hf : IsClosed (fibre F k) :=
    F.property.1.preimage (continuous_const.prodMk continuous_id)
  have hdu : Disjoint (fibre F k ∩ Vᶜ) (fibre F k ∩ Uᶜ) :=
    disjoint_left.mpr fun z hz hz' ↦ (hs hz.1).elim hz'.2 hz.2
  obtain ⟨A,B,oa,ob,hA,hB,d⟩ := normal_separation (hf.inter hv.isClosed_compl)
    (hf.inter hu.isClosed_compl) hdu
  have hab : fibre F k ⊆ A ∪ B := by
    intro z hz
    by_cases hv' : z ∈ V
    · exact .inr (hB ⟨hz, fun hu' ↦ not_nonempty_iff_eq_empty.mpr hd ⟨z,hz,hu',hv'⟩⟩)
    exact .inl (hA ⟨hz,hv'⟩)
  obtain ⟨N,O,on',oo,hfn,hko,hin⟩ := isOpen_prod_iff.mp (upper (oa.union ob)) F k hab
  let D := connectedComponentIn O k
  have hD : IsOpen D := oo.connectedComponentIn
  have hkd : k ∈ D := mem_connectedComponentIn hko
  have hm : (F.val ∩ (D ×ˢ A)).Nonempty :=
    ⟨(k,x), hx, hkd, hA ⟨hx, fun hxv ↦ not_nonempty_iff_eq_empty.mpr hd ⟨x,hx,hx',hxv⟩⟩⟩
  have hm' : (F.val ∩ (D ×ˢ B)).Nonempty :=
    ⟨(k,y), hy, hkd, hB ⟨hy, fun hyu ↦ not_nonempty_iff_eq_empty.mpr hd ⟨y,hy,hyu,hy'⟩⟩⟩
  filter_upwards [on'.mem_nhds hfn, (isOpen_meets (hD.prod oa)).mem_nhds hm,
    (isOpen_meets (hD.prod ob)).mem_nhds hm'] with G hG h1 h2
  intro hg
  let f (C : Set X) := {k | fibre G k ⊆ C}
  have of' (C) (oc : IsOpen C) : IsOpen (f C) :=
    (upper oc).preimage (continuous_const.prodMk continuous_id)
  have cov : D ⊆ f A ∪ f B := by
    intro z hz
    have hs' : fibre G z ⊆ A ∪ B :=
      hin (show (G,z) ∈ N ×ˢ O from ⟨hG, connectedComponentIn_subset _ _ hz⟩)
    by_contra hn'
    rw [mem_union, not_or] at hn'
    obtain ⟨a, ha, ha'⟩ := not_subset.mp hn'.1
    obtain ⟨b, hb, hb'⟩ := not_subset.mp hn'.2
    obtain ⟨c, -, hca, hcb⟩ := (hg z).isPreconnected A B oa ob hs'
      ⟨b,hb,(hs' hb).resolve_right hb'⟩ ⟨a,ha,(hs' ha).resolve_left ha'⟩
    exact disjoint_left.mp d hca hcb
  obtain ⟨⟨a,i⟩,hai,had,hia⟩ := h1
  obtain ⟨⟨b,j⟩,hbj,hbd,hjb⟩ := h2
  obtain ⟨w,-,wa,wb⟩ := (show IsPreconnected D from isPreconnected_connectedComponentIn)
    _ _ (of' A oa) (of' B ob) cov
    ⟨a,had,(cov had).resolve_right fun h ↦ disjoint_left.mp d hia (h hai)⟩
    ⟨b,hbd,(cov hbd).resolve_left fun h ↦ disjoint_left.mp d (h hbj) hjb⟩
  obtain ⟨v, hv⟩ := (hg w).nonempty
  exact disjoint_left.mp d (wa hv) (wb hv)

private def Single (R : K → Cnt X) : Set (Fields R) :=
  {F | ∀ k, (fibre F.val k).Subsingleton}

private def fullV (K : Type) [TopologicalSpace K] [Nonempty K] : VietorisHyperspace K :=
  ⟨univ, isClosed_univ, univ_nonempty⟩

private def graphF (s : Sel R) : Fields R :=
  ⟨⟨graph s.val, (isClosed_eq (s.val.continuous.comp continuous_fst) continuous_snd),
    ⟨(Classical.arbitrary K, s.val _), rfl⟩⟩,
    fun k ↦ by
      convert isConnected_singleton (x := s.val k) using 1
      ext x
      exact eq_comm,
    fun k x hx ↦ (show s.val k = x from hx) ▸ s.property k⟩

omit [LocallyConnectedSpace K] [CompactSpace X] in
private lemma continuous_graphF : Continuous (graphF (R := R)) := by
  apply Continuous.subtype_mk
  let g (z : Sel R × K) := (z.2, z.1.val z.2)
  have cg : Continuous g := continuous_snd.prodMk
    ((continuous_subtypeVal.comp continuous_fst).eval continuous_snd)
  apply continuous_image_param (κ := fun _ ↦ fullV K) continuous_const cg
  intro s
  ext ⟨k,x⟩
  change s.val k = x ↔ ∃ y ∈ (univ : Set K), (y, s.val y) = (k, x)
  exact ⟨fun h ↦ ⟨k, trivial, Prod.ext rfl h⟩, by
    rintro ⟨y, -, he⟩
    obtain rfl : y = k := congrArg Prod.fst he
    exact congrArg Prod.snd he⟩

omit [CompactSpace K] [Nonempty K] [CompactSpace X] [LocallyConnectedSpace K] in
private lemma graph_mem (s : Sel R) [Nonempty K] : graphF s ∈ Single R := by
  intro k a ha b hb
  exact (show s.val k = a from ha).symm.trans hb

private def ev (F : Single R) (k : K) : X := (F.val.property.1 k).nonempty.choose

omit [CompactSpace K] [Nonempty K] [CompactSpace X] [LocallyConnectedSpace K] in
private lemma mem_ev (F : Single R) (k : K) : ev F k ∈ fibre F.val.val k :=
  (F.val.property.1 k).nonempty.choose_spec

omit [Nonempty K] [LocallyConnectedSpace K] in
private lemma continuous_ev : Continuous (uncurry (ev (R := R))) := by
  apply continuous_of_isClosed_graph
  have h : graph (uncurry (ev (R := R))) =
      {z : (↥(Single R) × K) × X | (z.1.2, z.2) ∈ z.1.1.val.val.val} := by
    ext ⟨⟨F, k⟩, x⟩
    exact ⟨fun (h : ev F k = x) ↦ h ▸ mem_ev F k, fun hx ↦ F.property _ (mem_ev F k) hx⟩
  rw [h]
  exact isClosed_mem.preimage ((continuous_fst.snd.prodMk continuous_snd).prodMk
    (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_fst.fst)))

private def toSel (F : Single R) : Sel R :=
  ⟨(⟨uncurry ev, continuous_ev⟩ : C(↥(Single R) × K, X)).curry F,
    fun k ↦ F.val.property.2 _ (mem_ev F k)⟩

private def graphHomeo (R : K → Cnt X) : Sel R ≃ₜ Single R where
  toFun s := ⟨graphF s, graph_mem s⟩
  invFun := toSel
  left_inv s := Subtype.ext (ContinuousMap.ext fun k ↦
    (show s.val k = ev ⟨graphF s, graph_mem s⟩ k from mem_ev ⟨graphF s, graph_mem s⟩ k).symm)
  right_inv F := by
    apply Subtype.ext
    apply Subtype.ext
    apply Subtype.ext
    ext ⟨k,x⟩
    exact ⟨fun (h : ev F k = x) ↦ h ▸ mem_ev F k, fun hx ↦ F.property _ (mem_ev F k) hx⟩
  continuous_toFun := continuous_graphF.subtype_mk _
  continuous_invFun := (⟨uncurry ev, continuous_ev⟩ :
    C(↥(Single R) × K, X)).curry.continuous.subtype_mk _

omit [Nonempty K] [LocallyConnectedSpace K] in
private lemma single_gd (R : K → Cnt X) [CompactSpace (Fields R)] : IsGδ (Single R) := by
  let B (n : ℕ) := {z : ↥(Fields R) × K × X × X |
    (z.2.1, z.2.2.1) ∈ z.1.val.val ∧ (z.2.1, z.2.2.2) ∈ z.1.val.val ∧
      1 ≤ n * dist z.2.2.1 z.2.2.2}
  have hb (n) : IsClosed (B n) := by
    unfold B
    rw [ofPred_and, ofPred_and]
    exact (isClosed_mem.preimage ((continuous_snd.fst.prodMk continuous_snd.snd.fst).prodMk
      (continuous_subtypeVal.comp continuous_fst))).inter
      ((isClosed_mem.preimage ((continuous_snd.fst.prodMk continuous_snd.snd.snd).prodMk
        (continuous_subtypeVal.comp continuous_fst))).inter (isClosed_le continuous_const
          (continuous_const.mul (continuous_snd.snd.fst.dist continuous_snd.snd.snd))))
  rw [isGδ_iff_eq_iInter_nat]
  refine ⟨fun n ↦ (Prod.fst '' B n)ᶜ,
    fun n ↦ ((hb n).isCompact.image continuous_fst).isClosed.isOpen_compl, ?_⟩
  ext F
  rw [mem_iInter]
  constructor
  · rintro h n ⟨⟨G,k,x,y⟩, ⟨hx,hy,hxy⟩, hgf⟩
    obtain rfl : G = F := hgf
    change 1 ≤ (n:ℝ) * dist x y at hxy
    rw [show x = y from h k hx hy, dist_self, mul_zero] at hxy
    norm_num at hxy
  intro h k x hx y hy
  by_contra hxy
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / dist x y)
  exact h n ⟨(F,k,x,y), ⟨hx, hy, ((div_lt_iff₀ (dist_pos.mpr hxy)).mp hn).le⟩, rfl⟩
end

section

variable {X : Type} [MetricSpace X] [DendriteC2.Tree X]

private structure Geom (X : Type) [MetricSpace X] where
  d : X → X → ℝ
  cd : Continuous (uncurry d)
  zero : ∀ x, d x x = 0
  sym : ∀ x y, d x y = d y x
  strict : ∀ x y z, y ∈ arcHull x z → y ≠ x → d y z < d x z
  proj : Cnt X → X → X
  cp : Continuous (uncurry proj)
  mem : ∀ B x, proj B x ∈ B.val.val
  best : ∀ B x, ∀ z ∈ B.val.val, d x (proj B x) ≤ d x z

private lemma mkGeom (hX : DendriteSpace X) : Nonempty (Geom X) := by
  obtain ⟨d, cd, hz, hs, hd⟩ := distance_profile hX
  have hu (p : Cnt X × X) (x) (hx : x ∈ p.1.val.val) (y) (hy : y ∈ p.1.val.val) (hne : x ≠ y) :
      ∃ c ∈ p.1.val.val, d c p.2 < max (d x p.2) (d y p.2) := by
    obtain ⟨c, hc, hcx, hcy⟩ := DendriteC2.exists_between hne
    refine ⟨c, arcHull_subset p.1.property.isPreconnected hx hy hc, ?_⟩
    rcases arc_via x p.2 y hc with h | h
    · exact (hd _ _ _ h hcx).trans_le (le_max_left _ _)
    rw [arcHull_comm] at h
    exact (hd _ _ _ h hcy).trans_le (le_max_right _ _)
  obtain ⟨p, hp, hm, hb⟩ := continuous_min Prod.fst continuous_fst (fun q x ↦ d x q.2)
    (cd.comp (continuous_snd.prodMk continuous_fst.snd)) hu
  refine ⟨⟨d, cd, hz, hs, hd, curry p, hp, fun B x ↦ hm (B,x), fun B x z h ↦ ?_⟩⟩
  rw [hs, hs x]
  exact hb (B,x) h

omit [DendriteC2.Tree X] in
private lemma Geom.pos (G : Geom X) {x y : X} (hne : x ≠ y) : 0 < G.d x y :=
  (G.zero y).symm.trans_lt (G.strict _ _ _ (right_mem_arcHull _ _) hne.symm)

omit [DendriteC2.Tree X] in
private lemma Geom.nn (G : Geom X) (x y : X) : 0 ≤ G.d x y := by
  by_cases h : x = y
  · rw [h, G.zero]
  exact (G.pos h).le

omit [DendriteC2.Tree X] in
private lemma Geom.fix (G : Geom X) {B : Cnt X} {x : X} (h : x ∈ B.val.val) :
    G.proj B x = x := by
  by_contra he
  exact (G.pos (Ne.symm he)).not_ge ((G.best B x x h).trans_eq (G.zero _))

private def Geom.gap (G : Geom X) (B : Cnt X) (x : X) := G.d x (G.proj B x)

omit [DendriteC2.Tree X] in
private lemma Geom.cg (G : Geom X) : Continuous (uncurry G.gap) :=
  G.cd.comp (continuous_snd.prodMk G.cp)

private lemma Geom.split (G : Geom X) (B : Cnt X) {x y c : X} (hc : c ∈ arcHull x y)
    (hcx : c ≠ x) (hcy : c ≠ y) (h : 0 < G.gap B c) :
    G.gap B c < G.gap B x ∨ G.gap B c < G.gap B y := by
  rcases arc_via x (G.proj B x) y hc with h1 | h1
  · exact .inl ((G.best _ _ _ (G.mem _ _)).trans_lt (G.strict _ _ _ h1 hcx))
  rcases arc_via _ (G.proj B y) _ h1 with h2 | h2
  · have hh := arcHull_subset B.property.isPreconnected (G.mem _ _) (G.mem _ _) h2
    unfold gap at h
    rw [G.fix hh, G.zero] at h
    exact (lt_irrefl _ h).elim
  rw [arcHull_comm] at h2
  exact .inr ((G.best _ _ _ (G.mem _ _)).trans_lt (G.strict _ _ _ h2 hcy))

private def whole (X : Type) [MetricSpace X] [DendriteC2.Tree X] : Cnt X :=
  ⟨fullV X, isConnected_univ⟩

private lemma travel (G : Geom X) :
    ∃ a : (X × X) × I → X, Continuous a ∧ (∀ x y t, a ((x,y),t) ∈ arcHull x y) ∧
      (∀ x y, a ((x,y),1) = x) ∧ (∀ x y, a ((x,y),0) = y) ∧
      ∀ x y t u, a ((a ((x,y),t),y),u) = a ((x,y),t*u) := by
  have hex (p : (X × X) × I) : ∃ z ∈ arcHull p.1.1 p.1.2,
      G.d z p.1.2 = p.2 * G.d p.1.1 p.1.2 := by
    refine (arc_connected _ _).isPreconnected.intermediate_value (right_mem_arcHull _ _)
      (left_mem_arcHull _ _) (G.cd.comp (continuous_id.prodMk continuous_const)).continuousOn ?_
    change G.d p.1.2 p.1.2 ≤ _ ∧ _ ≤ G.d p.1.1 p.1.2
    rw [G.zero]
    exact ⟨mul_nonneg p.2.property.1 (G.nn _ _),
      mul_le_of_le_one_left (G.nn _ _) p.2.property.2⟩
  choose a ha hd using hex
  have uniq (p : (X × X) × I) (z) (hz : z ∈ arcHull p.1.1 p.1.2)
      (he : G.d z p.1.2 = p.2 * G.d p.1.1 p.1.2) : a p = z := by
    by_contra hn
    rcases arc_via _ z _ (ha p) with h | h
    · rcases arc_via _ (a p) _ hz with h' | h'
      · rw [arcHull_comm] at h h'
        have hx := (G.strict _ _ _ h hn).trans (G.strict _ _ _ h' (Ne.symm hn))
        exact lt_irrefl _ hx
      exact (G.strict _ _ _ h' (Ne.symm hn)).ne (he.trans (hd p).symm)
    exact (G.strict _ _ _ h hn).ne ((hd p).trans he.symm)
  refine ⟨a, continuous_of_isClosed_graph ?_, fun x y t ↦ ha ((x,y),t), fun x y ↦ ?_,
    fun x y ↦ ?_, fun x y t u ↦ ?_⟩
  · have he : graph a = {z | z.2 ∈ arcHull z.1.1.1 z.1.1.2} ∩
        {z | G.d z.2 z.1.1.2 = z.1.2 * G.d z.1.1.1 z.1.1.2} := by
      ext ⟨p,z⟩
      exact ⟨by rintro (rfl : a p = z); exact ⟨ha p, hd p⟩, fun h ↦ uniq _ _ h.1 h.2⟩
    rw [he]
    exact (closed_arc.preimage (continuous_fst.fst.prodMk continuous_snd)).inter
      (isClosed_eq (G.cd.comp (continuous_snd.prodMk continuous_fst.fst.snd))
        ((continuous_subtypeVal.comp continuous_fst.snd).mul (G.cd.comp continuous_fst.fst)))
  · exact uniq _ _ (left_mem_arcHull _ _) (by simp)
  · exact uniq _ _ (right_mem_arcHull _ _) (by simp [G.zero])
  symm
  apply uniq ((x,y),t*u) _ (subarc (ha ((x,y),t)) (right_mem_arcHull _ _) (ha ((a ((x,y),t),y),u)))
  change G.d _ y = ↑(t*u) * G.d x y
  exact (hd ((a ((x,y),t),y),u)).trans (by
    change u.val * G.d (a ((x,y),t)) y = ↑(t*u) * G.d x y
    rw [show G.d (a ((x,y),t)) y = _ from hd ((x,y),t)]
    simp [mul_left_comm, mul_assoc])
end

private lemma pick_distinct {ι K : Type} [Countable ι] (S : ι → Set K)
    (hi : ∀ i, (S i).Infinite) : ∃ k : ι → K, Injective k ∧ ∀ i, k i ∈ S i := by
  classical
  obtain ⟨e, he⟩ := Countable.exists_injective_nat ι
  cases isEmpty_or_nonempty ι with
  | inl h => exact ⟨fun i ↦ isEmptyElim i, fun i ↦ isEmptyElim i, fun i ↦ isEmptyElim i⟩
  | inr h =>
  have hex (n : ℕ) (f : ∀ m, m < n → K) :
      ∃ k ∈ S (invFun e n), ∀ m (hm : m < n), k ≠ f m hm := by
    obtain ⟨k,hk,ha⟩ := (hi (invFun e n)).exists_notMem_finite
      (finite_range (fun m : Fin n ↦ f m.val m.isLt))
    exact ⟨k, hk, fun m hm heq ↦ ha ⟨⟨m, hm⟩, heq.symm⟩⟩
  let g : ℕ → K := fun n ↦ Nat.strongRecOn (motive := fun _ ↦ K) n (fun n f ↦ (hex n f).choose)
  have hg (n) : g n ∈ S (invFun e n) ∧ ∀ m, m < n → g n ≠ g m := by
    rw [show g n = (hex n (fun m _ ↦ g m)).choose by unfold g; rw [Nat.strongRecOn_eq]]
    exact (hex n _).choose_spec
  refine ⟨g ∘ e, ?_, fun i ↦ by simpa [leftInverse_invFun he i] using (hg (e i)).1⟩
  intro i j hh
  rcases lt_trichotomy (e i) (e j) with hlt | hlt | hlt
  · exact ((hg _).2 _ hlt hh.symm).elim
  · exact he hlt
  exact ((hg _).2 _ hlt hh).elim

private abbrev Pos := Set.Ioi (0:ℝ)

private lemma anchors {K X : Type} [MetricSpace K] [CompactSpace K]
    [MetricSpace X] [DendriteC2.Tree X] (hX : DendriteSpace X)
    (hK : ∀ k : K, ∀ ε > 0, (ball k ε).Infinite) :
    ∃ a : K × Pos → X, Continuous a ∧
      ∀ (k : K) (x : X) (t : Pos), t.val ≤ 1 →
        ∃ l, dist l k ≤ t.val ^ 3 ∧ dist (a (l,t)) x ≤ t.val ^ 3 := by
  classical
  let r (n : ℕ) := 1 / ((n:ℝ) + 1)
  let b (n : ℕ) := (r (n+1)) ^ 3 / 2
  have hb (n) : 0 < b n := by unfold b r; positivity
  choose N _ hN hcov using fun n ↦
    finite_cover_balls_of_compact (X := K × X) isCompact_univ (hb n)
  have (n : ℕ) : Finite (N n) := (hN n).to_subtype
  let J := Σ n, ↥(N n)
  obtain ⟨k, hk, hmem⟩ := pick_distinct (fun i : J ↦ ball i.2.val.1 (b i.1))
    (fun i ↦ hK _ _ (hb _))
  let T (i : J) := {z : K × Pos | z.1 = k i ∧ z.2.val ∈ Icc (r (i.1+1)) (r i.1)}
  have ht (i) : IsClosed (T i) := (isClosed_eq continuous_fst continuous_const).inter
    (isClosed_Icc.preimage (continuous_subtypeVal.comp continuous_snd))
  have lf : LocallyFinite T := by
    intro p
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show 0 < p.2.val from p.2.property)
    refine ⟨{z | r n < z.2.val}, (isOpen_lt continuous_const
      (continuous_subtypeVal.comp continuous_snd)).mem_nhds hn, ?_⟩
    let f (i : Σ m : Fin n, ↥(N m.val)) : J := ⟨i.1.val, i.2⟩
    refine (finite_range f).subset ?_
    rintro ⟨m,u⟩ ⟨z, hz, hz'⟩
    have hmn : m < n := by
      by_contra! h
      have hle : r m ≤ r n := one_div_le_one_div_of_le (by positivity)
        (by exact_mod_cast Nat.add_le_add_right h 1)
      exact (not_lt.mpr (hz.2.2.trans hle)) hz'
    exact ⟨⟨⟨m,hmn⟩,u⟩, rfl⟩
  let S := ⋃ i, T i
  have hs : IsClosed S := lf.isClosed_iUnion ht
  have hex (z : K × Pos) : ∃ x : X, ∀ i, z ∈ T i → x = i.2.val.2 := by
    by_cases h : z ∈ S
    · obtain ⟨i, hi⟩ := mem_iUnion.mp h
      exact ⟨i.2.val.2, fun j hj ↦ by rw [hk (hi.1.symm.trans hj.1)]⟩
    exact ⟨Classical.arbitrary X, fun i hi ↦ (h (mem_iUnion.mpr ⟨i,hi⟩)).elim⟩
  choose g hg using hex
  have cg : ContinuousOn g S := lf.continuousOn_iUnion ht
    (fun i ↦ continuousOn_const.congr (fun z hz ↦ hg z i hz))
  obtain ⟨a, ca, -, ha⟩ := extend_family hX (fun _ ↦ whole X) continuous_const
    hs.isClosedEmbedding_subtypeVal (S.domRestrict g)
    (continuousOn_iff_continuous_domRestrict.mp cg)
    (fun _ ↦ trivial)
  refine ⟨a, ca, fun p x t ht' ↦ ?_⟩
  obtain ⟨n, htn, hnt⟩ : ∃ n, r (n+1) ≤ t.val ∧ t.val ≤ r n := by
    obtain ⟨m,hm⟩ := exists_nat_one_div_lt t.property
    have hh : ∃ n, r (n+1) < t.val := ⟨m, lt_of_le_of_lt
      (one_div_le_one_div_of_le (by positivity) (by push_cast; linarith)) hm⟩
    refine ⟨Nat.find hh, (Nat.find_spec hh).le, ?_⟩
    generalize hn : Nat.find hh = n
    cases n with
    | zero => simpa [r] using ht'
    | succ n => exact le_of_not_gt (Nat.find_min hh (show n < Nat.find hh by omega))
  obtain ⟨z, hz⟩ := mem_iUnion.mp (hcov n (mem_univ (p,x)))
  obtain ⟨hu, hdist⟩ := mem_iUnion.mp hz
  let i : J := ⟨n,z,hu⟩
  have hm : (k i,t) ∈ T i := ⟨rfl, htn, hnt⟩
  have he : a (k i,t) = z.2 :=
    (congrFun ha ⟨_,mem_iUnion.mpr ⟨i,hm⟩⟩).trans (hg _ i hm)
  rw [mem_ball, Prod.dist_eq, max_lt_iff] at hdist
  have hle : b n + b n ≤ t.val ^ 3 := by
    unfold b
    linarith [pow_le_pow_left₀ (show 0 ≤ r (n+1) by unfold r; positivity) htn 3]
  refine ⟨k i, (dist_triangle_right _ _ z.1).trans
    ((add_le_add (mem_ball.mp (hmem i)).le hdist.1.le).trans hle), ?_⟩
  rw [he, dist_comm]
  linarith [hb n, hdist.2]

private lemma sup_attained {A P : Type} [TopologicalSpace A] [TopologicalSpace P]
    [CompactSpace A] [Nonempty A] {f : P → A → ℝ} (hf : Continuous (uncurry f))
    (p : P) : ∃ z, sSup (f p '' univ) = f p z ∧ ∀ y, f p y ≤ sSup (f p '' univ) := by
  have hc : Continuous (f p) := hf.comp (Continuous.prodMk_right _)
  obtain ⟨z, -, hz⟩ := isCompact_univ.exists_sSup_image_eq univ_nonempty hc.continuousOn
  exact ⟨z, hz, fun y ↦ le_csSup (isCompact_univ.image hc).bddAbove
    (mem_image_of_mem _ (mem_univ y))⟩

private abbrev Param (K X : Type) [MetricSpace K] [MetricSpace X] :=
  C(K × X, ℝ) × Pos

section
variable {K X : Type} [MetricSpace K] [CompactSpace K] [Nonempty K]
    [MetricSpace X] [DendriteC2.Tree X]

private lemma smooth (G : Geom X) (a : K × Pos → X) (ca : Continuous a) :
    ∃ f : Param K X × K → X, Continuous f ∧
      ∀ (u : Param K X) (k : K) (z : K × X),
        let t := u.2.val
        let b := max (t^2 * G.d z.2 (a (k,u.2))) (dist k z.1 + u.1 z)
        t^2 * G.d (f (u,k)) (a (k,u.2)) ≤ b ∧
        ∀ B : Cnt X, ∃ w : K × X, t * G.gap B (f (u,k)) ≤ b +
          max 0 (t * G.gap B w.2 - (dist k w.1 + u.1 w)) := by
  let P := Param K X × K
  let H (p : P × Cnt X) (w : K × X) := p.1.1.2.val * G.gap p.2 w.2 -
    (dist p.1.2 w.1 + p.1.1.1 w)
  have ch : Continuous (uncurry H) :=
    ((continuous_subtypeVal.comp continuous_fst.fst.fst.snd).mul
      (G.cg.comp (continuous_fst.snd.prodMk continuous_snd.snd))).sub
      ((continuous_fst.fst.snd.dist continuous_snd.fst).add
        (continuous_fst.fst.fst.fst.eval continuous_snd))
  let L (p : P × Cnt X) := max 0 (sSup (H p '' univ))
  have cl : Continuous L := continuous_const.max (isCompact_univ.continuous_sSup (f := H) ch)
  let T (p : P × X) (B : Cnt X) := p.1.1.2.val * G.gap B p.2 - L (p.1,B)
  have ct : Continuous (uncurry T) :=
    ((continuous_subtypeVal.comp continuous_fst.fst.fst.snd).mul
      (G.cg.comp (continuous_snd.prodMk continuous_fst.snd))).sub
      (cl.comp (continuous_fst.fst.prodMk continuous_snd))
  have : Nonempty (Cnt X) := ⟨whole X⟩
  let v (p : P) := a (p.2, p.1.2)
  let F (p : P) (y : X) :=
    max (p.1.2.val ^ 2 * G.d y (v p)) (sSup (T (p,y) '' univ))
  have cf : Continuous (uncurry F) :=
    (((continuous_subtypeVal.comp continuous_fst.fst.snd).pow 2).mul
      (G.cd.comp (continuous_snd.prodMk (ca.comp
        (continuous_fst.snd.prodMk continuous_fst.fst.snd))))).max
      (isCompact_univ.continuous_sSup (f := T) ct)
  have hu (p : P) (x) (_ : x ∈ (whole X).val.val) (y) (_ : y ∈ (whole X).val.val)
      (hne : x ≠ y) : ∃ c ∈ (whole X).val.val, F p c < max (F p x) (F p y) := by
    obtain ⟨c,hc,hcx,hcy⟩ := DendriteC2.exists_between hne
    refine ⟨c, trivial, ?_⟩
    have hp := p.1.2.property
    have hmain : p.1.2.val ^ 2 * G.d c (v p) < max (F p x) (F p y) := by
      rcases arc_via x (v p) y hc with h | h
      · exact ((mul_lt_mul_of_pos_left (G.strict _ _ _ h hcx)
          (pow_pos hp 2)).trans_le (le_max_left _ _)).trans_le (le_max_left _ _)
      rw [arcHull_comm] at h
      exact ((mul_lt_mul_of_pos_left (G.strict _ _ _ h hcy)
        (pow_pos hp 2)).trans_le (le_max_left _ _)).trans_le (le_max_right _ _)
    refine max_lt hmain ?_
    obtain ⟨B,he,-⟩ := sup_attained ct (p,c)
    rw [he]
    by_cases h : 0 < G.gap B c
    · obtain ⟨-, -, hx⟩ := sup_attained ct (p,x)
      obtain ⟨-, -, hy⟩ := sup_attained ct (p,y)
      rcases G.split B hc hcx hcy h with hh | hh
      · have hlt : T (p,c) B < T (p,x) B :=
          sub_lt_sub_right (mul_lt_mul_of_pos_left hh hp) _
        exact ((hlt.trans_le (hx B)).trans_le (le_max_right _ _)).trans_le (le_max_left _ _)
      have hlt : T (p,c) B < T (p,y) B :=
        sub_lt_sub_right (mul_lt_mul_of_pos_left hh hp) _
      exact ((hlt.trans_le (hy B)).trans_le (le_max_right _ _)).trans_le (le_max_right _ _)
    have hh : T (p,c) B ≤ 0 := sub_nonpos.mpr
      ((mul_nonpos_of_nonneg_of_nonpos hp.le (le_of_not_gt h)).trans (le_max_left _ _))
    exact hh.trans_lt ((mul_nonneg (sq_nonneg _) (G.nn _ _)).trans_lt hmain)
  obtain ⟨f, c, -, hm⟩ := continuous_min (fun _ ↦ whole X) continuous_const F cf hu
  refine ⟨f, c, fun u k z ↦ ?_⟩
  let p : P := (u,k)
  let b := max (u.2.val ^ 2 * G.d z.2 (v p)) (dist k z.1 + u.1 z)
  have hb : F p (f p) ≤ b := by
    refine (hm p (show z.2 ∈ (whole X).val.val from trivial)).trans
      (max_le (le_max_left _ _) (le_trans ?_ (le_max_right _ _)))
    obtain ⟨B,he,-⟩ := sup_attained ct (p,z.2)
    rw [he]
    obtain ⟨-, -, h⟩ := sup_attained ch (p,B)
    have hl : H (p,B) z ≤ L (p,B) := (h z).trans (le_max_right _ _)
    exact sub_le_comm.mp hl
  refine ⟨(le_max_left _ _).trans hb, fun B ↦ ?_⟩
  obtain ⟨w, hw, -⟩ := sup_attained ch (p,B)
  obtain ⟨-, -, h⟩ := sup_attained ct (p, f p)
  have ht : T (p, f p) B ≤ b := ((h B).trans (le_max_right _ _)).trans hb
  refine ⟨w, ?_⟩
  exact (sub_le_iff_le_add.mp ht).trans_eq (congrArg (b + ·) (congrArg (max 0) hw))
end

private structure Approx (K X : Type) [MetricSpace K] [MetricSpace X] where
  g : Geom X
  a : K × Pos → X
  near : ∀ (k : K) (x : X) (t : Pos), t.val ≤ 1 →
    ∃ l, dist l k ≤ t.val ^ 3 ∧ dist (a (l,t)) x ≤ t.val ^ 3
  f : Param K X × K → X
  cf : Continuous f
  est : ∀ (u : Param K X) (k : K) (z : K × X),
    let t := u.2.val
    let b := max (t^2 * g.d z.2 (a (k,u.2))) (dist k z.1 + u.1 z)
    t^2 * g.d (f (u,k)) (a (k,u.2)) ≤ b ∧
    ∀ B : Cnt X, ∃ w : K × X, t * g.gap B (f (u,k)) ≤ b +
      max 0 (t * g.gap B w.2 - (dist k w.1 + u.1 w))

section

variable {K X : Type} [MetricSpace K] [CompactSpace K] [Nonempty K] [MetricSpace X]
    [DendriteC2.Tree X] {R : K → Cnt X}

private def Approx.sol (A : Approx K X) (hR : Continuous R) (p : Param K X) : Sel R :=
  ⟨⟨fun k ↦ A.g.proj (R k) (A.f (p,k)),
    A.g.cp.comp (hR.prodMk (A.cf.comp (Continuous.prodMk_right _)))⟩, fun _ ↦ A.g.mem _ _⟩

omit [CompactSpace K] [Nonempty K] [DendriteC2.Tree X] in
private lemma Approx.cs (A : Approx K X) (hR : Continuous R) :
    Continuous (A.sol hR) :=
  (ContinuousMap.continuous_of_continuous_uncurry (fun p ↦ (A.sol hR p).val)
    (A.g.cp.comp ((hR.comp continuous_snd).prodMk A.cf))).subtype_mk _

private def Fit (u : Param K X) : Prop :=
  ∃ F : Fields R, dist u.1 (profile F.val) ≤ u.2.val ^ 3

omit [Nonempty K] [DendriteC2.Tree X] in
private lemma fit_le [CompactSpace X] {u : Param K X} {F : Fields R}
    (hf : dist u.1 (profile F.val) ≤ u.2.val ^ 3) {z} (hz : z ∈ F.val.val) :
    u.1 z ≤ u.2.val ^ 3 := by
  have h := (ContinuousMap.dist_apply_le_dist (f := u.1) (g := profile F.val) z).trans hf
  change dist (u.1 z) (infDist z F.val.val) ≤ _ at h
  rw [infDist_zero_of_mem hz, Real.dist_eq, sub_zero] at h
  exact (le_abs_self _).trans h

omit [Nonempty K] in
private lemma Approx.upper (A : Approx K X) (hR : Continuous R) (F : Fields R)
    (u : ℕ → Param K X) (hu : ∀ n, Fit (R := R) (u n))
    (cp : Tendsto (fun n ↦ (u n).1) atTop (𝓝 (profile F.val)))
    (ct : Tendsto (fun n ↦ (u n).2.val) atTop (𝓝 0))
    {U : Set (K × X)} (ho : IsOpen U) (hin : F.val.val ⊆ U) :
    ∃ n, ∀ k, (k, (A.sol hR (u n)).val k) ∈ U := by
  by_contra! hn
  choose k hk using hn
  let G := A.g
  let y (n) := A.f (u n,k n)
  let t (n) := (u n).2.val
  obtain ⟨⟨l,x⟩, φ, hφ, hlim⟩ := CompactSpace.tendsto_subseq (fun n ↦ (k n, y n))
  have hc : IsClosed (fibre F.val l) :=
    F.val.property.1.preimage (continuous_const.prodMk continuous_id)
  let B : Cnt X := ⟨⟨_, hc, (F.property.1 l).nonempty⟩, F.property.1 l⟩
  obtain ⟨⟨v,b⟩, -, hbound⟩ := isCompact_univ.exists_isMaxOn
    univ_nonempty G.cd.continuousOn
  let D := G.d v b
  have hb (n) : ∃ w : K × X,
      G.gap B (y n) ≤ max (t n * D) (t n ^ 2) +
        max 0 (G.gap B w.2 - (dist (k n) w.1 + (u n).1 w) / t n) := by
    obtain ⟨E, he⟩ := hu n
    obtain ⟨z,hz⟩ := (E.property.1 (k n)).nonempty
    obtain ⟨w, hw⟩ := (A.est (u n) (k n) (k n,z)).2 B
    have ht : 0 < t n := (u n).2.property
    refine ⟨w, (mul_le_mul_iff_right₀ ht).mp (hw.trans ?_)⟩
    rw [mul_add, mul_max_of_nonneg _ _ ht.le, mul_max_of_nonneg _ _ ht.le, mul_zero,
      mul_sub, mul_div_cancel₀ _ ht.ne']
    refine add_le_add (max_le_max ?_ ?_) le_rfl
    · have h : G.d z (A.a (k n,(u n).2)) ≤ D := hbound (mem_univ (z, A.a _))
      rw [← mul_assoc, ← sq]
      exact mul_le_mul_of_nonneg_left h (sq_nonneg _)
    rw [dist_self, zero_add, ← pow_succ']
    exact fit_le he (show (k n,z) ∈ E.val.val from hz)
  choose w hw using hb
  obtain ⟨q, ψ, hψ, hq⟩ := CompactSpace.tendsto_subseq (w ∘ φ)
  let j := φ ∘ ψ
  have hj := (hφ.comp hψ).tendsto_atTop
  have ht := ct.comp hj
  have hp := cp.comp hj
  have hl : Tendsto (k ∘ j) atTop (𝓝 l) := (hlim.comp hψ.tendsto_atTop).fst_nhds
  have hx : Tendsto (y ∘ j) atTop (𝓝 x) := (hlim.comp hψ.tendsto_atTop).snd_nhds
  let r (n) := dist (k (j n)) (w (j n)).1 + (u (j n)).1 (w (j n))
  have hr : Tendsto r atTop (𝓝 (dist l q.1 + infDist q F.val.val)) :=
    (hl.dist hq.fst_nhds).add (hp.eval hq)
  have hg := (G.cg.tendsto (B,q.2)).comp (tendsto_const_nhds.prodMk_nhds hq.snd_nhds)
  have hz := (G.cg.tendsto (B,x)).comp (tendsto_const_nhds.prodMk_nhds hx)
  have hD : Tendsto (fun n ↦ max (t (j n) * D) (t (j n) ^ 2)) atTop (𝓝 0) := by
    simpa [t,j] using (ht.mul_const D).max (ht.pow 2)
  have he : G.gap B x ≤ 0 := by
    rcases (add_nonneg (dist_nonneg (x := l) (y := q.1))
      (infDist_nonneg (x := q) (s := F.val.val))).eq_or_lt with he | he
    · have h1 : l = q.1 := dist_le_zero.mp (by
        linarith [infDist_nonneg (x := q) (s := F.val.val)])
      have h2 : q ∈ F.val.val := (F.val.property.1.mem_iff_infDist_zero F.val.property.2).mpr
        (by rw [h1, dist_self, zero_add] at he; exact he.symm)
      have h3 : q.2 ∈ B.val.val := by change (l,q.2) ∈ F.val.val; rwa [h1]
      have h0 : G.gap B q.2 = 0 := by unfold Geom.gap; rw [G.fix h3, G.zero]
      have h4 : Tendsto (fun n ↦ G.gap B (w (j n)).2) atTop (𝓝 0) := h0 ▸ hg
      have h5 : Tendsto (fun n ↦ max (t (j n) * D) (t (j n) ^ 2) +
          (G.gap B (w (j n)).2 + t (j n)^2)) atTop (𝓝 0) := by
        simpa [t,j] using hD.add (h4.add (ht.pow 2))
      apply le_of_tendsto_of_tendsto hz h5
      filter_upwards with n
      refine (hw _).trans (add_le_add le_rfl (max_le
        (add_nonneg (G.nn _ _) (sq_nonneg _)) ?_))
      have ht' : 0 < t (j n) := (u _).2.property
      obtain ⟨E, he'⟩ := hu (j n)
      have hu' := (ContinuousMap.dist_apply_le_dist (f := (u (j n)).1)
        (g := profile E.val) (w (j n))).trans he'
      rw [Real.dist_eq, abs_le] at hu'
      have hnn : 0 ≤ profile E.val (w (j n)) := infDist_nonneg
      have hneg : -(t (j n)^2) ≤ r n / t (j n) :=
        (le_div_iff₀ ht').mpr (by
          unfold r
          rw [neg_mul, ← pow_succ, show 2 + 1 = (3:ℕ) from rfl]
          unfold t
          linarith [hu'.1, dist_nonneg (x := k (j n)) (y := (w (j n)).1)])
      unfold r at hneg
      exact sub_le_iff_le_add.mpr (by linarith)
    have he' := (ht.mul hg).eventually_lt hr (by simpa using he)
    apply le_of_tendsto_of_tendsto hz hD
    filter_upwards [he'] with n hn'
    refine (hw _).trans ?_
    have ht' : 0 < t (j n) := (u _).2.property
    have hle : G.gap B (w (j n)).2 ≤ r n / t (j n) := (le_div_iff₀ ht').mpr
      (by rw [mul_comm]; exact hn'.le)
    exact add_le_of_nonpos_right (max_le le_rfl (sub_nonpos.mpr hle))
  have hfix : x = G.proj B x := by
    by_contra hne
    exact (G.pos hne).not_ge he
  have hin' : x ∈ fibre F.val l := hfix.symm ▸ G.mem B x
  have hc' := hl.prodMk_nhds ((G.cp.tendsto (R l,x)).comp
    (((hR.tendsto _).comp hl).prodMk_nhds hx))
  have hm : (l, G.proj (R l) x) ∈ U := by
    rw [G.fix (F.property.2 l hin')]
    exact hin hin'
  obtain ⟨n, hn'⟩ := (hc'.eventually (ho.mem_nhds hm)).exists
  exact hk (j n) hn'

omit [Nonempty K] in
private lemma Approx.lower (A : Approx K X) (hR : Continuous R) (F : Fields R)
    (u : ℕ → Param K X) (hu : ∀ n, Fit (R := R) (u n))
    (cp : Tendsto (fun n ↦ (u n).1) atTop (𝓝 (profile F.val)))
    (ct : Tendsto (fun n ↦ (u n).2.val) atTop (𝓝 0))
    {U : Set (K × X)} (ho : IsOpen U) (hin : (F.val.val ∩ U).Nonempty) :
    ∃ n k, (k, (A.sol hR (u n)).val k) ∈ U := by
  obtain ⟨⟨k,x⟩,hx,hkx⟩ := hin
  let G := A.g
  let t (n) := (u n).2.val
  choose E he using hu
  choose z hz hd using fun n ↦ (E n).val.property.1.isCompact.exists_infDist_eq_dist
    (E n).val.property.2 (k,x)
  have hz' : Tendsto z atTop (𝓝 (k,x)) := by
    have hl := cp.congr_dist (f₂ := fun n ↦ profile (E n).val)
      (squeeze_zero (fun _ ↦ dist_nonneg) he (by simpa using ct.pow 3))
    have hh := hl.eval (tendsto_const_nhds (x := (k,x)))
    change Tendsto (fun n ↦ infDist (k,x) (E n).val.val) atTop (𝓝 (infDist (k,x) F.val.val)) at hh
    rw [infDist_zero_of_mem hx] at hh
    exact tendsto_const_nhds.congr_dist (hh.congr hd)
  have hnear (n) : ∃ l, t n ≤ 1 → dist l (z n).1 ≤ t n ^ 3 ∧
      dist (A.a (l,(u n).2)) (z n).2 ≤ t n ^ 3 := by
    by_cases h : t n ≤ 1
    · obtain ⟨l,h⟩ := A.near (z n).1 (z n).2 (u n).2 h
      exact ⟨l, fun _ ↦ h⟩
    exact ⟨k, fun h' ↦ (h h').elim⟩
  choose l hl using hnear
  let v (n) := A.a (l n,(u n).2)
  have h1 : ∀ᶠ n in atTop, t n ≤ 1 := ct.eventually (ge_mem_nhds zero_lt_one)
  have ht3 : Tendsto (fun n ↦ t n ^ 3) atTop (𝓝 0) := by simpa [t] using ct.pow 3
  have hl' : Tendsto l atTop (𝓝 k) := hz'.fst_nhds.congr_dist
    (squeeze_zero' (Eventually.of_forall fun _ ↦ dist_nonneg)
      (h1.mono fun n hn ↦ by rw [dist_comm]; exact (hl n hn).1) ht3)
  have hv : Tendsto v atTop (𝓝 x) := hz'.snd_nhds.congr_dist
    (squeeze_zero' (Eventually.of_forall fun _ ↦ dist_nonneg)
      (h1.mono fun n hn ↦ by rw [dist_comm]; exact (hl n hn).2) ht3)
  let y (n) := A.f (u n,l n)
  have hb : ∀ᶠ n in atTop, G.d (y n) (v n) ≤ max (G.d (z n).2 (v n)) (2 * t n) := by
    filter_upwards [h1] with n hn
    have ht : 0 < t n := (u n).2.property
    apply (mul_le_mul_iff_right₀ (pow_pos ht 2)).mp
    rw [mul_max_of_nonneg _ _ (sq_nonneg _)]
    refine (A.est (u n) (l n) (z n)).1.trans (max_le_max le_rfl ?_)
    linarith only [(hl n hn).1, show (u n).1 (z n) ≤ t n ^ 3 from fit_le (he n) (hz n)]
  obtain ⟨w, φ, hφ, hw⟩ := CompactSpace.tendsto_subseq y
  have hφ' := hφ.tendsto_atTop
  have hd' := (G.cd.tendsto (x,x)).comp (hz'.snd_nhds.prodMk_nhds hv)
  have hlim : G.d w x ≤ max (G.d x x) (2 * 0) :=
    le_of_tendsto_of_tendsto
      ((G.cd.tendsto (w,x)).comp (hw.prodMk_nhds (hv.comp hφ')))
      ((hd'.max (ct.const_mul 2)).comp hφ') (hφ'.eventually hb)
  have hfix : w = x := by
    by_contra hwx
    exact (G.pos hwx).not_ge (by simpa [G.zero] using hlim)
  subst w
  have hc' := (hl'.comp hφ').prodMk_nhds ((G.cp.tendsto (R k,x)).comp
    (((hR.tendsto _).comp (hl'.comp hφ')).prodMk_nhds hw))
  have hm : (k, G.proj (R k) x) ∈ U := by
    rw [G.fix (F.property.2 k hx)]
    exact hkx
  obtain ⟨n, hn'⟩ := (hc'.eventually (ho.mem_nhds hm)).exists
  exact ⟨φ n,l (φ n),hn'⟩

end

private lemma profile_inj {Y : Type} [MetricSpace Y] :
    Injective (profile : VietorisHyperspace Y → C(Y,ℝ)) := by
  intro F E he
  apply Subtype.ext
  ext y
  rw [F.property.1.mem_iff_infDist_zero F.property.2,
    E.property.1.mem_iff_infDist_zero E.property.2]
  change profile F y = 0 ↔ profile E y = 0
  rw [he]

section
variable {K X : Type} [MetricSpace K] [CompactSpace K] [Nonempty K] [MetricSpace X]
    [DendriteC2.Tree X] {R : K → Cnt X}

private lemma Approx.extend (A : Approx K X) (hR : Continuous R)
    {P : Type} [TopologicalSpace P] [SequentialSpace P] (p : P → C(K × X, ℝ)) (cp : Continuous p)
    (t : P → ℝ) (ct : Continuous t) (ht : ∀ x, 0 ≤ t x)
    (hf : ∀ x, ∃ F : Fields R, dist (p x) (profile F.val) ≤ (t x) ^ 3) :
    ∃ H : P → Fields R, Continuous H ∧ (∀ x, t x = 0 → profile (H x).val = p x) ∧
      ∀ x, 0 < t x → H x ∈ Single R := by
  classical
  choose F hF using hf
  let H (x : P) := if h : 0 < t x then graphF (A.sol hR (p x, ⟨t x,h⟩)) else F x
  have h0 (x : P) (hx : t x = 0) : profile (H x).val = p x := by
    simp only [H, hx, lt_self_iff_false, ↓reduceDIte]
    exact (dist_le_zero.mp (by simpa [hx] using hF x)).symm
  refine ⟨H, ?_, h0, fun x h ↦ by rw [show H x = _ from dite_eq_left h]; exact graph_mem _⟩
  have hc : ContinuousOn H {x | 0 < t x} := by
    rw [continuousOn_iff_continuous_domRestrict]
    let u (x : {x | 0 < t x}) : Param K X := (p x, ⟨t x,x.property⟩)
    have cu : Continuous u := (cp.comp continuous_subtypeVal).prodMk
      ((ct.comp continuous_subtypeVal).subtype_mk _)
    exact (continuous_graphF.comp ((A.cs hR).comp cu)).congr (fun x ↦ by
      change graphF (A.sol hR (u x)) = H x
      exact (show H x = _ from dite_eq_left (show 0 < t x from x.property)).symm)
  let V := fun x ↦ (H x).val
  have test (O : Set (VietorisHyperspace (K × X))) (ho : IsOpen O)
      (lim : ∀ E : Fields R, ∀ u : ℕ → Param K X, (∀ n, Fit (R := R) (u n)) →
        Tendsto (fun n ↦ (u n).1) atTop (𝓝 (profile E.val)) →
        Tendsto (fun n ↦ (u n).2.val) atTop (𝓝 0) → E.val ∈ O →
        ∃ n, (graphF (A.sol hR (u n))).val ∈ O) : IsOpen (V ⁻¹' O) := by
    apply isClosed_compl_iff.mp
    apply IsSeqClosed.isClosed
    intro s x hs hx h
    change V x ∈ O at h
    rcases (ht x).eq_or_lt with htx | htx
    · have ht0 := htx.symm
      by_cases hh : ∃ᶠ n in atTop, 0 < t (s n)
      · obtain ⟨φ,hφ,hp⟩ := extraction_of_frequently_atTop hh
        let u (n : ℕ) : Param K X := (p (s (φ n)), ⟨t (s (φ n)),hp n⟩)
        have hs' := hx.comp hφ.tendsto_atTop
        obtain ⟨n, hn⟩ := lim (H x) u (fun n ↦ ⟨_,hF (s (φ n))⟩)
          (by rw [h0 x ht0]; exact (cp.tendsto _).comp hs')
          (by rw [← ht0]; exact (ct.tendsto _).comp hs') h
        apply hs (φ n)
        change (H (s (φ n))).val ∈ O
        rw [show H (s (φ n)) = _ from dite_eq_left (hp n)]
        exact hn
      have hv : Tendsto (V ∘ s) atTop (𝓝 (V x)) := by
        rw [(continuous_profile.isClosedEmbedding profile_inj).isEmbedding.tendsto_nhds_iff]
        change Tendsto _ _ (𝓝 (profile (H x).val))
        rw [h0 x ht0]
        apply ((cp.tendsto _).comp hx).congr'
        filter_upwards [not_frequently.mp hh] with n hn
        exact (h0 _ (le_antisymm (le_of_not_gt hn) (ht _))).symm
      obtain ⟨n,hn⟩ := (hv.eventually (ho.mem_nhds h)).exists
      exact hs n hn
    have hm : {x | 0 < t x} ∈ 𝓝 x := (isOpen_lt continuous_const ct).mem_nhds htx
    have hv : Tendsto (V ∘ s) atTop (𝓝 (V x)) :=
      (continuous_subtypeVal.tendsto _).comp ((hc.continuousAt hm).tendsto.comp hx)
    obtain ⟨n,hn⟩ := (hv.eventually (ho.mem_nhds h)).exists
    exact hs n hn
  apply continuous_induced_rng.mpr
  refine continuous_generateFrom_iff.mpr ?_
  rintro _ (⟨U,ho,rfl⟩ | ⟨U,ho,rfl⟩)
  · apply test _ (isOpen_subset ho)
    intro E u hu cp' ct' hin
    obtain ⟨n,hn⟩ := A.upper hR E u hu cp' ct' ho hin
    refine ⟨n, ?_⟩
    rintro ⟨k,y⟩ (h : (A.sol hR (u n)).val k = y)
    exact h ▸ hn k
  apply test _ (isOpen_meets ho)
  intro E u hu cp' ct' hin
  obtain ⟨n,k,hk⟩ := A.lower hR E u hu cp' ct' ho hin
  exact ⟨n, ⟨(k,_),rfl,hk⟩⟩

end

section
variable {K X : Type} [MetricSpace K] [CompactSpace K] [Nonempty K] [MetricSpace X]
    [DendriteC2.Tree X] {R : K → Cnt X}

omit [Nonempty K] in
private lemma contract (G : Geom X) (hR : Continuous R) :
    ∃ a : ↥(Fields R) × I → Fields R, Continuous a ∧ (∀ F, a (F,1) = F) ∧
      (∀ F E, a (F,0) = a (E,0)) ∧ ∀ F t u, a (a (F,t),u) = a (F,t*u) := by
  obtain ⟨m,cm,mm,m1,m0,mt⟩ := travel G
  let o := Classical.arbitrary X
  let b (k) := G.proj (R k) o
  let f (t : I) (k : K) (x : X) := m ((x,b k),t)
  let g (p : (↥(Fields R) × I) × (K × X)) := (p.2.1,f p.1.2 p.2.1 p.2.2)
  have cb : Continuous b := G.cp.comp (hR.prodMk continuous_const)
  have cg : Continuous g := continuous_snd.fst.prodMk (cm.comp
    ((continuous_snd.snd.prodMk (cb.comp continuous_snd.fst)).prodMk continuous_fst.snd))
  let H (p : ↥(Fields R) × I) : VietorisHyperspace (K × X) :=
    ⟨(fun z ↦ g (p,z)) '' p.1.val.val, (p.1.val.property.1.isCompact.image
      (cg.comp (Continuous.prodMk_right p))).isClosed, p.1.val.property.2.image _⟩
  have cH : Continuous H := continuous_image_param
    (continuous_subtypeVal.comp continuous_fst) cg (fun _ ↦ rfl)
  have hf (F : Fields R) (t k) :
      fibre (H (F,t)) k = f t k '' fibre F.val k := by
    ext y
    constructor
    · rintro ⟨⟨l,x⟩, hx, he⟩
      obtain rfl : l = k := congrArg Prod.fst he
      exact ⟨x,hx,congrArg Prod.snd he⟩
    rintro ⟨x,hx,rfl⟩
    exact ⟨(k,x),hx,rfl⟩
  have hm (p) : H p ∈ Fields R := by
    obtain ⟨F,t⟩ := p
    constructor
    · intro k
      rw [hf]
      exact (F.property.1 k).image _
        (cm.comp ((continuous_id.prodMk continuous_const).prodMk continuous_const)).continuousOn
    intro k
    rw [hf]
    rintro _ ⟨x,hx,rfl⟩
    exact arcHull_subset (R k).property.isPreconnected (F.property.2 _ hx) (G.mem _ _) (mm _ _ _)
  let a (p) : Fields R := ⟨H p,hm p⟩
  have ha (F : Fields R) (t k) :
      fibre (a (F,t)).val k = f t k '' fibre F.val k := hf _ _ _
  refine ⟨a,cH.subtype_mk _, fun F ↦ ?_, fun F E ↦ ?_, fun F t u ↦ ?_⟩
  · apply Subtype.ext
    apply Subtype.ext
    ext ⟨k,x⟩
    change x ∈ fibre (a (F,1)).val k ↔ x ∈ fibre F.val k
    rw [ha]
    simp [f, m1]
  · apply Subtype.ext
    apply Subtype.ext
    ext ⟨k,x⟩
    change x ∈ fibre (a (F,0)).val k ↔ x ∈ fibre (a (E,0)).val k
    rw [ha, ha]
    simp [f,m0,(F.property.1 k).nonempty,(E.property.1 k).nonempty]
  apply Subtype.ext
  apply Subtype.ext
  ext ⟨k,x⟩
  change x ∈ fibre (a (a (F,t),u)).val k ↔ x ∈ fibre (a (F,t*u)).val k
  rw [ha, ha, ha, image_image]
  simp [f, mt]

private lemma retract [CompactSpace (Fields R)] [Nonempty (Fields R)]
    (A : Approx K X) (hR : Continuous R) (i : Fields R → Cube) (hi : IsClosedEmbedding i) :
    ∃ H : Cube → Fields R, Continuous H ∧ ∀ F, H (i F) = F := by
  let P (F : Fields R) := profile F.val
  have cp : Continuous P := continuous_profile.comp continuous_subtypeVal
  let B : C(↥(Fields R) × (K × X),ℝ) :=
    ⟨fun z ↦ P z.1 z.2, (cp.comp continuous_fst).eval continuous_snd⟩
  obtain ⟨D,hD⟩ := ContinuousMap.exists_extension' (hi.prodMap IsClosedEmbedding.id) B
  let p := D.curry
  let t (x) := (infDist (p x) (range P)) ^ (1 / 3 : ℝ)
  have ct : Continuous t :=
    ((continuous_infDist_pt _).comp p.continuous).rpow_const (fun _ ↦ .inr (by norm_num))
  have ht (x) : 0 ≤ t x := Real.rpow_nonneg infDist_nonneg _
  have hf (x) : ∃ F : Fields R, dist (p x) (profile F.val) ≤ (t x)^3 := by
    obtain ⟨_,⟨F,rfl⟩,he⟩ := (isCompact_range cp).exists_infDist_eq_dist (range_nonempty _) (p x)
    refine ⟨F, ?_⟩
    unfold t
    rw [← Real.rpow_mul_natCast infDist_nonneg, show (1 / 3 : ℝ) * (3 : ℕ) = 1 by norm_num,
      Real.rpow_one, he]
  obtain ⟨H,cH,h0,-⟩ := A.extend hR p p.continuous t ct ht hf
  refine ⟨H,cH,fun F ↦ Subtype.ext (profile_inj ?_)⟩
  have he : p (i F) = P F := ContinuousMap.ext fun w ↦ congrFun hD (F,w)
  refine (h0 _ ?_).trans he
  unfold t
  rw [he, infDist_zero_of_mem (mem_range_self _), Real.zero_rpow (by norm_num)]

private lemma push (A : Approx K X) (hR : Continuous R) :
    ∃ H : ↥(Fields R) × I → Fields R, Continuous H ∧ (∀ F, H (F,0) = F) ∧
      ∀ F t, t ≠ 0 → H (F,t) ∈ Single R := by
  have : SecondCountableTopology (VietorisHyperspace (K × X)) := by infer_instance
  obtain ⟨H,cH,h0,hp⟩ := A.extend hR (fun z : ↥(Fields R) × I ↦ profile z.1.val)
    (continuous_profile.comp (continuous_subtypeVal.comp continuous_fst)) (fun z ↦ z.2.val)
    (continuous_subtypeVal.comp continuous_snd) (fun z ↦ z.2.property.1)
    (fun z ↦ ⟨z.1, by rw [dist_self]; exact pow_nonneg z.2.property.1 _⟩)
  exact ⟨H,cH,fun F ↦ Subtype.ext (profile_inj (h0 (F,0) rfl)), fun F t h ↦
    hp (F,t) (lt_of_le_of_ne t.property.1 (fun he ↦ h (Subtype.ext he.symm)))⟩

end

private abbrev J := OnePoint ℕ

private def decay (n : ℕ) : I := ⟨1 / ((n:ℝ)+1), by positivity,
  one_div_le_one_div_of_le (show (0:ℝ) < 1 by norm_num) (by simp) |>.trans (by norm_num)⟩

private lemma decay_pos (n) : 0 < (decay n).val := by change 0 < 1 / ((n:ℝ)+1); positivity

private lemma decay_lim : Tendsto (fun n ↦ (decay n).val) atTop (𝓝 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat

private lemma widths :
    ∃ w : (Cube × I) × J → I, Continuous w ∧ (∀ x i, w ((x,0),i) = 0) ∧
      (∀ x t, w ((x,t),↑(0:ℕ)) = t) ∧
      ∀ x y t u, t ≠ 0 → (∀ i, w ((x,t),i) = w ((y,u),i)) → x = y := by
  let c : ℕ → C(Cube,I)
    | 0 => ContinuousMap.const Cube 1
    | n+1 => ⟨fun x ↦ x n, continuous_apply _⟩
  let f (n : ℕ) : C(Cube,I) := ⟨fun x ↦ decay n * c n x,
    continuous_const.mul (c n).continuous⟩
  let b : C(Cube,I) := ContinuousMap.const _ 0
  have hf : Tendsto f atTop (𝓝 b) := by
    apply tendsto_iff_dist_tendsto_zero.mpr
    refine squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦
      (ContinuousMap.dist_le (decay_pos n).le).mpr ?_) decay_lim
    intro x
    change dist (decay n * c n x).val (0:ℝ) ≤ _
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (decay n * c n x).property.1]
    exact mul_le_of_le_one_right (decay_pos n).le (c n x).property.2
  let v := OnePoint.continuousMapMkNat f b hf
  let w (z : (Cube × I) × J) := z.1.2 * v z.2 z.1.1
  have hw (x t) : w ((x,t),↑(0:ℕ)) = t := by
    change t * (decay 0 * 1) = t
    simp [show decay 0 = 1 from Subtype.ext (by simp [decay])]
  refine ⟨w,continuous_fst.snd.mul ((v.continuous.comp continuous_snd).eval continuous_fst.fst),
    fun _ _ ↦ zero_mul _,hw,fun x y t u ht he ↦ ?_⟩
  obtain rfl : t = u := (hw x t).symm.trans ((he _).trans (hw y u))
  funext n
  have hn : t * (decay (n+1) * x n) = t * (decay (n+1) * y n) := he (↑(n+1) : J)
  apply Subtype.ext
  exact mul_left_cancel₀ (decay_pos _).ne'
    (mul_left_cancel₀ (show t.val ≠ 0 from fun h ↦ ht (Subtype.ext h)) (congrArg Subtype.val hn))

private lemma width_le {X : Type} {e : I → X} (hi : Injective e) {a b t u : I}
    (h : range (fun v ↦ e (mix a v t)) ⊆ range (fun v ↦ e (mix b v u))) :
    t.val ≤ u.val := by
  obtain ⟨p,hp⟩ := h (mem_range_self 0)
  obtain ⟨q,hq⟩ := h (mem_range_self 1)
  have h0 := congrArg Subtype.val (hi hp)
  have h1 := congrArg Subtype.val (hi hq)
  simp [mix] at h0 h1
  nlinarith [p.property.1, q.property.2, u.property.1]

private lemma union_cont {P X : Type} [TopologicalSpace P] [TopologicalSpace X]
    {F G H : P → VietorisHyperspace X} (cf : Continuous F) (cg : Continuous G)
    (he : ∀ x, (H x).val = (F x).val ∪ (G x).val) : Continuous H := by
  refine continuous_generateFrom_iff.mpr ?_
  rintro _ (⟨U,ho,rfl⟩ | ⟨U,ho,rfl⟩)
  · convert ((isOpen_subset ho).preimage cf).inter ((isOpen_subset ho).preimage cg) using 1
    ext p
    simp [he, union_subset_iff]
  convert ((isOpen_meets ho).preimage cf).union ((isOpen_meets ho).preimage cg) using 1
  ext p
  simp [he, union_inter_distrib_right]


private def Chart {K X : Type} [TopologicalSpace K] [TopologicalSpace X] (R : K → Cnt X) :=
  ∃ q : J → K, Continuous q ∧ Injective q ∧ ∃ e : J × I → X, Continuous e ∧
    (∀ i, Injective (fun t ↦ e (i,t))) ∧ ∀ i, range (fun t ↦ e (i,t)) = (R (q i)).val.val

section
variable {K X : Type} [MetricSpace K] [CompactSpace K] [Nonempty K] [MetricSpace X]
    [DendriteC2.Tree X] {R : K → Cnt X}

private lemma moves (A : Approx K X) (hR : Continuous R) (ch : Chart R) :
    Moves (Single R) := by
  refine ⟨push A hR, ?_⟩
  obtain ⟨q,cq,iq,e,ce,ie,he⟩ := ch
  obtain ⟨w,cw,w0,w1,iw⟩ := widths
  let S := Single R
  let P := (↥S × Cube) × I
  have hex (z : ↥S × J) : ∃ t, e (z.2,t) = ev z.1 (q z.2) :=
    show ev z.1 (q z.2) ∈ range (fun t ↦ e (z.2,t)) by
      rw [he]; exact z.1.val.property.2 _ (mem_ev _ _)
  choose b hb using hex
  have cb : Continuous b := by
    refine continuous_of_isClosed_graph ?_
    have h : graph b = {z | e (z.1.2,z.2) = ev z.1.1 (q z.1.2)} := by
      ext ⟨z,t⟩
      exact ⟨fun (h : b z = t) ↦ h ▸ hb z, fun h ↦ ie _ ((hb z).trans h.symm)⟩
    rw [h]
    exact isClosed_eq (ce.comp (continuous_fst.snd.prodMk continuous_snd))
      (continuous_ev.comp (continuous_fst.fst.prodMk (cq.comp continuous_fst.snd)))
  let width (p : P) (i : J) := w ((p.1.2,p.2),i)
  let d (p : P) (i : J) (v : I) := e (i, mix (b (p.1.1,i)) v (width p i))
  let f (z : P × J × I) := (q z.2.1,d z.1 z.2.1 z.2.2)
  have cf : Continuous f := by
    have cB : Continuous (fun z : P × J × I ↦ b (z.1.1.1,z.2.1)) :=
      cb.comp (continuous_fst.fst.fst.prodMk continuous_snd.fst)
    have cW : Continuous (fun z : P × J × I ↦ w ((z.1.1.2,z.1.2),z.2.1)) :=
      cw.comp ((continuous_fst.fst.snd.prodMk continuous_fst.snd).prodMk continuous_snd.fst)
    refine (cq.comp continuous_snd.fst).prodMk (ce.comp
      (continuous_snd.fst.prodMk ?_))
    have cm : Continuous (fun z : (I × I) × I ↦ mix z.1.1 z.1.2 z.2) := by
      unfold mix; fun_prop
    exact cm.comp ((cB.prodMk continuous_snd.snd).prodMk cW)
  let T (p : P) : VietorisHyperspace (K × X) :=
    ⟨range (fun z ↦ f (p,z)), (isCompact_range (cf.comp (Continuous.prodMk_right p))).isClosed,
      range_nonempty _⟩
  have cT : Continuous T := continuous_image_param (κ := fun _ ↦ fullV (J × I))
    continuous_const cf (fun _ ↦ (image_univ).symm)
  let V (p : P) : VietorisHyperspace (K × X) :=
    ⟨p.1.1.val.val.val ∪ (T p).val, p.1.1.val.val.property.1.union (T p).property.1,
      p.1.1.val.val.property.2.mono subset_union_left⟩
  have cV : Continuous V := union_cont
    (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_fst.fst)) cT
    (fun _ ↦ rfl)
  have old (p : P) (i : J) : ev p.1.1 (q i) ∈ range (d p i) :=
    ⟨b (p.1.1,i), by unfold d; rw [mix_self]; exact hb (p.1.1,i)⟩
  have tagged (p : P) (i : J) : fibre (V p) (q i) = range (d p i) := by
    ext x
    constructor
    · rintro (h | ⟨⟨j,v⟩,hj⟩)
      · rw [show x = ev p.1.1 (q i) from p.1.1.property _ h (mem_ev _ _)]
        exact old p i
      obtain rfl : j = i := iq (congrArg Prod.fst hj)
      exact ⟨v,congrArg Prod.snd hj⟩
    rintro ⟨v,rfl⟩
    exact Or.inr ⟨(i,v),rfl⟩
  have rest (p : P) (k : K) (hk : k ∉ range q) :
      fibre (V p) k = fibre p.1.1.val.val k := by
    ext x
    refine ⟨?_,fun h ↦ Or.inl h⟩
    rintro (h | ⟨⟨j,v⟩,hj⟩)
    · exact h
    exact (hk ⟨j,congrArg Prod.fst hj⟩).elim
  have hv (p : P) : V p ∈ Fields R := by
    constructor
    · intro k
      by_cases h : k ∈ range q
      · obtain ⟨i,rfl⟩ := h
        rw [tagged]
        exact isConnected_range ((cf.comp (continuous_const.prodMk
          (continuous_const.prodMk continuous_id))).snd)
      rw [rest p k h]
      exact p.1.1.val.property.1 k
    intro k
    by_cases h : k ∈ range q
    · obtain ⟨i,rfl⟩ := h
      rw [tagged, ← he]
      rintro _ ⟨v,rfl⟩
      exact ⟨_,rfl⟩
    rw [rest p k h]
    exact p.1.1.val.property.2 k
  let H (p : P) : Fields R := ⟨V p,hv p⟩
  have hrec (p p' : P) (hh : H p = H p') (i : J) :
      (width p i).val ≤ (width p' i).val := by
    apply width_le (ie i) (a := b (p.1.1,i)) (b := b (p'.1.1,i))
    change range (d p i) ⊆ range (d p' i)
    rw [← tagged, ← tagged, show V p = V p' from congrArg Subtype.val hh]
  refine ⟨H,cV.subtype_mk _,fun x ↦ ?_,fun x t ht h ↦ ?_,fun x y t u ht _ heq ↦ ?_⟩
  · apply Subtype.ext
    apply Subtype.ext
    exact union_eq_self_of_subset_right (by
      rintro _ ⟨⟨i,v⟩,rfl⟩
      change (q i, e (i, mix (b (x.1,i)) v (w ((x.2,0),i)))) ∈ x.1.val.val.val
      rw [w0,mix0,show e (i,b (x.1,i)) = _ from hb (x.1,i)]
      exact mem_ev _ _)
  · let i : J := ↑(0:ℕ)
    let p : P := (x,t)
    have hs : (fibre (V p) (q i)).Subsingleton := h _
    rw [tagged] at hs
    have hmix : mix (b (x.1,i)) 0 t = mix (b (x.1,i)) 1 t := by
      have hh := ie i (hs (mem_range_self 0) (mem_range_self 1))
      change mix _ _ (w ((x.2,t),↑(0:ℕ))) = mix _ _ (w ((x.2,t),↑(0:ℕ))) at hh
      rwa [w1] at hh
    have he' := congrArg Subtype.val hmix
    exact ht (Subtype.ext (by simpa [mix] using he'))
  exact iw _ _ _ _ ht (fun i ↦ Subtype.ext (le_antisymm (hrec _ _ heq i) (hrec _ _ heq.symm i)))
end

private lemma sizes :
    ∃ r : J → I, Continuous r ∧ Injective r ∧ ∀ i, 0 < (r i).val := by
  let f : C(J,I) := OnePoint.continuousMapMkNat decay (0:I)
    (tendsto_subtype_rng.mpr decay_lim)
  have hf : Injective f := by
    intro i j h
    induction i using OnePoint.rec <;> induction j using OnePoint.rec
    · rfl
    · rename_i n
      exact ((decay_pos n).ne (congrArg Subtype.val h)).elim
    · rename_i n
      exact ((decay_pos n).ne' (congrArg Subtype.val h)).elim
    rename_i m n
    have he : 1 / ((m:ℝ)+1) = 1 / ((n:ℝ)+1) := congrArg Subtype.val h
    have hmn : m = n := by simpa using he
    rw [hmn]
  let r (i) : I := ⟨(1 + (f i).val) / 2, by
    constructor <;> linarith [(f i).property.1, (f i).property.2]⟩
  refine ⟨r,by unfold r; fun_prop,fun i j h ↦ hf (Subtype.ext ?_), fun i ↦ ?_⟩
  · have he : (1 + (f i).val) / 2 = (1 + (f j).val) / 2 := congrArg Subtype.val h
    linarith
  change 0 < (1 + (f i).val) / 2
  linarith [(f i).property.1]

private lemma chart_id (X : Type) [MetricSpace X] [DendriteC2.Tree X] [Nontrivial X] :
    Chart (id : Cnt X → Cnt X) := by
  obtain ⟨x,y,hxy⟩ := exists_pair_ne X
  obtain ⟨γ,hγ,-,-,-⟩ := parametrize hxy
  obtain ⟨r,cr,ir,hr⟩ := sizes
  let e (z : J × I) := γ (r z.1 * z.2)
  have ce : Continuous e := hγ.continuous.comp ((cr.comp continuous_fst).mul continuous_snd)
  have ci (i : J) : Continuous (fun t ↦ e (i,t)) := ce.comp (Continuous.prodMk_right _)
  let q (i : J) : Cnt X :=
    ⟨⟨_,(isCompact_range (ci i)).isClosed,range_nonempty _⟩,isConnected_range (ci i)⟩
  have cq : Continuous q := Continuous.subtype_mk
    (continuous_image_param (κ := fun _ ↦ fullV I) continuous_const ce
      (fun _ ↦ image_univ.symm)) _
  have le (i j) (h : q i = q j) : (r i).val ≤ (r j).val := by
    have hm : e (i,1) ∈ (q j).val.val := by rw [← h]; exact mem_range_self 1
    obtain ⟨v,hv⟩ := hm
    have he : r j * v = r i * 1 := hγ.injective hv
    rw [mul_one] at he
    rw [← he]
    exact mul_le_of_le_one_right (hr j).le v.property.2
  refine ⟨q, cq, fun i j h ↦ ir (Subtype.ext (le_antisymm (le i j h) (le j i h.symm))),
    e,ce,fun i u v h ↦ ?_,fun _ ↦ rfl⟩
  exact Subtype.ext (mul_left_cancel₀ (hr i).ne' (congrArg Subtype.val (hγ.injective h)))

private lemma realize {K X : Type} [MetricSpace K] [CompactSpace K] [Nonempty K]
    [LocallyConnectedSpace K] [PreconnectedSpace K] [MetricSpace X] [DendriteC2.Tree X]
    (hX : DendriteSpace X) {R : K → Cnt X} (hR : Continuous R) (ch : Chart R) :
    Nonempty (Sel R ≃ₜ (ℕ → ℝ)) := by
  have hk (k : K) (ε : ℝ) (hε : 0 < ε) : (ball k ε).Infinite := by
    intro h
    have he := IsClopen.eq_univ ⟨h.isClosed,isOpen_ball⟩ ⟨k,mem_ball_self hε⟩
    rw [he] at h
    obtain ⟨q,-,iq,-⟩ := ch
    have : Infinite K := Infinite.of_injective (q ∘ ((↑) : ℕ → J)) (iq.comp OnePoint.coe_injective)
    exact infinite_univ h
  obtain ⟨G⟩ := mkGeom hX
  obtain ⟨a,ca,ha⟩ := anchors hX hk
  obtain ⟨f,cf,hf⟩ := smooth G a ca
  let A : Approx K X := ⟨G,a,ha,f,cf,hf⟩
  have h := moves A hR ch
  have : Nonempty (Fields R) :=
    ⟨graphF (A.sol hR (0,⟨1,zero_lt_one⟩))⟩
  have : CompactSpace (Fields R) := isCompact_iff_compactSpace.mp (fields_closed hR).isCompact
  have : SecondCountableTopology (VietorisHyperspace (K × X)) := by infer_instance
  let _ := metrizableSpaceMetric (Fields R)
  obtain ⟨m,cm,m1,m0,mt⟩ := contract G hR
  obtain ⟨e⟩ := recognize_action (retract A hR) (dense_marks h) m cm m1 m0 mt
  obtain ⟨j⟩ := interior_of_cube h (single_gd R) e.symm
  exact ⟨(graphHomeo R).trans j⟩

/-- Continuous selections on the subcontinua of a nondegenerate dendrite form a space
homeomorphic to the countable product of real lines. -/
public theorem proved : Opit2Ch18To37.MartinezDendriteSelectionSpaceHomeoHilbertSpace := by
  intro X _ hX h
  have := tree_of_dendrite hX
  have := hX.2.1
  let _ := metrizableSpaceMetric X
  have : SecondCountableTopology (VietorisHyperspace X) := by infer_instance
  have : SecondCountableTopology (Cnt X) :=
    isClosedEmbedding_val.isEmbedding.secondCountableTopology
  have : LocallyConnectedSpace (Cnt X) :=
    SineLoop.locallyConnectedSpace_of_imKleinen SineLoop.imKleinen_hyperspace
  have : Nonempty (Cnt X) := ⟨whole X⟩
  have : PreconnectedSpace (Cnt X) := by
    apply preconnectedSpace_iff_univ.mpr
    apply isPreconnected_of_forall (whole X)
    intro Y _
    have hY : Y.val.val ⊆ (whole X).val.val := subset_univ _
    exact ⟨{Z : Cnt X | Y.val.val ⊆ Z.val.val ∧ Z.val.val ⊆ (whole X).val.val},
      subset_univ _,⟨hY,Subset.rfl⟩,⟨Subset.rfl,hY⟩,
      (isConnected_between (K := Y) (D := whole X) hY).isPreconnected⟩
  let _ := metrizableSpaceMetric (Cnt X)
  exact realize hX continuous_id (chart_id X)

end
end TopologyByExample.OpenProblems.Resolved.TbeOp2904
