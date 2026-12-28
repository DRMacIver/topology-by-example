/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sorted.Drops
public import TopologyByExample.Forcing.Sorted.Places
public import TopologyByExample.Forcing.Sorted.Stages

/-!
# Reflection of stationary families to an earlier stage

Across an iteration of sorted orders, the graph of a function can be reflected on a stationary
subset while respecting the restrictions on first differences or on finite sets of places.
Both restrictions are inherited by every subfamily, and both use the same limit-stage argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Sorted

open TransitiveModel Book CccPrecaliber IndependentSplitting

variable {N T : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel T]
  {M : CTM.{u}} {U : BookFrame M} {B : Book M U} {G : Set ZFSet.{u}}
  {α β ζ A F E S δ f 𝒦 : ZFSet.{u}}

/-- Unboundedness of a family of finite sets is absolute when `ω₁` is preserved.
The family itself need not belong to the smaller model. -/
theorem unbounded_congr (hN : N ⊆ T) (h1 : aleph1In T = aleph1In N) :
    IsUnbounded T 𝒦 ↔ IsUnbounded N 𝒦 := by
  have hfin : finSubsetsIn T (aleph1In T) = finSubsetsIn N (aleph1In N) := by
    rw [h1, finSubsetsIn_eq_of_subset hN aleph1In_mem]
  exact ⟨fun h ↦ ⟨hfin ▸ h.subset, h1 ▸ h.exists_above⟩,
    fun h ↦ ⟨hfin.symm ▸ h.subset, h1.symm ▸ h.exists_above⟩⟩

variable (hG : IsGeneric (B.poset B.index_top) G)
  (hsort : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, SortedAt hG hβ)

include hsort

