/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Collar
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Enlarging the blocks without extra overlaps

Near any block require the distance to it to be smaller than
the distance to each disjoint block. These open sets preserve
the intersection graph and give the charts for descent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {ι κ : Type*} {U : ι → Set Pt} {A : Nerve ι} {V : ι → Set X} {i j k : ι}

variable {l m n : Axis} {p q : Bits} {σ : Signs}

variable {P : ι → Block} {R : Block}

variable {B : Nerve ι} {D : ι → Set Pt} {W O : Set Pt}

theorem Block.nonempty (R : Block) : R.region.Nonempty :=
  ⟨_, le_rfl, fun l ↦ (R.width l).le⟩

/-- The full graph of the blocks. -/
def contact (P : ι → Block) : Nerve ι where
  edge i j := ((P i).region ∩ (P j).region).Nonempty
  refl i := by simpa using (P i).nonempty
  symm h := by rwa [inter_comm]

theorem Generic.linked (hg : Generic P) (he : (contact P).edge i j) (l : Axis) :
    (P i).lo l < (P j).hi l := by
  obtain ⟨_, hi, hj⟩ := he
  exact lt_of_le_of_ne (le_trans (hi.1 l) (hj.2 l)) (hg.separate i j l)

/-- A neighbourhood cut down by comparisons with all disjoint blocks. -/
def widened (P : ι → Block) (O : Set Pt) (i : ι) : Set Pt :=
  {a ∈ O | ∀ j, ¬(contact P).edge i j →
    infDist a (P i).region < infDist a (P j).region}

theorem open_widened [Finite ι] (ho : IsOpen O) (P : ι → Block) (i : ι) :
    IsOpen (widened P O i) := by
  rw [isOpen_iff_eventually]
  rintro x ⟨hx, hi⟩
  refine (ho.eventually_mem hx).and (eventually_all.mpr ?_)
  intro j
  by_cases he : (contact P).edge i j
  · exact Eventually.of_forall fun _ hn ↦ (hn he).elim
  filter_upwards [(isOpen_lt (continuous_infDist_pt (P i).region)
    (continuous_infDist_pt (P j).region)).mem_nhds (hi j he)] with a ha _
  exact ha

theorem mem_widened (hs : (P i).region ⊆ O) : (P i).region ⊆ widened P O i := by
  intro a ha
  refine ⟨hs ha, fun j hj ↦ ?_⟩
  rw [infDist_zero_of_mem ha]
  exact ((P j).compact.isClosed.notMem_iff_infDist_pos (P j).nonempty).mp
    fun h ↦ hj ⟨_, ha, h⟩

theorem widened_contact (hi : a ∈ widened P O i) (hj : a ∈ widened P O j) :
    (contact P).edge i j := by
  by_contra he
  exact (hi.2 j he).asymm (hj.2 i fun h ↦ he ((contact P).symm h))

theorem Collar.descend [Finite ι] (h : Collar A P D W) (hg : Generic P)
    (hs : A.Splits) (he : A ≤ contact P) (ha : Fresh a)
    (ho : IsOpen W) (hw : IsCompact (closure W)) (hai : a ∈ W)
    (hk : IsOpen O) (hn : a ∉ O) (hp : ∀ i, (P i).region ⊆ O) :
    ∃ S, Sphere id S ∧ parity id a S ≠ 0 ∧ S ⊆ O := by
  let := Fintype.ofFinite ι
  have hu := open_widened hk P
  have hv : ∀ ⦃x i j⦄, x ∈ widened P O i → x ∈ widened P O j → (contact P).edge i j :=
    fun _ _ _ ↦ widened_contact
  suffices ∃ S, Sphere id S ∧ parity id a S ≠ 0 ∧ S ⊆ ⋃ i, widened P O i by
    obtain ⟨_, h₁, h₂, h₃⟩ := this
    exact ⟨_, h₁, h₂, h₃.trans (iUnion_subset fun _ _ hx ↦ hx.1)⟩
  apply descend_charts ha hs he hu hv
  intro C hc he' hs'
  have hco := coherent_of_sheets hu hv hc
  have hpack : Packed project (widened P O) C (region (widened P O) C) P :=
    ⟨hco.atlas, hg, fun i ↦ mem_widened (hp i), fun _ _ h ↦ hg.linked (hc.1 h)⟩
  apply hpack.odd hs' ha ho hw ((h.lift he').central hco hpack) hai
  rintro ⟨x, hx, rfl⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  exact hn (hp i hi.2)

assert_standard_axioms Collar.descend

end TopologyByExample.FixedPointIndex.Cubical
