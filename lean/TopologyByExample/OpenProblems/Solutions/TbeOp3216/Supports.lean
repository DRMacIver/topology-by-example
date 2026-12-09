/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3216.Defs

/-!
# Supports of points under a pointwise uniformly continuous map of function spaces

Let `P` and `Q` be pseudocompact and `Φ : C_p(P) → C_p(Q)`. For a point `q` of `StoneCech Q`
we study the families `A_n(q)` (`InA`) and `A(q)` (`InAny`) and the support `supp Φ q`. We show:

* `A_n(q)` grows with `n` and is closed upwards among closed sets;
* `A(q)` is closed under finite intersections (`InA.inter`);
* if `Φ` is a bijection, the empty set is not in `A(q)` (`not_inA_empty`);
* if `Φ` is pointwise uniformly continuous, for `y ∈ Q` the family `A(y)` contains the image of
  a finite subset of `P` (`exists_inA_image_finset`);
* the points `q` for which `A_n(q)` contains a set of at most `m` points form a closed set
  (`isClosed_setOf_inA_range`), so by a Hewitt-type argument every `A(q)` contains a finite set
  (`exists_finite_inAny`);
* consequently `supp Φ q` belongs to `A(q)`, is finite and nonempty, and lies in the image of `P`
  when `q` does (`inAny_supp`, `supp_finite`, `supp_nonempty`, `supp_unit_subset`).

The statements and most arguments follow M. Krupski, *On κ-pseudocompactess and uniform
homeomorphisms of function spaces*, arXiv:2211.13266, Proposition 2.1, Lemmas 2.3 and 2.5 and
Corollary 2.4. Two simplifications are the agents' own: in place of the Vietoris hyperspace we use
`m`-tuples of points, and the support is first shown to belong to `A(q)` (by intersecting a
finite member of `A(q)` with finitely many other members, as in the paper), so that its
nonemptiness follows from `∅ ∉ A(q)` without the paper's compactness argument.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpVol4

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3216

variable {P Q : Type} [TopologicalSpace P] [TopologicalSpace Q]
  [PseudocompactSpace P] [PseudocompactSpace Q]

/-- `A_n(q)` grows with `n`. -/
theorem InA.mono_nat {Φ : CpSpace P → CpSpace Q} {n m : ℕ} {q : StoneCech Q}
    {K : Set (StoneCech P)} (h : InA Φ n q K) (hnm : n ≤ m) : InA Φ m q K :=
  ⟨h.1, fun f g hfg => (h.2 f g hfg).trans (by exact_mod_cast hnm)⟩

/-- A closed set containing a member of `A_n(q)` is in `A_n(q)`. -/
theorem InA.mono_set {Φ : CpSpace P → CpSpace Q} {n : ℕ} {q : StoneCech Q}
    {K L : Set (StoneCech P)} (h : InA Φ n q K) (hKL : K ⊆ L) (hL : IsClosed L) :
    InA Φ n q L :=
  ⟨hL, fun f g hfg => h.2 f g fun x hx => hfg x (hKL hx)⟩

/-- For a bijection `Φ`, the empty set is in no `A_n(q)`. -/
theorem not_inA_empty (Φ : CpSpace P ≃ CpSpace Q) (n : ℕ) (q : StoneCech Q) :
    ¬ InA Φ n q ∅ := by
  rintro ⟨-, h⟩
  have := h (Φ.symm (constCp ((n : ℝ) + 1))) (Φ.symm (constCp 0)) (by simp)
  simp only [Equiv.apply_symm_apply, ext_constCp, sub_zero] at this
  rw [abs_of_pos (by positivity)] at this
  linarith

