/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Lattice
public import TopologyByExample.Forcing.Examples.NSVGammaNDefs
public import TopologyByExample.Forcing.Layer029
public import TopologyByExample.Wip.EightModels.Iteration.Iterand
public import TopologyByExample.Wip.EightModels.Mixed.Fusion

/-!
# Coherent families of patterns are thin

Let `T` be a coherent family of patterns which is ccc when ordered by reverse inclusion. The trace
on a countable elementary submodel `K` of a pattern defined at all stages in `K` is a generic
filter over `K`. Two such traces come from patterns with finitely many differences in `K`, so
there are only countably many of them.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit TreePoset NoNewReals

/-- A coherent family `T` of functions on countable subsets of `S`. Unlike `IsPatternsIn`, this
does not ask that all restrictions in the model belong to `T`, so that it can hold in an extension
of the model in which the patterns were constructed. -/
structure IsCoherentFamily (V : Set ZFSet.{u}) [TransitiveModel V] (S T : ZFSet.{u}) : Prop where
  isFunction : ∀ t ∈ T, IsFunction t
  dom_subset : ∀ t ∈ T, dom t ⊆ S
  countable : ∀ t ∈ T, IsCountableIn V (dom t)
  union : ∀ s ∈ T, ∀ t ∈ T, IsFunction (s ∪ t) → s ∪ t ∈ T
  cover : ∀ t ∈ T, ∀ C ∈ V, C ⊆ S → IsCountableIn V C → ∃ s ∈ T, t ⊆ s ∧ C ⊆ dom s
  coherent : ∀ s ∈ T, ∀ t ∈ T,
    {ξ | ∃ x y, ZFSet.pair ξ x ∈ s ∧ ZFSet.pair ξ y ∈ t ∧ x ≠ y}.Finite

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {C K S θ v v₀ : ZFSet.{u}}

/-- Patterns form a coherent family. -/
theorem isCoherentFamily_of_patterns {T : ZFSet.{u}} (h : IsPatternsIn V S T) :
    IsCoherentFamily V S T :=
  ⟨h.isFunction, h.dom_subset, h.countable, h.union, h.cover, h.coherent⟩

/-- Two patterns defined at all stages of `K` differ at finitely many elements of `K`. -/
theorem finite_diff (hT : IsCoherentFamily V S Q.P) (hv : v ∈ Q.P) (hv₀ : v₀ ∈ Q.P)
    (hK : ∀ ξ x, ZFSet.pair ξ x ∈ K → ξ ∈ K) (hC : K ∩ S ⊆ dom v) (hC₀ : K ∩ S ⊆ dom v₀) :
    Set.Finite {c | c ∈ K ∧ ¬ (c ∈ v ↔ c ∈ v₀)} := by
  have hs {t} (ht : t ∈ Q.P) (ξ : ZFSet.{u}) :
      Set.Finite {c | c ∈ t ∧ ∃ x, c = ZFSet.pair ξ x} :=
    Set.Subsingleton.finite fun c hc d hd ↦ by
      obtain ⟨hc, x, rfl⟩ := hc
      obtain ⟨hd, y, rfl⟩ := hd
      rw [(hT.isFunction t ht).2 ξ x y hc hd]
  refine (Set.Finite.biUnion (hT.coherent v hv v₀ hv₀)
    fun ξ _ ↦ (hs hv ξ).union (hs hv₀ ξ)).subset ?_
  rintro c ⟨hcK, hne⟩
  by_cases hc : c ∈ v
  · have hc₀ : c ∉ v₀ := fun h ↦ hne ⟨fun _ ↦ h, fun _ ↦ hc⟩
    obtain ⟨ξ, x, rfl⟩ := (hT.isFunction v hv).1 c hc
    obtain ⟨y, hy⟩ := mem_dom.mp (hC₀ (ZFSet.mem_inter.mpr
      ⟨hK ξ x hcK, hT.dom_subset v hv (mem_dom.mpr ⟨x, hc⟩)⟩))
    exact Set.mem_biUnion (x := ξ) ⟨x, y, hc, hy, fun h ↦ hc₀ (h ▸ hy)⟩ (.inl ⟨hc, x, rfl⟩)
  · have hc₀ : c ∈ v₀ := by
      by_contra h
      exact hne ⟨fun h' ↦ (hc h').elim, fun h' ↦ (h h').elim⟩
    obtain ⟨ξ, x, rfl⟩ := (hT.isFunction v₀ hv₀).1 c hc₀
    obtain ⟨y, hy⟩ := mem_dom.mp (hC (ZFSet.mem_inter.mpr
      ⟨hK ξ x hcK, hT.dom_subset v₀ hv₀ (mem_dom.mpr ⟨x, hc₀⟩)⟩))
    exact Set.mem_biUnion (x := ξ) ⟨y, x, hy, hc₀, fun h ↦ hc (h ▸ hy)⟩ (.inr ⟨hc₀, x, rfl⟩)

