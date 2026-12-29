/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Club.Shape
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Finite supports and bounds for marked positions

A finite set of coordinates below a limit ordinal has a strict upper bound there.
In an injection at height `e`, the mark of any position below `d < e` has value
at most the value at `d`. In particular only finitely many such positions occur.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MarkedTree.Club

open TransitiveModel

variable {κ T S p x y d e i n : ZFSet.{u}}

theorem omega_subset (hd : IsLimitOrdinal d) : ZFSet.omega ⊆ d := by
  intro n hn
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  induction n with
  | zero => exact empty_mem_of_isOrdinal hd.1 hd.2.1
  | succ n ih => exact hd.2.2 _ (ih (zfNat_mem_omega _))

theorem bound {s : Set ZFSet.{u}} (hd : IsLimitOrdinal d) (hs : s.Finite)
    (h : ∀ x ∈ s, x ∈ d) : ∃ y ∈ d, ∀ x ∈ s, x ∈ y := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨_, omega_subset hd ZFSet.omega_zero, fun _ hx ↦ hx.elim⟩
  | @insert a s _ _ ih =>
    obtain ⟨b, hb, hs⟩ := ih fun _ hx ↦ h _ (.inr hx)
    have ha := h a (.inl rfl)
    rcases (hd.1.mem ha).mem_trichotomous (hd.1.mem hb) with h' | rfl | h'
    · exact ⟨_, hb, fun x hx ↦ hx.elim (· ▸ h') (hs x)⟩
    · exact ⟨_, hd.2.2 _ ha, fun _ hx ↦ ZFSet.mem_insert_iff.mpr (hx.imp_right (hs _))⟩
    · refine ⟨_, hd.2.2 _ ha, fun x hx ↦ ZFSet.mem_insert_iff.mpr (hx.imp_right ?_)⟩
      exact fun hx ↦ (hd.1.mem ha).isTransitive _ h' (hs x hx)

theorem finite_sides (hp : {z | z ∈ p}.Finite) :
    {x | x ∈ dom p ∨ x ∈ ran p}.Finite := by
  refine (finite_dom hp).union (finite_of_relation hp (fun z a ↦ ∃ b, z = ZFSet.pair b a) ?_ ?_)
  · rintro _ _ _ _ ⟨_, rfl⟩ ⟨_, he⟩
    exact (ZFSet.pair_inj.mp he).2
  intro a ha
  obtain ⟨b, hb⟩ := mem_ran.mp ha
  exact ⟨_, hb, b, rfl⟩

theorem bound_pairs (hd : IsLimitOrdinal d) (hp : {z | z ∈ p}.Finite)
    (hs : p ⊆ ZFSet.prod d d) : ∃ b ∈ d, p ⊆ ZFSet.prod b b := by
  have h : ∀ x ∈ {x | x ∈ dom p ∨ x ∈ ran p}, x ∈ d := by
    rintro x (hx | hx)
    · obtain ⟨y, hy⟩ := mem_dom.mp hx
      exact (ZFSet.pair_mem_prod.mp (hs hy)).1
    · obtain ⟨y, hy⟩ := mem_ran.mp hx
      exact (ZFSet.pair_mem_prod.mp (hs hy)).2
  obtain ⟨b, hb, ha⟩ := bound hd (finite_sides hp) h
  refine ⟨b, hb, fun z hz ↦ ?_⟩
  obtain ⟨x, -, y, -, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
  exact ZFSet.pair_mem_prod.mpr
    ⟨ha _ (.inl (mem_dom.mpr ⟨_, hz⟩)), ha _ (.inr (mem_ran.mpr ⟨_, hz⟩))⟩

theorem permits_higher (hd : ZFSet.IsOrdinal d) (hx : x ∈ d) (hy : y ∈ d)
    (ha : Admits T S x y) : Permits T S x y d := by
  refine ⟨fun _ _ ↦ hy, fun h i hi _ _ _ _ _ ↦ ?_⟩
  obtain ⟨a, hax, has, hia, he⟩ := (ha.2 h).2.2 i hi
  exact ⟨a, hax, has, hia, he, hd.isTransitive _ hx hax⟩

theorem permits_of_support (hp : Cond κ T S p) (hd : ZFSet.IsOrdinal d)
    (hs : p ⊆ ZFSet.prod d d) (h : ZFSet.pair x y ∈ p) : Permits T S x y d := by
  obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.mp (hs h)
  exact permits_higher hd hx hy (hp.admits h)

theorem mark_bound (ht : Labels κ T) (he : e ∈ κ) (hd : d ∈ e)
    (hn : n ∈ ZFSet.omega) (hm : Mark T e i n) (hi : i ∈ d) :
    n ∈ apply (apply T e) d := by
  have hf := ht.2.2 e he
  have hv := pair_apply_mem_of_isFunc hf.1 hd
  have ha := (ZFSet.pair_mem_prod.mp (hf.1.1 hv)).2
  rcases (isOrdinal_omega.mem hn).mem_trichotomous (isOrdinal_omega.mem ha) with h | h | h
  · exact h
  · exact (ZFSet.mem_irrefl d (hf.eq_of_pair_mem (h ▸ hm.1) hv ▸ hi)).elim
  · exact (ZFSet.mem_asymm hi (hm.2 d hd _ h hv)).elim

end TopologyByExample.Forcing.MarkedTree.Club
