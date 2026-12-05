import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_4.I8_4_11
import Engelking.Ch8.S8_4.I8_4_12
open Set Topology
namespace Engelking

universe u

/-- The closure operator (4) of the proximity `δ(K)` is the closure in `X`: `x` is in the closure of `A` for `δ(K)`
iff `c x` lies in the closure of `c(A)` in `cX`, and since `c` is an embedding this is the same as `x ∈ closure A`. -/
private lemma proxClosure_proxOfCompactification_eq {X : Type u} [TopologicalSpace X] (K : Compactification X)
    (A : Set X) : proxClosure (proxOfCompactification K) A = closure A := by
  ext x
  show (closure (K.c '' {x}) ∩ closure (K.c '' A)).Nonempty ↔ x ∈ closure A
  rw [Set.image_singleton, (isClosed_singleton (x := K.c x)).closure_eq,
    K.isEmbedding.closure_eq_preimage_closure_image A]
  constructor
  · rintro ⟨z, hz1, hz2⟩
    rw [Set.mem_singleton_iff] at hz1
    subst hz1
    exact hz2
  · intro h
    exact ⟨K.c x, Set.mem_singleton _, h⟩

/-- Engelking 8.4.13. For a compactification `K` of a Tychonoff space `X`, the relation `δ(K)` (the proximity of
a compactification, 8.4.11) is a proximity on the space `X`. -/
theorem proxOfCompactification_isProximityOnSpace {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (K : Compactification X) : IsProximityOnSpace X (proxOfCompactification K) := by
  have _ := hX
  refine ⟨isProximity_proxOfCompactification hX K, fun G => ?_⟩
  rw [isOpen_proxTopology_iff, proxClosure_proxOfCompactification_eq, closure_eq_iff_isClosed, isClosed_compl_iff]

/-- Engelking 8.4.13. For compactifications `K₁`, `K₂` of a Tychonoff space `X`, the proximities `δ(K₁)` and `δ(K₂)`
coincide exactly when the compactifications are equivalent. Thus the assignment `K ↦ δ(K)` identifies equivalent
compactifications and separates inequivalent ones (injectivity of the correspondence). -/
theorem proxOfCompactification_eq_iff_compactificationEquiv' {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (K₁ K₂ : Compactification X) :
    proxOfCompactification K₁ = proxOfCompactification K₂ ↔ CompactificationEquiv K₁ K₂ := by
  exact proxOfCompactification_eq_iff_compactificationEquiv hX K₁ K₂

/-- Engelking 8.4.13. Every proximity `δ` on a Tychonoff space `X` which induces the topology of `X` is of the form
`δ(K)` for some compactification `K` of `X` (surjectivity of the correspondence). -/
theorem exists_compactification_proxOfCompactification_eq' {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (δ : Set X → Set X → Prop) (hδ : IsProximityOnSpace X δ) :
    ∃ K : Compactification X, proxOfCompactification K = δ := by
  exact exists_compactification_proxOfCompactification_eq hX δ hδ

end Engelking
