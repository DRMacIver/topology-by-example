/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetColumns.Shadow
import TopologyByExample.Forcing.QSetIteration.NoNew
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Shadows at a successor stage

At a stage whose relation is linked, every new subset of a countable ground-model set has a shadow
in the previous extension. The code consists of the triples `(m, (n, O))` such that some condition
forces `m` into the set and is compatible with all conditions of colour `n` whose label is disjoint
from `O`. The section at the colour and the label of a condition in the generic filter contains the
set. If a set of the previous extension is disjoint from the new set, then some condition in the
generic filter gives a section disjoint from it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The next stage has shadows in the extension by a stage whose relation is linked. -/
theorem hasShadows_succ {d : EscapeData.{u}} (hd : d.In M.carrier)
    (hW : d.W = aleph1In M.carrier) (hβ : β ∈ aleph2In M.carrier)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) (hgood : B.Good β)
    {c e : ZFSet.{u}} (hc : c ∈ (M.extend _ hK).carrier) (he : e ∈ (M.extend _ hK).carrier)
    (hL : Linked d (B.rel hβ (B.res G β)) c e) :
    HasShadows d M.carrier (M.extend _ hK).carrier (M.extend _ hG).carrier := by
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hdN := hd.mono hMN
  obtain ⟨hWN, -, -, hZN, hFN, -⟩ := hdN
  intro J hJM _ A hA hAJ
  obtain ⟨E, hEM, hmono, hAE⟩ := exists_decisions M _ hG hA hJM
  obtain ⟨g, hg⟩ : ∃ g, g = genericSet (B.poset hil) (B.res G β) := ⟨_, rfl⟩
  have hgN : g ∈ (M.extend _ hK).carrier := hg ▸ genericSet_mem_genericExtension _ hK.toIsFilter
  have hgm (r : ZFSet.{u}) : r ∈ g ↔ r ∈ B.res G β := hg ▸ mem_genericSet hK.subset
  have hE := hMN hEM
  have hJ := hMN hJM
  have hP := hMN (B.poset hi).P_mem
  have hβN := hMN (B.index_mem hil)
  obtain ⟨R, hRd⟩ : ∃ R, R = B.rel hβ (B.res G β) := ⟨_, rfl⟩
  have hR : R ∈ (M.extend _ hK).carrier := hRd ▸
    fsEvalRel_mem_ext hMN (name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
  rw [← hRd] at hL
  have hrefl := ((fsIter_isPreorder_iff M B.mem B.func hil (name_mem hβ)).mp hgood.1 _ hK).1
  have happ {p ζ : ZFSet.{u}} (hp : p ∈ (B.poset hi).P) (h : ZFSet.pair β ζ ∈ p) :
      apply p β = ζ := apply_eq_of_mem ((mem_fsDomain (B.index_mem hi)).mp hp).2.2.1 h
  -- Some condition with restriction in the filter and last coordinate `ζ` gives `m`.
  let Y (ζ m : ZFSet.{u}) := ∃ p ∈ (B.poset hi).P, ZFSet.pair p m ∈ E ∧ ZFSet.pair β ζ ∈ p ∧
    restrict p β ∈ g
  have hY : Definable2 (M.extend _ hK).carrier Y := by zfdef
  obtain ⟨C, hC, -, hCm⟩ := exists_triples (P := fun m n O ↦ ∃ ζ ∈ d.W, Y ζ m ∧ ∀ ξ ∈ d.W,
    ZFSet.pair ξ n ∈ c → ∀ z ∈ d.Z, ZFSet.pair ξ z ∈ e → (∀ i ∈ O, i ∉ z) →
      ∃ ρ ∈ d.W, ZFSet.pair ρ ζ ∈ R ∧ ZFSet.pair ρ ξ ∈ R) hJ
    (omega_mem (M := (M.extend _ hK).carrier)) hFN (by zfdef [hY])
  refine ⟨C, hC, fun X hX hXJ hXA ↦ ?_⟩
  have hND : Definable1 (M.extend _ hK).carrier (fun ξ ↦ (∃ m ∈ X, Y ξ m) ∨
      ∀ m ∈ X, ∀ n ∈ ZFSet.omega, ∀ z ∈ d.Z, ZFSet.pair ξ n ∈ c → ZFSet.pair ξ z ∈ e →
        ¬ ∃ O ∈ d.F, ZFSet.pair m (ZFSet.pair n O) ∈ C ∧ ∀ i ∈ O, i ∉ z) := by zfdef [hY]
  obtain ⟨q, hqG, hqd, hqD⟩ := exists_top_mem hβ hG hK (sep_mem_of_definable hND hWN)
    fun ζ hζ ↦ by
      change ∀ ξ ∈ _, ZFSet.pair ξ ξ ∈ B.rel hβ (B.res G β) at hrefl
      rw [← hRd] at hrefl ⊢
      rw [← hW] at hζ ⊢
      by_cases h : ∀ m ∈ X, ∀ n ∈ ZFSet.omega, ∀ z ∈ d.Z, ZFSet.pair ζ n ∈ c →
          ZFSet.pair ζ z ∈ e → ¬ ∃ O ∈ d.F, ZFSet.pair m (ZFSet.pair n O) ∈ C ∧ ∀ i ∈ O, i ∉ z
      · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inr h⟩, hζ, hrefl ζ (hW ▸ hζ)⟩
      · push Not at h
        obtain ⟨m, hmX, n, hn, z, hz, hζn, hζz, O, hO, hOC, hOz⟩ := h
        obtain ⟨-, -, -, ζ', hζ', ⟨p, hp, hpE, hpζ, hpg⟩, hcomp⟩ := (hCm _ _ _).mp hOC
        obtain ⟨ρ, hρ, h1, h2⟩ := hcomp ζ hζ hζn z hz hζz hOz
        refine ⟨ρ, ZFSet.mem_sep.mpr ⟨hρ, .inl ⟨m, hmX, ?_⟩⟩, hρ, h2⟩
        -- Replace the last coordinate of `p` by `ρ`.
        have hpK := (hgm _).mp hpg
        obtain ⟨u₁, hu₁, hf₁⟩ := exists_forces_rel hβ hK (hRd ▸ h1)
        obtain ⟨u, hu, hu1, hup⟩ := hK.directed hu₁ hpK
        have hle := insert_le hβ (hK.subset hu) (hW ▸ hρ) hp hup fun _ _ ↦ by
          rw [happ hp hpζ]
          exact fsNameMem_of_le (fun _ _ _ h h' ↦ (B.poset hil).le_trans h h') hu1 hf₁
        refine ⟨_, hle.mem_left, hmono _ _ _ hle hpE, ZFSet.mem_insert _ _, (hgm _).mpr ?_⟩
        rwa [restrict_insert B hβ (hK.subset hu) (hW ▸ hρ) hle.mem_left]
  obtain ⟨hqW, hqD⟩ := ZFSet.mem_sep.mp hqD
  have hq := hG.subset hqG
  rcases hqD with ⟨m, hmX, p, hp, hpE, hpξ, hpg⟩ | hno
  · -- Such a condition would belong to the generic filter.
    have hpK := (hgm _).mp hpg
    obtain ⟨r, hr, hrq, hrp⟩ := hG.directed hqG hpK.1
    have hmem := (mem_fsIterLe_iff (B.index_subset hi) (B.index_mem hi)).mp hrq
    have h1 := fsIter_le_restrict (book := B.f) hi hil hs hrp
    have h2 : restrict (restrict p β) β = restrict p β := by
      ext z; simp only [mem_restrict]; tauto
    have hle : (B.poset hi).Le r p := le_of_restrict hβ (hG.subset hr) hp (hmem.2.2.1 hqd)
      (h2 ▸ h1) fun hg _ ↦ happ hp hpξ ▸ hmem.2.2.2 β hqd hg
    exact (hXA m hmX ((hAE m (hXJ hmX)).mpr ⟨p, hG.upward hr hp hle, hpE⟩)).elim
  · obtain ⟨n, hn, -⟩ := hL.colour.2 _ hqW
    obtain ⟨z, hz, -⟩ := hL.label.2 _ hqW
    have hnω := (ZFSet.pair_mem_prod.mp (hL.colour.1 hn)).2
    have hzZ := (ZFSet.pair_mem_prod.mp (hL.label.1 hz)).2
    refine ⟨n, hnω, z, hzZ, fun m hmA ↦ ?_, fun m hmX ↦ hno m hmX n hnω z hzZ hn hz⟩
    obtain ⟨p, hpG, hpE⟩ := (hAE m (hAJ hmA)).mp hmA
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hpG hqG
    have hrd := ((mem_fsIterLe_iff (B.index_subset hi) (B.index_mem hi)).mp hrq).2.2.1 hqd
    have hrK := restrict_mem_res hi hil hs hG hr
    obtain ⟨hζ, hζr⟩ := dom_apply hi (hG.subset hr) hrd
    rw [← hW] at hζ
    obtain ⟨O, hO, hOz, hcomp⟩ := hL.compat _ hζ _ hqW (hRd ▸ rel_of_le hβ hgood hK hrq hqd hrK)
      n hnω hn z hzZ hz
    exact ⟨O, hO, (hCm _ _ _).mpr ⟨hAJ hmA, hnω, hO, _, hζ, ⟨r, hG.subset hr,
      hmono _ _ _ hrp hpE, hζr, (hgm _).mpr hrK⟩, hcomp⟩, hOz⟩

end TopologyByExample.Forcing.Book
