/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Internal
public import TopologyByExample.Theorems.DowCompacta.Pattern
import TopologyByExample.Forcing.Ambient.Tree
import TopologyByExample.Forcing.Ambient.Ordinals
import Mathlib.SetTheory.Cardinal.Regular

/-!
# Reading a compact neighbourhood system in the universe

An array of length `ω₁` and all the finite sets occurring in it
have indices in one bounded interval. The colouring there rules
out a triangular array by repetition of a finite set of colours.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel Cardinal TopologyByExample.DowCompacta Set

private abbrev X := (Ordinal.omega.{0} 2).ToType

private abbrev V := (Set.univ : Set ZFSet.{0})

private noncomputable abbrev code (x : X) : ZFSet.{0} := toZFSetOrderIso _ x

private theorem code_mem (x : X) : code x ∈ aleph2In V := by
  rw [aleph2In_univ]
  exact (toZFSetOrderIso _ x).property

private theorem bounds (x : OmegaOne → X) (F : OmegaOne → Finset X) :
    ∃ b ∈ aleph2In V, ∀ i, code (x i) ∈ b ∧ ∀ y ∈ F i, code y ∈ b := by
  let f (i : OmegaOne) := insert (x i) (F i)
  have hn (i) : (f i).Nonempty := Finset.insert_nonempty _ _
  let a (i) := (Ordinal.ToType.mk.symm ((f i).max' (hn i)) : Ordinal.{0})
  have hh : #OmegaOne < (Ordinal.omega.{0} 2).cof := by
    rw [show (2 : Ordinal.{0}) = 1 + 1 by exact one_add_one_eq_two.symm]
    change #(Ordinal.omega.{0} 1).ToType < (Ordinal.omega.{0} (1 + 1)).cof
    rw [mk_toType, Ordinal.card_omega, cof_omega_add_one]
    exact aleph_lt_aleph.mpr (lt_add_one _)
  have ha : (⨆ i, a i + 1) < Ordinal.omega.{0} 2 :=
    Ordinal.iSup_add_one_lt_of_lt_cof hh fun i ↦ (Ordinal.ToType.mk.symm _).property
  let b : X := Ordinal.ToType.mk ⟨_, ha⟩
  refine ⟨code b, code_mem b, fun i ↦ ?_⟩
  have hi (y : X) (hy : y ∈ f i) : code y ∈ code b := by
    refine toZFSetOrderIso_mem_iff.mpr ((Finset.le_max' _ _ hy).trans_lt ?_)
    rw [← Ordinal.ToType.mk.symm.lt_iff_lt]
    simp only [b, OrderIso.symm_apply_apply]
    change a i < ⨆ j, a j + 1
    exact lt_of_lt_of_le (lt_add_one (a i)) (Ordinal.le_iSup (fun j ↦ a j + 1) i)
  exact ⟨hi _ (Finset.mem_insert_self _ _), fun y hy ↦ hi y (Finset.mem_insert_of_mem hy)⟩

private def sets (H : ZFSet.{0}) (x : X) : Set X :=
  {t | ZFSet.pair (code x) (code t) ∈ H}

private theorem avoid {H : ZFSet.{0}} (h : Complete V (aleph2In V) H)
    (x : OmegaOne → X) (F : OmegaOne → Finset X)
    (hx : ∀ i, ¬ Covered (sets H) (F i) (x i))
    (hc : ∀ i j, i < j → Covered (sets H) (F j) (x i)) : False := by
  obtain ⟨b, hb, hi⟩ := bounds x F
  obtain ⟨c, -, hs, ht⟩ := h.2.1 b hb
  have pick (i : OmegaOne) (y : F i) : ∃ n : ℕ, mark (code (x i)) (code y) (zfNat n) ∈ c := by
    obtain ⟨u, hu, he⟩ := ht _ (hi i).1 _ ((hi i).2 y y.property)
      fun h ↦ hx i ⟨y, y.property, h⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hu
    exact ⟨n, he⟩
  choose k hk using pick
  let g (i : OmegaOne) := Finset.univ.image (k i)
  have hn : ¬ Function.Injective g := fun hin ↦ not_countable hin.countable
  obtain ⟨i, j, hij, he⟩ : ∃ i j, i < j ∧ g i = g j := by
    by_contra! h'
    exact hn fun i j he ↦ le_antisymm (le_of_not_gt fun hl ↦ h' j i hl he.symm)
      (le_of_not_gt fun hl ↦ h' i j hl he)
  obtain ⟨z, hz, hzx⟩ := hc i j hij
  have hz' : k j ⟨z, hz⟩ ∈ g i := he.symm ▸ Finset.mem_image_of_mem _ (Finset.mem_univ _)
  obtain ⟨y, -, hy⟩ := Finset.mem_image.mp hz'
  exact hs _ (hi i).1 _ ((hi i).2 y y.property) _ (hi j).1 _ ((hi j).2 z hz) _
    (zfNat_mem_omega _) (hy ▸ hk i y) (hk j ⟨z, hz⟩) hzx

private theorem of_capture {H : ZFSet.{0}} (h : Complete V (aleph2In V) H)
    (D : Set X) (hc : D.Countable) (hi : D.Infinite) : ∃ y, (D ∩ sets H y).Infinite := by
  let T : ZFSet.{0} := setEquivSubset _ D
  have hT : T ⊆ aleph2In V := by
    rw [aleph2In_univ]
    exact (setEquivSubset _ D).property
  have he : (T : Set ZFSet.{0}) = code '' D := Set.ext fun _ ↦ mem_setEquivSubset
  have hTc : IsCountableIn V T := by
    rw [isCountableIn_univ_iff, card_le_aleph0_iff_countable, he]
    exact hc.image _
  have hTi : ¬ IsFiniteIn V T := by
    intro hfin
    have hh : (T : Set ZFSet.{0}).Finite := hfin.finite
    rw [he] at hh
    exact hi ((hh.preimage (f := code) fun _ _ _ _ e ↦ toZFSetOrderIso_injective e).subset
      (subset_preimage_image _ _))
  obtain ⟨y, hy, hcap⟩ := h.2.2 T (mem_univ _) hT hTc hTi
  rw [aleph2In_univ] at hy
  obtain ⟨b, rfl⟩ := exists_toZFSetOrderIso_eq hy
  refine ⟨b, fun hfin ↦ ?_⟩
  obtain ⟨F, hf, hff, hF⟩ := exists_isFiniteIn_of_finite (M := V) (hfin.image code)
    fun _ _ ↦ mem_univ _
  obtain ⟨t, ht, hh, hn⟩ := hcap F hf hff
  obtain ⟨x, hx, rfl⟩ := mem_setEquivSubset.mp ht
  exact hn ((hF _).mpr ⟨x, ⟨hx, hh⟩, rfl⟩)

private theorem of_rows {H : ZFSet.{0}} (h : Complete V (aleph2In V) H) : Pattern (sets H) where
  self x := h.1.self (code_mem x)
  earlier {x y} hxy := by
    rcases h.1.lower (code_mem y) (code_mem x) hxy with he | hm
    · exact (toZFSetOrderIso_injective he).le
    exact (toZFSetOrderIso_mem_iff.mp hm).le
  small x := by
    obtain ⟨K, -, hc, he⟩ := h.1.small (code_mem x)
    rw [isCountableIn_univ_iff, card_le_aleph0_iff_countable] at hc
    exact MapsTo.countable_of_injOn (f := code) (fun t ht ↦ he _ (code_mem t) ht)
      (fun _ _ _ _ e ↦ toZFSetOrderIso_injective e) hc
  agree x y := by
    obtain ⟨F, -, hf, hs, -, ha⟩ := h.1.agree (code_mem x) (code_mem y)
    have hf' : {z : X | code z ∈ F}.Finite :=
      hf.finite.preimage (f := code) fun _ _ _ _ e ↦ toZFSetOrderIso_injective e
    refine ⟨hf'.toFinset, fun z hz ↦ toZFSetOrderIso_mem_iff.mp
      (hs (hf'.mem_toFinset.mp hz)), fun t ht hn ↦ ha _ (code_mem t) ht ?_⟩
    rintro ⟨z, hz, hzt⟩
    have hm := isOrdinal_aleph2In.isTransitive _ (code_mem x) (hs hz)
    rw [aleph2In_univ] at hm
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hm
    exact hn ⟨a, hf'.mem_toFinset.mpr hz, hzt⟩
  capture := of_capture h
  avoid := avoid h

/-- In the universe, the internal system supplies a pattern on a well-ordered set. -/
theorem PrincipleIn.pattern (h : PrincipleIn (Set.univ : Set ZFSet.{0})) : Principle := by
  obtain ⟨H, -, hH⟩ := h
  have hu : Uncountable X := by
    rw [← Cardinal.aleph0_lt_mk_iff, mk_toType, Ordinal.card_omega]
    exact aleph0_lt_aleph_one.trans (aleph_lt_aleph.mpr one_lt_two)
  exact ⟨X, inferInstance, inferInstance, hu, _, of_rows hH⟩

end TopologyByExample.Forcing.DowCompacta
