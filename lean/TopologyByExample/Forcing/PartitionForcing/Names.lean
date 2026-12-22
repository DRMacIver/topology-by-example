/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Test
public import TopologyByExample.Forcing.Miller.Stage
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.LaverModel

/-!
# Names for the forcing at a stage

The forcing at a stage belongs to the family which is decoded, by the generic filter of the
earlier stages, from a set given by the bookkeeping. We define names for its conditions and its
order in a uniform way.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The value of the bookkeeping function `b` at `β`. -/
def entry (b β : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ y ∈ ran b, ZFSet.pair β y ∈ b ∧ z ∈ y) (ZFSet.sUnion (ran b))

/-- The values of a bookkeeping function of the model belong to the model. -/
theorem entry_mem {b β : ZFSet.{u}} (hb : b ∈ M) (hβ : β ∈ M) : entry b β ∈ M := by
  have hr := ran_mem hb
  exact sep_mem_of_definable (by zfdef) (sUnion_mem hr)

/-- Membership in the value of the bookkeeping function at `β`. -/
theorem mem_entry {b β z : ZFSet.{u}} : z ∈ entry b β ↔ ∃ y, ZFSet.pair β y ∈ b ∧ z ∈ y := by
  refine ZFSet.mem_sep.trans ⟨fun ⟨_, y, _, h⟩ ↦ ⟨y, h⟩, fun ⟨y, h, hz⟩ ↦ ?_⟩
  have hy := mem_ran.mpr ⟨β, h⟩
  exact ⟨ZFSet.mem_sUnion.mpr ⟨y, hy, hz⟩, y, hy, h, hz⟩

/-- The entry at `β` is the value of the bookkeeping function there. -/
theorem entry_eq {b β y : ZFSet.{u}} (hb : IsFunction b) (h : ZFSet.pair β y ∈ b) :
    entry b β = y :=
  ZFSet.ext fun _ ↦ mem_entry.trans ⟨fun ⟨_, h', hz⟩ ↦ hb.2 _ _ _ h' h ▸ hz, fun hz ↦ ⟨y, h, hz⟩⟩

