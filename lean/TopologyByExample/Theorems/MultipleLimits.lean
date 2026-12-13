/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Spaces.CofiniteChains
public import TopologyByExample.Spaces.CofiniteWithDiscreteTail
public import TopologyByExample.Spaces.NovakCofiniteExtension
import all TopologyByExample.Spaces.NovakCofiniteExtension
public import TopologyByExample.Spaces.SparseGapGrid
import all TopologyByExample.Spaces.SparseGapGrid
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected

/-!
# Sequences with two limits in chains, extensions and doubled spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace MultipleLimits

variable {X Y : Type*} [TopologicalSpace X]

/-- An injective sequence in a common cofinite trace converges to both points. -/
theorem cofinite_trace [Infinite Y] (f : Y → X) {a b : X} (hne : a ≠ b)
    (ha : ∀ U : Set X, IsOpen U → a ∈ U → (f ⁻¹' U)ᶜ.Finite)
    (hb : ∀ U : Set X, IsOpen U → b ∈ U → (f ⁻¹' U)ᶜ.Finite) :
    ¬ UniqueSequentialLimitsSpace X := by
  intro h
  let e := Infinite.natEmbedding Y
  have ht := e.injective.tendsto_cofinite
  rw [Nat.cofinite_eq_atTop] at ht
  apply hne
  apply h.eq_of_tendsto (u := f ∘ e)
  · exact tendsto_nhds.mpr fun U ho hu ↦ ht (show f ⁻¹' U ∈ cofinite from ha U ho hu)
  · exact tendsto_nhds.mpr fun U ho hu ↦ ht (show f ⁻¹' U ∈ cofinite from hb U ho hu)

open CofiniteChain in
/-- Two points in a single cofinite link have common convergent sequences. -/
theorem chain (α : Type*) [Infinite α] : ¬ UniqueSequentialLimitsSpace (CofiniteChain α) := by
  obtain ⟨x,y,hxy⟩ := exists_pair_ne α
  exact cofinite_trace (link 0) (show link 0 x ≠ link 0 y from fun h ↦ hxy (link.inj h).2)
    (fun _ ho hu ↦ (CofiniteChain.isOpen_iff.mp ho).2 0 x hu)
    (fun _ ho hu ↦ (CofiniteChain.isOpen_iff.mp ho).2 0 y hu)

open CofiniteWithDiscreteTail in
/-- Distinct points of the tail are limits of a sequence on the cofinite line. -/
theorem tail : ¬ UniqueSequentialLimitsSpace CofiniteWithDiscreteTail := by
  apply cofinite_trace inl (inr_injective.ne (show (0 : ℕ) ≠ 1 by decide))
  all_goals
    exact fun U ho hu ↦ (CofiniteWithDiscreteTail.isOpen_iff.mp ho).resolve_left
      (Set.Nonempty.ne_empty ⟨_,hu⟩)

open Spaces.NovakCofiniteExtension in
/-- The extra summand supplies a sequence converging to every point. -/
theorem novak : ¬ UniqueSequentialLimitsSpace Space := by
  obtain ⟨a,b,h⟩ := exists_pair_ne A
  apply cofinite_trace (extra (X := NovakSpace.Carrier))
    (show extra a ≠ extra b from fun eq ↦ h (Sum.inr.inj eq))
  all_goals exact fun U ho hu ↦ ho.2 ⟨_,hu⟩

open Spaces.SparseGapGrid in
/-- A horizontal ray converges both to its starting point and to a predecessor. -/
theorem grid : ¬ UniqueSequentialLimitsSpace Spaces.SparseGapGrid.X := by
  let p : Spaces.SparseGapGrid.X := ⟨⟨0,0⟩⟩
  let q : Spaces.SparseGapGrid.X := ⟨⟨1,0⟩⟩
  have ht (x : Spaces.SparseGapGrid.X) (h : x.val ≤ q.val) :
      Tendsto (fun n : ℕ ↦ shift q n 0) atTop (𝓝 x) := by
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    filter_upwards [Spaces.SparseGapGrid.isOpen_iff.mp ho x hu q h] with n hn
    exact hn.1
  intro h
  have he := h.eq_of_tendsto (ht p ⟨by decide, Or.inl rfl⟩) (ht q le_rfl)
  exact absurd (congrArg (fun x ↦ x.val.i) he) (by decide : (0 : ℤ) ≠ 1)

/-- A punctured neighbourhood in one copy also forced at another point. -/
theorem puncture [TopologicalSpace Y] (f : Y → X) (c : Y) {b : X} (hne : f c ≠ b)
    {u : ℕ → Y} (ht : Tendsto u atTop (𝓝[≠] c))
    (ha : ∀ U : Set X, IsOpen U → IsOpen (f ⁻¹' U))
    (hb : ∀ U : Set X, IsOpen U → b ∈ U →
      ∃ W : Set Y, IsOpen W ∧ c ∈ W ∧ ∀ y ∈ W, y ≠ c → f y ∈ U) :
    ¬ UniqueSequentialLimitsSpace X := by
  intro h
  apply hne
  apply h.eq_of_tendsto (u := f ∘ u)
  · exact ((continuous_def.mpr ha).tendsto c).comp (ht.mono_right nhdsWithin_le_nhds)
  · refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    obtain ⟨W,hw,hc,hsub⟩ := hb U ho hu
    filter_upwards [ht (inter_mem_nhdsWithin _ (hw.mem_nhds hc))] with n hn
    exact hsub _ hn.2 hn.1

private theorem cantor_seq : ∃ u : ℕ → ℕ → Bool,
    Tendsto u atTop (𝓝[≠] (fun _ : ℕ ↦ false)) := by
  refine ⟨fun n i ↦ decide (n = i),tendsto_nhdsWithin_iff.mpr ⟨tendsto_pi_nhds.mpr ?_,?_⟩⟩
  · intro i
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop i] with n hn
    simp [hn.ne']
  · filter_upwards with n hn
    have he := congrFun (show (fun i ↦ decide (n = i)) = (fun _ ↦ false) from hn) n
    simp at he

open DispersionCantorChain in
/-- Points of layer zero converge to points of both layers zero and one. -/
theorem dispersion : ¬ UniqueSequentialLimitsSpace DispersionCantorChain := by
  let c : ℕ → Bool := fun _ ↦ false
  obtain ⟨u,ht⟩ := cantor_seq
  refine puncture (layer 0) c (b := layer 1 c) (by simp) ht
    (fun _ ho ↦ (DispersionCantorChain.isOpen_iff.mp ho).1 0) fun _ ho hu ↦ ?_
  obtain ⟨W,hw,hc,hh⟩ := (DispersionCantorChain.isOpen_iff.mp ho).2.2 0 c hu
  exact ⟨W,hw,hc,fun y hy h ↦ (hh y hy h).1⟩

open UltrafilterCantorChain in
/-- Points of layer one converge to points of both layers one and zero. -/
theorem ultra : ¬ UniqueSequentialLimitsSpace UltrafilterCantorChain := by
  let c : ℕ → Bool := fun _ ↦ false
  obtain ⟨u,ht⟩ := cantor_seq
  refine puncture (layer 1) c (b := layer 0 c) (by simp) ht
    (fun _ ho ↦ (UltrafilterCantorChain.isOpen_iff.mp ho).2.2.1 1) fun _ ho hu ↦ ?_
  exact ((UltrafilterCantorChain.isOpen_iff.mp ho).2.2.2.1 c hu).2

open T1NonLocallyConnectedBiconnected T1NonLocallyConnectedBiconnected.UltrafilterDoubleSpace

private theorem doubled [TopologicalSpace Y] {u : ℕ → Y} {y : Y} (ht : Tendsto u atTop (𝓝[≠] y)) :
    ¬ UniqueSequentialLimitsSpace (UltrafilterDoubleSpace Y) := by
  refine puncture base y (b := dup y) (by simp) ht
    (fun _ ho ↦ (UltrafilterDoubleSpace.isOpen_iff.mp ho).2.1) fun _ ho hu ↦ ?_
  obtain ⟨W,hw,hc,hh⟩ := ((UltrafilterDoubleSpace.isOpen_iff.mp ho).2.2 y hu).2
  exact ⟨W,hw,hc,fun _ hx h ↦ hh ⟨hx,h⟩⟩

/-- Both copies of zero are limits in the doubled rationals. -/
theorem rationals : ¬ UniqueSequentialLimitsSpace UltrafilterDoubledRationals := by
  obtain ⟨u,ht⟩ := Filter.exists_seq_tendsto (𝓝[≠] (0 : ℚ))
  exact doubled ht

/-- Fix a point of Rudin's space and use a punctured rational sequence. -/
theorem rudin : ¬ UniqueSequentialLimitsSpace UltrafilterDoubledRudinRationals := by
  obtain ⟨u,ht⟩ := Filter.exists_seq_tendsto (𝓝[≠] (0 : ℚ))
  obtain ⟨x⟩ := (inferInstance : Nonempty RudinDowker.Space)
  refine doubled (u := fun n ↦ (x,u n)) (y := (x,0)) (tendsto_nhdsWithin_iff.mpr ⟨?_,?_⟩)
  · exact tendsto_const_nhds.prodMk_nhds (ht.mono_right nhdsWithin_le_nhds)
  · filter_upwards [(tendsto_nhdsWithin_iff.mp ht).2] with n hn he
    exact hn (congrArg Prod.snd he)

end MultipleLimits

end TopologyByExample