/-- The trace of a pattern defined at all stages of the submodel is a generic filter. -/
theorem isFilt_trace (hQ : HasCCC V Q) (hT : IsCoherentFamily V S Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ q ⊆ p) (hK : Model V θ K) (hPK : Q.P ∈ K)
    (hLK : Q.le ∈ K) (hv : v ∈ Q.P) (hC : K ∩ S ⊆ dom v) :
    IsFilt Q K (ZFSet.sep (fun q ↦ q ⊆ v) (Q.P ∩ K)) := by
  have hm {q} : q ∈ ZFSet.sep (fun q ↦ q ⊆ v) (Q.P ∩ K) ↔ (q ∈ Q.P ∧ q ∈ K) ∧ q ⊆ v := by
    rw [ZFSet.mem_sep, ZFSet.mem_inter]
  refine ⟨fun q hq ↦ (hm.mp hq).1, fun q hq r hr hqr ↦ ?_, fun p hp q hq ↦ ?_, fun D hD hDs hd ↦ ?_⟩
  · obtain ⟨-, hrP, hrq⟩ := (hle _ _).mp hqr
    exact hm.mpr ⟨⟨hrP, hr⟩, fun _ h ↦ (hm.mp hq).2 (hrq h)⟩
  · obtain ⟨⟨hpP, hpK⟩, hpv⟩ := hm.mp hp
    obtain ⟨⟨hqP, hqK⟩, hqv⟩ := hm.mp hq
    have huv : p ∪ q ⊆ v := fun _ h ↦ (ZFSet.mem_union.mp h).elim (@hpv _) (@hqv _)
    have hf := hT.isFunction v hv
    have hu : p ∪ q ∈ Q.P := hT.union p hpP q hqP ⟨fun c hc ↦ hf.1 c (huv hc),
      fun a b b' h h' ↦ hf.2 a b b' (huv h) (huv h')⟩
    have hpq : ({p, q} : ZFSet.{u}) ∈ K := hK.finite_mem hPK
      ((Set.toFinite ({p, q} : Set ZFSet.{u})).subset fun x hx ↦ by
        exact ZFSet.mem_pair.mp hx) fun x hx ↦ by
          rcases ZFSet.mem_pair.mp hx with rfl | rfl
          exacts [hpK, hqK]
    have huK : p ∪ q ∈ K := hK.sUnion_mem hpq
    exact ⟨p ∪ q, hm.mpr ⟨⟨hu, huK⟩, huv⟩,
      (hle _ _).mpr ⟨hu, hpP, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
      (hle _ _).mpr ⟨hu, hqP, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩
  · obtain ⟨d, hdD, hdK, r, hrv, hrd⟩ := exists_meet_poset hQ hK hPK hLK hD hDs hd hv
    obtain ⟨hr, -, hvr⟩ := (hle _ _).mp hrv
    obtain ⟨-, hdP, hdr⟩ := (hle _ _).mp hrd
    refine ⟨d, hdD, hm.mpr ⟨⟨hdP, hdK⟩, fun c hc ↦ ?_⟩⟩
    obtain ⟨ξ, x, rfl⟩ := (hT.isFunction d hdP).1 c hc
    have hξ : ξ ∈ dom d := mem_dom.mpr ⟨x, hc⟩
    obtain ⟨y, hy⟩ := mem_dom.mp (hC (ZFSet.mem_inter.mpr ⟨hK.countable_subset
      (model_dom_mem hK hdK) (hT.countable d hdP) hξ, hT.dom_subset d hdP hξ⟩))
    rwa [(hT.isFunction r hr).2 ξ x y (hdr hc) (hvr hy)]

