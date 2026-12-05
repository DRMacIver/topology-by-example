import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.2.D.subspace-topology. Let `𝒰` be a uniformity on `X` whose induced topology is
the given topology of `X`. Then the uniformity `𝒰_M` on a subset `M` induces the subspace topology
of `M`. -/
theorem inducedBy_subspaceUniformity_subtype {X : Type u} [TopologicalSpace X]
    {U : Set (Set (X × X))} (hU : IsUniformity U) (hind : InducedBy U inferInstance)
    (M : Set X) :
    InducedBy (subspaceUniformity U M) (instTopologicalSpaceSubtype : TopologicalSpace M) := by
  unfold InducedBy
  intro G
  refine isOpen_induced_iff.trans ?_
  constructor
  · rintro ⟨O, hO, rfl⟩ x hx
    obtain ⟨V, hV, hball⟩ := (hind O).1 hO x hx
    exact ⟨subspacePre M V, ⟨V, hV, rfl⟩, fun y hy => hball hy⟩
  · intro h
    let O : Set X := {p | ∃ V ∈ U, ∀ q : M, (p, (q : X)) ∈ V → q ∈ G}
    have hOopen : IsOpen O := by
      refine (hind O).2 ?_
      rintro p ⟨V, hV, hpV⟩
      obtain ⟨W, hW, hWV⟩ := hU.comp V hV
      exact ⟨W, hW, fun q hq => ⟨W, hW, fun r hr => hpV r (hWV ⟨q, hq, hr⟩)⟩⟩
    refine ⟨O, hOopen, ?_⟩
    ext x
    constructor
    · rintro ⟨V, hV, hpV⟩
      exact hpV x ((hU.diag V hV).1 rfl)
    · intro hx
      obtain ⟨W, hWmem, hball⟩ := h x hx
      obtain ⟨V, hV, rfl⟩ := hWmem
      exact ⟨V, hV, fun q hq => hball hq⟩

end Engelking
