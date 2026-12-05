import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_4.I1_4_17
import Engelking.Ch2.S2_4.I2_4_12

open Set Topology

namespace Engelking

-- LOCAL DEF: the subspace `ℝ ∖ {1/2, 1/3, …}` of `ℝ`, used for `X₁ = Y₁` in 2.4.20.
-- It is not in the glossary because it is defined only inside this example.
/-- Engelking 2.4.20 (local): the set of real numbers different from every `1/n` with `n ≥ 2`. -/
def ex2420Set : Set ℝ := {x : ℝ | ∀ n : ℕ, 2 ≤ n → x ≠ 1 / (n : ℝ)}

-- LOCAL DEF: the space `X₁ = Y₁`, the subspace of `ℝ` on `ex2420Set`.
/-- Engelking 2.4.20 (local): the space `ℝ ∖ {1/2, 1/3, …}` with the subspace topology from `ℝ`. -/
abbrev Ex2420X1 : Type := ↥ex2420Set

-- LOCAL DEF: the point `0` of `X₁ = Y₁`.
/-- Engelking 2.4.20 (local): the point `0` of `ℝ ∖ {1/2, 1/3, …}`. -/
def ex2420Zero : Ex2420X1 := ⟨0, fun n hn h => by
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hpos : (0 : ℝ) < 1 / (n : ℝ) := one_div_pos.mpr (by linarith)
  linarith⟩

-- LOCAL DEF: the set `F = {(1/i + π/j, i + 1/j) : i, j = 2, 3, …}` of 2.4.20, as a subset of `X₁ × X₂`.
/-- Engelking 2.4.20 (local): the set of pairs `(1/i + π/j, i + 1/j)` with `i, j ≥ 2`, a subset of `X₁ × ℝ`. -/
def ex2420F : Set (Ex2420X1 × ℝ) :=
  {p | ∃ i j : ℕ, 2 ≤ i ∧ 2 ≤ j ∧ (p.1 : ℝ) = 1 / (i : ℝ) + Real.pi / (j : ℝ) ∧ p.2 = (i : ℝ) + 1 / (j : ℝ)}

-- LOCAL DEF: the map `f = f₁ × f₂ : X₁ × X₂ → Y₁ × Y₂`, with `f₁ = id` and `f₂` the natural map onto `Y₂`.
/-- Engelking 2.4.20 (local): the product `f = id × f₂ : ℝ-subspace × ℝ → ℝ-subspace × Y₂`. -/
noncomputable def ex2420Map : Ex2420X1 × ℝ → Ex2420X1 × Example1417Space :=
  Prod.map id example1417Map

/-! Helpers for 2.4.20. The set `S = {0} ∪ {1/j : j ≥ 2}` is compact, so each piece
`{(1/i + π s, i + s) : s ∈ S}` is compact, and the pieces (indexed by `i ≥ 2`) form a locally
finite family in `ℝ × ℝ`. Their union `G` is closed, and `F` is the part of `G` lying over `X₁`:
the point with `s = 0` has first coordinate `1/i`, which is excluded from `X₁`. -/

/-- The set `{0} ∪ {1/j : j ≥ 2}` (the values `1/(n+2)` together with `0`). -/
private noncomputable def ex2420S : Set ℝ := insert 0 (Set.range fun n : ℕ => 1 / ((n : ℝ) + 2))

private lemma ex2420S_nonneg {s : ℝ} (hs : s ∈ ex2420S) : 0 ≤ s := by
  rcases hs with rfl | ⟨n, rfl⟩
  · exact le_rfl
  · show (0 : ℝ) ≤ 1 / ((n : ℝ) + 2)
    positivity

private lemma ex2420S_isCompact : IsCompact ex2420S := by
  have ht : Filter.Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 2)) Filter.atTop (nhds 0) := by
    have h := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp
      (Filter.tendsto_add_atTop_nat 1)
    refine Filter.Tendsto.congr (fun n => ?_) h
    simp only [Function.comp_apply]
    congr 1
    push_cast
    ring
  exact ht.isCompact_insert_range

