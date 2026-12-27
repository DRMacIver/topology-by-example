/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.LayerChoice
public import Mathlib.Topology.DiscreteSubset
import Mathlib.Order.Interval.Finset.Nat

/-!
# A closed discrete set of edges meeting unbounded rectangles

Progress of the heights makes each height fiber meet only finitely many
edges. On the other hand even a single color still meets every rectangle
request after finitely many deletions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Layers

namespace Matching

variable (e : Matching)

/-- The set of edges indexed by `S` meets every product cylinder of unbounded height. -/
def Frequent (S : Set ℕ) : Prop :=
  ∀ s t, High (cyl s) (cyl t) → ∃ i ∈ S, e.edge i ∈ cyl s ×ˢ cyl t

theorem Frequent.mono {e : Matching} {S T : Set ℕ} (h : e.Frequent S) (hst : S ⊆ T) :
    e.Frequent T := by
  intro s t ht
  obtain ⟨i, hi, hm⟩ := h s t ht
  exact ⟨i, hst hi, hm⟩

theorem closed_subgraph (h : ∀ i, i ≤ height (e.edge i)) {A : Set (X × X)}
    (ha : A ⊆ range e.edge) : IsClosed A := by
  apply isOpen_compl_iff.mp
  refine isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_
  have hc : (A ∩ e.edge '' Iic (height p)).Finite :=
    ((finite_Iic _).image _).subset inter_subset_right
  refine ⟨(height ⁻¹' {height p}) \ (A ∩ e.edge '' Iic (height p)), ?_,
    ((isOpen_discrete _).preimage continuous_height).sdiff hc.isClosed, rfl, fun h ↦ hp h.1⟩
  rintro q ⟨hq, hq'⟩ hqA
  obtain ⟨i, rfl⟩ := ha hqA
  exact hq' ⟨hqA, i, (h i).trans_eq hq, rfl⟩

theorem discrete_subgraph (h : ∀ i, i ≤ height (e.edge i)) {A : Set (X × X)}
    (ha : A ⊆ range e.edge) : IsDiscrete A :=
  isDiscrete_iff_forall_mem_exists_isClosed.mpr fun B hb ↦
    ⟨B, e.closed_subgraph h (hb.trans ha), inter_eq_left.mpr hb⟩

/-- Every submatching is closed discrete in the product. -/
theorem closed_discrete (h : ∀ i, i ≤ height (e.edge i)) (S : Set ℕ) :
    IsClosed (e.edge '' S) ∧ IsDiscrete (e.edge '' S) :=
  ⟨e.closed_subgraph h (image_subset_range _ _),
    e.discrete_subgraph h (image_subset_range _ _)⟩

end Matching

/-- The edges retained after selecting one color and discarding a set of indices. -/
def retain (f : ℕ → Bool) (c : Bool) (A : Set ℕ) : Set ℕ :=
  {n | f n = c ∧ n ∉ A}

theorem Selection.frequent {D E : Set X} {r : ℕ → Request D E}
    (e : Selection r) (hr : Surjective r) (c : Bool) {A : Set ℕ} (ha : A.Finite) :
    e.toMatching.Frequent (retain (color ∘ r) c A) := by
  intro s t ht
  let f : ℕ → Request D E := fun m ↦ .inr (c, m, ⟨(s,t), ht⟩)
  have hf : Injective f := by
    intro i j he
    exact congrArg (fun p ↦ p.2.1) (Sum.inr.inj he)
  obtain ⟨_, ⟨m, rfl⟩, hm⟩ :=
    (infinite_range_of_injective hf).exists_notMem_finite (ha.image r)
  obtain ⟨n, hn⟩ := hr (f m)
  have h := e.meet n
  rw [hn] at h
  exact ⟨n, ⟨by rw [comp_apply, hn]; rfl, fun h ↦ hm ⟨n, h, hn⟩⟩, h⟩

/-- The two-color matching, with any prescribed countable dense port sets. -/
theorem exists_matching {D E : Set X} (hd : Dense D) (he : Dense E)
    (hdc : D.Countable) (hec : E.Countable) :
    ∃ (e : Matching) (f : ℕ → Bool), (range fun n ↦ (e.edge n).1) = D ∧
      (range fun n ↦ (e.edge n).2) = E ∧ (∀ i, i ≤ height (e.edge i)) ∧
      ∀ c A, A.Finite → e.Frequent (retain f c A) := by
  have := hdc.to_subtype
  have := hec.to_subtype
  obtain ⟨r, hr⟩ := schedule_exists hd E
  obtain ⟨e⟩ := exists_selection hd he r
  exact ⟨e.toMatching, color ∘ r, e.left_range hr, e.right_range hr, e.large,
    fun c _ ha ↦ e.frequent hr c ha⟩

end Layers

end TopologyByExample.ConnectedCuts
