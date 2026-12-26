/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.RowPiece
public import TopologyByExample.Theorems.MengerNotHurewicz
public import Mathlib.Topology.Order.Compact

/-!
# Continuous images of sparse compact pieces

A continuous map into Baire space has a continuous upper bound uniform over a compact
factor. For sparse compact pieces, the finite-support prefix estimate also controls all
tuples outside the early pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.ScaleSets.Rows

open CardinalCharacteristics

/-- The sparse compact pieces together with all finite-support points. -/
def family (f : BoundingIndex → ℕ → ℕ) : Set (ℕ → Bool) :=
  finiteSupport ∪ ⋃ a, piece a (f a)

/-- Uniformly majorize a continuous map to Baire space over its compact second factor. -/
theorem exists_uniform_bound {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace Y] {P : X × Y → ℕ → ℕ} (hp : Continuous P) :
    ∃ g : X → ℕ → ℕ, Continuous g ∧ ∀ x y n, P (x, y) n ≤ g x n := by
  let p (n : ℕ) (x : X) (y : Y) := P (x, y) n
  let g (x : X) (n : ℕ) := sSup (p n x '' univ)
  have hc (n : ℕ) : Continuous (Function.uncurry (p n)) := (continuous_apply n).comp hp
  refine ⟨g, continuous_pi fun n ↦ isCompact_univ.continuous_sSup (f := p n) (hc n), ?_⟩
  intro x y n
  have h : Continuous (p n x) := (hc n).comp (.prodMk_right x)
  exact le_csSup (isCompact_univ.image h).bddAbove (mem_image_of_mem _ (mem_univ y))

variable {f : BoundingIndex → ℕ → ℕ}

/-- When the sparsity indices form an unbounded scale, a continuous image of the power
is bounded away from the early compact pieces. -/
theorem bound_tail {ι : Type} [Finite ι] (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) (hu : IsUnbounded (range f))
    {P : (ι → family f) → ℕ → ℕ} (hp : Continuous P) (hm : ∀ x, Monotone (P x)) :
    ∃ (a : BoundingIndex) (b : ℕ → ℕ), ∀ x,
      (∀ i, ∀ c < a, (x i).val ∉ piece c (f c)) → P x ≤ᶠ[atTop] b := by
  obtain ⟨g, hg⟩ := exists_sparse_prefix_control subset_union_left P hp
  have hex : ∃ a, ¬f a ≤ᶠ[atTop] g := by
    by_contra! h
    exact hu ⟨g, by rintro _ ⟨a, rfl⟩; exact h a⟩
  obtain ⟨a, ha⟩ := hex
  let I := {n | g n < f a n}
  have hinf : I.Infinite := by
    apply Nat.frequently_atTop_iff_infinite.mp
    change ¬(∀ᶠ n in atTop, f a n ≤ g n) at ha
    simpa only [Filter.Frequently, not_lt] using ha
  let T := {x : ι → family f | ∀ i, ∀ c < a, (x i).val ∉ piece c (f c)}
  have hb : IsEventuallyBounded (P '' T) := by
    refine isEventuallyBounded_of_monotone_of_bound_on_infinite hinf ?_ g ?_
    · rintro _ ⟨x, _, rfl⟩
      exact hm x
    rintro _ ⟨x, hx, rfl⟩
    have hs (i : ι) : ∀ᶠ n in atTop, n ∈ I →
        ((Finset.range (g n)).filter fun k ↦ (x i).val k = true).card ≤ n := by
      rcases (x i).property with h | h
      · exact (finiteSupport_sparse_eventually h g).mono fun _ hn _ ↦ hn
      obtain ⟨c, hc⟩ := mem_iUnion.mp h
      have hac : a ≤ c := le_of_not_gt fun hca ↦ hx i c hca hc
      have he : f a ≤ᶠ[atTop] f c := by
        rcases hac.eq_or_lt with rfl | hac
        · exact EventuallyLE.rfl
        · exact (hi a c hac).mono fun _ h ↦ h.le
      filter_upwards [he] with n hn hI
      exact sparse_prefix (hf c) hc (hI.le.trans hn)
    filter_upwards [eventually_all.mpr hs] with n hn hI
    exact hg x n (fun i ↦ hn i hI)
  obtain ⟨b, hb⟩ := hb
  exact ⟨a, b, fun x hx ↦ hb _ (mem_image_of_mem P hx)⟩

end TopologyByExample.ScaleSets.Rows
