import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- A set is functionally open once it is the set of points where a continuous real function is
nonzero. -/
private lemma fo_of_ne_zero {X : Type u} [TopologicalSpace X] {A : Set X} {p : X → ℝ}
    (hp : Continuous p) (hA : ∀ x, x ∈ A ↔ p x ≠ 0) : IsFunctionallyOpen A := by
  rw [isFunctionallyOpen_iff_exists_real]
  refine ⟨p, hp, ?_⟩
  ext x
  simp [hA x]

/-- For a real number `c`, `max c 0` is nonzero exactly when `c` is positive. -/
private lemma max_ne_zero_iff_pos {c : ℝ} : max c 0 ≠ 0 ↔ 0 < c := by
  constructor
  · intro h
    by_contra hc
    exact h (max_eq_right (not_lt.1 hc))
  · intro h
    rw [max_eq_left h.le]
    exact h.ne'

/-- Summability of the weights `2^{-(i+1)}`. -/
private lemma summable_half_pow : Summable (fun i : ℕ => (1/2 : ℝ)^(i+1)) := by
  have h := summable_geometric_two.mul_left (1/2 : ℝ)
  convert h using 1
  funext i
  ring

/-- Each weighted term `2^{-(i+1)} g_i(x)` is dominated by its weight. -/
private lemma norm_weighted_le {X : Type u} (g : ℕ → X → ℝ) (hg : ∀ i x, 0 ≤ g i x ∧ g i x ≤ 1)
    (i : ℕ) (x : X) : ‖(1/2 : ℝ)^(i+1) * g i x‖ ≤ (1/2 : ℝ)^(i+1) := by
  rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (by positivity) (hg i x).1)]
  exact mul_le_of_le_one_right (by positivity) (hg i x).2

private lemma summable_weighted {X : Type u} (g : ℕ → X → ℝ) (hg : ∀ i x, 0 ≤ g i x ∧ g i x ≤ 1)
    (x : X) : Summable (fun i : ℕ => (1/2 : ℝ)^(i+1) * g i x) :=
  Summable.of_norm_bounded summable_half_pow (fun i => norm_weighted_le g hg i x)