/-- The piece of `G` over the index `i`: the points `(1/i + π s, i + s)` with `s ∈ S`,
for `i ≥ 2` (empty otherwise). -/
private noncomputable def ex2420Piece (i : ℕ) : Set (ℝ × ℝ) :=
  (fun s : ℝ => (1 / (i : ℝ) + Real.pi * s, (i : ℝ) + s)) '' {s : ℝ | 2 ≤ i ∧ s ∈ ex2420S}

private lemma isClosed_ex2420Piece (i : ℕ) : IsClosed (ex2420Piece i) := by
  unfold ex2420Piece
  by_cases hi : 2 ≤ i
  · have hset : {s : ℝ | 2 ≤ i ∧ s ∈ ex2420S} = ex2420S := by
      ext s
      simp [hi]
    rw [hset]
    exact (ex2420S_isCompact.image (by fun_prop)).isClosed
  · have hset : {s : ℝ | 2 ≤ i ∧ s ∈ ex2420S} = ∅ := by
      ext s
      simp [hi]
    rw [hset]
    simp

private lemma locallyFinite_ex2420Piece : LocallyFinite ex2420Piece := by
  intro p
  refine ⟨{q : ℝ × ℝ | q.2 < p.2 + 1}, ?_, ?_⟩
  · exact (isOpen_lt continuous_snd continuous_const).mem_nhds (by
      show p.2 < p.2 + 1
      linarith)
  · apply (Set.finite_Iic ⌈p.2 + 1⌉₊).subset
    rintro i ⟨q, ⟨s, hsmem, hsq⟩, hq2⟩
    have hq2' : (i : ℝ) + s < p.2 + 1 := by
      rw [← hsq] at hq2
      exact hq2
    have hs0 := ex2420S_nonneg hsmem.2
    have hi : (i : ℝ) ≤ p.2 + 1 := by linarith
    exact Set.mem_Iic.2 (by exact_mod_cast hi.trans (Nat.le_ceil _))

