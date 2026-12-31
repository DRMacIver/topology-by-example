/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Poset
public import TopologyByExample.Forcing.RandomTreeIteration.Copy
public import TopologyByExample.Forcing.TightnessKept.Iterate

/-!
# Inseparable steps and posets of stems with side conditions

A condition of Hechler forcing, of a poset which avoids an ideal, of Laver-Prikry forcing, or of the
poset of sequences that avoid narrow sets consists of a finite sequence, its stem, and a side
condition. Two conditions with the same stem are compatible. We show that these posets are locally
compatible. For a condition `q` with the stem `s` which is stronger than `p` with the stem `t`, the
neighbourhood of `p` consists of the conditions with the stem `t` whose side condition allows the
extension of the stem from `t` to `s`. Each of them has a common extension with `q`. There are only
countably many such neighbourhoods.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler

variable {N : Set ZFSet.{u}} [TransitiveModel N] {W R F e : ZFSet.{u}}

/-- A relation on `W` whose elements are coded by pairs of a stem and a side condition in `F` is
locally compatible if stems can be extended without a change of the side condition and elements with
the same stem have a common lower bound. -/
theorem exists_locallyCompatible_of_stems (hW : W ∈ N) (hR : R ∈ N) (hF : F ∈ N) (he : e ∈ N)
    (htotal : ∀ ξ ∈ W, ∃ s ∈ natSeqs.{u}, ∃ φ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e)
    (htrans : ∀ ξ ∈ W, ∀ η ∈ W, ∀ ζ ∈ W, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R →
      ZFSet.pair ξ ζ ∈ R)
    (hstem : ∀ ζ ∈ W, ∀ η ∈ W, ∀ s ∈ natSeqs.{u}, ∀ t ∈ natSeqs.{u}, ∀ φ ∈ F, ∀ ψ ∈ F,
      ZFSet.pair ζ (ZFSet.pair s φ) ∈ e → ZFSet.pair η (ZFSet.pair t ψ) ∈ e →
        ZFSet.pair ζ η ∈ R → ∃ ρ ∈ W, ZFSet.pair ρ (ZFSet.pair s ψ) ∈ e ∧ ZFSet.pair ρ η ∈ R)
    (hsame : ∀ ζ ∈ W, ∀ η ∈ W, ∀ s ∈ natSeqs.{u}, ∀ φ ∈ F, ∀ ψ ∈ F,
      ZFSet.pair ζ (ZFSet.pair s φ) ∈ e → ZFSet.pair η (ZFSet.pair s ψ) ∈ e →
        ∃ ρ ∈ W, ZFSet.pair ρ ζ ∈ R ∧ ZFSet.pair ρ η ∈ R) :
    ∃ J ∈ N, ∃ V ∈ N, IsCountableIn N J ∧ LocallyCompatible W R J V := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hS : natSeqs.{u} ∈ N := natSeqs_mem
  have hJ := prod_mem hS hS
  have hc : IsCountableIn N natSeqs.{u} := isCountableIn_finSeqs_omega
  let V := ZFSet.pairSep (fun ξ j ↦ ∃ t ∈ natSeqs.{u}, ∃ s ∈ natSeqs.{u}, j = ZFSet.pair t s ∧
    ∃ ψ ∈ F, ZFSet.pair ξ (ZFSet.pair t ψ) ∈ e ∧
      ∃ ρ ∈ W, ZFSet.pair ρ (ZFSet.pair s ψ) ∈ e ∧ ZFSet.pair ρ ξ ∈ R)
        W (ZFSet.prod natSeqs natSeqs)
  have hV {ξ t s : ZFSet.{u}} : ZFSet.pair ξ (ZFSet.pair t s) ∈ V ↔
      ξ ∈ W ∧ t ∈ natSeqs.{u} ∧ s ∈ natSeqs.{u} ∧ ∃ ψ ∈ F, ZFSet.pair ξ (ZFSet.pair t ψ) ∈ e ∧
        ∃ ρ ∈ W, ZFSet.pair ρ (ZFSet.pair s ψ) ∈ e ∧ ZFSet.pair ρ ξ ∈ R := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨a, ha, j, -, hj, t', ht', s', hs', hj', h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hj
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hj'
      exact ⟨ha, ht', hs', h⟩
    · rintro ⟨hξ, ht, hs, h⟩
      exact ⟨ξ, hξ, _, ZFSet.pair_mem_prod.mpr ⟨ht, hs⟩, rfl, t, ht, s, hs, rfl, h⟩
  refine ⟨_, hJ, V, pairSep_mem (by zfdef) hW hJ, isCountableIn_prod hS hS hc hc,
    fun ζ hζ η hη hζη ↦ ?_⟩
  obtain ⟨s, hs, φ, hφ, hζe⟩ := htotal ζ hζ
  obtain ⟨t, ht, ψ, hψ, hηe⟩ := htotal η hη
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨ht, hs⟩, hV.mpr ⟨hη, ht, hs, ψ, hψ, hηe,
    hstem ζ hζ η hη s hs t ht φ hφ ψ hψ hζe hηe hζη⟩, fun ξ hξ hξV ↦ ?_⟩
  obtain ⟨-, -, -, χ, hχ, -, ρ, hρ, hρe, hρξ⟩ := hV.mp hξV
  obtain ⟨σ, hσ, h1, h2⟩ := hsame ζ hζ ρ hρ s hs φ hφ χ hχ hζe hρe
  exact ⟨σ, hσ, h1, htrans σ hσ ρ hρ ξ hξ h2 hρξ⟩

