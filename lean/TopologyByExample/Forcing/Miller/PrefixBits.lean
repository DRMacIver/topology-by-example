/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.PrefixBitsPatterns
public import TopologyByExample.Forcing.TreeIteration.Local
public import TopologyByExample.Forcing.TreeIteration.Miller

/-!
# Finite localization of possible prefixes in the Miller iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MillerApprox

open TransitiveModel TreeIterLocal

variable (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {x i z c q : ZFSet.{u}} (hxm : x ∈ M.carrier) (hxn : IsName P.P x)

include hxm hxn in
private theorem prefix_colours (hi : i ∈ ZFSet.omega) (q : ZFSet.{u}) :
    ∃ k : ℕ, ∃ e D : Fin k → ZFSet.{u}, (∀ j, D j ∈ M.carrier) ∧
      IsPredenseBelow P (colours D) q ∧
      ∀ j, e j ∈ powersetIn M.carrier i ∧ ∀ p ∈ D j, ForcesMatch P x i (e j) p := by
  obtain ⟨k, e, he⟩ := patterns M hi
  let D (j : Fin k) := ZFSet.sep (ForcesMatch P x i (e j)) P.P
  have hi' : i ∈ M.carrier := trans omega_mem hi
  have hj (j) : e j ∈ powersetIn M.carrier i := (he _).mpr ⟨j, rfl⟩
  have hm (j) : D j ∈ M.carrier := by
    have hd : Definable1 M.carrier (ForcesMatch P x i (e j)) :=
      ((forcesMatch_def M P hxm hxn).spec hi').spec (trans (powersetIn_mem hi') (hj j))
    exact sep_mem_of_definable hd P.P_mem
  refine ⟨k, e, D, hm, fun r hr ↦ ?_, fun j ↦ ⟨hj j, fun _ h ↦ (ZFSet.mem_sep.mp h).2⟩⟩
  obtain ⟨G, hG, hrG⟩ := exists_generic M P hr.mem_left
  obtain ⟨z, hz, hmatch⟩ := exists_match M hi (val G x)
  obtain ⟨j, rfl⟩ := (he z).mp hz
  obtain ⟨p, hp, hf⟩ := (forcesMatch_truth M P hxm hxn hi'
    (trans (powersetIn_mem hi') hz) hG).mp hmatch
  obtain ⟨u, hu, hur, hup⟩ := hG.directed hrG hp
  exact ⟨p, mem_colours.mpr ⟨j, ZFSet.mem_sep.mpr ⟨hG.subset hp, hf⟩⟩, u, hG.subset hu, hur, hup⟩


include hxm hxn in
private theorem cover {k : ℕ} {e D : Fin k → ZFSet.{u}}
    (hi : i ∈ ZFSet.omega) (hd : IsPredenseBelow P (colours D) c)
    (he : ∀ j, e j ∈ powersetIn M.carrier i ∧ ∀ p ∈ D j, ForcesMatch P x i (e j) p)
    (hz : z ∈ powersetIn M.carrier i) (hg : Possible P x i z c) : ∃ j, e j = z := by
  obtain ⟨G, hG, hc, hm⟩ := hg
  have hi' : i ∈ M.carrier := trans omega_mem hi
  obtain ⟨hz, hs⟩ := (mem_powersetIn hi').mp hz
  obtain ⟨p, hp, hf⟩ := (forcesMatch_truth M P hxm hxn hi' hz hG).mp hm
  obtain ⟨r, _, hrp, hrc⟩ := hG.directed hp hc
  obtain ⟨a, ha, u, hu, hur, hua⟩ := hd r hrc
  obtain ⟨j, hj⟩ := mem_colours.mp ha
  obtain ⟨K, hK, huK⟩ := exists_generic M P hu
  have h1 := (hf.mono (hur.trans hrp)) K hK huK
  have h2 := (((he j).2 a hj).mono hua) K hK huK
  have hs' := ((mem_powersetIn hi').mp (he j).1).2
  refine ⟨j, ZFSet.ext fun l ↦ ?_⟩
  exact ⟨fun hl ↦ (h1 l (hs' hl)).mp ((h2 l (hs' hl)).mpr hl),
    fun hl ↦ (h2 l (hs hl)).mp ((h1 l (hs hl)).mpr hl)⟩

attribute [local instance] millerTreeIteration

/-- Protect the prescribed splitting levels while bounding the number
of possible initial segments of any given length. -/
theorem localize_prefix (M : CTM.{u}) {x q i : ZFSet.{u}} (hxm : x ∈ M.carrier)
    (hxn : IsName (millerIterPoset M).P x) (hq : q ∈ (millerIterPoset M).P)
    (hi : i ∈ ZFSet.omega) (n : ℕ) (F : Finset ZFSet.{u}) (hF : ∀ ξ ∈ F, ξ ∈ dom q) :
    ∃ c, (millerIterPoset M).Le c q ∧
      (∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ F → TreeIterKeep M hξ (zfNat n) c q) ∧
      ∃ f : Fin (millerWidth n ^ F.card) → ZFSet.{u},
        ∀ z ∈ powersetIn M.carrier i, Possible (millerIterPoset M) x i z c → ∃ j, f j = z := by
  obtain ⟨k, e, D, hm, hd, he⟩ := prefix_colours M (millerIterPoset M) hxm hxn hi q
  obtain ⟨c, hc, hkeep, g, hg⟩ := treeIter_keep_predense M (ZFSet.mem_insert _ _)
    hq n F hF D hm hd
  refine ⟨c, hc, hkeep, e ∘ g, fun z hz h ↦ ?_⟩
  exact cover M (millerIterPoset M) hxm hxn (e := e ∘ g) hi hg (fun j ↦ he (g j)) hz h

end TopologyByExample.Forcing.MillerApprox
