/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsSquare
import Mathlib.Tactic

/-!
# Lifting square labels with prescribed values

A partial prescription must have a positive guard radius. Within that radius
the label downstairs stays fixed and any two prescriptions agree. A lift
which uses a fixed section deep inside constant regions can be changed to
any guarded prescription by moving along edges of the fibers.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.SquareTower


open Solutions.TbeOp0172

variable {A B C : Graph}

/-- A guarded assignment of values of a lift. -/
def Guard (f : A.V → B.V) (g : Q → B.V) (a : Q → A.V → Prop) (r : ℝ) : Prop :=
  ∀ p x, a p x → ∀ q, dist p q < r → g q = f x ∧ ∀ y, a q y → y = x

/-- Relative lifting through a connected graph epimorphism. -/
def Relative (f : CEpi A B) : Prop :=
  ∀ g, Fine B g → ∀ a r, 0 < r → Guard (A := A) (B := B) f g a r →
    ∃ h, Fine A h ∧ (∀ p, f (h p) = g p) ∧ ∀ p x, a p x → h p = x

/-- Lift using the same choice of vertex deep in each constant region. -/
def Core (f : CEpi A B) : Prop :=
  ∃ s : B.V → A.V, (∀ x, f (s x) = x) ∧
    ∀ g, Fine B g → ∀ r : ℝ, 0 < r → ∃ h, Fine A h ∧ (∀ p, f (h p) = g p) ∧
      ∀ p, (∀ q, dist p q < r → g q = g p) → h p = s (g p)

/-- The empty prescription recovers ordinary lifting. -/
theorem Relative.lifts {f : CEpi A B} (hf : Relative f) : Lifts f.toGraphEpi := by
  intro g hg
  obtain ⟨h, hh, he, -⟩ := hf g hg (fun _ _ ↦ False) 1 one_pos (by simp [Guard])
  exact ⟨h, hh, he⟩

/-- A section preserving adjacency provides such a lift. -/
theorem core_section {f : CEpi A B} (s : B.V → A.V) (hs : ∀ x, f (s x) = x)
    (he : ∀ x y, B.adj x y → A.adj (s x) (s y)) : Core f := by
  refine ⟨s, hs, fun g hg _ _ ↦ ⟨s ∘ g, ?_, fun _ ↦ hs _, fun _ _ ↦ rfl⟩⟩
  obtain ⟨d, hd, h⟩ := hg
  exact ⟨d, hd, fun p q hp ↦ he _ _ (h _ _ hp)⟩

/-- Two such choices can be combined by reducing the radius. -/
theorem Core.comp {f : CEpi A B} {t : CEpi B C} (ht : Core t) (hf : Core f) :
    Core (t.comp f) := by
  obtain ⟨s, hs, ht⟩ := ht
  obtain ⟨u, hu, hf⟩ := hf
  refine ⟨u ∘ s, fun x ↦ by simp [hu, hs], fun g hg r hr ↦ ?_⟩
  obtain ⟨a, ha, ea, ca⟩ := ht g hg _ (half_pos hr)
  obtain ⟨b, hb, eb, cb⟩ := hf a ha _ (half_pos hr)
  refine ⟨b, hb, fun p ↦ by rw [CEpi.comp_apply, eb, ea], fun p hp ↦ ?_⟩
  have key (q) (hq : dist p q < r / 2) : a q = s (g p) := by
    rw [ca q, hp q (by linarith)]
    exact fun z hz ↦ (hp z (by linarith [dist_triangle p q z])).trans
      (hp q (by linarith)).symm
  have ep := key p (by simp [hr])
  rw [cb p (fun q hq ↦ (key q hq).trans ep.symm), ep]
  rfl

private def Near (P : Q → Prop) (r : ℝ) (q : Q) := ∃ p, P p ∧ dist p q < r

