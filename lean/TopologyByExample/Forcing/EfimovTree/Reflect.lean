/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.LastModel
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Reflection of families to earlier stages

Let `F` be a set of pairs `(u, t)` of countable ordinals. We say that `F` obeys a relation `E` if
`((w, s), (u, t))` belongs to `E` for all members `(w, s)` and `(u, t)` of `F` such that `w` and `s`
are less than `u`. Suppose that `F` belongs to a stage of a finite support iteration with
`σ`-centred iterands, that `E` belongs to an earlier stage, and that `F` contains the graph of a
function `f` on a stationary set of the last model. Then the earlier stage has a set which obeys `E`
and contains the graph of `f` on a stationary subset.

At a limit the new set consists of the pairs which are forced into `F` by conditions with late
supports, and at a successor of those which are forced by the conditions in one centred piece. A
condition of the filter which has no extension that forces a violation of `E` shows that the new set
obeys `E`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel Book CccPrecaliber IndependentSplitting

variable {N N' T : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] [TransitiveModel T]
  {H : Set ZFSet.{u}} {P R σ A E F Y c f p s t w x : ZFSet.{u}}

/-- The members of `F` satisfy the relation `E` in pairs. -/
def Obeys (E F : ZFSet.{u}) : Prop :=
  ∀ w s u t, ZFSet.pair w s ∈ F → ZFSet.pair u t ∈ F → w ∈ u → s ∈ u →
    ZFSet.pair (ZFSet.pair w s) (ZFSet.pair u t) ∈ E

/-- The set `F` contains the graph of `f` on the set `A`. -/
def Follows (F f A : ZFSet.{u}) : Prop := ∀ u ∈ A, ∃ t, ZFSet.pair u t ∈ F ∧ ZFSet.pair u t ∈ f

theorem Obeys.mono {F' : ZFSet.{u}} (h : Obeys E F) (hF : F' ⊆ F) : Obeys E F' :=
  fun w s u t h₁ h₂ ↦ h w s u t (hF h₁) (hF h₂)

/-- The square of `ω₁` has size `ℵ₁`. -/
theorem hasInjectionIn_square :
    HasInjectionIn N (ZFSet.prod (aleph1In N) (aleph1In N)) (aleph1In N) :=
  have hO := aleph1In_mem (M := N)
  hasInjectionIn_prod_of_bounds hO isCardinalIn_aleph1In omega_subset_aleph1In hO hO
    (hasInjectionIn_refl hO) (hasInjectionIn_refl hO)

/-- The condition `q` puts two pairs into the set with table `Y` which violate `E`. -/
private def Violates (Y E O q : ZFSet.{u}) : Prop :=
  ∃ w ∈ O, ∃ s ∈ O, ∃ u ∈ O, ∃ t ∈ O, ZFSet.pair q (ZFSet.pair w s) ∈ Y ∧
    ZFSet.pair q (ZFSet.pair u t) ∈ Y ∧ w ∈ u ∧ s ∈ u ∧
      ZFSet.pair (ZFSet.pair w s) (ZFSet.pair u t) ∉ E

/-- Some condition of the filter has no extension which forces a violation. -/
private theorem exists_base (hX : IsGenExt N N' P R H) (hE : E ∈ N) (hY : Y ∈ N)
    (hT : IsTable P R H (ZFSet.prod (aleph1In N) (aleph1In N)) F Y) (hF : Obeys E F) :
    ∃ p₀ ∈ H, ∀ q ∈ P, ZFSet.pair q p₀ ∈ R → ¬ Violates Y E (aleph1In N) q := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hO := aleph1In_mem (M := N)
  have hV : Definable1 N (Violates Y E (aleph1In N)) := by
    unfold Violates
    tvdef
  obtain ⟨p, hp, h | h⟩ := hX.meets_dense (Φ := fun q ↦ Violates Y E (aleph1In N) q ∨
    ∀ q' ∈ P, ZFSet.pair q' q ∈ R → ¬ Violates Y E (aleph1In N) q') (by tvdef [hV]) fun q hq ↦ by
      by_cases h : ∃ q' ∈ P, ZFSet.pair q' q ∈ R ∧ Violates Y E (aleph1In N) q'
      · obtain ⟨q', hq', h₁, h₂⟩ := h
        exact ⟨q', hq', h₁, .inl h₂⟩
      · push Not at h
        exact ⟨q, hq, hX.le_refl q hq, .inr h⟩
  · obtain ⟨w, hw, s, hs, u, hu, t, ht, h₁, h₂, h₃, h₄, h₅⟩ := h
    exact (h₅ (hF w s u t ((hT.mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨hw, hs⟩)).mpr ⟨p, hp, h₁⟩)
      ((hT.mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨hu, ht⟩)).mpr ⟨p, hp, h₂⟩) h₃ h₄)).elim
  · exact ⟨p, hp, h⟩

/-- Two pairs which are forced into `F` by compatible conditions satisfy the relation. -/
private theorem mem_of_base {I p₀ p q r u : ZFSet.{u}}
    (hT : IsTable P R H I F Y)
    (h₀ : ∀ q ∈ P, ZFSet.pair q p₀ ∈ R → ¬ Violates Y E (aleph1In N) q) (hp : p ∈ P) (hq : q ∈ P)
    (hr : r ∈ P) (hr₀ : ZFSet.pair r p₀ ∈ R) (hrp : ZFSet.pair r p ∈ R) (hrq : ZFSet.pair r q ∈ R)
    (hw : w ∈ aleph1In N) (hs : s ∈ aleph1In N) (hu : u ∈ aleph1In N) (ht : t ∈ aleph1In N)
    (h₁ : ZFSet.pair p (ZFSet.pair w s) ∈ Y) (h₂ : ZFSet.pair q (ZFSet.pair u t) ∈ Y)
    (hwu : w ∈ u) (hsu : s ∈ u) : ZFSet.pair (ZFSet.pair w s) (ZFSet.pair u t) ∈ E := by
  by_contra h
  exact h₀ r hr hr₀ ⟨w, hw, s, hs, u, hu, t, ht, hT.mono p hp r hr _ hrp h₁,
    hT.mono q hq r hr _ hrq h₂, hwu, hsu, h⟩

/-- The table `Y` satisfies the relation `E` at compatible conditions. -/
def Realises (P R E Y : ZFSet.{u}) : Prop :=
  ∀ p q w s u t, ZFSet.pair p (ZFSet.pair w s) ∈ Y → ZFSet.pair q (ZFSet.pair u t) ∈ Y → w ∈ u →
    s ∈ u → (∃ r ∈ P, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R) →
      ZFSet.pair (ZFSet.pair w s) (ZFSet.pair u t) ∈ E

/-- **The first half of the reflection, for an arbitrary extension.** A set which obeys `E` has a
table which satisfies `E` at compatible conditions. The kind of the forcing order is used only for
the choice of compatible conditions: for a centred piece all pairs are compatible, and for an order
with the countable chain condition see `Realises.exists_pair`. -/
theorem exists_realises (hX : IsGenExt N N' P R H) (hE : E ∈ N) (hF : F ∈ N')
    (hFs : F ⊆ ZFSet.prod (aleph1In N) (aleph1In N)) (hFE : Obeys E F) :
    ∃ Y ∈ N, Y ⊆ ZFSet.prod P (ZFSet.prod (aleph1In N) (aleph1In N)) ∧ Realises P R E Y ∧
      ∀ z ∈ F, ∃ p ∈ H, ZFSet.pair p z ∈ Y := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hO := aleph1In_mem (M := N)
  obtain ⟨Y, hY, hT⟩ := hX.exists_table_of_injection (prod_mem hO hO) hasInjectionIn_square hF
  obtain ⟨p₀, hp₀, h₀⟩ := exists_base hX hE hY hT hFE
  have hp₀N := trans hP (hX.subset p₀ hp₀)
  have hm {p z : ZFSet.{u}} := Filling.pair_mem_pairSep (a := p) (b := z) (A := P)
    (B := ZFSet.prod (aleph1In N) (aleph1In N)) (R := fun p z ↦ ZFSet.pair p p₀ ∈ R ∧
      ZFSet.pair p z ∈ Y)
  refine ⟨_, pairSep_mem (P := fun p z ↦ ZFSet.pair p p₀ ∈ R ∧ ZFSet.pair p z ∈ Y) (by tvdef) hP
    (prod_mem hO hO), Filling.pairSep_subset, fun p q w s u t h₁ h₂ hwu hsu ⟨r, hr, hrp, hrq⟩ ↦ ?_,
      fun z hz ↦ ?_⟩
  · obtain ⟨hp, hw, h₃, h₄⟩ := hm.mp h₁
    obtain ⟨hq, hu, -, h₅⟩ := hm.mp h₂
    obtain ⟨hw, hs⟩ := ZFSet.pair_mem_prod.mp hw
    obtain ⟨hu, ht⟩ := ZFSet.pair_mem_prod.mp hu
    exact mem_of_base hT h₀ hp hq hr (hX.le_trans r hr p hp p₀ (hX.subset _ hp₀) hrp h₃) hrp hrq
      hw hs hu ht h₄ h₅ hwu hsu
  · obtain ⟨p, hp, h⟩ := (hT.mem_iff z (hFs hz)).mp hz
    obtain ⟨q, hq, h₁, h₂⟩ := hX.directed p hp p₀ hp₀
    exact ⟨q, hq, hm.mpr ⟨hX.subset q hq, hFs hz, h₂, hT.mono p (hX.subset p hp) q (hX.subset q hq)
      z h₁ h⟩⟩

/-- If among the conditions `p u` with `u ∈ A` there are two compatible ones, with indices `w` and
`u` such that `w` and `f w` are less than `u`, then the corresponding members of the family satisfy
the relation. This is the form for orders in which uncountably many conditions need not contain
uncountably many which are pairwise compatible. -/
theorem Realises.exists_pair (h : Realises P R E Y) {A : Set ZFSet.{u}}
    {p f : ZFSet.{u} → ZFSet.{u}}
    (hp : ∀ u ∈ A, ZFSet.pair (p u) (ZFSet.pair u (f u)) ∈ Y)
    (hl : ∃ w ∈ A, ∃ u ∈ A, w ∈ u ∧ f w ∈ u ∧
      ∃ r ∈ P, ZFSet.pair r (p w) ∈ R ∧ ZFSet.pair r (p u) ∈ R) :
    ∃ w ∈ A, ∃ u ∈ A, w ∈ u ∧ f w ∈ u ∧
      ZFSet.pair (ZFSet.pair w (f w)) (ZFSet.pair u (f u)) ∈ E :=
  let ⟨w, hw, u, hu, h₁, h₂, h₃⟩ := hl
  ⟨w, hw, u, hu, h₁, h₂, h _ _ _ _ _ _ (hp w hw) (hp u hu) h₁ h₂ h₃⟩

/-- Reflection for a `σ`-centred extension. -/
theorem reflect_centred (hX : IsGenExt N N' P R H) (hNT : N' ⊆ T)
    (h1T : aleph1In T = aleph1In N) (hc : c ∈ N)
    (hcP : ∀ p ∈ P, ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair n p ∈ c)
    (hcc : ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ p ∈ P, ∀ q ∈ P, ZFSet.pair n p ∈ c →
      ZFSet.pair n q ∈ c → ∃ r ∈ P, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R)
    (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H) (hE : E ∈ N) (hF : F ∈ N')
    (hFs : F ⊆ ZFSet.prod (aleph1In N) (aleph1In N)) (hFE : Obeys E F) (hf : f ∈ T) (hA : A ∈ T)
    (hAs : IsStationaryIn T A) (hFA : Follows F f A) :
    ∃ F' ∈ N, F' ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ Obeys E F' ∧
      ∃ A' ∈ T, A' ⊆ A ∧ IsStationaryIn T A' ∧ Follows F' f A' := by
  have hP := hX.P_mem
  have hO := aleph1In_mem (M := N)
  have hN : N ⊆ T := fun _ h ↦ hNT (hX.subset_model h)
  obtain ⟨Y, hY, hYs, hYE, hYF⟩ := exists_realises hX hE hF hFs hFE
  obtain ⟨G, hG, hGm⟩ := hH
  have hGT := hNT hG
  have hYT := hN hY
  have hcT := hN hc
  have hOT := hN hO
  obtain ⟨n, hn, hs⟩ := hAs.press_countable hA omega_mem isCountableIn_omega
    (R := fun n u ↦ ∃ p ∈ G, ZFSet.pair n p ∈ c ∧ ∃ t ∈ aleph1In N,
      ZFSet.pair u t ∈ f ∧ ZFSet.pair p (ZFSet.pair u t) ∈ Y) (by tvdef) fun u hu ↦ by
    obtain ⟨t, h₁, h₂⟩ := hFA u hu
    obtain ⟨p, hp, h₃⟩ := hYF _ h₁
    obtain ⟨n, hn, h₄⟩ := hcP p (hX.subset p hp)
    exact ⟨n, hn, p, (hGm p).mpr hp, h₄, t, (ZFSet.pair_mem_prod.mp (hFs h₁)).2, h₂, h₃⟩
  have hnN := trans (omega_mem (M := N)) hn
  have hm {u t : ZFSet.{u}} := Filling.pair_mem_pairSep (a := u) (b := t) (A := aleph1In N)
    (B := aleph1In N) (R := fun u t ↦ ∃ p ∈ P, ZFSet.pair n p ∈ c ∧
      ZFSet.pair p (ZFSet.pair u t) ∈ Y)
  refine ⟨_, pairSep_mem (P := fun u t ↦ ∃ p ∈ P, ZFSet.pair n p ∈ c ∧
    ZFSet.pair p (ZFSet.pair u t) ∈ Y) (by tvdef) hO hO, Filling.pairSep_subset,
      fun w s u t h₁ h₂ hwu hsu ↦ ?_, _, sep_mem_of_definable (P := fun u ↦ ∃ p ∈ G,
        ZFSet.pair n p ∈ c ∧ ∃ t ∈ aleph1In N, ZFSet.pair u t ∈ f ∧
          ZFSet.pair p (ZFSet.pair u t) ∈ Y) ?_ hA, ZFSet.sep_subset, hs, fun u hu ↦ ?_⟩
  · obtain ⟨-, -, p, hp, h₃, h₄⟩ := hm.mp h₁
    obtain ⟨-, -, q, hq, h₅, h₆⟩ := hm.mp h₂
    exact hYE p q w s u t h₄ h₆ hwu hsu (hcc n hn p hp q hq h₃ h₅)
  · have hnT := hN hnN
    tvdef
  · obtain ⟨huA, p, hp, h₁, t, ht, h₂, h₃⟩ := ZFSet.mem_sep.mp hu
    exact ⟨t, hm.mpr ⟨h1T ▸ hAs.1 huA, ht, p, hX.subset p ((hGm p).mp hp), h₁, h₃⟩, h₂⟩

/-- Conditions with a definable property for pairs of countable ordinals can be chosen such that the
supports for the pairs below almost all `δ` are contained in `δ`. -/
private theorem exists_club_supports (hs : HasSupports N P R σ) (hP : P ∈ N)
    {Φ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hΦ : Definable3 N Φ) :
    ∃ C ∈ N, IsClubIn N C ∧ ∀ δ ∈ C, ∀ w ∈ δ, ∀ s ∈ δ, (∃ p ∈ P, Φ p w s) → ∃ p ∈ P, Φ p w s ∧
      ∀ η, ZFSet.pair p η ∈ σ → η ∈ δ := by
  have hO := aleph1In_mem (M := N)
  have hσ := hs.mem
  let Q (β w s : ZFSet.{u}) : Prop := (∃ p ∈ P, Φ p w s) → ∃ p ∈ P, Φ p w s ∧
    ∀ η ∈ aleph1In N, ZFSet.pair p η ∈ σ → η ∈ β
  have hQ : Definable3 N Q := by
    unfold Q
    tvdef [hΦ]
  obtain ⟨C, hC, hCc, hCm⟩ := exists_club_closed (M := N) (R := fun γ β ↦
    ∀ w ∈ γ, ∀ s ∈ γ, ∃ β' ∈ β, Q β' w s) (by tvdef [hQ]) fun γ hγ ↦ by
      have hγN := trans hO hγ
      have hcount := isCountableIn_of_mem_aleph1In hγ
      have h₁ (w : ZFSet.{u}) (hw : w ∈ γ) : ∃ β ∈ aleph1In N, ∀ s ∈ γ, ∃ β' ∈ β, Q β' w s := by
        have hwN := trans hγN hw
        obtain ⟨β, hβ, h⟩ := Forcing.exists_countable_bound hγN hcount
          (R := fun s β ↦ Q β w s) (by tvdef [hQ]) fun s hs' ↦ by
            by_cases h : ∃ p ∈ P, Φ p w s
            · obtain ⟨p, hp, hp'⟩ := h
              obtain ⟨β, hβ, hb⟩ := hs.exists_bound hp
              exact ⟨β, hβ, fun _ ↦ ⟨p, hp, hp', fun η _ hη ↦ hb η hη⟩⟩
            · exact ⟨∅, zero_mem_aleph1, fun h' ↦ (h h').elim⟩
        exact ⟨β, hβ, h⟩
      obtain ⟨β, hβ, h⟩ := Forcing.exists_countable_bound hγN hcount
        (R := fun w β ↦ ∀ s ∈ γ, ∃ β' ∈ β, Q β' w s) (by tvdef [hQ]) h₁
      refine ⟨β, hβ, fun w hw s hs' ↦ ?_⟩
      obtain ⟨β', hβ', h⟩ := h w hw
      obtain ⟨β'', hβ'', h⟩ := h s hs'
      exact ⟨β'', mem_aleph1In_trans hβ hβ'' hβ', h⟩
  refine ⟨C, hC, hCc, fun δ hδ w hw s hs' h ↦ ?_⟩
  have hδ1 := hCc.1 hδ
  obtain ⟨h0, hcl⟩ := hCm δ hδ
  obtain ⟨γ, hγ, hwγ, hsγ⟩ : ∃ γ ∈ δ, w ∈ γ ∧ s ∈ γ := by
    obtain ⟨β, hβ, hwβ, -⟩ := hcl w hw
    obtain ⟨β', hβ', hsβ', -⟩ := hcl s hs'
    rcases lt_trichotomy_aleph1 (mem_aleph1_trans hβ hδ1) (mem_aleph1_trans hβ' hδ1) with h | h | h
    · exact ⟨β', hβ', mem_aleph1In_trans (mem_aleph1_trans hβ' hδ1) hwβ h, hsβ'⟩
    · exact ⟨β', hβ', h ▸ hwβ, hsβ'⟩
    · exact ⟨β, hβ, hwβ, mem_aleph1In_trans (mem_aleph1_trans hβ hδ1) hsβ' h⟩
  obtain ⟨β, hβ, -, β', hβ', h₁⟩ := hcl γ hγ
  obtain ⟨β'', hβ'', h₂⟩ := h₁ w hwγ s hsγ
  obtain ⟨p, hp, h₃, h₄⟩ := h₂ h
  exact ⟨p, hp, h₃, fun η hη ↦ mem_aleph1In_trans hδ1 (mem_aleph1In_trans (mem_aleph1_trans
    (mem_aleph1In_trans hδ1 hβ' hβ) hδ1) (h₄ η (hs.sub p hp η hη) hη) hβ'')
      (mem_aleph1In_trans hδ1 hβ' hβ)⟩

/-- Reflection for an extension by conditions with finite supports, if the members of the family
are given by conditions with late supports. -/
theorem reflect_supports (hX : IsGenExt N N' P R H) (hs : HasSupports N P R σ)
    (hNT : N' ⊆ T) (h1T : aleph1In T = aleph1In N) (hE : E ∈ N) (hY : Y ∈ N)
    (hT : IsTable P R H (ZFSet.prod (aleph1In N) (aleph1In N)) F Y) (hFE : Obeys E F)
    (hA : A ∈ T) (hAs : IsStationaryIn T A) (hFA : ∀ u ∈ A, ∃ t ∈ aleph1In N, ZFSet.pair u t ∈ f ∧
      ∃ p ∈ P, ZFSet.pair p (ZFSet.pair u t) ∈ Y ∧ ∀ η ∈ u, ZFSet.pair p η ∉ σ) :
    ∃ F' ∈ N, F' ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ Obeys E F' ∧
      ∃ A' ∈ T, A' ⊆ A ∧ IsStationaryIn T A' ∧ Follows F' f A' := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hO := aleph1In_mem (M := N)
  have hN : N ⊆ T := fun _ h ↦ hNT (hX.subset_model h)
  have hσ := hs.mem
  obtain ⟨p₀, hp₀, h₀⟩ := exists_base hX hE hY hT hFE
  have hp₀P := hX.subset p₀ hp₀
  obtain ⟨δ₀, hδ₀, hb₀⟩ := hs.exists_bound hp₀P
  have hδ₀N := trans hO hδ₀
  let Φ (p u t : ZFSet.{u}) : Prop := ZFSet.pair p (ZFSet.pair u t) ∈ Y ∧
    ∀ η ∈ u, ZFSet.pair p η ∉ σ
  have hΦ : Definable3 N Φ := by
    unfold Φ
    tvdef
  obtain ⟨C, hC, hCc, hCm⟩ := exists_club_supports hs hP hΦ
  have hm {u t : ZFSet.{u}} := Filling.pair_mem_pairSep (a := u) (b := t) (A := aleph1In N)
    (B := aleph1In N) (R := fun u t ↦ u ∈ C ∧ δ₀ ∈ u ∧ ∃ p ∈ P, Φ p u t)
  refine ⟨_, pairSep_mem (P := fun u t ↦ u ∈ C ∧ δ₀ ∈ u ∧ ∃ p ∈ P, Φ p u t) (by tvdef [hΦ]) hO hO,
    fun z hz ↦ ?_, fun w s u t h₁ h₂ hwu hsu ↦ ?_, _, inter_mem
      (sep_mem_of_definable (P := fun u ↦ δ₀ ∈ u) ?_ hA) (hN hC), fun z hz ↦
        (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp hz).1).1, (hAs.above (h1T ▸ hδ₀)).inter_club (hN hC)
          ((isClubIn_congr h1T).mpr hCc), fun u hu ↦ ?_⟩
  · obtain ⟨u, hu, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hu, ht⟩
  · obtain ⟨hw, hs', -, hδw, hex⟩ := hm.mp h₁
    obtain ⟨hu, ht, huC, -, q, hq, hqY, hqs⟩ := hm.mp h₂
    obtain ⟨p, hp, ⟨hpY, hps⟩, hpu⟩ := hCm u huC w hwu s hsu hex
    obtain ⟨r, hr, h₃, h₄, h₅⟩ := hs.amalg p hp q hq fun η h h' ↦ hqs η (hpu η h) h'
    obtain ⟨v, hv, h₆, h₇, -⟩ := hs.amalg p₀ hp₀P r hr fun η h h' ↦ by
      have hη := mem_aleph1In_trans hw (hb₀ η h) hδw
      exact (h₅ η h').elim (hps η hη) (hqs η (mem_aleph1In_trans hu hη hwu))
    exact mem_of_base hT h₀ hp hq hv h₆ (hX.le_trans v hv r hr p hp h₇ h₃)
      (hX.le_trans v hv r hr q hq h₇ h₄) hw hs' hu ht hpY hqY hwu hsu
  · have hδT := hN hδ₀N
    tvdef
  · obtain ⟨hu, huC⟩ := ZFSet.mem_inter.mp hu
    obtain ⟨huA, hδu⟩ := ZFSet.mem_sep.mp hu
    obtain ⟨t, ht, htf, p, hp, h⟩ := hFA u huA
    exact ⟨t, hm.mpr ⟨h1T ▸ hAs.1 huA, ht, huC, hδu, p, hp, h⟩, htf⟩

end TopologyByExample.Forcing.EfimovTree
