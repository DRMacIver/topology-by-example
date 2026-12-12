/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.DeletedFortCube
public import TopologyByExample.Theorems.IndiscreteCardinality
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Product
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Operators.CountablePower

/-!
# Separation properties of frontier examples

Moore's L-space embeds into a product of countable spaces. Its noncompactness
follows from the oscillation theorem and the uniform Kronecker theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.BasicSeparation

open OpenProblemFrontierSpaces OpenProblems.Solutions Topology TopologicalSpace Set

/-- The excluded point adds one point to the two ordinary points. -/
theorem excludedPoint_finite : Finite (OpenExtension Bool) := by
  unfold OpenExtension
  infer_instance

/-- Changing the topology does not change the cardinality. -/
theorem indiscreteNat_not_finite : ¬ Finite (WithTopology ℕ ⊤) := by
  have : Infinite (WithTopology ℕ ⊤) := (WithTopology.equiv ℕ ⊤).infinite_iff.mpr inferInstance
  exact Infinite.not_finite

theorem vanMillPol_metrizable : MetrizableSpace VanMillPolBaireSpace := by
  have h (S : Set OmegaOne) : MetrizableSpace (StationaryBaire.SupSpace S) := by
    have : MetrizableSpace (ℕ → StationaryBaire.DOmega) :=
      metrizableSpace_pi_nat_iff.mpr inferInstance
    exact (IsEmbedding.subtypeVal (p := fun f ↦ StationaryBaire.seqSup f ∈ S)).metrizableSpace
  exact metrizableSpace_sum_iff.mpr ⟨h _, h _⟩

theorem vanMillPol_not_completelyMetrizable :
    ¬IsCompletelyMetrizableSpace VanMillPolBaireSpace := by
  intro h
  have := isCompletelyMetrizableSpace_pi_nat_iff.mpr h
  exact vanMillPolBaireSpace_countablePower_not_baire inferInstance

open StationaryBaire in
theorem vanMillPol_not_separable : ¬SeparableSpace VanMillPolBaireSpace := by
  intro h
  have := (separableSpace_sum_iff.mp h).1
  let f (x : SupSpace vanMillPolStationary) := x.val 0
  have hf : Function.Surjective f := by
    intro y
    obtain ⟨g, hg, hs⟩ := exists_mem_cyl
      (unbounded_of_isStationary vanMillPolStationary_isStationary) [DOmega.toOmega y]
    exact ⟨⟨g, hs⟩, DOmega.toOmega.injective (hg 0 (by simp))⟩
  have hsep := hf.denseRange.separableSpace ((continuous_apply 0).comp continuous_subtypeVal)
  have := separableSpace_iff_countable.mp hsep
  exact not_countable_univ (α := OmegaOne)
    (DOmega.toOmega.surjective.range_eq ▸ countable_range DOmega.toOmega)

theorem vanMillPol_zeroDimensional : ZeroDimensionalSpace VanMillPolBaireSpace := by
  have h (S : Set OmegaOne) : ZeroDimensionalSpace (StationaryBaire.SupSpace S) :=
    zeroDimensionalSpace_of_isInducing
      (IsInducing.subtypeVal (t := {f | StationaryBaire.seqSup f ∈ S}))
  exact zeroDimensionalSpace_sum_iff.mpr ⟨h _, h _⟩

theorem sigmaProduct_zeroDimensional : ZeroDimensionalSpace SigmaProductCantorCubePowersetReals :=
  zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

open Spaces.DeletedFortCube in
theorem deletedFortCube_not_firstCountable : ¬FirstCountableTopology Space := by
  intro h
  let : Uncountable DiscreteReal :=
    Function.Injective.uncountable (f := DiscreteReal.mk) (fun _ _ e ↦ congrArg DiscreteReal.val e)
  let f : OnePoint DiscreteReal → Space := fun t ↦
    ⟨fun i ↦ if i = 0 then t else ↑(DiscreteReal.mk 0), 1, by simp⟩
  have hf : Continuous f := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    by_cases hi : i = 0
    · simp only [ite_eq_left hi]
      exact continuous_id
    · simp only [ite_eq_right hi]
      exact continuous_const
  exact FortSpaces.not_firstCountableTopology (X := DiscreteReal)
    (IsEmbedding.of_leftInverse (f := fun p : Space ↦ p.val 0) (g := f)
      (by intro t; simp [f])
      ((continuous_apply _).comp continuous_subtypeVal) hf).firstCountableTopology

open MooreLSpace

private theorem moore_t2 {z : Ω → UnitAddCircle} (c : Ω → Ω → ℕ)
    (hz : LinearIndependent ℤ z) : T2Space (MooreSpace z c) := by
  refine IsEmbedding.t2Space (f := embed z c) ⟨isInducing_embed z c, ?_⟩
  have hne (x y : MooreSpace z c) (hlt : x.toΩ < y.toΩ) : embed z c x ≠ embed z c y := by
    intro e
    exact nsmul_ne_zero_of_linearIndependent hz x.toΩ (Nat.succ_ne_zero (c x.toΩ y.toΩ))
      (by simpa [embed, point, hlt] using congrFun e.symm x.toΩ)
  rintro ⟨x⟩ ⟨y⟩ e
  rcases lt_trichotomy x y with h | rfl | h
  · exact (hne _ _ h e).elim
  · rfl
  · exact (hne _ _ h e.symm).elim

