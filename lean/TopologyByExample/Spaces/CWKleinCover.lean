/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Topology.Homotopy.Lifting
public import TopologyByExample.Theorems.SparseTwin029

/-!
# The planar covering of the Klein bottle

The generators are a horizontal translation and a vertical glide reflection.
The half-open square of side two meets every orbit exactly once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Metric

namespace TopologyByExample
namespace CWKleinBottle

/-- Sign of the reflection performed by a power of the glide. -/
def σ (n : ℤ) : ℤ := if n % 2 = 0 then 1 else -1

@[simp] theorem σ_zero : σ 0 = 1 := by decide

@[simp] theorem σ_one : σ 1 = -1 := by decide

theorem σ_cases (n : ℤ) : σ n = 1 ∨ σ n = -1 := by unfold σ; split <;> simp

theorem σ_add (m n : ℤ) : σ (m + n) = σ m * σ n := by
  unfold σ
  split_ifs <;> norm_num <;> omega

/-- A horizontal translation followed in the multiplication convention by
a power of the vertical glide. -/
@[ext]
structure Deck where
  /-- Horizontal displacement in units of two. -/
  x : ℤ
  /-- Vertical displacement in units of two. -/
  y : ℤ

instance : One Deck := ⟨⟨0, 0⟩⟩
instance : Mul Deck := ⟨fun g h ↦ ⟨g.x + σ g.y * h.x, g.y + h.y⟩⟩
instance : Inv Deck := ⟨fun g ↦ ⟨-(σ (-g.y) * g.x), -g.y⟩⟩

@[simp] theorem x_one : (1 : Deck).x = 0 := rfl
@[simp] theorem y_one : (1 : Deck).y = 0 := rfl
@[simp] theorem x_mul (g h : Deck) : (g * h).x = g.x + σ g.y * h.x := rfl
@[simp] theorem y_mul (g h : Deck) : (g * h).y = g.y + h.y := rfl
@[simp] theorem x_inv (g : Deck) : (g⁻¹).x = -(σ (-g.y) * g.x) := rfl
@[simp] theorem y_inv (g : Deck) : (g⁻¹).y = -g.y := rfl

instance : Group Deck where
  one_mul g := by ext <;> simp
  mul_one g := by ext <;> simp
  mul_assoc g h k := by ext <;> simp [σ_add, mul_add, add_assoc, mul_assoc]
  inv_mul_cancel g := by ext <;> simp

instance : MulAction Deck (ℝ × ℝ) where
  smul g a := (2 * g.x + (σ g.y : ℝ) * a.1, 2 * g.y + a.2)
  one_smul a := by
    change (2 * ((0 : ℤ) : ℝ) + (σ 0 : ℝ) * a.1, 2 * ((0 : ℤ) : ℝ) + a.2) = a
    simp
  mul_smul g h a := by
    change (2 * ((g.x + σ g.y * h.x : ℤ) : ℝ) + (σ (g.y + h.y) : ℝ) * a.1,
      2 * ((g.y + h.y : ℤ) : ℝ) + a.2) =
      (2 * g.x + (σ g.y : ℝ) * (2 * h.x + (σ h.y : ℝ) * a.1),
        2 * g.y + (2 * h.y + a.2))
    rw [σ_add]
    push_cast
    ext <;> ring

theorem action (g : Deck) (a : ℝ × ℝ) :
    g • a = (2 * g.x + (σ g.y : ℝ) * a.1, 2 * g.y + a.2) := rfl

instance : ContinuousConstSMul Deck (ℝ × ℝ) where
  continuous_const_smul g := by simp only [action]; fun_prop

