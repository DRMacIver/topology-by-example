/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The Scarborough–Stone counterexample under 𝔟 = 𝔠

E. K. van Douwen, *The integers and topology*, Handbook of Set-Theoretic Topology
(1984), Example 13.1. See also J. E. Vaughan, *Small uncountable cardinals and topology*,
Open Problems in Topology (1990), Problem 2.2.

As in the library's CH proof in the namespace `Solutions.Escape`, assign each free
ultrafilter its own factor in a Boolean cube. For the longer recursion keep a decreasing
sequence of clopen neighborhoods at each point. When a sequence escapes all earlier
neighborhoods, shrink neighborhoods of its terms to miss each previous one eventually.
There are fewer than 𝔟 many shrinking requirements. Take a disjoint subsequence and
use either its even or its odd terms to avoid the ultrafilter. Its tail unions supply
the neighborhoods of the new point.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

noncomputable section
open Set Filter Function Topology Cardinal
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.VanDouwenProduct

private abbrev I := Cardinal.continuum.{0}.ord.ToType
private abbrev Free := {p : Ultrafilter ℕ // (p : Filter ℕ) ≤ atTop}
private abbrev Base := ℕ → Set I

private theorem size : #I = 𝔠 := by simp [I]

private theorem small (i : I) : #(Iio i) < 𝔠 :=
  (mk_Iio_lt i (by rw [size, Ordinal.type_toType])).trans_eq size

/-- Each sequence is scheduled above its range by the uncountable cofinality of 𝔠. -/
private theorem schedule : ∃ s : I → ℕ → I, ∀ u : ℕ → I, ∃ i, s i = u ∧ ∀ n, u n < i := by
  have he : #((ℕ → I) × I) = #I := by
    simp only [mk_prod, mk_arrow, lift_id, size, mk_nat, continuum_power_aleph0,
      mul_eq_self aleph0_le_continuum]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  refine ⟨fun i ↦ (e.symm i).1, fun u ↦ ?_⟩
  have hu : #(range u) < Order.cof I := by
    apply mk_range_le.trans_lt
    rw [mk_nat, Ordinal.cof_toType, ← two_power_aleph0]
    exact lt_cof_ord_power le_rfl one_lt_two
  obtain ⟨a, ha⟩ := not_isCofinal_iff.mp fun h ↦ hu.not_ge (Order.cof_le h)
  have hex : ∃ b, a ≤ e (u, b) := by
    by_contra! h
    let f : I → Iio a := fun b ↦ ⟨e (u, b), h b⟩
    have hinj : Injective f := fun _ _ he ↦ (Prod.mk.inj (e.injective (Subtype.mk.inj he))).2
    exact (small a).not_ge (size.symm.le.trans (mk_le_of_injective hinj))
  obtain ⟨b, hb⟩ := hex
  exact ⟨e (u, b), by simp, fun n ↦ (ha _ (mem_range_self n)).trans_le hb⟩

private def e : ℕ ↪ I := by
  have : Infinite I := aleph0_le_mk_iff.mp (size.symm ▸ aleph0_le_continuum)
  exact Infinite.natEmbedding I

private theorem free (p : Free) (x : I) : ∀ᶠ n in (p.val : Filter ℕ), e n ≠ x := by
  apply p.property
  by_cases h : ∃ n, e n = x
  · obtain ⟨n, rfl⟩ := h
    exact (eventually_gt_atTop n).mono fun _ hm ↦ e.injective.ne hm.ne'
  · exact Eventually.of_forall (not_exists.mp h)

/-- Thin to disjoint sets, then discard one half to avoid the designated ultrafilter. -/
private theorem thin (p : Free) (C : ℕ → Set I)
    (h : ∀ m, ∀ᶠ n in atTop, Disjoint (C m) (C n)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ᶠ t in (p.val : Filter ℕ), ∀ n, e t ∉ C (φ n) := by
  obtain ⟨f, _, hf⟩ := exists_seq_of_forall_finset_exists (fun _ : ℕ ↦ True)
    (fun m n ↦ m < n ∧ Disjoint (C m) (C n)) (by
      intro s _
      obtain ⟨n, hn⟩ := ((eventually_all_finite s.finite_toSet).mpr
        (fun m _ ↦ (eventually_gt_atTop m).and (h m))).exists
      exact ⟨n, trivial, hn⟩)
  have hm : StrictMono f := fun _ _ hlt ↦ (hf _ _ hlt).1
  let A := {t | ∃ n, e t ∈ C (f (2 * n))}
  rcases p.val.mem_or_compl_mem A with hp | hp
  · refine ⟨fun n ↦ f (2 * n + 1), fun _ _ hn ↦ hm (by omega), ?_⟩
    have hp' : ∀ᶠ t in (p.val : Filter ℕ), ∃ n, e t ∈ C (f (2 * n)) := hp
    filter_upwards [hp'] with t ht n hn
    obtain ⟨m, hm'⟩ := ht
    rcases lt_or_gt_of_ne (show 2 * m ≠ 2 * n + 1 by omega) with hmn | hnm
    · exact disjoint_left.mp (hf _ _ hmn).2 hm' hn
    · exact disjoint_left.mp (hf _ _ hnm).2 hn hm'
  · refine ⟨fun n ↦ f (2 * n), fun _ _ hn ↦ hm (by omega), ?_⟩
    exact Filter.mem_of_superset hp fun _ ht n hn ↦ ht ⟨n, hn⟩

private def Stable (x : I) (B : Base) (V : Set I) : Prop :=
  ∀ᶠ k in atTop, ∀ z ∈ B k, z ∈ V ↔ x ∈ V

private structure Prefix (i : I) (a : ∀ x, x < i → Base) : Prop where
  diag : ∀ x (hx : x < i) k, x ∈ a x hx k
  bound : ∀ x (hx : x < i), a x hx 0 ⊆ Iic x
  anti : ∀ x (hx : x < i), Antitone (a x hx)
  stable : ∀ x (hx : x < i) y (hy : y < i) m, Stable x (a x hx) (a y hy m)

private def Escapes {i : I} (a : ∀ x, x < i → Base) (u : ℕ → I) : Prop :=
  ∀ x (hx : x < i), ∀ᶠ n in atTop, u n ∉ a x hx 0

/-- Shrink simultaneously against all earlier neighborhoods, one function per point. -/
private theorem shrink (hb : boundingNumber = 𝔠) {i : I} {a : ∀ x, x < i → Base}
    (ha : Prefix i a) {u : ℕ → I} (hu : ∀ n, u n < i) (he : Escapes a u) :
    ∃ g : ℕ → ℕ, ∀ x (hx : x < i), ∀ᶠ n in atTop,
      Disjoint (a (u n) (hu n) (g n)) (a x hx 0) := by
  have h : ∀ x : Iio i, ∀ n : ℕ, ∃ k, ∀ l ≥ k, ∀ z ∈ a (u n) (hu n) l,
      z ∈ a x.val x.property 0 ↔ u n ∈ a x.val x.property 0 := fun x n ↦
    eventually_atTop.mp (ha.stable (u n) (hu n) _ x.property 0)
  choose f hf using h
  have hcard : #(range f) < boundingNumber := mk_range_le.trans_lt ((small i).trans_eq hb.symm)
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt hcard
  refine ⟨g, fun x hx ↦ ?_⟩
  filter_upwards [he x hx, hg _ (mem_range_self (f := f) ⟨x, hx⟩)] with n hn hle
  exact disjoint_left.mpr fun z hz hz' ↦ hn ((hf ⟨x, hx⟩ n _ hle z hz).mp hz')

private def tails (i : I) (C : ℕ → Set I) (m : ℕ) : Set I :=
  insert i {z | ∃ n ≥ m, z ∈ C n}

/-- A locally finite union of earlier clopens remains clopen at each earlier point. -/
private theorem stable_tails {x i : I} (hx : x < i) {B : Base} (ha : Antitone B)
    (hb : B 0 ⊆ Iic x)
    {C : ℕ → Set I} (hs : ∀ n, Stable x B (C n))
    (hd : ∀ᶠ n in atTop, Disjoint (C n) (B 0)) (m : ℕ) :
    Stable x B (tails i C m) := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp hd
  by_cases h : x ∈ tails i C m
  · obtain ⟨n, hn, hxn⟩ := (mem_insert_iff.mp h).resolve_left hx.ne
    filter_upwards [hs n] with k hk z hz
    exact iff_of_true (Or.inr ⟨n, hn, (hk z hz).mpr hxn⟩) h
  · have hf : ∀ᶠ k in atTop, ∀ n ∈ Iio N, ∀ z ∈ B k, z ∈ C n ↔ x ∈ C n :=
      (eventually_all_finite (finite_Iio N)).mpr fun n _ ↦ hs n
    filter_upwards [hf] with k hk z hz
    refine iff_of_false (fun hz' ↦ ?_) h
    rcases hz' with rfl | ⟨n, hn, hzn⟩
    · exact hx.not_ge (hb (ha (Nat.zero_le _) hz))
    · rcases lt_or_ge n N with hlt | hge
      · exact h (Or.inr ⟨n, hn, (hk n hlt z hz).mp hzn⟩)
      · exact disjoint_left.mp (hN n hge) hzn (ha (Nat.zero_le _) hz)

/-- At the new point, the neighborhoods eventually miss each earlier support. At an
earlier point, membership in each new neighborhood is locally constant. -/
private structure Stage (p : Free) (i : I) (a : ∀ x, x < i → Base) (u : ℕ → I)
    (B : Base) : Prop where
  diag : ∀ k, i ∈ B k
  bound : B 0 ⊆ Iic i
  anti : Antitone B
  avoid : ∀ᶠ t in (p.val : Filter ℕ), e t ∉ B 0
  stable : ∀ x (hx : x < i) m, Stable x (a x hx) (B m)
  miss : ∀ x (hx : x < i), ∀ᶠ k in atTop, Disjoint (B k) (a x hx 0)
  capture : (∀ n, u n < i) → Escapes a u → ∃ᶠ n in atTop, u n ∈ B 0
  converge : ∀ v : ℕ → I, Escapes a v → (∀ n, v n ∈ B 0) →
    ∀ m, ∀ᶠ n in atTop, v n ∈ B m

private theorem step (hb : boundingNumber = 𝔠) (p : Free) (i : I)
    (a : ∀ x, x < i → Base) (u : ℕ → I) (ha : Prefix i a) :
    ∃ B, Stage p i a u B := by
  by_cases h : (∀ n, u n < i) ∧ Escapes a u
  · obtain ⟨hu, he⟩ := h
    obtain ⟨g, hg⟩ := shrink hb ha hu he
    let D (n : ℕ) := a (u n) (hu n) (g n)
    have hsub (n : ℕ) : D n ⊆ a (u n) (hu n) 0 :=
      ha.anti _ _ (Nat.zero_le _)
    have hd : ∀ m, ∀ᶠ n in atTop, Disjoint (D m) (D n) := fun m ↦
      (hg _ (hu m)).mono fun _ hn ↦ hn.symm.mono_left (hsub m)
    obtain ⟨φ, hφ, hp⟩ := thin p D hd
    let C := D ∘ φ
    have hc (x : I) (hx : x < i) : ∀ᶠ n in atTop, Disjoint (C n) (a x hx 0) :=
      hφ.tendsto_atTop.eventually (hg x hx)
    refine ⟨tails i C, ⟨fun _ ↦ mem_insert _ _, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
    · rintro z (rfl | ⟨n, _, hn⟩)
      · exact mem_Iic.mpr le_rfl
      · exact (ha.bound _ (hu (φ n)) (hsub _ hn)).trans (hu _).le
    · intro m n hmn z hz
      rcases hz with rfl | ⟨k, hk, hz⟩
      · exact mem_insert _ _
      · exact Or.inr ⟨k, hmn.trans hk, hz⟩
    · filter_upwards [free p i, hp] with t ht hpt
      rintro (heq | ⟨n, _, hn⟩)
      · exact ht heq
      · exact hpt n hn
    · exact fun x hx ↦ stable_tails hx (ha.anti _ hx) (ha.bound _ hx)
        (fun n ↦ ha.stable _ hx _ (hu (φ n)) (g (φ n))) (hc x hx)
    · intro x hx
      obtain ⟨N, hN⟩ := eventually_atTop.mp (hc x hx)
      filter_upwards [eventually_ge_atTop N] with k hk
      refine disjoint_left.mpr fun z hz hz' ↦ ?_
      rcases hz with rfl | ⟨n, hn, hzn⟩
      · exact hx.not_ge (ha.bound _ hx hz')
      · exact disjoint_left.mp (hN n (hk.trans hn)) hzn hz'
    · intro _ _
      exact frequently_atTop.mpr fun n ↦
        ⟨φ n, hφ.id_le n, Or.inr ⟨n, Nat.zero_le _, ha.diag _ _ _⟩⟩
    · intro v hv hmem m
      have hf : ∀ᶠ n in atTop, ∀ k ∈ Iio m, v n ∉ a (u (φ k)) (hu (φ k)) 0 :=
        (eventually_all_finite (finite_Iio m)).mpr fun k _ ↦ hv _ _
      filter_upwards [hf] with n hn
      rcases hmem n with h | ⟨k, _, hk⟩
      · exact Or.inl h
      · exact Or.inr ⟨k, le_of_not_gt fun hlt ↦ hn k hlt (hsub _ hk), hk⟩
  · refine ⟨fun _ ↦ {i}, ⟨fun _ ↦ mem_singleton _, singleton_subset_iff.mpr (mem_Iic.mpr le_rfl),
      antitone_const, free p i, ?_, ?_, fun hu he ↦ (h ⟨hu, he⟩).elim, ?_⟩⟩
    · intro x hx _
      exact Eventually.of_forall fun k _ hz ↦ iff_of_false
        (fun heq ↦ hx.not_ge (heq ▸ ha.bound _ hx (ha.anti _ hx (Nat.zero_le k) hz))) hx.ne
    · intro x hx
      exact Eventually.of_forall fun _ ↦ disjoint_singleton_left.mpr
        fun h' ↦ hx.not_ge (ha.bound _ hx h')
    · exact fun _ _ hmem _ ↦ Eventually.of_forall hmem

private def bases (hb : boundingNumber = 𝔠) (p : Free) (s : I → ℕ → I) : I → Base :=
  wellFounded_lt.fix fun i a ↦ by
    classical
    exact if ha : Prefix i a then (step hb p i a (s i) ha).choose else fun _ ↦ {i}

private theorem stage (hb : boundingNumber = 𝔠) (p : Free) (s : I → ℕ → I) (i : I) :
    Stage p i (fun j _ ↦ bases hb p s j) (s i) (bases hb p s i) := by
  refine wellFounded_lt.induction (C := fun i : I ↦
    Stage p i (fun j _ ↦ bases hb p s j) (s i) (bases hb p s i)) i ?_
  intro i ih
  have ha : Prefix i (fun j _ ↦ bases hb p s j) := by
    refine ⟨fun x hx ↦ (ih x hx).diag, fun x hx ↦ (ih x hx).bound,
      fun x hx ↦ (ih x hx).anti, ?_⟩
    intro x hx y hy m
    rcases lt_trichotomy x y with hxy | rfl | hyx
    · exact (ih y hy).stable _ hxy m
    · filter_upwards [eventually_ge_atTop m] with k hk z hz
      exact iff_of_true ((ih x hx).anti hk hz) ((ih x hx).diag m)
    · filter_upwards [(ih x hx).miss _ hyx] with k hk z hz
      exact iff_of_false (fun h ↦ disjoint_left.mp hk hz ((ih y hy).anti (Nat.zero_le _) h))
        (fun h ↦ hyx.not_ge ((ih y hy).bound ((ih y hy).anti (Nat.zero_le _) h)))
  have heq : bases hb p s i = (step hb p i _ (s i) ha).choose := by
    unfold bases
    rw [WellFounded.fix_eq]
    split
    · rfl
    · rename_i h
      exact (h ha).elim
  rw [heq]
  exact (step hb p i _ (s i) ha).choose_spec

/-- Choose the least stage whose first neighborhood is visited infinitely often.
Earlier coordinates are eventually false and later ones are locally constant there. -/
private theorem subsequence (hb : boundingNumber = 𝔠) (p : Free) (s : I → ℕ → I)
    (hs : ∀ u : ℕ → I, ∃ i, s i = u ∧ ∀ n, u n < i) (u : ℕ → I) :
    ∃ i, ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∀ j, ∀ᶠ n in atTop, u (φ n) ∈ bases hb p s j 0 ↔ i ∈ bases hb p s j 0 := by
  let B := bases hb p s
  let A := {i | ∃ᶠ n in atTop, u n ∈ B i 0}
  have ha : A.Nonempty := by
    by_contra h
    obtain ⟨i, rfl, hi⟩ := hs u
    exact h ⟨i, (stage hb p s i).capture hi (fun j _ ↦
      not_frequently.mp fun hj ↦ h ⟨j, hj⟩)⟩
  obtain ⟨i, hi, hmin⟩ := wellFounded_lt.has_min A ha
  obtain ⟨φ, hφ, h⟩ := extraction_of_frequently_atTop hi
  have he : Escapes (i := i) (fun j _ ↦ B j) (u ∘ φ) := fun j hj ↦
    hφ.tendsto_atTop.eventually (not_frequently.mp fun h' ↦ hmin j h' hj)
  refine ⟨i, φ, hφ, fun j ↦ ?_⟩
  rcases lt_trichotomy j i with hj | rfl | hj
  · exact (he _ hj).mono fun _ hn ↦
      iff_of_false hn fun h' ↦ hj.not_ge ((stage hb p s j).bound h')
  · exact Eventually.of_forall fun n ↦ iff_of_true (h n) ((stage hb p s j).diag 0)
  · obtain ⟨k, hk⟩ := ((stage hb p s j).stable _ hj 0).exists
    exact ((stage hb p s i).converge _ he h k).mono fun _ hn ↦ hk _ hn

open scoped Classical in
private def point (hb : boundingNumber = 𝔠) (p : Free) (s : I → ℕ → I) (i : I) : I → Bool :=
  fun j ↦ decide (i ∈ bases hb p s j 0)

private abbrev Factor (hb : boundingNumber = 𝔠) (s : I → ℕ → I) (p : Free) :=
  ↥(range (point hb p s))

private def embed (hb : boundingNumber = 𝔠) (s : I → ℕ → I) (p : Free) (i : I) :
    Factor hb s p :=
  ⟨point hb p s i, mem_range_self i⟩

private theorem compact (hb : boundingNumber = 𝔠) (s : I → ℕ → I)
    (hs : ∀ u : ℕ → I, ∃ i, s i = u ∧ ∀ n, u n < i) (p : Free) :
    SeqCompactSpace (Factor hb s p) := by
  apply isSeqCompact_univ_iff.mp
  intro x _
  choose u hu using fun n ↦ (x n).property
  obtain ⟨i, φ, hφ, h⟩ := subsequence hb p s hs u
  refine ⟨embed hb s p i, mem_univ _, φ, hφ, tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr ?_)⟩
  intro j
  apply tendsto_const_nhds.congr'
  filter_upwards [h j] with n hn
  change point hb p s i j = (x (φ n)).val j
  rw [← hu]
  exact decide_eq_decide.mpr hn.symm

/-- Van Douwen's negative answer to the Scarborough–Stone question under 𝔟 = 𝔠. -/
public theorem negative_of_b_eq_c (hb : boundingNumber = 𝔠) :
    ¬ OpenProblems.SetTheoreticFlagship.ScarboroughStoneProblem := by
  intro hall
  obtain ⟨s, hs⟩ := schedule
  have := hall Free (Factor hb s) fun p ↦ ⟨inferInstance, inferInstance, compact hb s hs p⟩
  let x : ℕ → ∀ p, Factor hb s p := fun n p ↦ embed hb s p (e n)
  obtain ⟨y, _, hy⟩ :=
    CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt x (by simp)
  obtain ⟨q, hq, ht⟩ := mapClusterPt_iff_ultrafilter.mp hy
  let p : Free := ⟨q, hq⟩
  obtain ⟨i, hi⟩ := (y p).property
  have h := tendsto_pi_nhds.mp (tendsto_subtype_rng.mp (tendsto_pi_nhds.mp ht p)) i
  have h' : ∀ᶠ n in (q : Filter ℕ), point hb p s (e n) i = (y p).val i :=
    h.eventually (show ∀ᶠ b in 𝓝 ((y p).val i), b = (y p).val i by
      rw [nhds_discrete]
      exact eventually_pure.mpr rfl)
  obtain ⟨n, hn, hn'⟩ := (h'.and (stage hb p s i).avoid).exists
  rw [← hi] at hn
  simp only [point, hn', decide_false, (stage hb p s i).diag, decide_true, Bool.false_eq_true] at hn

/-- The certified hypothesis 𝔭 = 𝔠 suffices, since 𝔭 ≤ 𝔟 ≤ 𝔠. -/
public theorem negative (hp : pseudoIntersectionNumber = 𝔠) :
    ¬ OpenProblems.SetTheoreticFlagship.ScarboroughStoneProblem :=
  negative_of_b_eq_c (boundingNumber_eq_continuum_of_p_eq_c hp)

assert_standard_axioms negative_of_b_eq_c
assert_standard_axioms negative

end TopologyByExample.VanDouwenProduct
