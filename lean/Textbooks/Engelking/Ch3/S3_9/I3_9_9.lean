import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_9.I3_9_6
import Engelking.Ch3.S3_9.I3_9_8
open Set Topology
namespace Engelking

universe u

/-- Čech-completeness is invariant under homeomorphisms: the remainder of a compactification of `Y` is the
remainder of the composite compactification `c ∘ h` of `X`, since the two images coincide. -/
private lemma isCechComplete_of_homeomorph {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (h : X ≃ₜ Y) (hX : IsCechComplete X) : IsCechComplete Y := by
  have hT : IsTychonoff X := hX.isTychonoff
  have : T35Space X := isTychonoff_iff_t35Space.1 hT
  refine ⟨isTychonoff_iff_t35Space.2 h.symm.isEmbedding.t35Space, fun K => ?_⟩
  have hr : Set.range (K.c ∘ h) = Set.range K.c := by
    rw [Set.range_comp, h.surjective.range_eq, Set.image_univ]
  let K' : Compactification X :=
    { Y := K.Y
      c := K.c ∘ h
      isEmbedding := K.isEmbedding.comp h.isEmbedding
      dense := by
        unfold DenseRange
        rw [hr]
        exact K.dense }
  have hF := hX.2 K'
  have hrem : K'.remainder = K.remainder := by
    show (Set.range (K.c ∘ h))ᶜ = (Set.range K.c)ᶜ
    rw [hr]
  rw [hrem] at hF
  exact hF

/-- A closed subset of a product: the set of threads of an inverse sequence is closed in the product. -/
private lemma isClosed_threads {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)]
    (hX : ∀ i, IsCechComplete (X i)) (S : InverseSequence X) :
    IsClosed {x : ∀ i, X i | S.IsThread x} := by
  have hT2 : ∀ i, T2Space (X i) := fun i => by
    have := isTychonoff_iff_t35Space.1 (hX i).isTychonoff
    infer_instance
  have heq : {x : ∀ i, X i | S.IsThread x} =
      ⋂ σ, ⋂ ρ, ⋂ (_ : ρ ≤ σ), {x : ∀ i, X i | S.bond σ ρ (x σ) = x ρ} := by
    ext x
    simp only [Set.mem_ofPred_eq, mem_iInter, InverseSystem.IsThread]
  rw [heq]
  refine isClosed_iInter fun σ => isClosed_iInter fun ρ => isClosed_iInter fun (h : ρ ≤ σ) => ?_
  exact isClosed_eq ((S.continuous_bond σ ρ h).comp (continuous_apply σ)) (continuous_apply ρ)

/-- Engelking 3.9.9. The limit of an inverse sequence of Čech-complete spaces is Čech-complete.
The sequence is `S : InverseSequence X` (indexed by the positive integers), and its limit `S.Limit`
carries the subspace topology of the product (S2_5). -/
theorem isCechComplete_limit_of_inverseSequence {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)]
    (S : InverseSequence X) (hX : ∀ i, IsCechComplete (X i)) :
    IsCechComplete S.Limit := by
  -- The product over the positive integers is Čech-complete, by 3.9.8 after reindexing by `ℕ`.
  have hP : IsCechComplete (∀ i, X i) :=
    isCechComplete_of_homeomorph (Homeomorph.piCongrLeft Equiv.pnatEquivNat.symm)
      (isCechComplete_pi_of_countable (fun n => hX _))
  -- The limit is a closed subspace of this product (3.9.6).
  exact isCechComplete_of_isClosed hP (isClosed_threads hX S)

end Engelking
