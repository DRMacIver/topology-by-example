/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedCoarseningPolygons
import Mathlib.Data.ZMod.QuotientGroup

/-!
# Reparametrising a circle with finitely many marks

An increasing homeomorphism of the line can match any two finite subsets
of the same cardinality. Passing to the one-point compactification, we
deduce that any finite marking of a circle can be carried to a regular
polygon.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology OnePoint Real

namespace TopologyByExample.MarkedCoarsening

private theorem stretch {c x y : ℝ} (hx : c < x) (hy : c < y) :
    ∃ e : ℝ ≃o ℝ, e x = y ∧ ∀ z ≤ c, e z = z := by
  let r := (y - c) / (x - c)
  have hr : 0 < r := div_pos (sub_pos.mpr hy) (sub_pos.mpr hx)
  let f (z : ℝ) := if z ≤ c then z else c + (z - c) * r
  have hm : StrictMono f := by
    intro u v h
    dsimp only [f]
    split_ifs with hu hv hv
    · exact h
    · exact hu.trans_lt (lt_add_of_pos_right _ (mul_pos (sub_pos.mpr (not_le.mp hv)) hr))
    · exact (hu (h.le.trans hv)).elim
    exact add_lt_add_right (mul_lt_mul_of_pos_right (sub_lt_sub_right h _) hr) _
  have hs : Surjective f := by
    intro z
    by_cases hz : z ≤ c
    · exact ⟨z, ite_eq_left hz⟩
    have ht := div_pos (sub_pos.mpr (not_le.mp hz)) hr
    refine ⟨c + (z - c) / r, ?_⟩
    rw [show f _ = _ from ite_eq_right (not_le.mpr (lt_add_of_pos_right c ht)),
      add_sub_cancel_left, div_mul_cancel₀ _ hr.ne', add_sub_cancel]
  refine ⟨hm.orderIsoOfSurjective _ hs, ?_, fun z hz ↦ ite_eq_left hz⟩
  change f x = y
  dsimp only [f, r]
  rw [ite_eq_right (not_le.mpr hx), mul_div_cancel₀ _ (sub_pos.mpr hx).ne', add_sub_cancel]

private theorem max_of_finite {s : Set ℝ} (hs : s.Finite) (hn : s.Nonempty) :
    ∃ x ∈ s, ∀ z ∈ s, z ≤ x := by
  obtain ⟨x, hx, h⟩ := hs.toFinset.exists_max_image id
    ⟨hn.choose, hs.mem_toFinset.mpr hn.choose_spec⟩
  exact ⟨x, hs.mem_toFinset.mp hx, fun z hz ↦ h z (hs.mem_toFinset.mpr hz)⟩

private theorem insert_max {s t : Set ℝ} {x y : ℝ} (ht : t.Finite)
    (hx : ∀ z ∈ s, z < x) (hy : ∀ w ∈ t, w < y) (e : ℝ ≃o ℝ) (he : e '' s = t) :
    ∃ g : ℝ ≃o ℝ, g '' insert x s = insert y t := by
  obtain ⟨c, hcx, hcy, hc⟩ : ∃ c, c < e x ∧ c < y ∧ ∀ w ∈ t, w ≤ c := by
    rcases t.eq_empty_or_nonempty with h | h
    · obtain ⟨c, hl⟩ := exists_lt (min (e x) y)
      exact ⟨c, (lt_min_iff.mp hl).1, (lt_min_iff.mp hl).2, by simp [h]⟩
    obtain ⟨c, hc, hmax⟩ := max_of_finite ht h
    obtain ⟨z, hz, hze⟩ := show c ∈ e '' s from he.symm ▸ hc
    exact ⟨c, hze ▸ e.strictMono (hx z hz), hy _ hc, hmax⟩
  obtain ⟨f, hf, hfix⟩ := stretch hcx hcy
  refine ⟨e.trans f, ?_⟩
  change f ∘ e '' insert x s = _
  rw [image_comp, image_insert_eq, he, image_insert_eq, hf]
  have h : EqOn f id t := fun z hz ↦ hfix z (hc z hz)
  rw [h.image_eq, image_id]

/-- Increasing homeomorphisms of the real line are transitive on finite
sets of a given cardinality. -/
theorem orderIso_finite {s t : Set ℝ} (hs : s.Finite) (ht : t.Finite)
    (h : s.ncard = t.ncard) : ∃ e : ℝ ≃o ℝ, e '' s = t := by
  by_cases hn : s.ncard = 0
  · rw [(ncard_eq_zero hs).mp hn, (ncard_eq_zero ht).mp (h.symm.trans hn)]
    exact ⟨OrderIso.refl _, image_empty _⟩
  obtain ⟨x, hx, hmax⟩ := max_of_finite hs ((ncard_pos hs).mp (Nat.pos_of_ne_zero hn))
  obtain ⟨y, hy, hmax'⟩ := max_of_finite ht
    ((ncard_pos ht).mp (h ▸ Nat.pos_of_ne_zero hn))
  obtain ⟨e, he⟩ := orderIso_finite (s := s \ {x}) (t := t \ {y}) hs.sdiff ht.sdiff (by
    rw [ncard_sdiff_singleton_of_mem hx, ncard_sdiff_singleton_of_mem hy, h])
  have hr := insert_max (s := s \ {x}) (t := t \ {y}) (x := x) (y := y) ht.sdiff
    (fun z hz ↦ lt_of_le_of_ne (hmax z hz.1) hz.2)
    (fun z hz ↦ lt_of_le_of_ne (hmax' z hz.1) hz.2) e he
  rwa [insert_sdiff_singleton, insert_eq_of_mem hx, insert_sdiff_singleton,
    insert_eq_of_mem hy] at hr
termination_by s.ncard
decreasing_by exact ncard_sdiff_singleton_lt_of_mem hx hs

private theorem away {s : Set Circle} (g : OnePoint ℝ ≃ₜ Circle) (hs : g ∞ ∉ s) :
    (fun x : ℝ ↦ g x) '' ((fun x : ℝ ↦ g x) ⁻¹' s) = s := by
  refine image_preimage_eq_of_subset fun z hz ↦ ?_
  obtain ⟨x, rfl⟩ := g.surjective z
  induction x using OnePoint.rec with
  | infty => exact (hs hz).elim
  | coe x => exact ⟨x, rfl⟩

private theorem match_away {s t : Set Circle} (hs : s.Finite) (ht : t.Finite)
    (h : s.ncard = t.ncard) {a b : Circle} (ha : a ∉ s) (hb : b ∉ t) :
    ∃ e : Circle ≃ₜ Circle, e '' s = t ∧ e a = b := by
  obtain ⟨g₀⟩ := Circle.nonempty_onePoint_real_homeomorph
  let g := g₀.trans (Homeomorph.mulLeft (a / g₀ ∞))
  let g' := g₀.trans (Homeomorph.mulLeft (b / g₀ ∞))
  have hg : g ∞ = a := div_mul_cancel _ _
  have hg' : g' ∞ = b := div_mul_cancel _ _
  let f (x : ℝ) := g x
  let f' (x : ℝ) := g' x
  have hf : Injective f := g.injective.comp OnePoint.coe_injective
  have hf' : Injective f' := g'.injective.comp OnePoint.coe_injective
  have he : f '' (f ⁻¹' s) = s := away g (hg.symm ▸ ha)
  have he' : f' '' (f' ⁻¹' t) = t := away g' (hg'.symm ▸ hb)
  have hc : (f ⁻¹' s).ncard = (f' ⁻¹' t).ncard := by
    rw [← ncard_image_of_injective _ hf, ← ncard_image_of_injective (f' ⁻¹' t) hf', he, he', h]
  obtain ⟨e, hee⟩ := orderIso_finite (hs.preimage hf.injOn) (ht.preimage hf'.injOn) hc
  let k := g.symm.trans (e.toHomeomorph.onePointCongr.trans g')
  have hp : k a = b := by
    change g' (e.toHomeomorph.onePointCongr (g.symm a)) = b
    rw [← hg, g.symm_apply_apply]
    exact hg'
  refine ⟨k, ?_, hp⟩
  have hk : k ∘ f = f' ∘ e := by
    funext x
    change g' (e.toHomeomorph.onePointCongr (g.symm (g x))) = _
    rw [g.symm_apply_apply]
    rfl
  calc
    _ = k '' (f '' (f ⁻¹' s)) := by rw [he]
    _ = t := by rw [← image_comp, hk, image_comp, hee, he']

/-- Matching a pair of finite markings allows one prescribed point image
as long as the two points have the same marked status. -/
theorem match_point {s t : Set Circle} (hs : s.Finite) (ht : t.Finite)
    (h : s.ncard = t.ncard) {a b : Circle} (hm : a ∈ s ↔ b ∈ t) :
    ∃ e : Circle ≃ₜ Circle, e '' s = t ∧ e a = b := by
  by_cases ha : a ∈ s
  · have hb := hm.mp ha
    have hc : (s \ {a}).ncard = (t \ {b}).ncard := by
      rw [ncard_sdiff_singleton_of_mem ha, ncard_sdiff_singleton_of_mem hb, h]
    obtain ⟨e, he, he'⟩ := match_away hs.sdiff ht.sdiff hc
      (show a ∉ s \ {a} from fun h ↦ h.2 rfl) (show b ∉ t \ {b} from fun h ↦ h.2 rfl)
    refine ⟨e, ?_, he'⟩
    calc
      _ = e '' insert a (s \ {a}) := by rw [insert_sdiff_singleton, insert_eq_of_mem ha]
      _ = t := by rw [image_insert_eq, he, he', insert_sdiff_singleton, insert_eq_of_mem hb]
  exact match_away hs ht h ha (hm.not.mp ha)

/-- Any two finite markings of the same size on a circle differ by a
homeomorphism of the circle. -/
theorem homeomorph_finite {s t : Set Circle} (hs : s.Finite) (ht : t.Finite)
    (h : s.ncard = t.ncard) : ∃ e : Circle ≃ₜ Circle, e '' s = t := by
  have := Circle.infinite
  obtain ⟨x, hx⟩ := hs.exists_notMem
  obtain ⟨y, hy⟩ := ht.exists_notMem
  obtain ⟨e, he, _⟩ := match_away hs ht h hx hy
  exact ⟨e, he⟩

/-- A regular polygon of every positive size exists. -/
theorem polygon_of_card (n : ℕ) (hn : 0 < n) :
    ∃ S : Set Circle, IsPolygon S ∧ S.ncard = n := by
  let r := 2 * π / n
  let z := Circle.exp r
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hp : 0 < r := by unfold r; positivity
  have ht : n * r = 2 * π := mul_div_cancel₀ _ hn'.ne'
  have hz : orderOf z = n := by
    refine (orderOf_eq_iff hn).mpr ⟨?_, fun m hmn hm he ↦ ?_⟩
    · rw [show z = _ from rfl, ← Circle.exp_natCast_mul, ht, Circle.exp_two_pi]
    have hm' : (0 : ℝ) < m := by exact_mod_cast hm
    have hmn' : (m : ℝ) < n := by exact_mod_cast hmn
    have hlt : m * r < 2 * π := (mul_lt_mul_of_pos_right hmn' hp).trans_eq ht
    have h0 : (m : ℝ) * r = 0 := Circle.exp_injOn_Ico
      (a := 0) (b := 2 * π) (by simp) ⟨(mul_pos hm' hp).le, hlt⟩
      ⟨le_rfl, by positivity⟩ (by rw [Circle.exp_zero, Circle.exp_natCast_mul]; exact he)
    exact (mul_pos hm' hp).ne' h0
  let H := Subgroup.zpowers z
  have hc : Nat.card H = n := (Nat.card_zpowers z).trans hz
  have hf : Finite H := Nat.finite_of_card_ne_zero (hc.trans_ne hn.ne')
  exact ⟨H, Or.inr ⟨H, hf, rfl⟩, hc⟩

/-- Any finite marking of the circle can be normalised to a polygon. -/
theorem normalise {S : Set Circle} (hs : S.Finite) :
    ∃ e : Circle ≃ₜ Circle, IsPolygon (e '' S) := by
  rcases S.eq_empty_or_nonempty with rfl | h
  · exact ⟨Homeomorph.refl _, Or.inl (image_empty _)⟩
  obtain ⟨T, ht, he⟩ := polygon_of_card S.ncard ((ncard_pos hs).mpr h)
  obtain ⟨e, he'⟩ := homeomorph_finite hs ht.finite he.symm
  exact ⟨e, he'.symm ▸ ht⟩

end TopologyByExample.MarkedCoarsening
