/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ThinSets.Proper
public import TopologyByExample.Forcing.NoNewReals.Total

/-!
# The P-ideal order on an arbitrary set

Single-model fusion gives total properness without a rank bound on the
points. A promise may forbid adding a given point if it has not already
been included. Hence every ground-model set outside the ideal can be kept
out of the generic union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace ThinSets

open TransitiveModel PPointLimit
open FarRelationRows (fst fst_pair snd_pair)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X I A p : ZFSet.{u}}

local notation "𝒯" => finSubsetsIn V X

/-- A subset meeting each member of the ideal in finitely many points. -/
@[expose] def Orthogonal (V : Set ZFSet.{u}) [TransitiveModel V] (X I B : ZFSet.{u}) : Prop :=
  B ⊆ X ∧ ∀ a ∈ I, a ∩ B ∈ finSubsetsIn V X

/-- A countable family of orthogonal sets covering the domain. -/
@[expose] def CountablyCovered (V : Set ZFSet.{u}) [TransitiveModel V] (X I : ZFSet.{u}) : Prop :=
  ∃ C ∈ V, IsCountableIn V C ∧ (∀ B ∈ C, Orthogonal V X I B) ∧ ∀ x ∈ X, ∃ B ∈ C, x ∈ B

namespace IsPIdeal

variable (S : IsPIdeal V X I)

include S

/-- Total properness of the P-ideal order on any domain. -/
theorem totallyProper : RowHitting.TotallyProper V S.poset := by
  intro θ hθ hr h1 _ K hK _ hl p hp hpK
  have H : Model V θ K := ⟨hθ, hr, h1, hK⟩
  obtain ⟨a, ha, P, hPK, hP0, hle, hd, hs, hk⟩ :=
    S.fusion H hl hp hpK hK.1 (fun _ h ↦ h) hK.2.1
  obtain ⟨q, -, hq⟩ := S.exists_limit ha hK.1 hK.2.1
  have hb (n) : S.poset.Le q (P n) := by
    have hy := S.promises_subset H (hPK n).1 (hPK n).2
    refine hq _ (hPK n).1 (hs n) hy fun z hz ↦ hk z (hy hz) ⟨n, fun m hnm ↦ ?_⟩
    exact (mem_conds (hPK m).1).2.2 _ ((S.le_iff.mp (hle n m hnm)).2.2.2 hz)
  refine ⟨q, hP0 ▸ hb 0, fun D hD _ h ↦ ?_⟩
  obtain ⟨n, hn⟩ := hd D hD h
  exact ⟨_, hn, (hPK n).2, hb n⟩

/-- It is dense to permanently exclude some point of any given set outside the ideal. -/
theorem exclude (hp : p ∈ conds V X I) (hA : A ∈ V) (hs : A ⊆ X) (hn : A ∉ I) :
    ∃ q, S.poset.Le q p ∧ ∃ x ∈ A, ∀ r ∈ S.poset.P, S.poset.Le r q → x ∉ fst r := by
  obtain ⟨x, hx, hx'⟩ : ∃ x ∈ A, x ∉ fst p := by
    by_contra! h
    exact hn (S.mono hA (fun _ ↦ h _) (mem_conds hp).1)
  let H := ZFSet.sep (fun b ↦ x ∉ b) I
  have hv := trans hA hx
  have hH : H ∈ V := sep_mem_of_definable (by zfdef) S.mem
  have hc : Cofinal I 𝒯 H := by
    intro b hb
    have he := S.mono (sdiff_mem (trans S.mem hb) (singleton_mem hv))
      (fun _ hy ↦ (ZFSet.mem_sdiff.mp hy).1) hb
    refine ⟨_, ZFSet.mem_sep.mpr ⟨he, fun h ↦ (ZFSet.mem_sdiff.mp h).2
      (ZFSet.mem_singleton.mpr rfl)⟩, _, singleton_mem_finSubsetsIn S.space (hs hx), ?_⟩
    exact fun _ hy hn ↦ ZFSet.mem_sdiff.mpr ⟨hy, hn⟩
  obtain ⟨q, hq, hz⟩ := S.add_promise hp hH ZFSet.sep_subset hc
  refine ⟨q, hq, x, hx, fun r hr hle hxr ↦ ?_⟩
  have hk := (mem_conds (X := X) (V := V) (I := I) hr).2.2 _ ((S.le_iff.mp hle).2.2.2 hz)
  rw [Keeps, fst_pair, snd_pair] at hk
  obtain ⟨e, he, -, hfit, -⟩ := hk _ S.empty
  exact (ZFSet.mem_sep.mp he).2 (hfit x hxr hx')

end IsPIdeal

end ThinSets

end TopologyByExample.Forcing
