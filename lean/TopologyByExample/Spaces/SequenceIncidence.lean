/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureIntersections
public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Theorems.LocalProperties
public import Mathlib.Topology.AlexandrovDiscrete
import Mathlib.Analysis.Real.Cardinality

/-!
# Incidence space of real sequences

Each sequence of isolated points has a common specialisation. Constant sequences
give disjoint two-point neighbourhoods which obstruct star-Lindelöfness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SequenceIncidence

/-- Points are real numbers and sequences of real numbers. -/
inductive Space
  /-- An isolated number. -/
  | num (r : ℝ)
  /-- A common specialisation of the terms of a sequence. -/
  | tip (s : ℕ → ℝ)

open Space

instance : Nonempty Space := ⟨num 0⟩

instance : Nontrivial Space := ⟨num 0, tip (fun _ ↦ 0), by simp⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ s, tip s ∈ U → ∀ n, num (s n) ∈ U
  isOpen_univ _ _ _ := trivial
  isOpen_inter _ _ hu hv s h n := ⟨hu s h.1 n, hv s h.2 n⟩
  isOpen_sUnion _ h s hs n := by
    obtain ⟨U, hu, hm⟩ := mem_sUnion.mp hs
    exact mem_sUnion.mpr ⟨U, hu, h U hu s hm n⟩

instance : AlexandrovDiscrete Space where
  isOpen_sInter _ h s hs n U hu := h U hu s (hs U hu) n

/-- The least neighbourhood of the point corresponding to a sequence. -/
def basic (s : ℕ → ℝ) : Set Space := insert (tip s) (range (num ∘ s))

theorem mem_basic (s : ℕ → ℝ) : tip s ∈ basic s := mem_insert _ _

theorem num_mem_basic (s : ℕ → ℝ) (n : ℕ) : num (s n) ∈ basic s :=
  mem_insert_of_mem _ (mem_range_self n)

private theorem seq_eq {s t : ℕ → ℝ} (h : tip t ∈ basic s) : t = s := by
  rcases h with h | ⟨n, hn⟩
  · exact tip.inj h
  contradiction

theorem open_basic (s : ℕ → ℝ) : IsOpen (basic s) := by
  intro t ht
  exact (seq_eq ht).symm ▸ num_mem_basic s

theorem countable_basic (s : ℕ → ℝ) : (basic s).Countable :=
  (countable_range _).insert _

theorem open_num (r : ℝ) : IsOpen ({num r} : Set Space) := fun _ h ↦ by simp at h

private theorem hit {U : Set Space} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ r, num r ∈ U := by
  obtain ⟨x, hx⟩ := hn
  cases x with
  | num r => exact ⟨r, hx⟩
  | tip s => exact ⟨s 0, ho s hx 0⟩

/-- Every nonempty open set contains a number. -/
theorem denseIsolated : DenseIsolatedPoints Space := by
  refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
  obtain ⟨r, hr⟩ := hit ho hn
  exact ⟨num r, hr, open_num r⟩

/-- A set containing the isolated copy of the reals is open. -/
theorem submaximal : SubmaximalSpace Space := by
  intro D hd s _ n
  obtain ⟨x, hx, h⟩ := hd.inter_open_nonempty _ (open_num (s n)) (singleton_nonempty _)
  exact (mem_singleton_iff.mp hx) ▸ h

instance : LocallyCountableSpace Space := by
  constructor
  rintro (r | s)
  · exact ⟨_, (open_num r).mem_nhds rfl, countable_singleton _⟩
  exact ⟨_, (open_basic s).mem_nhds (mem_basic s), countable_basic s⟩

instance : SuperconnectedSpace Space := by
  constructor
  intro S hf hn ho
  have := hf.to_subtype
  have := hn.to_subtype
  obtain ⟨f, hs⟩ := exists_surjective_nat S
  choose r hr using fun U : S ↦ hit (ho U U.property).1 (ho U U.property).2
  refine ⟨tip (r ∘ f), fun U hu ↦ mem_closure_iff.mpr fun V hv hm ↦ ?_⟩
  obtain ⟨n, hn⟩ := hs ⟨U, hu⟩
  refine ⟨_, hv _ hm n, ?_⟩
  rw [Function.comp_apply, hn]
  exact hr ⟨U, hu⟩

private theorem tends (s : ℕ → ℝ) : Tendsto (num ∘ s) atTop (𝓝 (tip s)) := by
  refine tendsto_nhds.mpr fun U hu hm ↦ Eventually.of_forall (hu _ hm)

/-- Every selected sequence of numbers converges to its corresponding sequence point. -/
theorem selectivelySequential : SelectivelySequentiallyPseudocompactSpace Space := by
  intro U ho hn
  choose s hs using fun n ↦ hit (ho n) (hn n)
  exact ⟨num ∘ s, hs, tip s, id, strictMono_id, tends s⟩

/-- A converging sequence together with its limit is a compact transversal. -/
theorem compactBounded : CompactBoundedSpace Space := by
  intro U ho hn
  choose s hs using fun n ↦ hit (ho n) (hn n)
  exact ⟨basic s, (tends s).isCompact_insert_range, fun n ↦ ⟨_, hs n, num_mem_basic s n⟩⟩

/-- The least neighbourhoods of the constant sequences prevent countable full stars. -/
theorem not_starLindelof : ¬ StarCover.StarLindelof Space := by
  intro h
  have hc : ⋃₀ range basic = univ := by
    refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
    cases x with
    | num r => exact ⟨_, mem_range_self (fun _ ↦ r), num_mem_basic _ 0⟩
    | tip s => exact ⟨_, mem_range_self s, mem_basic _⟩
  obtain ⟨V, hv, hn, hs⟩ := h _ (forall_mem_range.mpr open_basic) hc
  have hcnt : (⋃₀ V).Countable := by
    refine Countable.sUnion (show V.Countable from hn) fun A ha ↦ ?_
    obtain ⟨s, rfl⟩ := hv ha
    exact countable_basic s
  have hall : range num ⊆ ⋃₀ V := by
    rintro _ ⟨r, rfl⟩
    let c : ℕ → ℝ := fun _ ↦ r
    have hm : tip c ∈ StarCover.star (⋃₀ V) (range basic) := hs.symm ▸ mem_univ _
    obtain ⟨s, hcs, x, hx, hm⟩ := StarCover.mem_star_range.mp hm
    obtain rfl := seq_eq hcs
    rcases hm with rfl | ⟨n, rfl⟩
    · obtain ⟨W, hw, hw'⟩ := mem_sUnion.mp hx
      obtain ⟨t, rfl⟩ := hv hw
      exact mem_sUnion.mpr ⟨_, hw, open_basic t c hw' 0⟩
    exact hx
  apply Cardinal.not_countable_real
  simpa only [preimage_range] using (hcnt.mono hall).preimage (show Function.Injective num from
    fun _ _ h ↦ num.inj h)

end TopologyByExample.SequenceIncidence
