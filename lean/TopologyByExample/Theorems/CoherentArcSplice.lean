/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.TinyBundle011
import all TopologyByExample.Theorems.TinyBundle011

/-!
# Joining an embedded arc to an injective path

In a coherent T₁ space an embedded arc meets a compact set in a compact
part of the arc. This permits splicing at the first point of contact even
if the path we are joining to is only injective.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [CoherentSpace X]

/-- An embedded arc can be followed by an injective path, trimming both
to avoid repetitions. -/
theorem ArcJoined.prepend_embedding [T1Space X] {x y z : X} {p : Path x y}
    (hp : IsEmbedding p) (hyz : ArcJoined y z) : ArcJoined x z := by
  by_cases he : y = z
  · exact fun _ ↦ ⟨p.cast rfl he.symm, hp.injective⟩
  obtain ⟨q, hq⟩ := hyz he
  have hk : IsCompact (p ⁻¹' range q) := by
    rw [hp.isInducing.isCompact_iff, image_preimage_eq_inter_range]
    exact CoherentSpace.isCompact_inter _ _ (isCompact_range q.continuous)
      (CoherentTotallyDisconnected.isSaturated_of_t1 _) (isCompact_range p.continuous)
      (CoherentTotallyDisconnected.isSaturated_of_t1 _)
  obtain ⟨a, ha⟩ := hk.exists_isLeast ⟨1, 0, q.source.trans p.target.symm⟩
  obtain ⟨b, hb⟩ := ha.1
  intro hxz
  by_cases ha₀ : a = 0
  · subst a
    have hb₁ : b ≠ 1 := fun h ↦ hxz (p.source.symm.trans (hb.symm.trans (h ▸ q.target)))
    exact ⟨(q.subpath b 1).cast (p.source.symm.trans hb.symm) q.target.symm,
      injective_subpath q hq hb₁⟩
  have hr := injective_subpath p hp.injective (Ne.symm ha₀)
  by_cases hb₁ : b = 1
  · subst b
    exact ⟨(p.subpath 0 a).cast p.source.symm (q.target.symm.trans hb), hr⟩
  let r := (p.subpath 0 a).cast p.source.symm rfl
  let s := (q.subpath b 1).cast hb.symm q.target.symm
  have hs : Function.Injective s := injective_subpath q hq hb₁
  refine ⟨r.trans s, injective_path_trans r s hr hs ?_⟩
  intro i j hij
  have hia : Icc.convexComb 0 a i = a :=
    le_antisymm (Icc.convexComb_le (bot_le : 0 ≤ a) i) (ha.2 ⟨Icc.convexComb b 1 j, hij.symm⟩)
  have hi : r i = p a := congrArg p hia
  exact ⟨hr (hi.trans r.target.symm), hs (hij.symm.trans (hi.trans s.source.symm))⟩

/-- A coherent locally arc-connected preconnected space is injectively
path connected. -/
theorem EmbeddedArcs.injective_of_coherent [PreconnectedSpace X]
    [LocallyArcConnectedSpace X] : InjectivelyPathConnectedSpace X := by
  have := EmbeddedArcs.local_t1 (X := X)
  refine ⟨fun x z ↦ ?_⟩
  let S := {y | ArcJoined y z}
  have step {U : Set X} (h : ArcConnectedSpace U) {a b : X} (ha : a ∈ U)
      (hb : b ∈ U) (hs : a ∈ S) : b ∈ S := by
    by_cases he : b = a
    · exact he.symm ▸ hs
    obtain ⟨p, hp⟩ := h.exists_arc ⟨b, hb⟩ ⟨a, ha⟩ (fun e ↦ he (congrArg Subtype.val e))
    exact ArcJoined.prepend_embedding (p := p.map continuous_subtypeVal)
      (IsEmbedding.subtypeVal.comp hp) hs
  have hcl : IsClopen S := by
    refine ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_), isOpen_iff_mem_nhds.mpr ?_⟩
    · intro y hy
      obtain ⟨U, ho, hu, -, hc⟩ :=
        LocallyArcConnectedSpace.exists_open y univ isOpen_univ trivial
      exact Filter.mem_of_superset (ho.mem_nhds hu) fun _ hw hs ↦ hy (step hc hw hu hs)
    · intro y hy
      obtain ⟨U, ho, hu, -, hc⟩ :=
        LocallyArcConnectedSpace.exists_open y univ isOpen_univ trivial
      exact Filter.mem_of_superset (ho.mem_nhds hu) fun _ hw ↦ step hc hu hw hy
  have hz : z ∈ S := fun h ↦ (h rfl).elim
  exact (show x ∈ S by rw [hcl.eq_univ ⟨z, hz⟩]; trivial)

end TopologyByExample
