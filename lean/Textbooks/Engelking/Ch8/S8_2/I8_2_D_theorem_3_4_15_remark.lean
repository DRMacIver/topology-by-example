import Engelking.Glossary.Ch8
import Engelking.Ch3.S3_4.I3_4_15
import Engelking.Ch8.S8_2.I8_2_6
open Set Topology
namespace Engelking

universe u v

/-- If `x` and `y` are related by a symmetric entourage `V`, so are `y` and `x`. -/
private theorem swap_mem_of_symm_entourage {Y : Type v} {V : Set (Y × Y)}
    (hs : SetRel.IsSymm (V : SetRel Y Y)) {x y : Y} (h : (x, y) ∈ V) : (y, x) ∈ V := by
  have h2 : Prod.swap ⁻¹' V = V := SetRel.inv_eq_self_iff.2 hs
  have h1 : (y, x) ∈ Prod.swap ⁻¹' V := h
  rw [h2] at h1
  exact h1

/-- Engelking 8.2.D.theorem-3.4.15-remark (input to the proof): every Tychonoff space `Y` is uniformizable,
that is, its topology is induced by some uniformity on `Y`. The book takes this from its Chapter 8 theory of
uniformizable spaces. -/
theorem isUniformizable_of_isTychonoff {Y : Type v} [TopologicalSpace Y] (hY : IsTychonoff Y) :
    IsUniformizable Y := by
  have hcr : CompletelyRegularSpace Y := (isTychonoff_iff.1 hY).2
  obtain ⟨u, hu⟩ := CompletelyRegularSpace.exists_uniformSpace (X := Y)
  subst hu
  have ht1 : T1Space Y := (isTychonoff_iff.1 hY).1
  -- The symmetric entourages of Mathlib's uniformity form the book's uniformity `𝒰`.
  refine ⟨{V : Set (Y × Y) | V ∈ uniformity Y ∧ SetRel.IsSymm (V : SetRel Y Y)},
    ⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · exact ⟨univ, Filter.univ_mem, inferInstance⟩
  · rintro V ⟨hV, hs⟩
    refine ⟨?_, SetRel.inv_eq_self_iff.2 hs⟩
    intro p hp
    obtain ⟨a, b⟩ := p
    have h : a = b := hp
    subst h
    exact refl_mem_uniformity hV
  · rintro V ⟨hV, hs⟩ W hW hVW
    exact ⟨Filter.mem_of_superset hV hVW, SetRel.inv_eq_self_iff.1 hW.2⟩
  · rintro V₁ ⟨h1, s1⟩ V₂ ⟨h2, s2⟩
    have := s1
    have := s2
    exact ⟨Filter.inter_mem h1 h2, inferInstance⟩
  · rintro V ⟨hV, -⟩
    obtain ⟨t, ht, hts, htV⟩ := comp_symm_mem_uniformity_sets hV
    exact ⟨t, ⟨ht, hts⟩, htV⟩
  · apply Set.Subset.antisymm
    · intro p hp
      obtain ⟨x, y⟩ := p
      have hxy : x = y := eq_of_forall_symmetric fun {V} hV hs => hp V ⟨hV, hs⟩
      show x = y
      exact hxy
    · intro p hp
      obtain ⟨x, y⟩ := p
      have hxy : x = y := hp
      subst hxy
      intro V hV
      exact refl_mem_uniformity hV.1
  · intro G
    rw [isOpen_iff_ball_subset]
    constructor
    · intro h x hx
      obtain ⟨V, hV, hVG⟩ := h x hx
      obtain ⟨V', ⟨hV', hs'⟩, hV'V⟩ := UniformSpace.hasBasis_symmetric.mem_iff.1 hV
      refine ⟨V', ⟨hV', hs'⟩, fun y hy => hVG ?_⟩
      exact hV'V (swap_mem_of_symm_entourage (x := x) (y := y) hs' hy)
    · intro h x hx
      obtain ⟨V, ⟨hV, hs⟩, hVG⟩ := h x hx
      refine ⟨V, hV, fun y hy => hVG ?_⟩
      exact swap_mem_of_symm_entourage (x := y) (y := x) hs hy

