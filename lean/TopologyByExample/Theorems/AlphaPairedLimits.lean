/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaPairedFour
public import TopologyByExample.Theorems.AlphaPairColor
public import TopologyByExample.Theorems.AlphaTwoBisequential
public import TopologyByExample.Theorems.FrechetAlpha
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Paired diagonals of iterated limits

Strong Fréchet selection gives good pairs even if the row limits vary.
The Baire property of the associated colour classes then suffices for
the full Ramsey property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample

open Alpha

variable {X : Type*} [TopologicalSpace X]

/-- The tails of the upper triangle have the iterated limit in their
closure. Selecting from these tails and spacing out the pairs gives a
convergent diagonal. -/
theorem StronglyFrechetUrysohn.exists_paired (h : StronglyFrechetUrysohn X)
    {x : X} {s : ℕ → ℕ → X} {y : ℕ → X} (hs : ∀ i, Tendsto (s i) atTop (𝓝 (y i)))
    (hy : Tendsto y atTop (𝓝 x)) (M : Set ℕ) (hm : M.Infinite) :
    ∃ t, StrictMono t ∧ range t ⊆ M ∧ Tendsto (paired s t) atTop (𝓝 x) := by
  let A (n : ℕ) := {z | ∃ i ∈ M, ∃ j ∈ M, n ≤ i ∧ i < j ∧ s i j = z}
  have hd : Antitone A := by
    rintro n m h _ ⟨i, hi, j, hj, hmi, hij, rfl⟩
    exact ⟨i, hi, j, hj, h.trans hmi, hij, rfl⟩
  have hc (n) : x ∈ closure (A n) := by
    refine mem_closure_iff.mpr fun V ho hx ↦ ?_
    have hf : ∃ᶠ i in atTop, i ∈ M := Nat.frequently_atTop_iff_infinite.mpr hm
    obtain ⟨i, hi, hni, he⟩ := (hf.and_eventually
      ((eventually_ge_atTop n).and (hy.eventually (ho.eventually_mem hx)))).exists
    obtain ⟨j, hj, hij, hj'⟩ := (hf.and_eventually
      ((eventually_gt_atTop i).and ((hs i).eventually (ho.eventually_mem he)))).exists
    exact ⟨_, hj', i, hi, j, hj, hni, hij, rfl⟩
  obtain ⟨a, ha, hl⟩ := h A x hd hc
  exact paired_of_selection hl ha

/-- In a Fréchet–Urysohn space, allowing all iterated limits instead of
just matrices with constant row limit does not strengthen the requirement. -/
theorem Alpha.four_iff_iterated_paired [FrechetUrysohnSpace X] :
    Alpha.Space .four X ↔ ∀ (x : X) (s : ℕ → ℕ → X) (y : ℕ → X),
      (∀ i, Tendsto (s i) atTop (𝓝 (y i))) → Tendsto y atTop (𝓝 x) →
      ∃ t, StrictMono t ∧ Tendsto (paired s t) atTop (𝓝 x) := by
  constructor
  · intro h x s y hs hy
    have hf : StronglyFrechetUrysohn X := StronglyFrechetUrysohn.of_alphaFour
    obtain ⟨t, ht, -, hp⟩ := hf.exists_paired hs hy univ infinite_univ
    exact ⟨t, ht, hp⟩
  exact fun h ↦ ⟨fun x ↦ four_iff_paired.mpr fun s hs ↦
    h x s (fun _ ↦ x) hs tendsto_const_nhds⟩

/-- Strong Fréchet selection and regularity of the pair colourings
imply the Ramsey property. -/
theorem StronglyFrechetUrysohn.ramsey_of_pairColor (h : StronglyFrechetUrysohn X)
    (hb : ∀ (x : X) (s : ℕ → ℕ → X), BaireMeasurableSet (pairColor x s)) : Ramsey X := by
  intro x s y hs hy
  obtain ⟨M, -, hm, hl⟩ := triangle_of_baireMeasurableSet (hb x s)
    (h.exists_paired hs hy) (A := univ) infinite_univ
  exact ⟨M, hm, hl⟩

end TopologyByExample
