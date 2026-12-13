/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Spaces.CompactComplement
public import TopologyByExample.Spaces.DivisorTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.GolombSpace
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.CircleTwoOrigins

/-!
# Explicit fixed-point-free maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

/-- Translation preserves compact complements. -/
theorem CompactComplement.not_fixedPointProperty : ¬FixedPointProperty CompactComplement := by
  intro h
  let f := fun x : CompactComplement ↦ ofReal (toReal x + 1)
  have hf : Continuous f := by
    constructor
    intro U hu
    rcases isOpen_iff.mp hu with he | hc
    · simp [he]
    refine isOpen_iff.mpr (.inr ?_)
    convert hc.image (continuous_id.sub (continuous_const (y := (1 : ℝ)))) using 1
    ext r
    change r + 1 ∉ (ofReal ⁻¹' U) ↔ ∃ s : ℝ, s ∉ (ofReal ⁻¹' U) ∧ s - 1 = r
    exact ⟨fun hr ↦ ⟨r + 1, hr, by ring⟩,
      fun ⟨s, hs, he⟩ ↦ (show r + 1 = s by linarith) ▸ hs⟩
  obtain ⟨x, hx⟩ := h.out _ hf
  exact (lt_add_one (toReal x)).ne' (congrArg toReal hx)

/-- Doubling preserves divisibility. -/
theorem DivisorTopology.not_fixedPointProperty : ¬FixedPointProperty DivisorTopology := by
  intro h
  let f (x : DivisorTopology) : DivisorTopology := ⟨2 * x.val, by have := x.two_le; omega⟩
  have hf : Continuous f := by
    constructor
    exact fun U hu ↦ isOpen_iff.mpr fun a b hab hb ↦
      isOpen_iff.mp hu (f a) (f b) (Nat.mul_dvd_mul_left 2 hab) hb
  obtain ⟨x, hx⟩ := h.out _ hf
  have he : 2 * x.val = x.val := congrArg val hx
  have := x.two_le
  omega

/-- Translation by two preserves the fence order. -/
theorem KhalimskyLine.not_fixedPointProperty : ¬FixedPointProperty KhalimskyLine := by
  intro h
  let f (x : KhalimskyLine) : KhalimskyLine := ⟨x.toInt + 2⟩
  have hm : Monotone f := by
    intro x y hxy
    simp only [le_def, f] at *
    omega
  have hf : Continuous f := by
    constructor
    exact fun U hu ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun _ _ hxy hx ↦
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu (hm hxy) hx
  obtain ⟨x, hx⟩ := h.out _ hf
  have he : x.toInt + 2 = x.toInt := congrArg toInt hx
  omega

/-- Interchange the points within each level. -/
theorem Pseudocircle.not_fixedPointProperty : ¬FixedPointProperty Pseudocircle := by
  intro h
  let f : Pseudocircle → Pseudocircle
    | a₀ => a₁
    | a₁ => a₀
    | b₀ => b₁
    | b₁ => b₀
  have hm : Monotone f := by
    intro x y
    cases x <;> cases y <;> decide
  have hf : Continuous f := by
    constructor
    exact fun U hu ↦ isOpen_iff.mpr fun _ _ hxy hx ↦ isOpen_iff.mp hu (hm hxy) hx
  obtain ⟨x, hx⟩ := h.out _ hf
  cases x <;> contradiction

/-- Doubling is continuous for all the arithmetic progression topologies. -/
theorem ArithProgSpace.not_fixedPointProperty {M : ModulusSet} :
    ¬FixedPointProperty (ArithProgSpace M) := by
  intro h
  let f (x : ArithProgSpace M) : ArithProgSpace M := mk (2 * x.val) (by have := x.val_pos; omega)
  have hf : Continuous f := by
    constructor
    intro U hu
    refine isOpen_iff.mpr fun x hx ↦ ?_
    obtain ⟨a, ha, hc, hs⟩ := isOpen_iff.mp hu (f x) hx
    change Nat.Coprime a (2 * x.val) at hc
    exact ⟨a, ha, (Nat.coprime_mul_iff_right.mp hc).2,
      fun y hy ↦ hs (show f y ∈ prog a (f x) from
        (show y.val ≡ x.val [MOD a] from hy).mul_left 2)⟩
  obtain ⟨x, hx⟩ := h.out _ hf
  have he : 2 * x.val = x.val := congrArg val hx
  have := x.val_pos
  omega

