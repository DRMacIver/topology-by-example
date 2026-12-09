/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import Mathlib.Topology.Order.ScottTopology

/-!
# Order-theoretic vocabulary for TBE-OP-3854

Named versions of the notions that the statement
`RecentProgress2.MartinReedScottDomainGDeltaMaximalNoMeasurement` introduces through local `let`
bindings: directed sets, suprema, compact elements, the Scott topology, maximal elements and
measurements (in Martin's sense: a Scott-continuous map to `[0, ∞)` with the reverse order which
vanishes exactly on the maximal elements and measures them). The lemma `of_structured` reduces the
statement to these named notions.

The directed sets, suprema and Scott topology agree with Mathlib's `DirectedOn`, `IsLUB` and
`Topology.scott D univ` (`isDir_iff`, `hasSup_iff_isLUB`, `scottTop_eq_scott`). Mathlib's
`CompleteLattice.IsCompactElement` is the same notion of compact element for complete lattices,
which the domain used here is not. The same `let`-bound notions occur in
`RecentProgress2.IsScottDomainRepresentable`; the library's topological treatment of dcpos
(through the specialization order) is in `TopologyByExample.Theorems.DomainTheoryLandmarks`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3854

variable {D : Type*} [PartialOrder D]

/-- A directed set: nonempty, and any two members have an upper bound in the set. -/
def IsDir (S : Set D) : Prop :=
  S.Nonempty ∧ ∀ a ∈ S, ∀ b ∈ S, ∃ c ∈ S, a ≤ c ∧ b ≤ c

/-- `s` is the least upper bound of `S`. -/
def HasSup (S : Set D) (s : D) : Prop :=
  (∀ a ∈ S, a ≤ s) ∧ ∀ u : D, (∀ a ∈ S, a ≤ u) → s ≤ u

/-- A compact (finite) element: whenever it lies below the supremum of a directed set, it lies
below a member of the set. -/
def IsCompactEl (k : D) : Prop :=
  ∀ S : Set D, ∀ s : D, IsDir S → HasSup S s → k ≤ s → ∃ a ∈ S, k ≤ a

/-- Scott-open sets: upper sets that are inaccessible by suprema of directed sets. -/
def IsScottOpen (U : Set D) : Prop :=
  (∀ a ∈ U, ∀ b : D, a ≤ b → b ∈ U) ∧
    ∀ S : Set D, ∀ s : D, IsDir S → HasSup S s → s ∈ U → (S ∩ U).Nonempty

variable (D) in
/-- The Scott topology, with the same open sets as the one in the statement. -/
@[instance_reducible]
def scottTop : TopologicalSpace D where
  IsOpen := IsScottOpen
  isOpen_univ := ⟨fun _ _ _ _ => trivial, fun _ _ hS _ _ =>
    let ⟨a, ha⟩ := hS.1; ⟨a, ha, trivial⟩⟩
  isOpen_inter := fun _ _ hU hV =>
    ⟨fun a ha b hab => ⟨hU.1 a ha.1 b hab, hV.1 a ha.2 b hab⟩,
     fun S s hS hs hUV =>
      let ⟨a, haS, haU⟩ := hU.2 S s hS hs hUV.1
      let ⟨b, hbS, hbV⟩ := hV.2 S s hS hs hUV.2
      let ⟨c, hcS, hac, hbc⟩ := hS.2 a haS b hbS
      ⟨c, hcS, hU.1 a haU c hac, hV.1 b hbV c hbc⟩⟩
  isOpen_sUnion := fun _ h𝒮 =>
    ⟨fun a ⟨U, hU, haU⟩ b hab => ⟨U, hU, (h𝒮 U hU).1 a haU b hab⟩,
     fun S s hS hs ⟨U, hU, hsU⟩ =>
      let ⟨a, haS, haU⟩ := (h𝒮 U hU).2 S s hS hs hsU
      ⟨a, haS, U, hU, haU⟩⟩

variable (D) in
/-- The maximal elements. -/
def maxD : Set D := {d : D | ∀ e : D, d ≤ e → e = d}

