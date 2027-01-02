/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Products
import all TopologyByExample.Theorems.AlphaFrechet
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Testing preservation of α₄ on countable spaces

A matrix in the second factor gives a topology on its addresses
with one new limit. Focusing at this limit makes the test space
Hausdorff and Fréchet–Urysohn. The distinct addresses in a row
still converge, even if the entries of the matrix are repeated.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Product

/-- Countably many addresses and a distinguished point. -/
abbrev D := Option (ℕ × ℕ)

/-- The same test spaces will be used with two different conclusions. -/
structure Test (u : TopologicalSpace D) : Prop where
  /-- Distinct points can be separated. -/
  hausdorff : @T2Space D u
  /-- Only the distinguished point can be nonisolated. -/
  isolated : ∀ b ≠ none, @IsOpen D u {b}
  /-- Strong selection in the test space. -/
  strong : @StronglyFrechetUrysohn D u

/-- Test α₄ only in products with the prescribed topologies on D. -/
def FourTest (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ [u : TopologicalSpace D], Test u → Space .four (X × D)

/-- The other test asks for Fréchet–Urysohn products with the same partners. -/
def FrechetTest (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ [u : TopologicalSpace D], Test u → FrechetUrysohnSpace (X × D)

variable {X Y : Type*} [TopologicalSpace X] [t : TopologicalSpace Y] {y : Y}

/-- Any convergent array with an α₄ limit lifts to a test space. -/
theorem lift (hy : Selects .four y) {s : ℕ → ℕ → Y} (hs : ∀ i, Tendsto (s i) atTop (𝓝 y)) :
    ∃ (u : TopologicalSpace D) (f : D → Y), Test u ∧ @Continuous D Y u t f ∧ f none = y ∧
      (∀ i j, f (some (i, j)) = s i j) ∧
      ∀ i, Tendsto (fun j ↦ some (i, j)) atTop (@nhds D u none) := by
  let f (a : D) := a.elim y (uncurry s)
  let v : TopologicalSpace D := .induced f t
  have hf : IsInducing f := .induced _
  have ho (b : D) (hn : b ≠ none) : @IsOpen D (focus none) {b} :=
    fun h ↦ (hn (Eq.symm h)).elim
  have ha : Selects .four (none : D) := by
    refine four_iff_paired.mpr fun a ht ↦ ?_
    obtain ⟨r, hr, he⟩ := four_iff_paired.mp hy (fun i ↦ f ∘ a i)
      fun i ↦ hf.tendsto_nhds_iff.mp (ht i)
    exact ⟨r, hr, hf.tendsto_nhds_iff.mpr he⟩
  have hu : @Space .four D (focus none) := by
    apply (@space_iff_at D (focus none) none ho .four).mpr
    exact (@selects_iff D D (focus none) v .four none none id injective_id
      fun A ↦ focus_iff _ A).mpr ha
  refine ⟨focus none, f, ⟨focus_t2 _, ho,
    @StronglyFrechetUrysohn.of_alphaFour D (focus none) (focus_frechet _) hu⟩, ?_,
      rfl, fun _ _ ↦ rfl, fun i ↦ ?_⟩
  · exact @Continuous.mk D Y (focus none) t f fun _ h a B hb ↦
      hb _ ((h.preimage hf.continuous).mem_nhds a)
  let r (j : ℕ) : D := some (i, j)
  have hr : Tendsto r atTop (𝓝 none) := hf.tendsto_nhds_iff.mpr (hs i)
  have hi : Injective r := fun _ _ h ↦ (Prod.mk.inj (Option.some.inj h)).2
  have hc := (focus_iff none (range r)).mpr (converges_range_of_tendsto hr)
  intro U hU
  rw [← Nat.cofinite_eq_atTop]
  exact mem_cofinite.mpr (((hc _ hU).preimage hi.injOn).subset fun n hn ↦
    ⟨mem_range_self n, hn⟩)

/-- Even a single point of an arbitrary second factor can be tested this way. -/
theorem FourTest.at_point (h : FourTest X) (x : X) (hy : Selects .four y) :
    Selects .four (x, y) := by
  refine four_iff_paired.mpr fun s hs ↦ ?_
  obtain ⟨u, f, hu, hf, he, hm, ht⟩ := lift hy (s := fun i j ↦ (s i j).2)
    fun i ↦ (hs i).snd_nhds
  let r (i j : ℕ) := ((s i j).1, some (i, j))
  obtain ⟨a, ha, hp⟩ := four_iff_paired.mp (show Selects .four (x, (none : D)) from
      (h hu).out _) r fun i ↦ (hs i).fst_nhds.prodMk_nhds (ht i)
  have hb := hf.continuousAt.tendsto.comp hp.snd_nhds
  rw [he] at hb
  have hc : Tendsto (fun n ↦ (paired s a n).2) atTop (𝓝 y) :=
    hb.congr' (.of_forall fun _ ↦ hm _ _)
  exact ⟨a, ha, hp.fst_nhds.prodMk_nhds hc⟩

/-- Passing the countable tests suffices for every partner, in any universe. -/
theorem FourTest.prod (h : FourTest X) (hy : Space .four Y) : Space .four (X × Y) :=
  ⟨fun _ ↦ h.at_point _ (hy.out _)⟩

/-- Exact countable test for preserving α₄. -/
theorem four_iff (X : Type*) [TopologicalSpace X] :
    (∀ (Y : Type) [TopologicalSpace Y], Space .four Y → Space .four (X × Y)) ↔ FourTest X :=
  ⟨fun h _ hu ↦ h _ hu.strong.alphaFour, fun h _ _ ↦ h.prod⟩

/-- In particular every space preserving strong selection preserves α₄. -/
theorem four_of_strong
    (h : ∀ (Y : Type) [TopologicalSpace Y], StronglyFrechetUrysohn Y →
      StronglyFrechetUrysohn (X × Y)) : FourTest X :=
  fun hu ↦ (h D hu.strong).alphaFour

end TopologyByExample.Alpha.Product
