/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCylinders
public import TopologyByExample.Spaces.CWWedgeLandmarks

/-!
# Branching points in products of a figure-eight and a manifold

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter Function
open scoped unitInterval

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X]


/-- Every map supported inside a sufficiently small chart and preserving the
chart is surjective onto the smaller neighbourhood. -/
theorem small_support_surjective [CWComplexSpace X] [CompactSpace X] [HomogeneousSpace X]
    (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ f : C(X, X),
      MapsTo f U U → (∀ z, z ∉ U → f z = z) → U ⊆ range f := by
  obtain ⟨N, O, ho, e, g, hg⟩ := cw_centre_chart x
  let b : ball (0 : Fin N → ℝ) 1 → X := fun v ↦ g (e v).val
  have hb : IsOpenEmbedding b :=
    g.isOpenEmbedding.comp (ho.isOpenEmbedding_subtypeVal.comp e.isOpenEmbedding)
  let K : Set (ball (0 : Fin N → ℝ) 1) := Subtype.val ⁻¹' ball 0 (1 / 8)
  let U := b '' K
  refine ⟨U, hb.isOpenMap K (isOpen_ball.preimage continuous_subtypeVal),
    ⟨⟨0, mem_ball_self zero_lt_one⟩, mem_ball_self (by norm_num : (0 : ℝ) < 1 / 8), hg⟩, ?_⟩
  rintro f hf hfix _ ⟨y, hy, rfl⟩
  let a : (Fin N → I) → ball (0 : Fin N → ℝ) 1 := fun v ↦
    ⟨fun i ↦ (v i).val - 1 / 2, by
      rw [mem_ball, dist_pi_lt_iff zero_lt_one]
      intro i
      rw [Real.dist_eq, Pi.zero_apply, sub_zero, abs_lt]
      constructor <;> linarith [(v i).property.1, (v i).property.2]⟩
  have ha : Continuous a := (continuous_pi fun i ↦
    ((continuous_apply i).subtypeVal.sub continuous_const)).subtype_mk _
  have hh (v) : ∃ w, b w = f (b (a v)) := by
    by_cases hv : b (a v) ∈ U
    · obtain ⟨w, _, hw⟩ := hf hv
      exact ⟨w, hw⟩
    · exact ⟨a v, (hfix _ hv).symm⟩
  choose H hH using hh
  have hc : Continuous H := hb.isEmbedding.continuous_iff.mpr (by
    rw [show b ∘ H = f ∘ b ∘ a from funext hH]
    exact f.continuous.comp (hb.continuous.comp ha))
  have bound {t} (ht : t ∈ K) (i : Fin N) : |t.val i| < 1 / 8 := by
    have hd := (dist_pi_lt_iff (by norm_num : (0 : ℝ) < 1 / 8)).mp (mem_ball.mp ht) i
    simpa only [Real.dist_eq, Pi.zero_apply, sub_zero] using hd
  let F : (Fin N → I) → Fin N → I := fun v i ↦
    ⟨(v i).val - (H v).val i + y.val i, by
      have hx := abs_lt.mp (bound hy i)
      by_cases h : b (a v) ∈ U
      · obtain ⟨w, hw, hw'⟩ := h
        obtain ⟨z, hz, hz'⟩ := hf (show b (a v) ∈ U from ⟨w, hw, hw'⟩)
        have hv := abs_lt.mp (bound (show a v ∈ K by rwa [← hb.injective hw']) i)
        have hH' := abs_lt.mp (bound (show H v ∈ K by
          rwa [← hb.injective (hz'.trans (hH v).symm)]) i)
        change -(1 / 8 : ℝ) < (v i).val - 1 / 2 ∧ (v i).val - 1 / 2 < 1 / 8 at hv
        constructor <;> linarith
      · rw [hb.injective ((hH v).trans (hfix _ h))]
        change (v i).val - ((v i).val - 1 / 2) + y.val i ∈ Icc (0 : ℝ) 1
        constructor <;> linarith⟩
  have hF : Continuous F := continuous_pi fun i ↦
    (((continuous_apply i).subtypeVal.sub
      ((continuous_apply i).comp hc.subtypeVal)).add continuous_const).subtype_mk _
  obtain ⟨v, hv⟩ := (PolishSpaces.fixedPointProperty_fin_unitInterval N).out F hF
  have he : H v = y := by
    apply Subtype.ext
    funext i
    have hgi : (v i).val - (H v).val i + y.val i = (v i).val :=
      congrArg Subtype.val (congrFun hv i)
    linarith
  exact ⟨b (a v), (hH v).symm.trans (congrArg b he)⟩

open Bouquet

private theorem vertex_image (i : Bool) : petalCircle i 1 = Bouquet.center := by
  have h : unitToCircle 0 = 1 := by simp [unitToCircle]
  rw [← h, petalCircle_unitToCircle, petal_zero]

private theorem branch_range {x : FigureEight} (hx : retractCircle false x ≠ 1) :
    petalCircle false (retractCircle false x) = x := by
  cases x with
  | center => exact (hx rfl).elim
  | pt i r =>
    cases i with
    | true => exact (hx (by simp [retractCircle])).elim
    | false =>
      let t : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
      have he : petal false t = pt false r := petal_of_mem_Ioo _ r.property.1 r.property.2
      rw [← he, retractCircle_petal_self]
      exact petalCircle_unitToCircle _ _

private theorem nearby {S : Set Circle} (hS : IsOpen S) (h : 1 ∈ S) :
    ∃ z ∈ S, z ≠ 1 := by
  by_contra! hn
  have he : S = {1} := Subset.antisymm (fun _ hx ↦ hn _ hx) (singleton_subset_iff.mpr h)
  have hc : IsClopen S := ⟨he ▸ isClosed_singleton, hS⟩
  have hz : (-1 : Circle) ≠ 1 := by
    intro e
    have := congrArg (fun c : Circle ↦ (c : ℂ)) e
    norm_num at this
  exact hz (hn (-1) (by rw [hc.eq_univ ⟨1, h⟩]; trivial))

/-- No product of the figure-eight with a nonempty compact homogeneous CW
complex is homogeneous. A homeomorphism with small support cannot move the
join off a given petal, by projection to that petal and local surjectivity. -/
theorem figureEight_prod_not_homogeneous [CWComplexSpace X] [CompactSpace X] [Nonempty X]
    [h : HomogeneousSpace X] : ¬HomogeneousSpace (FigureEight × X) := by
  intro hhom
  have : T2Space X := cw_t2
  have : CWComplexSpace FigureEight := FigureEight.cwComplexSpace
  have : CompactSpace FigureEight := FigureEight.compactSpace
  have : CWComplexSpace Circle := CWManifolds.circle_cwComplexSpace
  have : CWComplexSpace (Circle × X) := prod_cwComplex_of_locallyCompact_left
  have : CWComplexSpace (FigureEight × X) := prod_cwComplex_of_locallyCompact_left
  have : FiniteDimensionalSpace (FigureEight × X) := cw_compact_finiteDimensional
  have hs : StronglyLocallyHomogeneousSpace (FigureEight × X) :=
    cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous
  have : HomogeneousSpace (Circle × X) := by
    refine ⟨fun x y ↦ ?_⟩
    obtain ⟨e, he⟩ := (CWManifolds.topologicalGroup_homogeneous Circle).out x.1 y.1
    obtain ⟨f, hf⟩ := h.out x.2 y.2
    exact ⟨e.prodCongr f, Prod.ext he hf⟩
  let x := Classical.arbitrary X
  let a : Circle × X → FigureEight × X := Prod.map (petalCircle false) id
  let r : FigureEight × X → Circle × X := Prod.map (retractCircle false) id
  have ha : Continuous a := (continuous_petalCircle false).prodMap continuous_id
  have hr : Continuous r := (continuous_retractCircle false).prodMap continuous_id
  have hret (z) : r (a z) = z := Prod.ext (retractCircle_petalCircle_self _ _) rfl
  obtain ⟨U, ho, hx, hp⟩ := small_support_surjective ((1 : Circle), x)
  obtain ⟨V, hV, hv, hsub, ht⟩ :=
    hs.out (Bouquet.center, x) (r ⁻¹' U) (ho.preimage hr) hx
  obtain ⟨z, hz, hz1⟩ := nearby
    (hV.preimage ((continuous_petalCircle true).prodMk (continuous_const (y := x))))
    (by simpa only [mem_preimage, vertex_image] using hv)
  obtain ⟨g, hg, hfix⟩ := ht (petalCircle true z, x) hz (Bouquet.center, x) hv
  have hmiss : (Bouquet.center, x) ∉ range (g ∘ a) := by
    rintro ⟨v, he⟩
    have hq : petalCircle false v.1 = petalCircle true z :=
      congrArg Prod.fst (g.injective (he.trans hg.symm))
    have hq' := congrArg (retractCircle true) hq
    rw [retractCircle_petalCircle_self, retractCircle_petalCircle_ne (by decide)] at hq'
    exact hz1 hq'.symm
  let f : C(Circle × X, Circle × X) := ⟨r ∘ g ∘ a, hr.comp (g.continuous.comp ha)⟩
  have him : MapsTo f U U := by
    intro u hu
    by_cases hove : g (a u) ∈ V
    · exact hsub hove
    have hq := g.injective (hfix _ hove)
    change r (g (a u)) ∈ U
    rwa [hq, hret]
  have hsupp (u) (hu : u ∉ U) : f u = u := by
    have hq : a u ∉ V := fun h ↦ hu (hret u ▸ (show r (a u) ∈ U from hsub h))
    exact (congrArg r (hfix _ hq)).trans (hret u)
  have hco : IsOpen (range (g ∘ a))ᶜ :=
    (isCompact_range (g.continuous.comp ha)).isClosed.isOpen_compl
  have hcc : Continuous (fun c : Circle ↦ (c, x)) := continuous_id.prodMk continuous_const
  obtain ⟨b, ⟨hb, hbad⟩, hb1⟩ := nearby
    ((ho.inter (hco.preimage ha)).preimage hcc) (by
      refine ⟨hx, ?_⟩
      change (petalCircle false 1, x) ∉ range (g ∘ a)
      rwa [vertex_image])
  obtain ⟨w, hw⟩ := hp f him hsupp hb
  apply hbad
  refine ⟨w, ?_⟩
  change r (g (a w)) = (b, x) at hw
  change g (a w) = a (b, x)
  rw [← hw]
  exact Prod.ext (branch_range (x := (g (a w)).1)
    (fun h ↦ hb1 ((congrArg Prod.fst hw).symm.trans h))).symm rfl

end TopologyByExample.CWComplexes

