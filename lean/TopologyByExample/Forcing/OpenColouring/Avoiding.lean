/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OpenColouring.BadSlices
import TopologyByExample.Forcing.Cardinals.DefinableInjection
import TopologyByExample.Forcing.OpenColouring.Covers

/-!
# A sequence of reals avoiding bad slices

Suppose that `X` is not `σ`-homogeneous for an open colouring. There is an injective sequence of
points of `X` of length `ω₁` such that each point lies in no bad slice given by the earlier points
and the earlier members of a list of countable sets of finite sequences
(`oca_build_y_seq`): at each stage there are only countably many such slices, so they do not cover
`X`. Under `CH` all countable sets of finite sequences can be listed (`oca_ch_enum_cntFinSeqs`).

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) and Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Under `CH`, the countable sets of finite sequences of points of a set of size at most `ℵ₁` are
listed by `ω₁`. -/
theorem oca_ch_enum_cntFinSeqs {X : ZFSet.{u}} (hCH : CHIn M) (hX : X ∈ M)
    (hXi : HasInjectionIn M X (aleph1In M)) :
    ∃ e ∈ M, ZFSet.IsFunc (aleph1In M) (cntSubsetsIn M (finSeqs X)) e ∧
      ∀ W ∈ cntSubsetsIn M (finSeqs X), ∃ δ ∈ aleph1In M, apply e δ = W := by
  have h1 := aleph1In_mem (M := M)
  have hF := finSeqs_mem_of_mem hX
  have hF1 := finSeqs_mem_of_mem h1
  have hFi : HasInjectionIn M (finSeqs X) (aleph1In M) :=
    hasInjectionIn_trans hF hF1 h1 (hasInjectionIn_finSeqs_map hX h1 hXi)
      (hasInjectionIn_finSeqs_card h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1) hF1)
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn (cntSubsetsIn_mem hF) h1
    ((mem_cntSubsetsIn hF).mpr ⟨empty_mem M, ZFSet.empty_subset _, isCountableIn_empty⟩)
    (oca_ch_cntSubsets_inj hCH hF hFi)
  exact ⟨e, he, hef, fun W hW ↦ let ⟨δ, hδ, h⟩ := hes W hW
    ⟨δ, hδ, apply_eq_of_mem (isFunction_of_isFunc hef) h⟩⟩

