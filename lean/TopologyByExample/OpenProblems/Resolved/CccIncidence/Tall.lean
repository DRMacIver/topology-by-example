/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Ideal
public import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Adding a positive point to a tall coordinate

The density argument for the simultaneous ideal forcing in §2 of
*Gently killing S-spaces* uses a tail of the successful rows. A point
is banned if every sufficiently late successful row forbids it. For
a tall coordinate this can happen only on a bounded set of points.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A common strict upper bound for two countable ordinals. -/
theorem higher {α β : ZFSet.{u}} (ha : α ∈ aleph1In V) (hb : β ∈ aleph1In V) :
    ∃ γ ∈ aleph1In V, α ∈ γ ∧ β ∈ γ := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem ha)
      (isOrdinal_aleph1In.mem hb) with h | rfl | h
  · exact ⟨_, isLimitOrdinal_aleph1In.2.2 _ hb, ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert _ _⟩
  · exact ⟨_, isLimitOrdinal_aleph1In.2.2 _ ha, ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
  exact ⟨_, isLimitOrdinal_aleph1In.2.2 _ ha, ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ h⟩

namespace Ladder

variable (T : Ladder V) {i j x y a b t u v α β γ δ e f p q z r : ZFSet.{u}}

/-- Every unbounded set has infinite intersection with some term on the coordinate. -/
def Tall (i : ZFSet.{u}) : Prop :=
  ∀ B ∈ V, B ⊆ aleph1In V → (∀ γ ∈ aleph1In V, ∃ x ∈ B, γ ∈ x) →
    ∃ δ ∈ aleph1In V, ∀ e ∈ b3FinSubsetsIn V (aleph1In V), ∃ x ∈ B, T.Has i δ x ∧ x ∉ e

/-- A promise bars a new point above a given stage. -/
def Bar (p i f a x α : ZFSet.{u}) : Prop :=
  ∀ β ∈ aleph1In V, α ∈ β → ∀ z ∈ T.scheme.sets,
    ZFSet.pair β z ∈ f → Avoid a p z → ZFSet.pair i x ∈ z

/-- An individual promise eventually allows the addition of any sufficiently high point. -/
theorem bars_bounded (hi : i ∈ T.I) (hT : T.Tall i) (hp : p ∈ V)
    (ht : T.scheme.Test (T.scheme.promise u f a) p) :
    ∃ γ ∈ aleph1In V, ∀ x ∈ aleph1In V, γ ∈ x → ∀ α ∈ aleph1In V, ¬ T.Bar p i f a x α := by
  obtain ⟨hu, hf, ha, hl, live⟩ := T.scheme.promise_iff.mp ht
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hdef : Definable2 V (T.Bar p i f a) := by
    have hi' := trans T.labels hi
    have hf' := trans T.scheme.lists_mem hf
    have ha' := trans T.scheme.sets_mem ha
    have hs := T.scheme.sets_mem
    unfold Bar Avoid
    zfdef
  let B := ZFSet.sep (fun x ↦ ∃ α ∈ aleph1In V, T.Bar p i f a x α) (aleph1In V)
  have hb : B ∈ V := sep_mem_of_definable (by zfdef [hdef]) ho
  by_contra! hn
  have hun : ∀ γ ∈ aleph1In V, ∃ x ∈ B, γ ∈ x := by
    intro γ hγ
    obtain ⟨x, hx, hgt, α, hα, h⟩ := hn γ hγ
    exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, α, hα, h⟩, hgt⟩
  obtain ⟨δ, hd, hbig⟩ := hT B hb ZFSet.sep_subset hun
  have hv := trans ho hd
  have hbc := isCountableIn_of_subset (inter_mem hb hv) hv (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
    (isCountableIn_of_mem_aleph1In hd)
  obtain ⟨η, hη, he⟩ := exists_countable_bound (inter_mem hb hv) hbc hdef
    fun _ h ↦ (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp h).1).2
  obtain ⟨γ, hg, h₁, h₂⟩ := higher hd hη
  obtain ⟨β, hβ, hγβ, z, -, hzf, hav⟩ := live γ hg
  obtain ⟨c, hc, rfl⟩ := T.of_rule (hl _ hzf)
  have hδβ := (isOrdinal_aleph1In.mem hβ).isTransitive.mem_trans h₁ hγβ
  obtain ⟨e, hfe, hsub⟩ := T.loss hu hd hβ hδβ hc
  obtain ⟨x, hx, hxd, hxe⟩ := hbig e (fin_mono hv ho (isOrdinal_aleph1In.isTransitive _ hd) hfe)
  have hxo := (ZFSet.mem_sep.mp hx).1
  obtain ⟨α, hα, hbar⟩ := he x (ZFSet.mem_inter.mpr ⟨hx, T.below _ hi _ hd _ hxo hxd⟩)
  have hαβ := (isOrdinal_aleph1In.mem hβ).isTransitive.mem_trans
    ((isOrdinal_aleph1In.mem hg).isTransitive.mem_trans hα h₂) hγβ
  have hr := hsub (hbar β hβ hαβ _ (T.rule hu hβ hc).1 hzf hav)
  exact (T.mem_ban.mp hr).2.2.2.elim hxe (fun h ↦ h hxd)

