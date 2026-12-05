import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- A subset of the complement of `M` is open in `X_M`. -/
private lemma isOpen_modified_of_subset_compl {X : Type u} [TopologicalSpace X] {M K : Set X}
    (hK : K ⊆ Mᶜ) : IsOpen[modifiedTopology M] K :=
  ⟨∅, isOpen_empty, K, hK, (empty_union K).symm⟩

/-- An open set of `X` intersected with an open set of `X_M` is open in `X_M`. -/
private lemma isOpen_modified_inter {X : Type u} [TopologicalSpace X] {M U S : Set X}
    (hU : IsOpen U) (hS : IsOpen[modifiedTopology M] S) : IsOpen[modifiedTopology M] (U ∩ S) := by
  obtain ⟨W, hW, K, hK, rfl⟩ := hS
  refine ⟨U ∩ W, hU.inter hW, U ∩ K, fun x hx => hK hx.2, ?_⟩
  ext x
  simp only [mem_inter_iff, mem_union]
  tauto

/-- A union of two open sets of `X_M` is open in `X_M`. -/
private lemma isOpen_modified_union {X : Type u} [TopologicalSpace X] {M S T : Set X}
    (hS : IsOpen[modifiedTopology M] S) (hT : IsOpen[modifiedTopology M] T) :
    IsOpen[modifiedTopology M] (S ∪ T) := by
  obtain ⟨W1, hW1, K1, hK1, rfl⟩ := hS
  obtain ⟨W2, hW2, K2, hK2, rfl⟩ := hT
  refine ⟨W1 ∪ W2, hW1.union hW2, K1 ∪ K2, union_subset hK1 hK2, ?_⟩
  ext x
  simp only [mem_union]
  tauto

/-- The complement of a closed set of `X_M` is open in `X_M`. -/
private lemma isOpen_compl_of_isClosed_modified {X : Type u} [TopologicalSpace X] {M B : Set X}
    (hB : IsClosed[modifiedTopology M] B) : IsOpen[modifiedTopology M] Bᶜ :=
  (@isOpen_compl_iff X B (modifiedTopology M)).mpr hB

