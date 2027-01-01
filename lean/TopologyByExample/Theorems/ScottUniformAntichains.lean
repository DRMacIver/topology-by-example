/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottCantorAntichains
public import TopologyByExample.Theorems.DisjointCantorCopies
import Mathlib.Data.Nat.Find

/-!
# Choosing compact Cantor antichains below a sequence

Suppose every nonempty open set contains an uncountable compact
antichain below each sufficiently late term of a sequence. The
sequence converges to every point. At the resulting greatest point
we can diagonalise over a countable neighbourhood base, choosing
just one Cantor antichain per term on a tail. We may take all the
copies disjoint, avoiding any given countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.FirstCountableScott

variable {X : Type*} [TopologicalSpace X]

/-- An uncountable compact antichain lies in the open set below
each sufficiently late term. The antichain can depend on the open set. -/
@[expose] def EventuallyUncountable (p : ℕ → X) : Prop :=
  ∀ V : Set X, IsOpen V → V.Nonempty → ∀ᶠ i in atTop,
    ∃ K : Set X, IsCompact K ∧ K ⊆ V ∩ closure {p i} ∧ IsAntichain SpecLE K ∧ ¬ K.Countable

/-- The hypothesis already implies convergence to every point. -/
theorem EventuallyUncountable.tendsto {p : ℕ → X} (h : EventuallyUncountable p) (y : X) :
    Tendsto p atTop (𝓝 y) := by
  refine tendsto_nhds.mpr fun U hu hy ↦ ?_
  filter_upwards [h U hu ⟨y, hy⟩] with i hi
  obtain ⟨K, -, hsub, -, hn⟩ := hi
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp
    (show K ≠ ∅ from fun he ↦ hn (he.symm ▸ countable_empty))
  exact specLE_iff_forall_isOpen.mp (hsub hx).2 U hu (hsub hx).1

variable [FirstCountableTopology X] [LocallyCompactSpace X] [ScottTopologySpace X] [DSpace X]

/-- The common predecessors of the chosen Cantor antichains also
converge to every point. -/
theorem EventuallyUncountable.cantor_choices {p : ℕ → X} (h : EventuallyUncountable p) :
    ∃ (a : ℕ → X) (f : ℕ → (ℕ → Bool) → X), (∀ y, Tendsto a atTop (𝓝 y)) ∧
      (∀ i, IsEmbedding (f i)) ∧
      ∀ᶠ i in atTop, ∀ c, SpecLE (a i) (f i c) ∧ SpecLE (f i c) (p i) := by
  obtain ⟨z, hz⟩ := greatest_of_universal h.tendsto
  obtain ⟨B⟩ := Bases.exists_bases (X := X)
  choose N hN using fun j ↦ eventually_atTop.mp (h _ (B.isOpen z j) ⟨z, B.mem z j⟩)
  let k (n : ℕ) := Nat.findGreatest (fun j ↦ N j ≤ n) n
  have step (n : ℕ) (hn : N 0 ≤ n) :
      ∃ x ∈ B.nbhd z (k n), ∃ f : (ℕ → Bool) → X, IsEmbedding f ∧
        ∀ c, SpecLE x (f c) ∧ SpecLE (f c) (p n) := by
    have hit : N (k n) ≤ n :=
      Nat.findGreatest_spec (P := fun j ↦ N j ≤ n) (Nat.zero_le n) hn
    obtain ⟨K, hk, hs, ha, hu⟩ := hN (k n) n hit
    obtain ⟨x, hx, f, hf, hle, -, -, sub⟩ :=
      cantor_in_antichain_closure hk ha hu (B.isOpen _ _) (fun _ hy ↦ (hs hy).1)
    have hb : closure K ⊆ closure {p n} := closure_minimal (fun _ hy ↦ (hs hy).2) isClosed_closure
    exact ⟨x, hx, f, hf, fun c ↦ ⟨hle c, hb (sub (mem_range_self c)).2⟩⟩
  have all (n : ℕ) : ∃ (x : X) (f : (ℕ → Bool) → X), IsEmbedding f ∧
      (N 0 ≤ n → x ∈ B.nbhd z (k n) ∧ ∀ c, SpecLE x (f c) ∧ SpecLE (f c) (p n)) := by
    by_cases hn : N 0 ≤ n
    · obtain ⟨x, hx, f, hf, hl⟩ := step n hn
      exact ⟨x, f, hf, fun _ ↦ ⟨hx, hl⟩⟩
    · obtain ⟨x, -, f, hf, -⟩ := step _ le_rfl
      exact ⟨x, f, hf, fun he ↦ (hn he).elim⟩
  choose a f hf ha using all
  refine ⟨a, f, ?_, hf, (eventually_ge_atTop (N 0)).mono fun i hi ↦ (ha i hi).2⟩
  intro y
  refine tendsto_nhds.mpr fun U hu hy ↦ ?_
  obtain ⟨j, hj⟩ := B.small z U hu (specLE_iff_forall_isOpen.mp (hz y) _ hu hy)
  filter_upwards [eventually_ge_atTop (N 0), eventually_ge_atTop j,
    eventually_ge_atTop (N j)] with n hn hnj hNn
  have hle : j ≤ k n := Nat.le_findGreatest (P := fun i ↦ N i ≤ n) hnj hNn
  exact hj (B.anti _ hle (ha n hn).1)

