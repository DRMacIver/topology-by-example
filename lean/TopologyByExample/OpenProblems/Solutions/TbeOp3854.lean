/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3854.Space
public import TopologyByExample.OpenProblems.Solutions.TbeOp3854.Domain
public import Mathlib.Analysis.Real.Cardinality

/-!
# TBE-OP-3854

The domain `Dom Burke` of nonempty compact subsets (and the whole space) of the variant of Burke's
space, ordered by reverse inclusion, is a Scott domain whose maximal elements (the singletons)
form a `G_δ` set in the Scott topology, but which carries no measurement with kernel the maximal
elements. This answers the question of Martin, Mislove and Reed, with measurements in Martin's
sense (see the last section).

The `G_δ` property: the maximal elements are the intersection over `n` of the Scott open sets of
elements contained in some `{inr r}` or some basic neighbourhood `bnbd A (1 / (n + 1))`.

No measurement: from a measurement `μ`, each `inr r` gets a radius `ε r > 0` such that elements
containing `inr r` of measure below `ε r` are `{inr r}`. Some infinite bounded set of reals has
radii bounded below by `1 / (n + 1)`; it contains an admissible set, which meets some member `A`
of the family infinitely. A compact element containing `inl A` of measure below `1 / (n + 1)`
is open, hence contains some such `inr r`, and must then be `{inr r}`: a contradiction.

## Source and provenance

The answer, and the idea of the example, are those of H. Bennett and D. Lutzer, *Measurements
and `G_δ`-subsets of domains*, Canad. Math. Bull. 54 (2011), 193–206,
doi:10.4153/CMB-2010-104-3, Example 4.2 (pp. 199–200), which uses a space of D. K. Burke and the
domain of its nonempty compact subsets; the paper was read in full. The question is the one of
Martin, Mislove and Reed as quoted on p. 194 of that paper (the chapter of *Recent Progress in
General Topology II* where it was posed, Burke's paper and Martin's papers were not consulted).
Departures, which are the agents' own: the space is a variant (admissible sets of reals
converging to an outside point, instead of subsets of the Cantor set with a unique cluster
point); the least element of the domain is the whole space, so the domain is bounded complete as
the statement requires (the paper notes, §2, that a least element may be adjoined without
changing the maximal elements); and the non-existence of a measurement is proved directly here
rather than through the paper's Lemma 4.1 and Burke's proof that his space is not developable,
neither of which is used.

On the notion of measurement. The statement uses K. Martin's definition: a Scott-continuous map
to `[0, ∞)` with the reverse order, vanishing exactly on the maximal elements, such that for each
maximal `d` and each Scott open `U ∋ d` some `ε > 0` has every `a ≤ d` with `μ a < ε` in `U`.
Bennett and Lutzer state a different second clause, which they attribute to the source of the
question: if `μ x = 0` and `(p n)` is a sequence of elements way below `x` with `μ (p n) → 0`,
then the `p n` form a directed set with supremum `x`. The two clauses differ, and neither is
used here as implying the other. Only the statement with Martin's clause is proved here. The
same construction also defeats the other clause: in the argument below, the radius at an
isolated point `inr r` comes from Martin's clause, and it comes equally from the sequence clause,
because every element below the compact element `{inr r}` is way below it; this remark is not
formalized. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3854

/-- The Scott open set `O n` whose intersection over `n` is the set of maximal elements. -/
def scottO (n : ℕ) : Set (Dom Burke) :=
  (⋃ r : ℝ, {d | single (Sum.inr r) ≤ d}) ∪
    ⋃ A : Idx, {d | ofCompact (bnbd A (1 / (n + 1))) ⟨Sum.inl A, mem_insert _ _⟩
      (isCompact_bnbd A _) ≤ d}

/-- Each `scottO n` is Scott open. -/
theorem isScottOpen_scottO (n : ℕ) : @IsOpen (Dom Burke) (scottTop (Dom Burke)) (scottO n) := by
  let := scottTop (Dom Burke)
  refine (isOpen_iUnion fun r => ?_).union (isOpen_iUnion fun A => ?_)
  · refine isScottOpen_Ici (isCompactEl_of_isOpen ?_)
    exact isOpen_iff.2 fun A hA => absurd hA (by simp [single])
  · exact isScottOpen_Ici (isCompactEl_of_isOpen (isOpen_bnbd A Nat.one_div_pos_of_nat))

