/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# Alternating paths in cellular entourages

For countably many nontrivial cellular finitary entourages, reserve infinitely
many edges in each, using every vertex at most once. Link consecutive edges
belonging to each entourage by a single matching. A common upper bound of the
matching and even one entourage would have to contain an infinite class.

This file was written by GPT-6.3 Astra (OpenAI's AI model) via Codex working under
the direction of Deklan Webster.
-/

open Set
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CoarseAlternatingPaths

open QagtPartQ3

private theorem matching {I : Type} [Infinite I] (f g : I → ℕ)
    (hf : Function.Injective f) (hg : Function.Injective g) (hd : ∀ i j, f i ≠ g j) :
    ∃ E, IsNontrivialCellFinEnt E ∧ ∀ i, (f i, g i) ∈ E := by
  let R (x y : ℕ) := ∃ i, (x = f i ∧ y = g i) ∨ (x = g i ∧ y = f i)
  have symm {x y} : R x y → R y x := by
    rintro ⟨i, h | h⟩
    · exact ⟨i, Or.inr h.symm⟩
    · exact ⟨i, Or.inl h.symm⟩
  have uniq {x y z} : R x y → R x z → y = z := by
    rintro ⟨i, (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)⟩ ⟨j, (⟨h, rfl⟩ | ⟨h, rfl⟩)⟩
    · rw [hf h]
    · exact (hd i j h).elim
    · exact (hd j i h.symm).elim
    · rw [hg h]
  let E := {p : ℕ × ℕ | p.1 = p.2 ∨ R p.1 p.2}
  have es (x y : ℕ) : (x, y) ∈ E → (y, x) ∈ E :=
    fun h => h.imp Eq.symm symm
  refine ⟨E, ⟨⟨2, fun x => ?_⟩, ⟨fun _ => Or.inl rfl, es, ?_⟩, ?_⟩,
    fun i => Or.inr ⟨i, Or.inl ⟨rfl, rfl⟩⟩⟩
  · have sub : {y | R x y}.Subsingleton := fun _ ha _ hb => uniq ha hb
    have eq : {y | (x, y) ∈ E} = insert x {y | R x y} := by ext; simp [E, eq_comm]
    have rev : {y | (y, x) ∈ E} = {y | (x, y) ∈ E} := by
      ext y
      exact ⟨es y x, es x y⟩
    rw [rev, eq]
    have hle := (Set.ncard_insert_le x {y | R x y}).trans
      (Nat.add_le_add_right ((ncard_le_one sub.finite).mpr sub) 1)
    exact ⟨sub.finite.insert x, hle, sub.finite.insert x, hle⟩
  · intro x y z
    change x = y ∨ R x y → y = z ∨ R y z → _
    rintro (rfl | h) (rfl | h')
    · exact Or.inl rfl
    · exact Or.inr h'
    · exact Or.inr h
    · exact Or.inl (uniq (symm h) h')
  · apply (infinite_range_of_injective hf).mono
    rintro _ ⟨i, rfl⟩
    exact ⟨g i, (hd i i).symm, Or.inr ⟨i, Or.inl ⟨rfl, rfl⟩⟩⟩

private theorem edges (A : ℕ → Set (ℕ × ℕ)) (ha : ∀ n, IsNontrivialCellFinEnt (A n)) :
    ∃ f g : ℕ → ℕ, Function.Injective f ∧ Function.Injective g ∧ (∀ i j, f i ≠ g j) ∧
      ∀ i, (f i, g i) ∈ A i := by
  have step (i : ℕ) (p : ∀ j < i, ℕ × ℕ) :
      ∃ a : ℕ × ℕ, a.1 ≠ a.2 ∧ a ∈ A i ∧
        ∀ j (h : j < i), a.1 ≠ (p j h).1 ∧ a.1 ≠ (p j h).2 ∧
          a.2 ≠ (p j h).1 ∧ a.2 ≠ (p j h).2 := by
    let bad (z : ℕ) := {x | (x,z) ∈ A i}
    have hf (z : ℕ) : (bad z).Finite := ((ha i).1.choose_spec z).2.2.1
    obtain ⟨x, ⟨y, hn, hm⟩, hx⟩ := (ha i).2.2.exists_notMem_finite
      (finite_iUnion fun j : Fin i =>
        (hf (p j j.isLt).1).union (hf (p j j.isLt).2))
    refine ⟨(x, y), hn.symm, hm, fun j h => ?_⟩
    have hd := mt (fun hh => mem_iUnion.mpr ⟨(⟨j, h⟩ : Fin i), hh⟩) hx
    exact ⟨fun he => hd (Or.inl (he ▸ (ha i).2.1.1 x)),
      fun he => hd (Or.inr (he ▸ (ha i).2.1.1 x)),
      fun he => hd (Or.inl (he ▸ hm)), fun he => hd (Or.inr (he ▸ hm))⟩
  let p : ℕ → ℕ × ℕ := WellFoundedLT.fix fun i q => (step i q).choose
  have hp (i : ℕ) : (p i).1 ≠ (p i).2 ∧ p i ∈ A i ∧
      ∀ j < i, (p i).1 ≠ (p j).1 ∧ (p i).1 ≠ (p j).2 ∧
        (p i).2 ≠ (p j).1 ∧ (p i).2 ≠ (p j).2 := by
    have he : p i = (step i fun j _ => p j).choose := by
      conv_lhs => unfold p
      rw [WellFoundedLT.fix_eq]
    rw [he]
    exact (step i fun j _ => p j).choose_spec
  refine ⟨fun i => (p i).1, fun i => (p i).2, ?_, ?_, ?_, fun i => (hp i).2.1⟩
  · intro i j h
    exact le_antisymm (le_of_not_gt fun l => ((hp i).2.2 _ l).1 h)
      (le_of_not_gt fun l => ((hp j).2.2 _ l).1 h.symm)
  · intro i j h
    exact le_antisymm (le_of_not_gt fun l => ((hp i).2.2 _ l).2.2.2 h)
      (le_of_not_gt fun l => ((hp j).2.2 _ l).2.2.2 h.symm)
  · intro i j
    rcases lt_trichotomy i j with l | rfl | l
    · exact ((hp j).2.2 _ l).2.2.1.symm
    · exact (hp i).1
    · exact ((hp i).2.2 _ l).2.1

private theorem lower : ℵ₁ ≤ downUpCellCard := by
  let S := {E : Set (ℕ × ℕ) | IsNontrivialCellFinEnt E}
  refine le_csInf ⟨#S, S, rfl, fun _ h => h, fun E h => ⟨E, h, E, h, by simp⟩⟩ ?_
  rintro _ ⟨A, rfl, ha, h⟩
  apply Cardinal.aleph_one_le_iff.mpr
  apply lt_of_not_ge
  intro hf
  have : Countable A := Cardinal.mk_le_aleph0_iff.mp hf
  obtain ⟨E, he, _⟩ := matching (fun n : ℕ => 2 * n) (fun n => 2 * n + 1)
    (fun _ _ h => by dsimp at h; omega) (fun _ _ h => by dsimp at h; omega) (fun _ _ => by omega)
  obtain ⟨_, _, a, ha', _⟩ := h E he
  have : Nonempty A := ⟨⟨a, ha'⟩⟩
  obtain ⟨u, hu⟩ := exists_surjective_nat A
  obtain ⟨f, g, h₁, h₂, h₃, h₄⟩ := edges (fun i => (u i.unpair.1).val)
    (fun _ => ha _ (u _).property)
  let t (z : ℕ × ℕ) := Nat.pair z.1 (z.2 + 1)
  have ht : Function.Injective t := by
    rintro ⟨i, j⟩ ⟨k, l⟩ he
    obtain ⟨h₁, h₂⟩ := Nat.pair_eq_pair.mp he
    exact Prod.ext h₁ (Nat.succ.inj h₂)
  obtain ⟨M, hm, hm'⟩ := matching (g ∘ Nat.pairEquiv) (f ∘ t)
    (h₂.comp Nat.pairEquiv.injective) (h₁.comp ht) (fun i j => (h₃ _ _).symm)
  obtain ⟨B, hb, C, hc, hs⟩ := h M hm
  obtain ⟨i, hi⟩ := hu ⟨C, hc⟩
  let v (n : ℕ) := f (Nat.pair i n)
  have hv : Function.Injective v := h₁.comp (fun _ _ e => (Nat.pair_eq_pair.mp e).2)
  apply infinite_range_of_injective hv
  refine ((hb.1.choose_spec (v 0)).1).subset ?_
  rintro _ ⟨n, rfl⟩
  change (v 0, v n) ∈ B
  induction n with
  | zero => exact hb.2.1.1 _
  | succ n ih =>
    have he := h₄ (Nat.pair i n)
    rw [Nat.unpair_pair, hi] at he
    exact hb.2.1.2.2 _ _ _ ih (hb.2.1.2.2 _ _ _ (hs (Or.inr he)) (hs (Or.inl (hm' (i, n)))))

private theorem upper : sigmaHatCoarseCard ≤ 𝔠 := by
  unfold sigmaHatCoarseCard
  apply le_of_not_gt
  intro h
  generalize hS : {κ : Cardinal.{0} | ∃ A : Set (Set ℕ), #A = κ ∧ (∀ a ∈ A, a.Infinite) ∧
    ∀ E : Set (ℕ × ℕ), IsFinitaryEntourage E → ∃ a ∈ A, ∃ b ∈ A, IsESeparatedNat E a b} = S at h
  rcases S.eq_empty_or_nonempty with rfl | hs
  · rw [Cardinal.sInf_empty] at h
    exact Cardinal.continuum_pos.le.not_gt h
  obtain ⟨κ, hk⟩ := hs
  have hlt := h.trans_le (csInf_le' hk)
  rw [← hS] at hk
  obtain ⟨A, rfl, _⟩ := hk
  exact hlt.not_ge ((Cardinal.mk_set_le _).trans_eq Cardinal.mk_set_nat)

/-- Under CH the proposed strict comparison fails (TBE-OP-3400). -/
public theorem comparison (hc : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ BanakhProtasovDownUpCellLtSigmaHatStrict :=
  (upper.trans (hc.le.trans lower)).not_gt

end TopologyByExample.OpenProblems.Resolved.CoarseAlternatingPaths
