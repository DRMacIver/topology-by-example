import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_2

open Set Topology

namespace Engelking

/-- Engelking 2.3.D.product-embeddings. The Cartesian product of a family of homeomorphic
embeddings (Mathlib's `Topology.IsEmbedding`) is a homeomorphic embedding of the product spaces. -/
theorem isEmbedding_productMap {S : Type*} {X Y : S → Type*}
    [∀ s, TopologicalSpace (X s)] [∀ s, TopologicalSpace (Y s)]
    (f : ∀ s, X s → Y s) (hf : ∀ s, Topology.IsEmbedding (f s)) :
    Topology.IsEmbedding (productMap f) :=
  -- `productMap f` is definitionally `Pi.map f`, the product of the embeddings.
  Topology.IsEmbedding.piMap hf

/-- Engelking 2.3.D.product-embeddings. If the Cartesian product of a family of mappings is a
homeomorphic embedding and every factor space is nonempty, then each factor mapping is a
homeomorphic embedding. -/
theorem isEmbedding_of_isEmbedding_productMap {S : Type*} {X Y : S → Type*}
    [∀ s, TopologicalSpace (X s)] [∀ s, TopologicalSpace (Y s)]
    (f : ∀ s, X s → Y s) (hne : ∀ s, Nonempty (X s))
    (hf : Topology.IsEmbedding (productMap f)) :
    ∀ s, Topology.IsEmbedding (f s) := by
  classical
  intro s
  -- Fix a base point `x0` in every factor. Inserting a point `x` into coordinate `s` gives a
  -- section `g` of the evaluation at `s`, and `H y` inserts `y` into the coordinate `s` of
  -- the product image of `x0`. Then `H ∘ f s` equals `productMap f ∘ g`, which is an embedding.
  let x0 : ∀ t, X t := fun t => (hne t).some
  let g : X s → ∀ t, X t := fun x => Function.update x0 s x
  let H : Y s → ∀ t, Y t := fun y => Function.update (productMap f x0) s y
  have hgc : Continuous g :=
    (continuous_const : Continuous fun _ : X s => x0).update s continuous_id
  have hg : Topology.IsEmbedding g :=
    Topology.IsEmbedding.of_leftInverse (f := fun v : ∀ t, X t => v s) (g := g)
      (fun x => by simp [g]) (continuous_apply s) hgc
  have hH : Continuous H :=
    (continuous_const : Continuous fun _ : Y s => productMap f x0).update s continuous_id
  have hkey : ∀ x : X s, productMap f (g x) = H (f s x) := by
    intro x
    funext t
    by_cases h : t = s
    · subst h; simp [g, H, productMap]
    · simp [g, H, productMap, Function.update_of_ne h]
  have hcomp : Topology.IsEmbedding (H ∘ f s) := by
    have : H ∘ f s = productMap f ∘ g := funext fun x => (hkey x).symm
    rw [this]
    exact hf.comp hg
  have hfs : Continuous (f s) := by
    have : f s = fun x => productMap f (g x) s := funext fun x => by simp [g, productMap]
    rw [this]
    exact (continuous_apply s).comp (hf.continuous.comp hg.continuous)
  exact Topology.IsEmbedding.of_comp hfs hH hcomp

end Engelking
