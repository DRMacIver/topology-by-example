/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BetterQuasiOrder.Condensation

/-!
# The dense quotient of a countable order

Identify two positions when every convex subset of the interval between
them is admissible. Choose representatives to view the quotient as a suborder.
Two distinct classes cannot be adjacent, since intervals spanning them
would split into two admissible parts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.BetterQuasiOrder

namespace SumClosed

variable {I : Type*} [LinearOrder I] {H : Set I → Prop} (h : SumClosed H)

include h

private theorem representative :
    ∃ (J : Set I) (p : I → J), Monotone p ∧ Surjective p ∧
      ∀ x y, p x = p y ↔ Near H x y := by
  let C (x : I) := {y | Near H x y}
  have hC (x) : (C x).Nonempty := ⟨x, h.refl x⟩
  let r (x : I) := (hC x).choose
  have hr (x) : Near H x (r x) := (hC x).choose_spec
  have heq (x y) : r x = r y ↔ Near H x y := by
    constructor
    · intro he
      exact h.trans (hr x) (he.symm ▸ (hr y).symm)
    · intro he
      have hc : C x = C y := Set.ext fun _ ↦
        ⟨fun hx ↦ h.trans he.symm hx, fun hy ↦ h.trans he hy⟩
      exact (show ∀ (S T : Set I) (hs : S.Nonempty) (ht : T.Nonempty),
        S = T → hs.choose = ht.choose from fun _ _ _ _ e ↦ by cases e; rfl) _ _ _ _ hc
  refine ⟨range r, rangeFactorization r, ?_, rangeFactorization_surjective, ?_⟩
  · intro x y hxy
    change r x ≤ r y
    by_contra! hlt
    have hn : Near H x y := by
      rcases le_total x (r y) with hl | hl
      · exact h.trans ((hr x).left (mem_uIcc_of_le hl hlt.le)) (hr y).symm
      · exact ((hr y).left (mem_uIcc_of_ge hl hxy)).symm
    exact hlt.ne ((heq _ _).mpr hn).symm
  · exact fun x y ↦ Subtype.ext_iff.trans (heq x y)

/-- If the whole order is inadmissible, there is a surjective monotone map
to a nontrivial dense order whose fibres are admissible on all convex subsets.
Every interval with distinct endpoints in the quotient still has an
inadmissible convex subset in its preimage. -/
theorem quotient [Countable I] (hbad : ¬ H univ) :
    ∃ (J : Set I) (p : I → J), Monotone p ∧ Surjective p ∧
      Nontrivial J ∧ DenselyOrdered J ∧
      (∀ i : J, ∀ S : Set I, OrdConnected S → (∀ x ∈ S, p x = i) → H S) ∧
      ∀ i j : J, i < j → ∃ S : Set I, OrdConnected S ∧ MapsTo p S (Icc i j) ∧ ¬ H S := by
  obtain ⟨J, p, hp, hs, he⟩ := h.representative
  have hgood (i : J) (S : Set I) (hc : OrdConnected S) (hf : ∀ x ∈ S, p x = i) : H S :=
    h.class_part hc fun x hx y hy ↦ (he x y).mp ((hf x hx).trans (hf y hy).symm)
  have hbad' (i j : J) (hij : i < j) :
      ∃ S : Set I, OrdConnected S ∧ MapsTo p S (Icc i j) ∧ ¬ H S := by
    obtain ⟨x, rfl⟩ := hs i
    obtain ⟨y, rfl⟩ := hs j
    have hxy : x < y := lt_of_not_ge fun h ↦ hij.not_ge (hp h)
    have hn := mt (he x y).mpr hij.ne
    unfold Near at hn
    rw [uIcc_of_lt hxy] at hn
    push Not at hn
    obtain ⟨S, hc, hsub, hn⟩ := hn
    exact ⟨S, hc, fun _ ht ↦ ⟨hp (hsub ht).1, hp (hsub ht).2⟩, hn⟩
  refine ⟨J, p, hp, hs, ?_, ?_, hgood, hbad'⟩
  · by_contra! hn
    exact hbad (h.class_part ordConnected_univ fun x _ y _ ↦
      (he x y).mp (Subsingleton.elim _ _))
  · constructor
    intro i j hij
    by_contra! hn
    obtain ⟨S, hc, hsub, hfail⟩ := hbad' i j hij
    let F (k : J) := S ∩ p ⁻¹' {k}
    have hf (k) : H (F k) := hgood k _
      (hc.inter (ordConnected_singleton.preimage_mono hp)) (fun _ hx ↦ hx.2)
    have heq : S = F i ∪ F j := by
      refine Subset.antisymm (fun x hx ↦ ?_) (union_subset inter_subset_left inter_subset_left)
      have hb := hsub hx
      rcases (show i ≤ p x from hb.1).eq_or_lt with heq | hlt
      · exact .inl ⟨hx, heq.symm⟩
      · exact .inr ⟨hx, le_antisymm hb.2 (hn _ hlt)⟩
    apply hfail
    rw [heq]
    exact h.pair (fun x hx y hy ↦ lt_of_not_ge fun hle ↦ hij.not_ge
      ((show p y = j from hy.2) ▸ (show p x = i from hx.2) ▸ hp hle)) (hf i) (hf j)

end SumClosed

end TopologyByExample.BetterQuasiOrder
