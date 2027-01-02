/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.ExpansionBound
public import TopologyByExample.Forcing.Internal.UpperTests

/-!
# Reflecting failures of collectionwise Hausdorffness

Work in the upper model to construct a small closed test space. That
subspace has the original topology. A successful expansion can be
refined point by point to use only ground opens. Its index set is small,
so the refined assignment already belongs to the lower model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

section

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveModel N] {e : Agreement M N}
  {S : Space M} {D : ZFSet.{u}}

/-- An expansion in the generated topology yields an old expansion
provided the index set is below the sequence cutoff. -/
theorem DisjointExpansion.descend (hd : e.Bounded D)
    (h : DisjointExpansion N S.carrier (S.extend e.subset).opens D) :
    DisjointExpansion M S.carrier S.opens D := by
  obtain ⟨f, hf, hn, he⟩ := h
  have hm := ((mem_funsIn (e.subset hd.mem) (powersetIn_mem (e.subset S.carrier_mem))).mp hf).1
  have pick : ∀ x ∈ D, ∃ U ∈ S.opens, x ∈ U ∧ U ⊆ apply f x :=
    fun x hx ↦ S.old_neighbourhood e.subset (hn x hx).1 (hn x hx).2
  obtain ⟨g, hg⟩ := Map.select (e.subset hd.mem) (e.subset S.opens_mem) pick
  have hs : S.opens ⊆ powersetIn M S.carrier := fun _ hu ↦
    (mem_powersetIn S.carrier_mem).mpr ⟨trans S.opens_mem hu, S.topology.subset hu⟩
  exact ⟨g.graph, (mem_funsIn hd.mem (powersetIn_mem S.carrier_mem)).mpr
    ⟨hd.graph S.opens_mem g.mem g.func, isFunc_mono_right g.func hs⟩,
    fun x hx ↦ ⟨g.maps hx, (hg x hx).1⟩,
    fun x hx y hy hxy z hzx hzy ↦ he x hx y hy hxy z ((hg x hx).2 hzx) ((hg y hy).2 hzy)⟩

theorem FirstCountable.detect_expansion_of_upper (hf : FirstCountable M S.carrier S.opens)
    (h : e.Protects (powersetIn M ZFSet.omega)) (hh : Hausdorff S.carrier S.opens)
    (D : S.Part) (hi : HasInjectionIn M D.val (aleph1In M)) :
    ∃ Y : S.Part, D ⊆ Y ∧ Y.IsClosed ∧ Small M Y.val ∧
      (DisjointExpansion M Y.val Y.traces D.val →
        DisjointExpansion M S.carrier S.opens D.val) := by
  have ha : HasInjectionIn N D.val (aleph1In N) := by
    rw [e.aleph1]
    exact hi.mono e.subset
  have hs := (small_alephOne N).of_injection (e.subset D.mem) aleph1In_mem ha
  obtain ⟨B, hd, hc, hb, ht⟩ := (S.firstCountable_extend e.subset hf).detect_expansion
    ((S.hausdorff_extend_iff e.subset).mpr hh) (D.extend e.subset) hs
  rw [Small, e.reals] at hb
  obtain ⟨Y, rfl, hy⟩ := Space.Part.recover h B hb
  have hD := (mem_powersetIn Y.mem).mpr ⟨D.mem, hd⟩
  have ho := Agreement.OnSpace.of_carrier hy.carrier hy.parts Y.traces_mem Y.traces_topology
  refine ⟨Y, hd, (Y.closed_extend e.subset).mp hc,
    (h.carrier.injection_into Y.mem).mp hb, fun hex ↦ ?_⟩
  refine DisjointExpansion.descend (S := S) (hy.carrier.part hD) (ht ?_)
  rw [Y.traces_extend hy.carrier]
  exact (ho.expansion hD).mpr hex

end

theorem F.reduces : SpaceLaw.Reduces.{u} F.law TestBound.reals := by
  intro M N _ _ e h hp
  refine ForSpaces.iff_forall.mpr fun S hn ht hf D hd hc hdisc hi ↦ ?_
  have hh := hn.hausdorff (S := S) ht
  obtain ⟨Y, hs, hy, hsmall, back⟩ := hf.detect_expansion_of_upper h hh (S.part hd) hi
  refine back (hp _ Y.mem _ Y.traces_mem Y.traces_topology hsmall (hn.closed_subspace hy)
    (hh.subspace Y).t1 (hf.subspace Y) D ?_ (Y.closed_in hc) (hdisc.subspace hs) hi)
  exact (mem_powersetIn Y.mem).mpr ⟨(S.part hd).mem, hs⟩

theorem F.middle {G : CTM.{u}} {E : Symmetric.Interval G}
    (h : E.Protects (powersetIn G.carrier ZFSet.omega)) : F E.middle.carrier ↔ F G.carrier :=
  F.reduces.middle h

end TopologyByExample.Forcing.Internal
