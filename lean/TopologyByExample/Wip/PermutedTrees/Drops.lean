/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.PermutedTrees.Places
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Reflection of the places where branches leave each other

The rows of a set `S` are branches with countable ordinals as numbers. Let `F` be a set of pairs
`(u, t)`, and let `E` be a set of pairs `(q, t)`, which we read as "the place `q` is allowed for the
branch `t`". Suppose that, for all members `(w, s)` and `(u, t)` of `F` with `w < u`, the place `q`
where the branches `s` and `t` leave each other is allowed for `t` if it is less than `w` (and
belongs to a given set `δ`).

Suppose that `F` belongs to an extension of the model `N` by a sorted order, that `S` and `E` belong
to `N`, and that `F` contains the graph of a function `f` on a stationary set of the last model.
Suppose also that the initial segments of the branch `f u` which are shorter than `u` are initial
segments of branches with numbers less than `u`. Then there is such a set `F'` in `N` which contains
the graph of `f` on a stationary subset.

We start with the set `F₀` of the pairs which are forced into `F` by the conditions of one sort. It
need not have the property, since the conditions need not be compatible. We remove the pairs
`(u, t)` such that some short initial segment of `t` belongs to few members of `F₀`, and those such
that at some place which is not allowed many members of `F₀` leave `t`. By pressing down this
concerns few members of the graph of `f`: in the second case there are finitely many conditions for
branches which leave one fixed branch at the place, such that a later condition for a branch which
continues it is compatible with one of them.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PermutedTrees

open TransitiveModel CccPrecaliber IndependentSplitting EfimovTree

