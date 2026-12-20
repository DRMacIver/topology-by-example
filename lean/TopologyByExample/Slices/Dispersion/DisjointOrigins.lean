/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.DisjointDiscrete
import all TopologyByExample.Slices.Dispersion.StarInsert
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.TinyBundle007
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An interval with many origins

A large discrete fibre at zero forces large weight and obstructs strong
paracompactness. Every nonempty open still contains an ordinary open interval.
The motion towards the undoubled end is independent of the chosen section at
all positive times.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter Cardinal
open scoped unitInterval

namespace TopologyByExample.Pilot

open CWComplexes LocalHomotopy PolishSpaces Replacement

/-- Replacing zero by any nonempty space leaves a contractible interval. -/
theorem intervalReplacement_contractible {P : I → Type} [∀ b, TopologicalSpace (P b)]
    [∀ b, Nonempty (P b)] (ho : ∀ b, b ≠ 0 → Subsingleton (P b)) :
    ContractibleSpace (Replacement P) := by
  classical
  let s (b : I) : P b := Classical.ofNonempty
  let m (z : I × Replacement P) := max z.1 z.2.base
  have hm : Continuous m := continuous_fst.max (continuous_base.comp continuous_snd)
  let F (z : I × Replacement P) := if z.1 = 0 then z.2 else select s (m z)
  have hc : Continuous F := by
    apply continuous_iff_continuousAt.mpr
    intro z
    by_cases h : z.1 = 0
    · let r := Function.update s z.2.base z.2.point
      have e : select r (m z) = z.2 := by
        rw [show m z = z.2.base from max_eq_right (h.le.trans unitInterval.nonneg')]
        exact congrArg (mk z.2.base) (Function.update_self _ _ _)
      have hr : Tendsto (fun w ↦ select r (m w)) (𝓝 z) (𝓝 z.2) := by
        have he := ((continuous_select r).comp hm).tendsto z
        rwa [Function.comp_apply, e] at he
      change Tendsto F (𝓝 z) (𝓝 (F z))
      rw [show F z = z.2 from ite_eq_left h]
      apply ((continuous_snd.tendsto z).if' (p := fun w ↦ w.1 = 0) hr).congr'
      filter_upwards with w
      unfold F
      split
      · rfl
      · rename_i hn
        have hp : m w ≠ 0 := fun e ↦ hn
          (le_antisymm ((le_max_left _ _).trans e.le) unitInterval.nonneg')
        exact congrArg (mk (m w)) ((ho _ hp).elim _ _)
    · apply (((continuous_select s).comp hm).continuousAt (x := z)).congr
      filter_upwards [(isOpen_compl_singleton.preimage continuous_fst).mem_nhds
        (show z ∈ Prod.fst ⁻¹' ({0}ᶜ : Set I) from h)] with w hw
      exact (show F w = _ from ite_eq_right hw).symm
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨select s 1, ⟨⟨⟨F, hc⟩, fun x ↦ ite_eq_left rfl, fun x ↦ ?_⟩⟩⟩
  change F (1, x) = select s 1
  simp only [F, m, ite_eq_right one_ne_zero, max_eq_left unitInterval.le_one']

private theorem largeOrigins {P : I → Type} [∀ b, TopologicalSpace (P b)]
    [∀ b, Nonempty (P b)] [∀ b, DiscreteTopology (P b)] [Infinite (P 0)]
    (ho : ∀ b, b ≠ 0 → Subsingleton (P b)) (hw : 𝔠 < #(P 0)) :
    ArcMix True True True True True True True True False True True True False False False := by
  have := unitInterval_embeddableInRealLine
  have := locallyInjectivelyPathConnectedSpace_unitInterval
  have := intervalReplacement_contractible ho
  have := discrete_ultra (X := P 0)
  have h₀ : ¬IsOpen ({0} : Set I) := by
    intro h
    have e := (show IsClopen ({0} : Set I) from ⟨isClosed_singleton, h⟩).eq_univ
      (singleton_nonempty 0)
    exact one_ne_zero (α := I) (e.symm.subset (mem_univ 1))
  have hnc : ¬CompactSpace (P 0) := fun _ ↦
    Infinite.not_finite (finite_of_compact_of_discrete : Finite (P 0))
  have hu : Factor (Replacement P) True True True True True True False True False
      (FixedPointProperty (Replacement P)) :=
    ⟨iff_true_intro ((Replacement.alpha_iff 0 ho).mpr
      ⟨alphaOne_of_firstCountable, alphaOne_of_firstCountable⟩),
      iff_true_intro (Replacement.baire_iff.mpr inferInstance),
      iff_true_intro ((countableDimensional_iff 0 ho).mpr
        ⟨embeddableInRealLine_countableDimensional, zeroDimensional_countableDimensional⟩),
      iff_true_intro (Replacement.pi_iff.mpr CountablePiWeight.of_second),
      iff_true_intro (replace_dispersion ho inferInstance),
      iff_true_intro (semi_of_weak weak_of_contractible),
      iff_false_intro (not_strong 0 h₀ hnc),
      iff_true_intro ((subpara_iff 0 (IsGδ.singleton _) ho).mpr
        ⟨PilotBridge.interval_subpara, subpara_of_ultra⟩),
      iff_false_intro fun h ↦ hw.not_ge (discrete_weight_iff.mp
        ((Replacement.weight_iff 0 ho).mp h).2),
      contractible_simplyConnected, contractible_acyclic, Iff.rfl, mk 0 Classical.ofNonempty,
      isClosed_singleton⟩
  have hl : LocallyArcConnectedSpace (Replacement P) :=
    (local_arc_insert_iff 0 ho).mpr ⟨inferInstance, inferInstance⟩
  have ha : ¬ArcConnectedSpace (Replacement P) := by
    intro h
    have := ((arc_insert_iff 0 ho).mp h).2
    have : Subsingleton (P 0) := subsingleton_of_preconnected_totallyDisconnected
    exact Infinite.not_finite (inferInstance : Finite (P 0))
  simpa only [and_true, and_false] using
    (hu.arcMix (iff_true_intro hl) (iff_false_intro ha)).join lineArcMix

/-- The discrete space of all subsets of the reals supplies the labels at zero. -/
theorem originsArcMix :
    ArcMix True True True True True True True True False True True True False False False := by
  let P (b : I) := PLift (b = 0) → WithDiscreteTopology (Set ℝ)
  let f : Set ℝ → P 0 := fun s _ ↦ (WithTopology.equiv _ ⊥).symm s
  have hi : Function.Injective f := fun _ _ h ↦
    (WithTopology.equiv _ ⊥).symm.injective (congrFun h ⟨rfl⟩)
  have := Infinite.of_injective f hi
  refine largeOrigins (P := P) (fun _ h ↦ ⟨fun _ _ ↦ funext fun e ↦ (h e.down).elim⟩) ?_
  apply lt_of_lt_of_le _ (mk_le_of_injective hi)
  rw [mk_set, mk_real]
  exact cantor _

/-- The noncompact metric star fibre loses only strong paracompactness. -/
theorem tightArcMix :
    ArcMix True True True True True True True True False True True True True True True := by
  obtain ⟨X, top, u, hl, ha⟩ := tightStar
  exact ⟨X, top, u, iff_true_intro hl, iff_true_intro ha⟩

assert_standard_axioms originsArcMix
assert_standard_axioms tightArcMix

end TopologyByExample.Pilot
