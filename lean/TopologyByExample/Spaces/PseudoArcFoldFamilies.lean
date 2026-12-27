/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PseudoArcFoldWinding
import TopologyByExample.Theorems.TinyBundle047

/-!
# Compact connected families through the identity of the pseudo-arc

One self-map moving a point moves a whole subcontinuum away from
itself, with a positive separation. The folded field of this map
then has a logarithm. At a sufficiently fine scale a connected family
of maps inherits this logarithm, ruling out the identity in that family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PseudoArcConstruction

/-- If two continuous self-maps move the same point, a small compact
connected set near it can be separated from both its images. The
separation scale can be chosen smaller than an eighth of its diameter. -/
theorem moving_continuum {f g : Space → Space} (hf : Continuous f) (hg : Continuous g)
    {x : Space} (hfx : f x ≠ x) (hgx : g x ≠ x) :
    ∃ (B : Set Space) (η : ℝ), 0 < η ∧ IsCompact B ∧ IsPreconnected B ∧
      (∃ s ∈ B, ∃ t ∈ B, 8 * η < dist s t) ∧
      (∀ s ∈ B, ∀ t ∈ B, η ≤ dist (f s) t) ∧
      (∀ s ∈ B, ∀ t ∈ B, η ≤ dist (g s) t) := by
  obtain ⟨r, hr, hr'⟩ := exists_between
    (half_pos (lt_min (dist_pos.mpr hfx) (dist_pos.mpr hgx)))
  have hfr : 2 * r < dist (f x) x := by linarith [min_le_left (dist (f x) x) (dist (g x) x)]
  have hgr : 2 * r < dist (g x) x := by linarith [min_le_right (dist (f x) x) (dist (g x) x)]
  let O := {s | dist s x < r ∧ 2 * r < dist (f s) x ∧ 2 * r < dist (g s) x}
  have ho : O ∈ 𝓝 x := by
    have hO : IsOpen O := (isOpen_lt (continuous_id.dist continuous_const) continuous_const).inter
      ((isOpen_lt continuous_const (hf.dist continuous_const)).inter
        (isOpen_lt continuous_const (hg.dist continuous_const)))
    exact hO.mem_nhds ⟨by simpa using hr, hfr, hgr⟩
  obtain ⟨B, -, hB, hk, hc, hn⟩ :=
    MillerTheory.exists_local_subcontinuum isClosed_univ isPreconnected_univ
      nontrivial_univ.not_subsingleton (mem_univ x) ho
  obtain ⟨s, hs, t, ht, hst⟩ := Set.not_subsingleton_iff.mp hn
  obtain ⟨η, hη, hη'⟩ := exists_between
    (lt_min hr (show 0 < dist s t / 8 from by have := dist_pos.mpr hst; positivity))
  obtain ⟨hrη, hdη⟩ := lt_min_iff.mp hη'
  refine ⟨B, η, hη, hk, hc, ⟨s, hs, t, ht, by linarith⟩, ?_, ?_⟩
  · intro z hz w hw
    linarith [(hB hz).2.2.1, (hB hw).2.1, dist_triangle (f z) w x]
  · intro z hz w hw
    linarith [(hB hz).2.2.2, (hB hw).2.1, dist_triangle (g z) w x]

namespace LocalFold

variable {B : Set Space} {δ η : ℝ} (L : LocalFold B δ η)

/-- The first projection from the diagonal component is continuous. -/
theorem continuous_left : Continuous L.left :=
  continuous_subtypeVal.comp (continuous_fst.comp
    (continuous_subtypeVal.comp continuous_subtypeVal))

/-- The second projection from the diagonal component is continuous. -/
theorem continuous_right : Continuous L.right :=
  continuous_subtypeVal.comp (continuous_snd.comp
    (continuous_subtypeVal.comp continuous_subtypeVal))

