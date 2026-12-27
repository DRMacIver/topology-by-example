/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.DualCard
public import TopologyByExample.Theorems.BanachCK.PsiAtoms
import TopologyByExample.Operators.OnePoint

/-!
# Counting function spaces of almost disjoint families

A subfamily B of a fixed almost disjoint family D can be recovered from the
traces on the natural numbers of functions vanishing at infinity on Ψ(B).
If these functions are the image of a fixed normed space E under a bounded
linear map, one sequence of elements of the dual of E therefore determines B.

For E itself the continuous functions on the compactification of a Ψ-space,
the dual has size continuum. This bounds the number of different subfamilies
that give quotients of E, including all those giving isomorphic copies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter _root_.OnePoint
open Cardinal hiding univ
open scoped ZeroAtInfty

namespace TopologyByExample

namespace CardinalCharacteristics

/-- A subfamily of an almost disjoint family is almost disjoint. -/
theorem IsAlmostDisjointFamily.of_subset {D A : Set (Set ℕ)}
    (hd : IsAlmostDisjointFamily D) (ha : A ⊆ D) : IsAlmostDisjointFamily A :=
  ⟨fun x hx ↦ hd.1 x (ha hx), fun x hx y hy ↦ hd.2 x (ha hx) y (ha hy)⟩

end CardinalCharacteristics

namespace PsiSpace

open BanachCK CardinalCharacteristics

/-- Cardinality of a Ψ-space, with no almost disjointness hypothesis. -/
theorem mk_psiSpace (A : Set (Set ℕ)) : #(PsiSpace A) = ℵ₀ + #A := by
  let e : PsiSpace A ≃ ℕ ⊕ A :=
    { toFun := fun x ↦ match x with
        | nat n => Sum.inl n
        | point a => Sum.inr a
      invFun := Sum.elim nat point
      left_inv := by rintro (_ | _) <;> rfl
      right_inv := by rintro (_ | _) <;> rfl }
  rw [mk_congr e, mk_sum, lift_id, mk_nat, lift_id]

/-- Every Ψ-space on the naturals has size at most the continuum. -/
theorem mk_psiSpace_le_continuum (A : Set (Set ℕ)) : #(PsiSpace A) ≤ 𝔠 := by
  have h : #A ≤ 𝔠 := (mk_le_of_injective Subtype.val_injective).trans_eq mk_set_nat
  rw [mk_psiSpace]
  exact (add_le_add le_rfl h).trans_eq aleph0_add_continuum

/-- The dual of every compactified almost disjoint family space has size continuum. -/
theorem mk_onePoint_dual {A : Set (Set ℕ)} (ha : CardinalCharacteristics.IsAlmostDisjointFamily A) :
    #(C(OnePoint (PsiSpace A), ℝ) →L[ℝ] ℝ) = 𝔠 := by
  have : T2Space (PsiSpace A) := t2Space ha.2
  have hm : #(OnePoint (PsiSpace A)) ≤ 𝔠 := by
    change #(Option (PsiSpace A)) ≤ 𝔠
    rw [mk_option]
    exact (add_le_add (mk_psiSpace_le_continuum A) one_le_aleph0).trans_eq continuum_add_aleph0
  rw [mk_dual]
  exact max_eq_left ((power_le_power_right hm).trans_eq continuum_power_aleph0)

variable {D B : Set (Set ℕ)} (hd : CardinalCharacteristics.IsAlmostDisjointFamily D)

