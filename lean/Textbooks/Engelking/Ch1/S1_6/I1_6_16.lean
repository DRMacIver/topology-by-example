import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_6.I1_6_7
open Set Topology
namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.6.16. If every sequence in a space has at most one limit, then the space is
a T₁-space. -/
theorem t1Space_of_seqLim_subsingleton (h : ∀ s : ℕ → X, (seqLim s).Subsingleton) :
    T1Space X := by
  refine ⟨fun x => ?_⟩
  rw [← closure_subset_iff_isClosed]
  intro y hy
  -- The constant sequence at `x` converges to every point of `closure {x}`, and to `x`.
  have hconst : ∀ t ∈ 𝓝 y, x ∈ t := by
    intro t ht
    obtain ⟨z, hz, hzx⟩ := mem_closure_iff_nhds.1 hy t ht
    have : z = x := hzx
    exact this ▸ hz
  have hy' : y ∈ seqLim (fun _ : ℕ => x) :=
    mem_seqLim_iff.2 (Filter.tendsto_def.2 fun t ht => Filter.univ_mem' fun n => hconst t ht)
  have hx' : x ∈ seqLim (fun _ : ℕ => x) :=
    mem_seqLim_iff.2 tendsto_const_nhds
  exact h _ hy' hx'

/-- Engelking 1.6.16. If every sequence in a space has at most one limit and the space is
first-countable, then the space is Hausdorff. -/
theorem t2Space_of_firstCountable_of_seqLim_subsingleton
    (h : ∀ s : ℕ → X, (seqLim s).Subsingleton) (hfc : FirstCountable X) :
    T2Space X := by
  have : FirstCountableTopology X := firstCountable_iff.1 hfc
  rw [t2Space_iff_disjoint_nhds]
  intro x y hxy
  by_contra hnd
  -- Otherwise every neighbourhood of `x` meets every neighbourhood of `y`.
  have hne : ∀ s ∈ 𝓝 x, ∀ t ∈ 𝓝 y, (s ∩ t).Nonempty := by
    intro s hs t ht
    by_contra hc
    exact hnd (Filter.disjoint_iff.2 ⟨s, hs, t, ht,
      Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 hc)⟩)
  obtain ⟨U, hUb⟩ := Filter.exists_antitone_basis (𝓝 x)
  obtain ⟨V, hVb⟩ := Filter.exists_antitone_basis (𝓝 y)
  -- Pick a point in each `U n ∩ V n`; this sequence converges to both `x` and `y`.
  have hz : ∀ n : ℕ, ∃ p : X, p ∈ U n ∧ p ∈ V n := fun n =>
    hne (U n) (hUb.mem n) (V n) (hVb.mem n)
  choose z hzU hzV using hz
  have hxlim : x ∈ seqLim z :=
    mem_seqLim_iff.2 (hUb.toHasBasis.tendsto_right_iff.2 fun n _ =>
      Filter.eventually_atTop.2 ⟨n, fun m hm => hUb.antitone hm (hzU m)⟩)
  have hylim : y ∈ seqLim z :=
    mem_seqLim_iff.2 (hVb.toHasBasis.tendsto_right_iff.2 fun n _ =>
      Filter.eventually_atTop.2 ⟨n, fun m hm => hVb.antitone hm (hzV m)⟩)
  exact hxy (h z hxlim hylim)

end Engelking
