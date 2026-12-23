/-
Copyright (c) 2026 Yoshito Ishiki. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Yoshito Ishiki
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions.Networks
public import TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions.Parameters
public import TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions.QuasiBases

/-!
# Stratifying the compact-open topology for Polish domains

The finite tests in Section 2 of K. Tamano, Topology Proceedings 32 (2008), 277–290,
motivate the argument. Here the tests use a continuous parametrisation of compact sets.
The resulting pairs work for any Polish domain and separable metric range.

This file was written by Codex (OpenAI’s GPT-6) working under the direction of Yoshito Ishiki.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions

section

open Set M1M3.OpenParameterTrace

private def escapes (A B : Set Param) (n : ℕ) (p : Param) : Prop :=
  ∀ s : Finset Param, ∃ a ∈ A, Monotone a ∧ (∀ i < n, a i = p i) ∧
    ∀ b ∈ s, b ∈ B → ¬ b ≤ a

private theorem longer {A B : Set Param}
    (hit : ∀ a ∈ A, ∃ b ∈ B, b ≤ a ∧ ∃ k : ℕ, ∀ i ≥ k, b i = 0)
    {n : ℕ} {p : Param} (h : escapes A B n p) :
    ∃ r : Param, escapes A B (n + 1) r ∧ ∀ i < n, r i = p i := by
  classical
  obtain ⟨a, ha, _, pa, _⟩ := h ∅
  obtain ⟨b, hb, ba, k, bk⟩ := hit a ha
  let m := (Finset.range k).sup b
  let r (j : Fin m) : Param := fun i => if i = n then j.val else p i
  by_contra hn
  have fail (j : Fin m) : ¬escapes A B (n + 1) (r j) :=
    fun hr => hn ⟨r j, hr, fun i hi => ite_eq_right (ne_of_lt hi)⟩
  unfold escapes at fail
  push Not at fail
  choose s hs using fail
  obtain ⟨c, hc, mc, cp, miss⟩ := h (insert b (Finset.univ.biUnion s))
  have cn : c n < m := by
    by_contra! hm
    apply miss b (Finset.mem_insert_self ..) hb
    intro i
    by_cases hi : i < n
    · rw [cp i hi, ← pa i hi]
      exact ba i
    apply le_trans _ (mc (le_of_not_gt hi))
    apply le_trans _ hm
    by_cases hi' : i < k
    · exact Finset.le_sup (f := b) (Finset.mem_range.mpr hi')
    · rw [bk i (le_of_not_gt hi')]
      exact Nat.zero_le _
  let j : Fin m := ⟨c n, cn⟩
  have agree : ∀ i < n + 1, c i = r j i := by
    intro i hi
    by_cases e : i = n
    · subst i
      simp [r, j]
    · simpa [r, e] using cp i (by omega)
  obtain ⟨v, vs, vb, vc⟩ := hs j c hc mc agree
  exact miss v (Finset.mem_insert_of_mem
    (Finset.mem_biUnion.mpr ⟨j, Finset.mem_univ _, vs⟩)) vb vc

theorem finite_monotone_tests (A B : Set Param) (closed : IsClosed A)
    (hit : ∀ a ∈ A, ∃ b ∈ B, b ≤ a ∧ ∃ k : ℕ, ∀ i ≥ k, b i = 0) :
    ∃ s : Finset Param, ∀ a ∈ A, Monotone a → ∃ b ∈ s, b ∈ B ∧ b ≤ a := by
  classical
  by_contra! h
  have start : escapes A B 0 (fun _ => 0) := by
    intro s
    obtain ⟨a, ha, ma, miss⟩ := h s
    exact ⟨a, ha, ma, by simp, miss⟩
  let State (n : ℕ) := {p : Param // escapes A B n p}
  have step (n : ℕ) (x : State n) :
      ∃ y : State (n + 1), ∀ i < n, y.val i = x.val i := by
    obtain ⟨r, hr, e⟩ := longer hit x.property
    exact ⟨⟨r, hr⟩, e⟩
  choose nextP ag using step
  let seq : ∀ n, State n := Nat.rec ⟨_, start⟩ nextP
  let p : Param := fun i => (seq (i+1)).val i
  have stable (i n : ℕ) (hi : i < n) : (seq n).val i = p i := by
    induction n, hi using Nat.le_induction with
    | base => rfl
    | succ n hi ih => exact (ag n (seq n) i hi).trans ih
  have pa : p ∈ A := by
    by_contra hn
    obtain ⟨n, hn'⟩ := cylinder_in_open closed.isOpen_compl hn
    obtain ⟨a, ha, _, e, _⟩ := (seq n).property ∅
    exact hn' (PiNat.mem_cylinder_iff.mpr (fun i hi => (e i hi).trans (stable i n hi))) ha
  obtain ⟨b, hb, bp, k, bk⟩ := hit p pa
  obtain ⟨a, _, _, e, miss⟩ := (seq k).property {b}
  apply miss b (Finset.mem_singleton_self _) hb
  intro i
  by_cases hi : i < k
  · rw [e i hi, stable i k hi]
    exact bp i
  · rw [bk i (le_of_not_gt hi)]
    exact Nat.zero_le _

end

section

open Set Filter Topology TopologicalSpace M1M3
open OpenParameterTrace PolishCompactResolution CompactOpenPairTests
open CountableTopologyNetworks CompactTestNetworks

variable {Y E : Type} [TopologicalSpace Y] [MetricSpace E]

private theorem guard_tests {Y : Type} [MetricSpace Y]
    (q : Param → NonemptyCompacts Y) (cq : Continuous q) (sq : Function.Surjective q)
    (f g : C(Y, E)) (r : ℝ) (rp : 0 < r) :
    let R := ofHyperspaceMap q cq sq
    ∃ W : Set C(Y, E), IsOpen W ∧ g ∈ W ∧ ∀ a : Param, Monotone a →
      g ∉ near f (R.K a) (3*r) → Disjoint W (near f (R.K a) r) := by
  classical
  let R := ofHyperspaceMap q cq sq
  let V := {y | 2*r < dist (g y) (f y)}
  let U := {y | dist (g y) (f y) < 3*r}
  have vo : IsOpen V := isOpen_lt continuous_const (g.continuous.dist f.continuous)
  have uo : IsOpen U := isOpen_lt (g.continuous.dist f.continuous) continuous_const
  let A := {a | R.K a ⊆ U}ᶜ
  let B := {b | ((q b : Set Y) ∩ V).Nonempty}
  have bo : IsOpen B := (Closeds.isOpen_inter_nonempty_of_isOpen vo).preimage
    (NonemptyCompacts.continuous_toCloseds.comp cq)
  have hit (a) (ha : a ∈ A) : ∃ b ∈ B, b ≤ a ∧ ∃ k : ℕ, ∀ i ≥ k, b i = 0 := by
    obtain ⟨y, hy, yn⟩ := not_subset.mp ha
    obtain ⟨_, ⟨t, ht, rfl⟩, yt⟩ := mem_iUnion₂.mp hy
    have tb : t ∈ B := by
      refine ⟨y, yt, ?_⟩
      change 2*r < dist (g y) (f y)
      change ¬dist (g y) (f y) < 3*r at yn
      linarith
    obtain ⟨k, hk⟩ := cylinder_in_open bo tb
    let b : Param := fun i => if i < k then t i else 0
    refine ⟨b, hk (PiNat.mem_cylinder_iff.mpr (fun i hi => ite_eq_left hi)), ?_, k,
      fun i hi => ite_eq_right (not_lt.mpr hi)⟩
    intro i
    dsimp [b]
    split
    · exact ht i
    · exact Nat.zero_le _
  obtain ⟨s, hs⟩ := finite_monotone_tests A B (R.upper U uo).isClosed_compl hit
  let K := ⋃ b ∈ s, (q b : Set Y)
  have ck : IsCompact K := s.finite_toSet.isCompact_biUnion fun b _ => (q b).isCompact
  refine ⟨near g K r, isOpen_near g ck _, fun y _ => by simpa using rp, ?_⟩
  intro a ma ga
  obtain ⟨b, bs, ⟨y, yb, yv⟩, ba⟩ := hs a ga ma
  apply disjoint_left.mpr
  intro z zw zn
  have hg := zw y (mem_iUnion₂.mpr ⟨b, bs, yb⟩)
  have hf := zn y (mem_iUnion₂.mpr ⟨q b, ⟨b, ba, rfl⟩, yb⟩)
  change 2*r < dist (g y) (f y) at yv
  linarith [dist_triangle (g y) (z y) (f y), dist_comm (z y) (g y)]

private theorem pairs [PolishSpace Y] [Nonempty Y] [SeparableSpace E] [Nonempty E] :
    HasSigmaCushionedPairBase C(Y, E) := by
  classical
  let := upgradeIsCompletelyMetrizable Y
  obtain ⟨q, cq, sq⟩ := exists_nat_nat_continuous_surjective_of_completeSpace (NonemptyCompacts Y)
  let R := ofHyperspaceMap q cq sq
  obtain ⟨N⟩ := compact_open_network (Y := Y) (E := E)
  let := separable N
  have : Nonempty C(Y, E) := ⟨ContinuousMap.const Y (Classical.arbitrary E)⟩
  let d := denseSeq C(Y, E)
  let r (i : ℕ × ℕ) := (1/2 : ℝ)^i.2 / 4
  let T := {a : Param // Monotone a}
  let L (i : ℕ × ℕ) (a : T) := near (d i.1) (R.K a.val) (r i)
  let U (i : ℕ × ℕ) (a : T) := near (d i.1) (R.K a.val) (3*r i)
  have rp (i) : 0 < r i := by unfold r; positivity
  apply IndexedCushionedPairBase.assemble L U
  · exact fun i a => isOpen_near _ (R.compact _) _
  · intro i a g hg y hy
    exact lt_trans (hg y hy) (by linarith [rp i])
  · intro i g
    obtain ⟨W, wo, gw, h⟩ := guard_tests q cq sq (d i.1) g (r i) (rp i)
    exact ⟨W, wo, gw, fun a => h a.val a.property⟩
  intro f O op fo
  obtain ⟨⟨K, n⟩, ⟨ck, _⟩, sub⟩ := (neighborhood_basis f).mem_iff.mp (op.mem_nhds fo)
  obtain ⟨b, bk⟩ := R.cofinal K ck
  let a : Param := fun i => (Finset.range (i+1)).sup b
  have ma : Monotone a := fun _ _ le => Finset.sup_mono (Finset.range_mono (by omega))
  have ka : K ⊆ R.K a := bk.trans (R.monotone
    (show b ≤ a from fun i => Finset.le_sup (Finset.mem_range.mpr (Nat.lt_succ_self i))))
  have hf : f ∈ near f (R.K a) (r (0, n)) := fun y _ => by simpa using rp (0, n)
  obtain ⟨m, hm⟩ := (denseRange_denseSeq C(Y, E)).exists_mem_open
    (isOpen_near f (R.compact a) _) ⟨f, hf⟩
  let i := (m, n)
  have hh (y) (hy : y ∈ R.K a) : dist (d m y) (f y) < r i := hm y hy
  refine ⟨i, ⟨a, ma⟩, fun y hy => ?_, ?_⟩
  · rw [dist_comm]
    exact hh y hy
  intro g hg
  apply sub
  intro y hy
  have h1 : dist (g y) (d m y) < 3 * r i := hg y (ka hy)
  have h2 := hh y (ka hy)
  change dist (g y) (f y) < (1/2 : ℝ)^n
  have eq : (1/2 : ℝ)^n = 4 * r i := by dsimp [r, i]; ring
  linarith [dist_triangle (g y) (d m y) (f y)]

theorem stratification [PolishSpace Y] [SeparableSpace E] :
    Nonempty (ClosedStratification (inferInstance : TopologicalSpace C(Y, E))) := by
  by_cases small : Subsingleton C(Y, E)
  · exact ⟨⟨fun _ F => F, fun _ _ _ => isOpen_discrete _, fun _ _ _ => Subset.rfl,
      fun _ _ _ _ _ h => h, fun _ _ _ => Subset.rfl,
      fun F cl => by simp only [cl.closure_eq, iInter_const]⟩⟩
  have : Nontrivial C(Y, E) := not_subsingleton_iff_nontrivial.mp small
  obtain ⟨a, b, ne⟩ := exists_pair_ne C(Y, E)
  have : Nonempty Y := by
    by_contra! h
    exact ne (ContinuousMap.ext fun y => isEmptyElim y)
  have : Nonempty E := ⟨a (Classical.arbitrary Y)⟩
  exact closedStratification_of_cushionedPairBase pairs

theorem restrictStrat {X : Type} [t : TopologicalSpace X] (S : ClosedStratification t)
    (H : Set X) : Nonempty (ClosedStratification (inferInstance : TopologicalSpace H)) := by
  let K (F : Set H) := closure (Subtype.val '' F)
  let G n (F : Set H) : Set H := Subtype.val ⁻¹' S.neigh n (K F)
  refine ⟨⟨G, fun n F _ => (S.open_neigh n _ isClosed_closure).preimage continuous_subtypeVal,
    fun n F _ x hx => S.contains n _ isClosed_closure (subset_closure (mem_image_of_mem _ hx)),
    fun n F D _ _ sub => preimage_mono (S.mono n _ _ isClosed_closure isClosed_closure
      (closure_mono (image_mono sub))),
    fun n F _ => preimage_mono (S.decreasing n _ isClosed_closure), ?_⟩⟩
  intro F cf
  apply Subset.antisymm
  · intro x hx
    rw [← cf.closure_eq, closure_subtype]
    change x.val ∈ K F
    rw [← S.separates (K F) isClosed_closure]
    exact mem_iInter.mpr fun n => (continuous_subtypeVal.closure_preimage_subset _)
      (mem_iInter.mp hx n)
  · exact fun x hx => mem_iInter.mpr fun n => subset_closure
      (show x ∈ G n F from S.contains n _ isClosed_closure
        (subset_closure (mem_image_of_mem _ hx)))

end

end TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions
