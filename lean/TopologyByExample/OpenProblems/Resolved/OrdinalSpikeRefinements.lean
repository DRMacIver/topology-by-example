/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Spaces.OmegaOneEventualSuccessors
public import TopologyByExample.Theorems.TinyBundle004
public import Mathlib.Analysis.Normed.Group.FunctionSeries

/-!
# Puncturing a pointwise function space with uncountably many isolated coordinates

On the complement of zero, cover by the sets requiring a single coordinate to be
nonzero. Any open refinement must distinguish all the single-coordinate spikes of a
fixed positive height. Each chosen open set tests finitely many coordinates. Thin
these tests to a Δ-system separately at each of a sequence of summable heights.
Choose spikes avoiding all roots and each other’s tests at strictly increasing
indices. The sum of the selected spikes is continuous and passes all selected tests,
contradicting point-finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.OrdinalSpikeRefinements

variable {X : Type}

/-- Finite tests indexed by a level and a marked point have a sequence with no
cross-incidences, one marked point at each of strictly increasing levels. -/
private theorem select_tests (a : OmegaOne ↪ X) (F : ℕ → OmegaOne → Finset X) :
    ∃ (l : ℕ → ℕ) (i : ℕ → OmegaOne), StrictMono l ∧
      ∀ m n, m ≠ n → a (i m) ∉ F (l n) (i n) := by
  classical
  have hcard : ℵ₁ ≤ #(univ : Set OmegaOne) := by
    rw [mk_univ, aleph_one_le_iff, aleph0_lt_mk_iff]
    infer_instance
  choose T _ hT R _ hd using fun n ↦ Morita.exists_deltaSystem isRegular_aleph_one
    aleph0_lt_aleph_one hcard (F n)
  let good (p : ℕ × OmegaOne) := p.2 ∈ T p.1 ∧ ∀ n, a p.2 ∉ R n
  let rel (p q : ℕ × OmegaOne) :=
    p.1 < q.1 ∧ a p.2 ∉ F q.1 q.2 ∧ a q.2 ∉ F p.1 p.2
  have grow (s : Finset (ℕ × OmegaOne)) (hs : ∀ p ∈ s, good p) :
      ∃ q, good q ∧ ∀ p ∈ s, rel p q := by
    let n := s.sup Prod.fst + 1
    let bad (p : ℕ × OmegaOne) := {j ∈ T n | a p.2 ∈ F n j}
    have hb (p) (hp : p ∈ s) : (bad p).Countable := by
      refine Set.Subsingleton.countable fun j hj k hk ↦ ?_
      by_contra h
      exact Finset.disjoint_left.mp (hd n hj.1 hk.1 h)
        (Finset.mem_sdiff.mpr ⟨hj.2, (hs p hp).2 n⟩)
        (Finset.mem_sdiff.mpr ⟨hk.2, (hs p hp).2 n⟩)
    have h1 := (countable_iUnion fun k ↦ (R k).finite_toSet.countable).preimage a.injective
    have h2 := (s.finite_toSet.biUnion (fun p _ ↦ (F p.1 p.2).finite_toSet)).countable.preimage
      a.injective
    have h3 := s.finite_toSet.countable.biUnion hb
    have hunc : ¬ (T n).Countable := fun hc ↦ aleph0_lt_aleph_one.not_ge
      ((hT n).trans (le_aleph0_iff_set_countable.mpr hc))
    obtain ⟨i, hi, hn⟩ := not_subset.mp
      (fun h ↦ hunc (((h1.union h2).union h3).mono h))
    refine ⟨(n, i), ⟨hi, fun k hk ↦ hn (Or.inl (Or.inl (mem_iUnion.mpr ⟨k, hk⟩)))⟩,
      fun p hp ↦ ⟨Nat.lt_succ_of_le (Finset.le_sup hp), ?_, ?_⟩⟩
    · exact fun h ↦ hn (Or.inr (mem_iUnion₂.mpr ⟨p, hp, hi, h⟩))
    · exact fun h ↦ hn (Or.inl (Or.inr (mem_iUnion₂.mpr ⟨p, hp, h⟩)))
  obtain ⟨f, _, hf⟩ := exists_seq_of_forall_finset_exists good rel grow
  refine ⟨fun n ↦ (f n).1, fun n ↦ (f n).2, fun _ _ h ↦ (hf _ _ h).1, fun m n h ↦ ?_⟩
  rcases lt_or_gt_of_ne h with h | h
  · exact (hf _ _ h).2.1
  · exact (hf _ _ h).2.2

variable [TopologicalSpace X]

