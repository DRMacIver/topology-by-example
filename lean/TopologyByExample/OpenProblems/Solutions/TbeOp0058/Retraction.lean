/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0058.Concentration

/-!
# Finite retractions of compact rooted graphs

Mark a clopen set of leaves in a minimal obstruction to a finite retraction.
Deleting another such set yields a retraction onto a larger fixed subtree.
Its image must contain the first exit toward the marked leaves. Any new
obstruction has to meet the deleted set, so its next mark can be chosen
strictly farther out. Well-foundedness rules out all obstructions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058.RootedGraph

variable {V α : Type} [TopologicalSpace V] {G : RootedGraph V} (g : G.Geometry)
    {K S M : Set V} {c : V → α}

/-- A vertex lies on a forced branch if it is the first exit towards a marked
clopen patch in a minimal obstruction, for some coloring and fixed subtree. -/
def Forced (p : V) : Prop :=
  ∃ (β : Type) (d : V → β) (T L A : Set V) (u : V),
    IsLocallyConstant d ∧ Minimal (G.Bad d T) L ∧ T.Finite ∧ G.Down T ∧ G.root ∈ T ∧
    Patch g L T A ∧ (∀ x y, d x = d y → y ∈ A → x ∈ A) ∧ u ∈ L ∩ A ∧ p = g.first T u

variable [CompactSpace V]

/-- Refining a coloring by membership of a patch and minimizing again retains
at least one point of the patch. -/
theorem mark_patch (hc : IsLocallyConstant c) (hmin : Minimal (G.Bad c S) K)
    (hs : S.Finite) (hd : G.Down S) (ho : G.root ∈ S) (hm : Patch g K S M) :
    ∃ u ∈ K ∩ M, Forced g (g.first S u) := by
  let d : V → α × Prop := fun x ↦ (c x, x ∈ M)
  have hdl : IsLocallyConstant d := hc.prodMk (mark_locallyConstant hm.clopen)
  have hb : G.Bad d S K := by
    refine ⟨hmin.1.closed, hmin.1.down, hmin.1.sub, ?_⟩
    intro f hf
    exact hmin.1.fails f ⟨hf.lc, hf.maps, hf.fixes,
      fun _ hx ↦ congrArg Prod.fst (hf.color _ hx), hf.edge⟩
  obtain ⟨L, hlk, hl⟩ := hb.minimal hdl
  have hne : (L ∩ M).Nonempty := by
    by_contra hn
    obtain ⟨x, hx, hxm⟩ := hm.meets
    have hn' : ¬ K ⊆ L := fun e ↦ hn ⟨x, e hx, hxm⟩
    obtain ⟨f, hf⟩ := good_of_minimal hmin hl.1.closed hl.1.down hl.1.sub hlk hn'
    apply hl.1.fails f
    refine ⟨hf.lc, hf.maps, hf.fixes, ?_, hf.edge⟩
    intro x hx
    exact Prod.ext (hf.color x hx) (propext (iff_of_false
      (fun e ↦ hn ⟨f x, hf.maps hx, e⟩) (fun e ↦ hn ⟨x, hx, e⟩)))
  obtain ⟨u, hu⟩ := hne
  refine ⟨u, ⟨hlk hu.1, hu.2⟩, α × Prop, d, S, L, M, u, hdl, hl, hs, hd, ho,
    hm.restrict hlk ⟨u, hu⟩, ?_, hu, rfl⟩
  intro x y e hy
  exact Eq.mpr (congrArg Prod.snd e) hy

omit [CompactSpace V] in
private theorem choose_patch (hk : IsClosed K) (hkd : G.Down K)
    (hsk : S ⊆ K) (hs : S.Finite) (hd : G.Down S) (ho : G.root ∈ S)
    (hinf : K.Infinite) {F : Set V} (hf : F.Finite) (hsf : S ⊆ F) :
    ∃ B, Patch g K S B ∧ Disjoint F B := by
  obtain ⟨M, hm, hfm⟩ := g.abundant K hk hkd (hsk ho) hinf F hf
  have hsm := hfm.mono_left hsf
  obtain ⟨B, hbm, hb, hcont⟩ :=
    g.refine K S M hk hkd hsk hs hd ho hm hsm
  exact ⟨B, ⟨hb, hsm.mono_right hbm, hcont⟩, hfm.mono_right hbm⟩

variable [TotallySeparatedSpace V] [ZeroDimensionalSpace V]

