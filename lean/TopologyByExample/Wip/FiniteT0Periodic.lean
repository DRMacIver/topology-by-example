/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionQuillenCertificates
public import TopologyByExample.Wip.FiniteT0FullAsphericalCertCovering
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Asphericity by unwrapping a four-point circle

Number the layers cyclically, with even layers below odd ones. Pulling back
the infinite fence gives a covering. Compact subsets lie in finite strips.
Each strip can be shortened from the right by the fibre theorem, alternating
between principal ideals and principal filters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology ContinuousMap TopologyByExample.McCord.Realization

namespace TopologyByExample.FinitePoset.Periodic

variable {X : Type} [PartialOrder X]

/-- A map to the crown with even residues minimal. -/
structure Cycle (X : Type) [PartialOrder X] where
  /-- Residue modulo four specifying the layer. -/
  colour : X → ℤ
  step : ∀ x y, x ≤ y → colour x % 4 = colour y % 4 ∨ colour x % 2 = 0 ∧ colour y % 2 = 1

variable (c : Cycle X)

/-- The pullback of the infinite fence. -/
@[ext] structure Lift where
  /-- Point of the original order. -/
  point : X
  /-- Integer lifting its cyclic layer. -/
  level : ℤ
  valid : level % 4 = c.colour point % 4

variable {c}

instance : PartialOrder (Lift c) where
  le a b := a.point ≤ b.point ∧ (a.level = b.level ∨
    a.level % 2 = 0 ∧ (b.level = a.level - 1 ∨ b.level = a.level + 1))
  le_refl a := ⟨le_rfl, Or.inl rfl⟩
  le_trans a b d h k := ⟨h.1.trans k.1, by have := h.2; have := k.2; omega⟩
  le_antisymm a b h k := Lift.ext (le_antisymm h.1 k.1) (by have := h.2; have := k.2; omega)

instance : TopologicalSpace (Lift c) := Topology.upperSet _
instance : Topology.IsUpperSet (Lift c) := ⟨rfl⟩

theorem close {a b : Lift c} (h : a ≤ b) :
    a.level = b.level ∨ a.level % 2 = 0 ∧ (b.level = a.level - 1 ∨ b.level = a.level + 1) :=
  h.2

variable (c)

theorem covering : IsOrderCovering (Lift.point (c := c)) := by
  refine ⟨fun _ _ h ↦ h.1, ?_, ?_, ?_, ?_⟩
  · intro a x y hx hy h
    refine ⟨h, ?_⟩
    have := close hx
    have := close hy
    have := x.valid
    have := y.valid
    have := c.step _ _ h
    omega
  · intro a b h
    have := c.step _ _ h
    have := a.valid
    by_cases he : a.level % 4 = c.colour b % 4
    · exact ⟨⟨b, _, he⟩, ⟨h, Or.inl rfl⟩, rfl⟩
    by_cases hm : (a.level - 1) % 4 = c.colour b % 4
    · exact ⟨⟨b, _, hm⟩, ⟨h, Or.inr ⟨by omega, Or.inl rfl⟩⟩, rfl⟩
    exact ⟨⟨b, a.level + 1, by omega⟩, ⟨h, Or.inr ⟨by omega, Or.inr rfl⟩⟩, rfl⟩
  · intro a x y hx hy h
    have he := x.valid
    rw [h] at he
    have := y.valid
    have := close hx
    have := close hy
    exact Lift.ext h (by omega)
  · intro a b h
    have := c.step _ _ h
    have := a.valid
    by_cases he : a.level % 4 = c.colour b % 4
    · exact ⟨⟨b, _, he⟩, ⟨h, Or.inl rfl⟩, rfl⟩
    by_cases hm : (a.level - 1) % 4 = c.colour b % 4
    · refine ⟨⟨b, a.level - 1, hm⟩, ⟨h, Or.inr ⟨?_, Or.inr ?_⟩⟩, rfl⟩ <;> simp; omega
    refine ⟨⟨b, a.level + 1, by omega⟩, ⟨h, Or.inr ⟨?_, Or.inl ?_⟩⟩, rfl⟩ <;> simp; omega

/-- The part of the covering over a closed interval of levels. -/
def strip (l r : ℤ) : Set (Lift c) := {x | l ≤ x.level ∧ x.level ≤ r}

instance [Finite X] (l r : ℤ) : Finite (strip c l r) :=
  Finite.of_injective (fun x : strip c l r ↦
    (x.val.point, (⟨x.val.level, x.property⟩ : Icc l r))) (by
      intro a b h
      exact Subtype.ext (Lift.ext (congrArg Prod.fst h)
        (congrArg (fun t ↦ t.2.val) h)))

/-- The previous layer, restricted to points comparable to the given point. -/
@[expose] def back (x : X) : Set X :=
  {y | c.colour y % 4 = (c.colour x - 1) % 4 ∧
    (if c.colour x % 2 = 0 then x ≤ y else y ≤ x)}

