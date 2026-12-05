import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Unfolding of membership in `maximalMembers`. -/
private theorem mem_maximalMembers_iff' {X : Type u} {𝒜 : Set (Set X)} {A : Set X} :
    A ∈ maximalMembers 𝒜 ↔ A ∈ 𝒜 ∧ ∀ A' ∈ 𝒜, A ⊆ A' → A' = A :=
  Iff.rfl

/-- Engelking 5.4.3. For a point-regular base `𝓑`, the family `𝓑^m` of maximal members of `𝓑` is contained in `𝓑`. -/
theorem IsPointRegularBase.maximalMembers_subset {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)}
    (_h : IsPointRegularBase 𝓑) : maximalMembers 𝓑 ⊆ 𝓑 := by
  intro A hA
  exact (mem_maximalMembers_iff'.1 hA).1

/-- Engelking 5.4.3. For a point-regular base `𝓑`, the family `𝓑^m` of maximal members of `𝓑` covers the space. -/
theorem IsPointRegularBase.sUnion_maximalMembers_eq_univ {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)}
    (_h : IsPointRegularBase 𝓑) : ⋃₀ maximalMembers 𝓑 = univ := by
  obtain ⟨hB, hfin⟩ := _h
  refine eq_univ_of_forall fun x => ?_
  rw [mem_sUnion]
  by_contra hno
  -- every member containing `x` is properly contained in some member containing `x`
  have nonmax : ∀ A ∈ 𝓑, x ∈ A → ∃ A' ∈ 𝓑, A ⊆ A' ∧ A' ≠ A := by
    intro A hA hxA
    by_contra hc
    push Not at hc
    exact hno ⟨A, mem_maximalMembers_iff'.2 ⟨hA, hc⟩, hxA⟩
  obtain ⟨A0, hA0B, hxA0⟩ : ∃ A ∈ 𝓑, x ∈ A := by
    obtain ⟨A, hAB, hA⟩ := hB.2 univ isOpen_univ ⟨x, mem_univ x⟩
    have hx : x ∈ ⋃₀ A := by
      rw [← hA]
      exact mem_univ x
    obtain ⟨t, htA, hxt⟩ := hx
    exact ⟨t, hAB htA, hxt⟩
  have hU0 : IsNbhd x A0 := ⟨hB.1 A0 hA0B, hxA0⟩
  have hSfin := hfin x A0 hU0
  -- the finite set of members containing `x` and meeting `X \ A0` is nonempty
  have hSne : ({A ∈ 𝓑 | x ∈ A ∧ (A ∩ A0ᶜ).Nonempty}).Nonempty := by
    obtain ⟨A', hA'B, hsub, hne⟩ := nonmax A0 hA0B hxA0
    refine ⟨A', hA'B, hsub hxA0, ?_⟩
    by_contra hc
    apply hne
    apply Set.Subset.antisymm _ hsub
    intro y hy
    by_contra hy'
    exact hc ⟨y, hy, hy'⟩
  obtain ⟨M, hMS, hMmax⟩ := hSfin.exists_maximal hSne
  obtain ⟨hMB, hxM, hMne⟩ : M ∈ 𝓑 ∧ x ∈ M ∧ (M ∩ A0ᶜ).Nonempty := hMS
  obtain ⟨A', hA'B, hsub, hne⟩ := nonmax M hMB hxM
  have hA'S : A' ∈ {A ∈ 𝓑 | x ∈ A ∧ (A ∩ A0ᶜ).Nonempty} := by
    obtain ⟨y, hyM, hyA⟩ := hMne
    exact ⟨hA'B, hsub hxM, ⟨y, hsub hyM, hyA⟩⟩
  have hle : A' ⊆ M := hMmax hA'S hsub
  exact hne (Set.Subset.antisymm hle hsub)

/-- Engelking 5.4.3. For a regular base `𝓑`, the family `𝓑^m` of maximal members of `𝓑` covers the space. -/
theorem IsRegularBase.sUnion_maximalMembers_eq_univ {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)}
    (_h : IsRegularBase 𝓑) : ⋃₀ maximalMembers 𝓑 = univ :=
  IsPointRegularBase.sUnion_maximalMembers_eq_univ (IsRegularBase.isPointRegularBase _h)

