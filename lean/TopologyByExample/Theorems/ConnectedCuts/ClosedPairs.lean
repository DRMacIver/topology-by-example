/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Alternating
public import TopologyByExample.Theorems.ConnectedCuts.CutMap
public import TopologyByExample.Theorems.ConnectedCuts.LargeSubgroup
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Sequences

/-!
# The indicator cuts force closed discrete pairs

If each generator can be evaluated continuously on the labelled points,
no convergent sequence there has infinite range. In a Fréchet–Urysohn
space this makes every subset closed. On an endpoint product each
continuous cut supplies such a continuous evaluation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology

variable {X : Type*} [TopologicalSpace X]

theorem discrete_of_indicator_extensions [T1Space X] [FrechetUrysohnSpace X]
    (u : Coordinate → X) (h : ∀ L : Flat, (L : Set V).Infinite →
      ∃ g : X → Scalar, Continuous g ∧ ∀ i, g (u i) = code L i) :
    IsClosed (range u) ∧ IsDiscrete (range u) := by
  have hall : ∀ A ⊆ range u, IsClosed A := by
    intro A ha
    apply closure_subset_iff_isClosed.mp
    intro x hx
    obtain ⟨s, hs, ht⟩ := mem_closure_iff_seq_limit.mp hx
    choose i hi using fun n ↦ ha (hs n)
    have hf : (range i).Finite := by
      apply finite_range_of_stable
      intro L hl
      obtain ⟨g, hg, he⟩ := h L hl
      refine ⟨g x, ?_⟩
      have h' : ∀ᶠ n in atTop, g (s n) = g x :=
        (hg.continuousAt.tendsto.comp ht)
          ((isOpen_discrete ({g x} : Set Scalar)).mem_nhds rfl)
      exact h'.mono fun n hn ↦ (he (i n)).symm.trans (by rw [hi n, hn])
    have hc : (range s).Finite := (hf.image u).subset (by
      rintro _ ⟨n, rfl⟩
      exact ⟨i n, mem_range_self _, hi n⟩)
    exact (range_subset_iff.mpr hs)
      (hc.isClosed.mem_of_tendsto ht (Eventually.of_forall mem_range_self))
  exact ⟨hall _ Subset.rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun A hA ↦ ⟨A, hall A hA, inter_eq_self_of_subset_left hA⟩⟩

/-- The labelled endpoint pair as one point of the product. -/
def pair (p q : Coordinate → X) (i : Coordinate) : X × X := (p i, q i)

theorem closed_discrete_pairs [T1Space X] [FrechetUrysohnSpace (X × X)]
    {p q : Coordinate → X} (h : (subgroup : Set Bits) ⊆ cutSet p q) :
    IsClosed (range (pair p q)) ∧ IsDiscrete (range (pair p q)) := by
  apply discrete_of_indicator_extensions
  intro L hl
  obtain ⟨f, hf, he⟩ := h (code_mem_subgroup hl)
  have ha : Continuous (fun x : Scalar × Scalar ↦ x.1 + x.2) :=
    continuous_of_discreteTopology
  exact ⟨fun z ↦ f z.1 + f z.2, ha.comp ((hf.comp continuous_fst).prodMk
    (hf.comp continuous_snd)), congrFun he⟩

end TopologyByExample.ConnectedCuts.Boolean
