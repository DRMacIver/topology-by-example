/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaPair
public import TopologyByExample.Theorems.TinyBundle014

/-!
# A continuous dominating map from the product of two γ-sets

Listing the differences between a point of one side and a point of
the other gives a continuous map to Baire space. The two endpoints
from a stage prescribed by a function dominate that function everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.GammaPair

open SelectionPrinciples CardinalCharacteristics

variable {X Y : Set Bits}

private theorem fixed_bits (z : X × Y) (i : ℕ) :
    ∀ᶠ w : X × Y in 𝓝 z, w.1.val i = z.1.val i ∧ w.2.val i = z.2.val i := by
  have hl : Continuous fun w : X × Y ↦ w.1.val i :=
    (continuous_apply i).comp (continuous_subtypeVal.comp continuous_fst)
  have hr : Continuous fun w : X × Y ↦ w.2.val i :=
    (continuous_apply i).comp (continuous_subtypeVal.comp continuous_snd)
  exact ((hl.tendsto z).eventually (isOpen_discrete {z.1.val i} |>.mem_nhds rfl)).and
    ((hr.tendsto z).eventually (isOpen_discrete {z.2.val i} |>.mem_nhds rfl))

private theorem next_difference (h : ∀ x : X, ∀ y : Y, ∀ n, ∃ i ≥ n, x.val i ≠ y.val i)
    (u : C(X × Y, ℕ)) :
    ∃ v : C(X × Y, ℕ), ∀ z, u z ≤ v z ∧ z.1.val (v z) ≠ z.2.val (v z) := by
  have hex (z : X × Y) := h z.1 z.2 (u z)
  let v (z : X × Y) := Nat.find (hex z)
  have hv (z : X × Y) : u z ≤ v z ∧ z.1.val (v z) ≠ z.2.val (v z) :=
    Nat.find_spec (hex z)
  refine ⟨⟨v, continuous_iff_continuousAt.mpr ?_⟩, hv⟩
  intro z
  apply ContinuousAt.congr_of_eventuallyEq (f := fun _ ↦ v z) continuousAt_const
  have h₁ : ∀ᶠ w in 𝓝 z, u w = u z :=
    (u.continuous.tendsto z).eventually (isOpen_discrete {u z} |>.mem_nhds rfl)
  have h₂ : ∀ᶠ w : X × Y in 𝓝 z, ∀ i ∈ Iic (v z),
      w.1.val i = z.1.val i ∧ w.2.val i = z.2.val i :=
    (eventually_all_finite (finite_Iic _)).mpr fun i _ ↦ fixed_bits z i
  filter_upwards [h₁, h₂] with w hw hw'
  have hle : v w ≤ v z := by
    apply Nat.find_min' (hex w)
    obtain ⟨hx, hy⟩ := hw' (v z) (mem_Iic.mpr le_rfl)
    rw [hw, hx, hy]
    exact hv z
  apply le_antisymm hle
  apply Nat.find_min' (hex z)
  obtain ⟨hx, hy⟩ := hw' (v w) (mem_Iic.mpr hle)
  rw [← hw, ← hx, ← hy]
  exact hv w

/-- A continuous choice of strictly increasing sequences of coordinates
of disagreement. -/
theorem differences (h : ∀ x : X, ∀ y : Y, ∀ n, ∃ i ≥ n, x.val i ≠ y.val i) :
    ∃ d : X × Y → ℕ → ℕ, Continuous d ∧ ∀ z,
      StrictMono (d z) ∧ ∀ i, z.1.val (d z i) ≠ z.2.val (d z i) := by
  choose v hv using next_difference h
  let u : ℕ → C(X × Y, ℕ) := Nat.rec (v 0) (fun _ w ↦ v (w + 1))
  refine ⟨fun z i ↦ u i z, continuous_pi fun i ↦ (u i).continuous, fun z ↦ ?_⟩
  refine ⟨strictMono_nat_of_lt_succ fun i ↦ (hv (u i + 1) z).1, ?_⟩
  rintro (_ | i)
  · exact (hv 0 z).2
  exact (hv (u i + 1) z).2

private theorem dominates {q : Pattern} {f d : ℕ → ℕ} (h : q.Thin f)
    (hd : StrictMono d) (he : ∀ i, q.point false (d i) ≠ q.point true (d i)) :
    ∀ i, f i ≤ d i := by
  obtain ⟨a, ha, hq, hb⟩ := h
  have hm : ∀ i, d i ∈ range a := by
    rw [← hq]
    intro i
    by_contra h'
    exact he i (by simp only [Pattern.point, ite_eq_right h'])
  choose k hk using hm
  have hs : StrictMono k := fun i j hij ↦ ha.lt_iff_lt.mp (by rw [hk, hk]; exact hd hij)
  exact fun i ↦ (hb i).trans ((ha.monotone (hs.id_le i)).trans (hk i).le)

/-- Under CH the product of two γ-subspaces of Cantor space admits a
continuous map with dominating range in Baire space. -/
theorem exists_dominating_pair (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ X Y : Set Bits, GerlitsNagy X ∧ GerlitsNagy Y ∧
      ∃ d : X × Y → ℕ → ℕ, Continuous d ∧ IsDominating (range d) := by
  obtain ⟨S, hc, hγ, ht⟩ := exists_pattern_pair hCH
  obtain ⟨d, hd, he⟩ := differences (opposite hc)
  refine ⟨_, _, hγ false, hγ true, d, hd, fun f ↦ ?_⟩
  obtain ⟨q, hq, _, hthin⟩ := ht f
  let z : side S false × side S true :=
    (⟨_, endpoint_mem hq false⟩, ⟨_, endpoint_mem hq true⟩)
  exact ⟨d z, mem_range_self z, Eventually.of_forall
    (dominates hthin (he z).1 (he z).2)⟩

end TopologyByExample.GammaPair