private lemma ex2420F_eq_preimage_union :
    ex2420F = (Prod.map Subtype.val id) ⁻¹' (⋃ i, ex2420Piece i) := by
  ext ⟨a, b⟩
  simp only [Set.mem_preimage, Set.mem_iUnion, Prod.map_apply, id_eq, ex2420Piece,
    Set.mem_image, Set.mem_ofPred_eq, Prod.mk.injEq]
  constructor
  · rintro ⟨i, j, hi, hj, ha, hb⟩
    obtain ⟨k, rfl⟩ : ∃ k, j = k + 2 := ⟨j - 2, by omega⟩
    refine ⟨i, 1 / ((k : ℝ) + 2), ⟨hi, Set.mem_insert_of_mem _ ⟨k, rfl⟩⟩, ?_, ?_⟩
    · rw [ha]
      push_cast
      ring
    · have hb' : b = (i : ℝ) + 1 / ((k + 2 : ℕ) : ℝ) := hb
      rw [hb']
      push_cast
      ring
  · rintro ⟨i, s, ⟨hi, hsS⟩, h1, h2⟩
    rcases hsS with hs0 | ⟨n, rfl⟩
    · exfalso
      apply (a.2 i hi)
      rw [← h1, hs0]
      ring
    · refine ⟨i, n + 2, hi, by omega, ?_, ?_⟩
      · rw [← h1]
        push_cast
        ring
      · rw [← h2]
        push_cast
        ring

/-- The set `F` is closed in `X₁ × ℝ`. -/
private lemma isClosed_ex2420F' : IsClosed ex2420F := by
  have hT : IsClosed (⋃ i, ex2420Piece i) :=
    locallyFinite_ex2420Piece.isClosed_iUnion isClosed_ex2420Piece
  rw [ex2420F_eq_preimage_union]
  exact hT.preimage (continuous_subtype_val.prodMap continuous_id)

/-- The irrationality of `π` gives that `1/i + π/j` never equals some `1/n` with `n ≥ 2`. -/
private lemma mem_ex2420Set_of (i j : ℕ) (hj : 2 ≤ j) :
    (1 / (i : ℝ) + Real.pi / (j : ℝ)) ∈ ex2420Set := by
  intro n _hn heq
  have hjR : (0 : ℝ) < (j : ℝ) := by
    have : (2 : ℝ) ≤ j := by exact_mod_cast hj
    linarith
  have h2 : Real.pi / (j : ℝ) = 1 / (n : ℝ) - 1 / (i : ℝ) := by linarith
  have h3 : Real.pi = (1 / (n : ℝ) - 1 / (i : ℝ)) * (j : ℝ) := by
    rw [div_eq_iff hjR.ne'] at h2
    exact h2
  exact irrational_pi (Set.mem_range.2 ⟨(1 / (n : ℚ) - 1 / (i : ℚ)) * (j : ℚ), by
    push_cast
    exact h3.symm⟩)

/-- For `j ≥ 2`, the number `i + 1/j` is not a positive integer. -/
private lemma ex2420_nonint (i j : ℕ) (hj : 2 ≤ j) : ((i : ℝ) + 1 / (j : ℝ)) ∉ posIntegers := by
  rintro ⟨n, _hn, hx⟩
  have hjR : (0 : ℝ) < (j : ℝ) := by
    have : (2 : ℝ) ≤ j := by exact_mod_cast hj
    linarith
  have hjpos : (0 : ℝ) < 1 / (j : ℝ) := one_div_pos.mpr hjR
  have hjlt : 1 / (j : ℝ) < 1 := by
    rw [div_lt_one hjR]
    have : (2 : ℝ) ≤ j := by exact_mod_cast hj
    linarith
  have h0 : (0 : ℝ) < (((n : ℤ) - (i : ℤ) : ℤ) : ℝ) := by
    push_cast
    linarith
  have h1 : (((n : ℤ) - (i : ℤ) : ℤ) : ℝ) < 1 := by
    push_cast
    linarith
  have h0' : (0 : ℤ) < (n : ℤ) - (i : ℤ) := by exact_mod_cast h0
  have h1' : (n : ℤ) - (i : ℤ) < 1 := by exact_mod_cast h1
  omega

/-- Engelking 2.4.20. The natural map `f₂ : ℝ → Y₂` onto the space obtained by identifying the
positive integers to a point is a closed mapping. -/
theorem isClosedMapping_example1417Map : IsClosedMapping example1417Map :=
  example1417Map_isClosedMapping

/-- Engelking 2.4.20. The set `F` is closed in `X₁ × X₂`. -/
theorem isClosed_ex2420F : IsClosed ex2420F :=
  isClosed_ex2420F'

/-- Engelking 2.4.20. The point `(0, f₂(1))` lies in the closure of `f(F)`. -/
theorem ex2420_zero_point_mem_closure_image :
    (ex2420Zero, example1417Map 1) ∈ closure (ex2420Map '' ex2420F) := by
  rw [mem_closure_iff_nhds]
  intro t ht
  rw [nhds_prod_eq, Filter.mem_prod_iff] at ht
  obtain ⟨A, hA, B, hB, hAB⟩ := ht
  rw [nhds_subtype] at hA
  obtain ⟨V, hV, hVA⟩ := Filter.mem_comap.1 hA
  have hz : ((ex2420Zero : Ex2420X1) : ℝ) = 0 := rfl
  obtain ⟨ε, hε, hεV⟩ := Metric.mem_nhds_iff.1 hV
  rw [hz] at hεV
  obtain ⟨O, hOB, hO, hO1⟩ := mem_nhds_iff.1 hB
  have h1pos : (1 : ℝ) ∈ posIntegers := ⟨1, Nat.one_pos, by norm_num⟩
  have hnone : ∀ n : ℕ, 0 < n → example1417Map (n : ℝ) = example1417Map 1 := by
    intro n hn
    rw [example1417Map_of_mem (x := (n : ℝ)) ⟨n, hn, rfl⟩, example1417Map_of_mem h1pos]
  have hUo : IsOpen (example1417Map ⁻¹' O) := hO.preimage continuous_coinduced_rng
  -- Choose a large index `I ≥ 2` with `1/I < ε/2`.
  obtain ⟨I, hI2, hIε⟩ : ∃ I : ℕ, 2 ≤ I ∧ 1 / (I : ℝ) < ε / 2 := by
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (show (0 : ℝ) < ε / 2 by linarith)
    refine ⟨m + 2, by omega, lt_of_le_of_lt ?_ hm⟩
    exact one_div_le_one_div_of_le (by positivity) (by push_cast; linarith)
  have hIU : (I : ℝ) ∈ example1417Map ⁻¹' O := by
    show example1417Map (I : ℝ) ∈ O
    rw [hnone I (by omega)]
    exact hO1
  obtain ⟨δ, hδ, hδU⟩ := Metric.isOpen_iff.1 hUo _ hIU
  -- Choose a large index `J ≥ 2` with `1/J < min δ (ε/8)`.
  obtain ⟨J, hJ2, hJδ, hJε⟩ : ∃ J : ℕ, 2 ≤ J ∧ 1 / (J : ℝ) < δ ∧ 1 / (J : ℝ) < ε / 8 := by
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (lt_min hδ (show (0 : ℝ) < ε / 8 by linarith))
    have hmJ : 1 / ((m : ℝ) + 2) < min δ (ε / 8) :=
      lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity) (by linarith)) hm
    refine ⟨m + 2, by omega, ?_, ?_⟩
    · push_cast
      exact lt_of_lt_of_le hmJ (min_le_left _ _)
    · push_cast
      exact lt_of_lt_of_le hmJ (min_le_right _ _)
  have hJpos : (0 : ℝ) < (J : ℝ) := by
    have : (2 : ℝ) ≤ J := by exact_mod_cast hJ2
    linarith
  -- The point `x = I + 1/J` lies in `U = f₂⁻¹(O)`.
  have hxU : (I : ℝ) + 1 / (J : ℝ) ∈ example1417Map ⁻¹' O := by
    apply hδU
    rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_of_pos (one_div_pos.mpr hJpos)]
    exact hJδ
  have hBmem : example1417Map ((I : ℝ) + 1 / (J : ℝ)) ∈ B := hOB hxU
  -- The point `a = 1/I + π/J` lies in `X₁` and close to `0`.
  have ha : (1 / (I : ℝ) + Real.pi / (J : ℝ)) ∈ ex2420Set := mem_ex2420Set_of I J hJ2
  have hpos : 0 < 1 / (I : ℝ) + Real.pi / (J : ℝ) := by
    have : (0 : ℝ) < 1 / (I : ℝ) := by
      apply one_div_pos.mpr
      have : (2 : ℝ) ≤ I := by exact_mod_cast hI2
      linarith
    have : 0 < Real.pi / (J : ℝ) := div_pos Real.pi_pos hJpos
    linarith
  have hsmall : 1 / (I : ℝ) + Real.pi / (J : ℝ) < ε := by
    have hπJ : Real.pi / (J : ℝ) ≤ 4 * (1 / (J : ℝ)) := by
      rw [div_eq_mul_one_div]
      exact mul_le_mul_of_nonneg_right Real.pi_le_four (by positivity)
    linarith
  set a : Ex2420X1 := ⟨1 / (I : ℝ) + Real.pi / (J : ℝ), ha⟩ with ha_def
  have haA : a ∈ A := by
    apply hVA
    apply hεV
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos hpos]
    exact hsmall
  have hq : ((a, (I : ℝ) + 1 / (J : ℝ)) : Ex2420X1 × ℝ) ∈ ex2420F :=
    ⟨I, J, hI2, hJ2, rfl, rfl⟩
  exact ⟨ex2420Map (a, (I : ℝ) + 1 / (J : ℝ)), hAB (Set.mk_mem_prod haA hBmem),
    (a, (I : ℝ) + 1 / (J : ℝ)), hq, rfl⟩