private abbrev Punctured (X : Type) [TopologicalSpace X] :=
  {f : {f : X → ℝ // Continuous f} | ∃ x, f.val x ≠ 0}

private theorem tests {U : Set ↥(Punctured X)} (ho : IsOpen U) {g : ↥(Punctured X)}
    (hg : g ∈ U) (x : X) :
    ∃ F : Finset X, x ∈ F ∧ ∀ f : ↥(Punctured X),
      (∀ y ∈ F, f.val.val y = g.val.val y) → f ∈ U := by
  classical
  have h : IsInducing (fun f : ↥(Punctured X) ↦ f.val.val) :=
    (show IsInducing (fun f : {f : X → ℝ // Continuous f} ↦ f.val) from ⟨rfl⟩).comp
      IsInducing.subtypeVal
  obtain ⟨O, hO, rfl⟩ := h.isOpen_iff.mp ho
  have hn : O ∈ 𝓝 g.val.val := hO.mem_nhds hg
  rw [nhds_pi, Filter.mem_pi] at hn
  obtain ⟨I, hI, t, ht, hsub⟩ := hn
  refine ⟨insert x hI.toFinset, by simp, fun f hf ↦ hsub fun y hy ↦ ?_⟩
  change f.val.val y ∈ t y
  rw [hf y (by simp [hy])]
  exact mem_of_mem_nhds (ht y)

/-- Removing the zero function obstructs metacompactness whenever there are
uncountably many clopen singletons. -/
private theorem not_meta (a : OmegaOne ↪ X) (ha : ∀ i, IsClopen ({a i} : Set X)) :
    ¬ MetacompactSpace ↥(Punctured X) := by
  classical
  intro hm
  let U (x : X) := {f : ↥(Punctured X) | f.val.val x ≠ 0}
  have ho (x : X) : IsOpen (U x) :=
    isOpen_ne_fun ((continuous_apply x).comp
      (continuous_subtypeVal.comp continuous_subtypeVal)) continuous_const
  obtain ⟨V, hv, hc, hfin, href⟩ := MetacompactSpace.pointFinite_refinement (range U)
    (by rintro _ ⟨x, rfl⟩; exact ho x)
    (eq_univ_of_forall fun f ↦ by
      obtain ⟨x, hx⟩ := f.property
      exact mem_sUnion.mpr ⟨U x, mem_range_self _, hx⟩)
  let b (n : ℕ) (i : OmegaOne) : X → ℝ :=
    ({a i} : Set X).indicator fun _ ↦ (1 / 2 : ℝ) ^ n
  have hb (n i) : Continuous (b n i) := (ha i).continuous_indicator continuous_const
  have hne (n i) : b n i (a i) ≠ 0 := by simp [b]
  let g (n i) : ↥(Punctured X) := ⟨⟨b n i, hb n i⟩, a i, hne n i⟩
  choose w hw using fun n i ↦ (show ∃ w : V, g n i ∈ w.val from by
    obtain ⟨A, hA, hx⟩ := mem_sUnion.mp (hc.symm.subset (mem_univ (g n i)))
    exact ⟨⟨A, hA⟩, hx⟩)
  have key (n i) : (w n i).val ⊆ U (a i) := by
    obtain ⟨_, ⟨x, rfl⟩, hsub⟩ := href _ (w n i).property
    have hm : b n i x ≠ 0 := hsub (hw n i)
    have he : x = a i := by_contra fun h ↦ hm (indicator_of_notMem h _)
    exact he ▸ hsub
  choose F hF htest using fun n i ↦ tests (hv _ (w n i).property) (hw n i) (a i)
  obtain ⟨l, i, hl, hi⟩ := select_tests a F
  let f : X → ℝ := fun x ↦ ∑' n, b (l n) (i n) x
  have hf : Continuous f := by
    refine continuous_tsum (fun n ↦ hb (l n) (i n))
      (summable_geometric_two.comp_injective hl.injective) fun n x ↦ ?_
    by_cases hx : x = a (i n)
    · simp [b, hx]
    · simp [b, hx]
  have agree (n) (x : X) (hx : x ∈ F (l n) (i n)) : f x = b (l n) (i n) x := by
    refine tsum_eq_single n fun m hmn ↦ ?_
    exact indicator_of_notMem (show x ∉ ({a (i m)} : Set X) from
      fun h ↦ hi m n hmn ((mem_singleton_iff.mp h) ▸ hx)) _
  let y : ↥(Punctured X) :=
    ⟨⟨f, hf⟩, a (i 0), (agree _ _ (hF (l 0) (i 0))).trans_ne (hne _ _)⟩
  let q : ℕ → V := fun n ↦ w (l n) (i n)
  have hq : Function.Injective q := by
    intro m n he
    by_contra h
    have hx : g (l m) (i m) ∈ (q n).val := he ▸ hw (l m) (i m)
    have hn : b (l m) (i m) (a (i n)) ≠ 0 := key _ _ hx
    have hdiff : a (i n) ∉ ({a (i m)} : Set X) := fun e ↦
      hi n m (Ne.symm h) ((mem_singleton_iff.mp e).symm ▸ hF (l m) (i m))
    exact hn (indicator_of_notMem hdiff _)
  exact (infinite_range_of_injective hq) ((hfin y).subset (by
    rintro _ ⟨n, rfl⟩
    exact htest (l n) (i n) y (agree n)))

/-- TBE-OP-2758. The isolated successor ordinals witness the obstruction. -/
public theorem disproved : ¬ TkachukCpOpenProblems.CpOmegaOnePlusOneHereditarilyMetacompact := by
  intro h
  let a : OmegaOne ↪ OnePoint OmegaOne :=
    ⟨fun i ↦ (Order.succ i : OmegaOne), OnePoint.coe_injective.comp Order.succ_injective⟩
  refine not_meta a (fun i ↦ ⟨isClosed_singleton, ?_⟩) (h (Punctured _))
  simpa [a] using OnePoint.isOpenMap_coe _ (OmegaOneEventualSuccessors.isOpenSingletonSucc i)

end TopologyByExample.OpenProblems.Resolved.OrdinalSpikeRefinements
