/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SineContinuumNetwork
public import TopologyByExample.Spaces.StepFunctions
public import TopologyByExample.Spaces.TwistedFunctions
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullyT4Pseudocompact
public import TopologyByExample.Theorems.LocalPathlessCompactness

/-!
# Chains of spaces of step functions and of twisted cylinder functions

We apply the chain of copies `JonesChain` to spaces of step functions and of twisted cylinder
functions. For step functions with values in the real line, in a locally connected net without
paths and in the Baire space, all copies converge to the apices, and the chains are Fréchet–Urysohn
spaces. For the twisted cylinder functions with values in the real line and in the integers the
compact sets of the chains are finite.

## Main definitions

* `TopologyByExample.StepChain`: the chain for step functions.
* `TopologyByExample.TwistedChain`: the chain for twisted cylinder functions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-! ### Step functions -/

namespace StepFunctions

/-- An injection of two copies of the countable ordinals into the countable ordinals. -/
def pair : OmegaOne × Bool ↪ OmegaOne :=
  (show Nonempty _ from (by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool,
      Cardinal.mul_eq_left (Cardinal.aleph0_le_mk OmegaOne)
        (Cardinal.ofNat_lt_aleph0.le.trans (Cardinal.aleph0_le_mk OmegaOne)) two_ne_zero] :
    Cardinal.mk (OmegaOne × Bool) ≤ Cardinal.mk OmegaOne)).some

/-- The space of step functions, with the thick family of the functions with two given values and
the filter of the whole space. -/
def chainBase (K : Type) [TopologicalSpace K] [T2Space K] [SecondCountableTopology K] {p q : K}
    (hpq : p ≠ q) : ChainBase where
  Z := StepFunctions K
  ι := OmegaOne
  e x := step p q (pair x)
  thick := (isThick_step hpq).comp pair.injective
  F := ⊤
  interior_mem O hO := by
    obtain rfl := mem_top.1 hO
    simp
  exists_closure O hO := ⟨univ, univ_mem, by simp [mem_top.1 hO]⟩
  prune O hO := by
    obtain rfl := mem_top.1 hO
    simp
  countable O hO := by
    obtain rfl := mem_top.1 hO
    simp

end StepFunctions

/-- The spaces of values for the chains of step functions: separable metrizable spaces of the size
of the continuum that are not compact. -/
class StepValues (K : Type) [TopologicalSpace K] : Prop where
  /-- The space is metrizable. -/
  metrizable : MetrizableSpace K
  /-- The space is second countable. -/
  secondCountable : SecondCountableTopology K
  /-- The space has the size of the continuum. -/
  mk_eq : Cardinal.mk K = Cardinal.continuum
  /-- The space has an unbounded continuous real function. -/
  not_pseudocompact : ¬PseudocompactSpace K

namespace StepValues

variable (K : Type) [TopologicalSpace K] [h : StepValues K]

attribute [instance] StepValues.metrizable StepValues.secondCountable

instance : Nontrivial K := Cardinal.one_lt_iff_nontrivial.1
  (mk_eq (K := K) ▸ Cardinal.one_lt_aleph0.trans_le Cardinal.aleph0_le_continuum)

/-- The first value of the functions with one step. -/
def fst : K := (exists_pair_ne K).choose

/-- The second value of the functions with one step. -/
def snd : K := (exists_pair_ne K).choose_spec.choose

/-- The two values are different. -/
theorem fst_ne : fst K ≠ snd K := (exists_pair_ne K).choose_spec.choose_spec

end StepValues

/-- A space with an unbounded continuous function is not pseudocompact. -/
private theorem not_pseudocompact_of {K : Type} [TopologicalSpace K] {f : K → ℝ}
    (hf : Continuous f) (hu : ∀ r, ∃ k, r < f k) : ¬PseudocompactSpace K := fun h ↦ by
  obtain ⟨r, hr⟩ := (h.bddAbove_and_bddBelow_range ⟨f, hf⟩).1
  obtain ⟨k, hk⟩ := hu r
  exact (hr ⟨k, rfl⟩).not_gt hk

