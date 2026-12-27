/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Tail
public import TopologyByExample.Forcing.Capture.Iteration.Cuts.Extension
public import TopologyByExample.Forcing.MixedIteration.Basic
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A product with empty top condition

The horizontal chain has a real iteration and a discrete factor. We
keep their conditions as ordered pairs, except for the common top.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureJoint

open TransitiveModel CapturePatterns CaptureCuts CaptureIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R S : ForcingPoset V} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

open Classical in
/-- The code of a pair of conditions, with the empty set as unit. -/
def pack (p q : ZFSet.{u}) : ZFSet.{u} :=
  if p = ∅ ∧ q = ∅ then ∅ else ZFSet.pair p q

/-- The unit of the product. -/
theorem unit : pack (∅ : ZFSet.{u}) ∅ = ∅ := by simp [pack]

/-- An ordered pair is nonempty. -/
theorem nonempty_pair (p q : ZFSet.{u}) : ZFSet.pair p q ≠ ∅ := by
  have h : ({p} : ZFSet.{u}) ∈ ZFSet.pair p q := ZFSet.mem_insert _ _
  exact fun he ↦ ZFSet.notMem_empty _ (he ▸ h)

/-- Each code determines both entries. -/
theorem pack_eq : pack p q = pack r t ↔ p = r ∧ q = t := by
  unfold pack
  split <;> split
  · grind
  · rename_i h h'
    simp [Ne.symm (nonempty_pair r t)]
    grind
  · simp [nonempty_pair p q]
    grind
  · exact ZFSet.pair_inj

/-- The code belongs to every model containing its entries. -/
theorem pack_mem (hp : p ∈ V) (hq : q ∈ V) : pack p q ∈ V := by
  unfold pack
  split
  · exact empty_mem _
  · exact pair_mem hp hq

/-- The code as a term in internal formulas. -/
theorem pack_def : Definable3 V (fun x p q ↦ x = pack p q) := by
  have h : Definable3 V (fun x p q ↦ (p = ∅ ∧ q = ∅ ∧ x = ∅) ∨
      (¬(p = ∅ ∧ q = ∅)) ∧ x = ZFSet.pair p q) := by zfdef
  refine h.of_iff fun ρ _ ↦ ?_
  change _ ↔ ρ 0 = pack (ρ 1) (ρ 2)
  unfold pack
  split <;> grind

/-- Internal availability of the code. -/
theorem pack_internal : ∀ p ∈ V, ∀ q ∈ V, pack p q ∈ V :=
  fun _ hp _ hq ↦ pack_mem hp hq

/-- The conditions of the normalized product. -/
def points (A B : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∃ p ∈ A, ∃ q ∈ B, x = pack p q) (insert ∅ (ZFSet.prod A B))

/-- The normalized product is internal. -/
theorem points_mem (ha : A ∈ V) (hb : B ∈ V) : points A B ∈ V :=
  sep_mem_of_definable (by zfdef [pack_def (V := V), pack_internal (V := V)])
    (insert_mem (empty_mem _) (prod_mem ha hb))

/-- The conditions are precisely the codes. -/
theorem mem_points : x ∈ points A B ↔ ∃ p ∈ A, ∃ q ∈ B, x = pack p q := by
  rw [points, ZFSet.mem_sep]
  refine ⟨And.right, fun h ↦ ⟨?_, h⟩⟩
  obtain ⟨p, hp, q, hq, rfl⟩ := h
  unfold pack
  split
  · exact ZFSet.mem_insert _ _
  · exact ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩)

/-- Membership of an individual code. -/
theorem pack_points : pack p q ∈ points A B ↔ p ∈ A ∧ q ∈ B := by
  rw [mem_points]
  constructor
  · rintro ⟨_, hp, _, hq, he⟩
    obtain ⟨rfl, rfl⟩ := pack_eq.mp he
    exact ⟨hp, hq⟩
  exact fun h ↦ ⟨_, h.1, _, h.2, rfl⟩

/-- Comparison by components. -/
def Below (P Q : ForcingPoset V) (x y : ZFSet.{u}) :=
  ∃ p ∈ P.P, ∃ q ∈ Q.P, ∃ r ∈ P.P, ∃ t ∈ Q.P,
    x = pack p q ∧ y = pack r t ∧ P.Le p r ∧ Q.Le q t

/-- Comparison is definable. -/
theorem below_def (P Q : ForcingPoset V) : Definable2 V (Below P Q) := by
  have hp := P.P_mem
  have hq := Q.P_mem
  unfold Below
  zfdef [pack_def (V := V), pack_internal (V := V), definable_le P, definable_le Q]

