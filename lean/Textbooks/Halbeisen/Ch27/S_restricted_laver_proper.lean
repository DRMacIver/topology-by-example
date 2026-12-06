/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch27

/-!
# Halbeisen 27.S.restricted_laver_proper: restricted Laver forcing satisfies the countable chain condition

The item recalls that, for a free filter `F`, the restricted Laver forcing `𝕃_F` is σ-centred (the recalled fact
is Fact 27.0 and is not restated here), and that σ-centred forcing notions satisfy the countable chain condition
and are therefore proper. The in-scope claim is that `LaverRestricted F` satisfies the countable chain condition
(the glossary predicate `CCC`) for every free filter `F`. The freeness of `F` is the restored condition
`IsFreeFilter F`, which the glossary notion `LaverRestricted` drops.

The proof does not go through σ-centredness. Two conditions with the same stem have a common extension: the
intersection of their trees is a tree with that stem, and each of its successor sets is an intersection of two
members of `F`, hence infinite because `F` is free. So in a forcing antichain distinct members have distinct
stems, and the stems form a countable set of finite sequences.

Left out of this statement: the properness of `𝕃_F` for every free filter `F`, and the properness of the
unrestricted poset of conditions. Both are model-theoretic statements, phrased in terms of generic objects and
of countable elementary substructures, and are deferred (class DEFERRED_META).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Two conditions of `𝕃_F` with the same stem have a common extension in `𝕃_F`. The stem is shared, and the
tree of the extension is the intersection of the two trees. Each node of that intersection that extends the
stem has successor set equal to the intersection of two members of `F`, which is again a member of `F` and
hence infinite, because `F` is free. -/
private theorem laverRestricted_compatible_of_stem_eq (F : Filter ℕ) (hF : IsFreeFilter F)
    (p q : LaverRestricted F) (hpq : p.1.stem = q.1.stem) :
    Compatible (· ≤ ·) p q := by
  obtain ⟨p, hp⟩ := p
  obtain ⟨q, hq⟩ := q
  have hsq : p.stem ∈ q.tree := by
    rw [hpq]
    exact q.isStem.1
  have hTree : IsIncTree (p.tree ∩ q.tree) :=
    ⟨fun t ht => p.isTree.1 ht.1,
      fun t ht v hv => ⟨p.isTree.2 t ht.1 v hv, q.isTree.2 t ht.2 v hv⟩⟩
  have hnext : ∀ t ∈ p.tree ∩ q.tree, InitSeg p.stem t → nextSet (p.tree ∩ q.tree) t ∈ F := by
    intro t ht hst
    have hst' : InitSeg q.stem t := by
      rw [← hpq]
      exact hst
    have hEq : nextSet (p.tree ∩ q.tree) t = p.next t ∩ q.next t := Set.ext fun n => Iff.rfl
    rw [hEq]
    exact Filter.inter_mem (hp t ht.1 hst) (hq t ht.2 hst')
  have hStem : IsLaverStem (p.tree ∩ q.tree) p.stem := by
    refine ⟨⟨p.isStem.1, hsq⟩, fun t ht => p.isStem.2.1 t ht.1, fun t ht hst => ?_⟩
    exact hF.1 _ (hnext t ht hst)
  have hRes : ∀ t ∈ p.tree ∩ q.tree, InitSeg p.stem t → nextSet (p.tree ∩ q.tree) t ∈ F := hnext
  refine ⟨⟨LaverCondition.mk p.stem (p.tree ∩ q.tree) hTree hStem, hRes⟩, ?_, ?_⟩
  · show InitSeg p.stem p.stem ∧ p.tree ∩ q.tree ⊆ p.tree
    exact ⟨initSeg_refl _, Set.inter_subset_left⟩
  · show InitSeg q.stem p.stem ∧ p.tree ∩ q.tree ⊆ q.tree
    refine ⟨?_, Set.inter_subset_right⟩
    rw [hpq]
    exact initSeg_refl _

/-- Halbeisen 27.S.restricted_laver_proper. For every free filter `F`, the restricted Laver forcing `𝕃_F`
satisfies the countable chain condition. -/
theorem laverRestricted_ccc (F : Filter ℕ) (hF : IsFreeFilter F) :
    CCC (LaverRestricted F) := by
  intro A hA
  have hinj : Set.InjOn (fun p : LaverRestricted F => p.1.stem) A := by
    intro p hp q hq hpq
    by_contra hne
    exact hA p hp q hq hne (laverRestricted_compatible_of_stem_eq F hF p q hpq)
  exact Set.MapsTo.countable_of_injOn (Set.mapsTo_univ _ _) hinj Set.countable_univ

end Halbeisen
