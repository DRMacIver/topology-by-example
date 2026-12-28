/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
public import TopologyByExample.Forcing.Submodels.CountableModel
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Directed ideals of countable sets in a transitive model

Let `X` be a set of a transitive model `V`, and let `I` be an ideal of countable subsets of `X`
which contains the finite sets, such that each countable subfamily of `I` has a bound in `I` modulo
finite sets. A subfamily `Y` is cofinal if every member of `I` is contained in a member of `Y`
modulo a finite set. A set `x` has room in `Y` if the members of `Y` which contain `x` form a
cofinal family.

* `cofinal_of_bound`: a family in a countable elementary submodel `N` is cofinal if one of its
  members contains all members of `I` in `N` modulo finite sets.
* `Room.exists_remove`: if `x` has room in `Y` and `z ∈ I`, then for some finite set `e` every
  subset of `x ∪ (z \ e)` has room in `Y`.
* `room_of_notMem`: if a set `B` in `N` has no member in `N` between `x` and `x ∪ y`, where `y`
  contains all members of `I` in `N` modulo finite sets, then `x` has room outside `B`.
* `Room.finite_bad`: if `x` has room in `Y`, then each member of `I` contains only finitely many
  points `a` for which `x ∪ {a}` has no room in `Y`.

These facts are used for a poset which adds, for all such ideals without uncountable orthogonal sets
at the same time, an uncountable set all of whose countable subsets belong to the ideal. The poset
for one ideal is due to Abraham and Todorčević.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel PPointLimit

/-- All but finitely many elements of `x` belong to `y`. -/
@[expose] def Almost (x y : ZFSet.{u}) : Prop := Set.Finite {a | a ∈ x ∧ a ∉ y}

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X I Y x y z a e K θ N : ZFSet.{u}}

theorem Almost.of_subset (h : x ⊆ y) : Almost x y :=
  Set.finite_empty.subset fun _ ha ↦ (ha.2 (h ha.1)).elim