instance : StepValues ℝ :=
  ⟨inferInstance, inferInstance, Cardinal.mk_real, not_pseudocompact_of continuous_id exists_gt⟩

instance : StepValues (ℕ → ℕ) :=
  ⟨inferInstance, inferInstance, by simp, not_pseudocompact_of
    (continuous_of_discreteTopology.comp (continuous_apply 0) : Continuous fun x ↦ (x 0 : ℝ))
      fun r ↦ (exists_nat_gt r).imp' (fun n _ ↦ n) fun _ h ↦ h⟩

instance : ConnectedSpace SineContinuumNetwork.Space where
  toNonempty := ⟨(exists_pair_ne SineContinuumNetwork.Space).choose⟩

instance : StepValues SineContinuumNetwork.Space where
  metrizable := inferInstance
  secondCountable := inferInstance
  mk_eq := by
    refine le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0 ?_
    obtain ⟨p, q, hpq⟩ := exists_pair_ne SineContinuumNetwork.Space
    have h : Icc 0 (dist p q) ⊆ range (dist p) :=
      (isPreconnected_range (continuous_const.dist continuous_id)).Icc_subset
        ⟨p, dist_self p⟩ ⟨q, rfl⟩
    exact (Cardinal.mk_Icc_real (dist_pos.2 hpq)).symm.le.trans
      ((Cardinal.mk_le_mk_of_subset h).trans Cardinal.mk_range_le)
  not_pseudocompact := by
    intro _
    have hi : ¬HasIsolatedPoint SineContinuumNetwork.Space := by
      intro h
      obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
      have h := IsClopen.eq_univ ⟨isClosed_singleton, hx⟩ (singleton_nonempty x)
      obtain ⟨y, hy⟩ := exists_ne x
      exact hy (h ▸ mem_univ y : y ∈ ({x} : Set SineContinuumNetwork.Space))
    have : FullyT4Space SineContinuumNetwork.Space :=
      fullyT4Space_of_normalSpace_of_paracompactSpace
    have := compactSpace_of_fullyT4Space_of_pseudocompactSpace
      (X := SineContinuumNetwork.Space)
    have := nowhereLocallyCompact_of_locallyConnected_pathless_noIsolated hi
    have := NowhereLocallyCompactSpace.out (univ : Set SineContinuumNetwork.Space) isCompact_univ
    exact (univ_nonempty (α := SineContinuumNetwork.Space)).ne_empty (interior_univ.symm.trans this)

/-- The chain of copies of the space of step functions with values in `K`. All copies converge to
the apices. -/
abbrev StepChain (K : Type) [TopologicalSpace K] [StepValues K] (s : Set Bool) : Type :=
  JonesChain (StepFunctions.chainBase K (StepValues.fst_ne K)) s

namespace StepChain

variable {K : Type} [TopologicalSpace K] [StepValues K] {s : Set Bool}

/-- The filter has only one member. -/
private theorem base_top : ∀ O ∈ (StepFunctions.chainBase K (StepValues.fst_ne K)).F, O = univ :=
  fun _ ↦ mem_top.1

instance : MetacompactSpace (StepFunctions K) := StepFunctions.metacompactSpace

instance : MetacompactSpace (StepFunctions.chainBase K (StepValues.fst_ne K)).Z :=
  inferInstanceAs (MetacompactSpace (StepFunctions K))

instance : T1Space (StepFunctions.chainBase K (StepValues.fst_ne K)).Z :=
  inferInstanceAs (T1Space (StepFunctions K))

instance : CompletelyRegularSpace (StepFunctions.chainBase K (StepValues.fst_ne K)).Z :=
  inferInstanceAs (CompletelyRegularSpace (StepFunctions K))

instance : FrechetUrysohnSpace (StepFunctions.chainBase K (StepValues.fst_ne K)).Z :=
  inferInstanceAs (FrechetUrysohnSpace (StepFunctions K))

instance [ConnectedSpace K] : ConnectedSpace (StepFunctions.chainBase K (StepValues.fst_ne K)).Z :=
  inferInstanceAs (ConnectedSpace (StepFunctions K))

