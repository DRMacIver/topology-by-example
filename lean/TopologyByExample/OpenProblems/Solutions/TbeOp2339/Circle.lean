/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.SorgenfreyLine
public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Analysis.Normed.Group.AddCircle

/-!
# The Sorgenfrey circle

The *Sorgenfrey circle* is the quotient of the Sorgenfrey line `ℝₗ` by the subgroup `ℤ`, with the
quotient topology. It is a Hausdorff abelian group with jointly continuous addition, in which the
images of the half-open intervals `[a, a + ε)` form a neighbourhood base at the image of `a`.

We record the facts used for TBE-OP-2339:

* addition is jointly continuous and the space is Hausdorff;
* the arcs `[0, 1/n)` form an antitone neighbourhood base at `0`, and every point lies in a
  translate of the arc `[0, 1/n)` by one of the rational points `j / n`, `0 ≤ j < n`;
* the antidiagonal `{(u, v) | u + v = 0}` of the square is closed and discrete: the box
  `[a, a + 1/2) × [-a, -a + 1/2)` meets it only at the image of `(a, -a)`.

This is the circle of M. Tkachenko's construction (Topol. Algebra Appl. 1 (2013), Theorem 6),
as described in a reconstruction of that proof written with OpenAI Codex; the paper itself was
not read. The arguments here are our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2339

/-- The Sorgenfrey circle: the Sorgenfrey line modulo the integers. -/
abbrev SorgenfreyCircle : Type := ℝₗ ⧸ AddSubgroup.zmultiples (1 : ℝₗ)

namespace SorgenfreyCircle

/-- The quotient map from the Sorgenfrey line. -/
abbrev mk (x : ℝₗ) : SorgenfreyCircle := (x : SorgenfreyCircle)

/-- The quotient map is surjective. -/
theorem mk_surjective : Function.Surjective mk := QuotientAddGroup.mk_surjective

/-- The quotient map is continuous. -/
theorem continuous_mk : Continuous mk := QuotientAddGroup.continuous_mk

/-- The quotient map is open. -/
theorem isOpenMap_mk : IsOpenMap mk := QuotientAddGroup.isOpenMap_coe

/-- A point of the Sorgenfrey line maps to `0` exactly when it is an integer. -/
theorem mk_eq_zero_iff {x : ℝₗ} : mk x = 0 ↔ ∃ k : ℤ, (k : ℝₗ) = x := by
  simp [mk, QuotientAddGroup.eq_zero_iff, AddSubgroup.mem_zmultiples_iff]

/-- Addition on the Sorgenfrey circle is jointly continuous. -/
instance instContinuousAdd : ContinuousAdd SorgenfreyCircle where
  continuous_add := by
    rw [← (QuotientAddGroup.isOpenQuotientMap_mk.prodMap
      QuotientAddGroup.isOpenQuotientMap_mk).continuous_comp_iff]
    exact QuotientAddGroup.continuous_mk.comp continuous_add

/-- The comparison map to the usual circle. -/
def toAddCircle : SorgenfreyCircle →+ AddCircle (1 : ℝ) :=
  QuotientAddGroup.map _ _ SorgenfreyLine.toReal.toAddMonoidHom
    ((AddSubgroup.zmultiples_le (G := ℝₗ)).2 (AddSubgroup.mem_comap.2 (by
      change SorgenfreyLine.toReal (1 : ℝₗ) ∈ AddSubgroup.zmultiples (1 : ℝ)
      rw [map_one]
      exact AddSubgroup.mem_zmultiples _)))

/-- The comparison map on the image of a point. -/
theorem toAddCircle_mk (a : ℝₗ) :
    toAddCircle (mk a) = ((SorgenfreyLine.toReal a : ℝ) : AddCircle (1 : ℝ)) :=
  rfl

/-- The comparison map to the usual circle is injective. -/
theorem toAddCircle_injective : Function.Injective toAddCircle := by
  intro x y hxy
  obtain ⟨a, rfl⟩ := mk_surjective x
  obtain ⟨b, rfl⟩ := mk_surjective y
  rw [toAddCircle_mk, toAddCircle_mk, QuotientAddGroup.eq, AddSubgroup.mem_zmultiples_iff] at hxy
  obtain ⟨k, hk⟩ := hxy
  refine (QuotientAddGroup.eq).2 (AddSubgroup.mem_zmultiples_iff.2 ⟨k, ?_⟩)
  apply SorgenfreyLine.toReal.injective
  rw [map_zsmul, map_one, map_add, map_neg, hk]

/-- The comparison map to the usual circle is continuous. -/
theorem continuous_toAddCircle : Continuous toAddCircle := by
  refine (QuotientAddGroup.isQuotientMap_mk _).continuous_iff.2 ?_
  have : (toAddCircle ∘ QuotientAddGroup.mk) =
      ((↑) : ℝ → AddCircle (1 : ℝ)) ∘ SorgenfreyLine.toReal := rfl
  rw [this]
  exact QuotientAddGroup.continuous_mk.comp SorgenfreyLine.continuous_toReal

/-- The Sorgenfrey circle is Hausdorff (its topology is finer than the usual one). -/
instance instT2Space : T2Space SorgenfreyCircle :=
  .of_injective_continuous toAddCircle_injective continuous_toAddCircle

/-- The arc `[0, 1/n)`. -/
def arc (n : ℕ+) : Set SorgenfreyCircle := mk '' Ico 0 (0 + (n : ℝₗ)⁻¹)

