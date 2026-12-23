/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Theorems.BorelGuesses.UniversalSequences
import TopologyByExample.Forcing.Universe.OpenCells
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations

/-!
# Topological properties of universes: Borel guesses and `Q`-sets

The rule `~WB, Hu => ~E`, for the lists in `notes/forcing/universe-principles.yaml`. Moreover `E` is
equivalent to the form of `WB` for countable unions of closed sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-- Rule `~WB, Hu => ~E`. -/
theorem not_WB_and_Hu_imp_not_E (h : ¬BorelGuessesMissed) (hb : Hu) : ¬E := fun hE ↦
  E_iff.mp hE (exists_isQSubset_of_not_borelGuessesMissed h (Hu_iff.mp hb))

/-- If guesses by countable unions of closed sets are missed, then there is no uncountable
`Q`-set. -/
theorem not_isQSubset_of_fSigmaGuessesMissed (h : FSigmaGuessesMissed) {Q : Set (ℕ → Bool)}
    (hQ : ¬Q.Countable) : ¬IsQSubset Q := by
  intro hQs
  obtain ⟨x⟩ : Nonempty (OrdinalCombinatorics.OmegaOne ↪ Q) := by
    rw [← Cardinal.le_def]
    refine (by simp [OrdinalCombinatorics.OmegaOne, RudinDowker.Index] :
      #OrdinalCombinatorics.OmegaOne = ℵ₁).trans_le ?_
    rw [← succ_aleph0]
    exact Order.succ_le_of_lt (not_le.mp fun h ↦ hQ (le_aleph0_iff_set_countable.mp h))
  obtain ⟨g, hg⟩ := h (fun γ m ↦ {d | ∀ n, d (Nat.pair m
      (Encodable.encode (List.ofFn fun i : Fin n ↦ (x γ).val i))) = false}) fun γ m ↦ by
    simp only [ofPred_forall]
    exact isClosed_iInter fun n ↦ isClosed_eq (continuous_apply _) continuous_const
  obtain ⟨F, hF, hFg⟩ := hQs ((fun γ ↦ (x γ).val) '' {γ | g γ = true}) (by
    rintro _ ⟨γ, -, rfl⟩
    exact (x γ).property)
  obtain ⟨d, hd⟩ := OpenCells.exists_codedSet hF
  obtain ⟨γ, hγ⟩ := hg d
  refine hγ ?_
  have hi : Function.Injective fun γ ↦ (x γ).val := Subtype.val_injective.comp x.injective
  change γ ∈ {γ | g γ = true} ↔ (x γ).val ∈ OpenCells.codedSet d
  rw [← hi.mem_set_image, hFg, hd, mem_iUnion, mem_iUnion]
  exact exists_congr fun n ↦ and_iff_left (x γ).property

/-- `E` holds if and only if guesses by countable unions of closed sets are missed. -/
theorem E_iff_fSigmaGuessesMissed : E ↔ FSigmaGuessesMissed := by
  refine ⟨fun hE ↦ not_not.mp fun h ↦ ?_, fun h ↦ ?_⟩
  · exact E_iff.mp hE (exists_isQSubset_of_not_fSigmaGuessesMissed h)
  · exact E_iff.mpr fun ⟨_, hQ, hQs⟩ ↦ not_isQSubset_of_fSigmaGuessesMissed h hQ hQs

/-- Rule `WB => E`, through the form of `WB` for countable unions of closed sets. -/
example (h : BorelGuessesMissed) : E := E_iff_fSigmaGuessesMissed.mpr h.fSigmaGuessesMissed

end TopologyByExample.UniversePrinciple