/-- Krupski's Lemma 2.5, first part: `A(q)` is closed under intersections. -/
theorem InA.inter {Φ : CpSpace P → CpSpace Q} {n₁ n₂ : ℕ} {q : StoneCech Q}
    {K₁ K₂ : Set (StoneCech P)} (h₁ : InA Φ n₁ q K₁) (h₂ : InA Φ n₂ q K₂) :
    InA Φ (n₁ + n₂) q (K₁ ∩ K₂) := by
  refine ⟨h₁.1.inter h₂.1, fun f g hfg => ?_⟩
  set U : Set (StoneCech P) := {x | |ext f x - ext g x| < 1} with hU
  have hUo : IsOpen U :=
    isOpen_lt (continuous_abs.comp ((continuous_ext f).sub (continuous_ext g))) continuous_const
  obtain ⟨u, hu, hu0, hu1, hu01⟩ := exists_urysohn (h₂.1.sdiff hUo) h₁.1
    (by
      rw [Set.disjoint_left]
      rintro x ⟨hx2, hxU⟩ hx1
      exact hxU (hfg x ⟨hx1, hx2⟩))
  have hH : Continuous fun x => u x * (ext f x - ext g x) + ext g x :=
    (hu.mul ((continuous_ext f).sub (continuous_ext g))).add (continuous_ext g)
  set h := ofBeta hH
  have e1 := h₁.2 f h (fun x hx => by
    rw [ext_ofBeta, hu1 hx, Pi.one_apply]; simp)
  have e2 := h₂.2 h g (fun x hx => by
    rw [ext_ofBeta]
    simp only [add_sub_cancel_right, abs_mul]
    by_cases hxU : x ∈ U
    · rw [abs_of_nonneg (hu01 x).1]
      exact lt_of_le_of_lt (mul_le_of_le_one_left (abs_nonneg _) (hu01 x).2) hxU
    · rw [hu0 ⟨hx, hxU⟩, Pi.zero_apply]; simp)
  calc |ext (Φ f) q - ext (Φ g) q|
      ≤ |ext (Φ f) q - ext (Φ h) q| + |ext (Φ h) q - ext (Φ g) q| := abs_sub_le _ _ _
    _ ≤ n₁ + n₂ := add_le_add e1 e2
    _ = ((n₁ + n₂ : ℕ) : ℝ) := by push_cast; ring

/-- `A(q)` is closed under binary intersections. -/
theorem InAny.inter {Φ : CpSpace P → CpSpace Q} {q : StoneCech Q} {K₁ K₂ : Set (StoneCech P)}
    (h₁ : InAny Φ q K₁) (h₂ : InAny Φ q K₂) : InAny Φ q (K₁ ∩ K₂) :=
  let ⟨_, h₁⟩ := h₁
  let ⟨_, h₂⟩ := h₂
  ⟨_, h₁.inter h₂⟩

