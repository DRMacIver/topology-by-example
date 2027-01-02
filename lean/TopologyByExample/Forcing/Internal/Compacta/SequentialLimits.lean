/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.BasicFormula
public import TopologyByExample.Forcing.Internal.Compacta.ClosedSequences
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Definability.Choice

/-!
# Sequential closedness and subsequences

A set containing the limits of its sequences contains the limits along any infinite
set of indices in the model. Selecting for each integer some later term from these
indices gives a sequence converging along all of ω.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}
  {X τ Y Z A f x y : ZFSet.{u}}

/-- Sequential closedness computed inside the model. -/
def SeqClosed (M : Set ZFSet.{u}) [TransitiveModel M] (X τ Y : ZFSet.{u}) : Prop :=
  ∀ f ∈ funsIn M ZFSet.omega Y, ∀ x ∈ X, ConvergesAlong τ f ZFSet.omega x → x ∈ Y

derive_zf SeqClosed

/-- In a Hausdorff space an infinite subsequence has at most one limit. -/
theorem ConvergesAlong.unique (hx : ConvergesAlong τ f A x) (hy : ConvergesAlong τ f A y)
    (hi : IsInfiniteSubOmega A) (hh : Hausdorff X τ) (hx' : x ∈ X) (hy' : y ∈ X) : x = y := by
  by_contra hn
  obtain ⟨U, hu, hxu, V, hv, hyv, hd⟩ := hh x hx' y hy' hn
  have hU : OnTail A fun n ↦ apply f n ∈ U := hx U hu hxu
  have hV : OnTail A fun n ↦ apply f n ∈ V := hy V hv hyv
  obtain ⟨_, _, h, h'⟩ := (hU.and hV hi.1).exists hi
  exact hd _ h h'

theorem Space.Part.IsClosed.seqClosed {D : S.Part} (hd : D.IsClosed) :
    SeqClosed M S.carrier S.opens D.val := by
  intro f hf x hx hc
  obtain ⟨hm, h⟩ := (mem_funsIn omega_mem D.mem).mp hf
  exact hd.mem_of_converges ⟨f, hm, h⟩ isInfinite_omega hx hc

theorem SeqClosed.inter (hy : SeqClosed M X τ Y) (hz : SeqClosed M X τ Z)
    (hY : Y ∈ M) (hZ : Z ∈ M) : SeqClosed M X τ (Y ∩ Z) := by
  intro f hf x hx hc
  obtain ⟨hm, h⟩ := (mem_funsIn omega_mem (inter_mem hY hZ)).mp hf
  exact ZFSet.mem_inter.mpr
    ⟨hy _ ((mem_funsIn omega_mem hY).mpr ⟨hm, isFunc_mono h fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩)
      x hx hc,
    hz _ ((mem_funsIn omega_mem hZ).mpr ⟨hm, isFunc_mono h fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩)
      x hx hc⟩

theorem SeqClosed.mem_of_subsequence (hy : SeqClosed M X τ Y) (hY : Y ∈ M)
    (hf : f ∈ funsIn M ZFSet.omega Y) (ha : A ∈ powersetIn M ZFSet.omega)
    (hi : IsInfiniteSubOmega A) (hx : x ∈ X) (hc : ConvergesAlong τ f A x) : x ∈ Y := by
  obtain ⟨hm, h⟩ := (mem_funsIn omega_mem hY).mp hf
  obtain ⟨g, hg, hgf, hg'⟩ := exists_selector_of_definable
    (P := fun n y ↦ ∃ k ∈ A, n ∈ k ∧ apply f k = y) omega_mem hY (by in_model)
    fun n hn ↦ by
      obtain ⟨k, hk, hnk⟩ := hi.2 n hn
      exact ⟨_, apply_mem_codomain h (hi.1 hk), k, hk, hnk, rfl⟩
  refine hy g ((mem_funsIn omega_mem hY).mpr ⟨hg, hgf⟩) x hx fun U hu hxu ↦ ?_
  obtain ⟨l, hl, he⟩ := hc U hu hxu
  refine ⟨l, hl, fun n hn hln ↦ ?_⟩
  obtain ⟨k, hk, hnk, hk'⟩ := hg' n hn
  exact hk' ▸ he k hk ((isOrdinal_omega.mem (hi.1 hk)).mem_trans hln hnk)

end TopologyByExample.Forcing.Internal
