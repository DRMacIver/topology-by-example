/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.StageNames

/-!
# Reading small names in a book

At stage `β`, a bookkeeping function supplies a set of pairs `(p, z)`.
The elements `z` of a ground set `X` for which some such `p` is in the
generic filter form the interpretation of this entry. This is a name
even when the entry contains irrelevant pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Iterand.StageNames

open TransitiveModel PartitionForcing

/-- The name given by pairs of conditions and ground elements. -/
noncomputable def read (X c p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ q ∈ p, ∃ z ∈ X,
    t = ZFSet.pair (check ∅ z) q ∧ ZFSet.pair q z ∈ c) (ZFSet.prod (checkN X) p)

variable {M : CTM.{u}} {X b c o : ZFSet.{u}} {P : ForcingPoset M.carrier}
  {G : Set ZFSet.{u}}

theorem isName_read (ho : P.one = ∅) : IsName P.P (read X c P.P) := by
  rw [isName_iff]
  intro t ht
  obtain ⟨-, q, hq, z, _, rfl, -⟩ := ZFSet.mem_sep.mp ht
  exact ⟨_, q, rfl, hq, isName_check (ho ▸ P.one_mem_P) z⟩

theorem mem_val_read (ho : P.one = ∅) (hG : IsGeneric P G) {z : ZFSet.{u}} (hz : z ∈ X) :
    z ∈ val G (read X c P.P) ↔ ∃ q ∈ G, ZFSet.pair q z ∈ c := by
  rw [mem_val]
  constructor
  · rintro ⟨τ, q, ht, hq, rfl⟩
    obtain ⟨-, p, _, y, _, he, h⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [val_check (ho ▸ hG.one_mem)]
    exact ⟨q, hq, h⟩
  · rintro ⟨q, hq, h⟩
    have hp := hG.subset hq
    exact ⟨_, q, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨mem_checkN.mpr ⟨_, hz, rfl⟩, hp⟩, q, hp, z, hz, rfl, h⟩,
      hq, val_check (ho ▸ hG.one_mem) z⟩

/-- A fixed ordinal and a family of subsets of `ω` indexed by that ordinal,
read from the book `b`. -/
noncomputable def family (ho : o ∈ M.carrier) (hb : b ∈ M.carrier) : StageNames M where
  code β p _ := envCons (check ∅ o)
    (fun _ ↦ read (ZFSet.prod o ZFSet.omega) (entry b β) p)
  terms := by
    refine .cons (.const (check_mem (empty_mem _) ho)) fun _ ↦ ?_
    have hX := prod_mem ho omega_mem
    have hc := checkN_mem hX
    have h0 := empty_mem M.carrier
    have hd : DefTerm M.carrier fun ρ ↦ entry b (ρ 3) :=
      .app1 (definable_entry hb) (fun _ ↦ entry_mem hb) (.var 3)
    unfold read
    zfdef [hd]
  names β _ P h := envCons_mem (M := {x | IsName P.P x})
    (isName_check (h ▸ P.one_mem_P) _) fun _ ↦ isName_read h

theorem value_family (ho : o ∈ M.carrier) (hb : b ∈ M.carrier) (β : ZFSet.{u}) (ht : P.one = ∅)
    (hG : IsGeneric P G) :
    (family ho hb).value β P G 0 = o := val_check (ht ▸ hG.one_mem) _

theorem mem_family (ho : o ∈ M.carrier) (hb : b ∈ M.carrier) (β : ZFSet.{u}) (ht : P.one = ∅)
    (hG : IsGeneric P G) {z : ZFSet.{u}} (hz : z ∈ ZFSet.prod o ZFSet.omega) :
    z ∈ (family ho hb).value β P G 1 ↔ ∃ q ∈ G, ZFSet.pair q z ∈ entry b β :=
  mem_val_read ht hG hz

end TopologyByExample.Forcing.Iterand.StageNames
