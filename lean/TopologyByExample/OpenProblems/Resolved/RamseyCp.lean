/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RecentProgress2
public import TopologyByExample.Theorems.AlphaHitting
import all TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Spaces.TowerFirstHits
import TopologyByExample.Theorems.CpDevelopable
import TopologyByExample.Theorems.FrechetAlpha

/-!
# Ramsey and α₁.₅ for spaces of continuous functions

The Ramsey property for pointwise convergence is equivalent to α₂. Under the
Laver principles this implies α₁. Under CH the Michael modification of a
sparse tower gives a counterexample even to the implication to α₁.₅.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


public section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3522

open RecentProgress2 Alpha

variable {X : Type*} [TopologicalSpace X]

private theorem converges_range {x : X} {f : ℕ → X} (hf : Tendsto f atTop (𝓝 x)) :
    Converges x (range f) := by
  intro U hU
  rw [← Nat.cofinite_eq_atTop] at hf
  exact ((mem_cofinite.mp (hf hU)).image f).subset
    (by rintro _ ⟨⟨n, rfl⟩, hn⟩; exact ⟨n, hn, rfl⟩)

private theorem enumerate {x : X} {A : Set X} (hc : A.Countable) (hi : A.Infinite)
    (ht : Converges x A) : ∃ f : ℕ → X, range f = A ∧ Tendsto f atTop (𝓝 x) := by
  have : Countable A := hc.to_subtype
  have : Infinite A := hi.to_subtype
  obtain ⟨e⟩ := nonempty_equiv_of_countable (α := ℕ) (β := A)
  let f : ℕ → X := Subtype.val ∘ e
  have hf : Injective f := Subtype.val_injective.comp e.injective
  refine ⟨f, ?_, ?_⟩
  · simp only [f, range_comp, e.surjective.range_eq, image_univ,
      Subtype.range_coe_subtype, ofPred_mem_eq]
  rw [← Nat.cofinite_eq_atTop]
  intro U hU
  exact mem_cofinite.mpr (((ht U hU).preimage hf.injOn).subset
    fun n hn ↦ ⟨(e n).property, hn⟩)

/-- For α₂ one may work with converging sets or with infinite-range sequences. -/
theorem alphaTwo_iff : IsAlpha2Space X ↔ Space .two X := by
  constructor
  · intro h
    constructor
    intro x s hs _
    choose f he ht using fun n ↦ enumerate (hs n).1 (hs n).2.1 (hs n).2.2
    obtain ⟨t, htx, hm⟩ := h x f (fun n ↦ ⟨ht n, (he n).symm ▸ (hs n).2.1⟩)
    let A := range t ∩ ⋃ n, s n
    have hA (n : ℕ) : (s n ∩ A).Infinite := by
      have hn := hm n
      rw [he n] at hn
      apply hn.mono
      intro y hy
      exact ⟨hy.1, hy.2, mem_iUnion.mpr ⟨n, hy.1⟩⟩
    exact ⟨A, inter_subset_right, (countable_range _).mono inter_subset_left,
      (hA 0).mono inter_subset_right, fun U hU ↦
        (converges_range htx U hU).subset (sdiff_subset_sdiff_left inter_subset_left), hA⟩
  · intro h x s hs
    obtain ⟨A, -, hc, hi, ht, hm⟩ := h.out x (fun n ↦ range (s n))
      (fun n ↦ ⟨countable_range _, (hs n).2, converges_range (hs n).1⟩) (by nofun)
    obtain ⟨t, he, htx⟩ := enumerate hc hi ht
    exact ⟨t, htx, by rw [he]; exact hm⟩

