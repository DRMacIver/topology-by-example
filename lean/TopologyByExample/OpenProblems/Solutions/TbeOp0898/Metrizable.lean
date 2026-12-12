/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.PeterWeyl
public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.SeparableQuotient
public import Mathlib.Algebra.Module.CharacterModule
public import Mathlib.Topology.MetricSpace.Pseudo.Constructions

/-!
# Nontrivial compact abelian groups have nontrivial metrizable closed subgroups

`exists_closed_firstCountable_subgroup`: a nontrivial compact Hausdorff abelian group `A`
contains a nontrivial closed subgroup that is first countable (indeed metrizable).

The proof uses that continuous characters separate the points of compact Hausdorff abelian
groups (`compactAbelianCharsSeparate`). Let `Γ` be the group of continuous characters and
`χ₀ ∈ Γ` nontrivial. A homomorphism `ρ : Γ → ℚ/ℤ` with `ρ χ₀ ≠ 0` exists because `ℚ/ℤ` is an
injective abelian group. Let `C` be the common kernel of the characters in `ker ρ`.

* `C` is metrizable: the restriction of a character to `C` depends only on its image under
  `ρ`, so countably many characters separate the points of `C`, and the compact group `C`
  embeds in a countable power of the circle.
* `C` is nontrivial: otherwise the characters in `ker ρ` separate the points of `A`. Then the
  image of `A` in a power of the circle, under `χ₀` together with the characters in `ker ρ`,
  is a closed subgroup avoiding the circle factor of `χ₀`. Separating the points of that
  circle factor from the image by characters of the product shows that some character of the
  product vanishing on the image has exponent `1` on the factor of `χ₀`; this writes `χ₀` as a
  product of characters in `ker ρ`, contradicting `ρ χ₀ ≠ 0`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0898

open CompactAbelian

/-- A point outside a closed subgroup of a compact Hausdorff abelian group is moved by a
continuous character that vanishes on the subgroup. -/
theorem exists_char_of_notMem {P : Type} [CommGroup P] [TopologicalSpace P]
    [IsTopologicalGroup P] [CompactSpace P] (S : Subgroup P) (hS : IsClosed (S : Set P))
    {x : P} (hx : x ∉ S) :
    ∃ ψ : ContinuousMonoidHom P Circle, (∀ s ∈ S, ψ s = 1) ∧ ψ x ≠ 1 := by
  have : IsClosed (S : Set P) := hS
  have hne : (QuotientGroup.mk x : P ⧸ S) ≠ 1 := by
    rwa [Ne, QuotientGroup.eq_one_iff]
  obtain ⟨χ, hχ⟩ := compactAbelianCharsSeparate (P ⧸ S) inferInstance inferInstance
    inferInstance _ hne
  let π : ContinuousMonoidHom P (P ⧸ S) := ⟨QuotientGroup.mk' S, continuous_quot_mk⟩
  refine ⟨χ.comp π, fun s hs => ?_, hχ⟩
  change χ (QuotientGroup.mk s) = 1
  rw [(QuotientGroup.eq_one_iff s).mpr hs, map_one]

