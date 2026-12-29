/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSquare.SilverRecursion
public import TopologyByExample.OpenProblems.Resolved.BorelSquare.Selected

/-!
# Single selection for Borel ω-covers of the combined endpoints

All points after the stage of a matrix satisfy that stage's pattern
constraints up to finite error. Thus its diagonal contains each point
of the final set eventually, whenever the rows cover finite subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SilverSelection

open TopologicalSpace

open GammaPair SelectionPrinciples TranslatedGamma
open scoped MeasureTheory

/-- A Borel matrix on the ambient Cantor space admits a point-cofinite
diagonal whenever each row covers finite subsets of the designated set. -/
def SelectsMatrices (Y : Set Bits) : Prop :=
  ∀ U : ℕ → ℕ → Set Bits, (∀ n k, MeasurableSet[borel Bits] (U n k)) →
    Covers U Y → Chosen U Y

/-- Under CH one family admits selections on all its endpoint variants
while its free sets beat every prescribed lower bound. -/
theorem exists_family (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ S : Set Pattern, SelectsMatrices (points S) ∧
      ∀ f : ℕ → ℕ, ∃ q ∈ S, q.Thin f := by
  obtain ⟨p, href, h⟩ := refine_all hCH
  refine ⟨range p, fun U hm hc ↦ ?_, fun f ↦ ?_⟩
  · let t : Task := (fun n k ↦ ⟨U n k, hm n k⟩, fun _ ↦ 0)
    obtain ⟨a, ha⟩ := h t
    have hs : points (earlier p a) ∪ variants ((p a).point false) ⊆ points (range p) := by
      refine union_subset (points_mono ?_) (variants_subset (mem_range_self a) _)
      rintro _ ⟨i, rfl⟩
      exact mem_range_self _
    obtain ⟨f, hf⟩ := ha.select (fun n F hF hsub ↦ hc n F hF (hsub.trans hs))
    refine ⟨f, fun x hx ↦ hf x ?_⟩
    obtain ⟨_, ⟨b, rfl⟩, hy⟩ := mem_iUnion₂.mp hx
    obtain ⟨c, hc'⟩ := mem_iUnion.mp hy
    rcases lt_trichotomy b a with hb | rfl | hb
    · exact Or.inl (variants_subset (mem_earlier p hb) c hc')
    · exact Or.inr (Pattern.admits_of_variant hc')
    exact Or.inr ((href a b hb).admits (Pattern.admits_of_variant hc'))
  · obtain ⟨a, ha⟩ := h (fun _ _ ↦ ⟨∅, @MeasurableSet.empty Bits (borel Bits)⟩, f)
    exact ⟨p a, mem_range_self a, ha.thin⟩

/-- Matrix selections pass to the relative countable Borel ω-covers of
a continuous image in the real line. -/
theorem SelectsMatrices.image {Y : Set Bits} (h : SelectsMatrices Y)
    {e : Bits → ℝ} (he : Continuous e) :
    SelectionS1 (Rows ↥(e '' Y)) (SpmAndArxivSurveys.borelGammaCovers ↥(e '' Y)) := by
  classical
  let X := e '' Y
  intro U hu
  choose V hv using fun n ↦ (hu n).2.1.exists_eq_range (hu n).1.nonempty
  have hm (n k) : V n k ∈ U n := by rw [hv]; exact mem_range_self k
  have eq : borel X = (borel ℝ).comap (Subtype.val : X → ℝ) := borel_comap (f := Subtype.val)
  have hb (n k) : MeasurableSet[(borel ℝ).comap (Subtype.val : X → ℝ)] (V n k) :=
    eq ▸ BorelPowers.borel_iff.mp ((hu n).2.2 _ (hm n k))
  choose W hw hwv using fun n k ↦ MeasurableSpace.measurableSet_comap.mp (hb n k)
  let A n k := e ⁻¹' W n k
  have ha : Covers A Y := by
    intro n F hF hsub
    let lift (x : F) : X := ⟨e x, mem_image_of_mem e (hsub x.property)⟩
    let := hF.fintype
    obtain ⟨u, hu', hU⟩ := (hu n).1.finite_subset (Finset.univ.image lift)
    rw [hv] at hu'
    obtain ⟨k, rfl⟩ := hu'
    rw [← hwv] at hU
    exact ⟨k, fun x hx ↦ @hU (lift ⟨x, hx⟩) (Finset.mem_image_of_mem _ (Finset.mem_univ _))⟩
  obtain ⟨f, hf⟩ := h A (fun n k ↦ he.borel_measurable (hw n k)) ha
  let G (n : ℕ) := V n (f n)
  have hne (n) : G n ≠ univ := fun hn ↦ (hu n).1.not_univ (hn ▸ (show G n ∈ U n from hm n _))
  refine ⟨G, fun n ↦ hm n (f n), isGammaCover_range_of_eventually G hne ?_, countable_range _, ?_⟩
  · rintro ⟨_, y, hy, rfl⟩
    filter_upwards [hf y hy] with n hn
    unfold G
    rw [← hwv]
    exact hn
  rintro _ ⟨n, rfl⟩
  exact (hu n).2.2 _ (hm n (f n))

end TopologyByExample.OpenProblems.Resolved.SilverSelection
