import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_20

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.3.21 (diagonal of a power). The diagonal `Δ ⊂ X^S` of a Cartesian power of a
space `X`, viewed as a subspace, is homeomorphic to `X`. The index set `S` must be nonempty:
for `S = ∅` the power is a point, and the diagonal is the whole power, which is homeomorphic to
`X` only when `X` has at most one point. This is the intended claim of the book's corollary
(the book's `m = |S|` is then nonzero), recorded as an erratum in `docs/DECISIONS.md` (D3). -/
theorem diagonalSet_homeomorph_of_nonempty {X : Type u} [TopologicalSpace X]
    {S : Type v} [Nonempty S] :
    Nonempty (X ≃ₜ ↥(diagonalSet X S)) := by
  -- The diagonal mapping of the identities is an embedding by 2.3.20, since one component
  -- (any index, which exists because `S` is nonempty) is itself an embedding. Its range is the
  -- diagonal set, so transporting along that equality gives the homeomorphism.
  obtain ⟨s₀⟩ := ‹Nonempty S›
  have hemb : Topology.IsEmbedding
      (diagonalMap (Y := fun _ : S => X) fun _ => (id : X → X)) :=
    isEmbedding_diagonalMap_of_isEmbedding_component
      (fun _ : S => (id : X → X)) (fun _ => continuous_id) s₀ Topology.IsEmbedding.id
  exact ⟨hemb.toHomeomorph.trans (Homeomorph.setCongr (diagonalSet_eq_range X S).symm)⟩

/-- Engelking 2.3.21 (diagonal of a power, with the power written as `X^m`). For a cardinal `m`
with a nonempty chosen index set `m.out`, the diagonal of `X^m = m.out → X` is homeomorphic to `X`.
This is the same claim as `diagonalSet_homeomorph_of_nonempty`, stated with the power in the form
used in the book. -/
theorem diagonalSet_power_homeomorph {X : Type u} [TopologicalSpace X]
    {m : Cardinal.{u}} [Nonempty m.out] :
    Nonempty (X ≃ₜ ↥(diagonalSet X m.out)) :=
  diagonalSet_homeomorph_of_nonempty

end Engelking
