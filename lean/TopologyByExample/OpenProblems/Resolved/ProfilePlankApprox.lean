/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfilePlankBase
import Mathlib.Tactic

/-!
# Continuity on the lower part of the plank

Changes in finitely many coordinates approximate any prescribed change
within a compact product of two-point sets. A failure of continuity
on the lower part therefore persists on a sequence in which each base
coordinate is changed at most once.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BoundedPlank


open TopologicalSpace QagtPartQ1

private theorem boundedCompact {D : Set X} (h : IsCompact D) : IsBoundedSubset D :=
  fun f => h.exists_bound_of_continuousOn f.continuous.continuousOn

private def Extends (f : X → ℝ) : Prop :=
  ∀ B : Set X, IsBoundedSubset B → ∃ g : C(X, ℝ), ∀ x ∈ B, g x = f x

private theorem approx {f : X → ℝ} (he : Extends f)
    (s t : S) (b : OmegaOne) (U : Set ℝ) (hu : IsClosed U) :
    f (low (t,b)) ∉ U → ∃ (u : S) (F : Finset I), f (low (u,b)) ∉ U ∧
      (∀ i ∉ F, u i = s i) ∧ ∀ i, t i = s i → u i = s i := by
  classical
  let C := univ.pi fun i => ({s i,t i} : Set ℕ)
  let j (u : S) := low (u,b)
  have hc : IsCompact C := isCompact_univ_pi fun _ => (finite_singleton _).insert _ |>.isCompact
  have hj : Continuous j := lowEmb.continuous.comp (continuous_id.prodMk continuous_const)
  obtain ⟨g,hg⟩ := he _ (boundedCompact (hc.image hj))
  let a (F : Finset I) : S := fun i => if i ∈ F then t i else s i
  have ht : Tendsto a atTop (𝓝 t) := by
    apply tendsto_pi_nhds.mpr
    intro i
    apply (tendsto_const_nhds (x := t i)).congr'
    filter_upwards [eventually_ge_atTop ({i} : Finset I)] with F hF
    simp [a,show i ∈ F from hF (Finset.mem_singleton_self i)]
  have hm (F) : a F ∈ C := by
    intro i _
    simp only [a,mem_insert_iff,mem_singleton_iff]
    split <;> simp
  intro h
  have h' : g (j t) ∈ Uᶜ := by
    rw [hg _ (mem_image_of_mem j (show t ∈ C from fun _ _ => .inr rfl))]
    exact h
  obtain ⟨F,hF⟩ := (((g.continuous.comp hj).tendsto _).comp ht).eventually
    (hu.isOpen_compl.mem_nhds h') |>.exists
  refine ⟨a F,F,?_,fun i hi => by simp [a,hi],fun i hi => by simp [a,hi]⟩
  intro hh
  apply hF
  change g (j (a F)) ∈ U
  rw [hg _ (mem_image_of_mem j (hm F))]
  exact hh

open Classical in
private noncomputable def run (f : Finset I → ℕ → S × OmegaOne × Finset I) (n : ℕ) :
    S × OmegaOne × Finset I :=
  f (Finset.univ.biUnion fun i : Fin n => (run f i).2.2) n
termination_by n
decreasing_by exact i.isLt

private theorem select (s : S) (b : OmegaOne) (P : S × OmegaOne → Prop)
    (h : ∀ (F : Finset I) (V : Set OmegaOne), V ∈ 𝓝 b →
      ∃ (u : S) (c : OmegaOne) (T : Finset I), P (u, c) ∧ c ∈ V ∧
      (∀ i ∉ T, u i = s i) ∧ ∀ i ∈ F, u i = s i) :
    ∃ z : ℕ → S × OmegaOne, Tendsto z atTop (𝓝 (s,b)) ∧ ∀ n, P (z n) := by
  classical
  obtain ⟨B,hB⟩ := (𝓝 b).exists_antitone_basis
  have ha (F : Finset I) (n : ℕ) : ∃ w : S × OmegaOne × Finset I, P (w.1,w.2.1) ∧ w.2.1 ∈ B n ∧
      (∀ i ∉ w.2.2, w.1 i = s i) ∧ ∀ i ∈ F, w.1 i = s i := by
    obtain ⟨u,c,T,hh⟩ := h F _ (hB.mem n)
    exact ⟨(u,c,T),hh⟩
  choose a ha using ha
  let z := run a
  have hz (n : ℕ) : P ((z n).1,(z n).2.1) ∧ (z n).2.1 ∈ B n ∧
      (∀ i ∉ (z n).2.2, (z n).1 i = s i) ∧
      ∀ i ∈ Finset.univ.biUnion (fun k : Fin n => (z k).2.2), (z n).1 i = s i := by
    unfold z
    rw [run]
    exact ha _ _
  refine ⟨fun n => ((z n).1,(z n).2.1), ?_, fun n => (hz n).1⟩
  refine Tendsto.prodMk_nhds (tendsto_pi_nhds.mpr fun i => ?_)
    (hB.tendsto (fun n => (hz n).2.1))
  apply (tendsto_const_nhds (x := s i)).congr'
  by_cases h : ∃ n, i ∈ (z n).2.2
  · obtain ⟨n,hn⟩ := h
    filter_upwards [eventually_gt_atTop n] with m hm
    exact ((hz m).2.2.2 _ (Finset.mem_biUnion.mpr ⟨⟨n,hm⟩,Finset.mem_univ _,hn⟩)).symm
  exact Eventually.of_forall fun n => ((hz n).2.2.1 _ (not_exists.mp h n)).symm

/-- The extension condition on bounded sets gives continuity on all
ordinary levels taken together. -/
public theorem lowContinuous {f : X → ℝ} (he : ∀ B : Set X, IsBoundedSubset B →
    ∃ g : C(X, ℝ), ∀ x ∈ B, g x = f x) : Continuous (f ∘ low) := by
  apply continuous_iff_continuousAt.mpr
  rintro ⟨s,b⟩ W hw
  obtain ⟨U,hu,hc,hs⟩ := exists_mem_nhds_isClosed_subset hw
  apply mem_of_superset _ (preimage_mono (f := f ∘ low) hs)
  by_contra hn
  have selectBad (F : Finset I) (V : Set OmegaOne) (hv : V ∈ 𝓝 b) :
      ∃ (u : S) (c : OmegaOne) (T : Finset I), f (low (u, c)) ∉ U ∧ c ∈ V ∧
        (∀ i ∉ T, u i = s i) ∧ ∀ i ∈ F, u i = s i := by
    have ht : ∀ᶠ x : S × OmegaOne in 𝓝 (s,b), ∀ i ∈ F, x.1 i = s i :=
      (eventually_all_finset _).mpr fun i _ =>
        (((continuous_apply i).comp continuous_fst).tendsto _).eventually
          ((isOpen_discrete _).mem_nhds (mem_singleton _))
    have ha : ∀ᶠ x : S × OmegaOne in 𝓝 (s,b), x.2 ∈ V :=
      (continuous_snd.tendsto _).eventually hv
    obtain ⟨⟨t,c⟩,hh,hc',ht'⟩ := (show ∃ᶠ x in 𝓝 (s,b), (f ∘ low) x ∉ U from
      fun h => hn (h.mono fun _ ha' => not_not.mp ha')).and_eventually (ha.and ht) |>.exists
    obtain ⟨u,T,hb,hi,hj⟩ := approx he s t c U hc hh
    exact ⟨u,c,T,hb,hc',hi,fun i hi => hj i (ht' i hi)⟩
  obtain ⟨z,hz,hz'⟩ := select s b (fun u => f (low u) ∉ U) selectBad
  have hl := (lowEmb.continuous.tendsto _).comp hz
  obtain ⟨g,hg⟩ := he _ (boundedCompact hl.isCompact_insert_range)
  have hm : U ∈ 𝓝 (g (low (s,b))) := by rw [hg _ (mem_insert _ _)]; exact hu
  obtain ⟨n,hn⟩ := (((g.continuous.tendsto _).comp hl).eventually hm).exists
  apply hz' n
  change f ((low ∘ z) n) ∈ U
  rw [← hg _ (.inr (mem_range_self n))]
  exact hn

end TopologyByExample.OpenProblems.Resolved.BoundedPlank
