/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# Diagonalizing against star-Menger selections in a Ψ-space

For a continuum-sized almost disjoint family, label the added points by sequences of
finite sets of centers. Give every label uncountably many copies. At each stage an
added point can avoid the full neighborhoods of the finitely many centers on its label
unless it is itself a center. Some copy escapes all the chosen centers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Cardinal TopologicalSpace
open TopologyByExample.CardinalCharacteristics TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Resolved.PsiStarDiagonal

open SpmAndArxivSurveys

variable {A : Set (Set ℕ)}

private def block (a : A) (F : Finset ℕ) : Set (ℕ ⊕ A) :=
  {Sum.inr a} ∪ {x | ∃ n ∈ a.val, n ∉ F ∧ x = Sum.inl n}

private def full : ℕ ⊕ A → Set (ℕ ⊕ A)
  | .inl n => {Sum.inl n}
  | .inr a => block a ∅

private theorem avoid (h : IsMADFamily A) (a : A) (s : Finset (ℕ ⊕ A)) :
    ∃ F : Finset ℕ, Sum.inr a ∉ s → ∀ x ∈ s, Disjoint (full x) (block a F) := by
  classical
  by_cases ha : Sum.inr a ∈ s
  · exact ⟨∅, fun hn => (hn ha).elim⟩
  let bad (x : ℕ ⊕ A) := a.val ∩ (Sum.inl ⁻¹' full x)
  have hf (x : ℕ ⊕ A) (hx : x ∈ s) : (bad x).Finite := by
    cases x with
    | inl n => exact (finite_singleton n).subset fun _ hy => Sum.inl.inj hy.2
    | inr b =>
      have hne : a.val ≠ b.val := fun he => ha ((Subtype.ext he : a = b).symm ▸ hx)
      apply (show (a.val ∩ b.val).Finite from h.2.1.2 _ a.property _ b.property hne).subset
      rintro n ⟨hn, hu | ⟨m, hm, _, he⟩⟩
      · cases hu
      exact ⟨hn, Sum.inl.inj he ▸ hm⟩
  have hb : (⋃ x ∈ s, bad x).Finite := s.finite_toSet.biUnion hf
  refine ⟨hb.toFinset, fun _ x hx => disjoint_left.mpr ?_⟩
  rintro y hy (he | ⟨n, hn, hnF, rfl⟩)
  · change y = Sum.inr a at he
    subst y
    cases x with
    | inl n => cases hy
    | inr b =>
      rcases hy with heq | ⟨_, _, _, heq⟩
      · exact ha ((show Sum.inr a = Sum.inr b from heq).symm ▸ hx)
      · cases heq
  · exact hnF (hb.mem_toFinset.mpr (mem_iUnion₂.mpr ⟨x, hx, hn, hy⟩))

private theorem labels (hc : #A = 𝔠) :
    ∃ p : A → ℕ → Finset (ℕ ⊕ A), ∀ s, ∃ a, p a = s ∧ ∀ n, Sum.inr a ∉ s n := by
  have hcard : #((ℕ → Finset (ℕ ⊕ A)) × A) = #A := by
    simp only [mk_prod, mk_arrow, mk_finset_of_infinite, mk_sum, lift_id, mk_nat, hc,
      aleph0_add_continuum, continuum_power_aleph0, Cardinal.mul_eq_self aleph0_le_continuum]
  obtain ⟨e⟩ := Cardinal.eq.mp hcard
  refine ⟨fun a => (e.symm a).1, fun s => ?_⟩
  have hs : (⋃ n, (s n : Set (ℕ ⊕ A))).Countable := countable_iUnion fun n => (s n).countable_toSet
  have hex : ∃ b : A, Sum.inr (e (s, b)) ∉ ⋃ n, (s n : Set (ℕ ⊕ A)) := by
    by_contra! hf
    have hin : Function.Injective (fun b : A => (Sum.inr (e (s, b)) : ℕ ⊕ A)) :=
      fun _ _ he => (Prod.mk.inj (e.injective (Sum.inr.inj he))).2
    have hb := hs.mono (range_subset_iff.mpr hf)
    have hle := le_aleph0_iff_set_countable.mpr hb
    rw [mk_range_eq _ hin, hc] at hle
    exact aleph0_lt_continuum.not_ge hle
  obtain ⟨b, hb⟩ := hex
  exact ⟨e (s, b), by simp, fun n hn => hb (mem_iUnion.mpr ⟨n, hn⟩)⟩

/-- A continuum-sized MAD family cannot have a star-Menger Ψ-space. -/
theorem obstruction (h : IsMADFamily A) (hc : #A = 𝔠) :
    ¬ @IsStarMengerSpace (ℕ ⊕ A) (psiSpaceTopology A) := by
  classical
  let : TopologicalSpace (ℕ ⊕ A) := psiSpaceTopology A
  have : Infinite A := h.1.to_subtype
  obtain ⟨p, hp⟩ := labels hc
  choose F hF using fun (n : ℕ) (a : A) => avoid h a (p a n)
  let V (n : ℕ) : ℕ ⊕ A → Set (ℕ ⊕ A) := Sum.elim (fun k => {Sum.inl k}) (fun a => block a (F n a))
  have unique (n : ℕ) (x : ℕ ⊕ A) (a : A) (hx : Sum.inr a ∈ V n x) : x = .inr a := by
    cases x with
    | inl k => cases hx
    | inr b =>
      rcases hx with he | ⟨_, _, _, he⟩
      · exact Eq.symm he
      · cases he
  have cover (n : ℕ) : IsOpenCover (range (V n)) := by
    refine ⟨⟨range_nonempty _, fun x => ⟨V n x, mem_range_self x, ?_⟩, ?_⟩, ?_⟩
    · cases x with
      | inl k => rfl
      | inr a => exact .inl rfl
    · rintro ⟨x, hx⟩
      obtain ⟨a, b, hne⟩ := exists_pair_ne A
      exact hne (Sum.inr.inj ((unique n x a (by rw [hx]; trivial)).symm.trans
        (unique n x b (by rw [hx]; trivial))))
    · rintro _ ⟨x, rfl⟩
      cases x with
      | inl k => exact isOpen_generateFrom_of_mem (.inl ⟨k, rfl⟩)
      | inr a => exact isOpen_generateFrom_of_mem (.inr ⟨a, F n a, rfl⟩)
  intro hs
  obtain ⟨L, hl, hstar⟩ := hs _ cover
  let s (n : ℕ) := (L n).image (Function.invFun (V n))
  obtain ⟨a, ha, hn⟩ := hp s
  obtain ⟨n, _, ⟨x, rfl⟩, hx, U, hu, hi⟩ := hstar (Sum.inr a)
  have he := unique n x a hx
  subst x
  let y := Function.invFun (V n) U
  have hy : V n y = U := Function.invFun_eq (hl n U hu)
  have hy' : y ∈ s n := Finset.mem_image.mpr ⟨U, hu, rfl⟩
  have hsub : U ⊆ full y := by
    rw [← hy]
    cases y with
    | inl k => exact Subset.rfl
    | inr b =>
      rintro _ (he | ⟨k, hk, _, rfl⟩)
      · exact Or.inl he
      · exact Or.inr ⟨k, hk, by simp, rfl⟩
  obtain ⟨z, hz, hv⟩ := hi
  exact disjoint_left.mp (hF n a (by rw [ha]; exact hn n) y (by rw [ha]; exact hy'))
    (hsub hz) hv

/-- TBE-OP-2633. Under CH every MAD family has cardinality continuum. -/
theorem noExample (hc : (𝔠 : Cardinal.{0}) = ℵ₁) : ¬ SpmStarMengerPsiSpaceCardAtLeastD := by
  rintro ⟨A, h, _, hs⟩
  exact obstruction h (le_antisymm ((mk_set_le _).trans_eq mk_set_nat)
    (hc.le.trans (aleph_one_le_almostDisjointNumber.trans
      (almostDisjointNumber_le_of_witness h)))) hs

end TopologyByExample.OpenProblems.Resolved.PsiStarDiagonal
