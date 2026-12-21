/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Operators.Sum
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.FirstScottSobriety
import TopologyByExample.Theorems.SparseTwin047

/-!
# Eight coherent first-countable Scott spaces

Starting from a non-Baire second-countable coherent Scott dcpo which fails
well-filteredness, we can vary three conditions independently. Summing with an
infinite discrete space destroys compactness and its cardinality determines
whether second countability survives. An isolated greatest point forces the
Baire property and a least point forces compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open TopologicalSpace

namespace TopologyByExample.SupportScott

/-- The full non-Hausdorff domain theory profile with compactness, the Baire property
and second countability prescribed by `c`, `b` and `s`, respectively. -/
@[expose] public def ExampleWith (c b s : Prop) : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    T0Space Y ∧ ¬ TDSpace Y ∧ ¬ T1Space Y ∧ ¬ KCSpace Y ∧ ¬ T2Space Y ∧
    DSpace Y ∧ ¬ WellFilteredSpace Y ∧ ¬ SoberSpace Y ∧ ¬ AlexandrovDiscrete Y ∧
    ScottTopologySpace Y ∧ ¬ BSpace Y ∧ ¬ CSpace Y ∧ ¬ CoreCompactSpace Y ∧
    (CompactSpace Y ↔ c) ∧ ¬ LocallyCompactSpace Y ∧ ¬ PrespectralSpace Y ∧
    CoherentSpace Y ∧ ¬ NoetherianSpace Y ∧ ¬ ZeroDimensionalSpace Y ∧
    ¬ Finite Y ∧ ¬ Countable Y ∧ FirstCountableTopology Y ∧
    (SecondCountableTopology Y ↔ s) ∧ (BaireSpace Y ↔ b)

section

variable {Y : Type} [TopologicalSpace Y] [DSpace Y] [ScottTopologySpace Y]
  [FirstCountableTopology Y] [CoherentSpace Y]

private theorem completeProfile (hw : ¬ WellFilteredSpace Y) {c b s : Prop}
    (hc : CompactSpace Y ↔ c) (hb : BaireSpace Y ↔ b) (hs : SecondCountableTopology Y ↔ s) :
    ExampleWith c b s := by
  have : T0Space Y := DSpace.t0
  have hn : ¬ SoberSpace Y := fun _ ↦ hw wellFilteredSpace_of_soberSpace
  have ht : ¬ T2Space Y := fun _ ↦ hn soberSpace_of_t2Space
  have hcore : ¬ CoreCompactSpace Y := fun _ ↦ hn FirstScott.soberSpace_of_coreCompact
  have hl : ¬ LocallyCompactSpace Y := fun _ ↦ hcore coreCompactSpace_of_locallyCompactSpace
  have hcnt : ¬ Countable Y := fun _ ↦ hl CountableScott.locallyCompactSpace_of_firstCountable
  have ha : ¬ AlexandrovDiscrete Y := fun _ ↦ hl inferInstance
  have hd : ¬ TDSpace Y := fun _ ↦ ha alexandrovDiscrete_of_tdSpace_of_scott
  have hC : ¬ CSpace Y := fun _ ↦ hl locallyCompactSpace_of_cSpace
  exact ⟨Y, inferInstance, inferInstance, hd, fun _ ↦ hd tdSpace_of_t1Space,
    fun _ ↦ hw wellFilteredSpace_of_kcSpace, ht, inferInstance, hw, hn, ha, inferInstance,
    fun _ ↦ hC cSpace_of_bSpace, hC, hcore, hc, hl, fun _ ↦ hl inferInstance, inferInstance,
    fun _ ↦ hl inferInstance, fun _ ↦ ht inferInstance, fun _ ↦ hcnt inferInstance, hcnt,
    inferInstance, hs, hb⟩

