/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinSupports

/-!
# Compatible endpoint labels near the diagonal

Within a single old patch the isolated twin codes form a relatively
discrete set. Their isolating cylinders allow each new vertex in a
neighbourhood to have a uniquely determined label at either end.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Filter Topology PiNat TwinPatches Space

variable (G : Graph)

/-- A code lies in a cylinder around an old anchor in the patch
which excludes all anchor codes of the other label there. -/
def allowed (x : G.base.Space) (a : G.base.extra) (i : Bool) : Prop :=
  ∃ b : G.base.extra, G.anchor b i ∈ G.base.cut x 0 ∧
    ∃ n, a.val ∈ cylinder b.val n ∧
      ∀ c j, G.anchor c j ∈ G.base.cut x 0 → c.val ∈ cylinder b.val n → j = i

theorem unique_label {x : G.base.Space} {a : G.base.extra} {i j : Bool}
    (hi : G.allowed x a i) (hj : G.allowed x a j) : i = j := by
  obtain ⟨b, hb, n, he, hn⟩ := hi
  obtain ⟨c, hc, m, hf, hm⟩ := hj
  rcases le_total m n with h | h
  · exact hm b i hb (fun k hk ↦ (he k (hk.trans_le h)).symm.trans (hf k hk))
  exact (hn c j hc (fun k hk ↦ (hf k (hk.trans_le h)).symm.trans (he k hk))).symm

theorem choose_label {x : G.base.Space} {b : G.base.extra} {i : Bool}
    (hb : G.anchor b i ∈ G.base.cut x 0) :
    ∃ n, ∀ a : G.base.extra, a.val ∈ cylinder b.val n → G.allowed x a i := by
  have hy : (b.val, i) ∈ G.base.system.patch x.val.val :=
    (G.base.system.point.injective.mem_set_image).mp hb.1
  obtain ⟨n, hn⟩ := G.base.system.agree _ _ hy
  refine ⟨n, fun a ha ↦ ⟨b, hb, n, ha, fun c j hc he ↦ ?_⟩⟩
  have hz : (c.val, j) ∈ G.base.system.patch (b.val, i) :=
    (hn (c.val, j) he).mp ((G.base.system.point.injective.mem_set_image).mp hc.1)
  rw [G.base.free _ b.property i] at hz
  exact congrArg Prod.snd (mem_singleton_iff.mp hz)

theorem label_nhds (x : G.base.Space) :
    ∃ W ∈ 𝓝 (old (G := G) x), ∀ z ∈ W, ∀ a i n, z ∈ G.tail a i n → G.allowed x a i := by
  let U := G.base.cut x 0
  have ho : IsOpen (G.restrict U (G.allowed x)) :=
    G.restrict_open (G.base.cut_clopen x 0).2 fun _ _ h ↦ G.choose_label h
  refine ⟨_, ho.mem_nhds (G.base.cut_mem x 0), fun z hz a i n ht ↦ ?_⟩
  refine G.restrict_tail ?_ hz ht
  intro b j hb
  obtain ⟨k, hk⟩ := G.choose_label hb
  exact hk b (self_mem_cylinder _ _)

end TopologyByExample.IncidentTwins.Graph
