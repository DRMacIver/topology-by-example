/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Fan
public import TopologyByExample.Spaces.Octagon.Triangle

/-!
# A chart criterion for cyclically glued squares

The two axial coordinates must agree on every identification. They need
not separate points on the far edges. Near the common corner we cut out
a triangle from each square. Alternating the direction of the sweep gives
a cyclic fan, and the compact squares detect its neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Triangle

variable {L Y X : Type} [TopologicalSpace Y] [TopologicalSpace X]

/-- A parametrization by squares meeting around a common face. -/
structure Square (N : Numbering L) (d : L → Bool) (p : L → I → I → Y → X) : Prop where
  /-- Each square varies continuously. -/
  cont : ∀ i, Continuous fun a : I × I × Y ↦ p i a.1 a.2.1 a.2.2
  /-- The parametrization covers the space. -/
  onto : ∀ x, ∃ i t u y, p i t u y = x
  /-- Common origin. -/
  tip : ∀ i j y, p i 0 0 y = p j 0 0 y
  /-- Alternate the direction of travel in consecutive sectors. -/
  alternate : ∀ i, d (N.next i) = !(d i)
  /-- Glue at the horizontal ray. -/
  horizontal : ∀ i t y, d i = false → p i t 0 y = p (N.next i) t 0 y
  /-- Glue at the vertical ray. -/
  vertical : ∀ i u y, d i = true → p i 0 u y = p (N.next i) 0 u y
  /-- Both square coordinates are determined by the point. -/
  coords : ∀ i j t u t' u' y z, p i t u y = p j t' u' z → t = t' ∧ u = u'
  /-- The transverse parameter is determined away from the far edges. -/
  transverse : ∀ i j t u y z, t < 1 → u < 1 → p i t u y = p j t u z → y = z
  /-- Each point off the common face has a unique label when each ray
  belongs to the sector it starts. -/
  unique : ∀ i j t u y, t < 1 → u < 1 → (t = 0 → d i = false) → (t = 0 → d j = false) →
    (u = 0 → d i = true) → (u = 0 → d j = true) → p i t u y = p j t u y → i = j

namespace Square

variable {N : Numbering L} {d : L → Bool} {p : L → I → I → Y → X}

/-- Orient the proportion parameter in a sector. -/
def sweep (b : Bool) (s : I) : I := if b then σ s else s

@[simp]
theorem sweep_sweep (b : Bool) (s : I) : sweep b (sweep b s) = s := by
  cases b <;> simp [sweep]

/-- Cut the squares down to sectors of a common small radius. -/
def sector (d : L → Bool) (p : L → I → I → Y → X) (i : L) (r s : I) (y : Y) : X :=
  p i (leg r (sweep (d i) s)) (leg r (σ (sweep (d i) s))) y

