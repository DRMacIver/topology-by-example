/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Theorems.CWCompact1D

/-!
# Point stabilizers on graphs and products

Subdivide all edges at the same parameter as the marked point. Interval
homeomorphisms fixing the subdivision points act transitively on each open
subinterval. Point stabilizers with finitely many orbits are preserved by products.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.CWComplexes

/-- The homeomorphisms fixing the given point have finitely many orbits. -/
def FiniteStabilizerOrbits {X : Type*} [TopologicalSpace X] (p : X) : Prop :=
  ∃ S : Set X, S.Finite ∧ ∀ x : X, ∃ a ∈ S, ∃ f : X ≃ₜ X, f p = p ∧ f a = x

/-- The stabilizer of a pair contains the product of the two point stabilizers. -/
theorem FiniteStabilizerOrbits.prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {p : X} {q : Y} (hp : FiniteStabilizerOrbits p) (hq : FiniteStabilizerOrbits q) :
    FiniteStabilizerOrbits (p, q) := by
  obtain ⟨S, hs, hf⟩ := hp
  obtain ⟨T, ht, hg⟩ := hq
  refine ⟨S ×ˢ T, hs.prod ht, fun ⟨x, y⟩ ↦ ?_⟩
  obtain ⟨a, ha, f, hfp, hfa⟩ := hf x
  obtain ⟨b, hb, g, hgq, hgb⟩ := hg y
  exact ⟨(a, b), ⟨ha, hb⟩, f.prodCongr g, Prod.ext hfp hgq, Prod.ext hfa hgb⟩

/-- Attach a stick at a point whose stabilizer has finitely many orbits. -/
theorem FiniteStabilizerOrbits.stick {X : Type*} [TopologicalSpace X] {p : X}
    (hp : FiniteStabilizerOrbits p) : FinitelyManyOrbitsSpace (CWStick X p) := by
  obtain ⟨_, hs, hf⟩ := hp
  exact cwStick_finitelyManyOrbits_of_stabilizer hs fun x _ ↦ hf x

private def rescale (a b : ℝ) (t : I) : I :=
  projIcc 0 1 zero_le_one ((t.val - a) / (b - a))

private def shift (a b : ℝ) (f : I ≃ₜ I) (t : I) : ℝ :=
  t.val + (b - a) * ((f (rescale a b t)).val - (rescale a b t).val)

private lemma shift_outside {a b : ℝ} (hab : a < b) {f : I ≃ₜ I} (h0 : f 0 = 0)
    (h1 : f 1 = 1) (t : I) (ht : t.val ≤ a ∨ b ≤ t.val) : shift a b f t = t.val := by
  rcases ht with h | h
  · have hzero : rescale a b t = 0 := by
      apply Subtype.ext
      have hs := div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr h) (sub_nonneg.mpr hab.le)
      simp [rescale, projIcc, hs]
    simp [shift, hzero, h0]
  · have hone : rescale a b t = 1 := by
      apply Subtype.ext
      have hs : 1 ≤ (t.val - a) / (b - a) := (one_le_div (sub_pos.mpr hab)).mpr (by linarith)
      simp [rescale, projIcc, hs]
    simp [shift, hone, h1]

private lemma rescale_inside {a b : ℝ} (hab : a < b) (t : I) (ht : t.val ∈ Icc a b) :
    (rescale a b t).val = (t.val - a) / (b - a) := by
  have hs : (t.val - a) / (b - a) ∈ Icc (0 : ℝ) 1 :=
    ⟨div_nonneg (sub_nonneg.mpr ht.1) (sub_nonneg.mpr hab.le),
      (div_le_one (sub_pos.mpr hab)).mpr (sub_le_sub_right ht.2 _)⟩
  simp only [rescale, projIcc_of_mem _ hs]

