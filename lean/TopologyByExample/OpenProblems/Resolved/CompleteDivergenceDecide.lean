/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.QSetIteration.Stage
import TopologyByExample.Forcing.Square.Bound
import Mathlib.Data.Finset.Max
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Making finitely supported conditions decide their earlier data

In the argument of A. Dow, *Compact C-closed spaces need not be sequential*, deciding
one coordinate may change the earlier part of a condition. We repair the greatest
coordinate needing attention. Every new obligation is strictly lower. The proof applies
also when the allowed conditions must have all their pairs in an elementary submodel.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Iteration

open TopologyByExample.Forcing TransitiveModel

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {p q r t β : ZFSet.{u}}

/-- A condition is in the filter if it takes each of its entries from one
of two conditions in the filter. -/
theorem in_filter (hg : IsGeneric (B.poset B.index_top) G) (hp : p ∈ G) (hq : q ∈ G)
    (hr : r ∈ (B.poset B.index_top).P) (hs : r ⊆ p ∪ q) : r ∈ G := by
  have ho := aleph2In_mem (M := M.carrier)
  obtain ⟨t, ht, htp, htq⟩ := hg.directed hp hq
  have aux (x) (h : (B.poset B.index_top).Le t x) (i) (hi : i ∈ dom x) :=
    ((mem_fsIterLe_iff (B.index_subset B.index_top) ho).mp h).2.2.2 i hi
  refine hg.upward ht hr
    ((mem_fsIterLe_iff (B.index_subset B.index_top) ho).mpr ⟨hg.subset ht, hr, ?_, ?_⟩)
  · intro i hi
    obtain ⟨a, ha⟩ := mem_dom.mp hi
    rcases ZFSet.mem_union.mp (hs ha) with h | h
    · exact ((mem_fsIterLe_iff (B.index_subset B.index_top) ho).mp htp).2.2.1 (mem_dom.mpr ⟨a, h⟩)
    · exact ((mem_fsIterLe_iff (B.index_subset B.index_top) ho).mp htq).2.2.1 (mem_dom.mpr ⟨a, h⟩)
  · intro i hi
    have he := (Book.dom_apply B.index_top hr hi).2
    rcases ZFSet.mem_union.mp (hs he) with h | h
    · rw [← apply_eq_of_mem ((mem_fsDomain ho).mp (hg.subset hp)).2.2.1 h]
      exact aux _ htp _ (mem_dom.mpr ⟨_, h⟩)
    · rw [← apply_eq_of_mem ((mem_fsDomain ho).mp (hg.subset hq)).2.2.1 h]
      exact aux _ htq _ (mem_dom.mpr ⟨_, h⟩)

/-- Replace the coordinates below β by those of a stronger condition in G.
The result strengthens p, still belongs to G and preserves all higher entries. -/
theorem repair (hg : IsGeneric (B.poset B.index_top) G) (hp : p ∈ G) (hq : q ∈ G)
    (hle : (B.poset B.index_top).Le q p) (hb : β ∈ aleph2In M.carrier) :
    ∃ r ∈ G, (B.poset B.index_top).Le r p ∧ r ⊆ p ∪ q ∧ restrict r β = restrict q β ∧
      ∀ i ∈ dom r, i ∉ β → i ∈ dom p ∧ apply r i = apply p i := by
  have hi := B.index_lt hb
  have hs := B.index_subset hi
  let u := restrict q β
  let r := u ∪ (p \ restrict p β)
  have hu := Book.restrict_mem_domain B.index_top hi hs (hg.subset hq)
  obtain ⟨hr, heq, -, hrp⟩ := fsIter_compat_of_le_restrict (book := B.f) B.index_top hi hs
    (hg.subset hp) hu (fsIter_le_restrict B.index_top hi hs hle)
  have hsub : r ⊆ p ∪ q := fun _ h ↦ ZFSet.mem_union.mpr ((ZFSet.mem_union.mp h).elim
    (fun h' ↦ .inr (mem_restrict.mp h').1) (fun h' ↦ .inl (ZFSet.mem_sdiff.mp h').1))
  refine ⟨r, in_filter hg hp hq hr hsub, hrp, hsub, heq, ?_⟩
  intro i hd hn
  have hv := (Book.dom_apply B.index_top hr hd).2
  have hvp := (ZFSet.mem_sdiff.mp ((ZFSet.mem_union.mp hv).resolve_left
    fun h ↦ hn (pair_mem_restrict.mp h).2)).1
  exact ⟨mem_dom.mpr ⟨_, hvp⟩,
    (apply_eq_of_mem ((mem_fsDomain aleph2In_mem).mp (hg.subset hp)).2.2.1 hvp).symm⟩

/-- A local requirement on a coordinate and its earlier restriction. -/
abbrev Requirement := ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop

