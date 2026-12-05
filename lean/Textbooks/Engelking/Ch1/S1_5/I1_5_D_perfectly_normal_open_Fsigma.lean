import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.perfectly-normal-open-Fsigma. For a normal space `X`, being perfectly normal
is equivalent to every open subset of `X` being an `F_σ`-set. -/
theorem isPerfectlyNormal_iff_forall_isOpen_isFsigma (X : Type u) [TopologicalSpace X]
    (hX : IsNormalSpace X) :
    IsPerfectlyNormal X ↔ ∀ U : Set X, IsOpen U → IsFsigma U := by
  -- A set is `F_σ` exactly when its complement is `G_δ`, so "closed sets are `G_δ`" and
  -- "open sets are `F_σ`" are the same condition, related by complementation.
  constructor
  · intro h U hU
    exact isFsigma_iff_isGδ_compl.2 ((h.2) Uᶜ hU.isClosed_compl)
  · intro h
    refine ⟨hX, fun F hF => ?_⟩
    exact isGδ_iff_isFsigma_compl.2 (h Fᶜ hF.isOpen_compl)