private lemma shift_inside {a b : ℝ} (hab : a < b) (f : I ≃ₜ I)
    (t : I) (ht : t.val ∈ Icc a b) :
    shift a b f t = a + (b - a) * (f (rescale a b t)).val ∧ shift a b f t ∈ Icc a b := by
  have he : shift a b f t = a + (b - a) * (f (rescale a b t)).val := by
    unfold shift
    rw [rescale_inside hab t ht]
    field_simp [(sub_pos.mpr hab).ne']
    ring
  refine ⟨he, ?_⟩
  rw [he]
  constructor
  · exact le_add_of_nonneg_right (mul_nonneg (sub_nonneg.mpr hab.le) (f (rescale a b t)).property.1)
  · nlinarith [(f (rescale a b t)).property.2]

private def stretch {a b : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1) (hab : a < b)
    (f : I ≃ₜ I) (h0 : f 0 = 0) (h1 : f 1 = 1) (t : I) : I :=
  ⟨shift a b f t, by
    by_cases ht : t.val ∈ Icc a b
    · exact Icc_subset_Icc ha hb (shift_inside hab f t ht).2
    · rw [shift_outside hab h0 h1 t (by simp only [mem_Icc] at ht; grind)]
      exact t.property⟩

private theorem stretch_inverse {a b : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1) (hab : a < b)
    (f : I ≃ₜ I) (h0 : f 0 = 0) (h1 : f 1 = 1) (g0 : f.symm 0 = 0) (g1 : f.symm 1 = 1) :
    LeftInverse (stretch ha hb hab f.symm g0 g1) (stretch ha hb hab f h0 h1) := by
  intro t
  let u := stretch ha hb hab f h0 h1 t
  change stretch ha hb hab f.symm g0 g1 u = t
  by_cases ht : t.val ∈ Icc a b
  · obtain ⟨he, hu⟩ := shift_inside hab f t ht
    change u.val = _ at he
    have hr : rescale a b u = f (rescale a b t) := by
      apply Subtype.ext
      rw [rescale_inside hab u hu, he]
      field_simp [(sub_pos.mpr hab).ne']
      ring
    apply Subtype.ext
    change shift a b f.symm u = t.val
    rw [(shift_inside hab f.symm u hu).1, hr, f.symm_apply_apply, rescale_inside hab t ht,
      mul_div_cancel₀ _ (sub_pos.mpr hab).ne']
    ring
  · have h : t.val ≤ a ∨ b ≤ t.val := by simp only [mem_Icc] at ht; grind
    have hu : u = t := Subtype.ext (shift_outside hab h0 h1 t h)
    rw [hu]
    exact Subtype.ext (shift_outside hab g0 g1 t h)

private theorem stretch_continuous {a b : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1) (hab : a < b)
    (f : I ≃ₜ I) (h0 : f 0 = 0) (h1 : f 1 = 1) :
    Continuous (stretch ha hb hab f h0 h1) := by
  have hr : Continuous (rescale a b) :=
    continuous_projIcc.comp ((continuous_subtypeVal.sub continuous_const).div_const _)
  exact (continuous_subtypeVal.add (continuous_const.mul
    ((continuous_subtypeVal.comp (f.continuous.comp hr)).sub
      (continuous_subtypeVal.comp hr)))).subtype_mk _

private theorem move_middle {a b r : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1)
    (hr : r ∈ Ioo a b) :
    ∃ g : I ≃ₜ I, (∀ t : I, t.val ≤ a ∨ b ≤ t.val → g t = t) ∧
      ∀ t : I, t.val = (a + b) / 2 → (g t).val = r := by
  have hab := hr.1.trans hr.2
  let u : Ioo (0 : ℝ) 1 := ⟨(r - a) / (b - a), div_pos (sub_pos.mpr hr.1) (sub_pos.mpr hab),
    (div_lt_one (sub_pos.mpr hab)).mpr (sub_lt_sub_right hr.2 _)⟩
  let f := intervalMidHomeo u
  have h0 : f 0 = 0 := intervalMidHomeo_zero u
  have h1 : f 1 = 1 := intervalMidHomeo_one u
  have g0 : f.symm 0 = 0 := f.symm_apply_eq.mpr h0.symm
  have g1 : f.symm 1 = 1 := f.symm_apply_eq.mpr h1.symm
  let g : I ≃ₜ I :=
    { toFun := stretch ha hb hab f h0 h1
      invFun := stretch ha hb hab f.symm g0 g1
      left_inv := stretch_inverse ha hb hab f h0 h1 g0 g1
      right_inv := stretch_inverse ha hb hab f.symm g0 g1 h0 h1
      continuous_toFun := stretch_continuous ha hb hab f h0 h1
      continuous_invFun := stretch_continuous ha hb hab f.symm g0 g1 }
  refine ⟨g, fun t ht ↦ Subtype.ext (shift_outside hab h0 h1 t ht), fun t ht ↦ ?_⟩
  have hmem : t.val ∈ Icc a b := ⟨by linarith, by linarith⟩
  have hm : rescale a b t = ⟨1 / 2, by norm_num, by norm_num⟩ := by
    apply Subtype.ext
    rw [rescale_inside hab t hmem, ht]
    change _ = 1 / 2
    field_simp [(sub_pos.mpr hab).ne']
    ring
  change shift a b (intervalMidHomeo u) t = r
  rw [(shift_inside hab _ t hmem).1, hm, intervalMidHomeo_half]
  change a + (b - a) * ((r - a) / (b - a)) = r
  rw [mul_div_cancel₀ _ (sub_pos.mpr hab).ne']
  ring

private theorem interval_representatives (c : I) :
    ∃ S : Set (Ioo (0 : ℝ) 1), S.Finite ∧ ∀ r : Ioo (0 : ℝ) 1,
      ∃ s ∈ S, ∃ f : I ≃ₜ I, f 0 = 0 ∧ f 1 = 1 ∧ f c = c ∧
        (f ⟨s.val, s.property.1.le, s.property.2.le⟩).val = r.val := by
  let T : Set ℝ := {c.val, (0 + c.val) / 2, (c.val + 1) / 2}
  have ht : T.Finite := ((finite_singleton _).insert _).insert _
  refine ⟨Subtype.val ⁻¹' T, ht.preimage Subtype.val_injective.injOn, fun r ↦ ?_⟩
  rcases lt_trichotomy r.val c.val with h | h | h
  · obtain ⟨f, hf, hmid⟩ := move_middle le_rfl c.property.2
      (show r.val ∈ Ioo 0 c.val from ⟨r.property.1, h⟩)
    have hc := r.property.1.trans h
    let s : Ioo (0 : ℝ) 1 := ⟨(0 + c.val) / 2, by linarith, by linarith [c.property.2]⟩
    exact ⟨s, Or.inr (Or.inl rfl), f, hf 0 (.inl le_rfl), hf 1 (.inr c.property.2),
      hf c (.inr le_rfl), hmid _ rfl⟩
  · exact ⟨r, Or.inl h, Homeomorph.refl _, rfl, rfl, rfl, rfl⟩
  · obtain ⟨f, hf, hmid⟩ := move_middle c.property.1 le_rfl
      (show r.val ∈ Ioo c.val 1 from ⟨h, r.property.2⟩)
    have hc := h.trans r.property.2
    let s : Ioo (0 : ℝ) 1 := ⟨(c.val + 1) / 2, by linarith [c.property.1], by linarith⟩
    exact ⟨s, Or.inr (Or.inr rfl), f, hf 0 (.inl c.property.1), hf 1 (.inr le_rfl),
      hf c (.inl le_rfl), hmid _ rfl⟩

namespace FinGraph

private def parameter {G : FinGraph} : G.Space → I
  | .vtx _ => 0
  | .edgePt _ r => ⟨r.val, r.property.1.le, r.property.2.le⟩

private lemma edgeHomeo_fixes {G : FinGraph} (e : G.E) (p : G.Space)
    (f : I ≃ₜ I) (hf0 : f 0 = 0) (hf1 : f 1 = 1) (hc : f (parameter p) = parameter p) :
    G.edgeHomeo e f hf0 hf1 p = p := by
  cases p with
  | vtx _ => rfl
  | edgePt k r =>
    change (if k = e then Space.edgePt k _ else Space.edgePt k r) = _
    split
    · apply congrArg (Space.edgePt k)
      exact Subtype.ext (congrArg (Subtype.val : I → ℝ) hc)
    · rfl

/-- The stabilizer of any point of a finite graph has finitely many orbits. -/
theorem finiteStabilizerOrbits {G : FinGraph} (p : G.Space) : FiniteStabilizerOrbits p := by
  obtain ⟨S, hs, hrep⟩ := interval_representatives (parameter p)
  let U : Set G.Space := range Space.vtx ∪ ⋃ e : G.E, Space.edgePt e '' S
  refine ⟨U, (finite_range _).union (finite_iUnion fun e ↦ hs.image _), fun x ↦ ?_⟩
  cases x with
  | vtx v => exact ⟨.vtx v, Or.inl ⟨v, rfl⟩, Homeomorph.refl _, rfl, rfl⟩
  | edgePt e r =>
    obtain ⟨s, hs', f, h0, h1, hc, hr⟩ := hrep r
    refine ⟨.edgePt e s, Or.inr (mem_iUnion.mpr ⟨e, s, hs', rfl⟩),
      G.edgeHomeo e f h0 h1, edgeHomeo_fixes e p f h0 h1 hc, ?_⟩
    change (if e = e then Space.edgePt e _ else _) = _
    rw [ite_eq_left rfl]
    exact congrArg (Space.edgePt e) (Subtype.ext hr)

end FinGraph

/-- Any compact CW-complex of covering dimension at most one has finite stabilizer orbits. -/
theorem finiteStabilizerOrbits_of_dimAtMostOne {X : Type*} [TopologicalSpace X]
    [CWComplexSpace X] [CompactSpace X] [DimAtMostOneSpace X] (p : X) :
    FiniteStabilizerOrbits p := by
  obtain ⟨G, ⟨e⟩⟩ := cw_compact_dimAtMostOne_exists_finGraph_homeomorph (X := X)
  obtain ⟨S, hs, hrep⟩ := FinGraph.finiteStabilizerOrbits (e p)
  refine ⟨e.symm '' S, hs.image _, fun x ↦ ?_⟩
  obtain ⟨a, ha, f, hp, hx⟩ := hrep (e x)
  exact ⟨e.symm a, ⟨a, ha, rfl⟩, (e.trans f).trans e.symm, by simp [hp], by simp [hx]⟩

end TopologyByExample.CWComplexes
