/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Expanded.Twins
public import TopologyByExample.Theorems.QuasiPolish

/-!
# Why the cardinal bound in the predecessor lemma matters

On the tagged space of PR 3112 with no distinguished labels,
convergent play holds outright, even quasi-Polishness. Yet a compact
set cannot be covered by countably many principal upper sets. Under
either small uniformity even one family of size ℵ₁ resists this cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.QuasiTwins.Untagged

open CardinalCharacteristics
open scoped Cardinal

/-- Turn off the tags. All singleton letter choices remain. -/
abbrev X := Space ∅

/-- A nonempty compact level with no countable cover by principal upper sets. -/
def base : Set X := {x | x.t ≤ 0}

theorem compact : IsCompact base := compact_level zero_lt_one

/-- A point of the base for every possible sequence of letters. -/
def pt (z : Label) : X where
  t := 0
  T i := {z i}
  R := ∅
  low := le_rfl
  high := zero_lt_one
  nonempty _ := Finset.singleton_nonempty _
  bound i := by simp [cap]
  fits _ h := h.elim
  mono := ⟨true, fun _ h ↦ h.elim⟩

/-- A compact level cannot be covered by countably many principal upper sets,
even if the generators may be anywhere in the space. -/
theorem escapes (f : ℕ → X) : ∃ x ∈ base, ∀ n, ¬SpecLE (f n) x := by
  have out (n) : ∃ a, a ∉ (f n).T n := by
    by_contra! h
    exact cap_proper (f n) n (Finset.eq_univ_iff_forall.mpr h)
  choose z hz using out
  exact ⟨pt z, le_refl (0 : ℝ), fun n h ↦ hz n ((spec.mp h).2.1 n (Finset.mem_singleton_self _))⟩

private abbrev Index := ℚ × (Σ n : ℕ, (i : Fin n) → Finset (Alphabet i))

private def test (p : Index) : Set X :=
  {x | x.t < (p.1 : ℝ)} ∩ ⋂ i : Fin p.2.1, {x | x.T i ⊆ p.2.2 i}

theorem second : SecondCountableTopology X := by
  have h : IsTopologicalBasis (range test) := by
    apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨p, rfl⟩
      exact (isOpen_lt _).inter (isOpen_iInter_of_finite fun _ ↦ isOpen_coord _ _)
    intro x U hx hu
    obtain ⟨r, n, F, hr, -, hs⟩ := basic (hu.mem_nhds hx)
    obtain ⟨s, h₁, h₂⟩ := exists_rat_btwn hr
    let p : Index := (s, ⟨n, fun i ↦ x.T i⟩)
    refine ⟨test p, mem_range_self _, ⟨h₁, mem_iInter.mpr fun _ ↦ Finset.Subset.refl _⟩,
      fun y hy ↦ hs ⟨hy.1.trans h₂, fun i hi ↦ ?_, fun q _ ↦ ?_⟩⟩
    · exact mem_iInter.mp hy.2 ⟨i, hi⟩
    exact q.1.property.elim
  exact h.secondCountableTopology (countable_range _)

theorem properties :
    DSpace X ∧ ScottTopologySpace X ∧ LocallyCompactSpace X ∧ CoherentSpace X ∧
      SecondCountableTopology X ∧ QuasiPolishSpace X ∧ ConvergentlyStronglyChoquetSpace X := by
  have : SecondCountableTopology X := second
  have : DSpace X := dSpace
  have : T0Space X := t0Space
  have : ScottTopologySpace X := scott (by intro T _; simp)
  have : LocallyCompactSpace X := locallyCompactSpace
  have : SoberSpace X := FirstCountableScott.soberSpace
  have : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
  have hg := (quasiMetrizable_of_secondCountable (X := X)).convergentlyStronglyChoquet
  exact ⟨dSpace, inferInstance, locallyCompactSpace, coherent, second,
    QuasiPolishSpace.game_iff.mpr ⟨second, t0Space, hg⟩, hg⟩

theorem small_failure (h : meagreUniformityNumber = ℵ₁ ∨ nullUniformityNumber = ℵ₁) :
    ∃ g : OmegaOne → X, (∀ a, g a ∈ base) ∧ ∀ f : ℕ → X, ∃ a, ∀ n, ¬SpecLE (f n) (g a) := by
  obtain ⟨z, hz⟩ := h.elim escape_nonmeagre escape_nonnull
  refine ⟨pt ∘ z, fun _ ↦ le_refl (0 : ℝ), fun f ↦ ?_⟩
  let T : Box := fun i ↦ (f (Nat.unpair i).1).T i
  have ht : Slim T := fun i ↦ slim _ i
  obtain ⟨b, hb⟩ := hz T ht
  refine ⟨b, fun j he ↦ hb j fun i hi ↦ ?_⟩
  unfold T
  rw [hi]
  exact (spec.mp he).2.1 i (Finset.mem_singleton_self _)

end TopologyByExample.QuasiTwins.Untagged
