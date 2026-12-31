/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Arithmetic.Submodel
public import TopologyByExample.Forcing.TestSystems.Successor
public import TopologyByExample.Forcing.TestSystems.TableRow
import TopologyByExample.Forcing.TestSystems.Names

/-!
# Preserving test systems by protecting individual rows

For systems without positive requirements and with eventual mergers,
it suffices to secure one row at a time on a dense set of extensions.
Finitely many specified rows need a common cutoff tied to the interpreting
conditions. No bound on the number of tests of a given order is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionTight PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {T : TestSystem.{u}} {R O J z : ZFSet.{u}}

/-- A single sequence of names small for some rate. -/
def RatedRow (Q : ForcingPoset V) (A R X : ZFSet.{u}) :=
  ∃ ρ ∈ R, Table Q ZFSet.omega A ρ X

/-- Every decision of a late entry avoids the bad tests. -/
def Secure (Q : ForcingPoset V) (T : TestSystem.{u}) (X : ZFSet.{u}) (i : ℕ) (q : ZFSet.{u}) :=
  ∀ m ≥ i, ∀ w, Q.Le w q → ∀ a, ZFSet.pair w (ZFSet.pair (zfNat m) a) ∈ X → a ∉ T.bad

/-- A single cutoff protects the first c rows, and every other row is densely protected. -/
def ProtectRows (Q : ForcingPoset V) (T : TestSystem.{u}) (R N : ZFSet.{u}) :=
  ∀ r ∈ N, ZFSet.IsFunc ZFSet.omega Q.P r → ∀ X : ℕ → ZFSet.{u},
    (∀ j, X j ∈ N ∧ RatedRow Q T.A R (X j)) → ∀ c : ℕ,
    ∃ i q, Q.Le q (apply r (zfNat i)) ∧ IsNGenericIn V Q N q ∧
      (∀ j < c, Secure Q T (X j) i q) ∧
      ∀ Y ∈ N, RatedRow Q T.A R Y → ∀ u, Q.Le u q → ∃ v, Q.Le v u ∧ ∃ k, Secure Q T Y k v

theorem oneStepR_of_protectRows {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (hi : T.IsIn M.carrier) (hb : T.B = ∅) (hj : EventuallyMerges T R O J)
    (hz : ∀ θ N, Model M.carrier θ N → z ∈ N → primSet ∈ N ∧ O ∈ N ∧ J ∈ N)
    (h : ∀ θ N, ArithModel M.carrier θ N → Has N P → T.Mem N → R ∈ N → GoodR T R N →
      powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ → ProtectRows P T R N) :
    OneStepR M T R P z := by
  intro θ N W D r g c n hθ hreg h1 hpow hN hP hl hzN hT hRN hg hDN _ hD hW hrN _ hint hf
  have hm : Model M.carrier θ N := ⟨hθ, hreg, h1, hN⟩
  have hQ : Has N P := ⟨hP, hl⟩
  obtain ⟨hprim, ho, hjn⟩ := hz θ N hm hzN
  have ha : ArithModel M.carrier θ N := ⟨hm, hprim⟩
  have hne := ha.nonempty
  have hω := ha.omega
  have hA := hT.A
  have hp := hm.prod_mem hω hA
  have h₂ := grid_in hm hQ
  let X (e : ℕ) := tableRow P.P T.A D (zfNat e)
  obtain ⟨i, q, hq, hgen, hclear, hrest⟩ := h θ N ha hQ hT hRN hg hpow r hrN hint.func X
    (fun e ↦ by
      have he := ha.nat e
      obtain ⟨ρ, hρ, h⟩ := hW _ (zfNat_mem_omega e)
      exact ⟨sep_mem_model hm (hm.prod_mem hP hp) (by bdef hne), ρ, hρ,
        table_row_of_rate hD e h⟩) c
  have hgood : GoodAt T R P N q := by
    refine Relative.goodAt_of_rows hm hQ hT hRN ho hjn hj.relative
      (fun _ a b h h1 ↦ not_not.mp fun h2 ↦ hj.up a b h h2 h1) (fun _ _ _ _ h ↦ h)
      (fun ρ hρ K hK ht ↦ hrest K hK ⟨ρ, hρ, ht⟩) ?_
    intro t _ ht u hu k
    obtain ⟨w, a, -, h⟩ := ht.dense u hu.mem_left _ (zfNat_mem_omega k)
    exact (ZFSet.notMem_empty a (hb ▸ (ht.mem h).2.2)).elim
  refine ⟨q, hq.trans (hint.below i), hgen, fun G hG hqG ↦
    ⟨goodR_of_goodAt hm hpow hQ hT hi hRN hg.trace hgen hgood hG hqG,
      fun e he m hm u hu a ha ↦ ?_⟩⟩
  obtain ⟨w, -, hwu, hwq⟩ := hG.directed hu hqG
  have hwa := hD.down hwu ha
  rcases Nat.lt_or_ge m i with hmi | hmi
  · rw [hD.unique hwa (hD.down (hwq.trans hq) (hint.decides i e he m hmi))]
    exact hf e he m hm
  exact hclear e he m hmi w hwq a ((mem_tableRow hD.sub).mpr hwa)

end TopologyByExample.Forcing.RandomGuess
