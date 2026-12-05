import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.perfectly-normal-discrete-countable. Every discrete space `D(m)` (here, any
type carrying the discrete topology `⊥`) is perfectly normal. -/
theorem discreteSpace_isPerfectlyNormal (X : Type u) : @IsPerfectlyNormal X ⊥ := by
  -- Every set is open for the discrete topology, so every set is clopen; this gives `T₁`,
  -- normality (take `U = A`, `V = B`) and `G_δ`-ness of closed sets (they are open).
  let _ : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  refine ⟨⟨inferInstance, fun A B _ _ hAB => ⟨A, B, isOpen_discrete A, isOpen_discrete B,
    subset_rfl, subset_rfl, hAB⟩⟩, fun F _ => (isOpen_discrete F).isGδ⟩

/-- Engelking 1.5.D.perfectly-normal-discrete-countable. Every countable normal space is perfectly
normal. -/
theorem countable_normal_isPerfectlyNormal (X : Type u) [TopologicalSpace X] [Countable X]
    (hX : IsNormalSpace X) : IsPerfectlyNormal X := by
  -- In a countable `T₁` space every subset `S` is a countable set, so `Sᶜ` is `G_δ`; applied to
  -- the complement of a closed set this makes every closed set `G_δ`.
  have : T1Space X := hX.1
  refine ⟨hX, fun F _ => ?_⟩
  have h := (Set.to_countable Fᶜ).isGδ_compl
  rwa [compl_compl] at h

end Engelking
