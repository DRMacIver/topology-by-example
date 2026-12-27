/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalVolterra
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import TopologyByExample.Theorems.VolterraSelections
import Mathlib.Tactic.TypeStar

/-!
# Volterra spaces with a sigma-locally finite π-base

Assume the Gδ points are dense. If a space with a sigma-locally finite
π-base is meagre, there are two disjoint dense Gδ sets. Thus weak Volterra
coincides with second category, and Volterra with Baire.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace VolterraSelections

private structure Pair (X : Type*) [TopologicalSpace X] where
  left : Set X
  right : Set X
  left_gδ : IsGδ left
  right_gδ : IsGδ right
  disj : Disjoint left right
  nowhere : IsNowhereDense (left ∪ right)

private def Pair.support (p : Pair X) : Set X := p.left ∪ p.right

private theorem next {B : Set (Set X)} (ho : ∀ U ∈ B, IsOpen U ∧ U.Nonempty)
    (hl : LocallyFinite (fun b : B ↦ (b : Set X)))
    (hg : Dense {x : X | IsGδ ({x} : Set X)}) (hn : ∀ x : X, IsNowhereDense ({x} : Set X))
    {T : Set X} (ht : IsNowhereDense T) :
    ∃ p : Pair X, Disjoint p.support T ∧
      ∀ U ∈ B, (U ∩ p.left).Nonempty ∧ (U ∩ p.right).Nonempty := by
  obtain ⟨A, ga, na, da, ha⟩ := select ho hl hg hn ht
  obtain ⟨C, gc, nc, dc, hc⟩ := select ho hl hg hn (ht.union na)
  exact ⟨⟨A, C, ga, gc, (dc.mono_right subset_union_right).symm, na.union nc⟩,
    disjoint_union_left.mpr ⟨da, dc.mono_right subset_union_left⟩, fun U hu ↦ ⟨ha U hu, hc U hu⟩⟩

private theorem sequence {B : ℕ → Set (Set X)}
    (ho : ∀ U ∈ ⋃ n, B n, IsOpen U ∧ U.Nonempty)
    (hl : ∀ n, LocallyFinite (fun b : B n ↦ (b : Set X)))
    (hg : Dense {x : X | IsGδ ({x} : Set X)})
    {F : ℕ → Set X} (hf : ∀ n, IsNowhereDense (F n)) (hcov : ∀ x, ∃ n, x ∈ F n) :
    ∃ p : ℕ → Pair X, (∀ n U, U ∈ B n →
      (U ∩ (p n).left).Nonempty ∧ (U ∩ (p n).right).Nonempty) ∧
      (∀ m n, m < n → Disjoint (p n).support (p m).support) ∧
      ∀ m n, m ≤ n → Disjoint (p n).support (F m) := by
  have hn (x : X) : IsNowhereDense ({x} : Set X) := by
    obtain ⟨n, hx⟩ := hcov x
    exact (hf n).mono (singleton_subset_iff.mpr hx)
  let T (n : ℕ) (f : ∀ i < n, Pair X) := (⋃ i : Fin n, (f i i.isLt).support) ∪
    ⋃ i : Fin (n + 1), F i
  have ht n (f : ∀ i < n, Pair X) : IsNowhereDense (T n f) :=
    (IsNowhereDense.iUnion fun i : Fin n ↦ (f i i.isLt).nowhere).union
      (IsNowhereDense.iUnion fun i : Fin (n + 1) ↦ hf i)
  choose G hG hh using fun n f ↦ next (fun U hu ↦ ho U (mem_iUnion.mpr ⟨n, hu⟩))
    (hl n) hg hn (ht n f)
  let p := Nat.strongRec (motive := fun _ ↦ Pair X) G
  have he (n : ℕ) : p n = G n fun i _ ↦ p i := Nat.strongRec_eq ..
  refine ⟨p, fun n ↦ ?_, fun m n h ↦ ?_, fun m n h ↦ ?_⟩
  · rw [he n]
    exact hh n _
  · rw [he n]
    exact (hG n _).mono_right fun x hx ↦ Or.inl (mem_iUnion.mpr ⟨⟨m, h⟩, hx⟩)
  rw [he n]
  exact (hG n _).mono_right fun x hx ↦ Or.inr (mem_iUnion.mpr ⟨⟨m, Nat.lt_succ_of_le h⟩, hx⟩)