private theorem varyCompact (hw : ¬ WellFilteredSpace Y) (hc : ¬ CompactSpace Y)
    {b s : Prop} (hb : BaireSpace Y ↔ b) (hs : SecondCountableTopology Y ↔ s) (c : Prop) :
    ExampleWith c b s := by
  by_cases h : c
  · exact completeProfile (Y := OpenExtension Y) (mt OpenExtension.wellFilteredSpace_iff.mp hw)
      (iff_of_true inferInstance h) (OpenExtension.baireSpace_iff.trans hb)
      (OpenExtension.secondCountableTopology_iff.trans hs)
  exact completeProfile hw (iff_of_false hc h) hb hs

private theorem varyBaire (hw : ¬ WellFilteredSpace Y) (hb : ¬ BaireSpace Y)
    (hc : ¬ CompactSpace Y) {s : Prop} (hs : SecondCountableTopology Y ↔ s) (c b : Prop) :
    ExampleWith c b s := by
  by_cases h : b
  · have : ScottTopologySpace (ClosedExtension Y) := ClosedExtension.scottTopologySpace_of_dSpace
    exact varyCompact (Y := ClosedExtension Y) (mt ClosedExtension.wellFilteredSpace_iff.mp hw)
      (mt ClosedExtension.compactSpace_iff.mp hc) (iff_of_true ClosedExtension.baireSpace h)
      (ClosedExtension.secondCountableTopology_iff.trans hs) c
  exact varyCompact hw hc (iff_of_false hb h) hs c

end

private theorem sumDiscrete {X : Type} [TopologicalSpace X] [DSpace X] [ScottTopologySpace X]
    [SecondCountableTopology X] [CoherentSpace X] (hw : ¬ WellFilteredSpace X)
    (hb : ¬ BaireSpace X) (D : Type) [TopologicalSpace D] [DiscreteTopology D] [Infinite D]
    {s : Prop} (hs : SecondCountableTopology D ↔ s) (c b : Prop) :
    ExampleWith c b s := by
  have : KCSpace D := kcSpace_of_t2Space
  have : CoherentSpace D := coherentSpace_of_kcSpace
  have : BSpace D := bSpace_of_alexandrovDiscrete
  have : CSpace D := cSpace_of_bSpace
  have : DSpace D := dSpace_of_t1Space
  have : ScottTopologySpace D := scottTopologySpace_of_cSpace_of_dSpace
  have hc : ¬ CompactSpace D := by
    intro _
    have : Finite D := finite_of_compact_of_discrete
    exact not_finite D
  exact varyBaire (Y := X ⊕ D) (fun h ↦ hw (wellFilteredSpace_sum_iff.mp h).1)
    (fun h ↦ hb (baireSpace_sum_iff.mp h).1) (fun h ↦ hc (compactSpace_sum_iff.mp h).2)
    (secondCountableTopology_sum_iff.trans
      ⟨fun h ↦ hs.mp h.2, fun h ↦ ⟨inferInstance, hs.mpr h⟩⟩) c b

/-- A second-countable non-Baire counterexample to well-filteredness among coherent
Scott dcpos gives all eight choices of compactness, Baireness and second countability. -/
public theorem profiles {X : Type} [TopologicalSpace X] [DSpace X] [ScottTopologySpace X]
    [SecondCountableTopology X] [CoherentSpace X] (hw : ¬ WellFilteredSpace X)
    (hb : ¬ BaireSpace X) (c b s : Prop) : ExampleWith c b s := by
  by_cases h : s
  · exact sumDiscrete hw hb ℕ (iff_of_true inferInstance h) c b
  let : TopologicalSpace (Set ℕ) := ⊥
  have : DiscreteTopology (Set ℕ) := ⟨rfl⟩
  have hns : ¬ SecondCountableTopology (Set ℕ) := by
    intro _
    have : Countable (Set ℕ) := separableSpace_iff_countable.mp inferInstance
    obtain ⟨f, hf⟩ := Countable.exists_injective_nat (Set ℕ)
    exact Function.cantor_injective f hf
  exact sumDiscrete hw hb (Set ℕ) (iff_of_false hns h) c b

end TopologyByExample.SupportScott
