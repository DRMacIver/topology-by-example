/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TallLevels.Labels
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Comparisons in an amalgam

Place each point of the first copy below the identically labelled
point of the second. In the resulting order both old orders are
unchanged, and no point added to the first copy lies below an old one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TallOrder

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {K p q A k x y z : ZFSet.{u}}

/-- The order on the union, with comparisons directed from p to q. -/
def glue (p q A k : ZFSet.{u}) := ZFSet.pairSep
  (fun x y ↦ Rel A (apply k x) (apply k y) ∧ (y ∈ dom p → x ∈ dom p))
  (dom p ∪ dom q) (dom p ∪ dom q)

theorem glue_mem (hp : p ∈ M) (hq : q ∈ M) (ha : A ∈ M) (hk : k ∈ M) :
    glue p q A k ∈ M := by
  have hu := union_mem (dom_mem hp) (dom_mem hq)
  unfold glue Rel
  exact pairSep_mem (by zfdef) hu hu

theorem glue_iff : Rel (glue p q A k) x y ↔ x ∈ dom p ∪ dom q ∧ y ∈ dom p ∪ dom q ∧
    Rel A (apply k x) (apply k y) ∧ (y ∈ dom p → x ∈ dom p) := pair_mem_pairSep

theorem dom_glue : dom (glue p q A k) ⊆ dom p ∪ dom q := by
  intro a ha
  obtain ⟨b, hb⟩ := mem_dom.mp ha
  exact (glue_iff.mp hb).1

namespace Copies

variable (h : Copies K p q A k)
include h

theorem get (hx : x ∈ dom p ∪ dom q) : ∃ a ∈ dom p, apply k a = apply k x :=
  (mem_union.mp hx).elim (fun e ↦ ⟨x, e, rfl⟩) (h.toLeft x)

theorem sub (hx : x ∈ dom p ∪ dom q) : x ∈ K :=
  (mem_union.mp hx).elim (fun e ↦ h.first.sub e) (fun e ↦ h.second.sub e)

theorem in_left (hx : x ∈ dom p) (hy : y ∈ dom p) :
    Rel (glue p q A k) x y ↔ Rel p x y :=
  ⟨fun e ↦ (h.left x hx y hy).mp (glue_iff.mp e).2.2.1,
    fun e ↦ glue_iff.mpr ⟨mem_union.mpr (.inl hx), mem_union.mpr (.inl hy),
      (h.left x hx y hy).mpr e, fun _ ↦ hx⟩⟩

theorem in_right (hx : x ∈ dom q) (hy : y ∈ dom q) :
    Rel (glue p q A k) x y ↔ Rel q x y := by
  refine ⟨fun e ↦ (h.right x hx y hy).mp (glue_iff.mp e).2.2.1, fun e ↦
    glue_iff.mpr ⟨mem_union.mpr (.inr hx), mem_union.mpr (.inr hy),
      (h.right x hx y hy).mpr e, fun hy' ↦ ?_⟩⟩
  by_contra hn
  exact mem_irrefl _ (h.second.ord e (h.cut y hy' x hx hn))

theorem loop (hx : x ∈ dom p ∪ dom q) : Rel (glue p q A k) x x :=
  (mem_union.mp hx).elim (fun e ↦ (h.in_left e e).mpr (h.first.refl e))
    (fun e ↦ (h.in_right e e).mpr (h.second.refl e))

theorem ordered (ho : K.IsOrdinal) (e : Rel (glue p q A k) x y) : x ⊆ y := by
  obtain ⟨hx, hy, _, ht⟩ := glue_iff.mp e
  by_cases hy' : y ∈ dom p
  · exact h.first.ord ((h.in_left (ht hy') hy').mp e)
  have hyq := (mem_union.mp hy).resolve_left hy'
  rcases mem_union.mp hx with hx | hx
  · exact (ho.mem (h.sub hy)).subset_of_mem (h.cut x hx y hyq hy')
  exact h.second.ord ((h.in_right hx hyq).mp e)

theorem chain (e : Rel (glue p q A k) x y) (f : Rel (glue p q A k) y z) :
    Rel (glue p q A k) x z := by
  obtain ⟨hx, hy, h₁, h₂⟩ := glue_iff.mp e
  obtain ⟨_, hz, h₃, h₄⟩ := glue_iff.mp f
  obtain ⟨a, ha, ea⟩ := h.get hx
  obtain ⟨b, hb, eb⟩ := h.get hy
  obtain ⟨d, hd, ed⟩ := h.get hz
  refine glue_iff.mpr ⟨hx, hz, ?_, h₂ ∘ h₄⟩
  rw [← ea, ← eb, h.left a ha b hb] at h₁
  rw [← eb, ← ed, h.left b hb d hd] at h₃
  rw [← ea, ← ed, h.left a ha d hd]
  exact h.first.trans h₁ h₃

theorem end_left : End K (glue p q A k) p := by
  refine ⟨?_, fun x hx y hy z hz e f ↦ ?_⟩
  · intro w hw
    obtain ⟨x, _, y, _, rfl⟩ := mem_prod.mp (h.first.1 hw)
    have he : Rel p x y := hw
    exact (h.in_left he.mem (h.first.mem he)).mpr he
  have hzp := (glue_iff.mp e).2.2.2 hx
  exact ⟨z, hz, (h.in_left hzp hx).mp e, (h.in_left hzp hy).mp f, h.loop (glue_iff.mp e).1⟩

theorem end_right : End K (glue p q A k) q := by
  refine ⟨?_, fun x hx y hy z hz e f ↦ ?_⟩
  · intro w hw
    obtain ⟨x, _, y, _, rfl⟩ := mem_prod.mp (h.second.1 hw)
    have he : Rel q x y := hw
    exact (h.in_right he.mem (h.second.mem he)).mpr he
  by_cases hq : z ∈ dom q
  · exact ⟨z, hz, (h.in_right hq hx).mp e, (h.in_right hq hy).mp f, h.loop (glue_iff.mp e).1⟩
  have hz' := (glue_iff.mp e).1
  have hp := (mem_union.mp hz').resolve_right hq
  obtain ⟨w, hw, he⟩ := h.toRight z hp
  refine ⟨w, h.second.sub hw, ?_, ?_, glue_iff.mpr
    ⟨hz', mem_union.mpr (.inr hw), ?_, fun _ ↦ hp⟩⟩
  · rw [← h.right w hw x hx, he]
    exact (glue_iff.mp e).2.2.1
  · rw [← h.right w hw y hy, he]
    exact (glue_iff.mp f).2.2.1
  rw [he]
  exact (glue_iff.mp (h.loop hz')).2.2.1

end Copies

end TopologyByExample.Forcing.TallOrder