/-- A forced branch must extend past its first exit. -/
theorem advance {p : V} (hp : Forced g p) :
    ∃ q, (G.ancestor p q ∧ ¬ G.ancestor q p) ∧ Forced g q := by
  rcases hp with ⟨β, d, T, L, A, u, hc, hl, ht, hd, ho, ha, hmark, hu, rfl⟩
  obtain ⟨B, hb, hbu⟩ := choose_patch g hl.1.closed hl.1.down hl.1.sub ht hd ho
    hl.1.infinite (ht.insert u) (subset_insert _ _)
  have hub : u ∈ L \ B := ⟨hu.1, disjoint_left.mp hbu (mem_insert _ _)⟩
  obtain ⟨f₀, hf₀⟩ := hb.toLeaves.delete hl hb.disjoint
  obtain ⟨f, hf, hff⟩ := hf₀.retraction
  let H := f '' (L \ B)
  have hfin : H.Finite := hf.lc.range_finite.subset (image_subset_range _ _)
  have hdom : T ⊆ L \ B := fun _ hx ↦ ⟨hl.1.sub hx, disjoint_left.mp hb.disjoint hx⟩
  have hth : T ⊆ H := fun x hx ↦ ⟨x, hdom hx, hf.fixes hx⟩
  have hdown : G.Down H :=
    g.image_down _ f (hb.toLeaves.down_diff hl.1.down) (hdom ho) (hf.fixes ho) hf.edge
  have hhl : H ⊆ L \ B := image_subset_iff.mpr hf.maps
  have hfixed : EqOn f id H := by
    rintro _ ⟨v, _, rfl⟩
    exact hff v
  have hfu : f u ∈ L ∩ A :=
    ⟨(hf.maps hub).1, hmark _ _ (hf.color _ hub) hu.2⟩
  have hpH : g.first T u ∈ H := by
    rw [concentration g hl ht hd ho ha ha hu hfu]
    exact hdown (show f u ∈ H from ⟨u, hub, rfl⟩)
      (g.on_path T ht hd ho _ (disjoint_right.mp ha.disjoint hfu.2))
  have hb' : G.Bad d H L := by
    refine ⟨hl.1.closed, hl.1.down, hhl.trans sdiff_subset, ?_⟩
    intro k hk
    exact hl.1.fails k ⟨hk.lc, hk.maps, hk.fixes.mono hth, hk.color, hk.edge⟩
  obtain ⟨K', hkl, hk⟩ := hb'.minimal hc
  have hmeet : (K' ∩ B).Nonempty := by
    by_contra hn
    have hsub : K' ⊆ L \ B := fun x hx ↦ ⟨hkl hx, fun h ↦ hn ⟨x, hx, h⟩⟩
    exact hk.1.fails f ⟨hf.lc, fun x hx ↦ hk.1.sub ⟨x, hsub hx, rfl⟩, hfixed,
      fun x hx ↦ hf.color x (hsub hx),
      fun x hx y hy ↦ hf.edge x (hsub hx) y (hsub hy)⟩
  have hdis : Disjoint H B := disjoint_left.mpr fun _ h ↦ (hhl h).2
  obtain ⟨N, hnb, hn, hcont⟩ := g.refine K' H B hk.1.closed hk.1.down hk.1.sub hfin hdown
    (hth ho) (hb.toLeaves.restrict hkl hmeet) hdis
  obtain ⟨v, hv, hvf⟩ := mark_patch g hc hk hfin hdown (hth ho)
    (show Patch g K' H N from ⟨hn, hdis.mono_right hnb, hcont⟩)
  have hvh : v ∉ H := disjoint_right.mp hdis (hnb hv.2)
  have hq := g.outside H hfin hdown (hth ho) v hvh
  refine ⟨g.first H v, ⟨?_, fun e ↦ hq (hdown hpH e)⟩, hvf⟩
  rw [concentration g hl ht hd ho ha hb hu ⟨hkl hv.1, hnb hv.2⟩]
  exact g.earliest T ht hd ho v (fun e ↦ hvh (hth e)) _ (fun e ↦ hq (hth e))
    (g.on_path H hfin hdown (hth ho) v hvh)

/-- The absence of infinite rays rules out every forced branch. -/
theorem not_forced (p : V) : ¬ Forced g p := by
  induction p using g.no_ray.induction with
  | h p ih =>
    intro hp
    obtain ⟨q, hq, hqf⟩ := advance g hp
    exact ih q hq hqf

include g in
/-- A compact rooted graph satisfying the geometric hypotheses has a
color-preserving finite retraction fixing any specified finite rooted subtree. -/
theorem exists_retraction (hc : IsLocallyConstant c) (hs : S.Finite) (hd : G.Down S)
    (ho : G.root ∈ S) :
    ∃ f, G.Good c S univ f ∧ ∀ x, f (f x) = f x := by
  by_contra hn
  have hb : G.Bad c S univ := by
    refine ⟨isClosed_univ, fun _ _ _ _ ↦ mem_univ _, subset_univ _, ?_⟩
    exact fun _ hf ↦ hn hf.retraction
  obtain ⟨L, _, hl⟩ := hb.minimal hc
  obtain ⟨A, ha, _⟩ := choose_patch g hl.1.closed hl.1.down hl.1.sub hs hd ho
    hl.1.infinite hs Subset.rfl
  obtain ⟨u, _, hu⟩ := mark_patch g hc hl hs hd ho ha
  exact not_forced g (g.first S u) hu

end TopologyByExample.OpenProblems.Solutions.TbeOp0058.RootedGraph
