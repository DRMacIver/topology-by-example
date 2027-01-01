/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.ScottCompactAntichains
public import TopologyByExample.Spaces.DomainTheorySpaces

/-!
# Large compact antichains under a bounded universal sequence

The complements of singletons in the Scott powerset of the naturals
converge to every point. Each late term dominates a copy of Cantor space
in a prescribed nonempty open set. The entire sequence is bounded above.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.PowerNatScottSpace

namespace TopologyByExample.OpenProblems.Scott6120.Power

/-- Omit just the coordinate indexed by the term. -/
def p (n : ℕ) : PowerNatScottSpace := ⟨{n}ᶜ⟩

private def pick (n k : ℕ) (b : Bool) := n + 1 + 2 * k + b.toNat

private def branch (n : ℕ) (f : ℕ → Bool) : PowerNatScottSpace :=
  ⟨Iio n ∪ range fun k ↦ pick n k (f k)⟩

private theorem continuous_branch (n : ℕ) : Continuous (branch n) := by
  rw [continuous_def]
  intro U hu
  rw [isOpen_iff_forall_mem_open]
  intro f hf
  obtain ⟨F, hs, hF⟩ := hu (branch n f) hf
  have coord (i : ℕ) : IsOpen {g | i ∈ (branch n g).val} := by
    rw [isOpen_iff_forall_mem_open]
    intro g hg
    rcases (show i ∈ (branch n g).val from hg) with hi | ⟨k, rfl⟩
    · exact ⟨univ, fun _ _ ↦ Or.inl hi, isOpen_univ, trivial⟩
    refine ⟨(fun h : ℕ → Bool ↦ h k) ⁻¹' {g k}, ?_,
      (isOpen_discrete _).preimage (continuous_apply k), rfl⟩
    intro h hh
    exact Or.inr ⟨k, congrArg (pick n k) (show h k = g k from hh)⟩
  refine ⟨⋂ i ∈ F, {g | i ∈ (branch n g).val}, fun g hg ↦ hF (branch n g)
    (fun i hi ↦ mem_iInter₂.mp hg i hi), isOpen_biInter_finset fun i _ ↦ coord i,
    mem_iInter₂.mpr fun i hi ↦ hs hi⟩

private theorem eq_of_le (n : ℕ) {f g} (h : SpecLE (branch n f) (branch n g)) : f = g := by
  funext k
  have hh := specLE_iff.mp h (show pick n k (f k) ∈ (branch n f).val from
    Or.inr (mem_range_self k))
  rcases hh with hlt | ⟨l, hl⟩
  · change pick n k (f k) < n at hlt
    unfold pick at hlt
    omega
  change pick n l (g l) = pick n k (f k) at hl
  have he : l = k := by
    unfold pick at hl
    cases h₁ : g l <;> cases h₂ : f k <;> simp [h₁, h₂] at hl <;> omega
  subst l
  unfold pick at hl
  cases h₁ : g k <;> cases h₂ : f k <;> simp_all

/-- Even a second-countable locally compact Scott dcpo admits this
pattern of compact antichains under a universal sequence. -/
theorem example_sequence :
    SecondCountableTopology PowerNatScottSpace ∧ FirstCountableTopology PowerNatScottSpace ∧
    LocallyCompactSpace PowerNatScottSpace ∧ ScottTopologySpace PowerNatScottSpace ∧
    DSpace PowerNatScottSpace ∧ (∀ i j, i ≠ j → ¬ SpecLE (p i) (p j)) ∧
    (∀ y, Tendsto p atTop (𝓝 y)) ∧ (∃ z, ∀ i, SpecLE (p i) z) ∧
    ∀ V, IsOpen V → V.Nonempty → ∀ᶠ n in atTop, LargeBelow V (p n) := by
  refine ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    fun i j h he ↦ specLE_iff.mp he (show j ∈ (p i).val from Ne.symm h) rfl, ?_,
    ⟨⟨univ⟩, fun _ ↦ specLE_iff.mpr (subset_univ _)⟩, ?_⟩
  · intro y
    refine tendsto_nhds.mpr fun U hu hy ↦ ?_
    obtain ⟨F, -, hF⟩ := hu y hy
    obtain ⟨m, hm⟩ := F.finite_toSet.bddAbove
    exact (eventually_gt_atTop m).mono fun n hn ↦ hF _ (fun i hi ↦ (lt_of_le_of_lt (hm hi) hn).ne)
  rintro V hv ⟨y, hy⟩
  obtain ⟨F, -, hF⟩ := hv y hy
  obtain ⟨m, hm⟩ := F.finite_toSet.bddAbove
  filter_upwards [eventually_gt_atTop m] with n hn
  refine ⟨range (branch n), isCompact_range (continuous_branch n), ?_, ?_, ?_⟩
  · rintro _ ⟨f, rfl⟩
    refine ⟨hF _ (fun i hi ↦ Or.inl (lt_of_le_of_lt (hm hi) hn)), specLE_iff.mpr ?_⟩
    rintro i (hi | ⟨k, rfl⟩)
    · exact (show i < n from hi).ne
    change pick n k (f k) ≠ n
    unfold pick
    omega
  · rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ hne h
    exact hne (congrArg _ (eq_of_le n h))
  have hinj : Function.Injective (branch n) :=
    fun _ _ h ↦ eq_of_le n (h ▸ specLE_refl _)
  simpa [Cardinal.mk_arrow, Cardinal.two_power_aleph0] using
    (mk_range_eq_of_injective hinj).ge

end TopologyByExample.OpenProblems.Scott6120.Power
