/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.GraphSeparation
public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.RaysSeparation
public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.RaysCountable
public import Mathlib.Topology.Instances.CantorSet
import TopologyByExample.Theorems.Separation

/-!
# Connected ccc completely normal Corson compacta

Use constant labels on the one-point compactification and Cantor labels on
the graph compactification. In both cases the open space is perfectly normal,
so attaching the intervals gives a completely normal continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace OnePoint

namespace TopologyByExample.GruenhageKoszmider

open Space

variable {A : Type} {G : System A}

/-- The discrete part is closed and the countably many levels are perfectly normal. -/
theorem perfectlyNormal (hL : ∀ n, HereditarilyLindelofSpace (G.L n).Pt) :
    PerfectlyNormalSpace (Space G) := by
  refine ⟨fun F hf ↦ ?_⟩
  let B := fun n ↦ node n '' (node n ⁻¹' F) ∪ (range (node (G := G) n))ᶜ
  let V := (range tip ∩ Fᶜ)ᶜ
  have hv : IsOpen V := by
    refine Space.isOpen_iff.2 ⟨fun n ↦ ?_, fun a ha ↦ ⟨0, ?_⟩⟩
    · convert isOpen_univ
      apply eq_univ_of_forall
      rintro x ⟨⟨a, he⟩, -⟩
      cases he
    · rintro _ hu ⟨⟨b, rfl⟩, hb⟩
      have h := (tip_mem _ _ _).1 hu
      subst b
      exact ha ⟨mem_range_self _, hb⟩
  have hg (n : ℕ) : IsGδ (B n) := by
    have : PerfectlyNormalSpace (G.L n).Pt :=
      perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
    obtain ⟨U, hu, he⟩ := (hf.preimage (node_cont n)).isGδ.eq_iInter_nat
    unfold B
    rw [he, (node_inj n).injOn.image_iInter_eq]
    exact (IsGδ.iInter_of_isOpen fun k ↦ node_open n _ (hu k)).union
      (level_compact n).isClosed.isOpen_compl.isGδ
  have he : F = V ∩ ⋂ n, B n := by
    refine Subset.antisymm (fun x hx ↦ ⟨fun h ↦ h.2 hx, mem_iInter.2 fun n ↦ ?_⟩) ?_
    · by_cases h : x ∈ range (node (G := G) n)
      · obtain ⟨y, rfl⟩ := h
        exact Or.inl ⟨y, hx, rfl⟩
      · exact Or.inr h
    · rintro (a | ⟨n, x⟩) ⟨hv', hb⟩
      · by_contra h
        exact hv' ⟨mem_range_self _, h⟩
      · exact image_preimage_subset _ _
          ((mem_iInter.1 hb n).resolve_right fun h ↦ h (mem_range_self x))
  rw [he]
  exact hv.isGδ.inter (IsGδ.iInter hg)

/-- Real labels in the middle-thirds Cantor set. -/
def code (p : ℕ → Bool) : unitInterval :=
  ⟨(cantorSetHomeomorphNatToBool.symm p).val,
    cantorSet_subset_unitInterval (cantorSetHomeomorphNatToBool.symm p).property⟩

theorem code_cont : Continuous code := by
  exact (continuous_subtypeVal.comp cantorSetHomeomorphNatToBool.symm.continuous).subtype_mk _

theorem code_inj : Function.Injective code := by
  intro p q he
  exact cantorSetHomeomorphNatToBool.symm.injective
    (Subtype.ext (congrArg (fun x : unitInterval ↦ x.val) he))

/-- Apply the ray construction using the compact open cover by tails and level cones. -/
def rays {Y : Type} [TopologicalSpace Y] {i : Space G → Y}
    (hi : IsOpenEmbedding i) (j : Y → unitInterval) (hj : Continuous j)
    (hc : ∀ n x, {w | x ∈ (G.L n).cone w}.Countable) : Rays i (Index G) :=
  ⟨hi, j, hj, patch G, patch_open, patch_compact, patch_cover, patch_separates,
    patch_countable hc⟩

/-- The copy of the open space at height one witnesses failure of hereditary
paracompactness. -/
theorem rays_bad [Uncountable A] {Y Γ : Type} [TopologicalSpace Y] [T2Space Y] [CompactSpace Y]
    {i : Space G → Y} (D : Rays i Γ) (hj : InjOn D.j (range i)ᶜ) :
    ¬ HereditarilyParacompactSpace D.K := by
  intro h
  have he := (D.slice hj).comp D.emb.isEmbedding
  exact not_paracompact (he.toHomeomorph.paracompactSpace_iff.mpr (h.out _))

end TopologyByExample.GruenhageKoszmider

namespace TopologyByExample.OpenProblems.Resolved.CorsonAnswers

open GruenhageKoszmider CompactProfiles

/-- Connected ccc examples with either value of the first-countability flag. -/
theorem connected (h : Model) (b : Bool) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable) ∧ (FirstCountableTopology X ↔ b = true) ∧
      ¬ HereditarilyParacompactSpace X ∧ CompletelyNormalSpace X ∧
      CorsonCompactSpace X ∧ PreconnectedSpace X := by
  obtain ⟨G, hL, hc, q, p, hi, ha⟩ := exists_system h.1 h.2.1 h.2.2.1
  have := perfectlyNormal hL
  cases b
  · have := completelyNormal G
    let D := rays (G := G) isOpenEmbedding_coe (fun _ ↦ 0) continuous_const hc
    have hj : InjOn D.j (range ((↑) : Space G → OnePoint (Space G)))ᶜ := by
      rw [← compl_infty, compl_compl]
      exact (subsingleton_singleton.injOn _)
    exact ⟨D.K, inferInstance, inferInstance, inferInstance, D.ccc (ccc_open hL),
      iff_of_false (fun _ ↦ not_firstCountable G (D.slice hj).firstCountableTopology)
        (by decide), rays_bad D hj, D.completelyNormal, D.corson, D.preconnected⟩
  · let L : Labels G := ⟨q, p, hi, ha⟩
    have := L.completelyNormal hL
    have := L.firstCountable hL
    let D := rays L.old_embedding (fun z ↦ code z.val.2)
      (code_cont.comp continuous_subtypeVal.snd) hc
    have hj : InjOn D.j (range L.old)ᶜ := by
      intro x hx y hy he
      rcases L.cases_graph x with ⟨u, rfl⟩ | ⟨s, rfl⟩
      · exact (hx (mem_range_self _)).elim
      rcases L.cases_graph y with ⟨u, rfl⟩ | ⟨t, rfl⟩
      · exact (hy (mem_range_self _)).elim
      exact congrArg L.extra (code_inj he)
    exact ⟨D.K, inferInstance, inferInstance, inferInstance, D.ccc (ccc_open hL),
      iff_of_true (D.firstCountable hj) rfl, rays_bad D hj, D.completelyNormal, D.corson,
      D.preconnected⟩

/-- TBE-OP-5906. A connected ccc example which is not first countable. -/
theorem op5906 (h : Model) : CompactProfile0011001011111100010000000011 := by
  obtain ⟨X, t, hc, ht, hccc, hf, -, hn, hcor, hp⟩ := connected h false
  exact ⟨X, t, hc, ht, hccc, fun h ↦ Bool.false_ne_true (hf.mp h), hn, hcor, hp⟩

/-- TBE-OP-5909. A first-countable connected ccc example. -/
theorem op5909 (h : Model) : CompactProfile0011001111111100010000000011 := by
  obtain ⟨X, t, hc, ht, hccc, hf, hb, hn, hcor, hp⟩ := connected h true
  exact ⟨X, t, hc, ht, hccc, hf.mpr rfl, hb, hn, hcor, hp⟩

end TopologyByExample.OpenProblems.Resolved.CorsonAnswers
