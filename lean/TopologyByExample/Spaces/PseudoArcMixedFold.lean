/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PseudoArcFoldFamilies
import TopologyByExample.Spaces.PseudoArcLocalFold

/-!
# A mixed field for arbitrary connected families through the identity

Insert the family into just one coordinate of the folded field. In a
connected family moving a subcontinuum off itself, a zero of this field
yields an arbitrarily good approximation to any prescribed graph point
in the square of that subcontinuum. No equicontinuity is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.PseudoArcConstruction

variable {T : Type*} [TopologicalSpace T] [PreconnectedSpace T] {H : T × Space → Space}
  {B : Set Space} {δ η : ℝ}

/-- If a member of the family misses a neighbourhood of the left
endpoint on the region, some member takes a point near the right
endpoint close to the left one. -/
theorem LocalFold.mixed (L : LocalFold B δ η) (hH : Continuous H)
    (a : T) (ha : ∀ x, H (a, x) = x) (b : T)
    (hb : ∀ x ∈ B, δ ≤ dist (H (b, x)) L.p.val) :
    ∃ c : T, ∃ x ∈ B, dist x L.q.val < 2 * δ ∧ dist (H (c, x)) L.p.val < δ := by
  let F (z : T × L.D) := L.W (L.left z.2) (H (z.1, L.right z.2))
  have hf : Continuous F := L.continuous_W
    (L.continuous_left.comp continuous_snd)
    (hH.comp (continuous_fst.prodMk (L.continuous_right.comp continuous_snd)))
  have hh : HasContinuousLog (fun z => F (b, z)) :=
    HasContinuousLog.of_slit (hf.comp (continuous_const.prodMk continuous_id))
      (fun z => L.W_slit _ _ (hb (L.right z) (L.sub z.val.val.2.property)))
  obtain ⟨⟨c, z⟩, he⟩ : ∃ z, F z = 0 := by
    by_contra! hn
    apply L.not_log_D
    simpa only [F, ha] using HasContinuousLog.slice hf hn b hh a
  have hx : L.v (L.left z) = 1 - L.a := sub_eq_zero.mp (congrArg Complex.re he)
  have hy : L.v (H (c, L.right z)) = 2 - 3 * L.a := sub_eq_zero.mp (congrArg Complex.im he)
  have hu := (PseudoArcPseudoContraction.center L.ha' L.arms hx hy).1
  have hq : dist (L.left z) L.q.val < δ := by
    apply L.near
    rw [hu, L.uq, abs_le]
    constructor <;> linarith [L.ha]
  have hxy : dist (L.left z) (L.right z) < δ := L.dist_lt_M _
  exact ⟨c, L.right z, L.sub z.val.val.2.property,
    by linarith [dist_triangle (L.right z) (L.left z) L.q.val,
      dist_comm (L.left z) (L.right z)], L.near_left hy⟩

/-- A connected family through the identity that moves a subcontinuum
off itself approximates every graph point in the square of that
subcontinuum, using inputs in the subcontinuum. -/
theorem approximate_graph_of_disjoint (hH : Continuous H)
    (a : T) (ha : ∀ x, H (a, x) = x) (b : T) (hk : IsCompact B)
    (hc : IsPreconnected B) (hb : Disjoint B ((fun x => H (b, x)) '' B))
    {x y : Space} (hx : x ∈ B) (hy : y ∈ B) {ε : ℝ} (hε : 0 < ε) :
    ∃ c : T, ∃ z ∈ B, dist z x < ε ∧ dist (H (c, z)) y < ε := by
  by_cases he : y = x
  · exact ⟨a, x, hx, by simpa, by simpa [ha, he]⟩
  have hg (z : Space × Space) (hz : z ∈ B ×ˢ B) : 0 < dist (H (b, z.1)) z.2 :=
    dist_pos.mpr fun he => disjoint_left.mp hb hz.2 ⟨z.1, hz.1, he⟩
  obtain ⟨r, hr, hbound⟩ := exists_pos_forall_le_of_isCompact (hk.prod hk)
    ((hH.comp (continuous_const.prodMk continuous_fst)).dist continuous_snd) hg
  obtain ⟨δ, hδ, hd⟩ := exists_between (lt_min (lt_min hr
    (show 0 < ε / 3 by positivity)) (show 0 < dist y x / 5 by
      have := dist_pos.mpr he
      positivity))
  obtain ⟨hd', hd₁⟩ := lt_min_iff.mp hd
  obtain ⟨hd₂, hd₃⟩ := lt_min_iff.mp hd'
  obtain ⟨L, hp, hq⟩ := LocalFold.exists_near hk hc hy hx (η := δ)
    (by linarith) hδ le_rfl
  obtain ⟨c, z, hz, hzc, hzh⟩ := L.mixed hH a ha b
    (fun t ht => hd₂.le.trans (hbound (t, L.p) ⟨ht, L.sub L.p.property⟩))
  exact ⟨c, z, hz, by linarith [dist_triangle z L.q.val x],
    by linarith [dist_triangle (H (c, z)) L.p.val y]⟩

end TopologyByExample.PseudoArcConstruction
