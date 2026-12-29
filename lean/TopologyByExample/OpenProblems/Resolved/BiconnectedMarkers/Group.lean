/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers.Step

/-!
# A biconnected group meeting all feasible tests

Schedule all cuts, markers and feasible tests in continuum many
stages. At each coordinate the trace on the parabola stays in the
original seed. The sign requests separate the markers and exclude
any additional limit point.

The construction adapts code written by Codex under the direction of
Deklan Webster in `TopologyByExample.Spaces.BiconnectedGroups.Example`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers

open TopologicalSpace
open Cardinal hiding univ


open BiconnectedGroups

/-- Every feasible task has a witness in the group. -/
def Realizes (G : GroupSpace) := ∀ b, Feasible b → ∃ x : G, Meets b x.val

private theorem cover_seed (d : ℕ → Row) :
    ∃ u : I → Row, ∀ x ∈ Submodule.span ℚ (range d), x ∈ range u := by
  obtain ⟨a⟩ := exists_stage
  let H := prior d a (fun _ _ ↦ 0)
  have hc : #H ≤ #I := (prior_small d a _).le.trans_eq cardinal_coordinate.symm
  obtain ⟨e⟩ := hc
  refine ⟨fun i ↦ (invFun e i).val,fun x hx ↦ ?_⟩
  let y : H := ⟨x,Submodule.span_mono (s := range d) subset_union_left hx⟩
  exact ⟨e y,congrArg Subtype.val (leftInverse_invFun e.injective y)⟩

theorem group_exists (k : ℝ → ℕ) :
    ∃ G : GroupSpace, BiconnectedSpace G ∧ Realizes G ∧
      ∃ (u : I → Row) (s : ℝ ↪ Stage) (v : ℝ → G),
        Injective v ∧ IsClosed (range v) ∧ DiscreteTopology (range v) ∧
          ∀ r, Marks u k r (s r) (v r).val := by
  obtain ⟨d,m,hd,ht,hw⟩ := parabola_seed_exists
  have h : Supply parabola d := ⟨parabola_free,parabola_cut d m hd hw⟩
  obtain ⟨u,hu⟩ := cover_seed d
  have hc : #Kind ≤ #Stage := by
    rw [Kind,mk_sum,lift_id,lift_id,mk_sum,lift_id,lift_id,mk_real,
      BernsteinRecursion.cardinal_index]
    exact (add_le_add (Cut.cardinal_bound hd)
      ((add_le_add le_rfl task_card).trans_eq continuum_add_self)).trans_eq continuum_add_self
  obtain ⟨e⟩ := hc
  obtain ⟨p,hp⟩ := stages h hd u k (invFun e)
  let G := generated d p univ
  have hpG (a) : p a ∈ G := Submodule.subset_span (Or.inr ⟨a,mem_univ _,rfl⟩)
  have hseed : range d ⊆ (G : Set Row) :=
    fun _ hx ↦ Submodule.subset_span (Or.inl hx)
  have hpre : IsPreconnected (G : Set Row) := by
    apply preconnected_of_cuts ((show Dense (range d) from hd).mono hseed)
    intro C
    let a := e (Sum.inl C)
    rcases (hp a).cut C (leftInverse_invFun e.injective _) with ⟨z,hz,hl,hr⟩ | ⟨hl,hr⟩
    · exact ⟨z,monotone_generated (subset_univ _) hz,hl,hr⟩
    exact ⟨p a,hpG a,hl,hr⟩
  have htr : Trace parabola d G := by
    intro i
    obtain ⟨P,hP⟩ := ht i
    refine ⟨P,fun x hx hx' ↦ ?_⟩
    by_cases hs : x ∈ Submodule.span ℚ (range d)
    · exact hP x hs hx'
    obtain ⟨a,q,hq,y,hy,rfl⟩ := last_generator hx hs
    exact ((hp a).fresh i _ hy q hq hx').elim
  have hr : Rich parabola G := by
    intro a
    obtain ⟨b,hb⟩ := after a
    have hs := prior_small d b (fun c _ ↦ p c)
    rw [prior_generated] at hs
    refine ⟨generated d p (Iio b),hs,fun x hx hx' ↦ ?_⟩
    have hn : x ∉ Submodule.span ℚ (range d) :=
      fun he ↦ hx' (Submodule.span_mono subset_union_left he)
    obtain ⟨c,q,hq,y,hy,rfl⟩ := last_generator hx hn
    refine ⟨c,?_,(hp c).signs y hy q hq⟩
    by_contra! hca
    have hcb := hca.trans_lt hb
    apply hx'
    exact Submodule.add_mem _ (Submodule.smul_mem _ _
      (Submodule.subset_span (Or.inr ⟨c,hcb,rfl⟩)))
      (monotone_generated (Iio_subset_Iio hcb.le) hy)
  refine ⟨G,biconnected_of_trace continuous_parabola plane_separates htr hr hpre,?_,?_⟩
  · intro b hb
    let a := e (Sum.inr (Sum.inr b))
    exact ⟨⟨p a,hpG a⟩,(hp a).task b (leftInverse_invFun e.injective _) hb⟩
  let s : ℝ ↪ Stage := ⟨fun r ↦ e (Sum.inr (Sum.inl r)),
    fun _ _ he ↦ Sum.inl.inj (Sum.inr.inj (e.injective he))⟩
  let v (r) : G := ⟨p (s r),hpG _⟩
  have hmark (r) : Marks u k r (s r) (v r).val :=
    (hp (s r)).mark r (leftInverse_invFun e.injective _)
  have hd' : Injective v ∧ IsClosed (range v) ∧ DiscreteTopology (range v) := by
    refine marker_closed_discrete G s v u ?_ ?_ ?_
    · intro r i hi
      obtain ⟨t,-,he⟩ := hmark r i hi
      rw [he]
      exact above_high u i t
    · intro r
      simpa only [v,one_smul,add_zero] using
        (hp (s r)).signs 0 (Submodule.zero_mem _) 1 one_ne_zero
    intro x
    by_cases hs : x.val ∈ Submodule.span ℚ (range d)
    · exact Or.inl (hu _ hs)
    obtain ⟨a,q,hq,y,hy,he⟩ := last_generator (show x.val ∈ G from x.property) hs
    rw [he]
    exact Or.inr ⟨a,(hp a).signs y hy q hq⟩
  exact ⟨u,s,v,hd'.1,hd'.2.1,hd'.2.2,hmark⟩

end TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers
