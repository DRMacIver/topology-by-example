/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Separation.Regular

/-!
# Cardinal bounds for the Bardyla–Osipov construction

We use compactness of the closures of all sets of size at most `κ`, and the
corresponding separation property for closed subsets of these closures.

The countable definitions were written by Claude (Anthropic’s AI model) working under the
direction of Lucas Wiman. The general bounds were written by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Cardinal Set

universe u

namespace TopologyByExample.BardylaOsipov

/-- A space is `ω`-bounded if the closure of every countable set is compact. -/
def OmegaBounded (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ s : Set X, s.Countable → IsCompact (closure s)

/-- A space is totally countably normal if every closed set `F` lying in the closure of a
countable set has, inside every open set `U ⊇ F`, an open neighbourhood whose closure lies in
`U`. -/
def TotallyCountablyNormal (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ C : Set X, C.Countable → ∀ F : Set X, IsClosed F → F ⊆ closure C →
    ∀ U : Set X, IsOpen U → F ⊆ U → ∃ V : Set X, IsOpen V ∧ F ⊆ V ∧ closure V ⊆ U

/-- A space is κ-bounded when all subsets of size at most κ have compact closure. -/
def KappaBounded (κ : Cardinal.{u}) (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ s : Set X, #s ≤ κ → IsCompact (closure s)

/-- Total κ-normality allows a neighbourhood of any closed set in the closure
of a set of size at most κ to be shrunk around that closed set. -/
def TotallyKappaNormal (κ : Cardinal.{u}) (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ C : Set X, #C ≤ κ → ∀ F : Set X, IsClosed F → F ⊆ closure C →
    ∀ U : Set X, IsOpen U → F ⊆ U → ∃ V : Set X, IsOpen V ∧ F ⊆ V ∧ closure V ⊆ U

variable {κ : Cardinal.{u}} {X ι : Type u}

/-- A union of κ sets of size at most κ has size at most κ. -/
theorem mk_iUnion_small (hκ : ℵ₀ ≤ κ) (hi : #ι ≤ κ) {s : ι → Set X}
    (hs : ∀ i, #↥(s i) ≤ κ) : #(⋃ i, s i) ≤ κ :=
  (mk_iUnion_le _).trans ((mul_le_mul' hi (ciSup_le' hs)).trans_eq (mul_eq_self hκ))

/-- A union indexed by a set of size at most κ. -/
theorem mk_biUnion_small (hκ : ℵ₀ ≤ κ) {I : Set ι} (hi : #I ≤ κ) {s : ι → Set X}
    (hs : ∀ i ∈ I, #↥(s i) ≤ κ) : #(⋃ i ∈ I, s i) ≤ κ := by
  rw [biUnion_eq_iUnion]
  exact mk_iUnion_small hκ hi fun i ↦ hs i i.property

/-- κ-bounded spaces are countably compact for infinite κ. -/
theorem KappaBounded.countablyCompactSpace [TopologicalSpace X] (hκ : ℵ₀ ≤ κ)
    (h : KappaBounded κ X) : CountablyCompactSpace X := by
  rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_seq_clusterPt]
  intro f _
  have hc := h (range f) ((le_aleph0_iff_set_countable.2 (countable_range f)).trans hκ)
  obtain ⟨x, _, hx⟩ := hc.exists_clusterPt (f := Filter.map f Filter.atTop)
    (Filter.tendsto_principal.2 (Filter.Eventually.of_forall fun n ↦
      subset_closure (mem_range_self n)))
  exact ⟨x, mem_univ _, hx⟩

end TopologyByExample.BardylaOsipov
