/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalJoins
public import TopologyByExample.Spaces.DirectionalIntervalStrips

/-!
# A polygon returning to its initial projection

Two labels can be distinct even when both real coordinates agree.
We check a polygon which visits the common initial level only at its ends.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Function

variable {t u a b c d e : ℝ}

/-- Two real numbers are strictly on the same side of a third. -/
def SameSide (t a b : ℝ) : Prop := (a < t ∧ b < t) ∨ (t < a ∧ t < b)

/-- Two real numbers are strictly on opposite sides of a third. -/
def Opposite (t a b : ℝ) : Prop := (a < t ∧ t < b) ∨ (b < t ∧ t < a)

/-- The whole segment stays strictly on the specified side. -/
theorem SameSide.avoids (h : SameSide t a b) (s : I) : Path.segment a b s ≠ t := by
  rcases h with h | h
  · exact (show Path.segment a b s < t from
      segment_mem_convex (convex_Iio t) h.1 h.2 s).ne
  exact (show t < Path.segment a b s from
    segment_mem_convex (convex_Ioi t) h.1 h.2 s).ne'

/-- Equality on the first coordinate forces the junction of opposite directions. -/
theorem Opposite.exclusive (h : Opposite t b d) {i j : I}
    (he : Path.segment t b i = Path.segment d t j) : i = 0 ∧ j = 1 := by
  have hx : Path.segment t b i = t := by
    rcases h with h | h
    · exact le_antisymm (segment_mem_convex (convex_Iic t) le_rfl h.1.le i)
        (he.trans_ge (segment_mem_convex (convex_Ici t) h.2.le le_rfl j))
    exact le_antisymm (he.trans_le (segment_mem_convex (convex_Iic t) h.1.le le_rfl j))
      (segment_mem_convex (convex_Ici t) le_rfl h.2.le i)
  have ht : t ≠ b := h.elim (fun h ↦ h.1.ne') (fun h ↦ h.2.ne)
  have hd : d ≠ t := h.elim (fun h ↦ h.2.ne') (fun h ↦ h.1.ne)
  exact ⟨Path.segment_injective_of_ne ht (hx.trans (Path.segment t b).source.symm),
    Path.segment_injective_of_ne hd (he.symm.trans (hx.trans (Path.segment d t).target.symm))⟩

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]
  {x y A B C D : X} {p : Path x A} {q : Path A B} {r : Path B C}
  {s : Path C D} {w : Path D y} {h : X → ℝ × ℝ} {g : X → Z}

/-- A five-piece path closing up only in projection is embedded provided
that its initial and final pieces can be distinguished by closed sets. -/
theorem embedding_polygon (hh : Continuous h) (hg : Continuous g)
    (hbd : Opposite t b d) (hac : Opposite a u c) (hec : SameSide c e u)
    (hp : ∀ i, h (p i) = line (t, u) (t, a) i)
    (hq : ∀ i, h (q i) = line (t, a) (b, c) i)
    (hr : ∀ i, h (r i) = line (b, c) (d, c) i)
    (hs : ∀ i, h (s i) = line (d, c) (d, e) i)
    (hw : ∀ i, h (w i) = line (d, e) (t, u) i)
    {U V : Set Z} (hU : IsClosed U) (hV : IsClosed V)
    (hu : ∀ i, g (p i) ∈ U) (hv : ∀ i, g (w i) ∈ V) (hne : Disjoint U V) :
    IsEmbedding ((p.trans ((q.trans r).trans s)).trans w) := by
  have htb : t ≠ b := hbd.elim (fun h ↦ h.1.ne') (fun h ↦ h.2.ne)
  have hdt : d ≠ t := hbd.elim (fun h ↦ h.2.ne') (fun h ↦ h.1.ne)
  have hdb : d ≠ b := hbd.elim (fun h ↦ (h.1.trans h.2).ne') (fun h ↦ (h.1.trans h.2).ne)
  have hua : u ≠ a := hac.elim (fun h ↦ h.1.ne) (fun h ↦ h.2.ne')
  have hca : c ≠ a := hac.elim (fun h ↦ h.2.ne') (fun h ↦ h.1.ne)
  have hce : c ≠ e := hec.elim (fun h ↦ h.1.ne') (fun h ↦ h.1.ne)
  have hside : SameSide c u a :=
    hac.imp (fun h ↦ ⟨h.1.trans h.2, h.2⟩) (fun h ↦ ⟨h.1.trans h.2, h.1⟩)
  have hother : SameSide d t b :=
    hbd.imp (fun h ↦ ⟨h.2, h.1.trans h.2⟩) (fun h ↦ ⟨h.1, h.1.trans h.2⟩)
  refine embedding_five hh hg ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ hU hV hu hv hne
  · intro i j hi
    rw [comp_apply, comp_apply, hp, hp] at hi
    exact Path.segment_injective_of_ne hua (congrArg Prod.snd hi)
  · rw [show h ∘ q = line (t, a) (b, c) from funext hq]
    exact line_injective htb
  · rw [show h ∘ r = line (b, c) (d, c) from funext hr]
    exact line_injective hdb.symm
  · intro i j hi
    rw [comp_apply, comp_apply, hs, hs] at hi
    exact Path.segment_injective_of_ne hce (congrArg Prod.snd hi)
  · rw [show h ∘ w = line (d, e) (t, u) from funext hw]
    exact line_injective hdt
  · intro i j hi
    rw [hp, hq] at hi
    exact Turn.meet (by simp [Turn, sub_eq_zero, hua, htb.symm]) hi
  · intro i j hi
    rw [hq, hr] at hi
    exact Turn.meet (by simp [Turn, sub_eq_zero, hca.symm, hdb]) hi
  · intro i j hi
    rw [hr, hs] at hi
    exact Turn.meet (by simp [Turn, sub_eq_zero, hdb.symm, hce.symm]) hi
  · intro i j hi
    rw [hs, hw] at hi
    exact Turn.meet (by simp [Turn, sub_eq_zero, hce, hdt.symm]) hi
  · intro i j hi
    rw [hp, hr] at hi
    exact hside.avoids i (by simpa [line] using congrArg Prod.snd hi)
  · intro i j hi
    rw [hp, hs] at hi
    exact hdt.symm (by simpa [line] using congrArg Prod.fst hi)
  · intro i j hi
    rw [hq, hs] at hi
    exact hother.avoids i (by simpa [line] using congrArg Prod.fst hi)
  · intro i j hi
    rw [hq, hw] at hi
    obtain ⟨rfl, rfl⟩ := hbd.exclusive (congrArg Prod.fst hi)
    exact hua.symm (by simpa [line] using congrArg Prod.snd hi)
  intro i j hi
  rw [hr, hw] at hi
  exact hec.avoids j (by simpa [line] using congrArg Prod.snd hi.symm)

end TopologyByExample.DirectionalInterval
