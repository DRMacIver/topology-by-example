/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecSequences
public import TopologyByExample.Theorems.NodecCompactSets
import all TopologyByExample.Theorems.NodecSequences

/-!
# Sequential closure in nodec spaces

For a sequence of closed points outside the original set, the nodec
property forces its range to be somewhere dense if its limit is new.
At a term inside the interior of the closure of that range, an entire
approximating sequence converges to the new limit. Open neighbourhoods
have nowhere dense boundary, so all the unwanted boundary terms can be
excluded at once.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

/-- A point of the closure with no constant approximating sequence
has a closed singleton under either separation assumption. -/
private theorem closed_if_no_constant (h : NodecSpace X) (hs : R0Space X ∨ TDSpace X)
    {A : Set X} {x : X} (hx : x ∈ seqClosure A)
    (hn : ¬ ∃ a ∈ A, a ⤳ x) : IsClosed ({x} : Set X) := by
  obtain ⟨v, hv, ht⟩ := hx
  rcases hs with h₀ | hd
  · by_contra hc
    obtain ⟨n, hy⟩ := (ht.eventually (isOpen_interior.mem_nhds (h.interior_singleton hc))).exists
    have he : x ⤳ v n := specializes_iff_mem_closure.mpr (interior_subset hy)
    exact hn ⟨_, hv n, he.symm⟩
  refine (h.tHalf x).resolve_left fun ho ↦ ?_
  obtain ⟨n, hy⟩ := (ht.eventually (ho.mem_nhds (mem_singleton x))).exists
  exact hn ⟨x, (show v n = x from hy) ▸ hv n, specializes_rfl⟩

/-- A sequence of closed points outside A that are limits from A has
any further limit in the sequential closure of A. -/
private theorem seq_limit_closed_points (h : NodecSpace X) {A : Set X}
    {u : ℕ → X} {x : X} (ht : Tendsto u atTop (𝓝 x)) (hu : ∀ n, u n ∈ seqClosure A)
    (hc : ∀ n, IsClosed ({u n} : Set X)) (ha : ∀ n, u n ∉ A) : x ∈ seqClosure A := by
  by_cases hs : IsClosed (range u)
  · obtain ⟨n, rfl⟩ := hs.mem_of_tendsto ht (Eventually.of_forall (mem_range_self (f := u)))
    exact hu n
  have ex : ∃ n, closure (range u) ∈ 𝓝 (u n) := by
    by_contra! hn
    exact hs (h _ (isNowhereDense_iff_forall_notMem_nhds.mpr (by
      rintro _ ⟨n, rfl⟩
      exact hn n)))
  obtain ⟨n, hn⟩ := ex
  obtain ⟨v, hv, hv'⟩ := hu n
  refine ⟨v, hv, tendsto_nhds.mpr fun W hw hx ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ht.eventually (hw.mem_nhds hx))
  let F := ⋃ i ∈ Iio N, ({u i} : Set X)
  have hf : IsClosed F := (finite_Iio N).isClosed_biUnion fun i _ ↦ hc i
  have hsub : closure (range u) ⊆ closure W ∪ F := by
    apply closure_minimal _ (isClosed_closure.union hf)
    rintro _ ⟨i, rfl⟩
    rcases lt_or_ge i N with hi | hi
    · exact .inr (mem_iUnion₂.mpr ⟨i, hi, rfl⟩)
    exact .inl (subset_closure (hN i hi))
  have hb : IsNowhereDense (frontier W) := by
    rw [← frontier_compl]
    exact isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier hw.isClosed_compl)
  have ho := (h (A ∩ frontier W) (hb.mono inter_subset_right)).isOpen_compl
  have hm : u n ∈ (A ∩ frontier W)ᶜ := fun h ↦ ha n h.1
  refine ((hv'.eventually hn).and (hv'.eventually (ho.mem_nhds hm))).mono fun i hi ↦ ?_
  have hiw := (hsub hi.1).resolve_right fun he ↦ by
    obtain ⟨j, _, hj⟩ := mem_iUnion₂.mp he
    exact ha j ((show v i = u j from hj) ▸ hv i)
  exact by_contra fun he ↦ hi.2 ⟨hv i, hiw, fun h ↦ he (interior_subset h)⟩

/-- In a nodec R₀ or T_D space sequential closure is idempotent. -/
theorem seqClosed_seqClosure (h : NodecSpace X) (hs : R0Space X ∨ TDSpace X)
    (A : Set X) : IsSeqClosed (seqClosure A) := by
  intro u x hu ht
  by_cases he : ∃ᶠ n in atTop, ∃ a ∈ A, a ⤳ u n
  · obtain ⟨i, hi, hm⟩ := extraction_of_frequently_atTop he
    choose a ha ha' using hm
    refine ⟨a, ha, tendsto_nhds.mpr fun W hw hx ↦ ?_⟩
    exact ((ht.comp hi.tendsto_atTop).eventually (hw.mem_nhds hx)).mono fun n hn ↦
      (ha' n).mem_open hw hn
  obtain ⟨i, hi, hm⟩ := extraction_of_frequently_atTop (not_frequently.mp he).frequently
  exact h.seq_limit_closed_points (ht.comp hi.tendsto_atTop) (fun n ↦ hu (i n))
    (fun n ↦ h.closed_if_no_constant hs (hu _) (hm n))
    fun n hn ↦ hm n ⟨_, hn, specializes_rfl⟩

/-- Sequential nodec spaces satisfying R₀ or T_D are Fréchet–Urysohn. -/
theorem frechet_of_sequential [SequentialSpace X] (h : NodecSpace X)
    (hs : R0Space X ∨ TDSpace X) : FrechetUrysohnSpace X :=
  ⟨fun A _ hx ↦ closure_minimal subset_seqClosure (h.seqClosed_seqClosure hs A).isClosed hx⟩

end TopologyByExample.NodecSpace
