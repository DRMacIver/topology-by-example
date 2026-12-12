/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OkunevProduct.Space

/-!
# The countable factor and the failure of countable tightness in Okunev's product

For `B` in the Cantor space, `Hgrp B` is the group of restrictions to `B` of the maps
`C → ℤ/2` depending on finitely many coordinates, with the topology of pointwise convergence on
`B`. It is countable. Following Okunev (Comment. Math. Univ. Carolin. 37 (1996), proof of
Theorem 1), when `B` is uncountable the product `C_p(X_B, 2) × Hgrp B` does not have countable
tightness (`not_countablyTightSpace_prod`): the pairs `(f_{F,U}, 1_U|_B)`, for `F ⊆ B` finite
and `U` a clopen cylinder missing `F`, where `f_{F,U}` vanishes exactly on `U ∪ F`, accumulate at
zero, but no countable family of them does.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function PiNat

namespace TopologyByExample.OpenProblems.Solutions.OkunevProduct

/-- The maps from the Cantor space to `ℤ/2` depending only on finitely many coordinates. -/
def LC : AddSubgroup (Cantor → ZMod 2) where
  carrier := {f | ∃ N, ∀ x y : Cantor, (∀ k < N, x k = y k) → f x = f y}
  zero_mem' := ⟨0, fun _ _ _ ↦ rfl⟩
  add_mem' := by
    rintro f g ⟨N, hN⟩ ⟨M, hM⟩
    refine ⟨max N M, fun x y h ↦ ?_⟩
    simp only [Pi.add_apply]
    rw [hN x y fun k hk ↦ h k (by omega), hM x y fun k hk ↦ h k (by omega)]
  neg_mem' := by
    rintro f ⟨N, hN⟩
    exact ⟨N, fun x y h ↦ by simp only [Pi.neg_apply, hN x y h]⟩

/-- The tail extension by `false` of a finite word. -/
def extend {N : ℕ} (σ : Fin N → Bool) (k : ℕ) : Bool := if h : k < N then σ ⟨k, h⟩ else false

theorem countable_LC : (LC : Set (Cantor → ZMod 2)).Countable := by
  refine (countable_iUnion fun N : ℕ ↦ countable_range
    fun g : (Fin N → Bool) → ZMod 2 ↦ fun x : Cantor ↦ g fun k ↦ x k).mono ?_
  rintro f ⟨N, hN⟩
  refine mem_iUnion.mpr ⟨N, fun σ ↦ f (extend σ), funext fun x ↦ ?_⟩
  exact hN _ _ fun k hk ↦ by simp [extend, hk]

/-- Restriction of maps on the Cantor space to `B`. -/
def resB (B : Set Cantor) : (Cantor → ZMod 2) →+ (B → ZMod 2) where
  toFun f b := f b
  map_zero' := rfl
  map_add' _ _ := rfl

/-- The countable factor `H`. -/
def Hgrp (B : Set Cantor) : AddSubgroup (B → ZMod 2) := LC.map (resB B)

instance (B : Set Cantor) : Countable (Hgrp B) := by
  have : ((Hgrp B : Set (B → ZMod 2))).Countable := by
    rw [Hgrp, AddSubgroup.coe_map]
    exact countable_LC.image _
  exact this.to_subtype

/-- The clopen cylinder determined by a set of words of length `N`. -/
def cyl (N : ℕ) (S : Set (Fin N → Bool)) : Set Cantor := {x | (fun k : Fin N ↦ x k) ∈ S}

theorem isClopen_cyl (N : ℕ) (S : Set (Fin N → Bool)) : IsClopen (cyl N S) := by
  have hc : Continuous fun x : Cantor ↦ fun k : Fin N ↦ x k :=
    continuous_pi fun k ↦ continuous_apply _
  exact ⟨(isClosed_discrete S).preimage hc, (isOpen_discrete S).preimage hc⟩

/-- Disjoint finite sets of the Cantor space are separated by a cylinder. -/
theorem exists_cyl {P Q : Finset Cantor} (h : ∀ p ∈ P, p ∉ Q) :
    ∃ N S, (∀ p ∈ P, p ∈ cyl N S) ∧ ∀ q ∈ Q, q ∉ cyl N S := by
  set N := (P ×ˢ Q).sup fun pq ↦ firstDiff pq.1 pq.2 + 1
  refine ⟨N, (fun p : Cantor ↦ fun k : Fin N ↦ p k) '' P, fun p hp ↦ ⟨p, hp, rfl⟩, ?_⟩
  rintro q hq ⟨p, hp, he⟩
  have hpq : p ≠ q := fun he' ↦ h p hp (he' ▸ hq)
  have hle : firstDiff p q + 1 ≤ N :=
    Finset.le_sup (f := fun pq : Cantor × Cantor ↦ firstDiff pq.1 pq.2 + 1) (b := (p, q))
      (Finset.mem_product.mpr ⟨hp, hq⟩)
  exact apply_firstDiff_ne hpq (congr_fun he ⟨firstDiff p q, by omega⟩)

