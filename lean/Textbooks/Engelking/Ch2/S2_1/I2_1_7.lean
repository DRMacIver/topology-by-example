import Engelking.Glossary.Ch2
open Set Topology
namespace Engelking

universe u

/-- Helper: a hereditarily normal space has every subspace normal, in particular open ones. -/
private theorem isNormalSpace_of_isHereditarilyNormal' {X : Type u} [TopologicalSpace X]
    (h : IsHereditarilyNormal X) (M : Set X) (_hM : IsOpen M) : IsNormalSpace M :=
  isHereditarilyNormal_iff.1 h M

/-- Helper: (ii) implies (iii). Apply normality of the open subspace `M = (cl A ∩ cl B)ᶜ`
to the closures of `A` and `B` inside `M`, then push the open sets back to `X`. -/
private theorem exists_open_of_areSeparated' {X : Type u} [TopologicalSpace X]
    (h : ∀ M : Set X, IsOpen M → IsNormalSpace M) (A B : Set X) (hAB : AreSeparated A B) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  obtain ⟨hA, hB⟩ := hAB
  have hKc : IsClosed (closure A ∩ closure B) := isClosed_closure.inter isClosed_closure
  set M : Set X := (closure A ∩ closure B)ᶜ with hMdef
  have hM : IsOpen M := hKc.isOpen_compl
  have hAM : A ⊆ M := fun a ha haK => (Set.eq_empty_iff_forall_notMem.1 hA) a ⟨ha, haK.2⟩
  have hBM : B ⊆ M := fun b hb hbK => (Set.eq_empty_iff_forall_notMem.1 hB) b ⟨hbK.1, hb⟩
  have hcA : closure (Subtype.val ⁻¹' A : Set M) ⊆ Subtype.val ⁻¹' closure A :=
    closure_minimal (Set.preimage_mono subset_closure)
      (isClosed_closure.preimage continuous_subtype_val)
  have hcB : closure (Subtype.val ⁻¹' B : Set M) ⊆ Subtype.val ⁻¹' closure B :=
    closure_minimal (Set.preimage_mono subset_closure)
      (isClosed_closure.preimage continuous_subtype_val)
  have hdisj : closure (Subtype.val ⁻¹' A : Set M) ∩ closure (Subtype.val ⁻¹' B : Set M) = ∅ := by
    rw [Set.eq_empty_iff_forall_notMem]
    rintro p ⟨hpA, hpB⟩
    have hp : (p : X) ∉ closure A ∩ closure B := p.2
    exact hp ⟨hcA hpA, hcB hpB⟩
  obtain ⟨U₁, V₁, hU₁, hV₁, hA₁U, hB₁V, hUV⟩ :=
    (h M hM).2 (closure (Subtype.val ⁻¹' A : Set M)) (closure (Subtype.val ⁻¹' B : Set M))
      isClosed_closure isClosed_closure hdisj
  obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.1 hU₁
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hV₁
  refine ⟨U ∩ M, V ∩ M, hU.inter hM, hV.inter hM, ?_, ?_, ?_⟩
  · intro a ha
    have hmem : (⟨a, hAM ha⟩ : M) ∈ (Subtype.val ⁻¹' A : Set M) := ha
    exact ⟨hA₁U (subset_closure hmem), hAM ha⟩
  · intro b hb
    have hmem : (⟨b, hBM hb⟩ : M) ∈ (Subtype.val ⁻¹' B : Set M) := hb
    exact ⟨hB₁V (subset_closure hmem), hBM hb⟩
  · rw [Set.eq_empty_iff_forall_notMem]
    rintro x ⟨⟨hxU, hxM⟩, ⟨hxV, _⟩⟩
    have hp : (⟨x, hxM⟩ : M) ∈ Subtype.val ⁻¹' U ∩ Subtype.val ⁻¹' V := ⟨hxU, hxV⟩
    exact (Set.eq_empty_iff_forall_notMem.1 hUV) _ hp

/-- Helper: if `B₀` is closed in the subspace `M`, the closure in `X` of the image of `B₀`
meets `M` only inside the image of `B₀`. -/
private theorem image_inter_closure_image_eq_empty' {X : Type u} [TopologicalSpace X] {M : Set X}
    {A₀ B₀ : Set M} (hB₀ : IsClosed B₀) (hdisj : A₀ ∩ B₀ = ∅) :
    Subtype.val '' A₀ ∩ closure (Subtype.val '' B₀) = ∅ := by
  rw [Set.eq_empty_iff_forall_notMem]
  rintro x ⟨⟨a, haA, rfl⟩, hx⟩
  have hacl : a ∈ closure B₀ := by
    rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    exact hx
  rw [hB₀.closure_eq] at hacl
  have hmem : a ∈ A₀ ∩ B₀ := ⟨haA, hacl⟩
  rw [hdisj] at hmem
  exact hmem

/-- Helper: (iii) implies that every subspace is normal. Two disjoint closed subsets of a
subspace `M` are separated in `X`; the open sets given by (iii) restrict to `M`. -/
private theorem isNormalSpace_of_areSeparated' {X : Type u} [TopologicalSpace X] (hX : T1Space X)
    (h : ∀ A B : Set X, AreSeparated A B →
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅)
    (M : Set X) : IsNormalSpace M := by
  have : T1Space M := by
    have := hX
    infer_instance
  unfold IsNormalSpace
  refine ⟨inferInstance, ?_⟩
  intro A₀ B₀ hA₀ hB₀ hdisj
  have h1 : Subtype.val '' A₀ ∩ closure (Subtype.val '' B₀) = ∅ :=
    image_inter_closure_image_eq_empty' hB₀ hdisj
  have h2 : closure (Subtype.val '' A₀) ∩ Subtype.val '' B₀ = ∅ := by
    rw [Set.inter_comm]
    exact image_inter_closure_image_eq_empty' hA₀ (by rw [Set.inter_comm]; exact hdisj)
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := h _ _ ⟨h1, h2⟩
  refine ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hU.preimage continuous_subtype_val,
    hV.preimage continuous_subtype_val, ?_, ?_, ?_⟩
  · intro a ha
    exact hAU ⟨a, ha, rfl⟩
  · intro b hb
    exact hBV ⟨b, hb, rfl⟩
  · rw [Set.eq_empty_iff_forall_notMem]
    rintro p hp
    exact (Set.eq_empty_iff_forall_notMem.1 hUV) (p : X) ⟨hp.1, hp.2⟩

/-- Engelking 2.1.7. For a `T₁`-space `X`, `X` is hereditarily normal if and only if every open
subspace of `X` is normal. -/
theorem isHereditarilyNormal_iff_forall_isOpen_isNormalSpace (X : Type u) [TopologicalSpace X]
    (hX : T1Space X) :
    IsHereditarilyNormal X ↔ ∀ M : Set X, IsOpen M → IsNormalSpace M := by
  constructor
  · intro h M hM
    exact isNormalSpace_of_isHereditarilyNormal' h M hM
  · intro h
    refine isHereditarilyNormal_iff.2 fun M => isNormalSpace_of_areSeparated' hX ?_ M
    intro A B hAB
    exact exists_open_of_areSeparated' h A B hAB

/-- Engelking 2.1.7. For a `T₁`-space `X`, every open subspace of `X` is normal if and only if
any two separated sets of `X` have disjoint open neighbourhoods (open sets containing them
respectively). -/
theorem forall_isOpen_isNormalSpace_iff_forall_areSeparated (X : Type u) [TopologicalSpace X]
    (hX : T1Space X) :
    (∀ M : Set X, IsOpen M → IsNormalSpace M) ↔
      ∀ A B : Set X, AreSeparated A B →
        ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  constructor
  · intro h A B hAB
    exact exists_open_of_areSeparated' h A B hAB
  · intro h M _
    exact isNormalSpace_of_areSeparated' hX h M

/-- Engelking 2.1.7. For a `T₁`-space `X`, `X` is hereditarily normal if and only if any two
separated sets of `X` have disjoint open neighbourhoods. -/
theorem isHereditarilyNormal_iff_forall_areSeparated (X : Type u) [TopologicalSpace X]
    (hX : T1Space X) :
    IsHereditarilyNormal X ↔
      ∀ A B : Set X, AreSeparated A B →
        ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  constructor
  · intro h A B hAB
    exact exists_open_of_areSeparated' (fun M hM => isNormalSpace_of_isHereditarilyNormal' h M hM)
      A B hAB
  · intro h
    exact isHereditarilyNormal_iff.2 fun M => isNormalSpace_of_areSeparated' hX h M

end Engelking
