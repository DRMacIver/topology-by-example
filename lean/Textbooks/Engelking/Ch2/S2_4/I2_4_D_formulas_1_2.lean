import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u v

/-! Helper facts about the adjunction maps `j = adjunctionJ` and `k = adjunctionK`. Two points of
`X ⊔ Y` are identified exactly when they have the same image under `adjunctionMap`. -/

section AdjunctionHelpers

variable {X : Type u} {Y : Type v} [TopologicalSpace Y] {M : Set X} {f : M → Y}

/-- `j x = k y` exactly when `x ∈ M` and `f x = y`. -/
private theorem adjJ_eq_adjK_iff {x : X} {y : Y} :
    adjunctionJ M f x = adjunctionK M f y ↔ ∃ h : x ∈ M, f ⟨x, h⟩ = y := by
  unfold adjunctionJ adjunctionK
  rw [Quotient.eq]
  show adjunctionMap M f (Sum.inl x) = adjunctionMap M f (Sum.inr y) ↔ _
  by_cases hx : x ∈ M <;> simp [adjunctionMap, hx]

/-- `k y = k z` exactly when `y = z`. -/
private theorem adjK_eq_adjK_iff {y z : Y} :
    adjunctionK M f y = adjunctionK M f z ↔ y = z := by
  unfold adjunctionK
  rw [Quotient.eq]
  show adjunctionMap M f (Sum.inr y) = adjunctionMap M f (Sum.inr z) ↔ _
  simp [adjunctionMap]