/-- Every promise among the entries of a condition eventually allows the new point. -/
theorem all_bars_bounded (hi : i ∈ T.I) (hT : T.Tall i) (hp : p ∈ T.poset.P)
    (hα : α ∈ aleph1In V) :
    ∃ x ∈ aleph1In V, α ∈ x ∧ ∀ u f a, T.scheme.promise u f a ∈ p →
      ∀ β ∈ aleph1In V, ¬ T.Bar p i f a x β := by
  let R (t γ : ZFSet.{u}) := ∀ u ∈ T.supports, ∀ f ∈ T.scheme.lists, ∀ a ∈ T.scheme.sets,
    t = T.scheme.promise u f a → ∀ x ∈ aleph1In V, γ ∈ x → ∀ β ∈ aleph1In V, ¬ T.Bar p i f a x β
  obtain ⟨hv, -, hc, ht⟩ := T.scheme.system.mem_conds.mp hp
  have hd : Definable2 V R := by
    have hu := T.supports_mem
    have hf := T.scheme.lists_mem
    have hs := T.scheme.sets_mem
    have hx := T.scheme.points
    have htag := T.scheme.data
    have hi' := trans T.labels hi
    have ho : aleph1In V ∈ V := aleph1In_mem
    unfold R Bar Scheme.promise Avoid
    zfdef
  obtain ⟨η, hη, he⟩ := exists_countable_bound hv hc hd fun t htp ↦ by
    have h := ht t htp
    rcases show T.scheme.Test t p from h with ⟨hx, -⟩ | ⟨u, _, f, _, a, _, rfl, _⟩
    · exact ⟨_, omega_mem_aleph1In, fun _ _ _ _ _ _ he ↦
        (T.scheme.promise_not_point (he ▸ hx)).elim⟩
    obtain ⟨γ, hγ, hg⟩ := T.bars_bounded hi hT hv h
    refine ⟨γ, hγ, fun u' _ f' _ a' _ he ↦ ?_⟩
    obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact hg
  obtain ⟨x, hx, h₁, h₂⟩ := higher hα hη
  refine ⟨x, hx, h₁, fun u f a hm ↦ ?_⟩
  obtain ⟨γ, hg, h⟩ := he _ hm
  obtain ⟨hu, hf, ha, -⟩ := T.scheme.promise_iff.mp (ht _ hm)
  exact h u hu f hf a ha rfl x hx ((isOrdinal_aleph1In.mem hx).isTransitive.mem_trans hg h₂)

end Ladder

end TopologyByExample.Forcing.ENS
