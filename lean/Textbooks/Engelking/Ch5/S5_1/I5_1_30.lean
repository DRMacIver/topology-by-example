import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_1.I5_1_29
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.30. A sum of a family of spaces is paracompact exactly when every summand is paracompact. -/
theorem isParacompact_sigma_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)] :
    IsParacompact (Σ s, X s) ↔ ∀ s, IsParacompact (X s) := by
  -- Reduce both sides to Mathlib's `ParacompactSpace` together with the Hausdorff property.
  simp only [isParacompact_iff]
  constructor
  · rintro ⟨h2, hP⟩ s
    -- Each summand is a closed subspace of the sum (the image of a closed embedding), so the
    -- argument of 5.1.29 applies to it; we use the closed-embedding form of that fact directly.
    exact ⟨Topology.IsEmbedding.t2Space (Topology.IsClosedEmbedding.sigmaMk (i := s)).isEmbedding,
      Topology.IsClosedEmbedding.paracompactSpace (Topology.IsClosedEmbedding.sigmaMk (i := s))⟩
  · intro h
    have : ∀ s, T2Space (X s) := fun s => (h s).1
    refine ⟨inferInstance, ⟨fun α U hUo hUc => ?_⟩⟩
    -- For each summand, refine the open cover `{U_a ∩ X_s}` locally finitely.
    have key : ∀ s : S, ∃ (β : Type u) (t : β → Set (X s)), (∀ b, IsOpen (t b)) ∧
        (⋃ b, t b = univ) ∧ LocallyFinite t ∧ ∀ b, ∃ a, t b ⊆ Sigma.mk s ⁻¹' U a := by
      intro s
      refine (h s).2.locallyFinite_refinement α (fun a => Sigma.mk s ⁻¹' U a)
        (fun a => (hUo a).preimage continuous_sigmaMk) ?_
      refine eq_univ_of_forall fun y => ?_
      have hy : (⟨s, y⟩ : Σ s, X s) ∈ ⋃ a, U a := by rw [hUc]; trivial
      obtain ⟨a, ha⟩ := mem_iUnion.1 hy
      exact mem_iUnion.2 ⟨a, ha⟩
    choose β t hto htu htlf hts using key
    -- The glued refinement, indexed by pairs `⟨s, b⟩`.
    refine ⟨Σ s, β s, fun p => Sigma.mk p.1 '' t p.1 p.2, ?_, ?_, ?_, ?_⟩
    · -- Each piece is open: it is the image of an open set under an open embedding.
      intro p
      exact (Topology.IsOpenEmbedding.sigmaMk (i := p.1)).isOpenMap _ (hto p.1 p.2)
    · -- The pieces cover the sum, since the pieces `t s b` cover each summand.
      refine eq_univ_of_forall fun ⟨s, y⟩ => ?_
      have hy : y ∈ ⋃ b, t s b := by rw [htu s]; trivial
      obtain ⟨b, hb⟩ := mem_iUnion.1 hy
      exact mem_iUnion.2 ⟨⟨s, b⟩, ⟨y, hb, rfl⟩⟩
    · -- Local finiteness: near `⟨s, y⟩` only finitely many pieces from summand `s` meet a
      -- neighbourhood `W` of `y`, and pieces from other summands miss the open set `Sigma.mk s '' W`.
      rintro ⟨s, y⟩
      obtain ⟨W, hW, hWfin⟩ := htlf s y
      refine ⟨Sigma.mk s '' W, (Topology.IsOpenEmbedding.sigmaMk (i := s)).image_mem_nhds.2 hW, ?_⟩
      refine ((hWfin.image (fun b : β s => (⟨s, b⟩ : Σ s, β s)))).subset ?_
      rintro ⟨s', b⟩ ⟨z, ⟨y', hy', rfl⟩, ⟨w, hw, hwz⟩⟩
      obtain ⟨rfl, hHEq⟩ := Sigma.mk.inj_iff.mp hwz
      obtain rfl := eq_of_heq hHEq
      exact ⟨b, ⟨w, hy', hw⟩, rfl⟩
    · -- Each piece lies in a member of the original cover, by the choice made for its summand.
      rintro ⟨s, b⟩
      obtain ⟨a, ha⟩ := hts s b
      refine ⟨a, ?_⟩
      rintro _ ⟨y, hy, rfl⟩
      exact ha hy

end Engelking
