/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Basic
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Poset.Inclusion

/-!
# Selecting club points and forbidding intervals

Use finite sets of pairs of countable ordinals. The diagonal selects club points.
A pair `(i,b)` with `i < b` forbids selections in `(i,b]`, while a pair `(e,k)`
with `k < e` commits to covering the marks numbered at least `k` at height `e`.
The intervals can overlap. This allows a finite part of a commitment to be
enforced by adding just those intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree.Club

open TransitiveModel

/-- At a ready height the ancestors in the given set are unbounded. -/
def Ready (T S e : ZFSet.{u}) : Prop :=
  e ∈ S ∧ ∀ i ∈ e, ∃ a ∈ e, a ∈ S ∧ i ∈ a ∧ apply T a ⊆ apply T e

/-- A pair considered on its own. The set `S` consists of limit heights. -/
def Admits (T S x y : ZFSet.{u}) : Prop :=
  (x = y → x ∈ S → Ready T S x) ∧ (y ∈ x → y ∈ ZFSet.omega ∧ Ready T S x)

/-- A selection `d` respects both kinds of restrictions. -/
def Permits (T S x y d : ZFSet.{u}) : Prop :=
  (x ∈ y → x ∈ d → y ∈ d) ∧
    (y ∈ x → ∀ i ∈ x, ∀ n ∈ ZFSet.omega, n ∉ y → Mark T x i n → i ∈ d →
      ∃ a ∈ x, a ∈ S ∧ i ∈ a ∧ apply T a ⊆ apply T x ∧ a ∈ d)

/-- Every pair is admissible and respects all the selections. -/
def Valid (κ T S p : ZFSet.{u}) : Prop :=
  ∀ x ∈ κ, ∀ y ∈ κ, ZFSet.pair x y ∈ p → Admits T S x y ∧
    ∀ d ∈ κ, ZFSet.pair d d ∈ p → Permits T S x y d

/-- A finite condition, with both coordinates bounded by `κ`. -/
structure Cond (κ T S p : ZFSet.{u}) : Prop where
  sub : p ⊆ ZFSet.prod κ κ
  fin : {x | x ∈ p}.Finite
  good : Valid κ T S p

variable {κ T S p q x y d : ZFSet.{u}}

theorem Cond.coords (hp : Cond κ T S p) (h : ZFSet.pair x y ∈ p) : x ∈ κ ∧ y ∈ κ :=
  ZFSet.pair_mem_prod.mp (hp.sub h)

theorem Cond.admits (hp : Cond κ T S p) (h : ZFSet.pair x y ∈ p) : Admits T S x y :=
  (hp.good x (hp.coords h).1 y (hp.coords h).2 h).1

theorem Cond.permits (hp : Cond κ T S p) (h : ZFSet.pair x y ∈ p) (hd : ZFSet.pair d d ∈ p) :
    Permits T S x y d :=
  (hp.good x (hp.coords h).1 y (hp.coords h).2 h).2 d (hp.coords hd).1 hd

theorem empty : Cond κ T S ∅ :=
  ⟨ZFSet.empty_subset _, Set.finite_empty.subset fun z hz ↦ (ZFSet.notMem_empty z hz).elim,
    fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

theorem Cond.mono (hp : Cond κ T S p) (h : q ⊆ p) : Cond κ T S q :=
  ⟨h.trans hp.sub, hp.fin.subset fun _ hx ↦ h hx, fun _ _ _ _ hxy ↦
    ⟨hp.admits (h hxy), fun _ _ hdd ↦ hp.permits (h hxy) (h hdd)⟩⟩

/-- The restrictions specified by `p` respect all selections of `q`. -/
def Allows (T S p q : ZFSet.{u}) : Prop :=
  ∀ ⦃x y d⦄, ZFSet.pair x y ∈ p → ZFSet.pair d d ∈ q → Permits T S x y d

theorem Cond.union (hp : Cond κ T S p) (hq : Cond κ T S q) (h : Allows T S p q)
    (h' : Allows T S q p) : Cond κ T S (p ∪ q) := by
  refine ⟨fun _ hz ↦ (ZFSet.mem_union.mp hz).elim (hp.sub ·) (hq.sub ·),
    (hp.fin.union hq.fin).subset fun _ hz ↦ ZFSet.mem_union.mp hz, ?_⟩
  intro x _ y _ hxy
  rcases ZFSet.mem_union.mp hxy with hx | hx
  · exact ⟨hp.admits hx, fun _ _ hd ↦ (ZFSet.mem_union.mp hd).elim (hp.permits hx) (h hx)⟩
  · exact ⟨hq.admits hx, fun _ _ hd ↦ (ZFSet.mem_union.mp hd).elim (h' hx) (hq.permits hx)⟩

theorem permits_diag : Permits T S d d x :=
  ⟨fun h ↦ (ZFSet.mem_irrefl d h).elim, fun h ↦ (ZFSet.mem_irrefl d h).elim⟩

theorem Cond.hit (hp : Cond κ T S p) (hd : d ∈ κ) (ha : d ∈ S → Ready T S d)
    (h : ∀ ⦃x y⦄, ZFSet.pair x y ∈ p → Permits T S x y d) :
    Cond κ T S (insert (ZFSet.pair d d) p) := by
  refine ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun he ↦
    he ▸ ZFSet.pair_mem_prod.mpr ⟨hd, hd⟩) (hp.sub ·),
    (hp.fin.insert _).subset fun _ hz ↦ ZFSet.mem_insert_iff.mp hz, ?_⟩
  intro x _ y _ hxy
  rcases ZFSet.mem_insert_iff.mp hxy with he | hz
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨⟨fun _ ↦ ha, fun h' ↦ (ZFSet.mem_irrefl _ h').elim⟩, fun _ _ _ ↦ permits_diag⟩
  · refine ⟨hp.admits hz, fun _ _ hv ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hv with he | hv
    · exact (ZFSet.pair_inj.mp he).1.symm ▸ h hz
    · exact hp.permits hz hv

theorem Cond.add (hp : Cond κ T S p) (hx : x ∈ κ) (hy : y ∈ κ) (hne : x ≠ y)
    (ha : Admits T S x y) (h : ∀ ⦃d⦄, ZFSet.pair d d ∈ p → Permits T S x y d) :
    Cond κ T S (insert (ZFSet.pair x y) p) := by
  have he {d : ZFSet.{u}} (hd : ZFSet.pair d d ∈ insert (ZFSet.pair x y) p) :
      ZFSet.pair d d ∈ p := by
    rcases ZFSet.mem_insert_iff.mp hd with he | hd
    · exact (hne ((ZFSet.pair_inj.mp he).1.symm.trans (ZFSet.pair_inj.mp he).2)).elim
    exact hd
  refine ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun e ↦
    e ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩) (hp.sub ·),
    (hp.fin.insert _).subset fun _ hz ↦ ZFSet.mem_insert_iff.mp hz, ?_⟩
  intro a _ b _ hab
  rcases ZFSet.mem_insert_iff.mp hab with e | hz
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨ha, fun _ _ hd ↦ h (he hd)⟩
  · exact ⟨hp.admits hz, fun _ _ hd ↦ hp.permits hz (he hd)⟩

end TopologyByExample.Forcing.MarkedTree.Club
