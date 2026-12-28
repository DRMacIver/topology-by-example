/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnCover.Supports
public import TopologyByExample.Forcing.HechlerSouslin.Traces

/-!
# Covering rows after a step with countable traces

Let `x` be the rows missed by a new stationary set `S`, all below a countable ordinal.
Take countably many ground-model sets covering `x` such that each old set disjoint from
`x` misses some cover. Press down to one cover missed by stationarily many columns of `S`.
All columns missing this cover form an old stationary set to which the inductive
hypothesis applies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Book CccPrecaliber IndependentSplitting

/-- For each new subset of a countable ordinal `α`, countably many old subsets of `α`
separate it from all old sets disjoint from it. -/
def HasOrdinalTraceCovers (N N' : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∀ α ∈ aleph1In N, ∀ x ∈ N', ∃ E ∈ N, ∃ δ ∈ aleph1In N, ∀ A ∈ N,
    (∀ d ∈ A, d ∈ α ∧ d ∉ x) → ∃ ζ ∈ δ, (∀ d ∈ α, d ∈ x → ZFSet.pair ζ d ∈ E) ∧
      ∀ d ∈ A, ZFSet.pair ζ d ∉ E

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] {W α S : ZFSet.{u}}

theorem ReflectsColumns.of_traceCovers (hW : W ∈ N) (hα : α ∈ aleph1In N')
    (hN : N ⊆ N') (h1 : aleph1In N' = aleph1In N) (ht : HasOrdinalTraceCovers N N')
    (hS : S ∈ N') (hSs : IsStationaryIn N' S) : ReflectsColumns N W α S := by
  have hO := aleph1In_mem (M := N)
  have hW' := hN hW
  rw [h1] at hα
  have hαN := trans hO hα
  have hα' := hN hαN
  let x := ZFSet.sep (fun d ↦ ¬ MeetsColumn W d S) α
  have hx : x ∈ N' := sep_mem_of_definable (by unfold MeetsColumn; tvdef) hα'
  obtain ⟨E, hE, δ, hδ, hsep⟩ := ht α hα x hx
  have hE' := hN hE
  have hδ' : δ ∈ aleph1In N' := h1.symm ▸ hδ
  obtain ⟨ζ, hζ, hst⟩ := hSs.press_countable hS (trans aleph1In_mem hδ')
    (isCountableIn_of_mem_aleph1In hδ') (R := fun ζ γ ↦
      (∀ d ∈ x, ZFSet.pair ζ d ∈ E) ∧ ∀ d ∈ α, ZFSet.pair d γ ∈ W → ZFSet.pair ζ d ∉ E)
      (by tvdef) fun γ hγ ↦ by
        have hγO : γ ∈ aleph1In N := h1 ▸ hSs.1 hγ
        have hγN := trans hO hγO
        obtain ⟨ζ, hζ, hin, hout⟩ := hsep (ZFSet.sep (fun d ↦ ZFSet.pair d γ ∈ W) α)
          (sep_mem_of_definable (by tvdef) hαN) fun d hd ↦
            let ⟨hd, h⟩ := ZFSet.mem_sep.mp hd
            ⟨hd, fun hd' ↦ (ZFSet.mem_sep.mp hd').2 ⟨γ, hγ, h⟩⟩
        exact ⟨ζ, hζ, fun d hd ↦ hin d (ZFSet.mem_sep.mp hd).1 hd,
          fun d hd h ↦ hout d (ZFSet.mem_sep.mpr ⟨hd, h⟩)⟩
  have hζN := trans hO (mem_aleph1_trans hζ hδ)
  let T := ZFSet.sep (fun γ ↦ ∀ d ∈ α, ZFSet.pair d γ ∈ W → ZFSet.pair ζ d ∉ E) (aleph1In N)
  have hT : T ∈ N := sep_mem_of_definable (by tvdef) hO
  have hTs : IsStationaryIn N T := isStationaryIn_down hN h1 hst
    (fun γ hγ ↦ ZFSet.mem_sep.mpr ⟨h1 ▸ hst.1 hγ, (ZFSet.mem_sep.mp hγ).2.2⟩) ZFSet.sep_subset
  obtain ⟨γ, hγ, -⟩ := hst.2 _ (isClubIn_above zero_mem_aleph1).1
    (isClubIn_above zero_mem_aleph1).2
  refine ⟨T, hT, hTs, fun d hdα ⟨η, hη, h⟩ ↦ ?_⟩
  by_contra hn
  exact (ZFSet.mem_sep.mp hη).2 d hdα h
    ((ZFSet.mem_sep.mp hγ).2.1 d (ZFSet.mem_sep.mpr ⟨hdα, hn⟩))

theorem ColumnCover.of_traceCovers (hc : ColumnCover N W)
    (hW : W ∈ N) (hb : BoundedMisses N' W) (hN : N ⊆ N') (h1 : aleph1In N' = aleph1In N)
    (ht : HasOrdinalTraceCovers N N') : ColumnCover N' W := by
  intro S hS hSs
  obtain ⟨α, hα, hm⟩ := hb S hS hSs
  exact (ReflectsColumns.of_traceCovers hW hα hN h1 ht hS hSs).cover hc hN h1 hm

theorem Book.ordinalTraceCovers {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {β : ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G) (hβ : β ∈ aleph2In M.carrier)
    (hg : B.Good β) (ht : CountableTraces (aleph1In M.carrier) (B.rel hβ (B.res G β))) :
    HasOrdinalTraceCovers (St hG (B.index_lt hβ)) (St hG (B.index_succ hβ)) := by
  intro α hα x hx
  rw [aleph1_st] at hα ⊢
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have key : ∀ K, B.res (B.res G (insert β β)) β = K → ∀ hK : IsGeneric (B.poset hil) K,
      CountableTraces (aleph1In M.carrier) (B.rel hβ K) →
        ∃ E ∈ (M.extend _ hK).carrier, ∃ δ ∈ aleph1In M.carrier,
          ∀ A ∈ (M.extend _ hK).carrier, (∀ d ∈ A, d ∈ α ∧ d ∉ x) →
            ∃ ζ ∈ δ, (∀ d ∈ α, d ∈ x → ZFSet.pair ζ d ∈ E) ∧ ∀ d ∈ A, ZFSet.pair ζ d ∉ E := by
    rintro K rfl hK ht
    exact exists_trace_cover hβ hg (res_gen hG hi) hK ht (trans aleph1In_mem hα)
      (isCountableIn_of_mem_aleph1In hα) hx
  exact key _ (res_res hi hil hs) (res_gen hG hil) ht

end TopologyByExample.Forcing
