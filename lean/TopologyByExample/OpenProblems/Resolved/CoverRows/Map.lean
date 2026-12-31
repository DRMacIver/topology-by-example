/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Point
public import TopologyByExample.OpenProblems.Resolved.CoverRows.Reflect
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Matching rows on common columns

An old point in the common part is recognizable in its own column. A point
outside it has a prefix realized on the other side by another outside point.
Choose a fresh continuation as a function only of that prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoverRows

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {p q d x y i f g w : ZFSet.{u}}

/-- Matching supports and codes at a cut d. -/
structure Match (M : Set ZFSet.{u}) [TransitiveModel M] (p q d : ZFSet.{u}) : Prop where
  hp : p ∈ pool M
  hq : q ∈ pool M
  hd : d ∈ K M
  same : code M d p = code M d q
  common : labels p ∩ labels q ⊆ d

theorem Match.symm (h : Match M p q d) : Match M q p d :=
  ⟨h.hq, h.hp, h.hd, h.same.symm, fun _ hi ↦ h.common (mem_inter.mpr (mem_inter.mp hi).symm)⟩

theorem Match.root (h : Match M p q d) (hx : x ∈ labels p) (hd : x ∈ d) : x ∈ labels q :=
  (mem_inter.mp ((pair_inj.mp h.same).1 ▸ mem_inter.mpr ⟨hx, hd⟩ :
    x ∈ labels q ∩ d)).1

theorem Match.out (h : Match M p q d) (hx : x ∈ labels p) (hn : x ∉ labels q) : d ⊆ x :=
  (((ord M).mem (sub h.hp hx)).notMem_iff_subset ((ord M).mem h.hd)).mp
    fun hd ↦ hn (h.root hx hd)

theorem Match.realized (h : Match M p q d) (hx : x ∈ labels q) :
    initial q d x ∈ traces M p d := by
  rw [(pair_inj.mp h.same).2]
  exact (mem_traces (obj h.hq) (trans (km M) h.hd)).mpr ⟨x, hx, rfl⟩

theorem initial_eq (he : initial p d x = initial q d y) :
    EqOn (bits d) (row p x) (row q y) := by
  intro i hi
  unfold initial at he
  simpa [mem_inter, hi] using (show i ∈ row p x ∩ bits d ↔ i ∈ row q y ∩ bits d from
    he ▸ Iff.rfl)

theorem Match.identify (h : Match M p q d) (hx : x ∈ labels p) (hy : y ∈ labels q)
    (he : initial p d x = initial q d y) (hd : x ∈ d) : x = y := by
  by_contra hn
  obtain ⟨n, hn, hb⟩ := (diag h.hq hy (h.root hx hd)).mpr (Ne.symm hn)
  exact (diag h.hp hx hx).mp
    ⟨n, hn, (initial_eq he _ (pair_mem_bits.mpr ⟨hd, hn⟩)).mpr hb⟩ rfl

theorem Match.agree (h : Match M p q d) (hx : x ∈ labels p) (hy : x ∈ labels q) :
    EqOn (bits d) (row p x) (row q x) := by
  obtain ⟨y, hy', he⟩ := (mem_traces (obj h.hq) (trans (km M) h.hd)).mp (h.symm.realized hx)
  obtain rfl := h.identify hx hy' he (h.common (mem_inter.mpr ⟨hx, hy⟩))
  exact initial_eq he

/-- The chosen continuations for the other condition. -/
def Select (M : Set ZFSet.{u}) [TransitiveModel M] (p q d f : ZFSet.{u}) : Prop :=
  f ∈ M ∧ ∀ y ∈ labels q, y ∉ labels p →
    Fresh M (K M) (labels p) (promises p) (apply f (initial q d y)) ∧
    EqOn (bits d) (apply f (initial q d y)) (row q y)

