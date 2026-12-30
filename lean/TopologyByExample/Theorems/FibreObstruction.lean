/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreEscape
public import TopologyByExample.Theorems.CWComplexProperties
public import Mathlib.Topology.Homotopy.HSpaces

/-!
# Late fibres preserved by homotopies obstruct H-space structures

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FibreHomotopy

noncomputable section

open scoped unitInterval
open ContinuousMap

variable {X Y ι : Type*} [TopologicalSpace X] [T2Space X]
    [MetricSpace Y] [SecondCountableTopology Y] {l : Filter ι} [CountableInterFilter l]
    {r : X → Y} {a : ι → Y}

/-- A homotopy of the identity preserves each sufficiently late fibre
as a set, in the sense of mapping it into itself at every time. -/
theorem stays (hr : Continuous r) (ht : Thin r)
    (hs : Saturated (fun i ↦ r ⁻¹' {a i}) l)
    (hn : ∀ᶠ i in l, (r ⁻¹' {a i}).Nontrivial)
    (H : C(I × X, X)) (h0 : ∀ x, H (0, x) = x) :
    ∀ᶠ i in l, ∀ t : I, ∀ p : X, r p = a i → r (H (t, p)) = a i := by
  have hd : IsClosed {z : I × X | H z = z.2} := isClosed_eq H.continuous continuous_snd
  filter_upwards [hs.slices hd, hs.constant (hr.comp H.continuous), hn] with i hf he hi
  exact preserve hr ht (a i) hi H h0 he hf

/-- In a separable space the same fibres work for an entire continuous
family of maps homotopic to the identity. -/
theorem simultaneously [SeparableSpace X] (hr : Continuous r) (ht : Thin r)
    (hs : Saturated (fun i ↦ r ⁻¹' {a i}) l)
    (hn : ∀ᶠ i in l, (r ⁻¹' {a i}).Nontrivial)
    (f : X → C(X, X)) (hf : ∀ x, (f x).Homotopic (ContinuousMap.id X))
    (hc : ∀ y, Continuous (fun x ↦ f x y)) :
    ∀ᶠ i in l, ∀ y : X, r y = a i → ∀ x : X, r (f x y) = a i := by
  obtain ⟨D, hd, hD⟩ := exists_countable_dense X
  have hu (x : X) : ∀ᶠ i in l, ∀ y : X, r y = a i → r (f x y) = a i := by
    obtain ⟨H⟩ := (hf x).symm
    filter_upwards [stays hr ht hs hn H.toContinuousMap H.map_zero_left] with i hi
    intro y hy
    exact (congrArg r (H.map_one_left y).symm).trans (hi 1 y hy)
  have hv : ∀ᶠ i in l, ∀ x ∈ D, ∀ y : X, r y = a i → r (f x y) = a i :=
    (eventually_countable_ball hd).mpr fun x _ ↦ hu x
  filter_upwards [hv] with i hi
  intro y hy x
  have he : IsClosed {x | r (f x y) = a i} := isClosed_eq (hr.comp (hc y)) continuous_const
  exact closure_minimal (fun z hz ↦ hi z hz y hy) he (hD x)

/-- Two disjoint fibres would both have to contain the product of any
point of one with any point of the other. -/
theorem no_hspace [SeparableSpace X] [PathConnectedSpace X] [l.NeBot]
    (hr : Continuous r) (ht : Thin r) (hs : Saturated (fun i ↦ r ⁻¹' {a i}) l)
    (hn : ∀ᶠ i in l, (r ⁻¹' {a i}).Nontrivial) (ha : ∀ i, ∀ᶠ j in l, a i ≠ a j) :
    ¬ AdmitsHSpaceStructure X := by
  intro h
  obtain ⟨m⟩ := h.out
  let L (x : X) := m.hmul.comp ((const X x).prodMk (ContinuousMap.id X))
  let R (y : X) := m.hmul.comp ((ContinuousMap.id X).prodMk (const X y))
  have hunit (x : X) : (const X x).Homotopic (const X m.e) :=
    homotopic_const_iff.mpr (PathConnectedSpace.joined x m.e)
  have hL (x : X) : (L x).Homotopic (ContinuousMap.id X) :=
    ((Homotopic.refl m.hmul).comp ((hunit x).prodMk (.refl _))).trans ⟨m.eHmul.toHomotopy⟩
  have hR (y : X) : (R y).Homotopic (ContinuousMap.id X) :=
    ((Homotopic.refl m.hmul).comp ((Homotopic.refl _).prodMk (hunit y))).trans ⟨m.hmulE.toHomotopy⟩
  have hl := simultaneously hr ht hs hn L hL fun _ ↦
    m.hmul.continuous.comp (continuous_id.prodMk continuous_const)
  have hr' := simultaneously hr ht hs hn R hR fun _ ↦
    m.hmul.continuous.comp (continuous_const.prodMk continuous_id)
  obtain ⟨i, hi, ni⟩ := (hr'.and hn).exists
  obtain ⟨j, ne, hj, nj⟩ := ((ha i).and (hl.and hn)).exists
  obtain ⟨x, hx⟩ := ni.nonempty
  obtain ⟨y, hy⟩ := nj.nonempty
  exact ne ((hi x hx y).symm.trans (hj y hy x))

end

end TopologyByExample.FibreHomotopy
