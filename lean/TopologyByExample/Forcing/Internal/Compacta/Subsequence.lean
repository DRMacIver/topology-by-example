/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Basic
public import TopologyByExample.Forcing.Internal.Compacta.Tail
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Further subsequences in transitive models

Select for each `n` some index `e(n)` larger than `n` in the given infinite set. The
image of an infinite set under this selector is infinite. A convergent subsequence
along the composite sequence gives convergence along that image, because a finite
initial segment of indices has bounded image. No increasing enumeration is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X τ f e g A B y : ZFSet.{u}}

/-- Infinitely many selected indices in the composite sequence give infinitely many
original indices with the same convergence. -/
private theorem image_converges (ha : A ∈ powersetIn M ZFSet.omega)
    (he : e ∈ M) (hef : ZFSet.IsFunc ZFSet.omega A e)
    (hlarge : ∀ n ∈ ZFSet.omega, n ∈ apply e n)
    (hg : ∀ n ∈ ZFSet.omega, apply g n = apply f (apply e n))
    (hb : B ∈ powersetIn M ZFSet.omega) (hi : IsInfiniteSubOmega B)
    (hc : ConvergesAlong τ g B y) :
    ∃ C ∈ powersetIn M ZFSet.omega, C ⊆ A ∧ IsInfiniteSubOmega C ∧ ConvergesAlong τ f C y := by
  let C := ZFSet.sep (fun k ↦ ∃ n ∈ B, apply e n = k) A
  have hs : A ⊆ ZFSet.omega := ((mem_powersetIn omega_mem).mp ha).2
  have hs' : C ⊆ ZFSet.omega := fun _ hk ↦ hs (ZFSet.mem_sep.mp hk).1
  refine ⟨C, (mem_powersetIn omega_mem).mpr ⟨by unfold C; in_model, hs'⟩, ZFSet.sep_subset,
    ⟨hs', fun k hk ↦ ?_⟩, fun U hU hy ↦ ?_⟩
  · obtain ⟨n, hn, hkn⟩ := hi.2 k hk
    have hn' := hi.1 hn
    have h := apply_mem_codomain hef hn'
    exact ⟨_, ZFSet.mem_sep.mpr ⟨h, n, hn, rfl⟩,
      (isOrdinal_omega.mem (hs h)).mem_trans hkn (hlarge n hn')⟩
  · refine OnTail.image (P := fun n ↦ apply f n ∈ U) (e := apply e)
      (fun _ hn ↦ hs (apply_mem_codomain hef hn)) hi.1
      (fun _ hm ↦ (ZFSet.mem_sep.mp hm).2) ?_
    exact OnTail.mono (P := fun n ↦ apply g n ∈ U) (hc U hU hy)
      fun n hn h ↦ hg n (hi.1 hn) ▸ h

/-- In an internally sequentially compact space any prescribed infinite set of indices
in the model has an internal infinite subset along which the sequence converges. -/
theorem SeqCompact.subsequence (hc : SeqCompact M X τ) (hX : X ∈ M)
    (hf : f ∈ funsIn M ZFSet.omega X) (ha : A ∈ powersetIn M ZFSet.omega)
    (hi : IsInfiniteSubOmega A) :
    ∃ C ∈ powersetIn M ZFSet.omega, C ⊆ A ∧ IsInfiniteSubOmega C ∧
      ∃ y ∈ X, ConvergesAlong τ f C y := by
  have hA := trans (powersetIn_mem omega_mem) ha
  obtain ⟨hfM, hff⟩ := (mem_funsIn omega_mem hX).mp hf
  have hw := (isCountableIn_of_subset hA omega_mem hi.1 isCountableIn_omega).wellOrderable hA
  obtain ⟨e, he, hef, he'⟩ := hw.select (P := fun n k ↦ n ∈ k) omega_mem hA (by zfdef) hi.2
  obtain ⟨g, hg, hgf, hg'⟩ := exists_graph_of_definable
    (P := fun n z ↦ z = apply f (apply e n)) omega_mem hX (by zfdef)
    (fun _ hn ↦ ⟨_, apply_mem_codomain hff (hi.1 (apply_mem_codomain hef hn)), rfl⟩)
    (fun _ _ _ _ _ _ h k ↦ h.trans k.symm)
  obtain ⟨B, hb, hbi, y, hy, hcy⟩ := hc _ ((mem_funsIn omega_mem hX).mpr ⟨hg, hgf⟩)
  obtain ⟨C, hc, hs, hci, h⟩ := image_converges ha he hef he' hg' hb hbi hcy
  exact ⟨C, hc, hs, hci, y, hy, h⟩

end TopologyByExample.Forcing.Internal
