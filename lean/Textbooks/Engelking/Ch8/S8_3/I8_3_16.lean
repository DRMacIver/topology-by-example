import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_3.I8_3_14
import Engelking.Ch8.S8_3.I8_3_15
open Set Topology
namespace Engelking

universe u

/-- Auxiliary (Engelking 8.3.16): a uniform space `(X, 𝒰)` in which every family of closed sets with the finite
intersection property and arbitrarily small members has non-empty intersection (`IsCompleteUniform`) is complete in
Mathlib's sense: every Cauchy filter converges. The family used is the closures of the members of the filter. -/
private theorem completeSpace_of_isCompleteUniform {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    (hc : IsCompleteUniform U) : @CompleteSpace X hU.uniformSpace := by
  refine @CompleteSpace.mk X hU.uniformSpace ?_
  intro f hf
  have : f.NeBot := hf.1
  let 𝓕 : Set (Set X) := {F | ∃ t ∈ f, F = @closure X (topOfUniformity U hU) t}
  -- every closure of a member of `f` is closed in the uniform topology
  have hclosed : ∀ F ∈ 𝓕, IsUniformClosed U F := by
    rintro F ⟨t, _, rfl⟩
    exact (isUniformClosed_iff_isClosed hU).2 (@isClosed_closure X (topOfUniformity U hU) _)
  -- the closures of members of a filter have the finite intersection property
  have hch : ∀ i : 𝓕, ∃ t, t ∈ f ∧ (i : Set X) = @closure X (topOfUniformity U hU) t := fun i => by
    obtain ⟨t, ht, h⟩ := i.2
    exact ⟨t, ht, h⟩
  choose T hTf hTi using hch
  have hfip : FiniteIntersectionPropertySet 𝓕 := by
    refine ⟨⟨⟨@closure X (topOfUniformity U hU) univ, univ, Filter.univ_mem, rfl⟩⟩, fun S _ => ?_⟩
    have hfin : (⋂ i ∈ S, T i) ∈ f := (Filter.biInter_finset_mem S).2 fun i _ => hTf i
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hfin
    refine ⟨x, Set.mem_iInter₂.2 fun i hi => ?_⟩
    show x ∈ (i : Set X)
    rw [hTi i]
    have hsub : T i ⊆ @closure X (topOfUniformity U hU) (T i) := @subset_closure X (topOfUniformity U hU) (T i)
    exact hsub (Set.mem_iInter₂.1 hx i hi)
  -- the closures of members of a Cauchy filter contain arbitrarily small sets
  have hsmall : ContainsArbitrarilySmallSets U 𝓕 := by
    intro V hV
    have hVm : V ∈ @uniformity X hU.uniformSpace := by
      rw [hU.uniformity_eq]
      exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
    obtain ⟨Vc, hVcm, hVcC, hVcV⟩ := @mem_uniformity_isClosed X hU.uniformSpace V hVm
    obtain ⟨t, ht, htV⟩ := (Filter.mem_prod_self_iff).1 (hf.2 hVcm)
    refine ⟨@closure X (topOfUniformity U hU) t, ⟨t, ht, rfl⟩, ?_⟩
    show @closure X (topOfUniformity U hU) t ×ˢ @closure X (topOfUniformity U hU) t ⊆ V
    rw [← @closure_prod_eq X X (topOfUniformity U hU) (topOfUniformity U hU)]
    exact (@closure_minimal (X × X) (@instTopologicalSpaceProd X X (topOfUniformity U hU) (topOfUniformity U hU))
      (t ×ˢ t) Vc (fun p hp => htV hp) hVcC).trans hVcV
  obtain ⟨x, hx⟩ := hc 𝓕 hclosed hfip hsmall
  refine ⟨x, @le_nhds_of_cauchy_adhp X hU.uniformSpace f x hf ?_⟩
  refine (@clusterPt_iff_forall_mem_closure X hU.uniformSpace.toTopologicalSpace x f).2 fun s hs => ?_
  exact Set.mem_sInter.1 hx _ ⟨s, hs, rfl⟩

/-- Engelking 8.3.16. A uniform space `(X,𝒰)` is compact if and only if it is both totally bounded and complete. -/
theorem isCompactUniform_iff_isTotallyBoundedUniform_and_isCompleteUniform {X : Type u}
    (U : Set (Set (X × X))) (hU : IsUniformity U) :
    IsCompactUniform U ↔ IsTotallyBoundedUniform U ∧ IsCompleteUniform U := by
  constructor
  · intro hc
    exact ⟨isTotallyBoundedUniform_of_isCompactUniform U hU hc, isCompleteUniform_of_isCompactUniform U hU hc⟩
  · rintro ⟨htb, hcomp⟩
    rw [isCompactUniform_iff_compactSpace hU]
    have hC : @CompleteSpace X hU.uniformSpace := completeSpace_of_isCompleteUniform hU hcomp
    have htb' : @TotallyBounded X hU.uniformSpace univ := (isTotallyBoundedUniform_iff hU).1 htb
    have hK : @IsCompact X (topOfUniformity U hU) univ :=
      @TotallyBounded.isCompact_of_isClosed X hU.uniformSpace hC univ htb' (@isClosed_univ X hU.uniformSpace.toTopologicalSpace)
    exact (@isCompact_univ_iff X (topOfUniformity U hU)).1 hK

end Engelking
