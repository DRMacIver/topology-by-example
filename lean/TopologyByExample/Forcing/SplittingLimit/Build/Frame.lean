/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Supply
public import TopologyByExample.Forcing.SplittingLimit.Compact

/-!
# Initial segments of the binary inverse system

Besides the closed levels and the projections between them, keep track of the
countably many points at each lower level that have several lifts to the current
level. All segments here include their top level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b c d H K t x y U : ZFSet.{u}}

/-- All possible levels, used as the range of the table. -/
def levels (V : Set ZFSet.{u}) [TransitiveModel V] :=
  powersetIn V (powersetIn V (aleph1In V))

/-- Points at b with two distinct lifts to a. -/
def forked (H a b : ZFSet.{u}) := ZFSet.sep (Fork (apply H a) b) (apply H b)

/-- An inverse system through a, with countably many forks over each preceding level. -/
structure Frame (V : Set ZFSet.{u}) [TransitiveModel V] (a H : ZFSet.{u}) : Prop where
  small : a ∈ aleph1In V
  mem : H ∈ V
  graph : ZFSet.IsFunc (insert a a) (levels V) H
  root : ∅ ∈ apply H ∅
  closed : ∀ b ∈ insert a a, Closed V b (apply H b)
  down : ∀ b ∈ insert a a, ∀ c ∈ insert a a, b ⊆ c →
    ∀ x ∈ apply H c, x ∩ b ∈ apply H b
  onto : ∀ b ∈ insert a a, ∀ c ∈ insert a a, b ⊆ c →
    ∀ x ∈ apply H b, ∃ y ∈ apply H c, y ∩ b = x
  forks : ∀ b ∈ insert a a, IsCountableIn V (forked H a b)

theorem levels_mem : levels V ∈ V := powersetIn_mem (powersetIn_mem aleph1In_mem)

theorem level_of_subset (ha : a ∈ aleph1In V) (hk : K ∈ V)
    (hs : K ⊆ powersetIn V a) : K ∈ levels V := by
  refine (mem_powersetIn (powersetIn_mem aleph1In_mem)).mpr ⟨hk, fun x hx ↦ ?_⟩
  obtain ⟨hm, hl⟩ := (mem_powersetIn (trans aleph1In_mem ha)).mp (hs hx)
  exact (mem_powersetIn aleph1In_mem).mpr ⟨hm, fun _ h ↦ mem_aleph1_trans (hl h) ha⟩

theorem mem_forked : t ∈ forked H a b ↔ t ∈ apply H b ∧ Fork (apply H a) b t := ZFSet.mem_sep

theorem forked_mem (h : H ∈ V) (ha : a ∈ V) (hb : b ∈ V) : forked H a b ∈ V :=
  sep_mem_of_definable (by zfdef) (apply_mem h hb)

theorem fork_self (hs : ∀ x ∈ K, x ⊆ a) : ¬ Fork K a t := by
  rintro ⟨x, hx, y, hy, he, he', hn⟩
  rw [cut_self (hs x hx)] at he
  rw [cut_self (hs y hy)] at he'
  exact hn (he.trans he'.symm)

theorem last (a : ZFSet.{u}) : a ∈ insert a a := ZFSet.mem_insert _ _

theorem before_last (h : b ∈ a) : b ∈ insert a a := ZFSet.mem_insert_of_mem _ h

theorem below_last (ha : a.IsOrdinal) (h : b ∈ insert a a) : b ⊆ a := by
  rcases ZFSet.mem_insert_iff.mp h with rfl | h
  · exact fun _ hx ↦ hx
  exact ha.subset_of_mem h

theorem mem_up_to (ha : a.IsOrdinal) (hb : b.IsOrdinal) (h : b ⊆ a) : b ∈ insert a a :=
  ZFSet.mem_insert_iff.mpr ((hb.subset_iff_eq_or_mem ha).mp h)

theorem below_small (ha : a ∈ aleph1In V) (h : b ∈ insert a a) : b ∈ aleph1In V :=
  mem_aleph1_trans h (succ_mem_aleph1 ha)

theorem zero_up_to (ha : a.IsOrdinal) : ∅ ∈ insert a a :=
  mem_up_to ha ZFSet.isOrdinal_empty (ZFSet.empty_subset a)

namespace Frame

variable (h : Frame V a H)

include h

theorem am : a ∈ V := trans aleph1In_mem h.small

theorem ac : IsCountableIn V a := isCountableIn_of_mem_aleph1In h.small

theorem ord : a.IsOrdinal := isOrdinal_aleph1In.mem h.small

theorem ordinal (hb : b ∈ insert a a) : b.IsOrdinal := (isOrdinal_insert_self h.ord).mem hb

theorem below (hb : b ∈ insert a a) : b ⊆ a := below_last h.ord hb

theorem at_mem (hb : b ∈ insert a a) : b ∈ V := trans (succ_ordinal_mem h.am) hb

theorem level (hb : b ∈ insert a a) : apply H b ∈ V := apply_mem h.mem (h.at_mem hb)

theorem km : apply H a ∈ V := h.level (last a)

theorem top : Closed V a (apply H a) := h.closed _ (last a)

theorem subset (hb : b ∈ insert a a) (hx : x ∈ apply H b) : x ⊆ b :=
  ((mem_powersetIn (h.at_mem hb)).mp ((h.closed _ hb).1 hx)).2

theorem top_sub (hx : x ∈ apply H a) : x ⊆ a := h.subset (last a) hx

theorem drop (hb : b ∈ insert a a) (hx : x ∈ apply H a) : x ∩ b ∈ apply H b :=
  h.down _ hb _ (last a) (h.below hb) _ hx

theorem project (hb : b ∈ insert a a) (hx : x ∈ apply H b) :
    ∃ y ∈ apply H a, y ∩ b = x :=
  h.onto _ hb _ (last a) (h.below hb) _ hx

theorem visible (hb : b ∈ insert a a) (hs : K ⊆ apply H b) : Visible (apply H a) b K :=
  fun _ hx ↦ h.project hb (hs hx)

theorem nonempty : ∃ x, x ∈ apply H a := by
  obtain ⟨x, hx, -⟩ := h.project (zero_up_to h.ord) h.root
  exact ⟨x, hx⟩

theorem shrink (hb : b ∈ insert a a) (ht : t ∈ apply H b)
    (hu : U ∈ basic V a) (hc : Inside (apply H a) b t U) :
    ∃ W ∈ basic V b, Hits t W ∧ ∀ x ∈ apply H a, Hits x W → Hits x U := by
  obtain ⟨x, hx, rfl⟩ := h.project hb ht
  obtain ⟨W, hw, hW, hh⟩ := h.top.exists_basic h.am (h.at_mem hb) (h.below hb) h.km hx hu hc
  exact ⟨W, hw, (inter_hits (basic_support (h.at_mem hb) hw)).mpr hW, hh⟩

theorem unsplit (hb : b ∈ insert a a) (hn : ¬ Fork (apply H a) b t)
    (hu : U ∈ basic V a) (ht : Meets (apply H a) b t U) :
    ∃ W ∈ basic V b, Hits t W ∧ ∀ x ∈ apply H a, Hits x W → Hits x U := by
  obtain ⟨x, hx, rfl, hh⟩ := ht
  refine h.shrink hb (h.drop hb hx) hu ?_
  intro y hy he
  by_cases hxy : x = y
  · exact hxy ▸ hh
  exact (hn ⟨x, hx, y, hy, rfl, he, hxy⟩).elim

end Frame

end TopologyByExample.Forcing.SplittingLimit.Build
