/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.LefschetzPart02

/-!
# Local additivity of the Lefschetz number

If two maps account for disjoint parts of the fixed locus of a third, with
equality of germs there, their Lefschetz numbers add. Approximate the identity
on chains just once. Equal terms in the difference of the three pushforwards
then cancel on the nose, before taking the trace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.Lefschetz

variable {X : Type*} [TopologicalSpace X] (f g h : C(X, X))

/-- The fixed points of `f` are partitioned between `g` and `h`, with matching germs. -/
@[expose] def LocalSum : Prop :=
  ∀ x : X, (f x ≠ x ∧ g x ≠ x ∧ h x ≠ x) ∨
    (f =ᶠ[𝓝 x] g ∧ h x ≠ x) ∨ (f =ᶠ[𝓝 x] h ∧ g x ≠ x)

private def delta (n : ℕ) : Ch X n →ₗ[ℚ] Ch X n :=
  concreteMapChain ℚ f n - concreteMapChain ℚ g n - concreteMapChain ℚ h n

private theorem delta_boundary (n : ℕ) (c : Ch X (n + 1)) :
    bd X n (delta f g h (n + 1) c) = delta f g h n (bd X n c) := by
  have he (a : C(X, X)) :
      bd X n (concreteMapChain ℚ a (n + 1) c) = concreteMapChain ℚ a n (bd X n c) :=
    LinearMap.congr_fun (concreteBoundary_comp_mapChain ℚ a n) c
  simp only [delta, LinearMap.sub_apply, map_sub, he]

private def Misses (f : C(X, X)) (U : Set X) : Prop := ∀ x ∈ U, f x ∉ U

private theorem misses_of_ne [T2Space X] {x : X} (hx : f x ≠ x) :
    ∃ U ∈ 𝓝 x, Misses f U := by
  obtain ⟨A, B, ha, hb, hfa, hxb, hd⟩ := t2_separation hx
  exact ⟨f ⁻¹' A ∩ B, inter_mem (f.continuous.continuousAt (ha.mem_nhds hfa))
    (hb.mem_nhds hxb), fun _ hy hz ↦ disjoint_left.mp hd hy.1 hz.2⟩

