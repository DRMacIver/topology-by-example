/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.CWCompactLandmarks
import TopologyByExample.Theorems.PathToArc

/-!
# A square with a closed discrete edge

Refine the topology of the closed unit square by allowing arbitrary
deletions along its bottom edge. Small rectangles with at most one
bottom point retained are path connected. The closure of each refined
neighbourhood contains an ordinary neighbourhood, which lets us apply
Brouwer's theorem and obstructs local finiteness at the bottom edge.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology
open Filter hiding mk
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.DiscreteEdge

private structure Point where
  val : I × I

open Point

private instance : TopologicalSpace Point where
  IsOpen U := ∀ x ∈ U, ∀ᶠ z : I × I in 𝓝 x.val, z.2 ≠ 0 → mk z ∈ U
  isOpen_univ _ _ := Eventually.of_forall fun _ _ ↦ trivial
  isOpen_inter _ _ hu hv x hx :=
    ((hu x hx.1).and (hv x hx.2)).mono fun _ h e ↦ ⟨h.1 e, h.2 e⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    exact (h U hu x hx).mono fun _ hf e ↦ mem_sUnion_of_mem (hf e) hu

private theorem continuous_val : Continuous val :=
  continuous_def.mpr fun _ hu _ hx ↦
    (hu.eventually_mem hx).mono fun _ h _ ↦ h

private instance : T2Space Point :=
  T2Space.of_injective_continuous (fun _ _ h ↦ congrArg mk h) continuous_val

private theorem vertical (a : I) : Continuous (fun t ↦ mk (a, t)) := by
  rw [continuous_def]
  intro U hu
  rw [isOpen_iff_mem_nhds]
  intro t ht
  have h := ((continuous_const (y := a)).prodMk continuous_id).continuousAt.tendsto
    (x := t)
  have he := h.eventually (hu (mk (a,t)) ht)
  by_cases hz : t = 0
  · subst t
    exact he.mono fun s hs ↦ by
      by_cases e : s = 0
      · exact e.symm ▸ ht
      exact hs e
  exact (he.and (isOpen_compl_singleton.eventually_mem hz)).mono fun _ hs ↦ hs.1 hs.2

private theorem horizontal {a : I} (ha : a ≠ 0) : Continuous (fun t ↦ mk (t, a)) := by
  rw [continuous_def]
  intro U hu
  rw [isOpen_iff_mem_nhds]
  intro t ht
  have h := (continuous_id.prodMk (continuous_const (y := a))).continuousAt.tendsto (x := t)
  exact (h.eventually (hu (mk (t, a)) ht)).mono fun _ hs ↦ hs ha

