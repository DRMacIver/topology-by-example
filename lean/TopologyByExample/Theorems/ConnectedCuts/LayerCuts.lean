/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.LayerQuotient
public import Mathlib.Topology.MetricSpace.Polish

/-!
# Splitting all binary cuts of a closed discrete matching

The high-edge construction works for any two prescribed countable dense
port sets. Even after finitely many deletions, either color alone gives
a hyperconnected quotient. As a consequence, no
nonconstant continuous binary function can agree on all surviving edges.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Layers

namespace Matching

/-- A function agrees across an edge. -/
def Agrees (e : Matching) {Y : Type*} (g : Source → Y) (n : ℕ) : Prop :=
  g (.inl (e.edge n).1) = g (.inr (e.edge n).2)

theorem Frequent.constant {e : Matching} {S : Set ℕ} (hf : e.Frequent S)
    {Y : Type*} [TopologicalSpace Y] [T2Space Y] {g : Source → Y} (hg : Continuous g)
    (ha : ∀ i ∈ S, e.Agrees g i) (x y : Source) : g x = g y := by
  by_contra h
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation h
  have hs (W : Set Y) : e.Saturated S (g ⁻¹' W) := by
    intro i hi
    simp only [mem_preimage]
    rw [show g (.inl (e.edge i).1) = g (.inr (e.edge i).2) from ha i hi]
  obtain ⟨z, hz, hw⟩ :=
    hf.inter (hu.preimage hg) (hv.preimage hg) ⟨x, hx⟩ ⟨y, hy⟩ (hs U) (hs V)
  exact disjoint_left.mp hd hz hw

theorem infinite_cuts {e : Matching} {f : ℕ → Bool}
    (hf : ∀ c (A : Set ℕ), A.Finite → e.Frequent (retain f c A))
    {Y : Type*} [TopologicalSpace Y] [T2Space Y] {g : Source → Y} (hg : Continuous g)
    {x y : Source} (hxy : g x ≠ g y) (c : Bool) :
    {i | f i = c ∧ ¬ e.Agrees g i}.Infinite := by
  intro h
  apply hxy
  apply (hf c _ h).constant hg _ x y
  exact fun i hi ↦ by_contra fun hn ↦ hi.2 ⟨hi.1, hn⟩

/-- The geometric conclusions for the submatching on `S`. -/
def Good (e : Matching) (S : Set ℕ) : Prop :=
  IsClosed (e.edge '' S) ∧ IsDiscrete (e.edge '' S) ∧
    Dense ((fun i ↦ (e.edge i).1) '' S) ∧ Dense ((fun i ↦ (e.edge i).2) '' S) ∧
    Infinite (e.Space S) ∧ T1Space (e.Space S) ∧ IrreducibleSpace (e.Space S)

theorem Frequent.good {e : Matching} {S : Set ℕ} (hf : e.Frequent S)
    (hl : ∀ i, i ≤ height (e.edge i)) : e.Good S :=
  ⟨(e.closed_discrete hl S).1, (e.closed_discrete hl S).2, hf.left_dense, hf.right_dense,
    e.infinite S, e.t1 S, hf.irreducible⟩

end Matching

/-- A closed discrete matching with hyperconnected quotients, stable under
finite deletions even after choosing just one of two colors. Every nonconstant
continuous binary function cuts infinitely many pairs of each color. -/
theorem exists_hyperconnected_matching {D E : Set X} (hd : Dense D) (he : Dense E)
    (hdc : D.Countable) (hec : E.Countable) :
    ∃ (e : Matching) (f : ℕ → Bool), (range fun n ↦ (e.edge n).1) = D ∧
      (range fun n ↦ (e.edge n).2) = E ∧
      (∀ A : Set ℕ, A.Finite → e.Good Aᶜ ∧ ∀ c, e.Good (retain f c A)) ∧
      ∀ g : Source → Bool, Continuous g → ∀ x y, g x ≠ g y →
        ∀ c, {i | f i = c ∧ ¬ e.Agrees g i}.Infinite := by
  obtain ⟨e, f, h₁, h₂, hl, hf⟩ := exists_matching hd he hdc hec
  exact ⟨e, f, h₁, h₂, fun A ha ↦
    ⟨((hf false A ha).mono (fun _ hi ↦ hi.2)).good hl, fun c ↦ (hf c A ha).good hl⟩,
    fun _ hg _ _ hxy ↦ Matching.infinite_cuts hf hg hxy⟩

theorem polish_source : PolishSpace Source := inferInstance

/-- A closed discrete matching in the Polish sum with a hyperconnected quotient,
still hyperconnected after deleting any finite set in either color. -/
theorem exists_matching_sum :
    ∃ (e : Matching) (f : ℕ → Bool), e.Good univ ∧
      ∀ A : Set ℕ, A.Finite → e.Good Aᶜ ∧ ∀ c, e.Good (retain f c A) := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  obtain ⟨e, f, _, _, h, _⟩ := exists_hyperconnected_matching hd hd hc hc
  exact ⟨e, f, by simpa using (h ∅ finite_empty).1, h⟩

/-- A closed inverse image of a proper dense set obstructs quotientness. -/
theorem not_quotient_of_closed_dense_preimage {Y Z : Type*} [TopologicalSpace Y]
    [TopologicalSpace Z] {g : Y → Z} {D : Set Z} (hd : Dense D) (hne : D ≠ univ)
    (hc : IsClosed (g ⁻¹' D)) : ¬ IsQuotientMap g := by
  intro h
  exact hne ((h.isClosed_preimage.mp hc).closure_eq.symm.trans hd.closure_eq)

end Layers

end TopologyByExample.ConnectedCuts