/-- A positive continuous map strictly above the identity avoids the exceptional point. -/
theorem KTopology.not_fixedPointProperty : ¬FixedPointProperty KTopology := by
  intro h
  let g := fun x : KTopology ↦ |toReal x| + 1
  have hg : Continuous g := continuous_toReal.abs.add continuous_const
  have hf : Continuous (toReal.symm ∘ g) :=
    continuous_iff_continuousAt.mpr fun x ↦
      (continuousAt_toReal_symm (x := g x) (by unfold g; positivity)).comp hg.continuousAt
  obtain ⟨x, hx⟩ := h.out _ hf
  exact ((le_abs_self (toReal x)).trans_lt (lt_add_one _)).ne' (congrArg toReal hx)

/-- Any fixed-point-free map of the base lifts using just one sheet. -/
theorem WithOrigins.not_fixedPointProperty {A B : Type*} [TopologicalSpace A] [Nonempty B]
    {p : A} (f : A → A) (hf : Continuous f) (hn : ∀ x, f x ≠ x) :
    ¬FixedPointProperty (WithOrigins A p B) := by
  intro h
  obtain ⟨i⟩ := ‹Nonempty B›
  obtain ⟨x, hx⟩ := h.out _ ((continuous_chart i).comp (hf.comp continuous_proj))
  exact hn (proj x) (congrArg proj hx)

/-- Translate by one and return to a chosen sheet. -/
theorem LineWithOrigins.not_fixedPointProperty {I : Type*} [Nonempty I] :
    ¬FixedPointProperty (LineWithOrigins I) :=
  WithOrigins.not_fixedPointProperty (fun x ↦ x + 1) (continuous_id.add continuous_const)
    fun x ↦ (lt_add_one x).ne'

/-- Lift the antipodal map. -/
theorem CircleTwoOrigins.not_fixedPointProperty : ¬FixedPointProperty CircleTwoOrigins := by
  refine WithOrigins.not_fixedPointProperty (fun x : Circle ↦ -x) continuous_id.neg ?_
  intro x hx
  exact x.coe_ne_zero (neg_eq_self.mp (congrArg (fun y : Circle ↦ (y : ℂ)) hx))

private theorem rat_add_one (x : ℝ) :
    x + 1 ∈ range ((↑) : ℚ → ℝ) ↔ x ∈ range ((↑) : ℚ → ℝ) := by
  constructor
  · rintro ⟨q, h⟩
    exact ⟨q - 1, by push_cast; linarith⟩
  · rintro ⟨q, rfl⟩
    exact ⟨q + 1, by push_cast; rfl⟩