/-- Engelking 2.4.20. The point `(0, f₂(1))` does not lie in `f(F)`. -/
theorem ex2420_zero_point_not_mem_image :
    (ex2420Zero, example1417Map 1) ∉ ex2420Map '' ex2420F := by
  rintro ⟨q, ⟨i, j, hi, hj, hq1, -⟩, hq⟩
  have h0 : ((q.1 : Ex2420X1) : ℝ) = 0 :=
    congrArg (fun p : Ex2420X1 × Example1417Space => ((p.1 : Ex2420X1) : ℝ)) hq
  have hsum : 1 / (i : ℝ) + Real.pi / (j : ℝ) = 0 := by
    rw [← hq1]
    exact h0
  have hipos : (0 : ℝ) < (i : ℝ) := by
    have : (2 : ℝ) ≤ i := by exact_mod_cast hi
    linarith
  have hjpos : (0 : ℝ) < (j : ℝ) := by
    have : (2 : ℝ) ≤ j := by exact_mod_cast hj
    linarith
  have h1 : 0 < 1 / (i : ℝ) := one_div_pos.mpr hipos
  have h2 : 0 < Real.pi / (j : ℝ) := div_pos Real.pi_pos hjpos
  linarith

/-- Engelking 2.4.20. The image `f(F)` is not closed in `Y₁ × Y₂`. -/
theorem not_isClosed_image_ex2420F : ¬ IsClosed (ex2420Map '' ex2420F) := by
  intro hc
  have hmem := ex2420_zero_point_mem_closure_image
  rw [hc.closure_eq] at hmem
  exact ex2420_zero_point_not_mem_image hmem

