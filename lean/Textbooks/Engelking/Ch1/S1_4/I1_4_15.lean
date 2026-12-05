import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_2.I1_2_4
open Set Topology
namespace Engelking

-- LOCAL DEF: the clamping map `ℝ → I` of 1.4.15, `x ↦ min(max(x, 0), 1)`, realised as
-- Mathlib's `projIcc` onto `[0, 1]`, which is the underlying set of `unitInterval`.
/-- Engelking 1.4.15. The clamping map `r : ℝ → I` onto the unit interval. -/
noncomputable def unitClamp (x : ℝ) : unitInterval :=
  Set.projIcc (0 : ℝ) 1 zero_le_one x

-- LOCAL DEF: the two-point discrete space `D = {0, 1}` of 1.4.15 (carries the discrete topology).
/-- Engelking 1.4.15. The two-point discrete space `D = {0, 1}`. -/
abbrev TwoPointDiscrete : Type := Fin 2

/-- Engelking 1.4.15. The two-point space `D = {0, 1}` carries the discrete topology. -/
instance : TopologicalSpace TwoPointDiscrete := ⊥

/-- Engelking 1.4.15. The mapping `g : K → D` of the Sorgenfrey line onto the two-point discrete
space, sending the reals below `0` to `0` and the reals at least `0` to `1`. -/
noncomputable def sorgenfreySign (x : SorgenfreyLine) : TwoPointDiscrete :=
  if (show ℝ from x) < 0 then (0 : Fin 2) else 1

/-- Engelking 1.4.15. The first-coordinate projection of the Niemytzki plane. -/
def niemytzkiFst (z : NiemytzkiPlane) : ℝ := z.1.1

/-- Engelking 1.4.15. The clamping map `r` agrees with the book's formula: it is `0` on `(-∞, 0]`,
the identity on `[0, 1]`, and `1` on `[1, ∞)`. -/
theorem unitClamp_formula :
    (∀ x : ℝ, x ≤ 0 → ((unitClamp x : unitInterval) : ℝ) = 0) ∧
    (∀ x : ℝ, 0 ≤ x → x ≤ 1 → ((unitClamp x : unitInterval) : ℝ) = x) ∧
    (∀ x : ℝ, 1 ≤ x → ((unitClamp x : unitInterval) : ℝ) = 1) := by
  refine ⟨fun x hx => ?_, fun x hx0 hx1 => ?_, fun x hx => ?_⟩
  · unfold unitClamp
    rw [Set.projIcc_of_le_left _ hx]
  · unfold unitClamp
    rw [Set.projIcc_of_mem _ ⟨hx0, hx1⟩]
  · unfold unitClamp
    rw [Set.projIcc_of_right_le _ hx]

theorem continuous_unitClamp : Continuous unitClamp :=
  continuous_projIcc (h := zero_le_one)