include hd in
/-- A subfamily can be read off from the traces of functions vanishing at infinity. -/
theorem mem_iff_exists_indicator_trace (hs : B ⊆ D) {d : Set ℕ} (hD : d ∈ D) :
    d ∈ B ↔ ∃ f : C₀(PsiSpace B, ℝ), ∀ n, f (nat n) = d.indicator (fun _ ↦ (1 : ℝ)) n := by
  classical
  have hb := hd.of_subset hs
  have : T2Space (PsiSpace B) := t2Space hb.2
  constructor
  · exact fun h ↦ ⟨branchIndicator ⟨d, h⟩, branchIndicator_nat _⟩
  rintro ⟨f, hf⟩
  by_contra hn
  obtain ⟨F, -, ht⟩ := exists_tail_approximation hb.2 f zero_lt_one
  have hav : ∀ᶠ n in atTop, ∀ a ∈ F, n ∉ d ∩ a.val := by
    refine (eventually_all_finset F).mpr fun a _ ↦ ?_
    rw [← Nat.cofinite_eq_atTop]
    have hi : (d ∩ a.val).Finite := hd.2 d hD _ (hs a.property) (fun h ↦ hn (h.symm ▸ a.property))
    exact hi.eventually_cofinite_notMem
  obtain ⟨N, hN⟩ := eventually_atTop.1 (ht.and hav)
  obtain ⟨n, hnd, hnN⟩ := (hd.1 _ hD).exists_gt N
  obtain ⟨hc, ha⟩ := hN n hnN.le
  rw [hf, indicator_of_mem hnd, Finset.sum_eq_zero, sub_zero, abs_one] at hc
  · exact lt_irrefl _ hc
  exact fun a haF ↦ indicator_of_notMem (fun h ↦ ha a haF ⟨hnd, h⟩) _

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {I : Type} {A : I → Set (Set ℕ)}

include hd in
/-- Each possible quotient is determined by a sequence of bounded functionals. -/
theorem mk_le_of_surjective_c0 (hs : ∀ i, A i ⊆ D) (hi : Function.Injective A)
    (he : ∀ i, ∃ T : E →L[ℝ] C₀(PsiSpace (A i), ℝ), Function.Surjective T) :
    #I ≤ #(E →L[ℝ] ℝ) ^ ℵ₀ := by
  classical
  choose T ht using he
  let rows (i : I) (n : ℕ) := (C0.eval (nat n)).comp (T i)
  have mem (i : I) {d : Set ℕ} (hD : d ∈ D) :
      d ∈ A i ↔ ∃ x, ∀ n, rows i n x = d.indicator (fun _ ↦ (1 : ℝ)) n := by
    rw [mem_iff_exists_indicator_trace hd (hs i) hD]
    constructor
    · rintro ⟨f, hf⟩
      obtain ⟨x, rfl⟩ := ht i f
      exact ⟨x, hf⟩
    exact fun ⟨x, hx⟩ ↦ ⟨T i x, hx⟩
  have inj : Function.Injective rows := by
    intro i j hij
    apply hi
    ext d
    by_cases hD : d ∈ D
    · rw [mem i hD, mem j hD, hij]
    exact iff_of_false (fun h ↦ hD (hs i h)) (fun h ↦ hD (hs j h))
  simpa only [mk_arrow, lift_id, mk_nat] using mk_le_of_injective inj

include hd in
/-- At most continuum many different subfamilies can give quotients
of any one space of continuous functions on a compactified Ψ-space. -/
theorem mk_le_continuum_of_surjective_onePoint {B : Set (Set ℕ)}
    (hb : CardinalCharacteristics.IsAlmostDisjointFamily B)
    (hs : ∀ i, A i ⊆ D) (hi : Function.Injective A)
    (he : ∀ i, ∃ T : C(OnePoint (PsiSpace B), ℝ) →L[ℝ] C(OnePoint (PsiSpace (A i)), ℝ),
      Function.Surjective T) :
    #I ≤ 𝔠 := by
  have h : #I ≤ #(C(OnePoint (PsiSpace B), ℝ) →L[ℝ] ℝ) ^ ℵ₀ := by
    refine mk_le_of_surjective_c0 hd hs hi fun i ↦ ?_
    have : T2Space (PsiSpace (A i)) := t2Space (hd.of_subset (hs i)).2
    obtain ⟨T, ht⟩ := he i
    let q := (ContinuousLinearMap.snd ℝ ℝ _).comp
      (onePointEquiv (X := PsiSpace (A i))).toContinuousLinearMap
    refine ⟨q.comp T, fun g ↦ ?_⟩
    obtain ⟨f, hf⟩ := ht (C0.extendOnePoint g)
    refine ⟨f, ?_⟩
    rw [ContinuousLinearMap.comp_apply, hf]
    refine ZeroAtInftyContinuousMap.ext fun x ↦ ?_
    change C0.extendOnePoint g x - C0.extendOnePoint g ∞ = g x
    simp
  rwa [mk_onePoint_dual hb, continuum_power_aleph0] at h

end PsiSpace

end TopologyByExample
