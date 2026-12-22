/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Graph

/-!
# Complete normality after adjoining the Cantor remainder

At the added points, the closure of a union of tip neighbourhoods can only meet
the closure of the corresponding tips. This lets the old separation argument
handle all the tips. What remains lies in a countable union of hereditarily
Lindelöf spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology OnePoint TopologicalSpace

namespace TopologyByExample.GruenhageKoszmider.Labels

open Space MrowkaQSetConstruction

variable {A : Type} [Nonempty A] {G : System A} (D : Labels G)

private theorem finite_outside {U : Set (OnePoint (Space G))} (hu : IsOpen U) (hi : ∞ ∈ U) :
    {a : A | ↑(tip a : Space G) ∉ U}.Finite := by
  let V := fun a ↦ tail G a 0 ∪ (range tip)ᶜ
  have hc : IsCompact ((↑) ⁻¹' U : Set (Space G))ᶜ := (isOpen_iff_of_mem hi).1 hu |>.2
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover V
    (fun a ↦ (tail_open a 0).union tips_closed.isOpen_compl) (by
      rintro (a | ⟨n, x⟩) _
      · exact mem_iUnion.2 ⟨a, Or.inl rfl⟩
      · refine mem_iUnion.2 ⟨Classical.arbitrary A, Or.inr ?_⟩
        rintro ⟨a, h⟩
        cases h)
  refine t.finite_toSet.subset fun a ha ↦ ?_
  obtain ⟨b, hb, h⟩ := mem_iUnion₂.1 (ht (show tip a ∈ ((↑) ⁻¹' U : Set (Space G))ᶜ from ha))
  have he := (tip_mem _ _ _).1 (h.resolve_right (fun hn ↦ hn (mem_range_self a)))
  exact he.symm ▸ hb

/-- At a point above infinity, a union of whole tails can only accumulate if the
corresponding tips themselves accumulate there. -/
theorem closure_tails (H : Set D.graph) (p : ℕ → Bool)
    (hp : D.extra p ∈ closure (D.old '' (⋃ a ∈ {a | D.old (tip a) ∈ H}, tail G a 0))) :
    D.extra p ∈ closure H := by
  refine mem_closure_iff.2 fun U hu hpu ↦ ?_
  obtain ⟨W, hw, he⟩ := isOpen_induced_iff.1 hu
  rw [← he] at hpu
  obtain ⟨B, C, hb, hc, hi, hpc, hs⟩ := isOpen_prod_iff.1 hw ∞ p hpu
  obtain ⟨k, hk⟩ := exists_cyl_branchPrefix_subset hc hpc
  obtain ⟨l, hl⟩ := D.agree k
  let T := {a : A | ↑(tip a : Space G) ∉ B}
  let K := (⋃ a ∈ T, tail G a 0) ∪ ⋃ n < l, range (node (G := G) n)
  have hK : IsCompact K :=
    ((finite_outside hb hi).isCompact_biUnion fun a _ ↦ tail_compact a 0).union
      ((finite_lt_nat l).isCompact_biUnion fun n _ ↦ level_compact n)
  let R := (D.old '' K)ᶜ ∩ (fun z : D.graph ↦ z.val.2) ⁻¹' cyl (branchPrefix p k)
  have hR : IsOpen R := (hK.image D.old_embedding.continuous).isClosed.isOpen_compl.inter
    ((isOpen_cyl _).preimage continuous_subtypeVal.snd)
  have hpR : D.extra p ∈ R := by
    refine ⟨?_, self_mem_cyl_branchPrefix _ _⟩
    rintro ⟨x, -, hx⟩
    exact coe_ne_infty x (congrArg Prod.fst (Subtype.ext_iff.1 hx))
  obtain ⟨_, hz, x, hx, rfl⟩ := mem_closure_iff.1 hp R hR hpR
  obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.1 hx
  have hnot : x ∉ K := fun h ↦ hz.1 ⟨x, h, rfl⟩
  have haB : ↑(tip a : Space G) ∈ B := by
    by_contra h
    exact hnot (Or.inl (mem_iUnion₂.2 ⟨a, h, hxa⟩))
  refine ⟨D.old (tip a), ?_, ha⟩
  rw [← he]
  refine hs ⟨haB, hk ?_⟩
  rcases x with b | ⟨n, y⟩
  · have hba := (tip_mem _ _ _).1 hxa
    subst b
    exact hz.2
  · have hn : l ≤ n := le_of_not_gt fun h ↦
      hnot (Or.inr (mem_iUnion₂.2 ⟨n, h, mem_range_self y⟩))
    refine (mem_cyl_branchPrefix_iff (D.q a) p k).2 fun i hi' ↦ ?_
    exact (hl n hn a hxa.2.1 i hi').symm.trans
      ((mem_cyl_branchPrefix_iff (D.p n) p k).1 hz.2 i hi')

private theorem cover_tips {H J : Set D.graph} (hd : Disjoint H (closure J))
    (hd' : Disjoint (closure H) J) :
    ∃ V : ℕ → Set D.graph, (∀ n, IsOpen (V n)) ∧ (∀ n, Disjoint (closure (V n)) J) ∧
      ∀ a, D.old (tip a) ∈ H → ∃ n, D.old (tip a) ∈ V n := by
  have h₀ : Disjoint (D.old ⁻¹' H) (closure (D.old ⁻¹' J)) := by
    rw [← D.old_embedding.isOpenMap.preimage_closure_eq_closure_preimage
      D.old_embedding.continuous]
    exact hd.preimage _
  obtain ⟨V, ho, hj, ht⟩ := tip_cover h₀
  let T := ⋃ a ∈ {a | D.old (tip a) ∈ H}, tail G a 0
  have hT : IsOpen T := isOpen_biUnion fun _ _ ↦ tail_open _ _
  refine ⟨fun n ↦ D.old '' (V n ∩ T),
    fun n ↦ D.old_embedding.isOpenMap _ ((ho n).inter hT), fun n ↦ disjoint_left.2 ?_, ?_⟩
  · intro z hz hzJ
    rcases D.cases_graph z with ⟨x, rfl⟩ | ⟨p, rfl⟩
    · have hx : x ∈ closure (V n ∩ T) := by
        rw [← preimage_image_eq (V n ∩ T) D.old_embedding.injective,
          ← D.old_embedding.isOpenMap.preimage_closure_eq_closure_preimage
            D.old_embedding.continuous]
        exact hz
      exact disjoint_left.1 (hj n) (closure_mono inter_subset_left hx) hzJ
    · exact disjoint_left.1 hd' (D.closure_tails H p
        (closure_mono (image_mono inter_subset_right) hz)) hzJ
  · intro a ha
    obtain ⟨n, hn⟩ := ht a ha
    exact ⟨n, _, ⟨hn, mem_iUnion₂.2 ⟨a, ha, rfl⟩⟩, rfl⟩

private theorem cover (hL : ∀ n, HereditarilyLindelofSpace (G.L n).Pt)
    {H J : Set D.graph} (hd : Disjoint H (closure J)) (hd' : Disjoint (closure H) J) :
    ∃ U : ℕ → Set D.graph, (∀ n, IsOpen (U n)) ∧ H ⊆ ⋃ n, U n ∧
      ∀ n, Disjoint (closure (U n)) J := by
  let f := fun n ↦ D.old ∘ node n
  let R := (D.extra '' (D.extra ⁻¹' H)) ∪ ⋃ n, f n '' (f n ⁻¹' H)
  have hl : IsLindelof R :=
    ((HereditarilyLindelofSpace.isLindelof _).image D.continuous_extra).union
      (isLindelof_iUnion fun n ↦ (HereditarilyLindelofSpace.isLindelof _).image
        (D.old_embedding.continuous.comp (node_cont n)))
  have hr : R ⊆ H := union_subset (image_preimage_subset _ _)
    (iUnion_subset fun _ ↦ image_preimage_subset _ _)
  obtain ⟨V, hv, hdv, ht⟩ := D.cover_tips hd hd'
  obtain ⟨W, hw, hdw, hcov⟩ := lindelof_cover hl (hd.mono_left hr)
  refine ⟨fun n ↦ V n ∪ W n, fun n ↦ (hv n).union (hw n), ?_, fun n ↦ ?_⟩
  · intro z hz
    by_cases h : z ∈ R
    · obtain ⟨m, hm⟩ := mem_iUnion.1 (hcov h)
      exact mem_iUnion.2 ⟨m, Or.inr hm⟩
    rcases D.cases_graph z with ⟨a | ⟨n, y⟩, rfl⟩ | ⟨p, rfl⟩
    · obtain ⟨m, hm⟩ := ht a hz
      exact mem_iUnion.2 ⟨m, Or.inl hm⟩
    · exact (h (Or.inr (mem_iUnion.2 ⟨n, y, hz, rfl⟩))).elim
    · exact (h (Or.inl ⟨p, hz, rfl⟩)).elim
  · rw [closure_union]
    exact disjoint_union_left.2 ⟨hdv n, hdw n⟩

/-- Complete normality of the graph with Cantor remainder. -/
theorem completelyNormal (hL : ∀ n, HereditarilyLindelofSpace (G.L n).Pt) :
    CompletelyNormalSpace D.graph where
  completely_normal H J hd' hd := by
    obtain ⟨V, hv, hs, hdv⟩ := D.cover hL hd hd'
    obtain ⟨W, hw, ht, hdw⟩ := D.cover hL hd'.symm hd.symm
    exact separatedNhds_iff_disjoint.1
      (separated_of_countable_open_covers hv hw hs ht hdv hdw)

end TopologyByExample.GruenhageKoszmider.Labels

namespace TopologyByExample.OpenProblems.Resolved.CorsonAnswers

open GruenhageKoszmider CompactProfiles

/-- TBE-OP-5910. A first-countable completely normal zero-dimensional ccc Corson
compactum with a nonparacompact subspace. -/
theorem op5910 (h : Model) : CompactProfile0011001111111100010010000010 := by
  obtain ⟨G, hL, hc, q, p, hi, ha⟩ := exists_system h.1 h.2.1 h.2.2.1
  let D : Labels G := ⟨q, p, hi, ha⟩
  exact ⟨D.graph, inferInstance, inferInstance, inferInstance, D.ccc hL, D.firstCountable hL,
    D.not_hereditarilyParacompact, D.completelyNormal hL, D.zeroDimensional, D.corson hc⟩

end TopologyByExample.OpenProblems.Resolved.CorsonAnswers
