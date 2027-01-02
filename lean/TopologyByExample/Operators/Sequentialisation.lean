/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Sequences

/-!
# Sequentialisation

The sequentialisation of a space keeps its points and its convergent sequences with their
specified limits. Its open sets can be tested by a single domain, the one-point compactification
of the discrete natural numbers. Continuous maps from any sequential space lift uniquely along
the continuous bijection from the sequentialisation to the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.CondensedTopology

/-- The points of a space equipped with the topology of sequentially open sets. -/
def Sequentialisation (X : Type*) := X

namespace Sequentialisation

/-- The canonical identification of the points with the original set. -/
def equiv (X : Type*) : Sequentialisation X ≃ X := Equiv.refl X

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- The open sets are the sequentially open sets of the original space. -/
instance : TopologicalSpace (Sequentialisation X) where
  IsOpen U := ∀ ⦃u : ℕ → X⦄ ⦃x : X⦄, Tendsto u atTop (𝓝 x) →
    (equiv X).symm x ∈ U → ∀ᶠ n in atTop, (equiv X).symm (u n) ∈ U
  isOpen_univ := fun _ _ _ _ ↦ Eventually.of_forall fun _ ↦ mem_univ _
  isOpen_inter _ _ hs ht := fun _ _ h hx ↦ (hs h hx.1).and (ht h hx.2)
  isOpen_sUnion _ h := by
    rintro u x hu ⟨U, hU, hx⟩
    exact (h U hU hu hx).mono fun _ hn ↦ mem_sUnion_of_mem hn hU

/-- Membership in an open set persists eventually along each sequence converging to the point. -/
theorem isOpen_iff {U : Set (Sequentialisation X)} :
    IsOpen U ↔ ∀ ⦃u : ℕ → X⦄ ⦃x : X⦄, Tendsto u atTop (𝓝 x) →
      (equiv X).symm x ∈ U → ∀ᶠ n in atTop, (equiv X).symm (u n) ∈ U :=
  Iff.rfl

/-- Sequentialisation refines the original topology. -/
theorem continuous_equiv : Continuous (equiv X) :=
  continuous_def.mpr fun _ hU ↦ isOpen_iff.mpr fun _ _ hu hx ↦ hu (hU.mem_nhds hx)

/-- The inverse bijection preserves every sequence-limit pair. -/
theorem seqContinuous_symm : SeqContinuous (equiv X).symm :=
  fun _ _ hu ↦ tendsto_nhds.mpr fun _ hU hx ↦ isOpen_iff.mp hU hu hx

/-- The test keeps the specified limit, including in spaces where limits need not be unique. -/
theorem tendsto_iff {u : ℕ → X} {x : X} :
    Tendsto ((equiv X).symm ∘ u) atTop (𝓝 ((equiv X).symm x)) ↔ Tendsto u atTop (𝓝 x) :=
  ⟨fun hu ↦ continuous_equiv.seqContinuous hu, fun hu ↦ seqContinuous_symm hu⟩

/-- A constant sequence detects specialisation, even when it has several limits. -/
theorem specializes_iff {x y : X} :
    (equiv X).symm x ⤳ (equiv X).symm y ↔ x ⤳ y := by
  refine ⟨fun h ↦ h.map continuous_equiv, fun h ↦ specializes_iff_forall_open.mpr ?_⟩
  intro U hU hy
  have ht : Tendsto (fun _ : ℕ ↦ x) atTop (𝓝 y) := tendsto_const_nhds.mono_right h
  exact eventually_const.mp (isOpen_iff.mp hU ht hy)

/-- Sequentialisation preserves and reflects the T₁ axiom. -/
theorem t1Space_iff : T1Space (Sequentialisation X) ↔ T1Space X := by
  refine ⟨fun _ ↦ t1Space_iff_specializes_imp_eq.mpr fun _ _ h ↦ ?_, fun _ ↦
    t1Space_of_injective_of_continuous (equiv X).injective continuous_equiv⟩
  exact (equiv X).symm.injective (specializes_iff.mpr h).eq

/-- Every sequentialisation is a sequential space. -/
instance : SequentialSpace (Sequentialisation X) where
  isClosed_of_seq U hU := by
    apply isOpen_compl_iff.mp
    refine isOpen_iff.mpr fun u x hu hx ↦ ?_
    by_contra h
    obtain ⟨φ, hφ, hn⟩ := extraction_of_frequently_atTop (not_eventually.mp h)
    apply hx
    exact hU (fun n ↦ not_not.mp (hn n)) ((seqContinuous_symm hu).comp hφ.tendsto_atTop)

