/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Theorems.CozeroComplements
import Mathlib.Topology.Order.Separable
import all TopologyByExample.Theorems.CozeroMore

/-!
# Monotone projections with large fibres

An order-convex open set meeting distinct fibres of a monotone projection
contains every intermediate fibre. Choosing cozero sets in the fibres over a
countable dense subset leaves a complement on which the projection must be
locally constant. This extends the argument for lexicographic squares in
David R. MacIver's `CozeroMore.not_lex` to ordered spaces with jumps.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A monotone projection from a compact ordered space to an uncountable,
separable, densely ordered space with nonempty interior in each fibre
obstructs cozero complementation. -/
theorem not_cozeroComplemented_of_monotone_projection
    {X Y : Type*} [LinearOrder X] [TopologicalSpace X] [OrderTopology X] [CompactSpace X]
    [LinearOrder Y] [TopologicalSpace Y] [OrderTopology Y] [DenselyOrdered Y]
    [SeparableSpace Y] [Uncountable Y] {π : X → Y} (hπ : Monotone π)
    (h : ∀ y, (interior {x | π x = y}).Nonempty) : ¬ CozeroComplementedSpace X := by
  classical
  intro hcc
  obtain ⟨D, hc, hd⟩ := exists_countable_dense Y
  have fibre (y : Y) : ∃ A : Set X, IsCozero A ∧ A.Nonempty ∧ A ⊆ {x | π x = y} := by
    obtain ⟨x, hx⟩ := h y
    obtain ⟨A, ha, hs, hxA⟩ := CozeroMore.cover (countable_singleton x) isOpen_interior
      (singleton_subset_iff.mpr hx)
    exact ⟨A, ha, ⟨x, hxA rfl⟩, hs.trans interior_subset⟩
  choose A ha hn hs using fibre
  let U := ⋃₀ (A '' D)
  have hu : IsCozero U := isCozero_sUnion (hc.image A) (by
    rintro _ ⟨y, _, rfl⟩
    exact ha y)
  obtain ⟨V, hv, hdj, hdense⟩ := hcc.out U hu
  have ht : (π '' V).Countable := by
    apply CozeroMore.countable_projection hv
    intro x hx
    obtain ⟨W, ho, hw, hxw, hwv⟩ := exists_isOpen_ordConnected_mem_subset hv.isOpen hx
    have no_lt {u v : X} (hu : u ∈ W) (hv : v ∈ W) : ¬ π u < π v := by
      intro huv
      obtain ⟨y, hy, hyu, hyv⟩ := hd.exists_between huv
      obtain ⟨z, hz⟩ := hn y
      have he : π z = y := hs y hz
      have h₁ : u < z := hπ.reflect_lt (he.symm ▸ hyu)
      have h₂ : z < v := hπ.reflect_lt (he.symm ▸ hyv)
      exact disjoint_left.mp hdj (mem_sUnion.mpr ⟨_, ⟨y, hy, rfl⟩, hz⟩)
        (hwv (hw.out hu hv ⟨h₁.le, h₂.le⟩))
    refine mem_interior.mpr ⟨W, ?_, ho, hxw⟩
    exact fun z hz ↦ le_antisymm (not_lt.mp (no_lt hxw hz)) (not_lt.mp (no_lt hz hxw))
  have hsub : (univ : Set Y) ⊆ D ∪ π '' V := by
    intro y _
    obtain ⟨x, hx, hxuv⟩ := hdense.inter_open_nonempty _ isOpen_interior (h y)
    have he : π x = y := interior_subset hx
    rw [← he]
    rcases hxuv with hxu | hxv
    · obtain ⟨_, ⟨z, hz, rfl⟩, hxz⟩ := mem_sUnion.mp hxu
      exact Or.inl ((show π x = z from hs z hxz).symm ▸ hz)
    · exact Or.inr ⟨x, hxv, rfl⟩
  exact not_countable_univ ((hc.union ht).mono hsub)

namespace LexicographicIntervalCantor

/-- Each fibre of the projection onto the interval contains an open interval. -/
theorem not_cozeroComplementedSpace : ¬ CozeroComplementedSpace Space := by
  have := compactSpace
  have : Uncountable unitInterval := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_Icc_real zero_lt_one]
    exact Cardinal.aleph0_lt_continuum
  apply not_cozeroComplemented_of_monotone_projection
    (π := fun p : Space ↦ (ofLex p).1)
  · intro p q hpq
    obtain ⟨⟨x, c⟩, rfl⟩ := toLex.surjective p
    obtain ⟨⟨y, d⟩, rfl⟩ := toLex.surjective q
    rcases Prod.Lex.toLex_le_toLex.mp hpq with h | ⟨h, _⟩
    · exact h.le
    · exact h.le
  · intro x
    refine ⟨toLex (x, Cantor.thirdPt), mem_interior.mpr
      ⟨Ioo (toLex (x, Cantor.botPt)) (toLex (x, Cantor.topPt)),
      fun _ h ↦ ProdLex.fst_eq_of_mem_Ioo h, isOpen_Ioo, ?_, ?_⟩⟩
    · exact Prod.Lex.toLex_lt_toLex.mpr (.inr ⟨rfl, show (0 : ℝ) < 1 / 3 by norm_num⟩)
    · exact Prod.Lex.toLex_lt_toLex.mpr (.inr ⟨rfl, show (1 / 3 : ℝ) < 1 by norm_num⟩)

private theorem continuous_section (x : unitInterval) :
    Continuous (fun c : Cantor ↦ (toLex (x, c) : Space)) := by
  apply OrderTopology.continuous_iff.mpr
  intro p
  obtain ⟨⟨y, d⟩, rfl⟩ := toLex.surjective p
  change IsOpen {c : Cantor | toLex (y, d) < toLex (x, c)} ∧
    IsOpen {c : Cantor | toLex (x, c) < toLex (y, d)}
  rcases lt_trichotomy x y with h | rfl | h
  · simp [Prod.Lex.toLex_lt_toLex, h, h.not_gt, h.ne, h.ne']
  · simpa [Prod.Lex.toLex_lt_toLex, Ioi, Iio] using
      And.intro (isOpen_Ioi (a := d)) (isOpen_Iio (a := d))
  · simp [Prod.Lex.toLex_lt_toLex, h, h.not_gt, h.ne, h.ne']

/-- Restricting an open singleton to its Cantor fibre would isolate a Cantor point. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Space := by
  rintro ⟨p, ho⟩
  obtain ⟨⟨x, c⟩, rfl⟩ := toLex.surjective p
  have hp := ho.preimage (continuous_section x)
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp hp
  have hc : c.val ∈ V := show c ∈ Subtype.val ⁻¹' V by rw [he]; exact rfl
  obtain ⟨a, b, hab, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hv.mem_nhds hc)
  obtain ⟨d, hdc, had, hdb⟩ := Cantor.exists_ne_in_Ioo hab.1 hab.2
  have hd : d ∈ Subtype.val ⁻¹' V := hs ⟨had, hdb⟩
  rw [he] at hd
  exact hdc (Prod.mk.inj (toLex.injective hd)).2

end LexicographicIntervalCantor

end TopologyByExample
