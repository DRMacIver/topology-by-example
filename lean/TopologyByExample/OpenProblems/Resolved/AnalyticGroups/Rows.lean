/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.Order.Filter.AtTopBot.Finite

/-!
# Sequences crossing countably many sets

Every injective convergent sequence eventually leaves a set that contains
no such sequence. Thus a convergent injective sequence drawn from a
countable union of these sets must cross the rows at indices tending to
infinity. In a countable Hausdorff space one can choose decreasing open
neighborhoods that force the limit of any such sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.AnalyticGroups

variable {X : Type} [TopologicalSpace X]

/-- The set contains no injective sequence converging in the ambient space. -/
def NoSeq (B : Set X) : Prop :=
  ∀ (s : ℕ → X) (x : X), Injective s → (∀ n, s n ∈ B) → ¬ Tendsto s atTop (𝓝 x)

variable {B C : Set X} {x y : X} {s : ℕ → X}

/-- In a remotely sequential space a set with no injective convergent
sequence is closed. -/
theorem NoSeq.closed (h : NoSeq B) (hr : QagtPartQ3.IsRemotelySequentialSpace X) :
    IsClosed B := by
  by_contra hn
  obtain ⟨t, z, hi, ht, hl⟩ := hr B hn
  exact h t z hi ht hl

/-- The absence of injective convergent sequences passes to subsets. -/
theorem NoSeq.mono (h : NoSeq B) (hs : C ⊆ B) : NoSeq C :=
  fun t z hi ht ↦ h t z hi fun n ↦ hs (ht n)

/-- The range of a sequence without convergent subsequences contains no
injective convergent sequence. -/
theorem NoSeq.of_range {d : ℕ → X}
    (hd : ∀ x (p : ℕ → ℕ), StrictMono p → ¬ Tendsto (d ∘ p) atTop (𝓝 x)) :
    NoSeq (range d) := by
  intro t z hi ht hl
  choose k hk using ht
  have he : d ∘ k = t := funext hk
  have hki : Injective k := Injective.of_comp (f := d) (he.symm ▸ hi)
  obtain ⟨p, hp, hp'⟩ := strictMono_subseq_of_tendsto_atTop hki.nat_tendsto_atTop
  apply hd z (k ∘ p) hp'
  rw [← comp_assoc, he]
  exact hl.comp hp.tendsto_atTop

/-- Each injective convergent sequence eventually leaves the set. -/
theorem NoSeq.avoids (h : NoSeq B) (hi : Injective s) (ht : Tendsto s atTop (𝓝 x)) :
    ∀ᶠ n in atTop, s n ∉ B := by
  by_contra hn
  obtain ⟨p, hp, he⟩ := extraction_of_frequently_atTop (show ∃ᶠ n in atTop, s n ∈ B from hn)
  exact h (s ∘ p) x (hi.comp hp.injective) he (ht.comp hp.tendsto_atTop)

/-- In a countable union an injective convergent sequence must eventually
leave each finite initial segment of the rows. -/
theorem NoSeq.crosses {B : ℕ → Set X} (h : ∀ i, NoSeq (B i)) {r : ℕ → ℕ}
    (hi : Injective s) (ht : Tendsto s atTop (𝓝 x)) (hs : ∀ n, s n ∈ B (r n)) :
    Tendsto r atTop atTop := by
  refine tendsto_atTop.mpr fun b ↦ ?_
  have he : ∀ᶠ n in atTop, ∀ j < b, s n ∉ B j :=
    (eventually_all_finite (finite_lt_nat b)).mpr fun j _ ↦ (h j).avoids hi ht
  exact he.mono fun n hn ↦ le_of_not_gt fun hlt ↦ hn (r n) hlt (hs n)

/-- A decreasing list of neighborhoods whose closures have only the given
point in common. -/
structure Shrinks (x : X) (U : ℕ → Set X) : Prop where
  /-- Each member is open. -/
  «open» : ∀ n, IsOpen (U n)
  /-- Each member contains the given point. -/
  mem : ∀ n, x ∈ U n
  /-- The list decreases. -/
  anti : Antitone U
  /-- No other point belongs to every closure. -/
  unique : ∀ y, (∀ n, y ∈ closure (U n)) → y = x

