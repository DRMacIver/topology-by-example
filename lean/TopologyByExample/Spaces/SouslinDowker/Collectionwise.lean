/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SouslinDowker.Size
public import TopologyByExample.Spaces.SouslinDowker.Dowker
public import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CountableClopenSeparation

/-!
# Collectionwise normality

Code nonempty members of a discrete closed family by subsets of the natural numbers.
The two subfamilies selected by each bit give disjoint closed unions. Above a common
level the cones separate all these pairs and hence separate all members of the family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.SouslinDowker

namespace Point

variable {T : Tree} {ι : Type} {H : ι → Set (Point T)}

private theorem codes (hd : IsDiscreteFamily H) :
    ∃ c : ι → Set ℕ, ∀ i j, (H i).Nonempty → (H j).Nonempty → c i = c j → i = j := by
  classical
  have hm : Cardinal.mk (Point T) ≤ Cardinal.mk (Set ℕ) := by
    rw [cardinality, Cardinal.mk_set_nat]
    exact Cardinal.aleph_one_le_continuum
  obtain ⟨e⟩ := hm
  have : Nonempty (Point T) := T.nonempty.map fun x ↦ ⟨x, 0⟩
  choose! p hp using fun i (h : (H i).Nonempty) ↦ h
  refine ⟨fun i ↦ e (p i), fun i j hi hj he ↦ ?_⟩
  by_contra hn
  exact disjoint_left.mp (hd.pairwiseDisjoint hn) (hp i hi) (e.injective he ▸ hp j hj)

private theorem disjoint_saturations (hc : ∀ i, IsClosed (H i)) (hd : IsDiscreteFamily H) :
    ∃ a, Pairwise fun i j ↦ Disjoint (saturated a (H i)) (saturated a (H j)) := by
  obtain ⟨c, hinj⟩ := codes hd
  let A := fun n ↦ ⋃ i ∈ {i | n ∈ c i}, H i
  let B := fun n ↦ ⋃ i ∈ {i | n ∉ c i}, H i
  have hd' (n) : Disjoint (A n) (B n) := by
    refine disjoint_left.mpr fun p hp hq ↦ ?_
    obtain ⟨i, hi, hp⟩ := mem_iUnion₂.mp hp
    obtain ⟨j, hj, hq⟩ := mem_iUnion₂.mp hq
    have hn : i ≠ j := fun he ↦ hj (he ▸ hi)
    exact disjoint_left.mp (hd.pairwiseDisjoint hn) hp hq
  choose a ha using fun n ↦ separate_cones (hd.isClosed_biUnion hc _)
    (hd.isClosed_biUnion hc _) (hd' n)
  obtain ⟨b, _, hb⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ a
  have he {x : T.Node} (hx : T.height x = b) {i j : ι} {p q : Point T}
      (hp : p ∈ H i) (hp' : p ∈ cone x) (hq : q ∈ H j) (hq' : q ∈ cone x) :
      c i ⊆ c j := by
    intro n hn
    by_contra hn'
    have ht := (hb n).trans_eq hx.symm
    obtain ⟨w, hw, hwx⟩ := T.initial x _ ht.le
    have hlt := hw.trans_lt ht
    exact ha n w hw p (mem_iUnion₂.mpr ⟨i, hn, hp⟩)
      ⟨T.trans hwx hp'.1, hlt.trans hp'.2⟩ q (mem_iUnion₂.mpr ⟨j, hn', hq⟩)
      ⟨T.trans hwx hq'.1, hlt.trans hq'.2⟩
  refine ⟨b, fun i j hij ↦ disjoint_left.mpr ?_⟩
  rintro r ⟨x, hx, hr, p, hp, hp'⟩ ⟨y, hy, hr', q, hq, hq'⟩
  have hxy : x = y := T.unique hr.1 hr'.1 (hx.trans hy.symm)
  subst y
  exact hij (hinj i j ⟨p, hp⟩ ⟨q, hq⟩
    (Subset.antisymm (he hx hp hp' hq hq') (he hx hq hq' hp hp')))

private theorem expand_low (hc : ∀ i, IsClosed (H i)) (hd : IsDiscreteFamily H)
    (a : OmegaOne) :
    ∃ U : ι → Set (Point T), (∀ i, IsOpen (U i)) ∧
      (∀ i, ∀ p ∈ H i, p.ht ≤ a → p ∈ U i) ∧
      (∀ i, ∀ p ∈ U i, p.ht ≤ a) ∧ Pairwise fun i j ↦ Disjoint (U i) (U j) := by
  let I := {p : Point T | p.ht ≤ a}
  have hi : IsClopen I := clopen_initial T a
  have : Countable I := countable_initial a
  have : LocallyCompactSpace I := hi.isOpen.isOpenEmbedding_subtypeVal.locallyCompactSpace
  have : CollectionwiseNormalSpace I := collectionwiseNormalSpace_of_countable_locallyCompact
  let F := fun i ↦ (Subtype.val : I → Point T) ⁻¹' H i
  have hf : IsDiscreteFamily F := by
    intro p
    obtain ⟨U, ho, hp, hU⟩ := hd p.val
    refine ⟨_, ho.preimage continuous_subtypeVal, hp, ?_⟩
    rintro i j ⟨x, hx, hxi⟩ ⟨y, hy, hyj⟩
    exact hU i j ⟨x, hx, hxi⟩ ⟨y, hy, hyj⟩
  obtain ⟨V, hv, hsub, hp⟩ := CollectionwiseNormalSpace.disjoint_open_expansion F
    (fun i ↦ (hc i).preimage continuous_subtypeVal) hf
  refine ⟨fun i ↦ Subtype.val '' V i, fun i ↦ hi.isOpen.isOpenMap_subtypeVal _ (hv i),
    fun i p hp hpa ↦ ⟨⟨p, hpa⟩, hsub i hp, rfl⟩, ?_, fun _ _ hij ↦
      disjoint_image_of_injective Subtype.val_injective (hp hij)⟩
  rintro _ _ ⟨p, _, rfl⟩
  exact p.property

/-- The clopen initial portion and the high cones together give disjoint expansions. -/
theorem disjoint_expansion (hc : ∀ i, IsClosed (H i)) (hd : IsDiscreteFamily H) :
    ∃ U : ι → Set (Point T), (∀ i, IsOpen (U i)) ∧ (∀ i, H i ⊆ U i) ∧
      Pairwise fun i j ↦ Disjoint (U i) (U j) := by
  obtain ⟨a, ha⟩ := disjoint_saturations hc hd
  obtain ⟨U, ho, hm, hb, hu⟩ := expand_low hc hd a
  have hx (i j) : Disjoint (U i) (saturated a (H j)) := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, he, hpx, _⟩
    exact (he.symm.trans_lt hpx.2).not_ge (hb i p hp)
  refine ⟨fun i ↦ U i ∪ saturated a (H i), fun i ↦
    (ho i).union (clopen_saturated _ _).isOpen, fun i p hp ↦ ?_, fun i j hij ↦ ?_⟩
  · rcases le_or_gt p.ht a with hl | hl
    · exact Or.inl (hm i p hp hl)
    · exact Or.inr (mem_saturated hp hl)
  · exact disjoint_union_left.mpr
      ⟨disjoint_union_right.mpr ⟨hu hij, hx _ _⟩,
        disjoint_union_right.mpr ⟨(hx _ _).symm, ha hij⟩⟩

instance : CollectionwiseNormalSpace (Point T) where
  expand _ hc hd := disjoint_expansion (fun i ↦ hc _ i.property) hd

end Point

end TopologyByExample.SouslinDowker