/-- Martin's measurements whose kernel is the set of maximal elements, as in the statement. -/
def IsMaxMeasurement (μ : D → ℝ) : Prop :=
  (∀ d : D, 0 ≤ μ d) ∧
    (∀ a b : D, a ≤ b → μ b ≤ μ a) ∧
    (∀ (S : Set D) (s : D), IsDir S → HasSup S s →
      ∀ ε : ℝ, 0 < ε → ∃ a ∈ S, μ a < μ s + ε) ∧
    (∀ d : D, μ d = 0 ↔ d ∈ maxD D) ∧
    (∀ d ∈ maxD D, ∀ U : Set D, IsScottOpen U → d ∈ U →
      ∃ ε : ℝ, 0 < ε ∧ ∀ a : D, a ≤ d → μ a < ε → a ∈ U)

/-! ### Comparison with Mathlib's order-theoretic notions -/

/-- Directed sets are Mathlib's nonempty `DirectedOn (· ≤ ·)` sets. -/
theorem isDir_iff {S : Set D} : IsDir S ↔ S.Nonempty ∧ DirectedOn (· ≤ ·) S := by
  refine and_congr_right fun _ => ?_
  exact ⟨fun h a ha b hb => by obtain ⟨c, hc, hac, hbc⟩ := h a ha b hb; exact ⟨c, hc, hac, hbc⟩,
    fun h a ha b hb => by obtain ⟨c, hc, hac, hbc⟩ := h a ha b hb; exact ⟨c, hc, hac, hbc⟩⟩

/-- Suprema are Mathlib's least upper bounds. -/
theorem hasSup_iff_isLUB {S : Set D} {s : D} : HasSup S s ↔ IsLUB S s :=
  ⟨fun h => ⟨h.1, fun _ hu => h.2 _ hu⟩, fun h => ⟨h.1, fun _ hu => h.2 hu⟩⟩

/-- Scott-open sets are the open sets of Mathlib's Scott topology `Topology.scott D univ`. -/
theorem isScottOpen_iff_isOpen_scott {U : Set D} :
    IsScottOpen U ↔ @IsOpen D (Topology.scott D univ) U := by
  let := Topology.scott D univ
  have : Topology.IsScott D univ := ⟨rfl⟩
  rw [Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ)]
  refine and_congr ⟨fun h a b hab ha => h a ha b hab, fun h a ha b hab => h hab ha⟩ ?_
  refine ⟨fun h d _ hne hd s hs hsU => h d s (isDir_iff.2 ⟨hne, hd⟩) (hasSup_iff_isLUB.2 hs) hsU,
    fun h S s hS hs hsU => ?_⟩
  exact h (mem_univ S) (isDir_iff.1 hS).1 (isDir_iff.1 hS).2 (hasSup_iff_isLUB.1 hs) hsU

variable (D) in
/-- The Scott topology of the statement is Mathlib's Scott topology `Topology.scott D univ`. -/
theorem scottTop_eq_scott : scottTop D = Topology.scott D univ :=
  TopologicalSpace.ext <| funext fun _ => propext isScottOpen_iff_isOpen_scott

/-- The statement of TBE-OP-3854, from a witness described with the named notions. -/
theorem of_structured (D : Type) [PartialOrder D]
    (h1 : ∀ S : Set D, IsDir S → ∃ s, HasSup S s)
    (h2 : ∀ S : Set D, (∃ u : D, ∀ a ∈ S, a ≤ u) → ∃ s, HasSup S s)
    (h3 : ∀ d : D, IsDir {k : D | IsCompactEl k ∧ k ≤ d} ∧
      HasSup {k : D | IsCompactEl k ∧ k ≤ d} d)
    (h4 : @IsGδ D (scottTop D) (maxD D))
    (h5 : ¬ ∃ μ : D → ℝ, IsMaxMeasurement μ) :
    OpenProblems.RecentProgress2.MartinReedScottDomainGDeltaMaximalNoMeasurement :=
  ⟨D, inferInstance, h1, h2, h3, h4, h5⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3854
