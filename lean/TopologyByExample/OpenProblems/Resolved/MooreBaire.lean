/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.Spaces.MooreBaire.Base
import TopologyByExample.Spaces.MooreBaire.Baire

/-!
# Reed's question on dense embeddings into Baire Moore spaces

The negative answer is due to D. L. Fearnley, Proc. Amer. Math. Soc.
127 (1999), 3095–3100, DOI 10.1090/S0002-9939-99-04876-5. The proof
here uses a tree of countable copies and directly applies the Baire
property to traces of neighbourhoods in a proposed extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologyByExample.MooreBaire

namespace TopologyByExample.OpenProblems.Solutions.MooreBaire

private theorem dev_iff {X : Type} [TopologicalSpace X] [RegularSpace X] [T1Space X] :
    IsMooreSpace X ↔ Develop.Developable X := by
  constructor
  · rintro ⟨_, _, G, ho, hs⟩
    choose V hv hx using fun n x ↦ mem_sUnion.mp ((ho n).2.symm ▸ mem_univ x)
    refine ⟨V, fun n x ↦ ⟨(ho n).1 _ (hv n x), hx n x⟩, ?_⟩
    intro x U hu
    obtain ⟨O, hO, hopen, h⟩ := mem_nhds_iff.mp hu
    obtain ⟨n, hn⟩ := hs x O hopen h
    exact ⟨n, fun y hy z hz ↦ hO (hn ⟨V n y, ⟨hv n y, hy⟩, hz⟩)⟩
  rintro ⟨V, ho, hs⟩
  refine ⟨inferInstance, inferInstance, fun n ↦ range (V n), fun n ↦ ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact (ho n x).1
  · exact eq_univ_of_forall fun x ↦ ⟨V n x, mem_range_self _, (ho n x).2⟩
  intro x U hu hx
  obtain ⟨n, hn⟩ := hs x U (hu.mem_nhds hx)
  refine ⟨n, ?_⟩
  rintro y ⟨W, ⟨⟨a, rfl⟩, ha⟩, hy⟩
  exact hn a ha hy

/-- TBE-OP-3678. -/
theorem refuted : ¬ Opit1SetTheoretic.ReedMooreDenseInBaireMooreIffSigmaDiscretePiBase := by
  intro h
  obtain ⟨Y, _, e, hm, hb, he, hd⟩ :=
    (h Space (dev_iff.mpr inferInstance)).mpr
      ⟨fun k ↦ family k, fun _ ↦ Subtype.val, fun n ↦ ⟨family_discrete n, family_open n⟩, pi_base⟩
  have : RegularSpace Y := hm.1
  have : T1Space Y := hm.2.1
  have : Develop.Developable Y := dev_iff.mp hm
  exact not_dense he hd

end TopologyByExample.OpenProblems.Solutions.MooreBaire