/-- If one map moves the region away from itself, a logarithm exists
on the diagonal component for every member of a connected family whose
images of δ-close points are η-close. -/
theorem log_family {T : Type*} [TopologicalSpace T] [PreconnectedSpace T]
    {H : T × Space → Space} (hH : Continuous H) (hle : δ ≤ η)
    (hs : ∀ t x y, dist x y < δ → dist (H (t, x)) (H (t, y)) < η)
    (a : T) (ha : ∀ x ∈ B, ∀ y ∈ B, η ≤ dist (H (a, x)) y) (b : T) :
    HasContinuousLog (fun z : L.D => L.W (H (b, L.left z)) (H (b, L.right z))) := by
  let F (z : T × L.D) := L.W (H (z.1, L.left z.2)) (H (z.1, L.right z.2))
  have hf : Continuous F := L.continuous_W
    (hH.comp (continuous_fst.prodMk (L.continuous_left.comp continuous_snd)))
    (hH.comp (continuous_fst.prodMk (L.continuous_right.comp continuous_snd)))
  have hn (z) : F z ≠ 0 := L.W_ne hle (hs _ _ _ (L.dist_lt_M z.2.val))
  refine HasContinuousLog.slice hf hn a (HasContinuousLog.of_slit
    (hf.comp (continuous_const.prodMk continuous_id)) ?_) b
  intro z
  exact L.W_slit _ _ (hle.trans (ha (L.right z) (L.sub z.val.val.2.property)
    _ (L.sub L.p.property)))

end LocalFold

/-- In a connected uniformly equicontinuous family of pseudo-arc self-maps,
if one map is the identity then all are. -/
theorem identity_of_family {T : Type*} [TopologicalSpace T] [PreconnectedSpace T]
    {H : T × Space → Space} (hH : Continuous H)
    (hs : ∀ η : ℝ, 0 < η → ∃ δ : ℝ, 0 < δ ∧
      ∀ t x y, dist x y < δ → dist (H (t, x)) (H (t, y)) < η)
    (b : T) (hb : ∀ x, H (b, x) = x) (a : T) (x : Space) : H (a, x) = x := by
  by_contra h
  have hf : Continuous (fun y => H (a, y)) := hH.comp (continuous_const.prodMk continuous_id)
  obtain ⟨B, η, hη, hk, hc, ⟨s, hsB, t, htB, hd⟩, hm, -⟩ := moving_continuum hf hf h h
  obtain ⟨ε, hε, hscale⟩ := hs η hη
  obtain ⟨L⟩ := LocalFold.exists_of_dist hk hc hsB htB hd (lt_min hε hη) (min_le_right _ _)
  refine L.not_log_D ?_
  simpa only [hb] using L.log_family hH (min_le_right _ _)
    (fun c y z hyz => hscale c y z (hyz.trans_le (min_le_left _ _))) a hm b

/-- The identity of the pseudo-arc admits no nonconstant deformation
parametrised by a compact connected space, even without paths. -/
theorem identity_of_compact_family {T : Type*} [TopologicalSpace T] [CompactSpace T]
    [PreconnectedSpace T] {H : T × Space → Space} (hH : Continuous H)
    (b : T) (hb : ∀ x, H (b, x) = x) (a : T) (x : Space) : H (a, x) = x := by
  refine identity_of_family hH ?_ b hb a x
  intro η hη
  let bad := {z : T × (Space × Space) | η ≤ dist (H (z.1, z.2.1)) (H (z.1, z.2.2))}
  have hc : IsClosed bad := isClosed_le continuous_const (by fun_prop)
  have hp (z) (hz : z ∈ bad) : 0 < dist z.2.1 z.2.2 := by
    apply dist_pos.mpr
    intro he
    change η ≤ dist (H (z.1, z.2.1)) (H (z.1, z.2.2)) at hz
    rw [he, dist_self] at hz
    exact hη.not_ge hz
  obtain ⟨δ, hd, ht⟩ := exists_pos_forall_le_of_isCompact hc.isCompact
    ((continuous_fst.comp continuous_snd).dist (continuous_snd.comp continuous_snd)) hp
  exact ⟨δ, hd, fun t y z h => lt_of_not_ge fun h' => h.not_ge (ht (t, y, z) h')⟩

end TopologyByExample.PseudoArcConstruction
