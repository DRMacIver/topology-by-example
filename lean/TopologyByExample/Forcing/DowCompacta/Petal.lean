/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.ColourOrder
public import TopologyByExample.Forcing.DowCompacta.Tight

/-!
# Positive and negative coordinates of a colour condition

A root lists pairs consisting of a first coordinate and a colour which
occur in every condition under consideration. Outside the root, only
the first coordinates of a condition matter for detecting avoidance of
all the rows mentioned in another condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel FSFrame

/-- The condition places the first point of the tag in the rectangle of its colour. -/
def Own (d p a : ZFSet.{u}) : Prop :=
  ∃ x ∈ d, ∃ y ∈ d, ∃ n ∈ ZFSet.omega, a = ZFSet.pair x n ∧ mark x y n ∈ p

/-- All tags in the root are present. -/
def Fixed (d R p : ZFSet.{u}) : Prop := ∀ a ∈ R, Own d p a

/-- The tags still available to enlarge the root. -/
def extra (d R p : ZFSet.{u}) : Set ZFSet.{u} := {a | Own d p a ∧ a ∉ R}

/-- First coordinates of the remaining positive tags. -/
def petal (d R p : ZFSet.{u}) := ZFSet.sep (fun x ↦
  ∃ y ∈ d, ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∉ R ∧ mark x y n ∈ p) d

/-- All second coordinates, without regard to colour. -/
def indices (d p : ZFSet.{u}) := ZFSet.sep (fun y ↦
  ∃ x ∈ d, ∃ n ∈ ZFSet.omega, mark x y n ∈ p) d

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d H p q R : ZFSet.{u}}

theorem colour_finite {hd : d ∈ V} {hH : H ∈ V} (hp : p ∈ (colourOrder hd hH).P) :
    {m | m ∈ p}.Finite :=
  finite_of_mem_finSubsetsIn (triples_mem hd) ((mem_colour hd hH).mp hp).1

theorem extra_subset : extra d R p ⊆
    (fun a ↦ ZFSet.pair (pairFst (pairFst a)) (pairSnd a)) '' {m | m ∈ p} := by
  rintro a ⟨⟨x, -, y, -, n, -, rfl, hp⟩, -⟩
  exact ⟨_, hp, by simp only [mark, pairFst_pair, pairSnd_pair]⟩

theorem extra_finite (d R : ZFSet.{u}) (hp : {t | t ∈ p}.Finite) : (extra d R p).Finite :=
  (hp.image _).subset extra_subset

theorem petal_mem (hd : d ∈ V) (R : ZFSet.{u}) (hp : {t | t ∈ p}.Finite) :
    petal d R p ∈ finSubsetsIn V d := by
  refine mem_finSubsetsIn_of_finite hd ((hp.image (fun t ↦ pairFst (pairFst t))).subset ?_)
    ZFSet.sep_subset
  intro x hx
  obtain ⟨-, y, -, n, -, -, hm⟩ := ZFSet.mem_sep.mp hx
  exact ⟨_, hm, by simp only [mark, pairFst_pair]⟩

theorem indices_mem (hd : d ∈ V) (hp : {t | t ∈ p}.Finite) :
    indices d p ∈ finSubsetsIn V d := by
  refine mem_finSubsetsIn_of_finite hd ((hp.image (fun t ↦ pairSnd (pairFst t))).subset ?_)
    ZFSet.sep_subset
  intro y hy
  obtain ⟨-, x, -, n, -, hm⟩ := ZFSet.mem_sep.mp hy
  exact ⟨_, hm, by simp only [mark, pairFst_pair, pairSnd_pair]⟩

theorem Fixed.avoids (hr : Fixed d R q) (hs : Safe d H q)
    (h : ∀ t ∈ petal d R p, ¬ Hit H (indices d q) t)
    {x y a b n : ZFSet.{u}} (hx : x ∈ d) (hy : y ∈ d) (ha : a ∈ d) (hb : b ∈ d)
    (hn : n ∈ ZFSet.omega) (hp : mark x y n ∈ p) (hq : mark a b n ∈ q) :
    ZFSet.pair b x ∉ H := by
  by_cases hm : ZFSet.pair x n ∈ R
  · obtain ⟨i, -, j, hj, k, -, he, hu⟩ := hr _ hm
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hs _ hx _ hj _ ha _ hb _ hn hu hq
  exact fun hbx ↦ h x (ZFSet.mem_sep.mpr ⟨hx, y, hy, n, hn, hm, hp⟩)
    ⟨b, ZFSet.mem_sep.mpr ⟨hb, a, ha, n, hn, hq⟩, hbx⟩

/-- Disjointness in both directions gives a common extension by union. -/
theorem union_of_avoids {hd : d ∈ V} {hH : H ∈ V}
    (hp : p ∈ (colourOrder hd hH).P) (hq : q ∈ (colourOrder hd hH).P)
    (hrp : Fixed d R p) (hrq : Fixed d R q)
    (hpq : ∀ t ∈ petal d R p, ¬ Hit H (indices d q) t)
    (hqp : ∀ t ∈ petal d R q, ¬ Hit H (indices d p) t) :
    p ∪ q ∈ (colourOrder hd hH).P ∧ (colourOrder hd hH).Le (p ∪ q) p ∧
      (colourOrder hd hH).Le (p ∪ q) q := by
  obtain ⟨hpf, hps⟩ := (mem_colour hd hH).mp hp
  obtain ⟨hqf, hqs⟩ := (mem_colour hd hH).mp hq
  have hu : p ∪ q ∈ (colourOrder hd hH).P := by
    refine (mem_colour hd hH).mpr ⟨union_mem_finSubsetsIn (triples_mem hd) hpf hqf, ?_⟩
    intro x hx y hy a ha b hb n hn h₁ h₂
    rcases ZFSet.mem_union.mp h₁ with h₁ | h₁ <;> rcases ZFSet.mem_union.mp h₂ with h₂ | h₂
    · exact hps _ hx _ hy _ ha _ hb _ hn h₁ h₂
    · exact hrq.avoids hqs hpq hx hy ha hb hn h₁ h₂
    · exact hrp.avoids hps hqp hx hy ha hb hn h₁ h₂
    exact hqs _ hx _ hy _ ha _ hb _ hn h₁ h₂
  exact ⟨hu, (colour_le hd hH).mpr ⟨hu, hp, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
    (colour_le hd hH).mpr ⟨hu, hq, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

/-- Two conditions avoiding each other's indices are compatible. -/
theorem compat_of_avoids {hd : d ∈ V} {hH : H ∈ V}
    (hp : p ∈ (colourOrder hd hH).P) (hq : q ∈ (colourOrder hd hH).P)
    (hrp : Fixed d R p) (hrq : Fixed d R q)
    (hpq : ∀ t ∈ petal d R p, ¬ Hit H (indices d q) t)
    (hqp : ∀ t ∈ petal d R q, ¬ Hit H (indices d p) t) :
    (colourOrder hd hH).Compat p q :=
  ⟨_, union_of_avoids hp hq hrp hrq hpq hqp⟩

end TopologyByExample.Forcing.DowCompacta
