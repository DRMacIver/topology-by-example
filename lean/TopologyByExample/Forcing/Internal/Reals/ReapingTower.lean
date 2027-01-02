/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.ReapingPseudo
public import TopologyByExample.Forcing.Internal.Reals.TrTower
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Crosswalk.AssertDecl

/-!
# From Miller reaping to a nontrivial automorphism

List the directed base in order type ω₁. At each stage take a member refining
both the current member and a pseudointersection of the preceding choices.
The resulting tower decides all sets. Its coherent involutions give a nontrivial
automorphism of the subsets of ω modulo finite sets inside the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Tr

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D : ZFSet.{u}}

/-- Convert a small base to an ultrafilter tower using the large dominating number. -/
theorem Base.tower (h : Base M D) (hs : SmallIn M D) :
    UltrafilterTowerIn M := by
  have hκ := aleph1In_mem (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨d, hd', -⟩ := h.decides _ (empty_mem M)
  obtain ⟨E, hE, hEf, hEs⟩ := hasSurjectionIn_of_hasInjectionIn h.mem hκ hd' hs
  obtain ⟨T, hT, hTf, hrec⟩ := exists_recursion_of_definable hκ isOrdinal_aleph1In h.mem hd'
    (R := fun ξ t c ↦ c ⊆ apply E ξ ∧ ∀ η ∈ ξ, AlmostSubset c (apply t η))
    (by unfold AlmostSubset; in_model)
  have hval {ξ} (hξ : ξ ∈ aleph1In M) := apply_mem_codomain hTf hξ
  have key (ξ) (hξ : ξ ∈ aleph1In M) :
      apply T ξ ⊆ apply E ξ ∧ ∀ η ∈ ξ, AlmostSubset (apply T ξ) (apply T η) := by
    have hsub := isOrdinal_aleph1In.isTransitive _ hξ
    have hξM := trans hκ hξ
    obtain ⟨b, hb, hp⟩ := h.pseudo hξM (isCountableIn_of_mem_aleph1In hξ)
      (restrict_mem hT hξM) (isFunc_restrict_of_subset hTf hsub)
    obtain ⟨c, hc, hce, hcb⟩ := h.directed _ (apply_mem_codomain hEf hξ) _ hb
    obtain ⟨h1, h2⟩ := hrec ξ hξ ⟨c, hc, hce, fun η hη ↦
      (AlmostSubset.of_subset hcb).trans (hp η hη) (h.infinite _ hc).1⟩
    refine ⟨h1, fun η hη ↦ ?_⟩
    rw [← apply_restrict (isFunction_of_isFunc hTf)
      ((dom_eq_of_isFunc hTf).symm ▸ hsub hη) hη]
    exact h2 η hη
  let A := ZFSet.pairSep (fun ξ n ↦ n ∈ apply T ξ) (aleph1In M) ZFSet.omega
  have hA : A ∈ M := pairSep_mem (P := fun ξ n ↦ n ∈ apply T ξ) (by in_model) hκ hw
  refine ⟨A, hA, ⟨fun ξ hξ k hk ↦ ?_, fun ξ hξ η hη ↦ ?_⟩, fun X hX ↦ ?_⟩
  · obtain ⟨n, hn, hkn⟩ := (h.infinite _ (hval hξ)).2 k hk
    have hnw := (h.infinite _ (hval hξ)).1 hn
    exact ⟨n, hnw, hkn, pair_mem_pairSep.mpr ⟨hξ, hnw, hn⟩⟩
  · obtain ⟨k, hk, h⟩ := (key ξ hξ).2 η hη
    exact ⟨k, hk, fun n hn hkn hp ↦ pair_mem_pairSep.mpr
      ⟨isOrdinal_aleph1In.isTransitive _ hξ hη, hn, h n (pair_mem_pairSep.mp hp).2.2 hkn⟩⟩
  · obtain ⟨c, hc, hx⟩ := h.decides X hX
    obtain ⟨ξ, hξ, he⟩ := hEs c hc
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hEf) he
    refine ⟨ξ, hξ, ?_⟩
    rcases hx with hx | hx
    · exact .inr ⟨_, ZFSet.omega_zero, fun _ _ _ hp ↦ hx ((key ξ hξ).1
        (pair_mem_pairSep.mp hp).2.2)⟩
    · exact .inl ⟨_, ZFSet.omega_zero, fun _ _ _ hp ↦ hx _ ((key ξ hξ).1
        (pair_mem_pairSep.mp hp).2.2)⟩

/-- Miller reaping and a large dominating number give an ultrafilter tower in the model. -/
theorem tower_of_reaping (hr : MillerReapingIn M) (hd : ¬ DominatingNumberEqAleph1In M) :
    UltrafilterTowerIn M :=
  let ⟨_, h, hs⟩ := exists_base hr hd
  h.tower hs

/-- In this situation not all automorphisms are trivial. -/
theorem not_of_reaping (hr : MillerReapingIn M) (hd : ¬ DominatingNumberEqAleph1In M) :
    ¬ Tr M :=
  not_of_ultrafilterTowerIn (tower_of_reaping hr hd)

assert_standard_axioms not_of_reaping

end TopologyByExample.Forcing.Internal.Tr