/-- If a family of continuous characters of a compact Hausdorff abelian group separates
points, every continuous character is a finite product of powers of members of the family
(stated for a subgroup `M` of the character group). -/
theorem mem_of_separating {A : Type} [CommGroup A] [TopologicalSpace A]
    [CompactSpace A] (M : Subgroup (ContinuousMonoidHom A Circle))
    (hsep : ∀ x : A, (∀ χ ∈ M, χ x = 1) → x = 1) (χ₀ : ContinuousMonoidHom A Circle) :
    χ₀ ∈ M := by
  classical
  let I := Option M
  let c : I → ContinuousMonoidHom A Circle := fun i => i.elim χ₀ Subtype.val
  let c' : I → ContinuousMonoidHom A Circle := fun i => i.elim 1 Subtype.val
  have hc' : ∀ i, c' i ∈ M := fun i => by cases i <;> simp [c', M.one_mem]
  let Φ := piHom c
  let Φ' := piHom c'
  have hΦ : ∀ x, Φ x = Pi.mulSingle none (χ₀ x) * Φ' x := fun x => by
    funext i
    cases i <;> simp [Φ, Φ', c, c']
  let Gr : Subgroup (I → Circle) := (Φ : A →* (I → Circle)).range
  have hGr : IsClosed (Gr : Set (I → Circle)) := by
    have : (Gr : Set (I → Circle)) = Set.range Φ := MonoidHom.coe_range _
    rw [this]
    exact (isCompact_range Φ.continuous).isClosed
  -- exponents on the `none` factor of characters vanishing on `Gr`
  let D : AddSubgroup ℤ :=
    { carrier := {e | ∃ ψ : ContinuousMonoidHom (I → Circle) Circle,
        (∀ g ∈ Gr, ψ g = 1) ∧ ∀ z, ψ (Pi.mulSingle none z) = z ^ e}
      zero_mem' := ⟨1, fun _ _ => rfl, fun _ => by simp⟩
      add_mem' := by
        rintro a b ⟨ψ, h1, h2⟩ ⟨φ, h3, h4⟩
        refine ⟨ψ * φ, fun g hg => ?_, fun z => ?_⟩
        · change ψ g * φ g = 1
          rw [h1 g hg, h3 g hg, one_mul]
        · change ψ _ * φ _ = _
          rw [h2, h4, zpow_add]
      neg_mem' := by
        rintro a ⟨ψ, h1, h2⟩
        refine ⟨ψ⁻¹, fun g hg => ?_, fun z => ?_⟩
        · change (ψ g)⁻¹ = 1
          rw [h1 g hg, inv_one]
        · change (ψ _)⁻¹ = _
          rw [h2, zpow_neg] }
  have hpow : ∀ φ : ContinuousMonoidHom Circle Circle, ∃ n : ℤ, ∀ h,
      φ h = ContinuousMonoidHom.id Circle h ^ n := fun φ => exists_zpow_of_circle_char φ
  -- every character of the product vanishing on `Gr` has an exponent in `D`
  have hD : ∀ ψ : ContinuousMonoidHom (I → Circle) Circle, (∀ g ∈ Gr, ψ g = 1) →
      ∃ e ∈ D, ∀ z, ψ (Pi.mulSingle none z) = z ^ e := by
    intro ψ hψ
    obtain ⟨F, n, hF⟩ := exists_finset_zpow_char_pi (ContinuousMonoidHom.id Circle) hpow ψ
    have key : ∀ z, ψ (Pi.mulSingle none z) = z ^ (if none ∈ F then n none else 0) := by
      intro z
      rw [hF]
      split_ifs with h
      · rw [Finset.prod_eq_single_of_mem none h]
        · simp
        · intro b _ hb
          simp [hb]
      · rw [Finset.prod_eq_one]
        · simp
        · intro b hb
          have : b ≠ none := fun e => h (e ▸ hb)
          simp [this]
    exact ⟨_, ⟨ψ, hψ, key⟩, key⟩
  -- the exponent `1` occurs
  have h1 : (1 : ℤ) ∈ D := by
    obtain ⟨⟨d, hd⟩, hgen⟩ := (AddSubgroup.isAddCyclic D).exists_generator
    have hDd : ∀ e ∈ D, ∃ k : ℤ, e = k * d := fun e he => by
      obtain ⟨k, hk⟩ := AddSubgroup.mem_zmultiples_iff.mp (hgen ⟨e, he⟩)
      refine ⟨k, ?_⟩
      have := congrArg Subtype.val hk
      simpa [mul_comm] using this.symm
    by_cases hd1 : d.natAbs = 1
    · rcases Int.natAbs_eq_iff.mp hd1 with h | h
      · simpa [h] using hd
      · have := D.neg_mem hd
        simpa [h] using this
    · let p : ℕ := if d = 0 then 2 else d.natAbs
      have hp1 : 1 < p := by
        by_cases h0 : d = 0
        · simp [p, h0]
        · simp only [p, h0, ite_false]
          have := Int.natAbs_pos.mpr h0
          omega
      let ζ := circleRootGen p
      have hζ : ζ ≠ 1 := circleRootGen_ne_one hp1
      have hζd : ζ ^ d = 1 := by
        by_cases h0 : d = 0
        · simp [h0]
        · have hm : ζ ^ p = 1 := (mem_circleRoots).mp (circleRootGen_mem (by omega))
          simp only [p, h0, ite_false] at hm
          rcases Int.natAbs_eq d with h | h
          · rw [h, zpow_natCast]
            exact hm
          · rw [h, zpow_neg, zpow_natCast, hm, inv_one]
      have hnot : Pi.mulSingle none ζ ∉ Gr := by
        rintro ⟨x, hx⟩
        have hx1 : x = 1 := by
          refine hsep x fun χ hχ => ?_
          have := congrFun hx (some ⟨χ, hχ⟩)
          simpa [Φ, c] using this
        have := congrFun hx none
        simp [Φ, c, hx1] at this
        exact hζ this.symm
      obtain ⟨ψ, hψ, hψx⟩ := exists_char_of_notMem Gr hGr hnot
      obtain ⟨e, he, hez⟩ := hD ψ hψ
      obtain ⟨k, rfl⟩ := hDd e he
      apply absurd _ hψx
      rw [hez, mul_comm, zpow_mul, hζd, one_zpow]
  obtain ⟨ψ, hψ, hψz⟩ := h1
  obtain ⟨F, n, hF⟩ := exists_finset_zpow_char_pi (ContinuousMonoidHom.id Circle) hpow ψ
  let P : ContinuousMonoidHom A Circle := ∏ i ∈ F, c' i ^ n i
  have hP : P ∈ M := M.prod_mem fun i _ => M.zpow_mem (hc' i) _
  have hχ₀ : χ₀ = P⁻¹ := by
    ext x
    have h := hψ (Φ x) ⟨x, rfl⟩
    rw [hΦ, map_mul, hψz, zpow_one] at h
    have hPx : ψ (Φ' x) = P x := by
      rw [hF]
      change _ = evalHom x P
      simp only [P, map_prod, map_zpow, evalHom_apply]
      rfl
    rw [hPx] at h
    change (χ₀ x : ℂ) = ((P x)⁻¹ : Circle)
    rw [eq_inv_of_mul_eq_one_left h]
  rw [hχ₀]
  exact M.inv_mem hP

/-- A nontrivial compact Hausdorff abelian group contains a nontrivial closed first-countable
subgroup. -/
theorem exists_closed_firstCountable_subgroup {A : Type} [CommGroup A] [TopologicalSpace A]
    [IsTopologicalGroup A] [CompactSpace A] [T2Space A] {a : A} (ha : a ≠ 1) :
    ∃ C : Subgroup A, IsClosed (C : Set A) ∧ C ≠ ⊥ ∧ FirstCountableTopology C := by
  classical
  let Γ := ContinuousMonoidHom A Circle
  have sep := compactAbelianCharsSeparate A inferInstance inferInstance inferInstance
  obtain ⟨χ₀, hχ₀⟩ := sep a ha
  have hne : Additive.ofMul χ₀ ≠ 0 := fun h => hχ₀ (by
    have : χ₀ = 1 := Additive.ofMul.injective h
    rw [this]; rfl)
  obtain ⟨ρ, hρ⟩ := CharacterModule.exists_character_apply_ne_zero_of_ne_zero hne
  let M : Subgroup Γ :=
    { carrier := {χ | ρ (Additive.ofMul χ) = 0}
      one_mem' := by simp
      mul_mem' := by
        intro x y hx hy
        simp only [mem_ofPred_eq] at hx hy ⊢
        rw [ofMul_mul, map_add, hx, hy, add_zero]
      inv_mem' := by
        intro x hx
        simp only [mem_ofPred_eq] at hx ⊢
        rw [ofMul_inv, map_neg, hx, neg_zero] }
  let C : Subgroup A :=
    { carrier := {x | ∀ χ ∈ M, χ x = 1}
      one_mem' := fun χ _ => map_one χ
      mul_mem' := fun hx hy χ hχ => by rw [map_mul, hx χ hχ, hy χ hχ, one_mul]
      inv_mem' := fun hx χ hχ => by rw [map_inv, hx χ hχ, inv_one] }
  have hC : IsClosed (C : Set A) := by
    have : (C : Set A) = ⋂ χ ∈ M, {x | χ x = 1} := by ext; simp [C]
    rw [this]
    exact isClosed_biInter fun χ _ => isClosed_eq χ.continuous continuous_const
  refine ⟨C, hC, ?_, ?_⟩
  · intro hbot
    apply hρ
    have := mem_of_separating M (fun x hx => by
      have : x ∈ C := hx
      rw [hbot] at this
      exact this) χ₀
    exact this
  · -- countably many characters separate the points of `C`
    let sel : AddCircle (1 : ℚ) → Γ := fun q =>
      if h : ∃ χ : Γ, ρ (Additive.ofMul χ) = q then h.choose else 1
    have hsel : ∀ χ : Γ, ρ (Additive.ofMul (sel (ρ (Additive.ofMul χ)))) =
        ρ (Additive.ofMul χ) := fun χ => by
      have h : ∃ ψ : Γ, ρ (Additive.ofMul ψ) = ρ (Additive.ofMul χ) := ⟨χ, rfl⟩
      simp only [sel, h, ↓reduceDIte]
      exact h.choose_spec
    let f : C → (AddCircle (1 : ℚ) → Circle) := fun x q => sel q x
    have hf : Continuous f := continuous_pi fun q => (sel q).continuous.comp continuous_subtypeVal
    have hinj : Injective f := by
      intro x y hxy
      have hall : ∀ χ : Γ, χ x = χ y := by
        intro χ
        let ψ := sel (ρ (Additive.ofMul χ))
        have hm : χ / ψ ∈ M := by
          change ρ (Additive.ofMul (χ / ψ)) = 0
          rw [ofMul_div, map_sub, hsel, sub_self]
        have e1 := x.property _ hm
        have e2 := y.property _ hm
        have e3 := congrFun hxy (ρ (Additive.ofMul χ))
        change (χ x) / (ψ x) = 1 at e1
        change (χ y) / (ψ y) = 1 at e2
        change ψ x = ψ y at e3
        rw [div_eq_one] at e1 e2
        rw [e1, e2, e3]
      by_contra hne
      have hxy' : (y : A)⁻¹ * x ≠ 1 := by
        intro h
        exact hne (Subtype.ext (inv_mul_eq_one.mp h).symm)
      obtain ⟨χ, hχ⟩ := sep _ hxy'
      apply hχ
      rw [map_mul, map_inv, hall χ, inv_mul_cancel]
    have : CompactSpace C := isCompact_iff_compactSpace.mp hC.isCompact
    have hemb : IsEmbedding f := hf.isClosedEmbedding hinj |>.isEmbedding
    have : TopologicalSpace.MetrizableSpace C := hemb.metrizableSpace
    infer_instance

end TopologyByExample.OpenProblems.Solutions.TbeOp0898
