/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointRadial
public import Mathlib.Topology.Homotopy.Basic
import Mathlib.Topology.Constructions.SumProd

/-!
# Maps on an attached disk

Keep separate names for the old space, the characteristic map and the
attaching map. The characteristic map is given on the entire vector space
for convenience. Only its values on the closed unit ball are used.
A parameterized family of maps descends when the two formulas agree along
the attaching sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

/-- Attaching an m-dimensional disk to Y to obtain Z. -/
structure DiskAttachment (m : ℕ) (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z] where
  /-- The inclusion of the old space. -/
  incl : C(Y, Z)
  /-- The old points remain distinct. -/
  inj : Function.Injective incl
  /-- The characteristic map, extended beyond the closed disk. -/
  disk : C((Fin m → ℝ), Z)
  /-- The attaching map on the sphere. -/
  wall : C(sphere (0 : Fin m → ℝ) 1, Y)
  /-- Identifications on the boundary. -/
  seam : ∀ s, disk s.val = incl (wall s)
  /-- The disk interior is an open cell. -/
  cell : IsOpenEmbedding (fun x : ball (0 : Fin m → ℝ) 1 ↦ disk x.val)
  /-- The new open cell is the complement of the old space. -/
  cover : disk '' ball 0 1 = (range incl)ᶜ

namespace DiskAttachment

variable {Y Z X T : Type} [TopologicalSpace Y] [TopologicalSpace Z]
  [TopologicalSpace X] [TopologicalSpace T] {m : ℕ} (D : DiskAttachment m Y Z)

local notation "V" => Fin m → ℝ

/-- The open cell in unrestricted Euclidean coordinates. -/
def chart : V → Z := fun x ↦ D.disk (Homeomorph.unitBall x).val

theorem chart_embedding : IsOpenEmbedding D.chart :=
  D.cell.comp Homeomorph.unitBall.isOpenEmbedding

theorem range_chart : range D.chart = D.disk '' ball 0 1 := by
  ext z
  constructor
  · rintro ⟨x, rfl⟩
    exact ⟨_, (Homeomorph.unitBall x).property, rfl⟩
  · rintro ⟨x, hx, rfl⟩
    exact ⟨Homeomorph.unitBall.symm ⟨x, hx⟩, by simp [chart]⟩

theorem injOn : InjOn D.disk (ball 0 1) :=
  fun x hx y hy h ↦ congrArg Subtype.val
    (D.cell.injective (show D.disk (⟨x, hx⟩ : ball (0 : V) 1).val =
      D.disk (⟨y, hy⟩ : ball (0 : V) 1).val from h))

theorem disk_ne {x : V} (hx : ‖x‖ < 1) (y : Y) : D.disk x ≠ D.incl y := by
  have h : D.disk x ∈ D.disk '' ball 0 1 := ⟨x, mem_ball_zero_iff.mpr hx, rfl⟩
  rw [D.cover] at h
  exact fun he ↦ h ⟨y, he.symm⟩

theorem cases (z : Z) : (∃ y, D.incl y = z) ∨ ∃ x, ‖x‖ < 1 ∧ D.disk x = z := by
  by_cases h : z ∈ range D.incl
  · exact Or.inl h
  obtain ⟨x, hx, he⟩ := (show z ∈ D.disk '' ball 0 1 by rw [D.cover]; exact h)
  exact Or.inr ⟨x, mem_ball_zero_iff.mp hx, he⟩

variable [CompactSpace Y] [T2Space Z] [CompactSpace T] [T2Space T]

/-- Continuity can be tested on the old space and the closed disk separately. -/
theorem continuous {F : T × Z → X}
    (h₁ : Continuous (fun p : T × Y ↦ F (p.1, D.incl p.2)))
    (h₂ : Continuous (fun p : T × closedBall (0 : V) 1 ↦ F (p.1, D.disk p.2.val))) :
    Continuous F := by
  let q : (T × Y) ⊕ (T × closedBall (0 : V) 1) → T × Z :=
    Sum.elim (fun p ↦ (p.1, D.incl p.2)) (fun p ↦ (p.1, D.disk p.2.val))
  have hq : Continuous q :=
    continuous_sum_dom.mpr ⟨continuous_fst.prodMk (D.incl.continuous.comp continuous_snd),
      continuous_fst.prodMk (D.disk.continuous.comp
        (continuous_subtypeVal.comp continuous_snd))⟩
  have hs : Function.Surjective q := by
    rintro ⟨t, z⟩
    rcases D.cases z with ⟨y, rfl⟩ | ⟨x, hx, rfl⟩
    · exact ⟨.inl (t, y), rfl⟩
    exact ⟨.inr (t, ⟨x, mem_closedBall_zero_iff.mpr hx.le⟩), rfl⟩
  exact (IsQuotientMap.of_surjective_continuous hs hq).continuous_iff.mpr
    (continuous_sum_dom.mpr ⟨h₁, h₂⟩)