instance [PreconnectedSpace K] [LocallyConnectedSpace K] :
    LocallyConnectedSpace (StepFunctions.chainBase K (StepValues.fst_ne K)).Z :=
  inferInstanceAs (LocallyConnectedSpace (StepFunctions K))

instance [PathConnectedSpace K] :
    PathConnectedSpace (StepFunctions.chainBase K (StepValues.fst_ne K)).Z :=
  inferInstanceAs (PathConnectedSpace (StepFunctions K))

instance [PathConnectedSpace K] [LocallyPathConnectedSpace K] :
    LocallyPathConnectedSpace (StepFunctions.chainBase K (StepValues.fst_ne K)).Z :=
  inferInstanceAs (LocallyPathConnectedSpace (StepFunctions K))

instance [TotallyPathDisconnectedSpace K] :
    TotallyPathDisconnectedSpace (StepFunctions.chainBase K (StepValues.fst_ne K)).Z :=
  inferInstanceAs (TotallyPathDisconnectedSpace (StepFunctions K))

instance : Nonempty (StepChain K s) :=
  ⟨JonesChain.copy 0 (StepFunctions.const (StepValues.fst K))⟩

/-- The chain has the size of the continuum. -/
theorem mk_eq : Cardinal.mk (StepChain K s) = Cardinal.continuum :=
  JonesChain.mk_eq (StepFunctions.mk_eq StepValues.mk_eq)

instance : Nontrivial (StepChain K s) := Cardinal.one_lt_iff_nontrivial.1
  (mk_eq (K := K) (s := s) ▸ Cardinal.one_lt_aleph0.trans_le Cardinal.aleph0_le_continuum)

/-- The chain with one apex is not completely regular. -/
theorem not_completelyRegularSpace : ¬CompletelyRegularSpace (StepChain K {true}) :=
  JonesChain.not_completelyRegularSpace (singleton_nonempty _)

instance : FunctionallyHausdorffSpace (StepChain K {true}) :=
  JonesChain.functionallyHausdorffSpace subsingleton_singleton

/-- The chain with two apices is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace (StepChain K univ) :=
  JonesChain.not_functionallyHausdorffSpace

instance : MetacompactSpace (StepChain K s) := JonesChain.metacompactSpace

