/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.CCC
public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.Preservation.PowerSetNames
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Extension.Decisions
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Cohen forcing preserves club guessing

Adding any number of Cohen reals preserves the principle `♣*`, with the same ladder system. For an
uncountable set `A` of the extension choose `ω₁` conditions which put larger and larger ordinals
into `A`. By the `Δ`-system lemma we may assume that these conditions agree on their common domain
and that the rest of the domains is pairwise disjoint. On a club the ladders contain infinitely many
of the chosen ordinals, and a finite condition is compatible with all but finitely many of the
conditions which belong to them.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Let `ρ` be a sequence of Cohen conditions such that the domains of `ρ γ` for `γ ∈ W` form a
`Δ`-system with root `r`, let `a` be a function on `W`, and let `X` be a subset of a limit ordinal
`α` which contains arbitrarily large `a γ`. Then a condition `t` which extends the restrictions of
all `ρ γ` to `r` is compatible with some `ρ γ` for which `a γ` belongs to `X` and is larger than a
given `β ∈ α`. -/
private theorem exists_compat_of_delta_system {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ ρ a W r α β t : ZFSet.{u}} {X : Set ZFSet.{u}} (hκM : κ ∈ M)
    (hρ : ∀ γ ∈ W, apply ρ γ ∈ (cohenPoset M κ hκM).P) (ht : t ∈ (cohenPoset M κ hκM).P)
    (hr : ∀ γ ∈ W, ∀ δ ∈ W, γ ≠ δ → dom (apply ρ γ) ∩ dom (apply ρ δ) = r)
    (hag : ∀ γ ∈ W, restrict (apply ρ γ) r ⊆ t) (hα : IsLimitOrdinal α) (hβ : β ∈ α)
    (hX : ∀ ξ ∈ X, ξ ∈ α) (hc : ∀ δ ∈ α, ∃ γ ∈ W, δ ∈ apply a γ ∧ apply a γ ∈ X) :
    ∃ γ ∈ W, β ∈ apply a γ ∧ apply a γ ∈ X ∧ (cohenPoset M κ hκM).Compat t (apply ρ γ) := by
  by_contra! hno
  obtain ⟨-, -, htf, htd⟩ := (mem_cohenPoset_P hκM).mp ht
  -- otherwise only finitely many `a γ` in `X` are larger than `β`
  have hfin : {ξ | ∃ γ ∈ W, ξ = apply a γ ∧ β ∈ ξ ∧ ξ ∈ X}.Finite := by
    refine finite_of_relation htd.finite
      (fun x ξ ↦ ∃ γ ∈ W, ξ = apply a γ ∧ x ∈ dom (apply ρ γ) ∧ x ∉ r) ?_ ?_
    · rintro x - _ _ ⟨γ, hγ, rfl, hx, hxr⟩ ⟨δ, hδ, rfl, hx', -⟩
      by_contra hne
      exact hxr (hr γ hγ δ hδ (fun h ↦ hne (h ▸ rfl)) ▸ ZFSet.mem_inter.mpr ⟨hx, hx'⟩)
    · rintro _ ⟨γ, hγ, rfl, hβγ, hγα⟩
      by_contra! hx
      refine hno γ hγ hβγ hγα (cohenPoset_union_compat hκM ht (hρ γ hγ) fun x y₁ y₂ h₁ h₂ ↦ ?_)
      have hxr := hx x (mem_dom.mpr ⟨y₁, h₁⟩) γ hγ rfl (mem_dom.mpr ⟨y₂, h₂⟩)
      exact htf.2 x y₁ y₂ h₁ (hag γ hγ (pair_mem_restrict.mpr ⟨h₂, hxr⟩))
  obtain ⟨δ, hδ, hb⟩ := exists_bound_finite hα.1 (empty_mem_of_isOrdinal hα.1 hα.2.1)
    (fun γ hγ ↦ ⟨_, hα.2.2 γ hγ, ZFSet.mem_insert _ _⟩) (hfin.insert β) fun ξ hξ ↦ by
      rcases hξ with rfl | ⟨-, -, -, -, h⟩
      exacts [hβ, hX _ h]
  obtain ⟨γ, hγ, hδγ, hγα⟩ := hc δ hδ
  have hβδ := hb β (Set.mem_insert _ _)
  exact ZFSet.mem_asymm hδγ (hb _ (Set.mem_insert_of_mem _
    ⟨γ, hγ, rfl, (hα.1.mem (hX _ hγα)).isTransitive _ hδγ hβδ, hγα⟩))

/-- Cohen forcing preserves `♣*`. -/
theorem cohenPoset_preserves_clubGuessingStarIn (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier κ hκM) G)
    (hClubStar : ClubGuessingStarIn M.carrier) :
    ClubGuessingStarIn (M.extend (cohenPoset M.carrier κ hκM) hG).carrier := by
  set P := cohenPoset M.carrier κ hκM with hPdef
  have h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M P (cohenPoset_hasCCC hκM) hG
  have hO := aleph1In_mem (M := M.carrier)
  have hOo := isOrdinal_aleph1In (M := M.carrier)
  have hPM := P.P_mem
  have hle := P.le_mem
  obtain ⟨L, hL, hLl, hLg⟩ := hClubStar
  refine ⟨L, subset_genericExtension P hG.one_mem hL, h1 ▸ hLl, fun A hA hAc ↦ ?_⟩
  obtain ⟨hA, hAs⟩ := (mem_powersetIn aleph1In_mem).mp hA
  have hAu := unbounded_of_uncountable_aleph1 hA hAs hAc
  rw [h1] at hAu hAs
  obtain ⟨E, hE, hEl, hEA⟩ := exists_decisions M P hG hA hO
  -- some `p₀ ∈ G` forces that `A` is unbounded
  obtain ⟨p₀, hp₀, -, h₀⟩ := hG.exists_decides hG.one_mem (Q := fun q ↦ ∃ γ ∈ aleph1In M.carrier,
    ∀ r ∈ P.P, ZFSet.pair r q ∈ P.le → ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ¬ ZFSet.pair r ξ ∈ E)
    (by zfdef)
  replace h₀ := h₀.resolve_left fun ⟨γ, hγ, h⟩ ↦ by
    obtain ⟨ξ, hξ, hγξ⟩ := hAu γ hγ
    obtain ⟨p, hp, hpE⟩ := (hEA ξ (hAs hξ)).mp hξ
    obtain ⟨r, hr, hrp₀, hrp⟩ := hG.directed hp₀ hp
    exact h r (hG.subset hr) hrp₀ ξ (hAs hξ) hγξ (hEl _ _ _ hrp hpE)
  push Not at h₀
  -- `Good r`: on a club, `r` forces that the ladders meet `A` cofinally
  let Good (r : ZFSet.{u}) := ∃ C ∈ M.carrier, IsClubIn M.carrier C ∧ ∀ α ∈ C, IsLimitOrdinal α ∧
    ∀ β ∈ α, ∀ t ∈ P.P, ZFSet.pair t r ∈ P.le → ∃ u ∈ P.P, ZFSet.pair u t ∈ P.le ∧
      ∃ n ∈ ZFSet.omega, β ∈ apply (apply L α) n ∧ ZFSet.pair u (apply (apply L α) n) ∈ E
  suffices hd : ∀ q ∈ P.P, P.Le q p₀ → ∃ r ∈ P.P, P.Le r q ∧ Good r by
    obtain ⟨r, hr, ⟨C, hC, hCc, hCg⟩, -⟩ := hG.meets_definable_denseBelow hp₀ (Q := Good)
      (by unfold Good IsLimitOrdinal; zfdef [definable_club]) hd
    refine ⟨C, subset_genericExtension P hG.one_mem hC, by rwa [IsClubIn, h1], fun α hα ↦
      ⟨(hCg α hα).1, fun β hβ ↦ ?_⟩⟩
    have hα1 := hCc.1 hα
    have hαM := M.model.trans hO hα1
    have hβM := M.model.trans hαM hβ
    obtain ⟨u, hu, ⟨n, hn, hβn, hun⟩, -⟩ := hG.meets_definable_denseBelow hr (Q := fun u ↦
      ∃ n ∈ ZFSet.omega, β ∈ apply (apply L α) n ∧ ZFSet.pair u (apply (apply L α) n) ∈ E)
      (by zfdef) fun t ht htr ↦ (hCg α hα).2 β hβ t ht htr
    exact ⟨n, hn, hβn, (hEA _ (hOo.isTransitive _ hα1
      (apply_mem_codomain (hLl α hα1 (hCg α hα).1).2.1 hn))).mpr ⟨u, hu, hun⟩⟩
  intro q hq hqp
  -- choose `ω₁` conditions `ρ γ ≤ q` and ordinals `a γ > γ` such that `ρ γ` forces `a γ ∈ A`
  have hqM := M.model.trans hPM hq
  obtain ⟨ρ, hρ, hρf, hρs⟩ := exists_selector_of_definable hO hPM (P := fun γ r ↦
      ZFSet.pair r q ∈ P.le ∧ ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ ZFSet.pair r ξ ∈ E) (by zfdef)
    fun γ hγ ↦ by
      obtain ⟨r, hr, hrq, ξ, hξ, hγξ, h⟩ := h₀ q hq hqp γ hγ
      exact ⟨r, hr, hrq, ξ, hξ, hγξ, h⟩
  obtain ⟨a, ha, haf, has⟩ := exists_selector_of_definable hO hO (P := fun γ ξ ↦
    γ ∈ ξ ∧ ZFSet.pair (apply ρ γ) ξ ∈ E) (by zfdef) fun γ hγ ↦ (hρs γ hγ).2
  obtain ⟨W, hW, hWO, hWc, r, hr, -, hWr, c, -, hc⟩ := cohenPoset_exists_delta_system hκM hρ hρf
  have hWu := unbounded_of_uncountable_aleph1 hW hWO hWc
  have hB : ZFSet.sep (fun ξ ↦ ∃ γ ∈ W, ξ = apply a γ) (aleph1In M.carrier) ∈ M.carrier :=
    sep_mem_of_definable (by zfdef) hO
  obtain ⟨C, hC, hCc, hCg⟩ := hLg _ ((mem_powersetIn hO).mpr ⟨hB, ZFSet.sep_subset⟩) fun hcnt ↦ by
    obtain ⟨b, hb, h⟩ := exists_bound_of_isCountableIn_aleph1 hB ZFSet.sep_subset hcnt
    obtain ⟨γ, hγ, hbγ⟩ := hWu b hb
    exact ZFSet.mem_asymm hbγ ((hOo.mem hb).isTransitive _
      (h _ (ZFSet.mem_sep.mpr ⟨apply_mem_codomain haf (hWO hγ), γ, hγ, rfl⟩)) (has γ (hWO hγ)).1)
  -- any of the conditions with index in `W` is as required
  obtain ⟨γ₀, hγ₀⟩ := (ZFSet.eq_empty_or_nonempty W).resolve_left fun h ↦
    hWc (h ▸ isCountableIn_of_isFiniteIn (empty_mem M.carrier) isFiniteIn_empty)
  refine ⟨apply ρ γ₀, apply_mem_codomain hρf (hWO hγ₀), (hρs γ₀ (hWO hγ₀)).1, C, hC, hCc,
    fun α hα ↦ ⟨(hCg α hα).1, fun β hβ t ht htr ↦ ?_⟩⟩
  obtain ⟨hαl, hαg⟩ := hCg α hα
  obtain ⟨-, hLf, -⟩ := hLl α (hCc.1 hα) hαl
  obtain ⟨γ, hγ, hβγ, ⟨n, hn, he⟩, u, hu, hut, huρ⟩ := exists_compat_of_delta_system
    (X := {ξ | ∃ n ∈ ZFSet.omega, ξ = apply (apply L α) n}) (a := a) hκM
    (fun γ hγ ↦ apply_mem_codomain hρf (hWO hγ)) ht hWr
    (fun γ hγ ↦ by
      rw [hc γ hγ, ← hc γ₀ hγ₀]
      exact fun z hz ↦ ((cohenPoset_le_iff hκM).mp htr).2.2 (mem_restrict.mp hz).1) hαl hβ
    (fun _ ⟨n, hn, he⟩ ↦ he ▸ apply_mem_codomain hLf hn) fun δ hδ ↦ by
      obtain ⟨n, hn, hδn, hnB⟩ := hαg δ hδ
      obtain ⟨-, γ, hγ, he⟩ := ZFSet.mem_sep.mp hnB
      exact ⟨γ, hγ, he ▸ hδn, n, hn, he.symm⟩
  exact ⟨u, hu, hut, n, hn, he ▸ hβγ, he ▸ hEl _ _ _ huρ (has γ (hWO hγ)).2⟩

end TopologyByExample.Forcing
