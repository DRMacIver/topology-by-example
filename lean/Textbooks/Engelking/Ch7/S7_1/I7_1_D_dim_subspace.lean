import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_1
import Engelking.Ch7.S7_1.I7_1_3
open Set Topology
namespace Engelking

universe u

/-- Engelking 7.1.D.dim-subspace. The Tychonoff property is hereditary: every subspace `M` of a
Tychonoff space `X` is Tychonoff. Since `dim` is defined for Tychonoff spaces, `dim` is therefore
defined on every subspace of a space on which it is defined. -/
theorem isTychonoff_subspace_of_isTychonoff {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (M : Set X) : IsTychonoff ↥M := by
  -- Unfold the book's definition: a `T₁` part and the functional separation of points from
  -- closed sets. Both parts pass to the subspace: `T₁` is inherited, and a closed set of `M`
  -- is the trace of a closed set of `X`, whose separating function restricts to `M`.
  unfold IsTychonoff at hX ⊢
  obtain ⟨h1, h2⟩ := hX
  refine ⟨inferInstance, ?_⟩
  intro x F hF hx
  obtain ⟨C, hC, rfl⟩ := isClosed_induced_iff.1 hF
  obtain ⟨f, hf, hfx, hfC⟩ := h2 (x : X) C hC hx
  exact ⟨f ∘ Subtype.val, hf.comp continuous_subtype_val, hfx,
    fun y hy => hfC y hy⟩

end Engelking
