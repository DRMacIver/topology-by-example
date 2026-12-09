/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.AddData

/-!
# Continuous liftings are completely additive: `Jcont Φ ⊆ Jca Φ`

For a lifted endomorphism `Φ` of `P(ℕ)/Fin`, every set `A` on whose power set `Φ` has a
continuous lifting also has a completely additive lifting with finite, pairwise disjoint values
vanishing off `A` (`Jcont_subset_Jca`).

The proof: a continuous lifting `F` on `P(A)` gives the continuous approximate homomorphism
`Ψ X = F (X ∩ A)`. Choose stabilising block data (`exists_blockData`) with input super-blocks
`[N j, N (j + 1))` and output cut points `K j`. For a parity `q`, freeze the patterns `P j` in
the super-blocks `j = 2i + 1 + q` and let `X` vary in the super-blocks `j = 2i + 2 + q`; the
resulting map is in block form (output block `[K (2i + 1 + q), K (2i + 3 + q))` depends only on
the input super-block `2i + 2 + q`), so the block lemma `exists_addMap_of_blocks` makes it
completely additive modulo finite sets, and intersecting with the image of the union of the
varying super-blocks gives a completely additive lifting of `Ψ` there (`BlockData.part`). The
two parities and a finite initial segment cover `ℕ`, giving `exists_addMap_of_continuous`; the
values are then cut down to `A` and made disjoint (`mem_Jca_of_addMap`).

B. De Bondt, I. Farah and A. Vignati, *Trivial isomorphisms between reduced products*,
arXiv:2307.06731 (preprint), and I. Farah, *Biba's trick, with applications*, arXiv:2412.09716
(preprint), use this inclusion, quoting it from the literature (Veličković; Farah). The proof
given here is our own elementary argument, written without consulting those sources; it is not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

namespace BlockData

variable {Ψ : Set ℕ → Set ℕ} (D : BlockData Ψ)

/-- The input super-block `[N j, N (j + 1))`. -/
def SB (j : ℕ) : Set ℕ := Ico (D.N j) (D.N (j + 1))

