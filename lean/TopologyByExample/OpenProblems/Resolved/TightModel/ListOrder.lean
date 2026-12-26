/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Deck

/-!
# The order on finite lists of labels

The implication between the insertion tests is transitive. The
compatibility condition on single entries is also transitive.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Deck

variable (D : Deck V) {x y z l a b e f i j k p q r w u v α β δ γ : ZFSet.{u}}

/-- Every list strengthens itself. -/
theorem strong_refl (p : ZFSet.{u}) : D.Strong p p :=
  ⟨fun x hx ↦ ⟨x, hx, rfl⟩, fun _ _ _ _ _ i hi h h' ↦ ⟨i, hi, fun _ h ↦ h, h, h'⟩,
    fun _ _ h ↦ h⟩

/-- The tracking condition composes by first moving the centre and the
reading label to the middle list. -/
theorem tracks_trans (hp : D.Tracks p q) (hk : D.Keeps q r) (hq : D.Tracks q r) :
    D.Tracks p r := by
  intro a ha e he hae i hi hie hn
  obtain ⟨b, hb, hab⟩ := hk a ha
  obtain ⟨f, hf, hef⟩ := hk e he
  obtain ⟨j, hj, hij, hjf, hn'⟩ := hp b hb f hf
    (by rwa [D.ht_eq hef, D.ht_eq hab]) i hi (by rwa [D.ht_eq hef])
    (by unfold Pass at *; rwa [hab, hef])
  obtain ⟨k, hkr, hjk, hk', hn''⟩ := hq a ha e he hae j hj (by rwa [← D.ht_eq hef])
    (by unfold Pass at *; rwa [← hab, ← hef])
  exact ⟨k, hkr, fun _ h ↦ hjk (hij h), hk', hn''⟩

/-- Transitivity before restricting to the finite lists. -/
theorem strong_trans (hp : D.Strong p q) (hq : D.Strong q r) : D.Strong p r := by
  refine ⟨?_, D.tracks_trans hp.2.1 hq.1 hq.2.1, fun x hx hr ↦ hq.2.2 x hx (hp.2.2 x hx hr)⟩
  intro x hx
  obtain ⟨y, hy, h⟩ := hq.1 x hx
  obtain ⟨z, hz, h'⟩ := hp.1 y hy
  exact ⟨z, hz, h'.trans h⟩

/-- The order relation as a set. -/
def order := ZFSet.sep (fun z ↦ ∃ p ∈ D.lists, ∃ q ∈ D.lists,
  z = ZFSet.pair p q ∧ D.Strong p q) (ZFSet.prod D.lists D.lists)

/-- Graph of function evaluation, including the union convention
away from single-valued inputs. -/
theorem def_apply : Definable3 V (fun y a b ↦ y = apply a b) := by
  have h : DefinablePred V (fun ρ ↦ ∀ w ∈ V, w ∈ ρ 0 ↔
      ∃ z ∈ V, ZFSet.pair (ρ 2) z ∈ ρ 1 ∧ w ∈ z) := by zfdef
  refine h.of_iff fun ρ hv ↦ ?_
  have he (w : ZFSet.{u}) : (∃ z ∈ V, ZFSet.pair (ρ 2) z ∈ ρ 1 ∧ w ∈ z) ↔
      w ∈ apply (ρ 1) (ρ 2) := by
    simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep]
    exact ⟨fun ⟨z, _, hp, hw⟩ ↦ ⟨z, ⟨mem_ran.mpr ⟨_, hp⟩, hp⟩, hw⟩,
      fun ⟨z, ⟨hz, hp⟩, hw⟩ ↦ ⟨z, trans (ran_mem (hv 1)) hz, hp, hw⟩⟩
  constructor
  · intro hh
    exact ZFSet.ext fun w ↦ ⟨fun hw ↦ (he w).mp ((hh _ (trans (hv 0) hw)).mp hw),
      fun hw ↦ (hh _ (trans (apply_mem (hv 1) (hv 2)) hw)).mpr ((he w).mpr hw)⟩
  · intro hh w _
    rw [he w, hh]

/-- The relation uses only ground tables. -/
theorem definable_strong : Definable2 V D.Strong := by
  have hc := D.pairs
  have hl := D.labels
  have hh := D.levels
  have hw := D.tests
  have hx := D.entries
  unfold Strong Keeps Tracks Fits Link Pass ht label
  zfdef [def_apply (V := V)]
  all_goals exact fun _ ha _ hb ↦ apply_mem ha hb

/-- The order belongs to the model. -/
theorem order_mem : D.order ∈ V := by
  have hp := D.lists_mem
  exact sep_mem_of_definable (by zfdef [D.definable_strong]) (prod_mem hp hp)

/-- The entrywise forcing order. -/
theorem mem_order : ZFSet.pair p q ∈ D.order ↔ p ∈ D.lists ∧ q ∈ D.lists ∧ D.Strong p q := by
  constructor
  · intro h
    obtain ⟨-, x, hx, y, hy, he, hs⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hx, hy, hs⟩
  · rintro ⟨hp, hq, hs⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩, p, hp, q, hq, rfl, hs⟩

/-- The forcing of finite lists with insertion tests. -/
def poset : ForcingPoset V where
  P := D.lists
  le := D.order
  one := ∅
  P_mem := D.lists_mem
  le_mem := D.order_mem
  one_mem := empty_mem _
  one_mem_P := D.nil_mem
  le_subset := fun _ h ↦ (ZFSet.mem_sep.mp h).1
  le_refl := fun p h ↦ D.mem_order.mpr ⟨h, h, D.strong_refl p⟩
  le_trans := by
    intro p q r hp hq
    obtain ⟨h, -, h₁⟩ := D.mem_order.mp hp
    obtain ⟨-, h', h₂⟩ := D.mem_order.mp hq
    exact D.mem_order.mpr ⟨h, h', D.strong_trans h₁ h₂⟩
  le_one := fun _ h ↦ D.mem_order.mpr ⟨h, D.nil_mem, fun _ he ↦ (ZFSet.notMem_empty _ he).elim,
    fun _ he ↦ (ZFSet.notMem_empty _ he).elim, fun _ _ _ _ he ↦ (ZFSet.notMem_empty _ he).elim⟩

/-- Read the forcing order. -/
theorem le_iff : D.poset.Le p q ↔ p ∈ D.lists ∧ q ∈ D.lists ∧ D.Strong p q := D.mem_order

/-- A stronger condition can use different copies but every entry is
compatible with every retained entry. -/
theorem fits_of_le (h : D.poset.Le p q) (hx : x ∈ p) : D.Fits x q :=
  (D.le_iff.mp h).2.2.2.2 x (D.entry (D.le_iff.mp h).1 hx) (D.fits (D.le_iff.mp h).1 hx)

end Deck

end TopologyByExample.Forcing.LevelSelection