/-- The closed sets of the sequentialisation are precisely the sequentially closed sets
of the original space. -/
theorem isClosed_iff {U : Set (Sequentialisation X)} :
    IsClosed U ↔ IsSeqClosed ((equiv X).symm ⁻¹' U) :=
  ⟨fun h ↦ h.isSeqClosed.preimage seqContinuous_symm,
    fun h ↦ (h.preimage continuous_equiv.seqContinuous).isClosed⟩

/-- The sequentialisation is discrete exactly when each convergent sequence is eventually
equal to each of its limits. -/
theorem discreteTopology_iff :
    DiscreteTopology (Sequentialisation X) ↔
      ∀ (u : ℕ → X) (x : X), Tendsto u atTop (𝓝 x) → ∀ᶠ n in atTop, u n = x := by
  rw [discreteTopology_iff_isOpen_singleton]
  refine ⟨fun h u x hu ↦ isOpen_iff.mp (h ((equiv X).symm x)) hu rfl, ?_⟩
  intro h y
  refine isOpen_iff.mpr fun u x hu hx ↦ ?_
  exact (h u x hu).mono fun _ hn ↦ hn.symm ▸ hx

/-- Sequentially open sets are precisely those detected by convergent-sequence probes. -/
theorem isOpen_iff_onePoint {U : Set (Sequentialisation X)} :
    IsOpen U ↔ ∀ f : C(OnePoint ℕ, X), IsOpen (((equiv X).symm ∘ f) ⁻¹' U) := by
  constructor
  · intro hU f
    refine OnePoint.isOpen_def.mpr ⟨fun hx ↦ ?_, isOpen_discrete _⟩
    have h := isOpen_iff.mp hU ((OnePoint.continuous_iff_from_nat f).mp f.continuous) hx
    rw [← Nat.cofinite_eq_atTop] at h
    exact (mem_cofinite.mp h).isCompact
  · refine fun h ↦ isOpen_iff.mpr fun u x hu hx ↦ ?_
    have hseq := (OnePoint.continuous_iff_from_nat id).mp continuous_id
    exact hseq ((h (OnePoint.continuousMapMkNat u x hu)).mem_nhds hx)

/-- Maps out of the sequentialisation are exactly the sequentially continuous maps on the
original space. -/
theorem continuous_from_iff {f : X → Y} :
    Continuous (f ∘ equiv X) ↔ SeqContinuous f :=
  ⟨fun hf _ _ hu ↦ hf.seqContinuous (seqContinuous_symm hu),
    fun hf ↦ SeqContinuous.continuous fun _ _ hu ↦ hf (continuous_equiv.seqContinuous hu)⟩

/-- Every continuous map from a sequential space lifts, and continuity can be checked before
lifting. -/
theorem continuous_iff [SequentialSpace Y] {f : Y → X} :
    Continuous ((equiv X).symm ∘ f) ↔ Continuous f :=
  ⟨fun hf ↦ continuous_equiv.comp hf,
    fun hf ↦ SeqContinuous.continuous fun _ _ hu ↦ seqContinuous_symm (hf.seqContinuous hu)⟩

/-- Continuous maps from a sequential space correspond by the pointwise identification. -/
def liftEquiv (Y X : Type*) [TopologicalSpace Y] [TopologicalSpace X] [SequentialSpace Y] :
    C(Y, X) ≃ C(Y, Sequentialisation X) where
  toFun f := ⟨(equiv X).symm ∘ f, continuous_iff.mpr f.continuous⟩
  invFun f := ⟨equiv X ∘ f, continuous_equiv.comp f.continuous⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- A continuous map on the original spaces induces one on the sequentialisations. -/
def map (f : C(X, Y)) : C(Sequentialisation X, Sequentialisation Y) :=
  ⟨(equiv Y).symm ∘ f ∘ equiv X, continuous_iff.mpr (f.continuous.comp continuous_equiv)⟩

/-- The canonical maps to the original spaces commute with the induced maps. -/
@[simp]
theorem equiv_map (f : C(X, Y)) (x : Sequentialisation X) :
    equiv Y (map f x) = f (equiv X x) := rfl

/-- The induced map of the identity is the identity. -/
@[simp]
theorem map_id : map (ContinuousMap.id X) = ContinuousMap.id (Sequentialisation X) := rfl

/-- Induced maps respect composition. -/
theorem map_comp (g : C(Y, Z)) (f : C(X, Y)) : map (g.comp f) = (map g).comp (map f) := rfl

/-- A homeomorphism induces a homeomorphism of sequentialisations with the same point map. -/
def mapHomeomorph (e : X ≃ₜ Y) : Sequentialisation X ≃ₜ Sequentialisation Y where
  toEquiv := (equiv X).trans (e.toEquiv.trans (equiv Y).symm)
  continuous_toFun := (map e.toContinuousMap).continuous
  continuous_invFun := (map e.symm.toContinuousMap).continuous

/-- Sequential spaces are unchanged by sequentialisation. -/
def homeo (X : Type*) [TopologicalSpace X] [SequentialSpace X] : Sequentialisation X ≃ₜ X where
  toEquiv := equiv X
  continuous_toFun := continuous_equiv
  continuous_invFun := seqContinuous_symm.continuous

/-- The identity back to the original space has continuous inverse exactly for sequential
spaces. -/
theorem continuous_symm_iff : Continuous (equiv X).symm ↔ SequentialSpace X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ seqContinuous_symm.continuous⟩
  let e : Sequentialisation X ≃ₜ X :=
    { toEquiv := equiv X, continuous_toFun := continuous_equiv, continuous_invFun := h }
  exact e.isQuotientMap.sequentialSpace

/-- Applying sequentialisation twice has the same effect as applying it once. -/
def idempotent (X : Type*) [TopologicalSpace X] :
    Sequentialisation (Sequentialisation X) ≃ₜ Sequentialisation X :=
  homeo (Sequentialisation X)

/-- A continuous bijection from a sequential space that lifts each convergent sequence
with its specified limit identifies its source with the sequentialisation of the target. -/
def homeoOfLifts (e : Y ≃ X) [SequentialSpace Y] (he : Continuous e)
    (hl : SeqContinuous e.symm) : Y ≃ₜ Sequentialisation X where
  toEquiv := e.trans (equiv X).symm
  continuous_toFun := (continuous_iff (f := e)).mpr he
  continuous_invFun := (continuous_from_iff (f := e.symm)).mpr hl

/-- The homeomorphism obtained by lifting sequences induces the specified bijection. -/
@[simp]
theorem equiv_homeoOfLifts (e : Y ≃ X) [SequentialSpace Y] (he : Continuous e)
    (hl : SeqContinuous e.symm) (y : Y) :
    equiv X (homeoOfLifts e he hl y) = e y := rfl

end Sequentialisation

end TopologyByExample.CondensedTopology