variable {c} {l r : ℤ}

private def inc : strip c l r →o strip c l (r + 1) where
  toFun x := ⟨x.val, x.property.1, x.property.2.trans (by omega)⟩
  monotone' _ _ h := h

private def fibre (b : strip c l (r + 1)) : Set (strip c l r) :=
  if (r + 1) % 2 = 0 then inc ⁻¹' Ici b else inc ⁻¹' Iic b

private theorem mem_new (b : strip c l (r + 1)) (hb : b.val.level = r + 1)
    (a : strip c l r) :
    a ∈ fibre b ↔ a.val.level = r ∧ a.val.point ∈ back c b.val.point := by
  have ha := a.val.valid
  have ht := b.val.valid
  have hr := a.property.2
  simp only [fibre, back, mem_ofPred_eq]
  split_ifs with h k
  · change b.val ≤ a.val ↔ _
    constructor
    · intro hle
      have := close (a := b.val) (b := a.val) hle
      exact ⟨by omega, by omega, hle.1⟩
    · rintro ⟨e, _, hy⟩
      exact ⟨hy, Or.inr ⟨by omega, Or.inl (by omega)⟩⟩
  · omega
  · omega
  · change a.val ≤ b.val ↔ _
    constructor
    · intro hle
      have := close hle
      exact ⟨by omega, by omega, hle.1⟩
    · rintro ⟨e, _, hy⟩
      exact ⟨hy, Or.inr ⟨by omega, Or.inr (by omega)⟩⟩

private def lastFibre (hl : l ≤ r) (b : strip c l (r + 1)) (hb : b.val.level = r + 1) :
    fibre b ≃o back c b.val.point where
  toFun a := ⟨a.val.val.point, ((mem_new b hb _).mp a.property).2⟩
  invFun x :=
    let h : r % 4 = c.colour x.val % 4 := by
      have := x.property.1
      have := b.val.valid
      omega
    ⟨⟨⟨x.val, r, h⟩, hl, le_rfl⟩, (mem_new b hb _).mpr ⟨rfl, x.property⟩⟩
  left_inv a := Subtype.ext (Subtype.ext (Lift.ext rfl ((mem_new b hb _).mp a.property).1.symm))
  right_inv _ := rfl
  map_rel_iff' := by
    intro x y
    exact ⟨fun h ↦ ⟨h, Or.inl (((mem_new b hb _).mp x.property).1.trans
      ((mem_new b hb _).mp y.property).1.symm)⟩, fun h ↦ h.1⟩

variable [Finite X]

