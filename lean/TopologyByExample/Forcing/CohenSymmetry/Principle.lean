/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Independent
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# The matrix principle in the Cohen extension

We prove a cofinal version of D(ω₂) for any countable set of columns,
assuming CH in the ground model. The independent rows form a ground
set of size ω₂. This is the special case of the principles of Juhász,
Soukup and Szentmiklóssy needed for the two-column argument.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

/-- A subset of a product represents a matrix of subsets of ω. -/
def Matrix (X i c n : ZFSet.{u}) : Prop := ZFSet.pair i (ZFSet.pair c n) ∈ X

/-- In the extension adding ω₂ Cohen reals to a model of CH, every matrix
with countably many ground columns whose cofinal traces belong to a proper
filter base admits a ground family of ω₂ independent rows. -/
theorem independent_submatrix (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (Add M.carrier) G)
    {C X L : ZFSet.{u}} (hc : C ∈ M.carrier) (hcc : IsCountableIn M.carrier C)
    (hx : X ∈ genericExtension M.carrier (Add M.carrier).P G)
    (hl : Proper L)
    (hcap : Captures (genericExtension M.carrier (Add M.carrier).P G) (aleph2In M.carrier)
      C L (Matrix X)) :
    ∃ J, Large M.carrier J ∧ ∀ T, Test J C T →
      ∃ n ∈ ZFSet.omega, ∀ x ∈ T, Matrix X x.1 x.2 n := by
  let κ := aleph2In M.carrier
  have hk : κ ∈ M.carrier := aleph2In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hd := prod_mem hc hw
  obtain ⟨τ, hτ, hname, rfl⟩ := hx
  obtain ⟨F, hf, _, heval⟩ :=
    ccc_nice_antichain_map M (Add M.carrier) (prod_mem hk hd) hτ hname
  obtain ⟨J, R, S, h⟩ := large_twins hCH hd (isCountableIn_prod hc hw hcc isCountableIn_omega) hf
  have hff := ((mem_funsIn (prod_mem hk hd) (antichainsIn_mem (Add M.carrier))).mp hf).2
  have he (i : ZFSet.{u}) (hi : i ∈ κ) (c : ZFSet.{u}) (hc : c ∈ C) (n : ZFSet.{u})
      (hn : n ∈ ZFSet.omega) : Matrix (val G τ) i c n ↔ Entry F G i c n := by
    have hd' := ZFSet.pair_mem_prod.mpr ⟨hc, hn⟩
    rw [Matrix, heval _ (ZFSet.pair_mem_prod.mpr ⟨hi, hd'⟩) G hG]
    exact ⟨fun ⟨a, ha, haG⟩ ↦ ⟨a, haG, (hit_iff hff hi hd').mpr ha⟩,
      fun ⟨a, haG, ha⟩ ↦ ⟨a, (hit_iff hff hi hd').mp ha, haG⟩⟩
  have hcap' : Captures (genericExtension M.carrier (Add M.carrier).P G) κ C L (Entry F G) := by
    intro E hE hsub hit
    apply hcap E hE hsub
    intro γ hγ
    obtain ⟨i, hi, hγi, c, hc', hhit⟩ := hit γ hγ
    exact ⟨i, hi, hγi, c, hc', fun n hn hx ↦ hhit n hn ((he i hi c hc' n hn).mp hx)⟩
  refine ⟨J, h.large, fun T ht ↦ ?_⟩
  obtain ⟨n, hn, hentry⟩ := h.independent hG hc hl hcap' ht
  exact ⟨n, hn, fun x hx ↦ (he _ (h.large.sub (ht.valid _ hx).1) _ (ht.valid _ hx).2
    _ hn).mpr (hentry x hx)⟩

end TopologyByExample.Forcing.CohenSymmetry
