/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The `Δ`-system lemma

Let a function of a transitive model `M` assign a finite set to each member of an uncountable set.
Then there is an uncountable subset such that any two values of the function on it have the same
intersection (`exists_uncountable_delta_subset`). In particular every uncountable family of finite
sets has an uncountable subfamily in which any two members have the same intersection
(`delta_system_lemma`).

The proof is by induction on the number of elements of the finite sets outside a common part `r`.
Take a maximal set of indices such that any two of the finite sets meet only in `r`. If it is
countable, then some `x ∉ r` belongs to uncountably many of the finite sets, by the pigeonhole
principle (`pigeonhole_uncountable_to_countable`), and `x` is added to `r`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A C F U W f r : ZFSet.{u}}

/-- Pigeonhole principle for a definable relation: if every member of an uncountable set `W` is
related to a member of a countable set `C`, then uncountably many of them are related to the same
member of `C`. -/
theorem exists_uncountable_fibre {R : ZFSet.{u} → ZFSet.{u} → Prop} (hW : W ∈ M) (hC : C ∈ M)
    (hWc : ¬ IsCountableIn M W) (hCc : IsCountableIn M C) (hR : Definable2 M R)
    (h : ∀ γ ∈ W, ∃ c ∈ C, R c γ) : ∃ c ∈ C, ¬ IsCountableIn M (ZFSet.sep (R c) W) := by
  by_contra! hno
  exact hWc (hasInjectionIn_of_cover omega_mem isCardinalIn_omega subset_rfl hW hC hCc hR h hno)

/-- Pigeonhole principle in `M`: if `f : W → C` maps an uncountable set `W ∈ M` into a countable
set `C ∈ M`, then some fiber `{ γ ∈ W | (γ, c) ∈ f }` is uncountable in `M`. -/
theorem pigeonhole_uncountable_to_countable (hWM : W ∈ M) (hCM : C ∈ M) (hfM : f ∈ M)
    (hWUnc : ¬ IsCountableIn M W) (hCCnt : IsCountableIn M C) (hfFunc : ZFSet.IsFunc W C f) :
    ∃ c ∈ C, ¬ IsCountableIn M (ZFSet.sep (fun γ => ZFSet.pair γ c ∈ f) W) :=
  exists_uncountable_fibre hWM hCM hWUnc hCCnt (by zfdef) fun γ hγ ↦ by
    obtain ⟨c, hc, -⟩ := hfFunc.2 γ hγ
    exact ⟨c, (ZFSet.pair_mem_prod.mp (hfFunc.1 hc)).2, hc⟩

