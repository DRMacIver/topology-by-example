/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Basic
public import TopologyByExample.Theorems.AlphaProductsCompactSelection

/-!
# A closed set of attainable limits

In a decreasing family in a product, try to choose a convergent
sequence taking its nth term from the nth set. Fix its second limit
y. The possible first limits form a closed set if y has α₄ and
the first factor is sequential with uniform thinning at moving limits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Moving

open CompactProducts

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {A : ℕ → Set (X × Y)} {x : X} {y : Y}

/-- First limits possible with a prescribed second limit. -/
def attainable (A : ℕ → Set (X × Y)) (y : Y) : Set X :=
  {z | ∃ p : ℕ → X × Y, (∀ n, p n ∈ A n) ∧ Tendsto p atTop (𝓝 (z, y))}

/-- The two properties are used asymmetrically. At a missing limit the
first coordinates must move, while the second coordinates all have limit y. -/
theorem seqClosed (hx : ∀ z : X, MovingRows z) (hy : Selects .four y)
    (ha : Antitone A) : IsSeqClosed (attainable A y) := by
  intro z x hz ht
  by_contra hn
  have he (i) : z i ≠ x := fun h ↦ hn (h ▸ hz i)
  choose s hs hu using hz
  obtain ⟨r, c, hr, hc, hv⟩ := hx x (s := fun i j ↦ (s i j).1) he ht
    fun i ↦ (hu i).fst_nhds
  let t (i j) := s (r i) (c i j)
  obtain ⟨a, h, hd⟩ := four_iff_paired.mp hy (fun i j ↦ (t i j).2)
    fun i ↦ (hu (r i)).snd_nhds.comp (hc i).tendsto_atTop
  have h' : StrictMono (fun n ↦ a (2 * n)) := h.comp (by intro i j h; omega)
  refine hn ⟨paired t a, fun n ↦ ?_, ?_⟩
  · exact ha (le_trans (show n ≤ 2 * n + 1 by omega)
      ((h.id_le _).trans ((hc _).id_le _))) (hs _ _)
  have hf : Tendsto (fun n ↦ (paired t a n).1) atTop (𝓝 x) := by
    refine tendsto_def.mpr fun U hU ↦ ?_
    exact (h'.tendsto_atTop.eventually (hv U hU)).mono fun _ h ↦ h _
  exact hf.prodMk_nhds hd

variable [SequentialSpace X]

/-- Closedness only needs sequentiality in the first coordinate. -/
theorem closed (hx : ∀ z : X, MovingRows z) (hy : Selects .four y) (ha : Antitone A) :
    IsClosed (attainable A y) :=
  (seqClosed hx hy ha).isClosed

/-- To reach a point it suffices to get the second coordinate right along
any prescribed decreasing neighbourhoods in the first. -/
theorem reach (hl : Clusters X) (hx : ∀ z : X, MovingRows z)
    (hy : Selects .four y) (ha : Antitone A)
    (h : ∀ V : ℕ → Set X, Antitone V → (∀ n, V n ∈ 𝓝 x) →
      ∃ p : ℕ → X × Y, (∀ n, p n ∈ A n) ∧ (∀ n, (p n).1 ∈ V n) ∧
        Tendsto (fun n ↦ (p n).2) atTop (𝓝 y)) :
    x ∈ attainable A y := by
  apply (closed hx hy ha).closure_subset
  refine mem_closure_iff.mpr fun U hu hU ↦ ?_
  obtain ⟨V, hd, hv, he⟩ := hl U hu x hU
  obtain ⟨p, hp, hm, ht⟩ := h V hd hv
  obtain ⟨u, hu', hc⟩ := he (fun n ↦ (p n).1) hm
  have : RadialMore.Pseudo X := RadialMore.pseudo_seq
  obtain ⟨z, hz, r, hr, ht'⟩ := RadialMore.Pseudo.subsequence_in_open hu hu' hc
  exact ⟨z, hz, p ∘ r, fun n ↦ ha (hr.id_le n) (hp _),
    ht'.prodMk_nhds (ht.comp hr.tendsto_atTop)⟩

end TopologyByExample.Alpha.Moving
