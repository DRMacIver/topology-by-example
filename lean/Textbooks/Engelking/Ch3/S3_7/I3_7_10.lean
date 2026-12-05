import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_7.I3_7_9
open Set Topology
namespace Engelking

/-- The diagonal embedding `x ↦ (x, x, …)` of a Hausdorff space into a power indexed by a non-empty
set. It is a closed embedding: its range is cut out by the closed conditions `z s = z s₀`. -/
private theorem isClosedEmbedding_constDiag {X : Type*} [TopologicalSpace X] [T2Space X]
    {S : Type*} [Nonempty S] :
    IsClosedEmbedding (fun x : X => fun _ : S => x) := by
  let s0 : S := Classical.arbitrary S
  have hemb : IsEmbedding (fun x : X => fun _ : S => x) :=
    Function.LeftInverse.isEmbedding (f := fun z : S → X => z s0) (fun _ => rfl)
      (continuous_apply s0) (continuous_pi fun _ => continuous_id)
  refine ⟨hemb, ?_⟩
  have hrange : Set.range (fun x : X => fun _ : S => x) =
      ⋂ s : S, {z : S → X | z s = z s0} := by
    ext z
    simp only [Set.mem_range, Set.mem_iInter, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨x, rfl⟩ s
      rfl
    · intro h
      exact ⟨z s0, funext fun s => (h s).symm⟩
  rw [hrange]
  exact isClosed_iInter fun s => isClosed_eq (continuous_apply s) (continuous_apply s0)

/-- Engelking 3.7.10. The diagonal of a family of perfect mappings with a common domain is a perfect
mapping. The index set is assumed non-empty (`[Nonempty S]`, the degenerate case of the book's
"any family", see DECISIONS D7): for an empty family the diagonal is a constant map to a point, which
is perfect only when the domain is compact. -/
theorem isPerfectMapping_diagonalMap {X : Type*} [TopologicalSpace X] {S : Type*} [Nonempty S]
    {Y : S → Type*} [∀ s, TopologicalSpace (Y s)] {f : ∀ s, X → Y s}
    (hf : ∀ s, IsPerfectMapping (f s)) :
    IsPerfectMapping (diagonalMap f) := by
  -- the domain is Hausdorff, being the domain of a perfect mapping
  have hT2 : T2Space X := (hf (Classical.arbitrary S)).t2Space
  have := hT2
  have hprop : ∀ s, IsProperMap (f s) := fun s => (isPerfectMapping_iff_isProperMap.mp (hf s)).2
  -- the product of the mappings is proper, and the diagonal is its restriction to the closed
  -- diagonal `{(x, x, …)}` of the power, composed with a homeomorphism onto that diagonal
  have hPp : IsProperMap (productMap f) := IsProperMap.pi_map hprop
  have hcomp : IsProperMap (productMap f ∘ fun x : X => fun _ : S => x) :=
    hPp.comp isClosedEmbedding_constDiag.isProperMap
  rw [isPerfectMapping_iff_isProperMap]
  exact ⟨hT2, hcomp⟩

end Engelking
