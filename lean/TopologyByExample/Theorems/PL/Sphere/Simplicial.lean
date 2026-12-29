/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Sphere.Cover
public import TopologyByExample.Theorems.PL.Realization.Deletion

/-!
# A complex covered by two cones

A simplicial decomposition into two pieces intersecting in a common
base gives a double cone on realizations whenever both pieces are
cones on that base. For a vertex deletion the other cone is supplied
by the closed star.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

variable {V : Type*} [Fintype V] {K L M S : PreAbstractSimplicialComplex V}

/-- The realization of a complex covered by cones on their common subcomplex
is a double cone on that subcomplex. -/
theorem DoubleCone.of_subcomplexes (i : S ≤ L) (j : S ≤ M) (f : L ≤ K) (g : M ≤ K)
    (hcup : L ⊔ M = K) (hcap : L ⊓ M = S)
    (hc : IsCone (Set.range (incl i))) (hd : IsCone (Set.range (incl j))) :
    DoubleCone (incl i) (incl j) (incl f) (incl g) := by
  refine ⟨((continuous_incl i).isClosedEmbedding (incl_injective i)).isEmbedding,
    ((continuous_incl j).isClosedEmbedding (incl_injective j)).isEmbedding,
    hc, hd, continuous_incl f, continuous_incl g,
    incl_injective f, incl_injective g, fun x ↦ ?_, fun x y ↦ ?_⟩
  · rw [mem_range_incl, mem_range_incl]
    exact (show x.support ∈ L ⊔ M from by rw [hcup]; exact x.support_mem)
  · constructor
    · intro h
      have hxy : x.support = y.support :=
        congrArg (fun z : Realization K ↦ z.support) h
      have hx : x.support ∈ S := by
        rw [← hcap]
        exact ⟨x.support_mem, hxy.symm ▸ y.support_mem⟩
      obtain ⟨b, hb⟩ := (mem_range_incl i x).mpr hx
      exact ⟨b, hb, incl_injective g ((congrArg (incl f) hb).trans h)⟩
    · rintro ⟨b, rfl, rfl⟩
      rfl

/-- A conical vertex deletion and the closed star make a double cone on
the realized link. -/
theorem DoubleCone.of_deletion [DecidableEq V] {v : V} (hv : {v} ∈ K)
    (hc : IsCone (Set.range (incl (link_singleton_le_deletion K v)))) :
    DoubleCone (incl (link_singleton_le_deletion K v)) (incl (le_cone (link K {v}) v))
      (incl (deletion_le K v)) (incl (cone_link_le hv)) := by
  apply DoubleCone.of_subcomplexes _ _ _ _ _ _ hc (isCone_realization (link_omits_vertex K v))
  · rw [← closedStar_eq_cone_link hv, deletion_sup_closedStar]
  · rw [← closedStar_eq_cone_link hv, deletion_inf_closedStar]

end TopologyByExample.PL
