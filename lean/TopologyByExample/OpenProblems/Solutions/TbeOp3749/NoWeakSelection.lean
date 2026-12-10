/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3749.Space
public import TopologyByExample.OpenProblems.Definitions

/-!
# No continuous weak selection on the sine curve with two limit points

Let `X = G ∪ {(0, 1), (0, -1)}`, `G` the graph of `g(t) = (t, sin t⁻¹)` over `(0, 1]`, and suppose
`f` is a continuous weak selection on `X`. The set `D = {(s, t) : 0 < s < t ≤ 1}` is convex, hence
connected. The sets of `(s, t) ∈ D` with `f(g s, g t) = g s`, respectively `= g t`, are closed in
`D` (equalizers of continuous maps into a Hausdorff space), disjoint (as `g s ≠ g t`) and cover
`D`. So `f` picks the point of smaller parameter for every pair, or the point of larger parameter
for every pair.

Now take `uₖ = (π / 2 + 2πk)⁻¹` and `vₖ = (3π / 2 + 2πk)⁻¹`, so that `g uₖ → (0, 1)`,
`g vₖ → (0, -1)` and `uₖ₊₁ < vₖ < uₖ`. Both pairs `(g uₖ, g vₖ)` and `(g uₖ₊₁, g vₖ)` tend to
`((0, 1), (0, -1))`, and `f` takes the point `g vₖ` on one of them and a point `g uₖ` or `g uₖ₊₁`
on the other. Continuity of `f` would make `f((0, 1), (0, -1))` equal to both `(0, 1)` and
`(0, -1)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3749

/-- The parameter region `{(s, t) : 0 < s < t ≤ 1}`. -/
def region : Set (ℝ × ℝ) := {p | 0 < p.1 ∧ p.1 < p.2 ∧ p.2 ≤ 1}

/-- The parameter region is convex. -/
theorem convex_region : Convex ℝ region := by
  intro x hx y hy a b ha hb hab
  obtain ⟨hx1, hx2, hx3⟩ := hx
  obtain ⟨hy1, hy2, hy3⟩ := hy
  simp only [region, mem_ofPred_eq, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
    smul_eq_mul]
  rcases ha.lt_or_eq with ha' | rfl
  · refine ⟨by positivity, by nlinarith, by nlinarith⟩
  · simp only [zero_add] at hab
    subst hab
    simp only [zero_mul, one_mul, zero_add]
    exact ⟨hy1, hy2, hy3⟩

/-- The point of smaller parameter of a pair in the region. -/
noncomputable def ptL (d : region) : Space :=
  pt ⟨d.val.1, d.property.1, d.property.2.1.le.trans d.property.2.2⟩

/-- The point of larger parameter of a pair in the region. -/
noncomputable def ptR (d : region) : Space :=
  pt ⟨d.val.2, d.property.1.trans d.property.2.1, d.property.2.2⟩

/-- The smaller-parameter point depends continuously on the pair. -/
theorem continuous_ptL : Continuous ptL :=
  continuous_pt.comp ((continuous_fst.comp continuous_subtypeVal).subtype_mk _)

/-- The larger-parameter point depends continuously on the pair. -/
theorem continuous_ptR : Continuous ptR :=
  continuous_pt.comp ((continuous_snd.comp continuous_subtypeVal).subtype_mk _)

/-- The two points of a pair in the region are distinct. -/
theorem ptL_ne_ptR (d : region) : ptL d ≠ ptR d := fun h ↦
  d.property.2.1.ne (congrArg Subtype.val (pt_injective h))

/-- A continuous weak selection picks the point of smaller parameter for every pair, or the point
of larger parameter for every pair. -/
theorem dichotomy (f : Space × Space → Space) (hf : Continuous f)
    (hsel : ∀ x y, f (x, y) = x ∨ f (x, y) = y) :
    (∀ d : region, f (ptL d, ptR d) = ptL d) ∨ (∀ d : region, f (ptL d, ptR d) = ptR d) := by
  have : PreconnectedSpace region := Subtype.preconnectedSpace convex_region.isPreconnected
  have hc : Continuous fun d : region ↦ f (ptL d, ptR d) :=
    hf.comp (continuous_ptL.prodMk continuous_ptR)
  have hcompl : {d : region | f (ptL d, ptR d) = ptL d}ᶜ =
      {d : region | f (ptL d, ptR d) = ptR d} := by
    ext d
    simp only [mem_compl_iff, mem_ofPred_eq]
    constructor
    · exact fun h ↦ (hsel _ _).resolve_left h
    · exact fun h h' ↦ ptL_ne_ptR d (h'.symm.trans h)
  have hclopen : IsClopen {d : region | f (ptL d, ptR d) = ptL d} := by
    refine ⟨isClosed_eq hc continuous_ptL, ?_⟩
    rw [← isClosed_compl_iff, hcompl]
    exact isClosed_eq hc continuous_ptR
  rcases isClopen_iff.1 hclopen with h | h
  · right
    intro d
    have : d ∈ {d : region | f (ptL d, ptR d) = ptL d}ᶜ := by rw [h]; exact notMem_empty d
    rw [hcompl] at this
    exact this
  · left
    intro d
    have : d ∈ {d : region | f (ptL d, ptR d) = ptL d} := by rw [h]; exact mem_univ d
    exact this

/-- The space `G ∪ {(0, 1), (0, -1)}` admits no continuous weak selection. -/
theorem not_hasWeakSelection : ¬ HasWeakSelection Space := by
  rintro ⟨f, hf, hsym, hsel⟩
  let d₁ : ℕ → region := fun k ↦ ⟨(v k, u k), (v_mem k).1, v_lt_u k, (u_mem k).2⟩
  let d₂ : ℕ → region := fun k ↦ ⟨(u (k + 1), v k), (u_mem (k + 1)).1, u_succ_lt_v k, (v_mem k).2⟩
  have hL₁ : ∀ k, ptL (d₁ k) = pt ⟨v k, v_mem k⟩ := fun _ ↦ rfl
  have hR₁ : ∀ k, ptR (d₁ k) = pt ⟨u k, u_mem k⟩ := fun _ ↦ rfl
  have hL₂ : ∀ k, ptL (d₂ k) = pt ⟨u (k + 1), u_mem (k + 1)⟩ := fun _ ↦ rfl
  have hR₂ : ∀ k, ptR (d₂ k) = pt ⟨v k, v_mem k⟩ := fun _ ↦ rfl
  have hlim₁ : Tendsto (fun k ↦ f (pt ⟨u k, u_mem k⟩, pt ⟨v k, v_mem k⟩)) atTop
      (𝓝 (f (topPt, botPt))) :=
    (hf.tendsto _).comp (tendsto_pt_u.prodMk_nhds tendsto_pt_v)
  have hlim₂ : Tendsto (fun k ↦ f (pt ⟨u (k + 1), u_mem (k + 1)⟩, pt ⟨v k, v_mem k⟩)) atTop
      (𝓝 (f (topPt, botPt))) :=
    (hf.tendsto _).comp (tendsto_pt_u_succ.prodMk_nhds tendsto_pt_v)
  rcases dichotomy f hf hsel with h | h
  · have e₁ : ∀ k, f (pt ⟨u k, u_mem k⟩, pt ⟨v k, v_mem k⟩) = pt ⟨v k, v_mem k⟩ := fun k ↦ by
      rw [hsym, ← hL₁, ← hR₁, h]
    have e₂ : ∀ k, f (pt ⟨u (k + 1), u_mem (k + 1)⟩, pt ⟨v k, v_mem k⟩) =
        pt ⟨u (k + 1), u_mem (k + 1)⟩ := fun k ↦ by
      rw [← hL₂, ← hR₂, h]
    simp only [e₁] at hlim₁
    simp only [e₂] at hlim₂
    exact topPt_ne_botPt ((tendsto_nhds_unique tendsto_pt_u_succ hlim₂).trans
      (tendsto_nhds_unique hlim₁ tendsto_pt_v))
  · have e₁ : ∀ k, f (pt ⟨u k, u_mem k⟩, pt ⟨v k, v_mem k⟩) = pt ⟨u k, u_mem k⟩ := fun k ↦ by
      rw [hsym, ← hL₁, ← hR₁, h]
    have e₂ : ∀ k, f (pt ⟨u (k + 1), u_mem (k + 1)⟩, pt ⟨v k, v_mem k⟩) =
        pt ⟨v k, v_mem k⟩ := fun k ↦ by
      rw [← hL₂, ← hR₂, h]
    simp only [e₁] at hlim₁
    simp only [e₂] at hlim₂
    exact topPt_ne_botPt ((tendsto_nhds_unique tendsto_pt_u hlim₁).trans
      (tendsto_nhds_unique hlim₂ tendsto_pt_v))

end TopologyByExample.OpenProblems.Solutions.TbeOp3749