/-- A closed set of `X_M` meets `M` in a set that is closed in the subspace `M`. -/
private lemma isClosed_preimage_val_of_isClosed {X : Type u} [TopologicalSpace X] {M A : Set X}
    (hA : IsClosed[modifiedTopology M] A) : IsClosed (Subtype.val ⁻¹' A : Set M) := by
  have hc : IsOpen[modifiedTopology M] Aᶜ := (@isOpen_compl_iff X A (modifiedTopology M)).mpr hA
  obtain ⟨U, hU, K, hK, hW⟩ := hc
  have hKe : (Subtype.val ⁻¹' K : Set M) = ∅ := by
    ext ⟨x, hx⟩
    simp only [mem_preimage, mem_empty_iff_false, iff_false]
    exact fun hxK => hK hxK hx
  have hpre : (Subtype.val ⁻¹' Aᶜ : Set M) = Subtype.val ⁻¹' U := by
    rw [hW, preimage_union, hKe, union_empty]
  rw [← isOpen_compl_iff, ← preimage_compl, hpre]
  exact hU.preimage continuous_subtype_val

/-- If `X` is `T₁`, then so is `X_M`. -/
private lemma t1Space_modified {X : Type u} [TopologicalSpace X] (M : Set X) [T1Space X] :
    T1Space (ModifiedSpace X M) := by
  have hopen : ∀ x : X, IsOpen ({x}ᶜ : Set X) := fun x => isOpen_compl_singleton
  exact ⟨fun x => isOpen_compl_iff.mp (isOpen_modified_of_isOpen (M := M) (hopen x))⟩

/-- Core of 5.1.D.X_M-normal, stated in the underlying set `X`. -/
private lemma separate_closed_modified {X : Type u} [TopologicalSpace X] {M A B : Set X}
    (hA : IsClosed[modifiedTopology M] A) (hB : IsClosed[modifiedTopology M] B) (hd : A ∩ B = ∅)
    (hM : ∀ A₁ B₁ : Set M, IsClosed A₁ → IsClosed B₁ → A₁ ∩ B₁ = ∅ →
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Subtype.val '' A₁ ⊆ U ∧ Subtype.val '' B₁ ⊆ V ∧
        U ∩ V = ∅) :
    ∃ U V : Set X, IsOpen[modifiedTopology M] U ∧ IsOpen[modifiedTopology M] V ∧
      A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  have hdisj : Disjoint A B := disjoint_iff_inter_eq_empty.2 hd
  obtain ⟨U0, V0, hU0, hV0, hAU0, hBV0, hUV0⟩ :=
    hM (Subtype.val ⁻¹' A) (Subtype.val ⁻¹' B) (isClosed_preimage_val_of_isClosed hA)
      (isClosed_preimage_val_of_isClosed hB)
      (by rw [← preimage_inter, hd, preimage_empty])
  have hUV' : Disjoint U0 V0 := disjoint_iff_inter_eq_empty.2 hUV0
  have hAU : ∀ a, a ∈ A → ∀ _ : a ∈ M, a ∈ U0 := fun a ha haM =>
    hAU0 (mem_image_of_mem Subtype.val (show (⟨a, haM⟩ : M) ∈ Subtype.val ⁻¹' A from ha))
  have hBV : ∀ b, b ∈ B → ∀ _ : b ∈ M, b ∈ V0 := fun b hb hbM =>
    hBV0 (mem_image_of_mem Subtype.val (show (⟨b, hbM⟩ : M) ∈ Subtype.val ⁻¹' B from hb))
  refine ⟨(U0 ∩ Bᶜ) ∪ (A ∩ Mᶜ), (V0 ∩ Aᶜ) ∪ (B ∩ Mᶜ), ?_, ?_, ?_, ?_, ?_⟩
  · exact isOpen_modified_union (isOpen_modified_inter hU0 (isOpen_compl_of_isClosed_modified hB))
      (isOpen_modified_of_subset_compl inter_subset_right)
  · exact isOpen_modified_union (isOpen_modified_inter hV0 (isOpen_compl_of_isClosed_modified hA))
      (isOpen_modified_of_subset_compl inter_subset_right)
  · intro a ha
    by_cases haM : a ∈ M
    · exact Or.inl ⟨hAU a ha haM, fun haB => disjoint_left.1 hdisj ha haB⟩
    · exact Or.inr ⟨ha, haM⟩
  · intro b hb
    by_cases hbM : b ∈ M
    · exact Or.inl ⟨hBV b hb hbM, fun hbA => disjoint_right.1 hdisj hb hbA⟩
    · exact Or.inr ⟨hb, hbM⟩
  · rw [← disjoint_iff_inter_eq_empty, disjoint_left]
    rintro x (⟨hxU, hxBc⟩ | ⟨hxA, _⟩) (⟨hxV, hxAc⟩ | ⟨hxB, _⟩)
    · exact disjoint_left.1 hUV' hxU hxV
    · exact hxBc hxB
    · exact hxAc hxA
    · exact disjoint_left.1 hdisj hxA hxB

/-- Engelking 5.1.D.X_M-normal. If `X` is a `T₁`-space and any two disjoint closed subsets of the
subspace `M` can be separated in `X` by disjoint open sets, then the modified space `X_M` is normal. -/
theorem isNormalSpace_modifiedSpace_of_separated_closed_subsets
    {X : Type u} [TopologicalSpace X] {M : Set X} (hX : T1Space X)
    (hM : ∀ A₁ B₁ : Set M, IsClosed A₁ → IsClosed B₁ → A₁ ∩ B₁ = ∅ →
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Subtype.val '' A₁ ⊆ U ∧ Subtype.val '' B₁ ⊆ V ∧
        U ∩ V = ∅) :
    IsNormalSpace (ModifiedSpace X M) := by
  have _ := hX
  refine ⟨t1Space_modified M, fun A B hA hB hd => ?_⟩
  exact separate_closed_modified (X := X) (M := M) (A := A) (B := B) hA hB hd hM

/-- Engelking 5.1.D.X_M-normal (in particular). If `X` is normal and `M` is a closed subspace of `X`,
then the modified space `X_M` is normal. -/
theorem isNormalSpace_modifiedSpace_of_isNormalSpace_of_isClosed
    {X : Type u} [TopologicalSpace X] {M : Set X} (hX : IsNormalSpace X) (hM : IsClosed M) :
    IsNormalSpace (ModifiedSpace X M) := by
  obtain ⟨hT1, hsep⟩ := hX
  refine isNormalSpace_modifiedSpace_of_separated_closed_subsets hT1 ?_
  intro A₁ B₁ hA₁ hB₁ hd
  have hA₁' : IsClosed (Subtype.val '' A₁ : Set X) := hM.isClosedMap_subtype_val A₁ hA₁
  have hB₁' : IsClosed (Subtype.val '' B₁ : Set X) := hM.isClosedMap_subtype_val B₁ hB₁
  have hdisj : Subtype.val '' A₁ ∩ Subtype.val '' B₁ = ∅ := by
    rw [← Set.image_inter Subtype.val_injective, hd, Set.image_empty]
  exact hsep _ _ hA₁' hB₁' hdisj

end Engelking