/-- In a first-countable locally compact Scott dcpo the open-set
condition is equivalent to having a greatest point and a single
sequence of pairwise disjoint Cantor antichains eventually below
the prescribed terms. Each nonempty open set eventually contains
the whole antichain, even a common predecessor of it. One can avoid
any fixed countable set, for example the terms themselves. -/
theorem uniform_cantor_below {p : ℕ → X} {D : Set X} (hd : D.Countable) :
    EventuallyUncountable p ↔ (∃ z : X, ∀ x, SpecLE x z) ∧
      ∃ (a : ℕ → X) (f : ℕ → (ℕ → Bool) → X), (∀ y, Tendsto a atTop (𝓝 y)) ∧
        (∀ i, IsEmbedding (f i) ∧ IsCompact (range (f i)) ∧
          IsAntichain SpecLE (range (f i)) ∧ #(range (f i)) = 𝔠 ∧ Disjoint (range (f i)) D) ∧
        Pairwise (fun i j ↦ Disjoint (range (f i)) (range (f j))) ∧
        (∀ᶠ i in atTop, ∀ c, SpecLE (a i) (f i c) ∧ SpecLE (f i c) (p i)) ∧
        ∀ V, IsOpen V → V.Nonempty → ∀ᶠ i in atTop, range (f i) ⊆ V := by
  constructor
  · intro h
    obtain ⟨a, f, ha, hf, hb⟩ := h.cantor_choices
    obtain ⟨g, hg, hdg⟩ := disjoint_cantor_refinement hf hd
    have he : ∀ᶠ i in atTop, ∀ c, SpecLE (a i) (g i c) ∧ SpecLE (g i c) (p i) := by
      filter_upwards [hb] with i hi
      intro c
      obtain ⟨b, eq⟩ := (hg i).2.1 (mem_range_self c)
      rw [← eq]
      exact hi b
    refine ⟨greatest_of_universal h.tendsto, a, g, ha, ?_, hdg, he, ?_⟩
    · intro i
      obtain ⟨hi, -, hdis⟩ := hg i
      refine ⟨hi, isCompact_range hi.continuous, antichain_of_embedding hi, ?_, hdis⟩
      simpa only [mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0,
        lift_continuum, lift_uzero] using mk_range_eq_of_injective hi.injective
    · rintro V hv ⟨x, hx⟩
      filter_upwards [he, (ha x).eventually (hv.mem_nhds hx)] with i hi hV
      rintro _ ⟨c, rfl⟩
      exact specLE_iff_forall_isOpen.mp (hi c).1 V hv hV
  · rintro ⟨-, a, f, -, hf, -, hb, hs⟩ V hv hn
    filter_upwards [hb, hs V hv hn] with i hi hV
    obtain ⟨-, hk, ha, he, -⟩ := hf i
    refine ⟨range (f i), hk, subset_inter hV ?_, ha, ?_⟩
    · rintro _ ⟨c, rfl⟩
      exact (hi c).2
    · intro hc
      exact aleph0_lt_continuum.not_ge (he ▸ le_aleph0_iff_set_countable.mpr hc)

end TopologyByExample.FirstCountableScott
