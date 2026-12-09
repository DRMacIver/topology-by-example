/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.TreeMaps2

/-!
# The tree maps

On the parameter space `tmP = H × [0, 1] × A` (with `H` the itinerary space) we define the maps
`σt k : tmP → tmT k` onto the realizations of the level-`k` chains of stars: the point `(z, s, a)`
goes to the point at parameter `s` of the leg of `tmT k` given by the lap of `a` and the cell of
`z`. These maps are continuous and surjective, respect the identifications of the continuum built
from `tmP` (`σt_eq_of_dEnd`, `σt_eq_of_eEnd`), and each determines the previous one (`σt_mono`).

The tree maps follow P. Minc, *A weakly chainable tree-like continuum without the fixed point
property*, Trans. Amer. Math. Soc. 351 (1999), §4, in a simplified form; the simplification is the
agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### The maps -/

/-- The parameter space of the construction. -/
abbrev tmP : Type := ItinSpace gE obs × unitInterval × A

/-- The `k`-th tree: the realization of the chain of stars `tmD k`. -/
abbrev tmT (k : ℕ) : Type := Realization (tmD k).graph

/-- The `k`-th tree has tree covers refining its finite open covers. -/
theorem tmT_hasTreeCovers (k : ℕ) : HasTreeCovers (tmT k) :=
  hasTreeCovers_realization (tmD k).isTree

/-- The `k`-th tree map: `(z, s, a)` goes to the point at parameter `s` of the leg of the lap of `a`
and the cell of `z`. -/
def σt (k : ℕ) : C(tmP, tmT k) where
  toFun p := ⟨(tmD k).tmLegPt (tmLap k p.2.2) (tmCellOf k p.1) p.2.1,
    StarChainData.tmLegPt_mem _ _ p.2.1.property⟩
  continuous_toFun := by
    let F : (Fin (2 * (tmD k).Nh) × tmC k) × ℝ → ((tmD k).Vert → ℝ) :=
      fun q ↦ (tmD k).tmLegPt q.1.1 q.1.2 q.2
    have hF : Continuous F := continuous_prod_of_discrete_left.mpr fun q ↦
      StarChainData.tm_continuous_tmLegPt q.1 q.2
    have hg : Continuous fun p : tmP ↦ ((tmLap k p.2.2, tmCellOf k p.1), (p.2.1 : ℝ)) :=
      (((continuous_tmLap k).comp (continuous_snd.comp continuous_snd)).prodMk
        ((continuous_tmCellOf k).comp continuous_fst)).prodMk
        (continuous_subtypeVal.comp (continuous_fst.comp continuous_snd))
    exact (hF.comp hg).subtype_mk _

/-- The underlying point of `σt k p`. -/
theorem coe_σt (k : ℕ) (p : tmP) :
    (σt k p : (tmD k).Vert → ℝ) = (tmD k).tmLegPt (tmLap k p.2.2) (tmCellOf k p.1) p.2.1 := rfl

