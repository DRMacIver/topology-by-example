/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Step
public import TopologyByExample.Forcing.OstaszewskiModels.Width
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.QSetIteration.Preserve
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.Iteration.FiniteSupport
import all TopologyByExample.Forcing.SouslinFree.Preserve
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.MixedIteration.Basic
import all TopologyByExample.Forcing.Constructible.Axioms
import all TopologyByExample.Forcing.RandomTreeIteration.Step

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

The proofs for the stages of the iteration follow those for clustered posets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CanjarIteration Runs

/-- Densely many conditions of a tame poset force that the set named by the table `T` is bounded or
that a member of `E` is covered. -/
private theorem exists_covers_or_bounds_tame {N : Set ZFSet.{u}} [TransitiveModel N]
    {I r E R T Φ : ZFSet.{u}} (hr : r ∈ N) (hE : E ∈ N)
    (hR : R ∈ N) (hT : T ∈ N) (hΦ : IsFins (aleph1In N) Φ) (hΦN : Φ ∈ N)
    (hI : I ∈ N) (hIc : IsCountableIn N I) (hEI : ∀ e ∈ E, e ⊆ I)
    (hrefl : ∀ ζ ∈ aleph1In N, ZFSet.pair ζ ζ ∈ R)
    (htr : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R)
    (hTd : ∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T)
    (htame : Tame N (aleph1In N) Φ R) (hs : Spined N (aleph1In N) I r E)
    (h : Catches (aleph1In N) r E N) {η : ZFSet.{u}} (hη : η ∈ aleph1In N) :
    ∃ q ∈ aleph1In N, ZFSet.pair q η ∈ R ∧
      (Covers (aleph1In N) r E R T q ∨ Bounds (aleph1In N) R T q) := by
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
      have hnc := (hno c hc h₂).1
      simp only [Covers, not_exists, not_and, not_forall] at hnc
      obtain ⟨i, hi, q, hq, hqc, hm⟩ := hnc e he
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