theorem continuous_ite_of_isClopen {Y : Type*} [TopologicalSpace Y] {S : Set Y}
    [DecidablePred (· ∈ S)] (hS : IsClopen S) (a b : ZMod 2) :
    Continuous fun y ↦ if y ∈ S then a else b := by
  have h := (continuous_boolIndicator_iff_isClopen S).mpr hS
  have he : (fun y ↦ if y ∈ S then a else b) = (fun c : Bool ↦ if c then a else b) ∘
      S.boolIndicator := by
    funext y
    by_cases hy : y ∈ S <;> simp [Set.boolIndicator, hy]
  rw [he]
  exact continuous_of_discreteTopology.comp h

variable {B : Set Cantor}

/-- The data of one member of Okunev's family. -/
structure Idx (B : Set Cantor) where
  /-- The finite set `F ⊆ B`. -/
  F : Finset Cantor
  hF : (F : Set Cantor) ⊆ B
  /-- The length of the cylinder words. -/
  N : ℕ
  /-- The words of the cylinder `U`. -/
  S : Set (Fin N → Bool)
  hd : ∀ x ∈ F, x ∉ cyl N S

instance : Nonempty (Idx B) :=
  ⟨⟨∅, by simp, 0, ∅, by simp⟩⟩

open Classical in
/-- The first coordinate `f_{F,U}`: zero exactly on `U ∪ F`. -/
def fFU (i : Idx B) (x : XB B) : ZMod 2 :=
  if toC x ∈ cyl i.N i.S ∪ (i.F : Set Cantor) then 0 else 1

open Classical in
/-- The indicator of the cylinder `U` on the Cantor space. -/
def indU (i : Idx B) (x : Cantor) : ZMod 2 := if x ∈ cyl i.N i.S then 1 else 0

theorem continuous_fFU (i : Idx B) : Continuous (fFU i) := by
  classical
  have hS : IsClopen (toC (B := B) ⁻¹' (cyl i.N i.S ∪ (i.F : Set Cantor))) := by
    refine ⟨?_, ?_⟩
    · rw [← isOpen_compl_iff, ← preimage_compl]
      exact isOpen_preimage_toC ((isClopen_cyl _ _).isClosed.union
        i.F.finite_toSet.isClosed).isOpen_compl
    · rw [preimage_union]
      refine (isOpen_preimage_toC (isClopen_cyl _ _).isOpen).union ?_
      have : toC (B := B) ⁻¹' (i.F : Set Cantor) = ⋃ x ∈ i.F, {ofC x} := by
        ext y
        refine ⟨fun hy ↦ mem_iUnion₂.mpr ⟨toC y, hy, rfl⟩, fun hy ↦ ?_⟩
        obtain ⟨x, hx, hy⟩ := mem_iUnion₂.mp hy
        rw [mem_singleton_iff.mp hy]
        exact hx
      rw [this]
      exact isOpen_biUnion fun x hx ↦ isOpen_singleton_XB (i.hF hx)
  refine (continuous_ite_of_isClopen hS (0 : ZMod 2) 1).congr fun x ↦ ?_
  by_cases h : toC x ∈ cyl i.N i.S ∪ (i.F : Set Cantor)
  · simp only [fFU, mem_preimage, h, ↓reduceIte]
  · simp only [fFU, mem_preimage, h, ↓reduceIte]

theorem indU_mem (i : Idx B) : indU i ∈ LC :=
  ⟨i.N, fun x y h ↦ by
    have : (fun k : Fin i.N ↦ x k) = fun k : Fin i.N ↦ y k := funext fun k ↦ h k k.isLt
    have hxy : x ∈ cyl i.N i.S ↔ y ∈ cyl i.N i.S := by
      simp only [cyl, mem_ofPred_eq, this]
    by_cases hx : x ∈ cyl i.N i.S
    · simp only [indU, hx, hxy.mp hx, ↓reduceIte]
    · simp only [indU, hx, mt hxy.mpr hx, ↓reduceIte]⟩

/-- The member of Okunev's family indexed by `i`. -/
def elt (i : Idx B) : Kgrp B × Hgrp B :=
  (⟨fFU i, continuous_fFU i⟩, ⟨resB B (indU i), AddSubgroup.mem_map_of_mem _ (indU_mem i)⟩)

theorem zero_mem_closure : (0 : Kgrp B × Hgrp B) ∈ closure (range (elt (B := B))) := by
  classical
  rw [mem_closure_iff_nhds]
  intro t ht
  rw [nhds_prod_eq, mem_prod_iff] at ht
  obtain ⟨t₁, ht₁, t₂, ht₂, ht⟩ := ht
  rw [nhds_subtype, mem_comap] at ht₁ ht₂
  obtain ⟨N₁, hN₁, hN₁t⟩ := ht₁
  obtain ⟨N₂, hN₂, hN₂t⟩ := ht₂
  obtain ⟨I₁, hI₁⟩ := exists_finset_of_mem_nhds hN₁
  obtain ⟨I₂, hI₂⟩ := exists_finset_of_mem_nhds hN₂
  set F : Finset Cantor := (I₁.image toC).filter (· ∈ B) ∪ I₂.image Subtype.val
  set P : Finset Cantor := (I₁.image toC).filter (· ∉ B)
  have hFB : (F : Set Cantor) ⊆ B := by
    intro x hx
    simp only [F, Finset.coe_union, Finset.coe_filter, Finset.coe_image, mem_union,
      mem_ofPred_eq, mem_image] at hx
    rcases hx with ⟨-, h⟩ | ⟨b, -, rfl⟩
    · exact h
    · exact b.property
  obtain ⟨N, S, hP, hF⟩ := exists_cyl (P := P) (Q := F) fun p hp hpF ↦ by
    simp only [P, Finset.mem_filter] at hp
    exact hp.2 (hFB hpF)
  let i : Idx B := ⟨F, hFB, N, S, hF⟩
  refine ⟨elt i, ht ⟨hN₁t (hI₁ _ fun x hx ↦ ?_), hN₂t (hI₂ _ fun b hb ↦ ?_)⟩, i, rfl⟩
  · change fFU i x = 0
    by_cases hxB : toC x ∈ B
    · have : toC x ∈ F := Finset.mem_union_left _
        (Finset.mem_filter.mpr ⟨Finset.mem_image_of_mem _ hx, hxB⟩)
      simp [fFU, i, this]
    · have : toC x ∈ cyl N S := hP _ (Finset.mem_filter.mpr ⟨Finset.mem_image_of_mem _ hx, hxB⟩)
      simp [fFU, i, this]
  · change indU i b = 0
    have : (b : Cantor) ∉ cyl N S := hF _ (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hb))
    simp [indU, i, this]