/-- At each stage some point avoids the earlier points and the bad slices given by them. -/
private theorem exists_avoiding {X B e α r : ZFSet.{u}} (hX : X ∈ M) (hB : B ∈ M) (he : e ∈ M)
    (hef : IsFunction e) (hnot : ¬ OCASigmaK1HomIn M X B) (hα : α ∈ aleph1In M) (hr : r ∈ M)
    (hrf : ZFSet.IsFunc α X r) :
    ∃ x ∈ X, x ∉ ran r ∧ ∀ δ ∈ α, ∀ W ∈ ran e, ZFSet.pair δ W ∈ e → ∀ n ∈ ZFSet.omega.{u},
      ∀ k ∈ n, ∀ z ∈ finSeqs X, ZFSet.IsFunc k (ran r) z →
        ∀ V ∈ finSeqs (finSeqs ZFSet.omega.{u}), ZFSet.IsFunc n (finSeqs ZFSet.omega) V →
          ¬ ocaBadSlicePred X B W n k z V x := by
  have hω := omega_mem (M := M)
  have hS := finSeqs_mem_of_mem hω
  have hSS := finSeqs_mem_of_mem hS
  have hR := ran_mem hr
  have hαM := trans aleph1In_mem hα
  have hαc := isCountableIn_of_mem_aleph1In hα
  have hRc : IsCountableIn M (ran r) := isCountableIn_of_hasInjectionIn hR hαM
    (hasInjectionIn_ran_of_func hαM hr hrf) hαc
  have hRX : ran r ⊆ X := fun y hy ↦
    let ⟨_, h⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hrf.1 h)).2
  have hRS := finSeqs_mem_of_mem hR
  have hP := powersetIn_mem hX
  by_contra! hno
  -- the slices, each with the tuple of its data
  let Bad (F q : ZFSet.{u}) : Prop := ∃ δ ∈ α, ∃ W ∈ ran e, ZFSet.pair δ W ∈ e ∧
    ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ n, ∃ z ∈ finSeqs (ran r),
      ∃ V ∈ finSeqs (finSeqs ZFSet.omega.{u}),
        q = ZFSet.pair (ZFSet.pair δ (ZFSet.pair n k)) (ZFSet.pair z V) ∧
          ∀ x ∈ X, x ∈ F ↔ ocaBadSlicePred X B W n k z V x
  have hBad : Definable2 M Bad := by
    unfold Bad
    zfdef [definable_ocaBadSlicePred hX hB (.var _) (.var _) (.var _) (.var _) (.var _) (.var _)]
  let Q := ZFSet.prod (ZFSet.prod α (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
    (ZFSet.prod (finSeqs (ran r)) (finSeqs (finSeqs ZFSet.omega.{u})))
  have hωω := prod_mem hω hω
  have hQ : Q ∈ M := prod_mem (prod_mem hαM hωω) (prod_mem hRS hSS)
  have hQc : IsCountableIn M Q := isCountableIn_prod (prod_mem hαM hωω) (prod_mem hRS hSS)
    (isCountableIn_prod hαM hωω hαc (isCountableIn_prod hω hω isCountableIn_omega
      isCountableIn_omega)) (isCountableIn_prod hRS hSS
        (hasInjectionIn_trans hRS hS hω (hasInjectionIn_finSeqs_map hR hω hRc)
          isCountableIn_finSeqs_omega)
        (hasInjectionIn_trans hSS hS hω (hasInjectionIn_finSeqs_map hS hω
          isCountableIn_finSeqs_omega) isCountableIn_finSeqs_omega))
  let D := ZFSet.sep (fun F ↦ ∃ q ∈ Q, Bad F q) (powersetIn M X)
  have hD : D ∈ M := sep_mem_of_definable (by zfdef [hBad]) hP
  have hDc : IsCountableIn M D := by
    refine SouslinPair.countable_of_relation hD hQ hQc hBad (fun F hF ↦ (ZFSet.mem_sep.mp hF).2) ?_
    rintro F hF F' hF' q - ⟨δ, -, W, -, hW, n, -, k, -, z, -, V, -, rfl, h⟩
      ⟨δ', -, W', -, hW', n', -, k', -, z', -, V', -, hq, h'⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp hq
    obtain ⟨rfl, h₃⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₃
    obtain rfl := hef.2 _ _ _ hW hW'
    have hsub {F x : ZFSet.{u}} (hF : F ∈ D) (hx : x ∈ F) : x ∈ X :=
      ((mem_powersetIn hX).mp (ZFSet.mem_sep.mp hF).1).2 hx
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (h' x (hsub hF hx)).mpr ((h x (hsub hF hx)).mp hx),
      fun hx ↦ (h x (hsub hF' hx)).mpr ((h' x (hsub hF' hx)).mp hx)⟩
  obtain ⟨hD₁, hD₁c⟩ := isCountableIn_singletons hR hX hRc
  refine hnot (oca_sigmaK1HomIn_of_countable_cover hX (union_mem hD₁ hD)
    (isCountableIn_union hD₁ hD hD₁c hDc) (fun x hx ↦ ?_) fun F hF x hx y hy hne ↦ ?_)
  · by_cases hxr : x ∈ ran r
    · exact ⟨{x}, ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr ⟨(mem_powersetIn hX).mpr
        ⟨singleton_mem (trans hX hx), fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hx⟩, x, hxr, rfl⟩)),
        ZFSet.mem_singleton.mpr rfl⟩
    obtain ⟨δ, hδ, W, hW, hδW, n, hn, k, hk, z, hz, hzf, V, hV, -, hbad⟩ := hno x hx hxr
    have hkω := isOrdinal_omega.isTransitive _ hn hk
    have hzr := mem_finSeqs.mpr ⟨k, hkω, hzf⟩
    have hWM := trans (ran_mem he) hW
    have hnM := trans hω hn
    have hkM := trans hω hkω
    have hzM := trans hRS hzr
    have hVM := trans hSS hV
    have hE : ZFSet.sep (ocaBadSlicePred X B W n k z V) X ∈ M :=
      sep_mem_of_definable (definable_ocaBadSlicePred hX hB (.const hWM) (.const hnM) (.const hkM)
        (.const hzM) (.const hVM) (.var 0)) hX
    exact ⟨_, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨(mem_powersetIn hX).mpr
      ⟨hE, ZFSet.sep_subset⟩, _, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hδ,
        ZFSet.pair_mem_prod.mpr ⟨hn, hkω⟩⟩, ZFSet.pair_mem_prod.mpr ⟨hzr, hV⟩⟩,
      δ, hδ, W, hW, hδW, n, hn, k, hk, z, hzr, V, hV, rfl, fun x hx ↦
        ZFSet.mem_sep.trans (and_iff_right hx)⟩)), ZFSet.mem_sep.mpr ⟨hx, hbad⟩⟩
  · rcases ZFSet.mem_union.mp hF with hF | hF
    · obtain ⟨-, z, -, rfl⟩ := ZFSet.mem_sep.mp hF
      exact (hne ((ZFSet.mem_singleton.mp hx).trans (ZFSet.mem_singleton.mp hy).symm)).elim
    · obtain ⟨hFX, q, -, δ, -, W, -, -, n, -, k, -, z, -, V, -, -, h⟩ := ZFSet.mem_sep.mp hF
      have hsub := ((mem_powersetIn hX).mp hFX).2
      exact ((h x (hsub hx)).mp hx).not_openPair ((h y (hsub hy)).mp hy)

/-- **An avoiding sequence.** There is an injective sequence of points of `X` of length `ω₁`, each
of which avoids the bad slices given by the earlier points and the earlier members of a list. -/
theorem oca_build_y_seq {X B eW : ZFSet.{u}} (hXM : X ∈ M) (hBM : B ∈ M)
    (heWM : eW ∈ M) (heWFunc : ZFSet.IsFunc (aleph1In M) (cntSubsetsIn M (finSeqs X)) eW)
    (hNotSig : ¬ OCASigmaK1HomIn M X B) :
    ∃ y ∈ M, IsInjection (aleph1In M) X y ∧
      ∀ α ∈ aleph1In M, ∀ δ ∈ α, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ n,
        ∀ z ∈ finSeqs (ran (restrict y α)), ZFSet.IsFunc k (ran (restrict y α)) z →
        ∀ V ∈ finSeqs (finSeqs ZFSet.omega.{u}), ZFSet.IsFunc n (finSeqs ZFSet.omega.{u}) V →
          ¬ ocaBadSlicePred X B (apply eW δ) n k z V (apply y α) := by
  have h1 := aleph1In_mem (M := M)
  have hω := omega_mem (M := M)
  have hS := finSeqs_mem_of_mem hω
  have hSS := finSeqs_mem_of_mem hS
  have hXS := finSeqs_mem_of_mem hXM
  have hei := isFunction_of_isFunc heWFunc
  obtain ⟨x₀, hx₀⟩ : ∃ x₀, x₀ ∈ X := by
    by_contra! h
    exact hNotSig (oca_sigmaK1HomIn_of_isCountableIn hXM ((ZFSet.eq_empty X).mpr h ▸
      isCountableIn_empty))
  obtain ⟨y, hy, hya⟩ := exists_ord_seq_of_step h1 isOrdinal_aleph1In hXM hx₀
    (Step := fun α r x ↦ x ∉ ran r ∧ ∀ δ ∈ α, ∀ W ∈ ran eW, ZFSet.pair δ W ∈ eW →
      ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ n, ∀ z ∈ finSeqs X, ZFSet.IsFunc k (ran r) z →
        ∀ V ∈ finSeqs (finSeqs ZFSet.omega.{u}), ZFSet.IsFunc n (finSeqs ZFSet.omega) V →
          ¬ ocaBadSlicePred X B W n k z V x)
    (by
      zfdef [definable_ocaBadSlicePred hXM hBM (.var _) (.var _) (.var _) (.var _) (.var _)
        (.var _)])
    fun α hα r hr hrf _ ↦ exists_avoiding hXM hBM heWM hei hNotSig hα hr hrf
  obtain ⟨hyM, hyf⟩ := (mem_funsIn h1 hXM).mp hy
  have hyi := isFunction_of_isFunc hyf
  have hrX (α : ZFSet.{u}) : ran (restrict y α) ⊆ X := fun x hx ↦
    let ⟨_, h⟩ := mem_ran.mp hx
    (ZFSet.pair_mem_prod.mp (hyf.1 (pair_mem_restrict.mp h).1)).2
  have hinj {α β x : ZFSet.{u}} (hα : α ∈ aleph1In M) (hβ : β ∈ α) (h : ZFSet.pair α x ∈ y)
      (h' : ZFSet.pair β x ∈ y) : False :=
    (hya α hα).1 (mem_ran.mpr ⟨β, pair_mem_restrict.mpr
      ⟨(apply_eq_of_mem hyi h).symm ▸ h', hβ⟩⟩)
  refine ⟨y, hyM, ⟨hyf, fun α hα β hβ x _ h h' ↦ ?_⟩, fun α hα δ hδ n hn k hk z _ hzf V hV hVf ↦
    ?_⟩
  · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα)
      (isOrdinal_aleph1In.mem hβ) with h₁ | h₁ | h₁
    exacts [(hinj hβ h₁ h' h).elim, h₁, (hinj hα h₁ h h').elim]
  · have hδe : ZFSet.pair δ (apply eW δ) ∈ eW := pair_apply_mem hei
      ((dom_eq_of_isFunc heWFunc).symm ▸ isOrdinal_aleph1In.isTransitive _ hα hδ)
    exact (hya α hα).2 δ hδ _ (mem_ran.mpr ⟨δ, hδe⟩) hδe n hn k hk z (mem_finSeqs.mpr
      ⟨k, isOrdinal_omega.isTransitive _ hn hk, fun p hp ↦ by
        obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hzf.1 hp)
        exact ZFSet.pair_mem_prod.mpr ⟨hi, hrX α hx⟩, hzf.2⟩) hzf V hV hVf

end TopologyByExample.Forcing
