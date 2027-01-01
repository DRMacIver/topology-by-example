/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ForestSystems.Graft

/-!
# Limits and thin parts of systems of nodes

A sequence of stronger and stronger systems, of which each agrees with the one before on
sufficiently many levels, has a limit if the norms tend to infinity and all elements are taken care
of. Some of the nodes of a system can be omitted if the remaining norms still tend to infinity.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

variable {T R L q q' E E' a a' b x y : ZFSet.{u}} {p : ℕ → ZFSet.{u}} {i j k l m n : ℕ}

/-- A fusion sequence of systems. -/
structure IsFusionSeq (T R : ZFSet.{u}) (p : ℕ → ZFSet.{u}) : Prop where
  sys : ∀ i, IsSys T R (p i)
  agree : ∀ i, ∀ j ≤ i + 1, ∀ E a, Nd (p (i + 1)) j E a ↔ Nd (p i) j E a
  below : ∀ i, Below (p (i + 1)) (p i)
  norm : ∀ n, ∃ i, ∀ j ≥ i, ∀ E a, Nd (p j) j E a → Norm T R (p (j + 1)) n j E a
  full : ∀ i x, InDom (p i) x → ∃ l, ∀ E a, Nd (p l) l E a → x ∈ E

/-- The system `L` has the level `j` of `p j` for each `j`. -/
structure IsLimitSys (p : ℕ → ZFSet.{u}) (L : ZFSet.{u}) : Prop where
  shape : ∀ z ∈ L, ∃ j E a, z = ZFSet.pair (zfNat j) (ZFSet.pair E a)
  nd : ∀ {j E a}, Nd L j E a ↔ Nd (p j) j E a

/-- The norms of the limit. -/
theorem IsLimitSys.norm (hL : IsLimitSys p L) (hn : Norm T R (p (j + 1)) n j E a) :
    Norm T R L n j E a := fun Y hY hc ↦ by
  obtain ⟨E', a', h', ha⟩ := hn Y hY hc
  exact ⟨E', a', hL.nd.mpr h', ha⟩

namespace IsFusionSeq

variable (h : IsFusionSeq T R p)

include h

theorem below_of_le (hij : i ≤ j) : Below (p j) (p i) := by
  induction j, hij using Nat.le_induction with
  | base => exact .refl
  | succ j _ ih => exact (h.below j).trans ih

theorem nd_iff (hij : j ≤ i) : Nd (p i) j E a ↔ Nd (p j) j E a := by
  induction i, hij using Nat.le_induction with
  | base => rfl
  | succ i hi ih => exact (h.agree i j (by omega) E a).trans ih

variable (hL : IsLimitSys p L)

include hL

theorem nd_limit (hij : j ≤ i) : Nd L j E a ↔ Nd (p i) j E a := hL.nd.trans (h.nd_iff hij).symm

/-- The elements which occur in the limit. -/
theorem inDom_limit : InDom L x ↔ ∃ i, InDom (p i) x := by
  refine ⟨fun ⟨j, E, a, hn, hx⟩ ↦ ⟨j, j, E, a, hL.nd.mp hn, hx⟩, fun ⟨i, hi⟩ ↦ ?_⟩
  obtain ⟨l, hl⟩ := h.full i x hi
  obtain ⟨E, a, hn⟩ := (h.sys l).exists_nd l
  exact ⟨l, E, a, hL.nd.mpr hn, hl E a hn⟩

/-- **Limits.** The limit of a fusion sequence is a system of nodes. -/
theorem isSys_limit : IsSys T R L where
  shape := hL.shape
  sub hn := (h.sys _).sub (hL.nd.mp hn)
  fin hn := (h.sys _).fin (hL.nd.mp hn)
  mem hn := (h.sys _).mem (hL.nd.mp hn)
  anti hn := (h.sys _).anti (hL.nd.mp hn)
  root := by
    simp only [hL.nd]
    exact (h.sys 0).root
  level j := by
    simp only [hL.nd]
    exact (h.sys j).level j
  pred {j E' a'} hn := by
    simp only [h.nd_limit hL (Nat.le_succ j)]
    exact (h.sys _).pred (hL.nd.mp hn)
  sep hn hn' := (h.sys _).sep (hL.nd.mp hn) (hL.nd.mp hn')
  norm n := by
    obtain ⟨i, hi⟩ := h.norm n
    exact ⟨i, fun j hj E a hn ↦ hL.norm (hi j hj E a (hL.nd.mp hn))⟩
  succ {j E a} hn := hL.norm ((h.sys (j + 1)).succ ((h.nd_limit hL j.le_succ).mp hn))
  full {x} hx := by
    obtain ⟨i, hi⟩ := (h.inDom_limit hL).mp hx
    obtain ⟨l, hl⟩ := h.full i x hi
    exact ⟨l, fun {E a} hn ↦ hl E a (hL.nd.mp hn)⟩
  down {x y} hx hy hxy := by
    obtain ⟨i, hi⟩ := (h.inDom_limit hL).mp hx
    exact (h.inDom_limit hL).mpr ⟨i, (h.sys i).down hi hy hxy⟩