/-- The arcs `[0, 1/n)` form an antitone neighbourhood base at `0`. -/
theorem nhds_zero_hasAntitoneBasis : (𝓝 (0 : SorgenfreyCircle)).HasAntitoneBasis arc := by
  have h := (SorgenfreyLine.nhds_antitone_basis_Ico_inv_pnat (0 : ℝₗ)).map mk
  rwa [← QuotientAddGroup.nhds_eq, QuotientAddGroup.mk_zero] at h

/-- Every point of the circle lies in a translate of `[0, 1/n)` by some `j / n`, `j < n`. -/
theorem exists_sub_mem_arc (n : ℕ+) (x : SorgenfreyCircle) :
    ∃ j : ℕ, j < n ∧ x - mk ((j : ℝₗ) / (n : ℝₗ)) ∈ arc n := by
  let _ : FloorRing ℝₗ := Archimedean.floorRing ℝₗ
  obtain ⟨r, rfl⟩ := mk_surjective x
  set f := Int.fract r with hf
  have hn : (0 : ℝₗ) < n := by exact_mod_cast n.pos
  have hf0 : 0 ≤ f := Int.fract_nonneg r
  have hf1 : f < 1 := Int.fract_lt_one r
  set k := ⌊f * n⌋ with hk
  have hk0 : 0 ≤ k := Int.floor_nonneg.2 (mul_nonneg hf0 hn.le)
  have hkn : k < (n : ℤ) := by
    rw [hk, Int.floor_lt]
    push_cast
    nlinarith
  have hk1 : (k : ℝₗ) ≤ f * n := Int.floor_le _
  have hk2 : f * n < k + 1 := Int.lt_floor_add_one _
  refine ⟨k.toNat, by omega, ?_⟩
  have hkc : ((k.toNat : ℕ) : ℝₗ) = (k : ℝₗ) := by exact_mod_cast Int.toNat_of_nonneg hk0
  rw [hkc]
  refine ⟨f - k / n, ⟨?_, ?_⟩, ?_⟩
  · rw [sub_nonneg, div_le_iff₀ hn]; exact hk1
  · rw [zero_add, sub_lt_iff_lt_add, inv_eq_one_div, ← add_div, lt_div_iff₀ hn]
    linarith
  · change ((f - k / n : ℝₗ) : SorgenfreyCircle) = ((r : ℝₗ) : SorgenfreyCircle) - _
    rw [← QuotientAddGroup.mk_sub, QuotientAddGroup.eq_iff_sub_mem]
    refine AddSubgroup.mem_zmultiples_iff.2 ⟨-⌊r⌋, ?_⟩
    rw [zsmul_eq_mul, mul_one, hf, Int.fract]
    push_cast
    ring

/-- The antidiagonal of the square of the Sorgenfrey circle. -/
def antidiag : Set (SorgenfreyCircle × SorgenfreyCircle) := {p | p.1 + p.2 = 0}

/-- The antidiagonal is closed. -/
theorem isClosed_antidiag : IsClosed antidiag :=
  isClosed_singleton.preimage continuous_add

/-- The antidiagonal is discrete: each of its points has an open neighbourhood meeting it only
at that point. -/
theorem exists_isOpen_inter_antidiag (d : SorgenfreyCircle × SorgenfreyCircle)
    (hd : d ∈ antidiag) : ∃ V, IsOpen V ∧ d ∈ V ∧ V ∩ antidiag ⊆ {d} := by
  obtain ⟨u, v⟩ := d
  obtain ⟨a, rfl⟩ := mk_surjective u
  have hv : v = mk (-a) := by
    have : mk a + v = 0 := hd
    change v = ((-a : ℝₗ) : SorgenfreyCircle)
    rw [QuotientAddGroup.mk_neg]
    exact eq_neg_iff_add_eq_zero.2 (by rw [add_comm]; exact this)
  subst hv
  refine ⟨(mk '' Ico a (a + 2⁻¹)) ×ˢ (mk '' Ico (-a) (-a + 2⁻¹)),
    (isOpenMap_mk _ (SorgenfreyLine.isOpen_Ico _ _)).prod
      (isOpenMap_mk _ (SorgenfreyLine.isOpen_Ico _ _)),
    ⟨⟨a, ⟨le_rfl, by norm_num⟩, rfl⟩, ⟨-a, ⟨le_rfl, by norm_num⟩, rfl⟩⟩, ?_⟩
  rintro ⟨_, _⟩ ⟨⟨⟨x, ⟨hx1, hx2⟩, rfl⟩, ⟨y, ⟨hy1, hy2⟩, rfl⟩⟩, hxy⟩
  have h0 : mk (x + y) = 0 := by
    change (mk x + mk y) = 0 at hxy
    simpa [mk] using hxy
  obtain ⟨k, hk⟩ := mk_eq_zero_iff.1 h0
  have hk0 : (0 : ℝₗ) ≤ k := by rw [hk]; linarith
  have hk1 : (k : ℝₗ) < 1 := by rw [hk]; linarith
  have hk' : k = 0 := by
    have h1 : (0 : ℤ) ≤ k := by exact_mod_cast hk0
    have h2 : k < 1 := by exact_mod_cast hk1
    omega
  rw [hk', Int.cast_zero] at hk
  have hxa : x = a := by linarith
  have hya : y = -a := by linarith
  simp [hxa, hya]

end SorgenfreyCircle

end TopologyByExample.OpenProblems.Solutions.TbeOp2339
