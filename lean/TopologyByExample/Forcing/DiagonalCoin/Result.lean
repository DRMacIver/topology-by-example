/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Local
public import TopologyByExample.Forcing.QSetIteration.Start
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.DiagonalCoin.Link
import TopologyByExample.Forcing.DiagonalCoin.Covering
import TopologyByExample.Forcing.DiagonalCoin.Bits

/-!
# An equivariant Cohen stage for moving Q-set rows

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel OrbitTree Coin

/-- A Cohen stage carrying the finite changes of the real it adds. It has
a centred colouring and escape labels in every subsequent model. -/
theorem exists_cohen {M₀ M : CTM.{u}} {d : EscapeData.{u}} (h : CohenStart M₀ M d) :
    ∃ R π b, Cohen M d R π b ∧
    ∀ B : Book M, (∀ β ∈ aleph2In M.carrier, B.Good β) →
      (∀ α ∈ aleph2In M.carrier, ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, α ∈ β ∧
        ∀ K, IsGeneric (B.poset (B.index_lt hβ)) K → B.rel hβ K = R) →
      ∀ G, ∀ hg : IsGeneric (B.poset B.index_top) G,
        ¬ MeagreCoveringEqAleph1In (M.extend _ hg).carrier := by
  obtain ⟨c, e, l⟩ := codes M.carrier
  obtain ⟨π, hp⟩ := l.exists_action
  obtain ⟨b, hb, ht⟩ := Coin.table l
  refine ⟨_, π, b, ⟨l.order_mem, hp.action, hb, perm hp, ?_, ?_, ?_⟩, covering l⟩
  · exact fun _ hg _ _ _ _ hr ↦ hp.order_mono (widen hg) hr
  · intro V _ hs _
    exact ⟨pre l, centred l hs, linked l hs (h.data.mono hs) h.index h.zero_label h.zero_finite⟩
  exact fun _ _ hs _ hh _ hn ↦ flip_bit hp ht hs hh hn

assert_standard_axioms exists_cohen

end TopologyByExample.Forcing.DiagonalQ
