/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSubsetOrder.Coded
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Cardinals.Basic
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Covering, separation and convergence in the coded space

Real functions are constant on the connected ordered part. Their values on any infinite set
of isolated points come arbitrarily close to this constant, since a translate of the labels
contains any prescribed countable set. A countably infinite set of isolated points is a
cozero set, but any cozero complement would have to be the support of a function bounded
away from zero on an infinite set.

The left coordinates divide the lowest level into relatively open pieces. The cover by
neighbourhoods of these pieces rules out weak Lindelöfness and meta-Lindelöfness, and one
point from each piece gives an uncountable closed discrete set. The two kinds of control on
right coordinates prevent a well-ordered net from converging from a grid of two-element sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology TopologicalSpace Filter
open scoped symmDiff Cardinal

namespace TopologyByExample.FiniteSubsetOrder.Coded

variable {I : Type} [LinearOrder I] [Coding I]

/-! ### Real functions -/

omit [Coding I] in
/-- A function agreeing on comparable points is constant on the ordered set. -/
theorem eq_of_comparable {A : Type*} (F : Point I → A) (h : ∀ p q, p ≤ q → F p = F q)
    (p q : Point I) : F p = F q := by
  suffices hs : ∀ (x : Subsets I) k, F ⟨x, k⟩ = F ⟨∅, 0⟩ from (hs p.set p.level).trans
    (hs q.set q.level).symm
  have hlev (x : Subsets I) (k : Fin 4) : F ⟨x, k⟩ = F ⟨x, 0⟩ :=
    (h _ _ (Point.same_le x (Fin.zero_le k))).symm
  intro x k
  rw [hlev]
  induction x using Finset.induction_on with
  | empty => rfl
  | insert a x ha ih =>
    rw [← ih]
    have hd : insert a x ∆ x = {a} := by
      ext y
      by_cases hy : y = a <;> simp_all [Finset.mem_symmDiff]
    rcases a with i | j
    · rw [← hlev x 2]
      exact h _ _ (Or.inr ⟨show (0 : Fin 4) < 2 by decide, Or.inr (Or.inl ⟨rfl, le_rfl, i, hd⟩)⟩)
    · rw [← hlev _ 1, ← hlev x 3]
      exact h _ _ (Or.inr ⟨show (1 : Fin 4) < 3 by decide,
        Or.inr (Or.inr (Or.inl ⟨le_rfl, rfl, j, hd⟩))⟩)