/-- Countably many separations suffice in a countable Hausdorff space. -/
theorem shrinking [Countable X] [T2Space X] (x : X) : ∃ U : ℕ → Set X, Shrinks x U := by
  have : Nonempty X := ⟨x⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have aux (n : ℕ) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ (e n ∈ closure V → e n = x) := by
    by_cases h : e n = x
    · exact ⟨univ, isOpen_univ, mem_univ _, fun _ ↦ h⟩
    obtain ⟨V, W, hv, hw, hx, hy, hd⟩ := t2_separation (Ne.symm h)
    refine ⟨V, hv, hx, fun hz ↦ ?_⟩
    obtain ⟨z, hzw, hzv⟩ := mem_closure_iff.mp hz W hw hy
    exact (Set.disjoint_left.mp hd hzv hzw).elim
  choose V hv hx hy using aux
  refine ⟨fun n ↦ ⋂ j ≤ n, V j, ?_, ?_, ?_, ?_⟩
  · exact fun n ↦ (finite_le_nat n).isOpen_biInter (f := V) (fun j _ ↦ hv j)
  · exact fun n ↦ mem_iInter₂.mpr fun j _ ↦ hx j
  · exact fun _ _ h z hz ↦ mem_iInter₂.mpr fun j hj ↦ mem_iInter₂.mp hz j (hj.trans h)
  · intro y h
    obtain ⟨n, rfl⟩ := he y
    have hs : (⋂ j ≤ n, V j) ⊆ V n := fun _ hz ↦ mem_iInter₂.mp hz n le_rfl
    exact hy n (closure_mono hs (h n))

variable {U : ℕ → Set X}

/-- All the sets in the list are neighborhoods. -/
theorem Shrinks.nhds (h : Shrinks x U) (n : ℕ) : U n ∈ 𝓝 x :=
  (h.open n).mem_nhds (h.mem n)

/-- Convergence along the shrinking list determines the limit. -/
theorem Shrinks.limit (hu : Shrinks x U) {r : ℕ → ℕ} (hr : Tendsto r atTop atTop)
    (hs : ∀ n, s n ∈ U (r n)) (ht : Tendsto s atTop (𝓝 y)) : y = x := by
  apply hu.unique
  intro b
  refine isClosed_closure.mem_of_tendsto ht ?_
  exact (hr.eventually (eventually_ge_atTop b)).mono fun n hn ↦
    subset_closure (hu.anti hn (hs n))

/-- In a shrinking union of sets without injective convergent sequences
the only possible limit of such a sequence is the distinguished point. -/
theorem Shrinks.iUnion_limit (hu : Shrinks x U) {B : ℕ → Set X} (hb : ∀ n, NoSeq (B n))
    (hs : ∀ n, B n ⊆ U n) (hi : Injective s) (ht : Tendsto s atTop (𝓝 y))
    (he : ∀ n, s n ∈ ⋃ k, B k) : y = x := by
  choose r hr using fun n ↦ mem_iUnion.mp (he n)
  exact hu.limit (NoSeq.crosses hb hi ht hr) (fun n ↦ hs _ (hr n)) ht

/-- Excluding the distinguished point as a sequential limit then excludes
every injective convergent sequence in the union. -/
theorem Shrinks.iUnion (hu : Shrinks x U) {B : ℕ → Set X} (hb : ∀ n, NoSeq (B n))
    (hs : ∀ n, B n ⊆ U n) (hn : x ∉ seqClosure (⋃ n, B n)) : NoSeq (⋃ n, B n) := by
  intro t z hi he ht
  obtain rfl := hu.iUnion_limit hb hs hi ht he
  exact hn ⟨t, he, ht⟩

end TopologyByExample.OpenProblems.Resolved.AnalyticGroups
