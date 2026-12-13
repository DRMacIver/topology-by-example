/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0250.Minimal

/-!
# Extending beyond a missed end

If the end misses its image, any point of that image can be joined to
the original continuum while avoiding a prescribed proper rooted part.
The continuum spanned by the root and the image point contains the whole
original continuum. Its closed remainder attaches only at opposite ends.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0250

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  {a d : X} {C B K : Set X} {f : X → X}

/-- A continuum starting in the image of the end and attached to the
original continuum at points spanning it with the root. -/
structure Extension (a d : X) (C B : Set X) : Prop extends Span a d B where
  /-- The new endpoint is outside the old continuum. -/
  outside : d ∉ C
  /-- The old continuum lies in the extension. -/
  sub : C ⊆ B
  /-- The remainder does not contain the root. -/
  omit_root : a ∉ tail B C
  /-- The attachment to the old continuum occurs only at spanning points. -/
  attach : ∀ x ∈ C ∩ tail B C, Span a x C

/-- A missed end allows joining its image to the continuum away from any part. -/
private theorem Adm.reach (h : Adm f a C) (hu : IsHereditarilyUnicoherent X)
    (hn : C.Nontrivial) (hf : Continuous f) (hm : ¬ Hit f (tip a C)) :
    Disjoint (f '' tip a C) C ∧
    ∀ d ∈ f '' tip a C, ∀ K, Part a C K →
      ∃ J, Cont J ∧ (J ∩ C).Nonempty ∧ d ∈ J ∧ Disjoint J K := by
  obtain ⟨L, hl, hmiss⟩ := h.toRooted.miss hn hf hm
  have aux (K) (hk : Part a C K) (hlk : L ⊆ K) :
      Disjoint (f '' tail C K) C ∧
      ∃ J, Cont J ∧ (J ∩ C).Nonempty ∧ f '' tip a C ⊆ J ∧ Disjoint J K := by
    let F := tail C K
    have hF := h.toRooted.tail_cont hk
    have hff : Disjoint (f '' F) F := by
      apply disjoint_left.mpr
      rintro _ ⟨x, hx, rfl⟩ hfx
      exact hmiss ⟨x, tail_anti hlk hx, tail_anti hlk hfx⟩
    obtain ⟨x, hx, J, hj, hxj, hfx, hd⟩ := h.witness hk
    have hxt : x ∈ F := subset_closure ⟨hx, hd.notMem_of_mem_left hxj⟩
    have hu' := hj.union (hF.image hf) ⟨f x, hfx, mem_image_of_mem f hxt⟩
    have he : Disjoint (f '' F) C := by
      refine disjoint_left.mpr fun y hy hyc ↦ ?_
      have hyk : y ∈ K := (tail_cover hyc).resolve_right (hff.notMem_of_mem_left hy)
      obtain ⟨z, hz, hzk, hzt⟩ := hu'.bridge hu hk.toCont hF (h.toRooted.touch hk)
        ⟨y, .inr hy, hyk⟩ ⟨x, .inl hxj, hxt⟩
      exact hz.elim (fun h ↦ hd.notMem_of_mem_left h hzk) fun h ↦ hff.notMem_of_mem_left h hzt
    exact ⟨he, _, hu', ⟨x, .inl hxj, hx⟩, (image_mono (tip_le hk)).trans subset_union_right,
      disjoint_union_left.mpr ⟨hd, he.mono_right hk.sub⟩⟩
  refine ⟨(aux L hl subset_rfl).1.mono_left (image_mono (tip_le hl)), ?_⟩
  intro d hd K hk
  obtain ⟨J, hj, hjc, hJ, hdj⟩ := (aux _ (h.join hl hk) subset_union_left).2
  exact ⟨J, hj, hjc, hJ hd, hdj.mono_right subset_union_right⟩

