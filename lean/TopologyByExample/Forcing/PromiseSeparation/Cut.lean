/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentNormality.Prediction
public import TopologyByExample.Forcing.PromiseSeparation.Fixed
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Separation from stable single-entry changes

Take a test set and a family of generic filters each changing exactly one entry of the test.
A name normalising the test still normalises the new test on a tail. At each old index its
value eventually stays fixed. Choose a common bound for these two assertions at each index.
For an ordinal closed under this function and a point outside the ordinal, changing the test at
that point gives a second normalisation agreeing with the first on the ordinal. Their two values
at the point give a cut.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PromiseSeparation

open TransitiveModel CoherentNormality

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {K : ZFSet.{u} → Set ZFSet.{u}} {W E A η σ : ZFSet.{u}}

private theorem exists_bounds (h : Stable P G W K) (hW : W ∈ M.carrier)
    (hσ : σ ∈ M.carrier) (hσn : IsName P.P σ) (hf : ZFSet.IsFunc W ZFSet.omega (val G σ))
    {R : ZFSet.{u} → Prop} (hr : OnTail W R) :
    ∃ f ∈ (M.extend _ h.generic).carrier, ZFSet.IsFunc W W f ∧
      ∀ b ∈ W, ∀ e ∈ W, e ∉ apply f b → R e ∧
        ∀ i ∈ ZFSet.omega, ZFSet.pair b i ∈ val G σ → ZFSet.pair b i ∈ val (K e) σ := by
  let V := (M.extend _ h.generic).carrier
  have hMV : M.carrier ⊆ V := subset_genericExtension _ h.generic.one_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hWV := hMV hW
  have ho : W.IsOrdinal := h.height ▸ isOrdinal_aleph1In
  obtain ⟨f, hfV, hv⟩ := h.table.values hWV (hMV hσ)
  obtain ⟨d, hd, hd'⟩ := hr
  have hdV := trans hWV hd
  have hval : val G σ ∈ V := ⟨σ, hσ, hσn, rfl⟩
  have hb : ∀ b ∈ W, OnTail W fun e ↦ e ∉ d ∧ ZFSet.pair b (apply (val G σ) b) ∈ apply f e := by
    intro b hb
    have hfix : OnTail W fun e ↦ ZFSet.pair b (apply (val G σ) b) ∈ val (K e) σ :=
      h.truth (PureDelta0.pair_mem 1 2 0) (names := [σ]) (consts := [b, apply (val G σ) b])
        (by simpa using (show σ ∈ M.carrier ∧ IsName P.P σ from ⟨hσ, hσn⟩))
        (by
          simp only [List.mem_cons, List.not_mem_nil, or_false]
          rintro _ (rfl | rfl)
          exacts [trans hW hb, trans hw (apply_mem_codomain hf hb)])
        (pair_apply_mem_of_isFunc hf hb)
    have hne : OnTail W fun e ↦ e ∉ d := ⟨d, hd, fun _ _ h ↦ h⟩
    exact (hne.and hfix ho).mono fun e he h ↦ ⟨h.1, (hv e he).symm ▸ h.2⟩
  obtain ⟨g, hg, hgf, hm⟩ := OnTail.bounds hWV hWV
    (R := fun b e ↦ e ∉ d ∧ ZFSet.pair b (apply (val G σ) b) ∈ apply f e) (by zfdef) hb
  refine ⟨g, hg, hgf, fun b hb e he hn ↦ ?_⟩
  obtain ⟨hed, hm⟩ := hm b hb e he hn
  rw [hv e he] at hm
  exact ⟨hd' _ he hed, fun i _ hi ↦ apply_eq_of_mem (isFunction_of_isFunc hf) hi ▸ hm⟩

