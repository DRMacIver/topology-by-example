import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.1 (auxiliary). The family of sets `G` such that every point of `G` has a
`𝒰`-ball `B(x, V)` inside `G`, for some `V ∈ 𝒰`; this is the family `𝒪` of Theorem 8.1.1. -/
-- LOCAL DEF
def uniformOpens {X : Type u} (U : Set (Set (X × X))) : Set (Set X) :=
  {G : Set X | ∀ x ∈ G, ∃ V ∈ U, ballOf x V ⊆ G}

/-- Engelking 8.1.1, first part. For every uniformity `𝒰` on a set `X`, the family `𝒪` of sets `G`
such that each point of `G` has a `𝒰`-ball inside `G` satisfies the axioms (O1)-(O3), i.e. it is
the family of open sets of a topology on `X`. -/
theorem isTopologyFamily_uniformOpens {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U) :
    IsTopologyFamily (uniformOpens U) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- the empty set has no points, so the condition is vacuous
    intro x hx
    exact False.elim hx
  · -- every point of `X` has the ball `B(x, V)` inside `X` for any `V ∈ 𝒰`
    intro x _
    obtain ⟨V, hV⟩ := hU.nonempty
    exact ⟨V, hV, subset_univ _⟩
  · -- (O2): intersect the two balls, using (U2) for `V₁ ∩ V₂`
    intro G₁ h₁ G₂ h₂ x hx
    obtain ⟨V₁, hV₁, hG₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hG₂⟩ := h₂ x hx.2
    exact ⟨V₁ ∩ V₂, hU.inter V₁ hV₁ V₂ hV₂, fun y hy =>
      ⟨hG₁ (mem_ballOf.2 (mem_ballOf.1 hy).1), hG₂ (mem_ballOf.2 (mem_ballOf.1 hy).2)⟩⟩
  · -- (O3): a point of a union lies in some member, and that member has the ball
    intro A hA x hx
    obtain ⟨G, hG, hxG⟩ := hx
    obtain ⟨V, hV, hGV⟩ := hA hG x hxG
    exact ⟨V, hV, hGV.trans (subset_sUnion_of_mem hG)⟩

/-- Engelking 8.1.1, second part. For every uniformity `𝒰` on a set `X`, the topological space
`(X, 𝒪)` determined by the family `𝒪` above is a `T₁`-space. -/
theorem uniformOpens_t1Space {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U) :
    @T1Space X (TopologicalSpace.generateFrom (uniformOpens U)) := by
  let _ : TopologicalSpace X := TopologicalSpace.generateFrom (uniformOpens U)
  refine ⟨fun x => ?_⟩
  -- it suffices that `X \ {x}` is open
  rw [← isOpen_compl_iff]
  refine (isTopologyFamily_uniformOpens U hU).isOpen_generateFrom_iff.2 ?_
  intro y hy
  have hyx : y ≠ x := fun h => hy (mem_singleton_iff.2 h)
  -- by (U4), some `V ∈ 𝒰` misses the pair `(y, x)`
  have hnot : (y, x) ∉ ⋂₀ U := by
    rw [hU.sInter_eq]
    exact fun h => hyx h
  rw [mem_sInter] at hnot
  push Not at hnot
  obtain ⟨V, hV, hn⟩ := hnot
  refine ⟨V, hV, fun z hz hzx => hn ?_⟩
  rw [mem_singleton_iff.1 hzx] at hz
  exact hz

end Engelking
