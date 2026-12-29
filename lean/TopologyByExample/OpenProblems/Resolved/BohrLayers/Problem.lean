/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Induction
public import TopologyByExample.OpenProblems.Resolved.BohrRank.Bohr
public import TopologyByExample.OpenProblems.TopologicalGroups

/-!
# Bohr homeomorphisms of bounded abelian groups

A Bohr homeomorphism matches the successive prime torsion layers
up to finite errors. Extend these matchings to homomorphisms of
the whole groups and pass to isomorphic finite-index subgroups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

open BohrRank Additive TopologicalGroups

variable {G H : Type} [CommGroup G] [CommGroup H]

theorem cover (L : AddSubgroup (Additive G)) [L.FiniteIndex] :
    ∃ F : Finset G, ⋃ g ∈ F, (fun x ↦ g * x) '' (L.toSubgroup' : Set G) = univ := by
  classical
  let π := QuotientAddGroup.mk' L
  let u := surjInv (show Surjective π from QuotientAddGroup.mk'_surjective _)
  have hu : RightInverse u π := rightInverse_surjInv _
  let s := Set.range (fun x ↦ (u x).toMul)
  have hs : s.Finite := Set.finite_range _
  refine ⟨hs.toFinset, eq_univ_of_forall fun g ↦ ?_⟩
  let x := π (ofMul g)
  refine mem_iUnion₂.mpr ⟨(u x).toMul, hs.mem_toFinset.mpr (mem_range_self x),
    (ofMul g - u x).toMul, ?_, ?_⟩
  · apply (QuotientAddGroup.eq_zero_iff (ofMul g - u x)).mp
    change π (ofMul g - u x) = 0
    rw [map_sub, hu, sub_eq_zero]
  · exact congrArg toMul (add_sub_cancel (u x) (ofMul g))

/-- View the additive isomorphism as an isomorphism of the original subgroups. -/
def mulIso {L : AddSubgroup (Additive G)} {M : AddSubgroup (Additive H)} (f : L ≃+ M) :
    L.toSubgroup' ≃* M.toSubgroup' where
  toEquiv := f.toEquiv
  map_mul' := f.map_add

/-- TBE-OP-690. Bohr homeomorphic bounded abelian groups have
isomorphic finite-index subgroups. -/
theorem op690 : DikranjanShakhmatovBohrHomeomorphicBoundedAbelianAlmostIso := by
  intro G H _ _ hG hH
  obtain ⟨m, hm, hD⟩ := hG
  obtain ⟨n, hn, hE⟩ := hH
  let : TopologicalSpace G := BohrRetract.bohr _
  let : TopologicalSpace H := BohrRetract.bohr _
  rintro _ _ ⟨e⟩
  have : NeZero m := ⟨hm.ne'⟩
  have : NeZero n := ⟨hn.ne'⟩
  let a : Additive G ≃ Additive H := toMul.trans (e.toEquiv.trans ofMul)
  have ha : BohrEmbedding.Matches a := scalar_tests hE e.continuous
  have hb : BohrEmbedding.Matches a.symm := scalar_tests hD e.symm.continuous
  obtain ⟨L, M, _, _, ⟨f⟩⟩ := almost_iso (N := m * n)
    (fun x ↦ killed_of_dvd (add_bound hD x) (dvd_mul_right _ _))
    (fun x ↦ killed_of_dvd (add_bound hE x) (dvd_mul_left _ _)) ha hb
  exact ⟨L.toSubgroup', M.toSubgroup', cover L, cover M, ⟨mulIso f⟩⟩

end TopologyByExample.OpenProblems.Resolved.BohrLayers
