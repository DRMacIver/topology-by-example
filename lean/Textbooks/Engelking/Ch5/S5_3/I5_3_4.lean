import Engelking.Glossary.Ch5
import Engelking.Ch1.S1_5.I1_5_6
open Set Topology
namespace Engelking

-- Helper: a neighbourhood of a real point inside any real-open set.
private theorem ex156_nbhd_small {O : Set ℝ} (hO : IsOpen O) {r : ℝ} (hr : r ∈ O) :
    ∃ j : ℕ, 0 < j ∧ ex156S r j ⊆ O := by
  obtain ⟨j, hj, hsub⟩ := ex156_small_ball hO hr
  exact ⟨j, hj, (ex156S_sub r j).trans hsub⟩

-- Helper: the basic set of `y` contains the interval around `y` intersected with the complement
-- of the reciprocals.
private theorem ex156S_contains_Ioo_inter (y : ℝ) (i : ℕ) :
    Ioo (y - 1 / (i : ℝ)) (y + 1 / (i : ℝ)) ∩ example156Zᶜ ⊆ ex156S y i := by
  rintro r ⟨hr, hrZ⟩
  unfold ex156S
  split_ifs
  · exact ⟨hr, hrZ⟩
  · exact hr

-- Helper: a real-open set is open in the space of the example.
private theorem isOpen_realOpen_X {H : Set ℝ} (hH : IsOpen H) :
    @IsOpen Example156Space _ (H : Set Example156Space) := by
  refine isOpen_iff_forall_mem_open.2 fun r hr => ?_
  obtain ⟨j, hj, hsub⟩ := ex156_nbhd_small hH hr
  exact ⟨(ex156S r j : Set Example156Space), fun z hz => hsub hz,
    ex156_isOpen_of_mem example156Nbhd_nbhdSystemAxioms ⟨j, hj, rfl⟩, ex156S_mem r hj⟩

-- Helper: the complement of the reciprocals, intersected with a real-open set, is open in the
-- space of the example.
private theorem isOpen_compl_inter_X {H : Set ℝ} (hH : IsOpen H) :
    @IsOpen Example156Space _ ((example156Zᶜ ∩ H : Set ℝ) : Set Example156Space) := by
  refine isOpen_iff_forall_mem_open.2 fun r hr => ?_
  obtain ⟨hrZ, hrH⟩ := hr
  obtain ⟨j₁, hj₁, hsub₁⟩ := ex156_nbhd_small hH hrH
  obtain ⟨j₂, hj₂, hdisj⟩ := ex156_avoid r hrZ
  have hmono1 : ex156S r (max j₁ j₂) ⊆ ex156S r j₁ := ex156S_mono hj₁ (le_max_left _ _)
  have hmono2 : ex156S r (max j₁ j₂) ⊆ ex156S r j₂ := ex156S_mono hj₂ (le_max_right _ _)
  refine ⟨(ex156S r (max j₁ j₂) : Set Example156Space), ?_,
    ex156_isOpen_of_mem example156Nbhd_nbhdSystemAxioms ⟨max j₁ j₂, lt_of_lt_of_le hj₁ (le_max_left _ _), rfl⟩,
    ex156S_mem r (lt_of_lt_of_le hj₁ (le_max_left _ _))⟩
  intro z hz
  refine ⟨fun hzZ => ?_, hsub₁ (hmono1 hz)⟩
  have h' : z ∈ ex156S r j₂ ∩ example156Z := ⟨hmono2 hz, hzZ⟩
  rw [hdisj] at h'
  exact h'

