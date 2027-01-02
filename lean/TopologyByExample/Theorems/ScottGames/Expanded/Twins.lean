/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Expanded.Rows
public import TopologyByExample.Theorems.ScottGames.Expanded.Measure
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.QuasiBase
public import TopologyByExample.Theorems.QuasiStrategyExtensions
public import TopologyByExample.Theorems.QuasiScott
public import TopologyByExample.Theorems.DomainQuasiLocal
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Spaces.RootedFork

/-!
# The signed profiles for failure of convergent play

Every failure for a first-countable locally compact Scott dcpo
has one of four signed profiles. The two with a fixed coherence
value are equivalent. Either coherent profile entails the other two.
The scattered-space argument follows DomainTheorySeedValues.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.Study

/-- The family of four words from PR 3112, with W appended. -/
def twinRow (k c : Prop) : List Prop :=
  scottRow True True True True k True c True True

/-- Existence of a space with the complete 28-bit profile. -/
def Twin (k c : Prop) : Prop :=
  Extended (twinRow k c) [False, False, False, False]

variable {X : Type} [TopologicalSpace X] [FirstCountableTopology X]
  [LocallyCompactSpace X] [DSpace X] [ScottTopologySpace X]

theorem signed_choquet (hg : ¬ConvergentlyStronglyChoquetSpace X) :
    values X = twinRow (CompactSpace X) (CoherentSpace X) ∧
    four X = [False, False, False, False] := by
  have : T0Space X := DSpace.t0
  have hs : SoberSpace X := FirstCountableScott.soberSpace
  have hw : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
  have hb : BaireSpace X := baireSpace_of_locallyCompact_of_sober
  have hcore : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  have hp : ¬PrespectralSpace X := fun _ ↦ hg .of_compactOpenBasis
  have hc : ¬CSpace X := fun _ ↦ hg .of_dSpace
  have hB : ¬BSpace X := fun _ ↦ hc cSpace_of_bSpace
  have ha : ¬AlexandrovDiscrete X := fun _ ↦ hB bSpace_of_alexandrovDiscrete
  have ht : ¬TDSpace X := fun _ ↦ ha alexandrovDiscrete_of_tdSpace_of_scott
  have ht1 : ¬T1Space X := fun _ ↦ ht tdSpace_of_t1Space
  have hk : ¬KCSpace X := fun h ↦ ht1 ⟨fun _ ↦ h.isClosed_of_isCompact _ isCompact_singleton⟩
  have h2 : ¬T2Space X := fun _ ↦ hk kcSpace_of_t2Space
  have hn : ¬NoetherianSpace X := fun _ ↦ hp inferInstance
  have hz : ¬ZeroDimensionalSpace X := fun _ ↦ h2 inferInstance
  have hq : ¬QuasiMetrizableSpace X := fun h ↦ hg h.convergentlyStronglyChoquet
  have hm : ¬CompletelyQuasiMetrizableSpace X := fun ⟨q, _⟩ ↦ hq ⟨q⟩
  have hpol : ¬QuasiPolishSpace X := fun h ↦ hm h.2
  have hsc : ¬SecondCountableTopology X := fun _ ↦ hq quasiMetrizable_of_secondCountable
  have hcount : ¬Countable X := fun _ ↦ hsc inferInstance
  have hfin : ¬Finite X := fun _ ↦ hcount inferInstance
  constructor
  · simp only [values, twinRow, scottRow, ht, ht1, hk, h2, show DSpace X from inferInstance,
      show ScottTopologySpace X from inferInstance, hw, hs, ha, hB, hc, hcore,
      show LocallyCompactSpace X from inferInstance, hp, hn, hz, hfin, hcount,
      show FirstCountableTopology X from inferInstance, hsc, hb, WSpace.of_first (X := X)]
  simp only [four, hq, hm, hg, hpol]

/-- Set compactness freely, without changing coherence. -/
theorem twins_of_failure (hg : ¬ConvergentlyStronglyChoquetSpace X) (k : Prop) :
    Twin k (CoherentSpace X) := by
  classical
  by_cases hk : k
  · have hn : ¬ConvergentlyStronglyChoquetSpace (OpenExtension X) :=
      mt ConvergentlyStronglyChoquetSpace.openExtension_iff.mp hg
    obtain ⟨h, h'⟩ := signed_choquet hn
    refine ⟨OpenExtension X, inferInstance, DSpace.t0, ?_, h'⟩
    rw [h, propext (OpenExtension.coherentSpace_iff (X := X)),
      propext (iff_of_true (inferInstance : CompactSpace (OpenExtension X)) hk)]
  have : DSpace ℕ := dSpace_of_t1Space
  have : BSpace ℕ := bSpace_of_alexandrovDiscrete
  have : CSpace ℕ := cSpace_of_bSpace
  have : ScottTopologySpace ℕ := scottTopologySpace_of_cSpace_of_dSpace
  have hn : ¬ConvergentlyStronglyChoquetSpace (X ⊕ ℕ) :=
    fun h ↦ hg (ConvergentlyStronglyChoquetSpace.sum_iff.mp h).1
  obtain ⟨h, h'⟩ := signed_choquet hn
  have he : ¬CompactSpace ℕ := fun _ ↦ (infinite_univ (α := ℕ))
    (isCompact_iff_finite.mp isCompact_univ)
  refine ⟨X ⊕ ℕ, inferInstance, DSpace.t0, ?_, h'⟩
  simp only [h, compactSpace_sum_iff, he, and_false, hk, coherentSpace_sum_iff,
    show CoherentSpace ℕ from inferInstance, and_true]

private theorem fork_sober : SoberSpace RootedFork where
  toT0Space := inferInstance
  sober {F} hi hc := by
    obtain ⟨x, hx, U, hu, huf⟩ :=
      scatteredSpace_iff_exists_isolated.mp (inferInstance : ScatteredSpace RootedFork)
        F hi.nonempty
    obtain ⟨V, hvu, hv, hxv⟩ := mem_nhds_iff.mp hu
    have he : F ⊆ closure ({x} : Set RootedFork) ∪ Vᶜ := fun y hy ↦ by
      by_cases hyv : y ∈ V
      · exact .inl (subset_closure (huf ⟨hvu hyv, hy⟩))
      exact .inr hyv
    rcases (isPreirreducible_iff_isClosed_union_isClosed.mp hi.isPreirreducible)
        _ _ isClosed_closure hv.isClosed_compl he with h | h
    · exact ⟨x, subset_antisymm (closure_minimal (singleton_subset_iff.mpr hx) hc) h⟩
    exact (h hx hxv).elim

theorem incoherent_twins (hg : ¬ConvergentlyStronglyChoquetSpace X) (k : Prop) :
    Twin k False := by
  have : SoberSpace RootedFork := fork_sober
  have : WellFilteredSpace RootedFork := wellFilteredSpace_of_soberSpace
  have : DSpace RootedFork := dSpace_of_wellFilteredSpace
  have : BSpace RootedFork := bSpace_of_alexandrovDiscrete
  have : CSpace RootedFork := cSpace_of_bSpace
  have : LocallyCompactSpace RootedFork := locallyCompactSpace_of_cSpace
  have : ScottTopologySpace RootedFork := scottTopologySpace_of_cSpace_of_dSpace
  have hn : ¬ConvergentlyStronglyChoquetSpace (X ⊕ RootedFork) :=
    fun h ↦ hg (ConvergentlyStronglyChoquetSpace.sum_iff.mp h).1
  simpa only [coherentSpace_sum_iff, RootedFork.not_coherent, and_false] using
    twins_of_failure hn k

end TopologyByExample.ScottGame.Study
