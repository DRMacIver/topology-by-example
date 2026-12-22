/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Order.Interval.Set.Nat
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.Separation

/-!
# Roy's lattice space and its punctured subspace

The lines have positive numbers. Their indices below start at zero, so the
neighbourhoods at index zero meet indices zero and one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it. The section on the open part above the
lowest line was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RoyLattice

/-- A disjoint sequence of dense subsets of the rational line exists. -/
theorem exists_dense_levels :
    ∃ C : ℕ → Set ℚ, (∀ n a b, a < b → ∃ r ∈ C n, r ∈ Ioo a b) ∧
      ∀ i j r, r ∈ C i → r ∈ C j → i = j := by
  classical
  let B := ℕ × {v : ℚ × ℚ // v.1 < v.2}
  have : Nonempty B := ⟨0, ⟨(0, 1), by norm_num⟩⟩
  obtain ⟨b, hb⟩ := exists_surjective_nat B
  obtain ⟨u, hu⟩ := Set.seq_of_forall_finite_exists
    (P := fun (r : ℚ) s ↦ r ∈ Ioo (b s.ncard).2.val.1 (b s.ncard).2.val.2 ∧ r ∉ s)
    (fun s hs ↦ (Ioo_infinite (b s.ncard).2.property).exists_notMem_finite hs)
  have hinj : Function.Injective u := by
    intro i j h
    rcases lt_trichotomy i j with h' | h' | h'
    · exact False.elim ((hu j).2 ⟨i, h', h⟩)
    · exact h'
    · exact False.elim ((hu i).2 ⟨j, h', h.symm⟩)
  refine ⟨fun i ↦ u '' {n | (b n).1 = i}, ?_, ?_⟩
  · intro n a c hac
    obtain ⟨k, hk⟩ := hb (n, ⟨(a, c), hac⟩)
    refine ⟨u k, ⟨k, congrArg Prod.fst hk, rfl⟩, ?_⟩
    have hn : (u '' Iio k).ncard = k := by rw [ncard_image_of_injective _ hinj]; simp
    simpa only [hn, hk] using (hu k).1
  · rintro i j _ ⟨n, hn, rfl⟩ ⟨m, hm, h⟩
    exact hn.symm.trans (hinj h ▸ hm)

/-- Fix a disjoint family of dense rational levels. Index zero denotes line one. -/
noncomputable def levels : ℕ → Set ℚ := exists_dense_levels.choose

/-- Every nonempty rational interval meets each level. -/
theorem level_meets (i : ℕ) {a b : ℚ} (h : a < b) : ∃ r ∈ levels i, r ∈ Ioo a b :=
  exists_dense_levels.choose_spec.1 i a b h

/-- A horizontal coordinate occurs on only one level. -/
theorem unique_level {i j : ℕ} {r : ℚ} (hi : r ∈ levels i) (hj : r ∈ levels j) : i = j :=
  exists_dense_levels.choose_spec.2 i j r hi hj

/-- A point of Roy's ordinary lattice. -/
def Point := {p : ℕ × ℚ // p.2 ∈ levels p.1}

/-- Index of a line, one less than its printed positive number. -/
def idx (p : Point) : ℕ := p.val.1

/-- Rational horizontal coordinate. -/
def coord (p : Point) : ℚ := p.val.2

/-- Distinct ordinary points have distinct horizontal coordinates. -/
theorem coord_injective : Function.Injective coord := by
  intro p q h
  apply Subtype.ext
  have hq : coord q ∈ levels (idx q) := q.property
  rw [← h] at hq
  exact Prod.ext (unique_level p.property hq) h

/-- Indices occurring in a neighbourhood centered at index `i`. -/
def Near (i j : ℕ) : Prop :=
  i = j ∨ (i % 2 = 0 ∧ j % 2 = 1 ∧ i ≤ j + 1 ∧ j ≤ i + 1)

private theorem near_trans {i j k : ℕ} (h : Near i j) (h' : Near j k) : Near i k := by
  unfold Near at *
  omega

/-- A rational interval on the indicated neighbouring lines. -/
def strip (i : ℕ) (a b : ℚ) : Set Point := {p | Near i (idx p) ∧ coord p ∈ Ioo a b}

/-- The ideal point together with the ordinary points. -/
def Space := Option Point

/-- Ordinary points in the full space. -/
def ordinary (p : Point) : Space := some p

/-- The ideal point. -/
def infinity : Space := none

/-- The ideal point and all lines from the even-numbered line `2n+2` upwards. -/
def tail (n : ℕ) : Set Space := {x | ∀ p, x = ordinary p → 2*n+1 ≤ idx p}

private theorem mem_tail (n : ℕ) (p : Point) : ordinary p ∈ tail n ↔ 2*n+1 ≤ idx p := by
  change (∀ q, some p = some q → _) ↔ _
  simp

private theorem infinity_mem_tail (n : ℕ) : infinity ∈ tail n := by
  rintro p ⟨⟩

instance : TopologicalSpace Space where
  IsOpen U := (∀ p, ordinary p ∈ U → ∃ a b, coord p ∈ Ioo a b ∧
    ordinary '' strip (idx p) a b ⊆ U) ∧ (infinity ∈ U → ∃ n, tail n ⊆ U)
  isOpen_univ := ⟨fun p _ ↦ ⟨coord p - 1, coord p + 1, by constructor <;> linarith,
    subset_univ _⟩, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter := by
    rintro U V ⟨hU, hUi⟩ ⟨hV, hVi⟩
    constructor
    · intro p hp
      obtain ⟨a, b, hab, hu⟩ := hU p hp.1
      obtain ⟨c, d, hcd, hv⟩ := hV p hp.2
      refine ⟨max a c, min b d, ⟨max_lt hab.1 hcd.1, lt_min hab.2 hcd.2⟩, ?_⟩
      rintro _ ⟨q, hq, rfl⟩
      exact ⟨hu ⟨q, ⟨hq.1, (max_lt_iff.mp hq.2.1).1, (lt_min_iff.mp hq.2.2).1⟩, rfl⟩,
        hv ⟨q, ⟨hq.1, (max_lt_iff.mp hq.2.1).2, (lt_min_iff.mp hq.2.2).2⟩, rfl⟩⟩
    · intro h
      obtain ⟨n, hn⟩ := hUi h.1
      obtain ⟨m, hm⟩ := hVi h.2
      exact ⟨max n m, fun x hx ↦ ⟨hn (fun p hp ↦ by have := hx p hp; omega),
        hm (fun p hp ↦ by have := hx p hp; omega)⟩⟩
  isOpen_sUnion := by
    intro S hS
    constructor
    · intro p hp
      obtain ⟨U, hU, hpU⟩ := mem_sUnion.mp hp
      obtain ⟨a, b, hab, hs⟩ := (hS U hU).1 p hpU
      exact ⟨a, b, hab, hs.trans (subset_sUnion_of_mem hU)⟩
    · intro h
      obtain ⟨U, hU, hiU⟩ := mem_sUnion.mp h
      obtain ⟨n, hn⟩ := (hS U hU).2 hiU
      exact ⟨n, hn.trans (subset_sUnion_of_mem hU)⟩

/-- Open strips about ordinary points. -/
theorem isOpen_strip (i : ℕ) (a b : ℚ) : IsOpen (ordinary '' strip i a b) := by
  constructor
  · rintro p ⟨q, hq, hqp⟩
    have h : q = p := Option.some.inj hqp
    subst q
    exact ⟨a, b, hq.2, image_mono (fun r hr ↦ ⟨near_trans hq.1 hr.1, hr.2⟩)⟩
  · rintro ⟨q, _, hq⟩
    contradiction

/-- Open tails about the ideal point. -/
theorem isOpen_tail (n : ℕ) : IsOpen (tail n) := by
  constructor
  · intro p hp
    have h := (mem_tail n p).mp hp
    refine ⟨coord p - 1, coord p + 1, ⟨by linarith, by linarith⟩, ?_⟩
    rintro _ ⟨q, hq, rfl⟩
    apply (mem_tail n q).mpr
    have hn := hq.1
    unfold Near at hn
    omega
  · exact fun _ ↦ ⟨n, subset_rfl⟩

/-- The strips form a countably indexed neighbourhood base at ordinary points. -/
theorem hasBasis_ordinary (p : Point) :
    (𝓝 (ordinary p)).HasBasis (fun v : ℚ × ℚ ↦ coord p ∈ Ioo v.1 v.2)
      (fun v ↦ ordinary '' strip (idx p) v.1 v.2) := by
  constructor
  intro U
  constructor
  · rintro h
    obtain ⟨V, hVU, hV, hp⟩ := mem_nhds_iff.mp h
    obtain ⟨a, b, hab, hsub⟩ := hV.1 p hp
    exact ⟨(a,b), hab, hsub.trans hVU⟩
  · rintro ⟨v, hv, h⟩
    exact mem_of_superset ((isOpen_strip _ _ _).mem_nhds ⟨p, ⟨Or.inl rfl,hv⟩, rfl⟩) h

/-- The tails form a countable neighbourhood base at the ideal point. -/
theorem hasBasis_infinity : (𝓝 infinity).HasBasis (fun _ : ℕ ↦ True) tail := by
  constructor
  intro U
  constructor
  · intro h
    obtain ⟨V, hVU, hV, hp⟩ := mem_nhds_iff.mp h
    obtain ⟨n, hn⟩ := hV.2 hp
    exact ⟨n,trivial,hn.trans hVU⟩
  · rintro ⟨n, _, hn⟩
    exact mem_of_superset ((isOpen_tail n).mem_nhds (infinity_mem_tail n)) hn

instance : FirstCountableTopology Space := ⟨fun x ↦ by
  cases x with
  | none => exact hasBasis_infinity.isCountablyGenerated
  | some p => exact (hasBasis_ordinary p).isCountablyGenerated⟩

instance : Countable Point := inferInstanceAs (Countable {p : ℕ × ℚ // p.2 ∈ levels p.1})
instance : Countable Space := inferInstanceAs (Countable (Option Point))

instance : Nontrivial Point := by
  obtain ⟨r, hr, _⟩ := level_meets 0 (show (0 : ℚ) < 1 by norm_num)
  obtain ⟨s, hs, _⟩ := level_meets 1 (show (0 : ℚ) < 1 by norm_num)
  exact ⟨⟨⟨(0, r), hr⟩, ⟨(1, s), hs⟩, fun h ↦ Nat.zero_ne_one (congrArg idx h)⟩⟩

instance : Nontrivial Space := inferInstanceAs (Nontrivial (Option Point))

/-- Roy's lattice subspace carries the topology inherited from the full space. -/
instance : TopologicalSpace Point := .induced ordinary inferInstance

/-- Ordinary points are embedded with their subspace topology. -/
theorem isEmbedding_ordinary : IsEmbedding ordinary := ⟨⟨rfl⟩, Option.some_injective _⟩

instance : FirstCountableTopology Point := isEmbedding_ordinary.firstCountableTopology

/-- The ordinary lattice is the complement of the ideal point. -/
theorem range_ordinary : range ordinary = {infinity}ᶜ := by
  ext x
  cases x with
  | none => exact ⟨fun ⟨_, h⟩ ↦ (nomatch h), fun h ↦ (h rfl).elim⟩
  | some p => exact ⟨fun _ h ↦ (nomatch h), fun _ ↦ ⟨p, rfl⟩⟩

/-- The ordinary subspace is open. -/
theorem isOpenEmbedding_ordinary : IsOpenEmbedding ordinary := by
  refine ⟨isEmbedding_ordinary, ?_⟩
  constructor
  · intro p _
    exact ⟨coord p - 1, coord p + 1, ⟨by linarith, by linarith⟩, image_subset_range ..⟩
  · rintro ⟨p, h⟩
    contradiction

/-- Neighbourhood basis in the punctured lattice. -/
theorem hasBasis_point (p : Point) :
    (𝓝 p).HasBasis (fun v : ℚ × ℚ ↦ coord p ∈ Ioo v.1 v.2)
      (fun v ↦ strip (idx p) v.1 v.2) := by
  rw [isEmbedding_ordinary.toIsInducing.nhds_eq_comap]
  simpa only [preimage_image_eq _ isEmbedding_ordinary.injective] using
    (hasBasis_ordinary p).comap ordinary

/-- The horizontal coordinate is continuous on the ordinary lattice. -/
theorem continuous_coord : Continuous coord := by
  rw [continuous_iff_continuousAt]
  intro p
  apply ((hasBasis_point p).tendsto_iff (nhds_basis_Ioo (coord p))).mpr
  intro v hv
  exact ⟨v, hv, fun _ hq ↦ hq.2⟩

instance : TotallySeparatedSpace Point :=
  totallySeparatedSpace_of_injective continuous_coord coord_injective

/-- The punctured lattice has a coarser metrizable topology. -/
theorem submetrizable_point : SubmetrizableSpace Point :=
  RealExtension.submetrizableSpace_of_continuous_injective continuous_coord coord_injective

/-- Every strip has adherent points on all levels whose stars meet its own. -/
theorem mem_closure_strip {i : ℕ} {a b : ℚ} {p : Point} (hp : coord p ∈ Ioo a b)
    (j : ℕ) (hij : Near i j) (hpj : Near (idx p) j) :
    ordinary p ∈ closure (ordinary '' strip i a b) := by
  apply (mem_closure_iff_nhds_basis (hasBasis_ordinary p)).mpr
  intro v hv
  have hab : max a v.1 < min b v.2 := (max_lt hp.1 hv.1).trans (lt_min hp.2 hv.2)
  obtain ⟨r, hr, hrab⟩ := level_meets j hab
  let q : Point := ⟨(j, r), hr⟩
  exact ⟨ordinary q, ⟨q, ⟨hij, (max_lt_iff.mp hrab.1).1, (lt_min_iff.mp hrab.2).1⟩, rfl⟩,
    ⟨q, ⟨hpj, (max_lt_iff.mp hrab.1).2, (lt_min_iff.mp hrab.2).2⟩, rfl⟩⟩

private theorem hit_successor {U : Set Space} (hU : IsClopen U)
    {i : ℕ} (h : ∃ p, idx p = i ∧ ordinary p ∈ U) :
    ∃ q, idx q = i+1 ∧ ordinary q ∈ U := by
  obtain ⟨p, rfl, hp⟩ := h
  obtain ⟨a, b, hab, hsub⟩ := hU.isOpen.1 p hp
  obtain ⟨r, hr, hrab⟩ := level_meets (idx p + 1) (hab.1.trans hab.2)
  let q : Point := ⟨(idx p + 1, r), hr⟩
  refine ⟨q, rfl, (hU.isClosed.closure_subset_iff.mpr hsub) ?_⟩
  have hq : idx q = idx p + 1 := rfl
  by_cases he : idx p % 2 = 0
  · apply mem_closure_strip hrab (idx q) _ (Or.inl rfl)
    unfold Near
    omega
  · apply mem_closure_strip hrab (idx p) (Or.inl rfl)
    unfold Near
    omega

private theorem empty_of_misses_infinity {U : Set Space} (hU : IsClopen U)
    (hi : infinity ∉ U) : U = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  rintro (_ | p) hp
  · exact hi hp
  · obtain ⟨n, hn⟩ := hU.compl.isOpen.2 hi
    have hh : ∀ k : ℕ, ∃ q, idx q = idx p + k ∧ ordinary q ∈ U := by
      intro k
      induction k with
      | zero => exact ⟨p, by omega, hp⟩
      | succ k h => exact hit_successor hU h
    obtain ⟨q, hq, hqU⟩ := hh (2*n+1)
    exact hn ((mem_tail n q).mpr (by omega)) hqU

instance : PreconnectedSpace Space := by
  apply preconnectedSpace_iff_clopen.mpr
  intro U hU
  by_cases hi : infinity ∈ U
  · exact Or.inr (compl_empty_iff.mp (empty_of_misses_infinity hU.compl (by simpa)))
  · exact Or.inl (empty_of_misses_infinity hU hi)

/-- The ideal point is a dispersion point of Roy's full lattice. -/
theorem hasDispersionPoint : HasDispersionPoint Space where
  exists_point := ⟨infinity, range_ordinary ▸
    isEmbedding_ordinary.isTotallyDisconnected_range.mpr inferInstance⟩

/-- The portion strictly below index `2n`, bounded away from infinity. -/
def initial (n : ℕ) : Set Space := ordinary '' {p | idx p < 2*n}

private theorem mem_initial (p : Point) (n : ℕ) : ordinary p ∈ initial n ↔ idx p < 2*n :=
  isEmbedding_ordinary.injective.mem_set_image

private theorem isOpen_initial (n : ℕ) : IsOpen (initial n) := by
  constructor
  · intro p hp
    have h := (mem_initial p n).mp hp
    refine ⟨coord p - 1, coord p + 1, ⟨by linarith, by linarith⟩, ?_⟩
    rintro _ ⟨q, hq, rfl⟩
    apply (mem_initial q n).mpr
    have hn := hq.1
    unfold Near at hn
    omega
  · rintro ⟨q, _, h⟩
    contradiction

private theorem closure_initial_subset (n : ℕ) : closure (initial n) ⊆ (tail n)ᶜ := by
  apply (isOpen_tail n).isClosed_compl.closure_subset_iff.mpr
  rintro x ⟨p, hp, rfl⟩ h
  have := (mem_tail n p).mp h
  change idx p < 2*n at hp
  omega

private theorem separate_infinity (p : Point) :
    ∃ s ∈ 𝓝 (ordinary p), ∃ t ∈ 𝓝 infinity, Disjoint (closure s) (closure t) := by
  let n := idx p + 1
  refine ⟨initial n, (isOpen_initial _).mem_nhds ((mem_initial _ _).mpr (by dsimp [n]; omega)),
    tail (n+1), (isOpen_tail _).mem_nhds (infinity_mem_tail _), ?_⟩
  have hT : closure (tail (n+1)) ⊆ (initial (n+1))ᶜ := by
    apply (isOpen_initial _).isClosed_compl.closure_subset_iff.mpr
    rintro _ hT ⟨p, hp, rfl⟩
    have := (mem_tail _ _).mp hT
    change idx p < 2*(n+1) at hp
    omega
  apply Set.disjoint_left.mpr
  intro x hx ht
  have hp := closure_initial_subset n hx
  cases x with
  | none => exact hp (infinity_mem_tail _)
  | some q =>
    exact hT ht ((mem_initial _ _).mpr (by
      have := mt (mem_tail n q).mpr hp
      omega))

private theorem lift_separation (p q : Point) (hne : p ≠ q) :
    ∃ s ∈ 𝓝 (ordinary p), ∃ t ∈ 𝓝 (ordinary q), Disjoint (closure s) (closure t) := by
  obtain ⟨S, hS, T, hT, hd⟩ := exists_nhds_disjoint_closure hne
  let n := idx p + 1
  let A := (ordinary '' S) ∩ initial n
  have ha : A ∈ 𝓝 (ordinary p) := inter_mem (isOpenEmbedding_ordinary.image_mem_nhds.mpr hS)
    ((isOpen_initial n).mem_nhds ((mem_initial p n).mpr (by dsimp [n]; omega)))
  refine ⟨A, ha, ordinary '' T, isOpenEmbedding_ordinary.image_mem_nhds.mpr hT, ?_⟩
  apply Set.disjoint_left.mpr
  intro x hx ht
  cases x with
  | none =>
    exact closure_initial_subset n (closure_mono inter_subset_right hx) (infinity_mem_tail _)
  | some z =>
    refine Set.disjoint_left.mp hd (show z ∈ closure S from ?_) ?_
    · rw [isEmbedding_ordinary.closure_eq_preimage_closure_image]
      exact closure_mono inter_subset_left hx
    · rw [isEmbedding_ordinary.closure_eq_preimage_closure_image]
      exact ht

instance : T25Space Space := by
  apply t25Space_of_exists_nhds_disjoint_closure
  rintro (_ | p) (_ | q) h
  · exact (h rfl).elim
  · obtain ⟨s, hs, t, ht, hd⟩ := separate_infinity q
    exact ⟨t, ht, s, hs, hd.symm⟩
  · exact separate_infinity p
  · exact lift_separation p q (fun he ↦ h (congrArg ordinary he))

/-- Every ordinary point has other points of its own line in its neighbourhoods. -/
theorem not_hasIsolatedPoint_point : ¬ HasIsolatedPoint Point := by
  rintro ⟨p, hp⟩
  obtain ⟨v, hv, hs⟩ := (hasBasis_point p).mem_iff.mp (hp.mem_nhds rfl)
  obtain ⟨r, hr, hrab⟩ := level_meets (idx p) hv.2
  let q : Point := ⟨(idx p, r), hr⟩
  have he : q = p := hs (show q ∈ strip (idx p) v.1 v.2 from
    ⟨Or.inl rfl, hv.1.trans hrab.1, hrab.2⟩)
  exact hrab.1.ne ((congrArg coord he).symm)

/-- The full lattice has no isolated point. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Space := by
  rintro ⟨(_ | p), hp⟩
  · obtain ⟨n, _, hn⟩ := hasBasis_infinity.mem_iff.mp (hp.mem_nhds rfl)
    obtain ⟨r, hr, _⟩ := level_meets (2*n+1) (show (0:ℚ) < 1 by norm_num)
    let q : Point := ⟨(2*n+1,r),hr⟩
    have he : ordinary q = infinity := hn ((mem_tail _ _).mpr le_rfl)
    cases he
  · apply not_hasIsolatedPoint_point
    refine ⟨p, ?_⟩
    have he : ordinary ⁻¹' ({ordinary p} : Set Space) = {p} := by
      ext q
      exact isEmbedding_ordinary.injective.eq_iff
    rw [← he]
    exact hp.preimage isEmbedding_ordinary.continuous

/-- The horizontal coordinate is an unbounded continuous real-valued function. -/
theorem not_pseudocompactSpace_point : ¬ PseudocompactSpace Point := by
  intro h
  let f : C(Point, ℝ) := ⟨fun p ↦ (coord p : ℝ), Rat.continuous_coe_real.comp continuous_coord⟩
  obtain ⟨M, hM⟩ := (h.bddAbove_and_bddBelow_range f).1
  obtain ⟨n, hn⟩ := exists_nat_gt M
  obtain ⟨r, hr, hn'⟩ := level_meets 0 (show (n:ℚ) < n+1 by linarith)
  let p : Point := ⟨(0,r), hr⟩
  have hle : (r : ℝ) ≤ M := hM (mem_range_self p)
  have hlt : (n : ℝ) < r := by exact_mod_cast hn'.1
  linarith

/-- An interval on line two witnesses failure of semiregularity in the punctured lattice. -/
theorem not_semiregular_point : ¬ SemiregularSpace Point := by
  intro h
  obtain ⟨r, hr, hrab⟩ := level_meets 1 (show (0:ℚ) < 1 by norm_num)
  let p : Point := ⟨(1,r),hr⟩
  have ho : IsOpen (strip 1 0 1) := by
    simpa only [preimage_image_eq _ isEmbedding_ordinary.injective] using
      (isOpen_strip 1 0 1).preimage isEmbedding_ordinary.continuous
  obtain ⟨U, hreg, hp, hU⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show p ∈ strip 1 0 1 from ⟨Or.inl rfl,hrab⟩) ho
  obtain ⟨v, hv, hs⟩ :=
    (hasBasis_point p).mem_iff.mp ((h.isTopologicalBasis.isOpen hreg).mem_nhds hp)
  obtain ⟨t, ht, htv⟩ := level_meets 0 (hv.1.trans hv.2)
  let q : Point := ⟨(0,t),ht⟩
  have hi : q ∈ interior (closure U) := by
    apply mem_interior_iff_mem_nhds.mpr
    apply (hasBasis_point q).mem_of_superset (i := v) htv
    intro z hz
    apply closure_mono hs
    rw [isEmbedding_ordinary.closure_eq_preimage_closure_image]
    apply mem_closure_strip hz.2 1 (Or.inl rfl)
    have hqz : Near 0 (idx z) := hz.1
    unfold Near at *
    omega
  have hqU : q ∈ U := (show interior (closure U) = U from hreg) ▸ hi
  have hn : Near 1 0 := (hU hqU).1
  norm_num [Near] at hn

/-- The open ordinary subspace prevents semiregularity of the full lattice. -/
theorem not_semiregular : ¬ SemiregularSpace Space := fun _ ↦
  not_semiregular_point (SemiregularSpace.of_isOpenEmbedding isOpenEmbedding_ordinary)

/-! ### The open part above the lowest line -/

/-- The open subspace of Roy's lattice that omits the lowest line. -/
abbrev Upper : Type := tail 0

private theorem mem_upper {p : Point} : ordinary p ∈ tail 0 ↔ 1 ≤ idx p := by
  rw [mem_tail]

/-- The ideal point of the upper part. -/
def upperInfinity : Upper := ⟨infinity, by rintro p ⟨⟩⟩

instance : Nontrivial Upper := by
  obtain ⟨r, hr, _⟩ := level_meets 1 (show (0 : ℚ) < 1 by norm_num)
  exact ⟨upperInfinity, ⟨ordinary ⟨(1, r), hr⟩, mem_upper.mpr le_rfl⟩,
    fun h ↦ by cases congrArg Subtype.val h⟩

private theorem hit_successor_upper {U : Set Upper} (hU : IsClopen U)
    {i : ℕ} (h : ∃ p, ∃ hp : ordinary p ∈ tail 0, idx p = i ∧ (⟨ordinary p, hp⟩ : Upper) ∈ U) :
    ∃ p, ∃ hp : ordinary p ∈ tail 0, idx p = i + 1 ∧ (⟨ordinary p, hp⟩ : Upper) ∈ U := by
  obtain ⟨p, hp, rfl, hpU⟩ := h
  obtain ⟨V, hV, rfl⟩ := hU.isOpen
  obtain ⟨a, b, hab, hsub⟩ := hV.1 p hpU
  obtain ⟨r, hr, hrab⟩ := level_meets (idx p + 1) (hab.1.trans hab.2)
  let q : Point := ⟨(idx p + 1, r), hr⟩
  have h1 := mem_upper.mp hp
  have hqT : ordinary q ∈ tail 0 := mem_upper.mpr (Nat.le_add_left 1 _)
  refine ⟨q, hqT, rfl, hU.isClosed.closure_eq ▸ ?_⟩
  rw [((isOpen_tail 0).isOpenEmbedding_subtypeVal.isEmbedding).closure_eq_preimage_closure_image,
    mem_preimage, Subtype.image_preimage_coe]
  refine (isOpen_tail 0).inter_closure ⟨hqT, closure_mono hsub ?_⟩
  have hq : idx q = idx p + 1 := rfl
  by_cases he : idx p % 2 = 0
  · apply mem_closure_strip hrab (idx q) _ (Or.inl rfl)
    unfold Near
    omega
  · apply mem_closure_strip hrab (idx p) (Or.inl rfl)
    unfold Near
    omega

private theorem empty_of_misses_upperInfinity {U : Set Upper} (hU : IsClopen U)
    (hi : upperInfinity ∉ U) : U = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  rintro ⟨_ | p, hp⟩ hpU
  · exact hi hpU
  · obtain ⟨V, hV, hVU⟩ := hU.compl.isOpen
    obtain ⟨n, hn⟩ := hV.2 (show infinity ∈ V from
      (show upperInfinity ∈ Subtype.val ⁻¹' V from hVU ▸ hi))
    have hh : ∀ k : ℕ, ∃ q, ∃ hq : ordinary q ∈ tail 0,
        idx q = idx p + k ∧ (⟨ordinary q, hq⟩ : Upper) ∈ U := by
      intro k
      induction k with
      | zero => exact ⟨p, hp, by omega, hpU⟩
      | succ k h => exact hit_successor_upper hU h
    obtain ⟨q, hq, hqi, hqU⟩ := hh (2 * n + 1)
    have : (⟨ordinary q, hq⟩ : Upper) ∈ Uᶜ :=
      hVU ▸ (hn ((mem_tail n q).mpr (by omega)) : ordinary q ∈ V)
    exact this hqU

/-- The part above the lowest line is connected. -/
theorem preconnectedSpace_upper : PreconnectedSpace Upper := by
  refine preconnectedSpace_iff_clopen.mpr ?_
  intro U hU
  by_cases hi : upperInfinity ∈ U
  · exact Or.inr (compl_empty_iff.mp (empty_of_misses_upperInfinity hU.compl (by simpa)))
  · exact Or.inl (empty_of_misses_upperInfinity hU hi)

/-- The ideal point is a dispersion point of the part above the lowest line. -/
theorem hasDispersionPoint_upper : HasDispersionPoint Upper where
  __ := preconnectedSpace_upper
  exists_point := by
    refine ⟨upperInfinity, IsEmbedding.subtypeVal.isTotallyDisconnected fun t ht ↦ ?_⟩
    refine isEmbedding_ordinary.isTotallyDisconnected_range.mpr inferInstance t (ht.trans ?_)
    rintro _ ⟨x, hx, rfl⟩
    rw [range_ordinary]
    exact fun h ↦ hx (Subtype.ext h)

/-- The closure of a strip, up to its two end coordinates. -/
private theorem of_mem_closure_strip {i : ℕ} {a b : ℚ} {p : Point}
    (h : ordinary p ∈ closure (ordinary '' strip i a b)) :
    a ≤ coord p ∧ coord p ≤ b ∧ ∃ j, Near i j ∧ Near (idx p) j := by
  have hb := (mem_closure_iff_nhds_basis (hasBasis_ordinary p)).mp h
  refine ⟨?_, ?_, ?_⟩
  · by_contra hlt
    obtain ⟨_, ⟨q, hq, rfl⟩, q', hq', he⟩ := hb (coord p - 1, a) ⟨by simp, not_le.mp hlt⟩
    obtain rfl := isEmbedding_ordinary.injective he
    exact lt_asymm hq.2.1 hq'.2.2
  · by_contra hlt
    obtain ⟨_, ⟨q, hq, rfl⟩, q', hq', he⟩ := hb (b, coord p + 1) ⟨not_le.mp hlt, by simp⟩
    obtain rfl := isEmbedding_ordinary.injective he
    exact lt_asymm hq.2.2 hq'.2.1
  · obtain ⟨_, ⟨q, hq, rfl⟩, q', hq', he⟩ := hb (coord p - 1, coord p + 1) ⟨by simp, by simp⟩
    obtain rfl := isEmbedding_ordinary.injective he
    exact ⟨idx q', hq.1, hq'.1⟩

private theorem of_mem_interior_closure {A : Set Space} {x : Upper}
    (hx : x ∈ interior (closure (Subtype.val ⁻¹' A : Set Upper))) :
    ∃ O, IsOpen O ∧ x.val ∈ O ∧ O ⊆ closure A := by
  refine ⟨_, (isOpen_tail 0).isOpenEmbedding_subtypeVal.isOpenMap _ isOpen_interior,
    mem_image_of_mem _ hx, ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  exact closure_mono (image_preimage_subset _ _)
    (image_closure_subset_closure_image continuous_subtypeVal
      (mem_image_of_mem _ (interior_subset hy)))

private theorem isRegularOpen_strip (i : ℕ) (a b : ℚ) :
    interior (closure (Subtype.val ⁻¹' (ordinary '' strip i a b) : Set Upper)) =
      Subtype.val ⁻¹' (ordinary '' strip i a b) := by
  refine subset_antisymm ?_ (interior_maximal subset_closure
    ((isOpen_strip i a b).preimage continuous_subtypeVal))
  rintro ⟨_ | p, hp⟩ hx
  · obtain ⟨O, hO, hxO, hOc⟩ := of_mem_interior_closure hx
    obtain ⟨n, hn⟩ := hO.2 hxO
    obtain ⟨r, hr, hrb⟩ := level_meets (2 * n + 1) (lt_add_one b)
    exact absurd (of_mem_closure_strip (p := ⟨(2 * n + 1, r), hr⟩)
      (hOc (hn ((mem_tail _ _).mpr le_rfl)))).2.1 (not_le.mpr hrb.1)
  · obtain ⟨O, hO, hxO, hOc⟩ := of_mem_interior_closure hx
    obtain ⟨c, d, hcd, hs⟩ := hO.1 p hxO
    have key {k : ℕ} (hk : Near (idx p) k) {c' d' : ℚ} (h : c' < d') (hc : c ≤ c') (hd : d' ≤ d) :
        ∃ q, idx q = k ∧ coord q ∈ Ioo c' d' ∧ a ≤ coord q ∧ coord q ≤ b ∧
          ∃ j, Near i j ∧ Near k j := by
      obtain ⟨r, hr, hrc⟩ := level_meets k h
      exact ⟨⟨(k, r), hr⟩, rfl, hrc, of_mem_closure_strip (hOc (hs
        ⟨⟨(k, r), hr⟩, ⟨hk, hc.trans_lt hrc.1, hrc.2.trans_le hd⟩, rfl⟩))⟩
    obtain ⟨q, _, hq, haq, _, _⟩ := key (Or.inl rfl) hcd.1 le_rfl hcd.2.le
    obtain ⟨q', _, hq', _, hbq, _⟩ := key (Or.inl rfl) hcd.2 hcd.1.le le_rfl
    refine ⟨p, ⟨?_, haq.trans_lt hq.2, hq'.1.trans_le hbq⟩, rfl⟩
    have h1 := mem_upper.mp hp
    have hcd' := hcd.1.trans hcd.2
    by_cases he : idx p % 2 = 0
    · obtain ⟨_, _, _, _, _, j, hj, hj'⟩ :=
        key (k := idx p + 1) (by unfold Near; omega) hcd' le_rfl le_rfl
      obtain ⟨_, _, _, _, _, l, hl, hl'⟩ :=
        key (k := idx p - 1) (by unfold Near; omega) hcd' le_rfl le_rfl
      unfold Near at *
      omega
    · obtain ⟨_, _, _, _, _, j, hj, hj'⟩ := key (Or.inl rfl) hcd' le_rfl le_rfl
      unfold Near at *
      omega

private theorem isRegularOpen_tail (n : ℕ) :
    interior (closure (Subtype.val ⁻¹' tail n : Set Upper)) = Subtype.val ⁻¹' tail n := by
  refine subset_antisymm ?_ (interior_maximal subset_closure
    ((isOpen_tail n).preimage continuous_subtypeVal))
  rintro ⟨_ | p, hp⟩ hx
  · exact fun q h ↦ (nomatch h)
  · obtain ⟨O, hO, hxO, hOc⟩ := of_mem_interior_closure hx
    obtain ⟨c, d, hcd, hs⟩ := hO.1 p hxO
    have hcl : closure (tail n) ⊆ (initial n)ᶜ := by
      refine (isOpen_initial n).isClosed_compl.closure_subset_iff.mpr fun x hx hi ↦ ?_
      obtain ⟨q, hq, rfl⟩ := hi
      have := (mem_tail n q).mp hx
      change idx q < 2 * n at hq
      omega
    have key {k : ℕ} (hk : Near (idx p) k) : 2 * n ≤ k := by
      obtain ⟨r, hr, hrc⟩ := level_meets k (hcd.1.trans hcd.2)
      let q : Point := ⟨(k, r), hr⟩
      by_contra hlt
      exact hcl (hOc (hs ⟨q, ⟨hk, hrc⟩, rfl⟩)) ((mem_initial q n).mpr (not_le.mp hlt))
    refine (mem_tail n p).mpr ?_
    have h1 := mem_upper.mp hp
    have h2 := key (Or.inl rfl)
    by_contra hlt
    have h3 := key (k := idx p - 1) (by unfold Near; omega)
    omega

/-- Without its lowest line, Roy's lattice has a base of regular open sets. -/
theorem semiregularSpace_upper : SemiregularSpace Upper := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior) ?_⟩
  rintro ⟨_ | p, hp⟩ U hxU hU
  · obtain ⟨V, hV, rfl⟩ := hU
    obtain ⟨n, hn⟩ := hV.2 hxU
    exact ⟨_, isRegularOpen_tail n, fun q h ↦ (nomatch h), preimage_mono hn⟩
  · obtain ⟨V, hV, rfl⟩ := hU
    obtain ⟨a, b, hab, hs⟩ := hV.1 p hxU
    exact ⟨_, isRegularOpen_strip (idx p) a b, ⟨p, ⟨Or.inl rfl, hab⟩, rfl⟩, preimage_mono hs⟩

/-- The part above the lowest line is Urysohn. -/
theorem t25Space_upper : T25Space Upper := inferInstance

/-- The part above the lowest line has no isolated point. -/
theorem not_hasIsolatedPoint_upper : ¬ HasIsolatedPoint Upper := by
  rintro ⟨x, hx⟩
  exact not_hasIsolatedPoint ⟨x.val, by
    simpa using (isOpen_tail 0).isOpenEmbedding_subtypeVal.isOpenMap _ hx⟩

theorem countable_upper : Countable Upper := inferInstance

theorem firstCountableTopology_upper : FirstCountableTopology Upper := inferInstance

end TopologyByExample.RoyLattice