/-- A stage with a tame relation keeps catching families with spines. -/
private theorem catches_succ_tame (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) {I r E Φ : ZFSet.{u}}
    (hΦ : IsFins (aleph1In M.carrier) Φ) (hΦN : Φ ∈ (M.extend _ hK).carrier)
    (hI : I ∈ (M.extend _ hK).carrier) (hIc : IsCountableIn (M.extend _ hK).carrier I)
    (hEI : ∀ e ∈ E, e ⊆ I)
    (htame : Runs.Tame (M.extend _ hK).carrier (aleph1In M.carrier) Φ (B.rel hβ (B.res G β)))
    (hr : r ∈ (M.extend _ hK).carrier) (hE : E ∈ (M.extend _ hK).carrier)
    (hs : Spined (M.extend _ hK).carrier (aleph1In M.carrier) I r E)
    (h : Catches (aleph1In M.carrier) r E (M.extend _ hK).carrier) :
    Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier := by
  intro Y hY hYW hu
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hsub : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hW := aleph1In_mem (M := M.carrier)
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hil) hK
  let R := B.rel hβ (B.res G β)
  have hR : R ∈ (M.extend _ hK).carrier :=
    fsEvalRel_mem_ext hMN (name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
  obtain ⟨hrefl, -, htr⟩ := (fsIter_isPreorder_iff M B.mem B.func hil (name_mem hβ)).mp hgood.1 _ hK
  obtain ⟨T, hT, hTd, hTY⟩ := exists_succ_table hβ hgood hG hK hW hY
  -- Two coordinates of the generic filter have a common extension.
  have hcommon {p q : ZFSet.{u}} (hp : p ∈ G) (hpd : β ∈ dom p) (hq : q ∈ G) (hqd : β ∈ dom q) :
      ∃ v ∈ G, β ∈ dom v ∧ ZFSet.pair (apply v β) (apply p β) ∈ R ∧
        ZFSet.pair (apply v β) (apply q β) ∈ R := by
    obtain ⟨u, hu, hup, huq⟩ := hG.directed hp hq
    obtain ⟨v, hv, hvd, hvu⟩ := exists_top hβ hG hu
    have hvK := restrict_mem_res hi hil hsub hG hv
    exact ⟨v, hv, hvd, rel_of_le hβ hgood hK ((B.poset hi).le_trans hvu hup) hpd hvK,
      rel_of_le hβ hgood hK ((B.poset hi).le_trans hvu huq) hqd hvK⟩
  obtain ⟨q, hqG, hqd, hqD⟩ := exists_top_mem hβ hG hK (sep_mem_of_definable
    (definable_covers_or_bounds (hMN hW) hr hE hR hT) (hMN hW)) fun η hη ↦ by
      have h' := exists_covers_or_bounds_tame (N := (M.extend _ hK).carrier) (Φ := Φ) (η := η) hr hE
        hR hT (h1.symm ▸ hΦ) hΦN hI hIc hEI (h1.symm ▸ hrefl) htr hTd (h1.symm ▸ htame)
        (h1.symm ▸ hs) (h1.symm ▸ h) (h1.symm ▸ hη)
      rw [h1] at h'
      obtain ⟨q, hq, hqη, h'⟩ := h'
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, h'⟩, hq, hqη⟩
  obtain ⟨hqW, hq | ⟨γ, hγ, hq⟩⟩ := ZFSet.mem_sep.mp hqD
  swap
  · obtain ⟨ξ, hξ, hγξ⟩ := hu γ hγ
    obtain ⟨p, hp, hpd, hpT⟩ := (hTY ξ (hYW hξ)).mp hξ
    obtain ⟨v, hv, hvd, hvp, hvq⟩ := hcommon hp hpd hqG hqd
    exact (hq _ (mem_fsEvalRel.mp hvq).1 hvq ξ (hYW hξ) (hTd _ _ _ hvp hpT) hγξ).elim
  obtain ⟨e, he, hq⟩ := hq
  refine ⟨e, he, fun i hie ↦ ?_⟩
  have hiN := trans (trans hE he) hie
  let D := ZFSet.sep (fun θ ↦ (∃ ξ ∈ aleph1In M.carrier, ZFSet.pair θ ξ ∈ T ∧ ZFSet.pair ξ i ∈ r) ∨
    ¬ ∃ ρ ∈ aleph1In M.carrier, ZFSet.pair ρ θ ∈ R ∧ ZFSet.pair ρ (apply q β) ∈ R)
      (aleph1In M.carrier)
  have hD : D ∈ (M.extend _ hK).carrier := sep_mem_of_definable
    (((PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.pair_mem 0 4 5))).or
      (PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 6).and
        (PureDelta0.pair_mem 0 7 6))).not).toDefinable1
      (M := (M.extend _ hK).carrier) [aleph1In M.carrier, T, i, r, R, apply q β] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
        exact ⟨hMN hW, hT, hiN, hr, hR, hMN (trans hW hqW)⟩) |>.of_iff
          fun _ _ ↦ Iff.rfl) (hMN hW)
  obtain ⟨p, hpG, hpd, hpD⟩ := exists_top_mem hβ hG hK hD fun ζ hζ ↦ by
    by_cases hcomp : ∃ ρ ∈ aleph1In M.carrier, ZFSet.pair ρ ζ ∈ R ∧ ZFSet.pair ρ (apply q β) ∈ R
    · obtain ⟨ρ, hρ, hρζ, hρq⟩ := hcomp
      obtain ⟨σ, hσ, hσρ, h2⟩ := hq i hie ρ hρ hρq
      exact ⟨σ, ZFSet.mem_sep.mpr ⟨hσ, .inl h2⟩, hσ, htr _ _ _ hσρ hρζ⟩
    · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inr hcomp⟩, hζ, hrefl ζ hζ⟩
  rcases (ZFSet.mem_sep.mp hpD).2 with ⟨ξ, hξ, h2, h3⟩ | h2
  · exact ⟨ξ, (hTY ξ hξ).mpr ⟨p, hpG, hpd, h2⟩, h3⟩
  · obtain ⟨v, hv, hvd, hvp, hvq⟩ := hcommon hpG hpd hqG hqd
    exact (h2 ⟨_, (mem_fsEvalRel.mp hvq).1, hvp, hvq⟩).elim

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
  induction α using ZFSet.inductionOn with | _ α ih
  intro hs hα G hG hGK
  have hαo := B.index_ordinal hα
  have h0o := B.index_ordinal hβ₀
  by_cases he : β₀ = α
  · subst he
    obtain rfl : G = K₀ := (res_self hα hG).symm.trans hGK
    exact h
  have h0α : β₀ ∈ α := by
    rcases h0o.mem_trichotomous hαo with h | h | h
    exacts [h, (he h).elim, (ZFSet.mem_irrefl _ (hs h)).elim]
  have hW := aleph1In_mem (M := M.carrier)
  -- The model of an intermediate stage contains the one of the stage `β₀`.
  have hle (β : ZFSet.{u}) (hβ : β ∈ α) (h0 : β₀ ⊆ β)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β)) :
      B.res (B.res G β) β₀ = K₀ ∧ (M.extend _ hK₀).carrier ⊆ (M.extend _ hK).carrier := by
    have hβi := B.index_of_mem hα hβ
    have hrr : B.res (B.res G β) β₀ = K₀ := hGK ▸ Set.ext fun _ ↦
      ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, domain_mono hβi hβ₀ h0 h.2⟩, h.2⟩⟩
    exact ⟨hrr, fsIter_extend_subset B.mem B.func hβi hβ₀ h0 hK₀ hK hrr⟩
  have ih' (β : ZFSet.{u}) (hβ : β ∈ α) (h0 : β₀ ⊆ β)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β)) :
      Catches (aleph1In M.carrier) r E (M.extend _ hK).carrier :=
    ih β hβ h0 (B.index_of_mem hα hβ) _ hK (hle β hβ h0 hK).1
  -- No new subsets of `I` since an earlier stage.
  have hnn (β : ZFSet.{u}) (hβ : β ∈ α) (h0 : β₀ ⊆ β)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β))
      (hn : ∀ C ∈ (M.extend _ hG).carrier, C ⊆ I → C ∈ (M.extend _ hK).carrier) :
      Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier := by
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    exact (ih' β hβ h0 hK).of_no_new (fsIter_extend_subset B.mem B.func hα (B.index_of_mem hα hβ)
      (B.subset_of_mem hα hβ) hK hG rfl) (hMK hW) (hMK hI) ((hle β hβ h0 hK).2 hr) hE hn
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact (ZFSet.notMem_empty _ h0α).elim
  · have h0β : β₀ ⊆ β := by
      rcases ZFSet.mem_insert_iff.mp h0α with rfl | h
      exacts [fun _ h ↦ h, (B.index_ordinal (B.index_lt hβ)).isTransitive _ h]
    have hK := res_generic hα (B.index_lt hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    have hm := ZFSet.mem_insert β β
    by_cases hgood : B.Good β
    · have h0K := (hle β hm h0β hK).2
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      exact catches_succ_tame hβ hgood hG hK hΦ (hMK hΦN) (hMK hI)
        (let ⟨g, hg, hgi⟩ := hIc; ⟨g, hMK hg, hgi⟩) hE
        (hB β hβ hgood _ hK) (h0K hr) (h0K hEm) (hs₀.mono h0K) (ih' β hm h0β hK)
    · exact hnn β hm h0β hK fun C hC hCI ↦ no_new_bad hβ hgood hG hK hI hC hCI
  · by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro Y hY hYW hu
      let U := ZFSet.sep (fun i ↦ ∃ ξ ∈ Y, ZFSet.pair ξ i ∈ r) I
      have hrG : r ∈ (M.extend _ hG).carrier :=
        fsIter_extend_subset B.mem B.func hα hβ₀ hs hK₀ hG hGK hr
      have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
      have hU : U ∈ (M.extend _ hG).carrier := sep_mem_of_definable
        (((PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).toDefinable1
          (M := (M.extend _ hG).carrier) [Y, r] (by simp [hY, hrG])).of_iff
            fun _ _ ↦ Iff.rfl) (hMG hI)
      obtain ⟨β, hβ, hK, hUK⟩ := no_new_limit hα h0 hlim omega_mem (fun _ h ↦ h) hno hG hI hIc hU
        ZFSet.sep_subset
      obtain ⟨γ, hγ, hβγ, h0γ⟩ : ∃ γ ∈ α, β ⊆ γ ∧ β₀ ⊆ γ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem hβ) h0o with h | rfl | h
        exacts [⟨β₀, h0α, h0o.isTransitive _ h, fun _ h ↦ h⟩,
          ⟨β, hβ, fun _ h ↦ h, fun _ h ↦ h⟩, ⟨β, hβ, fun _ h ↦ h, (hαo.mem hβ).isTransitive _ h⟩]
      have hKγ := res_generic hα (B.index_of_mem hα hγ) (B.subset_of_mem hα hγ) hG
      have hMK : M.carrier ⊆ (M.extend _ hKγ).carrier := subset_genericExtension _ hKγ.one_mem
      have hrK := (hle γ hγ h0γ hKγ).2 hr
      have hUγ := extend_res_mono hα (B.index_of_mem hα hγ) (B.index_of_mem hα hβ)
        (B.subset_of_mem hα hγ) hβγ hG hKγ hK hUK
      let Y' := ZFSet.sep (fun ξ ↦ ∀ i ∈ I, ZFSet.pair ξ i ∈ r → i ∈ U) (aleph1In M.carrier)
      have hY' : Y' ∈ (M.extend _ hKγ).carrier := sep_mem_of_definable
        (((PureDelta0.ball 1 ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.mem 0 4))).toDefinable1
          (M := (M.extend _ hKγ).carrier) [I, r, U] (by simp [hMK hI, hrK, hUγ])).of_iff
            fun _ _ ↦ Iff.rfl) (hMK hW)
      obtain ⟨e, he, hcov⟩ := ih' γ hγ h0γ hKγ Y' hY' ZFSet.sep_subset fun β hβ ↦ by
        obtain ⟨ξ, hξ, hβξ⟩ := hu β hβ
        exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hYW hξ, fun i hi hr ↦ ZFSet.mem_sep.mpr ⟨hi, ξ, hξ, hr⟩⟩, hβξ⟩
      refine ⟨e, he, fun i hi ↦ ?_⟩
      obtain ⟨ξ, hξ, hri⟩ := hcov i hi
      exact (ZFSet.mem_sep.mp ((ZFSet.mem_sep.mp hξ).2 i (hE e he hi) hri)).2
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact catches_limit hα h0 hlim h0α hK hKc hKα hcof hG fun β hβ h0 hK ↦ ih' β hβ h0 hK

end Book

end TopologyByExample.Forcing