private theorem dense_gδ {B : ℕ → Set (Set X)} (hb : Cardinals.IsPiBase (⋃ n, B n))
    {F : ℕ → Set X} (hc : ∀ n, IsClosed (F n)) (hcov : ∀ x, ∃ n, x ∈ F n)
    {A : ℕ → Set X} (hg : ∀ n, IsGδ (A n)) (hh : ∀ n U, U ∈ B n → (U ∩ A n).Nonempty)
    (ha : ∀ m n, m ≤ n → Disjoint (A n) (F m)) :
    Dense (⋃ n, A n) ∧ IsGδ (⋃ n, A n) := by
  constructor
  · refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
    obtain ⟨V, hv, hs⟩ := hb.2 U ho hn
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    obtain ⟨x, hx, hxa⟩ := hh n V hn
    exact ⟨x, hs hx, mem_iUnion.mpr ⟨n, hxa⟩⟩
  suffices (⋃ n, A n) = ⋂ n, (F n)ᶜ ∪ ⋃ i : Fin (n + 1), A i by
    rw [this]
    exact IsGδ.iInter fun n ↦ (hc n).isOpen_compl.isGδ.union (IsGδ.iUnion fun _ ↦ hg _)
  ext x
  constructor
  · intro hx
    obtain ⟨m, hm⟩ := mem_iUnion.mp hx
    refine mem_iInter.mpr fun n ↦ ?_
    rcases le_or_gt m n with h | h
    · exact Or.inr (mem_iUnion.mpr ⟨⟨m, Nat.lt_succ_of_le h⟩, hm⟩)
    exact Or.inl fun hxn ↦ disjoint_left.mp (ha n m h.le) hm hxn
  intro hx
  obtain ⟨n, hn⟩ := hcov x
  obtain ⟨i, hi⟩ := mem_iUnion.mp ((mem_iInter.mp hx n).resolve_left fun h ↦ h hn)
  exact mem_iUnion.mpr ⟨i, hi⟩

/-- A closed nowhere dense cover gives disjoint dense Gδ sets. -/
theorem disjoint_dense_gδ (hb : SigmaLocallyFinitePiBase X)
    (hg : Dense {x : X | IsGδ ({x} : Set X)}) {F : ℕ → Set X}
    (hc : ∀ n, IsClosed (F n)) (hf : ∀ n, IsNowhereDense (F n)) (hcov : ∀ x, ∃ n, x ∈ F n) :
    ∃ A C : Set X, Dense A ∧ IsGδ A ∧ Dense C ∧ IsGδ C ∧ Disjoint A C := by
  obtain ⟨B, hb, hl⟩ := hb
  obtain ⟨p, hh, hd, ha⟩ := sequence hb.1 hl hg hf hcov
  obtain ⟨da, ga⟩ := dense_gδ hb hc hcov (fun n ↦ (p n).left_gδ)
    (fun n U hu ↦ (hh n U hu).1) fun m n h ↦ (ha m n h).mono_left subset_union_left
  obtain ⟨dc, gc⟩ := dense_gδ hb hc hcov (fun n ↦ (p n).right_gδ)
    (fun n U hu ↦ (hh n U hu).2) fun m n h ↦ (ha m n h).mono_left subset_union_right
  refine ⟨_, _, da, ga, dc, gc, disjoint_left.mpr fun x hx hy ↦ ?_⟩
  obtain ⟨m, hm⟩ := mem_iUnion.mp hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  rcases lt_trichotomy m n with h | rfl | h
  · exact disjoint_left.mp (hd m n h) (Or.inr hn) (Or.inl hm)
  · exact disjoint_left.mp (p m).disj hm hn
  exact disjoint_left.mp (hd n m h) (Or.inl hm) (Or.inr hn)

end VolterraSelections