/-- The value of a bookkeeping function is definable from the index. -/
theorem definable_entry {b : ZFSet.{u}} (hb : b ∈ M) : Definable2 M fun y β ↦ y = entry b β := by
  have hr := ran_mem hb
  have h : Definable2 M fun y β ↦ ∀ z ∈ M, z ∈ y ↔ ∃ x ∈ ran b, ZFSet.pair β x ∈ b ∧ z ∈ x := by
    zfdef
  refine h.of_iff fun ρ hρ ↦ ⟨fun h ↦ ZFSet.ext fun z ↦ ?_, fun h z _ ↦ ?_⟩
  · rw [mem_entry]
    constructor
    · intro hz
      obtain ⟨x, -, hx⟩ := (h z (trans (hρ 0) hz)).mp hz
      exact ⟨x, hx⟩
    · rintro ⟨x, hx, hz⟩
      have hx' := mem_ran.mpr ⟨_, hx⟩
      exact (h z (trans (trans hr hx') hz)).mpr ⟨x, hx', hx, hz⟩
  · rw [h, mem_entry]
    exact ⟨fun ⟨x, hx, hz⟩ ↦ ⟨x, mem_ran.mpr ⟨_, hx⟩, hx, hz⟩, fun ⟨x, _, hx⟩ ↦ ⟨x, hx⟩⟩

/-- The canonical name of the generic filter is definable from the set of conditions. -/
theorem definable_gDot : Definable2 M fun y P ↦ y = gDot P ∅ := by
  have hck : Definable2 M fun y x ↦ y = check ∅ x :=
    ((definable2_check (M := M) (empty_mem M)).reindex (fun | 0 => 1 | _ => 0)).of_iff
      fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ M, check ∅ x ∈ M := fun _ ↦ check_mem (empty_mem M)
  have h : Definable2 M fun y P ↦ (∀ z ∈ y, ∃ p ∈ P, z = ZFSet.pair (check ∅ p) p) ∧
      ∀ p ∈ P, ZFSet.pair (check ∅ p) p ∈ y := by zfdef [hck, hcm]
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h₁, h₂⟩ ↦ ZFSet.ext fun z ↦ ?_, fun h ↦ ?_⟩
  · rw [mem_gDot]
    exact ⟨h₁ z, fun ⟨p, hp, h⟩ ↦ h ▸ h₂ p hp⟩
  · rw [h]
    exact ⟨fun z hz ↦ mem_gDot.mp hz, fun p hp ↦ mem_gDot.mpr ⟨p, hp, rfl⟩⟩

/-- The names used in the formula. -/
def names (I P c σ τ : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => σ
  | 1 => τ
  | 9 => check ∅ c
  | 10 => gDot P ∅
  | i => check ∅ (constants I i)

/-- The condition `p` forces that `σ` is below `τ` in the forcing for the family coded by `c`. -/
def ForcesLe (M : Set ZFSet.{u}) [TransitiveModel M] (P le c p σ τ : ZFSet.{u}) : Prop :=
  UniformForces M P le pure_orderOn.{u}.exists_formula.choose p (names (aleph1In M) P c σ τ)

/-- The positions of the names among the variables. -/
private def place (σ τ : ℕ) : ℕ → ℕ
  | 0 => σ + 10
  | 1 => τ + 10
  | 2 => 6
  | 3 => 5
  | 4 => 4
  | 5 => 3
  | 6 => 2
  | 7 => 1
  | 9 => 8
  | 10 => 7
  | _ => 0

/-- The forcing relation for the order of the iterands is definable. -/
theorem definable_forcesLe {b : ZFSet.{u}} (hb : b ∈ M) (β P le p σ τ : ℕ) :
    DefinablePred M (fun ρ ↦ ForcesLe M (ρ P) (ρ le) (entry b (ρ β)) (ρ p) (ρ σ) (ρ τ)) := by
  have he := empty_mem M
  have hck := definable2_check (M := M) he
  have hC (i : ℕ) : check ∅ (constants (aleph1In M) i) ∈ M :=
    check_mem he (constants_mem aleph1In_mem i)
  have h := DefinablePred.uniformForces (M := M) pure_orderOn.{u}.exists_formula.choose
    (P + 10) (le + 10) (p + 10) (place σ τ)
  have h' := (((((((h.spec (hC 8)).spec (hC 7)).spec (hC 6)).spec (hC 5)).spec (hC 4)).spec
    (hC 3)).spec (hC 2))
  refine (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
    ((((definable_gDot (M := M)).reindex (fun | 0 => 0 | _ => P + 3))).and
      ((hck.reindex (fun | 0 => 2 | _ => 1)).and
        (((definable_entry hb).reindex (fun | 0 => 2 | _ => β + 3)).and h')))))).of_iff
      fun ρ hρ ↦ ?_
  have key (g d : ZFSet.{u}) (hg : g = gDot (ρ P) ∅) (hd : d = check ∅ (entry b (ρ β))) :
      (envCons (check ∅ (constants (aleph1In M) 8)) <| envCons (check ∅ (constants (aleph1In M) 7))
        <| envCons (check ∅ (constants (aleph1In M) 6)) <| envCons (check ∅
          (constants (aleph1In M) 5)) <| envCons (check ∅ (constants (aleph1In M) 4)) <|
          envCons (check ∅ (constants (aleph1In M) 3)) <| envCons (check ∅
          (constants (aleph1In M) 2)) <| envCons g <| envCons d <| envCons (entry b (ρ β)) ρ) ∘
        place σ τ =
        names (aleph1In M) (ρ P) (entry b (ρ β)) (ρ σ) (ρ τ) := by
    subst hg hd
    funext i
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ <;> rfl
  constructor
  · rintro ⟨c, -, d, -, g, -, hg, hd, hc, h⟩
    have hc' : c = entry b (ρ β) := hc
    subst hc'
    unfold ForcesLe
    rw [← key g d hg hd]
    exact h
  · intro h
    refine ⟨_, entry_mem hb (hρ β), _, check_mem he (entry_mem hb (hρ β)), gDot (ρ P) ∅, ?_, rfl,
      rfl, rfl, ?_⟩
    · have hck' : Definable2 M fun y x ↦ y = check ∅ x :=
        (hck.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
      have hcm : ∀ x ∈ M, check ∅ x ∈ M := fun _ ↦ check_mem he
      obtain ⟨A, hA, hAi⟩ := replacement_of_definable
        (P := fun p y ↦ y = ZFSet.pair (check ∅ p) p) (by zfdef [hck', hcm]) (hρ P)
        (fun p hp ↦ ⟨_, ⟨pair_mem (hcm p (trans (hρ P) hp)) (trans (hρ P) hp), rfl⟩,
          fun y hy ↦ hy.2⟩)
      convert hA using 1
      ext z
      rw [mem_gDot, hAi]
      constructor
      · rintro ⟨p, hp, rfl⟩
        exact ⟨pair_mem (hcm p (trans (hρ P) hp)) (trans (hρ P) hp), p, hp, rfl⟩
      · exact fun ⟨_, p, hp, h⟩ ↦ ⟨p, hp, h⟩
    · unfold ForcesLe at h
      rw [← key _ _ rfl rfl] at h
      exact h

end TopologyByExample.Forcing.PartitionForcing
