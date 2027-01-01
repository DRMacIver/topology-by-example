/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DomainTheorySpaces
public import Mathlib.Order.Antichain
public import Mathlib.SetTheory.Cardinal.Continuum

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

namespace TopologyByExample.PowerNatScottSpace

/-- Omit just the coordinate indexed by the term. -/
def cosingleton (n : ℕ) : PowerNatScottSpace := ⟨{n}ᶜ⟩

private def pick (n k : ℕ) (b : Bool) := n + 1 + 2 * k + b.toNat

/-- Keep all numbers below n, omit n and choose one number in each successive pair. -/
def branch (n : ℕ) (f : ℕ → Bool) : PowerNatScottSpace :=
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

private theorem read_choice {n k : ℕ} {b : Bool} {g : ℕ → Bool}
    (hh : pick n k b ∈ (branch n g).val) : b = g k := by
  rcases hh with hlt | ⟨l, hl⟩
  · change pick n k b < n at hlt
    unfold pick at hlt
    omega
  change pick n l (g l) = pick n k b at hl
  have he : l = k := by
    unfold pick at hl
    cases h : g l <;> cases b <;> simp [h] at hl <;> omega
  subst l
  unfold pick at hl
  cases h : g k <;> cases b <;> simp_all

private theorem eq_of_le (n : ℕ) {f g} (h : SpecLE (branch n f) (branch n g)) : f = g :=
  funext fun k ↦ read_choice (specLE_iff.mp h (Or.inr (mem_range_self k)))

/-- On the image each bit can be read by an open membership test for either choice. -/
theorem isEmbedding_branch (n : ℕ) : IsEmbedding (branch n) := by
  refine ⟨isInducing_iff_nhds.mpr fun f ↦ le_antisymm
    (map_le_iff_le_comap.mp ((continuous_branch n).tendsto f)) ?_,
    fun _ _ h ↦ eq_of_le n (h ▸ specLE_refl _)⟩
  intro S hS
  obtain ⟨U, hsub, hu, hf⟩ := mem_nhds_iff.mp hS
  obtain ⟨I, V, hv, hi⟩ := isOpen_pi_iff.mp hu f hf
  let F := I.image fun k ↦ pick n k (f k)
  refine mem_comap.mpr ⟨_, (isOpen_finset_upper F).mem_nhds ?_, ?_⟩
  · intro i h
    obtain ⟨k, -, rfl⟩ := Finset.mem_image.mp h
    exact Or.inr (mem_range_self k)
  · intro g hg
    apply hsub
    apply hi
    intro k hk
    have h : f k = g k := read_choice (hg (Finset.mem_image_of_mem _ hk))
    exact h ▸ (hv k hk).2

/-- Even a second-countable locally compact Scott dcpo admits this
pattern of compact antichains under a universal sequence. -/
theorem compact_antichains :
    SecondCountableTopology PowerNatScottSpace ∧ FirstCountableTopology PowerNatScottSpace ∧
    LocallyCompactSpace PowerNatScottSpace ∧ ScottTopologySpace PowerNatScottSpace ∧
    DSpace PowerNatScottSpace ∧ (∀ i j, i ≠ j → ¬ SpecLE (cosingleton i) (cosingleton j)) ∧
    (∀ y, Tendsto cosingleton atTop (𝓝 y)) ∧ (∃ z, ∀ i, SpecLE (cosingleton i) z) ∧
    (∀ n, IsEmbedding (branch n) ∧ IsCompact (range (branch n)) ∧
      range (branch n) ⊆ closure {cosingleton n} ∧
      IsAntichain SpecLE (range (branch n)) ∧ #(range (branch n)) = continuum) ∧
    ∀ V, IsOpen V → V.Nonempty → ∀ᶠ n in atTop, range (branch n) ⊆ V := by
  refine ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    fun i j h he ↦ specLE_iff.mp he (show j ∈ (cosingleton i).val from Ne.symm h) rfl, ?_,
    ⟨⟨univ⟩, fun _ ↦ specLE_iff.mpr (subset_univ _)⟩, ?_, ?_⟩
  · intro y
    refine tendsto_nhds.mpr fun U hu hy ↦ ?_
    obtain ⟨F, -, hF⟩ := hu y hy
    obtain ⟨m, hm⟩ := F.finite_toSet.bddAbove
    exact (eventually_gt_atTop m).mono fun n hn ↦ hF _ (fun i hi ↦ (lt_of_le_of_lt (hm hi) hn).ne)
  · intro n
    refine ⟨isEmbedding_branch n, isCompact_range (continuous_branch n), ?_, ?_, ?_⟩
    · rintro _ ⟨f, rfl⟩
      apply specLE_iff.mpr
      rintro i (hi | ⟨k, rfl⟩)
      · exact (show i < n from hi).ne
      change pick n k (f k) ≠ n
      unfold pick
      omega
    · rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ hne h
      exact hne (congrArg _ (eq_of_le n h))
    · simpa [Cardinal.mk_arrow, Cardinal.two_power_aleph0] using
        mk_range_eq_of_injective (isEmbedding_branch n).injective
  · rintro V hv ⟨y, hy⟩
    obtain ⟨F, -, hF⟩ := hv y hy
    obtain ⟨m, hm⟩ := F.finite_toSet.bddAbove
    filter_upwards [eventually_gt_atTop m] with n hn
    rintro _ ⟨f, rfl⟩
    exact hF _ (fun i hi ↦ Or.inl (lt_of_le_of_lt (hm hi) hn))

end TopologyByExample.PowerNatScottSpace