private theorem localPaths : LocallyPathConnectedSpace Point := by
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  apply locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr
  rintro ⟨⟨a,t⟩⟩ U hu hx
  obtain ⟨A, ha, B, hb, hs⟩ := mem_nhds_prod_iff.mp (hu _ hx)
  obtain ⟨C, ⟨hc, hac, hcp⟩, hca⟩ := (isOpen_isPathConnected_basis a).mem_iff.mp ha
  have hb' : B ∩ {s : I | s = 0 → t = 0} ∈ 𝓝 t := by
    by_cases ht : t = 0
    · exact inter_mem hb (Eventually.of_forall fun _ _ ↦ ht)
    exact inter_mem hb (mem_of_superset (isOpen_compl_singleton.mem_nhds ht)
      fun _ hs hh ↦ (hs hh).elim)
  obtain ⟨D, ⟨hd, htd, hdp⟩, hdb⟩ := (isOpen_isPathConnected_basis t).mem_iff.mp hb'
  let V := insert (mk (a,t)) {y | y.val ∈ C ×ˢ D ∧ y.val.2 ≠ 0}
  have ho : IsOpen V := by
    intro x h
    have hm : x.val ∈ C ×ˢ D := h.elim (fun e ↦ e.symm ▸ ⟨hac, htd⟩) And.left
    exact ((hc.prod hd).eventually_mem hm).mono fun _ hz hn ↦ Or.inr ⟨hz, hn⟩
  refine mem_of_superset (ho.mem_nhds (mem_insert _ _)) ?_
  rintro _ (rfl | ⟨⟨hc',hd'⟩, hn⟩)
  · exact mem_pathComponentIn_self hx
  rename_i y
  have h₁ := (hdp.joinedIn _ htd _ hd').map (vertical a).continuousOn
  have h₂ := (hcp.joinedIn _ hac _ hc').map (horizontal hn).continuousOn
  refine (h₁.mono ?_).trans (h₂.mono ?_)
  · rintro _ ⟨s, hsd, rfl⟩
    by_cases e : s = 0
    · have h0 := (hdb hsd).2 e
      exact (e.trans h0.symm).symm ▸ hx
    exact hs (show (a,s) ∈ A ×ˢ B from ⟨hca hac, (hdb hsd).1⟩) e
  · rintro _ ⟨s, hsc, rfl⟩
    exact hs (show (s,y.val.2) ∈ A ×ˢ B from ⟨hca hsc, (hdb hd').1⟩) hn

private theorem oldNhds (x : I × I) {U : Set Point} (hU : U ∈ 𝓝 (mk x)) :
    mk ⁻¹' closure U ∈ 𝓝 x := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hU
  obtain ⟨W, hw, hwo, hxw⟩ := mem_nhds_iff.mp (ho _ hx)
  refine mem_of_superset (hwo.mem_nhds hxw) ?_
  rintro ⟨a,t⟩ h
  by_cases ht : t = 0
  · subst t
    obtain ⟨u, _, hu, hlim⟩ := exists_seq_strictAnti_tendsto' (zero_lt_one : (0 : I) < 1)
    have hm := (tendsto_const_nhds (x := a)).prodMk_nhds hlim
    apply isClosed_closure.mem_of_tendsto (((vertical a).tendsto _).comp hlim)
    exact (hm.eventually (hwo.eventually_mem h)).mono fun n hn ↦
      subset_closure (hv (hw hn (hu n).1.ne'))
  exact subset_closure (hv (hw h ht))

private theorem fixed : FixedPointProperty Point := by
  refine ⟨fun f hf ↦ ?_⟩
  let g := val ∘ f ∘ mk
  have hg : Continuous g := by
    apply continuous_iff_continuousAt.mpr
    intro x
    apply tendsto_def.mpr
    intro U hu
    obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset hu
    have h := continuous_val.comp hf
    have hp : (val ∘ f) ⁻¹' K ∈ 𝓝 (mk x) := h.continuousAt.preimage_mem_nhds hk
    have ho := oldNhds x hp
    rw [(hc.preimage h).closure_eq] at ho
    exact mem_of_superset ho fun _ he ↦ hs he
  obtain ⟨x, hx⟩ := unitInterval_sq_fixedPointProperty.out g hg
  exact ⟨mk x, congrArg mk hx⟩

private theorem not_cp : ¬CountablyParacompactSpace Point := by
  intro h
  obtain ⟨u, hi, _, ht⟩ := exists_seq_strictAnti_tendsto' (zero_lt_one : (0 : I) < 1)
  let p : ℕ → Point := fun n ↦ mk (u n, 0)
  have hinj : Function.Injective p := fun _ _ e ↦ hi.injective (congrArg (fun x ↦ x.val.1) e)
  let U := fun n ↦ insert (p n) (range p)ᶜ
  have hu (n) : IsOpen (U n) := by
    intro _ _
    refine Eventually.of_forall fun z hz ↦ Or.inr ?_
    rintro ⟨m, hm⟩
    exact hz (congrArg (fun x ↦ x.val.2) hm.symm)
  have hcov : ⋃₀ range U = univ := by
    rw [sUnion_range]
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    by_cases hx : x ∈ range p
    · obtain ⟨n, rfl⟩ := hx
      exact ⟨n, mem_insert _ _⟩
    exact ⟨0, Or.inr hx⟩
  obtain ⟨V, hv, hvu, hlf, href⟩ := h.locallyFinite_refinement _ (countable_range U)
    (by rintro _ ⟨n, rfl⟩; exact hu n) hcov
  obtain ⟨W, hw, hfin⟩ := hlf (mk (0,0))
  have hm := (ht.prodMk_nhds (tendsto_const_nhds (x := (0 : I)))).eventually
    (oldNhds (0,0) hw)
  obtain ⟨N, hn⟩ := eventually_atTop.mp hm
  have hV (v : V) : ∃ i, v.val ⊆ U i := by
    obtain ⟨_, ⟨n, rfl⟩, hs⟩ := href _ v.property
    exact ⟨n, hs⟩
  choose k hk using hV
  apply Ici_infinite N
  refine (hfin.image k).subset fun n hN ↦ ?_
  obtain ⟨v, hvV, hpv⟩ := mem_sUnion.mp (show p n ∈ ⋃₀ V by rw [hvu]; trivial)
  refine ⟨⟨v, hvV⟩, mem_closure_iff.mp (hn n hN) _ (hv _ hvV) hpv, ?_⟩
  exact (hinj ((hk ⟨v, hvV⟩ hpv).resolve_right fun h' ↦ h' (mem_range_self n))).symm

/-- TBE-OP-11236 has an affirmative answer, with arcs understood as embeddings. -/
public theorem op11236 : FrontierMined.Curated100Frontier11236 := by
  have := localPaths
  have : LocallyInjectivelyPathConnectedSpace Point :=
    locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  exact ⟨Point, inferInstance, fixed, inferInstance, not_cp⟩

end TopologyByExample.OpenProblems.Resolved.DiscreteEdge
