/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4583.Model

/-!
# Homeomorphisms of the Möbius band sliding the edge

For `a > 0` we build a homeomorphism `shiftHomeo a` of the Möbius band `Mob` that is the identity
on the points `mobQ (s, t)` with `t ≥ a`, but moves the edge point `mobQ (1/2, 0)` to
`mobQ (3/4, 0)`. On the square it is `(s, t) ↦ (s + 4 c(t) s (1 - s), t)` with
`c(t) = max 0 (1 - t / a) / 4`; each horizontal map is an increasing bijection of `[0, 1]` fixing
the endpoints, so the map respects the Möbius identifications and descends to `Mob`.

As `a → 0` these homeomorphisms converge to the identity uniformly on every compact set away from
the edge, but not uniformly on `Mob`. For the Möbius band they witness the failure of the
criterion for equality in Chang and Gartside's Theorem 5 (3), the step by which they show that the
compact-open topology on the homeomorphism group of a compact manifold with boundary is not
minimal; the homeomorphisms themselves are our own choice.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4583

/-- The horizontal map `s ↦ s + 4 c s (1 - s)`. -/
def slide (c s : ℝ) : ℝ := s + 4 * c * s * (1 - s)

/-- `slide c` maps `[0, 1]` into itself for `0 ≤ c ≤ 1/4`. -/
theorem slide_mem {c s : ℝ} (hc : 0 ≤ c ∧ c ≤ 1 / 4) (hs : 0 ≤ s ∧ s ≤ 1) :
    0 ≤ slide c s ∧ slide c s ≤ 1 := by
  unfold slide
  have h1 : 0 ≤ s * (1 - s) := mul_nonneg hs.1 (by linarith)
  constructor
  · nlinarith
  · nlinarith