/-- The graph can be enlarged in an earlier model on a stationary subfamily without changing
the allowed first differences. -/
theorem reflect_drops_to [Book.Ccc B] (hα : α ∈ aleph2In M.carrier) (hζ : B.Index ζ) (hs : ζ ⊆ α)
    (hS : S ∈ St hG hζ) (hE : E ∈ St hG hζ) (hδ : δ ∈ St hG hζ)
    (hF : F ∈ St hG (B.index_lt hα))
    (hFs : F ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) (hFE : Allows S E δ F)
    (hf : f ∈ St hG B.index_top) (hA : A ∈ St hG B.index_top)
    (hAs : IsStationaryIn (St hG B.index_top) A) (hFA : Follows F f A)
    (hloc : ∀ u ∈ A, ∀ t, ZFSet.pair u t ∈ f → Local S δ u t) :
    ∃ F' ∈ St hG hζ, F' ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      Allows S E δ F' ∧ ∃ A' ∈ St hG B.index_top, A' ⊆ A ∧
        IsStationaryIn (St hG B.index_top) A' ∧ Follows F' f A' := by
  have ht := B.index_top
  have h1 := aleph1_st hG ht
  refine descend_stages (fun _ h ↦ ∃ F' ∈ St hG h,
    F' ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      Allows S E δ F' ∧ ∃ A' ∈ St hG ht, A' ⊆ A ∧ IsStationaryIn (St hG ht) A' ∧ Follows F' f A')
    hζ ?_ ?_ hα hs ⟨F, hF, hFs, hFE, A, hA, fun _ h ↦ h, hAs, hFA⟩
  · rintro β hβ hζβ ⟨F, hF, hFs, hFE, A', hA', hsub, hAs, hFA⟩
    obtain ⟨P, R, H, hX, hH, C, Cl, Bd, h⟩ := hsort β hβ
    have h1β := aleph1_st hG (B.index_lt hβ)
    have hN := st_mono hG (B.index_lt hβ) hζ hζβ
    obtain ⟨F', hF', hFs', hFE', A'', hA'', hsub', h'⟩ := reflect_drops h hX
      (st_mono hG ht (B.index_succ hβ) (B.index_subset (B.index_succ hβ))) (h1.trans h1β.symm) hH
      (hN hS) (hN hE) (hN hδ) hF (h1β.symm ▸ hFs) hFE hf hA' hAs hFA
      fun u hu ↦ hloc u (hsub hu)
    exact ⟨F', hF', h1β ▸ hFs', hFE', A'', hA'', fun _ h ↦ hsub (hsub' h), h'⟩
  · rintro α hα hl hζα ⟨F, hF, hFs, hFE, A', hA', hsub, hAs, hFA⟩
    obtain ⟨ξ, hξ, hζξ, Y, hY, σ, hσ, hT, A'', hA'', hsub', hst, hp⟩ :=
      late_follows hG hα hl hζα hF hFs hf hA' hAs hFA (Φ := fun _ _ ↦ True)
        (by tvdef) (by intros; trivial) fun _ _ ↦
          ⟨_, (res_gen hG (B.index_lt hα)).one_mem, trivial⟩
    have hα' := B.index_lt hα
    have hξ' := B.index_of_mem hα' hξ
    have h1ξ := aleph1_st hG hξ'
    have hN := st_mono hG hξ' hζ ((B.index_ordinal hξ').isTransitive _ hζξ)
    obtain ⟨F', hF', hFs', hFE', A₁, hA₁, hsub₁, h'⟩ := reflect_drops_supports
      (isGenExt_quot hG hξ' hα' (B.subset_of_mem hα' hξ)) hσ
      (st_mono hG ht hξ' (B.index_subset hξ')) (h1.trans h1ξ.symm)
      (hN hS) (hN hE) (hN hδ) (ground_subset hG hξ' hY) (h1ξ.symm ▸ hT) hFE hf hA'' hst
      (fun u hu ↦ hloc u (hsub (hsub' hu))) fun u hu ↦
        let ⟨p, hp, h₁, h₂, _⟩ := hp u hu
        ⟨p, hp, h₁, h1ξ.symm ▸ h₂⟩
    exact ⟨ξ, hξ, hζξ, F', hF', h1ξ ▸ hFs', hFE', A₁, hA₁,
      fun _ h ↦ hsub (hsub' (hsub₁ h)), h'⟩

/-- Reflect an unbounded family of finite tests together with a stationary subgraph.
The allowed places are fixed, but the reflecting tests may be larger. -/
theorem reflect_places_to [Book.Ccc B] (hα : α ∈ aleph2In M.carrier) (hζ : B.Index ζ) (hs : ζ ⊆ α)
    (hE : E ∈ St hG hζ) (hF : F ∈ St hG (B.index_lt hα))
    (hFs : F ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (h𝒦 : 𝒦 ∈ St hG (B.index_lt hα)) (hU : IsUnbounded M.carrier 𝒦) (hFE : Meets E 𝒦 F)
    (hf : f ∈ St hG B.index_top) (hA : A ∈ St hG B.index_top)
    (hAs : IsStationaryIn (St hG B.index_top) A) (hFA : Follows F f A) :
    ∃ F' ∈ St hG hζ, ∃ 𝒦' ∈ St hG hζ,
      F' ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        IsUnbounded M.carrier 𝒦' ∧ Meets E 𝒦' F' ∧ ∃ A' ∈ St hG B.index_top, A' ⊆ A ∧
          IsStationaryIn (St hG B.index_top) A' ∧ Follows F' f A' := by
  have ht := B.index_top
  have h1 := aleph1_st hG ht
  have hO := aleph1In_mem (M := M.carrier)
  have hB := finSubsetsIn_mem hO
  have hOT := ground_subset hG ht hO
  have hBT := ground_subset hG ht hB
  refine descend_stages (fun _ h ↦ ∃ F' ∈ St hG h, ∃ 𝒦' ∈ St hG h,
    F' ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      IsUnbounded M.carrier 𝒦' ∧ Meets E 𝒦' F' ∧ ∃ A' ∈ St hG ht, A' ⊆ A ∧
        IsStationaryIn (St hG ht) A' ∧ Follows F' f A')
    hζ ?_ ?_ hα hs ⟨F, hF, 𝒦, h𝒦, hFs, hU, hFE, A, hA, fun _ h ↦ h, hAs, hFA⟩
  · rintro β hβ hζβ ⟨F, hF, 𝒦, h𝒦, hFs, hU, hFE, A', hA', hsub, hAs, hFA⟩
    obtain ⟨P, R, H, hX, hH, C, Cl, Bd, h⟩ := hsort β hβ
    have h1β := aleph1_st hG (B.index_lt hβ)
    have hN := st_mono hG (B.index_lt hβ) hζ hζβ
    have hu := unbounded_congr (𝒦 := 𝒦) (ground_subset hG (B.index_lt hβ)) h1β
    obtain ⟨F', hF', 𝒦', h𝒦', hFs', hU', hFE', A'', hA'', hsub', h'⟩ := reflect_places h hX
      (st_mono hG ht (B.index_succ hβ) (B.index_subset (B.index_succ hβ))) (h1.trans h1β.symm) hH
      (hN hE) hF (h1β.symm ▸ hFs) h𝒦 (hu.mpr hU) hFE hf hA' hAs hFA
    exact ⟨F', hF', 𝒦', h𝒦', h1β ▸ hFs',
      (unbounded_congr (ground_subset hG (B.index_lt hβ)) h1β).mp hU', hFE',
      A'', hA'', fun _ h ↦ hsub (hsub' h), h'⟩
  · rintro α hα hl hζα ⟨F, hF, 𝒦, h𝒦, hFs, hU, hFE, A', hA', hsub, hAs, hFA⟩
    have hα' := B.index_lt hα
    obtain ⟨Z, hZ, hZT⟩ := exists_stage_table hG hα' h𝒦 hB
    have hZm := ground_subset hG ht hZ
    obtain ⟨ξ, hξ, hζξ, Y, hY, σ, hσ, hT, A'', hA'', hsub', hst, hp⟩ :=
      late_follows hG hα hl hζα hF hFs hf hA' hAs hFA (Φ := fun p u ↦
        ∃ K ∈ finSubsetsIn M.carrier (aleph1In M.carrier), (∀ q ∈ K, q ∉ u) ∧ ZFSet.pair p K ∈ Z)
        (by tvdef) (fun p hp q hq h u ⟨K, hK, hKu, hKZ⟩ ↦
          ⟨K, hK, hKu, (hZT _).mono p hp.2 q hq.2 K h hKZ⟩) fun u hu ↦ by
          obtain ⟨K, hK, hKu⟩ := hU.exists_above u (h1 ▸ hAs.1 hu)
          obtain ⟨p, hp, hpK⟩ := ((hZT ∅).mem_iff _ (hU.subset hK)).mp hK
          exact ⟨p, hp, K, hU.subset hK, hKu, hpK⟩
    have hξ' := B.index_of_mem hα' hξ
    have h1ξ := aleph1_st hG hξ'
    have hfin : finSubsetsIn (St hG hξ') (aleph1In (St hG hξ')) =
        finSubsetsIn M.carrier (aleph1In M.carrier) := by
      rw [h1ξ, finSubsetsIn_eq_of_subset (ground_subset hG hξ') hO]
    have hN := st_mono hG hξ' hζ ((B.index_ordinal hξ').isTransitive _ hζξ)
    obtain ⟨F', hF', 𝒦', h𝒦', hFs', hU', hFE', A₁, hA₁, hsub₁, h'⟩ :=
      reflect_places_supports (f := f) (isGenExt_quot hG hξ' hα' (B.subset_of_mem hα' hξ)) hσ
        (st_mono hG ht hξ' (B.index_subset hξ')) (h1.trans h1ξ.symm) (hN hE)
        (ground_subset hG hξ' hY) (ground_subset hG hξ' hZ) (h1ξ.symm ▸ hT)
        (hfin.symm ▸ hZT _) hFE hA'' hst (by rw [hfin, h1ξ]; exact hp)
    exact ⟨ξ, hξ, hζξ, F', hF', 𝒦', h𝒦', h1ξ ▸ hFs',
      (unbounded_congr (ground_subset hG hξ') h1ξ).mp hU', hFE', A₁, hA₁,
      fun _ h ↦ hsub (hsub' (hsub₁ h)), h'⟩

end TopologyByExample.Forcing.Sorted
