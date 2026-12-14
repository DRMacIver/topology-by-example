/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Solutions.TbeOp0898.Metrizable
import TopologyByExample.OpenProblems.Solutions.TbeOp1153.Criterion
import TopologyByExample.OpenProblems.Solutions.Prodanov
import Mathlib.Algebra.Module.CharacterModule

import TopologyByExample.OpenProblems.Solutions.CompactAbelian.Independent
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.GroupTheory.Torsion

/-!
# An abelian group that is not minimizable modulo compact

A counterexample to Question 2.3 in Dikranjan, He and Peng,
*Open questions on products of minimal groups*, QAGT 42 (2024), p. 83.

Take the torsion subgroup G of a product of more than continuum many
circles. It is divisible. Every separating subgroup B of its character
group is uncountable (by size) and torsion-free (by divisibility).
An independent sequence in B can therefore be mapped onto an enumeration
of the rationals, and divisibility of ℚ extends this map to B.

Suppose G were a quotient of a minimal abelian group H by a compact
subgroup K. Embed H densely in its compact completion C by the
Prodanov–Stoyanov theorem. The characters of C trivial on K induce a
separating subgroup B on G. Extend the surjection B → ℚ to a homomorphism
p from the character group of C.

The kernel of p is proper. By the character lemma from 0898, its common
annihilator N in C is a nontrivial closed subgroup. If h in H belongs to N,
take n positive killing its image in G. For each character c of C choose
a character b from B with p(b) = p(c)/n. Then c/b^n is trivial at h,
and so is b^n. Thus every character is trivial at h and h is the identity.
This contradicts minimality of H.

This proof was developed by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Function Topology
namespace TopologyByExample.OpenProblems.Solutions.ModCompact
open TbeOp0898 CompactAbelian QagtPartQ3
noncomputable section

private abbrev I := Set (ℕ → Circle)
private abbrev L := I → AddCircle (1 : ℝ)
private abbrev D := AddCommGroup.torsion L
private abbrev G := Multiplicative D

private theorem large : ∃ v : I → G, Injective v := by
  classical
  let a : AddCircle (1 : ℝ) := ↑((1 : ℝ) / 2)
  have ha : a + a = 0 := by
    unfold a
    rw [← AddCircle.coe_add, add_halves]
    simp
  have hn : a ≠ 0 := by
    have h : ‖a‖ = |(1 : ℝ) / 2| :=
      (AddCircle.norm_coe_eq_abs_iff 1 one_ne_zero).mpr (by norm_num)
    intro e
    rw [e, norm_zero] at h
    norm_num at h
  let w (i : I) : L := fun j ↦ if i = j then a else 0
  have hw (i) : w i ∈ D := by
    rw [AddCommGroup.mem_torsion, isOfFinAddOrder_iff_nsmul_eq_zero]
    refine ⟨2, by decide, ?_⟩
    rw [two_smul]
    funext j
    change w i j + w i j = 0
    unfold w
    split
    · exact ha
    · exact add_zero _
  refine ⟨fun i ↦ Multiplicative.ofAdd (⟨w i, hw i⟩ : D), ?_⟩
  intro i j h
  have e : w i = w j := congrArg (fun x : G ↦ x.toAdd.val) h
  by_contra hij
  exact hn (by simpa [w, Ne.symm hij] using congrFun e i)

private theorem all_torsion (g : G) : ∃ n : ℕ, n ≠ 0 ∧ g ^ n = 1 := by
  obtain ⟨n, hn, hz⟩ := isOfFinAddOrder_iff_nsmul_eq_zero.mp
    ((AddCommGroup.mem_torsion _).mp g.toAdd.property)
  refine ⟨n, hn.ne', Multiplicative.toAdd.injective ?_⟩
  exact Subtype.ext hz

private theorem divisible (x : G) (n : ℤ) (hn : n ≠ 0) : ∃ y : G, y ^ n = x := by
  let y := DivisibleBy.div x.toAdd.val n
  have h : n • y = x.toAdd.val := DivisibleBy.div_cancel _ hn
  have hy : y ∈ D := by
    obtain ⟨m, hm, hz⟩ := isOfFinAddOrder_iff_zsmul_eq_zero.mp
      ((AddCommGroup.mem_torsion _).mp x.toAdd.property)
    rw [AddCommGroup.mem_torsion, isOfFinAddOrder_iff_zsmul_eq_zero]
    exact ⟨m * n, mul_ne_zero hm hn, by rw [mul_smul, h, hz]⟩
  exact ⟨Multiplicative.ofAdd (⟨y, hy⟩ : D), Multiplicative.toAdd.injective (Subtype.ext h)⟩