/-- `slide c` is strictly increasing on `[0, 1]` for `0 ≤ c ≤ 1/4`. -/
theorem slide_lt_slide {c s s' : ℝ} (hc : 0 ≤ c ∧ c ≤ 1 / 4) (hs : 0 ≤ s) (hs' : s' ≤ 1)
    (h : s < s') : slide c s < slide c s' := by
  unfold slide
  have : slide c s' - slide c s = (s' - s) * (1 + 4 * c * (1 - s - s')) := by
    unfold slide; ring
  have hpos : 0 < 1 + 4 * c * (1 - s - s') := by nlinarith
  nlinarith

/-- `slide c` is injective on `[0, 1]`. -/
theorem slide_inj {c s s' : ℝ} (hc : 0 ≤ c ∧ c ≤ 1 / 4) (hs : 0 ≤ s ∧ s ≤ 1)
    (hs' : 0 ≤ s' ∧ s' ≤ 1) (h : slide c s = slide c s') : s = s' := by
  rcases lt_trichotomy s s' with hlt | heq | hgt
  · exact absurd h (slide_lt_slide hc hs.1 hs'.2 hlt).ne
  · exact heq
  · exact absurd h (slide_lt_slide hc hs'.1 hs.2 hgt).ne'

/-- `slide c s = 0` only for `s = 0`. -/
theorem slide_eq_zero {c s : ℝ} (hc : 0 ≤ c ∧ c ≤ 1 / 4) (hs : 0 ≤ s ∧ s ≤ 1)
    (h : slide c s = 0) : s = 0 := by
  unfold slide at h
  have h1 : 0 ≤ s * (1 - s) := mul_nonneg hs.1 (by linarith)
  nlinarith

/-- `slide c s = 1` only for `s = 1`. -/
theorem slide_eq_one {c s : ℝ} (hc : 0 ≤ c ∧ c ≤ 1 / 4) (hs : 0 ≤ s ∧ s ≤ 1)
    (h : slide c s = 1) : s = 1 := by
  have := slide_inj hc hs ⟨zero_le_one, le_rfl⟩ (by rw [h]; unfold slide; ring)
  exact this

/-- The height profile `c(t) = max 0 (1 - t / a) / 4`. -/
def profile (a t : ℝ) : ℝ := max 0 (1 - t / a) / 4

/-- The profile takes values in `[0, 1/4]` for `a > 0`, `t ≥ 0`. -/
theorem profile_mem {a t : ℝ} (ha : 0 < a) (ht : 0 ≤ t) :
    0 ≤ profile a t ∧ profile a t ≤ 1 / 4 := by
  unfold profile
  have : 0 ≤ t / a := div_nonneg ht ha.le
  constructor
  · positivity
  · have : max 0 (1 - t / a) ≤ 1 := max_le zero_le_one (by linarith)
    linarith

/-- The profile vanishes for `t ≥ a`. -/
theorem profile_eq_zero {a t : ℝ} (ha : 0 < a) (ht : a ≤ t) : profile a t = 0 := by
  unfold profile
  have : 1 ≤ t / a := (one_le_div ha).2 ht
  rw [max_eq_left (by linarith)]
  simp

/-- The map of the square underlying `shiftHomeo a`. -/
def shiftSq (a : ℝ) (ha : 0 < a) (p : I × I) : I × I :=
  (⟨slide (profile a p.2) p.1, slide_mem (profile_mem ha p.2.property.1) p.1.property⟩, p.2)

/-- `shiftSq` is continuous. -/
theorem continuous_shiftSq (a : ℝ) (ha : 0 < a) : Continuous (shiftSq a ha) := by
  refine Continuous.prodMk (Continuous.subtype_mk ?_ _) continuous_snd
  unfold slide profile
  fun_prop

/-- `shiftSq` respects the Möbius identifications. -/
theorem shiftSq_rel (a : ℝ) (ha : 0 < a) {p r : I × I} (h : MobRel p r) :
    mobQ (shiftSq a ha p) = mobQ (shiftSq a ha r) := by
  rw [mobQ_eq_iff]
  rcases h with rfl | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
  · exact Or.inl rfl
  · refine Or.inr (Or.inl ⟨?_, ?_, h3⟩)
    · apply Subtype.ext; simp [shiftSq, h1, slide]
    · apply Subtype.ext; simp [shiftSq, h2, slide]
  · refine Or.inr (Or.inr ⟨?_, ?_, h3⟩)
    · apply Subtype.ext; simp [shiftSq, h1, slide]
    · apply Subtype.ext; simp [shiftSq, h2, slide]

/-- The induced map of the Möbius band. -/
def shiftMob (a : ℝ) (ha : 0 < a) (x : Mob) : Mob :=
  mobQ (shiftSq a ha (surjInv surjective_mobQ x))

/-- `shiftMob` on a point of the square. -/
theorem shiftMob_mobQ (a : ℝ) (ha : 0 < a) (p : I × I) :
    shiftMob a ha (mobQ p) = mobQ (shiftSq a ha p) :=
  shiftSq_rel a ha ((mobQ_eq_iff _ _).1 (surjInv_eq surjective_mobQ (mobQ p)))

/-- `shiftMob` is continuous. -/
theorem continuous_shiftMob (a : ℝ) (ha : 0 < a) : Continuous (shiftMob a ha) := by
  rw [isQuotientMap_mobQ.continuous_iff]
  have : shiftMob a ha ∘ mobQ = mobQ ∘ shiftSq a ha := funext (shiftMob_mobQ a ha)
  rw [this]
  exact continuous_mobQ.comp (continuous_shiftSq a ha)

/-- `shiftMob` is injective. -/
theorem injective_shiftMob (a : ℝ) (ha : 0 < a) : Injective (shiftMob a ha) := by
  intro x y hxy
  obtain ⟨p, rfl⟩ := surjective_mobQ x
  obtain ⟨r, rfl⟩ := surjective_mobQ y
  rw [shiftMob_mobQ, shiftMob_mobQ, mobQ_eq_iff] at hxy
  rw [mobQ_eq_iff]
  have hcp := profile_mem ha p.2.property.1
  have hcr := profile_mem ha r.2.property.1
  rcases hxy with h | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
  · have h2 : p.2 = r.2 := by have := congrArg Prod.snd h; exact this
    have h1 := congrArg (fun z : I × I ↦ (z.1 : ℝ)) h
    simp only [shiftSq] at h1
    rw [h2] at h1
    refine Or.inl (Prod.ext (Subtype.ext ?_) h2)
    exact slide_inj hcr p.1.property r.1.property h1
  · have e1 : (p.1 : ℝ) = 0 :=
      slide_eq_zero hcp p.1.property (congrArg Subtype.val h1)
    have e2 : (r.1 : ℝ) = 1 :=
      slide_eq_one hcr r.1.property (congrArg Subtype.val h2)
    exact Or.inr (Or.inl ⟨Subtype.ext e1, Subtype.ext e2, h3⟩)
  · have e1 : (p.1 : ℝ) = 1 :=
      slide_eq_one hcp p.1.property (congrArg Subtype.val h1)
    have e2 : (r.1 : ℝ) = 0 :=
      slide_eq_zero hcr r.1.property (congrArg Subtype.val h2)
    exact Or.inr (Or.inr ⟨Subtype.ext e1, Subtype.ext e2, h3⟩)

/-- `shiftMob` is surjective. -/
theorem surjective_shiftMob (a : ℝ) (ha : 0 < a) : Surjective (shiftMob a ha) := by
  intro y
  obtain ⟨⟨s, t⟩, rfl⟩ := surjective_mobQ y
  have hc := profile_mem ha t.property.1
  have hcont : ContinuousOn (slide (profile a t)) (Icc 0 1) := by
    unfold slide; fun_prop
  have hivt := intermediate_value_Icc zero_le_one hcont
  have hs : (s : ℝ) ∈ Icc (slide (profile a t) 0) (slide (profile a t) 1) := by
    simp only [slide]
    exact ⟨by simpa using s.property.1, by simpa using s.property.2⟩
  obtain ⟨s₀, hs₀, hs₀eq⟩ := hivt hs
  refine ⟨mobQ (⟨s₀, hs₀⟩, t), ?_⟩
  rw [shiftMob_mobQ]
  congr 1
  exact Prod.ext (Subtype.ext hs₀eq) rfl

/-- The homeomorphism `shiftHomeo a` of the Möbius band. -/
def shiftHomeo (a : ℝ) (ha : 0 < a) : Mob ≃ₜ Mob :=
  (continuous_shiftMob a ha).homeoOfEquivCompactToT2
    (f := Equiv.ofBijective _ ⟨injective_shiftMob a ha, surjective_shiftMob a ha⟩)

/-- `shiftHomeo a` acts as `shiftMob a`. -/
theorem shiftHomeo_apply (a : ℝ) (ha : 0 < a) (x : Mob) :
    shiftHomeo a ha x = shiftMob a ha x := rfl

/-- `shiftHomeo a` is the identity at heights `t ≥ a`. -/
theorem shiftHomeo_apply_of_le (a : ℝ) (ha : 0 < a) (p : I × I) (hp : a ≤ (p.2 : ℝ)) :
    shiftHomeo a ha (mobQ p) = mobQ p := by
  rw [shiftHomeo_apply, shiftMob_mobQ]
  congr 1
  refine Prod.ext (Subtype.ext ?_) rfl
  simp [shiftSq, profile_eq_zero ha hp, slide]

/-- The edge point `mobQ (1/2, 0)`. -/
def edgePt : Mob := mobQ (⟨1 / 2, by norm_num, by norm_num⟩, 0)

/-- The edge point `mobQ (3/4, 0)`. -/
def edgePt' : Mob := mobQ (⟨3 / 4, by norm_num, by norm_num⟩, 0)

/-- `shiftHomeo a` moves `mobQ (1/2, 0)` to `mobQ (3/4, 0)`. -/
theorem shiftHomeo_edgePt (a : ℝ) (ha : 0 < a) : shiftHomeo a ha edgePt = edgePt' := by
  rw [edgePt, shiftHomeo_apply, shiftMob_mobQ, edgePt']
  congr 1
  refine Prod.ext (Subtype.ext ?_) rfl
  simp only [shiftSq, profile, slide, Set.Icc.coe_zero, zero_div, sub_zero]
  norm_num

/-- The two edge points are distinct. -/
theorem edgePt_ne : edgePt ≠ edgePt' := by
  intro h
  have hmem : ((⟨1 / 2, by norm_num, by norm_num⟩ : I), (0 : I)) ∈ chartSet := by
    refine ⟨?_, ?_, ?_⟩ <;> norm_num
  have := congrArg (fun z : I × I ↦ (z.1 : ℝ)) ((mobQ_eq_iff_of_mem_chartSet hmem).1 h)
  norm_num at this

end TopologyByExample.OpenProblems.Solutions.TbeOp4583
