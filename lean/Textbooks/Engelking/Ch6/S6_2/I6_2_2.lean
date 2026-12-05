import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- The set where a continuous map to `I` is nonzero is functionally open. -/
private lemma isFunctionallyOpen_setOf_ne_zero {X : Type u} [TopologicalSpace X] (g : X → unitInterval)
    (hg : Continuous g) : IsFunctionallyOpen {x | g x ≠ 0} := by
  unfold IsFunctionallyOpen IsFunctionallyClosed
  refine ⟨g, hg, ?_⟩
  ext x
  simp

private lemma unitInterval_symm_ne_zero_iff (y : unitInterval) : unitInterval.symm y ≠ 0 ↔ y ≠ 1 := by
  constructor
  · intro h h'
    apply h
    rw [h']
    simp
  · intro h h'
    apply h
    have := congrArg unitInterval.symm h'
    simpa using this

/-- The two-element family `{f ≠ 0}`, `{f ≠ 1}` used in the argument. -/
private def sepCover {X : Type u} (f : X → unitInterval) : Fin 2 → Set X :=
  ![{x | f x ≠ 0}, {x | f x ≠ 1}]

private lemma sepCover_zero {X : Type u} (f : X → unitInterval) : sepCover f 0 = {x | f x ≠ 0} := rfl

private lemma sepCover_one {X : Type u} (f : X → unitInterval) : sepCover f 1 = {x | f x ≠ 1} := rfl

private lemma isFunctionallyOpenCover_sepCover {X : Type u} [TopologicalSpace X] {f : X → unitInterval}
    (hf : Continuous f) : IsFunctionallyOpenCover (sepCover f) := by
  unfold IsFunctionallyOpenCover IsCover
  refine ⟨eq_univ_of_forall fun x => mem_iUnion.2 ?_, fun s => ?_⟩
  · by_cases h : f x = 0
    · exact ⟨1, by rw [sepCover_one]; show f x ≠ 1; rw [h]; exact zero_ne_one⟩
    · exact ⟨0, by rw [sepCover_zero]; exact h⟩
  · fin_cases s
    · exact isFunctionallyOpen_setOf_ne_zero f hf
    · have h := isFunctionallyOpen_setOf_ne_zero (fun x => unitInterval.symm (f x))
        (unitInterval.continuous_symm.comp hf)
      simpa [sepCover_one, unitInterval_symm_ne_zero_iff] using h

/-- Engelking 6.2.2. In a strongly zero-dimensional space, any two completely separated sets
are separated by a clopen set: for completely separated `A` and `B` there is a clopen `U` with
`A ⊆ U` and `U` disjoint from `B`. -/
theorem exists_isClopen_between_of_completelySeparated {X : Type u} [TopologicalSpace X]
    (hX : IsStronglyZeroDimensional X) {A B : Set X} (hAB : CompletelySeparated A B) :
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ U ⊆ Bᶜ := by
  obtain ⟨f, hfc, hA0, hB1⟩ := hAB
  obtain ⟨-, -, hzd⟩ := hX
  obtain ⟨m, V, hVcov, hVref, hVdisj⟩ :=
    hzd 2 (sepCover f) (isFunctionallyOpenCover_sepCover hfc)
  obtain ⟨hVcov', hVopen⟩ := hVcov
  have hcov : ∀ x, ∃ j, x ∈ V j := fun x => mem_iUnion.1 (eq_univ_iff_forall.1 hVcov' x)
  have hVclopen : ∀ i, IsClopen (V i) := by
    intro i
    have hcompl : (V i)ᶜ = ⋃ j : {j : Fin m // j ≠ i}, V j.1 := by
      ext x
      rw [mem_compl_iff, mem_iUnion]
      constructor
      · intro hx
        obtain ⟨j, hj⟩ := hcov x
        have hji : j ≠ i := fun h => hx (h ▸ hj)
        exact ⟨⟨j, hji⟩, hj⟩
      · rintro ⟨⟨j, hji⟩, hj⟩ hx
        have hmem : x ∈ V j ∩ V i := ⟨hj, hx⟩
        rw [hVdisj j i hji] at hmem
        simp at hmem
    have hopen : IsOpen (V i)ᶜ := by
      rw [hcompl]
      exact isOpen_iUnion fun j => hVopen j.1
    unfold IsClopen
    exact ⟨isOpen_compl_iff.1 hopen, hVopen i⟩
  have hUclopen : IsClopen (⋃ i : {i : Fin m // (A ∩ V i).Nonempty}, V i.1) :=
    isClopen_iUnion_of_finite fun i => hVclopen i.1
  refine ⟨_, hUclopen, ?_, ?_⟩
  · intro x hx
    obtain ⟨j, hj⟩ := hcov x
    exact mem_iUnion.2 ⟨⟨j, ⟨x, hx, hj⟩⟩, hj⟩
  · intro x hx
    obtain ⟨⟨i, ⟨a, haA, haV⟩⟩, hxi⟩ := mem_iUnion.1 hx
    obtain ⟨k, hk⟩ := hVref i
    intro hxB
    fin_cases k
    · have h0 : f a ≠ 0 := hk haV
      exact h0 (hA0 a haA)
    · have h1 : f x ≠ 1 := hk hxi
      exact h1 (hB1 x hxB)

end Engelking
