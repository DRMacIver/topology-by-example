/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerBranchFamilySelect

/-!
# Avoidance by late tuples of distinct branches

Induction on the number of slots suffices. For each possible last slot
and each prefix, remove the exceptional indices for the derivative at
that cone. At the largest index in a tuple the corresponding section
was therefore avoidable, so the whole tuple misses the given set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.BranchTests.Selection

theorem mk_union_le_continuum {X : Type} {s t : Set X} (hs : #s ≤ 𝔠) (ht : #t ≤ 𝔠) :
    #(s ∪ t : Set X) ≤ 𝔠 :=
  (mk_union_le s t).trans ((add_le_add hs ht).trans_eq (add_eq_self aleph0_le_continuum))

theorem mk_iUnion_le_continuum {X J : Type} {s : J → Set X} (hj : #J ≤ 𝔠)
    (hs : ∀ j, #(s j) ≤ 𝔠) : #(⋃ j, s j) ≤ 𝔠 :=
  (mk_iUnion_le _).trans ((mul_le_mul' hj (ciSup_le' hs)).trans_eq continuum_mul_self)

theorem Sequence.avoid (u : Sequence) {n : ℕ} (E : Set (Fin n → Branch)) (hE : Thin E) :
    ∃ bad : Set Stage, #bad ≤ 𝔠 ∧ ∀ x : Fin n → Stage,
      Injective x → (∀ t, x t ∉ bad) → (fun t ↦ u.branch (x t)) ∉ E := by
  induction n with
  | zero =>
    refine ⟨∅, by simp, fun x _ _ hx ↦ ?_⟩
    obtain ⟨_, _, -, -, he⟩ := hE (Classical.arbitrary I) (fun t ↦ u.branch (x t))
    exact he _ (fun t ↦ Fin.elim0 t) hx
  | succ n ih =>
    let D := record E
    obtain ⟨a, ha⟩ := u.onto D
    have h (p : Fin (n + 1) × Prefix) :=
      ih _ (thin_derivative D p.1 p.2 hE.record)
    choose s hs hex using h
    let bad := Iic a ∪ ⋃ p, s p
    have hb : #bad ≤ 𝔠 := mk_union_le_continuum
      (mk_Iic_succOrdIdx_le aleph0_le_continuum a)
      (mk_iUnion_le_continuum (mk_pair_le (mk_le_aleph0.trans aleph0_le_continuum)
        mk_prefix_le) hs)
    refine ⟨bad, hb, fun x hx hg hmem ↦ ?_⟩
    obtain ⟨t, -, ht⟩ := Finset.univ.exists_max_image x Finset.univ_nonempty
    have hta : a < x t := lt_of_not_ge fun he ↦ hg t (Or.inl he)
    have hlt (k : Fin n) : x (t.succAbove k) < x t :=
      lt_of_le_of_ne (ht _ (Finset.mem_univ _)) (hx.ne (Fin.succAbove_ne _ _))
    let y (k : Fin n) : Iio (x t) := ⟨x (t.succAbove k), hlt k⟩
    let z (k : Fin n) := u.branch (y k).val
    have hy : Avoidable (fiber D t z) := by
      apply avoidable_of_no_cone
      intro p
      exact hex (t, p) (x ∘ t.succAbove) (hx.comp Fin.succAbove_right_injective)
        (fun k hk ↦ hg _ (Or.inr (mem_iUnion.mpr ⟨(t, p), hk⟩)))
    have hn : u.branch (x t) ∉ fiber D t z := by
      rw [← ha] at hy ⊢
      exact u.avoids _ _ hta t y hy
    apply hn
    change passes D (put t (u.branch (x t)) z)
    have eq : put t (u.branch (x t)) z = fun k ↦ u.branch (x k) := by
      funext k
      rcases t.eq_self_or_eq_succAbove k with rfl | ⟨i, rfl⟩
      · exact put_self ..
      · exact put_other ..
    rw [eq]
    exact passes_record hmem

/-- The level coloring takes arbitrarily large values above any cutoff. -/
def Unbounded (color : I → ℕ) : Prop := ∀ i n, ∃ j > i, n ≤ color j

theorem exists_color : ∃ color : I → ℕ, Unbounded color := by
  have he : #(I × ℕ) = #I := by
    rw [mk_prod, lift_id, lift_id, mk_nat, mul_eq_max (aleph0_le_mk I) le_rfl,
      max_eq_left (aleph0_le_mk I)]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  refine ⟨fun j ↦ (e.symm j).2, fun i n ↦ ?_⟩
  have h : ∃ k, i < e (k, n) := by
    by_contra! hn
    let f (k : I) : Iic i := ⟨e (k, n), hn k⟩
    have hf : Injective f := fun _ _ h ↦
      congrArg Prod.fst (e.injective (congrArg Subtype.val h))
    exact (mk_Iic_lt i (by rw [NodeTree.mk_coord, Ordinal.type_toType])
      (aleph0_le_mk I)).not_ge (mk_le_of_injective hf)
  obtain ⟨k, hk⟩ := h
  exact ⟨e (k, n), hk, by simp⟩

variable {color : I → ℕ} {n : ℕ}

/-- Split every coordinate at the same high level to find two separate
subboxes, one of which misses the set. -/
theorem thin_of_no_pair (hc : Unbounded color) (N : ℕ)
    (E : Set (Fin (n + 1) → Branch))
    (h : ∀ x ∈ E, ∀ y ∈ E, x ≠ y → (∀ t, High color N (x t) (y t)) → False) :
    Thin E := by
  intro i x
  obtain ⟨j, hj, hN⟩ := hc i N
  let b (v : Bool) (t : Fin (n + 1)) : Branch := fun k ↦ if k = j then v else x t k
  have hs (v : Bool) (t : Fin (n + 1)) : Agree i (b v t) (x t) :=
    fun k hk ↦ ite_eq_right (hk.trans_lt hj).ne
  suffices he : ∃ v, ∀ z : Fin (n + 1) → Branch,
      (∀ t, Agree j (z t) (b v t)) → z ∉ E by
    obtain ⟨v, hv⟩ := he
    exact ⟨j, b v, hj.le, hs v, hv⟩
  by_contra! hn
  obtain ⟨y, hy, hym⟩ := hn false
  obtain ⟨z, hz, hzm⟩ := hn true
  have hne (t) : y t j ≠ z t j := by rw [hy t j le_rfl, hz t j le_rfl]; simp [b]
  have heq (t) (k) (hk : k < j) : y t k = z t k := by
    rw [hy t k hk.le, hz t k hk.le]
    simp [b, hk.ne]
  apply h y hym z hzm (fun eq ↦ hne 0 (congrFun (congrFun eq 0) j))
  intro t k hprev hd
  rcases lt_trichotomy k j with hlt | rfl | hgt
  · exact (hd (heq t k hlt)).elim
  · exact hN
  · exact (hne t (hprev j hgt)).elim

end TopologyByExample.Cardinals.BranchTests.Selection
