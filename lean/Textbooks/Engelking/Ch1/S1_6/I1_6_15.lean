import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_6.I1_6_6
open Set Topology
namespace Engelking

universe u v

/-- Engelking 1.6.15. On a sequential space, a map is continuous exactly when it sends the
limits of every sequence into the limits of the image sequence. -/
theorem continuous_iff_image_seqLim_subset_seqLim {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (hX : IsSequentialSpace X) (f : X → Y) :
    Continuous f ↔ ∀ s : ℕ → X, f '' seqLim s ⊆ seqLim (fun i => f (s i)) := by
  constructor
  · -- Necessity: continuity transports convergent sequences.
    intro hf s y hy
    obtain ⟨x, hx, rfl⟩ := hy
    rw [mem_seqLim_iff] at hx ⊢
    exact hf.continuousAt.tendsto.comp hx
  · -- Sufficiency: the preimage of a closed set is sequentially closed, hence closed.
    intro H
    rw [continuous_iff_isClosed]
    intro B hB
    have hX' := hX
    unfold IsSequentialSpace at hX'
    apply (hX' (f ⁻¹' B)).2
    intro s hs x hx
    have hfx := H s ⟨x, hx, rfl⟩
    rw [mem_seqLim_iff] at hfx
    show f x ∈ B
    exact hB.mem_of_tendsto hfx (Filter.Eventually.of_forall fun n => hs n)

end Engelking