/-- The averaged function `∑ 2^{-(i+1)} g_i` is continuous. -/
private lemma continuous_weighted_sum {X : Type u} [TopologicalSpace X] (g : ℕ → X → ℝ)
    (hgc : ∀ i, Continuous (g i)) (hg : ∀ i x, 0 ≤ g i x ∧ g i x ≤ 1) :
    Continuous (fun x => ∑' i, (1/2 : ℝ)^(i+1) * g i x) :=
  continuous_tsum (fun i => continuous_const.mul (hgc i)) summable_half_pow
    (fun i x => norm_weighted_le g hg i x)

/-- If `g_i(x) = 0` for `i < m`, then the averaged sum at `x` is at most `2^{-m}`. -/
private lemma weighted_sum_tail_le {X : Type u} (g : ℕ → X → ℝ) (hg : ∀ i x, 0 ≤ g i x ∧ g i x ≤ 1)
    (x : X) (m : ℕ) (hm : ∀ i < m, g i x = 0) :
    ∑' i, (1/2 : ℝ)^(i+1) * g i x ≤ (1/2 : ℝ)^m := by
  rw [← Summable.sum_add_tsum_nat_add m (summable_weighted g hg x)]
  have h0 : ∑ i ∈ Finset.range m, (1/2 : ℝ)^(i+1) * g i x = 0 :=
    Finset.sum_eq_zero fun i hi => by rw [hm i (Finset.mem_range.1 hi), mul_zero]
  rw [h0, zero_add]
  have hle : ∑' i : ℕ, (1/2 : ℝ)^(i+m+1) * g (i+m) x
      ≤ ∑' i : ℕ, (1/2 : ℝ)^(m+1) * (1/2 : ℝ)^i := by
    refine Summable.tsum_le_tsum (fun i => ?_) ((summable_nat_add_iff m).2 (summable_weighted g hg x))
      ((summable_geometric_two).mul_left _)
    calc (1/2 : ℝ)^(i+m+1) * g (i+m) x ≤ (1/2 : ℝ)^(i+m+1) :=
          mul_le_of_le_one_right (by positivity) (hg _ _).2
      _ = (1/2 : ℝ)^(m+1) * (1/2 : ℝ)^i := by ring
  rw [tsum_mul_left, tsum_geometric_two] at hle
  have e : (1/2 : ℝ)^(m+1) * 2 = (1/2 : ℝ)^m := by ring
  exact hle.trans_eq e

/-- A positive weighted sum: if `g_j(x) > 0` then the averaged sum at `x` is positive. -/
private lemma weighted_sum_pos {X : Type u} (g : ℕ → X → ℝ) (hg : ∀ i x, 0 ≤ g i x ∧ g i x ≤ 1)
    (j : ℕ) (x : X) (hgpos : 0 < g j x) : 0 < ∑' i, (1/2 : ℝ)^(i+1) * g i x :=
  lt_of_lt_of_le (mul_pos (by positivity) hgpos)
    ((summable_weighted g hg x).le_tsum j (fun k _ => mul_nonneg (by positivity) (hg k x).1))

/-- Pick the least `n` with `1/(n+1) ≤ t`. -/
private lemma exists_least_inv (t : ℝ) (ht : 0 < t) :
    ∃ n : ℕ, 1 / ((n:ℝ) + 1) ≤ t ∧ ∀ m < n, ¬ 1 / ((m:ℝ) + 1) ≤ t := by
  classical
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt ht
  have hex : ∃ n : ℕ, 1 / ((n:ℝ) + 1) ≤ t := ⟨n, hn.le⟩
  exact ⟨Nat.find hex, Nat.find_spec hex, fun m hm => Nat.find_min hex hm⟩

/-- The key inequality `2^{-(n+1)} < 1/(n+1)`. -/
private lemma half_pow_lt_inv (n : ℕ) : (1/2 : ℝ)^(n+1) < 1 / ((n:ℝ) + 1) := by
  have h2 : (n:ℝ) + 1 < 2 ^ (n + 1) := by exact_mod_cast Nat.lt_two_pow_self (n := n + 1)
  rw [one_div_pow]
  exact one_div_lt_one_div_of_lt (by positivity) h2

/-- The lower threshold `1/(k+2)`. -/
private noncomputable def lowT (k : ℕ) : ℝ := 1 / ((k:ℝ) + 2)

/-- The upper threshold: `2` for `k = 0` (no constraint, as the book's `F_0 = ∅`), and `1/k`
otherwise. -/
private noncomputable def upT (k : ℕ) : ℝ := if k = 0 then 2 else 1 / (k:ℝ)

private lemma upT_of_ne_zero {k : ℕ} (hk : k ≠ 0) : upT k = 1 / (k:ℝ) := by
  unfold upT
  simp only [hk, ite_false]

/-- The sets `U_j ∩ {lowT k < f} ∩ {f < upT k}`, written as the nonzero set of a continuous
real function. -/
private noncomputable def piece {X : Type u} (g : ℕ → X → ℝ) (f : X → ℝ) (k j : ℕ) : Set X :=
  {x | g j x * max (f x - lowT k) 0 * max (upT k - f x) 0 ≠ 0}

private lemma mem_piece {X : Type u} {g : ℕ → X → ℝ} {f : X → ℝ} {k j : ℕ} {x : X} :
    x ∈ piece g f k j ↔ g j x ≠ 0 ∧ lowT k < f x ∧ f x < upT k := by
  unfold piece
  rw [mem_ofPred_eq, mul_ne_zero_iff, mul_ne_zero_iff, max_ne_zero_iff_pos,
    max_ne_zero_iff_pos, sub_pos, sub_pos, and_assoc]

private lemma piece_fo {X : Type u} [TopologicalSpace X] (g : ℕ → X → ℝ)
    (hgc : ∀ j, Continuous (g j)) (f : X → ℝ) (hfc : Continuous f) (k j : ℕ) :
    IsFunctionallyOpen (piece g f k j) :=
  fo_of_ne_zero (p := fun x => g j x * max (f x - lowT k) 0 * max (upT k - f x) 0)
    (((hgc j).mul ((hfc.sub continuous_const).max continuous_const)).mul
      ((continuous_const.sub hfc).max continuous_const))
    (fun _ => Iff.rfl)

/-- Two pieces with indices `k + 2 ≤ m` are disjoint. -/
private lemma piece_disjoint {X : Type u} (g : ℕ → X → ℝ) (f : X → ℝ) (k m j i : ℕ)
    (hkm : k + 2 ≤ m) : Disjoint (piece g f k j) (piece g f m i) := by
  rw [Set.disjoint_left]
  intro x h1 h2
  rw [mem_piece] at h1 h2
  have hm0 : m ≠ 0 := by omega
  have hcast : (k:ℝ) + 2 ≤ (m:ℝ) := by exact_mod_cast hkm
  have hle : upT m ≤ lowT k := by
    rw [upT_of_ne_zero hm0]
    unfold lowT
    exact one_div_le_one_div_of_le (by positivity) hcast
  linarith [h1.2.1, h2.2.2]

/-- Engelking's `U_i = {g_i ≠ 0}` with `g_i : X → [0,1]` continuous. -/
private lemma exists_real_indicators {X : Type u} [TopologicalSpace X] (U : ℕ → Set X)
    (hU : ∀ i, IsFunctionallyOpen (U i)) :
    ∃ g : ℕ → X → ℝ, (∀ j, Continuous (g j)) ∧ (∀ j x, 0 ≤ g j x ∧ g j x ≤ 1) ∧
      ∀ j x, x ∈ U j ↔ g j x ≠ 0 := by
  have hU' : ∀ j, ∃ G : X → unitInterval, Continuous G ∧ (U j)ᶜ = G ⁻¹' {0} :=
    fun j => hU j
  choose G hGc hGeq using hU'
  refine ⟨fun j x => ((G j x : unitInterval) : ℝ), fun j => ?_, fun j x => ?_, fun j x => ?_⟩
  · exact continuous_subtype_val.comp (hGc j)
  · exact ⟨(G j x).2.1, (G j x).2.2⟩
  · have h : x ∈ (U j)ᶜ ↔ x ∈ G j ⁻¹' {0} := by rw [hGeq j]
    simp only [mem_compl_iff, mem_preimage, mem_singleton_iff] at h
    constructor
    · intro hx hz
      exact (h.2 (Subtype.ext hz)) hx
    · intro hz
      by_contra hx
      exact hz (by simp [h.1 hx])

/-- The averaged function `x ↦ ∑ 2^{-(i+1)} g_i(x)`. -/
private noncomputable def avgf {X : Type u} (g : ℕ → X → ℝ) (x : X) : ℝ :=
  ∑' i, (1/2 : ℝ)^(i+1) * g i x

/-- The witnesses for a point: a least `n` with `1/(n+1) ≤ f x` and an index `j ≤ n` with
`x ∈ U_j`, where `f = ∑ 2^{-(i+1)} g_i`. -/
private lemma exists_index {X : Type u} [TopologicalSpace X] (U : ℕ → Set X) (hcover : IsCover U)
    (g : ℕ → X → ℝ) (hg : ∀ j x, 0 ≤ g j x ∧ g j x ≤ 1) (hmem : ∀ j x, x ∈ U j ↔ g j x ≠ 0)
    (f : X → ℝ) (hf : ∀ x, f x = ∑' i, (1/2 : ℝ)^(i+1) * g i x) (x : X) :
    ∃ n j : ℕ, j ≤ n ∧ x ∈ U j ∧ lowT n < f x ∧ f x < upT n := by
  obtain ⟨j0, hj0⟩ := isCover_iff_forall_exists.1 hcover x
  have hpos : 0 < f x := by
    have hgpos : 0 < g j0 x := lt_of_le_of_ne (hg j0 x).1 (Ne.symm ((hmem j0 x).1 hj0))
    rw [hf]
    exact weighted_sum_pos g hg j0 x hgpos
  obtain ⟨n, hn, hmin⟩ := exists_least_inv (f x) hpos
  have hj : ∃ j, j ≤ n ∧ x ∈ U j := by
    by_contra hcon
    simp only [not_exists, not_and] at hcon
    have hz : ∀ i < n + 1, g i x = 0 := by
      intro i hi
      by_contra hne
      exact hcon i (by omega) ((hmem i x).2 hne)
    have h1 : f x ≤ (1/2 : ℝ)^(n+1) := by
      rw [hf]
      exact weighted_sum_tail_le g hg x (n+1) hz
    have h3 := half_pow_lt_inv n
    linarith
  obtain ⟨j, hjn, hxj⟩ := hj
  refine ⟨n, j, hjn, hxj, ?_, ?_⟩
  · unfold lowT
    exact lt_of_lt_of_le (one_div_lt_one_div_of_lt (by positivity) (by linarith)) hn
  · unfold upT
    by_cases hn0 : n = 0
    · simp only [hn0, ite_true]
      have h0 : f x ≤ (1/2 : ℝ)^0 := by
        rw [hf]
        exact weighted_sum_tail_le g hg x 0 (fun i hi => absurd hi (Nat.not_lt_zero i))
      rw [pow_zero] at h0
      linarith
    · simp only [hn0, ite_false]
      obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
      have h4 := not_le.1 (hmin m (by omega))
      push_cast
      exact h4

/-- Engelking 5.2.4. Any countable cover of a space by functionally open sets has a countable
star-finite refinement that also consists of functionally open sets. The cover is indexed by `ℕ`,
as in the book's `{U_i}_{i=1}^∞`; the index is shifted to start at `0`. -/
theorem exists_countable_starFinite_functionallyOpen_refinement {X : Type u} [TopologicalSpace X]
    (U : ℕ → Set X) (hcover : IsCover U) (hU : ∀ i, IsFunctionallyOpen (U i)) :
    ∃ (T : Type u) (B : T → Set X), Countable T ∧ IsCover B ∧ IsRefinement B U ∧
      IsStarFinite B ∧ ∀ t, IsFunctionallyOpen (B t) := by
  obtain ⟨g, hgc, hg01, hmem⟩ := exists_real_indicators U hU
  have hfc : Continuous (avgf g) := continuous_weighted_sum g hgc hg01
  refine ⟨ULift.{u} {p : ℕ × ℕ // p.2 ≤ p.1}, fun t => piece g (avgf g) t.down.1.1 t.down.1.2,
    inferInstance, ?_, ?_, ?_, fun t => piece_fo g hgc (avgf g) hfc _ _⟩
  · apply isCover_iff_forall_exists.2
    intro x
    obtain ⟨n, j, hjn, hxj, h1, h2⟩ := exists_index U hcover g hg01 hmem (avgf g) (fun _ => rfl) x
    exact ⟨ULift.up ⟨(n, j), hjn⟩, mem_piece.2 ⟨(hmem j x).1 hxj, h1, h2⟩⟩
  · unfold IsRefinement
    intro t
    exact ⟨t.down.1.2, fun x hx => (hmem _ _).2 (mem_piece.1 hx).1⟩
  · intro t0
    have hφ : Function.Injective (fun s : ULift.{u} {p : ℕ × ℕ // p.2 ≤ p.1} => s.down.1) := by
      intro s s' h
      exact ULift.ext (Subtype.ext h)
    have hfin : ((Set.Iic (t0.down.1.1 + 1)) ×ˢ (Set.Iic (t0.down.1.1 + 1))).Finite :=
      (Set.finite_Iic _).prod (Set.finite_Iic _)
    refine (Set.Finite.preimage hφ.injOn hfin).subset ?_
    rintro s ⟨x, hx1, hx2⟩
    have hx1' : x ∈ piece g (avgf g) s.down.1.1 s.down.1.2 := hx1
    have hx2' : x ∈ piece g (avgf g) t0.down.1.1 t0.down.1.2 := hx2
    have hk : s.down.1.1 ≤ t0.down.1.1 + 1 := by
      by_contra hc
      have hc' := not_le.1 hc
      have hd := piece_disjoint g (avgf g) t0.down.1.1 s.down.1.1 t0.down.1.2 s.down.1.2 (by omega)
      exact Set.disjoint_left.1 hd hx2' hx1'
    simp only [Set.mem_preimage, Set.mem_prod, Set.mem_Iic]
    exact ⟨hk, le_trans s.down.2 hk⟩

end Engelking
