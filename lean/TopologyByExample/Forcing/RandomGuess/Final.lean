/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Model
import TopologyByExample.Forcing.RandomGuess.CodeOneStep

/-!
# A large dominating number and small `non(ℳ)` with an uncountable `Q`-set

There are models with an uncountable `Q`-set in which `𝔰`, `𝔟`, `cov(ℳ)` and `non(ℳ)` are `ℵ₁` and
`𝔡` is larger, with and without Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel RandomGuess

private theorem exists_codingGround (M : CTM.{u}) (hGCH : GCHIn M.carrier) :
    Nonempty (CodingGround M) :=
  nonempty_codingGround (gchIn_implies_chIn hGCH) fun h ↦
    let ⟨p, hp, H⟩ := exists_oneStep_codePoset h
    ⟨p, hp, fun N hVN hs T hT Y hY z hz ↦
      H N hVN hs T hT Y hY z fun θ K hK hzK ↦ (hz θ K hK hzK).1⟩

/-- It is consistent that `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡` with `2^ℵ₁ = 𝔠`, and that there are an
uncountable `Q`-set and a Souslin tree. -/
theorem realised_qSet_coding :
    (withQSet true false true false false false false false).Realised.{u} :=
  realised_qSet_coding_of exists_codingGround

/-- It is consistent that `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡` with `2^ℵ₁ = 𝔠`, and that there is an
uncountable `Q`-set and there are no Souslin trees. -/
theorem realised_qSet_coding_noSouslin :
    (withQSet true false true false false false false true).Realised.{u} :=
  realised_qSet_coding_noSouslin_of exists_codingGround

end TopologyByExample.Forcing.UniverseProfile
