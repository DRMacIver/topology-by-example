import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_6.I1_6_7
import Engelking.Ch1.S1_6.I1_6_16
open Set Topology Filter
namespace Engelking

universe u

/-- Engelking 1.6.17. For a first-countable space, being Hausdorff is equivalent to every
sequence having at most one limit. -/
theorem t2Space_iff_seqLim_subsingleton {X : Type u} [TopologicalSpace X]
    (hfc : FirstCountable X) :
    T2Space X ↔ ∀ s : ℕ → X, (seqLim s).Subsingleton := by
  constructor
  · -- Hausdorff: two limits of a sequence have disjoint neighbourhoods, but the tail of the
    -- sequence eventually lies in both, which is impossible.
    intro hT2 s x hx y hy
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hd⟩ := T2Space.t2 hne
    have hU : U ∈ 𝓝 x := hUo.mem_nhds hxU
    have hV : V ∈ 𝓝 y := hVo.mem_nhds hyV
    have hxU' : ∀ᶠ n in atTop, s n ∈ U := (mem_seqLim_iff.1 hx).eventually hU
    have hyV' : ∀ᶠ n in atTop, s n ∈ V := (mem_seqLim_iff.1 hy).eventually hV
    obtain ⟨n, hn1, hn2⟩ := (hxU'.and hyV').exists
    exact Set.disjoint_left.1 hd hn1 hn2
  · -- Converse: a first-countable space in which sequences have at most one limit is
    -- Hausdorff by Engelking 1.6.16.
    intro h
    exact t2Space_of_firstCountable_of_seqLim_subsingleton h hfc

end Engelking