/-- Engelking 5.4.3. For a point-regular base `𝓑`, the family `𝓑^m` of maximal members of `𝓑` is point-finite. -/
theorem IsPointRegularBase.maximalMembers_pointFinite {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)}
    (_h : IsPointRegularBase 𝓑) : PointFiniteSet (maximalMembers 𝓑) := by
  obtain ⟨hB, hfin⟩ := _h
  unfold PointFiniteSet
  intro x
  by_cases hx : ∃ U ∈ maximalMembers 𝓑, x ∈ U
  · obtain ⟨U, hUm, hxU⟩ := hx
    obtain ⟨hUB, -⟩ := mem_maximalMembers_iff'.1 hUm
    have hT := hfin x U ⟨hB.1 U hUB, hxU⟩
    refine (hT.insert U).subset ?_
    intro A hA
    obtain ⟨hAm, hxA⟩ := hA
    obtain ⟨hAB, hAmax⟩ := mem_maximalMembers_iff'.1 hAm
    rw [Set.mem_insert_iff]
    by_cases hAU : A = U
    · exact Or.inl hAU
    · right
      refine ⟨hAB, hxA, ?_⟩
      by_contra hc
      have hsub : A ⊆ U := fun y hy => by
        by_contra hyU
        exact hc ⟨y, hy, hyU⟩
      exact hAU (hAmax U hUB hsub).symm
  · refine Set.finite_empty.subset ?_
    intro A hA
    obtain ⟨hAm, hxA⟩ := hA
    exact absurd ⟨A, hAm, hxA⟩ hx

/-- Engelking 5.4.3. For a regular base `𝓑`, the family `𝓑^m` of maximal members of `𝓑` is locally finite. -/
theorem IsRegularBase.maximalMembers_locallyFinite {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)}
    (_h : IsRegularBase 𝓑) : LocallyFiniteSet (maximalMembers 𝓑) := by
  have hcov := IsRegularBase.sUnion_maximalMembers_eq_univ _h
  obtain ⟨hB, hreg⟩ := _h
  unfold LocallyFiniteSet LocallyFiniteFamily
  intro x
  obtain ⟨U, hUm, hxU⟩ : ∃ U ∈ maximalMembers 𝓑, x ∈ U := by
    have hx : x ∈ ⋃₀ maximalMembers 𝓑 := by
      rw [hcov]
      exact mem_univ x
    exact hx
  obtain ⟨hUB, hUmax⟩ := mem_maximalMembers_iff'.1 hUm
  obtain ⟨V, hV, -, hfinV⟩ := hreg x U ⟨hB.1 U hUB, hxU⟩
  refine ⟨V, hV, ?_⟩
  have hpre : (Subtype.val ⁻¹' insert U {A ∈ 𝓑 | (A ∩ V).Nonempty ∧ (A ∩ Uᶜ).Nonempty} :
      Set (maximalMembers 𝓑)).Finite :=
    Set.Finite.preimage Subtype.val_injective.injOn (hfinV.insert U)
  refine hpre.subset ?_
  intro s hs
  obtain ⟨y, hyV, hys⟩ := hs
  show (s : Set X) ∈ insert U {A ∈ 𝓑 | (A ∩ V).Nonempty ∧ (A ∩ Uᶜ).Nonempty}
  obtain ⟨hsB, hsmax⟩ := mem_maximalMembers_iff'.1 s.2
  by_cases hsU : (s : Set X) = U
  · rw [Set.mem_insert_iff]
    exact Or.inl hsU
  · rw [Set.mem_insert_iff]
    right
    refine ⟨hsB, ⟨y, hys, hyV⟩, ?_⟩
    by_contra hc
    have hsub : (s : Set X) ⊆ U := fun z hz => by
      by_contra hzU
      exact hc ⟨z, hz, hzU⟩
    exact hsU (hsmax U hUB hsub).symm

end Engelking
