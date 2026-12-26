/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Axioms.Bell.Compatible
import TopologyByExample.Axioms.Bell.Suborder
import TopologyByExample.Axioms.PseudoIntersectionAlephOne

/-!
# Bell's theorem

Martin's axiom for σ-centred preorders at `κ` holds precisely for `κ < 𝔭`.
Use the selection of pairwise compatible conditions on a small suborder.
Extra dense sets indexed by pairs ensure directedness. The reverse implication
uses the σ-centred preorder of finite approximations to a pseudointersection.

## References

* M. G. Bell, *On the combinatorial principle P(c)*, Fund. Math. 114 (1981),
  149–157, Lemma 1.1 and Theorem 1.2.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Set Order

namespace TopologyByExample.SetTheory

open CardinalCharacteristics

namespace Bell

variable {P ι : Type} [Preorder P]

/-- Conditions which either rule out one of the pair or extend both. -/
private def decidePair (p q : P) : Set P :=
  {x | Compatible x p → Compatible x q → p ≤ x ∧ q ≤ x}

private theorem decidePair_dense (p q : P) :
    IsUpperSet (decidePair p q) ∧ IsCofinal (decidePair p q) := by
  constructor
  · intro x y hxy hx
    rintro ⟨u, hyu, hpu⟩ ⟨v, hyv, hqv⟩
    obtain ⟨hp, hq⟩ := hx ⟨u, hxy.trans hyu, hpu⟩ ⟨v, hxy.trans hyv, hqv⟩
    exact ⟨hp.trans hxy, hq.trans hxy⟩
  · intro x
    by_cases h : Compatible x p
    · obtain ⟨y, hxy, hpy⟩ := h
      by_cases h : Compatible y q
      · obtain ⟨z, hyz, hqz⟩ := h
        exact ⟨z, fun _ _ ↦ ⟨hpy.trans hyz, hqz⟩, hxy.trans hyz⟩
      exact ⟨y, fun _ hy ↦ (h hy).elim, hxy⟩
    exact ⟨x, fun hx ↦ (h hx).elim, le_rfl⟩

private theorem directed [Nonempty P] (h : IsSigmaCentred P) (hp : #P < pseudoIntersectionNumber)
    (D : ι → Set P) (hi : #ι < pseudoIntersectionNumber)
    (hd : ∀ i, IsUpperSet (D i) ∧ IsCofinal (D i)) :
    ∃ A : Set P, A.Nonempty ∧ DirectedOn (· ≤ ·) A ∧ ∀ i, (A ∩ D i).Nonempty := by
  let E : ι ⊕ P × P → Set P := Sum.elim D (fun z ↦ decidePair z.1 z.2)
  have he (i) : IsUpperSet (E i) ∧ IsCofinal (E i) := by
    cases i with
    | inl i => exact hd i
    | inr z => exact decidePair_dense _ _
  have h₀ := aleph0_lt_aleph_one.le.trans aleph_one_le_pseudoIntersectionNumber
  have hl : #(ι ⊕ P × P) < pseudoIntersectionNumber := by
    simp only [mk_sum, mk_prod, lift_id]
    exact add_lt_of_lt h₀ hi (mul_lt_of_lt h₀ hp hp)
  obtain ⟨f, hf, hpair⟩ := compatible_choices E hl h he
  refine ⟨range f, range_nonempty _, ?_, fun i ↦
    ⟨f (.inl i), mem_range_self _, hf (.inl i)⟩⟩
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
  let k : ι ⊕ P × P := .inr (f i, f j)
  exact ⟨f k, mem_range_self k, hf k (hpair k i) (hpair k j)⟩

end Bell

/-- For fewer than `𝔭` dense sets the σ-centred version of Martin's axiom holds. -/
theorem martinsAxiomSigmaCentred_of_lt_p {κ : Cardinal.{0}} (hκ : κ < pseudoIntersectionNumber) :
    MartinsAxiomSigmaCentred κ := by
  intro P _ _ hc D hd hm
  obtain ⟨S, hS, hcard, hcent, hcof⟩ := Bell.suborder hc (fun i : D ↦ i.val)
    (fun i ↦ (hd i.val i.property).2)
  have : Nonempty S := hS.to_subtype
  have hs := hcard.trans_lt (max_lt (aleph0_lt_aleph_one.trans_le
    aleph_one_le_pseudoIntersectionNumber) (hm.trans_lt hκ))
  obtain ⟨A, ⟨a, ha⟩, hdir, hh⟩ := Bell.directed hcent hs
    (fun i : D ↦ (Subtype.val ⁻¹' i.val : Set S)) (hm.trans_lt hκ)
    (fun i ↦ ⟨fun _ _ hxy hx ↦ (hd _ i.property).1 hxy hx, hcof i⟩)
  let G := {p : P | ∃ q ∈ A, p ≤ q.val}
  refine ⟨G, ⟨⟨a.val, a, ha, le_rfl⟩, ?_, ?_⟩, fun d h ↦ ?_⟩
  · rintro x ⟨p, hp, hx⟩ y ⟨q, hq, hy⟩
    obtain ⟨r, hr, hpr, hqr⟩ := hdir p hp q hq
    exact ⟨r.val, ⟨r, hr, le_rfl⟩, hx.trans hpr, hy.trans hqr⟩
  · rintro x y hxy ⟨p, hp, hy⟩
    exact ⟨p, hp, hxy.trans hy⟩
  · obtain ⟨q, hq, hqd⟩ := hh ⟨d, h⟩
    exact ⟨q.val, ⟨q, hq, le_rfl⟩, hqd⟩

/-- **Bell's theorem**. The least cardinal at which Martin's axiom for σ-centred
preorders fails is the pseudointersection number. -/
theorem martinsAxiomSigmaCentred_iff_lt_p (κ : Cardinal.{0}) :
    MartinsAxiomSigmaCentred κ ↔ κ < pseudoIntersectionNumber := by
  refine ⟨fun h ↦ ?_, martinsAxiomSigmaCentred_of_lt_p⟩
  by_contra! hp
  obtain ⟨F, hF, hn, hm⟩ := pseudoIntersectionNumber_exists_witness
  exact hn (hasPseudoIntersection_of_maSigmaCentred
    (aleph0_lt_aleph_one.le.trans (aleph_one_le_pseudoIntersectionNumber.trans hp))
    h hF (hm.le.trans hp))

/-- The continuum form of the pseudointersection principle yields full MA(σ-centred). -/
theorem martinsAxiomSigmaCentred_of_p_eq_c (hp : pseudoIntersectionNumber = 𝔠) :
    MartinsAxiomSigmaCentredFull :=
  fun _ h ↦ martinsAxiomSigmaCentred_of_lt_p (h.trans_eq hp.symm)

/-- The full σ-centred axiom is equivalent to `𝔭 = 𝔠`. -/
theorem martinsAxiomSigmaCentredFull_iff_p_eq_c :
    MartinsAxiomSigmaCentredFull ↔ pseudoIntersectionNumber = 𝔠 :=
  ⟨pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred, martinsAxiomSigmaCentred_of_p_eq_c⟩

end TopologyByExample.SetTheory
