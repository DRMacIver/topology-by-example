/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Step
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.PartitionForcing.Different.Fusion
import Mathlib.Data.Set.Finite.Lattice

/-!
# Gluing conditions above the nodes of a level

Let `S` be a condition, and for each node `u` of the level `l` let `K u` be a condition contained
in the part of `S` comparable with `u`. The union of these conditions is a condition which agrees
with `S` up to the level `l`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet.Params

open TransitiveModel PartitionForcing PartitionForcing.Different PPointLimit

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D : Params M} {Y S S' : ZFSet.{u}} {l n : ℕ}

/-- The conditions `K u` can be glued above the nodes of `S` of length `l`. -/
structure Pieces (D : Params M) (Y S : ZFSet.{u}) (l n : ℕ) (K : ZFSet.{u} → ZFSet.{u}) : Prop where
  cond : ∀ u ∈ S, lh u = l → D.IsCond ZFSet.omega Y (K u)
  mem : ∀ u ∈ S, lh u = l → u ∈ K u
  sub : ∀ u ∈ S, lh u = l → K u ⊆ cone S u
  big : ∀ u ∈ S, lh u = l → ∀ t ∈ K u, l ≤ lh t → D.BigAt (lh t) n (nums (lab (K u) t))

/-- The set `S'` is the union of the pieces. -/
def IsUnion (S : ZFSet.{u}) (l : ℕ) (K : ZFSet.{u} → ZFSet.{u}) (S' : ZFSet.{u}) : Prop :=
  ∀ t, t ∈ S' ↔ ∃ u ∈ S, lh u = l ∧ t ∈ K u

variable {K : ZFSet.{u} → ZFSet.{u}}

/-- A long node of the union belongs to the piece above its initial segment, with the same
labels. -/
theorem Pieces.exists_piece (h : D.Pieces Y S l n K) (hS : D.IsTree S) (hS' : IsUnion S l K S')
    {t : ZFSet.{u}} (ht : t ∈ S') (hl : l ≤ lh t) :
    ∃ u ∈ S, lh u = l ∧ u ⊆ t ∧ t ∈ K u ∧ nums (lab S' t) = nums (lab (K u) t) := by
  obtain ⟨u, hu, hul, htu⟩ := (hS' t).mp ht
  have hsub {w x : ZFSet.{u}} (hw : w ∈ S) (hwl : lh w = l) (hx : x ∈ K w) (hxl : l ≤ lh x) :
      w ⊆ x := hS.sub_of_cone hw (h.sub w hw hwl hx) (hwl ▸ hxl)
  have hut := hsub hu hul htu hl
  refine ⟨u, hu, hul, hut, htu, Set.ext fun d ↦ ?_⟩
  rw [mem_nums_lab, mem_nums_lab]
  refine ⟨fun hd ↦ ?_, fun hd ↦ (hS' _).mpr ⟨u, hu, hul, hd⟩⟩
  obtain ⟨w, hw, hwl, hdw⟩ := (hS' _).mp hd
  have htS := cone_sub (h.sub u hu hul htu)
  have hdS := cone_sub (h.sub w hw hwl hdw)
  have hwt := hsub hw hwl hdw (by rw [lh_snoc (hS.seq htS)]; omega)
  have : u = w := eq_of_lh (hS.seq hu) (hS.seq hw) (sub_of_lh (hS.seq hu) (hS.seq hw)
    (hS.seq hdS) (fun _ hx ↦ subset_snoc _ _ (hut hx)) hwt (by omega)) (by omega)
  exact this ▸ hdw

/-- **Gluing.** The union of the pieces is a step from `S`. -/
theorem Pieces.step (h : D.Pieces Y S l n K) (hS : D.IsCond ZFSet.omega Y S)
    (hS' : IsUnion S l K S') : D.Step ZFSet.omega Y S ∅ n l S' := by
  have hSt := hS.tree
  have hsub : S' ⊆ S := fun t ht ↦ by
    obtain ⟨u, hu, hul, htu⟩ := (hS' t).mp ht
    exact cone_sub (h.sub u hu hul htu)
  have hlow : ∀ t ∈ S, lh t ≤ l → t ∈ S' := fun t ht hl ↦ by
    obtain ⟨u, hu, htu, hul⟩ := hSt.exists_above ht hl
    exact (hS' t).mpr ⟨u, hu, hul, (h.cond u hu hul).down u (h.mem u hu hul) t (hSt.seq ht) htu⟩
  have hfin : {u | u ∈ S ∧ lh u = l}.Finite :=
    (D.finite_level l).subset fun u hu ↦ ⟨hSt.sub hu.1, hu.2⟩
  have hbound {Q : ZFSet.{u} → ℕ → Prop} (hQ : ∀ u ∈ S, lh u = l → ∃ k, Q u k) :
      ∃ k, ∀ u ∈ S, lh u = l → ∃ k' ≤ k, Q u k' := by
    choose! g hg using hQ
    obtain ⟨k, hk⟩ := (hfin.image g).bddAbove
    exact ⟨k, fun u hu hul ↦ ⟨g u, hk ⟨u, ⟨hu, hul⟩, rfl⟩, hg u hu hul⟩⟩
  refine ⟨⟨fun _ ht ↦ hS.sub (hsub ht), hlow _ hS.ne (by rw [lh_empty]; omega),
    fun t ht s hs hst ↦ ?_, fun t ht ↦ ?_, fun k ↦ ?_, fun α hα ↦ ?_⟩, hsub, hlow,
    fun t ht hl _ ↦ ?_, fun _ _ _ _ _ _ α hα ↦ (ZFSet.notMem_empty α hα).elim⟩
  · obtain ⟨u, hu, hul, htu⟩ := (hS' t).mp ht
    exact (hS' s).mpr ⟨u, hu, hul, (h.cond u hu hul).down t htu s hs hst⟩
  · obtain ⟨u, hu, hul, htu⟩ := (hS' t).mp ht
    obtain ⟨d, hd⟩ := (h.cond u hu hul).next t htu
    exact ⟨d, (hS' _).mpr ⟨u, hu, hul, hd⟩⟩
  · obtain ⟨m, hm⟩ := hbound fun u hu hul ↦ (h.cond u hu hul).big k
    refine ⟨max m l, fun t ht hl hT ↦ ?_⟩
    obtain ⟨u, hu, hul, -, htu, he⟩ := h.exists_piece hSt hS' ht (by omega)
    obtain ⟨k', hk', hb⟩ := hm u hu hul
    exact he ▸ hb t htu (by omega) hT
  · obtain ⟨m, hm⟩ := hbound fun u hu hul ↦ (h.cond u hu hul).right α hα
    refine ⟨max m l, fun t ht hl hT ↦ ?_⟩
    obtain ⟨u, hu, hul, -, htu, he⟩ := h.exists_piece hSt hS' ht (by omega)
    obtain ⟨k', hk', hb⟩ := hm u hu hul
    obtain ⟨d, hd, hr⟩ := hb t htu (by omega) hT
    exact ⟨d, mem_nums_lab.mp (he ▸ mem_nums_lab.mpr hd), hr⟩
  · obtain ⟨u, hu, hul, -, htu, he⟩ := h.exists_piece hSt hS' ht hl
    exact he ▸ h.big u hu hul t htu hl

end TopologyByExample.Forcing.CreatureQSet.Params