/-- If an element lies in every basic neighbourhood `bnbd A (1 / (n + 1))` for some `A`
depending on `n`, it is a subsingleton. -/
theorem subsingleton_of_forall_bnbd {K : Set Burke}
    (h : ∀ n : ℕ, ∃ A : Idx, K ⊆ bnbd A (1 / (n + 1))) : K.Subsingleton := by
  choose B hB using h
  -- `inl A` and `inr r` cannot both lie in `K`.
  have mixed : ∀ (A : Idx) (r : ℝ), Sum.inl A ∈ K → Sum.inr r ∈ K → False := by
    intro A r hA hr
    have hBA : ∀ n, B n = A := fun n => (inl_mem_bnbd_iff.1 (hB n hA)).symm
    have hrA : r ∈ A.val := by simpa [hBA 0] using (inr_mem_bnbd (hB 0 hr)).1
    have hr : r = lim A := by
      refine eq_of_forall_dist_le fun ε hε => ?_
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
      have := (inr_mem_bnbd (hB n hr)).2
      rw [hBA n] at this
      linarith
    exact lim_not_mem A (hr ▸ hrA)
  intro x hx y hy
  rcases x with A | r <;> rcases y with A' | r'
  · have h1 := inl_mem_bnbd_iff.1 (hB 0 hx)
    have h2 := inl_mem_bnbd_iff.1 (hB 0 hy)
    rw [h1, h2]
  · exact (mixed A r' hx hy).elim
  · exact (mixed A' r hy hx).elim
  · congr 1
    refine eq_of_forall_dist_le fun ε hε => ?_
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
    have h1 := (inr_mem_bnbd (hB n hx)).2
    have h2 := (inr_mem_bnbd (hB n hy)).2
    have := dist_triangle_right r r' (lim (B n))
    linarith

/-- The maximal elements are the intersection of the sets `scottO n`. -/
theorem maxD_eq_iInter_scottO : maxD (Dom Burke) = ⋂ n, scottO n := by
  ext d
  rw [mem_maxD_iff, mem_iInter]
  constructor
  · intro hd n
    obtain ⟨x, hx⟩ := d.property.1
    have hdx : d.val = {x} := hd.eq_singleton_of_mem hx
    rcases x with A | r
    · refine Or.inr (mem_iUnion.2 ⟨A, ?_⟩)
      change d.val ⊆ bnbd A _
      rw [hdx]
      exact singleton_subset_iff.2 (mem_insert _ _)
    · refine Or.inl (mem_iUnion.2 ⟨r, ?_⟩)
      change d.val ⊆ {Sum.inr r}
      rw [hdx]
  · intro hd
    by_cases hsing : ∃ r : ℝ, d.val ⊆ {Sum.inr r}
    · obtain ⟨r, hr⟩ := hsing
      exact subsingleton_singleton.anti hr
    · push Not at hsing
      refine subsingleton_of_forall_bnbd fun n => ?_
      rcases hd n with h | h
      · obtain ⟨r, hr⟩ := mem_iUnion.1 h
        exact (hsing r hr).elim
      · obtain ⟨A, hA⟩ := mem_iUnion.1 h
        exact ⟨A, hA⟩

/-- The maximal elements of the domain of compact subsets of Burke's space form a `G_δ` set in
the Scott topology. -/
theorem isGδ_maxD : @IsGδ (Dom Burke) (scottTop (Dom Burke)) (maxD (Dom Burke)) := by
  let := scottTop (Dom Burke)
  rw [maxD_eq_iInter_scottO]
  exact IsGδ.iInter_of_isOpen isScottOpen_scottO

/-- There is no measurement on the domain whose kernel is the set of maximal elements. -/
theorem not_exists_maxMeasurement : ¬ ∃ μ : Dom Burke → ℝ, IsMaxMeasurement μ := by
  rintro ⟨μ, -, -, hcont, hker, hmeas⟩
  have hsep : ∀ K : Set Burke, IsCompact K → ∀ x ∉ K,
      ∃ V : Set Burke, IsCompact V ∧ IsOpen V ∧ K ⊆ V ∧ x ∉ V :=
    fun _ hK _ hx => exists_compact_open_sep hK hx
  have hinr : ∀ r : ℝ, IsOpen ({Sum.inr r} : Set Burke) :=
    fun r => isOpen_iff.2 fun A hA => absurd hA (by simp)
  -- (a) small compact elements below each singleton
  have ha : ∀ (x : Burke) (ε : ℝ), 0 < ε →
      ∃ k : Dom Burke, IsCompactEl k ∧ x ∈ k.val ∧ μ k < ε := by
    intro x ε hε
    obtain ⟨hdir, hsup⟩ := algebraic hsep (single x)
    obtain ⟨k, ⟨hk, hkx⟩, hμ⟩ := hcont _ _ hdir hsup ε hε
    rw [(hker _).2 (single_mem_maxD x), zero_add] at hμ
    exact ⟨k, hk, hkx rfl, hμ⟩
  -- (b) the radius at each isolated point
  have hb : ∀ r : ℝ, ∃ ε : ℝ, 0 < ε ∧ ∀ a : Dom Burke, Sum.inr r ∈ a.val → μ a < ε →
      a.val ⊆ {Sum.inr r} := by
    intro r
    obtain ⟨ε, hε, h⟩ := hmeas _ (single_mem_maxD (Sum.inr r)) {d | single (Sum.inr r) ≤ d}
      (isScottOpen_Ici (isCompactEl_of_isOpen (hinr r)))
      (show single (Sum.inr r) ≤ single (Sum.inr r) from le_rfl)
    exact ⟨ε, hε, fun a hra hμ => h a (singleton_subset_iff.2 hra) hμ⟩
  choose ε hε hεU using hb
  -- (c) an infinite bounded set of reals with radii bounded below
  let Z : ℕ × ℕ → Set ℝ := fun p => {r ∈ Icc (-(p.2 : ℝ)) p.2 | 1 / (p.1 + 1 : ℝ) < ε r}
  have hZ : ∃ p, (Z p).Infinite := by
    by_contra! hfin
    refine Cardinal.not_countable_real ((countable_iUnion fun p => (hfin p).countable).mono ?_)
    intro r _
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (hε r)
    obtain ⟨m, hm⟩ := exists_nat_ge |r|
    exact mem_iUnion.2 ⟨(n, m), ⟨abs_le.1 hm, hn⟩⟩
  obtain ⟨⟨n, m⟩, hinf⟩ := hZ
  -- (d) an admissible subset
  obtain ⟨B, hBZ, hB⟩ := exists_admissible_subset hinf
    (isBounded_Icc (-(m : ℝ)) m |>.subset fun _ h => h.1)
  -- (e) the contradiction
  obtain ⟨A, hA, hAB⟩ := fam_maximal B hB
  let A' : Idx := ⟨A, hA⟩
  obtain ⟨k, hk, hAk, hμk⟩ := ha (Sum.inl A') (1 / (n + 1)) Nat.one_div_pos_of_nat
  have hfin := finite_of_isOpen (isOpen_of_isCompactEl hsep hk) hAk
  obtain ⟨r, ⟨hrA, hrB⟩, hrk⟩ := (hAB.sdiff hfin).nonempty
  have hrk' : Sum.inr r ∈ k.val := by
    by_contra h
    exact hrk ⟨hrA, h⟩
  have hsub := hεU r k hrk' (hμk.trans (hBZ hrB).2)
  simpa using hsub hAk

/-- TBE-OP-3854 (Martin–Mislove–Reed): there is a Scott domain whose maximal elements form a
`G_δ` set in the Scott topology but which has no measurement (in Martin's sense) with kernel the
maximal elements. -/
theorem proved : RecentProgress2.MartinReedScottDomainGDeltaMaximalNoMeasurement :=
  of_structured (Dom Burke) dcpo boundedComplete
    (algebraic fun _ hK _ hx => exists_compact_open_sep hK hx) isGδ_maxD
    not_exists_maxMeasurement

end TopologyByExample.OpenProblems.Solutions.TbeOp3854
