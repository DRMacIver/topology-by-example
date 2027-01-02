/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Tuples.Core
import TopologyByExample.Theorems.Transversal.Paths.Cones

/-!
# Convergence of traces chosen near one centre

If the labels agree with the centre on successively longer prefixes,
every other path sees only finitely many rows in a sufficiently small
cone. At a coded coordinate of the centre impose the height bound
directly. Avoiding the first few grid values in every coordinate
preserves finiteness of the fibres in the union.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.Transversal.Paths.Tuples

open CardinalCharacteristics ScaleSets

variable {I : Type} {f : BoundingIndex → ℕ → ℕ}

/-- Restricting the set of tuples preserves both conditions. -/
theorem shrink {A B : Set (I → D)} (hb : BoundedTuples f B) (ha : A ⊆ B) :
    BoundedTuples f A := by
  intro j
  obtain ⟨⟨h₁, h₂⟩, h₃⟩ := hb j
  refine ⟨⟨fun z hz ↦ ?_, fun i ↦ ?_⟩, fun d ↦
    (h₃ d).subset fun _ hx ↦ ⟨ha hx.1, hx.2⟩⟩
  · obtain ⟨n, hn⟩ := h₁ z hz
    exact ⟨n, hn.mono_left (image_mono ha)⟩
  obtain ⟨n, hn⟩ := h₂ i
  exact ⟨n, fun d hd ↦ hn d (image_mono ha hd)⟩

private theorem pass {z w : Path} {A : ℕ → Set D} {P : D → Prop}
    (ha : ∀ n, ∀ d ∈ A n, ∀ k < n, extend d.1 k = z k)
    (hp : ∀ n, ∃ l, ∀ d ∈ A n, d ∈ cone w l → P d)
    (hz : z = w → ∀ n, ∀ d ∈ A n, P d) :
    ∃ l, ∀ d ∈ ⋃ n, A n, d ∈ cone w l → P d := by
  by_cases he : z = w
  · refine ⟨0, ?_⟩
    intro d hd _
    obtain ⟨n, hn⟩ := mem_iUnion.mp hd
    exact hz he n d hn
  obtain ⟨k, hk⟩ := Function.ne_iff.mp he
  have ev (n) : ∀ᶠ l in atTop, ∀ d ∈ A n, d ∈ cone w l → P d := by
    obtain ⟨l, hl⟩ := hp n
    exact (eventually_ge_atTop l).mono fun _ h d hd hc ↦ hl d hd (cone_anti w h hc)
  obtain ⟨l, hl, ht⟩ := ((eventually_gt_atTop k).and
    ((finite_Iic k).eventually_all.mpr fun n _ ↦ ev n)).exists
  refine ⟨l, ?_⟩
  intro d hd hc
  obtain ⟨n, hn⟩ := mem_iUnion.mp hd
  rcases le_or_gt n k with h | h
  · exact ht n h d hn hc
  exact (hk ((ha n d hn k h).symm.trans (hc.2 k hl))).elim

private theorem bounded_union {z : Path} {A : ℕ → Set D}
    (hb : ∀ n, Bounded f (A n))
    (ha : ∀ n, ∀ d ∈ A n, ∀ k < n, extend d.1 k = z k)
    (hv : z ∈ ScaleSets.finiteSupport ∪ range (code f))
    (hm : ∀ i, z = code f i → ∀ n, ∀ d ∈ A n, d.2 ≤ f i d.1.1) :
    Bounded f (⋃ n, A n) := by
  refine ⟨fun w hw ↦ ?_, fun i ↦ pass ha (fun n ↦ (hb n).2 i) (hm i)⟩
  have hp (n) : ∃ l, ∀ d ∈ A n, d ∈ cone w l → False := by
    obtain ⟨l, hl⟩ := (hb n).1 w hw
    exact ⟨l, fun _ hd ↦ disjoint_left.mp hl hd⟩
  obtain ⟨l, hl⟩ := pass (P := fun _ ↦ False) ha hp fun he ↦ (hw (he ▸ hv)).elim
  exact ⟨l, disjoint_left.mpr fun _ hd ↦ hl _ hd⟩

/-- Traces approaching one valid label can be combined if they respect
its assigned heights and eventually avoid every grid value. -/
theorem gather {t : ℕ → Set (I → D)} {z : I → Path} {e : D → ℕ}
    (ht : ∀ n, BoundedTuples f (t n)) (hv : Valid f z)
    (ha : ∀ n, ∀ x ∈ t n, labels x ∈ prefixBox z n)
    (hm : ∀ j i, z j = code f i → ∀ n, ∀ x ∈ t n, (x j).2 ≤ f i (x j).1.1)
    (he : ∀ n, ∀ x ∈ t n, ∀ j, n < e (x j)) :
    BoundedTuples f (⋃ n, t n) := by
  intro j
  constructor
  · rw [image_iUnion]
    apply bounded_union (fun n ↦ (ht n j).1) _ (hv j)
    · rintro i hi n _ ⟨x, hx, rfl⟩
      exact hm j i hi n x hx
    rintro n _ ⟨x, hx, rfl⟩
    exact ha n x hx j
  intro d
  refine ((finite_Iio (e d)).biUnion (t := fun n ↦ {x ∈ t n | x j = d})
    fun n _ ↦ (ht n j).2 d).subset ?_
  rintro x ⟨hx, heq⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  exact mem_iUnion₂.mpr ⟨n, heq ▸ he n x hn j, hn, heq⟩

end TopologyByExample.Alpha.Transversal.Paths.Tuples
