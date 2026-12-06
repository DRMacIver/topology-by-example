import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-! Helper notions for the Zorn argument. A family `F` of sets has the property `FipSet F` when every
nonempty finite subfamily of `F` has nonempty intersection. -/

/-- Finite subfamilies of `F` have nonempty intersection (the finite intersection property, for sets). -/
private def FipSet {X : Type u} (F : Set (Set X)) : Prop :=
  ∀ B ⊆ F, B.Finite → B.Nonempty → (⋂₀ B).Nonempty

/-- The families of closed sets that contain `𝒜` and have the finite intersection property. -/
private def FamS (X : Type u) [TopologicalSpace X] (𝒜 : Set (Set X)) : Set (Set (Set X)) :=
  {F | F ⊆ closedFamily X ∧ 𝒜 ⊆ F ∧ FipSet F}

private theorem mem_famS_iff {X : Type u} [TopologicalSpace X] {𝒜 F : Set (Set X)} :
    F ∈ FamS X 𝒜 ↔ F ⊆ closedFamily X ∧ 𝒜 ⊆ F ∧ FipSet F := Iff.rfl

/-- A finite subfamily of a chain lies in a single member of the chain. -/
private theorem exists_mem_chain_superset {X : Type u} {c : Set (Set (Set X))}
    (hc : IsChain (· ⊆ ·) c) (hne : c.Nonempty) {B : Set (Set X)} (hB : B.Finite)
    (hBc : B ⊆ ⋃₀ c) : ∃ F ∈ c, B ⊆ F := by
  revert hBc
  induction B, hB using Set.Finite.induction_on with
  | empty =>
    intro _
    obtain ⟨F, hF⟩ := hne
    exact ⟨F, hF, empty_subset _⟩
  | @insert a s ha hs ih =>
    intro hsub
    obtain ⟨F₁, hF₁, hsF₁⟩ := ih (fun x hx => hsub (mem_insert_of_mem a hx))
    obtain ⟨F₂, hF₂, haF₂⟩ := hsub (mem_insert a s)
    rcases hc.total hF₁ hF₂ with h | h
    · exact ⟨F₂, hF₂, insert_subset_iff.2 ⟨haF₂, hsF₁.trans h⟩⟩
    · exact ⟨F₁, hF₁, insert_subset_iff.2 ⟨h haF₂, hsF₁⟩⟩

/-- The union of a nonempty chain of FIP families is a FIP family. -/
private theorem fipSet_sUnion_chain {X : Type u} {c : Set (Set (Set X))}
    (hc : IsChain (· ⊆ ·) c) (hne : c.Nonempty) (hfip : ∀ F ∈ c, FipSet F) : FipSet (⋃₀ c) := by
  intro B hBc hB hBne
  obtain ⟨F, hF, hBF⟩ := exists_mem_chain_superset hc hne hB hBc
  exact hfip F hF B hBF hB hBne

/-- Adding a set `C` to a FIP family keeps the FIP provided `C` meets every finite intersection
of members of the family (the empty subfamily included, which forces `C` to be nonempty). -/
private theorem fipSet_insert {X : Type u} {F : Set (Set X)} {C : Set X} (hF : FipSet F)
    (hC : ∀ B ⊆ F, B.Finite → (C ∩ ⋂₀ B).Nonempty) : FipSet (insert C F) := by
  intro B hBC hB hBne
  by_cases hCB : C ∈ B
  · have hBeq : insert C (B \ {C}) = B := Set.insert_sdiff_self_of_mem hCB
    have hsub : B \ {C} ⊆ F := fun b hb =>
      (Set.mem_insert_iff.1 (hBC hb.1)).resolve_left (fun h => hb.2 (Set.mem_singleton_iff.2 h))
    rw [← hBeq, sInter_insert]
    exact hC (B \ {C}) hsub (hB.sdiff)
  · have hsub : B ⊆ F := fun b hb =>
      (Set.mem_insert_iff.1 (hBC hb)).resolve_left (fun h => hCB (h ▸ hb))
    exact hF B hsub hB hBne