/-- Copies of Hechler forcing are locally compatible. -/
theorem Hechler.IsCopy.exists_locallyCompatible (h : Hechler.IsCopy N R W e) (hW : W ∈ N)
    (hR : R ∈ N) (he : e ∈ N) :
    ∃ J ∈ N, ∃ V ∈ N, IsCountableIn N J ∧ LocallyCompatible W R J V := by
  refine exists_locallyCompatible_of_stems hW hR (funsIn_mem natSeqs_mem omega_mem) he h.total
    (fun ξ hξ η hη ζ hζ ↦ h.trans hξ hη hζ) (fun ζ hζ η hη s hs t ht φ hφ ψ hψ hζe hηe hle ↦ ?_)
    fun ζ hζ η hη s hs φ hφ ψ hψ hζe hηe ↦ ?_
  · obtain ⟨ρ, hρ, hρe⟩ := h.surj s hs ψ hψ
    have hle := (h.le_iff ζ hζ η hη s hs t ht φ hφ ψ hψ hζe hηe).mp hle
    exact ⟨ρ, hρ, hρe, (h.le_iff ρ hρ η hη s hs t ht ψ hψ ψ hψ hρe hηe).mpr
      ⟨hle.1, fun _ _ _ h ↦ h, hle.2.2⟩⟩
  · obtain ⟨χ, hχ, hle⟩ := exists_upper hφ hψ
    obtain ⟨ρ, hρ, hρe⟩ := h.surj s hs χ hχ
    exact ⟨ρ, hρ, (h.le_iff ρ hρ ζ hζ s hs s hs χ hχ φ hφ hρe hζe).mpr
      (.of_values fun u hu ↦ (hle u hu).1), (h.le_iff ρ hρ η hη s hs s hs χ hχ ψ hψ hρe hηe).mpr
        (.of_values fun u hu ↦ (hle u hu).2)⟩

/-- Copies of a poset whose side conditions are sets of values to avoid are locally compatible if
the side conditions are closed under unions. -/
theorem Avoid.IsCopy.exists_locallyCompatible (h : Avoid.IsCopy F R W e) (hF : F ∈ N)
    (hu : ∀ φ ∈ F, ∀ ψ ∈ F, φ ∪ ψ ∈ F) (hW : W ∈ N) (hR : R ∈ N) (he : e ∈ N) :
    ∃ J ∈ N, ∃ V ∈ N, IsCountableIn N J ∧ LocallyCompatible W R J V := by
  refine exists_locallyCompatible_of_stems hW hR hF he h.total
    (fun ξ hξ η hη ζ hζ ↦ h.trans hξ hη hζ) (fun ζ hζ η hη s hs t ht φ hφ ψ hψ hζe hηe hle ↦ ?_)
    fun ζ hζ η hη s hs φ hφ ψ hψ hζe hηe ↦ ?_
  · obtain ⟨ρ, hρ, hρe⟩ := h.surj s hs ψ hψ
    have hle := (h.le_iff ζ hζ η hη s hs t ht φ hφ ψ hψ hζe hηe).mp hle
    exact ⟨ρ, hρ, hρe, (h.le_iff ρ hρ η hη s hs t ht ψ hψ ψ hψ hρe hηe).mpr
      ⟨hle.1, fun _ h ↦ h, hle.2.2⟩⟩
  · have hχ := hu φ hφ ψ hψ
    obtain ⟨ρ, hρ, hρe⟩ := h.surj s hs _ hχ
    exact ⟨ρ, hρ, (h.le_iff ρ hρ ζ hζ s hs s hs _ hχ φ hφ hρe hζe).mpr
      (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h)),
      (h.le_iff ρ hρ η hη s hs s hs _ hχ ψ hψ hρe hηe).mpr
        (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inr h))⟩

