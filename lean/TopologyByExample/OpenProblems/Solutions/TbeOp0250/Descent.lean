/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0250.Extend

/-!
# Descending to a proper end

An admissible continuum maximal inside a minimal boundary set must have
an end meeting its image. This end satisfies the same boundary condition,
giving a contradiction to minimality.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0250

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  {a : X} {C R : Set X} {f : X → X}

/-- The end of a maximal admissible continuum inherits the boundary condition. -/
private theorem descend (hu : IsHereditarilyUnicoherent X) (hs : Splits f)
    (hr : Boundary f R) (h : Adm f a C) (hn : C.Nontrivial) (hcr : C ⊆ R)
    (hmax : ∀ E, Adm f a E → E ⊆ R → C ⊆ E → E ⊆ C)
    (hit : Hit f (tip a C)) : Boundary f (tip a C) := by
  intro b D hb hd hesc
  have sub := h.tip_sub hn
  have hb' := h.tip_span hu hn hs hit hb
  by_cases hover : C ∩ D ⊆ tip a C
  · have hcd : ¬ D ⊆ C := fun he ↦ hesc (fun _ hx ↦ hover ⟨he hx, hx⟩)
    have attach := h.attach hu hd (sub hb) fun _ hx ↦ h.tip_span hu hn hs hit (hover hx)
    have hex : ¬ C ∪ D ⊆ R := fun he ↦
      hcd (subset_union_right.trans (hmax _ attach he subset_union_left))
    refine (sub.trans hcr).trans ((hr (hcr h.mem) attach hex).trans (closure_mono ?_))
    rintro x ⟨hx | hx, hxr⟩
    · exact (hxr (hcr hx)).elim
    exact ⟨hx, fun hh ↦ hxr (hcr (sub hh))⟩
  obtain ⟨z, ⟨hzc, hzd⟩, hzt⟩ := not_subset.mp hover
  obtain ⟨k, hk⟩ := not_forall.mp (mt mem_iInter.mpr hzt)
  let K := k.val
  have hp : Part a C K := k.property
  have hzk : z ∈ K := (tail_cover hzc).resolve_right hk
  have hc := hb'.least (hp.toCont.union hd.toCont ⟨z, hzk, hzd⟩) (.inl hp.mem) (.inr hd.mem)
  have hdense : C ⊆ K ∪ tail D (tip a C) := by
    apply (h.tip_dense hn hs hit).trans
    apply closure_minimal _ (hp.closed.union isClosed_closure)
    intro x hx
    exact (hc hx.1).elim Or.inl fun h ↦ .inr (subset_closure ⟨h, hx.2⟩)
  exact fun _ hx ↦ (hdense (sub hx)).resolve_left
    ((h.tip_disjoint hn hs hit hp).notMem_of_mem_right hx)

/-- In a hereditarily unicoherent continuum it is impossible for every
continuum meeting its image to split into two proper subcontinua. -/
theorem not_splits (hu : IsHereditarilyUnicoherent X) (hf : Continuous f) : ¬ Splits f := by
  intro hs
  obtain ⟨R, hr, hh, hb, hmin⟩ := minimal_boundary hu hf
  obtain ⟨a, P, hp, hn, hpr⟩ := seed hu hf hs hr hh
  obtain ⟨C, hpc, hc, hcr, hmax⟩ := maximal_adm hu hr.closed hp hpr
  have hnc := hn.mono hpc
  have hit : Hit f (tip a C) := by
    by_contra hm
    obtain ⟨D, hd, hcd, hskip⟩ := hc.extend hu hnc hf hs hm
    have hex : ¬ D ⊆ R := fun h ↦ hcd.2 (hmax D hd h hcd.1)
    have ha := hcr hc.mem
    exact hskip (tail_anti hcr (hb ha hd hex ha))
  have htip := descend hu hs hb hc hnc hcr hmax hit
  have hr' := hmin _ (hc.tip_cont hnc) hit htip ((hc.tip_sub hnc).trans hcr)
  have hk := Part.singleton hc.mem hnc
  exact (hc.tip_disjoint hnc hs hit hk).notMem_of_mem_left hk.mem (hr' (hcr hc.mem))

end TopologyByExample.OpenProblems.Solutions.TbeOp0250