/-- Any infinite set of isolated points meets every open set containing the ordered part. -/
theorem exists_isolated_mem {E : Set (Subsets I)} (hE : E.Infinite) {U : Set (Coded I)}
    (hU : IsOpen U) (h : ∀ p, ordered p ∈ U) : ∃ e ∈ E, isolated e ∈ U := by
  obtain ⟨M, hME, hMc, hM⟩ := hE.exists_subset_countable_infinite
  obtain ⟨i, hi, hib⟩ : ∃ i, Coding.code i = M ∧ i ∉ {i | ∃ c ∈ M, Sum.inl i ∈ c} := by
    by_contra! hall
    exact Coding.uncountable_fibre M hMc ((countable_left hMc).mono hall)
  have hin : ∀ e ∈ M, ({Sum.inl i} : Subsets I) ∆ e ∈ labels I := by
    intro e he
    have hie : Sum.inl i ∉ e := fun h ↦ hib ⟨e, he, h⟩
    have hins : ({Sum.inl i} : Subsets I) ∆ e = insert (Sum.inl i) e := by
      ext y
      by_cases hy : y = Sum.inl i <;> simp_all [Finset.mem_symmDiff]
    rw [hins]
    exact ⟨i, Finset.mem_insert_self _ _, by rwa [Finset.erase_insert hie, hi]⟩
  by_contra! hn
  refine hM ((((isOpen_iff.mp hU).2.2 {Sum.inl i} (h _)).image
    (({Sum.inl i} : Subsets I) ∆ ·)).subset fun e he ↦
      ⟨_, ⟨hin e he, ?_⟩, symmDiff_left_cancel' _ e⟩)
  rw [symmDiff_left_cancel']
  exact hn e (hME he)

/-- A continuous real function vanishing on infinitely many isolated points vanishes on the
ordered part. -/
theorem eq_zero_of_infinite {g : Coded I → ℝ} (hg : Continuous g) {E : Set (Subsets I)}
    (hE : E.Infinite) (h : ∀ e ∈ E, g (isolated e) = 0) (p : Point I) : g (ordered p) = 0 := by
  by_contra hne
  have hc (q : Point I) : g (ordered q) = g (ordered p) :=
    eq_of_comparable (fun p ↦ g (ordered p))
      (fun p q hpq ↦ ((specializes_iff.mpr hpq).map hg).eq.symm) q p
  obtain ⟨e, he, hm⟩ := exists_isolated_mem hE (isOpen_ne.preimage hg : IsOpen {x | g x ≠ 0})
    fun q ↦ by change g (ordered q) ≠ 0; rwa [hc]
  exact hm (h e he)

/-- A countably infinite set of isolated points is a cozero set without a cozero complement. -/
theorem not_cozeroComplemented [Uncountable I] : ¬CozeroComplementedSpace (Coded I) := by
  intro h
  have : Infinite I := inferInstance
  let e : ℕ ↪ Subsets I := (Infinite.natEmbedding I).trans
    ⟨fun i ↦ {Sum.inl i}, fun i j hij ↦ by simpa using hij⟩
  let f : Coded I → ℝ
    | ordered _ => 0
    | isolated d => extend e (fun n ↦ 1 / ((n : ℝ) + 1)) 0 d
  have hfe (n : ℕ) : f (isolated (e n)) = 1 / ((n : ℝ) + 1) := e.injective.extend_apply ..
  have hf0 {d : Subsets I} (hd : d ∉ range e) : f (isolated d) = 0 := extend_apply' _ _ _ hd
  have hf : Continuous f := by
    refine ⟨fun U hU ↦ ?_⟩
    by_cases h0 : (0 : ℝ) ∈ U
    · refine isOpen_of_cofinite (fun _ ↦ h0) ?_
      have hlim := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually (hU.mem_nhds h0)
      rw [← Nat.cofinite_eq_atTop, eventually_cofinite] at hlim
      refine (hlim.image e).subset fun d hd ↦ ?_
      by_cases hr : d ∈ range e
      · obtain ⟨n, rfl⟩ := hr
        exact ⟨n, fun h ↦ hd (by change f (isolated (e n)) ∈ U; rwa [hfe]), rfl⟩
      · exact absurd (by change f (isolated d) ∈ U; rwa [hf0 hr]) hd
    · have : f ⁻¹' U = isolated '' {d | f (isolated d) ∈ U} := by
        ext x
        rcases x with p | d
        · simpa using h0
        · simp
      rw [this]
      exact isOpen_isolated _
  obtain ⟨V, ⟨g, hg, hgV⟩, hd, hdense⟩ := h.out {x | f x ≠ 0} ⟨f, hf, by ext; simp⟩
  have hgV' (x : Coded I) : g x = 0 ↔ x ∉ V := by
    rw [← mem_compl_iff, ← hgV]
    rfl
  have hE (n : ℕ) : g (isolated (e n)) = 0 := (hgV' _).mpr fun hV ↦
    disjoint_left.mp hd (by change f (isolated (e n)) ≠ 0; rw [hfe]; positivity) hV
  have hzero := eq_zero_of_infinite hg (infinite_range_of_injective e.injective)
    (by rintro _ ⟨n, rfl⟩; exact hE n)
  have hne {d : Subsets I} (hr : d ∉ range e) : g (isolated d) ≠ 0 := by
    obtain ⟨x, hx, hx'⟩ := hdense.inter_open_nonempty _ (isOpen_singleton_isolated d) ⟨_, rfl⟩
    obtain rfl : x = isolated d := hx
    rcases hx' with hU | hV
    · exact absurd (hf0 hr) hU
    · exact fun h ↦ (hgV' _).mp h hV
  have hfin (n : ℕ) : {d | 1 / ((n : ℝ) + 1) ≤ |g (isolated d)|}.Finite := by
    by_contra hinf
    obtain ⟨d, hd, hd'⟩ := exists_isolated_mem hinf
      (isOpen_lt (continuous_abs.comp hg) continuous_const :
        IsOpen {x | |g x| < 1 / ((n : ℝ) + 1)})
      fun p ↦ by change |g (ordered p)| < _; rw [hzero, abs_zero]; positivity
    exact absurd hd' (not_lt_of_ge hd)
  have hcount : (univ : Set (Subsets I)).Countable := by
    refine ((countable_range e).union (countable_iUnion fun n ↦ (hfin n).countable)).mono
      fun d _ ↦ ?_
    by_cases hr : d ∈ range e
    · exact Or.inl hr
    · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.mpr (hne hr))
      exact Or.inr (mem_iUnion.mpr ⟨n, hn.le⟩)
  have : Countable (Subsets I) := countable_univ_iff.mp hcount
  exact not_countable (α := I) (Injective.countable
    (f := fun i ↦ ({Sum.inl i} : Subsets I)) fun i j hij ↦ by simpa using hij)

/-! ### Size and local connectedness -/

omit [Coding I] [LinearOrder I] in
/-- There are at least as many finite sets as indices. -/
theorem mk_le_subsets : #I ≤ #(Subsets I) :=
  Cardinal.mk_le_of_injective (f := fun i ↦ ({Sum.inl i} : Subsets I)) fun i j h ↦ by
    simpa using h

omit [Coding I] [LinearOrder I] in
/-- The space is at least as large as its index set. -/
theorem card_lt {κ : Cardinal} (h : κ < #I) : ¬#(Coded I) ≤ κ := by
  rw [not_le]
  exact h.trans_le (mk_le_subsets.trans (Cardinal.mk_le_of_injective
    (f := (isolated : Subsets I → Coded I)) fun _ _ h ↦ isolated.inj h))

/-- A dense set contains all the isolated points. -/
theorem density_lt {κ : Cardinal} (h : κ < #I) : ¬Cardinals.density (Coded I) ≤ κ := by
  rw [not_le]
  obtain ⟨D, hD, hc⟩ := Cardinals.exists_dense_mk_le_density (Coded I)
  refine h.trans_le (mk_le_subsets.trans (le_trans ?_ hc))
  have hm (d : Subsets I) : isolated d ∈ D := by
    obtain ⟨x, hx, hxD⟩ := hD.inter_open_nonempty _ (isOpen_singleton_isolated d) ⟨_, rfl⟩
    exact (show x = isolated d from hx) ▸ hxD
  exact Cardinal.mk_le_of_injective (f := fun d ↦ (⟨isolated d, hm d⟩ : D)) fun a b h ↦
    isolated.inj (congrArg Subtype.val h)

/-- Clopen isolated points accumulate at the ordered part. -/
theorem not_locallyConnected [Uncountable I] : ¬LocallyConnectedSpace (Coded I) := by
  intro h
  obtain ⟨V, -, hVo, hV, hVc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h (ordered ⟨∅, 2⟩) univ univ_mem
  have hex : ∃ d, isolated d ∈ V := by
    by_contra! hn
    have hfin := (isOpen_iff.mp hVo).2.2 ∅ hV
    have hinf : (labels I).Infinite := by
      intro hf
      have : {i : I | Coding.code i = {∅}} ⊆ {i | ∃ c ∈ labels I, Sum.inl i ∈ c} :=
        fun i hi ↦ ⟨{Sum.inl i}, ⟨i, by simp, by
          rw [show Coding.code i = {∅} from hi]; simp⟩, by simp⟩
      exact Coding.uncountable_fibre {∅} (countable_singleton _)
        ((countable_left hf.countable).mono this)
    exact hinf (hfin.subset fun s hs ↦ ⟨hs, hn _⟩)
  obtain ⟨d, hd⟩ := hex
  have hsub := hVc.isPreconnected.subset_isClopen
    ⟨isClosed_singleton_isolated d, isOpen_singleton_isolated d⟩ ⟨_, hd, rfl⟩
  exact absurd (hsub hV) (by simp)

/-! ### Neighbourhoods of the lowest level -/

/-- The points of the lowest level close to a given one, with all points elsewhere. -/
def close (x : Subsets I) (N : Set I) : Set (Coded I) :=
  {p | ∀ y, p = ordered ⟨y, 0⟩ → SameLeft x y ∧ ∀ n ∈ N, Sum.inr n ∈ y ↔ Sum.inr n ∈ x}

/-- These basic neighbourhoods are open. -/
theorem isOpen_close (x : Subsets I) {N : Set I} (hN : Small N) : IsOpen (close x N) := by
  refine ⟨fun p q hpq hp y hy ↦ ?_, fun y hy ↦ ⟨N, hN, fun z hz hn w hw ↦ ?_⟩,
    fun g _ ↦ by simp [close]⟩
  · obtain rfl := ordered.inj hy
    exact hp y (congrArg ordered (Point.eq_of_le_zero hpq rfl))
  · obtain rfl : z = w := congrArg Point.set (ordered.inj hw)
    obtain ⟨h1, h2⟩ := hy y rfl
    exact ⟨fun i ↦ (hz i).trans (h1 i), fun n hnN ↦ (hn n hnN).trans (h2 n hnN)⟩

/-- One point of the lowest level for each left index. -/
def leftPoint (i : I) : Coded I := ordered ⟨{Sum.inl i}, 0⟩

/-- The points indexed by single left elements form an uncountable closed discrete set. -/
theorem not_countableExtent [Uncountable I] :
    ¬∀ s : Set (Coded I), ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  intro h
  have hinj : Injective (leftPoint : I → Coded I) := fun i j hij ↦ by
    simpa [leftPoint] using hij
  obtain ⟨x, hx⟩ := h (range leftPoint) fun hc ↦
    not_countable (α := I) (countable_univ_iff.mp (by simpa using hc.preimage hinj))
  rw [accPt_iff_nhds] at hx
  rcases x with ⟨y, k⟩ | d
  · by_cases hk : k = 0
    · subst hk
      obtain ⟨_, ⟨hz, ⟨i, rfl⟩⟩, hne⟩ := hx _ ((isOpen_close y
        (small_of_finite (finite_right y))).mem_nhds fun z hz ↦ by
          obtain rfl : y = z := congrArg Point.set (ordered.inj hz)
          exact ⟨fun _ ↦ Iff.rfl, fun _ _ ↦ Iff.rfl⟩)
      obtain ⟨h1, h2⟩ := hz _ rfl
      refine hne (congrArg (fun s ↦ ordered ⟨s, 0⟩) ?_)
      ext (j | n)
      · exact h1 j
      · constructor
        · intro hn; simp at hn
        · exact fun hn ↦ (h2 n hn).mpr hn
    · obtain ⟨_, ⟨hz, ⟨i, rfl⟩⟩, -⟩ := hx _ ((isOpen_above (p := ⟨y, k⟩) hk).mem_nhds
        (Or.inl ⟨_, le_refl (_ : Point I), rfl⟩))
      rcases hz with ⟨q, hq, hqe⟩ | ⟨_, ⟨⟩⟩
      obtain rfl := ordered.inj hqe
      exact hk (congrArg Point.level (Point.eq_of_le_zero hq rfl))
  · obtain ⟨_, ⟨rfl, ⟨i, hi⟩⟩, -⟩ := hx _ ((isOpen_singleton_isolated d).mem_nhds rfl)
    simp [leftPoint] at hi

/-- The points above some point of the lowest level with given left elements. -/
def column (x : Subsets I) : Set (Coded I) :=
  {p | ∀ q, p = ordered q → ∃ y, SameLeft x y ∧ (⟨y, 0⟩ : Point I) ≤ q}

/-- Columns are open. -/
theorem isOpen_column (x : Subsets I) : IsOpen (column x) := by
  refine ⟨fun p q hpq hp r hr ↦ ?_, fun y hy ↦ ⟨∅, small_of_finite finite_empty,
    fun z hz _ r hr ↦ ?_⟩, fun g _ ↦ by simp [column]⟩
  · obtain rfl := ordered.inj hr
    obtain ⟨y, hy, hle⟩ := hp p rfl
    exact ⟨y, hy, hle.trans hpq⟩
  · obtain rfl := ordered.inj hr
    obtain ⟨w, hw, hle⟩ := hy _ rfl
    obtain rfl : w = y := congrArg Point.set (Point.eq_of_le_zero hle rfl)
    exact ⟨z, fun i ↦ (hz i).trans (hw i), le_rfl⟩

omit [Coding I] in
/-- Each point belongs to the column of its finite set. -/
theorem ordered_mem_column (x : Subsets I) (k : Fin 4) : ordered ⟨x, k⟩ ∈ column x := by
  intro q hq
  obtain rfl := ordered.inj hq
  exact ⟨x, fun _ ↦ Iff.rfl, Point.same_le x (Fin.zero_le k)⟩

omit [Coding I] in
/-- Every point belongs to a column. -/
theorem exists_mem_column (p : Coded I) : ∃ x, p ∈ column x := by
  rcases p with ⟨x, k⟩ | d
  · exact ⟨x, ordered_mem_column x k⟩
  · exact ⟨∅, fun q hq ↦ by simp at hq⟩

/-- The top level consists of isolated points. -/
theorem isOpen_singleton_top (x : Subsets I) : IsOpen {(ordered ⟨x, 3⟩ : Coded I)} := by
  refine ⟨?_, ?_, ?_⟩
  · rintro p q h hp
    obtain rfl := ordered.inj hp
    refine congrArg ordered (Point.le_of_level_eq h ?_).symm
    exact le_antisymm (h.eq_or_lt.elim (fun e ↦ by rw [← e]) fun h ↦ (Point.level_lt h).le)
      (Fin.le_last _)
  · intro y hy
    exact absurd (congrArg Point.level (ordered.inj hy)) (show (0 : Fin 4) ≠ 3 by decide)
  · intro y hy
    exact absurd (congrArg Point.level (ordered.inj hy)) (show (2 : Fin 4) ≠ 3 by decide)

/-- Countably many columns do not have dense union. -/
theorem not_weaklyLindelof [Uncountable I] : ¬WeaklyLindelofSpace (Coded I) := by
  intro h
  obtain ⟨s, hs, hd⟩ := WeaklyLindelofSpace.elim (fun x : Subsets I ↦ column x) isOpen_column
    exists_mem_column
  obtain ⟨i, j, hij, hn⟩ := exists_new_pair hs
  obtain ⟨p, hp, hp'⟩ := hd.inter_open_nonempty _
    (isOpen_singleton_top {Sum.inl i, Sum.inl j}) ⟨_, rfl⟩
  obtain ⟨x, hx, hpx⟩ := mem_iUnion₂.mp hp'
  obtain ⟨y, hy, hle⟩ := hpx _ hp
  refine hij ((zero_le_iff.mp hle).left_unique ?_ ?_)
  · simp [Finset.mem_symmDiff, hy i, (hn x hx).1]
  · simp [Finset.mem_symmDiff, hy j, (hn x hx).2]

/-- One point lies above uncountably many columns, which no refinement can combine. -/
theorem not_metaLindelof [Uncountable I] : ¬MetaLindelofSpace (Coded I) := by
  intro h
  obtain ⟨V, hV, hc⟩ := h.refineCover (range fun x : Subsets I ↦ column x)
    (forall_mem_range.mpr isOpen_column) (by
      rw [sUnion_range]
      exact eq_univ_of_forall fun p ↦ mem_iUnion.mpr (exists_mem_column p))
  have hex (i : I) : ∃ v ∈ V 0, leftPoint i ∈ v := by
    have : leftPoint i ∈ ⋃₀ V 0 := by rw [(hV 0).cover]; trivial
    exact this
  choose v hv hiv using hex
  have hmem (i : I) : ordered ⟨∅, 3⟩ ∈ v i :=
    (isOpen_iff.mp ((hV 0).isOpen _ (hv i))).1 _ _
      (zero_le_iff.mpr (Or.inr (Or.inl
        ⟨rfl, show (2 : Fin 4) ≤ 3 by decide, i, symmDiff_bot _⟩))) (hiv i)
  have hinj : Injective v := by
    intro i j hij
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := (hV 0).refines _ (hv i)
    obtain ⟨y, hy, hle⟩ := hx (hiv i) _ rfl
    obtain ⟨z, hz, hle'⟩ := hx (hij ▸ hiv j) _ rfl
    obtain rfl : y = {Sum.inl i} := congrArg Point.set (Point.eq_of_le_zero hle rfl)
    obtain rfl : z = {Sum.inl j} := congrArg Point.set (Point.eq_of_le_zero hle' rfl)
    have := (hz i).mpr ((hy i).mp (by simp))
    simpa using this
  have hcount := (hc (ordered ⟨∅, 3⟩)).mono
    (show range v ⊆ {w ∈ V 0 | ordered ⟨∅, 3⟩ ∈ w} from
      range_subset_iff.mpr fun i ↦ ⟨hv i, hmem i⟩)
  exact not_countable (α := I) (countable_univ_iff.mp (by simpa using hcount.preimage hinj))

/-- A grid of two-element sets accumulates at a point to which none of its well-ordered nets
converges. -/
theorem not_radial [Uncountable I] : ¬RadialSpace (Coded I) := by
  intro h
  let A : Set (Coded I) := {p | ∃ n ∈ (Coding.rare : Set I), ∃ j ∉ (Coding.rare : Set I),
    p = ordered ⟨{Sum.inr n, Sum.inr j}, 0⟩}
  have hcl : ordered ⟨∅, 0⟩ ∈ closure A := by
    rw [mem_closure_iff]
    intro U hU h0
    obtain ⟨N, hN, hNU⟩ := (isOpen_iff.mp hU).2.1 _ h0
    obtain ⟨n, hn, hnN⟩ := (Coding.infinite_rare (I := I)).exists_notMem_finite hN.2
    obtain ⟨j, hj⟩ := exists_notMem_of_countable (hN.1.union (Coding.countable_rare (I := I)))
    simp only [mem_union, not_or] at hj
    refine ⟨_, hNU {Sum.inr n, Sum.inr j} (fun i ↦ by simp) (fun m hm ↦ ?_), n, hn, j, hj.2, rfl⟩
    have h1 : m ≠ n := by rintro rfl; exact hnN ⟨hm, hn⟩
    have h2 : m ≠ j := by rintro rfl; exact hj.1 hm
    simp [h1, h2]
  obtain ⟨S, hne, _, _, hSA, ht⟩ := h.out A _ hcl
  have hev {N : Set I} (hN : Small N) : ∃ a : S, ∀ b ≥ a, b.val ∈ close ∅ N := by
    refine eventually_atTop.mp (ht.eventually ((isOpen_close ∅ hN).mem_nhds fun z hz ↦ ?_))
    obtain rfl : ∅ = z := congrArg Point.set (ordered.inj hz)
    exact ⟨fun _ ↦ Iff.rfl, fun _ _ ↦ Iff.rfl⟩
  choose β hβ using fun n : (Coding.rare : Set I) ↦ hev (small_of_finite (finite_singleton n.val))
  have hform (a : S) := hSA a.prop
  choose r hr c hcr hrc using hform
  have hnot (a : S) : ∃ n, a < β n := by
    by_contra! hall
    have := ((hβ ⟨r a, hr a⟩ a (hall _)) _ (hrc a)).2 _ rfl
    simp at this
  let N : Set I := range fun n ↦ c (β n)
  have : Countable (Coding.rare : Set I) := (Coding.countable_rare (I := I)).to_subtype
  have hN : Small N := ⟨countable_range _, by
    convert finite_empty
    refine eq_empty_of_forall_notMem ?_
    rintro _ ⟨⟨n, rfl⟩, h⟩
    exact hcr _ h⟩
  obtain ⟨γ, hγ⟩ := hev hN
  obtain ⟨n, hn⟩ := hnot γ
  have := ((hγ (β n) hn.le) _ (hrc (β n))).2 _ ⟨n, rfl⟩
  simp at this

end TopologyByExample.FiniteSubsetOrder.Coded