/-- `j x = j a` exactly when `x = a`, or both lie in `M` and have the same image under `f`. -/
private theorem adjJ_eq_adjJ_iff {x a : X} :
    adjunctionJ M f x = adjunctionJ M f a ↔
      x = a ∨ ∃ hx : x ∈ M, ∃ ha : a ∈ M, f ⟨x, hx⟩ = f ⟨a, ha⟩ := by
  unfold adjunctionJ
  rw [Quotient.eq]
  show adjunctionMap M f (Sum.inl x) = adjunctionMap M f (Sum.inl a) ↔ _
  by_cases hx : x ∈ M <;> by_cases ha : a ∈ M
  · simp only [adjunctionMap, dite_eq_left_of_eq_true (eq_true hx), dite_eq_left_of_eq_true (eq_true ha), Sum.inr.injEq]
    constructor
    · intro h
      exact Or.inr ⟨hx, ha, h⟩
    · rintro (rfl | ⟨_, _, h⟩)
      · rfl
      · exact h
  · simp only [adjunctionMap, dite_eq_left_of_eq_true (eq_true hx), dite_eq_right_of_eq_false (eq_false ha)]
    constructor
    · intro h
      cases h
    · rintro (rfl | ⟨_, ha', _⟩)
      · exact absurd hx ha
      · exact absurd ha' ha
  · simp only [adjunctionMap, dite_eq_right_of_eq_false (eq_false hx), dite_eq_left_of_eq_true (eq_true ha)]
    constructor
    · intro h
      cases h
    · rintro (rfl | ⟨hx', _, _⟩)
      · exact absurd ha hx
      · exact absurd hx' hx
  · simp only [adjunctionMap, dite_eq_right_of_eq_false (eq_false hx), dite_eq_right_of_eq_false (eq_false ha), Sum.inl.injEq]
    constructor
    · intro h
      exact Or.inl h
    · rintro (h | ⟨hx', _, _⟩)
      · exact h
      · exact absurd hx' hx

end AdjunctionHelpers

/-- Engelking 2.4.D.formulas-1-2. For `B ⊆ Y`, the preimage under the map `j` into the adjunction
space of the image `k(B)` is the set of points of `M` whose image under `f` lies in `B`, viewed as a
subset of `X`. -/
theorem adjunctionJ_preimage_adjunctionK_image {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] {M : Set X} (hM : IsClosed M) (f : M → Y) (hf : Continuous f)
    (B : Set Y) :
    adjunctionJ M f ⁻¹' (adjunctionK M f '' B) = Subtype.val '' (f ⁻¹' B) := by
  -- closedness of `M` and continuity of `f` are not needed for these formulas
  have _ := hM
  have _ := hf
  ext x
  simp only [Set.mem_preimage, Set.mem_image]
  constructor
  · rintro ⟨y, hy, hxy⟩
    obtain ⟨h, hfy⟩ := adjJ_eq_adjK_iff.1 hxy.symm
    exact ⟨⟨x, h⟩, by rw [hfy]; exact hy, rfl⟩
  · rintro ⟨⟨a, h⟩, ha, rfl⟩
    exact ⟨f ⟨a, h⟩, ha, adjJ_eq_adjK_iff.2 ⟨h, rfl⟩ |>.symm⟩

/-- Engelking 2.4.D.formulas-1-2. For `B ⊆ Y`, the preimage under `k` of the image `k(B)` is `B`
itself. -/
theorem adjunctionK_preimage_adjunctionK_image {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] {M : Set X} (hM : IsClosed M) (f : M → Y) (hf : Continuous f)
    (B : Set Y) :
    adjunctionK M f ⁻¹' (adjunctionK M f '' B) = B := by
  -- closedness of `M` and continuity of `f` are not needed for these formulas
  have _ := hM
  have _ := hf
  ext z
  simp only [Set.mem_preimage, Set.mem_image]
  constructor
  · rintro ⟨y, hy, hzy⟩
    obtain rfl := adjK_eq_adjK_iff.1 hzy
    exact hy
  · intro hz
    exact ⟨z, hz, rfl⟩

/-- Engelking 2.4.D.formulas-1-2. For `A ⊆ X`, the preimage under `j` of the image `j(A)` is `A`
together with the points of `M` that `f` sends into `f(A ∩ M)`. -/
theorem adjunctionJ_preimage_adjunctionJ_image {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] {M : Set X} (hM : IsClosed M) (f : M → Y) (hf : Continuous f)
    (A : Set X) :
    adjunctionJ M f ⁻¹' (adjunctionJ M f '' A) =
      A ∪ Subtype.val '' (f ⁻¹' (f '' (Subtype.val ⁻¹' A))) := by
  -- closedness of `M` and continuity of `f` are not needed for these formulas
  have _ := hM
  have _ := hf
  ext x
  simp only [Set.mem_preimage, Set.mem_image, Set.mem_union]
  constructor
  · rintro ⟨a, ha, hax⟩
    rcases adjJ_eq_adjJ_iff.1 hax.symm with h | ⟨hx, ha', hfa⟩
    · subst h
      exact Or.inl ha
    · right
      exact ⟨⟨x, hx⟩, ⟨⟨a, ha'⟩, ha, hfa.symm⟩, rfl⟩
  · rintro (hx | ⟨⟨a, ha⟩, ⟨⟨b, hb⟩, hbA, hfb⟩, rfl⟩)
    · exact ⟨x, hx, rfl⟩
    · exact ⟨b, hbA, adjJ_eq_adjJ_iff.2 (Or.inr ⟨hb, ha, hfb⟩)⟩

/-- Engelking 2.4.D.formulas-1-2. For `A ⊆ X`, the preimage under `k` of the image `j(A)` is the
image `f(A ∩ M)` of the part of `A` lying in `M`. -/
theorem adjunctionK_preimage_adjunctionJ_image {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] {M : Set X} (hM : IsClosed M) (f : M → Y) (hf : Continuous f)
    (A : Set X) :
    adjunctionK M f ⁻¹' (adjunctionJ M f '' A) = f '' (Subtype.val ⁻¹' A) := by
  -- closedness of `M` and continuity of `f` are not needed for these formulas
  have _ := hM
  have _ := hf
  ext y
  simp only [Set.mem_preimage, Set.mem_image]
  constructor
  · rintro ⟨a, ha, hay⟩
    obtain ⟨h, hfy⟩ := adjJ_eq_adjK_iff.1 hay
    exact ⟨⟨a, h⟩, ha, hfy⟩
  · rintro ⟨⟨a, h⟩, ha, rfl⟩
    exact ⟨a, ha, adjJ_eq_adjK_iff.2 ⟨h, rfl⟩⟩

end Engelking