theorem Almost.trans (h : Almost x y) (h' : Almost y z) : Almost x z :=
  (h.union h').subset fun a ha ↦
    (em (a ∈ y)).elim (fun hy ↦ .inr ⟨hy, ha.2⟩) fun hy ↦ .inl ⟨ha.1, hy⟩

/-- The exceptional set can be taken from the finite subsets of `X` in the model. -/
theorem almost_iff (hX : X ∈ V) (hx : x ⊆ X) :
    Almost x y ↔ ∃ e ∈ finSubsetsIn V X, ∀ a ∈ x, a ∈ y ∨ a ∈ e := by
  constructor
  · intro h
    refine ⟨ZFSet.sep (· ∉ y) x, (mem_finSubsetsIn_iff hX).mpr
      ⟨fun a ha ↦ hx (ZFSet.mem_sep.mp ha).1, h.subset fun a ha ↦ ZFSet.mem_sep.mp ha⟩,
      fun a ha ↦ ?_⟩
    by_cases hy : a ∈ y
    exacts [.inl hy, .inr (ZFSet.mem_sep.mpr ⟨ha, hy⟩)]
  · rintro ⟨e, he, h⟩
    exact ((mem_finSubsetsIn_iff hX).mp he).2.subset fun a ha ↦ (h a ha.1).resolve_left ha.2

/-- An ideal in `V` of countable subsets of `X` which contains the finite sets and is directed
modulo finite sets for countable subfamilies. -/
structure IsDirectedIdeal (V : Set ZFSet.{u}) [TransitiveModel V] (X I : ZFSet.{u}) : Prop where
  base_mem : X ∈ V
  mem : I ∈ V
  subset : ∀ x ∈ I, x ⊆ X
  countable : ∀ x ∈ I, IsCountableIn V x
  finite : ∀ e ∈ finSubsetsIn V X, e ∈ I
  down : ∀ x ∈ I, ∀ y ∈ V, y ⊆ x → y ∈ I
  union : ∀ x ∈ I, ∀ y ∈ I, x ∪ y ∈ I
  directed : ∀ C ∈ V, C ⊆ I → IsCountableIn V C → ∃ y ∈ I, ∀ x ∈ C, Almost x y

/-- Every member of `I` is contained in a member of `Y` modulo a finite set. -/
@[expose] def Cofinal (I Y : ZFSet.{u}) : Prop := ∀ x ∈ I, ∃ y ∈ Y, Almost x y

/-- The members of `Y` which contain `x` form a cofinal family. -/
@[expose] def Room (I Y x : ZFSet.{u}) : Prop := ∀ z ∈ I, ∃ y ∈ Y, x ⊆ y ∧ Almost z y

theorem Cofinal.room_empty (h : Cofinal I Y) : Room I Y ∅ := fun z hz ↦
  let ⟨y, hy, h'⟩ := h z hz
  ⟨y, hy, ZFSet.empty_subset _, h'⟩

theorem Room.cofinal (h : Room I Y x) : Cofinal I Y := fun z hz ↦
  let ⟨y, hy, _, h'⟩ := h z hz
  ⟨y, hy, h'⟩

theorem Room.mono (h : Room I Y x) (hy : y ⊆ x) : Room I Y y := fun z hz ↦
  let ⟨w, hw, h₁, h₂⟩ := h z hz
  ⟨w, hw, fun _ ha ↦ h₁ (hy ha), h₂⟩

namespace IsDirectedIdeal

variable (h : IsDirectedIdeal V X I)
include h

/-- Almost inclusion in a member of the ideal is bounded. -/
private theorem almost_iff' (hx : x ∈ I) :
    Almost x y ↔ ∃ e ∈ finSubsetsIn V X, ∀ a ∈ x, a ∈ y ∨ a ∈ e :=
  almost_iff h.base_mem (h.subset x hx)

/-- Some member of the ideal contains all its members in a given countable submodel modulo finite
sets. -/
theorem exists_bound (hN : Model V θ N) : ∃ y ∈ I, ∀ x ∈ I, x ∈ N → Almost x y := by
  have hc : N ∩ I ∈ V := inter_mem hN.elem.1 h.mem
  obtain ⟨y, hy, hb⟩ := h.directed (N ∩ I) hc (fun x hx ↦ (ZFSet.mem_inter.mp hx).2)
    (hasInjectionIn_trans hc hN.elem.1 omega_mem
      (hasInjectionIn_of_subset hc fun x hx ↦ (ZFSet.mem_inter.mp hx).1) hN.elem.2.1)
  exact ⟨y, hy, fun x hx hxN ↦ hb x (ZFSet.mem_inter.mpr ⟨hxN, hx⟩)⟩

/-- **Reflection.** A family in the submodel is cofinal if each member of the ideal in the submodel
is contained in one of its members modulo a finite set. -/
theorem cofinal_of_forall (hN : Model V θ N) (hI : I ∈ N) (hF : finSubsetsIn V X ∈ N)
    (hY : Y ∈ N) (hb : ∀ x ∈ I, x ∈ N → ∃ y ∈ Y, Almost x y) : Cofinal I Y := by
  by_contra hn
  have hn : ∃ x ∈ I, ∀ y ∈ Y, ¬ Almost x y := by
    unfold Cofinal at hn
    push Not at hn
    exact hn
  obtain ⟨x, hxN, hxI, hx⟩ := hN.witness hI (P := fun x ↦ ∀ y ∈ Y, ¬ Almost x y)
    (R := fun ρ ↦ ¬ ∃ y ∈ ρ 1, ∃ e ∈ ρ 2, ∀ a ∈ ρ 0, a ∈ y ∨ a ∈ e)
    ((PureDelta0.bex 1 (.bex 3 (.ball 2 ((PureDelta0.mem 0 2).or (.mem 0 1))))).not.of_iff
      fun _ ↦ Iff.rfl) [Y, finSubsetsIn V X] (by simp [hY, hF]) (fun x hx ↦ by
        change (¬ ∃ y ∈ Y, ∃ e ∈ finSubsetsIn V X, ∀ a ∈ x, a ∈ y ∨ a ∈ e) ↔ _
        simp only [h.almost_iff' hx, not_exists, not_and]) hn
  obtain ⟨y, hy, hxy⟩ := hb x hxI hxN
  exact hx y hy hxy

/-- A family in the submodel is cofinal if one of its members contains all members of the ideal in
the submodel modulo finite sets. -/
theorem cofinal_of_bound (hN : Model V θ N) (hI : I ∈ N) (hF : finSubsetsIn V X ∈ N) (hY : Y ∈ N)
    (hy : y ∈ Y) (hb : ∀ x ∈ I, x ∈ N → Almost x y) : Cofinal I Y :=
  h.cofinal_of_forall hN hI hF hY fun x hx hxN ↦ ⟨y, hy, hb x hx hxN⟩

/-- **Removing a finite set.** If `x` has room in `Y`, then every subset of `x ∪ (z \ e)` has room
in `Y`, for some finite set `e`. -/
theorem _root_.TopologyByExample.Forcing.RandomTrees.Room.exists_remove (hr : Room I Y x)
    (hY : Y ∈ V) (hx : x ∈ V) (hz : z ∈ I) : ∃ e ∈ finSubsetsIn V X, e ⊆ z ∧
      ∀ w, (∀ a ∈ w, a ∈ x ∨ a ∈ z ∧ a ∉ e) → Room I Y w := by
  have hzV := trans h.mem hz
  have hFV : finSubsetsIn V X ∈ V := finSubsetsIn_mem h.base_mem
  let l : List ZFSet.{u} := [I, Y, x, z, finSubsetsIn V X]
  have hl : ∀ a ∈ l, a ∈ V := by simp [l, h.mem, hY, hx, hzV, hFV]
  obtain ⟨S, hS, -, hSl⟩ := exists_isFiniteIn_of_finite (l.finite_toSet) hl
  obtain ⟨θ, N, hN, hSN⟩ := exists_model hS (isCountableIn_of_finite hS
    (l.finite_toSet.subset fun a ha ↦ (hSl a).mp ha))
  have hlN (a) (ha : a ∈ l) : a ∈ N := hSN ((hSl a).mpr ha)
  obtain ⟨y, hy, hb⟩ := h.exists_bound hN
  obtain ⟨w, hw, hxw, hyw⟩ := hr y hy
  have hzN : z ∈ N := hlN z (by simp [l])
  have hzw : Almost z w := (hb z hz hzN).trans hyw
  have he : ZFSet.sep (· ∉ w) z ∈ N := hN.finite_mem hzN
    (hzw.subset fun a ha ↦ ZFSet.mem_sep.mp ha) fun a ha ↦
      hN.countable_subset hzN (h.countable z hz) (ZFSet.mem_sep.mp ha).1
  set e := ZFSet.sep (· ∉ w) z with hedef
  have hez : e ⊆ z := fun a ha ↦ (ZFSet.mem_sep.mp ha).1
  let Y' := ZFSet.sep (fun y ↦ x ⊆ y ∧ ∀ a ∈ z, a ∈ y ∨ a ∈ e) Y
  have hY' : Y' ∈ N := hN.sep (hlN Y (by simp [l])) (R := fun ρ ↦
    ρ 1 ⊆ ρ 0 ∧ ∀ a ∈ ρ 2, a ∈ ρ 0 ∨ a ∈ ρ 3)
      (((PureDelta0.subset 1 0).and (.ball 2 ((PureDelta0.mem 0 1).or (.mem 0 4)))).of_iff
        fun _ ↦ Iff.rfl) [x, z, e] (by simp [hzN, he, hlN x (by simp [l])]) fun _ _ ↦ Iff.rfl
  have hc : Cofinal I Y' := h.cofinal_of_bound hN (hlN I (by simp [l])) (hlN _ (by simp [l])) hY'
    (ZFSet.mem_sep.mpr ⟨hw, hxw, fun a ha ↦ or_iff_not_imp_left.mpr fun h ↦
      ZFSet.mem_sep.mpr ⟨ha, h⟩⟩) fun v hv hvN ↦ (hb v hv hvN).trans hyw
  refine ⟨e, (mem_finSubsetsIn_iff h.base_mem).mpr ⟨fun a ha ↦ h.subset z hz (hez ha),
    hzw.subset fun a ha ↦ ZFSet.mem_sep.mp ha⟩, hez, fun v hv t ht ↦ ?_⟩
  obtain ⟨y', hy', hty⟩ := hc t ht
  obtain ⟨hy', hxy, hzy⟩ := ZFSet.mem_sep.mp hy'
  exact ⟨y', hy', fun a ha ↦ (hv a ha).elim (fun h ↦ hxy h) fun h ↦
    (hzy a h.1).resolve_right h.2, hty⟩

/-- **Adding a point.** If `x` has room in `Y`, then the set of the points `a` for which `x ∪ {a}`
has no room in `Y` is orthogonal to the ideal. -/
theorem _root_.TopologyByExample.Forcing.RandomTrees.Room.finite_bad (hr : Room I Y x) (hY : Y ∈ V)
    (hx : x ∈ V) (hz : z ∈ I) : Set.Finite {a | a ∈ z ∧ ¬ Room I Y (insert a x)} := by
  obtain ⟨e, he, -, h'⟩ := hr.exists_remove h hY hx hz
  refine ((mem_finSubsetsIn_iff h.base_mem).mp he).2.subset fun a ha ↦ ?_
  by_contra hae
  refine ha.2 (h' _ fun b hb ↦ ?_)
  rcases ZFSet.mem_insert_iff.mp hb with rfl | hb
  exacts [.inr ⟨ha.1, hae⟩, .inl hb]

/-- **The new promise.** Let `N` be a countable submodel, let `y` contain all members of the ideal
in `N` modulo finite sets, and let `x` and the set `B` belong to `N`. If `B` has no member in `N`
between `x` and `x ∪ y`, then `x` has room in the family of the members of the ideal which contain
`x` and are not in `B`. -/
theorem room_of_notMem {B : ZFSet.{u}} (hN : Model V θ N) (hI : I ∈ N)
    (hF : finSubsetsIn V X ∈ N) (hB : B ∈ N) (hx : x ∈ N) (hxI : x ∈ I)
    (hb : ∀ z ∈ I, z ∈ N → Almost z y)
    (hn : ∀ z ∈ I, z ∈ N → x ⊆ z → z ⊆ x ∪ y → z ∉ B) :
    Room I (ZFSet.sep (fun z ↦ x ⊆ z ∧ z ∉ B) I) x := by
  have hY : ZFSet.sep (fun z ↦ x ⊆ z ∧ z ∉ B) I ∈ N := hN.sep hI
    (R := fun ρ ↦ ρ 1 ⊆ ρ 0 ∧ ρ 0 ∉ ρ 2) ((PureDelta0.subset 1 0).and (PureDelta0.mem 0 2).not)
      [x, B] (by simp [hx, hB]) fun _ _ ↦ Iff.rfl
  have hc := h.cofinal_of_forall hN hI hF hY fun a ha haN ↦ by
    -- The part of `a` in `y` belongs to the submodel, since the rest is finite.
    have hs := hN.countable_subset haN (h.countable a ha)
    have he : ZFSet.sep (· ∉ y) a ∈ N := hN.finite_mem haN
      ((hb a ha haN).subset fun b hb ↦ ZFSet.mem_sep.mp hb) fun b hb ↦ hs (ZFSet.mem_sep.mp hb).1
    let c := ZFSet.sep (· ∉ ZFSet.sep (· ∉ y) a) a
    have hc : c ∈ N := hN.sep haN (PureDelta0.mem 0 1).not [_] (List.forall_mem_singleton.mpr he)
      fun _ _ ↦ Iff.rfl
    have hcy : ∀ b, b ∈ c ↔ b ∈ a ∧ b ∈ y := fun b ↦ by
      simp only [c, ZFSet.mem_sep, not_and, not_not]
      exact ⟨fun h ↦ ⟨h.1, h.2 h.1⟩, fun h ↦ ⟨h.1, fun _ ↦ h.2⟩⟩
    have hu : x ∪ c ∈ N := by
      have hp : ({x, c} : ZFSet.{u}) ∈ N := hN.finite_mem hx
        ((Set.toFinite {x, c}).subset fun b hb ↦ by simpa using hb) fun b hb ↦ by
          rcases ZFSet.mem_pair.mp hb with rfl | rfl
          exacts [hx, hc]
      exact hN.sUnion_mem hp
    have huI : x ∪ c ∈ I := h.union x hxI c (h.down a ha c (hN.trans hc) fun b hb ↦
      ((hcy b).mp hb).1)
    have hxu : x ⊆ x ∪ c := fun b hb ↦ ZFSet.mem_union.mpr (.inl hb)
    refine ⟨x ∪ c, ZFSet.mem_sep.mpr ⟨huI, hxu, hn _ huI hu hxu fun b hb ↦ ?_⟩,
      (hb a ha haN).subset fun b hb ↦ ⟨hb.1, fun hy ↦ hb.2 (ZFSet.mem_union.mpr
        (.inr ((hcy b).mpr ⟨hb.1, hy⟩)))⟩⟩
    exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hb).imp_right fun h ↦ ((hcy b).mp h).2)
  intro z hz
  obtain ⟨w, hw, hzw⟩ := hc z hz
  exact ⟨w, hw, (ZFSet.mem_sep.mp hw).2.1, hzw⟩

end IsDirectedIdeal

end TopologyByExample.Forcing.RandomTrees
