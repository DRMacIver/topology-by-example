/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Free
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A threshold array in the ground model

At level `n` record an ordered pair when some condition below `p`
forces it into the relation and has at least a fraction `1 / (8 * 2^n)`
of its measure. The extra factor of two covers the loss in passing
from an event to a condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel MeasureTheory

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {m : MeasureRep.{u, v} M.carrier P}
  {p E T : ZFSet.{u}}

local notation "W" => aleph1In M.carrier

/-- A slot is forbidden if a condition of the specified relative
measure forces the corresponding pair into the relation. -/
@[expose] def Thresholds (m : MeasureRep.{u, v} M.carrier P) (p E T : ZFSet.{u}) : Prop :=
  ∀ β ∈ W, ∀ x ∈ W, ∀ n : ℕ, ZFSet.pair β (ZFSet.pair x (zfNat n)) ∈ T ↔
    x ∈ β ∧ ∃ q, P.Le q p ∧ ZFSet.pair q (ZFSet.pair x β) ∈ E ∧
      m.μ.real (m.c p) ≤ 8 * (2 : ℝ) ^ n * m.μ.real (m.c q)

private theorem comparison (m : MeasureRep.{u, v} M.carrier P) (hp : p ∈ P.P) :
    Definable2 M.carrier (fun q i ↦ q ∈ P.P ∧ ∃ j : ℕ, i = zfNat j ∧
      m.μ.real (m.c p) ≤ 8 * j * m.μ.real (m.c q)) := by
  have h := (((m.compare 8).reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | _ => 3)).spec
    (trans P.P_mem hp)).spec (zfNat_mem 1)
  refine h.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨-, hq, i, j, hi, hj, h⟩
    obtain rfl := zfNat_injective hi
    exact ⟨hq, j, hj, by simpa using h⟩
  · rintro ⟨hq, j, hj, h⟩
    exact ⟨hp, hq, 1, j, rfl, hj, by simpa using h⟩

/-- The full threshold array is a set of the ground model. -/
theorem exists_thresholds (m : MeasureRep.{u, v} M.carrier P) (h : IsRelationName M P p E) :
    ∃ T ∈ M.carrier, T ⊆ ZFSet.prod W (ZFSet.prod W ZFSet.omega) ∧ Thresholds m p E T := by
  have hw := aleph1In_mem (M := M.carrier)
  have hω := omega_mem (M := M.carrier)
  obtain ⟨φ, hφ⟩ := CreatureQSet.exists_width_of_primrec (V := M.carrier) (f := fun n ↦ 2 ^ n)
    (Primrec.nat_iff.mp ((Primrec₂.unpaired'.mp Nat.Primrec.pow).comp (.const 2) .id))
  have hφm := hφ.mem
  have hp := trans P.P_mem h.mem_P
  have he := h.mem
  have hq := P.P_mem
  have hl : Definable2 M.carrier P.Le := (P.delta0_le 0 1).toDefinable
  let R (β z : ZFSet.{u}) : Prop := ∃ x ∈ W, ∃ n ∈ ZFSet.omega,
    z = ZFSet.pair x n ∧ x ∈ β ∧ ∃ i ∈ ZFSet.omega, ZFSet.pair n i ∈ φ ∧
      ∃ q ∈ P.P, P.Le q p ∧ ZFSet.pair q (ZFSet.pair x β) ∈ E ∧
        (q ∈ P.P ∧ ∃ j : ℕ, i = zfNat j ∧ m.μ.real (m.c p) ≤ 8 * j * m.μ.real (m.c q))
  have hr : Definable2 M.carrier R := by
    unfold R
    zfdef [hl, comparison m h.mem_P]
  refine ⟨_, pairSep_mem hr hw (prod_mem hw hω), fun z hz ↦ ?_, fun β hb x hx n ↦ ?_⟩
  · obtain ⟨β, hb, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hb, hy⟩
  rw [pair_mem_pairSep]
  constructor
  · rintro ⟨-, -, a, -, b, -, heq, hab, i, -, hi, q, -, hqp, hrq, -, j, rfl, hμ⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    obtain rfl := zfNat_injective (hφ.eq hi)
    exact ⟨hab, q, hqp, hrq, by simpa using hμ⟩
  · rintro ⟨hxb, q, hqp, hrq, hμ⟩
    exact ⟨hb, ZFSet.pair_mem_prod.mpr ⟨hx, zfNat_mem_omega n⟩, x, hx, _, zfNat_mem_omega n,
      rfl, hxb, _, zfNat_mem_omega _, hφ.val n, q, hqp.mem_left, hqp, hrq, hqp.mem_left,
      2 ^ n, rfl, by simpa using hμ⟩

end TopologyByExample.Forcing.RandomFree
