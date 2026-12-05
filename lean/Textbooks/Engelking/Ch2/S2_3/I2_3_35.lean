import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_34

open Set Topology

namespace Engelking

universe u v

/-- Helper for 2.3.35: if the coordinate image of some member `A` of an Engelking filter `F` lies
in `B`, then `B` is a member of the family of coordinate images. The witness is
`A ∪ p_s⁻¹(B)`, whose coordinate image is exactly `B`. -/
private theorem mem_image_family_of_subset {S : Type v} {X : S → Type u}
    {F : Set (Set (∀ t, X t))} (hF : IsEFilter F) (s : S) {A : Set (∀ t, X t)} (hA : A ∈ F)
    {B : Set (X s)} (hAB : (fun y : ∀ t, X t => y s) '' A ⊆ B) :
    B ∈ (fun A : Set (∀ t, X t) => (fun y : ∀ t, X t => y s) '' A) '' F := by
  classical
  have hne : A.Nonempty :=
    Set.nonempty_iff_ne_empty.2 (fun h => IsFilterIn.empty_notMem hF (h ▸ hA))
  obtain ⟨y0, hy0⟩ := hne
  refine ⟨A ∪ (fun y : ∀ t, X t => y s) ⁻¹' B,
    IsFilterIn.superset_mem hF A hA _ (mem_univ _) subset_union_left, ?_⟩
  ext b
  constructor
  · rintro ⟨y, hy | hy, rfl⟩
    · exact hAB ⟨y, hy, rfl⟩
    · exact hy
  · intro hb
    exact ⟨Function.update y0 s b, Or.inr (by simpa using hb), by simp⟩

/-- Engelking 2.3.35. The family of coordinate images `{p_s(F) : F ∈ 𝓕}` of an Engelking
filter `𝓕` on a Cartesian product is an Engelking filter on the factor `X s`. -/
theorem isEFilter_image_eval {S : Type v} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {F : Set (Set (∀ s, X s))} (hF : IsEFilter F) (s : S) :
    IsEFilter ((fun A : Set (∀ t, X t) => (fun y : ∀ t, X t => y s) '' A) '' F) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rintro B ⟨A, -, rfl⟩
    exact mem_univ _
  · obtain ⟨A, hA⟩ := IsFilterIn.nonempty hF
    exact ⟨_, A, hA, rfl⟩
  · rintro ⟨A, hA, hAe⟩
    simp only [Set.image_eq_empty] at hAe
    exact IsFilterIn.empty_notMem hF (hAe ▸ hA)
  · rintro _ ⟨A₁, h₁, rfl⟩ _ ⟨A₂, h₂, rfl⟩
    exact mem_image_family_of_subset hF s (IsFilterIn.inter_mem hF A₁ h₁ A₂ h₂)
      (Set.image_inter_subset _ _ _)
  · rintro B ⟨A, hA, rfl⟩ _ _ hsub
    exact mem_image_family_of_subset hF s hA hsub

/-- Engelking 2.3.35. An Engelking filter `𝓕` on a Cartesian product converges to a point `x`
if and only if, for every coordinate `s`, the coordinate filter `{p_s(F) : F ∈ 𝓕}` converges to
the coordinate `x s`. -/
theorem isFilterLimit_iff_forall_isFilterLimit_image_eval {S : Type v} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] {F : Set (Set (∀ s, X s))} (hF : IsEFilter F)
    (x : ∀ s, X s) :
    IsFilterLimit F x ↔ ∀ s, IsFilterLimit
      ((fun A : Set (∀ t, X t) => (fun y : ∀ t, X t => y s) '' A) '' F) (x s) := by
  -- A set `B` is a coordinate-image member exactly when its preimage lies in `F`.
  have hmem : ∀ (s : S) (B : Set (X s)),
      B ∈ (fun A : Set (∀ t, X t) => (fun y : ∀ t, X t => y s) '' A) '' F ↔
        (fun y : ∀ t, X t => y s) ⁻¹' B ∈ F := by
    intro s B
    constructor
    · rintro ⟨A, hA, rfl⟩
      refine IsFilterIn.superset_mem hF A hA _ (mem_univ _) ?_
      exact fun y hy => ⟨y, hy, rfl⟩
    · intro hB
      exact mem_image_family_of_subset hF s hB (Set.image_preimage_subset _ _)
  unfold IsFilterLimit
  constructor
  · intro hx s V hV
    rw [hmem]
    exact hx _ ⟨hV.1.preimage (continuous_apply s), hV.2⟩
  · intro hx U hU
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU.1 x hU.2
    have hmemI : ∀ a ∈ I, (fun y : ∀ t, X t => y a) ⁻¹' u a ∈ F := fun a ha =>
      (hmem a (u a)).1 (hx a (u a) ⟨(hu a ha).1, (hu a ha).2⟩)
    have hint : (⋂ a ∈ (I : Set S), (fun y : ∀ t, X t => y a) ⁻¹' u a) ∈ hF.toFilter :=
      (Filter.biInter_mem I.finite_toSet).2 fun a ha => hF.mem_toFilter.2 (hmemI a ha)
    refine IsFilterIn.superset_mem hF _ (hF.mem_toFilter.1 hint) U (mem_univ _) ?_
    intro y hy
    exact hsub (fun a ha => Set.mem_iInter₂.1 hy a ha)

end Engelking