/-- Engelking 1.4.15. The clamping map `r : ℝ → I` is a closed mapping. -/
theorem isClosedMapping_unitClamp : IsClosedMapping unitClamp := by
  refine ⟨continuous_unitClamp, fun A hA => ?_⟩
  have hA' : A = (A ∩ Icc 0 1) ∪ (A ∩ Iic 0) ∪ (A ∩ Ici 1) := by
    ext x
    simp only [mem_union, mem_inter_iff, mem_Icc, mem_Iic, mem_Ici]
    constructor
    · intro hx
      rcases le_total x 0 with h | h
      · exact Or.inl (Or.inr ⟨hx, h⟩)
      · rcases le_total x 1 with h' | h'
        · exact Or.inl (Or.inl ⟨hx, h, h'⟩)
        · exact Or.inr ⟨hx, h'⟩
    · rintro ((⟨hx, -⟩ | ⟨hx, -⟩) | ⟨hx, -⟩) <;> exact hx
  rw [hA', image_union, image_union]
  refine IsClosed.union (IsClosed.union ?_ ?_) ?_
  · -- the part of `A` inside `[0, 1]` maps identically, hence is compact and closed
    exact ((isCompact_Icc.inter_left hA).image continuous_unitClamp).isClosed
  · refine Set.Subsingleton.isClosed ?_
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    exact Subtype.ext ((unitClamp_formula.1 x hx.2).trans (unitClamp_formula.1 y hy.2).symm)
  · refine Set.Subsingleton.isClosed ?_
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    exact Subtype.ext ((unitClamp_formula.2.2 x hx.2).trans (unitClamp_formula.2.2 y hy.2).symm)


/-- Engelking 1.4.15. The clamping map `r : ℝ → I` is not an open mapping. -/
theorem not_isOpenMapping_unitClamp : ¬ IsOpenMapping unitClamp := by
  rintro ⟨_, hop⟩
  have himg : unitClamp '' Iio 0 = {0} := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      rw [Set.mem_singleton_iff]
      exact Subtype.ext (unitClamp_formula.1 x hx.le)
    · intro hy
      rw [Set.mem_singleton_iff] at hy
      subst hy
      exact ⟨-1, by norm_num, Subtype.ext (by rw [unitClamp_formula.1 (-1) (by norm_num)]; rfl)⟩
  have h := hop (Iio 0) isOpen_Iio
  rw [himg] at h
  obtain ⟨t', ht', hpre⟩ := isOpen_induced_iff.1 h
  have h0t : ((0 : unitInterval) : ℝ) ∈ t' := by
    have : (0 : unitInterval) ∈ (Subtype.val ⁻¹' t' : Set unitInterval) := by
      rw [hpre]
      rfl
    exact this
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 ht' _ h0t
  have hy0 : (0 : ℝ) < min (ε / 2) 1 := lt_min (half_pos hε) one_pos
  have hy1 : min (ε / 2) 1 ≤ 1 := min_le_right _ _
  have hyε : min (ε / 2) 1 < ε := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε)
  have hmem : (⟨min (ε / 2) 1, hy0.le, hy1⟩ : unitInterval) ∈
      (Subtype.val ⁻¹' t' : Set unitInterval) := by
    show (min (ε / 2) 1 : ℝ) ∈ t'
    apply hball
    show |min (ε / 2) 1 - 0| < ε
    rw [sub_zero, abs_of_pos hy0]
    exact hyε
  rw [hpre, Set.mem_singleton_iff] at hmem
  have h2 : min (ε / 2) 1 = 0 := congrArg Subtype.val hmem
  exact hy0.ne' h2

/-- Local copy of the index lemma from 1.2.4 (kept here so this file depends only on the statements
it needs). -/
theorem niem15_nonneg (z : NiemytzkiPlane) : 0 ≤ z.1.2 := z.2

/-- Some index `i > 0` makes `1/i` smaller than a given positive number. -/
theorem niem15_exists_index_small {ε : ℝ} (hε : 0 < ε) :
    ∃ i : ℕ, 0 < i ∧ 1 / (i : ℝ) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  exact ⟨n + 1, Nat.succ_pos n, by push_cast; exact hn⟩

/-- If `a² + b² < s²` with `s ≥ 0`, then `|a| < s` and `|b| < s`. -/
theorem niem15_abs_lt_of_sq {a b s : ℝ} (hs : 0 ≤ s) (h : a ^ 2 + b ^ 2 < s ^ 2) :
    |a| < s ∧ |b| < s :=
  ⟨abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg b]) hs,
    abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg a]) hs⟩

/-- A set in the Niemytzki plane is open as soon as each of its points has a basic
neighbourhood inside it. -/
theorem niem_isOpen_of_nbhd {U : Set NiemytzkiPlane}
    (h : ∀ z ∈ U, ∃ V ∈ niemytzkiNbhd z, V ⊆ U) : IsOpen U := by
  refine niemytzkiNbhd_nbhdSystemAxioms.isOpen_topologyOfNbhdSystem_iff.2
    ⟨{V | V ∈ ⋃ x, niemytzkiNbhd x ∧ V ⊆ U}, fun V hV => hV.1, ?_⟩
  apply Set.Subset.antisymm
  · intro z hz
    obtain ⟨V, hVB, hVU⟩ := h z hz
    exact mem_sUnion.2 ⟨V, ⟨mem_iUnion.2 ⟨z, hVB⟩, hVU⟩,
      niemytzkiNbhd_nbhdSystemAxioms.mem z V hVB⟩
  · intro z hz
    obtain ⟨V, hV, hzV⟩ := hz
    exact hV.2 hzV

