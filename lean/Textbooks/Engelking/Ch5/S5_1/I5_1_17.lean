import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Two disjoint closed sets form a discrete family when indexed by `ULift Bool`. -/
private theorem discrete_pair {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    DiscreteFamily (fun b : ULift.{u} Bool => if b.down then A else B) := by
  intro x
  by_cases hx : x ∈ B
  · refine ⟨Aᶜ, ⟨hA.isOpen_compl, Set.disjoint_right.1 hAB hx⟩, ?_⟩
    intro b hb b' hb'
    have hb0 : b.down = false := by
      obtain ⟨y, hy1, hy2⟩ := hb
      cases hbd : b.down
      · rfl
      · simp only [hbd, ↓reduceIte] at hy2
        exact absurd hy2 hy1
    have hb0' : b'.down = false := by
      obtain ⟨y, hy1, hy2⟩ := hb'
      cases hbd : b'.down
      · rfl
      · simp only [hbd, ↓reduceIte] at hy2
        exact absurd hy2 hy1
    exact ULift.ext (hb0.trans hb0'.symm)
  · refine ⟨Bᶜ, ⟨hB.isOpen_compl, hx⟩, ?_⟩
    intro b hb b' hb'
    have hb0 : b.down = true := by
      obtain ⟨y, hy1, hy2⟩ := hb
      cases hbd : b.down
      · simp only [hbd] at hy2
        exact absurd hy2 hy1
      · rfl
    have hb0' : b'.down = true := by
      obtain ⟨y, hy1, hy2⟩ := hb'
      cases hbd : b'.down
      · simp only [hbd] at hy2
        exact absurd hy2 hy1
      · rfl
    exact ULift.ext (hb0.trans hb0'.symm)

/-- Engelking 5.1.17. For a `T₁`-space, collectionwise normality is equivalent to the property that every
discrete family of closed sets has an open expansion whose members are pairwise disjoint. -/
theorem isCollectionwiseNormal_iff_exists_pairwise_disjoint_open_expansion
    {X : Type u} [TopologicalSpace X] [T1Space X] :
    IsCollectionwiseNormal X ↔
      ∀ (S : Type u) (F : S → Set X), (∀ s, IsClosed (F s)) → DiscreteFamily F →
        ∃ U : S → Set X, (∀ s, IsOpen (U s)) ∧ (∀ s, F s ⊆ U s) ∧
          ∀ s s' : S, s ≠ s' → U s ∩ U s' = ∅ := by
  unfold IsCollectionwiseNormal
  constructor
  · rintro ⟨-, h⟩ S F hF hd
    obtain ⟨V, hVo, hVF, hVd⟩ := h S F hF hd
    refine ⟨V, hVo, hVF, fun s s' hne => ?_⟩
    ext x
    simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
    intro hs hs'
    obtain ⟨W, hW, hsub⟩ := hVd x
    have h1 : s ∈ {s | (W ∩ V s).Nonempty} := ⟨x, hW.2, hs⟩
    have h2 : s' ∈ {s | (W ∩ V s).Nonempty} := ⟨x, hW.2, hs'⟩
    exact hne (hsub h1 h2)
  · intro h
    refine ⟨inferInstance, ?_⟩
    intro S F hF hd
    -- Any two disjoint closed sets can be separated by open sets, using the hypothesis
    -- on the two-element discrete family `{A, B}`.
    have sep : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
        ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V := by
      intro A B hA hB hAB
      obtain ⟨W, hWo, hWF, hWd⟩ := h (ULift.{u} Bool)
        (fun b => if b.down then A else B)
        (fun b => by show IsClosed (if b.down then A else B); split <;> assumption) (discrete_pair hA hB hAB)
      have hne : ULift.up.{u} true ≠ ULift.up.{u} false := by simp
      have h1 : A ⊆ W (ULift.up true) := by simpa using hWF (ULift.up true)
      have h2 : B ⊆ W (ULift.up false) := by simpa using hWF (ULift.up false)
      exact ⟨W (ULift.up true), W (ULift.up false), hWo _, hWo _, h1, h2,
        Set.disjoint_iff_inter_eq_empty.2 (hWd _ _ hne)⟩
    -- The union of the `F s` is closed, since the family is locally finite.
    have hA : IsClosed (⋃ s, F s) :=
      (locallyFiniteFamily_iff.1 hd.locallyFinite).isClosed_iUnion hF
    obtain ⟨U₀, hU₀o, hU₀F, hU₀d⟩ := h S F hF hd
    have hUnion : IsOpen (⋃ s, U₀ s) := isOpen_iUnion hU₀o
    have hdisj : Disjoint (⋃ s, F s) (⋃ s, U₀ s)ᶜ :=
      Set.disjoint_left.2 fun x hx hx' => by
        obtain ⟨s, hs⟩ := mem_iUnion.1 hx
        exact hx' (mem_iUnion.2 ⟨s, hU₀F s hs⟩)
    obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
      sep (⋃ s, F s) (⋃ s, U₀ s)ᶜ hA hUnion.isClosed_compl hdisj
    refine ⟨fun s => U₀ s ∩ U, fun s => (hU₀o s).inter hUo,
      fun s => Set.subset_inter (hU₀F s) (fun x hx => hAU (mem_iUnion.2 ⟨s, hx⟩)), ?_⟩
    intro x
    by_cases hx : x ∈ ⋃ s, U₀ s
    · obtain ⟨s0, hs0⟩ := mem_iUnion.1 hx
      refine ⟨U₀ s0, ⟨hU₀o s0, hs0⟩, ?_⟩
      have key : ∀ s, (U₀ s0 ∩ (U₀ s ∩ U)).Nonempty → s = s0 := by
        rintro s ⟨y, hy1, hy2⟩
        by_contra hne
        have hmem : y ∈ U₀ s0 ∩ U₀ s := ⟨hy1, hy2.1⟩
        rw [hU₀d s0 s (Ne.symm hne)] at hmem
        simp at hmem
      intro s hs s' hs'
      exact (key s hs).trans (key s' hs').symm
    · refine ⟨V, ⟨hVo, hBV hx⟩, ?_⟩
      intro s hs s' hs'
      obtain ⟨y, hy1, hy2⟩ := hs
      exact (Set.disjoint_left.1 hUV hy2.2 hy1).elim

end Engelking