theorem mooreZfcLSpace_t2 : T2Space MooreZfcLSpace :=
  moore_t2 _ mooreZ_linearIndependent

private theorem moore_zeroDimensional (z : Ω → UnitAddCircle) (c : Ω → Ω → ℕ) :
    ZeroDimensionalSpace (MooreSpace z c) := by
  let S (α : Ω) := range fun n : ℕ ↦ n • z α
  let : ∀ α, ZeroDimensionalSpace (S α) := fun α ↦ by
    have := (countable_range fun n : ℕ ↦ n • z α).to_subtype
    exact CompletelyRegularSpace.zeroDimensionalSpace_of_cardinalMk_lt_continuum
      (Cardinal.mk_le_aleph0.trans_lt Cardinal.aleph0_lt_continuum)
  have h (x : MooreSpace z c) (α : Ω) : embed z c x α ∈ S α := by
    unfold embed point
    split
    · exact ⟨_, rfl⟩
    · exact ⟨0, zero_smul _ _⟩
  let f : MooreSpace z c → ∀ α, S α := fun x α ↦ ⟨_, h x α⟩
  have hf : Continuous f := continuous_pi fun α ↦
    ((continuous_apply α).comp (isInducing_embed z c).continuous).subtype_mk _
  exact zeroDimensionalSpace_of_isInducing (IsInducing.of_comp hf
    (continuous_pi (fun α ↦ continuous_subtypeVal.comp (continuous_apply α)))
    (isInducing_embed z c))

theorem mooreZfcLSpace_zeroDimensional : ZeroDimensionalSpace MooreZfcLSpace :=
  moore_zeroDimensional _ _

private theorem moore_not_compact (z : Ω → UnitAddCircle) (c : Ω → Ω → ℕ)
    (hz : LinearIndependent ℤ z) (hc : OscHypothesis c) : ¬CompactSpace (MooreSpace z c) := by
  intro h
  let p (α : Ω) (x : MooreSpace z c) := embed z c x α
  have hkr (α : Ω) : ∃ N : ℕ, ∀ u : UnitAddCircle, ∃ m ≤ N,
      u + m • z α ∉ range (p α) := by
    have hclosed : IsClosed (range (p α)) :=
      (isCompact_range ((continuous_apply α).comp (isInducing_embed z c).continuous)).isClosed
    have hmiss : -z α ∉ range (p α) := by
      rintro ⟨x, hx⟩
      have hn (n : ℕ) : n • z α ≠ -z α := by
        intro he
        apply nsmul_ne_zero_of_linearIndependent hz α (Nat.succ_ne_zero n)
        rw [succ_nsmul, he, neg_add_cancel]
      simp only [p, embed, point] at hx
      split at hx
      · exact hn _ hx
      · exact hn 0 (by simpa using hx)
    let a : Fin 1 → Ω := fun _ ↦ α
    obtain ⟨N, hN⟩ := uniformKronecker 1 (z ∘ a) (hz.comp _ (Function.injective_of_subsingleton a))
      _ (hclosed.isOpen_compl.preimage (continuous_apply (0 : Fin 1))) ⟨fun _ ↦ -z α, hmiss⟩
    refine ⟨N, fun u ↦ ?_⟩
    obtain ⟨m, hm, hmu⟩ := hN fun _ ↦ u
    exact ⟨m, hm, hmu⟩
  choose N hN using hkr
  obtain ⟨n, hn⟩ := exists_not_bddAbove_fiber not_bddAbove_univ N
  let A : Set (Fin 1 → Ω) := {a | N (a 0) = n}
  have hA (γ : Ω) : ∃ a ∈ A, ∀ i, γ < a i := by
    obtain ⟨α, hα, hγα⟩ := not_bddAbove_iff.mp hn γ
    exact ⟨fun _ ↦ α, hα.2, fun _ ↦ hγα⟩
  obtain ⟨a, ha, b, -, hab, hcb⟩ := hc 1 A univ hA (not_bddAbove_iff.mp not_bddAbove_univ) n
  obtain ⟨m, hm, hmu⟩ := hN (a 0) ((c (a 0) (b 0) + 1) • z (a 0))
  change N (a 0) = n at ha
  rw [ha] at hm
  let i : Fin (n + 1) := ⟨m, Nat.lt_succ_of_le hm⟩
  refine hmu ⟨⟨b i⟩, ?_⟩
  simp only [p, embed, point, ite_eq_left (hab 0 i), hcb 0 i]
  rw [add_right_comm, add_nsmul]

theorem mooreZfcLSpace_not_compact : ¬CompactSpace MooreZfcLSpace :=
  moore_not_compact _ _ mooreZ_linearIndependent
    (oscHypothesis_of _ _ coherentFTO_coherentSeq lowerTraceAxioms)

end TopologyByExample.BasicSeparation
