/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LabelCover
import all TopologyByExample.Theorems.LabelCover
import Mathlib.Tactic.TypeStar

/-!
# Eventually alternating labels

Keep the sequences that eventually alternate between a fixed group element and
a blank. The covering action and the contraction of the full label space
restrict to these sequences. For a countable group both spaces are countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.EventualLabels

/-- Sequences agreeing on a tail with a translate of the alternating sequence. -/
abbrev Total (G : Type*) [Group G] :=
  {x : LabelCover.Total G // ∃ g : G, ∀ᶠ n in atTop, x.val n = (g • LabelCover.first G).val n}

/-- The sequence carrying the identity at all even indices and blanks elsewhere. -/
def first (G : Type*) [Group G] : Total G :=
  ⟨LabelCover.first G, 1, by simp⟩

variable {G : Type*} [Group G]

instance : Nonempty (Total G) := ⟨first G⟩

instance : MulAction G (Total G) where
  smul g x := ⟨g • x.val, by
    obtain ⟨h, hh⟩ := x.property
    refine ⟨g * h, ?_⟩
    filter_upwards [hh] with n hn
    rw [mul_smul, LabelCover.smul_val, hn, LabelCover.smul_val g]⟩
  one_smul x := Subtype.ext (one_smul _ _)
  mul_smul g h x := Subtype.ext (mul_smul g h x.val)

theorem smul_val (g : G) (x : Total G) : (g • x).val = g • x.val := rfl

/-- Orbits under simultaneous left multiplication of the labels. -/
abbrev Space (G : Type*) [Group G] := Quotient (MulAction.orbitRel G (Total G))

/-- The projection to the orbit space. -/
def project : Total G → Space G := Quotient.mk _

/-- Restrict the disjoint sheets of the full label covering. -/
theorem quotient_covering : IsQuotientCoveringMap (project (G := G)) G where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := by
    have h := LabelCover.quotient_covering.continuous_const_smul g
    exact (h.comp continuous_subtypeVal).subtype_mk _
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint x := by
    obtain ⟨U, hu, hd⟩ := LabelCover.quotient_covering.disjoint x.val
    refine ⟨Subtype.val ⁻¹' U, continuous_subtypeVal.continuousAt.preimage_mem_nhds hu, ?_⟩
    rintro g ⟨_, ⟨y, hy, rfl⟩, hg⟩
    exact hd g ⟨_, ⟨y.val, hy, rfl⟩, hg⟩

private theorem no_fixed (y : LabelCover.Total G) :
    y ∈ (univ : Set (LabelCover.Total G)) ↔
      ∀ n ∈ (∅ : Set ℕ), y.val n = (LabelCover.first G).val n := by simp

private def ambientMove (z : I × Total G) : LabelCover.Total G :=
  (LabelCover.move (LabelCover.first G) ∅ no_fixed (z.1, ⟨z.2.val, mem_univ _⟩)).val

private theorem ambientMove_zero (x : Total G) : ambientMove (0, x) = x.val :=
  LabelCover.Total.ext (funext (LabelCover.entry_zero (LabelCover.first G) ∅ no_fixed
    ⟨x.val, mem_univ _⟩))

private theorem ambientMove_tail (z : I × Total G) :
    ∃ g : G, ∀ᶠ n in atTop, (ambientMove z).val n = (g • LabelCover.first G).val n := by
  obtain ⟨t, x⟩ := z
  rcases t.property.1.eq_or_lt with ht | ht
  · have he : t = 0 := Subtype.ext ht.symm
    rw [he, ambientMove_zero]
    exact x.property
  · refine ⟨1, ?_⟩
    filter_upwards [LabelCover.eventually_cut_lt ht] with n hn
    simp [ambientMove, LabelCover.move, LabelCover.entry, hn, not_lt.mpr hn.le]

/-- At every positive time the contraction agrees with the alternating sequence on a tail. -/
theorem contractible : ContractibleSpace (Total G) := by
  have h : Continuous (ambientMove (G := G)) := by
    refine continuous_subtypeVal.comp
      ((LabelCover.continuous_move (LabelCover.first G) ∅ no_fixed).comp
        (continuous_fst.prodMk ((continuous_subtypeVal.comp continuous_snd).subtype_mk
          fun _ ↦ mem_univ _)))
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨first G, ⟨{
    toFun := fun z ↦ ⟨ambientMove z, ambientMove_tail z⟩
    continuous_toFun := h.subtype_mk _
    map_zero_left := fun x ↦ Subtype.ext (ambientMove_zero x)
    map_one_left := ?_
  }⟩⟩
  intro x
  refine Subtype.ext (LabelCover.Total.ext (funext fun n ↦ ?_))
  change (ambientMove (1, x)).val n = (LabelCover.first G).val n
  simp [ambientMove, LabelCover.move, LabelCover.entry, LabelCover.cut_lt_one,
    not_lt.mpr (LabelCover.cut_lt_one _).le]

/-- Fixing the tail leaves only a finite string over a countable alphabet. -/
theorem total_countable [Countable G] : Countable (Total G) := by
  let T (g : G) (N : ℕ) : Set (LabelCover.Total G) :=
    {x | ∀ n ≥ N, x.val n = (g • LabelCover.first G).val n}
  suffices h : (⋃ g, ⋃ N, T g N).Countable by
    change {x : LabelCover.Total G |
      ∃ g : G, ∀ᶠ n in atTop, x.val n = (g • LabelCover.first G).val n}.Countable
    refine h.mono ?_
    rintro x ⟨g, hg⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp hg
    exact mem_iUnion₂.mpr ⟨g, N, hN⟩
  refine countable_iUnion fun g ↦ countable_iUnion fun N ↦ ?_
  let f (x : LabelCover.Total G) (i : Fin N) := x.val i
  refine (mapsTo_univ f _).countable_of_injOn ?_ (countable_univ)
  intro x hx y hy he
  refine LabelCover.Total.ext (funext fun n ↦ ?_)
  rcases lt_or_ge n N with hn | hn
  · exact congrFun he ⟨n, hn⟩
  · exact (hx n hn).trans (hy n hn).symm

/-- The orbit space is countable whenever the group is countable. -/
theorem countable [Countable G] : Countable (Space G) := by
  have : Countable (Total G) := total_countable
  exact quotient_covering.surjective.countable

end TopologyByExample.EventualLabels