/-- A test whose truth values can be changed one at a time by a stable family separates every
monotone relation whose relevant entries are unchanged. -/
theorem Stable.hasTestSet (h : Stable P G W K) (hW : W ∈ M.carrier) (hA : A ∈ M.carrier)
    (hAn : IsName P.P A) (ha : val G A ⊆ W)
    (hchange : ∀ e ∈ W, (e ∈ val (K e) A ↔ e ∉ val G A) ∧
      ∀ b ∈ W, b ≠ e → (b ∈ val G A ↔ b ∈ val (K e) A))
    (hη : η ∈ M.carrier) (hηn : IsName P.P η) (hfix : ∀ e ∈ W, val (K e) η = val G η)
    (hsub : val G η ⊆ E)
    (hcov : ∀ b ∈ W, ∀ i ∈ ZFSet.omega, ∀ g ∈ W, ∀ j ∈ ZFSet.omega,
      Rel₄ E b i g j → Rel₄ (val G η) b i g j) (hm : Monotone₄ W ZFSet.omega E) :
    HasTestSet (M.extend _ h.generic).carrier W ZFSet.omega E := by
  refine ⟨val G A, ⟨A, hA, hAn, rfl⟩, ha, fun p hp hf hn ↦ ?_⟩
  obtain ⟨σ, hσ, hσn, rfl⟩ := hp
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hn' : Normalises W ZFSet.omega (val G η) (val G A) (val G σ) := by
    intro a ha b hb hb' i hi j hj hai hbj
    obtain ⟨h1, h2⟩ := hn a ha b hb hb' i hi j hj hai hbj
    exact ⟨fun h ↦ h1 (hsub h), fun h ↦ h2 (hsub h)⟩
  have hr : OnTail W fun e ↦ ZFSet.IsFunc W ZFSet.omega (val (K e) σ) ∧
      Normalises W ZFSet.omega (val (K e) η) (val (K e) A) (val (K e) σ) :=
    h.truth ((PureDelta0.isFunc 3 4 0).and (normalises_def 3 4 1 2 0))
      (names := [σ, η, A]) (consts := [W, ZFSet.omega])
      (by
        simp only [List.mem_cons, List.not_mem_nil, or_false]
        rintro _ (rfl | rfl | rfl)
        exacts [⟨hσ, hσn⟩, ⟨hη, hηn⟩, ⟨hA, hAn⟩])
      (by
        simp only [List.mem_cons, List.not_mem_nil, or_false]
        rintro _ (rfl | rfl)
        exacts [hW, hw]) ⟨hf, hn'⟩
  obtain ⟨f, hfV, hfn, hbounds⟩ := exists_bounds h hW hσ hσn hf hr
  refine ⟨f, hfV, hfn, fun d hd hc g hg hgd ↦ ?_⟩
  have ho : W.IsOrdinal := h.height ▸ isOrdinal_aleph1In
  have hdW := ho.isTransitive d hd
  have he (b) (hb : b ∈ d) : g ∉ apply f b := fun h ↦ hgd
    ((ho.mem hd).isTransitive _ (hc b hb _ (apply_mem_codomain hfn (hdW hb))
      (pair_apply_mem_of_isFunc hfn (hdW hb))) h)
  by_cases hne : ∃ b, b ∈ d
  · obtain ⟨b, hb⟩ := hne
    obtain ⟨hq, hq'⟩ := (hbounds _ (hdW hb) _ hg (he _ hb)).1
    rw [hfix _ hg] at hq'
    refine hn.cut_of_opposite hq' hm hdW hg hf hq
      (fun b hb ↦ (hbounds _ (hdW hb) _ hg (he _ hb)).2)
      (fun b hb i hi ↦ hcov b (hdW hb) i hi g hg)
      (fun b hb ↦ (hchange g hg).2 b (hdW hb) (fun h ↦ hgd (h ▸ hb))) ?_
    exact fun h ↦ iff_not_self ((h.trans (hchange g hg).1))
  · exact ⟨_, ZFSet.omega_zero, fun b hb ↦ (hne ⟨b, hb⟩).elim⟩

end TopologyByExample.Forcing.PromiseSeparation