/-- Copies of the poset of finite sequences that avoid narrow sets are locally compatible. -/
theorem Narrow.IsCopy.exists_locallyCompatible {L : ZFSet.{u}}
    (h : Narrow.IsCopy N ZFSet.omega natSeqs L R W e) (hL : L ∈ N) (hW : W ∈ N) (hR : R ∈ N)
    (he : e ∈ N) : ∃ J ∈ N, ∃ V ∈ N, IsCountableIn N J ∧ LocallyCompatible W R J V := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hS : natSeqs.{u} ∈ N := natSeqs_mem
  let F := ZFSet.sep (fun Y ↦ Narrow.IsNarrow ZFSet.omega natSeqs L Y) (powersetIn N ZFSet.omega)
  have hF : F ∈ N := sep_mem_of_definable (by unfold Narrow.IsNarrow; zfdef) (powersetIn_mem hω)
  have hm {Y : ZFSet.{u}} : Y ∈ F ↔ Y ∈ N ∧ Narrow.IsNarrow ZFSet.omega natSeqs L Y :=
    ZFSet.mem_sep.trans ((and_congr_left fun h ↦
      (mem_powersetIn hω).trans (and_iff_left h.1)))
  refine exists_locallyCompatible_of_stems hW hR hF he (fun ξ hξ ↦ ?_)
    (fun ξ hξ η hη ζ hζ ↦ h.trans hξ hη hζ) (fun ζ hζ η hη s hs t ht φ hφ ψ hψ hζe hηe hle ↦ ?_)
    fun ζ hζ η hη s hs φ hφ ψ hψ hζe hηe ↦ ?_
  · obtain ⟨s, hs, Y, hY, hY', hc⟩ := h.total ξ hξ
    exact ⟨s, hs, Y, hm.mpr ⟨hY, hY'⟩, hc⟩
  · obtain ⟨h1, h1'⟩ := hm.mp hφ
    obtain ⟨h2, h2'⟩ := hm.mp hψ
    obtain ⟨ρ, hρ, hρe⟩ := h.surj s hs ψ h2 h2'
    have hle := (h.le_iff ζ hζ η hη s hs t ht φ h1 ψ h2 h1' h2' hζe hηe).mp hle
    exact ⟨ρ, hρ, hρe, (h.le_iff ρ hρ η hη s hs t ht ψ h2 ψ h2 h2' h2' hρe hηe).mpr
      ⟨hle.1, fun _ h ↦ h, hle.2.2⟩⟩
  · obtain ⟨h1, h1'⟩ := hm.mp hφ
    obtain ⟨h2, h2'⟩ := hm.mp hψ
    exact h.exists_common hζ hη hs hs h1 h2 h1' h2' hζe hηe (fun _ h ↦ h) fun _ _ _ _ h ↦ h

namespace Book

variable {M : CTM.{u}} {B : Book M}

/-- Each relation used in the iteration has countable traces, is a copy of Hechler forcing, or is a
copy of a poset of finite sequences with values to avoid, where the sets of values to avoid are
closed under unions. -/
@[expose] def UsesStems (B : Book M) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
    CountableTraces (aleph1In M.carrier) (B.rel hβ K) ∨
    (∃ e ∈ (M.extend _ hK).carrier,
      Hechler.IsCopy (M.extend _ hK).carrier (B.rel hβ K) (aleph1In M.carrier) e) ∨
    ∃ F ∈ (M.extend _ hK).carrier, (∀ φ ∈ F, ∀ ψ ∈ F, φ ∪ ψ ∈ F) ∧
      ∃ e ∈ (M.extend _ hK).carrier, Avoid.IsCopy F (B.rel hβ K) (aleph1In M.carrier) e

/-- An iteration of such posets keeps inseparable steps. -/
theorem UsesStems.keepsSteps (h : B.UsesStems) (I : ZFSet.{u}) : B.KeepsSteps I := by
  intro β hβ _ K hK
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hW := hsub (aleph1In_mem (M := M.carrier))
  have hR : B.rel hβ K ∈ (M.extend _ hK).carrier :=
    fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub (apply_mem_codomain B.func hβ)
      (genericSet_mem_genericExtension _ hK.toIsFilter)
  rcases h β hβ K hK with h | ⟨e, he, h⟩ | ⟨F, hF, hu, e, he, h⟩
  exacts [.inr (.inl h), .inl (h.exists_locallyCompatible hW hR he),
    .inl (h.exists_locallyCompatible hF hu hW hR he)]

/-- In the final model of an iteration of such posets over a model of the continuum hypothesis,
increasing `ω₁`-towers have inseparable steps. -/
theorem UsesStems.inseparableStepsIn (h : B.UsesStems) (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G) : InseparableStepsIn (M.extend _ hG).carrier :=
  (h.keepsSteps ZFSet.omega).inseparableStepsIn omega_mem (hasInjectionIn_refl omega_mem) hCH hG

end Book

end TopologyByExample.Forcing
