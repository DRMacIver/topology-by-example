/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.Punctures.Tests

/-!
# Open sets protected by disjoint tails

At each point fix a compact neighborhood and a decreasing test.
An open set in each punctured neighborhood is protected if a shrinking
of the neighborhood misses a tail of every other test there. The
cutoff for a given test is shared by all those open sets. Countable
unions of such families will be used to exhaust the punctures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures

open Set Filter Cardinal Topology

variable {X I : Type} [TopologicalSpace X] {x : X}

/-- Use both tests at once. -/
def Test.join (S T : Test x) : Test x where
  sets n := S.sets n ∪ T.sets n
  mono _ _ h := union_subset_union (S.mono h) (T.mono h)
  away n := not_or.mpr ⟨S.away n, T.away n⟩
  small U hU := by
    obtain ⟨m, hm⟩ := S.small _ hU
    obtain ⟨n, hn⟩ := T.small _ hU
    exact ⟨max m n, union_subset ((S.mono (le_max_left m n)).trans hm)
      ((T.mono (le_max_right m n)).trans hn)⟩

/-- The compact neighborhoods and tests at a closed discrete family of tips. -/
structure Frame (I X : Type) [TopologicalSpace X] where
  /-- The distinguished point at each index. -/
  tip : I → X
  /-- The compact set to be punctured at the corresponding point. -/
  B : I → Set X
  /-- The decreasing sets used to test contact at each point. -/
  test : ∀ i, Test (tip i)
  inj : Function.Injective tip
  closed : ∀ A, IsClosed (tip '' A)
  card : #I ≤ ℵ₁
  compact : ∀ i, IsCompact (B i)

namespace Frame

variable (D : Frame I X)

/-- The punctured compact neighborhood. -/
def Y (i : I) : Set X := D.B i \ {D.tip i}

/-- Every countable coloring and choice of neighborhoods leaves an overlap of the
same color, with one side of this overlap inside a designated test. -/
def Meets : Prop :=
  ∀ (c p : I → ℕ) (U : I → Set X), (∀ i, U i ∈ 𝓝 (D.tip i)) →
    ∃ i j, i ≠ j ∧ c i = c j ∧ ∃ x ∈ D.Y i, x ∈ U i ∧ x ∈ (D.test j).sets (p j)

/-- On a protected family all overlaps with the tests can be removed simultaneously. -/
def Protected (G : I → Set X) : Prop :=
  ∃ (p : I → ℕ) (U : I → Set X), (∀ i, U i ∈ 𝓝 (D.tip i)) ∧
    ∀ i j, i ≠ j → ∀ x ∈ D.Y i, x ∈ U i → x ∈ G i → x ∉ (D.test j).sets (p j)

/-- A family of subsets of the punctures covered by countably many protected open
families. The open sets may extend outside the punctures. -/
def Covered (A : I → Set X) : Prop :=
  ∃ G : ℕ → I → Set X, (∀ n i, IsOpen (G n i)) ∧ (∀ n, D.Protected (G n)) ∧
    ∀ i, A i ⊆ ⋃ n, G n i

variable {D} {A A' : I → Set X}

theorem Covered.mono (h : D.Covered A) (h' : ∀ i, A' i ⊆ A i) : D.Covered A' := by
  obtain ⟨G, ho, hp, hs⟩ := h
  exact ⟨G, ho, hp, fun i ↦ (h' i).trans (hs i)⟩

theorem covered_iUnion {A : ℕ → I → Set X} (h : ∀ n, D.Covered (A n)) :
    D.Covered (fun i ↦ ⋃ n, A n i) := by
  choose G ho hp hs using h
  refine ⟨fun k ↦ G k.unpair.1 k.unpair.2, fun k ↦ ho _ _, fun k ↦ hp _ _, fun i x hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  obtain ⟨m, hm⟩ := mem_iUnion.mp (hs n i hn)
  exact mem_iUnion.mpr ⟨Nat.pair n m, by simpa using hm⟩

theorem Covered.union (h : D.Covered A) (h' : D.Covered A') :
    D.Covered (fun i ↦ A i ∪ A' i) := by
  let B (n : ℕ) := if n = 0 then A else A'
  have hb (n : ℕ) : D.Covered (B n) := by
    unfold B
    split
    · exact h
    · exact h'
  refine (covered_iUnion hb).mono fun i ↦ union_subset ?_ ?_
  · exact subset_iUnion (fun n ↦ B n i) 0
  · exact subset_iUnion (fun n ↦ B n i) 1

/-- A compact set avoiding the tip is covered. -/
theorem covered_compact [T2Space X] [NormalSpace X] (h : ∀ i, IsCompact (A i))
    (ha : ∀ i, D.tip i ∉ A i) : D.Covered A := by
  have he (i : I) : ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ D.tip i ∈ U ∧ A i ⊆ V ∧
      Disjoint U V := by
    obtain ⟨U, V, hU, hV, hi, hs, hd⟩ := normal_separation isClosed_singleton (h i).isClosed
      (disjoint_singleton_left.mpr (ha i))
    exact ⟨U, V, hU, hV, hi rfl, hs, hd⟩
  choose U V ho hv hu hs hd using he
  refine ⟨fun _ ↦ V, fun _ ↦ hv, fun _ ↦ ?_, fun i x hx ↦ mem_iUnion.mpr ⟨0, hs i hx⟩⟩
  exact ⟨fun _ ↦ 0, U, fun i ↦ (ho i).mem_nhds (hu i),
    fun i _ _ _ _ hx hy ↦ (disjoint_left.mp (hd i) hx hy).elim⟩

/-- A second collection of tests gives a protected family after applying first
countable separation to the joins. -/
theorem protected_of_tests [T1Space X] [NormalSpace X] (D : Frame I X)
    (hF : FirstCountableCwh) (S : ∀ i, Test (D.tip i)) :
    ∃ p : I → ℕ, ∀ i j, i ≠ j →
      Disjoint ((S i).sets (p i)) ((D.test j).sets (p j)) := by
  obtain ⟨p, hp⟩ := hF.select D.card D.closed D.inj fun i ↦ (S i).join (D.test i)
  exact ⟨p, fun _ _ hij ↦ (hp hij).mono subset_union_left subset_union_right⟩

end Frame

end TopologyByExample.CoherentNormality.Punctures
