/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Prepared
public import TopologyByExample.Forcing.ColumnModels.RandomContinuumRows
import TopologyByExample.Forcing.IndependentSplitting.Rows

/-!
# A preparation with a large bounding number and a Souslin tree

Use the iteration for independent splitting, with a Cohen step at limits and the
empty bookkeeping name cofinally often. This gives a large bounding number and large
meagre covering. A Souslin tree from the diamond ground model is preserved.
The centring of the iterands supplies the preparation hypothesis for rigidity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.Book IndependentSplitting

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}

/-- The independent splitting iteration prepares rigidity. -/
theorem prepared_of_isBook {S : Setup M} (hB : IsBook S B) : Prepared B where
  linked _ hα _ hK := by
    obtain ⟨_, _, h⟩ := hB.exists_centring hα hK
    exact h.exists_map (subset_genericExtension _ hK.one_mem aleph1In_mem)
  cohen _ hα hb :=
    ⟨hB.good hα, _, S.code, hB.cohenAt hα
      (Forcing.MillerReflect.isLimitOrdinal_of_countablyBounded
        (isOrdinal_aleph2In.mem hα) (trans aleph2In_mem hα) hb).2.2⟩

/-- Rigidity after adding `ℵ₃` random reals to the prepared model. -/
theorem Prepared.rigid_aleph3 (h : Prepared B) (hG : IsGeneric (B.poset B.index_top) G)
    (hGCH : GCHIn M.carrier) :
    RandomRigid (M := M.extend _ hG) aleph3In_mem (omega_subset_alephNatIn 3) := by
  have he : aleph3In (M.extend _ hG).carrier = aleph3In M.carrier :=
    ccc_alephNatIn_eq M _ (B.hasCCC B.index_top) hG 3
  have hr : ReflectsMaps (M.extend _ hG).carrier (aleph3In (M.extend _ hG).carrier) := by
    rw [he]
    exact h.reflectsMaps hG hGCH aleph3In_mem (omega_subset_alephNatIn 3)
  exact hr.rigid _ (isCardinalIn_alephNatIn 3)
    (aleph2In_subset_aleph3In _ (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
      omega_mem_aleph1In)) _

/-- A model with `𝔟 = cov(ℳ) = 𝔠 = ℵ₂`, `2^ℵ₂ = ℵ₃`, a Souslin tree and the rigidity
property for its extensions by uncountably many random reals. -/
theorem exists_prepared_base_for_cardinals :
    ∃ V : CTM.{u}, SuccessorBase V.carrier ∧ ExistsBinarySouslinTreeIn V.carrier ∧
      ¬ BoundingNumberEqAleph1In V.carrier ∧ ¬ MeagreCoveringEqAleph1In V.carrier ∧
      ∀ κ (hκ : κ ∈ V.carrier), IsCardinalIn V.carrier κ → ZFSet.omega ∈ κ →
        ∀ hω : ZFSet.omega ⊆ κ, RandomRigid (M := V) hκ hω := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have h2 := aleph2In_mem (M := M.carrier)
  obtain ⟨raw, hr, hf, hv⟩ := exists_selector_of_definable h2
    (fsNicePreorders_mem (M := M.carrier)) (P := fun _ b ↦ b = bad M)
    (.eq' (.var 1) (.const (trans fsNicePreorders_mem bad_mem))) fun _ _ ↦
      ⟨_, bad_mem, rfl⟩
  obtain ⟨S, hS⟩ := exists_setup M hr hf
  obtain ⟨B, hB⟩ := exists_isBook hM.ch S
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (ForcingPoset.one_mem_P _)
  have h := result hB hM.diamond (fun a ha ↦
    ⟨_, succ_mem_aleph2In ha, ZFSet.mem_insert _ _, by
      rw [hS, pair_mem_iff_eq_apply hf (succ_mem_aleph2In ha), hv _ (succ_mem_aleph2In ha)]⟩) hG
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  refine ⟨_, .of_ccc (hM.gch rfl) _ (B.hasCCC B.index_top) hasInjectionIn_fsDomain_aleph2 hG
    h.continuum, ⟨T, subset_genericExtension _ hG.one_mem hT, h.trees T hT hTS⟩,
    h.values.bounding.mp rfl, h.values.covering.mp rfl, ?_⟩
  intro κ hκ hcard hw hω
  have hκM := (isOrdinal_mem_genericExtension_iff hG hcard.1).mp hκ
  exact ((prepared_of_isBook hB).reflectsMaps hG (hM.gch rfl) hκM hω).rigid hκ hcard hw hω

/-- The prepared model and its rigidity for the extension by `ℵ₃` random reals. -/
theorem exists_prepared_base :
    ∃ V : CTM.{u}, SuccessorBase V.carrier ∧ ExistsBinarySouslinTreeIn V.carrier ∧
      ¬ BoundingNumberEqAleph1In V.carrier ∧ ¬ MeagreCoveringEqAleph1In V.carrier ∧
      RandomRigid (M := V) aleph3In_mem (omega_subset_alephNatIn 3) := by
  obtain ⟨V, hV, hT, hb, hc, hr⟩ := exists_prepared_base_for_cardinals.{u}
  have hw : ZFSet.omega ∈ aleph3In V.carrier :=
    aleph2In_subset_aleph3In _ (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
      omega_mem_aleph1In)
  exact ⟨V, hV, hT, hb, hc, hr _ aleph3In_mem (isCardinalIn_alephNatIn 3) hw _⟩

end TopologyByExample.RandomAutomorphisms
