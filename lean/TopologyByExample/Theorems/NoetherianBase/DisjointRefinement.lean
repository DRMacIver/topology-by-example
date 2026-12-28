/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.Density
public import TopologyByExample.Theorems.SparseTwin083

/-!
# Maximal disjoint refinements determine regular open sets

A maximal disjoint subfamily of a π-base witnesses every region. Consequently
one can encode a regular open subset by a single disjoint family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

variable {X : Type} [TopologicalSpace X] {U : Set X} {D : Set (Set X)}

/-- Every regular open region below `U` meets a member of `M`. -/
def MeetsRegions (U : Set X) (M : Set (Set X)) : Prop :=
  ∀ W, Region W → W ⊆ U → ∃ A ∈ M, (W ∩ A).Nonempty

theorem HasPiBase.disjoint (hd : HasPiBase U D) :
    ∃ M ⊆ D, M.PairwiseDisjoint id ∧ MeetsRegions U M := by
  obtain ⟨M, hm, hp, hx⟩ := exists_maximal_disjoint_subfamily D
  refine ⟨M, hm, hp, fun W hw hs ↦ ?_⟩
  obtain ⟨A, ha, ht⟩ := hd.2 _ hw hs
  by_contra! hn
  have hn' (B) (hb : B ∈ M) : Disjoint A B := by
    apply disjoint_left.mpr
    intro x hxa hxb
    have he : (W ∩ B).Nonempty := ⟨x, ht hxa, hxb⟩
    exact he.ne_empty (hn B hb)
  exact disjoint_left.mp (hn' A (hx A ha hn')) (hd.1 A ha).1.2.choose_spec
    (hd.1 A ha).1.2.choose_spec

variable [RegularSpace X]

theorem MeetsRegions.eq_of_trace {M : Set (Set X)} (h : MeetsRegions U M) {A B : Set X}
    (ha : A ∈ RO U) (hb : B ∈ RO U)
    (ht : ∀ W ∈ M, A ∩ W = B ∩ W) : A = B := by
  have step {A B : Set X} (ha : A ∈ RO U) (hb : B ∈ RO U)
      (ht : ∀ W ∈ M, A ∩ W = B ∩ W) : A ⊆ B := by
    by_contra hn
    obtain ⟨V, hv, hs, hd⟩ := difference_region ha.1.isOpen hb.1 hn
    obtain ⟨W, hw, x, hx, hy⟩ := h V hv (hs.trans ha.2)
    have hx' : x ∈ A ∩ W := ⟨hs hx, hy⟩
    rw [ht W hw] at hx'
    exact disjoint_left.mp hd hx hx'.1
  exact (step ha hb ht).antisymm (step hb ha (fun W hw ↦ (ht W hw).symm))

theorem HasPiBase.encode (hd : HasPiBase U D) :
    ∃ F : RO U → Set (Set X), Injective F ∧
      ∀ A, F A ⊆ D ∧ Packs U (F A) := by
  have step (A : RO U) : ∃ M ⊆ D, M.PairwiseDisjoint id ∧ MeetsRegions A M ∧
      ∀ V ∈ M, V ⊆ A.val := by
    let D' := {V ∈ D | V ⊆ A.val}
    have he : HasPiBase A.val D' := by
      refine ⟨fun W hw ↦ ⟨(hd.1 W hw.1).1, hw.2⟩, fun W hw hs ↦ ?_⟩
      obtain ⟨V, hv, hv'⟩ := hd.2 W hw (hs.trans A.property.2)
      exact ⟨V, ⟨hv, hv'.trans hs⟩, hv'⟩
    obtain ⟨M, hm, hp, hM⟩ := he.disjoint
    exact ⟨M, fun _ hv ↦ (hm hv).1, hp, hM, fun _ hv ↦ (hm hv).2⟩
  choose F hf hp hm hs using step
  have le {A B} (h : F A = F B) : A.val ⊆ B.val := by
    by_contra hn
    obtain ⟨V, hv, hl, ht⟩ :=
      difference_region A.property.1.isOpen B.property.1 hn
    obtain ⟨W, hw, x, hx, hy⟩ := hm A V hv hl
    exact disjoint_left.mp ht hx (hs B W (h ▸ hw) hy)
  refine ⟨F, fun _ _ h ↦ Subtype.ext ((le h).antisymm (le h.symm)), fun A ↦
    ⟨hf A, Subtype.val, fun V ↦ hd.1 V (hf A V.property), ?_⟩⟩
  exact fun i j h ↦ hp A i.property j.property (Subtype.val_injective.ne h)

end TopologyByExample.NoetherianBase
