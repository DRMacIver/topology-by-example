/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.SparseTwin003
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# Subspaces in Cantor space and spaces of ultrafilters

The members of a free ultrafilter form a dense, codense subset of Cantor space.
The principal ultrafilters together with one extra point form a dense subspace
of the space of ultrafilters. A large discrete subspace can instead lie entirely
in the remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Subspaces

private def fill (x : ℕ → Bool) (b : Bool) (n i : ℕ) := if i < n then x i else b

private theorem fill_tendsto (x : ℕ → Bool) (b : Bool) :
    Tendsto (fill x b) atTop (𝓝 x) := by
  rw [tendsto_pi_nhds]
  intro i
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop i] with n hn
  exact (ite_eq_left hn).symm

/-- The family of supports in a free ultrafilter is dense and has dense complement. -/
theorem free_ultrafilter_cantor {p : Ultrafilter ℕ} (hp : p.toFilter ≤ cofinite) :
    let f := (Subtype.val : ReznichenkoUltrafilter.Space p → (ℕ → Bool))
    IsEmbedding f ∧ Dense (range f) ∧ Dense (range f)ᶜ ∧ ¬IsOpen (range f) := by
  let S := {x : ℕ → Bool | {i | x i = true} ∈ p}
  have hp' := hp.trans_eq Nat.cofinite_eq_atTop
  have h : Dense S := by
    intro x
    refine mem_closure_of_tendsto (fill_tendsto x true) (.of_forall fun n ↦ ?_)
    exact hp' ((eventually_ge_atTop n).mono fun i hi ↦ ite_eq_right (not_lt.mpr hi))
  have hc : Dense Sᶜ := by
    intro x
    refine mem_closure_of_tendsto (fill_tendsto x false) (.of_forall fun n ↦ ?_)
    apply Ultrafilter.compl_mem_iff_notMem.mp
    refine hp' ((eventually_ge_atTop n).mono fun i hi ↦ ?_)
    exact fun he ↦ Bool.false_ne_true ((ite_eq_right (not_lt.mpr hi)).symm.trans he)
  refine ⟨IsEmbedding.subtypeVal, ?_⟩
  rw [Subtype.range_val]
  exact ⟨h, hc, fun ho ↦ (hc.inter_open_nonempty _ ho h.nonempty).ne_empty (inter_compl_self S)⟩

/-- The single-ultrafilter space is dense but not open in the Stone–Čech compactification. -/
theorem single_ultrafilter {p : Ultrafilter ℕ} (hp : p.toFilter ≤ cofinite) :
    IsEmbedding (SingleUltrafilter.toUltrafilter p) ∧
      Dense (range (SingleUltrafilter.toUltrafilter p)) ∧
      ¬IsOpen (range (SingleUltrafilter.toUltrafilter p)) := by
  have he := SingleUltrafilter.isEmbedding_toUltrafilter hp
  refine ⟨he, DenseRange.of_comp (g := SingleUltrafilter.nat p) denseRange_pure, fun ho ↦ ?_⟩
  have := he.isInducing.locallyCompactSpace ho.isLocallyClosed
  exact SingleUltrafilter.not_weaklyLocallyCompactSpace hp inferInstance

/-- The principal points of the compactification of an infinite discrete set. -/
theorem principal {X Y : Type*} [TopologicalSpace X] [DiscreteTopology X] [Infinite Y] (e : X ≃ Y) :
    let f := fun x ↦ (pure (e x) : Ultrafilter Y)
    IsOpenEmbedding f ∧ Dense (range f) ∧ range f ≠ univ := by
  intro f
  refine ⟨IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_of_discreteTopology
    (Ultrafilter.pure_injective.comp e.injective) ?_, ?_, ?_⟩
  · intro U _
    apply isOpen_iff_forall_mem_open.mpr
    rintro _ ⟨x, hx, rfl⟩
    refine ⟨_, ?_, ultrafilter_isOpen_basic {e x}, Ultrafilter.mem_pure.mpr rfl⟩
    intro p hp
    exact ⟨x, hx, (Ultrafilter.eq_of_le (le_pure_iff.mpr hp)).symm⟩
  · refine (denseRange_pure (α := Y)).mono ?_
    rintro _ ⟨y, rfl⟩
    exact ⟨e.symm y, congrArg pure (e.apply_symm_apply y)⟩
  · apply (ne_univ_iff_exists_notMem _).mpr
    refine ⟨hyperfilter Y, ?_⟩
    rintro ⟨x, hx⟩
    exact (finite_singleton (e x)).notMem_hyperfilter (hx ▸ Ultrafilter.mem_pure.mpr rfl)

open StoneCechNaturals in
/-- The branch ultrafilters form a nowhere dense copy of the discrete continuum in βℕ. -/
theorem discrete_continuum_in_beta_nat :
    ∃ f : WithDiscreteTopology ℝ → Ultrafilter ℕ, IsEmbedding f ∧ IsNowhereDense (range f) := by
  obtain ⟨e⟩ := Cardinal.eq.mp
    (((Cardinal.mk_congr (WithTopology.equiv ℝ ⊥)).trans Cardinal.mk_real).trans
      mk_range_branchUltrafilter.symm)
  let g := Homeomorph.ofDiscrete e
  have h := (isClosed_compl_and_isNowhereDense_compl.mpr
    ⟨StoneCechRemainder.isOpen_range_pure, denseRange_pure⟩).2
  refine ⟨Subtype.val ∘ g, IsEmbedding.subtypeVal.comp g.isEmbedding, h.mono ?_⟩
  rintro _ ⟨x, rfl⟩ ⟨n, he⟩
  obtain ⟨a, ha⟩ := (g x).property
  exact notMem_branchUltrafilter_of_finite a (finite_singleton n)
    ((he.trans ha.symm) ▸ Ultrafilter.mem_pure.mpr rfl)

end TopologyByExample.Subspaces
