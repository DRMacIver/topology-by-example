/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.IdealChains.Setting
public import TopologyByExample.Forcing.IdealChains.Mirror

/-!
# Correspondence between evaluations of the same names

Two generics suitable for the prefix agree on all bounded tests of the names
of the smaller submodel. In particular the set of points is recognisable from
the order and the first uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees.IdealChains

open TransitiveModel PPointLimit TreePoset


open NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G G' : Set ZFSet.{u}}
  {θ θ' K N C g E F Y T σ : ZFSet.{u}}

private theorem point_iff {V : Set ZFSet.{u}} [TransitiveModel V] {z : ZFSet.{u}} :
    z ∈ points V ↔ ∃ I a, z = ZFSet.pair I a ∧ Component true (idealConds V) I ∧
      a ∈ aleph1In V := by
  constructor
  · intro hz
    obtain ⟨I, hI, a, ha, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ⟨I, a, rfl, mem_goods_iff.mp hI, ha⟩
  · rintro ⟨I, a, rfl, hI, ha⟩
    exact ZFSet.pair_mem_prod.mpr ⟨mem_goods_iff.mpr hI, ha⟩

namespace Setup

variable (h : Setup P C θ θ' K N g) (s : Suits P K N g G) (t : Suits P K N g G')
include h s t

private theorem point (hσ : σ ∈ names P K) :
    val G σ ∈ points (M.extend P s.generic).carrier ↔
    val G' σ ∈ points (M.extend P t.generic).carrier := by
  have hR : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ I a, ρ 0 = ZFSet.pair I a ∧
      Component true (ρ 1) I ∧ a ∈ ρ 2 :=
    (PureDelta0.bex_pair 0 (((pureDelta0_component true).reindex
      (fun | 0 => 1 | _ => 3)).and (.mem 0 4))).of_iff fun _ ↦ Iff.rfl
  have hC : C ∈ names P K := mem_names.mpr ⟨h.small.name_mem, h.name⟩
  have hw := h.small.check_mem (h.small.model.aleph1 h.small.P_mem)
  have hv : (∃ I a, val G σ = ZFSet.pair I a ∧ Component true (val G C) I ∧
      a ∈ val G (check P.one (aleph1In M.carrier))) ↔
      ∃ I a, val G' σ = ZFSet.pair I a ∧ Component true (val G' C) I ∧
        a ∈ val G' (check P.one (aleph1In M.carrier)) :=
    h.small.transfer s.generic t.generic (s.agree t h.dense) hR
      [σ, C, check P.one (aleph1In M.carrier)] (by simp [hσ, hC, hw])
  rw [val_check s.generic.one_mem, val_check t.generic.one_mem,
      h.eq _ s.generic, h.eq _ t.generic] at hv
  rw [point_iff, point_iff, h.aleph1 _ s.generic, h.aleph1 _ t.generic]
  exact hv

/-- The map sending each name's first value to its second value respects all the
information needed in the proof of the lower bound. -/
theorem exists_mirror {E' : ZFSet.{u}}
    (hv : View (names P K) E (genericSubmodel P K G) (val G))
    (hv' : View (names P K) E' (genericSubmodel P K G') (val G')) :
    ∃ f, Mirror (M.extend P s.generic).carrier (M.extend P t.generic).carrier
      (genericSubmodel P K G) (genericSubmodel P K G') f ∧
      ∀ σ ∈ names P K, f (val G σ) = val G' σ := by
  have ha := s.agree t h.dense
  have he {σ τ} (hσ : σ ∈ names P K) (hτ : τ ∈ names P K) :
      val G σ = val G τ ↔ val G' σ = val G' τ :=
    h.small.transfer s.generic t.generic ha (.eq 0 1) [σ, τ] (by simp [hσ, hτ])
  have hex (p : ZFSet.{u}) : ∃ q : ZFSet.{u}, ∀ σ ∈ names P K, p = val G σ → q = val G' σ := by
    by_cases hp : p ∈ genericSubmodel P K G
    · obtain ⟨τ, hτ, rfl⟩ := (hv.image _).mp hp
      exact ⟨_, fun _ hσ ↦ (he hτ hσ).mp⟩
    · exact ⟨∅, fun _ hσ h ↦ (hp ((hv.image _).mpr ⟨_, hσ, h⟩)).elim⟩
  choose f h' using hex
  have hf (σ) (hσ : σ ∈ names P K) := h' _ σ hσ rfl
  have hu := covered_of_model (h.smallModel s) (h.smallOrder s)
  have hu' := covered_of_model (h.smallModel t) (h.smallOrder t)
  refine ⟨f, ⟨hu, hu', ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, hf⟩
  · intro p hp
    obtain ⟨σ, hσ, rfl⟩ := (hv.image _).mp hp
    rw [hf _ hσ]
    exact hv'.maps hσ
  · intro p q hp hq
    obtain ⟨σ, hσ, rfl⟩ := (hv.image _).mp hp
    obtain ⟨τ, hτ, rfl⟩ := (hv.image _).mp hq
    rw [hf _ hσ, hf _ hτ]
    exact (he hσ hτ).mpr
  · intro p q hp hq
    obtain ⟨σ, hσ, rfl⟩ := (hv.image _).mp hp
    obtain ⟨τ, hτ, rfl⟩ := (hv.image _).mp hq
    rw [hf _ hσ, hf _ hτ]
    exact h.small.transfer s.generic t.generic ha (.mem 0 1) [σ, τ] (by simp [hσ, hτ])
  · intro x S hp
    obtain ⟨σ, hσ, rfl⟩ := (hv.image _).mp (hu.unpair hp).1
    obtain ⟨τ, hτ, rfl⟩ := (hv.image _).mp (hu.unpair hp).2
    obtain ⟨ρ, hρ, hp'⟩ := (hv.image _).mp hp
    rw [h' _ _ hρ hp', hf _ hσ, hf _ hτ]
    exact (h.small.transfer s.generic t.generic ha (.isPair 0 1 2)
      [σ, τ, ρ] (by simp [hσ, hτ, hρ])).mp hp'.symm
  · intro p hp
    obtain ⟨σ, hσ, rfl⟩ := (hv.image _).mp hp
    rw [hf _ hσ]
    exact (h.point s t hσ).mpr
  · intro p hp
    obtain ⟨σ, hσ, rfl⟩ := (hv.image _).mp hp
    have hC : C ∈ names P K := mem_names.mpr ⟨h.small.name_mem, h.name⟩
    rw [hf _ hσ, ← h.eq G s.generic, ← h.eq G' t.generic]
    exact (h.small.transfer s.generic t.generic ha (.mem 0 1) [σ, C] (by simp [hσ, hC])).mp
  · intro p q hp hq
    obtain ⟨σ, hσ, rfl⟩ := (hv.image _).mp hp
    obtain ⟨τ, hτ, rfl⟩ := (hv.image _).mp hq
    rw [hf _ hσ, hf _ hτ]
    exact (h.small.transfer s.generic t.generic ha (pureDelta0_condLe 0 1)
      [σ, τ] (by simp [hσ, hτ])).mp

end Setup

end TopologyByExample.Forcing.RandomTrees.IdealChains
