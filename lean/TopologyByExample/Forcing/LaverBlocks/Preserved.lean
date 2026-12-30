/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Master
public import TopologyByExample.Forcing.Laver.Iteration
public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
import TopologyByExample.Forcing.Definability.PurePairs

/-!
# Preservation through the Laver iteration

For the rows of a fixed countable coding of the Schreier family, closure
under admissible unions is absolute. Apply the preservation theorem for
indexed rows starting at any intermediate stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel IndexedRows StageReflect

variable {D C H r F β : ZFSet.{u}} {M : CTM.{u}} {G : Set ZFSet.{u}}

/-- Closure expressed using only bounded quantifiers over the coding, the family
of blocks and the set of codes. -/
private def Closed (r H : ZFSet.{u}) : Prop :=
  ∃ D C, r = ZFSet.pair D C ∧ ∀ a ∈ D, ∀ b ∈ D, ∀ c ∈ D, c = a ∪ b →
    (∃ i ∈ H, ZFSet.pair a i ∈ C) → (∃ i ∈ H, ZFSet.pair b i ∈ C) →
      ∃ i ∈ H, ZFSet.pair c i ∈ C

private theorem closed_iff :
    Closed (ZFSet.pair D C) H ↔ Joins D (decode D C H) := by
  constructor
  · rintro ⟨D', C', he, h⟩ a ha b hb h1 h2 hu
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_injective he
    exact mem_decode.mpr ⟨hu, h a ha b hb _ hu rfl (mem_decode.mp h1).2 (mem_decode.mp h2).2⟩
  exact fun h ↦ ⟨D, C, rfl, fun a ha b hb c hc he h1 h2 ↦ by
    subst c
    exact (mem_decode.mp (h a ha b hb (mem_decode.mpr ⟨ha, h1⟩)
      (mem_decode.mpr ⟨hb, h2⟩) hc)).2⟩

open PureDelta0 in
private theorem def_closed :
    PureFormula (fun _ (ρ : ℕ → ZFSet.{u}) ↦ ∀ H ∈ ρ 0, Closed (ρ 1) H) :=
  (ball 0 (bex_pair 2 (ball 1 (ball 2 (ball 3
    ((isUnion 2 1 0).imp ((bex 5 (pair_mem 3 0 4)).imp
      ((bex 5 (pair_mem 2 0 4)).imp (bex 5 (pair_mem 1 0 4)))))))))).toPureFormula

/-- A family catching all tests on blocks at an intermediate stage still catches
all tests in the final model if each member is closed under admissible unions. -/
theorem preserved (hG : IsGeneric (full (laverIterSpec M)) G)
    (hb : β ∈ aleph2In M.carrier) (hd : D ∈ M.carrier) (hc : C ∈ M.carrier)
    (h : Blocks D) (hi : IsInjection D ZFSet.omega C)
    (hf : F ∈ (stage hG hb).carrier) (hj : ∀ H ∈ F, Joins D (decode D C H))
    (hr : CatchesRows (stage hG hb).carrier ZFSet.omega ZFSet.omega (rows D C) F) :
    CatchesRows (finalModel hG).carrier ZFSet.omega ZFSet.omega (rows D C) F := by
  have hs := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hb
  let P := csIterPoset M (laverIterSpec M) hs
  have he := rows_mem hd hc
  have hv : val G (check P.one (rows D C)) = rows D C := val_check hG.one_mem _
  have hp := pair_mem hd hc
  have hn := nonempty_rows h hi
  refine CatchesRows.preserved_if (R := fun _ _ _ r H ↦ Closed r H)
    (laverIterSpec_allProper M) isLimitOrdinal_aleph2In.2.2 hs (ZFSet.mem_insert _ _)
    (isOrdinal_aleph2In.isTransitive _ hb) omega_mem hG (check_mem P.one_mem he)
    (isName_check P.one_mem_P _) hp hp def_closed ?_ hv hn hf
    (fun H hH ↦ closed_iff.mpr (hj H hH)) hr
  intro γ hγ K hK e' hev H hcl
  rw [eq_of_evaluates_nameTable_check (P := P) omega_mem he hn hK.one_mem hev,
    laverIterStageQ_eval M hγ hK]
  exact retains h hi (closed_iff.mp hcl)

end TopologyByExample.Forcing.LaverBlocks
