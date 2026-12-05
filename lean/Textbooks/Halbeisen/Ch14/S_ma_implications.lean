/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.S.ma_implications: the chain MA, MA(σ-centred), MA(countable)

The item records two elementary facts about partial orders and then reads off a chain of implications between
Martin's Axiom and its variants for σ-centred and for countable posets. The Lean statements are four theorems. The
first two are facts about an arbitrary poset in an arbitrary universe: a countable poset is σ-centred, and a
σ-centred poset satisfies the countable chain condition (the glossary predicate `CCC`). The last two are the two
implications of the chain, stated with the glossary variant `MAProp` applied to the properties `IsSigmaCentred` and
`Countable`; the first takes the glossary predicate `MA` as its hypothesis-free antecedent. The composite implication
MA to MA(countable) is the composition of the two and is not stated separately. No hypothesis is added. The first
two facts are proved directly from the definitions: a countable poset is covered by the countably many singletons,
each of which is centred, and a centred set contains at most one member of a forcing antichain. The two implications
are instances of the monotonicity of the glossary variant `MAProp`. Nothing in the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

universe u

namespace Halbeisen

/-- Halbeisen 14.S.ma_implications. Every countable poset is σ-centred: it is the union of the countably many
singletons of its members, and each singleton is centred. -/
theorem countable_isSigmaCentred (P : Type u) [Preorder P] [Countable P] :
    IsSigmaCentred P := by
  refine ⟨Set.range (fun p : P => ({p} : Set P)), Set.countable_range _, ?_, ?_⟩
  · rintro c ⟨p, rfl⟩ F hF
    refine ⟨p, fun q hq => ?_⟩
    have hqp : q = p := Set.mem_singleton_iff.mp (hF (Finset.mem_coe.mpr hq))
    subst hqp
    exact le_rfl
  · apply Set.eq_univ_of_forall
    intro p
    exact Set.mem_sUnion.mpr ⟨{p}, ⟨p, rfl⟩, Set.mem_singleton p⟩

/-- Halbeisen 14.S.ma_implications. Every σ-centred poset satisfies the countable chain condition: distinct
members of a forcing antichain cannot lie in a common centred set, so each centred set contributes at most one
member. -/
theorem isSigmaCentred_ccc (P : Type u) [Preorder P] (hP : IsSigmaCentred P) : CCC P := by
  classical
  obtain ⟨C, hCc, hCcen, hCcov⟩ := hP
  intro A hA
  -- a centred set holds at most one member of a forcing antichain
  have hsub : ∀ c ∈ C, (A ∩ c).Subsingleton := by
    intro c hc a ha b hb
    by_contra hab
    obtain ⟨p, hp⟩ := hCcen c hc ({a, b} : Finset P) (by
      intro x hx
      simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton] at hx
      rcases hx with rfl | rfl
      · exact ha.2
      · exact hb.2)
    exact hA a ha.1 b hb.1 hab ⟨p, hp a (by simp), hp b (by simp)⟩
  have hcover : A ⊆ ⋃ c ∈ C, A ∩ c := by
    intro a ha
    have hmem : a ∈ ⋃₀ C := by
      rw [hCcov]
      exact Set.mem_univ a
    obtain ⟨c, hc, hac⟩ := Set.mem_sUnion.mp hmem
    exact Set.mem_biUnion hc ⟨ha, hac⟩
  refine Set.Countable.mono hcover (Set.Countable.biUnion hCc fun c hc => (hsub c hc).countable)

/-- Halbeisen 14.S.ma_implications. Martin's Axiom implies MA(σ-centred), since every σ-centred poset satisfies
the countable chain condition. -/
theorem ma_implies_maProp_sigma_centred :
    MA → MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P) := by
  intro h
  exact MAProp.mono (fun P _ hP => isSigmaCentred_ccc P hP) (ma_iff_maProp_ccc.mp h)

/-- Halbeisen 14.S.ma_implications. MA(σ-centred) implies MA(countable), since every countable poset is
σ-centred. -/
theorem maProp_sigma_centred_implies_maProp_countable :
    MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P) →
      MAProp (fun (P : Type) [Preorder P] => Countable P) := by
  intro h
  exact MAProp.mono (fun P _ hP => countable_isSigmaCentred P) h

end Halbeisen