/-- Translation preserves both kinds of generators. -/
theorem IndiscreteRationalExtension.not_fixedPointProperty :
    ¬ FixedPointProperty IndiscreteRationalExtension := by
  intro h
  let f : IndiscreteRationalExtension → IndiscreteRationalExtension := fun x ↦
    IndiscreteExtension.toReal.symm (IndiscreteExtension.toReal x + 1)
  have hf : Continuous f := by
    let r : IndiscreteRationalExtension ≃ ℝ := IndiscreteExtension.toReal
    refine (continuous_inf_rng (f := f) (t₂ := induced r inferInstance)
      (t₃ := generateFrom {r ⁻¹' range ((↑) : ℚ → ℝ)})).mpr ⟨?_, ?_⟩
    · exact continuous_induced_rng.mpr (show Continuous (r ∘ f) from
        IndiscreteExtension.continuous_toReal.add continuous_const)
    refine continuous_generateFrom_iff.mpr ?_
    rintro s (rfl : s = _)
    convert IndiscreteExtension.isOpen_preimage (D := range ((↑) : ℚ → ℝ)) using 1
    exact Set.ext fun x ↦ rat_add_one (IndiscreteExtension.toReal x)
  obtain ⟨x, hx⟩ := h.out _ hf
  exact (lt_add_one (IndiscreteExtension.toReal x)).ne' (congrArg IndiscreteExtension.toReal hx)

private theorem pointed_free (D : Set ℝ) (hD : ∀ x, x + 1 ∈ D ↔ x ∈ D) :
    ¬FixedPointProperty (PointedExtension D) := by
  intro h
  let f : PointedExtension D → PointedExtension D :=
    fun x ↦ PointedExtension.toReal.symm (PointedExtension.toReal x + 1)
  have hf : Continuous f := by
    refine continuous_generateFrom_iff.mpr ?_
    rintro s ⟨x, U, hu, hx, rfl⟩
    convert PointedExtension.isOpen_preimage_insert (D := D)
      (hu.preimage (continuous_id.add (continuous_const (y := (1 : ℝ)))))
      (x := x - 1) (by simpa using hx) using 1
    ext y
    change (PointedExtension.toReal y + 1 ∈ insert x (D ∩ U)) ↔
      PointedExtension.toReal y ∈ insert (x - 1) (D ∩ ((fun r : ℝ ↦ r + 1) ⁻¹' U))
    simp only [mem_insert_iff, mem_inter_iff, mem_preimage, hD, eq_sub_iff_add_eq]
  obtain ⟨x, hx⟩ := h.out _ hf
  exact (lt_add_one (PointedExtension.toReal x)).ne' (congrArg PointedExtension.toReal hx)

/-- Rational traces are preserved by translation by one. -/
theorem PointedRationalExtension.not_fixedPointProperty :
    ¬ FixedPointProperty PointedRationalExtension := pointed_free _ rat_add_one

/-- Irrational traces are preserved by translation by one. -/
theorem PointedIrrationalExtension.not_fixedPointProperty :
    ¬ FixedPointProperty PointedIrrationalExtension :=
  pointed_free _ fun x ↦ not_congr (rat_add_one x)

open WithOrigins in
/-- Move towards the doubled endpoint and exchange its two copies. -/
theorem Telophase.not_fixedPointProperty : ¬FixedPointProperty Telophase := by
  intro h
  let g (x : unitInterval) : unitInterval :=
    ⟨(x.val + 1) / 2, by have := x.property.1; linarith, by have := x.property.2; linarith⟩
  have hg : Continuous g := by unfold g; fun_prop
  have hg1 (x : unitInterval) (hx : g x = 1) : x = 1 := by
    ext
    have he : (x.val + 1) / 2 = 1 := congrArg Subtype.val hx
    change x.val = 1
    linarith
  let f : Telophase → Telophase := Quotient.lift (fun p ↦ mk (g p.2) (!p.1)) (by
    intro a b hab
    obtain ⟨he, hj⟩ := hab
    exact mk_eq_mk_iff.mpr ⟨congrArg g he, fun h' ↦ congrArg Bool.not (hj (hg1 _ h'))⟩)
  have hf : Continuous f := by
    constructor
    intro U hu
    exact WithOrigins.isOpen_iff.mpr fun i ↦
      hu.preimage (((continuous_chart (!i) (p := (1 : unitInterval))).comp hg))
  obtain ⟨x, hx⟩ := h.out _ hf
  obtain ⟨t, i, rfl⟩ := exists_mk x
  obtain ⟨he, hj⟩ := mk_eq_mk_iff.mp
    (show (mk (g t) (!i) : Telophase) = mk t i from hx)
  have ht : t = 1 := by
    ext
    have hh : (t.val + 1) / 2 = t.val := congrArg Subtype.val he
    change t.val = 1
    linarith
  simpa using hj (he.trans ht)

end TopologyByExample
