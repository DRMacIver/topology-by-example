import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u v

/-- A preconnected subset of a fibre of a light mapping is a single point or empty. -/
private lemma subsingleton_of_preconnected_subset_fibre {Z : Type u} {Y : Type v} [TopologicalSpace Z]
    [TopologicalSpace Y] {h : Z → Y} (hh : IsLightMapping h) (y : Y) {S : Set Z} (hS : IsPreconnected S)
    (hST : S ⊆ h ⁻¹' {y}) : S.Subsingleton := by
  have hT : TotallyDisconnectedSpace ↥(h ⁻¹' {y}) := hh.2 y
  have himage : Subtype.val '' (Subtype.val ⁻¹' S : Set ↥(h ⁻¹' {y})) = S := by
    apply Subset.antisymm
    · rintro _ ⟨t, ht, rfl⟩
      exact ht
    · intro s hs
      exact ⟨⟨s, hST hs⟩, hs, rfl⟩
  have hS' : IsPreconnected (Subtype.val ⁻¹' S : Set ↥(h ⁻¹' {y})) :=
    Topology.IsInducing.subtypeVal.isPreconnected_image.1 (by rw [himage]; exact hS)
  intro a ha b hb
  have hpre := hS'.subsingleton (show (⟨a, hST ha⟩ : ↥(h ⁻¹' {y})) ∈ Subtype.val ⁻¹' S from ha)
    (show (⟨b, hST hb⟩ : ↥(h ⁻¹' {y})) ∈ Subtype.val ⁻¹' S from hb)
  exact congrArg Subtype.val hpre

/-- If `g₁` has connected fibres and `h₂ ∘ g₂ = h₁ ∘ g₁` with `h₂` light, then `g₂` is constant on the fibres of `g₁`. -/
private lemma fibre_const_of_factorization {X : Type u} {Y : Type v} {Z₁ Z₂ : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z₁] [TopologicalSpace Z₂]
    {f : X → Y} {g₁ : X → Z₁} {h₁ : Z₁ → Y} {g₂ : X → Z₂} {h₂ : Z₂ → Y}
    (hg₁ : IsMonotoneMapping g₁) (hg₂ : Continuous g₂) (hh₂ : IsLightMapping h₂)
    (hfac₁ : h₁ ∘ g₁ = f) (hfac₂ : h₂ ∘ g₂ = f) :
    ∀ x x', g₁ x = g₁ x' → g₂ x = g₂ x' := by
  intro x x' hxx'
  have hA : IsPreconnected (g₁ ⁻¹' {g₁ x}) := hg₁.2 (g₁ x)
  have himg : IsPreconnected (g₂ '' (g₁ ⁻¹' {g₁ x})) := hA.image g₂ hg₂.continuousOn
  have hsub : g₂ '' (g₁ ⁻¹' {g₁ x}) ⊆ h₂ ⁻¹' {h₁ (g₁ x)} := by
    rintro _ ⟨y, hy, rfl⟩
    have hy' : g₁ y = g₁ x := hy
    show h₂ (g₂ y) = h₁ (g₁ x)
    calc h₂ (g₂ y) = f y := congrFun hfac₂ y
      _ = h₁ (g₁ y) := (congrFun hfac₁ y).symm
      _ = h₁ (g₁ x) := by rw [hy']
  have hsingle := subsingleton_of_preconnected_subset_fibre hh₂ (h₁ (g₁ x)) himg hsub
  have hmem₁ : g₂ x ∈ g₂ '' (g₁ ⁻¹' {g₁ x}) := ⟨x, rfl, rfl⟩
  have hmem₂ : g₂ x' ∈ g₂ '' (g₁ ⁻¹' {g₁ x}) := ⟨x', hxx'.symm, rfl⟩
  exact hsingle hmem₁ hmem₂

/-- A quotient map `g₁` and a map `g₂` constant on the fibres of `g₁` induce a continuous `H` with `H ∘ g₁ = g₂`. -/
private lemma induced_map_of_quotient {X : Type u} {Z₁ Z₂ : Type u}
    [TopologicalSpace X] [TopologicalSpace Z₁] [TopologicalSpace Z₂]
    {g₁ : X → Z₁} {g₂ : X → Z₂} (hq : Topology.IsQuotientMap g₁) (hc : Continuous g₂)
    (hconst : ∀ x x', g₁ x = g₁ x' → g₂ x = g₂ x') :
    ∃ H : Z₁ → Z₂, Continuous H ∧ ∀ x, H (g₁ x) = g₂ x := by
  have happ : ∀ x, g₂ (Function.surjInv hq.surjective (g₁ x)) = g₂ x := fun x =>
    hconst _ _ (Function.surjInv_eq hq.surjective (g₁ x))
  refine ⟨fun z => g₂ (Function.surjInv hq.surjective z), ?_, fun x => happ x⟩
  rw [hq.continuous_iff]
  have hcomp : (fun z => g₂ (Function.surjInv hq.surjective z)) ∘ g₁ = g₂ := funext happ
  rw [hcomp]
  exact hc

/-- Engelking 6.2.23. Suppose a continuous mapping `f : X → Y` factors, in two ways, as `f = h₁ ∘ g₁` and
`f = h₂ ∘ g₂`, where each `gᵢ` is a monotone quotient mapping and each `hᵢ` is a light mapping. Then there is
a homeomorphism `h : Z₁ → Z₂` with `h ∘ g₁ = g₂` and `h₂ ∘ h = h₁`, so that the factorisations are
identified by `h`. -/
theorem exists_homeomorph_commute_of_monotoneQuotient_light_factorization
    {X : Type u} {Y : Type v} {Z₁ Z₂ : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z₁] [TopologicalSpace Z₂]
    (f : X → Y) (hf : Continuous f)
    (g₁ : X → Z₁) (h₁ : Z₁ → Y)
    (hg₁ : IsMonotoneQuotientMapping g₁) (hh₁ : IsLightMapping h₁) (hfac₁ : h₁ ∘ g₁ = f)
    (g₂ : X → Z₂) (h₂ : Z₂ → Y)
    (hg₂ : IsMonotoneQuotientMapping g₂) (hh₂ : IsLightMapping h₂) (hfac₂ : h₂ ∘ g₂ = f) :
    ∃ h : Z₁ ≃ₜ Z₂, (⇑h ∘ g₁ = g₂) ∧ (h₂ ∘ ⇑h = h₁) := by
  -- Continuity of `f` follows from the factorisations and is not needed for the argument.
  have _hf' := hf
  obtain ⟨hmono₁, hquot₁⟩ := hg₁
  obtain ⟨hmono₂, hquot₂⟩ := hg₂
  have hqm₁ : Topology.IsQuotientMap g₁ := (isQuotientMapping_iff.1 hquot₁).2
  have hqm₂ : Topology.IsQuotientMap g₂ := (isQuotientMapping_iff.1 hquot₂).2
  have hc₁ : ∀ x x', g₁ x = g₁ x' → g₂ x = g₂ x' :=
    fibre_const_of_factorization hmono₁ hmono₂.1 hh₂ hfac₁ hfac₂
  have hc₂ : ∀ x x', g₂ x = g₂ x' → g₁ x = g₁ x' :=
    fibre_const_of_factorization hmono₂ hmono₁.1 hh₁ hfac₂ hfac₁
  obtain ⟨H, hHc, hH⟩ := induced_map_of_quotient hqm₁ hmono₂.1 hc₁
  obtain ⟨H', hH'c, hH'⟩ := induced_map_of_quotient hqm₂ hmono₁.1 hc₂
  refine ⟨{ toFun := H, invFun := H'
            left_inv := fun z => ?_
            right_inv := fun w => ?_
            continuous_toFun := hHc
            continuous_invFun := hH'c }, ?_, ?_⟩
  · obtain ⟨x, rfl⟩ := hqm₁.surjective z
    show H' (H (g₁ x)) = g₁ x
    rw [hH x, hH' x]
  · obtain ⟨y, rfl⟩ := hqm₂.surjective w
    show H (H' (g₂ y)) = g₂ y
    rw [hH' y, hH y]
  · funext x
    exact hH x
  · funext z
    obtain ⟨x, rfl⟩ := hqm₁.surjective z
    show h₂ (H (g₁ x)) = h₁ (g₁ x)
    rw [hH x]
    exact (congrFun hfac₂ x).trans (congrFun hfac₁ x).symm

end Engelking