/-- Comparison of codes. -/
theorem below_iff : Below P Q (pack p q) (pack r t) ↔ P.Le p r ∧ Q.Le q t := by
  constructor
  · rintro ⟨_, -, _, -, _, -, _, -, he, hf, h⟩
    obtain ⟨rfl, rfl⟩ := pack_eq.mp he
    obtain ⟨rfl, rfl⟩ := pack_eq.mp hf
    exact h
  exact fun h ↦ ⟨_, h.1.mem_left, _, h.2.mem_left, _, h.1.mem_right, _, h.2.mem_right,
    rfl, rfl, h⟩

/-- The product order on codes. -/
def product (P Q : ForcingPoset V) : ForcingPoset V where
  P := points P.P Q.P
  le := ZFSet.pairSep (Below P Q) (points P.P Q.P) (points P.P Q.P)
  one := pack P.one Q.one
  P_mem := points_mem P.P_mem Q.P_mem
  le_mem := pairSep_mem (below_def P Q) (points_mem P.P_mem Q.P_mem)
    (points_mem P.P_mem Q.P_mem)
  one_mem := pack_mem P.one_mem Q.one_mem
  one_mem_P := pack_points.mpr ⟨P.one_mem_P, Q.one_mem_P⟩
  le_subset := Filling.pairSep_subset
  le_refl := by
    intro x hx
    refine pair_mem_pairSep.mpr ⟨hx, hx, ?_⟩
    obtain ⟨p, hp, q, hq, rfl⟩ := mem_points.mp hx
    exact below_iff.mpr ⟨.refl hp, .refl hq⟩
  le_trans := by
    intro x y z h₁ h₂
    obtain ⟨hx, hy, h₁⟩ := pair_mem_pairSep.mp h₁
    obtain ⟨-, hz, h₂⟩ := pair_mem_pairSep.mp h₂
    refine pair_mem_pairSep.mpr ⟨hx, hz, ?_⟩
    obtain ⟨_, -, _, -, rfl⟩ := mem_points.mp hx
    obtain ⟨_, -, _, -, rfl⟩ := mem_points.mp hy
    obtain ⟨_, -, _, -, rfl⟩ := mem_points.mp hz
    obtain ⟨h₁, h₂'⟩ := below_iff.mp h₁
    obtain ⟨h₃, h₄⟩ := below_iff.mp h₂
    exact below_iff.mpr ⟨h₁.trans h₃, h₂'.trans h₄⟩
  le_one := by
    intro x hx
    refine pair_mem_pairSep.mpr ⟨hx, pack_points.mpr ⟨P.one_mem_P, Q.one_mem_P⟩, ?_⟩
    obtain ⟨_, hp, _, hq, rfl⟩ := mem_points.mp hx
    exact below_iff.mpr ⟨P.le_one _ hp, Q.le_one _ hq⟩

/-- Membership in the product. -/
theorem mem_product : pack p q ∈ (product P Q).P ↔ p ∈ P.P ∧ q ∈ Q.P := pack_points

/-- Comparison in the product. -/
theorem product_le : (product P Q).Le (pack p q) (pack r t) ↔ P.Le p r ∧ Q.Le q t :=
  ⟨fun h ↦ below_iff.mp (pair_mem_pairSep.mp h).2.2, fun h ↦
    pair_mem_pairSep.mpr ⟨pack_points.mpr ⟨h.1.mem_left, h.2.mem_left⟩,
      pack_points.mpr ⟨h.1.mem_right, h.2.mem_right⟩, below_iff.mpr h⟩⟩

/-- Compatibility in the product. -/
theorem product_compat : (product P Q).Compat (pack p q) (pack r t) ↔
    P.Compat p r ∧ Q.Compat q t := by
  constructor
  · rintro ⟨x, hx, h₁, h₂⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := mem_points.mp hx
    exact ⟨⟨a, ha, (product_le.mp h₁).1, (product_le.mp h₂).1⟩,
      b, hb, (product_le.mp h₁).2, (product_le.mp h₂).2⟩
  rintro ⟨⟨_, ha, h₁, h₂⟩, _, hb, h₃, h₄⟩
  exact ⟨_, mem_product.mpr ⟨ha, hb⟩, product_le.mpr ⟨h₁, h₃⟩, product_le.mpr ⟨h₂, h₄⟩⟩

end TopologyByExample.Forcing.CaptureJoint