private theorem onto_rat {M : Type} [AddCommGroup M] (hc : ¬ Countable M)
    (ht : ∀ n : ℤ, n ≠ 0 → {x : M | n • x = 0}.Countable) :
    ∃ f : M →+ ℚ, Surjective f := by
  classical
  obtain ⟨s, hs, hi⟩ := exists_uncountable_linearIndepOn hc ht
  have : Infinite s := by
    rw [infinite_coe_iff]
    exact fun h ↦ hs h.countable
  let e := Infinite.natEmbedding s
  obtain ⟨a, ha⟩ := exists_surjective_nat ℚ
  let v (i : ℕ) : M := (e i).val
  have hv : LinearIndependent ℤ v := hi.comp e e.injective
  obtain ⟨f, hf⟩ := (Module.Baer.of_divisible ℚ).extension_property
    (Finsupp.linearCombination ℤ v) hv (Finsupp.linearCombination ℤ a)
  refine ⟨f.toAddMonoidHom, fun q ↦ ?_⟩
  obtain ⟨i, rfl⟩ := ha q
  have h := DFunLike.congr_fun hf (Finsupp.single i 1)
  refine ⟨v i, ?_⟩
  simpa using h

private theorem bad_group :
    ∃ (Y : Type) (_ : CommGroup Y), (∀ g : Y, ∃ n : ℕ, n ≠ 0 ∧ g ^ n = 1) ∧
      ∀ (B : Subgroup (Y →* Circle)), (∀ g : Y, g ≠ 1 → ∃ b ∈ B, b g ≠ 1) →
        ∃ f : Additive B →+ ℚ, Surjective f := by
  refine ⟨G, inferInstance, all_torsion, fun B hb ↦ onto_rat ?_ ?_⟩
  · intro hc
    have : Countable B := hc
    obtain ⟨f, hf⟩ := exists_surjective_nat B
    obtain ⟨v, hv⟩ := large
    apply cantor_injective (fun i n ↦ (f n).val (v i))
    intro i j h
    apply hv
    by_contra he
    obtain ⟨b, hmem, hne⟩ := hb _ (div_ne_one.mpr he)
    obtain ⟨n, hn⟩ := hf ⟨b, hmem⟩
    have hl : (f n).val (v i) = (f n).val (v j) := congrFun h n
    rw [hn] at hl
    exact hne (by rw [map_div]; exact div_eq_one.mpr hl)
  · intro n hn
    refine (countable_singleton (0 : Additive B)).mono ?_
    intro b h
    change n • b = 0 at h
    apply Additive.toMul.injective
    apply Subtype.ext
    apply MonoidHom.ext
    intro g
    obtain ⟨y, rfl⟩ := divisible g n hn
    have he : b.toMul.val ^ n = 1 := congrArg (fun a : Additive B ↦ a.toMul.val) h
    rw [map_zpow]
    exact DFunLike.congr_fun he y

