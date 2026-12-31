/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PaddedMartin.Dominating
public import TopologyByExample.Forcing.RandomSouslin.StrongLimit
import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Hechler iteration at a cardinal closed under countable powers

For a cardinal κ at least ω₂ with κ^ω = κ, take κ as the length of the iteration and
as the set of labels for each iterand. The chain condition bounds the number of reals
at each stage by κ. König's theorem makes every countable support bounded in κ.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SingularLuzin

open TransitiveModel

/-- Ground model size assumptions on the length of the iteration. -/
structure Length (V : Set ZFSet.{u}) [TransitiveModel V] (κ : ZFSet.{u}) : Prop where
  mem : κ ∈ V
  card : IsCardinalIn V κ
  big : aleph2In V ⊆ κ
  power : HasInjectionIn V (funsIn V ZFSet.omega κ) κ

namespace Length

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ : ZFSet.{u}} (h : Length V κ)

include h

theorem infinite : ZFSet.omega ⊆ κ := (omega_subset_alephNatIn 2).trans h.big

theorem limit : IsLimitOrdinal κ := isLimitOrdinal_of_isCardinalIn h.mem h.card h.infinite

/-- A countable subset of the length omits a final segment. -/
theorem bounded (K : ZFSet.{u}) (hK : K ∈ V) (hi : HasInjectionIn V K ZFSet.omega)
    (hs : K ⊆ κ) : ∃ γ ∈ κ, K ⊆ γ := by
  by_contra hn
  have hc : ∀ x ∈ κ, ∃ y ∈ K, x ∈ y := by
    intro x hx
    by_contra hno
    refine hn ⟨_, h.limit.2.2 x hx, fun y hy ↦ ?_⟩
    rcases (h.card.1.mem (hs hy)).mem_trichotomous (h.card.1.mem hx) with hlt | he | hgt
    · exact ZFSet.mem_insert_of_mem _ hlt
    · exact ZFSet.mem_insert_iff.mpr (.inl he)
    exact (hno ⟨y, hy, hgt⟩).elim
  obtain ⟨k, hk, -⟩ := hc _ (h.infinite ZFSet.omega_zero)
  obtain ⟨t, ht, hf, he⟩ := hasSurjectionIn_of_hasInjectionIn hK omega_mem hk hi
  have hu : IsShortUnionIn V ZFSet.omega κ t := by
    refine ⟨isFunction_of_isFunc hf, dom_eq_of_isFunc hf, fun x hx ↦ ?_, fun i y hiy ↦ ?_⟩
    · obtain ⟨y, hy, hxy⟩ := hc x hx
      obtain ⟨i, hi, hiy⟩ := he y hy
      exact ⟨i, hi, y, hiy, hxy⟩
    · have hy := hs (ZFSet.pair_mem_prod.mp (hf.1 hiy)).2
      exact ⟨h.card.1.isTransitive y hy, h.card.2 y hy⟩
  exact hu.not_hasInjectionIn_funsIn omega_mem h.mem ht h.power

/-- Use κ for both the length and the width. -/
def frame : FSFrame V :=
  .allPreorders (W := κ) (L := κ) h.mem h.mem h.card.1 (h.infinite ZFSet.omega_zero)

instance : h.frame.AllPreorders := ⟨id⟩

omit h

variable {M : CTM.{u}} (d : Length M.carrier κ)

/-- The continuum bound works at intermediate stages and at the end. -/
theorem reals {book : ZFSet.{u}} {hb : book ∈ M.carrier}
    {hf : ZFSet.IsFunc κ d.frame.names book} {α : ZFSet.{u}} {ha : α ∈ insert κ κ}
    (hc : HasCCC M.carrier (d.frame.poset book hb hf α ha))
    {G} (hg : IsGeneric (d.frame.poset book hb hf α ha) G) :
    HasInjectionIn (M.extend _ hg).carrier (powersetIn (M.extend _ hg).carrier ZFSet.omega) κ :=
  ch_ccc_powerset_omega_bound M _ hc d.mem d.infinite d.power
    (hasInjectionIn_finPartialFunsIn (d.frame.stage_mem ha) d.mem d.mem d.card d.infinite
      (hasInjectionIn_of_subset (d.frame.stage_mem ha) (d.frame.stage_subset ha))
      (hasInjectionIn_refl d.mem)) hg

/-- A finite support iteration of Hechler forcing along κ. -/
theorem iteration :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hf : ZFSet.IsFunc κ d.frame.names book),
      d.frame.IsHechlerBook hb hf :=
  d.frame.exists_hechler_book d.infinite
    (hasInjectionIn_card_prod_self d.mem d.card d.infinite)
    fun _ _ _ _ _ hc _ hg ↦ d.reals hc hg

end Length

end TopologyByExample.Forcing.SingularLuzin