/-- Two points have the same image under `σt k` iff their parameters agree and, according to the
parameter, the base vertices, middle vertices or centres of their legs agree. -/
theorem σt_eq_iff {k : ℕ} {p p' : tmP} : σt k p = σt k p' ↔ p.2.1 = p'.2.1 ∧
    ((p.2.1 : ℝ) = 0 → (tmD k).legBase (tmLap k p.2.2) (tmCellOf k p.1) =
      (tmD k).legBase (tmLap k p'.2.2) (tmCellOf k p'.1)) ∧
    (0 < (p.2.1 : ℝ) → (p.2.1 : ℝ) < 1 → (tmD k).legMid (tmLap k p.2.2) (tmCellOf k p.1) =
      (tmD k).legMid (tmLap k p'.2.2) (tmCellOf k p'.1)) ∧
    ((p.2.1 : ℝ) = 1 → (tmD k).center (tmLap k p.2.2) = (tmD k).center (tmLap k p'.2.2)) := by
  rw [Subtype.ext_iff, coe_σt, coe_σt, StarChainData.tmLegPt_eq_iff p.2.1.property,
    ← Subtype.ext_iff]

/-! ### Surjectivity -/

/-- The tree maps are surjective. -/
theorem σt_surjective (k : ℕ) : Function.Surjective (σt k) := by
  rintro ⟨x, hx⟩
  obtain ⟨m, c, s, hs, rfl⟩ := StarChainData.exists_tmLegPt hx
  obtain ⟨z, hz⟩ := c.property
  have hm : (m : ℕ) < N (tmL k) := by
    have : (m : ℕ) < 2 * tmNh k := m.isLt
    rwa [two_mul_tmNh] at this
  refine ⟨(z, ⟨s, hs⟩, tmALap (tmL k) m), Subtype.ext ?_⟩
  rw [coe_σt]
  have h1 : tmLap k (tmALap (tmL k) m) = m := Fin.ext (lapIdx_tmALap hm)
  have h2 : tmCellOf k z = c := Subtype.ext hz
  rw [h1, h2]

/-! ### Respecting the identifications -/

/-- The laps at level `tmL k` lie below those at level `tmL (k + 1)`. -/
theorem tmL_le_succ (k : ℕ) : tmL k ≤ tmL (k + 1) := by unfold tmL; omega

/-- If two ends agree at level `tmL k`, the base vertices on the cell of `z` agree, provided that
`z` has the cell of the itinerary of the end whenever the E-pair is not merged. -/
theorem tm_legBase_eq_of_eEnd {k : ℕ} {a a' : A} {z : ItinSpace gE obs}
    (he : (eEnd a).val (tmL k) = (eEnd a').val (tmL k))
    (hz : ∀ hne : eEnd a ≠ e, ((eEnd a).val (k + 2) : ℝ) ≠ 0 →
      tmCellOf k z = tmCellOf k (tmW ⟨eEnd a, eEnd_mem_E a, hne⟩)) :
    (tmD k).legBase (tmLap k a) (tmCellOf k z) = (tmD k).legBase (tmLap k a') (tmCellOf k z) := by
  rcases tm_lap_cases_of_eEnd he with h | ⟨u, h1, h2, hm, hx⟩
  · rw [h]
  refine StarChainData.legBase_eq_legBase_iff.mpr (Or.inr ⟨rfl, u, h1, hm, ?_⟩)
  by_cases hmu : (tmD k).merged u
  · exact Or.inl hmu
  refine Or.inr ?_
  have hu : ¬ N (k + 2) ∣ u := fun hd ↦ hmu ⟨hd, h1, h2⟩
  have hx' := hx
  rw [tmL_eq] at hx'
  have h0 : ((eEnd a).val (k + 2) : ℝ) ≠ 0 := fun h0 ↦ hu ((tm_coord_eq_zero_iff hx').mp h0)
  have hne : eEnd a ≠ e := fun h ↦ h0 (by rw [h]; rfl)
  rw [tmD_γ, tmGamma_spec h1 h2 hu ⟨eEnd a, eEnd_mem_E a, hne⟩ hx, hz hne h0]

/-- `σt k` identifies the points over a common end `dEnd`. -/
theorem σt_eq_of_dEnd (k : ℕ) {z z' : ItinSpace gE obs} {s s' : unitInterval} {a a' : A}
    (hs : s = 1) (hs' : s' = 1) (hd : dEnd a = dEnd a') : σt k (z, s, a) = σt k (z', s', a') := by
  subst hs hs'
  refine σt_eq_iff.mpr ⟨rfl, fun h ↦ absurd h one_ne_zero, fun _ h ↦ absurd h (lt_irrefl _),
    fun _ ↦ StarChainData.center_eq_of_div_two_eq ?_⟩
  exact tm_dEnd_coord_eq_iff.mp (congrArg (fun x : Base ↦ x.val (tmL k)) hd)

/-- `σt k` identifies the points `(z, 0, a)` and `(z, 0, a')` over a common end `eEnd a = eEnd a'`
when `z` is the itinerary of that end. -/
theorem σt_eq_of_eEnd (k : ℕ) {z z' : ItinSpace gE obs} {s s' : unitInterval} {a a' : A}
    (hs : s = 0) (hs' : s' = 0) (hz : z = z') (he : eEnd a = eEnd a') (ha : a ≠ a0)
    (hw : z = tmW ⟨eEnd a, eEnd_mem_E a, eEnd_ne_e ha⟩) : σt k (z, s, a) = σt k (z', s', a') := by
  subst hs hs' hz
  refine σt_eq_iff.mpr ⟨rfl, fun _ ↦ ?_, fun h ↦ absurd h (lt_irrefl _),
    fun h ↦ absurd h zero_ne_one⟩
  refine tm_legBase_eq_of_eEnd (congrArg (fun x : Base ↦ x.val (tmL k)) he) fun hne _ ↦ ?_
  rw [hw]

/-! ### Monotonicity -/

/-- Equal laps at level `tmL (k + 1)` give equal laps at level `tmL k`. -/
theorem tmLap_eq_of_succ {k : ℕ} {a a' : A} (h : tmLap (k + 1) a = tmLap (k + 1) a') :
    tmLap k a = tmLap k a' := by
  apply Fin.ext
  simp only [tmLap_val]
  exact tm_lapIdx_eq_of_coord_eq
    (coord_eq_of_le (tm_coord_eq_of_lapIdx_eq (congrArg Fin.val h)) (tmL_le_succ k))

/-- A thread over an E-point `2 t / N (tmL (k + 1))` with `N (k + 3) ∣ t` vanishes at level
`k + 2`. -/
theorem tm_coord_eq_zero_of_succ {x : Base} {k t : ℕ}
    (hx : (N (tmL (k + 1)) : ℝ) * (x.val (tmL (k + 1)) : ℝ) = 2 * t) (hd : N (k + 3) ∣ t) :
    (x.val (k + 2) : ℝ) = 0 := by
  rw [show tmL (k + 1) = k + 2 + (2 * k + 4) by unfold tmL; ring] at hx
  exact (tm_coord_eq_zero_iff hx).mpr ((tm_N_dvd_N (by omega)).trans hd)

/-- A merged E-pair of the `(k + 1)`-th tree gives related laps in the `k`-th tree. -/
theorem tmLapRel_of_merged_succ {k t : ℕ} {a a' : A} (ht : (tmD (k + 1)).merged t)
    (hm : ((tmLap (k + 1) a : ℕ) = 2 * t - 1 ∧ (tmLap (k + 1) a' : ℕ) = 2 * t) ∨
      ((tmLap (k + 1) a : ℕ) = 2 * t ∧ (tmLap (k + 1) a' : ℕ) = 2 * t - 1)) :
    TmLapRel k a a' := by
  obtain ⟨hd, h1, -⟩ := ht
  simp only [tmLap_val] at hm
  have hp : (lapIdx a (tmL (k + 1)) + 1) / 2 = t := by omega
  have hp' : (lapIdx a' (tmL (k + 1)) + 1) / 2 = t := by omega
  refine tmLapRel_of_eEnd (coord_eq_of_le (tm_eEnd_coord_eq_iff.mpr (hp.trans hp'.symm))
    (tmL_le_succ k)) (tm_coord_eq_zero_of_succ (t := t) ?_ hd)
  rw [tm_mul_eEnd_coord, hp]

/-- Middle vertices of the `(k + 1)`-th tree determine those of the `k`-th tree. -/
theorem tm_legMid_mono {k : ℕ} {a a' : A} {z z' : ItinSpace gE obs}
    (h : (tmD (k + 1)).legMid (tmLap (k + 1) a) (tmCellOf (k + 1) z) =
      (tmD (k + 1)).legMid (tmLap (k + 1) a') (tmCellOf (k + 1) z')) :
    (tmD k).legMid (tmLap k a) (tmCellOf k z) = (tmD k).legMid (tmLap k a') (tmCellOf k z') := by
  obtain ⟨hc, hm | ⟨t, ht, hm⟩⟩ := StarChainData.legMid_eq_legMid_iff.mp h
  · rw [tmCellOf_eq_of_succ hc, tmLap_eq_of_succ hm]
  · rw [tmCellOf_eq_of_succ hc]
    exact (tmLapRel_of_merged_succ ht hm).legMid_eq _

/-- Base vertices of the `(k + 1)`-th tree determine those of the `k`-th tree. -/
theorem tm_legBase_mono {k : ℕ} {a a' : A} {z z' : ItinSpace gE obs}
    (h : (tmD (k + 1)).legBase (tmLap (k + 1) a) (tmCellOf (k + 1) z) =
      (tmD (k + 1)).legBase (tmLap (k + 1) a') (tmCellOf (k + 1) z')) :
    (tmD k).legBase (tmLap k a) (tmCellOf k z) =
      (tmD k).legBase (tmLap k a') (tmCellOf k z') := by
  rcases StarChainData.legBase_eq_legBase_iff.mp h with ⟨hm, hc⟩ | ⟨hc, t, h1, hm, hγ⟩
  · rw [tmCellOf_eq_of_succ hc, tmLap_eq_of_succ hm]
  rw [← tmCellOf_eq_of_succ (k := k) hc]
  by_cases hmt : (tmD (k + 1)).merged t
  · exact (tmLapRel_of_merged_succ hmt hm).legBase_eq _
  have hγ' : tmCellOf (k + 1) z = tmGamma (k + 1) t := by
    rcases hγ with hγ | hγ
    · exact absurd hγ hmt
    · exact hγ
  have h2 : t < tmNh (k + 1) := by
    have : lapIdx a (tmL (k + 1)) < 2 * tmNh (k + 1) := (tmLap (k + 1) a).isLt
    have : lapIdx a' (tmL (k + 1)) < 2 * tmNh (k + 1) := (tmLap (k + 1) a').isLt
    simp only [tmLap_val] at hm
    omega
  simp only [tmLap_val] at hm
  have hp : (lapIdx a (tmL (k + 1)) + 1) / 2 = t := by omega
  have hp' : (lapIdx a' (tmL (k + 1)) + 1) / 2 = t := by omega
  have hx : (N (tmL (k + 1)) : ℝ) * ((eEnd a).val (tmL (k + 1)) : ℝ) = 2 * t := by
    rw [tm_mul_eEnd_coord, hp]
  refine tm_legBase_eq_of_eEnd (coord_eq_of_le (tm_eEnd_coord_eq_iff.mpr (hp.trans hp'.symm))
    (tmL_le_succ k)) fun hne _ ↦ tmCellOf_eq_of_succ ?_
  rw [hγ']
  exact tmGamma_spec h1 h2 (fun hd ↦ hmt ⟨hd, h1, h2⟩) _ hx

/-- The centres of the `k`-th tree agree on two laps straddling a merged E-pair of the
`(k + 1)`-th tree. -/
theorem tm_center_straddle {k t : ℕ} {a a' : A} (ht : (tmD (k + 1)).merged t)
    (h1 : lapIdx a (tmL (k + 1)) / 2 = t - 1) (h2 : lapIdx a' (tmL (k + 1)) / 2 = t) :
    (tmD k).center (tmLap k a) = (tmD k).center (tmLap k a') := by
  obtain ⟨hd, ht1, ht2⟩ := ht
  have hlt : 2 * t < N (tmL (k + 1)) := by rw [← two_mul_tmNh]; omega
  set b := tmALap (tmL (k + 1)) (2 * t - 1)
  set b' := tmALap (tmL (k + 1)) (2 * t)
  have hb : lapIdx b (tmL (k + 1)) = 2 * t - 1 := lapIdx_tmALap (by omega)
  have hb' : lapIdx b' (tmL (k + 1)) = 2 * t := lapIdx_tmALap hlt
  have hdown : ∀ x y : A, lapIdx x (tmL (k + 1)) / 2 = lapIdx y (tmL (k + 1)) / 2 →
      (tmD k).center (tmLap k x) = (tmD k).center (tmLap k y) := fun x y hxy ↦
    StarChainData.center_eq_of_div_two_eq (tm_dEnd_coord_eq_iff.mp
      (coord_eq_of_le (tm_dEnd_coord_eq_iff.mpr hxy) (tmL_le_succ k)))
  have hab := hdown a b (by rw [hb, h1]; omega)
  have hab' := hdown a' b' (by rw [hb', h2]; omega)
  have hp : (lapIdx b (tmL (k + 1)) + 1) / 2 = t := by omega
  have hp' : (lapIdx b' (tmL (k + 1)) + 1) / 2 = t := by omega
  have hbb : TmLapRel k b b' := by
    refine tmLapRel_of_eEnd (coord_eq_of_le (tm_eEnd_coord_eq_iff.mpr (hp.trans hp'.symm))
      (tmL_le_succ k)) (tm_coord_eq_zero_of_succ (t := t) ?_ hd)
    rw [tm_mul_eEnd_coord, hp]
  rw [hab, hbb.center_eq, hab']

/-- Centres of the `(k + 1)`-th tree determine those of the `k`-th tree. -/
theorem tm_center_mono {k : ℕ} {a a' : A}
    (h : (tmD (k + 1)).center (tmLap (k + 1) a) = (tmD (k + 1)).center (tmLap (k + 1) a')) :
    (tmD k).center (tmLap k a) = (tmD k).center (tmLap k a') := by
  rcases StarChainData.center_eq_center_iff.mp h with hd | ⟨t, ht, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
  · exact StarChainData.center_eq_of_div_two_eq (tm_dEnd_coord_eq_iff.mp
      (coord_eq_of_le (tm_dEnd_coord_eq_iff.mpr hd) (tmL_le_succ k)))
  · exact tm_center_straddle ht h1 h2
  · exact (tm_center_straddle ht h2 h1).symm

/-- **Monotonicity.** The `(k + 1)`-th tree map determines the `k`-th one. -/
theorem σt_mono {k : ℕ} {p p' : tmP} (h : σt (k + 1) p = σt (k + 1) p') : σt k p = σt k p' := by
  obtain ⟨hs, hB, hM, hC⟩ := σt_eq_iff.mp h
  exact σt_eq_iff.mpr ⟨hs, fun h0 ↦ tm_legBase_mono (hB h0),
    fun h0 h1 ↦ tm_legMid_mono (hM h0 h1), fun h1 ↦ tm_center_mono (hC h1)⟩

end TopologyByExample.TreeLike.PeriodicPointFree