private theorem obstruction (G : Type) [CommGroup G]
    (ht : ∀ g : G, ∃ n : ℕ, n ≠ 0 ∧ g ^ n = 1)
    (hG : ∀ (B : Subgroup (G →* Circle)), (∀ g : G, g ≠ 1 → ∃ b ∈ B, b g ≠ 1) →
      ∃ f : Additive B →+ ℚ, Surjective f) : ¬ IsMinimizableModuloCompact G := by
  rintro ⟨H, _, _, K, π, hm, hk, hp, hker⟩
  have := hm.1
  have := hm.2.1
  obtain ⟨C, _, _, _, _, _, i, hi, hd⟩ := Prodanov.exists_compact_completion H hm
  let Γ := ContinuousMonoidHom C Circle
  let B : Subgroup (G →* Circle) :=
    { carrier := {b | ∃ c : Γ, ∀ h, c (i h) = b (π h)}
      one_mem' := ⟨1, fun _ ↦ rfl⟩
      mul_mem' := by
        rintro b d ⟨c, hc⟩ ⟨e, he⟩
        exact ⟨c * e, fun h ↦ congrArg₂ (· * ·) (hc h) (he h)⟩
      inv_mem' := by
        rintro b ⟨c, hc⟩
        exact ⟨c⁻¹, fun h ↦ congrArg Inv.inv (hc h)⟩ }
  have sep (g : G) (hg : g ≠ 1) : ∃ b ∈ B, b g ≠ 1 := by
    obtain ⟨h, rfl⟩ := hp g
    have he : i h ∉ K.map i := by
      rintro ⟨y, hy, hyh⟩
      exact hg ((hker h).mpr (hi.injective hyh ▸ hy))
    obtain ⟨c, hc, hne⟩ := exists_char_of_notMem (K.map i) (hk.image hi.continuous).isClosed he
    let u := c.toMonoidHom.comp i
    have hs : π.ker ≤ u.ker := fun x hx ↦ hc _ ⟨x, (hker _).mp hx, rfl⟩
    obtain ⟨a, ha⟩ := hp.hasRightInverse
    let b := π.liftOfRightInverseAux a ha u hs
    have hb (x : H) : c (i x) = b (π x) :=
      (π.liftOfRightInverseAux_comp_apply a ha u hs x).symm
    exact ⟨b, ⟨c, hb⟩, (hb h) ▸ hne⟩
  obtain ⟨q, hq⟩ := hG B sep
  have hh (b : B) : ∃ c : Γ, ∀ h, c (i h) = b.val (π h) := b.property
  choose e he using hh
  have ext (c d : Γ) (h : ∀ x : H, c (i x) = d (i x)) : c = d :=
    DFunLike.coe_injective (hd.equalizer c.continuous d.continuous (funext h))
  let ι : Additive B →+ Additive Γ := AddMonoidHom.mk'
    (fun b ↦ Additive.ofMul (e b.toMul)) (by
      intro b d
      apply Additive.toMul.injective
      apply ext
      intro x
      exact (he _ x).trans (congrArg₂ (· * ·) (he b.toMul x) (he d.toMul x)).symm)
  have hinj : Injective ι := by
    intro b d h
    have h' : e b.toMul = e d.toMul := congrArg Additive.toMul h
    apply Additive.toMul.injective
    apply Subtype.ext
    apply MonoidHom.ext
    intro y
    obtain ⟨x, rfl⟩ := hp y
    rw [← he, ← he, h']
  obtain ⟨p, hp'⟩ := (Module.Baer.of_divisible ℚ).extension_property_addMonoidHom ι hinj q
  let M := p.ker.toSubgroup
  let N : Subgroup C := ⨅ b : M, b.val.toMonoidHom.ker
  have hn (x : C) : x ∈ N ↔ ∀ c ∈ M, c x = 1 := by
    simp only [N, Subgroup.mem_iInf, Subtype.forall, MonoidHom.mem_ker]
    rfl
  have hc : IsClosed (N : Set C) := by
    rw [show (N : Set C) = ⋂ b : M, {x : C | b.val x = 1} by
      ext x; simp only [SetLike.mem_coe, hn, mem_iInter, mem_ofPred_eq, Subtype.forall]]
    exact isClosed_iInter fun b ↦ isClosed_eq b.val.continuous continuous_const
  have hne : N ≠ ⊥ := by
    intro hn'
    obtain ⟨b, hb⟩ := hq 1
    have hv := mem_of_separating M (fun x hx ↦
      Subgroup.mem_bot.mp (hn' ▸ (hn x).mpr hx)) (e b.toMul)
    have hz : p (ι b) = 0 := hv
    rw [← AddMonoidHom.comp_apply, hp', hb] at hz
    exact one_ne_zero hz
  apply TbeOp1153.not_isMinimalGroup_of_closedSubgroup i hi.continuous hd N hc hne _ hm
  intro h hN
  obtain ⟨n, hn', hu⟩ := ht (π h)
  by_contra hne'
  obtain ⟨c, hc'⟩ := compactAbelianCharsSeparate C inferInstance inferInstance inferInstance
    (i h) (fun hh ↦ hne' (hi.injective (hh.trans (map_one i).symm)))
  obtain ⟨b, hb⟩ := hq (p (Additive.ofMul c) / n)
  have hq' : p (ι b) = p (Additive.ofMul c) / n := by
    rw [← AddMonoidHom.comp_apply, hp', hb]
  have hv : c / e b.toMul ^ n ∈ M := by
    change p (Additive.ofMul c - n • ι b) = 0
    rw [map_sub, map_nsmul, hq', nsmul_eq_mul, mul_div_cancel₀ _ (by exact_mod_cast hn'),
      sub_self]
  have hy := (hn _).mp hN _ hv
  change (c / e b.toMul ^ n) (i h) = 1 at hy
  rw [← evalHom_apply (i h), map_div, map_pow, evalHom_apply, evalHom_apply] at hy
  rw [he, ← map_pow, hu, map_one, div_one] at hy
  exact hc' hy

/-- A compact kernel cannot suffice for every abstract abelian quotient. -/
public theorem op0887 : ¬ DikranjanHePengEveryAbelianMinimizableModCompact := by
  intro h
  obtain ⟨Y, _, ht, hs⟩ := bad_group
  exact obstruction Y ht hs (h Y)

end
end TopologyByExample.OpenProblems.Solutions.ModCompact