/-- **Patterns are thin.** A ccc poset consisting of a coherent family of patterns ordered by
reverse inclusion is thin. -/
theorem thin_of_patterns (hQ : HasCCC V Q) (hS : S ∈ V) (hT : IsCoherentFamily V S Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ q ⊆ p) : Thin V Q := by
  intro θ K hK hPK hLK
  have hKV := hK.elem.1
  have hCV := inter_mem hKV hS
  have hCc : IsCountableIn V (K ∩ S) := isCountableIn_of_subset hCV hKV
    (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hK.elem.2.1
  have hcov (u) (hu : u ∈ Q.P) := hT.cover u hu _ hCV (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hCc
  obtain ⟨v₀, hv₀, -, hC₀⟩ := hcov Q.one Q.one_mem_P
  have hv₀V := trans Q.P_mem hv₀
  -- the parts in `K` of the patterns defined at all stages of `K`
  let W := ZFSet.sep (fun w ↦ ∃ v ∈ Q.P, (∀ ξ ∈ K ∩ S, ξ ∈ dom v) ∧ (∀ c ∈ w, c ∈ v) ∧
    ∀ c ∈ K, c ∈ v → c ∈ w) (powersetIn V K)
  have hW : W ∈ V := sep_mem_of_definable (((PureDelta0.bex 1 ((PureDelta0.ball 4
    (PureDelta0.mem_dom 0 1)).and ((PureDelta0.ball 1 (PureDelta0.mem 0 1)).and (.ball 3
      ((PureDelta0.mem 0 1).imp (PureDelta0.mem 0 2)))))).toDefinable1 (M := V) [Q.P, K, K ∩ S]
        (by simp [Q.P_mem, hKV, hCV])).of_iff fun _ _ ↦ Iff.rfl) (powersetIn_mem hKV)
  have hWm {w} (hw : w ∈ W) : ∃ v ∈ Q.P, K ∩ S ⊆ dom v ∧ w = v ∩ K := by
    obtain ⟨hwK, v, hv, hC, h₁, h₂⟩ := ZFSet.mem_sep.mp hw
    exact ⟨v, hv, hC, ZFSet.ext fun c ↦ ⟨fun h ↦ ZFSet.mem_inter.mpr
      ⟨h₁ c h, ((mem_powersetIn hKV).mp hwK).2 h⟩, fun h ↦ h₂ c (ZFSet.mem_inter.mp h).2
        (ZFSet.mem_inter.mp h).1⟩⟩
  have hWi {v} (hv : v ∈ Q.P) (hC : K ∩ S ⊆ dom v) : v ∩ K ∈ W := ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn hKV).mpr ⟨inter_mem (trans Q.P_mem hv) hKV,
      fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩, v, hv, fun _ h ↦ hC h,
        fun _ h ↦ (ZFSet.mem_inter.mp h).1, fun _ h h' ↦ ZFSet.mem_inter.mpr ⟨h', h⟩⟩
  have hfin : b3FinSubsetsIn V K ∈ V := b3FinSubsetsIn_mem hKV
  have hWc : IsCountableIn V W := by
    refine isCountableIn_of_hasInjectionIn hW hfin (hasInjectionIn_of_uniqueCode hW hfin
      (R := fun w s ↦ ∀ c ∈ K, c ∈ s ↔ ¬ (c ∈ w ↔ c ∈ v₀)) (((PureDelta0.ball 2
        ((PureDelta0.mem 0 2).iff ((PureDelta0.mem 0 1).iff (PureDelta0.mem 0 4)).not)).toDefinable2
          (M := V) [K, v₀] (by simp [hKV, hv₀V])).of_iff fun _ _ ↦ Iff.rfl) (fun w hw ↦ ?_)
            fun w hw w' hw' s _ h h' ↦ ?_) (isCountableIn_nsvFinSubsetsIn hKV hK.elem.2.1)
    · obtain ⟨v, hv, hC, rfl⟩ := hWm hw
      have hm {c} (hc : c ∈ K) : ¬ (c ∈ v ∩ K ↔ c ∈ v₀) ↔ ¬ (c ∈ v ↔ c ∈ v₀) := by
        rw [ZFSet.mem_inter, and_iff_left hc]
      refine ⟨ZFSet.sep (fun c ↦ ¬ (c ∈ v ∩ K ↔ c ∈ v₀)) K, (mem_finSubsetsIn_iff hKV).mpr
        ⟨ZFSet.sep_subset, (finite_diff hT hv hv₀ (fun ξ x h ↦ (hK.unpair h).1) hC hC₀).subset
          fun c hc ↦ ?_⟩, fun c hc ↦ by rw [ZFSet.mem_sep, and_iff_right hc]⟩
      obtain ⟨hcK, hc⟩ := ZFSet.mem_sep.mp hc
      exact ⟨hcK, (hm hcK).mp hc⟩
    · obtain ⟨v, -, -, rfl⟩ := hWm hw
      obtain ⟨v', -, -, rfl⟩ := hWm hw'
      ext c
      by_cases hc : c ∈ K
      · have := (h c hc).symm.trans (h' c hc)
        tauto
      · exact ⟨fun h ↦ (hc (ZFSet.mem_inter.mp h).2).elim,
          fun h ↦ (hc (ZFSet.mem_inter.mp h).2).elim⟩
  let H (w : ZFSet.{u}) := ZFSet.sep (fun q ↦ q ⊆ w) (Q.P ∩ K)
  have hPKV := inter_mem Q.P_mem hKV
  have hHV {w} (hw : w ∈ V) : H w ∈ V := sep_mem_of_definable (((PureDelta0.subset 0 1).toDefinable1
    (M := V) [w] (by simpa using hw)).of_iff fun _ _ ↦ Iff.rfl) hPKV
  have hd : Definable2 V (fun w y ↦ (∀ q ∈ y, q ∈ Q.P ∩ K ∧ q ⊆ w) ∧
      ∀ q ∈ Q.P ∩ K, q ⊆ w → q ∈ y) :=
    (((PureDelta0.ball 1 ((PureDelta0.mem 0 3).and (PureDelta0.subset 0 1))).and (.ball 2
      ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 2)))).toDefinable2 (M := V) [Q.P ∩ K]
        (by simpa using hPKV)).of_iff fun _ _ ↦ Iff.rfl
  have hHi (w) : (∀ q ∈ H w, q ∈ Q.P ∩ K ∧ q ⊆ w) ∧ ∀ q ∈ Q.P ∩ K, q ⊆ w → q ∈ H w :=
    ⟨fun _ h ↦ ZFSet.mem_sep.mp h, fun _ h h' ↦ ZFSet.mem_sep.mpr ⟨h, h'⟩⟩
  have hHu {w y} (h : (∀ q ∈ y, q ∈ Q.P ∩ K ∧ q ⊆ w) ∧ ∀ q ∈ Q.P ∩ K, q ⊆ w → q ∈ y) : y = H w :=
    ZFSet.ext fun q ↦ ⟨fun hq ↦ ZFSet.mem_sep.mpr (h.1 q hq),
      fun hq ↦ h.2 q (ZFSet.mem_sep.mp hq).1 (ZFSet.mem_sep.mp hq).2⟩
  have hHe {v} : H (v ∩ K) = ZFSet.sep (fun q ↦ q ⊆ v) (Q.P ∩ K) := by
    ext q
    simp only [H, ZFSet.mem_sep, ZFSet.mem_inter]
    refine and_congr_right fun hq ↦ ⟨fun h c hc ↦ (ZFSet.mem_inter.mp (h hc)).1,
      fun h c hc ↦ ZFSet.mem_inter.mpr ⟨h hc, ?_⟩⟩
    obtain ⟨hqP, hqK⟩ := hq
    have hf := hT.isFunction q hqP
    obtain ⟨ξ, x, rfl⟩ := hf.1 c hc
    have hξ : ξ ∈ K := hK.countable_subset (model_dom_mem hK hqK) (hT.countable q hqP)
      (mem_dom.mpr ⟨x, hc⟩)
    obtain ⟨_, hcK, hc', _, y, rfl, rfl⟩ := hK.witness hqK (P := fun c ↦ ∃ η y,
        c = ZFSet.pair η y ∧ η = ξ) (.bex_pair 0 (PureDelta0.eq 1 3)) [ξ] (by simpa using hξ)
      (fun _ _ ↦ Iff.rfl) ⟨_, hc, ξ, x, rfl, rfl⟩
    rwa [hf.2 _ _ _ hc hc']
  obtain ⟨𝓗, h𝓗, h𝓗c, hm⟩ := exists_countable_image hd hW hWc fun w hw ↦
    ⟨H w, ⟨hHV (trans hW hw), hHi w⟩, fun y hy ↦ hHu hy.2⟩
  refine ⟨𝓗, h𝓗, h𝓗c, fun h hh ↦ ?_, fun u hu ↦ ?_⟩
  · obtain ⟨-, w, hw, h'⟩ := (hm h).mp hh
    obtain ⟨v, hv, hC, rfl⟩ := hWm hw
    rw [hHu h', hHe]
    exact isFilt_trace hQ hT hle hK hPK hLK hv hC
  · obtain ⟨v, hv, huv, hC⟩ := hcov u hu
    refine ⟨v, (hle _ _).mpr ⟨hv, hu, huv⟩, H (v ∩ K), (hm _).mpr
      ⟨hHV (trans hW (hWi hv hC)), _, hWi hv hC, hHi _⟩, fun q ↦ ?_⟩
    rw [hHe, ZFSet.mem_sep, ZFSet.mem_inter, hle]
    exact and_congr_right fun hq ↦ ⟨fun h ↦ ⟨hv, hq.1, h⟩, fun h ↦ h.2.2⟩

end TopologyByExample.Forcing.EightModels.Mixed