/-- Private core argument: if the compact-open topology on `C(X, Y)` is the topology of the uniformity of
uniform convergence on compacta, then `C(X, Y)` with the compact-open topology is a Tychonoff space. -/
private theorem tychonoff_compactOpen_of_convergence {X : Type u} [TopologicalSpace X] [T2Space X]
    {Y : Type v} [TopologicalSpace Y] (U : Set (Set (Y × Y))) (hU : IsUniformity U)
    (h826 : (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) =
      topOfUniformity (uniformityOfCompactConvergence (X := X) U)
        (isUniformity_uniformityOfCompactConvergence hU)) :
    @IsTychonoff C(X, Y) ContinuousMap.compactOpen := by
  have hW := isUniformity_uniformityOfCompactConvergence (X := X) hU
  rw [h826]
  have hT1 : @T1Space C(X, Y) (topOfUniformity (uniformityOfCompactConvergence (X := X) U) hW) :=
    topOfUniformity_t1 _ hW
  have hCR : @CompletelyRegularSpace C(X, Y)
      (topOfUniformity (uniformityOfCompactConvergence (X := X) U) hW) :=
    @CompletelyRegularSpace.of_exists_uniformSpace C(X, Y)
      (topOfUniformity (uniformityOfCompactConvergence (X := X) U) hW) ⟨hW.uniformSpace, rfl⟩
  exact (@isTychonoff_iff C(X, Y) (topOfUniformity (uniformityOfCompactConvergence (X := X) U) hW)).2
    ⟨hT1, hCR⟩

/-- Engelking 8.2.D.theorem-3.4.15-remark (the case of Theorem 3.4.15): for a Hausdorff space `X` and a
Tychonoff space `Y`, the space `Y^X` of continuous mappings with the compact-open topology is a Tychonoff space. -/
theorem isTychonoff_compactOpen_of_t2Space {X : Type u} [TopologicalSpace X] [T2Space X]
    {Y : Type v} [TopologicalSpace Y] (hY : IsTychonoff Y) :
    @IsTychonoff C(X, Y) ContinuousMap.compactOpen := by
  obtain ⟨U, hU, hind⟩ := isUniformizable_of_isTychonoff hY
  exact tychonoff_compactOpen_of_convergence U hU
    (topOfUniformity_compactConvergence_eq_compactOpen hU hind).symm

/-- Engelking 8.2.D.theorem-3.4.15-remark (the implication from Theorem 8.2.6): let `X` be Hausdorff and let
`𝒰` be a uniformity on `Y` inducing the topology of `Y`. If the compact-open topology on `Y^X` coincides with
the topology induced by the uniformity of uniform convergence on compacta `𝒰̂|𝒵(X)` (Theorem 8.2.6 for this
`X` and `(Y, 𝒰)`), then `Y^X` with the compact-open topology is a Tychonoff space. -/
theorem isTychonoff_compactOpen_of_uniformConvergenceOnCompacta {X : Type u} [TopologicalSpace X] [T2Space X]
    {Y : Type v} [TopologicalSpace Y] (U : Set (Set (Y × Y))) (hU : IsUniformity U)
    (hind : InducedBy U inferInstance)
    (h826 : (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) =
      topOfUniformity (uniformityOfCompactConvergence (X := X) U)
        (isUniformity_uniformityOfCompactConvergence hU)) :
    @IsTychonoff C(X, Y) ContinuousMap.compactOpen := by
  -- The topology of `Y` is already encoded in `h826`; the hypothesis `hind` is not needed for this step.
  have _unused := hind
  exact tychonoff_compactOpen_of_convergence U hU h826

end Engelking
