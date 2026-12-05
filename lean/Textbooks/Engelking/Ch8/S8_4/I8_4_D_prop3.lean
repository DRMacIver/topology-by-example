import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.prop3. For a proximity `δ` on `X`, the empty set is remote from every subset `A` of `X`. -/
theorem not_prox_empty_of_isProximity {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) :
    ∀ A : Set X, ¬ δ ∅ A := by
  -- If `∅ δ A`, monotonicity (1) gives `∅ δ X`, contradicting (P4); this is the glossary lemma.
  intro A
  exact hδ.empty_remote_left A

end Engelking
