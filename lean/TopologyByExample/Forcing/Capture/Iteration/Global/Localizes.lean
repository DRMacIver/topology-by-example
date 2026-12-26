/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Words.Bounds
public import TopologyByExample.Forcing.Capture.Localize.Read.Names

/-!
# Localization from a ground bound on names

Read a Borel family in a generic extension as a family of names.
The global bound yields a ground slalom that works eventually at
each tuple. For a single word one can also correct the finitely
many initial coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces CaptureStart CaptureBorel CaptureLists
open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns
open PartitionForcing
open Filter (atTop)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph)

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {X Y H S A B U Z L E D F T m n p q r z t x y a b i j k l s u v w d f : ZFSet.{u}}
  {G K W : Set ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f j} {c : ℕ → ℕ}

/-- Obtain a ground slalom for the Borel words of any fixed extension. -/
theorem Global.ground (h : Global J X) (hc : HasCCC M.carrier J.poset)
    (hx : X ∈ M.carrier) (hg : IsGeneric J.poset G) (hm : m ∈ ZFSet.omega)
    (hw : Budget M.carrier c) (ha : Alphabet M.carrier Y H)
    (hf : Words (M.extend _ hg).carrier X m Y H F) :
    ∃ L, Slim M.carrier Y c L ∧ Tracks (tuples (M.extend _ hg).carrier X m) F L := by
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨E, he, he'⟩ := CaptureRead.names hc hg hx hm ha hf
  obtain ⟨L, hl, h⟩ := h _ hm _ hw _ _ ha _ he
  refine ⟨L, hl, fun t ht ↦ ?_⟩
  have ht' := ht
  rw [tuples_ext hv hx hm] at ht'
  refine (h _ hg _ ht').mono fun n hn ↦ ?_
  have htj := graph (hf.value (hv ha.values) ht) (zfNat_mem_omega n)
  have hj := hf.allowed _ ht htj
  exact hn _ hj ((he' _ hj _ ht').mpr htj)

/-- The generic extension satisfies localization on all finite powers. -/
theorem Global.localizes (h : Global J X) (hc : HasCCC M.carrier J.poset)
    (hx : X ∈ M.carrier) (hg : IsGeneric J.poset G) :
    Localizes M.carrier (M.extend _ hg).carrier X := by
  intro m hm c hw Y H ha F hf
  obtain ⟨L, hl, h⟩ := h.ground hc hx hg hm hw ha hf
  exact ⟨L, ⟨subset_genericExtension _ hg.one_mem hl.mem, hl.sub, hl.bound⟩, h⟩

/-- Ground lists may depend both on the generic and on the parameter tuple. -/
def Pointwise (J : C.Iter f j) (X : ZFSet.{u}) : Prop :=
  ∀ G, ∀ hg : IsGeneric J.poset G, ∀ m ∈ ZFSet.omega.{u}, ∀ c, Budget M.carrier c →
    ∀ Y H, Alphabet M.carrier Y H → ∀ F, Words (M.extend _ hg).carrier X m Y H F →
    ∀ t ∈ tuples (M.extend _ hg).carrier X m, ∃ L, Slim M.carrier Y c L ∧
      ∀ᶠ n in atTop, apply (apply F t) (zfNat n) ∈ slice L n

/-- Simultaneous localization implies pointwise localization. -/
theorem Global.pointwise (h : Global J X) (hc : HasCCC M.carrier J.poset)
    (hx : X ∈ M.carrier) : Pointwise J X := by
  intro G hg m hm c hw Y H ha F hf t ht
  obtain ⟨L, hl, h⟩ := h.ground hc hx hg hm hw ha hf
  exact ⟨L, hl, h _ ht⟩

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Correct the first `k` rows while keeping all subsequent rows. -/
theorem patch_from (hy : Y ∈ V) (hc : ∀ n, 1 ≤ c n) (hf : ZFSet.IsFunc ZFSet.omega Y F)
    (hl : Slim V Y c L) (k : ℕ) (hk : ∀ n ≥ k, apply F (zfNat n) ∈ slice L n) :
    ∃ S, Slim V Y c S ∧ F ⊆ S ∧ ∀ n ≥ k, slice L n ⊆ slice S n := by
  induction k generalizing L with
  | zero =>
    refine ⟨L, hl, fun z hz ↦ ?_, fun _ _ _ h ↦ h⟩
    obtain ⟨j, hj, y, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
    exact apply_eq_of_mem (isFunction_of_isFunc hf) hz ▸ hk n (Nat.zero_le n)
  | succ k ih =>
    have hm := hl.mem
    have hv := trans (omega_mem (M := V)) (zfNat_mem_omega k)
    have hy' := trans hy (apply_mem_codomain hf (zfNat_mem_omega k))
    let R j y := (j = zfNat k ∧ y = apply F (zfNat k)) ∨
      (j ≠ zfNat k ∧ ZFSet.pair j y ∈ L)
    let T := ZFSet.pairSep R ZFSet.omega Y
    have hd : Definable2 V R := by
      generalize hx : apply F (zfNat k) = x at hy'
      unfold R
      rw [hx]
      zfdef
    have hT : Slim V Y c T := by
      refine ⟨pairSep_mem hd omega_mem hy, Filling.pairSep_subset, fun n ↦ ?_⟩
      by_cases h : n = k
      · subst n
        have hs : slice T k ⊆ {apply F (zfNat k)} := fun y hy ↦
          ((Filling.pair_mem_pairSep.mp hy).2.2.resolve_right fun h ↦ h.1 rfl).2
        refine (Set.encard_le_encard hs).trans ?_
        rw [Set.encard_singleton]
        exact_mod_cast hc k
      refine (Set.encard_le_encard ?_).trans (hl.bound n)
      exact fun y hy ↦ ((Filling.pair_mem_pairSep.mp hy).2.2.resolve_left
        fun h' ↦ h (zfNat_injective h'.1)).2
    have hT' : ∀ n ≥ k, apply F (zfNat n) ∈ slice T n := by
      intro n hn
      refine Filling.pair_mem_pairSep.mpr
        ⟨zfNat_mem_omega n, apply_mem_codomain hf (zfNat_mem_omega n), ?_⟩
      rcases hn.eq_or_lt with rfl | h
      · exact .inl ⟨rfl, rfl⟩
      exact .inr ⟨fun he ↦ h.ne (zfNat_injective he.symm), hk n h⟩
    obtain ⟨S, hs, hfs, ht⟩ := ih hT hT'
    refine ⟨_, hs, hfs, fun n hn y h ↦ ht _ (Nat.le_of_succ_le hn) ?_⟩
    exact Filling.pair_mem_pairSep.mpr ⟨zfNat_mem_omega n,
      (ZFSet.pair_mem_prod.mp (hl.sub h)).2, .inr
        ⟨fun e ↦ (Nat.ne_of_lt hn) (zfNat_injective e.symm), h⟩⟩

/-- Replace each exceptional section by the singleton containing the actual value. -/
theorem patch (hy : Y ∈ V) (hc : ∀ n, 1 ≤ c n) (hf : ZFSet.IsFunc ZFSet.omega Y F)
    (hl : Slim V Y c L) (he : ∀ᶠ n in atTop, apply F (zfNat n) ∈ slice L n) :
    ∃ S, Slim V Y c S ∧ F ⊆ S := by
  obtain ⟨k, hk⟩ := Filter.eventually_atTop.1 he
  obtain ⟨S, hs, hfs, -⟩ := patch_from hy hc hf hl k hk
  exact ⟨S, hs, hfs⟩

/-- The ordinary localization property follows by using the empty tuple as
the only parameter and correcting the finite initial segment. -/
theorem Pointwise.localizesIn (h : Pointwise J X) (hx : X ∈ M.carrier)
    (hg : IsGeneric J.poset G) :
    CreatureQSet.LocalizesIn (CreatureQSet.widths M.carrier) (CreatureQSet.Bound M.carrier)
      M.carrier (M.extend _ hg).carrier := by
  intro c γ hw hgr h₁ hb Y hy H hH hs hr F hf hF hsub
  have ha : Alphabet M.carrier Y H := ⟨hy, hH, hs, hr⟩
  have hc' : Budget M.carrier c := ⟨⟨γ, hw⟩, hgr, h₁, Capture.Trace.widths_wide_iff.mp hb⟩
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have ht : ∅ ∈ tuples (M.extend _ hg).carrier X ∅ := (mem_tuples (hv hx)
    (zfNat_mem_omega 0)).mpr (CaptureVertices.tuple_func (f := fun i : Fin 0 ↦ Fin.elim0 i)
      (fun i ↦ Fin.elim0 i))
  have hp := tuples_mem _ (hv hx) _ (empty_mem _)
  have hY := hv hy
  obtain ⟨D, hd, hD, he⟩ := exists_selector_of_definable hp (funsIn_mem omega_mem hY)
    (P := fun _ v ↦ v = F) (by zfdef)
    (fun _ _ ↦ ⟨F, (mem_funsIn omega_mem hY).mpr ⟨hf, hF⟩, rfl⟩)
  have hd' : Words (M.extend _ hg).carrier X ∅ Y H D := by
    refine ⟨hd, hD, fun t ht ↦ ?_, fun j _ y _ ↦ ?_⟩
    · rw [he _ ht]
      exact hsub
    exact (Test.const (hv hx) (empty_mem _) (apply F j = y)).of_iff fun _ ht ↦ by
      rw [he _ ht]
  obtain ⟨L, hl, ht'⟩ := h _ hg _ (zfNat_mem_omega 0) _ hc' _ _ ha _ hd' _ ht
  rw [he _ ht] at ht'
  exact patch hy h₁ hF hl ht'

/-- Ordinary localization follows in particular from the global bound. -/
theorem Global.localizesIn (h : Global J X) (hc : HasCCC M.carrier J.poset)
    (hx : X ∈ M.carrier) (hg : IsGeneric J.poset G) :
    CreatureQSet.LocalizesIn (CreatureQSet.widths M.carrier) (CreatureQSet.Bound M.carrier)
      M.carrier (M.extend _ hg).carrier :=
  (h.pointwise hc hx).localizesIn hx hg

/-- The ordinary localization property for bounded functions in a prefix
extension. It is enough to localize the list produced by the last forcing. -/
def PrefixLocalizes (J : C.Iter f j) : Prop :=
  ∀ G, ∀ hg : IsGeneric J.poset G, CreatureQSet.LocalizesIn
    (CreatureQSet.widths M.carrier) (CreatureQSet.Bound M.carrier)
    M.carrier (M.extend _ hg).carrier

/-- Pointwise localization of words implies ordinary localization. -/
theorem Pointwise.prefixLocalizes (h : Pointwise J X) (hx : X ∈ M.carrier) :
    PrefixLocalizes J :=
  fun _ hg ↦ h.localizesIn hx hg

/-- Simultaneous localization of all words implies ordinary localization. -/
theorem Global.prefixLocalizes (h : Global J X) (hc : HasCCC M.carrier J.poset)
    (hx : X ∈ M.carrier) : PrefixLocalizes J :=
  (h.pointwise hc hx).prefixLocalizes hx

end TopologyByExample.Forcing.CaptureWords
