/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MengerRows
public import TopologyByExample.Forcing.Internal.Reals.FamilySizes
import TopologyByExample.Forcing.Internal.Map
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Sequence.Binary

/-!
# Covering the exceptions

Every subspace of size less than the dominating number is Menger.
For each point take bounds that work
in all rows. A function not eventually bounded by any of these covers every point.
This also suffices when these points are the exceptions to a previously chosen
selection, by combining the bounds row by row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel Cylinders

variable {M : Set ZFSet.{u}} [TransitiveModel M]
variable {X E U f I T : ZFSet.{u}}

/-- Below the dominating number there is a single function exceeding each
member of the indexed family at arbitrarily late coordinates. -/
theorem frequently_above (hd : ¬ DominatingLe M I) (hI : I ∈ M)
    (hT : T ∈ M) (hTf : ZFSet.IsFunc I (omegaFunsIn M) T) :
    ∃ g ∈ omegaFunsIn M, ∀ i ∈ I, ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      m ⊆ n ∧ apply (apply T i) n ∈ apply g n := by
  by_contra h
  refine hd ⟨ran T, ran_mem hT, hasInjectionIn_ran_of_func hI hT hTf, ran_subset_of_isFunc hTf,
    fun g hg ↦ ?_⟩
  by_contra hn
  refine h ⟨g, hg, fun i hi m hm ↦ ?_⟩
  by_contra hn'
  refine hn ⟨_, apply_mem_ran_of_isFunc hTf hi, m, hm, fun n hω hmn ↦ ?_⟩
  exact ((isOrdinal_omega.mem (apply_mem_codomain
    (mem_omegaFunsIn.mp (apply_mem_codomain hTf hi)).2 hω)).mem_or_subset
      (isOrdinal_omega.mem (apply_mem_codomain (mem_omegaFunsIn.mp hg).2 hω))).resolve_left
    fun hlt ↦ hn' ⟨n, hω, hmn, hlt⟩

/-- Every subspace of size below the dominating number is Menger. -/
theorem Menger.of_not_dominating (hd : ¬ DominatingLe M E) (hE : E ∈ M) : Menger M E := by
  intro U hU hc
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hseq : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hUM := ((mem_powersetIn (prod_mem hw hseq)).mp hU).1
  obtain ⟨T, hT'⟩ := Map.select hE omegaFunsIn_mem
    (P := fun x f ↦ ∀ n ∈ ZFSet.omega, Hits U x n (apply f n))
    (fun x hx ↦ by
      have hxM := trans hE hx
      obtain ⟨f, hf'⟩ := Map.select hw hw
        (P := fun n k ↦ Hits U x n k) (fun n hn ↦ by
          obtain ⟨s, hs, hp, hsx⟩ := hc n hn x hx
          exact ⟨_, finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs hs),
            s, hs, hp, hsx, fun _ h ↦ h⟩)
      exact ⟨_, mem_omegaFunsIn.mpr ⟨f.mem, f.func⟩, hf'⟩)
  obtain ⟨g, hg, hg'⟩ := frequently_above hd hE T.mem T.func
  refine ⟨g, hg, fun x hx ↦ ?_⟩
  obtain ⟨n, hn, -, hlt⟩ := hg' x hx _ ZFSet.omega_zero
  obtain ⟨s, hs, hp, hsx, hsf⟩ := hT' x hx n hn
  exact ⟨n, hn, s, hs, hp, hsx, hsf.trans
    ((isOrdinal_omega.mem (apply_mem_codomain (mem_omegaFunsIn.mp hg).2 hn)).isTransitive _ hlt)⟩

/-- A countable set in the model is Menger there. -/
theorem Menger.of_countable (hE : E ∈ M) (hc : IsCountableIn M E) : Menger M E :=
  .of_not_dominating (fun h ↦ not_dominatingLe_omega (h.mono hE omega_mem hc)) hE

/-- With large dominating number, subspaces of size at most ℵ₁ are Menger. -/
theorem Menger.of_small (hd : ¬ DominatingNumberEqAleph1In M) (hE : E ∈ M)
    (hs : SmallIn M E) : Menger M E :=
  .of_not_dominating (not_dominatingLe_of_small hd hE hs) hE

/-- Enlarge the selected families to include the choices for a Menger set
containing all points still uncovered. -/
theorem Cylinders.select_of_menger_exceptions
    (hU : U ∈ powersetIn M (ZFSet.prod ZFSet.omega rndBinSeqs)) (hc : Cylinders.Covers X U)
    (he : E ⊆ X) (hm : Menger M E) (hf : f ∈ omegaFunsIn M)
    (h : ∀ x ∈ X, x ∉ E → ∃ n ∈ ZFSet.omega, Hits U x n (apply f n)) :
    ∃ g ∈ omegaFunsIn M, Selects X U g := by
  obtain ⟨g, hg, hg'⟩ := hm U hU fun n hn x hx ↦ hc n hn x (he hx)
  obtain ⟨hfM, hff⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨hgM, hgf⟩ := mem_omegaFunsIn.mp hg
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨r, hr'⟩ := Map.select hw hw
    (P := fun n k ↦ apply f n ⊆ k ∧ apply g n ⊆ k) (fun n hn ↦ by
      have hf := apply_mem_codomain hff hn
      have hg := apply_mem_codomain hgf hn
      rcases (isOrdinal_omega.mem hf).mem_or_subset (isOrdinal_omega.mem hg) with h | h
      · exact ⟨_, hg, (isOrdinal_omega.mem hg).isTransitive _ h, fun _ h ↦ h⟩
      · exact ⟨_, hf, fun _ h ↦ h, h⟩)
  refine ⟨_, mem_omegaFunsIn.mpr ⟨r.mem, r.func⟩, fun x hx ↦ ?_⟩
  by_cases he : x ∈ E
  · obtain ⟨n, hn, s, hs, hp, hsx, hsg⟩ := hg' x he
    exact ⟨n, hn, s, hs, hp, hsx, hsg.trans (hr' n hn).2⟩
  obtain ⟨n, hn, s, hs, hp, hsx, hsf⟩ := h x hx he
  exact ⟨n, hn, s, hs, hp, hsx, hsf.trans (hr' n hn).1⟩

end TopologyByExample.Forcing.Internal