/-- Every point of an open set of the Niemytzki plane has a basic neighbourhood inside the set. -/
theorem niem_nbhd_of_isOpen {U : Set NiemytzkiPlane} (hU : IsOpen U) {z : NiemytzkiPlane}
    (hz : z ∈ U) : ∃ V ∈ niemytzkiNbhd z, V ⊆ U := by
  obtain ⟨A, hA, hUA⟩ := niemytzkiNbhd_nbhdSystemAxioms.isOpen_topologyOfNbhdSystem_iff.1 hU
  have hz' : z ∈ ⋃₀ A := by rw [← hUA]; exact hz
  obtain ⟨V, hVA, hzV⟩ := mem_sUnion.1 hz'
  obtain ⟨x, hxV⟩ := mem_iUnion.1 (hA hVA)
  have hVU : V ⊆ U := by
    rw [hUA]
    exact subset_sUnion_of_mem hVA
  obtain ⟨W, hWx, hWV⟩ := niemytzkiNbhd_nbhdSystemAxioms.trans z x V hzV hxV
  exact ⟨W, hWx, hWV.trans hVU⟩

/-- Around a point `z`, a basic neighbourhood `V` of `z` can be chosen so that all its points are
within `ε` of `z` in both coordinates. -/
theorem niem_eps_nbhd (z : NiemytzkiPlane) {ε : ℝ} (hε : 0 < ε) :
    ∃ V ∈ niemytzkiNbhd z, ∀ w ∈ V, |w.1.1 - z.1.1| < ε ∧ |w.1.2 - z.1.2| < ε := by
  by_cases hz : z.1.2 = 0
  · obtain ⟨i, hi, hsmall⟩ := niem15_exists_index_small (half_pos hε)
    refine ⟨tangentDisc z.1.1 (1 / (i : ℝ)) ∪ {z}, Or.inl ⟨hz, i, hi, rfl⟩, ?_⟩
    intro w hw
    rcases hw with hw | hw
    · have hw' : (w.1.1 - z.1.1) ^ 2 + (w.1.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2 := hw
      obtain ⟨h1, h2⟩ := niem15_abs_lt_of_sq (by positivity) hw'
      have h2' := (abs_lt.1 h2).2
      refine ⟨by linarith, ?_⟩
      rw [hz, sub_zero, abs_of_nonneg (niem15_nonneg w)]
      linarith
    · rw [mem_singleton_iff] at hw
      rw [hw]
      simp [hε]
  · have hpos : 0 < z.1.2 := lt_of_le_of_ne (niem15_nonneg z) (Ne.symm hz)
    obtain ⟨i, hi, hsmall⟩ := niem15_exists_index_small hε
    refine ⟨centredDisc z (1 / (i : ℝ)), Or.inr ⟨hpos, i, hi, rfl⟩, ?_⟩
    intro w hw
    have hw' : (w.1.1 - z.1.1) ^ 2 + (w.1.2 - z.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2 := hw
    obtain ⟨h1, h2⟩ := niem15_abs_lt_of_sq (by positivity) hw'
    exact ⟨lt_trans h1 hsmall, lt_trans h2 hsmall⟩