/-- **Okunev's product is not countably tight.** -/
theorem not_countablyTightSpace_prod (hB : ¬ B.Countable) :
    ¬ CountablyTightSpace (Kgrp B × Hgrp B) := by
  classical
  intro h
  obtain ⟨C, hCS, hCc, hC⟩ := h.out _ _ (zero_mem_closure (B := B))
  choose! g hg using fun c (hc : c ∈ C) ↦ hCS hc
  have hFs : (⋃ c ∈ C, ((g c).F : Set Cantor)).Countable :=
    hCc.biUnion fun c _ ↦ (g c).F.finite_toSet.countable
  obtain ⟨b, hbB, hbF⟩ : ∃ b ∈ B, b ∉ ⋃ c ∈ C, ((g c).F : Set Cantor) := by
    by_contra hn
    push Not at hn
    exact hB (hFs.mono hn)
  let O : Set (Kgrp B × Hgrp B) :=
    {t | (t.1 : XB B → ZMod 2) (ofC b) = 0 ∧ (t.2 : B → ZMod 2) ⟨b, hbB⟩ = 0}
  have hO : IsOpen O := by
    have h1 : Continuous fun t : Kgrp B × Hgrp B ↦ (t.1 : XB B → ZMod 2) (ofC b) :=
      (continuous_apply _).comp (continuous_subtypeVal.comp continuous_fst)
    have h2 : Continuous fun t : Kgrp B × Hgrp B ↦ (t.2 : B → ZMod 2) ⟨b, hbB⟩ :=
      (continuous_apply _).comp (continuous_subtypeVal.comp continuous_snd)
    exact ((isOpen_discrete {0}).preimage h1).inter ((isOpen_discrete {0}).preimage h2)
  obtain ⟨c, ⟨hc1, hc2⟩, hcC⟩ := mem_closure_iff.mp hC O hO ⟨rfl, rfl⟩
  rw [← hg c hcC] at hc1 hc2
  have hbF' : b ∉ ((g c).F : Set Cantor) := fun hb ↦ hbF (mem_iUnion₂.mpr ⟨c, hcC, hb⟩)
  change fFU (g c) (ofC b) = 0 at hc1
  change indU (g c) b = 0 at hc2
  by_cases hbU : b ∈ cyl (g c).N (g c).S
  · simp [indU, hbU] at hc2
  · have : toC (ofC (B := B) b) ∉ cyl (g c).N (g c).S ∪ ((g c).F : Set Cantor) :=
      fun h ↦ h.elim hbU hbF'
    simp [fFU, this] at hc1

end TopologyByExample.OpenProblems.Solutions.OkunevProduct