-- Helper: every open set of the example meets the complement of the reciprocals in a
-- real-open-relative set.
private theorem exists_realOpen_of_isOpen {U : Set Example156Space} (hU : IsOpen U) :
    ∃ G : Set ℝ, IsOpen G ∧ ∀ r : ℝ, r ∈ example156Zᶜ → (r ∈ U ↔ r ∈ G) := by
  refine ⟨⋃ (y : ℝ) (i : ℕ) (_ : 0 < i ∧ ex156S y i ⊆ U),
    Ioo (y - 1 / (i : ℝ)) (y + 1 / (i : ℝ)), ?_, ?_⟩
  · exact isOpen_iUnion fun y => isOpen_iUnion fun i => isOpen_iUnion fun _ => isOpen_Ioo
  intro r hrZ
  constructor
  · intro hrU
    obtain ⟨V, hV, -, hVU⟩ := (example156Nbhd_nbhdSystemAxioms.isNbhdSystem r).2 U ⟨hU, hrU⟩
    obtain ⟨i, hi, rfl⟩ := mem_example156Nbhd_iff.1 hV
    have hpos : 0 < 1 / (i : ℝ) := one_div_pos.2 (Nat.cast_pos.2 hi)
    exact mem_iUnion.2 ⟨r, mem_iUnion.2 ⟨i, mem_iUnion.2 ⟨⟨hi, hVU⟩, ⟨by linarith, by linarith⟩⟩⟩⟩
  · intro hrG
    simp only [mem_iUnion, exists_prop] at hrG
    obtain ⟨y, i, hcond, hr⟩ := hrG
    exact hcond.2 (ex156S_contains_Ioo_inter y i ⟨hr, hrZ⟩)

private theorem mem_Ioo_min_max_of_ne {z : ℝ} (hz : z ≠ 0) :
    z ∈ Ioo (min 0 (2 * z)) (max 0 (2 * z)) := by
  rcases lt_or_gt_of_ne hz with h | h
  · exact ⟨lt_of_le_of_lt (min_le_right _ _) (by linarith), lt_of_lt_of_le h (le_max_left _ _)⟩
  · exact ⟨lt_of_le_of_lt (min_le_left _ _) h, lt_of_lt_of_le (by linarith) (le_max_right _ _)⟩

private theorem abs_facts_of_mem_Ioo_min_max {x z : ℝ}
    (h : x ∈ Ioo (min 0 (2 * z)) (max 0 (2 * z))) : 0 < |x| ∧ |x| < 2 * |z| := by
  obtain ⟨h1, h2⟩ := h
  rcases le_or_gt 0 z with hz | hz
  · rw [min_eq_left (by linarith), max_eq_right (by linarith)] at *
    have hx0 : 0 < x := h1
    rw [abs_of_pos hx0, abs_of_nonneg hz]
    exact ⟨hx0, by linarith⟩
  · rw [min_eq_right (by linarith), max_eq_left (by linarith)] at *
    have hxn : x < 0 := h2
    rw [abs_of_neg hxn, abs_of_neg hz]
    exact ⟨by linarith, by linarith⟩

private theorem example156Z_finite_abs_le {c : ℝ} (hc : 0 < c) :
    {z : ℝ | z ∈ example156Z ∧ c ≤ |z|}.Finite := by
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / c)
  have sub : {z : ℝ | z ∈ example156Z ∧ c ≤ |z|} ⊆
      (fun n : ℤ => 1 / (n : ℝ)) '' (Set.Icc (-(N : ℤ)) (N : ℤ) \ {0}) := by
    rintro z ⟨⟨n, hn0, rfl⟩, hc'⟩
    have ha : 0 < |(n : ℝ)| := abs_pos.2 (Int.cast_ne_zero.2 hn0)
    have h1 : c * |(n : ℝ)| ≤ 1 := by
      have h' : c ≤ 1 / |(n : ℝ)| := by rwa [abs_div, abs_one] at hc'
      rwa [le_div_iff₀ ha] at h'
    have h2 : |(n : ℝ)| ≤ 1 / c := by
      rw [le_div_iff₀ hc, mul_comm]
      exact h1
    have h2' : ((|n| : ℤ) : ℝ) ≤ (N : ℝ) := by
      rw [Int.cast_abs]
      linarith
    have h3 : |n| ≤ (N : ℤ) := by exact_mod_cast h2'
    obtain ⟨h4, h5⟩ := abs_le.1 h3
    exact ⟨n, ⟨⟨h4, h5⟩, hn0⟩, rfl⟩
  exact (((Set.finite_Icc _ _).sdiff).image _).subset sub