/-- Engelking 2.4.20. The set `F` is the full preimage of its image under `f`. -/
theorem ex2420F_eq_preimage_image : ex2420F = ex2420Map ⁻¹' (ex2420Map '' ex2420F) := by
  ext q
  constructor
  · intro hq
    exact ⟨q, hq, rfl⟩
  · rintro ⟨p, hp, hpq⟩
    have hpq' : (p.1, example1417Map p.2) = (q.1, example1417Map q.2) := hpq
    obtain ⟨h1, h2⟩ := Prod.mk.inj hpq'
    obtain ⟨i, j, hi, hj, -, hp2⟩ := id hp
    have hpN : p.2 ∉ posIntegers := by
      rw [hp2]
      exact ex2420_nonint i j hj
    have hqN : q.2 ∉ posIntegers := by
      intro hm
      rw [example1417Map_of_mem hm, example1417Map_of_not_mem hpN] at h2
      exact Option.some_ne_none _ h2
    rw [example1417Map_of_not_mem hpN, example1417Map_of_not_mem hqN] at h2
    have h2' : q.2 = p.2 := (congrArg Subtype.val (Option.some.inj h2)).symm
    have hqp : q = p := Prod.ext h1.symm h2'
    rw [hqp]
    exact hp

/-- Engelking 2.4.20. The product `f = f₁ × f₂` is not a quotient mapping. -/
theorem not_isQuotientMapping_ex2420Map : ¬ IsQuotientMapping ex2420Map := by
  intro h
  obtain ⟨-, hq⟩ := isQuotientMapping_iff.1 h
  apply not_isClosed_image_ex2420F
  apply (hq.isCoinducing.isClosed_preimage).1
  rw [← ex2420F_eq_preimage_image]
  exact isClosed_ex2420F

end Engelking
