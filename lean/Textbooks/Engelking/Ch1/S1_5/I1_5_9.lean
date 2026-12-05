import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_D_BP1_BP3
import Engelking.Ch1.S1_4.I1_4_6
import Engelking.Ch1.S1_5.I1_5_2
open Set Topology
namespace Engelking

/-- Engelking 1.5.9. The extra point `z₀ = (0, -1)` of the space `M`.
-- LOCAL DEF -/
def example159Z0 : Example159Space := ⟨(0, -1), Or.inr rfl⟩

/-- Engelking 1.5.9. The segment `L_i` of the line `L = {y = 0}`, consisting of the points
`(x, 0)` with `i - 1 ≤ x ≤ i`, for `i = 1, 2, …`.
-- LOCAL DEF -/
def example159Seg (i : ℕ) : Set Example159Space :=
  {z | z.1.2 = 0 ∧ (i : ℝ) - 1 ≤ z.1.1 ∧ z.1.1 ≤ i}

/-- Engelking 1.5.9. The basic neighbourhood `U_i(z₀)` of `z₀`: the point `z₀` together with the
points of `M₀` whose first coordinate is at least `i`, for `i = 1, 2, …`.
-- LOCAL DEF -/
def example159Ui (i : ℕ) : Set Example159Space :=
  {z | z = example159Z0 ∨ (0 ≤ z.1.2 ∧ (i : ℝ) ≤ z.1.1)}

/-! ### Auxiliary facts about the space `M` (block A: neighbourhoods on `L`) -/

/-- Auxiliary: the set `A₁(a) ∪ A₂(a)` of `M`, for a point of `L` with first coordinate `a`. -/
def ex159N (a : ℝ) : Set Example159Space :=
  Subtype.val ⁻¹' (example159A1 a ∪ example159A2 a)

/-- Auxiliary: the point `(a, 0)` of `L`. -/
def ex159L (a : ℝ) : Example159Space := ⟨(a, 0), Or.inl le_rfl⟩

/-- Auxiliary: a union of two finite-type sets of points lying on two vertical lines. -/
def ex159S (a b : ℝ) : Set Example159Space :=
  {w | w.1.1 = a ∧ w.1.2 = a - b} ∪ {w | w.1.1 = b ∧ w.1.2 = b - a}

theorem ex159_mem_N {a : ℝ} {w : Example159Space} :
    w ∈ ex159N a ↔ 0 ≤ w.1.2 ∧ w.1.2 ≤ 2 ∧ (w.1.1 = a ∨ w.1.1 = a + w.1.2) := by
  unfold ex159N
  constructor
  · rintro (⟨h1, h2, h3⟩ | ⟨y, h0, h2, h1⟩)
    · exact ⟨h2, h3, Or.inl h1⟩
    · have e1 : w.1.1 = a + y := by rw [h1]
      have e2 : w.1.2 = y := by rw [h1]
      exact ⟨by rw [e2]; exact h0, by rw [e2]; exact h2, Or.inr (by rw [e1, e2])⟩
  · rintro ⟨h0, h2, h3 | h3⟩
    · exact Or.inl ⟨h3, h0, h2⟩
    · exact Or.inr ⟨w.1.2, h0, h2, Prod.ext h3 rfl⟩

theorem ex159_eq_of_L {x y : Example159Space} (hx : x.1.2 = 0) (hy : y.1.2 = 0)
    (h : x.1.1 = y.1.1) : x = y :=
  Subtype.ext (Prod.ext h (hx.trans hy.symm))