/-- Engelking 5.3.4. The space of Example 1.5.6 (`Example156Space`), which is Hausdorff but not
regular, is weakly paracompact. -/
theorem example156Space_isWeaklyParacompact : IsWeaklyParacompact Example156Space := by
  refine ⟨example156Space_t2Space, fun S U hU => ?_⟩
  have hcov : ⋃ s, U s = univ := hU.1
  -- Step 1: real-open representatives of the members of the cover, away from the reciprocals.
  have hG : ∀ s, ∃ G : Set ℝ, IsOpen G ∧ ∀ r : ℝ, r ∈ example156Zᶜ → (r ∈ U s ↔ r ∈ G) :=
    fun s => exists_realOpen_of_isOpen (hU.2 s)
  choose G hGo hGU using hG
  -- Step 2: the cover of the paracompact subspace `P = ℝ \ Z`.
  have hWo : ∀ s, IsOpen (Subtype.val ⁻¹' G s : Set (example156Zᶜ : Set ℝ)) :=
    fun s => (hGo s).preimage continuous_subtype_val
  have hWcov : (⋃ s, (Subtype.val ⁻¹' G s : Set (example156Zᶜ : Set ℝ))) = univ := by
    refine eq_univ_of_forall fun p => ?_
    have hp : (p.1 : Example156Space) ∈ ⋃ s, U s := by rw [hcov]; exact mem_univ _
    obtain ⟨s, hs⟩ := mem_iUnion.1 hp
    exact mem_iUnion.2 ⟨s, (hGU s p.1 p.2).1 hs⟩
  -- Step 3: a locally finite refinement on the subspace (Mathlib's paracompactness).
  obtain ⟨β, t, ht_open, ht_cov, ht_lf, ht_ref⟩ :=
    ParacompactSpace.locallyFinite_refinement S
      (fun s => (Subtype.val ⁻¹' G s : Set (example156Zᶜ : Set ℝ))) hWo hWcov
  -- Real-open representatives of the refinement members.
  choose H hHo hHt using fun j => isOpen_induced_iff.1 (ht_open j)
  have hvalimg : ∀ j, Subtype.val '' t j = example156Zᶜ ∩ H j := by
    intro j
    rw [← hHt j, Subtype.image_preimage_coe]
  -- Representatives of the complement of `Z` with respect to the cover.
  have hsz' : ∀ z : ↥example156Z, ∃ s, (z.1 : Example156Space) ∈ U s := fun z =>
    mem_iUnion.1 (show (z.1 : Example156Space) ∈ ⋃ s, U s by rw [hcov]; exact mem_univ _)
  choose sz hsz using hsz'
  -- Step 4: the refinement of the whole space.
  obtain ⟨B, hBinl, hBinr⟩ : ∃ B : β ⊕ ↥example156Z → Set Example156Space,
      (∀ j, B (Sum.inl j) = ((example156Zᶜ ∩ H j : Set ℝ) : Set Example156Space)) ∧
      (∀ z : ↥example156Z, B (Sum.inr z) =
        ((Ioo (min 0 (2 * z.1)) (max 0 (2 * z.1)) : Set ℝ) : Set Example156Space) ∩ U (sz z)) :=
    ⟨fun i => Sum.elim
        (fun j => ((example156Zᶜ ∩ H j : Set ℝ) : Set Example156Space))
        (fun z => ((Ioo (min 0 (2 * z.1)) (max 0 (2 * z.1)) : Set ℝ) : Set Example156Space)
          ∩ U (sz z)) i,
      fun j => rfl, fun z => rfl⟩
  refine ⟨β ⊕ ↥example156Z, B, ⟨?_, ?_⟩, ?_, ?_⟩
  · -- the family covers the space
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨r, rfl⟩ : ∃ r : ℝ, (r : Example156Space) = x := ⟨x, rfl⟩
    by_cases hx : r ∈ example156Z
    · have hx0 : r ≠ 0 := fun h0 => zero_not_mem_example156Z (h0 ▸ hx)
      refine mem_iUnion.2 ⟨Sum.inr ⟨r, hx⟩, ?_⟩
      rw [hBinr]
      exact ⟨mem_Ioo_min_max_of_ne hx0, hsz ⟨r, hx⟩⟩
    · have hxP : r ∈ example156Zᶜ := hx
      obtain ⟨j, hj⟩ := mem_iUnion.1 (show (⟨r, hxP⟩ : ↥(example156Zᶜ : Set ℝ)) ∈ ⋃ j, t j by
        rw [ht_cov]; exact mem_univ _)
      refine mem_iUnion.2 ⟨Sum.inl j, ?_⟩
      rw [hBinl]
      have hm : r ∈ Subtype.val '' t j := ⟨⟨r, hxP⟩, hj, rfl⟩
      rw [hvalimg j] at hm
      exact hm
  · -- every member is open
    intro i
    rcases i with j | z
    · rw [hBinl]
      exact isOpen_compl_inter_X (hHo j)
    · rw [hBinr]
      exact (isOpen_realOpen_X isOpen_Ioo).inter (hU.2 _)
  · -- refinement
    intro i
    rcases i with j | z
    · obtain ⟨s, hs⟩ := ht_ref j
      refine ⟨s, fun x hx => ?_⟩
      rw [hBinl] at hx
      have hx' : (x : ℝ) ∈ Subtype.val '' t j := by rw [hvalimg j]; exact hx
      obtain ⟨p, hp, hpx⟩ := hx'
      have hpG : p.1 ∈ G s := hs hp
      have hpU : p.1 ∈ U s := (hGU s p.1 p.2).2 hpG
      rw [← hpx]
      exact hpU
    · refine ⟨sz z, fun x hx => ?_⟩
      rw [hBinr] at hx
      exact hx.2
  · -- point-finiteness
    intro x
    obtain ⟨r, rfl⟩ : ∃ r : ℝ, (r : Example156Space) = x := ⟨x, rfl⟩
    have hF1 : {j | (r : Example156Space) ∈ B (Sum.inl j)}.Finite := by
      by_cases hx : r ∈ example156Z
      · refine Set.finite_empty.subset fun j hj => ?_
        have hj' : (r : Example156Space) ∈ B (Sum.inl j) := hj
        rw [hBinl] at hj'
        exact hj'.1 hx
      · have hxP : r ∈ example156Zᶜ := hx
        refine (ht_lf.point_finite ⟨r, hxP⟩).subset fun j hj => ?_
        have hj' : (r : Example156Space) ∈ B (Sum.inl j) := hj
        rw [hBinl] at hj'
        have hm : r ∈ Subtype.val '' t j := by rw [hvalimg j]; exact hj'
        obtain ⟨p, hp, hpx⟩ := hm
        have hpeq : p = ⟨r, hxP⟩ := Subtype.ext hpx
        rw [← hpeq]
        exact hp
    have hF2 : {z : ↥example156Z | (r : Example156Space) ∈ B (Sum.inr z)}.Finite := by
      by_cases hr0 : r = 0
      · refine Set.finite_empty.subset fun z hz => ?_
        have hz' : (r : Example156Space) ∈ B (Sum.inr z) := hz
        rw [hBinr] at hz'
        have := (abs_facts_of_mem_Ioo_min_max (x := r) hz'.1).1
        rw [hr0, abs_zero] at this
        exact absurd this (lt_irrefl 0)
      · have hc : 0 < |r| / 2 := half_pos (abs_pos.2 hr0)
        refine ((example156Z_finite_abs_le hc).preimage
          (Subtype.val_injective.injOn)).subset fun z hz => ?_
        have hz' : (r : Example156Space) ∈ B (Sum.inr z) := hz
        rw [hBinr] at hz'
        have hfacts := abs_facts_of_mem_Ioo_min_max (x := r) hz'.1
        exact ⟨z.2, by linarith [hfacts.2]⟩
    refine ((hF1.image Sum.inl).union (hF2.image Sum.inr)).subset fun i hi => ?_
    rcases i with j | z
    · exact Or.inl ⟨j, hi, rfl⟩
    · exact Or.inr ⟨z, hi, rfl⟩

end Engelking