/-- The limit is stronger than all members of the sequence. -/
theorem below_limit (i : ℕ) : Below L (p i) := by
  refine ⟨fun x hx ↦ (h.inDom_limit hL).mpr ⟨i, hx⟩, fun j E a hn ↦ ?_⟩
  exact (h.below_of_le (le_max_left i j)).2 j E a ((h.nd_limit hL (le_max_right i j)).mp hn)

end IsFusionSeq

/-- The system `q'` consists of the nodes of `q` with the property `P`, and the norms tend to
infinity. -/
structure IsThinned (T R q : ZFSet.{u}) (P : ℕ → ZFSet.{u} → ZFSet.{u} → Prop) (q' : ZFSet.{u}) :
    Prop where
  shape : ∀ z ∈ q', ∃ j E a, z = ZFSet.pair (zfNat j) (ZFSet.pair E a)
  nd : ∀ {j E a}, Nd q' j E a ↔ Nd q j E a ∧ P j E a
  root : ∀ E a, Nd q 0 E a → P 0 E a
  pred : ∀ j E a E' a', Nd q j E a → Nd q (j + 1) E' a' →
    Above E a E' a' → P (j + 1) E' a' → P j E a
  norm : ∀ n, ∃ i, ∀ j ≥ i, ∀ E a, Nd q j E a → P j E a → Norm T R q' n j E a
  succ : ∀ j E a, Nd q j E a → P j E a → Norm T R q' 0 j E a

namespace IsThinned

variable {P : ℕ → ZFSet.{u} → ZFSet.{u} → Prop} (hq : IsSys T R q) (h : IsThinned T R q P q')

include hq h

/-- All levels of the thin part have nodes. -/
theorem exists_nd (j : ℕ) : ∃ E a, Nd q' j E a := by
  induction j with
  | zero =>
    obtain ⟨E, a, hn, -⟩ := hq.root
    exact ⟨E, a, h.nd.mpr ⟨hn, h.root E a hn⟩⟩
  | succ j ih =>
    obtain ⟨E, a, hn⟩ := ih
    obtain ⟨hn, hP⟩ := h.nd.mp hn
    obtain ⟨E', a', hn, -⟩ := h.succ j E a hn hP ∅ (fun _ h ↦ h.elim) (by simp)
    exact ⟨E', a', hn⟩

theorem inDom_iff : InDom q' x ↔ InDom q x := by
  refine ⟨fun ⟨j, E, a, hn, hx⟩ ↦ ⟨j, E, a, (h.nd.mp hn).1, hx⟩, fun hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := hq.full hx
  obtain ⟨E, a, hn⟩ := h.exists_nd hq i
  exact hn.inDom (hi (h.nd.mp hn).1)

/-- **Thin parts** are systems of nodes. -/
theorem isSys : IsSys T R q' where
  shape := h.shape
  sub hn := hq.sub (h.nd.mp hn).1
  fin hn := hq.fin (h.nd.mp hn).1
  mem hn := hq.mem (h.nd.mp hn).1
  anti hn := hq.anti (h.nd.mp hn).1
  root := by
    obtain ⟨E, a, hn, hu⟩ := hq.root
    exact ⟨E, a, h.nd.mpr ⟨hn, h.root E a hn⟩, fun E' a' hn' ↦ hu E' a' (h.nd.mp hn').1⟩
  level j := (hq.level j).subset fun _ ⟨E, a, he, hn⟩ ↦ ⟨E, a, he, (h.nd.mp hn).1⟩
  pred {j E' a'} hn := by
    obtain ⟨hn, hP⟩ := h.nd.mp hn
    obtain ⟨E, a, hn', ha⟩ := hq.pred hn
    exact ⟨E, a, h.nd.mpr ⟨hn', h.pred j E a E' a' hn' hn ha hP⟩, ha⟩
  sep hn hn' := hq.sep (h.nd.mp hn).1 (h.nd.mp hn').1
  norm n := by
    obtain ⟨i, hi⟩ := h.norm n
    exact ⟨i, fun j hj E a hn ↦ hi j hj E a (h.nd.mp hn).1 (h.nd.mp hn).2⟩
  succ {j E a} hn := h.succ j E a (h.nd.mp hn).1 (h.nd.mp hn).2
  full {x} hx := by
    obtain ⟨i, hi⟩ := hq.full ((h.inDom_iff hq).mp hx)
    exact ⟨i, fun hn ↦ hi (h.nd.mp hn).1⟩
  down hx hy hxy := (h.inDom_iff hq).mpr (hq.down ((h.inDom_iff hq).mp hx) hy hxy)

/-- The thin part is stronger. -/
theorem below : Below q' q :=
  ⟨fun _ hx ↦ (h.inDom_iff hq).mpr hx, fun j E a hn ↦ ⟨j, E, a, (h.nd.mp hn).1, .self⟩⟩

end IsThinned

end TopologyByExample.Forcing.CompactLSpaces