theorem ex159_type (x : Example159Space) : x.1.2 = 0 ∨ 0 < x.1.2 ∨ x.1 = (0, -1) := by
  rcases x.2 with h | h
  · rcases h.eq_or_lt with h' | h'
    · exact Or.inl h'.symm
    · exact Or.inr (Or.inl h')
  · exact Or.inr (Or.inr h)

theorem ex159_empty_inter {U V : Set Example159Space} (h : ∀ w, w ∈ U → w ∈ V → False) :
    U ∩ V = ∅ := by
  ext w
  simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
  exact fun h1 h2 => h w h1 h2

theorem ex159_mem_L {x : Example159Space} (hx : x.1.2 = 0) (B : Set Example159Space)
    (hB : B.Finite) (hxB : x ∉ B) : ex159N x.1.1 \ B ∈ example159Nbhd x :=
  Or.inl ⟨hx, B, hB, hxB, rfl⟩

theorem ex159_mem_L0 {x : Example159Space} (hx : x.1.2 = 0) :
    ex159N x.1.1 ∈ example159Nbhd x := by
  have h := ex159_mem_L hx ∅ Set.finite_empty (by simp)
  rwa [sdiff_empty] at h

theorem ex159_mem_pos {x : Example159Space} (hx : 0 < x.1.2) :
    ({x} : Set Example159Space) ∈ example159Nbhd x :=
  Or.inr (Or.inl ⟨hx, rfl⟩)

theorem ex159_mem_Z0 {x : Example159Space} (hx : x.1 = (0, -1)) (i : ℕ) (hi : 0 < i) :
    ({x} ∪ {p : Example159Space | 0 ≤ p.1.2 ∧ (i : ℝ) ≤ p.1.1}) ∈ example159Nbhd x :=
  Or.inr (Or.inr ⟨hx, i, hi, rfl⟩)

theorem ex159_nbhd_L {x : Example159Space} {U : Set Example159Space} (hx : x.1.2 = 0)
    (hU : U ∈ example159Nbhd x) :
    ∃ B : Set Example159Space, B.Finite ∧ x ∉ B ∧ U = ex159N x.1.1 \ B := by
  rcases hU with ⟨-, B, hB, hxB, hUB⟩ | ⟨h, -⟩ | ⟨h, -⟩
  · exact ⟨B, hB, hxB, hUB⟩
  · linarith
  · norm_num [h] at hx

theorem ex159_nbhd_pos {x : Example159Space} {U : Set Example159Space} (hx : 0 < x.1.2)
    (hU : U ∈ example159Nbhd x) : U = {x} := by
  rcases hU with ⟨h, -⟩ | ⟨-, h⟩ | ⟨h, -⟩
  · linarith
  · exact h
  · norm_num [h] at hx

theorem ex159_nbhd_Z0 {x : Example159Space} {U : Set Example159Space} (hx : x.1 = (0, -1))
    (hU : U ∈ example159Nbhd x) :
    ∃ i : ℕ, 0 < i ∧ U = {x} ∪ {p : Example159Space | 0 ≤ p.1.2 ∧ (i : ℝ) ≤ p.1.1} := by
  rcases hU with ⟨h, -⟩ | ⟨h, -⟩ | ⟨-, i, hi, h⟩
  · norm_num [hx] at h
  · norm_num [hx] at h
  · exact ⟨i, hi, h⟩

theorem ex159_self_mem (x : Example159Space) {U : Set Example159Space}
    (hU : U ∈ example159Nbhd x) : x ∈ U := by
  rcases hU with ⟨hx, B, -, hxB, rfl⟩ | ⟨-, rfl⟩ | ⟨-, i, -, rfl⟩
  · exact ⟨ex159_mem_N.2 ⟨hx.ge, by linarith, Or.inl rfl⟩, hxB⟩
  · exact mem_singleton x
  · exact Or.inl (mem_singleton x)

theorem ex159_S_sub {a b : ℝ} (hab : a ≠ b) : ex159N a ∩ ex159N b ⊆ ex159S a b := by
  rintro w ⟨ha, hb⟩
  obtain ⟨-, -, ha'⟩ := ex159_mem_N.1 ha
  obtain ⟨-, -, hb'⟩ := ex159_mem_N.1 hb
  rcases ha' with h1 | h1 <;> rcases hb' with h3 | h3
  · exact absurd (h1.symm.trans h3) hab
  · exact Or.inl ⟨h1, by linarith⟩
  · exact Or.inr ⟨h3, by linarith⟩
  · exact absurd (show a = b by linarith) hab

theorem ex159_S_finite (a b : ℝ) : (ex159S a b).Finite := by
  unfold ex159S
  refine Set.Finite.union ?_ ?_ <;> apply Set.Subsingleton.finite <;>
    rintro u ⟨h1, h2⟩ v ⟨h3, h4⟩ <;> exact Subtype.ext (Prod.ext (by linarith) (by linarith))

theorem ex159_N_inter_finite {a b : ℝ} (hab : a ≠ b) : (ex159N a ∩ ex159N b).Finite :=
  (ex159_S_finite a b).subset (ex159_S_sub hab)

/-! Neighbourhood systems on `L` and the points of `M₀ \ L`: the pairwise separation lemmas. -/

theorem ex159_LL {x y : Example159Space} (hx : x.1.2 = 0) (hy : y.1.2 = 0) (hxy : x ≠ y) :
    ∃ U ∈ example159Nbhd x, ∃ V ∈ example159Nbhd y, U ∩ V = ∅ := by
  have hab : x.1.1 ≠ y.1.1 := fun h => hxy (ex159_eq_of_L hx hy h)
  have hxS : x ∉ ex159S x.1.1 y.1.1 := by
    rintro (⟨-, h2⟩ | ⟨h1, -⟩)
    · exact hab (by linarith)
    · exact hab h1
  refine ⟨ex159N x.1.1 \ ex159S x.1.1 y.1.1, ex159_mem_L hx _ (ex159_S_finite _ _) hxS,
    ex159N y.1.1, ex159_mem_L0 hy, ex159_empty_inter ?_⟩
  intro w hw1 hw2
  obtain ⟨-, -, h3⟩ := ex159_mem_N.1 hw1.1
  obtain ⟨-, -, h4⟩ := ex159_mem_N.1 hw2
  apply hw1.2
  rcases h3 with a | a <;> rcases h4 with b | b
  · exact absurd (a.symm.trans b) hab
  · exact Or.inl ⟨a, by linarith⟩
  · exact Or.inr ⟨b, by linarith⟩
  · exact absurd (by linarith : x.1.1 = y.1.1) hab

theorem ex159_LP {x y : Example159Space} (hx : x.1.2 = 0) (hy : 0 < y.1.2) (hxy : x ≠ y) :
    ∃ U ∈ example159Nbhd x, ∃ V ∈ example159Nbhd y, U ∩ V = ∅ := by
  refine ⟨ex159N x.1.1 \ {y}, ex159_mem_L hx _ (Set.finite_singleton y)
    (fun h => hxy (mem_singleton_iff.1 h)), {y}, ex159_mem_pos hy, ex159_empty_inter ?_⟩
  intro w hw1 hw2
  exact hw1.2 hw2

theorem ex159_PP {x y : Example159Space} (hx : 0 < x.1.2) (hy : 0 < y.1.2) (hxy : x ≠ y) :
    ∃ U ∈ example159Nbhd x, ∃ V ∈ example159Nbhd y, U ∩ V = ∅ :=
  ⟨{x}, ex159_mem_pos hx, {y}, ex159_mem_pos hy, ex159_empty_inter fun _w h1 h2 =>
    hxy ((mem_singleton_iff.1 h1).symm.trans (mem_singleton_iff.1 h2))⟩

theorem ex159_ZL {x y : Example159Space} (hx : x.1 = (0, -1)) (hy : y.1.2 = 0) :
    ∃ U ∈ example159Nbhd x, ∃ V ∈ example159Nbhd y, U ∩ V = ∅ := by
  obtain ⟨n, hn⟩ := exists_nat_gt (y.1.1 + 2)
  have hbig : y.1.1 + 2 < ((n + 1 : ℕ) : ℝ) := by push_cast; linarith
  refine ⟨{x} ∪ {p : Example159Space | 0 ≤ p.1.2 ∧ ((n + 1 : ℕ) : ℝ) ≤ p.1.1},
    ex159_mem_Z0 hx (n + 1) (Nat.succ_pos n), ex159N y.1.1, ex159_mem_L0 hy,
    ex159_empty_inter ?_⟩
  intro w hw1 hw2
  obtain ⟨h0, h2, h3⟩ := ex159_mem_N.1 hw2
  rcases hw1 with h | ⟨-, hc⟩
  · have hx2 : x.1.2 = -1 := by simp [hx]
    have h0' := h0
    rw [mem_singleton_iff.1 h] at h0'
    linarith
  · rcases h3 with h3 | h3 <;> linarith

theorem ex159_ZP {x y : Example159Space} (hx : x.1 = (0, -1)) (hy : 0 < y.1.2)
    (hxy : x ≠ y) :
    ∃ U ∈ example159Nbhd x, ∃ V ∈ example159Nbhd y, U ∩ V = ∅ := by
  obtain ⟨n, hn⟩ := exists_nat_gt y.1.1
  have hbig : y.1.1 < ((n + 1 : ℕ) : ℝ) := by push_cast; linarith
  refine ⟨{x} ∪ {p : Example159Space | 0 ≤ p.1.2 ∧ ((n + 1 : ℕ) : ℝ) ≤ p.1.1},
    ex159_mem_Z0 hx (n + 1) (Nat.succ_pos n), {y}, ex159_mem_pos hy, ex159_empty_inter ?_⟩
  intro w hw1 hw2
  rw [mem_singleton_iff.1 hw2] at hw1
  rcases hw1 with h | ⟨-, hc⟩
  · exact hxy (mem_singleton_iff.1 h).symm
  · linarith

/-! ### The neighbourhood system (BP1)-(BP3) and (BP4) -/

/-- Engelking 1.5.9. The neighbourhood system of the example satisfies (BP1)-(BP3). -/
theorem example159Nbhd_nbhdSystemAxioms : NbhdSystemAxioms example159Nbhd := by
  refine ⟨fun x => ?_, fun x U hU => ex159_self_mem x hU, fun x y U hxU hU => ?_,
    fun x U₁ h₁ U₂ h₂ => ?_⟩
  · rcases ex159_type x with hx | hx | hx
    · exact ⟨_, ex159_mem_L hx ∅ Set.finite_empty (by simp)⟩
    · exact ⟨_, ex159_mem_pos hx⟩
    · exact ⟨_, ex159_mem_Z0 hx 1 one_pos⟩
  · rcases ex159_type y with hy | hy | hy
    · obtain ⟨B, hB, hyB, rfl⟩ := ex159_nbhd_L hy hU
      obtain ⟨hxN, hxB⟩ := hxU
      obtain ⟨h0, -, hc⟩ := ex159_mem_N.1 hxN
      rcases ex159_type x with hx | hx | hx
      · have hxy : x = y := ex159_eq_of_L hx hy (by rcases hc with h | h <;> linarith)
        subst hxy
        exact ⟨_, ex159_mem_L hx B hB hxB, subset_rfl⟩
      · exact ⟨{x}, ex159_mem_pos hx, singleton_subset_iff.2 ⟨hxN, hxB⟩⟩
      · norm_num [hx] at h0
    · obtain rfl := ex159_nbhd_pos hy hU
      obtain rfl := mem_singleton_iff.1 hxU
      exact ⟨_, ex159_mem_pos hy, subset_rfl⟩
    · obtain ⟨i, hi, rfl⟩ := ex159_nbhd_Z0 hy hU
      rcases hxU with hx | ⟨hx0, hxi⟩
      · obtain rfl := mem_singleton_iff.1 hx
        exact ⟨_, hU, subset_rfl⟩
      · rcases ex159_type x with hx' | hx' | hx'
        · refine ⟨ex159N x.1.1, ex159_mem_L0 hx', ?_⟩
          intro w hw
          obtain ⟨hw0, -, hwc⟩ := ex159_mem_N.1 hw
          refine Or.inr ⟨hw0, ?_⟩
          rcases hwc with h | h <;> linarith
        · exact ⟨{x}, ex159_mem_pos hx', singleton_subset_iff.2 (Or.inr ⟨hx0, hxi⟩)⟩
        · norm_num [hx'] at hx0
  · rcases ex159_type x with hx | hx | hx
    · obtain ⟨B₁, hB₁, hxB₁, rfl⟩ := ex159_nbhd_L hx h₁
      obtain ⟨B₂, hB₂, hxB₂, rfl⟩ := ex159_nbhd_L hx h₂
      refine ⟨ex159N x.1.1 \ (B₁ ∪ B₂), ex159_mem_L hx _ (hB₁.union hB₂) ?_, ?_⟩
      · rintro (h | h)
        · exact hxB₁ h
        · exact hxB₂ h
      · intro w hw
        exact ⟨⟨hw.1, fun h => hw.2 (Or.inl h)⟩, ⟨hw.1, fun h => hw.2 (Or.inr h)⟩⟩
    · have e₁ := ex159_nbhd_pos hx h₁
      have e₂ := ex159_nbhd_pos hx h₂
      refine ⟨{x}, ex159_mem_pos hx, ?_⟩
      rw [e₁, e₂]
      exact subset_inter subset_rfl subset_rfl
    · obtain ⟨i, hi, rfl⟩ := ex159_nbhd_Z0 hx h₁
      obtain ⟨j, hj, rfl⟩ := ex159_nbhd_Z0 hx h₂
      refine ⟨{x} ∪ {p : Example159Space | 0 ≤ p.1.2 ∧ ((max i j : ℕ) : ℝ) ≤ p.1.1},
        ex159_mem_Z0 hx (max i j) (lt_max_of_lt_left hi), ?_⟩
      rintro w (h | ⟨h0, hm⟩)
      · exact ⟨Or.inl h, Or.inl h⟩
      · exact ⟨Or.inr ⟨h0, (Nat.cast_le.2 (le_max_left i j)).trans hm⟩,
          Or.inr ⟨h0, (Nat.cast_le.2 (le_max_right i j)).trans hm⟩⟩

/-- Engelking 1.5.9. The neighbourhood system of the example satisfies (BP4). -/
theorem example159Nbhd_nbhdSystemSeparated : NbhdSystemSeparated example159Nbhd := by
  intro x y hxy
  rcases ex159_type x with hx | hx | hx <;> rcases ex159_type y with hy | hy | hy
  · exact ex159_LL hx hy hxy
  · exact ex159_LP hx hy hxy
  · obtain ⟨U, hU, V, hV, h⟩ := ex159_ZL hy hx
    exact ⟨V, hV, U, hU, by rw [inter_comm]; exact h⟩
  · obtain ⟨U, hU, V, hV, h⟩ := ex159_LP hy hx hxy.symm
    exact ⟨V, hV, U, hU, by rw [inter_comm]; exact h⟩
  · exact ex159_PP hx hy hxy
  · obtain ⟨U, hU, V, hV, h⟩ := ex159_ZP hy hx hxy.symm
    exact ⟨V, hV, U, hU, by rw [inter_comm]; exact h⟩
  · exact ex159_ZL hx hy
  · exact ex159_ZP hx hy hxy
  · exact absurd (Subtype.ext (hx.trans hy.symm)) hxy

/-- Engelking 1.5.9. The space `M` is a Hausdorff space. -/
theorem example159Space_t2Space : T2Space Example159Space :=
  t2Space_topologyOfNbhdSystem_of_nbhdSystemSeparated example159Nbhd
    example159Nbhd_nbhdSystemAxioms example159Nbhd_nbhdSystemSeparated

/-! ### Open sets, clopen basic sets, segments (block B) -/

theorem ex159_isOpen_of_mem {x : Example159Space} {U : Set Example159Space}
    (hU : U ∈ example159Nbhd x) : IsOpen U := by
  have hmem : U ∈ ⋃ y, example159Nbhd y := mem_iUnion.2 ⟨x, hU⟩
  exact (example159Nbhd_nbhdSystemAxioms.isOpen_topologyOfNbhdSystem_iff).2
    ⟨{U}, singleton_subset_iff.2 hmem, (sUnion_singleton U).symm⟩

theorem ex159_isOpen_iff {U : Set Example159Space} :
    IsOpen U ↔ ∀ w ∈ U, ∃ V ∈ example159Nbhd w, V ⊆ U := by
  constructor
  · intro hU w hw
    obtain ⟨V, hV, -, hVU⟩ := (example159Nbhd_nbhdSystemAxioms.isNbhdSystem w).2 U ⟨hU, hw⟩
    exact ⟨V, hV, hVU⟩
  · intro h
    rw [isOpen_iff_forall_mem_open]
    intro w hw
    obtain ⟨V, hV, hVU⟩ := h w hw
    exact ⟨V, hVU, ex159_isOpen_of_mem hV, ex159_self_mem w hV⟩

theorem ex159_isClopen_L {z : Example159Space} (hz : z.1.2 = 0) {U : Set Example159Space}
    (hU : U ∈ example159Nbhd z) : IsClopen U := by
  obtain ⟨B, hB, hzB, rfl⟩ := ex159_nbhd_L hz hU
  have hzU : z ∈ ex159N z.1.1 \ B := ex159_self_mem z hU
  refine ⟨?_, ?_⟩
  · rw [← isOpen_compl_iff, ex159_isOpen_iff]
    intro w hw
    have hw' : w ∉ ex159N z.1.1 \ B := hw
    rcases ex159_type w with hw0 | hwpos | hwZ
    · have hne : w.1.1 ≠ z.1.1 := fun h => hw' (by rw [ex159_eq_of_L hw0 hz h]; exact hzU)
      have hfin : ((ex159N w.1.1 ∩ ex159N z.1.1) \ {w}).Finite :=
        (ex159_N_inter_finite hne).subset sdiff_subset
      refine ⟨ex159N w.1.1 \ ((ex159N w.1.1 ∩ ex159N z.1.1) \ {w}),
        ex159_mem_L hw0 _ hfin (fun h => h.2 (mem_singleton w)), ?_⟩
      intro u hu huU
      by_cases huw : u = w
      · rw [huw] at huU
        exact hw' huU
      · exact hu.2 ⟨⟨hu.1, huU.1⟩, fun h => huw (mem_singleton_iff.1 h)⟩
    · exact ⟨{w}, ex159_mem_pos hwpos, singleton_subset_iff.2 hw⟩
    · obtain ⟨n, hn⟩ := exists_nat_gt (z.1.1 + 2)
      have hbig : z.1.1 + 2 < ((n + 1 : ℕ) : ℝ) := by push_cast; linarith
      refine ⟨{w} ∪ {p : Example159Space | 0 ≤ p.1.2 ∧ ((n + 1 : ℕ) : ℝ) ≤ p.1.1},
        ex159_mem_Z0 hwZ (n + 1) (Nat.succ_pos n), ?_⟩
      intro u hu huU
      rcases hu with hu | ⟨-, hu1⟩
      · have h0 := (ex159_mem_N.1 huU.1).1
        have h1 : u.1.2 = -1 := by
          rw [mem_singleton_iff.1 hu]
          simp [hwZ]
        linarith
      · obtain ⟨-, h2, h3⟩ := ex159_mem_N.1 huU.1
        rcases h3 with h3 | h3 <;> linarith
  · rw [ex159_isOpen_iff]
    intro w hw
    by_cases hw0 : w.1.2 = 0
    · have hwz : w = z := ex159_eq_of_L hw0 hz (by
        obtain ⟨-, -, hc⟩ := ex159_mem_N.1 hw.1
        rcases hc with h | h <;> linarith [hw0])
      subst hwz
      exact ⟨_, hU, subset_rfl⟩
    · have hpos : 0 < w.1.2 := lt_of_le_of_ne (ex159_mem_N.1 hw.1).1 (Ne.symm hw0)
      exact ⟨{w}, ex159_mem_pos hpos, singleton_subset_iff.2 hw⟩

theorem ex159_isClopen_singleton {z : Example159Space} (hz : 0 < z.1.2) :
    IsClopen ({z} : Set Example159Space) := by
  have := example159Space_t2Space
  exact ⟨isClosed_singleton, ex159_isOpen_of_mem (ex159_mem_pos hz)⟩

theorem ex159_isClosed_seg (i : ℕ) : IsClosed (example159Seg i) := by
  rw [← isOpen_compl_iff, ex159_isOpen_iff]
  intro w hw
  rcases ex159_type w with hw0 | hwpos | hwZ
  · refine ⟨ex159N w.1.1, ex159_mem_L0 hw0, ?_⟩
    intro u hu hus
    have hu1 : u.1.1 = w.1.1 := by
      rcases (ex159_mem_N.1 hu).2.2 with h | h
      · exact h
      · linarith [hus.1]
    have hwu : u = w := ex159_eq_of_L hus.1 hw0 hu1
    exact hw (hwu ▸ hus)
  · exact ⟨{w}, ex159_mem_pos hwpos, singleton_subset_iff.2 hw⟩
  · refine ⟨{w} ∪ {p : Example159Space | 0 ≤ p.1.2 ∧ ((i + 1 : ℕ) : ℝ) ≤ p.1.1},
      ex159_mem_Z0 hwZ (i + 1) (Nat.succ_pos i), ?_⟩
    intro u hu hus
    rcases hu with hu | ⟨-, hu1⟩
    · have h1 : u.1.2 = 0 := hus.1
      rw [mem_singleton_iff.1 hu] at h1
      norm_num [hwZ] at h1
    · push_cast at hu1
      linarith [hus.2.2]

/-- Auxiliary: a continuous `f` vanishing on `L_1` has countably many non-zeros in `A₂`-type
neighbourhoods of any zero `z ∈ L`. -/
theorem ex159_countable_nonzero {f : Example159Space → unitInterval} (hf : Continuous f)
    (z : Example159Space) (hz0 : z.1.2 = 0) (hfz : f z = 0) :
    {w : Example159Space | w ∈ ex159N z.1.1 ∧ f w ≠ 0}.Countable := by
  have hfR : Continuous fun w : Example159Space => (f w : ℝ) := continuous_subtype_val.comp hf
  have hz' : (f z : ℝ) = 0 := by simp [hfz]
  have hfin : ∀ m : ℕ,
      {w : Example159Space | w ∈ ex159N z.1.1 ∧ 1 / ((m : ℝ) + 1) ≤ (f w : ℝ)}.Finite := by
    intro m
    have hO : IsOpen {w : Example159Space | (f w : ℝ) < 1 / ((m : ℝ) + 1)} :=
      isOpen_lt hfR continuous_const
    have hzO : z ∈ {w : Example159Space | (f w : ℝ) < 1 / ((m : ℝ) + 1)} := by
      show (f z : ℝ) < 1 / ((m : ℝ) + 1)
      rw [hz']
      positivity
    obtain ⟨V, hV, hVO⟩ := (ex159_isOpen_iff.1 hO) z hzO
    obtain ⟨B, hB, -, hVeq⟩ := ex159_nbhd_L hz0 hV
    refine hB.subset ?_
    intro w hw
    by_contra hwB
    have hwV : w ∈ V := by
      rw [hVeq]
      exact ⟨hw.1, hwB⟩
    have h1 : (f w : ℝ) < 1 / ((m : ℝ) + 1) := hVO hwV
    exact absurd hw.2 (not_le.2 h1)
  have hsub : {w : Example159Space | w ∈ ex159N z.1.1 ∧ f w ≠ 0} ⊆
      ⋃ m : ℕ, {w : Example159Space | w ∈ ex159N z.1.1 ∧ 1 / ((m : ℝ) + 1) ≤ (f w : ℝ)} := by
    rintro w ⟨hwN, hwf⟩
    have hpos : (0 : ℝ) < (f w : ℝ) :=
      lt_of_le_of_ne (f w).2.1 (fun h => hwf (Subtype.ext h.symm))
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt hpos
    exact mem_iUnion.2 ⟨m, hwN, hm.le⟩
  exact Set.Countable.mono hsub (Set.countable_iUnion fun m => (hfin m).countable)

/-- Auxiliary: for `p ∈ M₀` and `c > p₁ + 2`, some basic neighbourhood of `p` misses `{w : w₁ ≥ c}`
(and `z₀`). -/
theorem ex159_low (p : Example159Space) (hp0 : 0 ≤ p.1.2) (c : ℕ)
    (hc : p.1.1 + 2 < (c : ℝ)) :
    ∃ W ∈ example159Nbhd p, ∀ w ∈ W, 0 ≤ w.1.2 ∧ w.1.1 < (c : ℝ) := by
  rcases hp0.eq_or_lt with h | h
  · refine ⟨ex159N p.1.1, ex159_mem_L0 h.symm, fun w hw => ?_⟩
    obtain ⟨h0, h2, h3⟩ := ex159_mem_N.1 hw
    refine ⟨h0, ?_⟩
    rcases h3 with h3 | h3 <;> linarith
  · refine ⟨{p}, ex159_mem_pos h, fun w hw => ?_⟩
    obtain rfl := mem_singleton_iff.1 hw
    exact ⟨h.le, by linarith⟩

/-- Auxiliary: the step of the induction for the infinitude of the zero sets on `L_i`. -/
theorem ex159_step {f : Example159Space → unitInterval} (hfc : Continuous f) {n : ℕ}
    (hK : (example159Seg n ∩ {z | f z = 0}).Infinite) :
    (example159Seg (n + 1) ∩ {z | f z = 0}).Infinite := by
  have hfR : Continuous fun w : Example159Space => (f w : ℝ) := continuous_subtype_val.comp hfc
  let e : ℕ ↪ ↥(example159Seg n ∩ {z | f z = 0}) := Set.Infinite.natEmbedding _ hK
  obtain ⟨zs, hzs_def⟩ : ∃ zs : ℕ → Example159Space, ∀ k, zs k = (e k : Example159Space) :=
    ⟨_, fun k => rfl⟩
  have hzs : ∀ k, zs k ∈ example159Seg n ∧ f (zs k) = 0 := fun k => by
    rw [hzs_def]
    exact (e k).2
  have hzs_inj : Function.Injective zs := by
    intro a b h
    apply e.injective
    apply Subtype.ext
    exact (hzs_def a).symm.trans (h.trans (hzs_def b))
  obtain ⟨A, hAdef⟩ : ∃ A : Set ℝ,
      A = (fun w : Example159Space => w.1.1) ''
        (⋃ k, {w : Example159Space | w ∈ ex159N (zs k).1.1 ∧ f w ≠ 0}) := ⟨_, rfl⟩
  have hA : A.Countable := by
    rw [hAdef]
    exact (Set.countable_iUnion fun k =>
      ex159_countable_nonzero hfc (zs k) (hzs k).1.1 (hzs k).2).image _
  have hclaim : ∀ t : Example159Space, t.1.2 = 0 → (n : ℝ) ≤ t.1.1 → t.1.1 ≤ (n : ℝ) + 1 →
      t.1.1 ∉ A → f t = 0 := by
    intro t ht0 htlo hthi htA
    rw [hAdef] at htA
    have hb : ∀ k, 0 ≤ t.1.1 - (zs k).1.1 := fun k =>
      sub_nonneg.2 ((hzs k).1.2.2.trans htlo)
    obtain ⟨pk, hpk⟩ : ∃ pk : ℕ → Example159Space,
        ∀ k, (pk k).1 = (t.1.1, t.1.1 - (zs k).1.1) :=
      ⟨fun k => ⟨(t.1.1, t.1.1 - (zs k).1.1), Or.inl (hb k)⟩, fun k => rfl⟩
    have hpk1 : ∀ k, (pk k).1.1 = t.1.1 := fun k => by rw [hpk k]
    have hpk2 : ∀ k, (pk k).1.2 = t.1.1 - (zs k).1.1 := fun k => by rw [hpk k]
    have hpk_nonneg : ∀ k, 0 ≤ (pk k).1.2 := fun k => by
      rw [hpk2]
      exact hb k
    have hpk_le : ∀ k, (pk k).1.2 ≤ 2 := fun k => by
      rw [hpk2]
      linarith [(hzs k).1.2.1]
    have hpkN : ∀ k, pk k ∈ ex159N (zs k).1.1 := fun k =>
      ex159_mem_N.2 ⟨hpk_nonneg k, hpk_le k, Or.inr (by rw [hpk1, hpk2]; ring)⟩
    have hpk0 : ∀ k, f (pk k) = 0 := by
      intro k
      by_contra hne
      exact htA ⟨pk k, mem_iUnion.2 ⟨k, hpkN k, hne⟩, hpk1 k⟩
    by_contra hft
    have hpos : (0 : ℝ) < (f t : ℝ) :=
      lt_of_le_of_ne (f t).2.1 (fun h => hft (Subtype.ext h.symm))
    have hO : IsOpen {w : Example159Space | (f t : ℝ) / 2 < (f w : ℝ)} :=
      isOpen_lt continuous_const hfR
    have htO : t ∈ {w : Example159Space | (f t : ℝ) / 2 < (f w : ℝ)} := by
      show (f t : ℝ) / 2 < (f t : ℝ)
      linarith
    obtain ⟨V, hV, hVO⟩ := (ex159_isOpen_iff.1 hO) t htO
    obtain ⟨B, hB, -, hVeq⟩ := ex159_nbhd_L ht0 hV
    have hinj : Function.Injective pk := by
      intro a b hab
      have h2 : (pk a).1.2 = (pk b).1.2 := by rw [hab]
      rw [hpk2 a, hpk2 b] at h2
      have h1 : (zs a).1.1 = (zs b).1.1 := by linarith
      exact hzs_inj (ex159_eq_of_L (hzs a).1.1 (hzs b).1.1 h1)
    have hinf : (Set.range pk).Infinite := Set.infinite_range_of_injective hinj
    have hex : ∃ k, pk k ∉ B := by
      by_contra hcon
      push Not at hcon
      exact hinf (hB.subset (by rintro _ ⟨k, rfl⟩; exact hcon k))
    obtain ⟨k, hkB⟩ := hex
    have hmemV : pk k ∈ V := by
      rw [hVeq]
      exact ⟨ex159_mem_N.2 ⟨hpk_nonneg k, hpk_le k, Or.inl (hpk1 k)⟩, hkB⟩
    have h3 : (f t : ℝ) / 2 < (f (pk k) : ℝ) := hVO hmemV
    have h4 : (f (pk k) : ℝ) = 0 := by simp [hpk0 k]
    linarith
  have hIcc : (Set.Icc (n : ℝ) ((n : ℝ) + 1) \ A).Infinite := by
    intro hfin
    have hc : (Set.Icc (n : ℝ) ((n : ℝ) + 1)).Countable :=
      Set.Countable.mono (fun x hx => by
        by_cases hxA : x ∈ A
        · exact Or.inr hxA
        · exact Or.inl ⟨hx, hxA⟩) (hfin.countable.union hA)
    have := Cardinal.Real.Icc_countable_iff.1 hc
    linarith
  have hinj2 : Set.InjOn (fun a : ℝ => ex159L a) (Set.Icc (n : ℝ) ((n : ℝ) + 1) \ A) := by
    intro a _ b _ h
    have := congrArg (fun w : Example159Space => w.1.1) h
    simpa [ex159L] using this
  refine Set.Infinite.mono ?_ ((Set.infinite_image_iff hinj2).2 hIcc)
  rintro _ ⟨a, ha, rfl⟩
  refine ⟨⟨rfl, ?_, ?_⟩, ?_⟩
  · show ((n + 1 : ℕ) : ℝ) - 1 ≤ a
    push_cast
    linarith [ha.1.1]
  · show a ≤ ((n + 1 : ℕ) : ℝ)
    push_cast
    linarith [ha.1.2]
  · exact hclaim (ex159L a) rfl ha.1.1 ha.1.2 ha.2

/-- Auxiliary: the base case `i = 1` of the infinitude of the zero sets on `L_i`. -/
theorem ex159_base {f : Example159Space → unitInterval} (_hfc : Continuous f)
    (hL1 : f '' example159Seg 1 = {0}) : (example159Seg 1 ∩ {z | f z = 0}).Infinite := by
  have hzero : ∀ z ∈ example159Seg 1, f z = 0 := fun z hz =>
    Set.mem_singleton_iff.1 (hL1 ▸ mem_image_of_mem f hz)
  have hmem : ∀ a ∈ Set.Icc (0 : ℝ) 1, ex159L a ∈ example159Seg 1 := by
    intro a ha
    refine ⟨rfl, ?_, ?_⟩
    · show ((1 : ℕ) : ℝ) - 1 ≤ a
      simp only [Nat.cast_one]
      linarith [ha.1]
    · show a ≤ ((1 : ℕ) : ℝ)
      simp only [Nat.cast_one]
      linarith [ha.2]
  have hinj : Set.InjOn (fun a : ℝ => ex159L a) (Set.Icc (0 : ℝ) 1) := by
    intro a _ b _ h
    have := congrArg (fun w : Example159Space => w.1.1) h
    simpa [ex159L] using this
  refine Set.Infinite.mono ?_ ((Set.infinite_image_iff hinj).2 (Set.Icc_infinite zero_lt_one))
  rintro _ ⟨a, ha, rfl⟩
  exact ⟨hmem a ha, hzero _ (hmem a ha)⟩

/-- Auxiliary: the zero sets of `f` on the segments `L_i` are infinite for all `i ≥ 1`. -/
theorem ex159_infinite_aux {f : Example159Space → unitInterval} (hfc : Continuous f)
    (hL1 : f '' example159Seg 1 = {0}) {i : ℕ} (hi : 1 ≤ i) :
    (example159Seg i ∩ {z | f z = 0}).Infinite := by
  induction i, hi using Nat.le_induction with
  | base => exact ex159_base hfc hL1
  | succ n _ ih => exact ex159_step hfc ih

/-- Engelking 1.5.9. For a point `z` of `M₀` (so `0 ≤ z.y`), every member of its neighbourhood
system `𝓑(z)` is an open-and-closed subset of `M`. -/
theorem example159_isClopen_of_mem_nbhd (z : Example159Space) (hz : 0 ≤ z.1.2)
    {U : Set Example159Space} (hU : U ∈ example159Nbhd z) : IsClopen U := by
  rcases ex159_type z with h | h | h
  · exact ex159_isClopen_L h hU
  · rw [ex159_nbhd_pos h hU]
    exact ex159_isClopen_singleton h
  · exfalso
    norm_num [h] at hz

/-- Engelking 1.5.9. Each set `U_i(z₀)` is open in `M`. -/
theorem example159_isOpen_Ui (i : ℕ) : IsOpen (example159Ui i) := by
  rw [ex159_isOpen_iff]
  intro w hw
  have hw' : w = example159Z0 ∨ (0 ≤ w.1.2 ∧ (i : ℝ) ≤ w.1.1) := hw
  by_cases hw0 : w = example159Z0
  · have hwZ : w.1 = (0, -1) := by rw [hw0]; rfl
    refine ⟨{w} ∪ {p : Example159Space | 0 ≤ p.1.2 ∧ ((i + 1 : ℕ) : ℝ) ≤ p.1.1},
      ex159_mem_Z0 hwZ (i + 1) (Nat.succ_pos i), ?_⟩
    intro p hp
    show p = example159Z0 ∨ (0 ≤ p.1.2 ∧ (i : ℝ) ≤ p.1.1)
    rcases hp with h | ⟨h0, hc⟩
    · exact Or.inl ((mem_singleton_iff.1 h).trans hw0)
    · refine Or.inr ⟨h0, ?_⟩
      push_cast at hc
      linarith
  · have hwi : 0 ≤ w.1.2 ∧ (i : ℝ) ≤ w.1.1 := hw'.resolve_left hw0
    rcases hwi.1.eq_or_lt with h0 | h0
    · refine ⟨ex159N w.1.1, ex159_mem_L0 (x := w) h0.symm, ?_⟩
      intro p hp
      obtain ⟨hp0, -, hpc⟩ := ex159_mem_N.1 hp
      show p = example159Z0 ∨ (0 ≤ p.1.2 ∧ (i : ℝ) ≤ p.1.1)
      refine Or.inr ⟨hp0, ?_⟩
      rcases hpc with h | h <;> linarith [hwi.2]
    · exact ⟨{w}, ex159_mem_pos h0, singleton_subset_iff.2 hw⟩

/-- Engelking 1.5.9. In the regularity argument, the point `z₀` lies in `U_{i₀+2}(z₀)`. -/
theorem example159_z0_mem_Ui (i₀ : ℕ) : example159Z0 ∈ example159Ui (i₀ + 2) := by
  show example159Z0 = example159Z0 ∨ _
  exact Or.inl rfl

/-- Engelking 1.5.9. In the regularity argument, the set
`M \ (U_{i₀+2}(z₀) ∪ L_{i₀+1} ∪ L_{i₀+2})` is open in `M`. (The book removes `L_{i₀} ∪ L_{i₀+1}`,
which is an off-by-one error: see docs/DECISIONS.md, D3 errata.) -/
theorem example159_isOpen_compl_Ui_seg (i₀ : ℕ) :
    IsOpen (univ \ (example159Ui (i₀ + 2) ∪ example159Seg (i₀ + 1) ∪ example159Seg (i₀ + 2))) := by
  rw [ex159_isOpen_iff]
  intro w hw
  obtain ⟨-, hwn⟩ := hw
  have hU : w ∉ example159Ui (i₀ + 2) := fun h => hwn (Or.inl (Or.inl h))
  have hS1 : w ∉ example159Seg (i₀ + 1) := fun h => hwn (Or.inl (Or.inr h))
  have hS2 : w ∉ example159Seg (i₀ + 2) := fun h => hwn (Or.inr h)
  have hU' : ¬ (0 ≤ w.1.2 ∧ ((i₀ + 2 : ℕ) : ℝ) ≤ w.1.1) := fun h => hU (Or.inr h)
  have hwne : w ≠ example159Z0 := fun h => hU (by rw [h]; exact example159_z0_mem_Ui i₀)
  have hw0 : 0 ≤ w.1.2 := w.2.resolve_right (fun h => hwne (Subtype.ext h))
  rcases hw0.eq_or_lt with h0 | h0
  · -- `w` lies on `L`: its basic neighbourhood `A₁(w) ∪ A₂(w)` avoids the removed set.
    have hx : w.1.2 = 0 := h0.symm
    have hxlt : w.1.1 < (i₀ : ℝ) := by
      by_contra hc
      push Not at hc
      rcases le_total w.1.1 ((i₀ : ℝ) + 1) with h | h
      · exact hS1 ⟨hx, by push_cast; linarith, by push_cast; linarith⟩
      · rcases le_total w.1.1 ((i₀ : ℝ) + 2) with h' | h'
        · exact hS2 ⟨hx, by push_cast; linarith, by push_cast; linarith⟩
        · exact hU' ⟨hw0, by push_cast; linarith⟩
    refine ⟨ex159N w.1.1, ex159_mem_L0 hx, ?_⟩
    intro p hp
    obtain ⟨hp0, hp2, hpc⟩ := ex159_mem_N.1 hp
    refine ⟨mem_univ _, ?_⟩
    rintro ((hUp | hSp1) | hSp2)
    · rcases hUp with h | ⟨-, hc⟩
      · have : p.1.2 = -1 := by rw [h]; rfl
        linarith
      · push_cast at hc
        rcases hpc with h | h <;> linarith
    · obtain ⟨hy, hlo, -⟩ := hSp1
      push_cast at hlo
      rcases hpc with h | h <;> linarith
    · obtain ⟨hy, hlo, -⟩ := hSp2
      push_cast at hlo
      rcases hpc with h | h <;> linarith
  · -- `w` lies in `M₀ \ L`: its neighbourhood is the singleton `{w}`.
    exact ⟨{w}, ex159_mem_pos h0, singleton_subset_iff.2 ⟨mem_univ _, hwn⟩⟩

/-- Engelking 1.5.9. A closed set `F` not containing `z₀` and missing `U_{i₀}(z₀)` lies in
`M \ (U_{i₀+2}(z₀) ∪ L_{i₀+1} ∪ L_{i₀+2})`. (Corrected from the book's `L_{i₀} ∪ L_{i₀+1}`; see
docs/DECISIONS.md, D3 errata.) -/
theorem example159_subset_compl_Ui_seg {F : Set Example159Space} {i₀ : ℕ}
    (_hFc : IsClosed F) (hz₀ : example159Z0 ∉ F)
    (hF : F ∩ example159Ui i₀ = ∅) :
    F ⊆ univ \ (example159Ui (i₀ + 2) ∪ example159Seg (i₀ + 1) ∪ example159Seg (i₀ + 2)) := by
  -- Everything removed is already inside `U_{i₀}(z₀)` (or is `z₀`), which `F` misses.
  have hempty : ∀ q, q ∈ F → q ∉ example159Ui i₀ := fun q hq hqU => by
    have hm : q ∈ F ∩ example159Ui i₀ := ⟨hq, hqU⟩
    rw [hF] at hm
    exact hm
  intro p hp
  refine ⟨mem_univ _, ?_⟩
  rintro ((hU | hS1) | hS2)
  · rcases hU with h | ⟨h0, hc⟩
    · exact hz₀ (h ▸ hp)
    · push_cast at hc
      exact hempty p hp (Or.inr ⟨h0, by linarith⟩)
  · obtain ⟨hy, hlo, -⟩ := hS1
    push_cast at hlo
    exact hempty p hp (Or.inr ⟨hy.ge, by linarith⟩)
  · obtain ⟨hy, hlo, -⟩ := hS2
    push_cast at hlo
    exact hempty p hp (Or.inr ⟨hy.ge, by linarith⟩)

/-- Engelking 1.5.9. In the regularity argument, the two sets `U_{i₀+2}(z₀)` and
`M \ (U_{i₀+2}(z₀) ∪ L_{i₀} ∪ L_{i₀+1})` are disjoint. -/
theorem example159_disjoint_Ui_compl_Ui_seg (i₀ : ℕ) :
    example159Ui (i₀ + 2) ∩ (univ \ (example159Ui (i₀ + 2) ∪ example159Seg i₀ ∪
      example159Seg (i₀ + 1))) = ∅ :=
  ex159_empty_inter fun _w h1 h2 => h2.2 (Or.inl (Or.inl h1))

/-- Engelking 1.5.9. The space `M` is regular. -/
theorem example159Space_isRegularSpace : IsRegularSpace Example159Space := by
  have := example159Space_t2Space
  refine ⟨inferInstance, fun x F hF hx => ?_⟩
  by_cases hxZ : x.1 = (0, -1)
  · have hFc : IsOpen Fᶜ := hF.isOpen_compl
    obtain ⟨V, hV, hVF⟩ := (ex159_isOpen_iff.1 hFc) x hx
    obtain ⟨j, hj, hVeq⟩ := ex159_nbhd_Z0 hxZ hV
    rw [hVeq] at hVF
    obtain ⟨U1, hU1def⟩ : ∃ U1 : Set Example159Space,
        U1 = {x} ∪ {p : Example159Space | 0 ≤ p.1.2 ∧ ((j + 2 : ℕ) : ℝ) ≤ p.1.1} := ⟨_, rfl⟩
    have hU1mem : U1 ∈ example159Nbhd x := by
      rw [hU1def]
      exact ex159_mem_Z0 hxZ (j + 2) (by omega)
    refine ⟨U1, interior U1ᶜ, ex159_isOpen_of_mem hU1mem, isOpen_interior,
      ex159_self_mem x hU1mem, ?_, ex159_empty_inter fun w h1 h2 => interior_subset h2 h1⟩
    intro p hp
    have hpx : p ≠ x := fun h => hx (h ▸ hp)
    have hp0 : 0 ≤ p.1.2 := by
      rcases p.2 with h | h
      · exact h
      · exact absurd (Subtype.ext (h.trans hxZ.symm)) hpx
    have hplt : p.1.1 < (j : ℝ) := by
      by_contra hc
      push Not at hc
      exact hVF (Or.inr ⟨hp0, hc⟩) hp
    obtain ⟨W, hW, hWlow⟩ := ex159_low p hp0 (j + 2) (by push_cast; linarith)
    have hWsub : W ⊆ U1ᶜ := by
      intro w hw hwU1
      rw [hU1def] at hwU1
      have hwl := hWlow w hw
      rcases hwU1 with h | ⟨-, hc⟩
      · have h' : w.1 = (0, -1) := by
          rw [mem_singleton_iff.1 h]
          exact hxZ
        have h0 := hwl.1
        rw [h'] at h0
        norm_num at h0
      · have hl := hwl.2
        push_cast at hl hc
        linarith
    exact mem_interior.2 ⟨W, hWsub, ex159_isOpen_of_mem hW, ex159_self_mem p hW⟩
  · have hx0 : 0 ≤ x.1.2 := x.2.resolve_right hxZ
    obtain ⟨V, hV, hVF⟩ := (ex159_isOpen_iff.1 hF.isOpen_compl) x hx
    obtain ⟨hVc, hVo⟩ := example159_isClopen_of_mem_nbhd x hx0 hV
    refine ⟨V, Vᶜ, hVo, hVc.isOpen_compl, ex159_self_mem x hV, ?_, inter_compl_self V⟩
    intro p hp hpV
    exact hVF hpV hp

/-- Engelking 1.5.9. If `f : M → I` is continuous and vanishes on `L_1`, then `f(z₀) = 0`. -/
theorem example159_continuous_eq_zero_at_z0 {f : Example159Space → unitInterval}
    (hf : Continuous f) (hL1 : f '' example159Seg 1 = {0}) :
    f example159Z0 = 0 := by
  by_contra hne
  have hpos : (0 : ℝ) < (f example159Z0 : ℝ) :=
    lt_of_le_of_ne (f example159Z0).2.1 (fun h => hne (Subtype.ext h.symm))
  have hfR : Continuous fun w : Example159Space => (f w : ℝ) := continuous_subtype_val.comp hf
  have hO : IsOpen {w : Example159Space | (f example159Z0 : ℝ) / 2 < (f w : ℝ)} :=
    isOpen_lt continuous_const hfR
  have hzO : example159Z0 ∈ {w : Example159Space | (f example159Z0 : ℝ) / 2 < (f w : ℝ)} := by
    show (f example159Z0 : ℝ) / 2 < (f example159Z0 : ℝ)
    linarith
  obtain ⟨V, hV, hVO⟩ := (ex159_isOpen_iff.1 hO) example159Z0 hzO
  have hz1 : example159Z0.1 = (0, -1) := rfl
  obtain ⟨j, hj, hVeq⟩ := ex159_nbhd_Z0 hz1 hV
  obtain ⟨w, hw⟩ := (ex159_infinite_aux hf hL1 (i := j + 1) (by omega)).nonempty
  have hw0 : w.1.2 = 0 := hw.1.1
  have hwj : (j : ℝ) ≤ w.1.1 := by
    have h := hw.1.2.1
    push_cast at h
    linarith
  have hwV : w ∈ V := by
    rw [hVeq]
    exact Or.inr ⟨hw0.ge, hwj⟩
  have h1 : (f example159Z0 : ℝ) / 2 < (f w : ℝ) := hVO hwV
  have hfw : f w = 0 := hw.2
  have h2 : (f w : ℝ) = 0 := by simp [hfw]
  linarith

/-- Engelking 1.5.9. If `f : M → I` is continuous and vanishes on `L_1`, then for every
`i = 1, 2, …` the set of zeros of `f` on `L_i` is infinite. -/
theorem example159_infinite_zeros_on_seg {f : Example159Space → unitInterval}
    (hf : Continuous f) (hL1 : f '' example159Seg 1 = {0}) {i : ℕ} (hi : 1 ≤ i) :
    (example159Seg i ∩ {z | f z = 0}).Infinite :=
  ex159_infinite_aux hf hL1 hi

/-- Engelking 1.5.9. The space `M` is not completely regular (not Tychonoff). -/
theorem example159Space_not_isTychonoff : ¬ IsTychonoff Example159Space := by
  rintro ⟨-, h⟩
  have hz0seg : example159Z0 ∉ example159Seg 1 := by
    intro hm
    have h1 : example159Z0.1.2 = 0 := hm.1
    norm_num [example159Z0] at h1
  obtain ⟨f, hfc, hf0, hF⟩ := h example159Z0 (example159Seg 1) (ex159_isClosed_seg 1) hz0seg
  have hmem : ∀ a ∈ Set.Icc (0 : ℝ) 1, ex159L a ∈ example159Seg 1 := by
    intro a ha
    refine ⟨rfl, ?_, ?_⟩
    · show ((1 : ℕ) : ℝ) - 1 ≤ a
      simp only [Nat.cast_one]
      linarith [ha.1]
    · show a ≤ ((1 : ℕ) : ℝ)
      simp only [Nat.cast_one]
      linarith [ha.2]
  have hg : (fun y => unitInterval.symm (f y)) '' example159Seg 1 = {0} := by
    apply Set.Subset.antisymm
    · rintro _ ⟨y, hy, rfl⟩
      simp [hF y hy]
    · intro t ht
      rw [Set.mem_singleton_iff] at ht
      refine ⟨ex159L 1, hmem 1 ⟨zero_le_one, le_rfl⟩, ?_⟩
      simp [hF _ (hmem 1 ⟨zero_le_one, le_rfl⟩), ht]
  have h2 := example159_continuous_eq_zero_at_z0
    (f := fun y => unitInterval.symm (f y)) (unitInterval.continuous_symm.comp hfc) hg
  simp [hf0] at h2

end Engelking