/-- For fixed coordinate and value, strengthening an earlier restriction
preserves the required decision. -/
def Stable (B : Book M) (D : Requirement.{u}) : Prop :=
  ∀ i (hi : i ∈ aleph2In M.carrier) x p q, (B.poset (B.index_lt hi)).Le q p →
    D i x p → D i x q

/-- Every coordinate in the support has the required earlier decision. -/
def Described (D : Requirement.{u}) (p : ZFSet.{u}) : Prop :=
  ∀ i ∈ dom p, D i (apply p i) (restrict p i)

/-- Repair all coordinates. The allowed set E of pairs can be the entire
universe, or the set of pairs belonging to a countable elementary submodel. -/
theorem describe (hg : IsGeneric (B.poset B.index_top) G) {E : Set ZFSet.{u}}
    {D : Requirement.{u}} (hd : Stable B D)
    (local_step : ∀ p ∈ G, (∀ a ∈ p, a ∈ E) → ∀ i ∈ dom p,
      ∃ q ∈ G, (B.poset B.index_top).Le q p ∧ (∀ a ∈ q, a ∈ E) ∧
        D i (apply p i) (restrict q i))
    (hp : p ∈ G) (he : ∀ a ∈ p, a ∈ E) :
    ∃ q ∈ G, (B.poset B.index_top).Le q p ∧ (∀ a ∈ q, a ∈ E) ∧ Described D q := by
  classical
  let bad (p : ZFSet.{u}) := {i | i ∈ dom p ∧ ¬D i (apply p i) (restrict p i)}
  have aux (α : ZFSet.{u}) (p) (hp : p ∈ G) (he : ∀ a ∈ p, a ∈ E) (hb : ∀ i ∈ bad p, i ∈ α) :
      ∃ q ∈ G, (B.poset B.index_top).Le q p ∧ (∀ a ∈ q, a ∈ E) ∧ Described D q := by
    induction α using ZFSet.inductionOn generalizing p with
    | h α ih =>
      by_cases hn : (bad p).Nonempty
      · have hf : (bad p).Finite := (IsFiniteIn.finite
          ((mem_fsDomain aleph2In_mem).mp (hg.subset hp)).2.2.2).subset (fun _ h ↦ h.1)
        obtain ⟨i, hi, hmax⟩ := Finset.exists_max_image hf.toFinset ZFSet.rank
          (by simpa using hn)
        have hib : i ∈ bad p := hf.mem_toFinset.mp hi
        have hκ : i ∈ aleph2In M.carrier := (ZFSet.pair_mem_prod.mp
          (((mem_fsDomain aleph2In_mem).mp (hg.subset hp)).2.1
            (Book.dom_apply B.index_top (hg.subset hp) hib.1).2)).1
        obtain ⟨q, hq, hle, hqe, hdec⟩ := local_step p hp he i hib.1
        obtain ⟨r, hr, hrp, hs, heq, hfix⟩ := repair hg hp hq hle hκ
        have hre : ∀ a ∈ r, a ∈ E := fun a ha ↦
          (ZFSet.mem_union.mp (hs ha)).elim (he a) (hqe a)
        have hrb : ∀ j ∈ bad r, j ∈ i := by
          rintro j ⟨hj, hfail⟩
          by_contra hji
          obtain ⟨hjp, hv⟩ := hfix j hj hji
          rw [hv] at hfail
          have hjκ := (ZFSet.pair_mem_prod.mp
            (((mem_fsDomain aleph2In_mem).mp (hg.subset hp)).2.1
              (Book.dom_apply B.index_top (hg.subset hp) hjp).2)).1
          have hjb : j ∈ bad p := ⟨hjp, fun h' ↦ hfail (hd j hjκ _ _ _
            (fsIter_le_restrict B.index_top (B.index_lt hjκ)
              (B.index_subset (B.index_lt hjκ)) hrp) h')⟩
          have sub := (ZFSet.IsOrdinal.rank_le_iff_subset (isOrdinal_aleph2In.mem hjκ)
            (isOrdinal_aleph2In.mem hκ)).mp (hmax j (hf.mem_toFinset.mpr hjb))
          have eq := ((isOrdinal_aleph2In.mem hjκ).eq_or_mem_of_subset
            (isOrdinal_aleph2In.mem hκ) sub).resolve_right hji
          subst j
          exact hfail (heq.symm ▸ hdec)
        obtain ⟨t, ht, htr, htE, htd⟩ := ih i (hb i hib) r hr hre hrb
        exact ⟨t, ht, htr.trans hrp, htE, htd⟩
      · exact ⟨p, hp, .refl (hg.subset hp), he, fun i hi ↦
          Classical.byContradiction fun h ↦ hn ⟨i, hi, h⟩⟩
  refine aux (aleph2In M.carrier) p hp he (fun i hi ↦ ?_)
  exact (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp (hg.subset hp)).2.1
    (Book.dom_apply B.index_top (hg.subset hp) hi.1).2)).1

end TopologyByExample.OpenProblems.Resolved.Dow.Iteration