omit [T2Space X] in
/-- Each span to the image of a missed end gives an extension. -/
private theorem extend_span (hu : IsHereditarilyUnicoherent X) (h : Rooted a C)
    (hn : Part a C {a}) (hd : d ∉ C) (hb : Span a d B)
    (reach : ∀ K, Part a C K → ∃ J, Cont J ∧ (J ∩ C).Nonempty ∧ d ∈ J ∧ Disjoint J K) :
    Extension a d C B := by
  have hc : C ⊆ B := by
    by_contra he
    have hk : Part a C (C ∩ B) := ⟨h.toCont.inter hb.toCont hu ⟨a, h.mem, hb.left⟩,
      ⟨h.mem, hb.left⟩, inter_subset_left, fun hh ↦ he (hh.trans inter_subset_right)⟩
    obtain ⟨J, hj, hjc, hdj, hd'⟩ := reach _ hk
    obtain ⟨x, hx, hx'⟩ := hj.bridge hu h.toCont hb.toCont ⟨a, h.mem, hb.left⟩ hjc
      ⟨d, hdj, hb.right⟩
    exact hd'.notMem_of_mem_left hx hx'
  have disj {K} (hk : Part a C K) : Disjoint (tail B C) K := by
    obtain ⟨J, hj, ⟨x, hx, hx'⟩, hdj, hdis⟩ := reach _ hk
    have hbj := hb.least (h.toCont.union hj ⟨x, hx', hx⟩) (.inl h.mem) (.inr hdj)
    exact hdis.mono_left (tail_le hbj hj.closed)
  refine ⟨hb, hd, hc, (disj hn).notMem_of_mem_right hn.mem, ?_⟩
  intro x hx
  refine ⟨h.toCont, h.mem, hx.1, ?_⟩
  intro D hD ha hxd
  by_contra he
  have hk : Part a C (C ∩ D) :=
    ⟨h.toCont.inter hD hu ⟨a, h.mem, ha⟩, ⟨h.mem, ha⟩, inter_subset_left,
      fun hh ↦ he (hh.trans inter_subset_right)⟩
  exact (disj hk).notMem_of_mem_left hx.2 ⟨hx.1, hxd⟩

/-- Choose an attachment point whose own image is the far endpoint. -/
theorem Adm.extension (h : Adm f a C) (hu : IsHereditarilyUnicoherent X)
    (hn : C.Nontrivial) (hf : Continuous f) (hm : ¬ Hit f (tip a C)) :
    Disjoint (f '' tip a C) C ∧
    ∃ t B, Extension a (f t) C B ∧ t ∈ C ∩ tail B C := by
  obtain ⟨hd, hr⟩ := h.reach hu hn hf hm
  have ht := (h.tip_cont hn).image hf
  have ext (d) (hd' : d ∈ f '' tip a C) : ∃ B, Extension a d C B := by
    obtain ⟨B, hb⟩ := exists_span hu a d
    exact ⟨B, extend_span hu h.toRooted (Part.singleton h.mem hn)
      (hd.notMem_of_mem_left hd') hb (hr d hd')⟩
  obtain ⟨d, hd'⟩ := ht.conn.nonempty
  obtain ⟨B, hb⟩ := ext d hd'
  have pc : Part a B C := ⟨h.toCont, h.mem, hb.sub, fun hh ↦ hb.outside (hh hb.right)⟩
  obtain ⟨t, htc, htb⟩ := hb.toSpan.root.touch pc
  have htt := (hb.attach t ⟨htc, htb⟩).mem_tip
  obtain ⟨D, hD⟩ := ext (f t) (mem_image_of_mem f htt)
  have hbd := hb.least (hD.toCont.union ht ⟨f t, hD.right, mem_image_of_mem f htt⟩)
    (.inl hD.left) (.inr hd')
  have hs : tail B C ⊆ tail D C ∪ f '' tip a C := by
    apply tail_le _ (isClosed_closure.union ht.closed)
    intro y hy
    rcases hbd hy with hy | hy
    · exact (tail_cover hy).elim Or.inl (fun hh ↦ .inr (.inl hh))
    exact .inr (.inr hy)
  exact ⟨hd, t, D, hD, htc, (hs htb).resolve_right (hd.notMem_of_mem_right htc)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0250
