/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Rebuild.Lift

/-!
# Old terminal points are dense in a completed fibre

Compactness in the ground model suffices. Intersect the trace of a
neighbourhood with the old neighbourhoods of the given branch up to the
chosen height. If the resulting old path is still live, terminate it
above the height of every test involved.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {H F a b x y p s i A B C D : ZFSet.{u}}

private theorem terminate (h : Splits V H (aleph1In V))
    (ha : a ∈ aleph1In V) (hA : A ∈ base V H (aleph1In V)) (hx : x ∈ A) :
    ∃ y ∈ ends V, y ∈ A ∧ restrict y a = restrict x a := by
  by_cases hx' : x ∈ branches V
  · have ho := isOrdinal_aleph1In (M := V)
    obtain ⟨b, hb, hB⟩ := base_bound h.mem hA
    have step (c) (hc : c ∈ aleph1In V) (ha' : a ⊆ c) (hb' : b ⊆ c) :
        ∃ y ∈ ends V, y ∈ A ∧ restrict y a = restrict x a := by
      obtain ⟨y, hy, he⟩ := exists_end x hx' c hc
      have hy' := mem_paths.mpr (mem_ends.mp hy).1
      exact ⟨_, hy, (h.sub (ho.subset_of_mem hb)).agree (trans aleph1In_mem hb) (ho.mem hb)
        (base_sub hA hx) hy' (restrict_congr he.symm hb') hB hx, restrict_congr he ha'⟩
    rcases (ho.mem ha).mem_trichotomous (ho.mem hb) with he | rfl | he
    · exact step b hb ((ho.mem hb).subset_of_mem he) subset_rfl
    · exact step _ ha subset_rfl subset_rfl
    exact step a ha subset_rfl ((ho.mem ha).subset_of_mem he)
  exact ⟨x, ZFSet.mem_sdiff.mpr ⟨base_sub hA hx, hx'⟩, hx, rfl⟩

/-- Inside a basic neighbourhood of a point of a given fibre one can
find an old terminal point of the same fibre. -/
theorem Agrees.old_end (g : Agrees V W H F (aleph1In W))
    (h0 : Splits V H (aleph1In V)) (h : Splits W F (aleph1In W))
    (hp : p ∈ branches V) (ha : a ∈ aleph1In W) (hx : restrict x a = restrict p a)
    (hA : A ∈ base W F (aleph1In W)) (hxa : x ∈ A) :
    ∃ y ∈ ends V, y ∈ A ∧ (space V H).At p a y := by
  have ho := isOrdinal_aleph1In (M := V)
  have hv : a ∈ aleph1In V := g.ord ▸ ha
  have hm := trans aleph1In_mem hv
  have hpa := mem_paths.mpr (mem_branches.mp hp).1
  let D := ZFSet.sep (fun B ↦ p ∈ B) (base V H a)
  have hD : D ∈ V := by
    have := (mem_paths.mp hpa).mem
    exact sep_mem_of_definable (by zfdef) (base_mem h0.mem hm)
  have hc (C) (hC : C ∈ D) : (space V H).Closed C :=
    (h0.clopen (base_mono h0.mem hm aleph1In_mem (ho.subset_of_mem hv)
      (ZFSet.mem_sep.mp hC).1)).1
  have hs := isOrdinal_aleph1In.subset_of_mem ha
  have hl (C) (hC : C ∈ D) :
      ∃ B ∈ base W F (aleph1In W), x ∈ B ∧ B ∩ paths V ⊆ C := by
    obtain ⟨hC', hpC⟩ := ZFSet.mem_sep.mp hC
    obtain ⟨B, hb, rfl⟩ := (g.lower hm hs).lift hC'
    have hpb := (ZFSet.mem_inter.mp hpC).1
    exact ⟨B, base_mono h.mem (g.sub hm) aleph1In_mem hs hb,
      (h.sub hs).agree (g.sub hm) (isOrdinal_aleph1In.mem ha)
        (g.paths_sub hpa) (base_sub hA hxa) hx.symm hb hpb, subset_rfl⟩
  obtain ⟨y, hy, hya, hy'⟩ := g.realise h0 h isOrdinal_aleph1In subset_rfl hA hxa hD hc hl
  have he : restrict y a = restrict p a := by
    by_contra hn
    obtain ⟨B, hb, hpb, hyb⟩ := (h0.sub (ho.subset_of_mem hv)).separate
      hm (ho.mem hv) hpa hy (Ne.symm hn)
    exact hyb (hy' B (ZFSet.mem_sep.mpr ⟨hb, hpb⟩))
  have hu : A ∩ paths V ∈ base V H (aleph1In V) := g.ord ▸ g.basic hA
  obtain ⟨z, hz, hza, hzy⟩ := terminate h0 hv hu (ZFSet.mem_inter.mpr ⟨hya, hy⟩)
  exact ⟨_, hz, (ZFSet.mem_inter.mp hza).1, at_iff.mpr ⟨hp, hv, hz, hzy.trans he⟩⟩

end TopologyByExample.Forcing.Tracked
