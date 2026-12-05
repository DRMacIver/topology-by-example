import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u v

/-- Engelking 1.5.4. For two continuous maps `f, g` from a topological space `X` into a
Hausdorff space `Y`, the set of points where `f` and `g` agree is closed in `X`. -/
theorem isClosed_eq_set_of_continuous_of_t2Space {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y] {f g : X → Y}
    (hf : Continuous f) (hg : Continuous g) :
    IsClosed {x : X | f x = g x} := by
  -- Show the complement {x | f x ≠ g x} is open, i.e. every such point has a neighbourhood
  -- on which f and g still disagree.
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  have hne : f x ≠ g x := hx
  -- Hausdorff: disjoint open sets U1 ∋ f x and U2 ∋ g x.
  obtain ⟨U1, U2, hU1, hU2, h1, h2, hdisj⟩ := t2_separation hne
  -- f⁻¹' U1 ∩ g⁻¹' U2 is a neighbourhood of x.
  have hnhds : f ⁻¹' U1 ∩ g ⁻¹' U2 ∈ 𝓝 x :=
    Filter.inter_mem (hf.continuousAt.preimage_mem_nhds (hU1.mem_nhds h1))
      (hg.continuousAt.preimage_mem_nhds (hU2.mem_nhds h2))
  filter_upwards [hnhds] with y hy
  simp only [Set.mem_compl_iff, Set.mem_ofPred_eq]
  intro heq
  have hfy : f y ∈ U1 := hy.1
  have hgy : f y ∈ U2 := by rw [heq]; exact hy.2
  exact Set.disjoint_left.mp hdisj hfy hgy

end Engelking
