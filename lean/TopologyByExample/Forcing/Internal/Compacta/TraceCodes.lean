/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.TraceFilter
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Separating points by small families of reals

Apply the splitting columns test at a point `x` outside the dense sequence. Every
other point `y` has a neighbourhood trace which is contained in some test set outside
the filter of `x`. Otherwise a convergent subsequence would meet disjoint closed
neighbourhoods of `x` and `y` infinitely often. Keeping just the rejected tests
therefore gives a code distinguishing `x` from all other points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

open _root_.TopologyByExample.Forcing.SplittingColumns

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {X τ f x y z T U V C D : ZFSet.{u}}

/-- A limit belongs to the closure of any set visited arbitrarily late. -/
theorem ConvergesAlong.adherent (h : ConvergesAlong τ f T z)
    (hu : ∀ k ∈ ZFSet.omega, ∃ n ∈ T, k ∈ n ∧ apply f n ∈ U) : Adherent τ U z := by
  intro W hW hzW
  obtain ⟨k, hk, he⟩ := h W hW hzW
  obtain ⟨n, hn, hkn, hnu⟩ := hu k hk
  exact ⟨_, hnu, he n hn hkn⟩

/-- Some rejected test for the filter of `x` must be accepted by the filter of `y`. -/
theorem exists_distinguishing_trace (hτ : τ ∈ M) (ht : IsTopology M X τ)
    (hc : Compact M X τ) (hh : Hausdorff X τ) (hf : f ∈ M)
    (hx : x ∈ X) (hy : y ∈ X) (hne : x ≠ y)
    (hs : C ⊆ powersetIn M ZFSet.omega)
    (htest : TestsIn M (traceFilter M τ f x) (convergentIndices M X τ f) C) :
    ∃ E ∈ C, E ∉ traceFilter M τ f x ∧ E ∈ traceFilter M τ f y := by
  obtain ⟨U, hU, hxU, V, hV, hyV, hd⟩ := hc.separate_closures hτ ht hh hx hy hne
  let A := ZFSet.sep (fun n ↦ apply f n ∈ U) ZFSet.omega
  let B := ZFSet.sep (fun n ↦ apply f n ∈ V) ZFSet.omega
  have ha : A ∈ traceFilter M τ f x := mem_traceFilter.mpr
    ⟨(mem_powersetIn omega_mem).mpr ⟨by unfold A; in_model, ZFSet.sep_subset⟩,
      U, hU, hxU, _, ZFSet.omega_zero, fun _ hn _ h ↦ ZFSet.mem_sep.mpr ⟨hn, h⟩⟩
  have hb : B ∈ M := by unfold B; in_model
  by_contra! hn
  obtain ⟨T, hT, hu, hv⟩ := htest A ha B hb ZFSet.sep_subset (by
    intro E hE he
    by_contra h
    exact hn E hE h (mem_traceFilter.mpr ⟨hs hE, V, hV, hyV, _, ZFSet.omega_zero,
      fun _ hn _ h ↦ he (ZFSet.mem_sep.mpr ⟨hn, h⟩)⟩))
  obtain ⟨-, -, z, hz, hconv⟩ := ZFSet.mem_sep.mp hT
  apply hd z hz
  · apply hconv.adherent
    intro k hk
    obtain ⟨n, hn, hkn, hnA⟩ := hu k hk
    exact ⟨n, hn, hkn, (ZFSet.mem_sep.mp hnA).2⟩
  · apply hconv.adherent
    intro k hk
    obtain ⟨n, hn, hkn, hnB⟩ := hv k hk
    exact ⟨n, hn, hkn, (ZFSet.mem_sep.mp hnB).2⟩

/-- The reals in the code all miss the point's filter and together hit all other filters. -/
def TraceCode (M : Set ZFSet.{u}) [TransitiveModel M] (X τ f x D : ZFSet.{u}) : Prop :=
  (∀ E ∈ D, E ∉ traceFilter M τ f x) ∧
    ∀ y ∈ X, x ≠ y → ∃ E ∈ D, E ∈ traceFilter M τ f y

/-- A code determines its point. -/
theorem TraceCode.unique (h : TraceCode M X τ f x D) (h' : TraceCode M X τ f y D)
    (hy : y ∈ X) : x = y := by
  by_contra hn
  obtain ⟨E, hE, he⟩ := h.2 y hy hn
  exact h'.1 E hE he

/-- The splitting columns test supplies a code of size strictly less than continuum. -/
theorem exists_traceCode (h : SplittingColumnsIn M) (hX : X ∈ M) (hτ : τ ∈ M)
    (ht : IsTopology M X τ) (hc : Compact M X τ) (hh : Hausdorff X τ)
    (hsc : SeqCompact M X τ) (hf : f ∈ funsIn M ZFSet.omega X) (hx : x ∈ X)
    (hcl : ClusterAlong τ f ZFSet.omega x) :
    ∃ D ∈ powersetIn M (powersetIn M ZFSet.omega),
      ¬ HasInjectionIn M (powersetIn M ZFSet.omega) D ∧ TraceCode M X τ f x D := by
  have hfM := trans (funsIn_mem omega_mem hX) hf
  have hF := traceFilter_mem hτ hfM (trans hX hx)
  have hK := convergentIndices_mem hX hτ hfM
  obtain ⟨C, hC, hs, hn, he⟩ := h.2 _ hF _ hK (traceFilter_free ht hx hcl)
    ZFSet.sep_subset (hsc.denseFamily hX hf)
  let D := ZFSet.sep (fun E ↦ E ∉ traceFilter M τ f x) C
  have hd : D ∈ M := by unfold D; in_model
  have hds : D ⊆ C := ZFSet.sep_subset
  refine ⟨D, (mem_powersetIn (powersetIn_mem omega_mem)).mpr ⟨hd, fun _ h ↦ hs (hds h)⟩,
    fun hi ↦ hn (hasInjectionIn_trans (powersetIn_mem omega_mem) hd hC hi
      (hasInjectionIn_of_subset hd hds)), fun _ h ↦ (ZFSet.mem_sep.mp h).2, fun y hy hxy ↦ ?_⟩
  obtain ⟨E, hE, hxE, hyE⟩ := exists_distinguishing_trace hτ ht hc hh hfM hx hy hxy hs he
  exact ⟨E, ZFSet.mem_sep.mpr ⟨hE, hxE⟩, hyE⟩

end TopologyByExample.Forcing.Internal
