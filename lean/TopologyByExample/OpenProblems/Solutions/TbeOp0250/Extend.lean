/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0250.Attachment

/-!
# An admissible extension at an attachment point

Consider the end of the new piece rooted at the image of the attachment
point. If this end misses its image, cut the new piece at a proper part.
Otherwise minimize a continuum in the end starting at the attachment
point and containing a point mapping back into the end.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0250

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  {a t : X} {C B H U : Set X} {f : X → X}

/-- Minimize a subcontinuum containing a given point and returning to the set. -/
private theorem minimal_return (hf : Continuous f) (ht : t ∈ U)
    (hu : Cont U) (hh : Hit f U) :
    ∃ L ⊆ U, Cont L ∧ t ∈ L ∧ (∃ x ∈ L, f x ∈ U) ∧
      ∀ D, Cont D → t ∈ D → (∃ x ∈ D, f x ∈ U) → D ⊆ L → L ⊆ D := by
  let 𝒜 := {L | Cont L ∧ t ∈ L ∧ ∃ x ∈ L, f x ∈ U}
  have lower : ∀ c ⊆ 𝒜, IsChain (· ⊆ ·) c → c.Nonempty → ∃ D ∈ 𝒜, ∀ C ∈ c, D ⊆ C := by
    intro c hs hc hn
    have := hn.to_subtype
    let K (i : c) := i.val ∩ f ⁻¹' U
    have hd := chain_down hc
    have hm : Directed (· ⊇ ·) K := by
      intro i j
      obtain ⟨k, hi, hj⟩ := hd i j
      exact ⟨k, inter_subset_inter hi subset_rfl, inter_subset_inter hj subset_rfl⟩
    have hcl (i : c) : IsClosed (K i) :=
      (hs i.property).1.closed.inter (hu.closed.preimage hf)
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      K hm (fun i ↦ (hs i.property).2.2) (fun i ↦ (hcl i).isCompact) hcl
    obtain ⟨i⟩ := hn.to_subtype
    exact ⟨_, ⟨cont_iInter hd (fun i ↦ (hs i.property).1),
      mem_iInter.mpr (fun i ↦ (hs i.property).2.1), x,
      mem_iInter.mpr (fun i ↦ (mem_iInter.mp hx i).1), (mem_iInter.mp hx i).2⟩,
      fun C hC ↦ iInter_subset _ (⟨C, hC⟩ : c)⟩
  obtain ⟨L, hl, hm⟩ := zorn_superset_nonempty 𝒜 lower U ⟨hu, ht, hh⟩
  exact ⟨L, hl, hm.1.1, hm.1.2.1, hm.1.2.2, fun _ hd ht hh ↦ hm.2 ⟨hd, ht, hh⟩⟩

