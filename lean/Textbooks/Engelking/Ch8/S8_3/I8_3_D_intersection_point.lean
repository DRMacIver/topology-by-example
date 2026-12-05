import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.3.D.intersection-point. If a family of subsets of a uniform space contains arbitrarily small sets,
then the intersection of the family has at most one point. This follows from the separation axiom (U4). -/
theorem subsingleton_sInter_of_containsArbitrarilySmallSets {X : Type u} {U : Set (Set (X × X))}
    (hU : IsUniformity U) (𝓕 : Set (Set X)) (hsmall : ContainsArbitrarilySmallSets U 𝓕) :
    (⋂₀ 𝓕).Subsingleton := by
  intro x hx y hy
  -- Every entourage of `U` contains `F × F` for some `F ∈ 𝓕`, and `x, y` lie in every such `F`,
  -- so `(x, y)` lies in every entourage; by (U4) this forces `x = y`.
  have hpair : (x, y) ∈ ⋂₀ U := by
    intro V hV
    obtain ⟨F, hF, hFV⟩ := hsmall V hV
    exact hFV (Set.mk_mem_prod (Set.mem_sInter.mp hx F hF) (Set.mem_sInter.mp hy F hF))
  rw [hU.sInter_eq] at hpair
  exact hpair

end Engelking