/-- A filter in the closed sets has the finite intersection property. -/
private theorem fipSet_of_filter {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (hF : IsFilterIn (closedFamily X) F) : FipSet F := by
  have key : ∀ B : Set (Set X), B.Finite → B ⊆ F → B.Nonempty → ⋂₀ B ∈ F := by
    intro B hB
    induction B, hB using Set.Finite.induction_on with
    | empty =>
      intro _ hne
      simp at hne
    | @insert a s ha hs ih =>
      intro hsub _
      by_cases hs' : s.Nonempty
      · rw [sInter_insert]
        exact hF.inter_mem a (hsub (mem_insert a s)) _
          (ih (fun x hx => hsub (mem_insert_of_mem a hx)) hs')
      · rw [not_nonempty_iff_eq_empty] at hs'
        subst hs'
        simpa using hsub (mem_insert a ∅)
  intro B hBF hB hne
  refine Set.ne_empty_iff_nonempty.1 fun h0 => hF.empty_notMem ?_
  have := key B hB hBF hne
  rwa [h0] at this

/-- Engelking 3.6.D.ultrafilter-extension. Every family of closed subsets of a space `X` with the finite
intersection property is contained in some ultrafilter in `𝒟(X)`. The book derives this from the
Teichmüller–Tukey lemma. -/
theorem exists_ultrafilter_closedFamily_of_closed_fip {X : Type u} [TopologicalSpace X]
    (𝒜 : Set (Set X)) (h𝒜 : 𝒜 ⊆ closedFamily X) (hfip : FiniteIntersectionPropertySet 𝒜) :
    ∃ F : Set (Set X), IsUltrafilterIn (closedFamily X) F ∧ 𝒜 ⊆ F := by
  classical
  unfold FiniteIntersectionPropertySet FiniteIntersectionProperty at hfip
  have hfipA : FipSet 𝒜 := by
    intro B hB hfin hne
    have hT : (hfin.toFinset.subtype (· ∈ 𝒜)).Nonempty := by
      obtain ⟨b, hb⟩ := hne
      exact ⟨⟨b, hB hb⟩, Finset.mem_subtype.2 (hfin.mem_toFinset.2 hb)⟩
    obtain ⟨x, hx⟩ := hfip.2 _ hT
    refine ⟨x, fun C hC => ?_⟩
    exact Set.mem_iInter₂.1 hx ⟨C, hB hC⟩ (Finset.mem_subtype.2 (hfin.mem_toFinset.2 hC))
  have h𝒜S : 𝒜 ∈ FamS X 𝒜 := mem_famS_iff.2 ⟨h𝒜, subset_rfl, hfipA⟩
  have hchain : ∀ c ⊆ FamS X 𝒜, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ ub ∈ FamS X 𝒜, ∀ s ∈ c, s ⊆ ub := by
    intro c hcS hc hcne
    refine ⟨⋃₀ c, mem_famS_iff.2 ⟨?_, ?_, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
    · exact sUnion_subset fun s hs => (mem_famS_iff.1 (hcS hs)).1
    · obtain ⟨s, hs⟩ := hcne
      exact (mem_famS_iff.1 (hcS hs)).2.1.trans (subset_sUnion_of_mem hs)
    · exact fipSet_sUnion_chain hc hcne (fun F hF => (mem_famS_iff.1 (hcS hF)).2.2)
  obtain ⟨M, h𝒜M, hMmax⟩ := zorn_subset_nonempty (FamS X 𝒜) hchain 𝒜 h𝒜S
  obtain ⟨hMS, hMmax⟩ := hMmax
  obtain ⟨hMR, -, hMfip⟩ := mem_famS_iff.1 hMS
  -- Maximality: a closed set that keeps the FIP when added to `M` already lies in `M`.
  have hins : ∀ C : Set X, IsClosed C → (∀ B ⊆ M, B.Finite → (C ∩ ⋂₀ B).Nonempty) → C ∈ M := by
    intro C hCc hCfip
    have hS' : insert C M ∈ FamS X 𝒜 :=
      mem_famS_iff.2 ⟨Set.insert_subset_iff.2 ⟨hCc, hMR⟩,
        fun A hA => Or.inr (h𝒜M hA), fipSet_insert hMfip hCfip⟩
    exact hMmax hS' (subset_insert C M) (mem_insert C M)
  obtain ⟨hne𝒜⟩ := hfip.1
  refine ⟨M, ⟨⟨hMR, ⟨hne𝒜.1, h𝒜M hne𝒜.2⟩, ?_, ?_, ?_⟩, ?_⟩, h𝒜M⟩
  · intro h
    have := hMfip {∅} (Set.singleton_subset_iff.2 h) (finite_singleton _) (singleton_nonempty _)
    rw [sInter_singleton] at this
    exact Set.not_nonempty_empty this
  · intro A₁ h₁ A₂ h₂
    apply hins (A₁ ∩ A₂) (IsClosed.inter (hMR h₁ : IsClosed A₁) (hMR h₂ : IsClosed A₂))
    intro B hBM hB
    have hsub : insert A₁ (insert A₂ B) ⊆ M :=
      Set.insert_subset_iff.2 ⟨h₁, Set.insert_subset_iff.2 ⟨h₂, hBM⟩⟩
    have hne := hMfip _ hsub ((hB.insert A₂).insert A₁) (insert_nonempty _ _)
    rw [sInter_insert, sInter_insert] at hne
    rw [inter_assoc]
    exact hne
  · intro A hA A₁ hA₁ hAA₁
    apply hins A₁ hA₁
    intro B hBM hB
    have hsub : insert A B ⊆ M := Set.insert_subset_iff.2 ⟨hA, hBM⟩
    have hne := hMfip _ hsub (hB.insert A) (insert_nonempty _ _)
    rw [sInter_insert] at hne
    obtain ⟨x, hxA, hxB⟩ := hne
    exact ⟨x, hAA₁ hxA, hxB⟩
  · intro F' hF' hMF'
    have hF'S : F' ∈ FamS X 𝒜 :=
      mem_famS_iff.2 ⟨hF'.subset, fun A hA => hMF' (h𝒜M hA), fipSet_of_filter hF'⟩
    exact Set.Subset.antisymm (hMmax hF'S hMF') hMF'

/-- In a `T₁` space the closed sets containing a fixed point `x` form an ultrafilter in `𝒟(X)`. -/
private theorem isUltrafilterIn_closedFamily_point {X : Type u} [TopologicalSpace X] [T1Space X]
    (x : X) : IsUltrafilterIn (closedFamily X) {A | IsClosed A ∧ x ∈ A} := by
  refine ⟨⟨fun A hA => hA.1, ⟨univ, isClosed_univ, mem_univ x⟩, fun h => h.2, ?_, ?_⟩, ?_⟩
  · rintro A₁ ⟨h₁, hx₁⟩ A₂ ⟨h₂, hx₂⟩
    exact ⟨h₁.inter h₂, hx₁, hx₂⟩
  · rintro A ⟨-, hxA⟩ A₁ hA₁ hAA₁
    exact ⟨hA₁, hAA₁ hxA⟩
  · intro F' hF' hsub
    refine Set.Subset.antisymm ?_ hsub
    intro A hA
    have hAc : IsClosed A := hF'.subset hA
    refine ⟨hAc, ?_⟩
    by_contra hx
    have h1 : ({x} : Set X) ∈ F' := hsub ⟨isClosed_singleton, mem_singleton x⟩
    have h2 := hF'.inter_mem A hA {x} h1
    have h3 : A ∩ {x} = ∅ := by
      ext y
      simp only [mem_inter_iff, mem_singleton_iff, mem_empty_iff_false, iff_false]
      rintro ⟨hy, rfl⟩
      exact hx hy
    rw [h3] at h2
    exact hF'.empty_notMem h2

/-- Engelking 3.6.D.ultrafilter-extension. The ultrafilter in the previous statement is in general not
uniquely determined: there are a space, a family of closed sets with the finite intersection property, and two
distinct ultrafilters in `𝒟(X)` that both contain that family. This is an existence statement
that matches the book's word "generally". -/
theorem exists_closed_fip_family_with_distinct_ultrafilter_extensions :
    ∃ (X : Type u) (_ : TopologicalSpace X) (𝒜 : Set (Set X)),
      𝒜 ⊆ closedFamily X ∧ FiniteIntersectionPropertySet 𝒜 ∧
        ∃ F G : Set (Set X), IsUltrafilterIn (closedFamily X) F ∧ IsUltrafilterIn (closedFamily X) G ∧
          𝒜 ⊆ F ∧ 𝒜 ⊆ G ∧ F ≠ G := by
  refine ⟨ULift.{u} Bool, inferInstance, {univ}, ?_, ?_,
    {A | IsClosed A ∧ ULift.up true ∈ A}, {A | IsClosed A ∧ ULift.up false ∈ A},
    isUltrafilterIn_closedFamily_point _, isUltrafilterIn_closedFamily_point _,
    Set.singleton_subset_iff.2 ⟨isClosed_univ, mem_univ _⟩,
    Set.singleton_subset_iff.2 ⟨isClosed_univ, mem_univ _⟩, ?_⟩
  · exact Set.singleton_subset_iff.2 isClosed_univ
  · unfold FiniteIntersectionPropertySet FiniteIntersectionProperty
    refine ⟨⟨⟨univ, mem_singleton univ⟩⟩, fun T _ => ⟨ULift.up true, ?_⟩⟩
    refine Set.mem_iInter₂.2 fun s _ => ?_
    have h := s.2
    rw [mem_singleton_iff] at h
    simp [h]
  · intro h
    have h1 : ({ULift.up true} : Set (ULift.{u} Bool)) ∈ {A | IsClosed A ∧ ULift.up false ∈ A} := by
      rw [← h]
      exact ⟨isClosed_singleton, mem_singleton _⟩
    obtain ⟨-, h2⟩ := h1
    simp at h2

end Engelking