/-- Projection of a basic neighbourhood: the first coordinates of its points cover an interval
around `z.1.1`. -/
theorem niem_nbhd_proj (z : NiemytzkiPlane) {V : Set NiemytzkiPlane} (hV : V ∈ niemytzkiNbhd z) :
    ∃ ε > 0, ∀ s : ℝ, |s - z.1.1| < ε → ∃ w ∈ V, w.1.1 = s := by
  rcases hV with ⟨hz, i, hi, rfl⟩ | ⟨hpos, i, hi, rfl⟩
  · have hi' : (0 : ℝ) < i := by exact_mod_cast hi
    have hnn : (0 : ℝ) ≤ 1 / (i : ℝ) := by positivity
    refine ⟨1 / (i : ℝ), one_div_pos.2 hi', fun s hs => ?_⟩
    refine ⟨⟨(s, 1 / (i : ℝ)), hnn⟩, Or.inl ?_, rfl⟩
    have hsq : (s - z.1.1) ^ 2 < (1 / (i : ℝ)) ^ 2 := sq_lt_sq' (abs_lt.1 hs).1 (abs_lt.1 hs).2
    have h0 : (1 / (i : ℝ) - 1 / (i : ℝ)) ^ 2 = 0 := by ring
    show (s - z.1.1) ^ 2 + (1 / (i : ℝ) - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2
    rw [h0]
    linarith
  · have hi' : (0 : ℝ) < i := by exact_mod_cast hi
    refine ⟨1 / (i : ℝ), one_div_pos.2 hi', fun s hs => ?_⟩
    refine ⟨⟨(s, z.1.2), le_of_lt hpos⟩, ?_, rfl⟩
    have hsq : (s - z.1.1) ^ 2 < (1 / (i : ℝ)) ^ 2 := sq_lt_sq' (abs_lt.1 hs).1 (abs_lt.1 hs).2
    have h0 : (z.1.2 - z.1.2) ^ 2 = 0 := by ring
    show (s - z.1.1) ^ 2 + (z.1.2 - z.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2
    rw [h0]
    linarith

/-- A real function on the Niemytzki plane that is locally controlled by the basic neighbourhoods
is continuous. -/
theorem niem_continuous_of_eps (f : NiemytzkiPlane → ℝ)
    (h : ∀ z : NiemytzkiPlane, ∀ ε > 0, ∃ V ∈ niemytzkiNbhd z, ∀ w ∈ V, |f w - f z| < ε) :
    Continuous f := by
  refine continuous_def.2 fun W hW => niem_isOpen_of_nbhd ?_
  intro z hz
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hW (f z) hz
  obtain ⟨V, hV, hVf⟩ := h z ε hε
  refine ⟨V, hV, fun w hw => hball ?_⟩
  rw [Metric.mem_ball, Real.dist_eq]
  exact hVf w hw

theorem niem_continuous_fst : Continuous (fun z : NiemytzkiPlane => z.1.1) :=
  niem_continuous_of_eps _ fun z ε hε => by
    obtain ⟨V, hV, hVe⟩ := niem_eps_nbhd z hε
    exact ⟨V, hV, fun w hw => (hVe w hw).1⟩

theorem niem_continuous_snd : Continuous (fun z : NiemytzkiPlane => z.1.2) :=
  niem_continuous_of_eps _ fun z ε hε => by
    obtain ⟨V, hV, hVe⟩ := niem_eps_nbhd z hε
    exact ⟨V, hV, fun w hw => (hVe w hw).2⟩

/-- Engelking 1.4.15. The first-coordinate map `f : L → ℝ` of the Niemytzki plane is an open
mapping. -/
theorem isOpenMapping_niemytzkiFst : IsOpenMapping niemytzkiFst := by
  refine ⟨niem_continuous_fst, fun U hU => ?_⟩
  refine Metric.isOpen_iff.2 ?_
  rintro t ⟨z, hzU, rfl⟩
  obtain ⟨V, hV, hVU⟩ := niem_nbhd_of_isOpen hU hzU
  obtain ⟨ε, hε, hproj⟩ := niem_nbhd_proj z hV
  refine ⟨ε, hε, ?_⟩
  intro s hs
  rw [Metric.mem_ball, Real.dist_eq] at hs
  obtain ⟨w, hwV, hws⟩ := hproj s hs
  exact ⟨w, hVU hwV, hws⟩

/-- Engelking 1.4.15. The first-coordinate map `f : L → ℝ` of the Niemytzki plane is not a closed
mapping. -/
theorem not_isClosedMapping_niemytzkiFst : ¬ IsClosedMapping niemytzkiFst := by
  rintro ⟨_, hcl⟩
  -- The closed set `A = {(x, y) ∈ L : y ≥ 1, x y = 1}` projects onto `(0, 1]`.
  have hAc : IsClosed {z : NiemytzkiPlane | 1 ≤ z.1.2 ∧ z.1.1 * z.1.2 = 1} :=
    (isClosed_le continuous_const niem_continuous_snd).inter
      (isClosed_eq (niem_continuous_fst.mul niem_continuous_snd) continuous_const)
  have hcl0 : (0 : ℝ) ∈ closure (niemytzkiFst '' {z : NiemytzkiPlane | 1 ≤ z.1.2 ∧ z.1.1 * z.1.2 = 1}) := by
    rw [Metric.mem_closure_iff]
    intro ε hε
    obtain ⟨b, hb0, hb1, hbε⟩ : ∃ b : ℝ, 0 < b ∧ b ≤ 1 ∧ b < ε :=
      ⟨min 1 (ε / 2), lt_min one_pos (half_pos hε), min_le_left _ _,
        lt_of_le_of_lt (min_le_right _ _) (half_lt_self hε)⟩
    have hnn : (0 : ℝ) ≤ 1 / b := by positivity
    refine ⟨b, ⟨⟨(b, 1 / b), hnn⟩, ⟨one_le_one_div hb0 hb1, mul_one_div_cancel hb0.ne'⟩, rfl⟩, ?_⟩
    rw [Real.dist_eq, zero_sub, abs_neg, abs_of_pos hb0]
    exact hbε
  rw [(hcl _ hAc).closure_eq] at hcl0
  obtain ⟨z, ⟨_, hz2⟩, hz0⟩ := hcl0
  have hz1 : z.1.1 = 0 := hz0
  rw [hz1, zero_mul] at hz2
  exact zero_ne_one hz2

/-- The two-point space `D` is discrete. -/
theorem twoPointDiscrete_discrete : DiscreteTopology TwoPointDiscrete := ⟨rfl⟩

theorem sorgenfreySign_eq_zero_iff (x : SorgenfreyLine) :
    sorgenfreySign x = 0 ↔ (show ℝ from x) < 0 := by
  unfold sorgenfreySign
  split_ifs with h
  · exact ⟨fun _ => h, fun _ => rfl⟩
  · exact ⟨fun h' => absurd h' (by decide), fun h' => absurd h' h⟩

theorem sorgenfreySign_eq_one_iff (x : SorgenfreyLine) :
    sorgenfreySign x = 1 ↔ 0 ≤ (show ℝ from x) := by
  unfold sorgenfreySign
  split_ifs with h
  · exact ⟨fun h' => absurd h' (by decide), fun h' => absurd h' (not_le.2 h)⟩
  · exact ⟨fun _ => not_lt.1 h, fun _ => rfl⟩

/-- A subset of the Sorgenfrey line is open once each of its points `x` has some `[x, q[`
inside it. -/
theorem sorg_isOpen_of_forall (U : Set SorgenfreyLine)
    (h : ∀ x ∈ U, ∃ q : ℚ, (show ℝ from x) < q ∧
      ∀ y : ℝ, (show ℝ from x) ≤ y → y < q → (show SorgenfreyLine from y) ∈ U) :
    IsOpen U := by
  rw [isOpen_sorgenfreyLine_iff]
  refine ⟨{S | S ∈ sorgenfreyBase ∧ S ⊆ (U : Set ℝ)}, fun S hS => hS.1, ?_⟩
  apply Set.Subset.antisymm
  · intro x hx
    obtain ⟨q, hxq, hsub⟩ := h x hx
    exact mem_sUnion.2 ⟨(Set.Ico (show ℝ from x : ℝ) (q : ℝ) : Set ℝ),
      ⟨⟨(show ℝ from x : ℝ), q, hxq, rfl⟩, fun y hy => hsub y hy.1 hy.2⟩, le_rfl, hxq⟩
  · apply sUnion_subset
    intro S hS
    exact hS.2

theorem sorgenfreySign_continuous : Continuous sorgenfreySign := by
  have := twoPointDiscrete_discrete
  refine continuous_discrete_rng.2 (Fin.forall_fin_two.2 ⟨?_, ?_⟩)
  · refine sorg_isOpen_of_forall _ fun x hx => ?_
    have hx0 : (show ℝ from x) < 0 := (sorgenfreySign_eq_zero_iff x).1 hx
    refine ⟨0, by simpa using hx0, fun y _ hy => ?_⟩
    show sorgenfreySign _ = 0
    exact (sorgenfreySign_eq_zero_iff _).2 (by simpa using hy)
  · refine sorg_isOpen_of_forall _ fun x hx => ?_
    have hx0 : 0 ≤ (show ℝ from x) := (sorgenfreySign_eq_one_iff x).1 hx
    obtain ⟨q, hq⟩ := exists_rat_gt (show ℝ from x)
    refine ⟨q, hq, fun y hy1 _ => ?_⟩
    show sorgenfreySign _ = 1
    exact (sorgenfreySign_eq_one_iff _).2 (le_trans hx0 hy1)

/-- Engelking 1.4.15. The mapping `g : K → D` of the Sorgenfrey line onto the two-point discrete
space is a closed-and-open mapping. -/
theorem isClosedAndOpenMapping_sorgenfreySign : IsClosedAndOpenMapping sorgenfreySign := by
  have := twoPointDiscrete_discrete
  have hc := sorgenfreySign_continuous
  exact ⟨⟨hc, fun A _ => isClosed_discrete _⟩, hc, fun A _ => isOpen_discrete _⟩

end Engelking