/-- If the new end is hit, attach a minimal returning subcontinuum. -/
private theorem extend_hit (hu : IsHereditarilyUnicoherent X) (hf : Continuous f) (hs : Splits f)
    (h : Adm f a C) (he : Extension a (f t) C B) (ht : t ∈ C ∩ H)
    (hh : H ⊆ B) (hspan : ∀ x ∈ C ∩ H, Span a x C)
    (htip : t ∈ U) (hU : Cont U) (huH : U ⊆ H) (hsp : ∀ x ∈ U, Span (f t) x H)
    (hd : Disjoint (f '' tip a C) C) (hit : Hit f U) (hn : C.Nontrivial) :
    ∃ D, Adm f a D ∧ C ⊂ D ∧ D ⊆ B := by
  have ht' := h.tip_cont hn
  have hdis : Disjoint (f '' tip a C) U := by
    refine disjoint_left.mpr fun x hx hxu ↦ ?_
    have hft := mem_image_of_mem f (hspan t ht).mem_tip
    have hs' := (hsp x hxu).least (ht'.image hf) hft hx
    exact hd.notMem_of_mem_right ht.1 (hs' ht.2)
  obtain ⟨L, hlu, hl, htl, ⟨s, hsl, hfs⟩, hmin⟩ := minimal_return hf htip hU hit
  have hsc : s ∉ C := fun hsc ↦ hdis.notMem_of_mem_right hfs
    (mem_image_of_mem f (hspan s ⟨hsc, huH (hlu hsl)⟩).mem_tip)
  have hln := nontrivial_of_mem_mem_ne htl hsl (fun eq ↦ hsc (eq ▸ ht.1))
  have ret (x) (hx : x ∈ L) (hfx : f x ∈ U) : Span t x L := by
    refine ⟨hl, htl, hx, ?_⟩
    intro D hd ht' hx'
    have hi := hl.inter hd hu ⟨t, htl, ht'⟩
    exact (hmin _ hi ⟨htl, ht'⟩ ⟨x, ⟨hx, hx'⟩, hfx⟩ inter_subset_left).trans inter_subset_right
  have hr := (ret s hsl hfs).root
  have hll := hr.tip_sub hln
  have htc := hr.tip_cont hln
  have him := (hsp (f s) hfs).least (hl.image hf)
    (mem_image_of_mem f htl) (mem_image_of_mem f hsl)
  have htL : Hit f (tip t L) := by
    obtain ⟨x, hx⟩ := htc.conn.nonempty
    obtain ⟨y, hy, rfl⟩ := him (huH (hlu (hll hx)))
    exact ⟨y, (ret y hy (hlu (hll hx))).mem_tip, hx⟩
  have hmeet : (C ∩ L).Nonempty := ⟨t, ht.1, htl⟩
  have hboth := h.toCont.union hl hmeet
  have span (y) (hy : y ∈ tip t L) : Span a y (C ∪ L) := by
    refine ⟨hboth, .inl h.mem, .inr (hll hy), ?_⟩
    intro D hD ha hy'
    have hcd := contains_base hu h.toCont hl hmeet
      (fun z hz ↦ hspan z ⟨hz.1, huH (hlu hz.2)⟩) hD h.mem ha ⟨y, hy', hll hy⟩
    exact union_subset hcd ((hr.tip_span hu hln hs htL hy).least hD (hcd ht.1) hy')
  obtain ⟨y, hy, hfy⟩ := htL
  refine ⟨C ∪ L, ⟨(span y hy).root, ?_⟩,
    ⟨subset_union_left, fun sub ↦ hsc (sub (.inr hsl))⟩,
    union_subset he.sub (hlu.trans (huH.trans hh))⟩
  intro K hk
  exact ⟨y, .inr (hll hy), _, htc, hy, hfy,
    disjoint_left.mpr fun z hz hz' ↦ (span z hz).out hk hz'⟩

/-- If the new end is missed, cut back the extension at a proper part. -/
private theorem extend_miss (hf : Continuous f) (he : Extension a (f t) C B)
    (ht : t ∈ C ∩ tail B C) (hc : Cont C)
    (hr : Rooted (f t) (tail B C)) (hn : (tail B C).Nontrivial)
    (hspan : ∀ x ∈ C ∩ tail B C, Span (f t) x (tail B C))
    (hm : ¬ Hit f (tip (f t) (tail B C))) :
    ∃ D, Adm f a D ∧ C ⊂ D ∧ D ⊆ B := by
  let H := tail B C
  obtain ⟨K, hk, hk'⟩ := hr.miss hn hf hm
  have hkb : K ⊆ B := hk.sub.trans (tail_sub he.toCont)
  have hkc : Disjoint K C := disjoint_left.mpr fun x hx hxc ↦
    (hspan x ⟨hxc, hk.sub hx⟩).out hk hx
  have hp : Part (f t) B K :=
    ⟨hk.toCont, hk.mem, hkb, fun e ↦ he.omit_root (hk.sub (e he.left))⟩
  have hF := hr.tail_cont hk
  obtain ⟨y, hyk, hyf⟩ := hr.touch hk
  have htF := (hspan t ht).mem_tip
  have hft := mem_image_of_mem f (tip_le hk htF)
  have hfy : tail H K ⊆ tail B K := closure_mono (sdiff_subset_sdiff (tail_sub he.toCont)
    subset_rfl)
  have hdis : Disjoint (f '' tail H K) (tail H K) := by
    apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ hfx
    exact hk' ⟨x, hx, hfx⟩
  have hdc : Disjoint (f '' tail H K) C := by
    refine disjoint_left.mpr fun x hx hxc ↦ ?_
    have he' := he.least (hc.union (hF.image hf) ⟨x, hxc, hx⟩)
      (.inl (he.attach t ht).left) (.inr hft)
    have hsub := tail_le he' (hF.image hf).closed
    exact hdis.notMem_of_mem_right hyf (hsub (hk.sub hyk))
  have hcov : tail B K ⊆ C ∪ tail H K := by
    apply tail_le _ (hc.closed.union isClosed_closure)
    intro z hz
    rcases tail_cover (K := C) hz with hz | hz
    · exact .inr (.inl hz)
    exact (tail_cover hz).elim Or.inl fun hh ↦ .inr (.inr hh)
  refine ⟨_, he.toSpan.cut_adm hp hf hF hft ⟨y, ⟨hyk, hfy hyf⟩, hyf⟩
    ((disjoint_union_right.mpr ⟨hdc, hdis⟩).mono_right hcov), ?_, tail_sub he.toCont⟩
  exact ⟨fun _ hx ↦ subset_closure ⟨he.sub hx, hkc.notMem_of_mem_right hx⟩,
    fun h ↦ hkc.notMem_of_mem_left hyk (h (hfy hyf))⟩

/-- Either case for the new end provides a strictly larger admissible continuum. -/
theorem Adm.extend (h : Adm f a C) (hu : IsHereditarilyUnicoherent X)
    (hn : C.Nontrivial) (hf : Continuous f) (hs : Splits f) (hm : ¬ Hit f (tip a C)) :
    ∃ D, Adm f a D ∧ C ⊂ D ∧ a ∉ tail D C := by
  obtain ⟨hd, t, B, he, ht⟩ := h.extension hu hn hf hm
  let H := tail B C
  have pc : Part a B C := ⟨h.toCont, h.mem, he.sub, fun e ↦ he.outside (e he.right)⟩
  have sp (x) (hx : x ∈ C ∩ H) : Span (f t) x H := he.toSpan.symm.cut pc hx
  have hr := (sp t ht).root
  have hnt : H.Nontrivial := nontrivial_of_mem_mem_ne hr.mem ht.2
    (fun eq ↦ he.outside (eq.symm ▸ ht.1))
  have step : ∃ D, Adm f a D ∧ C ⊂ D ∧ D ⊆ B := by
    by_cases hit : Hit f (tip (f t) H)
    · exact extend_hit hu hf hs h he ht (tail_sub he.toCont) he.attach (sp t ht).mem_tip
        (hr.tip_cont hnt) (hr.tip_sub hnt) (fun _ hx ↦ hr.tip_span hu hnt hs hit hx) hd hit hn
    exact extend_miss hf he ht h.toCont hr hnt sp hit
  obtain ⟨D, ha, hcd, hdb⟩ := step
  exact ⟨D, ha, hcd, fun hh ↦ he.omit_root (closure_mono (sdiff_subset_sdiff hdb subset_rfl) hh)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0250
