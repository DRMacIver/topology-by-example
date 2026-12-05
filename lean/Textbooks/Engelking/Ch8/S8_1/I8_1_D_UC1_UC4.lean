import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Membership in `uniformCovers` unfolded: a cover that has a uniform refinement of the form `C(V)`. -/
private lemma mem_uniformCovers_iff' {X : Type u} {U : Set (Set (X × X))} {𝒜 : Set (Set X)} :
    𝒜 ∈ uniformCovers U ↔
      IsCoverSet 𝒜 ∧ ∃ V ∈ U, ∀ x : X, ∃ A ∈ 𝒜, ballOf x V ⊆ A :=
  Iff.rfl

/-- A point lies in its own ball for an entourage of the diagonal. -/
private lemma self_mem_ballOf' {X : Type u} {V : Set (X × X)} (hV : IsDiagEntourage V) (x : X) :
    x ∈ ballOf x V :=
  hV.1 (show (x, x) ∈ (SetRel.id : Set (X × X)) from rfl)

/-- Entourages of the diagonal are symmetric. -/
private lemma symm_mem' {X : Type u} {V : Set (X × X)} (hV : IsDiagEntourage V) {a b : X}
    (h : (a, b) ∈ V) : (b, a) ∈ V := by
  have h2 : (b, a) ∈ SetRel.inv V := h
  rw [hV.2] at h2
  exact h2

/-- For a uniformity, the family of balls `{B(x, W)}_{x ∈ X}` with `W ∈ 𝒰` is a uniform cover. -/
private lemma ballRange_mem_uniformCovers' {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {W : Set (X × X)} (hW : W ∈ U) :
    Set.range (fun z : X => ballOf z W) ∈ uniformCovers U := by
  refine mem_uniformCovers_iff'.2 ⟨?_, W, hW, fun x => ⟨ballOf x W, ⟨x, rfl⟩, subset_rfl⟩⟩
  refine eq_univ_of_forall fun x => ?_
  exact mem_sUnion.2 ⟨ballOf x W, ⟨x, rfl⟩, self_mem_ballOf' (hU.diag W hW) x⟩

/-- Engelking 8.1.D.UC1-UC4. The uniform covers of a uniformity have property (UC1): a cover
that is a refinement of a cover `ℬ` of `X` makes `ℬ` uniform as well (closure under coarsening). -/
theorem uniformCovers_closed_under_coarsening {X : Type u} (U : Set (Set (X × X)))
    (hU : IsUniformity U) :
    ∀ 𝒜 ∈ uniformCovers U, ∀ ℬ : Set (Set X), IsCoverSet ℬ → IsRefinementSet 𝒜 ℬ →
      ℬ ∈ uniformCovers U := by
  -- (UC1) does not need the uniformity axioms, only the shape of `uniformCovers`.
  have _hUnused := hU
  intro 𝒜 h𝒜 ℬ hℬ href
  obtain ⟨-, V, hV, hrefV⟩ := mem_uniformCovers_iff'.1 h𝒜
  refine mem_uniformCovers_iff'.2 ⟨hℬ, V, hV, fun x => ?_⟩
  obtain ⟨A, hA, hxA⟩ := hrefV x
  obtain ⟨B, hB, hAB⟩ := href A hA
  exact ⟨B, hB, hxA.trans hAB⟩

/-- Engelking 8.1.D.UC1-UC4. Property (UC2) for the uniform covers of a uniformity: any two uniform
covers have a common uniform refinement. -/
theorem uniformCovers_common_uniform_refinement {X : Type u} (U : Set (Set (X × X)))
    (hU : IsUniformity U) :
    ∀ 𝒜₁ ∈ uniformCovers U, ∀ 𝒜₂ ∈ uniformCovers U, ∃ 𝒜 ∈ uniformCovers U,
      IsRefinementSet 𝒜 𝒜₁ ∧ IsRefinementSet 𝒜 𝒜₂ := by
  intro 𝒜₁ h₁ 𝒜₂ h₂
  obtain ⟨-, V₁, hV₁, r₁⟩ := mem_uniformCovers_iff'.1 h₁
  obtain ⟨-, V₂, hV₂, r₂⟩ := mem_uniformCovers_iff'.1 h₂
  have hV : V₁ ∩ V₂ ∈ U := hU.inter V₁ hV₁ V₂ hV₂
  refine ⟨Set.range (fun z : X => ballOf z (V₁ ∩ V₂)), ballRange_mem_uniformCovers' hU hV, ?_, ?_⟩
  · rintro A ⟨z, rfl⟩
    obtain ⟨B, hB, hzB⟩ := r₁ z
    exact ⟨B, hB, fun y hy => hzB (mem_ballOf.2 (mem_ballOf.1 hy).1)⟩
  · rintro A ⟨z, rfl⟩
    obtain ⟨B, hB, hzB⟩ := r₂ z
    exact ⟨B, hB, fun y hy => hzB (mem_ballOf.2 (mem_ballOf.1 hy).2)⟩

