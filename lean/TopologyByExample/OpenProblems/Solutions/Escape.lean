/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.Spaces.OmegaOne

/-!
# Sequentially compact factors with a prescribed missing ultrafilter limit

A formalisation of the known CH counterexample (the negative direction under CH) related to
TBE-OP-0011, due to
J. E. Vaughan, *Products of perfectly normal, sequentially compact spaces*,
J. London Math. Soc. (2) 14 (1976), 517–520, doi:10.1112/jlms/s2-14.3.517.
We give a direct construction in a Boolean cube. This does not resolve TBE-OP-0011: we do not
address the ZFC question or consistency of the positive direction.

For each free ultrafilter on the naturals build a space whose distinguished sequence
cannot converge along it. Under CH, schedule the sequences of countable ordinals so
that each is treated at some stage above its range. At a stage where no previous
clopen set captures a subsequence, partition the previous points according to the
first clopen set in a countable enumeration containing them. A union of cells captures
a subsequence while still avoiding the ultrafilter.

Use the first clopen set hit infinitely often to extract a subsequence. Its
members agree eventually with the limit on each earlier coordinate. Each later
coordinate preserves convergence because membership of an earlier point in
its cell of the partition depends on only finitely many earlier coordinates.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

noncomputable section
open Set Filter Function Topology Cardinal
open scoped Ordinal

namespace TopologyByExample.OpenProblems.Solutions.Escape

private abbrev I := OmegaOne

private theorem schedule (ch : Cardinal.continuum.{0} = ℵ₁) :
    ∃ s : I → ℕ → I, ∀ u : ℕ → I, ∃ i, s i = u ∧ ∀ n, u n < i := by
  have hi : #I = 𝔠 := by
    change #(ω₁ : Ordinal.{0}).ToType = _
    rw [mk_toType, Ordinal.card_omega, ch]
  have he : #((ℕ → I) × I) = #I := by
    simp only [mk_prod, mk_arrow, lift_id, hi, mk_nat, continuum_power_aleph0,
      mul_eq_self aleph0_le_continuum]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  refine ⟨fun i ↦ (e.symm i).1, fun u ↦ ?_⟩
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_range u)
  have h : ∃ b, a < e (u, b) := by
    by_contra! h
    have hc : (range (fun b ↦ e (u, b))).Countable :=
      (OmegaOne.countable_Iic a).mono (by rintro _ ⟨b, rfl⟩; exact h b)
    exact not_countable_univ (α := I) ((hc.preimage
      (show Injective (fun b ↦ e (u, b)) from fun _ _ h ↦ (Prod.mk.inj (e.injective h)).2)).mono
        (fun x _ ↦ show e (u, x) ∈ range (fun b ↦ e (u, b)) from ⟨x, rfl⟩))
  obtain ⟨b, hb⟩ := h
  exact ⟨e (u, b), by simp, fun n ↦ lt_of_le_of_lt (ha (mem_range_self n)) hb⟩