/-- Each point lies in at most one super-block. -/
lemma mem_SB_unique {p j j' : ℕ} (h : p ∈ D.SB j) (h' : p ∈ D.SB j') : j = j' :=
  eq_of_mem_Ico_of_strictMono D.N_mono h h'

/-- Each pattern lies in its super-block. -/
lemma P_sub_SB (j : ℕ) : D.P j ⊆ D.SB j := (D.P_sub j).trans (D.W_sub j)

/-- The varying super-blocks for parity `q`: those of index `2i + 2 + q`. -/
def E (q : ℕ) : Set ℕ := ⋃ i, D.SB (2 * i + 2 + q)

/-- The frozen patterns for parity `q`: those of index `2i + 1 + q`. -/
def U (q : ℕ) : Set ℕ := ⋃ i, D.P (2 * i + 1 + q)

/-- `Ψ` with the input cut down to the varying super-blocks and the frozen patterns added. -/
def Θ (q : ℕ) (X : Set ℕ) : Set ℕ := Ψ ((X ∩ D.E q) ∪ D.U q)

/-- A point of the super-block `j` is varying for parity `q` iff `j = 2i + 2 + q`. -/
lemma mem_E_iff {q p j : ℕ} (hp : p ∈ D.SB j) : p ∈ D.E q ↔ ∃ i, j = 2 * i + 2 + q := by
  simp only [E, mem_iUnion]
  constructor
  · rintro ⟨i, hi⟩
    exact ⟨i, D.mem_SB_unique hp hi⟩
  · rintro ⟨i, rfl⟩
    exact ⟨i, hp⟩

/-- A point of the super-block `j` is frozen for parity `q` iff `j = 2i + 1 + q` and the point
lies in the pattern `P j`. -/
lemma mem_U_iff {q p j : ℕ} (hp : p ∈ D.SB j) :
    p ∈ D.U q ↔ (∃ i, j = 2 * i + 1 + q) ∧ p ∈ D.P j := by
  simp only [U, mem_iUnion]
  constructor
  · rintro ⟨i, hi⟩
    have := D.mem_SB_unique hp (D.P_sub_SB _ hi)
    subst this
    exact ⟨⟨i, rfl⟩, hi⟩
  · rintro ⟨⟨i, rfl⟩, h⟩
    exact ⟨i, h⟩

/-- Frozen patterns and varying super-blocks are disjoint. -/
lemma U_inter_E (q : ℕ) : D.U q ∩ D.E q = ∅ := by
  ext p
  simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
  intro hU hE
  obtain ⟨i, hi⟩ := mem_iUnion.mp hU
  obtain ⟨i', hi'⟩ := (D.mem_E_iff (D.P_sub_SB _ hi)).mp hE
  omega

/-- `Θ q` preserves binary unions modulo finite sets. -/
lemma Θ_union (hΨ : ApproxHom Ψ) (q : ℕ) (X Y : Set ℕ) :
    D.Θ q (X ∪ Y) =* D.Θ q X ∪ D.Θ q Y := by
  have h : ((X ∪ Y) ∩ D.E q) ∪ D.U q = ((X ∩ D.E q) ∪ D.U q) ∪ ((Y ∩ D.E q) ∪ D.U q) := by
    ext p
    simp only [mem_union, mem_inter_iff]
    tauto
  simp only [Θ, h]
  exact hΨ.union _ _

/-- The output block `[K (2i + 1 + q), K (2i + 3 + q))` of `Θ q` depends only on the input
super-block `2i + 2 + q`. -/
lemma Θ_dep (q i : ℕ) (X : Set ℕ) :
    D.Θ q X ∩ Ico (D.K (2 * i + 1 + q)) (D.K (2 * i + 1 + q + 2)) =
      D.Θ q (X ∩ D.SB (2 * i + 2 + q)) ∩ Ico (D.K (2 * i + 1 + q)) (D.K (2 * i + 1 + q + 2)) := by
  have hpat : AgreeOn (D.W (2 * i + 1 + q)) ((X ∩ D.E q) ∪ D.U q) (D.P (2 * i + 1 + q)) := by
    intro p hp
    have hpSB : p ∈ D.SB (2 * i + 1 + q) := D.W_sub _ hp
    have hE : p ∉ D.E q := by
      rw [D.mem_E_iff hpSB]
      rintro ⟨i', hi'⟩
      omega
    rw [mem_union, mem_inter_iff, D.mem_U_iff hpSB]
    simp only [hE, and_false, false_or]
    exact ⟨fun h => h.2, fun h => ⟨⟨i, rfl⟩, h⟩⟩
  have hagree : AgreeOn (Ico (D.N (2 * i + 1 + q)) (D.N (2 * i + 1 + q + 3)))
      ((X ∩ D.E q) ∪ D.U q) (((X ∩ D.SB (2 * i + 2 + q)) ∩ D.E q) ∪ D.U q) := by
    intro p hp
    obtain ⟨j, hj⟩ := exists_mem_Ico_of_strictMono D.N_mono (p := p)
      ((D.N_mono.monotone (Nat.zero_le _)).trans hp.1)
    have hja : 2 * i + 1 + q < j + 1 := D.N_mono.lt_iff_lt.mp (lt_of_le_of_lt hp.1 hj.2)
    have hj3 : j < 2 * i + 1 + q + 3 := D.N_mono.lt_iff_lt.mp (lt_of_le_of_lt hj.1 hp.2)
    simp only [mem_union, mem_inter_iff]
    constructor
    · rintro (⟨hX, hE⟩ | hU)
      · refine Or.inl ⟨⟨hX, ?_⟩, hE⟩
        obtain ⟨i', hi'⟩ := (D.mem_E_iff (q := q) hj).mp hE
        have : j = 2 * i + 2 + q := by omega
        exact this ▸ hj
      · exact Or.inr hU
    · rintro (⟨⟨hX, -⟩, hE⟩ | hU)
      · exact Or.inl ⟨hX, hE⟩
      · exact Or.inr hU
  have h := D.agreeOn_window hpat hagree
  ext p
  simp only [mem_inter_iff]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨(h p h2).1 h1, h2⟩
  · rintro ⟨h1, h2⟩
    exact ⟨(h p h2).2 h1, h2⟩

/-- For each parity `q`, `X ↦ Ψ (X ∩ E q)` has a completely additive lifting with finite
values. -/
theorem part (hΨ : ApproxHom Ψ) (q : ℕ) :
    ∃ g : ℕ → Set ℕ, (∀ m, (g m).Finite) ∧ ∀ X, Ψ (X ∩ D.E q) =* addMap g X := by
  obtain ⟨g, hgfin, -, hgΘ⟩ := exists_addMap_of_blocks (D.Θ_union hΨ q)
    (B := fun i => D.SB (2 * i + 2 + q))
    (O := fun i => Ico (D.K (2 * i + 1 + q)) (D.K (2 * i + 1 + q + 2)))
    (fun i => finite_Ico _ _) (fun i => finite_Ico _ _)
    (fun i i' hii' => disjoint_left.mpr fun p hp hp' => hii' (by
      have := D.mem_SB_unique hp hp'
      omega))
    (fun i i' hii' => disjoint_left.mpr fun p hp hp' => by
      rcases lt_or_gt_of_ne hii' with hlt | hlt
      · have := D.K_mono.monotone (show 2 * i + 1 + q + 2 ≤ 2 * i' + 1 + q by omega)
        exact absurd (lt_of_lt_of_le hp.2 this) (not_lt.mpr hp'.1)
      · have := D.K_mono.monotone (show 2 * i' + 1 + q + 2 ≤ 2 * i + 1 + q by omega)
        exact absurd (lt_of_lt_of_le hp'.2 this) (not_lt.mpr hp.1))
    (M := D.K (1 + q))
    (fun p hp => by
      obtain ⟨j, hj⟩ := exists_mem_Ico_of_strictMono D.K_mono (p := p)
        ((D.K_mono.monotone (Nat.zero_le _)).trans hp)
      have hjq : 1 + q < j + 1 := D.K_mono.lt_iff_lt.mp (lt_of_le_of_lt hp hj.2)
      refine ⟨(j - (1 + q)) / 2, ?_, ?_⟩
      · exact (D.K_mono.monotone (by omega)).trans hj.1
      · exact lt_of_lt_of_le hj.2 (D.K_mono.monotone (by omega)))
    (fun i X => D.Θ_dep q i X)
  refine ⟨fun m => g m ∩ Ψ (D.E q), fun m => (hgfin m).subset inter_subset_left, fun X => ?_⟩
  have h1 : Ψ (X ∩ D.E q) = Ψ (((X ∩ D.E q) ∪ D.U q) ∩ D.E q) := by
    rw [union_inter_distrib_right, inter_assoc, inter_self, U_inter_E, union_empty]
  have h2 : Ψ (((X ∩ D.E q) ∪ D.U q) ∩ D.E q) =* (D.Θ q ∅ ∪ addMap g X) ∩ Ψ (D.E q) :=
    (hΨ.inter _ _).trans ((hgΘ X).inter (AlmostEq.refl _))
  have h3 : (D.Θ q ∅ ∪ addMap g X) ∩ Ψ (D.E q) =
      (Ψ (D.U q) ∩ Ψ (D.E q)) ∪ addMap (fun m => g m ∩ Ψ (D.E q)) X := by
    have hΘ : D.Θ q ∅ = Ψ (D.U q) := by simp [Θ]
    rw [hΘ, union_inter_distrib_right]
    congr 1
    ext p
    simp only [addMap, mem_inter_iff, mem_iUnion, exists_prop]
    constructor
    · rintro ⟨⟨m, hm, hp⟩, hpE⟩
      exact ⟨m, hm, hp, hpE⟩
    · rintro ⟨m, hm, hp, hpE⟩
      exact ⟨⟨m, hm, hp⟩, hpE⟩
  have h4 : Ψ (D.U q) ∩ Ψ (D.E q) =* ∅ := by
    have := (hΨ.inter (D.U q) (D.E q)).symm
    rw [U_inter_E] at this
    exact this.trans (AlmostEq.of_finite (hΨ.finite ∅ finite_empty) finite_empty)
  rw [h1]
  refine h2.trans ?_
  rw [h3]
  simpa using h4.union (AlmostEq.refl (addMap (fun m => g m ∩ Ψ (D.E q)) X))

/-- The two parities together with the initial segment below `N 2` cover `ℕ`. -/
lemma split (X : Set ℕ) : X = ((X ∩ D.E 0) ∪ (X ∩ D.E 1)) ∪ (X ∩ Iio (D.N 2)) := by
  ext p
  constructor
  · intro hp
    by_cases hpN : p < D.N 2
    · exact Or.inr ⟨hp, hpN⟩
    · obtain ⟨j, hj⟩ := exists_mem_Ico_of_strictMono D.N_mono (p := p)
        ((D.N_mono.monotone (Nat.zero_le _)).trans (not_lt.mp hpN))
      have h2j : 2 < j + 1 := D.N_mono.lt_iff_lt.mp (lt_of_le_of_lt (not_lt.mp hpN) hj.2)
      refine Or.inl ?_
      rcases Nat.even_or_odd j with ⟨r, hr⟩ | ⟨r, hr⟩
      · exact Or.inl ⟨hp, (D.mem_E_iff hj).mpr ⟨r - 1, by omega⟩⟩
      · exact Or.inr ⟨hp, (D.mem_E_iff hj).mpr ⟨r - 1, by omega⟩⟩
  · rintro ((⟨h, -⟩ | ⟨h, -⟩) | ⟨h, -⟩) <;> exact h

end BlockData

/-- A continuous approximate homomorphism `Ψ : Set ℕ → Set ℕ` agrees modulo finite sets with a
completely additive map with finite values. -/
theorem exists_addMap_of_continuous {Ψ : Set ℕ → Set ℕ} (hc : Continuous Ψ)
    (hΨ : ApproxHom Ψ) : ∃ g : ℕ → Set ℕ, (∀ m, (g m).Finite) ∧ ∀ X, addMap g X =* Ψ X := by
  obtain ⟨D⟩ := exists_blockData hc hΨ
  obtain ⟨g₀, hg₀, h₀⟩ := D.part hΨ 0
  obtain ⟨g₁, hg₁, h₁⟩ := D.part hΨ 1
  refine ⟨fun m => g₀ m ∪ g₁ m, fun m => (hg₀ m).union (hg₁ m), fun X => ?_⟩
  have hadd : addMap (fun m => g₀ m ∪ g₁ m) X = addMap g₀ X ∪ addMap g₁ X := by
    ext p
    simp only [addMap, mem_union, mem_iUnion, exists_prop]
    constructor
    · rintro ⟨m, hm, hp | hp⟩
      · exact Or.inl ⟨m, hm, hp⟩
      · exact Or.inr ⟨m, hm, hp⟩
    · rintro (⟨m, hm, hp⟩ | ⟨m, hm, hp⟩)
      · exact ⟨m, hm, Or.inl hp⟩
      · exact ⟨m, hm, Or.inr hp⟩
  rw [hadd]
  have h := ((h₀ X).symm.union (h₁ X).symm).trans ((hΨ.union _ _).symm.trans
    (hΨ.union_finite ((X ∩ D.E 0) ∪ (X ∩ D.E 1)) (w := X ∩ Iio (D.N 2))
      ((finite_Iio (D.N 2)).subset inter_subset_right)).symm)
  rwa [← D.split X] at h

/-- **Continuous liftings are completely additive.** For a lifted endomorphism `Φ` of
`P(ℕ)/Fin`, every set on whose power set `Φ` has a continuous lifting has a completely additive
lifting with finite, pairwise disjoint values vanishing off the set. -/
theorem Jcont_subset_Jca {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) : Jcont Φ ⊆ Jca Φ := by
  rintro A ⟨F, hFc, hF⟩
  obtain ⟨g, hg, hgΨ⟩ := exists_addMap_of_continuous (Ψ := fun X => F (X ∩ A))
    (hFc.comp (continuous_inter_const A)) (ApproxHom.restrict hΦ hF)
  refine mem_Jca_of_addMap hΦ hg fun B hB => (hgΨ B).trans ?_
  have hBA : B ∩ A = B := inter_eq_left.mpr hB
  simpa only [hBA] using hF B hB

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