/-- Engelking 8.1.D.UC1-UC4. Property (UC3) for the uniform covers of a uniformity: every uniform
cover has a uniform star refinement. -/
theorem uniformCovers_exists_uniform_star_refinement {X : Type u} (U : Set (Set (X × X)))
    (hU : IsUniformity U) :
    ∀ 𝒜 ∈ uniformCovers U, ∃ ℬ ∈ uniformCovers U, IsStarRefinementSet ℬ 𝒜 := by
  intro 𝒜 h𝒜
  obtain ⟨-, V, hV, hrefV⟩ := mem_uniformCovers_iff'.1 h𝒜
  obtain ⟨W₂, hW₂, hW₂V⟩ := hU.comp V hV
  obtain ⟨W, hW, hWW⟩ := hU.comp W₂ hW₂
  refine ⟨Set.range (fun z : X => ballOf z W), ballRange_mem_uniformCovers' hU hW, ?_⟩
  rintro ⟨B, x, rfl⟩
  obtain ⟨A, hA, hxA⟩ := hrefV x
  refine ⟨⟨A, hA⟩, ?_⟩
  intro z hz
  simp only [starOfSet, mem_iUnion, exists_prop] at hz
  obtain ⟨⟨C, y, rfl⟩, ⟨p, hpx, hpC⟩, hzC⟩ := hz
  have hxp : (x, p) ∈ W := hpx
  have hyp : (y, p) ∈ W := hpC
  have hzy : (y, z) ∈ W := hzC
  have h1 : (x, y) ∈ SetRel.comp W W :=
    SetRel.mem_comp.2 ⟨p, hxp, symm_mem' (hU.diag W hW) hyp⟩
  have h2 : (y, z) ∈ SetRel.comp W W :=
    SetRel.mem_comp.2 ⟨z, hzy, self_mem_ballOf' (hU.diag W hW) z⟩
  have h3 : (x, z) ∈ SetRel.comp W₂ W₂ :=
    SetRel.mem_comp.2 ⟨y, hWW h1, hWW h2⟩
  exact hxA (show z ∈ ballOf x V from hW₂V h3)

/-- Engelking 8.1.D.UC1-UC4. Property (UC4) for the uniform covers of a uniformity: for distinct
points `x`, `y` of `X` some uniform cover has no member containing both of them. -/
theorem uniformCovers_separate_points {X : Type u} (U : Set (Set (X × X)))
    (hU : IsUniformity U) :
    ∀ x y : X, x ≠ y → ∃ 𝒜 ∈ uniformCovers U, ∀ A ∈ 𝒜, ¬ (x ∈ A ∧ y ∈ A) := by
  intro x y hxy
  have hnot : (x, y) ∉ ⋂₀ U := by
    rw [hU.sInter_eq]
    intro h
    exact hxy (show x = y from h)
  rw [mem_sInter] at hnot
  push Not at hnot
  obtain ⟨V₀, hV₀, hnV₀⟩ := hnot
  obtain ⟨W, hW, hWV⟩ := hU.comp V₀ hV₀
  refine ⟨Set.range (fun z : X => ballOf z W), ballRange_mem_uniformCovers' hU hW, ?_⟩
  rintro A ⟨z, rfl⟩ ⟨hx, hy⟩
  have hxz : (x, z) ∈ W := symm_mem' (hU.diag W hW) hx
  exact hnV₀ (hWV (SetRel.mem_comp.2 ⟨z, hxz, hy⟩))

end Engelking
