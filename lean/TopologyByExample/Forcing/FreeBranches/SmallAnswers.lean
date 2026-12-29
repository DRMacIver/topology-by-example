/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.FreeCopy
public import TopologyByExample.Forcing.SouslinFree.Countable.Iterand
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Preservation.Antichains

/-!
# A countable bound on answers in the free set forcing

For each row take a maximal antichain of conditions giving an answer in it. Thinness
makes each antichain countable and bounds the ordinals appearing in the stem and in
the promised sets of each condition. Thus we can bound all these ordinals at once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FreePoset RowHitting

/-- The stem and every promised set of the condition with index `a` lie below `δ`. -/
@[expose] def Small (V : Set ZFSet.{u}) [TransitiveModel V] (S e δ a : ZFSet.{u}) : Prop :=
  ∃ s ∈ freeParts V S, ∃ F ∈ promises V S, ZFSet.pair a (ZFSet.pair s F) ∈ e ∧
    s ⊆ δ ∧ ∀ z ∈ F, z ⊆ δ

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S e D rows : ZFSet.{u}} {Q : ForcingPoset V}

/-- Increasing the bound retains all the previous conditions. -/
theorem Small.mono {δ γ a : ZFSet.{u}} (h : Small V S e δ a) (hle : δ ⊆ γ) :
    Small V S e γ a := by
  obtain ⟨s, hs, F, hF, ha, hδ, hz⟩ := h
  exact ⟨s, hs, F, hF, ha, hδ.trans hle, fun z h ↦ (hz z h).trans hle⟩

private theorem bound_antichain (hQ : Q.P = aleph1In V)
    (h : IsCopy (freeParts V S) (promises V S) Q.le Q.P e) (ht : Thin V S) (he : e ∈ V)
    {A : ZFSet.{u}} (hA : A ∈ antichainsIn V Q) :
    ∃ δ ∈ aleph1In V, ∀ a ∈ A, Small V S e δ a := by
  obtain ⟨hAV, hanti⟩ := (mem_antichainsIn Q).mp hA
  have h' := h
  rw [hQ] at h'
  have hc := h'.countable_antichain ht he hAV (hQ ▸ hanti.1) fun x hx y hy hne ↦ by
    rw [← hQ]
    exact hanti.2 x hx y hy hne
  have hf := freeParts_mem ht.mem
  have hp := promises_mem ht.mem
  obtain ⟨δ, hδ, hb⟩ := exists_countable_bound hAV hc (R := fun a γ ↦ Small V S e γ a)
    (by unfold Small; zfdef) fun a ha ↦ by
      obtain ⟨s, hs, F, hF, hai⟩ := h.total a (hanti.1 ha)
      obtain ⟨γ, hγ, hg⟩ := ht.exists_bound hF hs
      exact ⟨γ, hγ, s, hs, F, hF, hai, fun x hx ↦ hg x (.inl hx),
        fun z hz x hx ↦ hg x (.inr ⟨z, hz, hx⟩)⟩
  refine ⟨δ, hδ, fun a ha ↦ ?_⟩
  obtain ⟨γ, hγ, h⟩ := hb a ha
  exact h.mono ((isOrdinal_aleph1In.mem hδ).isTransitive γ hγ)

/-- Below a single countable ordinal there are enough answers to every row to find
one compatible with any given condition. -/
theorem exists_cut (hQ : Q.P = aleph1In V)
    (h : IsCopy (freeParts V S) (promises V S) Q.le Q.P e) (ht : Thin V S)
    (he : e ∈ V) (hr : rows ∈ V) (hd : D ∈ V) (hD : SetTable Q rows D) :
    ∃ δ ∈ aleph1In V, ∀ m ∈ ZFSet.omega, ∀ x ∈ Q.P, ∃ i ∈ ZFSet.omega,
      ZFSet.pair m i ∈ rows ∧ ∃ a ∈ Q.P, Small V S e δ a ∧ ZFSet.pair a i ∈ D ∧
        Q.Compat x a := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := Q.P_mem
  have hL := Q.le_mem
  have hf := freeParts_mem ht.mem
  have hp := promises_mem ht.mem
  let R m δ := ∀ x ∈ Q.P, ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ rows ∧
    ∃ a ∈ Q.P, Small V S e δ a ∧ ZFSet.pair a i ∈ D ∧ Q.Compat x a
  have hR : Definable2 V R := by unfold R Small ForcingPoset.Compat ForcingPoset.Le; zfdef
  obtain ⟨δ, hδ, hb⟩ := exists_countable_bound hw isCountableIn_omega hR fun m hm ↦ by
    have hmV := trans hw hm
    let T := ZFSet.sep (fun a ↦ ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ rows ∧
      ZFSet.pair a i ∈ D) Q.P
    have hT : T ∈ V := sep_mem_of_definable (by zfdef) hP
    obtain ⟨A, hA, hAT, hmax⟩ := exists_max_antichain_in_subset Q hT ZFSet.sep_subset
    obtain ⟨γ, hγ, ha⟩ := bound_antichain hQ h ht he hA
    refine ⟨γ, hγ, fun x hx ↦ ?_⟩
    obtain ⟨i, hi, hmi, t, htp, htx, hti⟩ := hD x hx m hm
    obtain ⟨a, haA, b, hb, hbt, hba⟩ := hmax t (ZFSet.mem_sep.mpr ⟨htp, i, hi, hmi, hti⟩)
    obtain ⟨haP, j, hj, hmj, haj⟩ := ZFSet.mem_sep.mp (hAT haA)
    exact ⟨j, hj, hmj, a, haP, ha a haA, haj, b, hb, hbt.trans htx, hba⟩
  refine ⟨δ, hδ, fun m hm x hx ↦ ?_⟩
  obtain ⟨γ, hγ, h⟩ := hb m hm
  obtain ⟨i, hi, hmi, a, ha, hs, hai, hc⟩ := h x hx
  exact ⟨i, hi, hmi, a, ha, hs.mono ((isOrdinal_aleph1In.mem hδ).isTransitive γ hγ), hai, hc⟩

end TopologyByExample.Forcing.FreeBranches
