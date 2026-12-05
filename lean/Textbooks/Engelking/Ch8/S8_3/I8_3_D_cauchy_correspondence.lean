import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u v

/-- Symmetry of entourages: a member of a uniformity is symmetric. -/
private theorem symm_mem_of_mem {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {V : Set (X × X)} (hV : V ∈ U) {x y : X} (h : (x, y) ∈ V) : (y, x) ∈ V := by
  have hinv : SetRel.inv V = V := (hU.diag V hV).2
  have hmem : (y, x) ∈ SetRel.inv V := h
  rwa [hinv] at hmem

/-- For every entourage `V` there is an entourage `W` such that any two points at `W`-distance from a
common point are `V`-close. -/
private theorem exists_half {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {V : Set (X × X)} (hV : V ∈ U) :
    ∃ W ∈ U, ∀ x y z : X, (x, z) ∈ W → (y, z) ∈ W → (x, y) ∈ V := by
  obtain ⟨W, hW, hWV⟩ := hU.comp V hV
  refine ⟨W, hW, fun x y z hxz hyz => hWV ?_⟩
  exact ⟨z, hxz, symm_mem_of_mem hU hW hyz⟩

/-- The family of all sets containing a tail of a net is a filter in the space `X`. -/
private theorem filterOf_isEFilter {X : Type u} (S : Net.{u, v} X) : IsEFilter S.filterOf := by
  have h : S.filterOf = {A | A ∈ Filter.map S.pt Filter.atTop} := Set.ext fun A => Net.mem_filterOf_iff
  rw [h]
  exact isEFilter_setOf_mem _

/-- Engelking 8.3.D.cauchy-correspondence. In a uniform space, a net is Cauchy exactly when the filter
it determines (the filter `𝓕(S)` of Section 1.6) is a Cauchy filter. -/
theorem isCauchyNet_iff_isCauchyFilter_filterOf {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U)
    (S : Net.{u, v} X) :
    IsCauchyNet U S ↔ IsCauchyFilter U S.filterOf := by
  constructor
  · intro hS
    refine ⟨filterOf_isEFilter S, fun V hV => ?_⟩
    obtain ⟨W, hW, hWV⟩ := exists_half hU hV
    obtain ⟨σ₀, hσ₀⟩ := hS W hW
    refine ⟨{x | ∃ σ, σ₀ ≤ σ ∧ S.pt σ = x}, ⟨σ₀, fun σ hσ => ⟨σ, hσ, rfl⟩⟩, ?_⟩
    rintro ⟨x, y⟩ ⟨⟨σ, hσ, rfl⟩, ⟨σ', hσ', rfl⟩⟩
    exact hWV _ _ _ (hσ₀ σ hσ) (hσ₀ σ' hσ')
  · rintro ⟨-, hF⟩ V hV
    obtain ⟨A, hA, hdiam⟩ := hF V hV
    have hA' : ∃ σ₀ : S.Idx, ∀ σ : S.Idx, σ₀ ≤ σ → S.pt σ ∈ A := hA
    obtain ⟨σ₀, hσ₀⟩ := hA'
    exact ⟨σ₀, fun σ hσ => hdiam (Set.mk_mem_prod (hσ₀ σ hσ) (hσ₀ σ₀ le_rfl))⟩

/-- Engelking 8.3.D.cauchy-correspondence. In a uniform space, a filter in the family of all subsets of `X`
is a Cauchy filter exactly when the net `S(𝓕)` of Section 1.6 determined by it is a Cauchy net. -/
theorem isCauchyNet_ofFilter_iff_isCauchyFilter {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U)
    (F : Set (Set X)) (h : IsEFilter F) :
    IsCauchyNet U (Net.ofFilter F h) ↔ IsCauchyFilter U F := by
  constructor
  · intro hS
    refine ⟨h, fun V hV => ?_⟩
    obtain ⟨W, hW, hWV⟩ := exists_half hU hV
    obtain ⟨σ₀, hσ₀⟩ := hS W hW
    refine ⟨σ₀.1.2, σ₀.2.1, ?_⟩
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    have hxσ : σ₀ ≤ (⟨(x, σ₀.1.2), σ₀.2.1, hx⟩ : FilterIndex F) := by
      show (⟨(x, σ₀.1.2), σ₀.2.1, hx⟩ : FilterIndex F).1.2 ⊆ σ₀.1.2
      exact subset_rfl
    have hyσ : σ₀ ≤ (⟨(y, σ₀.1.2), σ₀.2.1, hy⟩ : FilterIndex F) := by
      show (⟨(y, σ₀.1.2), σ₀.2.1, hy⟩ : FilterIndex F).1.2 ⊆ σ₀.1.2
      exact subset_rfl
    exact hWV x y σ₀.1.1 (hσ₀ _ hxσ) (hσ₀ _ hyσ)
  · rintro ⟨-, hF⟩ V hV
    obtain ⟨B, hB, hdiam⟩ := hF V hV
    have hne : B.Nonempty := by
      rcases eq_empty_or_nonempty B with rfl | hne
      · exact absurd hB (IsFilterIn.empty_notMem h)
      · exact hne
    obtain ⟨x₀, hx₀⟩ := hne
    refine ⟨⟨(x₀, B), hB, hx₀⟩, fun σ hσ => ?_⟩
    have hsub : σ.1.2 ⊆ B := hσ
    exact hdiam (Set.mk_mem_prod (hsub σ.2.2) hx₀)

end Engelking
