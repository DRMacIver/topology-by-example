import Engelking.Glossary.Ch7
import Engelking.Ch6.S6_2.I6_2_18
import Engelking.Ch7.S7_1.I7_1_11
import Engelking.Ch7.S7_2.I7_2_1
open Set Topology
namespace Engelking

/-! Helpers for Example 7.2.11. The points of `Q_0^n` are the points of `ℝ^n` with no irrational coordinate.
Each `Q_0^n` has a base of clopen sets (boxes with irrational endpoints), it is second countable hence Lindelöf,
so `ind = 0` and, by 7.1.11, `dim = 0`. -/

/-- A point lies in `Q_0^n` iff none of its coordinates is irrational. -/
private lemma c27211_mem_zero_iff {n : ℕ} {x : Fin n → ℝ} :
    x ∈ QmnSet 0 n ↔ ∀ i, ¬ Irrational (x i) := by
  rw [mem_QmnSet_iff, Set.ncard_eq_zero, Set.eq_empty_iff_forall_notMem]
  simp

/-- A real number which is not irrational is rational. -/
private lemma c27211_rat {y : ℝ} (hy : ¬ Irrational y) : y ∈ Set.range ((↑) : ℚ → ℝ) := by
  simpa [Irrational] using hy

/-- A rational number differs from an irrational number. -/
private lemma c27211_ne {y a : ℝ} (hy : ¬ Irrational y) (ha : Irrational a) : y ≠ a := by
  rintro rfl
  exact ha (c27211_rat hy)

