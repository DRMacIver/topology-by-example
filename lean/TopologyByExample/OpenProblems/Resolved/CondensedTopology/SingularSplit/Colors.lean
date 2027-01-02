/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.TraceTail
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
import TopologyByExample.Forcing.FormulaMeta.Combinators
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.Elements
public meta import TopologyByExample.Forcing.FormulaMeta.Attr

/-!
# Old supports from colors

The exact trace of an arbitrary later promise need not have a code in
the earlier model. Finitely many earlier colors and finitely many earlier
exceptions determine an earlier support containing it. Thus an old-support
condition agrees exactly with the color test on the old points, even when
the promise comes from a larger universe.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.TraceFamily

open Forcing Forcing.TransitiveModel Forcing.FormulaMeta
open Forcing.TreePoset (Uniform)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {E C a K D I T : ZFSet.{u}}

/-- The finitely many colors S and exceptional points F are old parameters. -/
def Bounded (V : Set ZFSet.{u}) (C a D : ZFSet.{u}) : Prop :=
  ∃ S ∈ V, IsFiniteIn V S ∧ ∃ F ∈ V, IsFiniteIn V F ∧
    ∀ x ∈ D, x ∈ F ∨ apply C x ∈ S ∧ a ∈ apply C x

/-- All available old supports. -/
def allowed (V : Set ZFSet.{u}) [TransitiveModel V] (E C a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (Bounded V C a) (powersetIn V E)

theorem uniform_bounded : Uniform.{u} fun V _ ρ ↦ Bounded V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Bounded
  uform_auto

theorem allowed_mem (he : E ∈ V) (hc : C ∈ V) (ha : a ∈ V) : allowed V E C a ∈ V := by
  have hd : Definable3 V (Bounded V) := uniform_toDefinablePred uniform_bounded V
  exact sep_mem_of_definable (by zfdef [hd]) (powersetIn_mem he)

theorem mem_allowed (he : E ∈ V) :
    D ∈ allowed V E C a ↔ (D ∈ V ∧ D ⊆ E) ∧ Bounded V C a D := by
  rw [allowed, ZFSet.mem_sep, mem_powersetIn he]

theorem supports (he : E ∈ V) : Supports E (allowed V E C a) where
  nonempty := ⟨∅, (mem_allowed he).2 ⟨⟨empty_mem V, ZFSet.empty_subset _⟩,
    ∅, empty_mem V, isFiniteIn_empty, ∅, empty_mem V, isFiniteIn_empty,
    fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩⟩
  covers := by
    intro x hx
    have hm := singleton_mem (trans he hx)
    have hf := isFiniteIn_of_finite hm (Set.finite_singleton x |>.subset fun _ hy ↦
      ZFSet.mem_singleton.1 hy)
    exact ⟨{x}, (mem_allowed he).2 ⟨⟨hm, fun _ hy ↦ (ZFSet.mem_singleton.1 hy).symm ▸ hx⟩,
      ∅, empty_mem V, isFiniteIn_empty, _, hm, hf, fun _ hy ↦ Or.inl hy⟩,
      ZFSet.mem_singleton.2 rfl⟩
  directed := by
    intro K hk L hl
    obtain ⟨⟨hm, hs⟩, S, hS, hs', F, hF, hf, h⟩ := (mem_allowed he).1 hk
    obtain ⟨⟨hn, ht⟩, T, hT, ht', G, hG, hg, h'⟩ := (mem_allowed he).1 hl
    refine ⟨K ∪ L, (mem_allowed he).2 ⟨⟨union_mem hm hn,
      fun _ hy ↦ (ZFSet.mem_union.1 hy).elim (hs ·) (ht ·)⟩,
      _, union_mem hS hT, isFiniteIn_union hS hT hs' ht',
      _, union_mem hF hG, isFiniteIn_union hF hG hf hg, ?_⟩,
      fun _ hy ↦ ZFSet.mem_union.2 (Or.inl hy), fun _ hy ↦ ZFSet.mem_union.2 (Or.inr hy)⟩
    intro x hx
    rcases ZFSet.mem_union.1 hx with h1 | h1
    · exact (h x h1).imp (fun he ↦ ZFSet.mem_union.2 (Or.inl he))
        (fun he ↦ ⟨ZFSet.mem_union.2 (Or.inl he.1), he.2⟩)
    exact (h' x h1).imp (fun he ↦ ZFSet.mem_union.2 (Or.inr he))
      (fun he ↦ ⟨ZFSet.mem_union.2 (Or.inr he.1), he.2⟩)

/-- Pointwise color test on a trace. -/
def Colors (E C a K : ZFSet.{u}) : Prop :=
  (apply C '' {x | x ∈ K ∧ x ∈ E}).Finite ∧ {x | x ∈ K ∧ x ∈ E ∧ a ∉ apply C x}.Finite

/-- Old supports exactly detect the color test. There is no hypothesis
that K, or even its trace, belongs to the model. -/
theorem colors_iff (he : E ∈ V) (hc : C ∈ V) (ha : a ∈ V) :
    Colors E C a K ↔ ∃ D ∈ allowed V E C a, Covers E D K := by
  constructor
  · rintro ⟨hf, hg⟩
    obtain ⟨S, hS, hs, hse⟩ := exists_isFiniteIn_of_finite (M := V) hf (by
      rintro _ ⟨x, _, rfl⟩
      exact Factor.entry_mem hc x)
    obtain ⟨F, hF, ht, hfe⟩ := exists_isFiniteIn_of_finite (M := V) hg fun _ hx ↦ trans he hx.2.1
    let D := ZFSet.sep (fun x ↦ x ∈ F ∨ apply C x ∈ S ∧ a ∈ apply C x) E
    have hm : D ∈ V := sep_mem_of_definable (by zfdef) he
    refine ⟨D, (mem_allowed he).2 ⟨⟨hm, ZFSet.sep_subset⟩, _, hS, hs, _, hF, ht,
      fun _ hx ↦ (ZFSet.mem_sep.1 hx).2⟩, fun x hx h ↦ ZFSet.mem_sep.2 ⟨h, ?_⟩⟩
    by_cases h' : a ∈ apply C x
    · exact Or.inr ⟨(hse _).2 ⟨x, ⟨hx, h⟩, rfl⟩, h'⟩
    exact Or.inl ((hfe _).2 ⟨hx, h, h'⟩)
  rintro ⟨D, hd, hb⟩
  obtain ⟨_, S, _, hs, F, _, hf, h⟩ := (mem_allowed he).1 hd
  constructor
  · refine (hs.finite.union (hf.finite.image (apply C))).subset ?_
    rintro _ ⟨x, ⟨hx, hy⟩, rfl⟩
    rcases h x (hb x hx hy) with ht | ht
    · exact Or.inr ⟨x, ht, rfl⟩
    exact Or.inl ht.1
  exact hf.finite.subset fun x hx ↦
    (h x (hb x hx.1 hx.2.1)).resolve_right fun h ↦ hx.2.2 h.2

theorem family_iff (he : E ∈ V) (hc : C ∈ V) (ha : a ∈ V) :
    K ∈ family W E (allowed V E C a) ↔ (K ∈ W ∧ K ⊆ cantorRealsIn W) ∧
      IsCountableIn W K ∧ Closed W K ∧ Colors E C a K := by
  rw [mem_family, colors_iff he hc ha]

/-- In a full row the supports test all reals. -/
def coloredArray (hi : I ∈ V) (hc : C ∈ V)
    (ht : ∀ a ∈ I, apply T a = family V (cantorRealsIn V) (allowed V (cantorRealsIn V) C a))
    (ho : ∀ x ∈ cantorRealsIn V, ∃ a ∈ I, a ∉ apply C x) : Factor.ColoredArray V I T where
  color x := {i | i.val ∈ apply C x}
  promises := by
    intro i h
    rw [ht i h]
    exact promises (supports cantorRealsIn_mem)
  omission := by
    intro x hx
    obtain ⟨a, ha, hm⟩ := ho x hx
    exact ⟨⟨a, ha⟩, hm⟩
  few := by
    intro i K hk
    rw [ht _ i.property] at hk
    obtain ⟨⟨_, hs⟩, _, _, hf, _⟩ := (family_iff cantorRealsIn_mem hc (trans hi i.property)).1 hk
    refine (hf.image (fun b ↦ {j : I | j.val ∈ b})).subset ?_
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨_, ⟨x, ⟨hx, hs hx⟩, rfl⟩, rfl⟩
  good := by
    intro i K hk
    rw [ht _ i.property] at hk
    obtain ⟨⟨_, hs⟩, _, _, _, hg⟩ := (family_iff cantorRealsIn_mem hc (trans hi i.property)).1 hk
    exact hg.subset fun x hx ↦ ⟨hx.1, hs hx.1, hx.2⟩

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.TraceFamily
