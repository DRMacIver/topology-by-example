/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.NoPrepare

/-!
# Viability of the two pieces

Every point x of positive height shares a predecessor of positive height
with every sufficiently high point. At all high cells, the masks may be
combined using the slack in the width bound. The two viability assertions
therefore hold for every avoidable family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.WAnchors

-- This class expresses a set-theoretic hypothesis. The positive
-- theorem under MA(ℵ₁) precludes an unconditional instance.
set_option linter.concreteInstances false

variable [Resources]

open PacketScott He FirstCountableScott CoherentScott

open ScottGame in
theorem merge_supports {t : ℚ} {c : Cell} {A B : Set (Entry Level)}
    (h : ∀ j, 0 < cost t (CoverFamilies.loc c j)) (ha : grid.narrow t c A)
    (hb : grid.narrow t c B) :
    Resources.system.fits (CoverFamilies.low t) (u t) c (code '' (A ∪ B)) := by
  intro j
  let m := CoverFamilies.quota (p t) c j
  have hsize : 2 * m ≤ CoverFamilies.quota (u t) c j :=
    (Nat.mul_le_mul_right _ (Nat.succ_le_succ (h j))).trans (enough _ _)
  obtain ⟨f, hf, hx⟩ := ha.2 j
  obtain ⟨g, hg, hy⟩ := hb.2 j
  let G a := if a < m then f a else g (a - m)
  refine ⟨G, fun k ↦ Resources.system.restrict (CoverFamilies.lt_high t).le Subset.rfl ?_, ?_⟩
  · unfold G
    split
    · exact hf _
    exact hg _
  rw [image_union]
  rintro a (ha | ha)
  · obtain ⟨k, hk, hka⟩ := hx _ ha
    change k < m at hk
    exact ⟨k, lt_of_lt_of_le (by omega : k < 2 * m) hsize, by simpa [G, hk] using hka⟩
  obtain ⟨k, hk, hka⟩ := hy _ ha
  change k < m at hk
  exact ⟨m + k, lt_of_lt_of_le (by omega : m + k < 2 * m) hsize, by simpa [G] using hka⟩

