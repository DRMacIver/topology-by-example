/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Theorems.BorelGuesses.Principle
import TopologyByExample.Forcing.Universe.OpenCells
import TopologyByExample.OpenProblems.Resolved.SubOstaszewski.Catalogue
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Theorems.QSetExtent
import TopologyByExample.Theorems.BorelGuesses.LeastNumber
import TopologyByExample.Theorems.BorelGuesses.Space

/-!
# Topological properties of universes in which Borel guesses are missed

Suppose that for each sequence of `ω₁` Borel sets of reals some sequence of `ω₁` bits is not given
by any real. This follows from `X`. We show that it implies `E`, and that together with the failure
of `O` it implies the failure of `N`: if there is a Souslin tree, then some perfectly normal
countably compact space is not compact.

For `E`, let `x γ` be distinct members of a `Q`-set. Each set of the points `x γ` is the trace of a
countable union of closed sets, and so it is given by the code of this union.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.UniverseRules

open UniverseProperty

/-- `X` implies that Borel guesses are missed. -/
theorem X_imp_borelGuessesMissed (hX : X) : BorelGuessesMissed :=
  borelGuessesMissed_of_continuum_lt (X_iff.mp hX)

/-- If Borel guesses are missed and there is a Souslin tree, then some perfectly normal countably
compact space is not compact. -/
theorem borelGuessesMissed_not_O_imp_not_N (h : BorelGuessesMissed) (hO : ¬O) : ¬N := fun hN ↦
  N_iff_catalogue.mp hN (OpenProblems.SubOstaszewski.op4864_of_exists
    (existsCountablyCompactSubOstaszewskiSpace_of_borelGuessesMissed
      (not_not.mp (mt O_iff.mpr hO)) h))

/-- Rule `X, ~O => ~N`, as a consequence of the rule for Borel guesses. -/
example (hX : X) (hO : ¬O) : ¬N :=
  borelGuessesMissed_not_O_imp_not_N (X_imp_borelGuessesMissed hX) hO

/-- The codes of the countable unions of closed sets which contain a given point form a Borel
set. -/
private theorem measurable_mem_codedSet (x : ℕ → Bool) :
    MeasurableSet {d | x ∈ OpenCells.codedSet d} :=
  measurableSet_setOfPred.mpr
    (.exists fun _ ↦ .forall fun _ ↦ BorelGuesses.measurable_eq (measurable_pi_apply _) _)

/-- If Borel guesses are missed, then there is no uncountable `Q`-set. -/
theorem not_isQSubset_of_borelGuessesMissed (h : BorelGuessesMissed) {Q : Set (ℕ → Bool)}
    (hQ : ¬Q.Countable) : ¬IsQSubset Q := by
  intro hQs
  obtain ⟨x⟩ : Nonempty (OrdinalCombinatorics.OmegaOne ↪ Q) := by
    rw [← Cardinal.le_def]
    refine (by simp [OrdinalCombinatorics.OmegaOne, RudinDowker.Index] :
      #OrdinalCombinatorics.OmegaOne = ℵ₁).trans_le ?_
    rw [← succ_aleph0]
    exact Order.succ_le_of_lt (not_le.mp fun h ↦ hQ (le_aleph0_iff_set_countable.mp h))
  obtain ⟨g, hg⟩ := h (fun γ ↦ {d | (x γ).val ∈ OpenCells.codedSet d}) fun γ ↦
    measurable_mem_codedSet _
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

/-- If Borel guesses are missed, then small separable first countable locally compact normal spaces
have countable extent. -/
theorem borelGuessesMissed_imp_E (h : BorelGuessesMissed) : E :=
  E_iff.mpr fun ⟨_, hQ, hQs⟩ ↦ not_isQSubset_of_borelGuessesMissed h hQ hQs

end TopologyByExample.UniverseRules
