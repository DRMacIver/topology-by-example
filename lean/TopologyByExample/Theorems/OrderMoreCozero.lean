/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.TychonoffCorkscrew
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint

/-!
# Obstructions to basic disconnectedness from isolated points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open _root_.OnePoint

/-- A convergent sequence of distinct isolated points in a T₁ space
prevents basic disconnectedness. -/
theorem not_basic_of_isolated {X : Type*} [TopologicalSpace X] [T1Space X]
    {f : ℕ → X} {x : X} (hf : Function.Injective f) (ho : ∀ n, IsOpen {f n})
    (ht : Tendsto f atTop (𝓝 x)) : ¬ BasicallyDisconnectedSpace X := by
  classical
  intro h
  let A := range (fun n ↦ f (2*n))
  have ha : IsCozero A := by
    have hh (n) : IsCozero {f n} := by
      have hc : IsClopen {f n} := ⟨isClosed_singleton,ho n⟩
      refine ⟨({f n} : Set X).indicator (fun _ ↦ 1), hc.continuous_indicator continuous_const, ?_⟩
      ext y
      by_cases hy : y = f n <;> simp [hy]
    have he : A = ⋃₀ range (fun n ↦ ({f (2*n)} : Set X)) := by ext; simp [A]
    rw [he]
    exact isCozero_sUnion (countable_range _) (by rintro _ ⟨n,rfl⟩; exact hh _)
  have ht' : Tendsto (fun n : ℕ ↦ 2*n) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ by simp only [id_eq]; omega) tendsto_id
  have hx : x ∈ closure A := isClosed_closure.mem_of_tendsto (ht.comp ht')
    (Eventually.of_forall fun n ↦ subset_closure (mem_range_self n))
  obtain ⟨n, hn⟩ := eventually_atTop.mp (ht.eventually ((h.out A ha).mem_nhds hx))
  obtain ⟨z,he,m,hm⟩ := mem_closure_iff.mp (hn (2*n+1) (by omega)) _ (ho (2*n+1)) rfl
  have heq : 2*m = 2*n+1 := hf (hm.trans he)
  omega

private theorem not_basic_of_omega {X : Type*} [TopologicalSpace X] [T1Space X]
    {e : OmegaOne → X} (he : IsOpenEmbedding e) : ¬ BasicallyDisconnectedSpace X := by
  let g := Infinite.natEmbedding OmegaOne
  let f := Order.succ ∘ g
  obtain ⟨a,φ,hφ,ht⟩ := SeqCompactSpace.tendsto_subseq f
  have hi : Function.Injective f := Order.succ_strictMono.injective.comp g.injective
  refine not_basic_of_isolated (he.injective.comp (hi.comp hφ.injective)) ?_
    ((he.continuous.tendsto a).comp ht)
  intro n
  simpa only [image_singleton,Function.comp_apply,f] using he.isOpenMap _
    (OmegaOnePlusOneDoubledEndpoint.isOpen_singleton_succ (g (φ n)))

/-- A countable convergent sequence of isolated successor ordinals survives
the doubling of the endpoint. -/
theorem OmegaOnePlusOneDoubledEndpoint.not_basic :
    ¬ BasicallyDisconnectedSpace OmegaOnePlusOneDoubledEndpoint := by
  have := t1Space
  exact not_basic_of_omega isOpenEmbedding_embed

/-- A copy of the ordinal space is open in a plank of the corkscrew. -/
theorem TychonoffCorkscrew.not_basic : ¬ BasicallyDisconnectedSpace Space :=
  not_basic_of_omega openEmbedding_ordinals

/-- The finite ordinals converge to any point above all of them. -/
theorem CofiniteLeftRayOmegaOne.not_basic :
    ¬ BasicallyDisconnectedSpace CofiniteLeftRayOmegaOne := by
  obtain ⟨b,hb⟩ := exists_forall_nat_lt
  refine not_basic_of_isolated (x := b) nat_strictMono.injective isOpen_singleton_nat ?_
  intro U hu
  obtain ⟨F,hF,-,h⟩ := mem_nhds_iff.mp hu
  obtain ⟨n,hn⟩ := (hF.preimage nat_strictMono.injective.injOn).bddAbove
  change ∀ᶠ i in atTop, nat i ∈ U
  filter_upwards [eventually_gt_atTop n] with i hi
  exact h ⟨(hb i).le,fun h' ↦ hi.not_ge (hn h')⟩

/-- At infinity every sequence of distinct isolated points converges. -/
theorem OpcArensFort.not_basic : ¬ BasicallyDisconnectedSpace (OnePoint ArensFort) := by
  let f (n : ℕ) := ArensFort.equivProd.symm (1,n)
  have hi : Function.Injective f := fun _ _ he ↦
    congrArg Prod.snd (ArensFort.equivProd.symm.injective he)
  refine not_basic_of_isolated (x := ∞) (OnePoint.coe_injective.comp hi) ?_ ?_
  · intro n
    have hn : f n ≠ ArensFort.basePoint := fun he ↦ one_ne_zero
      (congrArg Prod.fst (ArensFort.equivProd.symm.injective he))
    simpa only [image_singleton,Function.comp_apply] using isOpenEmbedding_coe.isOpenMap _
      (ArensFort.isOpen_singleton_of_ne hn)
  · refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    have hf := ArensFort.finite_of_isCompact ((isOpen_iff_of_mem hu).mp ho).2
    obtain ⟨n,hn⟩ := (hf.preimage hi.injOn).bddAbove
    filter_upwards [eventually_gt_atTop n] with i hi'
    exact not_not.mp fun h ↦ hi'.not_ge (hn h)

end TopologyByExample