theorem merge_rows {t : ℚ} {c : Cell} {A B : Set (Entry Level)}
    (h : ∀ j k, 0 < cost t (index c j k))
    (h' : ∀ j, 0 < cost t (ScottGame.CoverFamilies.loc c j))
    (ha : grid.narrow t c A) (hb : grid.narrow t c B) :
    ∃ D, grid.wide t c D ∧ A ⊆ D ∧ B ⊆ D := by
  have hf := merge_supports h' ha hb
  obtain ⟨a, ha, hA⟩ := ha.1
  obtain ⟨b, hb, hB⟩ := hb.1
  let r : Masks := fun j k ↦ a j k ∪ b j k
  refine ⟨A ∪ B, ⟨⟨r, ?_, ?_⟩, hf⟩, subset_union_left, subset_union_right⟩
  case refine_2 =>
    rintro z (hz | hz) j k
    · exact (hA z hz j k).trans Finset.subset_union_left
    exact (hB z hz j k).trans Finset.subset_union_right
  intro j k
  refine (Finset.card_union_le _ _).trans ((add_le_add (ha j k) (hb j k)).trans ?_)
  rw [← two_mul]
  exact (Nat.mul_le_mul_right _ (Nat.succ_le_succ (h j k))).trans (enough _ _)

theorem merge_above (x : Space) (hx : 0 < x.ht) :
    ∃ M : ℚ, ∀ y : Space, M < y.ht → ∃ z : Space, 0 < z.ht ∧ z ≤ x ∧ z ≤ y := by
  obtain ⟨t, ht, ht'⟩ := exists_between hx
  obtain ⟨s, hs, hs'⟩ := exists_between ht
  obtain ⟨m, hm⟩ := ((ScottGame.Rows.finite_budget t 0).image (fun i ↦ i.1.1)).bddAbove
  obtain ⟨l, hl⟩ := ((finite_cost t 0).image (fun i ↦ i.1)).bddAbove
  refine ⟨max m (max l t), fun y hy ↦ ?_⟩
  obtain ⟨hmy, hlt⟩ := max_lt_iff.mp hy
  obtain ⟨hly, hty⟩ := max_lt_iff.mp hlt
  have step (c : Cell) : ∃ D, grid.wide t c D ∧ row x.E c ⊆ D ∧ row y.E c ⊆ D := by
    by_cases hc : c.1 < y.ht
    · exact ⟨_, grid.widen ((x.strict ht').2 c), Subset.rfl,
        fun _ h ↦ (hc.not_ge (y.bounds.2.2.1 _ h)).elim⟩
    refine merge_rows ?_ ?_ ((x.strict ht').2 c) ((y.strict hty).2 c)
    · intro j k
      by_contra! h
      exact (hmy.trans_le (le_of_not_gt hc)).not_ge (hm ⟨(c, j, k), h, rfl⟩)
    intro j
    by_contra! h
    exact (hly.trans_le (le_of_not_gt hc)).not_ge (hl ⟨(c.1, c.2, j), h, rfl⟩)
  choose D hd hdx hdy using step
  let E : Board Level := {z | s < z.1.1 ∧ z.2 ∈ D z.1}
  have he : Strict grid s E := by
    refine ⟨fun _ hz ↦ hz.1, fun c ↦ ?_⟩
    by_cases hc : s < c.1
    · have h : row E c = D c := Set.ext fun _ ↦ ⟨fun h ↦ h.2, fun h ↦ ⟨hc, h⟩⟩
      rw [h]
      exact grid.lower hs' (hd _)
    have h : row E c = ∅ := eq_empty_iff_forall_notMem.mpr fun _ h ↦ hc h.1
    rw [h]
    exact grid.zero _ _
  exact ⟨chosenLabel he, hs,
    fun z h ↦ Or.inr ⟨(x.strict (hs'.trans ht')).1 z h, hdx _ h⟩,
    fun z h ↦ Or.inr ⟨(y.strict (hs'.trans hty)).1 z h, hdy _ h⟩⟩

namespace Prep

/-- The composite inclusion of the packet space. -/
abbrev ι : Space → Z := j ∘ up

theorem i_order {x y : Space} : SpecLE (ι x) (ι y) ↔ x ≤ y :=
  jj.trans (Add.old_old.trans spec_iff)

/-- The image of the open strict height cut. -/
def high (t : ℚ) := ι '' {x : Space | t < x.ht}

theorem open_high (t : ℚ) : IsOpen (high t) := by
  suffices high t = Add.old '' (liftY '' (up '' {x : Space | t < x.ht})) by
    rw [this]
    exact Add.open_old (Add.open_old (Add.open_old (open_height _)))
  simp only [high, ι, j, image_comp]

theorem nonempty_high (t : ℚ) : (high t).Nonempty := by
  obtain ⟨s, hs⟩ := exists_gt t
  exact ⟨ι (peak grid s), mem_image_of_mem _ hs⟩

/-- Every positive point below the topPoint extends the minimal request,
regardless of which copy of its strict part is used. -/
theorem d_extends {x : Space} (hx : 0 < x.ht) (h : x ≤ topPoint) : SpecLE d (ι x) := by
  let u := dataOf (E := x.E) ⟨x.strict hx, clean_above x hx, h⟩
  exact dj.mpr (Add.atom_old.mpr ⟨_, mem_range_self (f := fun u ↦ copy u (request none u)) u,
    spec_iff.mpr (fun _ hz ↦ Or.inr hz)⟩)

variable {I : Set (Set Z)}

theorem viable (hi : Avoidable univ I) : P.Viable I := by
  rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩ _ h
  obtain ⟨M, hm⟩ := merge_above x hx
  apply hi.avoid h _ (open_high M) (by rw [univ_inter]; exact nonempty_high _)
  rintro _ ⟨_, y, hy, rfl⟩
  obtain ⟨z, hz, hzx, hzy⟩ := hm y hy
  exact mem_saturation_iff.mpr ⟨ι z, ⟨mem_image_of_mem _ (mem_image_of_mem _ hz),
    i_order.mpr hzx⟩, i_order.mpr hzy⟩

/-- A viable singleton in the preceding window. -/
def parent : Piece VV where
  carrier := {d}
  compact := isCompact_singleton
  bound := d
  mem := d_in
  below := fun _ h ↦ (mem_singleton_iff.mp h) ▸ specLE_refl _
  covers := fun _ _ he ↦ ⟨d, mem_singleton _, (Add.minimal he).symm ▸ specLE_refl _⟩

theorem viable_parent (hi : Avoidable univ I) : parent.Viable I := by
  intro z _ hz h
  obtain rfl := show z = d from Add.minimal hz
  obtain ⟨M, hm⟩ := merge_above topPoint zero_lt_one
  apply hi.avoid h _ (open_high M) (by rw [univ_inter]; exact nonempty_high _)
  rintro _ ⟨_, y, hy, rfl⟩
  obtain ⟨z, hz, hzx, hzy⟩ := hm y hy
  exact mem_saturation_iff.mpr ⟨d, ⟨d_in, specLE_refl _⟩, (d_extends hz hzx).trans
    (i_order.mpr hzy)⟩

theorem strong_parent : parent.Strong VV d := by
  refine ⟨⟨mem_singleton _, fun _ _ h ↦
    ⟨parent, Piece.Refines.refl _, singleton_subset_iff.mpr h⟩⟩, ?_⟩
  intro n x _ he U _ hu
  obtain rfl := Add.minimal he
  refine ⟨parent, Piece.Refines.refl _, singleton_subset_iff.mpr hu, ?_⟩
  intro r hr
  obtain ⟨x, hx⟩ := r.nonempty
  obtain rfl := mem_singleton_iff.mp (hr.subset hx)
  exact ⟨d, hx, d, d_mem _, specLE_refl _, specLE_refl _⟩

end Prep

end TopologyByExample.WAnchors
