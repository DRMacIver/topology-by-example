/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Split
public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Local

/-!
# Reflection of finite quotients between successive layers

When the target step is finite modulo its successor, the forward
and backward local restrictions together force a finite-index
subgroup of the source complement to vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

open BohrRank BohrEmbedding

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {N : ℕ} [NeZero N] {p i : ℕ}
    {C : AddSubgroup D} {B : AddSubgroup E} {e : D ≃ E}

theorem finite_complement (hD : ∀ x : D, N • x = 0) (hE : ∀ x : E, N • x = 0)
    (hf : Matches e) (hg : Matches e.symm)
    (hc : Split (layer D p i) (layer D p (i + 1)) C)
    (hb : Split (layer E p i) (layer E p (i + 1)) B) [Finite B] : Finite C := by
  let L := layer E p i
  let r : L →+ B := (AddMonoidHom.fst _ _).comp hb.parts.toAddMonoidHom
  obtain ⟨P, _, hp⟩ := preserve_layer hE hD hg p (i + 1) (e 0)
  obtain ⟨M, _, hm⟩ := preserve_layer hD hE hf p i 0
  obtain ⟨Q, _, hq⟩ := BohrLocal.pullback hD (centered hf 0) (by simp)
    (r.ker ⊓ P.addSubgroupOf L)
  have he : (M ⊓ Q).addSubgroupOf C = ⊥ := by
    apply eq_bot_iff.mpr
    intro x hx
    let y : L := ⟨_, hm x.val hx.1 (hc.le x.property)⟩
    have hy : y ∈ r.ker ⊓ P.addSubgroupOf L := hq x.val hx.2 y.property
    have hr : (hb.parts y).1 = 0 := hy.1
    have hs := hb.sum y
    rw [hr, AddSubgroup.coe_zero, zero_add] at hs
    have hy' : y.val ∈ layer E p (i + 1) := hs ▸ (hb.parts y).2.property
    have hd := hp y.val hy.2 hy'
    have hx' : x.val ∈ layer D p (i + 1) := by simpa [y] using hd
    exact Subtype.ext (hc.dis x.val x.property hx')
  exact AddSubgroup.finiteIndex_bot_iff.mp (he ▸
    (inferInstance : ((M ⊓ Q).addSubgroupOf C).FiniteIndex))

end TopologyByExample.OpenProblems.Resolved.BohrLayers
