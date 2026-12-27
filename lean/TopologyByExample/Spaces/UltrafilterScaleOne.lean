/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleProfiles
public import TopologyByExample.Spaces.MichaelScaleSingle

/-!
# One-coordinate products and products with the opposite factor

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics MichaelModification ScaleSets SelectionPrinciples CoverGames

namespace Pair

variable (p : Pair)

variable {I : Type} [Nonempty I] (c : I → Bool)

theorem monotone [Subsingleton I] : MonotonicallyNormalSpace (p.Product c) := by
  let : Unique I := uniqueOfSubsingleton (Classical.arbitrary I)
  have he : c = fun _ ↦ c default := funext fun i ↦ congrArg c (Subsingleton.elim i _)
  rw [he]
  have : MonotonicallyNormalSpace (ℕ → Bool) := monotoneNormal_of_metrizable
  have : MonotonicallyNormalSpace (p.side (c default)).Space := monotonicallyNormal
  exact monotoneNormal_of_embedding (Homeomorph.funUnique I _).isEmbedding

theorem hereditary [Subsingleton I] : HereditarilyParacompactSpace (p.Product c) := by
  let : Unique I := uniqueOfSubsingleton (Classical.arbitrary I)
  have he : c = fun _ ↦ c default := funext fun i ↦ congrArg c (Subsingleton.elim i _)
  rw [he]
  have : HereditarilyParacompactSpace (ℕ → Bool) :=
    CompactHausdorff.metrizable_hereditarilyParacompact
  let X := (p.side (c default)).Space
  have h : HereditarilyParacompactSpace X := hereditarilyParacompact
  refine ⟨fun A ↦ ?_⟩
  have he := (Homeomorph.funUnique I X).isEmbedding.comp
    (IsEmbedding.subtypeVal (p := (· ∈ A)))
  exact (Homeomorph.paracompactSpace_iff he.toHomeomorph).mpr (h.out _)

/-- Even a Scheepers space whose finite powers are Scheepers can have
a non-Lindelöf product with a member of the same class. -/
theorem obstruction :
    (∀ n, Scheepers (Fin n → p.Space)) ∧ (∀ n, Scheepers (Fin n → p.swap.Space)) ∧
      ¬LindelofSpace (p.Space × p.swap.Space) :=
  ⟨fun n ↦ (p.fst.fast.fin p.fst.free n).scheepers,
    fun n ↦ (p.snd.fast.fin p.snd.free n).scheepers, p.mixed⟩

end Pair

end TopologyByExample.MichaelScale
