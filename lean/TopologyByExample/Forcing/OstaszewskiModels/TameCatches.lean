/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Step
public import TopologyByExample.Forcing.OstaszewskiModels.Width
import TopologyByExample.Forcing.Internal.Selector
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.MixedIteration.Basic
import all TopologyByExample.Forcing.Constructible.Axioms

/-!
# Tame posets keep catching families with spines

Let the rows of a relation `r` between `ω₁` and a countable set `I` catch a family `E` of subsets of
`I` with spines. This remains true after forcing with a tame poset. Given a name for an unbounded
set, choose conditions which put unboundedly many indices into it, such that their finite sets
have a common root and the rest of them tends to `ω₁`. The rows of these indices cover some `e ∈ E`
even after removing any countable set of them. If no condition forces that `e` is covered, then
the conditions which force some element of `e` to be missed are predense, so finitely many of them
suffice for almost all of the chosen conditions. A late term of the spine then gives a
contradiction.

The theorem on iterations follows from the general one for posets with this property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CanjarIteration Runs

/-- Tame posets keep catching families with spines. -/
theorem Runs.Tame.keepsCatching {N : Set ZFSet.{u}} [TransitiveModel N] {I r E R Φ : ZFSet.{u}}
    (hr : r ∈ N) (hE : E ∈ N) (hR : R ∈ N) (hΦ : IsFins (aleph1In N) Φ) (hΦN : Φ ∈ N)
    (hI : I ∈ N) (hIc : IsCountableIn N I) (hEI : ∀ e ∈ E, e ⊆ I)
    (hrefl : ∀ ζ ∈ aleph1In N, ZFSet.pair ζ ζ ∈ R)
    (htr : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R)
    (htame : Tame N (aleph1In N) Φ R) (hs : Spined N (aleph1In N) I r E)
    (h : Catches (aleph1In N) r E N) : KeepsCatching N (aleph1In N) R r E := by
  intro T hT hTd η hη
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have hηN := trans hW hη
  let A := ZFSet.sep (fun ξ ↦ ∃ z ∈ aleph1In N, ZFSet.pair z η ∈ R ∧ ZFSet.pair z ξ ∈ T)
    (aleph1In N)
  have hA : A ∈ N := sep_mem' hW (by definable_terms)
  by_cases hu : ∀ β ∈ aleph1In N, ∃ ξ ∈ A, β ∈ ξ
  swap
  · push Not at hu
    obtain ⟨γ, hγ, hb⟩ := hu
    exact ⟨η, hη, hrefl η hη, .inr ⟨γ, hγ, fun ζ hζ hζη ξ hξ hζξ ↦
      hb ξ (ZFSet.mem_sep.mpr ⟨hξ, ζ, hζ, hζη, hζξ⟩)⟩⟩
  by_contra! hno
  obtain ⟨D, hD, hDf, htame⟩ := htame
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := N)
    (P := fun ξ z ↦ ZFSet.pair z η ∈ R ∧ ZFSet.pair z ξ ∈ T) hA hW (by
      unfold Definable2; definable_terms) fun ξ hξ ↦ (ZFSet.mem_sep.mp hξ).2
  have hgi := isFunction_of_isFunc hgf
  have hgp {ξ : ZFSet.{u}} (hξ : ξ ∈ A) : ZFSet.pair ξ (apply g ξ) ∈ g :=
    pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hξ)
  -- the finite sets of the chosen conditions
  let D' := ZFSet.pairSep (fun ξ x ↦ ∃ z ∈ aleph1In N, ZFSet.pair ξ z ∈ g ∧ ZFSet.pair z x ∈ D)
    (aleph1In N) (aleph1In N)
  have hD' : D' ∈ N := pairSep_mem (by unfold Definable2; definable_terms) hW hW
  have hDm {ξ x : ZFSet.{u}} (hξ : ξ ∈ A) (hx : x ∈ aleph1In N) :
      ZFSet.pair ξ x ∈ D' ↔ ZFSet.pair (apply g ξ) x ∈ D := by
    refine Filling.pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨ZFSet.sep_subset hξ, hx, _,
      apply_mem_codomain hgf hξ, hgp hξ, h⟩⟩
    rintro ⟨-, -, z, -, hz, h⟩
    rwa [apply_eq_of_mem hgi hz]
  obtain ⟨J, hJ, hJA, hJu, y, hy, -, hyt⟩ := exists_root hD' hA ZFSet.sep_subset hu hΦ hΦN
    fun ξ hξ ↦ by
      obtain ⟨y, hy, h'⟩ := hDf _ (apply_mem_codomain hgf hξ)
      exact ⟨y, hy, fun x hx h'' ↦ h' x hx ((hDm hξ hx).mp h'')⟩
  -- a member of `E` which is covered by the rows of late indices
  let Bad (i γ : ZFSet.{u}) := ∀ ξ ∈ J, ZFSet.pair ξ i ∈ r → γ ∉ ξ
  let I₀ := ZFSet.sep (fun i ↦ ∃ γ ∈ aleph1In N, Bad i γ) I
  have hI₀ : I₀ ∈ N := sep_mem' hI (by definable_terms)
  obtain ⟨α, hα, hαb⟩ := exists_countable_bound (N := N) hI₀
    (isCountableIn_of_subset hI₀ hI ZFSet.sep_subset hIc) (R := Bad) (by
      unfold Definable2; definable_terms) fun i hi ↦ (ZFSet.mem_sep.mp hi).2
  have hαN := trans hW hα
  obtain ⟨e, he, hcov⟩ := h (ZFSet.sep (fun ξ ↦ α ∈ ξ) J) (sep_mem' hJ (by definable_terms))
    (fun ξ hξ ↦ ZFSet.sep_subset (hJA (ZFSet.sep_subset hξ))) fun β hβ ↦ by
      obtain ⟨γ, hγ, h₁, h₂⟩ : ∃ γ ∈ aleph1In N, α ⊆ γ ∧ β ⊆ γ := by
        rcases (hWo.mem hα).mem_trichotomous (hWo.mem hβ) with h | rfl | h
        exacts [⟨β, hβ, (hWo.mem hβ).isTransitive _ h, fun _ h ↦ h⟩,
          ⟨α, hα, fun _ h ↦ h, fun _ h ↦ h⟩, ⟨α, hα, fun _ h ↦ h, (hWo.mem hα).isTransitive _ h⟩]
      obtain ⟨ξ, hξ, hγξ⟩ := hJu γ hγ
      have hξW := ZFSet.sep_subset (hJA hξ)
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, mem_of_subset hWo hα hξW h₁ hγξ⟩,
        mem_of_subset hWo hβ hξW h₂ hγξ⟩
  have hlate {i γ : ZFSet.{u}} (hi : i ∈ e) (hγ : γ ∈ aleph1In N) :
      ∃ ξ ∈ J, ZFSet.pair ξ i ∈ r ∧ γ ∈ ξ := by
    by_contra! hb
    obtain ⟨δ, hδ, hbad⟩ := hαb i (ZFSet.mem_sep.mpr ⟨hEI e he hi, γ, hγ, hb⟩)
    obtain ⟨ξ, hξ, hri⟩ := hcov i hi
    obtain ⟨hξJ, hαξ⟩ := ZFSet.mem_sep.mp hξ
    exact hbad ξ hξJ hri ((hWo.mem (ZFSet.sep_subset (hJA hξJ))).isTransitive.mem_trans hδ hαξ)
  have heN := trans hE he
  obtain ⟨σ, hσ, hσf, hσe, hσs⟩ := hs e he
  let Miss (q i : ZFSet.{u}) := ∀ ρ ∈ aleph1In N, ZFSet.pair ρ q ∈ R → ∀ ξ ∈ aleph1In N,
    ZFSet.pair ρ ξ ∈ T → ZFSet.pair ξ i ∉ r
  let Q := ZFSet.sep (fun q ↦ (∃ i ∈ e, Miss q i) ∨ ¬ Meet (aleph1In N) R q η) (aleph1In N)
  have hQ : Q ∈ N := sep_mem' hW (by unfold Meet; definable_terms)
  obtain ⟨u, huΦ, huQ, β, hβ, hu'⟩ := htame Q hQ ZFSet.sep_subset (fun ζ hζ ↦ by
    by_cases hc : Meet (aleph1In N) R ζ η
    · obtain ⟨c, hc, h₁, h₂⟩ := hc
      obtain ⟨i, hi, q, hq, hqc, hm⟩ := (hno c hc h₂).1 e he
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inl ⟨i, hi, fun ρ hρ hρq ξ hξ hρξ hri ↦
        hm ρ hρ hρq ξ hξ hρξ hri⟩⟩, q, hq, htr _ _ _ hqc h₁, hrefl q hq⟩
    · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inr hc⟩, ζ, hζ, hrefl ζ hζ, hrefl ζ hζ⟩) y hy
  -- a late term of the spine
  obtain ⟨k, hk⟩ : ∃ k : ℕ, ∀ q ∈ u, (∃ i ∈ e, Miss q i) → ∃ i ∈ e, Miss q i ∧
      ∀ ξ ∈ aleph1In N, ZFSet.pair ξ (apply σ (zfNat k)) ∈ r → ZFSet.pair ξ i ∈ r := by
    have hq (q : ZFSet.{u}) : ∃ m : ℕ, (∃ i ∈ e, Miss q i) → ∃ i ∈ e, Miss q i ∧ ∀ k ≥ m,
        ∀ ξ ∈ aleph1In N, ZFSet.pair ξ (apply σ (zfNat k)) ∈ r → ZFSet.pair ξ i ∈ r := by
      by_cases hq : ∃ i ∈ e, Miss q i
      · obtain ⟨i, hi, hm⟩ := hq
        obtain ⟨m, hm', h'⟩ := hσs i hi
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
        exact ⟨m, fun _ ↦ ⟨i, hi, hm, fun k hk ↦ h' _ (zfNat_mem_omega k)
          (zfNat_subset_iff.mpr hk)⟩⟩
      · exact ⟨0, fun h ↦ (hq h).elim⟩
    choose m hm using hq
    obtain ⟨k, hk⟩ := (((hΦ u).mp huΦ).2.image m).bddAbove
    refine ⟨k, fun q hq h' ↦ ?_⟩
    obtain ⟨i, hi, h₁, h₂⟩ := hm q h'
    exact ⟨i, hi, h₁, h₂ k (hk ⟨q, hq, rfl⟩)⟩
  obtain ⟨γ, hγ, hγt⟩ := hyt _ (succ_mem_aleph1 hβ)
  obtain ⟨ξ, hξ, hri, hγξ⟩ := hlate (hσe _ (zfNat_mem_omega k)) hγ
  have hξA := hJA hξ
  have hξW : ξ ∈ aleph1In N := ZFSet.sep_subset hξA
  obtain ⟨q, hq, c, hc, h₁, h₂⟩ := hu' _ (apply_mem_codomain hgf hξA) fun x hx hxD hxβ ↦
    hγt ξ hξ hγξ x (ZFSet.mem_insert_iff.mpr hxβ.symm) ((hDm hξA hx).mpr hxD)
  obtain ⟨h₃, h₄⟩ := hgs ξ hξA
  obtain ⟨-, hq' | hq'⟩ := ZFSet.mem_sep.mp (huQ hq)
  · obtain ⟨i, hi, hm, h'⟩ := hk q hq hq'
    exact hm c hc h₂ ξ hξW (hTd _ _ _ h₁ h₄) (h' ξ hξW hri)
  · exact hq' ⟨c, hc, h₂, htr _ _ _ h₁ h₃⟩

namespace Book

variable {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- If the rows of `r` catch a family `E` with spines in the extension by the stage `β₀`, then they
do so at all later stages. -/
theorem catches_extend_tame {I r E β₀ Φ : ZFSet.{u}} (hΦN : Φ ∈ M.carrier)
    (hΦ : IsFins (aleph1In M.carrier) Φ) (hI : I ∈ M.carrier)
    (hIc : IsCountableIn M.carrier I) (hB : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier,
      B.Good β → ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
        Runs.Tame (M.extend _ hK).carrier (aleph1In M.carrier) Φ (B.rel hβ K)) (hE : ∀ e ∈ E, e ⊆ I)
    (hβ₀ : B.Index β₀) {K₀ : Set ZFSet.{u}} (hK₀ : IsGeneric (B.poset hβ₀) K₀)
    (hr : r ∈ (M.extend _ hK₀).carrier) (hEm : E ∈ (M.extend _ hK₀).carrier)
    (hs₀ : Spined (M.extend _ hK₀).carrier (aleph1In M.carrier) I r E)
    (h : Catches (aleph1In M.carrier) r E (M.extend _ hK₀).carrier) (α : ZFSet.{u}) :
    β₀ ⊆ α → ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G, B.res G β₀ = K₀ →
      Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier := by
  refine catches_extend_of_succ hI hIc hE hβ₀ hK₀ hr (fun β hβ hgood G hG hK hle h ↦ .inl ?_) h α
  have hil := B.index_lt hβ
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hil) hK
  have hR : B.rel hβ (B.res G β) ∈ (M.extend _ hK).carrier :=
    fsEvalRel_mem_ext hMK (name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
  obtain ⟨hrefl, -, htr⟩ := (fsIter_isPreorder_iff M B.mem B.func hil (name_mem hβ)).mp hgood.1 _ hK
  have htame := hB β hβ hgood _ hK
  have hs := hs₀.mono hle
  refine catches_succ_keeps hβ hgood hG hK (hle hr) (hle hEm) ?_
  rw [← h1] at hΦ hrefl htame hs h ⊢
  exact htame.keepsCatching (hle hr) (hle hEm) hR hΦ (hMK hΦN) (hMK hI)
    (hIc.imp fun _ h ↦ ⟨hMK h.1, h.2⟩) hE hrefl htr hs h

end Book

end TopologyByExample.Forcing
