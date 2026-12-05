import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_3.I3_3_23
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.3.D.product-k. If a non-empty Cartesian product of spaces is a k-space, then each
factor is a k-space. The product carries the Tychonoff (Mathlib `Pi`) topology, and the non-emptiness
hypothesis is `Nonempty (∀ s, X s)`. -/
theorem isKSpace_of_isKSpace_pi {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hne : Nonempty (∀ s, X s)) (hk : IsKSpace (∀ s, X s)) : ∀ s, IsKSpace (X s) := by
  classical
  intro s
  obtain ⟨a⟩ := hne
  -- The embedding of `X s` into the product through the point `a` shows that `X s` is Hausdorff,
  -- as Theorem 3.3.23 requires of its target.
  have hT2 : T2Space (∀ t, X t) := hk.1
  have hemb : Topology.IsEmbedding (fun y : X s => Function.update a s y) :=
    Function.LeftInverse.isEmbedding (f := fun x : ∀ t, X t => x s)
      (g := fun y : X s => Function.update a s y) (fun y => by simp) (continuous_apply s)
      (continuous_const.update s continuous_id)
  have : T2Space (X s) := hemb.t2Space
  -- The coordinate projection is a continuous open surjection (surjective because the product
  -- is non-empty), hence a quotient mapping onto `X s`. Theorem 3.3.23 then transfers k-ness.
  have hsurj : Function.Surjective (fun x : ∀ t, X t => x s) :=
    fun y => ⟨Function.update a s y, by simp⟩
  have hq : IsQuotientMapping (fun x : ∀ t, X t => x s) :=
    isQuotientMapping_iff.2
      ⟨continuous_apply s, (isOpenMap_eval s).isQuotientMap (continuous_apply s) hsurj⟩
  exact isKSpace_of_quotient_image_of_isKSpace hk (fun x : ∀ t, X t => x s) hq

end Engelking
