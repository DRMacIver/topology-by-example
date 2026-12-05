import Engelking.Glossary.Ch2
open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.4.D.product-relation-equals-E-of-product. For a family `E_s` of equivalence
relations on spaces `X_s`, the Cartesian product relation `∏ E_s` on `∏ X_s` (Mathlib's
`piSetoid`) coincides with the equivalence relation `E(∏ q_s)` of the product of the natural
mappings `q_s : X_s → X_s/E_s`. -/
theorem piSetoid_eq_ker_piNatural {S : Type v} {X : S → Type u} (E : ∀ s, Setoid (X s)) :
    @piSetoid S X E =
      Setoid.ker (fun x : (∀ s, X s) => fun s => (Quotient.mk (E s) (x s) : Quotient (E s))) := by
  -- Two points are related by the product relation iff they are coordinatewise related, and
  -- coordinatewise relatedness is exactly equality of the coordinate class images.
  ext x y
  exact ⟨fun h => funext fun s => Quotient.sound (h s),
    fun h s => Quotient.exact (congrFun h s)⟩

end Engelking
