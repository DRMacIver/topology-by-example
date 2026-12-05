import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_4
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.5. If the topology of `X` is induced by a uniformity `𝒰`, then for every `A ⊆ X`
and every `V ∈ 𝒰`, a set of diameter less than `V` has closure of diameter less than `3V`,
where `3V = relPow V 3` is the composition `V + V + V`. -/
theorem diamLT_closure_of_diamLT_of_isUniformityOnSpace {X : Type u} [TopologicalSpace X]
    (U : Set (Set (X × X))) (hU : IsUniformityOnSpace X U) (A : Set X) (V : Set (X × X))
    (hV : V ∈ U) (hA : DiamLT A V) :
    DiamLT (closure A) (relPow V 3) := by
  -- Symmetry of `V`, read off from `V = -V`.
  have hVd : IsDiagEntourage V := hU.1.diag V hV
  have hsymm : ∀ a b : X, (a, b) ∈ V → (b, a) ∈ V := by
    intro a b h
    have h' : (b, a) ∈ SetRel.inv V := h
    rw [hVd.2] at h'
    exact h'
  rintro ⟨x, y⟩ ⟨hx, hy⟩
  -- By 8.1.4, the balls about `x` and `y` of radius `V` meet `A`.
  obtain ⟨x', hx'A, hx'B⟩ :=
    (mem_closure_iff_inter_ball_nonempty_of_isUniformityOnSpace U hU x A).1 hx V hV
  obtain ⟨y', hy'A, hy'B⟩ :=
    (mem_closure_iff_inter_ball_nonempty_of_isUniformityOnSpace U hU y A).1 hy V hV
  have hxx' : (x, x') ∈ V := mem_ballOf.1 hx'B
  have hyy' : (y, y') ∈ V := mem_ballOf.1 hy'B
  -- Since `δ(A) < V`, the points `x'` and `y'` are `V`-close.
  have hx'y' : (x', y') ∈ V := hA (show (x', y') ∈ A ×ˢ A from ⟨hx'A, hy'A⟩)
  -- `|x - y'| < V + V` via `x'`, and then `|x - y| < 3V` via `y'`.
  have hxy' : (x, y') ∈ SetRel.comp V V := ⟨x', hxx', hx'y'⟩
  show (x, y) ∈ SetRel.comp (SetRel.comp V V) V
  exact ⟨y', hxy', hsymm y y' hyy'⟩

end Engelking