private abbrev Free := {p : Ultrafilter ℕ // (p : Filter ℕ) ≤ atTop}

private theorem split (p : Ultrafilter ℕ) (v : ℕ → ℕ) (hv : Tendsto v atTop atTop) :
    ∃ D : Set ℕ, D ∉ p ∧ ∃ᶠ n in atTop, v n ∈ D := by
  obtain ⟨φ, hφ, h⟩ := strictMono_subseq_of_tendsto_atTop hv
  let D := range (fun k ↦ v (φ (2 * k)))
  rcases p.mem_or_compl_mem D with hd | hd
  · refine ⟨Dᶜ, fun hc ↦ ?_, frequently_atTop.mpr fun n ↦
      ⟨φ (2 * n + 1), le_trans (by simp only [id]; omega) (hφ.id_le _), ?_⟩⟩
    · obtain ⟨_, ha, hb⟩ := Ultrafilter.nonempty_of_mem (inter_mem hd hc)
      exact hb ha
    · rintro ⟨k, hk⟩
      have := h.injective hk
      omega
  · refine ⟨D, fun hc ↦ ?_, frequently_atTop.mpr fun n ↦
      ⟨φ (2 * n), le_trans (by simp only [id]; omega) (hφ.id_le _), n, rfl⟩⟩
    obtain ⟨_, ha, hb⟩ := Ultrafilter.nonempty_of_mem (inter_mem hc hd)
    exact hb ha

private def e : ℕ ↪ I := Infinite.natEmbedding I

private theorem small (p : Free) (x : I) : ∀ᶠ n in (p.val : Filter ℕ), e n ≠ x := by
  apply p.property
  by_cases h : ∃ n, e n = x
  · obtain ⟨n, rfl⟩ := h
    exact (eventually_gt_atTop n).mono fun _ hm ↦ e.injective.ne hm.ne'
  · exact Eventually.of_forall (not_exists.mp h)

/-- The first member of an enumeration containing a point has a locally constant
index, provided the point is covered. -/
private theorem ranks {i : I} (B : ℕ → Set I) (hb : ∀ x < i, ∃ k, x ∈ B k) :
    ∃ r : I → ℕ, (∀ x < i, x ∈ B (r x)) ∧
    ∀ x < i, ∀ v : ℕ → I, (∀ᶠ n in atTop, v n < i) →
      (∀ k, ∀ᶠ n in atTop, v n ∈ B k ↔ x ∈ B k) → ∀ᶠ n in atTop, r (v n) = r x := by
  classical
  let r (x : I) := if h : x < i then Nat.find (hb x h) else 0
  have mem (x) (h : x < i) : x ∈ B (r x) := by
    simpa only [r, dite_eq_left h] using Nat.find_spec (hb x h)
  have least (x) (h : x < i) (k) (hk : x ∈ B k) : r x ≤ k := by
    simpa only [r, dite_eq_left h] using Nat.find_min' (hb x h) hk
  refine ⟨r, mem, fun x hx v hv ha ↦ ?_⟩
  have hfin : ∀ᶠ n in atTop, ∀ k ∈ Iic (r x), v n ∈ B k ↔ x ∈ B k :=
    (eventually_all_finite (finite_Iic _)).mpr fun k _ ↦ ha k
  filter_upwards [hv, hfin] with n hn hn'
  have h := least _ hn _ ((hn' _ (mem_Iic.mpr le_rfl)).mpr (mem _ hx))
  exact le_antisymm h (least _ hx _ ((hn' _ h).mp (mem _ hn)))

/-- One coordinate of the cube. It omits almost all terms of the distinguished
sequence along the given ultrafilter, captures the scheduled sequence if still
needed, and respects limits already determined by the earlier coordinates. -/
private structure Stage (p : Free) (i : I) (u : ℕ → I) (a : ∀ j, j < i → Set I)
    (U : Set I) : Prop where
  diag : i ∈ U
  bound : U ⊆ Iic i
  avoid : ∀ᶠ n in (p.val : Filter ℕ), e n ∉ U
  capture : (∀ j (h : j < i), j ∈ a j h) → (∀ n, u n < i) →
    (∀ j (h : j < i), ∀ᶠ n in atTop, u n ∉ a j h) → ∃ᶠ n in atTop, u n ∈ U
  stable : ∀ x < i, ∀ v : ℕ → I, (∀ᶠ n in atTop, v n < i) →
    (∀ j (h : j < i), ∀ᶠ n in atTop, v n ∈ a j h ↔ x ∈ a j h) →
    ∀ᶠ n in atTop, v n ∈ U ↔ x ∈ U

private theorem step (p : Free) (i : I) (u : ℕ → I) (a : ∀ j, j < i → Set I) :
    ∃ U, Stage p i u a U := by
  by_cases h : (∀ j (h : j < i), j ∈ a j h) ∧ (∀ n, u n < i) ∧
      (∀ j (h : j < i), ∀ᶠ n in atTop, u n ∉ a j h)
  · obtain ⟨hd, hu, he⟩ := h
    obtain ⟨g, hg⟩ := Set.Countable.exists_surjective
      (show (Iio i).Nonempty from ⟨u 0, hu 0⟩) (OmegaOne.countable_Iio i)
    let B := fun k ↦ a (g k).val (g k).property
    have cover : ∀ x < i, ∃ k, x ∈ B k := by
      intro x hx
      obtain ⟨k, hk⟩ := hg ⟨x, hx⟩
      exact ⟨k, by simpa only [B, hk] using hd x hx⟩
    obtain ⟨r, hr, hs⟩ := ranks B cover
    have ht : Tendsto (r ∘ u) atTop atTop := by
      refine tendsto_atTop.2 fun m ↦ ?_
      have hf : ∀ᶠ n in atTop, ∀ k ∈ Iic m, u n ∉ B k :=
        (eventually_all_finite (finite_Iic _)).mpr fun k _ ↦ he _ _
      filter_upwards [hf] with n hn
      exact le_of_not_ge fun h ↦ hn _ h (hr _ (hu n))
    obtain ⟨D, hD, hf⟩ := split (p.val.map (r ∘ e)) _ ht
    refine ⟨insert i {x | x < i ∧ r x ∈ D}, ⟨mem_insert _ _, ?_, ?_, ?_, ?_⟩⟩
    · rintro x (rfl | h)
      · exact mem_Iic.mpr le_rfl
      · exact h.1.le
    · have hm : ∀ᶠ n in (p.val : Filter ℕ), r (e n) ∉ D :=
        (p.val.mem_or_compl_mem ((r ∘ e) ⁻¹' D)).resolve_left hD
      filter_upwards [small p i, hm] with n hn hm'
      exact fun h ↦ h.elim hn fun h ↦ hm' h.2
    · exact fun _ _ _ ↦ hf.mono fun n hn ↦ Or.inr ⟨hu n, hn⟩
    · intro x hx v hv ha
      filter_upwards [hv, hs x hx v hv (fun k ↦ ha _ _)] with n hn hn'
      simp only [mem_insert_iff, hn.ne, hx.ne, mem_ofPred_eq, hn, hx, hn',
        true_and, false_or]
  · refine ⟨{i}, ⟨mem_singleton _, singleton_subset_iff.mpr (mem_Iic.mpr le_rfl),
      small p i, ?_, ?_⟩⟩
    · exact fun hd hu he ↦ (h ⟨hd, hu, he⟩).elim
    · intro x hx v hv _
      exact hv.mono fun _ hn ↦ iff_of_false hn.ne hx.ne

private def cells (p : Free) (s : I → ℕ → I) : I → Set I :=
  wellFounded_lt.fix fun i a ↦ (step p i (s i) a).choose

private theorem stage (p : Free) (s : I → ℕ → I) (i : I) :
    Stage p i (s i) (fun j _ ↦ cells p s j) (cells p s i) := by
  unfold cells
  rw [WellFounded.fix_eq]
  exact (step _ _ _ _).choose_spec

private theorem first (p : Free) (s : I → ℕ → I)
    (hs : ∀ u : ℕ → I, ∃ i, s i = u ∧ ∀ n, u n < i) (u : ℕ → I) :
    ∃ i, (∃ᶠ n in atTop, u n ∈ cells p s i) ∧
      ∀ j < i, ∀ᶠ n in atTop, u n ∉ cells p s j := by
  let A := {i | ∃ᶠ n in atTop, u n ∈ cells p s i}
  have ha : A.Nonempty := by
    by_contra h
    obtain ⟨i, rfl, hi⟩ := hs u
    exact h ⟨i, (stage p s i).capture (fun j _ ↦ (stage p s j).diag) hi
      (fun j _ ↦ not_frequently.mp fun hj ↦ h ⟨j, hj⟩)⟩
  refine ⟨wellFounded_lt.min A ha, wellFounded_lt.min_mem A ha, fun j hj ↦ ?_⟩
  exact not_frequently.mp fun h ↦ wellFounded_lt.not_lt_min A h hj

private theorem subsequence (p : Free) (s : I → ℕ → I)
    (hs : ∀ u : ℕ → I, ∃ i, s i = u ∧ ∀ n, u n < i) (u : ℕ → I) :
    ∃ i, ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∀ j, ∀ᶠ n in atTop, u (φ n) ∈ cells p s j ↔ i ∈ cells p s j := by
  obtain ⟨i, hi, hmin⟩ := first p s hs u
  obtain ⟨φ, hφ, h⟩ := extraction_of_frequently_atTop hi
  refine ⟨i, φ, hφ, fun j ↦ ?_⟩
  refine wellFounded_lt.induction (C := fun k : I ↦
    ∀ᶠ n in atTop, u (φ n) ∈ cells p s k ↔ i ∈ cells p s k) j ?_
  intro j ih
  rcases lt_trichotomy j i with hj | rfl | hj
  · exact (hφ.tendsto_atTop.eventually (hmin j hj)).mono fun _ hn ↦
      iff_of_false hn fun h' ↦ hj.not_ge ((stage p s j).bound h')
  · exact Eventually.of_forall fun n ↦ iff_of_true (h n) (stage p s _).diag
  · exact (stage p s j).stable i hj _ (Eventually.of_forall fun n ↦
      lt_of_le_of_lt ((stage p s i).bound (h n)) hj) ih

open scoped Classical in
private def point (p : Free) (s : I → ℕ → I) (i : I) : I → Bool :=
  fun j ↦ decide (i ∈ cells p s j)

private abbrev Factor (s : I → ℕ → I) (p : Free) := ↥(range (point p s))

private def embed (s : I → ℕ → I) (p : Free) (i : I) : Factor s p :=
  ⟨point p s i, mem_range_self i⟩

private theorem compact (s : I → ℕ → I)
    (hs : ∀ u : ℕ → I, ∃ i, s i = u ∧ ∀ n, u n < i) (p : Free) :
    SeqCompactSpace (Factor s p) := by
  apply isSeqCompact_univ_iff.mp
  intro x _
  choose u hu using fun n ↦ (x n).property
  obtain ⟨i, φ, hφ, h⟩ := subsequence p s hs u
  refine ⟨embed s p i, mem_univ _, φ, hφ, tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr ?_)⟩
  intro j
  apply tendsto_const_nhds.congr'
  filter_upwards [h j] with n hn
  change point p s i j = (x (φ n)).val j
  rw [← hu]
  exact decide_eq_decide.mpr hn.symm

/-- Under CH the product of sequentially compact Tychonoff spaces need not
be countably compact. Each candidate ultrafilter limit fails in its own factor. -/
public theorem negative (ch : Cardinal.continuum.{0} = ℵ₁) :
    ¬ SetTheoreticFlagship.ScarboroughStoneProblem := by
  intro hall
  obtain ⟨s, hs⟩ := schedule ch
  have := hall Free (Factor s) fun p ↦ ⟨inferInstance, inferInstance, compact s hs p⟩
  let x : ℕ → ∀ p, Factor s p := fun n p ↦ embed s p (e n)
  obtain ⟨y, _, hy⟩ :=
    CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt x (by simp)
  obtain ⟨q, hq, ht⟩ := mapClusterPt_iff_ultrafilter.mp hy
  let p : Free := ⟨q, hq⟩
  obtain ⟨i, hi⟩ := (y p).property
  have h := tendsto_pi_nhds.mp (tendsto_subtype_rng.mp (tendsto_pi_nhds.mp ht p)) i
  have h' : ∀ᶠ n in (q : Filter ℕ), point p s (e n) i = (y p).val i :=
    h.eventually (show ∀ᶠ b in 𝓝 ((y p).val i), b = (y p).val i by
      rw [nhds_discrete]
      exact eventually_pure.mpr rfl)
  obtain ⟨n, hn, hn'⟩ := (h'.and (stage p s i).avoid).exists
  rw [← hi] at hn
  simp [point, hn', (stage p s i).diag] at hn

/-- The library's countable transitive model certificate for the hypothesis of
`negative`. The certified sentence expresses CH. -/
public def chConsistent : Forcing.ConsistentWithZFC (Cardinal.continuum.{0} = ℵ₁) :=
  Forcing.chIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Solutions.Escape
