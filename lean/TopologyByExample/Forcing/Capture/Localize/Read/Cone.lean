/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Antichains
public import TopologyByExample.Forcing.Capture.Localize.Read.Word
public import TopologyByExample.Forcing.Capture.Localize.Transport.Local
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# A cone of Borel word names

Local Borel agreement, existence of letters on a dense set, and
uniqueness of the letter at each position are all first-order
properties. They therefore hold throughout one cone in the filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRead

open TransitiveModel CaptureTraces CaptureVertices
open CaptureTransport CaptureEvents PartitionForcing
open Capture.Trace (Alphabet Budget)
open Filter (atTop)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {X Y H E F m p q r t x y a j u : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- Local Borel agreement and the partition rules for a condition. -/
def ValidAt (P : ForcingPoset M.carrier) (X m Y H E p : ZFSet.{u}) :=
  (∀ a ∈ H, ∃ q ∈ P.P, P.Le q p ∧ BorelOn P X m (row P (tuples M.carrier X m) E a) q) ∧
  ∀ t ∈ tuples M.carrier X m, ∀ j ∈ ZFSet.omega,
    (∃ q ∈ P.P, P.Le q p ∧ ∃ y ∈ Y, ZFSet.pair j y ∈ H ∧
      At E q (ZFSet.pair (ZFSet.pair j y) t)) ∧
    ∀ x ∈ Y, ∀ y ∈ Y, ZFSet.pair j x ∈ H → ZFSet.pair j y ∈ H →
      At E p (ZFSet.pair (ZFSet.pair j x) t) → At E p (ZFSet.pair (ZFSet.pair j y) t) → x = y

/-- The local requirements are definable. -/
theorem def_validAt (hc : HasCCC M.carrier P) (ha : Alphabet M.carrier Y H)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (he : E ∈ M.carrier) :
    Definable1 M.carrier (ValidAt P X m Y H E) := by
  have hp := P.P_mem
  have hy := ha.values
  have hh := ha.mem
  have hv := trans (omega_mem (M := M.carrier)) hm
  have ht := tuples_mem _ hx _ hv
  unfold ValidAt
  zfdef [def_borelOn hc hx hv, def_row P ht he, row_mem P ht he, definable_le P, def_at]

/-- The word in the given extension determines a cone of valid conditions. -/
theorem Reads.valid {hG : IsGeneric P G} (h : Reads hG X m H F E)
    (hc : HasCCC M.carrier P) (ha : Alphabet M.carrier Y H)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (hf : Words (M.extend _ hG).carrier X m Y H F) :
    ∃ p ∈ G, ∀ q ∈ P.P, P.Le q p → ValidAt P X m Y H E q := by
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  refine CapturePatterns.eventually_below hG (def_validAt hc ha hx hm h.code.mem)
    (fun p hp ↦ ⟨fun _ h' ↦ ?_, fun t ht j hj ↦ ?_⟩)
  · exact borel_on hc hx hm (row_code ht h.code (trans ha.mem h')) hG (h.borel ha hx hm hf h') hp
  have ht' : t ∈ tuples (M.extend _ hG).carrier X m := by rw [tuples_ext hs hx hm]; exact ht
  have hff := hf.value (hs ha.values) ht'
  constructor
  · have ha := hf.allowed _ ht' (pair_apply_mem_of_isFunc hff hj)
    obtain ⟨q, hq, hl, hv⟩ :=
      h.code.meet hG.toIsFilter hp ((h.value _ ha _ ht).mpr (pair_apply_mem_of_isFunc hff hj))
    exact ⟨_, hG.subset hq, hl, _, apply_mem_codomain hff hj, ha, hv⟩
  intro x _ y _ h₁ h₂ hx hy
  exact (isFunction_of_isFunc hff).2 j x y
    ((h.value _ h₁ _ ht).mp ⟨_, hp, hx⟩) ((h.value _ h₂ _ ht).mp ⟨_, hp, hy⟩)

/-- On that cone the rows partition every column in every interpretation. -/
theorem partition (ha : Alphabet M.carrier Y H) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega) (he : Code P (ZFSet.prod H (tuples M.carrier X m)) E)
    (hv : ∀ q ∈ P.P, P.Le q p → ValidAt P X m Y H E q)
    (hG : IsGeneric P G) (hp : p ∈ G) (ht : t ∈ tuples M.carrier X m) (hj : j ∈ ZFSet.omega) :
    ∃! y, ZFSet.pair j y ∈ H ∧ Happens E G (ZFSet.pair (ZFSet.pair j y) t) := by
  have hy := ha.values
  have hh := ha.mem
  have hev := he.mem
  have ht' := trans (tuples_mem _ hx _ (trans omega_mem hm)) ht
  have hj' := trans (omega_mem (M := M.carrier)) hj
  have hd : Definable1 M.carrier fun q ↦ ∃ y ∈ Y, ZFSet.pair j y ∈ H ∧
      At E q (ZFSet.pair (ZFSet.pair j y) t) := by zfdef [def_at]
  obtain ⟨q, hq, ⟨x, hx, hx', hat⟩, hqp⟩ := hG.meets_definable_denseBelow hp hd
    fun q hq hqp ↦ ((hv _ hq hqp).2 _ ht _ hj).1
  refine ⟨x, ⟨hx', _, hq, hat⟩, fun y h ↦ ?_⟩
  obtain ⟨r, hr, hrq, ha'⟩ := he.meet hG.toIsFilter hq h.2
  exact ((hv _ (hG.subset hr) (hrq.trans hqp)).2 _ ht _ hj).2 y
    (ZFSet.pair_mem_prod.mp (ha.sub h.1)).2 x hx h.1 hx' ha' (he.down hrq hat)

end TopologyByExample.Forcing.CaptureRead