/-- For α₁.₅ adjoining the limit to the amalgamation takes care of repeated
terms in the input sequences. -/
theorem alphaHalf_iff [T1Space X] : IsAlphaThreeHalvesSpace X ↔ Space .half X := by
  constructor
  · intro h
    constructor
    intro x s hs hd
    choose f he ht using fun n ↦ enumerate (hs n).1 (hs n).2.1 (hs n).2.2
    obtain ⟨t, htx, hm⟩ := h x f (fun n ↦ ⟨ht n, (he n).symm ▸ (hs n).2.1⟩)
      (fun i j hij ↦ by dsimp; rw [he, he]; exact hd rfl hij)
    let A := range t ∩ ⋃ n, s n
    have hA : {n | (s n \ A).Finite}.Infinite := by
      refine hm.mono ?_
      rintro n ⟨k, hk⟩
      refine ((finite_Iio k).image (f n)).subset ?_
      rintro y ⟨hy, hny⟩
      obtain ⟨j, rfl⟩ := (show y ∈ range (f n) from (he n).symm ▸ hy)
      exact ⟨j, lt_of_not_ge (fun hj ↦ hny ⟨hk j hj, mem_iUnion.mpr ⟨n, hy⟩⟩), rfl⟩
    obtain ⟨n, hn⟩ := hA.nonempty
    have hi := (hs n).2.1.sdiff (show (s n \ A).Finite from hn)
    exact ⟨A, inter_subset_right, (countable_range _).mono inter_subset_left,
      hi.mono (by intro y hy; exact by_contra fun ha ↦ hy.2 ⟨hy.1, ha⟩), fun U hU ↦
        (converges_range htx U hU).subset (sdiff_subset_sdiff_left inter_subset_left), hA⟩
  · intro h x s hs hd
    obtain ⟨A, -, hc, hi, ht, hm⟩ := h.out x (fun n ↦ range (s n))
      (fun n ↦ ⟨countable_range _, (hs n).2, converges_range (hs n).1⟩) (fun _ ↦ hd)
    have ht' : Converges x (insert x A) := fun U hU ↦
      ((ht U hU).insert x).subset fun y hy ↦
        hy.1.imp_right fun ha ↦ ⟨ha, hy.2⟩
    obtain ⟨t, he, htx⟩ := enumerate (hc.insert x) (hi.mono (subset_insert _ _)) ht'
    refine ⟨t, htx, Set.Infinite.mono ?_ hm⟩
    intro n hn
    have hf : (range (s n) \ insert x A).Finite :=
      Set.Finite.subset hn (sdiff_subset_sdiff_right (subset_insert _ _))
    have hu := hf.isClosed.isOpen_compl.mem_nhds
      (show x ∈ (range (s n) \ insert x A)ᶜ from fun hx ↦ hx.2 (mem_insert _ _))
    obtain ⟨k, hk⟩ := eventually_atTop.1 ((hs n).1.eventually hu)
    exact ⟨k, fun j hj ↦ by rw [he]; exact by_contra fun hy ↦ hk j hj ⟨mem_range_self j, hy⟩⟩

/-- Dow's implication proves TBE-OP-3522 under the Laver principles. -/
theorem of_laver (hp : LaverPrinciples) : ShakhmatovCpRamseyEquivAlphaThreeHalves := by
  intro X _ hX
  have : T1Space (CpSpace X) := by unfold CpSpace; infer_instance
  rw [TbeOp3191.proved X hX, alphaTwo_iff, alphaHalf_iff]
  exact ⟨fun h ↦ one_half (one_of_two_of_laver hp h), half_two⟩

/-- The full Michael tower refutes TBE-OP-3522 under CH. -/
theorem not_of_ch (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ ShakhmatovCpRamseyEquivAlphaThreeHalves := by
  intro hyp
  let X := MichaelTower.Full h
  have : ZeroDimensionalSpace X := MichaelTower.full_zero h
  have : T2Space X := MichaelModification.hausdorff
  have hX : T35Space X := by infer_instance
  have : T1Space (CpSpace X) := by unfold CpSpace; infer_instance
  let e : CpSpace X ≃ₜ PointwiseFunctionSpace X ℝ := PointwiseFunctionSpace.homeomorphSubtype.symm
  have : Develop.Developable ℝ := Develop.metric
  have htwo : Space .two (PointwiseFunctionSpace X ℝ) :=
    (PointwiseFunctionSpace.strict_of_gerlitsNagy (Y := ℝ)
      (SelectionPrinciples.selectionS1_of_omegaGamma (MichaelTower.full_gamma h))).alphaTwo
  exact MichaelTower.full_not_half h ((space_iff e).mp (alphaHalf_iff.mp
    ((hyp X hX).mp ((TbeOp3191.proved X hX).mpr (alphaTwo_iff.mpr ((space_iff e).mpr htwo))))))

end TopologyByExample.OpenProblems.Solutions.TbeOp3522