/-- Weak Volterra implies second category if there is a sigma-locally finite π-base
and the Gδ points are dense. -/
theorem WeaklyVolterraSpace.secondCategory_of_dense (h : WeaklyVolterraSpace X)
    (hb : SigmaLocallyFinitePiBase X) (hg : Dense {x : X | IsGδ ({x} : Set X)}) :
    ¬ IsMeagre (univ : Set X) := by
  intro hm
  obtain ⟨S, hn, hc, hs⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
  obtain ⟨x⟩ := not_isEmpty_iff.mp h.not_empty
  obtain ⟨U, hu, _⟩ := mem_sUnion.mp (hs (mem_univ x))
  obtain ⟨A, rfl⟩ := hc.exists_eq_range ⟨U, hu⟩
  have hcov (y : X) : ∃ n, y ∈ closure (A n) := by
    obtain ⟨_, ⟨n, rfl⟩, hy⟩ := mem_sUnion.mp (hs (mem_univ y))
    exact ⟨n, subset_closure hy⟩
  obtain ⟨D, E, dd, gd, de, ge, he⟩ := VolterraSelections.disjoint_dense_gδ hb hg
    (fun _ ↦ isClosed_closure) (fun n ↦ (hn _ (mem_range_self n)).closure) hcov
  obtain ⟨y, hyd, hye⟩ := h D E dd gd de ge
  exact disjoint_left.mp he hyd hye

/-- Weak Volterra spaces with Gδ points and a sigma-locally finite π-base are nonmeagre. -/
theorem WeaklyVolterraSpace.secondCategory (h : WeaklyVolterraSpace X)
    (hb : SigmaLocallyFinitePiBase X) (hg : ∀ x : X, IsGδ ({x} : Set X)) :
    ¬ IsMeagre (univ : Set X) :=
  h.secondCategory_of_dense hb fun x ↦ subset_closure (hg x)

/-- Volterra implies Baire if there is a sigma-locally finite π-base and the Gδ points
are dense. -/
theorem VolterraSpace.baire_of_dense (h : VolterraSpace X)
    (hb : SigmaLocallyFinitePiBase X) (hg : Dense {x : X | IsGδ ({x} : Set X)}) :
    BaireSpace X := by
  refine baireSpace_iff_interior_iUnion_eq_empty.mpr fun F hc hf ↦ ?_
  let U := interior (⋃ n, F n)
  have ho : IsOpen U := isOpen_interior
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  have hw := iff_weakly_open.mp h U ho ⟨x, hx⟩
  have hi : Dense {x : U | IsGδ ({x} : Set U)} := by
    refine (hg.preimage ho.isOpenMap_subtypeVal).mono fun y hy ↦ ?_
    have hy' : IsGδ ({y.val} : Set X) := hy
    have he : (Subtype.val : U → X) ⁻¹' {y.val} = {y} := by
      ext z
      exact Subtype.ext_iff.symm
    change IsGδ ({y} : Set U)
    rw [← he]
    exact hy'.preimage continuous_subtypeVal
  let G (n : ℕ) := (Subtype.val : U → X) ⁻¹' F n
  have hgc (n : ℕ) : IsClosed (G n) := (hc n).preimage continuous_subtypeVal
  have hgn (n : ℕ) : IsNowhereDense (G n) := by
    rw [(hgc n).isNowhereDense_iff]
    unfold G
    rw [← ho.isOpenMap_subtypeVal.preimage_interior_eq_interior_preimage continuous_subtypeVal,
      (hc n).isNowhereDense_iff.mp (hf n), preimage_empty]
  have hcov (y : U) : ∃ n, y ∈ G n := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (show y.val ∈ ⋃ n, F n from interior_subset y.property)
    exact ⟨n, hn⟩
  obtain ⟨A, C, da, ga, dc, gc, he⟩ := VolterraSelections.disjoint_dense_gδ
    (hb.of_isOpenEmbedding ho.isOpenEmbedding_subtypeVal) hi hgc hgn hcov
  obtain ⟨y, hya, hyc⟩ := hw A C da ga dc gc
  exact disjoint_left.mp he hya hyc

/-- Volterra spaces with Gδ points and a sigma-locally finite π-base are Baire. -/
theorem VolterraSpace.baire (h : VolterraSpace X) (hb : SigmaLocallyFinitePiBase X)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : BaireSpace X :=
  h.baire_of_dense hb fun x ↦ subset_closure (hg x)

end TopologyByExample
