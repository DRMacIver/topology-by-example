/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Preservation
public import TopologyByExample.Forcing.Cichon.Preparation.Roots
public import TopologyByExample.Forcing.Cichon.Preparation.Support

/-!
# Strongly unbounded initial families

On the window of the initial coordinates, each slalom and each name for a
Cantor real involves only countably many coordinates. All omitted coordinates
escape. The projection theorem then preserves the required unboundedness in
the whole iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal

namespace TopologyByExample.Forcing.Preparation.Engine.Roots

variable {I L ι : Type u} [Zero L] {κ : Cardinal.{u}}

section

variable {d : Layout I} {E : Engine d L} (a : E.Roots ι)
variable (hc : BooleanCCC (E.Val a.window)) (hu : ℵ₀ < κ)

private theorem omit_support {s : Set I} (hs : s ⊆ a.window) {j : ι}
    (hj : a.pos j ∉ s) : s ⊆ a.without j :=
  fun _ hi => ⟨hs hi, fun he => hj (he ▸ hi)⟩

include hc hu

theorem strong_loc : Pattern.loc.Strong κ a.names := by
  intro y
  obtain ⟨m, hm⟩ := y.property
  obtain ⟨s, hcount, hs, hsub⟩ := E.sparse_narrow a.window hc y.val hm
  refine lt_of_le_of_lt (mk_le_mk_of_subset ?_) ((hcount.preimage a.inj).le_aleph0.trans_lt hu)
  intro j hj
  by_contra hn
  obtain ⟨ψ, hψ, he⟩ := hsub (a.without j) (a.without_le j) (a.omit_support hs hn)
  apply hj
  change tailValue (caught (a.names j) y.val) = ⊥
  rw [← he]
  exact (a.cohen j).escape_narrow (a.without_le j) (a.missing j) (a.mem j) ψ hψ

theorem strong_cn : Pattern.cn.Strong κ a.names := by
  intro y
  obtain ⟨s, hcount, hs, hsub⟩ := E.support_within a.window hc y
  refine lt_of_le_of_lt (mk_le_mk_of_subset ?_) ((hcount.preimage a.inj).le_aleph0.trans_lt hu)
  intro j hj
  by_contra hn
  obtain ⟨z, hz⟩ := hsub (a.without j) (a.without_le j) (a.omit_support hs hn)
  apply hj
  change escape 1 (a.names j) y
  rw [← hz]
  exact (a.cohen j).escape_null (a.without_le j) (a.missing j) (a.mem j) z

end

variable {A R : Type u} [LinearOrder A] [WellFoundedLT A] [LinearOrder R]
variable {D : Schedule I A R} {E : Engine D.layout L}
variable (a : E.Roots κ.ord.ToType) (hc : BooleanCCC (E.Val a.window))

include a hc

theorem escape_loc (hκ : κ.IsRegular) (hu : ℵ₀ < κ)
    (hp : ∀ i, (E.atStep i).Preserves κ false) :
    Thinning.Escape (escape 0) κ (Set.univ : Set (RealName (E.Val ⊤))) :=
  Pattern.escape_loc hκ (preserve hκ hu hp _ (a.strong_loc hc hu) le_top)

theorem escape_cn (hκ : κ.IsRegular) (hu : ℵ₀ < κ)
    (hp : ∀ i, (E.atStep i).Preserves κ true) :
    Thinning.Escape (escape 1) κ (Set.univ : Set (RealName (E.Val ⊤))) :=
  Pattern.escape_cn hκ (preserve hκ hu hp _ (a.strong_cn hc hu) le_top)

end TopologyByExample.Forcing.Preparation.Engine.Roots