/-- Paste continuous families of maps on the two pieces. -/
theorem paste (F : C(T × Y, X)) (G : C(T × V, X))
    (hb : ∀ t s, G (t, s.val) = F (t, D.wall s)) :
    ∃ p : C(T × Z, X), (∀ t y, p (t, D.incl y) = F (t, y)) ∧
      ∀ t x, ‖x‖ ≤ 1 → p (t, D.disk x) = G (t, x) := by
  classical
  let p (v : T × Z) := if h : v.2 ∈ range D.incl then F (v.1, h.choose)
    else G (v.1, Function.invFun D.chart v.2 |> Homeomorph.unitBall |>.val)
  have h₁ (t : T) (y : Y) : p (t, D.incl y) = F (t, y) := by
    have h := mem_range_self (f := D.incl) y
    simp only [p, dite_eq_left h]
    exact congrArg (fun u ↦ F (t, u)) (D.inj h.choose_spec)
  have h₂ (t : T) (x : V) (hx : ‖x‖ ≤ 1) : p (t, D.disk x) = G (t, x) := by
    rcases hx.eq_or_lt with h | h
    · let s : sphere (0 : V) 1 := ⟨x, mem_sphere_zero_iff_norm.mpr h⟩
      change p (t, D.disk s.val) = G (t, s.val)
      rw [D.seam, h₁, hb]
    have hn : D.disk x ∉ range D.incl := by
      rintro ⟨y, he⟩
      exact D.disk_ne h y he.symm
    have hx' : D.disk x ∈ range D.chart := by rw [D.range_chart, D.cover]; exact hn
    simp only [p, dite_eq_right hn]
    exact congrArg (fun u ↦ G (t, u))
      (D.injOn (Homeomorph.unitBall (Function.invFun D.chart (D.disk x))).property
        (mem_ball_zero_iff.mpr h) (Function.invFun_eq hx'))
  refine ⟨⟨p, D.continuous ?_ ?_⟩, h₁, h₂⟩
  · exact F.continuous.congr fun q ↦ (h₁ q.1 q.2).symm
  exact (G.continuous.comp (continuous_fst.prodMk
    (continuous_subtypeVal.comp continuous_snd))).congr
      fun q ↦ (h₂ q.1 q.2.val (mem_closedBall_zero_iff.mp q.2.property)).symm

/-- Introduce a homotopy by giving its two formulas, with prescribed subsets
of the old space and the disk held fixed. -/
theorem deform (f : C(Z, Z)) {K : Set Y} {P : Set V} (hp : P ⊆ closedBall 0 1)
    (F : C(I × Y, Z)) (G : C(I × V, Z))
    (hb : ∀ t s, G (t, s.val) = F (t, D.wall s))
    (h₀ : ∀ y, F (0, y) = f (D.incl y))
    (h₁ : ∀ x, ‖x‖ ≤ 1 → G (0, x) = f (D.disk x))
    (hK : ∀ t y, y ∈ K → F (t, y) = f (D.incl y))
    (hP : ∀ t x, x ∈ P → G (t, x) = f (D.disk x)) :
    ∃ g : C(Z, Z), f.HomotopicRel g (D.incl '' K ∪ D.disk '' P) ∧
      (∀ y, g (D.incl y) = F (1, y)) ∧
      ∀ x, ‖x‖ ≤ 1 → g (D.disk x) = G (1, x) := by
  obtain ⟨p, hY, hE⟩ := D.paste F G hb
  let g : C(Z, Z) := ⟨fun z ↦ p (1, z), p.continuous.comp (continuous_const.prodMk continuous_id)⟩
  refine ⟨g, ⟨⟨⟨p, ?_, fun _ ↦ rfl⟩, ?_⟩⟩, hY 1, hE 1⟩
  · intro z
    rcases D.cases z with ⟨y, rfl⟩ | ⟨x, hx, rfl⟩
    · exact (hY 0 y).trans (h₀ y)
    exact (hE 0 x hx.le).trans (h₁ x hx.le)
  · rintro t _ (⟨y, hy, rfl⟩ | ⟨x, hx, rfl⟩)
    · exact (hY t y).trans (hK t y hy)
    exact (hE t x (mem_closedBall_zero_iff.mp (hp hx))).trans (hP t x hx)

end DiskAttachment

end TopologyByExample.FixedPointIndex
