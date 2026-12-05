import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_5.I2_5_4
import Engelking.Ch3.S3_11.I3_11_3
import Engelking.Ch3.S3_11.I3_11_5

open Set Topology

namespace Engelking

universe u v

/-- Engelking 3.11.7. An intersection of a nonempty family of realcompact subspaces of a
topological space is realcompact, with the subspace topology. The nonemptiness of the index
set is the degenerate-case hypothesis of D7: for an empty family the intersection is the
whole space, which need not be realcompact. -/
theorem isRealcompactSpace_iInter_of_isRealcompactSpace {X : Type u} [TopologicalSpace X] [T2Space X]
    {S : Type v} [Nonempty S] (A : S → Set X)
    (hA : ∀ s, IsRealcompactSpace ↥(A s)) :
    IsRealcompactSpace ↥(⋂ s, A s) := by
  classical
  -- Each point of the intersection lies in every member of the family.
  have hmemT : ∀ (x : ↥(⋂ s, A s)) (t : ↥(Set.range A)), x.1 ∈ t.1 := by
    rintro x ⟨B, s, rfl⟩
    exact Set.mem_iInter.1 x.2 s
  -- The family is re-indexed by its set of members, which lives in `Type u`.
  have hfam : ∀ t : ↥(Set.range A), IsRealcompactSpace ↥(t.1) := by
    rintro ⟨B, s, rfl⟩
    exact hA s
  by_cases hne : (⋂ s, A s).Nonempty
  · obtain ⟨x0, hx0⟩ := hne
    have hne' : ∀ t : ↥(Set.range A), Nonempty ↥(t.1) :=
      fun t => ⟨⟨x0, hmemT ⟨x0, hx0⟩ t⟩⟩
    -- the product of the members is realcompact
    have hprod : IsRealcompactSpace (∀ t : ↥(Set.range A), ↥(t.1)) :=
      (isRealcompactSpace_pi_iff (X := fun t : ↥(Set.range A) => ↥(t.1)) hne').2 hfam
    obtain ⟨m, f, hf, hfc⟩ :=
      (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).1 hprod
    have hfcl : IsClosedEmbedding f := ⟨hf, hfc⟩
    obtain ⟨s0⟩ := ‹Nonempty S›
    let t0 : ↥(Set.range A) := ⟨A s0, s0, rfl⟩
    -- the diagonal map of the intersection into the product
    let δ : ↥(⋂ s, A s) → (∀ t : ↥(Set.range A), ↥(t.1)) :=
      fun x t => ⟨x.1, hmemT x t⟩
    have hδc : Continuous δ :=
      continuous_pi fun t => Continuous.subtype_mk continuous_subtype_val (fun x => hmemT x t)
    -- the diagonal is an embedding, since its composite with one coordinate is an inclusion
    have hδe : IsEmbedding δ := by
      refine Topology.IsEmbedding.of_comp hδc (continuous_apply t0) ?_
      exact Topology.IsEmbedding.inclusion (fun x hx => hmemT ⟨x, hx⟩ t0)
    -- the diagonal has closed range, because the Hausdorff space `X` has closed diagonal
    have hδcl : IsClosed (Set.range δ) := by
      have hcoord : ∀ t t' : ↥(Set.range A),
          IsClosed {z : (∀ t : ↥(Set.range A), ↥(t.1)) | (z t).1 = (z t').1} :=
        fun t t' => isClosed_eq (f := fun z : (∀ t : ↥(Set.range A), ↥(t.1)) => (z t).1)
          (g := fun z => (z t').1)
          (continuous_subtype_val.comp (continuous_apply t))
          (continuous_subtype_val.comp (continuous_apply t'))
      have key : Set.range δ =
          ⋂ t : ↥(Set.range A), ⋂ t' : ↥(Set.range A),
            {z : (∀ t : ↥(Set.range A), ↥(t.1)) | (z t).1 = (z t').1} := by
        ext z
        simp only [Set.mem_range, Set.mem_iInter, Set.mem_ofPred_eq]
        constructor
        · rintro ⟨x, rfl⟩ t t'
          rfl
        · intro h
          have hx : (z t0).1 ∈ ⋂ s, A s := by
            refine Set.mem_iInter.2 fun s => ?_
            have e := h ⟨A s, s, rfl⟩ t0
            rw [← e]
            exact (z ⟨A s, s, rfl⟩).2
          refine ⟨⟨(z t0).1, hx⟩, ?_⟩
          funext t
          exact Subtype.ext (h t t0).symm
      rw [key]
      exact isClosed_iInter fun t => isClosed_iInter fun t' => hcoord t t'
    -- compose the closed embedding of the product with the diagonal
    refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).2
      ⟨m, f ∘ δ, hf.comp hδe, ?_⟩
    rw [Set.range_comp]
    exact hfcl.isClosedMap _ hδcl
  · -- the empty intersection embeds in the empty power `RealPower 0`
    have hempty : IsEmpty ↥(⋂ s, A s) := ⟨fun x => hne ⟨x.1, x.2⟩⟩
    refine (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).2
      ⟨0, fun x => isEmptyElim x, Topology.IsEmbedding.of_subsingleton _, ?_⟩
    rw [Set.range_eq_empty]
    exact isClosed_empty

end Engelking
