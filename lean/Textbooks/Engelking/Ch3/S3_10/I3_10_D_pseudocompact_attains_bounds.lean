import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.10.D.pseudocompact-attains-bounds. For a nonempty space `X`, the condition that every
continuous real-valued function on `X` is bounded is equivalent to the condition that every such
function attains its bounds, i.e. has a point where it is smallest and a point where it is largest.
The hypothesis `Nonempty X` is the obvious one (D7): for the empty space "attains its bounds" has no
content, and the equivalence would fail there. -/
theorem forall_continuous_isBoundedFunction_iff_forall_attainsBounds
    {X : Type u} [TopologicalSpace X] [Nonempty X] :
    (∀ f : X → ℝ, Continuous f → IsBoundedFunction f) ↔
      (∀ f : X → ℝ, Continuous f → ∃ a b : X, ∀ x : X, f b ≤ f x ∧ f x ≤ f a) := by
  constructor
  · intro h f hf
    -- Every continuous real function is bounded, so the glossary's maximum lemma applies to `f` and `-f`.
    have hbd : ∀ g : X → ℝ, Continuous g → BddAbove (Set.range g) := fun g hg =>
      (isBoundedFunction_iff.1 (h g hg)).1
    obtain ⟨a, ha⟩ := exists_max_of_bddAbove hbd hf
    obtain ⟨b, hb⟩ := exists_max_of_bddAbove hbd hf.neg
    refine ⟨a, b, fun x => ⟨?_, ha x⟩⟩
    have h1 : -f x ≤ -f b := hb x
    linarith
  · intro h f hf
    obtain ⟨a, b, hab⟩ := h f hf
    rw [isBoundedFunction_iff]
    constructor
    · exact ⟨f a, by rintro _ ⟨x, rfl⟩; exact (hab x).2⟩
    · exact ⟨f b, by rintro _ ⟨x, rfl⟩; exact (hab x).1⟩

end Engelking