private theorem patch {f : CEpi A B} {g : Q → B.V} {h : Q → A.V}
    (hh : Fine A h) (eh : ∀ p, f (h p) = g p)
    (P : Q → Prop) {r : ℝ} (hr : 0 < r) {x w : A.V} (hw : f w = f x)
    (hc : ∀ q, Near P r q → h q = w) :
    ∃ k, Fine A k ∧ (∀ p, f (k p) = g p) ∧
      (∀ p, P p → k p = x) ∧ ∀ p, ¬ Near P r p → k p = h p := by
  classical
  let R (v : A.V) := ∃ k, Fine A k ∧ (∀ p, f (k p) = g p) ∧
    (∀ p, ¬ Near P r p → k p = h p) ∧
      ∃ d, 0 < d ∧ d ≤ r ∧ ∀ p, Near P d p → k p = v
  have step (u v : A.V) (eu : f u = f x) (ev : f v = f x) (e : A.adj u v) :
      R u → R v := by
    rintro ⟨k, hk, ek, ok, d, hd, le, eq⟩
    let l p := if Near P (d / 2) p then v else k p
    have key {p q} (hp : Near P (d / 2) p) (hq : dist p q < d / 2) : k q = u := by
      obtain ⟨z, hz, h⟩ := hp
      exact eq q ⟨z, hz, by linarith [dist_triangle z p q]⟩
    refine ⟨l, ?_, ?_, ?_, d / 2, half_pos hd, by linarith,
      fun p hp ↦ ite_eq_left hp⟩
    · obtain ⟨b, hb, adj⟩ := hk
      refine ⟨min b (d / 2), lt_min hb (half_pos hd), fun p q hq ↦ ?_⟩
      obtain ⟨bq, dq⟩ := lt_min_iff.mp hq
      unfold l
      split_ifs with hp hq hq
      · exact A.refl _
      · rw [key hp dq]; exact A.symm e
      · rw [key hq (by rwa [dist_comm] : dist q p < d / 2)]; exact e
      · exact adj p q bq
    · intro p
      unfold l
      split_ifs with hp
      · rw [← ek, key hp (by simp [hd] : dist p p < d / 2), ev, eu]
      exact ek p
    · intro p hp
      have no : ¬ Near P (d / 2) p := fun ⟨z, hz, h⟩ ↦ hp ⟨z, hz, by linarith⟩
      exact (ite_eq_right no).trans (ok _ hp)
  have h0 : R w := ⟨h, hh, eh, fun _ _ ↦ rfl, r, hr, le_rfl, hc⟩
  have hx := (f.fibers (f x) R (fun u v hu hv e ↦
    ⟨step u v hu hv e, step v u hv hu (A.symm e)⟩) w x hw rfl).mp h0
  obtain ⟨k, hk, ek, ok, d, hd, -, eq⟩ := hx
  exact ⟨k, hk, ek, fun p hp ↦ eq p ⟨p, hp, by simpa using hd⟩, ok⟩

/-- Move a lift along fiber paths independently near the prescribed sets. -/
theorem Core.relative {f : CEpi A B} (hf : Core f) : Relative f := by
  classical
  obtain ⟨s, hs, hl⟩ := hf
  intro g hg a r hr ha
  have ht : 0 < r / 3 := by positivity
  let P x p := a p x
  let N x := Near (P x) (r / 3)
  have center {x p} (h : a p x) : N x p := ⟨p, h, by simpa using ht⟩
  have unique {x y p} (h : N x p) (k : N y p) : y = x := by
    obtain ⟨q, hq, eq⟩ := h
    obtain ⟨z, hz, ez⟩ := k
    exact (ha q x hq z (by linarith [dist_triangle_right q z p])).2 y hz
  let _ := Fintype.ofFinite A.V
  suffices ∀ t : Finset A.V, ∃ h, Fine A h ∧ (∀ p, f (h p) = g p) ∧
      (∀ x ∈ t, ∀ p, a p x → h p = x) ∧
      ∀ x ∉ t, ∀ p, N x p → h p = s (f x) by
    obtain ⟨h, hh, e, a', -⟩ := this Finset.univ
    exact ⟨h, hh, e, fun p x ↦ a' x (Finset.mem_univ _) p⟩
  intro t
  induction t using Finset.induction_on with
  | empty =>
    obtain ⟨h, hh, eh, hc⟩ := hl g hg _ ht
    refine ⟨h, hh, eh, by simp, ?_⟩
    rintro x _ p ⟨q, hq, eq⟩
    have hp := (ha q x hq p (by linarith)).1
    rw [hc, hp]
    exact fun z hz ↦ (ha q x hq z (by linarith [dist_triangle q p z])).1.trans hp.symm
  | @insert x t hx ih =>
    obtain ⟨h, hh, eh, h₁, h₂⟩ := ih
    obtain ⟨k, hk, ek, fixed, keep⟩ := patch hh eh (P x) ht (hs _) (h₂ x hx)
    refine ⟨k, hk, ek, ?_, ?_⟩
    · intro y hy p hp
      rcases Finset.mem_insert.mp hy with rfl | hy
      · exact fixed p hp
      exact (keep p fun h' ↦ hx ((unique h' (center hp)) ▸ hy)).trans (h₁ y hy p hp)
    · intro y hy p hp
      exact (keep p fun h' ↦ hy (Finset.mem_insert.mpr (.inl (unique h' hp)))).trans
        (h₂ y (fun h' ↦ hy (Finset.mem_insert_of_mem h')) p hp)

end TopologyByExample.OpenProblems.Resolved.SquareTower
