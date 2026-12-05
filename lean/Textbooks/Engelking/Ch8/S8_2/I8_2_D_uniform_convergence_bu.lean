import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u v

/-- The sets `V̂` are monotone in `V`: if `V ⊆ W` then `V̂ ⊆ Ŵ`. (Auxiliary.) -/
private theorem hatEntourage_mono {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]
    {V W : Set (Y × Y)} (h : V ⊆ W) :
    hatEntourage (X := X) V ⊆ hatEntourage (X := X) W :=
  fun _ hp x => h (hp x)

/-- Engelking 8.2.D.uniform-convergence-bu (background formula, intersection): for entourages `V`, `W`
of the diagonal of `Y`, the entourage `V̂ ∩ Ŵ` on `Y^X` equals `(V ∩ W)^`. -/
theorem hatEntourage_inter_eq {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]
    (V W : Set (Y × Y)) :
    hatEntourage (X := X) V ∩ hatEntourage (X := X) W = hatEntourage (X := X) (V ∩ W) := by
  ext p
  exact ⟨fun h x => ⟨h.1 x, h.2 x⟩, fun h => ⟨fun x => (h x).1, fun x => (h x).2⟩⟩

/-- Engelking 8.2.D.uniform-convergence-bu (background formula, sum): for entourages `V`, `W` of `Y`,
the composition of `V̂` and `Ŵ` in `Y^X` is contained in the entourage `(V + W)^`, where `V + W` is
the composition of `V` and `W`. -/
theorem hatEntourage_comp_subset {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]
    (V W : Set (Y × Y)) :
    SetRel.comp (hatEntourage (X := X) V) (hatEntourage (X := X) W) ⊆
      hatEntourage (X := X) (SetRel.comp V W) := by
  rintro p ⟨q, h1, h2⟩ x
  exact ⟨q x, h1 x, h2 x⟩

/-- Engelking 8.2.D.uniform-convergence-bu: if `𝒰` is a uniformity on `Y`, then the family
`{V̂ : V ∈ 𝒰}` of entourages of the diagonal of `Y^X` has the base properties (BU1)-(BU3). -/
theorem hatBase_has_BU_properties {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]
    (U : Set (Set (Y × Y))) (hU : IsUniformity U) :
    IsBUBase (hatBase (X := X) U) := by
  unfold IsBUBase
  obtain ⟨V₀, hV₀⟩ := hU.nonempty
  refine ⟨⟨_, ⟨V₀, hV₀, rfl⟩⟩, ?_, ?_, ?_, ?_⟩
  · -- every `V̂` is an entourage of the diagonal of `Y^X`
    rintro _ ⟨V, hV, rfl⟩
    refine ⟨fun p hp x => ?_, ?_⟩
    · have hp' : p.1 = p.2 := hp
      rw [hp']
      exact (hU.diag V hV).1 rfl
    · ext p
      exact forall_congr' fun x => isDiag_mem_swap_iff (hU.diag V hV) (p.1 x) (p.2 x)
  · -- (BU1): `V̂₁ ∩ V̂₂ = (V₁ ∩ V₂)^` and `V₁ ∩ V₂ ∈ 𝒰`
    rintro _ ⟨V₁, h₁, rfl⟩ _ ⟨V₂, h₂, rfl⟩
    refine ⟨_, ⟨V₁ ∩ V₂, hU.inter _ h₁ _ h₂, rfl⟩, ?_⟩
    exact (hatEntourage_inter_eq (X := X) V₁ V₂).ge
  · -- (BU2): `Ŵ + Ŵ ⊆ (W + W)^ ⊆ V̂` for `W + W ⊆ V`
    rintro _ ⟨V, hV, rfl⟩
    obtain ⟨W, hW, hWV⟩ := hU.comp V hV
    refine ⟨_, ⟨W, hW, rfl⟩, ?_⟩
    exact (hatEntourage_comp_subset (X := X) W W).trans (hatEntourage_mono hWV)
  · -- (BU3): the intersection of all `V̂` is the diagonal of `Y^X`
    apply Subset.antisymm
    · intro p hp
      show p.1 = p.2
      refine ContinuousMap.ext fun x => ?_
      have hmem : (p.1 x, p.2 x) ∈ ⋂₀ U := fun V hV => hp _ ⟨V, hV, rfl⟩ x
      rw [hU.sInter_eq] at hmem
      exact hmem
    · intro p hp
      have hp' : p.1 = p.2 := hp
      rintro _ ⟨V, hV, rfl⟩ x
      rw [hp']
      exact (hU.diag V hV).1 rfl

end Engelking