/-- The chain satisfies the countable chain condition. -/
theorem countableChainCondition : ∀ S : Set (Set (StepChain K s)),
    (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  JonesChain.countableChainCondition StepFunctions.countableChainCondition

instance : FrechetUrysohnSpace (StepChain K s) := JonesChain.frechetUrysohnSpace base_top

/-- The chain is meagre in itself. -/
theorem meagre : IsMeagre (univ : Set (StepChain K s)) := JonesChain.meagre StepFunctions.meagre

/-- The chain is not separable. -/
theorem not_separableSpace : ¬SeparableSpace (StepChain K s) :=
  JonesChain.not_separableSpace
    (fun _ h ↦ not_isMeagre_univ_of_isolated h (StepFunctions.meagre (K := K)))
    StepFunctions.not_separableSpace

/-- The chain is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace (StepChain K s) :=
  JonesChain.not_countablyParacompactSpace

/-- The chain is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology (StepChain K s) :=
  JonesChain.not_firstCountableTopology StepFunctions.not_firstCountableTopology

/-- The chain is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace (StepChain K s) :=
  let ⟨_, hf, h0, hu⟩ := StepFunctions.exists_unbounded StepValues.not_pseudocompact
    (StepValues.fst K) (StepValues.snd K)
  JonesChain.not_pseudocompactSpace hf (fun _ ↦ h0 _) hu

instance [ConnectedSpace K] [LocallyConnectedSpace K] : LocallyConnectedSpace (StepChain K s) :=
  JonesChain.locallyConnectedSpace fun _ hO ↦
    ⟨univ, univ_mem, (mem_top.1 hO).ge, isPreconnected_univ⟩

/-- The chain has no countable dispersion set. -/
theorem not_hasCountableDispersionSet [ConnectedSpace K] :
    ¬HasCountableDispersionSet (StepChain K s) :=
  JonesChain.not_hasCountableDispersionSet StepFunctions.not_hasCountableDispersionSet

instance [PathConnectedSpace K] : PathConnectedSpace (StepChain K s) :=
  JonesChain.pathConnectedSpace base_top

instance [PathConnectedSpace K] [LocallyPathConnectedSpace K] :
    LocallyPathConnectedSpace (StepChain K s) :=
  JonesChain.locallyPathConnectedSpace base_top

instance [TotallyPathDisconnectedSpace K] : TotallyPathDisconnectedSpace (StepChain K s) :=
  JonesChain.totallyPathDisconnectedSpace

/-- The clopen sets form a base of the Baire space. -/
private theorem baire_base : ∀ k : ℕ → ℕ, ∀ U ∈ 𝓝 k, ∃ V, IsClopen V ∧ k ∈ V ∧ V ⊆ U := by
  intro k U hU
  rw [nhds_pi, Filter.mem_pi'] at hU
  obtain ⟨t, A, hA, ht⟩ := hU
  exact ⟨⋂ i ∈ t, (fun f : ℕ → ℕ ↦ f i) ⁻¹' {k i}, isClopen_biInter_finset
    fun i _ ↦ (isClopen_discrete _).preimage (continuous_apply i), by simp,
    fun f hf ↦ ht fun i hi ↦ (show f i = k i from mem_iInter₂.1 hf i hi) ▸ mem_of_mem_nhds (hA i)⟩

instance : TotallySeparatedSpace (StepChain (ℕ → ℕ) {true}) :=
  JonesChain.totallySeparatedSpace (StepFunctions.exists_isClopen baire_base)
    subsingleton_singleton

instance : TotallyDisconnectedSpace (StepChain (ℕ → ℕ) s) :=
  JonesChain.totallyDisconnectedSpace (StepFunctions.exists_isClopen baire_base)

end StepChain

/-! ### Twisted cylinder functions -/

/-- The chain of copies of the space of twisted cylinder functions with values in `K`. -/
abbrev TwistedChain (K : Type) [NormedRing K] [NormOneClass K] [TwistedFunctions.SmallScalars K]
    [SecondCountableTopology K] (s : Set Bool) : Type :=
  JonesChain (TwistedFunctions.chainBase K) s

namespace TwistedChain

variable {K : Type} [NormedRing K] [NormOneClass K] [TwistedFunctions.SmallScalars K]
  [SecondCountableTopology K] {s : Set Bool}

instance : MetacompactSpace (TwistedFunctions K) := TwistedFunctions.metacompactSpace

instance : Nonempty (TwistedFunctions K) := ⟨TwistedFunctions.unit 0⟩

instance : Nontrivial (TwistedFunctions K) := Cardinal.one_lt_iff_nontrivial.1
  (TwistedFunctions.mk_eq (K := K) ▸
    Cardinal.one_lt_aleph0.trans_le Cardinal.aleph0_le_continuum)

instance : AnticompactSpace (TwistedFunctions K) := TwistedFunctions.anticompactSpace

instance : MetacompactSpace (TwistedFunctions.chainBase K).Z :=
  inferInstanceAs (MetacompactSpace (TwistedFunctions K))

instance : AnticompactSpace (TwistedFunctions.chainBase K).Z :=
  inferInstanceAs (AnticompactSpace (TwistedFunctions K))

instance : T1Space (TwistedFunctions.chainBase K).Z :=
  inferInstanceAs (T1Space (TwistedFunctions K))

instance : CompletelyRegularSpace (TwistedFunctions.chainBase K).Z :=
  inferInstanceAs (CompletelyRegularSpace (TwistedFunctions K))

instance : ConnectedSpace (TwistedFunctions.chainBase ℝ).Z :=
  inferInstanceAs (ConnectedSpace (TwistedFunctions ℝ))

instance : LocallyConnectedSpace (TwistedFunctions.chainBase ℝ).Z :=
  inferInstanceAs (LocallyConnectedSpace (TwistedFunctions ℝ))

instance : Nonempty (TwistedChain K s) := ⟨JonesChain.copy 0 (TwistedFunctions.unit 0)⟩

/-- The chain has the size of the continuum. -/
theorem mk_eq : Cardinal.mk (TwistedChain K s) = Cardinal.continuum :=
  JonesChain.mk_eq TwistedFunctions.mk_eq

instance : Nontrivial (TwistedChain K s) := Cardinal.one_lt_iff_nontrivial.1
  (mk_eq (K := K) (s := s) ▸ Cardinal.one_lt_aleph0.trans_le Cardinal.aleph0_le_continuum)

/-- The chain with one apex is not completely regular. -/
theorem not_completelyRegularSpace : ¬CompletelyRegularSpace (TwistedChain K {true}) :=
  JonesChain.not_completelyRegularSpace (singleton_nonempty _)

instance : FunctionallyHausdorffSpace (TwistedChain K {true}) :=
  JonesChain.functionallyHausdorffSpace subsingleton_singleton

/-- The chain with two apices is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace (TwistedChain K univ) :=
  JonesChain.not_functionallyHausdorffSpace

instance : MetacompactSpace (TwistedChain K s) := JonesChain.metacompactSpace

/-- The chain satisfies the countable chain condition. -/
theorem countableChainCondition : ∀ S : Set (Set (TwistedChain K s)),
    (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  JonesChain.countableChainCondition TwistedFunctions.countableChainCondition

instance : AnticompactSpace (TwistedChain K s) :=
  JonesChain.anticompactSpace TwistedFunctions.compl_singleton_mem

/-- The chain is meagre in itself. -/
theorem meagre : IsMeagre (univ : Set (TwistedChain K s)) :=
  JonesChain.meagre TwistedFunctions.meagre

/-- The chain is not separable. -/
theorem not_separableSpace : ¬SeparableSpace (TwistedChain K s) :=
  JonesChain.not_separableSpace
    (fun _ h ↦ not_isMeagre_univ_of_isolated h (TwistedFunctions.meagre (K := K)))
    TwistedFunctions.not_separableSpace

/-- The chain is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace (TwistedChain K s) :=
  JonesChain.not_countablyTightSpace TwistedFunctions.not_countablyTightSpace

/-- The chain is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace (TwistedChain K s) :=
  JonesChain.not_countablyParacompactSpace

/-- The chain is not pseudocompact. -/
theorem not_pseudocompactSpace (hK : ∀ r : ℝ, ∃ k : K, r < ‖k‖) :
    ¬PseudocompactSpace (TwistedChain K s) :=
  JonesChain.not_pseudocompactSpace (TwistedFunctions.continuous_apply _).norm
    (fun _ ↦ norm_eq_zero.2 (TwistedFunctions.unit_empty _)) (TwistedFunctions.not_bddAbove hK)

/-- The real line is unbounded. -/
theorem unbounded_real (r : ℝ) : ∃ k : ℝ, r < ‖k‖ := NormedField.exists_lt_norm ℝ r

/-- The set of integers is unbounded. -/
theorem unbounded_int (r : ℝ) : ∃ k : ℤ, r < ‖k‖ := by
  obtain ⟨n, hn⟩ := exists_nat_gt r
  exact ⟨n, by simpa [Int.norm_eq_abs] using hn⟩

instance : LocallyConnectedSpace (TwistedChain ℝ s) :=
  JonesChain.locallyConnectedSpace TwistedFunctions.exists_isPreconnected

/-- The chain has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet (TwistedChain ℝ s) :=
  JonesChain.not_hasCountableDispersionSet TwistedFunctions.not_hasCountableDispersionSet

instance : TotallySeparatedSpace (TwistedChain ℤ {true}) :=
  JonesChain.totallySeparatedSpace TwistedFunctions.exists_isClopen subsingleton_singleton

instance : TotallyDisconnectedSpace (TwistedChain ℤ s) :=
  JonesChain.totallyDisconnectedSpace TwistedFunctions.exists_isClopen

end TwistedChain

end TopologyByExample