/-- The induction for the `Δ`-system lemma, on the size `k` of the sets `F γ \ r`. -/
private theorem exists_delta_of_size (hF : F ∈ M) (hFf : IsFunction F) (k : ℕ) :
    ∀ {W r : ZFSet.{u}}, W ∈ M → r ∈ M → ¬ IsCountableIn M W →
      (∀ γ ∈ W, r ⊆ apply F γ ∧ HasBijectionIn M (zfNat k) (apply F γ \ r)) →
    ∃ W' ∈ M, W' ⊆ W ∧ ¬ IsCountableIn M W' ∧ ∃ r' ∈ M, (∀ γ ∈ W', r' ⊆ apply F γ) ∧
      ∀ γ₁ ∈ W', ∀ γ₂ ∈ W', γ₁ ≠ γ₂ → apply F γ₁ ∩ apply F γ₂ = r' := by
  induction k with
  | zero =>
    intro W r hW hr hWc h
    refine ⟨W, hW, subset_rfl, hWc, r, hr, fun γ hγ ↦ (h γ hγ).1, fun γ₁ h₁ γ₂ h₂ _ ↦ ?_⟩
    have he {γ : ZFSet.{u}} (hγ : γ ∈ W) : apply F γ ⊆ r := fun x hx ↦ by
      by_contra hxr
      obtain ⟨g, -, -, hg⟩ := (h γ hγ).2
      obtain ⟨n, hn, -⟩ := hg.2 x (ZFSet.mem_sdiff.mpr ⟨hx, hxr⟩)
      exact ZFSet.notMem_empty n hn
    exact ZFSet.ext fun x ↦ ZFSet.mem_inter.trans
      ⟨fun hx ↦ he h₁ hx.1, fun hx ↦ ⟨(h _ h₁).1 hx, (h _ h₂).1 hx⟩⟩
  | succ k ih =>
    intro W r hW hr hWc h
    have hFγ {γ : ZFSet.{u}} (hγ : γ ∈ W) : apply F γ ∈ M := apply_mem hF (trans hW hγ)
    -- a maximal set of indices such that any two of the finite sets meet only in `r`
    obtain ⟨D, hD, -, hDW, hDr, hmax⟩ := exists_maximal_pairwise hW (empty_mem M)
      (R := fun γ δ ↦ ∀ x ∈ apply F γ, x ∈ apply F δ → x ∈ r) (by zfdef)
      (fun γ δ h x hx hx' ↦ h x hx' hx) (ZFSet.empty_subset _)
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    by_cases hDc : IsCountableIn M D
    · -- some point outside `r` belongs to uncountably many of the finite sets
      have hU : ZFSet.sep (fun x ↦ x ∉ r ∧ ∃ δ ∈ D, x ∈ apply F δ) (ZFSet.sUnion (ran F)) ∈ M :=
        sep_mem_of_definable (by zfdef) (sUnion_mem (ran_mem hF))
      have hUm {x δ : ZFSet.{u}} (hδ : δ ∈ D) (hx : x ∈ apply F δ) (hxr : x ∉ r) :
          x ∈ ZFSet.sep (fun x ↦ x ∉ r ∧ ∃ δ ∈ D, x ∈ apply F δ) (ZFSet.sUnion (ran F)) := by
        have hd : δ ∈ dom F := by
          by_contra hd
          exact ZFSet.notMem_empty x (apply_eq_empty_of_notMem_dom hd ▸ hx)
        exact ZFSet.mem_sep.mpr ⟨ZFSet.mem_sUnion.mpr
          ⟨_, mem_ran.mpr ⟨δ, pair_apply_mem hFf hd⟩, hx⟩, hxr, δ, hδ, hx⟩
      have hUc := hasInjectionIn_of_cover (R := fun δ x ↦ x ∈ apply F δ) omega_mem
        isCardinalIn_omega subset_rfl hU hD hDc (by zfdef)
        (fun x hx ↦ (ZFSet.mem_sep.mp hx).2.2) fun δ hδ ↦ by
          -- a finite set has countably many members in `U`
          have hd := sdiff_mem (hFγ (hDW hδ)) hr
          have hs : ZFSet.sep (fun x ↦ x ∈ apply F δ) (ZFSet.sep (fun x ↦ x ∉ r ∧
              ∃ δ ∈ D, x ∈ apply F δ) (ZFSet.sUnion (ran F))) ∈ M :=
            have hδM := trans hD hδ
            sep_mem_of_definable (by zfdef) hU
          exact isCountableIn_of_subset hs hd (fun x hx ↦ ZFSet.mem_sdiff.mpr
            ⟨(ZFSet.mem_sep.mp hx).2, (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hx).1).2.1⟩)
            (isCountableIn_of_isFiniteIn hd ⟨k + 1, (h δ (hDW hδ)).2⟩)
      obtain ⟨x, hxU, hx⟩ := exists_uncountable_fibre (R := fun x γ ↦ x ∈ apply F γ) hW hU hWc
        hUc (by zfdef) fun γ hγ ↦ by
          rcases hmax γ hγ with hγD | ⟨δ, hδ, hne⟩
          · obtain ⟨g, -, hg, -⟩ := (h γ hγ).2
            obtain ⟨hx, hxr⟩ := ZFSet.mem_sdiff.mp
              (apply_mem_codomain hg.1 (zfNat_mem_iff.mpr k.succ_pos))
            exact ⟨_, hUm hγD hx hxr, hx⟩
          · push Not at hne
            obtain ⟨x, hx, hxδ, hxr⟩ := hne
            exact ⟨x, hUm hδ hxδ hxr, hx⟩
      obtain ⟨-, hxr, -⟩ := ZFSet.mem_sep.mp hxU
      have hW₁ : ZFSet.sep (fun γ ↦ x ∈ apply F γ) W ∈ M :=
        have hxM := trans hU hxU
        sep_mem_of_definable (by zfdef) hW
      obtain ⟨W', hW', hsub, hW'c, r', hr', h1, h2⟩ := ih hW₁ (insert_mem (trans hU hxU) hr) hx
        fun γ hγ ↦ by
          obtain ⟨hγ, hxγ⟩ := ZFSet.mem_sep.mp hγ
          refine ⟨fun z hz ↦ ?_, ?_⟩
          · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
            exacts [hxγ, (h γ hγ).1 hz]
          · have he : apply F γ \ insert x r = (apply F γ \ r) \ {x} := ZFSet.ext fun z ↦ by
              simp only [ZFSet.mem_sdiff, ZFSet.mem_insert_iff, ZFSet.mem_singleton]
              tauto
            exact he ▸ hasBijectionIn_sdiff_singleton (sdiff_mem (hFγ hγ) hr)
              (ZFSet.mem_sdiff.mpr ⟨hxγ, hxr⟩) (h γ hγ).2
      exact ⟨W', hW', fun γ hγ ↦ (ZFSet.mem_sep.mp (hsub hγ)).1, hW'c, r', hr', h1, h2⟩
    · refine ⟨D, hD, hDW, hDc, r, hr, fun γ hγ ↦ (h γ (hDW hγ)).1, fun γ₁ h₁ γ₂ h₂ hne ↦ ?_⟩
      exact ZFSet.ext fun x ↦ ZFSet.mem_inter.trans ⟨fun hx ↦ hDr _ h₁ _ h₂ hne x hx.1 hx.2,
        fun hx ↦ ⟨(h _ (hDW h₁)).1 hx, (h _ (hDW h₂)).1 hx⟩⟩