theorem Match.select (h : Match M p q d) : ∃ f, Select M p q d f := by
  have hp := obj h.hp
  have hq := obj h.hq
  have hd := trans (km M) h.hd
  have hk := km M
  have ha := labels_mem hp
  have ht := traces_mem hp hd
  have hf := definable1_isFiniteIn (M := M)
  obtain ⟨f, hm, _, hs⟩ := exists_selector_of_definable ht (powersetIn_mem (bits_mem ha))
    (P := fun t w ↦ ∀ x ∈ labels p, x ∉ d → t = initial p d x →
      Fresh M (K M) (labels p) (promises p) w ∧ EqOn (bits d) w (row p x))
    (by
      unfold Fresh Sound Fits Hits EqOn tests finSubsetsIn initial row line mat labels
        promises bits left right
      zfdef [hf]) (by
      intro t _
      by_cases he : ∃ x ∈ labels p, x ∉ d ∧ t = initial p d x
      case neg =>
        exact ⟨∅, (mem_powersetIn (bits_mem ha)).mpr ⟨empty_mem M, empty_subset _⟩,
          fun x hx hn hi ↦ (he ⟨x, hx, hn, hi⟩).elim⟩
      obtain ⟨x, hx, hn, rfl⟩ := he
      have ho := (ord M).mem h.hd
      obtain ⟨w, hw, hwf, hwx, _⟩ := choose_fresh h.hp hx hd ho
        ((((ord M).mem (sub h.hp hx)).notMem_iff_subset ho).mp hn) (empty_test ha)
      have hw' : EqOn (bits (labels p)) (w ∩ bits (labels p)) w := fun _ hi ↦
        ⟨fun h ↦ (mem_inter.mp h).1, fun h ↦ mem_inter.mpr ⟨h, hi⟩⟩
      refine ⟨w ∩ bits (labels p), (mem_powersetIn (bits_mem ha)).mpr
        ⟨inter_mem hw (bits_mem ha), fun _ hi ↦ (mem_inter.mp hi).2⟩,
        fun y _ _ hy ↦ ⟨⟨?_, ?_⟩, ?_⟩⟩
      · intro j hj
        obtain ⟨n, hn, hv⟩ := hwf.1 _ hj
        exact ⟨n, hn, (hw' _ (pair_mem_bits.mpr ⟨hj, hn⟩)).mpr hv⟩
      · exact fun _ hc ↦ (hwf.2 _ hc).lift (ord M) ha ha (sub h.hp) (sub h.hp)
          (supported h.hp hc) (ord M) (.inr (sub h.hp)) subset_rfl hw'
      refine EqOn.trans ?_ (initial_eq hy)
      exact fun i hi ↦ ⟨fun e ↦ (hwx i hi).mp (mem_inter.mp e).1,
        fun e ↦ mem_inter.mpr ⟨(hwx i hi).mpr e, row_sub h.hp x e⟩⟩)
  refine ⟨f, hm, fun y hy hn ↦ ?_⟩
  have he := h.realized hy
  obtain ⟨x, hx, he'⟩ := (mem_traces hp hd).mp he
  have hxd : x ∉ d := fun e ↦ hn ((h.identify hx hy he'.symm e) ▸ hx)
  obtain ⟨hf, hg⟩ := hs _ he x hx hxd he'
  exact ⟨hf, hg.trans (initial_eq he'.symm)⟩

/-- Fill the columns in p for all rows, using f for the new ones. -/
def Side (p q d f x i : ZFSet.{u}) : Prop :=
  (x ∈ labels p ∧ i ∈ row p x) ∨
  (x ∉ labels p ∧ i ∈ apply f (initial q d x))

theorem side_old (hx : x ∈ labels p) : Side p q d f x i ↔ i ∈ row p x :=
  ⟨fun e ↦ e.elim And.right fun h ↦ (h.1 hx).elim, fun h ↦ .inl ⟨hx, h⟩⟩

theorem side_new (hx : x ∉ labels p) : Side p q d f x i ↔ i ∈ apply f (initial q d x) :=
  ⟨fun e ↦ e.elim (fun h ↦ (hx h.1).elim) And.right, fun h ↦ .inr ⟨hx, h⟩⟩

theorem Match.side (h : Match M p q d) (hf : Select M p q d f)
    (hx : x ∈ labels q) (hi : i ∈ bits d) : Side p q d f x i ↔ i ∈ row q x := by
  by_cases hp : x ∈ labels p
  · exact (side_old hp).trans (h.agree hp hx i hi)
  exact (side_new hp).trans ((hf.2 _ hx hp).2 i hi)

theorem Match.side_eq (h : Match M p q d) (hf : Select M p q d f) (hg : Select M q p d g)
    (hx : x ∈ labels p ∪ labels q) (hi : i ∈ bits (labels p)) (hi' : i ∈ bits (labels q)) :
    Side p q d f x i ↔ Side q p d g x i := by
  have hid : i ∈ bits d := by
    obtain ⟨j, hj, n, hn, rfl⟩ := mem_prod.mp hi
    exact pair_mem_bits.mpr ⟨h.common (mem_inter.mpr ⟨hj, (pair_mem_bits.mp hi').1⟩), hn⟩
  rcases mem_union.mp hx with hx | hx
  · exact (side_old hx).trans (h.symm.side hg hx hid).symm
  exact (h.side hf hx hid).trans (side_old hx).symm

end TopologyByExample.Forcing.CoverRows
