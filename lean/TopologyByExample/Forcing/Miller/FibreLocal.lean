/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.FibreTable
import TopologyByExample.Forcing.Miller.ConeWidth

/-!
# Narrowing prefixes while staying over an initial generic

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MillerApprox

open TransitiveModel

variable (a : Site.{u}) {K : Set ZFSet.{u}} {p i x s : ZFSet.{u}}

/-- Localize the name at i over a given generic. The level is protected
only on active coordinates at or beyond the site. -/
theorem localize_in_fibre (hK : IsGeneric a.P K) (hp : p ∈ a.R.P)
    (hg : restrict p a.α ∈ K) (hxm : x ∈ a.M.carrier) (hxn : IsName a.R.P x)
    (hi : i ∈ ZFSet.omega) (n : ℕ) (L : Finset ZFSet.{u})
    (hl : ∀ ξ ∈ L, ξ ∈ dom p ∧ ξ ∉ a.α) :
    ∃ c, Candidate a n L p c ∧ restrict c a.α ∈ K ∧
      ∃ f : Fin (millerWidth n ^ L.card) → ZFSet.{u},
        ∀ y ∈ powersetIn (a.M.extend _ hK).carrier i, prefixTable a x i y c → ∃ j, f j = y := by
  let W := millerWidth n ^ L.card
  let Narrow c := ∃ f : Fin W → ZFSet.{u}, ∀ y ∈ powersetIn a.M.carrier ZFSet.omega,
    y ⊆ i → Possible a.R x i y c → ∃ j, f j = y
  let Q r := ∃ c ∈ a.R.P, r = restrict c a.α ∧ Candidate a n L p c ∧ Narrow c
  have hn : Definable1 a.M.carrier Narrow :=
    (definable_width W (possible_def a.M a.R hxm hxn)).spec (trans omega_mem hi)
  have hdef : Definable1 a.M.carrier Q :=
    DefinablePred.bex_const trans a.R.P_mem
      (((Delta0Pred.isRestrict trans nonempty 1 0 2).spec a.hm).toDefinable.and
        ((candidate_def a hp n L (fun ξ h ↦ (hl ξ h).1)).and hn))
  have hdense (r) (hr : r ∈ a.P.P) (hrp : a.P.Le r (restrict p a.α)) :
      ∃ t ∈ a.P.P, a.P.Le t r ∧ Q t := by
    obtain ⟨hu, hres, hup, _⟩ := csIterConcat_props a.S a.lo a.top a.lower hr hp hrp
    have hd := ((csIterPoset_le_iff a.S a.top).mp hup).2.2.1
    obtain ⟨c, hcu, hkeep, f, hf⟩ := localize_prefix a.M hxm hxn hu hi n L
      (fun ξ h ↦ hd (hl ξ h).1)
    have hle := csIter_le_restrict a.S a.lo a.top hcu
    rw [hres] at hle
    have hc := Candidate.of_splice a a.lo hp hrp hl (c := c) (n := n) ⟨hcu, hkeep⟩
    refine ⟨_, hle.mem_left, hle, c, hcu.mem_left, rfl, hc, f, fun y _ hy hh ↦ ?_⟩
    exact hf y (ground_pattern a hi hy) hh
  obtain ⟨_, hg, ⟨c, _, rfl, hc, f, h⟩, _⟩ := hK.meets_definable_denseBelow hg hdef hdense
  refine ⟨c, hc, hg, f, fun y hy ht ↦ ?_⟩
  exact h y ht.2.1 ((mem_powersetIn (trans omega_mem hi)).mp hy).2 ht.2.2.2

/-- In the initial extension each child of the evaluated tree has a continuation
over the same generic, narrowing the possible bits to a fixed finite list. -/
theorem child_candidate (hK : IsGeneric a.P K) (hp : p ∈ a.R.P) (ha : a.α ∈ dom p)
    (hg : restrict p a.α ∈ K) (hxm : x ∈ a.M.carrier) (hxn : IsName a.R.P x)
    (n : ℕ) (L : Finset ZFSet.{u}) (hl : ∀ ξ ∈ L, ξ ∈ dom p ∧ ξ ∉ a.δ)
    (hi : i ∈ ZFSet.omega) (ht : snoc s i ∈ val K (apply p a.α)) :
    ∃ c, Candidate a n L p c ∧ restrict c a.α ∈ K ∧
      (millerPoset (a.M.extend _ hK).carrier).Le (val K (apply c a.α))
        (millerSubtree (val K (apply p a.α)) (snoc s i)) ∧
      ∃ f : Fin (millerWidth n ^ L.card) → ZFSet.{u},
        ∀ y ∈ powersetIn (a.M.extend _ hK).carrier i, prefixTable a x i y c → ∃ j, f j = y := by
  have hT := a.eval_tree hK hp ha hg
  obtain ⟨w, hw, hwg, he⟩ := a.lift_post hK hp ha hg (millerSubtree_le hT ht)
  obtain ⟨hv, hvr, hva⟩ := a.splice_post hp ha hw
  have hd := ((csIterPoset_le_iff a.S a.top).mp hv).2.2.1
  obtain ⟨c, hc, hcg, hf⟩ := localize_in_fibre a hK hv.mem_left (hvr.symm ▸ hwg)
    hxm hxn hi n L (fun ξ h ↦ ⟨hd (hl ξ h).1, fun hξ ↦ (hl ξ h).2 (a.sub hξ)⟩)
  have heval := a.eval_mono hK hc.1 (Site.active hv ha) hcg
  rw [hva, he] at heval
  exact ⟨c, Candidate.of_splice a a.hi hp hw hl hc, hcg, heval, hf⟩

end TopologyByExample.Forcing.MillerApprox
