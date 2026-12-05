import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_1

open Set Topology

namespace Engelking

universe u v

/-- Any finite set of indices in a directed preorder has a common upper bound. -/
private theorem exists_upper_bound_finset {ι : Type v} [Preorder ι] [Nonempty ι]
    (hd : ∀ a b : ι, ∃ c, a ≤ c ∧ b ≤ c) (I : Finset ι) : ∃ M, ∀ i ∈ I, i ≤ M := by
  classical
  refine Finset.induction_on I ?_ ?_
  · obtain ⟨a⟩ := ‹Nonempty ι›
    exact ⟨a, fun i hi => by simp at hi⟩
  · intro a J _ ih
    obtain ⟨M, hM⟩ := ih
    obtain ⟨c, ha, hc⟩ := hd a M
    refine ⟨c, fun i hi => ?_⟩
    rcases Finset.mem_insert.1 hi with rfl | hi
    · exact ha
    · exact le_trans (hM i hi) hc

/-- Engelking 2.5.5. For an inverse system over a nonempty directed set, the preimages under the
projections `π_σ` of open sets `U_σ ⊆ X_σ`, where `σ` ranges over a cofinal subset `Σ'`, form a base
of the limit. The index set is assumed nonempty, as the book's argument implicitly requires
(for an empty index set the limit is a point and the family is empty). -/
theorem isBase_limit_preimage_projections_of_cofinal {Idx : Type v} [Preorder Idx] [Nonempty Idx]
    {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (Cof : Set Idx)
    (hcof : ∀ σ : Idx, ∃ τ ∈ Cof, σ ≤ τ) :
    IsBase {W : Set S.Limit | ∃ σ ∈ Cof, ∃ U : Set (X σ), IsOpen U ∧ W = S.limProj σ ⁻¹' U} := by
  classical
  rw [isBase_iff_forall_isNbhd]
  refine ⟨?_, ?_⟩
  · rintro _ ⟨σ, -, U, hU, rfl⟩
    exact (S.continuous_limProj σ).isOpen_preimage U hU
  · intro x V hxV
    obtain ⟨hVo, hxV⟩ := hxV
    -- Write the neighbourhood as the preimage of an open set of the product.
    obtain ⟨V', hV'o, hV'eq⟩ := isOpen_induced_iff.1 hVo
    subst hV'eq
    -- Finitely many coordinates of `x` that a basic product neighbourhood constrains.
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hV'o x.1 hxV
    obtain ⟨M, hM⟩ := exists_upper_bound_finset S.directed I
    obtain ⟨τ, hτCof, hMτ⟩ := hcof M
    have hIτ : ∀ i ∈ I, i ≤ τ := fun i hi => le_trans (hM i hi) hMτ
    refine ⟨S.limProj τ ⁻¹' (⋂ i ∈ I, S.bond τ i ⁻¹' u i),
      ⟨τ, hτCof, _, ?_, rfl⟩, ?_, ?_⟩
    · exact isOpen_biInter_finset fun i hi =>
        (S.continuous_bond τ i (hIτ i hi)).isOpen_preimage _ (hu i hi).1
    · show x.1 τ ∈ ⋂ i ∈ I, S.bond τ i ⁻¹' u i
      refine Set.mem_iInter₂.2 fun i hi => ?_
      show S.bond τ i (x.1 τ) ∈ u i
      rw [x.2 τ i (hIτ i hi)]
      exact (hu i hi).2
    · rintro y hy
      have hy' : y.1 τ ∈ ⋂ i ∈ I, S.bond τ i ⁻¹' u i := hy
      show y.1 ∈ V'
      refine hsub ?_
      rw [Set.mem_pi]
      intro i hi
      have h1 : y.1 τ ∈ S.bond τ i ⁻¹' u i := Set.mem_iInter₂.1 hy' i hi
      have h2 : S.bond τ i (y.1 τ) = y.1 i := y.2 τ i (hIτ i hi)
      rw [← h2]
      exact h1

/-- Engelking 2.5.5 (second part). Fix a base `B σ` of each space `X_σ`. Then the preimages
`π_σ⁻¹(U_σ)` with `σ` in the cofinal subset `Σ'` and `U_σ ∈ B σ` form a base of the limit.
The nonemptiness of the index set is assumed as in the first part. -/
theorem isBase_limit_preimage_projections_of_bases {Idx : Type v} [Preorder Idx] [Nonempty Idx]
    {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (Cof : Set Idx)
    (hcof : ∀ σ : Idx, ∃ τ ∈ Cof, σ ≤ τ) (B : ∀ σ : Idx, Set (Set (X σ)))
    (hB : ∀ σ : Idx, IsBase (B σ)) :
    IsBase {W : Set S.Limit | ∃ σ ∈ Cof, ∃ U ∈ B σ, W = S.limProj σ ⁻¹' U} := by
  rw [isBase_iff_forall_isNbhd]
  refine ⟨?_, ?_⟩
  · rintro _ ⟨σ, -, U, hU, rfl⟩
    exact (S.continuous_limProj σ).isOpen_preimage U ((hB σ).1 U hU)
  · intro x V hxV
    -- Use the first part to get a basic set inside `V`, then shrink its factor to a member of `B σ`.
    obtain ⟨W, ⟨σ, hσ, U, hU, rfl⟩, hxW, hWV⟩ :=
      (isBase_iff_forall_isNbhd.1 (isBase_limit_preimage_projections_of_cofinal S Cof hcof)).2 x V hxV
    obtain ⟨b, hbB, hxb, hbU⟩ := (isBase_iff_forall_isNbhd.1 (hB σ)).2 (x.1 σ) U ⟨hU, hxW⟩
    exact ⟨S.limProj σ ⁻¹' b, ⟨σ, hσ, b, hbB, rfl⟩, hxb, fun y hy => hWV (hbU hy)⟩

end Engelking
