/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.Cozero
public import TopologyByExample.Theorems.AlphaBranch.Universal
import all TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Quasinormality and cozero membership tests

The last visits of a continuous sequence have cozero upper levels.
Conversely a cozero upper level can be recorded by an excursion to
one in a continuous sequence that is eventually zero at each point.
These translations require no separation hypothesis on the domain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.SelectionPrinciples

open Alpha Alpha.Orthogonal CardinalCharacteristics PointwiseFunctionSpace

variable {X : Type*} [TopologicalSpace X]

/-- A map with cozero strict upper levels has bounded image on a QN space. -/
theorem QN.bounded (h : QN X) (g : X → ℕ → ℕ)
    (ho : ∀ i m, IsCozero {x | m < g x i}) : IsEventuallyBounded (range g) := by
  choose b h0 h1 he using fun i m ↦ (ho i m).exists_bumps
  let s (i p : ℕ) : PointwiseFunctionSpace X ℝ := ⟨b i p.unpair.1 p.unpair.2⟩
  have hs (i) : Tendsto (s i) atTop (𝓝 (origin X)) := by
    refine isEmbedding_toFun.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun x ↦ ?_)
    have hx := flatten_bumps (he i) x (N := g x i) fun m hm ↦ h0 i m x hm.not_gt
    exact tendsto_const_nhds.congr' (hx.mono fun _ hi ↦ hi.symm)
  obtain ⟨d, hd⟩ := (show Selects .one (origin X) from (one_iff_qn.mpr h).out _).uniform hs
  refine ⟨d, ?_⟩
  rintro _ ⟨x, rfl⟩
  have hc : Continuous (fun p : PointwiseFunctionSpace X ℝ ↦ p.toFun x) :=
    (continuous_apply x).comp isEmbedding_toFun.continuous
  have hU : {p : PointwiseFunctionSpace X ℝ | p.toFun x < 1} ∈ 𝓝 (origin X) :=
    (isOpen_lt hc continuous_const).mem_nhds (show (origin X).toFun x < 1 from zero_lt_one)
  filter_upwards [hd _ hU] with i hi
  refine le_of_not_gt fun hlt ↦ ?_
  obtain ⟨k, hk⟩ := h1 i (d i) x hlt
  have hlt' : (s i (Nat.pair (d i) k)).toFun x < 1 := hi _ (Nat.left_le_pair _ _)
  change b i (Nat.pair (d i) k).unpair.1 (Nat.pair (d i) k).unpair.2 x < 1 at hlt'
  rw [Nat.unpair_pair, hk] at hlt'
  exact lt_irrefl _ hlt'

private theorem cozero_union {A : ℕ → Set X} (ha : ∀ i, IsCozero (A i)) (S : Set ℕ) :
    IsCozero (⋃ i ∈ S, A i) := by
  rw [← sUnion_image]
  exact isCozero_sUnion ((to_countable S).image A) (forall_mem_image.mpr fun i _ ↦ ha i)

/-- Even the weakest uniform test for cozero memberships gives QN.
Use the sets where a visit above the desired accuracy is still to come. -/
theorem qn_of_four_cozero (h : OnFamilies .four (fun U : Set X ↦ IsCozero U)) : QN X := by
  intro f hf
  let V (i m : ℕ) := {x | accuracy i < |f m x|}
  have hv (i m) : IsCozero (V i m) :=
    IsCozero.preimage (U := Ioi (accuracy i))
      (isZeroSet_of_closed_perfectlyNormal isOpen_Ioi.isClosed_compl) (f m).continuous.abs
  have he (x : X) (i : ℕ) : ∀ᶠ k in atTop, x ∉ ⋃ m ∈ Ici k, V i m := by
    obtain ⟨N, hn⟩ := (Metric.tendsto_nhds.mp (hf x) _ (accuracy_pos i)).exists_forall_of_atTop
    filter_upwards [eventually_ge_atTop N] with k hk h
    obtain ⟨m, hm, hx⟩ := mem_iUnion₂.mp h
    have hm' := hn m (hk.trans hm)
    rw [Real.dist_eq, sub_zero] at hm'
    exact hm'.not_gt hx
  obtain ⟨d, hd⟩ := h.diagonal (fun _ h _ ↦ cozero_union h _) _
    (fun i k ↦ cozero_union (hv i) (Ici k)) he
  refine QuasiNull.of_cutoffs accuracy_pos accuracy_tendsto (d := d) fun x ↦ ?_
  filter_upwards [hd x] with i hi m hm
  exact le_of_not_gt fun h ↦ hi (mem_iUnion₂.mpr ⟨m, hm, h⟩)

end TopologyByExample.SelectionPrinciples
