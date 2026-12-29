/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenChains.Density
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Forcing.Cohen.Dominating
import TopologyByExample.Forcing.Constructible.Consequences

/-!
# Finite-intersection splitting with large dominating number

Adding ℵ₂ Cohen reals over a model of GCH gives continuum many rows.
The countable support of a nice name and the density argument give
simultaneous splitting. The same forcing makes 𝔡 equal to 𝔠.

This file adapts the Cohen compacta arguments written by Codex (OpenAI's AI model) working
under the direction of Deklan Webster. This file was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenMeets

open TransitiveModel SmallSplitting

open scoped Cardinal Ordinal

variable (N : CTM.{u}) {κ : ZFSet.{u}} (hk : κ ∈ N.carrier)
  {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset N.carrier κ hk) G)

include hG in
/-- A nice name for each real omits every row outside a countable support. -/
theorem reads_extension : Reads (N.extend _ hG).carrier ZFSet.omega κ
    (funsIn N.carrier ZFSet.omega (antichainsIn N.carrier (cohenPoset N.carrier κ hk)))
    (genericSet (cohenPoset N.carrier κ hk) G) := by
  let P := cohenPoset N.carrier κ hk
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hup := subset_genericExtension P hG.one_mem
  rintro A ⟨τ, ht, hn, rfl⟩ _
  obtain ⟨F, hf, hs, he⟩ :=
    CohenSymmetry.countable_nice_name N hk hw isCountableIn_omega ht hn
  have hfun := ((mem_funsIn hw (antichainsIn_mem P)).mp hf).2
  obtain ⟨hsm, _, hsc⟩ := (mem_cntSubsetsIn hk).mp hs
  refine ⟨F, hf, fun n ha ↦ (he n ha G hG).trans (hit_iff hG hfun ha).symm,
    _, hup hsm, countable_up hup hsc, ?_⟩
  intro i _ hi x _ A ha _ p hp n _ b _ hb
  exact hi (CohenSymmetry.mem_coordinates.mpr
    ⟨p, ZFSet.mem_sUnion.mpr ⟨A, ha, hp⟩, n, b, hb⟩)

/-- A common model of all three properties. -/
theorem exists_model : ∃ M : CTM.{u}, ContinuumEqAleph2In M.carrier ∧
    ¬ DominatingNumberEqAleph1In M.carrier ∧ RowsIn M.carrier := by
  obtain ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  have hk' := aleph2In_mem (M := M.carrier)
  let P := cohenPoset M.carrier (aleph2In M.carrier) hk'
  obtain ⟨G, h, _⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hc, _, _, _⟩ := cohenPoset_aleph2_cardinal_axioms M hGCH h
  refine ⟨_, hc, cohenPoset_aleph2_not_dominatingNumberEqAleph1In M h, ?_⟩
  let T := (M.extend P h).carrier
  have hup : M.carrier ⊆ T := subset_genericExtension P h.one_mem
  have hw : ZFSet.omega.{u} ∈ T := omega_mem
  unfold ContinuumEqAleph2In at hc
  rw [ccc_aleph2In_eq M P (cohenPoset_hasCCC hk') h] at hc
  exact ⟨_, hw, rfl, _, empty_mem T, rfl, _, powersetIn_mem hw,
    fun b hb ↦ by rw [mem_powersetIn hw, and_iff_right hb],
    _, hup hk', _, hup (funsIn_mem omega_mem (antichainsIn_mem P)),
    _, genericSet_mem_genericExtension P h.toIsFilter,
    hc.2, reads_extension M hk' h, meets_extension hk' h T⟩

/-- The joint hypothesis used for the two chain questions. -/
def Hypothesis : Prop :=
  𝔠 = (Cardinal.aleph 2 : Cardinal.{0}) ∧ CardinalCharacteristics.dominatingNumber ≠ ℵ₁ ∧
    RowsIn (Set.univ : Set ZFSet.{0})

/-- Consistency of the joint hypothesis. -/
def consistent : ConsistentWithZFC Hypothesis := Classical.choice <| by
  obtain ⟨M, hc, hd, hr⟩ := exists_model.{0}
  obtain ⟨φ, hφ, he⟩ := exists_sentence
  refine ⟨⟨continuumEqAleph2Sentence.and (dominatingNumberEqAleph1Sentence.not.and φ),
    ?_, and_congr satisfies_continuumEqAleph2Sentence_univ_iff (and_congr
      (not_congr satisfies_dominatingNumberEqAleph1Sentence_univ_iff) (he _)),
    M, satisfies_continuumEqAleph2Sentence_iff.mpr hc,
    mt satisfies_dominatingNumberEqAleph1Sentence_iff.mp hd, (he _).mpr hr⟩⟩
  change max _ (max dominatingNumberEqAleph1Sentence.freeBound _) = 0
  rw [isSentence_continuumEqAleph2Sentence, isSentence_dominatingNumberEqAleph1Sentence, hφ]
  rfl

end TopologyByExample.Forcing.CohenMeets
