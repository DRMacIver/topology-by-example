/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0555.ReadBasis

/-!
# Recovering a group law and testing its continuity

A ternary relation for multiplication recovers a group structure on the label type.
Continuity of both operations is equivalent to the pointwise condition on the basis.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

variable {G : Type} {X U R P e : ZFSet.{0}}

/-- A group law and unit agree with the given code on all point labels. -/
def Represents [Group G] (l : G ≃ X) (e P : ZFSet.{0}) : Prop :=
  (l 1).val = e ∧ ∀ x y z, Trip P (l x).val (l y).val (l z).val ↔ x * y = z

theorem GroupData.read (h : GroupData X e P) (l : G ≃ X) :
    ∃ _ : Group G, Represents l e P := by
  classical
  obtain ⟨i, hi⟩ := label_surj l h.1
  have hm (x y : G) : ∃ z, Trip P (l x).val (l y).val (l z).val ∧
      ∀ t, Trip P (l x).val (l y).val (l t).val → z = t := by
    obtain ⟨z, hz, h1, h2⟩ := h.2.1 _ (l x).property _ (l y).property
    obtain ⟨z, rfl⟩ := label_surj l hz
    exact ⟨z, h1, fun t ht ↦ label_inj l (h2 _ (l t).property ht).symm⟩
  choose mul hmul uniq using hm
  have hv (x : G) : ∃ y, mul y x = i := by
    obtain ⟨y, hy, h1⟩ := h.2.2.2.1 _ (l x).property
    obtain ⟨y, rfl⟩ := label_surj l hy
    exact ⟨y, uniq y x i (hi.symm ▸ h1)⟩
  choose inv hinv using hv
  let g : Group G := {
    mul := mul
    one := i
    inv := inv
    one_mul := fun x ↦ uniq i x x (by rw [hi]; exact (h.2.2.1 _ (l x).property).1)
    mul_one := fun x ↦ uniq x i x (by rw [hi]; exact (h.2.2.1 _ (l x).property).2)
    inv_mul_cancel := hinv
    mul_assoc := fun x y z ↦ (uniq x (mul y z) (mul (mul x y) z)
      (h.2.2.2.2 _ (l x).property _ (l y).property _ (l z).property _ (l (mul x y)).property
        _ (l (mul y z)).property _ (l (mul (mul x y) z)).property
        (hmul _ _) (hmul _ _) (hmul _ _))).symm }
  exact ⟨g, hi, fun x y z ↦ ⟨uniq x y z, fun he ↦ he ▸ hmul x y⟩⟩

variable [Group G] {l : G ≃ X}

theorem Represents.data (h : Represents l e P) : GroupData X e P := by
  refine ⟨h.1 ▸ (l 1).property, ?_, ?_, ?_, ?_⟩
  · intro x hx y hy
    obtain ⟨x, rfl⟩ := label_surj l hx
    obtain ⟨y, rfl⟩ := label_surj l hy
    refine ⟨_, (l (x * y)).property, (h.2 _ _ _).mpr rfl, ?_⟩
    intro z hz
    obtain ⟨z, rfl⟩ := label_surj l hz
    exact fun he ↦ congrArg (fun t ↦ (l t).val) ((h.2 _ _ _).mp he).symm
  · intro x hx
    obtain ⟨x, rfl⟩ := label_surj l hx
    rw [← h.1]
    exact ⟨(h.2 _ _ _).mpr (one_mul _), (h.2 _ _ _).mpr (mul_one _)⟩
  · intro x hx
    obtain ⟨x, rfl⟩ := label_surj l hx
    exact ⟨_, (l x⁻¹).property, h.1 ▸ (h.2 _ _ _).mpr (inv_mul_cancel x)⟩
  · intro x hx y hy z hz a ha b hb c hc
    obtain ⟨x, rfl⟩ := label_surj l hx
    obtain ⟨y, rfl⟩ := label_surj l hy
    obtain ⟨z, rfl⟩ := label_surj l hz
    obtain ⟨a, rfl⟩ := label_surj l ha
    obtain ⟨b, rfl⟩ := label_surj l hb
    obtain ⟨c, rfl⟩ := label_surj l hc
    simp only [h.2]
    rintro rfl rfl rfl
    exact (mul_assoc _ _ _).symm


variable [TopologicalSpace G]