/-- **The `Δ`-system lemma for indexed families**: given an uncountable `W ∈ M` and a function
`F : W → Fin(U)` in `M`, there exist an uncountable `W' ⊆ W` (`W' ∈ M`) and a finite root `R ∈ M`
such that `apply F γ₁ ∩ apply F γ₂ = R` for all distinct `γ₁, γ₂ ∈ W'`. -/
theorem exists_uncountable_delta_subset
    (hWM : W ∈ M) (hUM : U ∈ M) (hFM : F ∈ M) (hWUnc : ¬ IsCountableIn M W)
    (hFFunc : ZFSet.IsFunc W (finSubsetsIn M U) F) :
    ∃ W' ∈ M, W' ⊆ W ∧ ¬ IsCountableIn M W' ∧
      ∃ R ∈ M, IsFiniteIn M R ∧ R ⊆ U ∧
        ∀ γ₁ ∈ W', ∀ γ₂ ∈ W', γ₁ ≠ γ₂ → apply F γ₁ ∩ apply F γ₂ = R := by
  have hF {γ : ZFSet.{u}} (hγ : γ ∈ W) := (mem_finSubsetsIn hUM).mp (apply_mem_codomain hFFunc hγ)
  have h0 (a : ZFSet.{u}) : a \ ∅ = a := ZFSet.ext fun x ↦ by simp
  -- uncountably many of the sets have the same size
  obtain ⟨n, hn, hWn⟩ := exists_uncountable_fibre (R := fun n γ ↦ HasBijectionIn M n (apply F γ))
    hWM omega_mem hWUnc (hasInjectionIn_refl omega_mem)
    (by have := definable_hasBijectionIn (V := M); zfdef [this]) fun γ hγ ↦ by
      obtain ⟨n, hn⟩ := (hF hγ).2.2
      exact ⟨_, zfNat_mem_omega n, hn⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  have hWk : ZFSet.sep (fun γ ↦ HasBijectionIn M (zfNat k) (apply F γ)) W ∈ M :=
    have hkM := trans omega_mem hn
    sep_mem_of_definable (by have := definable_hasBijectionIn (V := M); zfdef [this]) hWM
  obtain ⟨W', hW', hsub, hW'c, r, hr, h1, h2⟩ := exists_delta_of_size hFM
    (isFunction_of_isFunc hFFunc) k hWk (empty_mem M) hWn fun γ hγ ↦
      ⟨ZFSet.empty_subset _, (h0 _).symm ▸ (ZFSet.mem_sep.mp hγ).2⟩
  have hsub' : W' ⊆ W := fun γ hγ ↦ (ZFSet.mem_sep.mp (hsub hγ)).1
  obtain ⟨γ, hγ⟩ := (ZFSet.eq_empty_or_nonempty W').resolve_left fun h ↦
    hW'c (h ▸ isCountableIn_of_isFiniteIn (empty_mem M) isFiniteIn_empty)
  have hγF := hF (hsub' hγ)
  exact ⟨W', hW', hsub', hW'c, r, hr, isFiniteIn_of_subset hr hγF.1 (h1 γ hγ) hγF.2.2,
    fun x hx ↦ hγF.2.1 (h1 γ hγ hx), h2⟩

/-- **The `Δ`-System Lemma inside `TransitiveModel M`**: every uncountable family `A ∈ M`
of finite sets contains an uncountable `Δ`-system `B ⊆ A` (`B ∈ M`) with root `r ∈ M`. -/
theorem delta_system_lemma (hAM : A ∈ M) (hUnc : ¬ IsCountableIn M A)
    (hFin : ∀ s ∈ A, IsFiniteIn M s) :
    ∃ B ∈ M, B ⊆ A ∧ ¬ IsCountableIn M B ∧
      ∃ r ∈ M, ∀ x ∈ B, ∀ y ∈ B, x ≠ y → x ∩ y = r := by
  have hU := sUnion_mem hAM
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hAM (finSubsetsIn_mem hU)
    (P := fun s t ↦ t = s) (by zfdef) fun s hs ↦ ⟨s, (mem_finSubsetsIn hU).mpr
      ⟨trans hAM hs, fun _ h ↦ ZFSet.mem_sUnion.mpr ⟨s, hs, h⟩, hFin s hs⟩, rfl⟩
  obtain ⟨B, hB, hBA, hBc, r, hr, -, -, h⟩ :=
    exists_uncountable_delta_subset hAM hU hF hUnc hFf
  refine ⟨B, hB, hBA, hBc, r, hr, fun x hx y hy hne ↦ ?_⟩
  have h := h x hx y hy hne
  rwa [hFs x (hBA hx), hFs y (hBA hy)] at h

end TopologyByExample.Forcing
