import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Splitting off the first factor of a dependent product over `Fin (k + 1)`, as a homeomorphism
onto `X 0` times the product of the remaining factors. -/
private def piSplitHead {k : ℕ} (X : Fin (k + 1) → Type u) [∀ i, TopologicalSpace (X i)] :
    ((i : Fin (k + 1)) → X i) ≃ₜ X 0 × ((i : Fin k) → X i.succ) where
  toFun x := (x 0, Fin.tail x)
  invFun q := Fin.cons (α := X) q.1 q.2
  left_inv x := Fin.cons_self_tail x
  right_inv q := by simp [Fin.cons_zero, Fin.tail_cons]
  continuous_toFun := (continuous_apply 0).prodMk (continuous_pi fun j => continuous_apply j.succ)
  continuous_invFun := by
    refine continuous_pi fun i => ?_
    induction i using Fin.cases with
    | zero => simp only [Fin.cons_zero]; exact continuous_fst
    | succ j => simp only [Fin.cons_succ]; exact (continuous_apply j).comp continuous_snd

/-- Engelking 3.2.D.finite-product. A finite Cartesian product of compact spaces is compact.
The book remarks that this can be proved directly, and that it also follows from Kuratowski's
theorem; only the conclusion is stated here. -/
theorem isCompactSpace_pi_fin {k : ℕ} {X : Fin k → Type u} [∀ i, TopologicalSpace (X i)]
    (hX : ∀ i, IsCompactSpace (X i)) :
    IsCompactSpace ((i : Fin k) → X i) := by
  have : ∀ i, T2Space (X i) := fun i => (isCompactSpace_iff.mp (hX i)).1
  have : ∀ i, CompactSpace (X i) := fun i => (isCompactSpace_iff.mp (hX i)).2
  exact isCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩

/-- Engelking 3.2.D.finite-product. For compact factors, the projection of a finite product
times an arbitrary space `Y` onto `Y` is a closed mapping. This is the key step of the book's
argument for the compactness of finite products. -/
theorem isClosedMapping_snd_pi {k : ℕ} {X : Fin k → Type u} [∀ i, TopologicalSpace (X i)]
    (hX : ∀ i, IsCompactSpace (X i)) {Y : Type u} [TopologicalSpace Y] :
    IsClosedMapping (fun p : ((i : Fin k) → X i) × Y => p.2) := by
  have : ∀ i, CompactSpace (X i) := fun i => (isCompactSpace_iff.mp (hX i)).2
  rw [isClosedMapping_iff]
  exact ⟨continuous_snd, isClosedMap_snd_of_compactSpace⟩

/-- Engelking 3.2.D.finite-product. Forgetting the first compact factor is a closed mapping:
for compact factors `X 0, …, X k`, the projection of `X 0 × ⋯ × X k × Y` onto
`X 1 × ⋯ × X k × Y` (the step `p_1` in the book's proof) is closed for every space `Y`.
The book's later steps `p_2, …, p_k` have the same form at smaller arity, so this statement
(quantified over every `k`) covers each of them; the book's chain is their composition. -/
theorem isClosedMapping_tail_pi {k : ℕ} {X : Fin (k + 1) → Type u}
    [∀ i, TopologicalSpace (X i)] (hX : ∀ i, IsCompactSpace (X i))
    {Y : Type u} [TopologicalSpace Y] :
    IsClosedMapping (fun p : ((i : Fin (k + 1)) → X i) × Y => (Fin.tail p.1, p.2)) := by
  have : CompactSpace (X 0) := (isCompactSpace_iff.mp (hX 0)).2
  let H' : (((i : Fin (k + 1)) → X i) × Y) ≃ₜ X 0 × (((i : Fin k) → X i.succ) × Y) :=
    ((piSplitHead X).prodCongr (Homeomorph.refl Y)).trans (Homeomorph.prodAssoc _ _ _)
  have hfun : (fun p : ((i : Fin (k + 1)) → X i) × Y => (Fin.tail p.1, p.2)) =
      (fun q : X 0 × (((i : Fin k) → X i.succ) × Y) => q.2) ∘ H' := by
    funext p
    rfl
  rw [hfun, isClosedMapping_iff]
  exact ⟨continuous_snd.comp H'.continuous, isClosedMap_snd_of_compactSpace.comp H'.isClosedMap⟩

end Engelking
