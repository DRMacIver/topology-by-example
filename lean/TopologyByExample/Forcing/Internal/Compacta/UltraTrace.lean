/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.UltraMaximal
public import TopologyByExample.Forcing.Internal.Compacta.FarRelation
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Ultrafilters at points of a sequence closure

Each point adhering to an internal sequence is represented by an internal
ultrafilter of index sets. In a compact Hausdorff space two distinct points
are distinguished by a far pair belonging to their respective ultrafilters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}
  {x y U z w : ZFSet.{u}}

/-- The ultrafilter `z` converges to `x` along the sequence `f`. -/
def UltraAt (M : Set ZFSet.{u}) [TransitiveModel M] (τ f x z : ZFSet.{u}) : Prop :=
  IsUltraOn ZFSet.omega (powersetIn M ZFSet.omega) (· ∈ z) ∧
    ∀ A ∈ powersetIn M ZFSet.omega, A ∈ z → TraceAdherent τ f A x

derive_zf UltraAt unfolding IsUltraOn

/-- Represent any point in the closure of the range. -/
theorem Space.Sequence.exists_ultraAt (d : S.Sequence) (hx : x ∈ d.range.closure.val) :
    ∃ z ∈ powersetIn M (powersetIn M ZFSet.omega), UltraAt M S.opens d.graph x z := by
  have hR := powersetIn_mem (M := M) omega_mem
  obtain ⟨hx, ha⟩ := d.range.mem_closure_val.mp hx
  let I := ZFSet.sep (fun A ↦ ¬ TraceAdherent S.opens d.graph A x) (powersetIn M ZFSet.omega)
  have hm : I ∈ M := by in_model
  have havoid : ∀ F ∈ finSubsetsIn M (powersetIn M ZFSet.omega), F ⊆ I →
      ∃ n ∈ ZFSet.omega, ∀ A ∈ F, n ∉ A := by
    intro F hf hs
    have ht (A) (hA : A ∈ F) :
        ∃ V ∈ S.opens, x ∈ V ∧ ∀ y ∈ V, ∀ n ∈ A, apply d.graph n ≠ y := by
      obtain ⟨V, hv, hxv, he⟩ := missing_trace (ZFSet.mem_sep.mp (hs hA)).2
      exact ⟨V, hv, hxv, fun _ hy n hn h ↦ he n hn (h.symm ▸ hy)⟩
    obtain ⟨W, hw, hxw, he⟩ := S.topology.finite_refine hx (finite_of_mem_finSubsetsIn hR hf)
      (P := fun A y ↦ ∀ n ∈ A, apply d.graph n ≠ y) ht
    obtain ⟨n, hn, hnw⟩ := d.trace_adherent_iff.mpr ha W hw hxw
    exact ⟨n, hn, fun A hA h ↦ he _ hnw A hA n h rfl⟩
  obtain ⟨J, hj, hs⟩ := FiniteCover.exists_maximal omega_mem hR hm ZFSet.sep_subset havoid
  refine ⟨_, (mem_powersetIn hR).mpr
    ⟨sdiff_mem hR hj.mem, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩,
    isUltraOn_of_maximal omega_mem hj, fun A ha h ↦ ?_⟩
  exact Classical.byContradiction fun hn ↦
    (ZFSet.mem_sdiff.mp h).2 (hs (ZFSet.mem_sep.mpr ⟨ha, hn⟩))

variable {d : S.Sequence}

/-- Neighborhood traces belong to any representing ultrafilter. -/
theorem UltraAt.trace_mem (h : UltraAt M S.opens d.graph x z)
    (hu : U ∈ S.opens) (hx : x ∈ U) : d.trace U ∈ z := by
  have ht := d.trace_mem (trans S.opens_mem hu)
  have hc : ZFSet.omega \ d.trace U ∈ powersetIn M ZFSet.omega :=
    (mem_powersetIn omega_mem).mpr ⟨by in_model, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩
  by_contra hn
  have he := (h.1.2.2 _ ht _ hc (fun _ hi ↦ ZFSet.mem_sdiff.trans (and_iff_right hi))).mpr hn
  obtain ⟨n, hn, hnU⟩ := h.2 _ hc he U hu hx
  exact (ZFSet.mem_sdiff.mp hn).2 (d.mem_trace.mpr ⟨(ZFSet.mem_sdiff.mp hn).1, hnU⟩)

/-- Far pairs distinguish distinct points. -/
theorem UltraAt.eq (h : UltraAt M S.opens d.graph x z) (h' : UltraAt M S.opens d.graph y w)
    (hc : Compact M S.carrier S.opens) (hh : Hausdorff S.carrier S.opens)
    (hx : x ∈ S.carrier) (hy : y ∈ S.carrier)
    (hs : ∀ A ∈ powersetIn M ZFSet.omega, ∀ B ∈ powersetIn M ZFSet.omega,
      ZFSet.pair A B ∈ d.farRelation → A ∈ z → B ∉ w) : x = y := by
  by_contra hn
  obtain ⟨U, hu, hxU, V, hv, hyV, he⟩ :=
    hc.separate_closures S.opens_mem S.topology hh hx hy hn
  have ht := d.trace_mem (trans S.opens_mem hu)
  have ht' := d.trace_mem (trans S.opens_mem hv)
  refine hs _ ht _ ht' (d.mem_farRelation ht ht' ?_) (h.trace_mem hu hxU) (h'.trace_mem hv hyV)
  exact fun a ha hu hv ↦ he a ha (hu.adherent fun _ h ↦ (d.mem_trace.mp h).2)
    (hv.adherent fun _ h ↦ (d.mem_trace.mp h).2)

end TopologyByExample.Forcing.Internal
