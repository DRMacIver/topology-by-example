/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Table
public import TopologyByExample.Forcing.ThinSets.Dense
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Deciding terminal points on tails of ideal members

If a table reaches every fibre at a remainder point, the dense set lemma
for a P-ideal gives a countable support for landing in one neighbourhood.
The support can be cut by any finite set after it has been chosen.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Thin

open TransitiveModel ThinSets
open FarRelationRows (fst definable_fst fst_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {X I : ZFSet.{u}}
  {D p q c d f x b : ZFSet.{u}}

/-- A decision of the point `x` with new support contained in `c` avoiding `f`. -/
def Decision (S : IsPIdeal V X I) (D q c f x : ZFSet.{u}) : Prop :=
  ∃ s ∈ S.poset.P, S.poset.Le s q ∧ ZFSet.pair s x ∈ D ∧
    ∀ i ∈ fst s, i ∉ fst q → i ∈ c ∧ i ∉ f

/-- Points approximable by decisions on every tail of `c`. -/
def Limit (T : Space.{u}) (S : IsPIdeal V X I) (D q x c : ZFSet.{u}) : Prop :=
  ∀ U ∈ T.B, x ∈ U → ∀ f ∈ finSubsetsIn V X, ∃ y ∈ T.X, y ∈ U ∧ Decision S D q c f y

variable (S : IsPIdeal V X I)

theorem definable_limit (hT : T.Internal V) (hD : D ∈ V) (hq : q ∈ S.poset.P) :
    Definable2 V (Limit T S D q) := by
  have hP := S.poset.P_mem
  have hL := definable_le S.poset
  have hqV := trans hP hq
  have hB := hT.b_mem
  have hX := hT.x_mem
  have hF := finSubsetsIn_mem S.space
  unfold Limit Decision
  zfdef [hL, definable_fst] <;> exact fun _ ↦ fst_mem

theorem Limit.mono {S : IsPIdeal V X I} (h : Limit T S D q x c)
    (hd : Almost (finSubsetsIn V X) c d) : Limit T S D q x d := by
  obtain ⟨g, hg, hcd⟩ := hd
  intro U hU hxU f hf
  obtain ⟨y, hy, hyU, s, hs, hsq, hsy, ha⟩ := h U hU hxU _ (union_mem_finSubsetsIn S.space hf hg)
  refine ⟨y, hy, hyU, s, hs, hsq, hsy, fun i hi hn ↦ ?_⟩
  obtain ⟨hic, hin⟩ := ha i hi hn
  exact ⟨hcd i hic fun h ↦ hin (ZFSet.mem_union.mpr (.inr h)),
    fun h ↦ hin (ZFSet.mem_union.mpr (.inl h))⟩

theorem exists_tail (hT : T.Good V) (hp : p ∈ T.R) (hD : D ∈ V) (hq : q ∈ S.poset.P)
    (hl : ∀ s ∈ S.poset.P, T.Reaches S.poset p D s) (hb : b ∈ T.B) (hpb : p ∈ b) :
    ∃ c ∈ I, ∀ f ∈ finSubsetsIn V X, ∃ x ∈ T.X, x ∈ b ∧ Decision S D q c f x := by
  have hP := S.poset.P_mem
  have hbV := trans hT.b_mem hb
  have hX := hT.x_mem
  let E := ZFSet.sep (fun s ↦ ∃ x ∈ T.X, x ∈ b ∧ ZFSet.pair s x ∈ D) S.poset.P
  have hE : E ∈ V := sep_mem_of_definable (by zfdef) hP
  obtain ⟨a, ha, hs⟩ := hT.small p hp b hb hpb
  have hd : S.poset.IsDense E := by
    intro r hr
    obtain ⟨s, hsp, hsr, x, hx, hax, hsx⟩ := hl r hr r hr (.refl hr) a ha
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hsp, x, hx, hs _ hx hax, hsx⟩, hsr⟩
  obtain ⟨c, hc, hd⟩ := S.exists_catch hq hE hd
  refine ⟨c, hc, fun f hf ↦ ?_⟩
  obtain ⟨s, hs, hsq, ha⟩ := hd f hf
  obtain ⟨hs, x, hx, hxb, hsx⟩ := ZFSet.mem_sep.mp hs
  exact ⟨x, hx, hxb, s, hs, hsq, hsx, ha⟩

end TopologyByExample.Forcing.Tracked.Thin
