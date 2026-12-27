/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleSelection

/-!
# Covers without a finite subcover suffice for U-Menger selections

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

universe u

/-- The definition using only sequences of covers with no finite subcover. -/
def Restricted (U : Filter ℕ) (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ ⦃ι : ℕ → Type u⦄ (V : ∀ n, ι n → Set X), (∀ n i, IsOpen (V n i)) →
    (∀ n x, ∃ i, x ∈ V n i) → (∀ n, ¬∃ F : Finset (ι n), ∀ x, ∃ i ∈ F, x ∈ V n i) →
    ∃ F : ∀ n, Finset (ι n), ∀ x, ∀ᶠ n in U, ∃ i ∈ F n, x ∈ V n i

/-- Fill the other positions with repetitions before selecting,
then replace the choices there by finite subcovers. -/
theorem restricted_iff {X : Type u} [TopologicalSpace X] {U : Filter ℕ} :
    Restricted U X ↔ Chooses U X := by
  classical
  refine ⟨fun h ι V ho hc ↦ ?_, fun h _ V ho hc _ ↦ h V ho hc⟩
  let Good (n) := ∃ F : Finset (ι n), ∀ x, ∃ i ∈ F, x ∈ V n i
  by_cases hg : ∀ n, Good n
  · exact ⟨fun n ↦ (hg n).choose, fun x ↦ Eventually.of_forall fun n ↦ (hg n).choose_spec x⟩
  obtain ⟨b, hb⟩ := not_forall.mp hg
  let k (n) := if Good n then b else n
  have hn (n) : ¬Good (k n) := by unfold k; split <;> assumption
  obtain ⟨G, hG⟩ := h (ι := fun n ↦ ι (k n)) (fun n ↦ V (k n))
    (fun n ↦ ho _) (fun n ↦ hc _) hn
  have aux (n) : ∃ F : Finset (ι n), ∀ x, (∃ i ∈ G n, x ∈ V (k n) i) →
      ∃ i ∈ F, x ∈ V n i := by
    by_cases he : Good n
    · exact ⟨he.choose, fun x _ ↦ he.choose_spec x⟩
    generalize G n = S
    have hk : k n = n := ite_eq_right he
    generalize k n = m at hk S ⊢
    subst m
    exact ⟨S, fun _ h' ↦ h'⟩
  choose F hF using aux
  exact ⟨F, fun x ↦ (hG x).mono fun n ↦ hF n x⟩

end TopologyByExample.MichaelScale