instance : IsCancelSMul Deck (ℝ × ℝ) := by
  apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
  intro g a h
  rw [action] at h
  have hy : (g.y : ℝ) = 0 := by linarith [congrArg Prod.snd h]
  have hy' : g.y = 0 := by exact_mod_cast hy
  rw [hy', σ_zero] at h
  have hx : (g.x : ℝ) = 0 := by
    have := congrArg Prod.fst h
    simp only [Int.cast_one, one_mul] at this
    linarith
  exact Deck.ext (by change g.x = 0; exact_mod_cast hx) hy'

private lemma bounded (K : Set (ℝ × ℝ)) (hk : IsCompact K) :
    ∃ R : ℤ, ∀ a ∈ K, |a.1| ≤ R ∧ |a.2| ≤ R := by
  obtain ⟨r, hr⟩ := hk.isBounded.subset_closedBall (0, 0)
  obtain ⟨R, hR⟩ := exists_int_gt r
  refine ⟨R, fun a ha ↦ ?_⟩
  simpa [Prod.dist_eq, Real.dist_eq] using (le_trans (mem_closedBall.mp (hr ha)) hR.le)

instance : ProperlyDiscontinuousSMul Deck (ℝ × ℝ) where
  finite_disjoint_inter_image := by
    intro K L hk hl
    obtain ⟨r, hr⟩ := bounded K hk
    obtain ⟨s, hs⟩ := bounded L hl
    let S := Icc (-(r+s)) (r+s)
    have hf : (S ×ˢ S).Finite := (finite_Icc _ _).prod (finite_Icc _ _)
    refine (hf.image (fun p ↦ Deck.mk p.1 p.2)).subset ?_
    rintro g ⟨_, ⟨a, ha, rfl⟩, hga⟩
    refine ⟨(g.x, g.y), ?_, rfl⟩
    obtain ⟨ha₁, ha₂⟩ := hr a ha
    obtain ⟨hb₁, hb₂⟩ := hs _ hga
    suffices h : |(g.x : ℝ)| ≤ r + (s : ℝ) ∧ |(g.y : ℝ)| ≤ r + (s : ℝ) by
      simp only [abs_le] at h
      change (-(r+s) ≤ g.x ∧ g.x ≤ r+s) ∧ (-(r+s) ≤ g.y ∧ g.y ≤ r+s)
      exact_mod_cast h
    simp only [action] at hb₁ hb₂
    simp only [abs_le] at *
    rcases σ_cases g.y with h | h <;> rw [h] at hb₁ <;> norm_num at hb₁ <;>
      constructor <;> constructor <;> linarith

end CWKleinBottle

/-- The Klein bottle as a quotient of the plane by translations and glide reflections. -/
abbrev CWKleinBottle := Quotient (MulAction.orbitRel CWKleinBottle.Deck (ℝ × ℝ))

namespace CWKleinBottle

/-- Projection from the universal cover. -/
def q : ℝ × ℝ → CWKleinBottle := Quotient.mk _

theorem cover : IsQuotientCoveringMap q Deck :=
  isQuotientCoveringMap_quotientMk_of_properlyDiscontinuousSMul

theorem q_cont : Continuous q := cover.continuous

theorem q_horizontal (y : ℝ) : q (1, y) = q (-1, y) := by
  apply cover.apply_eq_iff_mem_orbit.mpr
  refine ⟨⟨1, 0⟩, ?_⟩
  norm_num [action]

theorem q_vertical (x : ℝ) : q (x, 1) = q (-x, -1) := by
  apply cover.apply_eq_iff_mem_orbit.mpr
  refine ⟨⟨0, 1⟩, ?_⟩
  norm_num [action]

private lemma reduce (x : ℝ) : ∃ n : ℤ, 2 * (n : ℝ) + x ∈ Ico (-1 : ℝ) 1 := by
  refine ⟨-⌊(x+1)/2⌋, ?_⟩
  rw [Int.cast_neg]
  constructor <;> linarith [Int.floor_le ((x+1)/2), Int.lt_floor_add_one ((x+1)/2)]

theorem square_surj (z : CWKleinBottle) :
    ∃ a ∈ Ico (-1 : ℝ) 1 ×ˢ Ico (-1 : ℝ) 1, q a = z := by
  obtain ⟨⟨x, y⟩, rfl⟩ := cover.surjective z
  obtain ⟨n, hn⟩ := reduce y
  obtain ⟨m, hm⟩ := reduce ((σ n : ℝ) * x)
  exact ⟨(⟨m,n⟩ : Deck) • (x,y), ⟨hm, hn⟩, cover.map_smul _⟩

private lemma zero_shift {u v : ℝ} (hu : u ∈ Ico (-1 : ℝ) 1) (hv : v ∈ Ico (-1 : ℝ) 1)
    {n : ℤ} (h : 2 * (n : ℝ) + u = v) : n = 0 := by
  have hp : (-1 : ℝ) < (n : ℝ) := by linarith [hu.2, hv.1]
  have hm : (n : ℝ) < 1 := by linarith [hu.1, hv.2]
  norm_cast at hp hm
  omega

theorem square_inj : InjOn q (Ico (-1 : ℝ) 1 ×ˢ Ico (-1 : ℝ) 1) := by
  intro a ha b hb he
  obtain ⟨g, hg⟩ := cover.apply_eq_iff_mem_orbit.mp he
  simp only [action] at hg
  have hy : g.y = 0 := zero_shift hb.2 ha.2 (congrArg Prod.snd hg)
  have hx : g.x = 0 := zero_shift hb.1 ha.1 (by simpa [hy] using congrArg Prod.fst hg)
  simpa [hx, hy] using hg.symm

instance : CompactSpace CWKleinBottle := by
  rw [← isCompact_univ_iff]
  have h : q '' (Icc (-1 : ℝ) 1 ×ˢ Icc (-1 : ℝ) 1) = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨a, ha, rfl⟩ := square_surj z
    exact mem_image_of_mem q ⟨Ico_subset_Icc_self ha.1, Ico_subset_Icc_self ha.2⟩
  rw [← h]
  exact (isCompact_Icc.prod isCompact_Icc).image q_cont

instance : PathConnectedSpace CWKleinBottle := cover.surjective.pathConnectedSpace q_cont

end CWKleinBottle

end TopologyByExample
