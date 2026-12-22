/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.ApproximationSound
public import TopologyByExample.Forcing.Miller.Read
public import TopologyByExample.Forcing.Miller.Predict

/-!
# One Miller predictor for all names admitting successful splices

The initial extension contains the finite families and thresholds read from
the successful conditions. The Miller real immediately afterwards supplies a
single predictor valid for every full name and all earlier bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

attribute [local instance] millerTreeIteration

namespace MillerApprox.Site

variable (a : Site.{u}) {G : Set ZFSet.{u}}

/-- At a given coordinate the predictor is in the one-step extension
and the witness sequences belong to the earlier model. -/
theorem stage_predictor (hG : IsGeneric a.R G) {H : Set ZFSet.{u}}
    (hH : IsGeneric (millerPoset (a.M.extend _ (a.cut_generic hG)).carrier) H)
    (hact : ∀ p ∈ G, a.α ∈ dom p → val (a.cut G) (apply p a.α) ∈ H)
    (hsuccess : ∀ x ∈ a.M.carrier, IsName a.R.P x →
      ∃ q ∈ G, ∀ s ∈ finSeqs ZFSet.omega, ∃ r ∈ a.cut G,
        a.P.Le r (restrict q a.α) ∧ a.Success x s (csIterConcat r a.α q)) :
    let N := a.M.extend _ (a.cut_generic hG)
    ∃ d ∈ omegaFunsIn (N.extend _ hH).carrier, ∀ x ∈ (a.M.extend _ hG).carrier,
      ∃ A ∈ funsIn N.carrier ZFSet.omega (powersetIn N.carrier ZFSet.omega),
        ∀ b ∈ omegaFunsIn N.carrier, ∃ n ∈ ZFSet.omega, apply b n ∈ apply d n ∧
          ∀ j ∈ apply b n, (j ∈ x ↔ j ∈ apply A n) := by
  let N := a.M.extend _ (a.cut_generic hG)
  obtain ⟨d, hd, hpred⟩ := MillerPredict.exists_predictor N hH
  refine ⟨d, hd, ?_⟩
  rintro _ ⟨x, hxm, hxn, rfl⟩
  obtain ⟨q, hq, hs⟩ := hsuccess x hxm hxn
  obtain ⟨B, hb, hB, hfin, m, hm, hF, hconv⟩ :=
    a.read_codes (d := val H (millerRealName N.carrier)) hG hq hxm hxn hs
      (fun s hsf r hr hle U hu V hv l hl _ hquiet i hi hsi k hk z hz hmatch ↦
        a.quiet_sound hG (a.splice_mem hG hq hr hle) hxm hxn hu hv hl hquiet hi
          (a.hits_generic hG hH hact hsf hi hsi) hk hz hmatch)
  have ht : finSeqs ZFSet.omega ∈ H := hH.one_mem
  exact hpred _ _ ht _ hb hB hfin _ hm hF
    (fun s hsf _ k hk i hi ↦ hconv s hsf k hk i hi)

end MillerApprox.Site

end TopologyByExample.Forcing