/-- Membership of `y` in `Q_0^n` makes strict and non-strict box conditions with irrational endpoints agree. -/
private lemma c27211_box_iff {n : ℕ} (a b : Fin n → ℝ) (ha : ∀ i, Irrational (a i))
    (hb : ∀ i, Irrational (b i)) (y : Fin n → ℝ) (hy : y ∈ QmnSet 0 n) :
    (∀ i, a i < y i ∧ y i < b i) ↔ (∀ i, a i ≤ y i ∧ y i ≤ b i) := by
  have hy' := c27211_mem_zero_iff.1 hy
  constructor
  · intro h i
    exact ⟨(h i).1.le, (h i).2.le⟩
  · intro h i
    exact ⟨lt_of_le_of_ne (h i).1 (c27211_ne (hy' i) (ha i)).symm,
      lt_of_le_of_ne (h i).2 (c27211_ne (hy' i) (hb i))⟩

/-- Around any point of an open set `O ⊆ ℝ^n` there is a box with irrational endpoints inside `O`. -/
private lemma c27211_box {n : ℕ} (x : Fin n → ℝ) {O : Set (Fin n → ℝ)} (hO : IsOpen O) (hx : x ∈ O) :
    ∃ a b : Fin n → ℝ, (∀ i, Irrational (a i)) ∧ (∀ i, Irrational (b i)) ∧
      (∀ i, a i < x i) ∧ (∀ i, x i < b i) ∧
      Set.univ.pi (fun i => Set.Ioo (a i) (b i)) ⊆ O := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hO x hx
  have h1 : ∀ i, ∃ r : ℝ, Irrational r ∧ x i - ε < r ∧ r < x i := fun i =>
    exists_irrational_btwn (by linarith)
  have h2 : ∀ i, ∃ r : ℝ, Irrational r ∧ x i < r ∧ r < x i + ε := fun i =>
    exists_irrational_btwn (by linarith)
  choose a ha hal har using h1
  choose b hb hbl hbr using h2
  refine ⟨a, b, ha, hb, fun i => har i, fun i => hbl i, ?_⟩
  intro y hy
  apply hball
  rw [Metric.mem_ball, dist_pi_lt_iff hε]
  intro i
  have hyi := Set.mem_Ioo.1 (Set.mem_univ_pi.1 hy i)
  rw [Real.dist_eq, abs_sub_lt_iff]
  constructor
  · linarith [hyi.2, hbr i]
  · linarith [hyi.1, hal i]

/-- `Q_0^n` has a base of clopen sets: every neighbourhood of a point contains a clopen neighbourhood. -/
private lemma c27211_clopen_base (n : ℕ) (x : ↥(QmnSet 0 n)) (V : Set ↥(QmnSet 0 n)) (hV : IsNbhd x V) :
    ∃ U : Set ↥(QmnSet 0 n), IsNbhd x U ∧ U ⊆ V ∧ IsClopen U := by
  obtain ⟨hVo, hxV⟩ := hV
  obtain ⟨O, hO, hOV⟩ := isOpen_induced_iff.1 hVo
  have hxO : x.1 ∈ O := by
    rw [← hOV] at hxV
    exact hxV
  obtain ⟨a, b, ha, hb, hxa, hxb, hsub⟩ := c27211_box x.1 hO hxO
  set U : Set ↥(QmnSet 0 n) := Subtype.val ⁻¹' (Set.univ.pi fun i => Set.Ioo (a i) (b i)) with hUdef
  have hUo : IsOpen U :=
    (isOpen_set_pi Set.finite_univ (fun i _ => isOpen_Ioo)).preimage continuous_subtype_val
  have hset : U = Subtype.val ⁻¹' (Set.univ.pi fun i => Set.Icc (a i) (b i)) := by
    ext y
    simp only [hUdef, Set.mem_preimage, Set.mem_univ_pi, Set.mem_Ioo, Set.mem_Icc]
    exact c27211_box_iff a b ha hb y.1 y.2
  have hUc : IsClosed U := by
    rw [hset]
    exact (isClosed_set_pi fun i _ => isClosed_Icc).preimage continuous_subtype_val
  refine ⟨U, ⟨hUo, ?_⟩, ?_, ⟨hUc, hUo⟩⟩
  · exact Set.mem_univ_pi.2 fun i => ⟨hxa i, hxb i⟩
  · intro y hy
    rw [← hOV]
    exact hsub hy

/-- Level `1` of `IndLEShift` holds for `Q_0^n`: the clopen neighbourhoods have empty frontier. -/
private lemma c27211_indLEShift_one (n : ℕ) : IndLEShift 1 ↥(QmnSet 0 n) := by
  intro x V hV
  obtain ⟨U, hU, hUV, hC⟩ := c27211_clopen_base n x V hV
  exact ⟨U, hU, hUV, Set.isEmpty_coe_sort.2 (isClopen_iff_frontier_eq_empty.1 hC)⟩

/-- The level value of any predicate is at least `-1`. -/
private lemma c27211_levelValue_ge (P : ℕ → Prop) :
    ((-1 : ℤ) : WithTop ℤ) ≤ levelValue P := by
  classical
  unfold levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    have := Nat.zero_le (Nat.find h)
    omega
  · exact le_top

/-- A value in `WithTop ℤ` which is at most `0`, at least `-1` and not `-1` equals `0`. -/
private lemma c27211_eq_zero_of_bounds (v : WithTop ℤ) (h1 : v ≤ ((0 : ℤ) : WithTop ℤ))
    (h2 : ((-1 : ℤ) : WithTop ℤ) ≤ v) (h3 : v ≠ ((-1 : ℤ) : WithTop ℤ)) :
    v = ((0 : ℤ) : WithTop ℤ) := by
  induction v using WithTop.recTopCoe with
  | top => simp at h1
  | coe m =>
    have hm1 : (-1 : ℤ) ≤ m := by exact_mod_cast h2
    have hm0 : m ≤ 0 := by exact_mod_cast h1
    have hmne : m ≠ -1 := fun e => h3 (by rw [e])
    have hm : m = 0 := by omega
    rw [hm]

/-- `Q_0^n` has `ind` equal to `0`. -/
private lemma c27211_ind_eq_zero (n : ℕ) : ind ↥(QmnSet 0 n) = ((0 : ℤ) : WithTop ℤ) := by
  have hne : Nonempty ↥(QmnSet 0 n) :=
    ⟨⟨0, c27211_mem_zero_iff.2 fun i h => h ⟨0, by simp⟩⟩⟩
  have hle : ind ↥(QmnSet 0 n) ≤ ((0 : ℕ) : WithTop ℤ) := (ind_le_iff _ 0).2 (c27211_indLEShift_one n)
  have hge : ((-1 : ℤ) : WithTop ℤ) ≤ ind ↥(QmnSet 0 n) := c27211_levelValue_ge _
  have hne1 : ind ↥(QmnSet 0 n) ≠ ((-1 : ℤ) : WithTop ℤ) := by
    intro h
    obtain ⟨x⟩ := hne
    exact (ind_eq_neg_one_iff _).1 h |>.elim x
  exact c27211_eq_zero_of_bounds _ (by simpa using hle) hge hne1

/-- Engelking 7.2.11 (the case `m = 0`, which the book takes from 6.2.18): the subspace `Q_0^n` of `ℝ^n`,
consisting of the points with no irrational coordinate, has covering dimension `0`, for every `n ≥ 1`. -/
theorem dim_QmnSet_zero_eq_zero (n : ℕ) (hn : 1 ≤ n) :
    dim ↥(QmnSet 0 n) = ((0 : ℤ) : WithTop ℤ) := by
  have _hn1 := hn
  have hL : IsLindelofSpace ↥(QmnSet 0 n) := isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩
  exact (isLindelofSpace_ind_eq_zero_iff_dim_eq_zero hL).1 (c27211_ind_eq_zero n)

/-- A rational number is not irrational. -/
private lemma c27211_not_irr_rat (r : ℚ) : ¬ Irrational (r : ℝ) := fun h => h ⟨r, rfl⟩

/-- Every real number which is not irrational has a rational representative (chosen coordinatewise). -/
private lemma c27211_choose_rat {n : ℕ} (z : Fin n → ℝ) :
    ∃ q : Fin n → ℚ, ∀ i, ¬ Irrational (z i) → (q i : ℝ) = z i := by
  have h : ∀ i, ∃ r : ℚ, ¬ Irrational (z i) → (r : ℝ) = z i := by
    intro i
    by_cases hi : Irrational (z i)
    · exact ⟨0, fun h' => absurd hi h'⟩
    · obtain ⟨r, hr⟩ := c27211_rat hi
      exact ⟨r, fun _ => hr⟩
  choose q hq using h
  exact ⟨q, hq⟩

/-- The coordinates of `z` which are rational. -/
private noncomputable def c27211_ratCoords {n : ℕ} (z : Fin n → ℝ) : Finset (Fin n) :=
  open scoped Classical in Finset.univ.filter (fun i => ¬ Irrational (z i))

/-- Membership in `c27211_ratCoords`. -/
private lemma c27211_mem_ratCoords {n : ℕ} {z : Fin n → ℝ} {i : Fin n} :
    i ∈ c27211_ratCoords z ↔ ¬ Irrational (z i) := by
  unfold c27211_ratCoords
  simp

/-- A point of `Q_m^n` has exactly `n - m` rational coordinates. -/
private lemma c27211_card_ratCoords {n m : ℕ} {z : Fin n → ℝ} (hz : z ∈ QmnSet m n) :
    (c27211_ratCoords z).card = n - m := by
  have hset : ((c27211_ratCoords z : Finset (Fin n)) : Set (Fin n)) = {i : Fin n | Irrational (z i)}ᶜ := by
    ext i
    simp [c27211_mem_ratCoords]
  have h1 : {i : Fin n | Irrational (z i)}.ncard = m := hz
  have h2 := Set.ncard_add_ncard_compl {i : Fin n | Irrational (z i)}
  rw [Nat.card_eq_fintype_card, Fintype.card_fin] at h2
  rw [← Set.ncard_coe_finset, hset]
  omega

/-- If `z ∈ Q_m^n` has rational coordinates on `J` and `#J = n - m`, the other coordinates are irrational. -/
private lemma c27211_irr_of_notMem {n m : ℕ} {z : Fin n → ℝ} {J : Finset (Fin n)} (hz : z ∈ QmnSet m n)
    (hJ : J.card = n - m) (hmn : m ≤ n) (hrat : ∀ i ∈ J, ¬ Irrational (z i)) :
    ∀ i, i ∉ J → Irrational (z i) := by
  intro i hi
  have h1 : {j : Fin n | Irrational (z j)}.ncard = m := hz
  have hsub : {j : Fin n | Irrational (z j)} ⊆ ((Finset.univ \ J : Finset (Fin n)) : Set (Fin n)) := by
    intro j hj
    rw [Finset.mem_coe, Finset.mem_sdiff]
    exact ⟨Finset.mem_univ _, fun hjJ => hrat j hjJ hj⟩
  have hcard : ((Finset.univ \ J : Finset (Fin n)) : Set (Fin n)).ncard = m := by
    rw [Set.ncard_coe_finset, Finset.card_univ_sdiff, Fintype.card_fin, hJ]
    omega
  have heq := Set.eq_of_subset_of_ncard_le hsub (by omega)
  have hi' : i ∈ ((Finset.univ \ J : Finset (Fin n)) : Set (Fin n)) :=
    Finset.mem_coe.2 (Finset.mem_sdiff.2 ⟨Finset.mem_univ _, hi⟩)
  rw [← heq] at hi'
  exact hi'

/-- The point with irrational coordinates off `J` and zero on `J` lies in `Q_m^n` when `#J = n - m`. -/
private lemma c27211_mem_of_card {n m : ℕ} (J : Finset (Fin n)) (hJ : J.card = n - m) (hmn : m ≤ n) :
    (fun i => if i ∈ J then (0 : ℝ) else Real.sqrt 2) ∈ QmnSet m n := by
  classical
  show {i : Fin n | Irrational ((fun i => if i ∈ J then (0 : ℝ) else Real.sqrt 2) i)}.ncard = m
  have h2 : {i : Fin n | Irrational ((fun i => if i ∈ J then (0 : ℝ) else Real.sqrt 2) i)} =
      ((Finset.univ \ J : Finset (Fin n)) : Set (Fin n)) := by
    ext i
    by_cases hi : i ∈ J
    · simp [hi]
    · simp [hi, irrational_sqrt_two]
  rw [h2, Set.ncard_coe_finset, Finset.card_univ_sdiff, Fintype.card_fin, hJ]
  omega

/-- The piece of `Q_m^n` on which the coordinates in `J` take the prescribed rational values. -/
private def c27211_piece {n m : ℕ} (p : {J : Finset (Fin n) // J.card = n - m} × (Fin n → ℚ)) :
    Set ↥(QmnSet m n) :=
  {x | ∀ i ∈ p.1.1, x.1 i = (p.2 i : ℝ)}

private lemma c27211_piece_iff {n m : ℕ} {p : {J : Finset (Fin n) // J.card = n - m} × (Fin n → ℚ)}
    {z : ↥(QmnSet m n)} : z ∈ c27211_piece p ↔ ∀ i ∈ p.1.1, z.1 i = (p.2 i : ℝ) :=
  Iff.rfl

private lemma c27211_piece_closed {n m : ℕ} (p : {J : Finset (Fin n) // J.card = n - m} × (Fin n → ℚ)) :
    IsClosed (c27211_piece p) := by
  have : c27211_piece p = ⋂ i, ⋂ (_ : i ∈ p.1.1), {x : ↥(QmnSet m n) | x.1 i = (p.2 i : ℝ)} := by
    ext x
    simp [c27211_piece]
  rw [this]
  exact isClosed_iInter fun i => isClosed_iInter fun _ =>
    isClosed_eq ((continuous_apply i).comp continuous_subtype_val) continuous_const

/-- The clopen-base property gives `ind ≤ 0`, hence for Lindelöf spaces `dim ≤ 0`. -/
private lemma c27211_indLEShift_of_clopen {Y : Type} [TopologicalSpace Y]
    (hcl : ∀ (x : Y) (V : Set Y), IsNbhd x V → ∃ U : Set Y, IsNbhd x U ∧ U ⊆ V ∧ IsClopen U) :
    IndLEShift 1 Y := by
  intro x V hV
  obtain ⟨U, hU, hUV, hC⟩ := hcl x V hV
  exact ⟨U, hU, hUV, Set.isEmpty_coe_sort.2 (isClopen_iff_frontier_eq_empty.1 hC)⟩

/-- A Lindelöf space with a base of clopen sets has `dim ≤ 0`. -/
private lemma c27211_dim_le_zero {Y : Type} [TopologicalSpace Y] (hL : IsLindelofSpace Y)
    (hcl : ∀ (x : Y) (V : Set Y), IsNbhd x V → ∃ U : Set Y, IsNbhd x U ∧ U ⊆ V ∧ IsClopen U) :
    dim Y ≤ ((0 : ℤ) : WithTop ℤ) := by
  classical
  by_cases hne : Nonempty Y
  · have hind : ind Y ≤ ((0 : ℕ) : WithTop ℤ) := (ind_le_iff Y 0).2 (c27211_indLEShift_of_clopen hcl)
    have hge : ((-1 : ℤ) : WithTop ℤ) ≤ ind Y := c27211_levelValue_ge _
    have hne1 : ind Y ≠ ((-1 : ℤ) : WithTop ℤ) := by
      intro h
      obtain ⟨x⟩ := hne
      exact ((ind_eq_neg_one_iff Y).1 h).elim x
    have h0 : ind Y = ((0 : ℤ) : WithTop ℤ) :=
      c27211_eq_zero_of_bounds _ (by simpa using hind) hge hne1
    exact le_of_eq ((isLindelofSpace_ind_eq_zero_iff_dim_eq_zero hL).1 h0)
  · have hE : IsEmpty Y := not_nonempty_iff.1 hne
    exact ((dim_eq_neg_one_iff Y).2 ((dimLE_neg_one_iff Y).2 hE)).le.trans
      (WithTop.coe_le_coe.2 (by norm_num))

/-- Box criterion: if the points of `Y` are embedded in `ℝ^n` and every point has a small box
(with endpoints avoiding all coordinates of all points) then the sets `g⁻¹ box` form a clopen base. -/
private lemma c27211_clopen_of_box {n : ℕ} {Y : Type} [TopologicalSpace Y] (g : Y → (Fin n → ℝ))
    (hg : Topology.IsInducing g)
    (hbox : ∀ (y : Y) (O : Set (Fin n → ℝ)), IsOpen O → g y ∈ O →
      ∃ a b : Fin n → ℝ, (∀ i, a i < g y i ∧ g y i < b i) ∧
        Set.univ.pi (fun i => Set.Ioo (a i) (b i)) ⊆ O ∧
        ∀ z : Y, ∀ i, g z i ≠ a i ∧ g z i ≠ b i) :
    ∀ (x : Y) (V : Set Y), IsNbhd x V → ∃ U : Set Y, IsNbhd x U ∧ U ⊆ V ∧ IsClopen U := by
  intro x V hV
  obtain ⟨hVo, hxV⟩ := hV
  obtain ⟨O, hO, hOV⟩ := hg.isOpen_iff.1 hVo
  have hxO : g x ∈ O := by
    rw [← hOV] at hxV
    exact hxV
  obtain ⟨a, b, hab, hsub, hne⟩ := hbox x O hO hxO
  have hBo : IsOpen (Set.univ.pi fun i => Set.Ioo (a i) (b i)) :=
    isOpen_set_pi Set.finite_univ (fun i _ => isOpen_Ioo)
  have hBc : IsClosed (Set.univ.pi fun i => Set.Icc (a i) (b i)) :=
    isClosed_set_pi fun i _ => isClosed_Icc
  have hset : g ⁻¹' (Set.univ.pi fun i => Set.Ioo (a i) (b i)) =
      g ⁻¹' (Set.univ.pi fun i => Set.Icc (a i) (b i)) := by
    ext z
    simp only [Set.mem_preimage, Set.mem_univ_pi, Set.mem_Ioo, Set.mem_Icc]
    constructor
    · intro h i
      exact ⟨(h i).1.le, (h i).2.le⟩
    · intro h i
      exact ⟨lt_of_le_of_ne (h i).1 (hne z i).1.symm, lt_of_le_of_ne (h i).2 (hne z i).2⟩
  refine ⟨g ⁻¹' (Set.univ.pi fun i => Set.Ioo (a i) (b i)), ⟨hBo.preimage hg.continuous, ?_⟩, ?_,
    ⟨?_, hBo.preimage hg.continuous⟩⟩
  · exact Set.mem_univ_pi.2 fun i => ⟨(hab i).1, (hab i).2⟩
  · intro z hz
    rw [← hOV]
    exact hsub hz
  · rw [hset]
    exact hBc.preimage hg.continuous

/-- Each piece `{x ∈ Q_m^n : x_j = q_j for j ∈ J}` (with `#J = n - m`) has covering dimension at most `0`:
its other `m` coordinates are forced to be irrational, and the box argument gives a clopen base. -/
private lemma c27211_piece_dim {n m : ℕ} (hmn : m ≤ n)
    (p : {J : Finset (Fin n) // J.card = n - m} × (Fin n → ℚ)) :
    dim ↥(c27211_piece p) ≤ ((0 : ℤ) : WithTop ℤ) := by
  have hL : IsLindelofSpace ↥(c27211_piece p) :=
    isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩
  have hg : Topology.IsInducing (fun y : ↥(c27211_piece p) => y.1.1) :=
    Topology.IsInducing.subtypeVal.comp Topology.IsInducing.subtypeVal
  have hbox : ∀ (y : ↥(c27211_piece p)) (O : Set (Fin n → ℝ)), IsOpen O → y.1.1 ∈ O →
      ∃ a b : Fin n → ℝ, (∀ i, a i < y.1.1 i ∧ y.1.1 i < b i) ∧
        Set.univ.pi (fun i => Set.Ioo (a i) (b i)) ⊆ O ∧
        ∀ z : ↥(c27211_piece p), ∀ i, z.1.1 i ≠ a i ∧ z.1.1 i ≠ b i := by
    intro y O hO hyO
    have hyq : ∀ i ∈ p.1.1, y.1.1 i = (p.2 i : ℝ) := c27211_piece_iff.1 y.2
    have hirr : ∀ z : ↥(c27211_piece p), ∀ i, i ∉ p.1.1 → Irrational (z.1.1 i) := fun z =>
      c27211_irr_of_notMem z.1.2 p.1.2 hmn (fun i hi => by
        rw [c27211_piece_iff.1 z.2 i hi]
        exact c27211_not_irr_rat _)
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hO _ hyO
    have hA : ∀ i, ∃ r : ℚ, y.1.1 i - ε < r ∧ (r : ℝ) < y.1.1 i :=
      fun i => exists_rat_btwn (by linarith)
    have hB : ∀ i, ∃ r : ℚ, y.1.1 i < r ∧ (r : ℝ) < y.1.1 i + ε :=
      fun i => exists_rat_btwn (by linarith)
    choose a ha using hA
    choose b hb using hB
    refine ⟨fun i => (a i : ℝ), fun i => (b i : ℝ), fun i => ⟨(ha i).2, (hb i).1⟩, ?_, ?_⟩
    · intro w hw
      apply hball
      rw [Metric.mem_ball, dist_pi_lt_iff hε]
      intro i
      have hwi := Set.mem_univ_pi.1 hw i
      have h1 : (a i : ℝ) < w i := hwi.1
      have h2 : w i < (b i : ℝ) := hwi.2
      rw [Real.dist_eq, abs_sub_lt_iff]
      constructor <;> linarith [(ha i).1, (hb i).2]
    · intro z i
      dsimp only
      by_cases hi : i ∈ p.1.1
      · have hz : z.1.1 i = (p.2 i : ℝ) := c27211_piece_iff.1 z.2 i hi
        have hy : y.1.1 i = (p.2 i : ℝ) := hyq i hi
        constructor
        · intro h
          linarith [(ha i).2]
        · intro h
          linarith [(hb i).1]
      · have hr := hirr z i hi
        constructor
        · intro h
          rw [h] at hr
          exact c27211_not_irr_rat _ hr
        · intro h
          rw [h] at hr
          exact c27211_not_irr_rat _ hr
  exact c27211_dim_le_zero hL (c27211_clopen_of_box _ hg hbox)

/-- Engelking 7.2.11: for natural numbers `m < n`, the subspace `Q_m^n` of `ℝ^n`, consisting of the points with
exactly `m` irrational coordinates, has covering dimension `0`. -/
theorem dim_QmnSet_eq_zero_of_lt (m n : ℕ) (hmn : m < n) :
    dim ↥(QmnSet m n) = ((0 : ℤ) : WithTop ℤ) := by
  have hmn' : m ≤ n := hmn.le
  -- the index set of the pieces: a set `J` of `n - m` coordinates together with rational values
  have hne : Nonempty ({J : Finset (Fin n) // J.card = n - m} × (Fin n → ℚ)) := by
    obtain ⟨J, -, hJ⟩ := Finset.exists_subset_card_eq (s := (Finset.univ : Finset (Fin n)))
      (n := n - m) (by rw [Finset.card_univ, Fintype.card_fin]; exact Nat.sub_le n m)
    exact ⟨(⟨J, hJ⟩, fun _ => 0)⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat ({J : Finset (Fin n) // J.card = n - m} × (Fin n → ℚ))
  -- every point of `Q_m^n` lies in the piece indexed by its rational coordinates
  have hidx : ∀ x : ↥(QmnSet m n), ∃ p : {J : Finset (Fin n) // J.card = n - m} × (Fin n → ℚ),
      x ∈ c27211_piece p := by
    intro x
    obtain ⟨q, hq⟩ := c27211_choose_rat x.1
    refine ⟨(⟨c27211_ratCoords x.1, c27211_card_ratCoords x.2⟩, q), ?_⟩
    rw [c27211_piece_iff]
    intro i hi
    exact (hq i (c27211_mem_ratCoords.1 hi)).symm
  have hcov : IsClosedCover (fun k => c27211_piece (f k)) := by
    refine ⟨?_, fun k => c27211_piece_closed (f k)⟩
    ext x
    simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
    obtain ⟨p, hp⟩ := hidx x
    obtain ⟨k, hk⟩ := hf p
    exact ⟨k, by rw [hk]; exact hp⟩
  have hdim : ∀ k, dim ↥(c27211_piece (f k)) ≤ ((0 : ℕ) : ℤ) := fun k => by
    simpa using c27211_piece_dim hmn' (f k)
  have hX : IsNormalSpace ↥(QmnSet m n) := isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩
  have hle : dim ↥(QmnSet m n) ≤ ((0 : ℤ) : WithTop ℤ) := by
    have := dim_le_of_countable_closed_cover_of_normal hX 0 (fun k => c27211_piece (f k)) hcov hdim
    simpa using this
  -- lower bound: the space is nonempty, so `dim ≠ -1`
  obtain ⟨J, -, hJ⟩ := Finset.exists_subset_card_eq (s := (Finset.univ : Finset (Fin n)))
    (n := n - m) (by rw [Finset.card_univ, Fintype.card_fin]; exact Nat.sub_le n m)
  let x0 : ↥(QmnSet m n) := ⟨_, c27211_mem_of_card J hJ hmn'⟩
  have hne1 : dim ↥(QmnSet m n) ≠ ((-1 : ℤ) : WithTop ℤ) := by
    intro h
    have hE := (dimLE_neg_one_iff _).1 ((dim_eq_neg_one_iff _).1 h)
    exact (hE.elim x0)
  have hge : ((-1 : ℤ) : WithTop ℤ) ≤ dim ↥(QmnSet m n) := c27211_levelValue_ge _
  exact c27211_eq_zero_of_bounds _ hle hge hne1

end Engelking
