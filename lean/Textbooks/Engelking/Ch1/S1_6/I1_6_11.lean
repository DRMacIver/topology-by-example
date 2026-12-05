import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.11. A topological space is Hausdorff if and only if every filter in it has at
most one limit. The right-hand side uses `filterLim F`, the set of limits of the filter `F`. -/
theorem t2Space_iff_filter_limit_subsingleton {X : Type u} [TopologicalSpace X] :
    T2Space X ↔ ∀ F : Set (Set X), IsEFilter F → (filterLim F).Subsingleton := by
  constructor
  · -- Hausdorff: two distinct limits would be separated by disjoint open sets, which both lie
    -- in the filter, so their intersection, the empty set, would too.
    intro hT2 F hF x hx y hy
    by_contra hxy
    obtain ⟨u, v, hu, hv, hxu, hyv, hd⟩ := t2_separation hxy
    have hx' : IsFilterLimit F x := hx
    have hy' : IsFilterLimit F y := hy
    have hUu : u ∈ F := hx' u ⟨hu, hxu⟩
    have hVv : v ∈ F := hy' v ⟨hv, hyv⟩
    apply hF.empty_notMem
    have h0 : u ∩ v = ∅ := disjoint_iff_inter_eq_empty.1 hd
    rw [← h0]
    exact hF.inter_mem u hUu v hVv
  · -- Conversely, if two points x ≠ y had non-disjoint neighbourhood filters, the filter
    -- `𝓝 x ⊓ 𝓝 y` would be proper and both x and y would be limits of it.
    intro h
    rw [t2Space_iff_disjoint_nhds]
    intro x y hxy
    by_contra hne
    have hne' : (𝓝 x ⊓ 𝓝 y) ≠ ⊥ := fun h0 => hne (disjoint_iff.2 h0)
    have : (𝓝 x ⊓ 𝓝 y).NeBot := Filter.neBot_iff.2 hne'
    have hF := isEFilter_setOf_mem (𝓝 x ⊓ 𝓝 y)
    have memInf : ∀ U : Set X, U ∈ 𝓝 x → U ∈ 𝓝 x ⊓ 𝓝 y := fun U hU =>
      Filter.mem_inf_iff.2 ⟨U, hU, univ, Filter.univ_mem, by simp⟩
    have memInf' : ∀ U : Set X, U ∈ 𝓝 y → U ∈ 𝓝 x ⊓ 𝓝 y := fun U hU =>
      Filter.mem_inf_iff.2 ⟨univ, Filter.univ_mem, U, hU, by simp⟩
    have hxL : x ∈ filterLim {A | A ∈ 𝓝 x ⊓ 𝓝 y} := by
      show IsFilterLimit _ x
      intro U hU
      exact memInf U hU.mem_nhds
    have hyL : y ∈ filterLim {A | A ∈ 𝓝 x ⊓ 𝓝 y} := by
      show IsFilterLimit _ y
      intro U hU
      exact memInf' U hU.mem_nhds
    exact hxy (h {A | A ∈ 𝓝 x ⊓ 𝓝 y} hF hxL hyL)

end Engelking