theorem zero_left {r s : I} {b : Bool} (hr : r ≠ 0) (hs : s < 1)
    (he : leg r (sweep b s) = 0) : b = false := by
  cases b
  · rfl
  exact False.elim ((leg_pos' hr hs).ne' he)

theorem zero_right {r s : I} {b : Bool} (hr : r ≠ 0) (hs : s < 1)
    (he : leg r (σ (sweep b s)) = 0) : b = true := by
  cases b
  · exact False.elim ((leg_pos' hr hs).ne' he)
  rfl

theorem fan (h : Square N d p) : Fan N (sector d p) := by
  constructor
  · intro i
    refine (h.cont i).comp (f := fun a : I × I × Y ↦
      (leg a.1 (sweep (d i) a.2.1), leg a.1 (σ (sweep (d i) a.2.1)), a.2.2)) ?_
    have hc : Continuous (sweep (d i)) := by
      cases d i
      · exact continuous_id
      exact unitInterval.symmHomeomorph.continuous
    have hr : Continuous fun a : I × I × Y ↦ radius a.1 := radius.continuous.comp continuous_fst
    have hs : Continuous fun a : I × I × Y ↦ sweep (d i) a.2.1 := hc.comp continuous_snd.fst
    exact (hr.mul hs).prodMk ((hr.mul (unitInterval.symmHomeomorph.continuous.comp hs)).prodMk
      continuous_snd.snd)
  · intro i j s t y
    simp only [sector, zero_leg]
    exact h.tip i j y
  · intro i r y
    cases he : d i
    · simpa [sector, h.alternate, he, sweep] using h.horizontal i (radius r) y he
    simpa [sector, h.alternate, he, sweep] using h.vertical i (radius r) y he
  intro i j r v s w y z hs hw he
  let a := sweep (d i) s
  let b := sweep (d j) w
  have h₀ : p i (leg r a) (leg r (σ a)) y = p j (leg v b) (leg v (σ b)) z := he
  obtain ⟨h₁, h₂⟩ := h.coords _ _ _ _ _ _ _ _ h₀
  have hr : r = v := radius_inj (Subtype.ext (by
    rw [← Triangle.sum r a, h₁, h₂, Triangle.sum]))
  subst v
  rw [← h₁, ← h₂] at h₀
  have hy := h.transverse _ _ _ _ _ _ (leg_lt _ _) (leg_lt _ _) h₀
  subst z
  refine ⟨rfl, rfl, fun hn ↦ ?_⟩
  have hij := h.unique _ _ _ _ _ (leg_lt _ _) (leg_lt _ _) (zero_left hn hs)
    (fun e ↦ zero_left hn hw (h₁.symm.trans e)) (zero_right hn hs)
    (fun e ↦ zero_right hn hw (h₂.symm.trans e)) h₀
  subst j
  exact ⟨rfl, (show LeftInverse (sweep (d i)) (sweep (d i)) from sweep_sweep _).injective
    (leg_inj hn h₁)⟩

omit [TopologicalSpace Y] [TopologicalSpace X] in
theorem covered (i : L) (t u : I) (y : Y) (h : t.val + u.val < 3 / 4) :
    ∃ r s, r < 1 ∧ sector d p i r s y = p i t u y := by
  obtain ⟨r, s, hr, ht, hu⟩ := Triangle.cover t u h
  exact ⟨r, sweep (d i) s, hr, by rw [sector, sweep_sweep, ht, hu]⟩

variable [TopologicalSpace L] [DiscreteTopology L] [Finite L] [CompactSpace Y]
  [T2Space Y] [T2Space X]

theorem chart (h : Square N d p) {k : ℕ} (i : L) (t u : I) (y : Y)
    (ht : t.val + u.val < 3 / 4) (hy : Chart k y) : Chart (2 + k) (p i t u y) := by
  let q : L × I × I × Y → X := fun a ↦ p a.1 a.2.1 a.2.2.1 a.2.2.2
  have hc : Continuous q := continuous_prod_of_discrete_left.mpr h.cont
  have hq : Surjective q := by
    intro x
    obtain ⟨j, a, b, z, e⟩ := h.onto x
    exact ⟨(j, a, b, z), e⟩
  have hr : Fan.region (sector d p) ∈ 𝓝 (p i t u y) := by
    apply nhds_of_fibres hc hq
    rintro ⟨j, a, b, z⟩ e
    obtain ⟨rfl, rfl⟩ := h.coords j i a b t u z y e
    have ho : IsOpen {x : L × I × I × Y | x.2.1.val + x.2.2.1.val < 3 / 4} :=
      isOpen_lt (by fun_prop) continuous_const
    filter_upwards [ho.mem_nhds (show (j, a, b, z) ∈ _ from ht)] with x hx
    obtain ⟨r, s, _, he⟩ := covered (d := d) (p := p) x.1 x.2.1 x.2.2.1 x.2.2.2 hx
    exact ⟨_, r, s, _, he⟩
  obtain ⟨r, s, hs, he⟩ := covered (d := d) (p := p) i t u y ht
  rw [← he] at hr ⊢
  exact h.fan.chart i r s y hs hy hr

end Square

end TopologyByExample.CWOctagon
