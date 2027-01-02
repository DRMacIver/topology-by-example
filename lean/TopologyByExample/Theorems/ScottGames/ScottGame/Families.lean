/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Scales
public import TopologyByExample.Theorems.ScottGames.ScottGame.LuzinExample

/-!
# Closed families of subsets of the countable ordinals

A failed countable lower cover in any core-compact Scott space yields
a purely combinatorial obstruction. At each rational level we have
a closed hereditary family of subsets of ω₁. Between any two levels
there is room to take unions along a subsequence. No single level
covers ω₁ by countably many of its members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame

open SequentialScott.Tokens

/-- The covering assertion, including families with repetitions. -/
def SmallCovers : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [ScottTopologySpace X] [CoreCompactSpace X]
    (K U : Set X), WayBelowOpen K U → IsOpen U →
      ∀ f : OmegaOne → X, (∀ i, f i ∈ K) →
        ∃ z : ℕ → X, (∀ n, z n ∈ U) ∧ ∀ i, ∃ n, SpecLE (z n) (f i)

/-- A combinatorial obstruction with no topology on the index set.
Closedness is expressed by membership limits in the full cube. -/
structure CoverFamilies where
  /-- The family at each rational threshold. -/
  allow : ℚ → Set OmegaOne → Prop
  /-- Each family is hereditary, and higher thresholds are more restrictive. -/
  restrict : ∀ {s t D E}, s ≤ t → D ⊆ E → allow t E → allow s D
  /-- Singletons are always allowed. -/
  one : ∀ s a, allow s {a}
  /-- Compactness of the families. -/
  limit : ∀ {s} {ι : Type} (f : Ultrafilter ι) (E : ι → Set OmegaOne),
    (∀ i, allow s (E i)) → allow s (limSet f E)
  /-- At a lower threshold, an infinite subfamily can be combined. -/
  thin : ∀ {s t}, s < t → ∀ E : ℕ → Set OmegaOne, (∀ n, allow t (E n)) →
    ∀ S : Set ℕ, S.Infinite → ∃ T ⊆ S, T.Infinite ∧ allow s (⋃ i ∈ T, E i)
  /-- No level admits a countable cover of all the indices. -/
  misses : ∀ s (E : ℕ → Set OmegaOne), (∀ n, allow s (E n)) → ∃ a, ∀ n, a ∉ E n

namespace CoverFamilies

variable {X : Type*} [TopologicalSpace X] {K U : Set X}

private def centered (f : OmegaOne → X) (W : Set X) (E : Set OmegaOne) : Prop :=
  ∀ F : Finset OmegaOne, (∀ a ∈ F, a ∈ E) → ∃ z ∈ W, ∀ a ∈ F, SpecLE z (f a)

private theorem bounds {f : OmegaOne → X} {E : Set OmegaOne}
    (h : centered f K E) (hk : WayBelowOpen K U) :
    ∃ z ∈ U, ∀ a ∈ E, SpecLE z (f a) := by
  let A (i : E) := closure ({f i.val} : Set X)
  have hfin (F : Finset E) : (K ∩ ⋂ i ∈ F, A i).Nonempty := by
    obtain ⟨z, hz, he⟩ := h (F.image Subtype.val) (by
      intro a ha
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp ha
      exact i.property)
    exact ⟨z, hz, mem_iInter₂.mpr fun i hi ↦ he _ (Finset.mem_image_of_mem _ hi)⟩
  obtain ⟨z, hz, he⟩ := closed_inter hk A (fun _ ↦ isClosed_closure) hfin
  exact ⟨z, hz, fun i hi ↦ mem_iInter.mp he ⟨i, hi⟩⟩

private theorem combine [ScottTopologySpace X] [CoreCompactSpace X]
    {f : OmegaOne → X} (hk : WayBelowOpen K U) (hu : IsOpen U) (E : ℕ → Set OmegaOne)
    (h : ∀ n, centered f K (E n)) (S : Set ℕ) (hs : S.Infinite) :
    ∃ T ⊆ S, T.Infinite ∧ centered f U (⋃ i ∈ T, E i) := by
  obtain ⟨L, -, hkl, hlu⟩ := CoreCompactSpace.interpolate hu hk
  choose d hd hle using fun n ↦ bounds (h n) hkl
  let e := hs.natEmbedding _
  obtain ⟨z, hz, he⟩ := CoherentScott.exists_lower_bound hu hlu
    (fun i ↦ d (e i).val) (fun i ↦ hd _)
  let A := {i | SpecLE z (d (e i).val)}
  have ha : A.Infinite := infinite_of_forall_exists_gt fun n ↦ by
    obtain ⟨j, hj, h⟩ := he (n + 1)
    exact ⟨j, h, hj⟩
  refine ⟨(Subtype.val ∘ e) '' A, fun _ ⟨i, _, hi⟩ ↦ hi ▸ (e i).property,
    ha.image ((Subtype.val_injective.comp e.injective).injOn), ?_⟩
  intro F hf
  refine ⟨z, hz, fun a hfa ↦ ?_⟩
  obtain ⟨_, ⟨i, hi, rfl⟩, hia⟩ := mem_iUnion₂.mp (hf a hfa)
  exact SpecLE.trans hi (hle _ _ hia)

/-- Extract the families from an arbitrary failed countable lower cover.
The ambient presentation can live in a higher universe. -/
theorem of_failure [ScottTopologySpace X] [CoreCompactSpace X]
    (hk : WayBelowOpen K U) (hu : IsOpen U) {f : OmegaOne → X} (hf : ∀ i, f i ∈ K)
    (hn : ¬∃ z : ℕ → X, (∀ n, z n ∈ U) ∧ ∀ i, ∃ n, SpecLE (z n) (f i)) :
    Nonempty CoverFamilies := by
  obtain ⟨L, hl, hd⟩ := scale ℚ hu hk
  refine ⟨⟨fun s ↦ centered f (L s), ?_, ?_, ?_,
    fun {s t} h ↦ combine (hd s t h) (hl s).1, ?_⟩⟩
  · intro s t A B h hsub hb F hF
    obtain ⟨z, hz, he⟩ := hb F (fun _ hi ↦ hsub (hF _ hi))
    have hst : L t ⊆ L s := h.eq_or_lt.elim (fun e ↦ e ▸ Subset.rfl) fun e ↦ (hd s t e).1
    exact ⟨z, hst hz, he⟩
  · intro s a F hF
    refine ⟨f a, (hl s).2.1.1 (hf a), fun i hi ↦ ?_⟩
    rw [mem_singleton_iff.mp (hF i hi)]
    exact specLE_refl _
  · intro s ι g E h F hF
    have he : ∀ᶠ i in (g : Filter ι), ∀ a ∈ (F : Set OmegaOne), a ∈ E i :=
      (eventually_all_finite F.finite_toSet).mpr fun a ha ↦ hF a ha
    obtain ⟨i, hi⟩ := he.exists
    exact h i F hi
  intro s E h
  choose z hz he using fun n ↦ bounds (h n) (hl s).2.2
  by_contra! hcov
  apply hn
  refine ⟨z, hz, fun a ↦ ?_⟩
  obtain ⟨n, hna⟩ := hcov a
  exact ⟨n, he n a hna⟩

theorem of_not_small (h : ¬SmallCovers) : Nonempty CoverFamilies := by
  unfold SmallCovers at h
  push Not at h
  obtain ⟨X, _, _, _, K, U, hk, hu, f, hf, hn⟩ := h
  exact of_failure hk hu hf (by simpa using hn)

end CoverFamilies

end TopologyByExample.ScottGame
