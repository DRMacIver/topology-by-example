/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadClosure.Base
public import TopologyByExample.Spaces.OmegaOne

/-!
# Fresh accumulation points carrying ranks and colours

A label encodes an injective sequence, a colour and a countable
ordinal. The ordinal can be chosen above the ranks of the whole
sequence, independently of its eventual witness. A further
continuum of labels is reserved for isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

namespace Ranked

/-- Sequences paired with the prescribed colour of a witness. -/
abbrev Request := (ℕ ↪ Base) × ℕ

/-- The complete set of labels to encode. -/
abbrev Label := (Request × OmegaOne) ⊕ ℝ

/-- There is room to encode all labels injectively in the original marks. -/
theorem room : #Label ≤ #Mark := by
  have hs : #(ℕ ↪ Base) ≤ 𝔠 := by
    refine (mk_le_of_injective (f := fun s : ℕ ↪ Base ↦ (s : ℕ → Base))
      (fun _ _ h ↦ Embedding.ext (congrFun h))).trans_eq ?_
    rw [mk_arrow,card_base,mk_nat,lift_id,lift_id,continuum_power_aleph0]
  have ho : #OmegaOne = ℵ₁ := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = ℵ₁
    rw [mk_toType,Ordinal.card_omega]
  have hr : #Request ≤ 𝔠 := by
    rw [Request,mk_prod,lift_id,lift_id,mk_nat]
    exact (mul_le_mul' hs aleph0_le_continuum).trans_eq (mul_eq_self aleph0_le_continuum)
  rw [Label,mk_sum,lift_id,lift_id,mk_prod,lift_id,lift_id,mk_real,card_mark,ho]
  exact add_le_of_le aleph0_le_continuum ((mul_le_mul' hr aleph_one_le_continuum).trans_eq
    (mul_eq_self aleph0_le_continuum)) le_rfl

/-- Assign disjoint marks to all requests and reserved labels. -/
def encode : Label ↪ Mark := room.some

/-- Decode a rank and optional colour. -/
def decode : Mark → OmegaOne × Option ℕ :=
  Function.extend encode (Sum.elim (fun t ↦ (t.2,some t.1.2)) (fun _ ↦ (⊥,none)))
    (fun _ ↦ (⊥,none))

/-- Rank of a point, determined by its mark alone. -/
def rank (x : Base) : OmegaOne := (decode (mark x)).1

/-- A coloured point belongs to its colour class. -/
def colour (x : Base) : Option ℕ := (decode (mark x)).2

/-- Pick a countable ordinal above every rank in a sequence. -/
theorem bounded (s : ℕ ↪ Base) : ∃ α, ∀ n, rank (s n) < α := by
  obtain ⟨a,ha⟩ := OmegaOne.bddAbove_of_countable (countable_range (rank ∘ s))
  obtain ⟨b,hb⟩ := exists_gt a
  exact ⟨b,fun n ↦ (ha (mem_range_self n)).trans_lt hb⟩

/-- The request mark uses a strict upper bound of the ranks. -/
def key (a : Request) := encode (Sum.inl (a,(bounded a.1).choose))

/-- There is an accumulation point at the chosen mark. -/
theorem available (a : Request) :
    ∃ x, mark x = key a ∧ AccPt x (𝓟 (range a.1)) :=
  Spread.exists_accPt (ℓ := mark) _ (infinite_range_of_injective a.1.injective) _

/-- A distinct witness for each request. -/
def witnessPoint (a : Request) : Base := (available a).choose

/-- The witnesses are fresh by injectivity of the encoding. -/
theorem witness_injective : Injective witnessPoint := by
  intro a b he
  have h : key a = key b :=
    (available a).choose_spec.1.symm.trans ((congrArg mark he).trans (available b).choose_spec.1)
  exact congrArg Prod.fst (Sum.inl.inj (encode.injective h))

/-- A witness has the specified rank and colour. -/
theorem decoded (a : Request) :
    decode (mark (witnessPoint a)) = ((bounded a.1).choose,some a.2) := by
  rw [witnessPoint,(available a).choose_spec.1]
  exact encode.injective.extend_apply _ _ _

/-- Rank strictly decreases on the sequence supporting a witness. -/
theorem rank_lt (a : Request) (n : ℕ) : rank (a.1 n) < rank (witnessPoint a) := by
  rw [show rank (witnessPoint a) = _ from congrArg Prod.fst (decoded a)]
  exact (bounded a.1).choose_spec n

/-- The colour class of each witness. -/
theorem witness_colour (a : Request) : colour (witnessPoint a) = some a.2 :=
  congrArg Prod.snd (decoded a)

/-- The uncoloured points. -/
def clear := {x | colour x = none}

/-- Continuum many points were reserved as uncoloured. -/
theorem many_clear : 𝔠 ≤ #clear := by
  choose f hf using fun r : ℝ ↦ spread_surjective (ℓ := mark) (encode (Sum.inr r))
  have hc (r : ℝ) : f r ∈ clear := by
    have h : decode (mark (f r)) = (⊥,none) := by
      rw [hf]
      exact encode.injective.extend_apply _ _ _
    exact congrArg Prod.snd h
  rw [← mk_real]
  refine mk_le_of_injective (f := fun r ↦ (⟨f r,hc r⟩ : clear)) fun r s he ↦ ?_
  exact Sum.inr.inj (encode.injective ((hf r).symm.trans ((congrArg mark
    (congrArg Subtype.val he)).trans (hf s))))

end Ranked

end TopologyByExample.SpreadClosure