private theorem strip_step (hl : l ≤ r)
    (h : ∀ x, ContractibleSpace (OfFinite (back c x))) :
    Nonempty (OfFinite (strip c l r) ≃ₕ OfFinite (strip c l (r + 1))) := by
  let P (s : Set (strip c l r)) := ContractibleSpace (OfFinite s)
  have hf (b : strip c l (r + 1)) : P (fibre b) := by
    by_cases he : b.val.level = r + 1
    · exact (Homeomorph.contractibleSpace_iff (ofFiniteCongr (lastFibre hl b he))).mpr (h _)
    let a : strip c l r := ⟨b.val, b.property.1, by have := b.property.2; omega⟩
    unfold fibre
    split
    · exact contractibleSpace_Ici_realization a
    · exact contractibleSpace_Iic_realization a
  by_cases he : (r + 1) % 2 = 0
  · exact ⟨homotopyEquivOfContractibleUpperFilters inc fun b ↦ by
      exact (congrArg P (show fibre b = inc ⁻¹' Ici b from ite_eq_left he)).mp (hf b)⟩
  · exact ⟨FibreTheorem.homotopyEquiv inc fun b ↦ by
      exact (congrArg P (show fibre b = inc ⁻¹' Iic b from ite_eq_right he)).mp (hf b)⟩

variable (c)

/-- The order on a single layer. -/
@[expose] def layer (k : ℤ) : Set X := {x | c.colour x % 4 = k % 4}

private def single (l k : ℤ) (hk : l % 4 = k % 4) : strip c l l ≃o layer c k where
  toFun x := ⟨x.val.point, by
    change c.colour x.val.point % 4 = k % 4
    have := x.val.valid
    have := x.property.1
    have := x.property.2
    omega⟩
  invFun x := ⟨⟨x.val, l, hk.trans x.property.symm⟩, le_rfl, le_rfl⟩
  left_inv x := Subtype.ext (Lift.ext rfl (le_antisymm x.property.1 x.property.2))
  right_inv _ := rfl
  map_rel_iff' := by
    intro x y
    exact ⟨fun h ↦ ⟨h, Or.inl (le_antisymm (x.property.2.trans y.property.1)
      (y.property.2.trans x.property.1))⟩, fun h ↦ h.1⟩

private theorem strips (h : ∀ x, ContractibleSpace (OfFinite (back c x)))
    (hl : l ≤ r) : Nonempty (OfFinite (strip c l l) ≃ₕ OfFinite (strip c l r)) := by
  obtain ⟨n, rfl⟩ : ∃ n : ℕ, r = l + n := ⟨(r - l).toNat, by omega⟩
  clear hl
  induction n with
  | zero =>
    rw [show l + ((0 : ℕ) : ℤ) = l by omega]
    exact ⟨ContinuousMap.HomotopyEquiv.refl _⟩
  | succ n ih =>
    rw [Nat.cast_succ, ← add_assoc]
    exact ⟨ih.some.trans (strip_step (by omega) h).some⟩

private theorem real_iff (A : Type) [PartialOrder A] [Finite A] [TopologicalSpace A]
    [Topology.IsUpperSet A] : AsphericalSpace (OfFinite A) ↔ AsphericalSpace A := by
  let : Fintype A := Fintype.ofFinite A
  exact McCord.Realization.asphericalSpace_iff.trans
    (CWComplexes.asphericalSpace_iff_of_homotopyEquiv
      (Topology.IsUpperSet.WithUpperSetHomeomorph (α := A)).toHomotopyEquiv)

theorem strip_aspherical [TopologicalSpace X] [Topology.IsUpperSet X]
    (h : ∀ x, ContractibleSpace (OfFinite (back c x))) (k : ℤ)
    (ha : AsphericalSpace (layer c k)) (hl : l ≤ r) (hk : l % 4 = k % 4) :
    AsphericalSpace (strip c l r) := by
  apply (real_iff _).mp
  let e := (ofFiniteCongr (single c l k hk)).symm.toHomotopyEquiv.trans (strips c h hl).some
  exact (CWComplexes.asphericalSpace_iff_of_homotopyEquiv e).mp ((real_iff _).mpr ha)

omit [Finite X] in
private theorem bounded {K : Set (Lift c)} (hK : IsCompact K) (k : ℤ) :
    ∃ l r, l ≤ r ∧ l % 4 = k % 4 ∧ K ⊆ strip c l r := by
  have ho (a : Lift c) : IsOpen (Ici a) :=
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici a)
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover Ici ho fun x _ ↦ mem_iUnion.mpr ⟨x, mem_Ici.mpr le_rfl⟩
  obtain ⟨m, hm⟩ := (t.finite_toSet.image Lift.level).bddBelow
  obtain ⟨n, hn⟩ := (t.finite_toSet.image Lift.level).bddAbove
  refine ⟨m - 1 - ((m - 1 - k) % 4), max m (n + 1), by omega, by omega, ?_⟩
  intro y hy
  obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (ht hy)
  have hlo : m ≤ x.level := hm (mem_image_of_mem _ (show x ∈ (t : Set _) from hx))
  have hhi : x.level ≤ n := hn (mem_image_of_mem _ (show x ∈ (t : Set _) from hx))
  have := close (a := x) (b := y) hxy
  exact ⟨by omega, by omega⟩

/-- One aspherical layer and contractible backwards neighbourhoods suffice. -/
theorem aspherical [TopologicalSpace X] [Topology.IsUpperSet X]
    (h : ∀ x, ContractibleSpace (OfFinite (back c x))) (k : ℤ)
    (ha : AsphericalSpace (layer c k)) : AsphericalSpace X := by
  apply ((covering c).asphericalSpace_iff (fun x ↦ ⟨⟨x, c.colour x, rfl⟩, rfl⟩)).mp
  refine ⟨fun x n hn ↦ ⟨?_⟩⟩
  intro a b
  obtain ⟨p, rfl⟩ := Quotient.exists_rep a
  obtain ⟨q, rfl⟩ := Quotient.exists_rep b
  obtain ⟨l, r, hl, hk, hs⟩ := bounded c
    ((isCompact_singleton (x := x)).union
      ((isCompact_range p.val.continuous).union (isCompact_range q.val.continuous))) k
  let s : strip c l r := ⟨x, hs (Or.inl rfl)⟩
  let u : GenLoop (Fin n) (strip c l r) s :=
    ⟨⟨fun t ↦ ⟨p.val t, hs (Or.inr (Or.inl ⟨t, rfl⟩))⟩, p.val.continuous.subtype_mk _⟩,
      fun t ht ↦ Subtype.ext (p.property t ht)⟩
  let v : GenLoop (Fin n) (strip c l r) s :=
    ⟨⟨fun t ↦ ⟨q.val t, hs (Or.inr (Or.inr ⟨t, rfl⟩))⟩, q.val.continuous.subtype_mk _⟩,
      fun t ht ↦ Subtype.ext (q.property t ht)⟩
  have he := strip_aspherical c h k ha hl hk
  obtain ⟨H⟩ := Quotient.exact ((he.out s n hn).elim (Quotient.mk _ u) (Quotient.mk _ v))
  exact Quotient.sound ⟨H.compContinuousMap ⟨Subtype.val, continuous_subtypeVal⟩⟩

assert_standard_axioms aspherical

end TopologyByExample.FinitePoset.Periodic
