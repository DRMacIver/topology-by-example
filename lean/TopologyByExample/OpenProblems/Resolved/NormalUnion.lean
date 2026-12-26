/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Plank
public import TopologyByExample.OpenProblems.Resolved.AttachSplit
public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import Mathlib.Topology.Instances.Irrational
import Mathlib.Topology.Connected.LocallyConnected

/-!
# A compact space of inductive dimension two which is a union of two zero-dimensional subspaces

There is a compact Hausdorff space `X` with `ind X = Ind X = 2` which is the union of two
subspaces `A` and `B` with `Ind A = Ind B = 0`. So the Urysohn–Menger inequality
`ind (A ∪ B) ≤ ind A + ind B + 1` fails for compact Hausdorff spaces.

A block is an arc with a sequence of isolated points accumulating at every point of the arc, and
this remains true for the points with even index and for the points with odd index. For every
convergent sequence in the unit interval, uncountably many blocks are attached to the interval: the
`n`-th isolated point lies over the `n`-th term of the sequence, and the arc lies over the limit.
If `W` is open, and neither `W` nor the complement of its closure is empty on the interval, then the
frontier of `W` contains an arc of the interval or the arc of some block. The set `A` consists
of the points of the arcs outside a countable dense set, and the isolated points of the blocks
whose limit belongs to `A`. The set `B` is defined in the same way with another countable dense set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter unitInterval

namespace TopologyByExample.OpenProblems.Resolved.NormalUnion

open Attach ClosedUnions Solutions.TbeOp1242

/-! ### The unit interval -/