variable {N N' T : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] [TransitiveModel T]
  {H : Set ZFSet.{u}} {P R C A E F S Y f δ p p₀ q s t w σ : ZFSet.{u}}
  {Cl : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {Bd Gd : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The branches `s` and `t` have the same value at `q`. -/
def Same (S q s t : ZFSet.{u}) : Prop := ZFSet.pair s q ∈ S ↔ ZFSet.pair t q ∈ S

/-- The branches `s` and `t` have the same restriction to `q`. -/
def Agree (S q s t : ZFSet.{u}) : Prop := ∀ z ∈ q, Same S z s t

theorem Same.symm (h : Same S q s t) : Same S q t s := Iff.symm h

theorem Same.trans {r : ZFSet.{u}} (h : Same S q s t) (h' : Same S q t r) : Same S q s r :=
  Iff.trans h h'

theorem Agree.symm (h : Agree S q s t) : Agree S q t s := fun z hz ↦ (h z hz).symm

theorem Agree.trans {r : ZFSet.{u}} (h : Agree S q s t) (h' : Agree S q t r) : Agree S q s r :=
  fun z hz ↦ (h z hz).trans (h' z hz)

/-- The place where a member of `F` is left by an earlier one is allowed. -/
def Allows (S E δ F : ZFSet.{u}) : Prop :=
  ∀ w s u t, ZFSet.pair w s ∈ F → ZFSet.pair u t ∈ F → w ∈ u → ∀ q ∈ w, q ∈ δ →
    Agree S q s t → ¬ Same S q s t → ZFSet.pair q t ∈ E

/-- The short initial segments of the branch `t` belong to branches with numbers less than `u`. -/
def Local (S δ u t : ZFSet.{u}) : Prop :=
  ∀ q ∈ u, q ∈ δ → ∃ t' ∈ u, Agree S q t t' ∧ Same S q t t'

theorem definable_same {M : Set ZFSet.{u}} [TransitiveModel M] (hS : S ∈ M) :
    Definable3 M (Same S) := by
  unfold Same
  tvdef

theorem definable_agree {M : Set ZFSet.{u}} [TransitiveModel M] (hS : S ∈ M) :
    Definable3 M (Agree S) := by
  have h := definable_same (M := M) hS
  unfold Agree
  tvdef [h]

private theorem definable_club : Definable1 N (IsClubIn N) := by
  have h0 := empty_mem N
  unfold IsClubIn
  tvdef

/-- The pressing-down lemma for two regressive functions. -/
theorem press_pair {M : Set ZFSet.{u}} [TransitiveModel M] {B : ZFSet.{u}}
    (hB : IsStationaryIn M B) (hBM : B ∈ M) {Φ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hΦ : Definable3 M Φ) (h : ∀ u ∈ B, ∃ q ∈ u, ∃ t ∈ u, Φ q t u) :
    ∃ q ∈ aleph1In M, ∃ t ∈ aleph1In M,
      IsStationaryIn M (ZFSet.sep (fun u ↦ q ∈ u ∧ Φ q t u) B) := by
  obtain ⟨q, hq, hs⟩ := hB.press hBM (R := fun q u ↦ q ∈ u ∧ ∃ t ∈ u, Φ q t u) (by tvdef [hΦ])
    fun u hu ↦ let ⟨q, hq, h'⟩ := h u hu; ⟨q, hq, hq, h'⟩
  have hqM := TransitiveModel.trans (aleph1In_mem (M := M)) hq
  obtain ⟨t, ht, hs'⟩ := hs.press (sep_mem_of_definable (by tvdef [hΦ]) hBM)
    (R := fun t u ↦ q ∈ u ∧ Φ q t u) (by tvdef [hΦ]) fun u hu ↦ by
      obtain ⟨-, hqu, t, ht, h'⟩ := ZFSet.mem_sep.mp hu
      exact ⟨t, ht, hqu, h'⟩
  refine ⟨q, hq, t, ht, hs'.mono (fun u hu ↦ ?_) fun u hu ↦ hB.1 (ZFSet.mem_sep.mp hu).1⟩
  obtain ⟨hu, h'⟩ := ZFSet.mem_sep.mp hu
  exact ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hu).1, h'⟩

/-- A subset of `ω₁` which is not stationary is disjoint from a closed unbounded set. -/
theorem exists_club_of_not_stationary {M : Set ZFSet.{u}} [TransitiveModel M] {B : ZFSet.{u}}
    (hB : B ⊆ aleph1In M) (h : ¬ IsStationaryIn M B) :
    ∃ D ∈ M, IsClubIn M D ∧ ∀ u ∈ D, u ∉ B := by
  by_contra! hno
  exact h ⟨hB, fun D hD hDc ↦ let ⟨u, h₁, h₂⟩ := hno D hD hDc; ⟨u, h₂, h₁⟩⟩

/-- The condition `r` puts two pairs into `F` such that a place is not allowed. -/
def DropViolation (N : Set ZFSet.{u}) [TransitiveModel N] (S E δ Y r : ZFSet.{u}) : Prop :=
  ∃ w ∈ aleph1In N, ∃ s ∈ aleph1In N, ∃ u ∈ aleph1In N, ∃ t ∈ aleph1In N,
    ZFSet.pair r (ZFSet.pair w s) ∈ Y ∧ ZFSet.pair r (ZFSet.pair u t) ∈ Y ∧ w ∈ u ∧
      ∃ q ∈ w, q ∈ δ ∧ Agree S q s t ∧ ¬ Same S q s t ∧ ZFSet.pair q t ∉ E

/-- Some condition of the filter has no extension which forces a violation. -/
theorem exists_drop_base (hX : IsGenExt N N' P R H) (hS : S ∈ N) (hE : E ∈ N) (hδ : δ ∈ N)
    (hY : Y ∈ N) (hT : IsTable P R H (ZFSet.prod (aleph1In N) (aleph1In N)) F Y)
    (hFE : Allows S E δ F) :
    ∃ p₀ ∈ H, ∀ q ∈ P, ZFSet.pair q p₀ ∈ R → ¬ DropViolation N S E δ Y q := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hO := aleph1In_mem (M := N)
  have hag := definable_agree (M := N) hS
  have hsa := definable_same (M := N) hS
  have hV : Definable1 N (DropViolation N S E δ Y) := by
    unfold DropViolation
    tvdef [hag, hsa]
  obtain ⟨p, hp, h | h⟩ := hX.meets_dense (Φ := fun q ↦ DropViolation N S E δ Y q ∨
    ∀ q' ∈ P, ZFSet.pair q' q ∈ R → ¬ DropViolation N S E δ Y q') (by tvdef [hV]) fun q hq ↦ by
      by_cases h : ∃ q' ∈ P, ZFSet.pair q' q ∈ R ∧ DropViolation N S E δ Y q'
      · obtain ⟨q', hq', h₁, h₂⟩ := h
        exact ⟨q', hq', h₁, .inl h₂⟩
      · push Not at h
        exact ⟨q, hq, hX.le_refl q hq, .inr h⟩
  · obtain ⟨w, hw, s, hs, u, hu, t, ht, h₁, h₂, h₃, q, hq, h₄, h₅, h₆, h₇⟩ := h
    exact (h₇ (hFE w s u t ((hT.mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨hw, hs⟩)).mpr ⟨p, hp, h₁⟩)
      ((hT.mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨hu, ht⟩)).mpr ⟨p, hp, h₂⟩) h₃ q hq h₄ h₅ h₆)).elim
  · exact ⟨p, hp, h⟩

/-- **Reflection of allowed places, for a linked relation.** -/
theorem drops_of_linked (hX : IsGenExt N N' P R H) (hN : N ⊆ T) (h1T : aleph1In T = aleph1In N)
    (hS : S ∈ N) (hE : E ∈ N) (hδ : δ ∈ N) (hY : Y ∈ N)
    (hT : IsTable P R H (ZFSet.prod (aleph1In N) (aleph1In N)) F Y)
    (h₀ : ∀ q ∈ P, ZFSet.pair q p₀ ∈ R → ¬ DropViolation N S E δ Y q)
    (hL : IsLinked N P R C p₀ Gd) (hf : f ∈ T) (hA : A ∈ T) (hAs : IsStationaryIn T A)
    (hloc : ∀ u ∈ A, ∀ t, ZFSet.pair u t ∈ f → Local S δ u t)
    (hsort : ∀ u ∈ A, ∃ p ∈ P, Gd u p ∧ ∃ t ∈ aleph1In N, ZFSet.pair u t ∈ f ∧
      ZFSet.pair p (ZFSet.pair u t) ∈ Y) :
    ∃ F' ∈ N, F' ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ Allows S E δ F' ∧
      ∃ A' ∈ T, A' ⊆ A ∧ IsStationaryIn T A' ∧ Follows F' f A' := by
  have hP := hX.P_mem
  have hO := aleph1In_mem (M := N)
  have hag := definable_agree (M := N) hS
  have hsa := definable_same (M := N) hS
  have hagT := definable_agree (M := T) (hN hS)
  have hsaT := definable_same (M := T) (hN hS)
  have hOT := hN hO
  have hδT := hN hδ
  have hET := hN hE
  have hGd := hL.definable
  have hC := hL.club_mem
  have hA's := hAs.inter_club (hN hC) ((isClubIn_congr h1T).mpr hL.club)
  have hA' := inter_mem hA (hN hC)
  have hA'A : A ∩ C ⊆ A := fun u hu ↦ (ZFSet.mem_inter.mp hu).1
  have hA'C : A ∩ C ⊆ C := fun u hu ↦ (ZFSet.mem_inter.mp hu).2
  generalize A ∩ C = A' at hA's hA' hA'A hA'C
  let F₀ := ZFSet.pairSep (fun u t ↦ u ∈ C ∧ ∃ p ∈ P, Gd u p ∧
    ZFSet.pair p (ZFSet.pair u t) ∈ Y) (aleph1In N) (aleph1In N)
  have hF₀ : F₀ ∈ N := pairSep_mem (by tvdef [hGd]) hO hO
  have hFm {u t : ZFSet.{u}} := Filling.pair_mem_pairSep (a := u) (b := t) (A := aleph1In N)
    (B := aleph1In N) (R := fun u t ↦ u ∈ C ∧ ∃ p ∈ P, Gd u p ∧
      ZFSet.pair p (ZFSet.pair u t) ∈ Y)
  -- few members of `F₀` continue `t` after `q`, or leave `t` at `q`
  let 𝒞 := ZFSet.sep (IsClubIn N) (powersetIn N (aleph1In N))
  have h𝒞 : 𝒞 ∈ N := sep_mem_of_definable definable_club (powersetIn_mem hO)
  have h𝒞m {D : ZFSet.{u}} (hD : D ∈ N) (hDc : IsClubIn N D) : D ∈ 𝒞 :=
    ZFSet.mem_sep.mpr ⟨(mem_powersetIn hO).mpr ⟨hD, hDc.1⟩, hDc⟩
  let Few (q t : ZFSet.{u}) : Prop := ∃ D ∈ 𝒞, ∀ w ∈ D, ∀ s ∈ aleph1In N, ZFSet.pair w s ∈ F₀ →
    q ∈ w → ¬ (Agree S q s t ∧ Same S q s t)
  let Few' (q t : ZFSet.{u}) : Prop := ∃ D ∈ 𝒞, ∀ w ∈ D, ∀ s ∈ aleph1In N, ZFSet.pair w s ∈ F₀ →
    q ∈ w → ¬ (Agree S q s t ∧ ¬ Same S q s t)
  have h𝒞T := hN h𝒞
  have hF₀T := hN hF₀
  have hFew : Definable2 N Few ∧ Definable2 N Few' := by
    unfold Few Few'
    constructor <;> tvdef [hag, hsa]
  have hFewT : Definable2 T Few ∧ Definable2 T Few' := by
    unfold Few Few'
    constructor <;> tvdef [hagT, hsaT]
  obtain ⟨hFew, hFew'⟩ := hFew
  obtain ⟨hFewT, hFewT'⟩ := hFewT
  have hcong {q t t' : ZFSet.{u}} (h₁ : Agree S q t t') (h₂ : Same S q t t') :
      (Few q t → Few q t') ∧ (Few' q t' → Few' q t) := by
    refine ⟨fun ⟨D, hD, h⟩ ↦ ⟨D, hD, fun w hw s hs hws hq h' ↦ h w hw s hs hws hq
      ⟨h'.1.trans h₁.symm, h'.2.trans h₂.symm⟩⟩, fun ⟨D, hD, h⟩ ↦ ⟨D, hD, fun w hw s hs hws hq h' ↦
        h w hw s hs hws hq ⟨h'.1.trans h₁, fun h'' ↦ h'.2 (h''.trans h₂.symm)⟩⟩⟩
  let F' := ZFSet.pairSep (fun u t ↦ ZFSet.pair u t ∈ F₀ ∧ ∀ q ∈ u, q ∈ δ → ¬ Few q t ∧
    (ZFSet.pair q t ∉ E → Few' q t)) (aleph1In N) (aleph1In N)
  have hF' : F' ∈ N := pairSep_mem (by tvdef [hFew, hFew']) hO hO
  have hFm' {u t : ZFSet.{u}} := Filling.pair_mem_pairSep (a := u) (b := t) (A := aleph1In N)
    (B := aleph1In N) (R := fun u t ↦ ZFSet.pair u t ∈ F₀ ∧ ∀ q ∈ u, q ∈ δ → ¬ Few q t ∧
      (ZFSet.pair q t ∉ E → Few' q t))
  -- the members of the graph
  have hgraph {u : ZFSet.{u}} (hu : u ∈ A') : ∃ t ∈ aleph1In N, ZFSet.pair u t ∈ f ∧
      ZFSet.pair u t ∈ F₀ ∧ Local S δ u t := by
    obtain ⟨p, hp, h₁, t, ht, h₃, h₄⟩ := hsort u (hA'A hu)
    exact ⟨t, ht, h₃, hFm.mpr ⟨h1T ▸ hA's.1 hu, ht, hA'C hu, p, hp, h₁, h₄⟩,
      hloc u (hA'A hu) t h₃⟩
  -- the two exceptional sets
  let B₁ := ZFSet.sep (fun u ↦ ∃ t ∈ aleph1In N, ZFSet.pair u t ∈ f ∧ ZFSet.pair u t ∈ F₀ ∧
    ∃ q ∈ u, ∃ t' ∈ u, Agree S q t t' ∧ Same S q t t' ∧ Few q t) A'
  let B₂ := ZFSet.sep (fun u ↦ ∃ t ∈ aleph1In N, ZFSet.pair u t ∈ f ∧ ZFSet.pair u t ∈ F₀ ∧
    ∃ q ∈ u, ∃ t' ∈ u, q ∈ δ ∧ Agree S q t t' ∧ Same S q t t' ∧ ZFSet.pair q t ∉ E ∧
      ¬ Few' q t) A'
  have hB₁ : B₁ ∈ T := sep_mem_of_definable (by tvdef [hFewT, hagT, hsaT]) hA'
  have hB₂ : B₂ ∈ T := sep_mem_of_definable (by tvdef [hFewT', hagT, hsaT]) hA'
  have hs₁ : ¬ IsStationaryIn T B₁ := fun hs ↦ by
    obtain ⟨q, hq, t', ht', hs⟩ := press_pair hs hB₁ (Φ := fun q t' u ↦ ∃ t ∈ aleph1In N,
      ZFSet.pair u t ∈ F₀ ∧ Agree S q t t' ∧ Same S q t t' ∧ Few q t)
        (by tvdef [hFewT, hagT, hsaT]) fun u hu ↦ by
          obtain ⟨-, t, ht, -, h₁, q, hq, t', ht', h₂⟩ := ZFSet.mem_sep.mp hu
          exact ⟨q, hq, t', ht', t, ht, h₁, h₂⟩
    obtain ⟨u₀, hu₀, -⟩ := hs.2 _ (isClubIn_above zero_mem_aleph1).1
      (isClubIn_above zero_mem_aleph1).2
    obtain ⟨-, -, t₀, -, -, h₁, h₂, h₃⟩ := ZFSet.mem_sep.mp hu₀
    obtain ⟨D, hD, hDm⟩ := (hcong h₁ h₂).1 h₃
    obtain ⟨hD, hDc⟩ := ZFSet.mem_sep.mp hD
    obtain ⟨u, hu, huD⟩ := hs.2 D (hN ((mem_powersetIn hO).mp hD).1) ((isClubIn_congr h1T).mpr hDc)
    obtain ⟨-, hqu, t, ht, h₄, h₅, h₆, -⟩ := ZFSet.mem_sep.mp hu
    exact hDm u huD t ht h₄ hqu ⟨h₅, h₆⟩
  have hs₂ : ¬ IsStationaryIn T B₂ := fun hs ↦ by
    obtain ⟨q, hq, t', ht', hs⟩ := press_pair hs hB₂ (Φ := fun q t' u ↦ ∃ t ∈ aleph1In N,
      ZFSet.pair u t ∈ F₀ ∧ q ∈ δ ∧ Agree S q t t' ∧ Same S q t t' ∧ ZFSet.pair q t ∉ E ∧
        ¬ Few' q t) (by tvdef [hFewT', hagT, hsaT]) fun u hu ↦ by
          obtain ⟨-, t, ht, -, h₁, q, hq, t', ht', h₂⟩ := ZFSet.mem_sep.mp hu
          exact ⟨q, hq, t', ht', t, ht, h₁, h₂⟩
    rw [h1T] at hq ht'
    have hqN := trans hO hq
    have htN := trans hO ht'
    obtain ⟨u₀, hu₀, -⟩ := hs.2 _ (isClubIn_above zero_mem_aleph1).1
      (isClubIn_above zero_mem_aleph1).2
    obtain ⟨-, -, t₀, -, -, hqδ, h₁, h₂, -, h₃⟩ := ZFSet.mem_sep.mp hu₀
    have hmany : ¬ Few' q t' := fun h ↦ h₃ ((hcong h₁ h₂).2 h)
    -- conditions for branches which leave `t'` at `q`
    let Ψ (v p : ZFSet.{u}) : Prop := Gd v p ∧ q ∈ v ∧ ∃ s ∈ aleph1In N,
      ZFSet.pair p (ZFSet.pair v s) ∈ Y ∧ Agree S q s t' ∧ ¬ Same S q s t'
    have hΨ : Definable2 N Ψ := by
      unfold Ψ
      tvdef [hGd, hag, hsa]
    let I := ZFSet.sep (fun v ↦ ∃ p ∈ P, Ψ v p) (aleph1In N)
    have hI : I ∈ N := sep_mem_of_definable (by tvdef [hΨ]) hO
    obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hI hP hΨ fun v hv ↦
      (ZFSet.mem_sep.mp hv).2
    obtain ⟨m, v, β, hβ, -, hvI, hlink⟩ := hL.link I hI ZFSet.sep_subset (fun β hβ ↦ by
      by_contra! hno
      obtain ⟨h₄, h₅⟩ := isClubIn_above (M := N) hβ
      refine hmany ⟨_, h𝒞m h₄ h₅, fun w hw s hs hws hqw ⟨h₆, h₇⟩ ↦ ?_⟩
      obtain ⟨hwO, hβw⟩ := ZFSet.mem_sep.mp hw
      obtain ⟨-, -, -, p, hp, h₉, h₁₀⟩ := hFm.mp hws
      exact hno w (ZFSet.mem_sep.mpr ⟨hwO, p, hp, h₉, hqw, s, hs, h₁₀, h₆, h₇⟩) hβw)
        g hg hgf (fun v hv ↦ (hgs v hv).1) q hq
    obtain ⟨u, hu, -⟩ := (hs.above (h1T ▸ hβ)).2 _ (isClubIn_above zero_mem_aleph1).1
      (isClubIn_above zero_mem_aleph1).2
    obtain ⟨hu, hβu⟩ := ZFSet.mem_sep.mp hu
    obtain ⟨-, -, t, ht, h₄, -, h₅, h₆, h₇, -⟩ := ZFSet.mem_sep.mp hu
    obtain ⟨huO, -, huC, p, hp, h₉, h₁₀⟩ := hFm.mp h₄
    obtain ⟨i, hi, r, hr, hrp, hrq, hr₀⟩ := hlink u huC hβu p hp h₉
    obtain ⟨hvi, -, hvβ⟩ := hvI i hi
    obtain ⟨-, hqv, s, hs', h₁₁, h₁₂, h₁₃⟩ := hgs (v i) hvi
    exact h₀ r hr hr₀ ⟨v i, (ZFSet.mem_sep.mp hvi).1, s, hs', u, huO, t, ht,
      hT.mono _ (apply_mem_codomain hgf hvi) r hr _ hrp h₁₁, hT.mono p hp r hr _ hrq h₁₀,
        mem_trans_aleph1 huO hvβ hβu, q, hqv, hqδ, h₁₂.trans h₅.symm,
          fun h ↦ h₁₃ (h.trans h₆), h₇⟩
  have hBO {B : ZFSet.{u}} (hB : B ⊆ A') : B ⊆ aleph1In T := fun u hu ↦ hA's.1 (hB hu)
  obtain ⟨D₁, hD₁, hDc₁, hDm₁⟩ := exists_club_of_not_stationary (hBO ZFSet.sep_subset) hs₁
  obtain ⟨D₂, hD₂, hDc₂, hDm₂⟩ := exists_club_of_not_stationary (hBO ZFSet.sep_subset) hs₂
  refine ⟨F', hF', Filling.pairSep_subset, fun w s u t h₁ h₂ hwu q hq hqδ h₃ h₄ ↦ ?_, _,
    inter_mem (inter_mem hA' hD₁) hD₂,
      fun u hu ↦ hA'A (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hu).1).1,
        (hA's.inter_club hD₁ hDc₁).inter_club hD₂ hDc₂, fun u hu ↦ ?_⟩
  · obtain ⟨-, -, -, h₅⟩ := hFm'.mp h₁
    obtain ⟨huO, -, -, h₆⟩ := hFm'.mp h₂
    by_contra hE'
    obtain ⟨D, hD, hDm⟩ := (h₆ q (mem_trans_aleph1 huO hq hwu) hqδ).2 hE'
    refine (h₅ q hq hqδ).1 ⟨D, hD, fun w' hw' s' hs' h₇ h₈ ⟨h₉, h₁₀⟩ ↦
      hDm w' hw' s' hs' h₇ h₈ ⟨h₉.trans h₃, fun h ↦ h₄ (h₁₀.symm.trans h)⟩⟩
  · obtain ⟨hu, hu₂⟩ := ZFSet.mem_inter.mp hu
    obtain ⟨hu, hu₁⟩ := ZFSet.mem_inter.mp hu
    obtain ⟨t, ht, h₁, h₂, h₃⟩ := hgraph hu
    refine ⟨t, hFm'.mpr ⟨h1T ▸ hA's.1 hu, ht, h₂, fun q hq hqδ ↦ ?_⟩, h₁⟩
    obtain ⟨t', ht', h₄, h₅⟩ := h₃ q hq hqδ
    refine ⟨fun h ↦ hDm₁ u hu₁ (ZFSet.mem_sep.mpr ⟨hu, t, ht, h₁, h₂, q, hq, t', ht', h₄, h₅, h⟩),
      fun hE' ↦ by_contra fun h ↦ hDm₂ u hu₂ (ZFSet.mem_sep.mpr
        ⟨hu, t, ht, h₁, h₂, q, hq, t', ht', hqδ, h₄, h₅, hE', h⟩)⟩

/-- **Reflection of allowed places at a sorted order.** -/
theorem reflect_drops (h : IsSorted N P R C Cl Bd) (hX : IsGenExt N N' P R H) (hNT : N' ⊆ T)
    (h1T : aleph1In T = aleph1In N) (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H) (hS : S ∈ N) (hE : E ∈ N)
    (hδ : δ ∈ N) (hF : F ∈ N') (hFs : F ⊆ ZFSet.prod (aleph1In N) (aleph1In N))
    (hFE : Allows S E δ F) (hf : f ∈ T) (hA : A ∈ T) (hAs : IsStationaryIn T A)
    (hFA : Follows F f A) (hloc : ∀ u ∈ A, ∀ t, ZFSet.pair u t ∈ f → Local S δ u t) :
    ∃ F' ∈ N, F' ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ Allows S E δ F' ∧
      ∃ A' ∈ T, A' ⊆ A ∧ IsStationaryIn T A' ∧ Follows F' f A' := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hO := aleph1In_mem (M := N)
  have hN : N ⊆ T := fun _ h ↦ hNT (hX.subset_model h)
  obtain ⟨Y, hY, hT⟩ := hX.exists_table_of_injection (prod_mem hO hO) hasInjectionIn_square hF
  obtain ⟨p₀, hp₀, h₀⟩ := exists_drop_base hX hS hE hδ hY hT hFE
  have hp₀P := hX.subset p₀ hp₀
  have hYT := hN hY
  have hRT := hN hR
  have hOT := hN hO
  have hp₀T := hN (trans hP hp₀P)
  obtain ⟨ξ, hξ, A', hA', hA'A, -, hA's, hsort⟩ := h.press hX hNT h1T hH hA hAs
    (Φ := fun p u ↦ ZFSet.pair p p₀ ∈ R ∧ ∃ t ∈ aleph1In N, ZFSet.pair u t ∈ f ∧
      ZFSet.pair p (ZFSet.pair u t) ∈ Y) (by tvdef) fun u huA ↦ by
      obtain ⟨t, h₁, h₂⟩ := hFA u huA
      obtain ⟨p₁, hp₁, h₃⟩ := (hT.mem_iff _ (hFs h₁)).mp h₁
      obtain ⟨p, hp, h₇, h₈⟩ := hX.directed p₁ hp₁ p₀ hp₀
      exact ⟨p, hp, h₈, t, (ZFSet.pair_mem_prod.mp (hFs h₁)).2, h₂,
        hT.mono p₁ (hX.subset p₁ hp₁) p (hX.subset p hp) _ h₇ h₃⟩
  obtain ⟨F', hF', h₁, h₂, A'', hA'', h₄, h₅⟩ := drops_of_linked hX hN h1T hS hE hδ hY hT h₀
    (h.isLinked hP hR hX.le_refl hX.le_trans hξ hp₀P) hf hA' hA's (fun u hu ↦ hloc u (hA'A hu))
      fun u hu ↦ let ⟨p, hp, h₁, h₂, h₃⟩ := hsort u hu; ⟨p, hX.subset p hp, ⟨h₂, h₁⟩, h₃⟩
  exact ⟨F', hF', h₁, h₂, A'', hA'', fun u hu ↦ hA'A (h₄ hu), h₅⟩

/-- **Reflection of allowed places for finite supports**, if the members of the family are given by
conditions with late supports. -/
theorem reflect_drops_supports (hX : IsGenExt N N' P R H) (hs : HasSupports N P R σ) (hN : N ⊆ T)
    (h1T : aleph1In T = aleph1In N) (hS : S ∈ N) (hE : E ∈ N) (hδ : δ ∈ N) (hY : Y ∈ N)
    (hT : IsTable P R H (ZFSet.prod (aleph1In N) (aleph1In N)) F Y) (hFE : Allows S E δ F)
    (hf : f ∈ T) (hA : A ∈ T) (hAs : IsStationaryIn T A)
    (hloc : ∀ u ∈ A, ∀ t, ZFSet.pair u t ∈ f → Local S δ u t)
    (hsort : ∀ u ∈ A, ∃ p ∈ P, (∀ η ∈ u, ZFSet.pair p η ∉ σ) ∧ ∃ t ∈ aleph1In N,
      ZFSet.pair u t ∈ f ∧ ZFSet.pair p (ZFSet.pair u t) ∈ Y) :
    ∃ F' ∈ N, F' ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ Allows S E δ F' ∧
      ∃ A' ∈ T, A' ⊆ A ∧ IsStationaryIn T A' ∧ Follows F' f A' := by
  obtain ⟨p₀, hp₀, h₀⟩ := exists_drop_base hX hS hE hδ hY hT hFE
  obtain ⟨C, hC⟩ := isLinked_of_hasSupports hs hX.le_trans (hX.subset p₀ hp₀)
  exact drops_of_linked hX hN h1T hS hE hδ hY hT h₀ hC hf hA hAs hloc hsort

end TopologyByExample.Forcing.PermutedTrees