private theorem misses_delta [T2Space X] (hs : LocalSum f g h) (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ n (s : Simplex X n), range s ⊆ U →
      ∀ t ∈ (delta f g h n (vec s)).support, Disjoint U (range t) := by
  classical
  have miss (a : C(X, X)) (V : Set X) (ha : Misses a V) {U : Set X} (hu : U ⊆ V)
      {n : ℕ} {s t : Simplex X n} (hr : range s ⊆ U) (ht : ¬Disjoint U (range t)) :
      Finsupp.single (a.comp s) (1 : ℚ) t = 0 := by
    apply Finsupp.single_eq_of_ne
    rintro rfl
    apply ht
    apply disjoint_right.mpr
    rintro _ ⟨z, rfl⟩ hz
    exact ha _ (hu (hr (mem_range_self z))) (hu hz)
  rcases hs x with ⟨hf, hg, hh⟩ | ⟨he, hh⟩ | ⟨he, hg⟩
  · obtain ⟨A, ha, hA⟩ := misses_of_ne f hf
    obtain ⟨B, hb, hB⟩ := misses_of_ne g hg
    obtain ⟨C, hc, hC⟩ := misses_of_ne h hh
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp (inter_mem ha (inter_mem hb hc))
    refine ⟨U, ho, hx, fun n s hr t ht ↦ ?_⟩
    by_contra hd
    apply Finsupp.mem_support_iff.mp ht
    simp only [delta, LinearMap.sub_apply, vec, concreteMapChain_single, Finsupp.sub_apply,
      miss f A hA (fun _ hy ↦ (hu hy).1) hr hd, miss g B hB (fun _ hy ↦ (hu hy).2.1) hr hd,
      miss h C hC (fun _ hy ↦ (hu hy).2.2) hr hd, sub_zero]
  · obtain ⟨A, ha, hA⟩ := misses_of_ne h hh
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp (inter_mem he ha)
    refine ⟨U, ho, hx, fun n s hr t ht ↦ ?_⟩
    by_contra hd
    have eq : f.comp s = g.comp s := ContinuousMap.ext fun z ↦ (hu (hr (mem_range_self z))).1
    apply Finsupp.mem_support_iff.mp ht
    simp only [delta, LinearMap.sub_apply, vec, concreteMapChain_single, Finsupp.sub_apply,
      eq, miss h A hA (fun _ hy ↦ (hu hy).2) hr hd, sub_self, Finsupp.zero_apply]
  · obtain ⟨A, ha, hA⟩ := misses_of_ne g hg
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp (inter_mem he ha)
    refine ⟨U, ho, hx, fun n s hr t ht ↦ ?_⟩
    by_contra hd
    have eq : f.comp s = h.comp s := ContinuousMap.ext fun z ↦ (hu (hr (mem_range_self z))).1
    apply Finsupp.mem_support_iff.mp ht
    simp only [delta, LinearMap.sub_apply, vec, concreteMapChain_single, Finsupp.sub_apply,
      eq, miss g A hA (fun _ hy ↦ (hu hy).2) hr hd, sub_zero, sub_self]

private def difference (n : ℕ) : Module.End ℚ (SingularHomology ℚ X n) :=
  (singularHomologyMap ℚ f n).hom - (singularHomologyMap ℚ g n).hom -
    (singularHomologyMap ℚ h n).hom

private theorem delta_proj (A : Retraction X) (n : ℕ) (c : Ch X n) (hc : ClosedChain c)
    (a : Ch X n) (w : Ch X (n + 1)) (hw : bd X n w = a - c) :
    A.proj n (delta f g h n a) = difference f g h n (A.proj n c) := by
  have he := A.proj_bd n (delta f g h (n + 1) w)
  rw [delta_boundary, hw, map_sub, map_sub, sub_eq_zero] at he
  rw [he]
  simp only [delta, LinearMap.sub_apply, map_sub, A.naturality _ _ _ hc, difference]

private theorem metric_add {Y : Type*} [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    (a b c : C(Y, Y)) (hs : LocalSum a b c)
    (lc : LocallyContractibleSpace Y) {d : ℕ} (hd : CoveringDimLe Y d) :
    number a = number b + number c := by
  choose U ho hx hu using misses_delta a b c hs
  obtain ⟨ε, he, hU⟩ := lebesgue_number_lemma_of_metric isCompact_univ ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  obtain ⟨m, P, r, δ, hδ, hε, hp, _, hi⟩ :=
    choose_scheme lc (.id Y) hd (Nat.le_succ d) he
  let T (n : ℕ) := (delta a b c n).comp (Control.truncate P (d + 1) n)
  have hfin := finite_homology lc hd
  have hv (n : ℕ) (hn : d + 2 < n) := (hfin n).2 (by omega)
  rw [number_eq_sum a _ hv, number_eq_sum b _ hv, number_eq_sum c _ hv, ← sub_eq_zero,
    ← sub_sub, ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
  simp only [← mul_sub, ← map_sub]
  refine chain_obstruction hδ T (difference a b c) ?_ ?_ ?_ ?_ ?_
    (fun n ↦ (hfin n).1) (fun n ↦ (hfin n).2)
  · intro n
    apply FiniteOutput.post
    unfold Control.truncate
    split
    · exact P.finite_approx n
    · exact ⟨∅, fun _ ↦ by simp only [LinearMap.zero_apply, Finsupp.support_zero,
        Finset.empty_subset]⟩
  · intro n hn
    simp only [T, Control.truncate, ite_eq_right (show ¬ n ≤ d + 1 by omega),
      LinearMap.comp_zero]
  · intro n s hr
    dsimp only [T, LinearMap.comp_apply]
    rw [delta_boundary, hp.chain n s hr]
  · rintro n s ⟨x, hr⟩ t ht
    obtain ⟨i, hui⟩ := hU x (mem_univ _)
    have hsU := hr.trans ((ball_subset_ball (show δ ≤ ε by linarith [hp.pos (d + 1)])).trans hui)
    obtain ⟨v, hv', ht'⟩ := mem_image_support (delta a b c n) ht
    rw [Control.truncate] at hv'
    split at hv'
    · rename_i hn
      have hr' : range v ⊆ U i := (hp.supported n hn s x hr v hv').trans
        ((ball_subset_ball (show r n ≤ ε by linarith [hp.mono hn])).trans hui)
      exact (hu i n v hr' t ht').mono_left hsU
    · simp only [LinearMap.zero_apply, Finsupp.support_zero, Finset.notMem_empty] at hv'
  · intro A n hn k z hs'
    have hc := (A.closed_rep n z).subdivide k
    obtain ⟨w, hw⟩ := hp.comparison hi n (by omega) _ hc hs'
    rw [concreteMapChain_id, LinearMap.id_apply] at hw
    dsimp only [T, LinearMap.comp_apply]
    rw [Control.truncate, ite_eq_left (show n ≤ d + 1 by omega),
      delta_proj a b c A n _ hc _ w hw, A.proj_subdivide (A.closed_rep n z), A.proj_rep]

/-- Add the Lefschetz numbers of two maps accounting for complementary parts of
the fixed-point set, with equality of germs near the respective fixed points. -/
theorem LocalSum.number_eq_add [CompactSpace X] [CWComplexSpace X] [Nonempty X]
    {a b c : C(X, X)} (hs : LocalSum a b c) : number a = number b + number c := by
  have := CWComplexes.cw_compact_metrizable (X := X)
  let := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨d, hd⟩ := (CWComplexes.cw_compact_finiteDimensional (X := X)).out
  exact metric_add a b c hs (cw_locallyContractibleSpace X) hd

end TopologyByExample.Lefschetz