/-- `A(q)` is closed under finite intersections. -/
theorem InAny.inter_biInter_finset {ι : Type*} {Φ : CpSpace P → CpSpace Q} {q : StoneCech Q}
    {L : Set (StoneCech P)} (hL : InAny Φ q L) {K : ι → Set (StoneCech P)} (s : Finset ι)
    (hK : ∀ i ∈ s, InAny Φ q (K i)) : InAny Φ q (L ∩ ⋂ i ∈ s, K i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using hL
  | insert a s _ ih =>
    rw [Finset.set_biInter_insert, ← inter_assoc, inter_right_comm]
    exact (ih fun i hi => hK i (Finset.mem_insert_of_mem hi)).inter
      (hK a (Finset.mem_insert_self a s))

/-- `A(q)` is closed under finite intersections, indexed by a finite set. -/
theorem InAny.inter_biInter {ι : Type*} {Φ : CpSpace P → CpSpace Q} {q : StoneCech Q}
    {L : Set (StoneCech P)} (hL : InAny Φ q L) {K : ι → Set (StoneCech P)} {s : Set ι}
    (hs : s.Finite) (hK : ∀ i ∈ s, InAny Φ q (K i)) : InAny Φ q (L ∩ ⋂ i ∈ s, K i) := by
  have := hL.inter_biInter_finset hs.toFinset (K := K) (fun i hi => hK i (by simpa using hi))
  simpa using this

/-- Krupski's Proposition 2.1: for a pointwise uniformly continuous `Φ` and `y ∈ Q`, some
`A_n(y)` contains the image of a finite subset of `P`. -/
theorem exists_inA_image_finset {Φ : CpSpace P → CpSpace Q}
    (hΦ : IsPointwiseUniformContinuous Φ) (y : Q) :
    ∃ (n : ℕ) (F : Finset P), InA Φ n (stoneCechUnit y) (stoneCechUnit '' (F : Set P)) := by
  obtain ⟨F, δ, hδ, hF⟩ := hΦ {y} 1 one_pos
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / δ)
  have hn0 : (0 : ℝ) < n := lt_trans (by positivity) hn
  have hnδ : 1 / (n : ℝ) < δ := by
    rw [div_lt_iff₀ hn0]; rw [div_lt_iff₀ hδ] at hn; linarith
  refine ⟨n, F, (F.finite_toSet.image _).isClosed, fun f g hfg => ?_⟩
  simp only [ext_unit]
  -- the segment from `f` to `g`
  let c : ℝ → CpSpace P := fun t =>
    ⟨fun x => f.val x + t * (g.val x - f.val x),
      f.property.add (continuous_const.mul (g.property.sub f.property))⟩
  have hc0 : c 0 = f := Subtype.ext (funext fun x => by simp [c])
  have hc1 : c 1 = g := Subtype.ext (funext fun x => by simp [c])
  have step : ∀ k : ℕ, |(Φ (c (k / n))).val y - (Φ (c ((k + 1 : ℕ) / n))).val y| < 1 := by
    intro k
    refine hF _ _ (fun x hx => ?_) y (Finset.mem_singleton_self y)
    have hx' := hfg (stoneCechUnit x) (mem_image_of_mem _ hx)
    simp only [ext_unit] at hx'
    have : (c (k / n)).val x - (c ((k + 1 : ℕ) / n)).val x = 1 / n * (f.val x - g.val x) := by
      simp only [c]; push_cast; field_simp; ring
    rw [this, abs_mul, abs_of_pos (by positivity)]
    calc 1 / (n : ℝ) * |f.val x - g.val x| ≤ 1 / n * 1 :=
          mul_le_mul_of_nonneg_left hx'.le (by positivity)
      _ < δ := by simpa using hnδ
  have tele : ∀ k : ℕ, |(Φ (c 0)).val y - (Φ (c (k / n))).val y| ≤ k := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      calc |(Φ (c 0)).val y - (Φ (c ((k + 1 : ℕ) / n))).val y|
          ≤ |(Φ (c 0)).val y - (Φ (c (k / n))).val y|
            + |(Φ (c (k / n))).val y - (Φ (c ((k + 1 : ℕ) / n))).val y| := abs_sub_le _ _ _
        _ ≤ k + 1 := add_le_add ih (step k).le
        _ = ((k + 1 : ℕ) : ℝ) := by push_cast; ring
  have := tele n
  rwa [div_self hn0.ne', hc0, hc1] at this

/-- Krupski's Lemma 2.3, with `m`-tuples in place of the Vietoris hyperspace: the points `q` for
which `A_n(q)` contains a set of at most `m` points form a closed set. -/
theorem isClosed_setOf_inA_range (Φ : CpSpace P → CpSpace Q) (n m : ℕ) :
    IsClosed {q : StoneCech Q | ∃ x : Fin m → StoneCech P, InA Φ n q (range x)} := by
  set Z : Set (StoneCech Q × (Fin m → StoneCech P)) := {z | InA Φ n z.1 (range z.2)} with hZ
  have hZc : IsClosed Z := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    rintro ⟨q, x⟩ hqx
    simp only [hZ, mem_compl_iff, mem_ofPred_eq, InA, (finite_range x).isClosed, true_and,
      not_forall, not_le] at hqx
    obtain ⟨f, g, hfg, hlt⟩ := hqx
    have cf := continuous_ext f
    have cg := continuous_ext g
    refine ⟨{q' | (n : ℝ) < |ext (Φ f) q' - ext (Φ g) q'|} ×ˢ
      {x' | ∀ i, |ext f (x' i) - ext g (x' i)| < 1}, ?_, ?_, ?_⟩
    · rintro ⟨q', x'⟩ ⟨h1, h2⟩ hZ'
      have := hZ'.2 f g (by rintro _ ⟨i, rfl⟩; exact h2 i)
      exact absurd this (not_le.2 h1)
    · refine IsOpen.prod (isOpen_lt continuous_const
        (continuous_abs.comp ((continuous_ext _).sub (continuous_ext _)))) ?_
      simp only [ofPred_forall]
      exact isOpen_iInter_of_finite fun i => isOpen_lt (continuous_abs.comp
        ((cf.comp (continuous_apply i)).sub (cg.comp (continuous_apply i)))) continuous_const
    · exact ⟨hlt, fun i => hfg _ ⟨i, rfl⟩⟩
  have : {q : StoneCech Q | ∃ x : Fin m → StoneCech P, InA Φ n q (range x)} = Prod.fst '' Z := by
    ext q; simp [hZ]
  rw [this]
  exact isClosedMap_fst_of_compactSpace _ hZc

/-- Krupski's Corollary 2.4: every `A(q)` contains a finite set. -/
theorem exists_finite_inAny (Φ : CpSpace P ≃ CpSpace Q) (hΦ : IsPointwiseUniformContinuous ⇑Φ)
    (q : StoneCech Q) : ∃ F : Set (StoneCech P), F.Finite ∧ InAny Φ q F := by
  let C : ℕ → Set (StoneCech Q) := fun k =>
    {q | ∃ x : Fin (Nat.unpair k).2 → StoneCech P, InA Φ (Nat.unpair k).1 q (range x)}
  have hcov := iUnion_eq_univ_of_closed C (fun k => isClosed_setOf_inA_range _ _ _) (fun y => by
    obtain ⟨n, F, hF⟩ := exists_inA_image_finset hΦ y
    have hx : ∃ x : Fin F.card → StoneCech P, InA Φ n (stoneCechUnit y) (range x) := by
      refine ⟨fun i => stoneCechUnit (F.equivFin.symm i).val, ?_⟩
      convert hF using 1
      ext z
      constructor
      · rintro ⟨i, rfl⟩; exact ⟨_, (F.equivFin.symm i).property, rfl⟩
      · rintro ⟨a, ha, rfl⟩; exact ⟨F.equivFin ⟨a, ha⟩, by simp⟩
    refine ⟨Nat.pair n F.card, ?_⟩
    change ∃ x : Fin (Nat.unpair (Nat.pair n F.card)).2 → StoneCech P,
      InA Φ (Nat.unpair (Nat.pair n F.card)).1 (stoneCechUnit y) (range x)
    rwa [Nat.unpair_pair])
  have hq : q ∈ ⋃ k, C k := hcov ▸ mem_univ q
  obtain ⟨k, x, hx⟩ := mem_iUnion.1 hq
  exact ⟨range x, finite_range x, _, hx⟩

/-- The support of `q` lies in every member of `A(q)`. -/
theorem supp_subset_of_inAny {Φ : CpSpace P → CpSpace Q} {q : StoneCech Q}
    {K : Set (StoneCech P)} (h : InAny Φ q K) : supp Φ q ⊆ K :=
  sInter_subset_of_mem h

/-- Krupski's Lemma 2.5: the support of `q` belongs to `A(q)`. -/
theorem inAny_supp (Φ : CpSpace P ≃ CpSpace Q) (hΦ : IsPointwiseUniformContinuous ⇑Φ)
    (q : StoneCech Q) : InAny Φ q (supp Φ q) := by
  obtain ⟨F, hF, hFA⟩ := exists_finite_inAny Φ hΦ q
  have h : ∀ x ∈ F \ supp Φ q, ∃ K, InAny Φ q K ∧ x ∉ K := fun x hx => by
    have := hx.2
    simp only [supp, mem_sInter, mem_ofPred_eq, not_forall] at this
    obtain ⟨K, hK, hxK⟩ := this
    exact ⟨K, hK, hxK⟩
  choose! K hK hxK using h
  have heq : supp Φ q = F ∩ ⋂ x ∈ F \ supp Φ q, K x := by
    apply Subset.antisymm
    · exact subset_inter (supp_subset_of_inAny hFA)
        (subset_iInter₂ fun x hx => supp_subset_of_inAny (hK x hx))
    · intro z ⟨hzF, hz⟩
      by_contra hzs
      exact hxK z ⟨hzF, hzs⟩ (mem_iInter₂.1 hz z ⟨hzF, hzs⟩)
  rw [heq]
  exact hFA.inter_biInter hF.sdiff (fun x hx => hK x hx)

/-- The support of `q` is finite. -/
theorem supp_finite (Φ : CpSpace P ≃ CpSpace Q) (hΦ : IsPointwiseUniformContinuous ⇑Φ)
    (q : StoneCech Q) : (supp Φ q).Finite :=
  let ⟨_, hF, hFA⟩ := exists_finite_inAny Φ hΦ q
  hF.subset (supp_subset_of_inAny hFA)

/-- The support of `q` is nonempty. -/
theorem supp_nonempty (Φ : CpSpace P ≃ CpSpace Q) (hΦ : IsPointwiseUniformContinuous ⇑Φ)
    (q : StoneCech Q) : (supp Φ q).Nonempty := by
  rw [← ne_empty_iff_nonempty]
  intro h
  obtain ⟨n, hn⟩ := inAny_supp Φ hΦ q
  rw [h] at hn
  exact not_inA_empty Φ n q hn

/-- The support of a point of `Q` lies in the image of `P`. -/
theorem supp_unit_subset (Φ : CpSpace P ≃ CpSpace Q) (hΦ : IsPointwiseUniformContinuous ⇑Φ)
    (y : Q) : supp Φ (stoneCechUnit y) ⊆ range stoneCechUnit := by
  obtain ⟨n, F, hF⟩ := exists_inA_image_finset hΦ y
  exact (supp_subset_of_inAny ⟨n, hF⟩).trans (image_subset_range _ _)

end TopologyByExample.OpenProblems.Solutions.TbeOp3216
