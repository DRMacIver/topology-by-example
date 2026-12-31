/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DSeven.Code
public import TopologyByExample.OpenProblems.Resolved.DSeven.Bounds

/-!
# Reflection of cellularity and cardinality into the ground space

Disjoint open traces have representatives meeting only in a bounded set.
A large enough family can be thinned so one common bound suffices.
In addition, a large remainder requires every tail of the ground space to
be large, by the Hausdorff bound for closures.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.DSeven

open Set Filter Topology Cardinal Function

variable {X : Type} [TopologicalSpace X] [T35Space X] [SigmaCompactSpace X]
  {κ : Cardinal.{0}} (K : CompactExhaustion X)

theorem spacious_of_cellularity (s : Scale κ) (hκ : ℵ₀ < κ)
    (hc : κ ≤ topCellularity (Rem X)) : Spacious True K univ κ := by
  classical
  intro A ha m
  let μ := max ℵ₀ #A
  have hlt := (s.small (s.small (show μ < κ from max_lt hκ ha))).trans_le hc
  unfold topCellularity at hlt
  obtain ⟨_, ⟨𝒰, hu, hd, rfl⟩, hbig⟩ := exists_lt_of_lt_csSup' hlt
  have hex (a : 𝒰) : ∃ U : Set X, IsOpen U ∧ (ext U).Nonempty ∧ ext U ⊆ a.val := by
    obtain ⟨ho, p, hp⟩ := hu _ a.property
    obtain ⟨U, hU, hmem, hs⟩ := ext_basis ho hp
    exact ⟨U, hU, ⟨p, hmem⟩, hs⟩
  choose U ho hn hs using hex
  have hbound (a b : 𝒰) : ∃ k, a ≠ b → U a ∩ U b ⊆ K k := by
    by_cases h : a = b
    · exact ⟨0, fun hn => (hn h).elim⟩
    have he : ¬Escapes K (U a ∩ U b) := by
      intro h'
      obtain ⟨p, hp⟩ := ext_of_escapes K ((ho _).inter (ho _)) h'
      rw [ext_inter] at hp
      exact disjoint_left.mp (hd a.property b.property (mt Subtype.ext h))
        (hs a hp.1) (hs b hp.2)
    unfold Escapes at he
    push Not at he
    obtain ⟨k, hk⟩ := he
    exact ⟨k, fun _ => hk⟩
  choose k hk using hbound
  obtain ⟨B, j, hb, hj⟩ := pairs (show ℵ₀ ≤ μ from le_max_left _ _) hbig k
  obtain ⟨g⟩ := (le_max_right ℵ₀ #A).trans hb.le
  let e : A ↪ 𝒰 := g.trans (Embedding.subtype _)
  let V (a) := U (e a) \ K (max m j)
  have dis : Pairwise (Disjoint on V) := by
    intro a b hab
    refine disjoint_left.mpr fun y hy hy' => hy.2 (K.subset (le_max_right _ _) ?_)
    rcases hj _ (g a).property _ (g b).property (e.injective.ne hab) with hh | hh
    · exact hh ▸ hk _ _ (e.injective.ne hab) ⟨hy.1, hy'.1⟩
    · exact hh ▸ hk _ _ (e.injective.ne hab.symm) ⟨hy'.1, hy.1⟩
  choose x hx hx' using fun a => escapes_of_ext K (hn (e a)) (max m j)
  have hm (a) : x a ∈ V a := ⟨hx a, hx' a⟩
  refine ⟨⟨x, V, fun _ => (ho _).sdiff (K.isCompact _).isClosed, hm,
    fun _ _ h => disjoint_left.mp (dis h) (hm _), fun _ => dis⟩, ?_⟩
  exact fun _ _ h => ⟨trivial, fun h' => h.2 (K.subset (le_max_left _ _) h')⟩

omit [T35Space X] [SigmaCompactSpace X] in
theorem tail_large (s : Scale κ) (hx : κ ≤ #(Rem X)) (n : ℕ) : κ ≤ #↥((K n)ᶜ) := by
  have hsub : (range (stoneCechUnit : X → StoneCech X))ᶜ ⊆
      closure (stoneCechUnit '' (K n)ᶜ) := by
    intro p hp
    have h : p ∈ closure (stoneCechUnit '' (K n ∪ (K n)ᶜ)) := by
      rw [union_compl_self, image_univ]
      exact denseRange_stoneCechUnit _
    rw [image_union, closure_union,
      ((K.isCompact n).image continuous_stoneCechUnit).isClosed.closure_eq] at h
    exact h.resolve_left fun h' => hp (image_subset_range _ _ h')
  by_contra! h
  exact hx.not_gt ((mk_le_mk_of_subset hsub).trans_lt
    (small_closure s (mk_image_le.trans_lt h)))

omit [SigmaCompactSpace X] in
theorem spacious_of_size (s : Scale κ) (hκ : ℵ₀ < κ) (hx : κ ≤ #(Rem X)) :
    Spacious False K univ κ :=
  large_open s hκ K isOpen_univ fun m => by
    rw [Set.sdiff_eq, univ_inter]
    exact tail_large K s hx m

end TopologyByExample.OpenProblems.Resolved.DSeven
