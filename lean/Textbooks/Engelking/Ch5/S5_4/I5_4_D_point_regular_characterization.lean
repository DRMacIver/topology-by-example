import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.4.D.point-regular-characterization. A base `𝓑` for `X` is point-regular if and only if, for every
point `x`, every countably infinite subfamily of `𝓑` whose members all contain `x` is a base for `X` at `x`. -/
theorem isPointRegularBase_iff_countable_infinite_isBaseAt {X : Type u} [TopologicalSpace X]
    {𝓑 : Set (Set X)} (hB : IsBase 𝓑) :
    IsPointRegularBase 𝓑 ↔
      ∀ (x : X) (𝒞 : Set (Set X)), 𝒞 ⊆ 𝓑 → 𝒞.Countable → 𝒞.Infinite → (∀ A ∈ 𝒞, x ∈ A) →
        IsBaseAt x 𝒞 := by
  have hBopen : ∀ U ∈ 𝓑, IsOpen U := hB.1
  constructor
  · -- Forward direction: a point-regular base has the countable-infinite property.
    rintro ⟨hBase, hfin⟩ x 𝒞 h𝒞B - hinf hx
    refine ⟨fun U hU => ⟨hBopen U (h𝒞B hU), hx U hU⟩, fun V hV => ?_⟩
    by_contra hno
    -- If no member of `𝒞` lies inside `V`, all of `𝒞` lies in the finite set of
    -- members containing `x` and meeting `Vᶜ`, which contradicts infinitude.
    have hsub : 𝒞 ⊆ {A ∈ 𝓑 | x ∈ A ∧ (A ∩ Vᶜ).Nonempty} := by
      intro U hU
      refine ⟨h𝒞B hU, hx U hU, ?_⟩
      by_contra hne
      exact hno ⟨U, hU, hx U hU, fun y hy => by
        by_contra hyV
        exact hne ⟨y, hy, hyV⟩⟩
    exact hinf ((hfin x V hV).subset hsub)
  · -- Backward direction: the hypothesis gives point-finiteness of the bad members.
    intro h
    refine ⟨hB, fun x U hU => ?_⟩
    by_contra hinf
    -- Otherwise the bad members form an infinite family; pick a countably infinite
    -- subfamily, which must be a base at `x` by hypothesis.
    have hSinf : {A ∈ 𝓑 | x ∈ A ∧ (A ∩ Uᶜ).Nonempty}.Infinite := hinf
    let e := Set.Infinite.natEmbedding _ hSinf
    have hmem : ∀ n, (e n : Set X) ∈ 𝓑 ∧ x ∈ (e n : Set X) ∧ ((e n : Set X) ∩ Uᶜ).Nonempty :=
      fun n => (e n).2
    have hC_sub : Set.range (fun n => (e n : Set X)) ⊆ 𝓑 := by
      rintro _ ⟨n, rfl⟩
      exact (hmem n).1
    have hC_x : ∀ A ∈ Set.range (fun n => (e n : Set X)), x ∈ A := by
      rintro _ ⟨n, rfl⟩
      exact (hmem n).2.1
    have hC_count : (Set.range (fun n => (e n : Set X))).Countable :=
      Set.countable_range _
    have hC_inf : (Set.range (fun n => (e n : Set X))).Infinite := by
      refine Set.infinite_range_of_injective ?_
      intro a b hab
      exact e.injective (Subtype.ext hab)
    obtain ⟨-, hbase⟩ := h x _ hC_sub hC_count hC_inf hC_x
    obtain ⟨A, ⟨n, rfl⟩, -, hAU⟩ := hbase U hU
    obtain ⟨y, hyA, hyU⟩ := (hmem n).2.2
    exact hyU (hAU hyA)

end Engelking
