/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedDisk.Graph

/-!
# Perfect normality of the twisted disk

Membership in a closed set is determined by the position together with
countably many circle coordinates. At all other centres the prescribed
rotations force the closed set to contain the entire fibre if it meets it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample.TwistedDisk.Plan

variable {P : Plan}

private def shadow (i : Request) (x : P.Space) : ℂ × Circle :=
  (pos x, coord i x)

private theorem continuous_shadow (i : Request) : Continuous (shadow (P := P) i) :=
  continuous_pos.prodMk (continuous_coord i)

private theorem shadow_mem_of_test {K : Set P.Space} (hK : IsClosed K)
    {x : P.Space} (i : Request) (hx : pos x = P.p i) (ht : pos '' K ∈ P.tests i) :
    shadow i x ∈ shadow i '' K := by
  rw [← (hK.isCompact.image (continuous_shadow i)).isClosed.closure_eq]
  apply Metric.mem_closure_iff.mpr
  intro ε hε
  obtain ⟨_, ⟨y, hy, rfl⟩, hne, hpos, hdir⟩ := P.rich i _ ht (coord i x) ε hε
  refine ⟨shadow i y, mem_image_of_mem _ hy, ?_⟩
  rw [dist_comm, Prod.dist_eq, max_lt_iff]
  change dist (pos y) (pos x) < ε ∧ dist (coord i y) (coord i x) < ε
  rw [hx, coord_eq y i hne]
  exact ⟨hpos, hdir⟩

private theorem closed_eq {K : Set P.Space} (hK : IsClosed K) :
    K = pos ⁻¹' (pos '' K) ∩
      ⋂ i ∈ {j | P.p j ∈ pos '' K ∧ pos '' K ∉ P.tests j},
        shadow i ⁻¹' (shadow i '' K) := by
  ext x
  constructor
  · intro hx
    exact ⟨mem_image_of_mem _ hx, mem_iInter₂.mpr fun _ _ ↦ mem_image_of_mem _ hx⟩
  · rintro ⟨hpos, hcoords⟩
    change pos x ∈ pos '' K at hpos
    by_cases h : ∃ i, pos x = P.p i
    · obtain ⟨i, hi⟩ := h
      have hm : shadow i x ∈ shadow i '' K := by
        by_cases ht : pos '' K ∈ P.tests i
        · exact shadow_mem_of_test hK i hi ht
        · exact mem_iInter₂.mp hcoords i ⟨hi ▸ hpos, ht⟩
      obtain ⟨y, hy, he⟩ := hm
      have heq : y = x := ext_centre i ((congrArg Prod.fst he).trans hi) hi
        (congrArg Prod.snd he)
      exact heq ▸ hy
    · obtain ⟨y, hy, he⟩ := hpos
      have heq : x = y := ext he.symm fun i hi ↦ (h ⟨i, hi⟩).elim
      exact heq.symm ▸ hy

instance (P : Plan) : PerfectlyNormalSpace P.Space where
  closed_gdelta := by
    intro K hK
    have hp := (hK.isCompact.image continuous_pos).isClosed
    rw [closed_eq hK]
    refine (hp.isGδ.preimage continuous_pos).inter ?_
    exact IsGδ.biInter (P.covers _ hp) fun i _ ↦
      (hK.isCompact.image (continuous_shadow i)).isClosed.isGδ.preimage (continuous_shadow i)

end TopologyByExample.TwistedDisk.Plan