private theorem decode_continuity (h : Represents l e P) (hb : BasisData X U R)
    (hp : Presents l U R) : ContinuousData X e P U R → IsTopologicalGroup G := by
  rintro ⟨hm, hi⟩
  refine { continuous_mul := continuous_def.mpr ?_, continuous_inv := continuous_def.mpr ?_ }
  · intro A hA
    refine isOpen_prod_iff.mpr ?_
    intro x y hxy
    obtain ⟨a, ha, ea⟩ := (hp A).mp hA (x * y) hxy
    obtain ⟨b, ha', c, hc, ec⟩ := hm _ (l x).property _ (l y).property _ (l (x * y)).property
      ((h.2 _ _ _).mpr rfl) a ha
    obtain ⟨ob, xb⟩ := hb.open_patch hp ha' x
    obtain ⟨oc, yc⟩ := hb.open_patch hp hc y
    refine ⟨_, _, ob, oc, xb, yc, ?_⟩
    rintro ⟨s, t⟩ ⟨hs, ht⟩
    exact ea (ec _ (l s).property _ (l t).property _ (l (s * t)).property hs ht
      ((h.2 _ _ _).mpr rfl))
  · intro A hA
    refine (hp _).mpr ?_
    intro x hx
    obtain ⟨a, ha, ea⟩ := (hp A).mp hA x⁻¹ hx
    obtain ⟨b, hb', eb⟩ := hi _ (l x).property _ (l x⁻¹).property
      (h.1 ▸ (h.2 _ _ _).mpr (inv_mul_cancel x)) a ha
    refine ⟨b, hb', ?_⟩
    intro s hs
    exact ea (eb _ (l s).property _ (l s⁻¹).property hs
      (h.1 ▸ (h.2 _ _ _).mpr (inv_mul_cancel s)))

private theorem encode_continuity (h : Represents l e P) (hb : BasisData X U R)
    (hp : Presents l U R) : IsTopologicalGroup G → ContinuousData X e P U R := by
  intro ht
  constructor
  · intro x hx y hy z hz
    obtain ⟨x, rfl⟩ := label_surj l hx
    obtain ⟨y, rfl⟩ := label_surj l hy
    obtain ⟨z, rfl⟩ := label_surj l hz
    rw [h.2]
    rintro rfl a ha
    obtain ⟨oa, xa⟩ := hb.open_patch hp ha (x * y)
    obtain ⟨B, C, ob, oc, xb, yc, he⟩ :=
      isOpen_prod_iff.mp (oa.preimage continuous_mul) x y xa
    obtain ⟨b, hb', eb⟩ := (hp B).mp ob x xb
    obtain ⟨c, hc, ec⟩ := (hp C).mp oc y yc
    refine ⟨b, hb', c, hc, ?_⟩
    intro s hs t ht w hw
    obtain ⟨s, rfl⟩ := label_surj l hs
    obtain ⟨t, rfl⟩ := label_surj l ht
    obtain ⟨w, rfl⟩ := label_surj l hw
    rw [h.2]
    rintro es et rfl
    change s * t ∈ patch l R a (x * y)
    have hh : (s, t) ∈ B ×ˢ C := ⟨eb es, ec et⟩
    have hst := he hh
    exact hst
  · intro x hx y hy
    obtain ⟨x, rfl⟩ := label_surj l hx
    obtain ⟨y, rfl⟩ := label_surj l hy
    rw [← h.1, h.2, mul_eq_one_iff_eq_inv]
    rintro rfl a ha
    obtain ⟨oa, xa⟩ := hb.open_patch hp ha x⁻¹
    have c : IsOpen {y : G | y⁻¹ ∈ patch l R a x⁻¹} := oa.preimage continuous_inv
    have mx : x ∈ {y : G | y⁻¹ ∈ patch l R a x⁻¹} := xa
    obtain ⟨b, hb', eb⟩ := (hp _).mp c x mx
    refine ⟨b, hb', ?_⟩
    intro s hs t ht
    obtain ⟨s, rfl⟩ := label_surj l hs
    obtain ⟨t, rfl⟩ := label_surj l ht
    rw [h.2, mul_eq_one_iff_eq_inv]
    rintro es rfl
    change s⁻¹ ∈ patch l R a x⁻¹
    exact eb es

theorem Represents.continuity (h : Represents l e P) (hb : BasisData X U R)
    (hp : Presents l U R) : ContinuousData X e P U R ↔ IsTopologicalGroup G := by
  exact ⟨decode_continuity h hb hp, encode_continuity h hb hp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0555
