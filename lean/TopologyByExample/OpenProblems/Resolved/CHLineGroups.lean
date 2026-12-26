/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.Resolved.CHLine
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.Consolidated.FreeBoolean
import TopologyByExample.Theorems.HereditarySeparability

/-!
# Hereditarily separable spaces that are not countably metacompact

Under the continuum hypothesis we take the refinement of the real line in which a colour sees all
smaller colours. The sets of points of colour at most `n` are open. If the space were countably
metacompact, it would be the union of closed sets `C n` consisting of points of colour at most `n`.
One of these sets is uncountable, and it has a countable subset that is dense in it for the usual
topology. All but countably many points of colour `n + 1` in the closure for the usual topology are
limit points of this countable subset in the refined topology, a contradiction. The space is
submetrizable, hence realcompact.

All finite powers of this space are hereditarily separable, so the free Boolean topological group of
the space is hereditarily separable, and it contains the space as a closed subspace.

The refinement is a variant of a construction of Juhász, Kunen and Rudin.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CHLine

/-- A colour sees all smaller colours. -/
private def Below (k j : ℕ) : Prop := j ≤ k

private theorem below_refl (k : ℕ) : Below k k := le_refl k

private theorem below_trans (k j i : ℕ) (h : Below k j) (h' : Below j i) : Below k i :=
  le_trans (α := ℕ) h' h

variable {d : Data Below}

private theorem not_countablyMetacompact : ¬CountablyMetacompactSpace (Line d) := by
  intro h
  let L (n : ℕ) : Set (Line d) := {x | d.c x ≤ n}
  have hL (n : ℕ) : IsOpen (L n) :=
    isOpen_colour (T := {k | k ≤ n}) fun k hk j hj ↦ le_trans hj hk
  obtain ⟨V, hVo, hVc, hVf, hVU⟩ := h.pointFinite_refinement (range L) (countable_range L)
    (by rintro _ ⟨n, rfl⟩; exact hL n)
    (eq_univ_of_forall fun x ↦ ⟨_, mem_range_self (d.c x), show d.c x ≤ d.c x from le_rfl⟩)
  let C (n : ℕ) : Set (Line d) := (⋃₀ {v ∈ V | ¬v ⊆ L n})ᶜ
  have hC (n : ℕ) : IsClosed (C n) :=
    (isOpen_sUnion fun v (hv : v ∈ V ∧ _) ↦ hVo v hv.1).isClosed_compl
  have hCL (n : ℕ) : C n ⊆ L n := fun x hx ↦ by
    obtain ⟨v, hv, hxv⟩ := hVc.ge (mem_univ x)
    by_contra hxL
    exact hx ⟨v, ⟨hv, fun h ↦ hxL (h hxv)⟩, hxv⟩
  have hCu : (univ : Set ℝ) ⊆ ⋃ n, val d '' C n := fun x _ ↦ by
    have h1 (v : V) : ∃ n, (v : Set (Line d)) ⊆ L n := by
      obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hVU v v.property
      exact ⟨n, hn⟩
    choose f hf using h1
    obtain ⟨m, hm⟩ := ((hVf (pt d x)).image f).bddAbove
    refine mem_iUnion.mpr ⟨m, pt d x, ?_, rfl⟩
    rintro ⟨v, ⟨hv, hvm⟩, hxv⟩
    refine hvm ((hf ⟨v, hv⟩).trans fun y hy ↦ le_trans hy (hm ⟨⟨v, hv⟩, hxv, rfl⟩))
  obtain ⟨n, hn⟩ : ∃ n, ¬(val d '' C n).Countable := by
    by_contra! hno
    exact Cardinal.not_countable_real ((countable_iUnion hno).mono hCu)
  have hne : (C n).Nonempty := by
    by_contra hne
    rw [not_nonempty_iff_eq_empty.mp hne, image_empty] at hn
    exact hn countable_empty
  obtain ⟨t, htC, ht⟩ := exists_dense_seq hne
  obtain ⟨N, hN, hN'⟩ := exists_countable_exception t
  obtain ⟨x, ⟨hxQ, hxc⟩, hxN⟩ := not_subset.mp fun h ↦
    d.colour (n + 1) _ isClosed_closure (fun h' ↦ hn (h'.mono ht)) (hN.mono h)
  have h1 := hN' (pt d x) hxN (fun i ↦ by
    have h2 : d.c (t i) ≤ n := hCL n (htC i)
    change d.c (t i) ≤ d.c x
    omega) hxQ
  have h2 : d.c x ≤ n := hCL n (closure_minimal (range_subset_iff.mpr htC) (hC n) h1)
  omega

private theorem hereditarilySeparable_group :
    HereditarilySeparableSpace (FreeBoolean (Line d)) :=
  hereditarilySeparableSpace_of_iUnion FreeBoolean.iUnion_range_word fun n ↦
    hereditarilySeparable_range (FreeBoolean.continuous_word n) (separable_power below_refl n)

/-- Under the continuum hypothesis there is a hereditarily separable realcompact space that is not
countably metacompact. -/
public theorem op7612_of_ch (h : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    FrontierMined.Curated100Frontier7612 := by
  obtain ⟨d⟩ := exists_data (Sees := Below) below_refl below_trans h
  have := zeroDimensionalSpace (d := d)
  have := submetrizableSpace (d := d)
  refine ⟨Line d, inferInstance, hereditarilySeparable below_refl, ?_, not_countablyMetacompact⟩
  refine realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum
    ?_
  exact Cardinal.mk_real.trans_le (Cardinal.cantor _).le

/-- Under the continuum hypothesis there is a hereditarily separable realcompact space that is not
countably paracompact. -/
public theorem op7614_of_ch (h : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    FrontierMined.Curated100Frontier7614 := by
  obtain ⟨X, _, hs, hr, hn⟩ := op7612_of_ch h
  exact ⟨X, _, hs, hr, fun _ ↦ hn inferInstance⟩

/-- Under the continuum hypothesis there is a hereditarily separable topological group that is not
countably metacompact. -/
public theorem op7761_of_ch (h : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    FrontierMined.Curated100Frontier7761 := by
  obtain ⟨d⟩ := exists_data (Sees := Below) below_refl below_trans h
  have := zeroDimensionalSpace (d := d)
  have := t2Space (d := d)
  refine ⟨FreeBoolean (Line d), inferInstance, ⟨inferInstance, inferInstance⟩,
    hereditarilySeparable_group,
    fun _ ↦ ?_⟩
  exact not_countablyMetacompact (d := d)
    FreeBoolean.isClosedEmbedding_ι.countablyMetacompactSpace

/-- Under the continuum hypothesis there is a hereditarily separable topological group that is not
countably paracompact. -/
public theorem op7628_of_ch (h : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    FrontierMined.Curated100Frontier7628 := by
  obtain ⟨X, _, hg, hs, hn⟩ := op7761_of_ch h
  exact ⟨X, _, hg, hs, fun _ ↦ hn inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.CHLine