/-- Subsets of the interval with dense complement in the line refine open covers. -/
theorem refines_of_dense {D : Set ℝ} (hD : Dense D) : Refines {x : I | (x : ℝ) ∉ D} := by
  classical
  intro ι O hO hY
  have key : ∀ x : {x : I | (x : ℝ) ∉ D}, ∃ (i : ι) (V : Set I), IsOpen V ∧ x.val ∈ V ∧ V ⊆ O i ∧
      ∀ y ∈ closure V, (y : ℝ) ∉ D → y ∈ V := by
    rintro ⟨x, hx⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hY hx)
    obtain ⟨G, hG, hGO⟩ := isOpen_induced_iff.1 (hO i)
    have hxG : (x : ℝ) ∈ G := by
      have : x ∈ ((↑) : I → ℝ) ⁻¹' G := hGO ▸ hi
      exact this
    obtain ⟨a, b, hab, hGs⟩ := mem_nhds_iff_exists_Ioo_subset.1 (hG.mem_nhds hxG)
    obtain ⟨a', ha', haD⟩ := hD.exists_between hab.1
    obtain ⟨b', hb', hbD⟩ := hD.exists_between hab.2
    refine ⟨i, ((↑) : I → ℝ) ⁻¹' Ioo a' b', isOpen_Ioo.preimage continuous_subtypeVal,
      ⟨haD.2, hbD.1⟩, ?_, fun y hy hyD ↦ ?_⟩
    · rw [← hGO]
      exact preimage_mono ((Ioo_subset_Ioo haD.1.le hbD.2.le).trans hGs)
    · have h1 : (y : ℝ) ∈ Icc a' b' := closure_minimal Ioo_subset_Icc_self isClosed_Icc
        (continuous_subtypeVal.closure_preimage_subset _ hy)
      exact ⟨h1.1.lt_of_ne fun h ↦ hyD (h ▸ ha'), h1.2.lt_of_ne fun h ↦ hyD (h ▸ hb')⟩
  choose i V hV hxV hVO hVc using key
  rcases isEmpty_or_nonempty {x : I | (x : ℝ) ∉ D} with he | ⟨⟨x₀⟩⟩
  · exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun _ ↦ empty_subset _,
      fun x hx ↦ (he.false ⟨x, hx⟩).elim, fun _ _ _ h ↦ h.elim⟩
  obtain ⟨T, hT, hTY⟩ := TopologicalSpace.isOpen_iUnion_countable V hV
  have hTn : T.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty.1 h] at hTY
    have : x₀.val ∈ ⋃ x, V x := mem_iUnion.2 ⟨x₀, hxV x₀⟩
    simp [← hTY] at this
  obtain ⟨e, rfl⟩ := hT.exists_eq_range hTn
  let G : ℕ → Set I := fun n ↦ V (e n) \ ⋃ m ∈ Finset.range n, closure (V (e m))
  have hG : ∀ n, IsOpen (G n) := fun n ↦
    (hV _).sdiff (isClosed_biUnion_finset fun _ _ ↦ isClosed_closure)
  have hGd : ∀ m n x, x ∈ G m → x ∈ G n → m = n := by
    have h : ∀ m n x, m < n → x ∈ G m → x ∈ G n → False := fun m n x hmn hm hn ↦
      hn.2 (mem_biUnion (Finset.mem_range.2 hmn) (subset_closure hm.1))
    intro m n x hm hn
    rcases lt_trichotomy m n with h' | h' | h'
    · exact (h _ _ _ h' hm hn).elim
    · exact h'
    · exact (h _ _ _ h' hn hm).elim
  refine ⟨fun j ↦ ⋃ n : {n // i (e n) = j}, G n, fun j ↦ isOpen_iUnion fun n ↦ hG n, fun j ↦ ?_,
    fun x hx ↦ ?_, fun j j' x hj hj' ↦ ?_⟩
  · refine iUnion_subset fun n ↦ sdiff_subset.trans ((hVO _).trans ?_)
    rw [n.property]
  · have h : ∃ n, x ∈ V (e n) := by
      have : x ∈ ⋃ x, V x := mem_iUnion.2 ⟨⟨x, hx⟩, hxV ⟨x, hx⟩⟩
      rw [← hTY] at this
      simpa using this
    refine mem_iUnion.2 ⟨i (e (Nat.find h)), mem_iUnion.2 ⟨⟨_, rfl⟩, Nat.find_spec h, fun h' ↦ ?_⟩⟩
    obtain ⟨m, hm, hxm⟩ := mem_iUnion₂.1 h'
    exact Nat.find_min h (Finset.mem_range.1 hm) (hVc _ x hxm hx)
  · obtain ⟨⟨n, rfl⟩, hn⟩ := mem_iUnion.1 hj
    obtain ⟨⟨n', rfl⟩, hn'⟩ := mem_iUnion.1 hj'
    exact congrArg (fun n ↦ i (e n)) (hGd _ _ _ hn hn')

/-- Disjoint closed subsets of the interval are separated by finite sets. -/
theorem exists_finite_partition (A C : Set I) (hA : IsClosed A) (hC : IsClosed C)
    (hAC : Disjoint A C) : ∃ P₀ Q₀ : Set I, IsClosed P₀ ∧ IsClosed Q₀ ∧ P₀ ∪ Q₀ = univ ∧
      Disjoint P₀ C ∧ Disjoint Q₀ A ∧ (P₀ ∩ Q₀).Finite := by
  obtain ⟨J, hJ, hAJ, hJC, hfin⟩ : ∃ J : Set I, IsOpen J ∧ A ⊆ J ∧ Disjoint (closure J) C ∧
      (frontier J).Finite := by
    refine hA.isCompact.induction_on (p := fun K ↦ ∃ J : Set I, IsOpen J ∧ K ⊆ J ∧
      Disjoint (closure J) C ∧ (frontier J).Finite) ⟨∅, by simp⟩ ?_ ?_ ?_
    · rintro s t hst ⟨J, hJ, h, h'⟩
      exact ⟨J, hJ, hst.trans h, h'⟩
    · rintro s t ⟨J, hJ, hs, h, hf⟩ ⟨J', hJ', ht, h', hf'⟩
      refine ⟨J ∪ J', hJ.union hJ', union_subset_union hs ht, ?_, ?_⟩
      · rw [closure_union]
        exact h.union_left h'
      · exact (hf.union hf').subset ((frontier_union_subset _ _).trans
          (union_subset_union inter_subset_left inter_subset_right))
    · intro x hx
      obtain ⟨r, hr, hrC⟩ := Metric.nhds_basis_closedBall.mem_iff.1
        (hC.isOpen_compl.mem_nhds (disjoint_left.1 hAC hx))
      refine ⟨Metric.ball x r, mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds x hr),
        Metric.ball x r, Metric.isOpen_ball, Subset.rfl, ?_, ?_⟩
      · exact (disjoint_compl_left.mono_left (subset_compl_comm.1 fun y hy h ↦
          hrC (Metric.closure_ball_subset_closedBall h) hy) :)
      · refine Finite.subset (Finite.preimage Subtype.val_injective.injOn
          (toFinite ({(x : ℝ) - r, (x : ℝ) + r} : Set ℝ)))
          (Metric.frontier_ball_subset_sphere.trans fun y hy ↦ ?_)
        have hy : |(y : ℝ) - x| = r := hy
        rcases abs_cases ((y : ℝ) - x) with h | h
        · exact Or.inr (show (y : ℝ) = x + r by linarith)
        · exact Or.inl (show (y : ℝ) = x - r by linarith)
  refine ⟨closure J, Jᶜ, isClosed_closure, hJ.isClosed_compl, ?_, hJC,
    disjoint_compl_left.mono_right hAJ, ?_⟩
  · exact eq_univ_of_forall fun x ↦ (em (x ∈ J)).imp (fun h ↦ subset_closure h) id
  · rwa [hJ.frontier_eq] at hfin

/-! ### The space -/

/-- An arc with isolated points `n` converging to the points of the arc along `u`. -/
abbrev Arc (u : ℕ → I) : Type := Space (fun (n : ℕ) (_ : Unit) ↦ u n)

variable (u : ℕ → I)

/-- The points of the arc. -/
def limitPt (s : I) : Arc u := base _ s

/-- The isolated points. -/
def isolatedPt (n : ℕ) : Arc u := block (fun (n : ℕ) (_ : Unit) ↦ u n) n ()

/-- The attaching maps: the arc goes to the limit of the sequence. -/
def arcMap (i : Seqs I) (z : Arc u) : I := z.val.2.elim i.1.val.2 fun p ↦ i.1.val.1 p.1

theorem tendsto_cofinite {a : ℕ → I} {c : I} (h : Tendsto a atTop (𝓝 c)) :
    Tendsto (fun p : (Σ _ : ℕ, Unit) ↦ a p.1) cofinite (𝓝 c) := by
  rw [← Nat.cofinite_eq_atTop] at h
  refine h.comp (Function.Injective.tendsto_cofinite ?_)
  rintro ⟨m, _⟩ ⟨n, _⟩ h
  cases h
  rfl

theorem continuous_arcMap (i : Seqs I) : Continuous (arcMap u i) := by
  have h : Continuous fun z : OnePoint (Σ _ : ℕ, Unit) ↦
      (z.elim i.1.val.2 fun p ↦ i.1.val.1 p.1 : I) := by
    rw [OnePoint.continuous_iff]
    refine ⟨?_, continuous_of_discreteTopology⟩
    rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite]
    exact tendsto_cofinite i.1.property
  exact h.comp continuous_subtypeVal.snd

/-- The interval with copies of `Arc u` attached along all convergent sequences. -/
abbrev Total : Type := Space (arcMap u)

theorem continuous_const_map : ∀ n : ℕ, Continuous fun _ : Unit ↦ u n := fun _ ↦ continuous_const

instance : CompactSpace (Arc u) := compactSpace (continuous_const_map u)

instance : CompactSpace (Total u) := compactSpace (continuous_arcMap u)

theorem cut_arc : Cut 2 (univ : Set (Arc u)) := by
  refine cut_space (continuous_const_map u) (fun _ A C hA hC hAC ↦ ?_) exists_finite_partition
  refine ⟨Cᶜ, C, isClosed_discrete _, hC, fun x _ ↦ (em (x ∈ C)).symm, disjoint_compl_left,
    hAC.symm, ?_⟩
  change _ = _
  simp

theorem largeInductiveDimLe_total : LargeInductiveDimLe 2 (Total u) :=
  (largeInductiveDimLe_congr (Homeomorph.Set.univ _)).1 ((cut_succ_iff isClosed_univ).1
    (cut_space (continuous_arcMap u) (fun _ ↦ cut_arc u) exists_finite_partition))

/-! ### The zero-dimensional parts -/

/-- The part of the space determined by a subset of the interval. -/
def part (Y : Set I) : Set (Total u) :=
  {z | (∃ b ∈ Y, z = base _ b) ∨ (∃ i, ∃ s ∈ Y, z = block _ i (limitPt u s)) ∨
    ∃ (i : Seqs I) (n : ℕ), i.1.val.2 ∈ Y ∧ z = block _ i (isolatedPt u n)}

theorem arc_cases (z : Arc u) : (∃ s, z = limitPt u s) ∨ ∃ n, z = isolatedPt u n :=
  (cases _ z).imp id fun ⟨n, _, h⟩ ↦ ⟨n, h⟩

theorem part_union {Y Y' : Set I} (h : Y ∪ Y' = univ) : part u Y ∪ part u Y' = univ := by
  refine eq_univ_of_forall fun z ↦ ?_
  rcases cases _ z with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
  · exact (h ▸ mem_univ b : b ∈ Y ∪ Y').imp (fun h ↦ Or.inl ⟨b, h, rfl⟩) fun h ↦ Or.inl ⟨b, h, rfl⟩
  rcases arc_cases u p with ⟨s, rfl⟩ | ⟨n, rfl⟩
  · exact (h ▸ mem_univ s : s ∈ Y ∪ Y').imp (fun h ↦ Or.inr (Or.inl ⟨i, s, h, rfl⟩))
      fun h ↦ Or.inr (Or.inl ⟨i, s, h, rfl⟩)
  · exact (h ▸ mem_univ i.1.val.2 : i.1.val.2 ∈ Y ∪ Y').imp
      (fun h ↦ Or.inr (Or.inr ⟨i, n, h, rfl⟩)) fun h ↦ Or.inr (Or.inr ⟨i, n, h, rfl⟩)

theorem base_mem_part {Y : Set I} {b : I} : base (arcMap u) b ∈ part u Y ↔ b ∈ Y := by
  constructor
  · rintro (⟨c, hc, h⟩ | ⟨i, s, -, h⟩ | ⟨i, n, -, h⟩)
    · rwa [base_injective _ h]
    · exact (block_ne_base _ _ _ _ h.symm).elim
    · exact (block_ne_base _ _ _ _ h.symm).elim
  · exact fun h ↦ Or.inl ⟨b, h, rfl⟩

theorem limit_mem_part {Y : Set I} {i : Seqs I} {s : I} :
    block (arcMap u) i (limitPt u s) ∈ part u Y ↔ s ∈ Y := by
  constructor
  · rintro (⟨c, hc, h⟩ | ⟨j, t, ht, h⟩ | ⟨j, n, -, h⟩)
    · exact (block_ne_base _ _ _ _ h).elim
    · cases block_index _ h
      rwa [base_injective _ (block_injective _ i h)]
    · cases block_index _ h
      exact (block_ne_base _ _ _ _ (block_injective _ i h).symm).elim
  · exact fun h ↦ Or.inr (Or.inl ⟨i, s, h, rfl⟩)

theorem isolated_mem_part {Y : Set I} {i : Seqs I} {n : ℕ} :
    block (arcMap u) i (isolatedPt u n) ∈ part u Y ↔ i.1.val.2 ∈ Y := by
  constructor
  · rintro (⟨c, hc, h⟩ | ⟨j, t, ht, h⟩ | ⟨j, m, hj, h⟩)
    · exact (block_ne_base _ _ _ _ h).elim
    · cases block_index _ h
      exact (block_ne_base _ _ _ _ (block_injective _ i h)).elim
    · cases block_index _ h
      exact hj
  · exact fun h ↦ Or.inr (Or.inr ⟨i, n, h, rfl⟩)

theorem isOpen_isolated (n : ℕ) : IsOpen ({isolatedPt u n} : Set (Arc u)) := by
  have h := isOpenMap_block (g := fun (n : ℕ) (_ : Unit) ↦ u n) n univ isOpen_univ
  convert h using 1
  rw [image_univ]
  exact (range_unique (f := block (fun (n : ℕ) (_ : Unit) ↦ u n) n)).symm

theorem splits_part {Y : Set I} (hY : Refines Y) (hu : ∀ n, u n ∈ Y) : Splits (part u Y) := by
  refine splits_of_blocks (continuous_arcMap u) ?_ (fun i ↦ ?_) fun i p hp ↦ ?_
  · convert hY using 1
    ext b
    exact base_mem_part u
  · refine splits_of_blocks (continuous_const_map u) ?_ (fun n ↦ splits_of_discrete _)
      fun n p _ ↦ Or.inl ((limit_mem_part u).2 (hu n))
    convert hY using 1
    ext b
    exact limit_mem_part u
  · by_cases hi : i.1.val.2 ∈ Y
    · rcases arc_cases u p with ⟨s, rfl⟩ | ⟨n, rfl⟩
      · exact Or.inl ((base_mem_part u).2 hi)
      · refine Or.inr (mem_nhdsWithin_of_mem_nhds ?_)
        filter_upwards [(isOpen_isolated u n).mem_nhds rfl] with q hq
        rw [show q = _ from hq]
    · refine Or.inr (eventually_nhdsWithin_iff.2 (Eventually.of_forall fun q hq ↦ ?_))
      have h : ∀ q, block (arcMap u) i q ∈ part u Y → arcMap u i q = i.1.val.2 := by
        intro q hq
        rcases arc_cases u q with ⟨s, rfl⟩ | ⟨n, rfl⟩
        · rfl
        · exact (hi ((isolated_mem_part u).1 hq)).elim
      rw [h q hq, h p hp]

/-! ### The lower bound -/

/-- Some copy of the arc over a convergent sequence has its isolated points in given open sets. -/
theorem exists_copy_arc {a : ℕ → I} {c : I} (ha : Tendsto a atTop (𝓝 c)) {W : ℕ → Set (Total u)}
    (hW : ∀ n, IsOpen (W n)) (haW : ∀ n, base (arcMap u) (a n) ∈ W n) :
    ∃ i : Seqs I, ∀ n, block (arcMap u) i (isolatedPt u n) ∈ W n := by
  choose O E _ haO _ hE using fun n ↦ exists_nhds (hW n) (haW n)
  have h : (⋃ n, (fun i : Seqs I ↦ i.2) '' (E n : Set (Seqs I))).Countable :=
    countable_iUnion fun n ↦ (E n).countable_toSet.image _
  obtain ⟨ξ, hξ⟩ := (ne_univ_iff_exists_notMem _).1 fun h' ↦ not_countable_univ (α := ℝ) (h' ▸ h)
  exact ⟨(⟨(a, c), ha⟩, ξ), fun n ↦ hE n _ (fun h ↦ hξ (mem_iUnion.2 ⟨n, _, h, rfl⟩)) _ (haO n)⟩

/-- A zero-dimensional set contains no nontrivial connected set. -/
theorem subsingleton_of_zero {X : Type} [TopologicalSpace X] [T1Space X] {S K : Set X}
    (hS : SmallInductiveDimLe 0 S) (hK : IsPreconnected K) (hKS : K ⊆ S) : K.Subsingleton := by
  intro x hx y hy
  by_contra hxy
  obtain ⟨V, hV, hxV, hVy, hfr⟩ := hS ⟨x, hKS hx⟩ {⟨y, hKS hy⟩}ᶜ isOpen_compl_singleton
    fun h ↦ hxy (congrArg Subtype.val h)
  have hc : IsClopen V := isClopen_iff_frontier_eq_empty.2 hfr
  have hK' : IsPreconnected (((↑) : S → X) ⁻¹' K) :=
    IsInducing.subtypeVal.isPreconnected_image.1 (by
      rwa [Subtype.image_preimage_coe, inter_eq_right.2 hKS])
  exact hVy (hK'.subset_isClopen hc ⟨⟨x, hKS hx⟩, hx, hxV⟩ (show (⟨y, hKS hy⟩ : S) ∈ _ from hy)) rfl

theorem limit_mem_closure {k : ℕ}
    (hu : ∀ V : Set I, IsOpen V → V.Nonempty → ∃ᶠ n in atTop, u (2 * n + k) ∈ V)
    {i : Seqs I} {W : Set (Total u)}
    (hW : ∀ n, block (arcMap u) i (isolatedPt u (2 * n + k)) ∈ W) (s : I) :
    block (arcMap u) i (limitPt u s) ∈ closure W := by
  refine mem_closure_iff.2 fun G hG hs ↦ ?_
  obtain ⟨O, E, hO, hsO, -, hE⟩ :=
    exists_nhds (hG.preimage (continuous_block (continuous_arcMap u) i)) hs
  have hE' : ∀ᶠ n in atTop, 2 * n + k ∉ E := by
    have h : Tendsto (fun n ↦ 2 * n + k) atTop atTop :=
      tendsto_atTop_mono (fun n ↦ (by omega : n ≤ 2 * n + k)) tendsto_id
    rw [← Nat.cofinite_eq_atTop] at h
    nth_rw 1 [Nat.cofinite_eq_atTop] at h
    exact h.eventually E.finite_toSet.compl_mem_cofinite
  obtain ⟨n, hn, hnE⟩ := ((hu O hO ⟨s, hsO⟩).and_eventually hE').exists
  exact ⟨_, hE _ hnE () hn, hW n⟩

theorem not_smallInductiveDimLe
    (hu : ∀ (k : ℕ) (V : Set I), IsOpen V → V.Nonempty → ∃ᶠ n in atTop, u (2 * n + k) ∈ V) :
    ¬ SmallInductiveDimLe 1 (Total u) := by
  classical
  intro h
  have hc : Continuous fun z : Total u ↦ ((proj (arcMap u) z : I) : ℝ) :=
    continuous_subtypeVal.comp (continuous_proj _)
  obtain ⟨W, hW, h0, hWU, hfr⟩ := h (base (arcMap u) 0)
    {z : Total u | ((proj (arcMap u) z : I) : ℝ) < 1 / 2} (isOpen_lt hc continuous_const) (by simp)
  let V := (closure W)ᶜ
  have hV : IsOpen V := isClosed_closure.isOpen_compl
  have hWV : Disjoint W V := disjoint_compl_right.mono_left subset_closure
  have hfrW : ∀ z, z ∉ W → z ∉ V → z ∈ frontier W := fun z h h' ↦ by
    rw [hW.frontier_eq]
    exact ⟨not_not.1 h', h⟩
  let W₀ := base (arcMap u) ⁻¹' W
  let V₀ := base (arcMap u) ⁻¹' V
  have h1 : (1 : I) ∈ V₀ := fun h ↦ by
    have h' : closure W ⊆ {z : Total u | ((proj (arcMap u) z : I) : ℝ) ≤ 1 / 2} :=
      closure_minimal (hWU.trans fun z hz ↦ (show _ < _ from hz).le)
        (isClosed_le hc continuous_const)
    have := h' h
    norm_num [mem_ofPred_eq] at this
  by_cases hd : closure W₀ ∪ closure V₀ = univ
  · obtain ⟨c, -, hcW, hcV⟩ := isPreconnected_closed_iff.1 (isPreconnected_univ (α := I)) _ _
      isClosed_closure isClosed_closure hd.symm.subset ⟨0, trivial, subset_closure h0⟩
      ⟨1, trivial, subset_closure h1⟩
    obtain ⟨x, hx, hxc⟩ := mem_closure_iff_seq_limit.1 hcW
    obtain ⟨y, hy, hyc⟩ := mem_closure_iff_seq_limit.1 hcV
    obtain ⟨i, hi⟩ := exists_copy_arc u (hxc.if' (p := Even) hyc)
      (W := fun n ↦ if Even n then W else V)
      (fun n ↦ by split_ifs <;> assumption) fun n ↦ by
        split_ifs
        exacts [hx n, hy n]
    have hcl : ∀ s, block (arcMap u) i (limitPt u s) ∈ frontier W := by
      intro s
      have h2 : block (arcMap u) i (limitPt u s) ∈ closure W :=
        limit_mem_closure u (k := 0) (hu 0) (fun n ↦ by simpa using hi (2 * n)) s
      have h3 : block (arcMap u) i (limitPt u s) ∈ closure V :=
        limit_mem_closure u (k := 1) (hu 1) (fun n ↦ by
          have h := hi (2 * n + 1)
          rwa [ite_eq_right (by simp)] at h) s
      exact hfrW _ (disjoint_right.1 (hWV.symm.closure_left hW) · h3) fun h ↦ h h2
    have hK := subsingleton_of_zero hfr
      (isPreconnected_range ((continuous_block (continuous_arcMap u) i).comp (continuous_base _)))
      (range_subset_iff.2 hcl)
    exact zero_ne_one (base_injective _ (block_injective _ i (hK ⟨0, rfl⟩ ⟨1, rfl⟩)))
  · have : LocallyConnectedSpace I := locallyConnectedSpace_of_orderTopology
    obtain ⟨x, hx⟩ := (ne_univ_iff_exists_notMem _).1 hd
    let O := (closure W₀ ∪ closure V₀)ᶜ
    have hO : IsOpen O := (isClosed_closure.union isClosed_closure).isOpen_compl
    let K := connectedComponentIn O x
    have hKO : K ⊆ O := connectedComponentIn_subset _ _
    have hK := subsingleton_of_zero hfr (isPreconnected_connectedComponentIn.image _
      (continuous_base (arcMap u)).continuousOn) (S := frontier W) (K := base _ '' K) (by
        rintro _ ⟨y, hy, rfl⟩
        exact hfrW _ (fun h ↦ hKO hy (Or.inl (subset_closure h)))
          fun h ↦ hKO hy (Or.inr (subset_closure h)))
    have hxK : x ∈ K := mem_connectedComponentIn hx
    have hKx : K = {x} := Subset.antisymm
      (fun y hy ↦ base_injective _ (hK ⟨y, hy, rfl⟩ ⟨x, hxK, rfl⟩)) (singleton_subset_iff.2 hxK)
    exact not_isOpen_singleton x (hKx ▸ hO.connectedComponentIn)

/-! ### The answer -/

/-- The rational points of the interval. -/
noncomputable def ratPt (q : ℚ) : I := projIcc 0 1 zero_le_one (q : ℝ)

theorem ratPt_rational (q : ℚ) : ∃ r : ℚ, (ratPt q : ℝ) = r :=
  ⟨max 0 (min 1 q), by simp [ratPt, coe_projIcc]⟩

theorem denseRange_ratPt : DenseRange ratPt :=
  (projIcc_surjective _).denseRange.comp Rat.denseRange_cast continuous_projIcc

theorem exists_enumeration : ∃ u : ℕ → I, (∀ n, ∃ q, u n = ratPt q) ∧
    ∀ (k : ℕ) (V : Set I), IsOpen V → V.Nonempty → ∃ᶠ n in atTop, u (2 * n + k) ∈ V := by
  obtain ⟨e, he⟩ := exists_surjective_nat ℚ
  refine ⟨fun n ↦ ratPt (e (n / 2)), fun n ↦ ⟨_, rfl⟩, fun k V hV hVn ↦ ?_⟩
  have hinf : {n | ratPt (e n) ∈ V}.Infinite := by
    intro hfin
    have hd : DenseRange fun n ↦ ratPt (e n) := by
      rw [DenseRange, show range (fun n ↦ ratPt (e n)) = range ratPt from he.range_comp ratPt]
      exact denseRange_ratPt
    obtain ⟨_, hx, ⟨n, rfl⟩, hn⟩ :=
      (Dense.sdiff_finite hd (hfin.image fun n ↦ ratPt (e n))).inter_open_nonempty V hV hVn
    exact hn ⟨n, hx, rfl⟩
  refine frequently_atTop.2 fun N ↦ ?_
  obtain ⟨m, hm, hmN⟩ := hinf.exists_gt (N + k / 2)
  refine ⟨m - k / 2, by omega, ?_⟩
  have : (2 * (m - k / 2) + k) / 2 = m := by omega
  dsimp only
  rwa [this]

/-- A dense set of irrational numbers. -/
def shift (c : ℝ) : Set ℝ := range fun q : ℚ ↦ (q : ℝ) + c

theorem dense_shift (c : ℝ) : Dense (shift c) :=
  (Homeomorph.addRight c).surjective.denseRange.comp Rat.denseRange_cast
    (Homeomorph.addRight c).continuous

theorem exists_space : ∃ (X : Type) (_ : TopologicalSpace X) (A B : Set X),
    CompactSpace X ∧ T2Space X ∧ A ∪ B = univ ∧ LargeInductiveDimLe 0 A ∧
      LargeInductiveDimLe 0 B ∧ LargeInductiveDimLe 2 X ∧ ¬ SmallInductiveDimLe 1 X := by
  obtain ⟨u, huq, hu⟩ := exists_enumeration
  have hs : Irrational √2 := irrational_sqrt_two
  have h2 : Irrational (√2 + √2) := by
    have := hs.ratCast_mul (q := 2) (by norm_num)
    convert this using 1
    push_cast
    ring
  have key : ∀ c, Irrational c → LargeInductiveDimLe 0 (part u {x : I | (x : ℝ) ∉ shift c}) := by
    refine fun c hc ↦ (splits_part u (refines_of_dense (dense_shift c)) fun n ↦ ?_)
      |>.largeInductiveDimLe
    rintro ⟨q, hq⟩
    obtain ⟨q', hq'⟩ := huq n
    obtain ⟨r, hr⟩ := ratPt_rational q'
    refine hc ⟨r - q, ?_⟩
    dsimp only at hq
    rw [hq', hr] at hq
    push_cast
    linarith
  refine ⟨Total u, inferInstance, part u {x : I | (x : ℝ) ∉ shift √2},
    part u {x : I | (x : ℝ) ∉ shift (√2 + √2)}, inferInstance, inferInstance,
    part_union u ?_, key _ hs, key _ h2, largeInductiveDimLe_total u,
    not_smallInductiveDimLe u hu⟩
  refine eq_univ_of_forall fun x ↦ ?_
  by_contra h
  rw [mem_union, not_or] at h
  obtain ⟨⟨q, hq⟩, ⟨r, hr⟩⟩ := And.intro (not_not.1 h.1) (not_not.1 h.2)
  dsimp only at hq hr
  refine hs ⟨q - r, ?_⟩
  push_cast
  linarith

/-- There is a normal space with `ind X = 2` which is the union of two subspaces with
`Ind = 0`. -/
theorem op3345 : Opit2Ch57To70.ChatyrkoNormalUnionTwoZeroDimSmallIndTwo := by
  obtain ⟨X, _, A, B, _, _, h, hA, hB, h2, h1⟩ := exists_space
  exact ⟨X, _, A, B, inferInstance, inferInstance, h, hA, hB,
    smallInductiveDimLe_of_largeInductiveDimLe h2, h1⟩

/-- There is a normal space with `Ind X = 2` which is the union of two subspaces with
`Ind = 0`. -/
theorem op2018 : ContinuaAndDimension.NormalUnionTwoZeroDimLargeIndTwo := by
  obtain ⟨X, _, A, B, _, _, h, hA, hB, h2, h1⟩ := exists_space
  exact ⟨X, _, inferInstance, inferInstance, h2,
    fun h ↦ h1 (smallInductiveDimLe_of_largeInductiveDimLe h), A, B, h, hA, hB⟩

end TopologyByExample.OpenProblems.Resolved.NormalUnion
