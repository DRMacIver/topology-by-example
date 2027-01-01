/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Canon
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Transfer of generic filters between two orders

Two preorders on the same set in a model are linked by a relation that is an isomorphism between
dense open parts. Such a link carries generic filters for one order to generic filters for the
other one, and each filter can be computed from the other. There are two examples for copies of
Hechler forcing. In the first one the link pairs the codes of the same condition. In the second one
it exchanges two natural numbers as first values of the finite sequences.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Hechler

variable {N : Set ZFSet.{u}} {O R R' L g ξ ξ' η η' : ZFSet.{u}}

/-- The relation `R` is a preorder on `O` with the largest element `∅`. -/
structure IsPre (O R : ZFSet.{u}) : Prop where
  sub : R ⊆ ZFSet.prod O O
  zero : ∅ ∈ O
  refl : ∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R
  top : ∀ ξ ∈ O, ZFSet.pair ξ ∅ ∈ R
  trans : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R

theorem IsPre.left (h : IsPre O R) (hp : ZFSet.pair ξ η ∈ R) : ξ ∈ O :=
  (ZFSet.pair_mem_prod.mp (h.sub hp)).1

theorem IsPre.right (h : IsPre O R) (hp : ZFSet.pair ξ η ∈ R) : η ∈ O :=
  (ZFSet.pair_mem_prod.mp (h.sub hp)).2

/-- The set `g` is a filter for the preorder `R` that is generic over `N`. -/
structure IsGenericSet (N : Set ZFSet.{u}) (O R g : ZFSet.{u}) : Prop where
  sub : g ⊆ O
  zero : ∅ ∈ g
  up : ∀ ξ ∈ g, ∀ η, ZFSet.pair ξ η ∈ R → η ∈ g
  dir : ∀ ξ ∈ g, ∀ η ∈ g, ∃ ζ ∈ g, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R
  meets : ∀ D ∈ N, (∀ ξ ∈ O, ∃ η ∈ D, ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ g, ξ ∈ D

/-- The relation `L` is an isomorphism between dense open parts of two preorders. -/
structure IsLink (O R R' L : ZFSet.{u}) : Prop where
  sub : L ⊆ ZFSet.prod O O
  dense : ∀ ξ ∈ O, ∃ η η', ZFSet.pair η ξ ∈ R ∧ ZFSet.pair η η' ∈ L
  dense' : ∀ ξ' ∈ O, ∃ η η', ZFSet.pair η' ξ' ∈ R' ∧ ZFSet.pair η η' ∈ L
  down : ∀ ξ ξ' η, ZFSet.pair ξ ξ' ∈ L → ZFSet.pair η ξ ∈ R → ∃ η', ZFSet.pair η η' ∈ L
  down' : ∀ ξ ξ' η', ZFSet.pair ξ ξ' ∈ L → ZFSet.pair η' ξ' ∈ R' → ∃ η, ZFSet.pair η η' ∈ L
  iso : ∀ ξ ξ' η η', ZFSet.pair ξ ξ' ∈ L → ZFSet.pair η η' ∈ L →
    (ZFSet.pair ξ η ∈ R ↔ ZFSet.pair ξ' η' ∈ R')

/-- The filter obtained by moving `g` along `L`. -/
@[expose] noncomputable def move (O R' L g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun ζ ↦ ∃ ξ ∈ g, ∃ ξ' ∈ O, ZFSet.pair ξ ξ' ∈ L ∧ ZFSet.pair ξ' ζ ∈ R') O

/-- The moved filter belongs to every model with the data. -/
theorem move_mem [TransitiveModel N] (hO : O ∈ N) (hR' : R' ∈ N) (hL : L ∈ N) (hg : g ∈ N) :
    move O R' L g ∈ N :=
  sep_mem_of_definable (by zfdef) hO

namespace IsLink

variable (h : IsLink O R R' L) (hR : IsPre O R) (hR' : IsPre O R')
include h

theorem right (hl : ZFSet.pair ξ ξ' ∈ L) : ξ' ∈ O := (ZFSet.pair_mem_prod.mp (h.sub hl)).2

theorem left (hl : ZFSet.pair ξ ξ' ∈ L) : ξ ∈ O := (ZFSet.pair_mem_prod.mp (h.sub hl)).1

include hR hR'

omit hR in
/-- Linked elements belong to corresponding filters at the same time. -/
theorem mem_move (hg : IsGenericSet N O R g) (hl : ZFSet.pair ξ ξ' ∈ L) :
    ξ' ∈ move O R' L g ↔ ξ ∈ g := by
  constructor
  · intro hm
    obtain ⟨-, η, hη, η', -, hl', hle⟩ := ZFSet.mem_sep.mp hm
    exact hg.up η hη ξ ((h.iso _ _ _ _ hl' hl).mpr hle)
  · intro hm
    exact ZFSet.mem_sep.mpr ⟨h.right hl, ξ, hm, ξ', h.right hl, hl, hR'.refl _ (h.right hl)⟩

/-- A link carries generic filters to generic filters. -/
theorem isGenericSet_move [TransitiveModel N] (hO : O ∈ N) (hRN' : R' ∈ N)
    (hL : L ∈ N) (hg : IsGenericSet N O R g) : IsGenericSet N O R' (move O R' L g) := by
  have hdom : ∃ ξ ∈ g, ∃ ξ', ZFSet.pair ξ ξ' ∈ L := by
    have hD : ZFSet.sep (fun ξ ↦ ∃ ξ' ∈ O, ZFSet.pair ξ ξ' ∈ L) O ∈ N :=
      sep_mem_of_definable (by zfdef) hO
    obtain ⟨ξ, hξ, hξD⟩ := hg.meets _ hD fun ξ hξ ↦ by
      obtain ⟨η, η', h1, h2⟩ := h.dense ξ hξ
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hR.left h1, η', h.right h2, h2⟩, h1⟩
    obtain ⟨-, ξ', -, hl⟩ := ZFSet.mem_sep.mp hξD
    exact ⟨ξ, hξ, ξ', hl⟩
  refine ⟨ZFSet.sep_subset, ?_, fun ζ hζ η hle ↦ ?_, fun ζ hζ θ hθ ↦ ?_, fun D hD hd ↦ ?_⟩
  · obtain ⟨ξ, hξ, ξ', hl⟩ := hdom
    exact ZFSet.mem_sep.mpr ⟨hR'.zero, ξ, hξ, ξ', h.right hl, hl, hR'.top _ (h.right hl)⟩
  · obtain ⟨-, ξ, hξ, ξ', hξ', hl, hle'⟩ := ZFSet.mem_sep.mp hζ
    exact ZFSet.mem_sep.mpr ⟨hR'.right hle, ξ, hξ, ξ', hξ', hl, hR'.trans _ _ _ hle' hle⟩
  · obtain ⟨-, ξ₁, hξ₁, ξ₁', -, hl₁, hle₁⟩ := ZFSet.mem_sep.mp hζ
    obtain ⟨-, ξ₂, hξ₂, ξ₂', -, hl₂, hle₂⟩ := ZFSet.mem_sep.mp hθ
    obtain ⟨ξ, hξ, h1, h2⟩ := hg.dir ξ₁ hξ₁ ξ₂ hξ₂
    obtain ⟨ξ', hl⟩ := h.down _ _ _ hl₁ h1
    exact ⟨ξ', (h.mem_move hR' hg hl).mpr hξ,
      hR'.trans _ _ _ ((h.iso _ _ _ _ hl hl₁).mp h1) hle₁,
      hR'.trans _ _ _ ((h.iso _ _ _ _ hl hl₂).mp h2) hle₂⟩
  · have hE : ZFSet.sep (fun ξ ↦ ∃ ξ' ∈ O, ZFSet.pair ξ ξ' ∈ L ∧ ∃ δ ∈ D, ZFSet.pair ξ' δ ∈ R')
        O ∈ N := sep_mem_of_definable (by zfdef) hO
    obtain ⟨ξ, hξ, hξE⟩ := hg.meets _ hE fun ξ hξ ↦ by
      obtain ⟨η, η', h1, h2⟩ := h.dense ξ hξ
      obtain ⟨δ, hδ, hle⟩ := hd η' (h.right h2)
      obtain ⟨ζ, hl⟩ := h.down' _ _ _ h2 hle
      exact ⟨ζ, ZFSet.mem_sep.mpr ⟨h.left hl, δ, h.right hl, hl, δ, hδ, hR'.refl _ (h.right hl)⟩,
        hR.trans _ _ _ ((h.iso _ _ _ _ hl h2).mpr hle) h1⟩
    obtain ⟨-, ξ', hξ', hl, δ, hδ, hle⟩ := ZFSet.mem_sep.mp hξE
    exact ⟨δ, ZFSet.mem_sep.mpr ⟨hR'.right hle, ξ, hξ, ξ', hξ', hl, hle⟩, hδ⟩

/-- The original filter can be computed from the moved one. -/
theorem mem_of_move_mem [TransitiveModel N] (hO : O ∈ N) (hRN : R ∈ N) (hRN' : R' ∈ N)
    (hL : L ∈ N) (hg : IsGenericSet N O R g) {V : Set ZFSet.{u}} [TransitiveModel V] (hV : N ⊆ V)
    (hm : move O R' L g ∈ V) : g ∈ V := by
  have h1 := hV hO
  have h2 := hV hRN
  have h3 := hV hL
  have he : g = ZFSet.sep (fun ζ ↦ ∃ ξ' ∈ move O R' L g, ∃ ξ ∈ O, ZFSet.pair ξ ξ' ∈ L ∧
      ZFSet.pair ξ ζ ∈ R) O := by
    ext ζ
    constructor
    · intro hζ
      have hm := h.isGenericSet_move hR hR' hO hRN' hL hg
      obtain ⟨-, ξ, hξ, ξ', -, hl, -⟩ := ZFSet.mem_sep.mp hm.zero
      obtain ⟨θ, hθ, h1, h2⟩ := hg.dir ξ hξ ζ hζ
      obtain ⟨θ', hl'⟩ := h.down _ _ _ hl h1
      exact ZFSet.mem_sep.mpr ⟨hg.sub hζ, θ', (h.mem_move hR' hg hl').mpr hθ, θ,
        h.left hl', hl', h2⟩
    · intro hζ
      obtain ⟨-, ξ', hξ', ξ, -, hl, hle⟩ := ZFSet.mem_sep.mp hζ
      exact hg.up ξ ((h.mem_move hR' hg hl).mp hξ') ζ hle
  rw [he]
  exact sep_mem_of_definable (by zfdef) h1

end IsLink

/-- A copy of the forcing with codes prescribed by `C`. -/
structure IsCodedCopy (N : Set ZFSet.{u}) [TransitiveModel N] (O C R e : ZFSet.{u}) : Prop
    extends IsCopy N R O e where
  coded : Coded N O C e
  code_sub : C ⊆ ZFSet.prod Triples O
  total_code : ∀ x ∈ Triples.{u}, ∃ n ∈ O, ZFSet.pair x n ∈ C
  pre : IsPre O R

/-- The element `ξ` for the relation `R` and the element `ξ'` for the relation `R'` have the same
position with respect to the elements of `I`. -/
@[expose] def SameCode (I R R' ξ ξ' : ZFSet.{u}) : Prop :=
  ∀ n ∈ I, ZFSet.pair ξ n ∈ R ↔ ZFSet.pair ξ' n ∈ R'

theorem SameCode.symm {I : ZFSet.{u}} (h : SameCode I R R' ξ ξ') : SameCode I R' R ξ' ξ :=
  fun n hn ↦ (h n hn).symm

section Codes

variable [TransitiveModel N] {C e e' s t φ ψ : ZFSet.{u}}

private theorem apply_mem' (hφ : φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u}) {v : ZFSet.{u}}
    (hv : v ∈ natSeqs.{u}) : apply φ v ∈ ZFSet.omega.{u} :=
  apply_mem_codomain ((mem_funsIn natSeqs_mem omega_mem).mp hφ).2 hv

/-- The codes with the zero function determine the finite sequence. -/
theorem IsCodedCopy.stem (h : IsCodedCopy N O C R e) (hξ : ξ ∈ O) (hs : s ∈ natSeqs.{u})
    (hφ : φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u}) (hc : ZFSet.pair ξ (ZFSet.pair s φ) ∈ e)
    (ht : t ∈ natSeqs.{u}) {n : ZFSet.{u}} (hn : n ∈ O)
    (hnC : ZFSet.pair (ZFSet.pair (ZFSet.pair t ∅) ∅) n ∈ C) : ZFSet.pair ξ n ∈ R ↔ t ⊆ s := by
  have h0 : (∅ : ZFSet.{u}) ∈ natSeqs.{u} := empty_mem_finSeqs_omega
  obtain ⟨z, hz, hd⟩ := exists_isDelta (N := N) h0 ZFSet.omega_zero
  have hz0 {u : ZFSet.{u}} (hu : u ∈ natSeqs.{u}) : apply z u = ∅ := by
    have := hd.apply ZFSet.omega_zero ((mem_funsIn natSeqs_mem omega_mem).mp hz).2 hu
    by_cases h : u = ∅
    exacts [this.1 h, this.2 h]
  rw [h.le_iff ξ hξ n hn s hs t ht φ hφ z hz hc (h.coded t ht ∅ h0 ∅ ZFSet.omega_zero n hn hnC z
    hz hd)]
  exact ⟨And.left, fun hts ↦ ⟨hts, fun u hu ↦ hz0 hu ▸ ZFSet.empty_subset _,
    fun u hu k _ _ _ ↦ hz0 hu ▸ ZFSet.empty_subset _⟩⟩

/-- The codes with the same finite sequence determine the function. -/
theorem IsCodedCopy.value (h : IsCodedCopy N O C R e) (hξ : ξ ∈ O) (hs : s ∈ natSeqs.{u})
    (hφ : φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u}) (hc : ZFSet.pair ξ (ZFSet.pair s φ) ∈ e)
    {v k n : ZFSet.{u}} (hv : v ∈ natSeqs.{u}) (hk : k ∈ ZFSet.omega.{u}) (hn : n ∈ O)
    (hnC : ZFSet.pair (ZFSet.pair (ZFSet.pair s v) k) n ∈ C) :
    ZFSet.pair ξ n ∈ R ↔ k ⊆ apply φ v := by
  obtain ⟨z, hz, hd⟩ := exists_isDelta (N := N) hv hk
  have hz0 {u : ZFSet.{u}} (hu : u ∈ natSeqs.{u}) := hd.apply hk
    ((mem_funsIn natSeqs_mem omega_mem).mp hz).2 hu
  rw [h.le_iff ξ hξ n hn s hs s hs φ hφ z hz hc (h.coded s hs v hv k hk n hn hnC z hz hd)]
  constructor
  · intro hle
    have := hle.2.1 v hv
    rwa [(hz0 hv).1 rfl] at this
  · refine fun hle ↦ .of_values fun u hu ↦ ?_
    by_cases huv : u = v
    · rw [(hz0 hu).1 huv, huv]
      exact hle
    · rw [(hz0 hu).2 huv]
      exact ZFSet.empty_subset _

/-- Elements in two copies have the same position exactly when they code the same condition. -/
theorem sameCode_iff (h : IsCodedCopy N O C R e) (h' : IsCodedCopy N O C R' e') (hξ : ξ ∈ O)
    (hξ' : ξ' ∈ O) (hs : s ∈ natSeqs.{u}) (ht : t ∈ natSeqs.{u})
    (hφ : φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u}) (hψ : ψ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u})
    (hc : ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) (hc' : ZFSet.pair ξ' (ZFSet.pair t ψ) ∈ e') :
    SameCode (ran C) R R' ξ ξ' ↔ s = t ∧ φ = ψ := by
  have h0 : (∅ : ZFSet.{u}) ∈ natSeqs.{u} := empty_mem_finSeqs_omega
  have htri {t u k : ZFSet.{u}} (ht : t ∈ natSeqs) (hu : u ∈ natSeqs) (hk : k ∈ ZFSet.omega.{u}) :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hu⟩, hk⟩
  have hF {φ : ZFSet.{u}} := mem_funsIn (M := N) (f := φ) natSeqs_mem omega_mem
  constructor
  · intro hsame
    have hst (r : ZFSet.{u}) (hr : r ∈ natSeqs.{u}) : r ⊆ s ↔ r ⊆ t := by
      obtain ⟨n, hn, hnC⟩ := h.total_code _ (htri hr h0 ZFSet.omega_zero)
      rw [← h.stem hξ hs hφ hc hr hn hnC, ← h'.stem hξ' ht hψ hc' hr hn hnC]
      exact hsame n (mem_ran.mpr ⟨_, hnC⟩)
    have hs' : s = t := ((hst s hs).mp fun _ h ↦ h).antisymm ((hst t ht).mpr fun _ h ↦ h)
    subst hs'
    refine ⟨rfl, ?_⟩
    have hv (v : ZFSet.{u}) (hv : v ∈ natSeqs.{u}) (k : ZFSet.{u}) (hk : k ∈ ZFSet.omega.{u}) :
        k ⊆ apply φ v ↔ k ⊆ apply ψ v := by
      obtain ⟨n, hn, hnC⟩ := h.total_code _ (htri hs hv hk)
      rw [← h.value hξ hs hφ hc hv hk hn hnC, ← h'.value hξ' hs hψ hc' hv hk hn hnC]
      exact hsame n (mem_ran.mpr ⟨_, hnC⟩)
    have he (v : ZFSet.{u}) (hv' : v ∈ natSeqs.{u}) : apply φ v = apply ψ v :=
      ((hv v hv' _ (apply_mem' hφ hv')).mp fun _ h ↦ h).antisymm
        ((hv v hv' _ (apply_mem' hψ hv')).mpr fun _ h ↦ h)
    refine ZFSet.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩
    · obtain ⟨v, hv, a, -, rfl⟩ := ZFSet.mem_prod.mp ((hF.mp hφ).2.1 hp)
      rw [pair_mem_iff_eq_apply (hF.mp hψ).2 hv, ← he v hv]
      exact (pair_mem_iff_eq_apply (hF.mp hφ).2 hv).mp hp
    · obtain ⟨v, hv, a, -, rfl⟩ := ZFSet.mem_prod.mp ((hF.mp hψ).2.1 hp)
      rw [pair_mem_iff_eq_apply (hF.mp hφ).2 hv, he v hv]
      exact (pair_mem_iff_eq_apply (hF.mp hψ).2 hv).mp hp
  · rintro ⟨rfl, rfl⟩ n hn
    obtain ⟨x, hx⟩ := mem_ran.mp hn
    obtain ⟨hxT, hnO⟩ := ZFSet.pair_mem_prod.mp (h.code_sub hx)
    obtain ⟨y, hy, k, hk, rfl⟩ := ZFSet.mem_prod.mp hxT
    obtain ⟨r, hr, v, hv, rfl⟩ := ZFSet.mem_prod.mp hy
    obtain ⟨z, hz, hd⟩ := exists_isDelta (N := N) hv hk
    rw [h.le_iff ξ hξ n hnO s hs r hr φ hφ z hz hc (h.coded r hr v hv k hk n hnO hx z hz hd),
      h'.le_iff ξ' hξ' n hnO s hs r hr φ hφ z hz hc'
        (h'.coded r hr v hv k hk n hnO hx z hz hd)]

/-- The pairs of codes of the same condition in two copies. -/
@[expose] noncomputable def sameLink (O I R R' : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ ξ ∈ O, ∃ ξ' ∈ O, z = ZFSet.pair ξ ξ' ∧ SameCode I R R' ξ ξ') (ZFSet.prod O O)

theorem mem_sameLink {I : ZFSet.{u}} :
    ZFSet.pair ξ ξ' ∈ sameLink O I R R' ↔ ξ ∈ O ∧ ξ' ∈ O ∧ SameCode I R R' ξ ξ' := by
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h1, h2, h3⟩ ↦
    ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, ξ, h1, ξ', h2, rfl, h3⟩⟩
  rintro ⟨-, _, h1, _, h2, h, h3⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact ⟨h1, h2, h3⟩

theorem sameLink_mem {I : ZFSet.{u}} (hO : O ∈ N) (hI : I ∈ N) (hR : R ∈ N) (hR' : R' ∈ N) :
    sameLink O I R R' ∈ N := by
  unfold sameLink SameCode
  exact sep_mem_of_definable (by zfdef) (prod_mem hO hO)

/-- Every element of a copy has an element of the other copy with the same position. -/
theorem exists_sameCode (h : IsCodedCopy N O C R e) (h' : IsCodedCopy N O C R' e') (hξ : ξ ∈ O) :
    ∃ ξ' ∈ O, SameCode (ran C) R R' ξ ξ' := by
  obtain ⟨s, hs, φ, hφ, hc⟩ := h.total ξ hξ
  obtain ⟨ξ', hξ', hc'⟩ := h'.surj s hs φ hφ
  exact ⟨ξ', hξ', (sameCode_iff h h' hξ hξ' hs hs hφ hφ hc hc').mpr ⟨rfl, rfl⟩⟩

/-- The codes of the same conditions link two copies in the same model. -/
theorem isLink_sameLink (h : IsCodedCopy N O C R e) (h' : IsCodedCopy N O C R' e') :
    IsLink O R R' (sameLink O (ran C) R R') where
  sub := ZFSet.sep_subset
  dense ξ hξ :=
    let ⟨ξ', h1, h2⟩ := exists_sameCode h h' hξ
    ⟨ξ, ξ', h.pre.refl ξ hξ, mem_sameLink.mpr ⟨hξ, h1, h2⟩⟩
  dense' ξ hξ :=
    let ⟨ξ', h1, h2⟩ := exists_sameCode h' h hξ
    ⟨ξ', ξ, h'.pre.refl ξ hξ, mem_sameLink.mpr ⟨h1, hξ, h2.symm⟩⟩
  down _ _ η _ hle :=
    let ⟨η', h1, h2⟩ := exists_sameCode h h' (h.pre.left hle)
    ⟨η', mem_sameLink.mpr ⟨h.pre.left hle, h1, h2⟩⟩
  down' _ _ η _ hle :=
    let ⟨η', h1, h2⟩ := exists_sameCode h' h (h'.pre.left hle)
    ⟨η', mem_sameLink.mpr ⟨h1, h'.pre.left hle, h2.symm⟩⟩
  iso ξ ξ' η η' hl hl' := by
    obtain ⟨hξ, hξ', h1⟩ := mem_sameLink.mp hl
    obtain ⟨hη, hη', h2⟩ := mem_sameLink.mp hl'
    obtain ⟨s, hs, φ, hφ, hc⟩ := h.total ξ hξ
    obtain ⟨s', hs', φ', hφ', hc'⟩ := h'.total ξ' hξ'
    obtain ⟨t, ht, ψ, hψ, hd⟩ := h.total η hη
    obtain ⟨t', ht', ψ', hψ', hd'⟩ := h'.total η' hη'
    obtain ⟨rfl, rfl⟩ := (sameCode_iff h h' hξ hξ' hs hs' hφ hφ' hc hc').mp h1
    obtain ⟨rfl, rfl⟩ := (sameCode_iff h h' hη hη' ht ht' hψ hψ' hd hd').mp h2
    rw [h.le_iff ξ hξ η hη s hs t ht φ hφ ψ hψ hc hd,
      h'.le_iff ξ' hξ' η' hη' s hs t ht φ hφ ψ hψ hc' hd']

end Codes

/-! ### Exchange of first values -/

/-- The numbers `∅` and `k` are exchanged, and the other numbers are fixed. -/
private def Exch (k x y : ZFSet.{u}) : Prop :=
  (x = ∅ ∧ y = k) ∨ (x = k ∧ y = ∅) ∨ (x ≠ ∅ ∧ x ≠ k ∧ x = y)

private theorem Exch.symm {k x y : ZFSet.{u}} (h : Exch k x y) : Exch k y x := by
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨h1, h2, rfl⟩
  exacts [.inr (.inl ⟨rfl, rfl⟩), .inl ⟨rfl, rfl⟩, .inr (.inr ⟨h1, h2, rfl⟩)]

private theorem Exch.unique {k x y z : ZFSet.{u}} (h : Exch k x y) (h' : Exch k x z) : y = z := by
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨h1, h2, rfl⟩ <;>
    rcases h' with ⟨h3, rfl⟩ | ⟨h3, rfl⟩ | ⟨h3, h4, rfl⟩ <;> tauto

private theorem exists_exch (k : ZFSet.{u}) (hk : k ∈ ZFSet.omega.{u}) {x : ZFSet.{u}}
    (hx : x ∈ ZFSet.omega.{u}) : ∃ y ∈ ZFSet.omega.{u}, Exch k x y := by
  by_cases h1 : x = ∅
  · exact ⟨k, hk, .inl ⟨h1, rfl⟩⟩
  · by_cases h2 : x = k
    · exact ⟨∅, ZFSet.omega_zero, .inr (.inl ⟨h2, rfl⟩)⟩
    · exact ⟨x, hx, .inr (.inr ⟨h1, h2, rfl⟩)⟩

/-- The sequence `s` with the first value exchanged. -/
private noncomputable def exch (k s : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ ZFSet.omega.{u}, p = ZFSet.pair n x ∧
    ((n ≠ ∅ ∧ ZFSet.pair n x ∈ s) ∨ (n = ∅ ∧ ∃ y ∈ ZFSet.omega.{u}, Exch k x y ∧
      ZFSet.pair ∅ y ∈ s))) (ZFSet.prod ZFSet.omega ZFSet.omega)

private theorem mem_exch {k s n x : ZFSet.{u}} : ZFSet.pair n x ∈ exch k s ↔
    n ∈ ZFSet.omega.{u} ∧ x ∈ ZFSet.omega.{u} ∧ ((n ≠ ∅ ∧ ZFSet.pair n x ∈ s) ∨
      (n = ∅ ∧ ∃ y ∈ ZFSet.omega.{u}, Exch k x y ∧ ZFSet.pair ∅ y ∈ s)) := by
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h1, h2, h3⟩ ↦
    ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, n, h1, x, h2, rfl, h3⟩⟩
  rintro ⟨-, _, h1, _, h2, h, h3⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact ⟨h1, h2, h3⟩

private theorem exch_ext {a b : ZFSet.{u}} (ha : a ⊆ ZFSet.prod ZFSet.omega ZFSet.omega)
    (hb : b ⊆ ZFSet.prod ZFSet.omega ZFSet.omega)
    (h : ∀ n x, ZFSet.pair n x ∈ a ↔ ZFSet.pair n x ∈ b) : a = b := by
  refine ZFSet.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩
  · obtain ⟨n, -, x, -, rfl⟩ := ZFSet.mem_prod.mp (ha hp)
    exact (h n x).mp hp
  · obtain ⟨n, -, x, -, rfl⟩ := ZFSet.mem_prod.mp (hb hp)
    exact (h n x).mpr hp

private theorem fs_sub {s : ZFSet.{u}} (hs : s ∈ natSeqs.{u}) :
    s ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := by
  intro p hp
  obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_isFunc_dom hs).1 hp)
  exact ZFSet.pair_mem_prod.mpr
    ⟨isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega hs) hn, hx⟩

private theorem exch_mem {k s : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) (hs : s ∈ natSeqs.{u}) :
    exch k s ∈ natSeqs.{u} := by
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
  have hfn := (isFunction_of_isFunc hf).2
  refine mem_finSeqs.mpr ⟨n, hn, fun p hp ↦ ?_, fun m hm ↦ ?_⟩
  · obtain ⟨m, -, x, hx, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
    refine ZFSet.pair_mem_prod.mpr ⟨?_, hx⟩
    rcases (mem_exch.mp hp).2.2 with ⟨-, h⟩ | ⟨rfl, y, -, -, h⟩
    exacts [(ZFSet.pair_mem_prod.mp (hf.1 h)).1, (ZFSet.pair_mem_prod.mp (hf.1 h)).1]
  · have hmω := isOrdinal_omega.isTransitive _ hn hm
    obtain ⟨y, hy, hu⟩ := hf.2 m hm
    have hyω := (ZFSet.pair_mem_prod.mp (hf.1 hy)).2
    by_cases h0 : m = ∅
    · subst h0
      obtain ⟨x, hx, he⟩ := exists_exch k hk hyω
      refine ⟨x, mem_exch.mpr ⟨hmω, hx, .inr ⟨rfl, y, hyω, he.symm, hy⟩⟩, fun z hz ↦ ?_⟩
      rcases (mem_exch.mp hz).2.2 with ⟨h, -⟩ | ⟨-, w, -, he', hw⟩
      · exact (h rfl).elim
      · obtain rfl := hfn _ _ _ hy hw
        exact he'.symm.unique he
    · refine ⟨y, mem_exch.mpr ⟨hmω, hyω, .inl ⟨h0, hy⟩⟩, fun z hz ↦ ?_⟩
      rcases (mem_exch.mp hz).2.2 with ⟨-, h⟩ | ⟨h, -⟩
      exacts [hfn _ _ _ h hy, (h0 h).elim]

private theorem exch_exch {k s : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) (hs : s ∈ natSeqs.{u}) :
    exch k (exch k s) = s := by
  refine exch_ext ZFSet.sep_subset (fs_sub hs) fun n x ↦ ?_
  constructor
  · intro h
    rcases (mem_exch.mp h).2.2 with ⟨h0, h⟩ | ⟨rfl, y, hy, he, h⟩
    · exact ((mem_exch.mp h).2.2.resolve_right fun h ↦ h0 h.1).2
    · obtain ⟨-, z, -, he', h⟩ := (mem_exch.mp h).2.2.resolve_left fun h ↦ h.1 rfl
      rwa [he.symm.unique he']
  · intro h
    obtain ⟨hn, hx⟩ := ZFSet.pair_mem_prod.mp (fs_sub hs h)
    by_cases h0 : n = ∅
    · subst h0
      obtain ⟨y, hy, he⟩ := exists_exch k hk hx
      exact mem_exch.mpr ⟨hn, hx, .inr ⟨rfl, y, hy, he, mem_exch.mpr ⟨hn, hy, .inr ⟨rfl, x, hx,
        he.symm, h⟩⟩⟩⟩
    · exact mem_exch.mpr ⟨hn, hx, .inl ⟨h0, mem_exch.mpr ⟨hn, hx, .inl ⟨h0, h⟩⟩⟩⟩

private theorem exch_mono {k s t : ZFSet.{u}} (h : s ⊆ t) : exch k s ⊆ exch k t := by
  intro p hp
  obtain ⟨n, -, x, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
  obtain ⟨h1, h2, h3⟩ := mem_exch.mp hp
  exact mem_exch.mpr ⟨h1, h2, h3.imp (fun ⟨a, b⟩ ↦ ⟨a, h b⟩)
    fun ⟨a, y, hy, he, b⟩ ↦ ⟨a, y, hy, he, h b⟩⟩

private theorem exch_empty (k : ZFSet.{u}) : exch k ∅ = ∅ := by
  refine (ZFSet.eq_empty _).mpr fun p hp ↦ ?_
  obtain ⟨n, -, x, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
  rcases (mem_exch.mp hp).2.2 with ⟨-, h⟩ | ⟨-, y, -, -, h⟩ <;> exact ZFSet.notMem_empty _ h

private theorem exch_ne {k s : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) (hs : s ∈ natSeqs.{u})
    (h : s ≠ ∅) : exch k s ≠ ∅ :=
  fun h' ↦ h (by rw [← exch_exch hk hs, h', exch_empty])

private theorem dom_ne {s : ZFSet.{u}} (hs : s ∈ natSeqs.{u}) (h : s ≠ ∅) : dom s ≠ ∅ := fun h' ↦
  h ((ZFSet.eq_empty _).mpr fun p hp ↦ by
    obtain ⟨n, hn, x, -, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_isFunc_dom hs).1 hp)
    exact ZFSet.notMem_empty n (h' ▸ hn))

private theorem dom_exch {k s : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) (hs : s ∈ natSeqs.{u}) :
    dom (exch k s) = dom s := by
  have aux {s : ZFSet.{u}} (hs : s ∈ natSeqs.{u}) : dom (exch k s) ⊆ dom s := fun n hn ↦ by
    obtain ⟨x, hx⟩ := mem_dom.mp hn
    rcases (mem_exch.mp hx).2.2 with ⟨-, h⟩ | ⟨rfl, y, -, -, h⟩
    exacts [mem_dom.mpr ⟨_, h⟩, mem_dom.mpr ⟨_, h⟩]
  refine (aux hs).antisymm ?_
  have := aux (exch_mem hk hs)
  rwa [exch_exch hk hs] at this

private theorem exch_snoc {k s j : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) (hs : s ∈ natSeqs.{u})
    (h : s ≠ ∅) (hj : j ∈ ZFSet.omega.{u}) : exch k (snoc s j) = snoc (exch k s) j := by
  have hd := dom_ne hs h
  refine exch_ext ZFSet.sep_subset (fs_sub (snoc_mem_finSeqs (exch_mem hk hs) hj)) fun n x ↦ ?_
  rw [mem_snoc, dom_exch hk hs, mem_exch, mem_exch]
  simp only [mem_snoc, ZFSet.pair_inj]
  constructor
  · rintro ⟨h1, h2, ⟨h3, h4 | h4⟩ | ⟨h3, y, hy, he, h4 | h4⟩⟩
    · exact .inl h4
    · exact .inr ⟨h1, h2, .inl ⟨h3, h4⟩⟩
    · exact (hd h4.1.symm).elim
    · exact .inr ⟨h1, h2, .inr ⟨h3, y, hy, he, h4⟩⟩
  · rintro (⟨rfl, rfl⟩ | ⟨h1, h2, ⟨h3, h4⟩ | ⟨h3, y, hy, he, h4⟩⟩)
    · exact ⟨finSeqs_dom_mem_omega hs, hj, .inl ⟨hd, .inl ⟨rfl, rfl⟩⟩⟩
    · exact ⟨h1, h2, .inl ⟨h3, .inr h4⟩⟩
    · exact ⟨h1, h2, .inr ⟨h3, y, hy, he, .inr h4⟩⟩

private theorem exch_le {k s t φ ψ φ' ψ' : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) (hs : s ∈ natSeqs)
    (ht : t ∈ natSeqs.{u}) (ht0 : t ≠ ∅)
    (hφ : ∀ v ∈ natSeqs.{u}, apply φ' v = apply φ (exch k v))
    (hψ : ∀ v ∈ natSeqs.{u}, apply ψ' v = apply ψ (exch k v)) (h : HLe s φ t ψ) :
    HLe (exch k s) φ' (exch k t) ψ' := by
  refine ⟨exch_mono h.1, fun v hv ↦ ?_, fun v hv j hj h1 h2 ↦ ?_⟩
  · rw [hφ v hv, hψ v hv]
    exact h.2.1 _ (exch_mem hk hv)
  · rw [hψ v hv]
    have hv0 : v ≠ ∅ := by
      rintro rfl
      exact exch_ne hk ht ht0 ((ZFSet.eq_empty _).mpr fun x hx ↦ ZFSet.notMem_empty x (h1 hx))
    refine h.2.2 _ (exch_mem hk hv) j hj ?_ ?_
    · have := exch_mono (k := k) h1
      rwa [exch_exch hk ht] at this
    · have := exch_mono (k := k) h2
      rwa [exch_exch hk hs, exch_snoc hk hv hv0 hj] at this

section Exchange

variable [TransitiveModel N] {C e : ZFSet.{u}}

/-- The graph of the exchange. -/
private theorem exists_graph {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) : ∃ S ∈ N, ∀ s t,
    ZFSet.pair s t ∈ S ↔ s ∈ natSeqs.{u} ∧ t = Hechler.exch k s := by
  have hFS := natSeqs_mem (V := N)
  have hkN := TransitiveModel.trans (omega_mem (M := N)) hk
  refine ⟨ZFSet.sep (fun z ↦ ∃ s ∈ natSeqs.{u}, ∃ t ∈ natSeqs.{u}, z = ZFSet.pair s t ∧
    ∀ n ∈ ZFSet.omega.{u}, ∀ x ∈ ZFSet.omega.{u}, ZFSet.pair n x ∈ t ↔
      ((n ≠ ∅ ∧ ZFSet.pair n x ∈ s) ∨ (n = ∅ ∧ ∃ y ∈ ZFSet.omega.{u}, Exch k x y ∧
        ZFSet.pair ∅ y ∈ s))) (ZFSet.prod natSeqs natSeqs), ?_,
          fun s t ↦ ZFSet.mem_sep.trans ⟨?_, ?_⟩⟩
  · unfold Exch
    exact sep_mem_of_definable (by zfdef) (prod_mem hFS hFS)
  · rintro ⟨-, s', hs, t', ht, h, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    refine ⟨hs, exch_ext (fs_sub ht) ZFSet.sep_subset fun n x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩⟩
    · obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (fs_sub ht hx)
      exact mem_exch.mpr ⟨h1, h2, (h' n h1 x h2).mp hx⟩
    · obtain ⟨h1, h2, h3⟩ := mem_exch.mp hx
      exact (h' n h1 x h2).mpr h3
  · rintro ⟨hs, rfl⟩
    have ht := exch_mem hk hs
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩, s, hs, _, ht, rfl, fun n hn x hx ↦
      mem_exch.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hn, hx, h⟩⟩⟩

/-- Exchange of first values links the forcing with itself. -/
private theorem exists_exchange (h : IsCodedCopy N O C R e) (hO : O ∈ N) (he : e ∈ N)
    {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) : ∃ L ∈ N, IsLink O R R L ∧
      (∀ ξ ξ', ZFSet.pair ξ ξ' ∈ L → ∃ s ∈ natSeqs, s ≠ ∅ ∧ ∃ φ ∈ funsIn N natSeqs ZFSet.omega.{u},
        ∃ φ' ∈ funsIn N natSeqs.{u} ZFSet.omega.{u}, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e ∧
          ZFSet.pair ξ' (ZFSet.pair (Hechler.exch k s) φ') ∈ e) ∧
      ∀ ξ ∈ O, ∀ s ∈ natSeqs.{u}, s ≠ ∅ → ∀ φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u},
        ZFSet.pair ξ (ZFSet.pair s φ) ∈ e → ∃ ξ', ZFSet.pair ξ ξ' ∈ L := by
  obtain ⟨S, hS, hSm⟩ := exists_graph (N := N) hk
  have hFS := natSeqs_mem (V := N)
  have hW := omega_mem (M := N)
  obtain ⟨F, hFd⟩ : ∃ F, F = funsIn N natSeqs.{u} ZFSet.omega.{u} := ⟨_, rfl⟩
  have hFM : F ∈ N := hFd ▸ funsIn_mem hFS hW
  have hF {φ : ZFSet.{u}} : φ ∈ F ↔ φ ∈ N ∧ ZFSet.IsFunc natSeqs ZFSet.omega φ :=
    hFd ▸ mem_funsIn (M := N) (f := φ) hFS hW
  let T (s t φ φ' : ZFSet.{u}) := s ≠ ∅ ∧ ZFSet.pair s t ∈ S ∧ ∀ u ∈ natSeqs.{u}, ∀ v ∈ natSeqs.{u},
    ZFSet.pair u v ∈ S → ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair u a ∈ φ' ↔ ZFSet.pair v a ∈ φ
  let L := ZFSet.sep (fun z ↦ ∃ ξ ∈ O, ∃ ξ' ∈ O, z = ZFSet.pair ξ ξ' ∧ ∃ s ∈ natSeqs.{u},
    ∃ t ∈ natSeqs.{u}, ∃ φ ∈ F, ∃ φ' ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e ∧
      ZFSet.pair ξ' (ZFSet.pair t φ') ∈ e ∧ T s t φ φ') (ZFSet.prod O O)
  have hL : L ∈ N := sep_mem_of_definable (by zfdef) (prod_mem hO hO)
  have hLm {ξ ξ' : ZFSet.{u}} : ZFSet.pair ξ ξ' ∈ L ↔ ξ ∈ O ∧ ξ' ∈ O ∧ ∃ s ∈ natSeqs.{u},
      s ≠ ∅ ∧ ∃ φ ∈ F, ∃ φ' ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e ∧
        ZFSet.pair ξ' (ZFSet.pair (Hechler.exch k s) φ') ∈ e ∧
          ∀ v ∈ natSeqs.{u}, apply φ' v = apply φ (Hechler.exch k v) := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, _, h1, _, h2, hp, s, hs, t, ht, φ, hφ, φ', hφ', hc, hc', hs0, hst, hT⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain rfl := ((hSm _ _).mp hst).2
      refine ⟨h1, h2, s, hs, hs0, φ, hφ, φ', hφ', hc, hc', fun v hv ↦ ?_⟩
      have hv' := exch_mem hk hv
      exact ((pair_mem_iff_eq_apply (hF.mp hφ').2 hv).mp ((hT v hv _ hv' ((hSm _ _).mpr ⟨hv, rfl⟩) _
        (apply_mem_codomain (hF.mp hφ).2 hv')).mpr ((pair_mem_iff_eq_apply (hF.mp hφ).2 hv').mpr
          rfl))).symm
    · rintro ⟨h1, h2, s, hs, hs0, φ, hφ, φ', hφ', hc, hc', hT⟩
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, ξ, h1, ξ', h2, rfl, s, hs, _, exch_mem hk hs, φ,
        hφ, φ', hφ', hc, hc', hs0, (hSm _ _).mpr ⟨hs, rfl⟩, fun v hv w hw hvw a ha ↦ ?_⟩
      obtain rfl := ((hSm _ _).mp hvw).2
      rw [pair_mem_iff_eq_apply (hF.mp hφ').2 hv, pair_mem_iff_eq_apply (hF.mp hφ).2 hw, hT v hv]
  have hsymm {ξ ξ' : ZFSet.{u}} (hl : ZFSet.pair ξ ξ' ∈ L) : ZFSet.pair ξ' ξ ∈ L := by
    obtain ⟨h1, h2, s, hs, hs0, φ, hφ, φ', hφ', hc, hc', hT⟩ := hLm.mp hl
    refine hLm.mpr ⟨h2, h1, _, exch_mem hk hs, exch_ne hk hs hs0, φ', hφ', φ, hφ, hc', ?_,
      fun v hv ↦ ?_⟩
    · rwa [exch_exch hk hs]
    · rw [hT _ (exch_mem hk hv), exch_exch hk hv]
  have hpart {ξ s φ : ZFSet.{u}} (hξ : ξ ∈ O) (hs : s ∈ natSeqs.{u}) (hs0 : s ≠ ∅) (hφ : φ ∈ F)
      (hc : ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) : ∃ ξ', ZFSet.pair ξ ξ' ∈ L := by
    have hφN := (hF.mp hφ).1
    have hφ' : ZFSet.sep (fun z ↦ ∃ u ∈ natSeqs.{u}, ∃ a ∈ ZFSet.omega.{u}, z = ZFSet.pair u a ∧
        ∃ v ∈ natSeqs.{u}, ZFSet.pair u v ∈ S ∧ ZFSet.pair v a ∈ φ)
          (ZFSet.prod natSeqs ZFSet.omega) ∈ N :=
      sep_mem_of_definable (by zfdef) (prod_mem hFS hW)
    revert hφ'
    generalize hφd : ZFSet.sep _ _ = φ'
    intro hφ'
    have hm {u a : ZFSet.{u}} : ZFSet.pair u a ∈ φ' ↔ u ∈ natSeqs.{u} ∧ a = apply φ (exch k u) := by
      rw [← hφd]
      refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
      · rintro ⟨-, _, hu, _, ha, hp, v, hv, huv, hva⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain rfl := ((hSm _ _).mp huv).2
        exact ⟨hu, (pair_mem_iff_eq_apply (hF.mp hφ).2 hv).mp hva⟩
      · rintro ⟨hu, rfl⟩
        have hv := exch_mem hk hu
        have ha := apply_mem_codomain (hF.mp hφ).2 hv
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hu, ha⟩, u, hu, _, ha, rfl, _, hv,
          (hSm _ _).mpr ⟨hu, rfl⟩, (pair_mem_iff_eq_apply (hF.mp hφ).2 hv).mpr rfl⟩
    have hφF : φ' ∈ F := hF.mpr ⟨hφ', hφd ▸ ZFSet.sep_subset, fun u hu ↦
      ⟨_, hm.mpr ⟨hu, rfl⟩, fun y hy ↦ (hm.mp hy).2⟩⟩
    obtain ⟨ξ', hξ', hc'⟩ := h.surj _ (exch_mem hk hs) φ' (hFd ▸ hφF)
    exact ⟨ξ', hLm.mpr ⟨hξ, hξ', s, hs, hs0, φ, hφ, φ', hφF, hc, hc', fun v hv ↦
      ((pair_mem_iff_eq_apply (hF.mp hφF).2 hv).mp (hm.mpr ⟨hv, rfl⟩)).symm⟩⟩
  have hdense (ξ : ZFSet.{u}) (hξ : ξ ∈ O) :
      ∃ η η', ZFSet.pair η ξ ∈ R ∧ ZFSet.pair η η' ∈ L := by
    obtain ⟨s, hs, φ, hφ, hc⟩ := h.total ξ hξ
    by_cases hs0 : s = ∅
    · subst hs0
      have hk' := apply_mem' hφ hs
      have hs' := snoc_mem_finSeqs hs hk'
      obtain ⟨η, hη, hc'⟩ := h.surj _ hs' φ hφ
      obtain ⟨η', hl⟩ := hpart hη hs' (fun h ↦ ZFSet.notMem_empty _
        (h ▸ mem_snoc.mpr (.inl rfl))) (hFd ▸ hφ) hc'
      exact ⟨η, η', (h.le_iff η hη ξ hξ _ hs' ∅ hs φ hφ φ hφ hc' hc).mpr
        (.step hs hk' fun _ h ↦ h), hl⟩
    · obtain ⟨ξ', hl⟩ := hpart hξ hs hs0 (hFd ▸ hφ) hc
      exact ⟨ξ, ξ', h.pre.refl ξ hξ, hl⟩
  have hdown (ξ ξ' η : ZFSet.{u}) (hl : ZFSet.pair ξ ξ' ∈ L) (hle : ZFSet.pair η ξ ∈ R) :
      ∃ η', ZFSet.pair η η' ∈ L := by
    obtain ⟨h1, h2, s, hs, hs0, φ, hφ, -, -, hc, -⟩ := hLm.mp hl
    have hη := h.pre.left hle
    obtain ⟨t, ht, ψ, hψ, hd⟩ := h.total η hη
    have hst := ((h.le_iff η hη ξ h1 t ht s hs ψ hψ φ (hFd ▸ hφ) hd hc).mp hle).1
    refine hpart hη ht (fun h ↦ hs0 ?_) (hFd ▸ hψ) hd
    subst h
    exact (ZFSet.eq_empty _).mpr fun x hx ↦ ZFSet.notMem_empty x (hst hx)
  have hiso (ξ ξ' η η' : ZFSet.{u}) (hl : ZFSet.pair ξ ξ' ∈ L) (hl' : ZFSet.pair η η' ∈ L)
      (hle : ZFSet.pair ξ η ∈ R) : ZFSet.pair ξ' η' ∈ R := by
    obtain ⟨h1, h2, s, hs, hs0, φ, hφ, φ', hφ', hc, hc', hT⟩ := hLm.mp hl
    obtain ⟨h3, h4, t, ht, ht0, ψ, hψ, ψ', hψ', hd, hd', hT'⟩ := hLm.mp hl'
    rw [hFd] at hφ hφ' hψ hψ'
    exact (h.le_iff ξ' h2 η' h4 _ (exch_mem hk hs) _ (exch_mem hk ht) φ' hφ' ψ' hψ' hc' hd').mpr
      (exch_le hk hs ht ht0 hT hT' ((h.le_iff ξ h1 η h3 s hs t ht φ hφ ψ hψ hc hd).mp hle))
  refine ⟨L, hL, ⟨ZFSet.sep_subset, hdense, fun ξ hξ ↦ ?_, hdown, fun ξ ξ' η' hl hle ↦ ?_,
    fun ξ ξ' η η' hl hl' ↦ ⟨hiso _ _ _ _ hl hl', hiso _ _ _ _ (hsymm hl) (hsymm hl')⟩⟩,
    fun ξ ξ' hl ↦ ?_, fun ξ hξ s hs hs0 φ hφ hc ↦ hpart hξ hs hs0 (hFd ▸ hφ) hc⟩
  · obtain ⟨η, η', h1, h2⟩ := hdense ξ hξ
    exact ⟨η', η, h1, hsymm h2⟩
  · obtain ⟨η, hη⟩ := hdown _ _ _ (hsymm hl) hle
    exact ⟨η, hsymm hη⟩
  · obtain ⟨-, -, s, hs, hs0, φ, hφ, φ', hφ', hc, hc', -⟩ := hLm.mp hl
    exact ⟨s, hs, hs0, φ, hFd ▸ hφ, φ', hFd ▸ hφ', hc, hc'⟩

/-- The finite sequence with the only value `∅`. -/
noncomputable abbrev zeroSeq : ZFSet.{u} := snoc ∅ ∅

private theorem zeroSeq_sub {s k : ZFSet.{u}} (hs : s ∈ natSeqs.{u}) (hk : ZFSet.pair ∅ k ∈ s) :
    zeroSeq ⊆ s ↔ k = ∅ := by
  have hd : dom (∅ : ZFSet.{u}) = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact ZFSet.notMem_empty _ hy
  constructor
  · intro h
    have : ZFSet.pair ∅ ∅ ∈ s := h (mem_snoc.mpr (.inl (by rw [hd])))
    exact (finSeqs_isFunction hs).2 _ _ _ hk this
  · rintro rfl x hx
    rcases mem_snoc.mp hx with rfl | h
    · rwa [hd]
    · exact (ZFSet.notMem_empty _ h).elim

/-- A generic filter can be changed so that the first value of the generic sequence is `∅`, or so
that it is not `∅`. The changed filter belongs to the same models. -/
theorem exists_exchanged (h : IsCodedCopy N O C R e) (hO : O ∈ N) (hR : R ∈ N) (he : e ∈ N)
    {g : ZFSet.{u}} (hg : IsGenericSet N O R g) {n : ZFSet.{u}} (hn : n ∈ O)
    (hnC : ZFSet.pair (ZFSet.pair (ZFSet.pair zeroSeq ∅) ∅) n ∈ C) (b : Prop) :
    ∃ g', IsGenericSet N O R g' ∧ (n ∈ g' ↔ b) ∧
      ∀ V : Set ZFSet.{u}, TransitiveModel V → N ⊆ V → (g ∈ V ↔ g' ∈ V) := by
  by_cases hb : n ∈ g ↔ b
  · exact ⟨g, hg, hb, fun _ _ _ ↦ Iff.rfl⟩
  have hz : zeroSeq.{u} ∈ natSeqs.{u} := snoc_mem_finSeqs empty_mem_finSeqs_omega ZFSet.omega_zero
  have hval {s : ZFSet.{u}} (hs : s ∈ natSeqs.{u}) (hs0 : s ≠ ∅) :
      ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair ∅ k ∈ s := by
    have hd : (∅ : ZFSet.{u}) ∈ dom s := by
      rcases (isOrdinal_omega.mem ZFSet.omega_zero).mem_trichotomous
        (isOrdinal_omega.mem (finSeqs_dom_mem_omega hs)) with h | h | h
      exacts [h, (dom_ne hs hs0 h.symm).elim, (ZFSet.notMem_empty _ h).elim]
    obtain ⟨k, hk, -⟩ := (finSeqs_isFunc_dom hs).2 _ hd
    exact ⟨k, (ZFSet.pair_mem_prod.mp ((finSeqs_isFunc_dom hs).1 hk)).2, hk⟩
  have hpos {ξ s φ k : ZFSet.{u}} (hξ : ξ ∈ O) (hs : s ∈ natSeqs.{u})
      (hφ : φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u}) (hc : ZFSet.pair ξ (ZFSet.pair s φ) ∈ e)
      (hk : ZFSet.pair ∅ k ∈ s) : ZFSet.pair ξ n ∈ R ↔ k = ∅ :=
    (h.stem hξ hs hφ hc hz hn hnC).trans (zeroSeq_sub hs hk)
  -- membership of `n` is decided by any element with a nonempty first coordinate
  have hdec {g : ZFSet.{u}} (hg : IsGenericSet N O R g) {ξ s φ k : ZFSet.{u}} (hξg : ξ ∈ g)
      (hs : s ∈ natSeqs.{u}) (hφ : φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u})
      (hc : ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) (hk : ZFSet.pair ∅ k ∈ s) : n ∈ g ↔ k = ∅ := by
    have hξ := hg.sub hξg
    refine ⟨fun hng ↦ ?_, fun hk0 ↦ hg.up ξ hξg n ((hpos hξ hs hφ hc hk).mpr hk0)⟩
    obtain ⟨ζ, hζ, h1, h2⟩ := hg.dir ξ hξg n hng
    have hζ' := hg.sub hζ
    obtain ⟨t, ht, ψ, hψ, hd⟩ := h.total ζ hζ'
    have hst := ((h.le_iff ζ hζ' ξ hξ t ht s hs ψ hψ φ hφ hd hc).mp h1).1
    exact (hpos hζ' ht hψ hd (hst hk)).mp h2
  obtain ⟨ξ, hξ, s, hs, hs0, φ, hφ, hc⟩ : ∃ ξ ∈ g, ∃ s ∈ natSeqs.{u}, s ≠ ∅ ∧
      ∃ φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u}, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e := by
    obtain ⟨L, hL, hl, hls, -⟩ := exists_exchange h hO he ZFSet.omega_zero
    have hD : ZFSet.sep (fun ξ ↦ ∃ ξ' ∈ O, ZFSet.pair ξ ξ' ∈ L) O ∈ N :=
      sep_mem_of_definable (by zfdef) hO
    obtain ⟨ξ, hξ, hξD⟩ := hg.meets _ hD fun ξ hξ ↦ by
      obtain ⟨η, η', h1, h2⟩ := hl.dense ξ hξ
      exact ⟨η, ZFSet.mem_sep.mpr ⟨h.pre.left h1, η', hl.right h2, h2⟩, h1⟩
    obtain ⟨-, ξ', -, hl⟩ := ZFSet.mem_sep.mp hξD
    obtain ⟨s, hs, hs0, φ, hφ, -, -, hc, -⟩ := hls ξ ξ' hl
    exact ⟨ξ, hξ, s, hs, hs0, φ, hφ, hc⟩
  obtain ⟨j, hj, hjs⟩ := hval hs hs0
  obtain ⟨k, hk, i, hi, hij, hi0⟩ : ∃ k ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, Exch k i j ∧
      (i = ∅ ↔ ¬ j = ∅) := by
    by_cases hj0 : j = ∅
    · refine ⟨_, ZFSet.omega_succ ZFSet.omega_zero, _, ZFSet.omega_succ ZFSet.omega_zero,
        .inr (.inl ⟨rfl, hj0⟩), fun h ↦ ?_, fun h ↦ (h hj0).elim⟩
      exact (ZFSet.notMem_empty ∅ ((ZFSet.ext_iff.mp h ∅).mp (ZFSet.mem_insert _ _))).elim
    · exact ⟨j, hj, ∅, ZFSet.omega_zero, .inl ⟨rfl, rfl⟩, fun _ ↦ hj0, fun _ ↦ rfl⟩
  obtain ⟨L, hL, hl, hls, hlt⟩ := exists_exchange h hO he hk
  obtain ⟨ξ', hξ'⟩ := hlt ξ (hg.sub hξ) s hs hs0 φ hφ hc
  obtain ⟨t, ht, -, ψ, hψ, φ', hφ', hd, hc'⟩ := hls ξ ξ' hξ'
  have hg' := hl.isGenericSet_move h.pre h.pre hO hR hL hg
  have hst : ZFSet.pair ∅ j ∈ t := by
    have hle := h.pre.refl ξ (hg.sub hξ)
    exact ((h.le_iff ξ (hg.sub hξ) ξ (hg.sub hξ) t ht s hs ψ hψ φ hφ hd hc).mp hle).1 hjs
  refine ⟨_, hg', ?_, fun V hVt hV ↦ ⟨fun h1 ↦ move_mem (hV hO) (hV hR) (hV hL) h1, fun h1 ↦
    hl.mem_of_move_mem h.pre h.pre hO hR hR hL hg hV h1⟩⟩
  rw [hdec hg' ((hl.mem_move h.pre hg hξ').mpr hξ) (exch_mem hk ht) hφ' hc' (k := i)
    (mem_exch.mpr ⟨ZFSet.omega_zero, hi, .inr ⟨rfl, j, hj, hij, hst⟩⟩), hi0,
    ← hdec hg hξ hs hφ hc hjs]
  tauto

end Exchange

end Hechler

end TopologyByExample.Forcing
