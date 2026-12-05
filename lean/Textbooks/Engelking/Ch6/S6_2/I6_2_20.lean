import Engelking.Glossary.Ch6
import Engelking.Ch3.S3_1.I3_1_5
import Engelking.Ch3.S3_1.I3_1_6
import Engelking.Ch3.S3_1.I3_1_27
import Engelking.Ch3.S3_6.I3_6_4
import Engelking.Ch4.S4_2.I4_2_8
import Engelking.Ch6.S6_2.I6_2_4
import Engelking.Ch6.S6_2.I6_2_7
import Engelking.Ch6.S6_2.I6_2_11
import Engelking.Ch6.S6_2.I6_2_12
import Engelking.Ch6.S6_2.I6_2_14
import Engelking.Ch6.S6_2.I6_2_17
import Engelking.Ch6.S6_2.I6_2_18
open Set Topology
namespace Engelking

universe u

/-! ## Local constructions for Dowker's example (6.2.20)

Everything in this block is specific to 6.2.20, so it is defined here and not in the glossary. -/

/-- Engelking 6.2.20. LOCAL DEF: the relation `x E y` on `I`, which holds when `|x - y|` is a rational number. -/
def dowkerRel (x y : unitInterval) : Prop :=
  ∃ q : ℚ, |(x : ℝ) - (y : ℝ)| = (q : ℝ)

/-- Engelking 6.2.20. LOCAL DEF: the set `Q` of all rational points of `I`. -/
def dowkerRat : Set unitInterval :=
  {x | ∃ q : ℚ, (x : ℝ) = (q : ℝ)}

/-- Engelking 6.2.20. `E` is an equivalence relation on `I`. -/
theorem dowker_rel_equivalence : Equivalence dowkerRel where
  refl x := ⟨0, by simp⟩
  symm := by
    rintro x y ⟨q, hq⟩
    exact ⟨q, by rw [abs_sub_comm]; exact hq⟩
  trans := by
    rintro x y z ⟨q1, h1⟩ ⟨q2, h2⟩
    rcases abs_choice ((x:ℝ) - y) with h3 | h3 <;>
    rcases abs_choice ((y:ℝ) - z) with h4 | h4 <;>
    rcases abs_choice ((x:ℝ) - z) with h5 | h5 <;>
    first
    | exact ⟨q1 + q2, by push_cast; linarith⟩
    | exact ⟨q1 - q2, by push_cast; linarith⟩
    | exact ⟨q2 - q1, by push_cast; linarith⟩
    | exact ⟨-q1 - q2, by push_cast; linarith⟩

/-- Engelking 6.2.20. LOCAL DEF: the setoid given by the relation `E`. -/
def dowkerSetoid : Setoid unitInterval := ⟨dowkerRel, dowker_rel_equivalence⟩

/-- Engelking 6.2.20. LOCAL DEF: the `E`-equivalence class of a point `x`. -/
def dowkerClass (x : unitInterval) : Set unitInterval :=
  {y | dowkerRel x y}

/-- Engelking 6.2.20. Each `E`-equivalence class is countable. -/
theorem dowker_class_countable (x : unitInterval) : (dowkerClass x).Countable := by
  have hS : (⋃ q : ℚ, ({(x:ℝ) - q, (x:ℝ) + q} : Set ℝ)).Countable :=
    Set.countable_iUnion fun q => (Set.toFinite _).countable
  refine Set.Countable.mono (fun y hy => ?_) (hS.preimage Subtype.val_injective)
  obtain ⟨q, hq⟩ := hy
  simp only [Set.mem_preimage, Set.mem_iUnion, Set.mem_insert_iff, Set.mem_singleton_iff]
  rcases abs_choice ((x:ℝ) - y) with h | h
  · exact ⟨q, Or.inl (by linarith)⟩
  · exact ⟨q, Or.inr (by linarith)⟩

/-- Engelking 6.2.20. Each `E`-equivalence class is dense in `I`. -/
theorem dowker_class_dense (x : unitInterval) : Dense (dowkerClass x) := by
  rw [Metric.dense_iff]
  intro y r hr
  have hy0 : (0:ℝ) ≤ y := y.2.1
  have hy1 : (y:ℝ) ≤ 1 := y.2.2
  have hab : max 0 ((y:ℝ) - r/2) < min 1 ((y:ℝ) + r/2) := by
    apply lt_min <;> apply max_lt <;> linarith
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn
    (show max 0 ((y:ℝ) - r/2) - (x:ℝ) < min 1 ((y:ℝ) + r/2) - (x:ℝ) by linarith)
  have hA : (0:ℝ) ≤ max 0 ((y:ℝ) - r/2) := le_max_left _ _
  have hA' : (y:ℝ) - r/2 ≤ max 0 ((y:ℝ) - r/2) := le_max_right _ _
  have hB : min 1 ((y:ℝ) + r/2) ≤ 1 := min_le_left _ _
  have hB' : min 1 ((y:ℝ) + r/2) ≤ (y:ℝ) + r/2 := min_le_right _ _
  have hz0 : (0:ℝ) ≤ (x:ℝ) + q := by linarith
  have hz1 : (x:ℝ) + q ≤ 1 := by linarith
  refine ⟨⟨(x:ℝ) + q, hz0, hz1⟩, ?_, ⟨|q|, ?_⟩⟩
  · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_sub_lt_iff]
    dsimp only
    constructor <;> linarith
  · show |(x:ℝ) - ((x:ℝ) + q)| = ((|q| : ℚ) : ℝ)
    push_cast
    rw [show (x:ℝ) - ((x:ℝ) + q) = -q by ring, abs_neg]

/-- Engelking 6.2.20. The set `Q` of rational points of `I` is the `E`-class of `0`. -/
theorem dowker_rat_eq_class_zero : dowkerRat = dowkerClass 0 := by
  ext y
  have hy0 : (0:ℝ) ≤ y := y.2.1
  have h0 : ((0:unitInterval):ℝ) = 0 := rfl
  constructor
  · rintro ⟨q, hq⟩
    refine ⟨q, ?_⟩
    rw [h0, zero_sub, abs_neg, abs_of_nonneg hy0]
    exact hq
  · rintro ⟨q, hq⟩
    refine ⟨q, ?_⟩
    rw [h0, zero_sub, abs_neg, abs_of_nonneg hy0] at hq
    exact hq

/-- Engelking 6.2.20. The family of all `E`-equivalence classes has cardinality `𝔠`. -/
theorem dowker_card_classes : Cardinal.mk (Quotient dowkerSetoid) = Cardinal.continuum := by
  have hI : Cardinal.mk unitInterval = Cardinal.continuum := Cardinal.mk_Icc_real zero_lt_one
  apply le_antisymm
  · rw [← hI]
    exact Cardinal.mk_le_of_surjective Quotient.mk_surjective
  · by_contra hnlt
    have hlt := not_le.1 hnlt
    have hfib : ∀ c : Quotient dowkerSetoid,
        Cardinal.mk (Quotient.mk dowkerSetoid ⁻¹' {c}) ≤ Cardinal.aleph0 := by
      intro c
      apply Cardinal.mk_le_aleph0_iff.2
      apply Set.countable_coe_iff.2
      refine Set.Countable.mono (fun y hy => ?_)
        (dowker_class_countable (Quotient.out c))
      have hc : Quotient.mk dowkerSetoid c.out = c := Quotient.out_eq c
      have hy' : Quotient.mk dowkerSetoid y = c := hy
      exact dowker_rel_equivalence.symm (Quotient.exact (hy'.trans hc.symm))
    have hle := Cardinal.mk_le_mk_mul_of_mk_preimage_le (Quotient.mk dowkerSetoid) hfib
    rw [hI] at hle
    have hlt2 : max (max (Cardinal.mk (Quotient dowkerSetoid)) Cardinal.aleph0) Cardinal.aleph0
        < Cardinal.continuum :=
      max_lt (max_lt hlt Cardinal.aleph0_lt_continuum) Cardinal.aleph0_lt_continuum
    exact absurd (hle.trans (Cardinal.mul_le_max _ _)) (not_le.2 hlt2)

/-- Engelking 6.2.20. LOCAL DEF: `Q` is a transfinite sequence `(Q_α)_{α < ω₁}` of distinct `E`-classes,
none of which is the class `Q`. -/
def IsDowkerSequence (Q : Ordinal.{0} → Set unitInterval) : Prop :=
  (∀ α < Ordinal.omega 1, ∃ x : unitInterval, Q α = dowkerClass x) ∧
  (∀ α < Ordinal.omega 1, ∀ β < Ordinal.omega 1, Q α = Q β → α = β) ∧
  (∀ α < Ordinal.omega 1, Q α ≠ dowkerRat)

/-- Helper: the set of points lying in a given quotient class. -/
private def dowkerQset (c : Quotient dowkerSetoid) : Set unitInterval :=
  {y | Quotient.mk dowkerSetoid y = c}

private theorem dowkerQset_out (c : Quotient dowkerSetoid) :
    dowkerQset c = dowkerClass c.out := by
  have hc : Quotient.mk dowkerSetoid c.out = c := Quotient.out_eq c
  ext y
  constructor
  · intro h
    exact dowker_rel_equivalence.symm (Quotient.exact (h.trans hc.symm))
  · intro h
    exact (Quotient.sound (dowker_rel_equivalence.symm h)).trans hc

private theorem dowkerQset_mk (x : unitInterval) :
    dowkerQset (Quotient.mk dowkerSetoid x) = dowkerClass x := by
  ext y
  constructor
  · intro h
    exact dowker_rel_equivalence.symm (Quotient.exact h)
  · intro h
    exact Quotient.sound (dowker_rel_equivalence.symm h)

private theorem dowkerQset_injective {c d : Quotient dowkerSetoid}
    (h : dowkerQset c = dowkerQset d) : c = d := by
  have hc : c.out ∈ dowkerQset c := Quotient.out_eq c
  rw [h] at hc
  exact (Quotient.out_eq c).symm.trans hc

/-- Engelking 6.2.20. There is a subfamily of the `E`-classes of cardinality `ℵ₁`, not containing the class `Q`,
arranged into a transfinite sequence indexed by `α < ω₁`. -/
theorem dowker_exists_sequence : ∃ Q : Ordinal.{0} → Set unitInterval, IsDowkerSequence Q := by
  classical
  have hinf : Infinite (Quotient dowkerSetoid) :=
    Cardinal.infinite_iff.2 (by rw [dowker_card_classes]; exact Cardinal.aleph0_le_continuum)
  set c0 : Quotient dowkerSetoid := Quotient.mk dowkerSetoid 0 with hc0
  set T : Set (Quotient dowkerSetoid) := ({c0} : Set (Quotient dowkerSetoid))ᶜ with hT
  have hTcard : Cardinal.mk T = Cardinal.continuum := by
    rw [hT, Cardinal.mk_compl_of_infinite, dowker_card_classes]
    rw [Cardinal.mk_singleton, dowker_card_classes]
    exact Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum
  have hA : Cardinal.mk (Set.Iio (Ordinal.omega.{0} 1)) = Cardinal.lift.{1} (Cardinal.aleph.{0} 1) := by
    rw [Ordinal.cardinalMk_Iio, Ordinal.card_omega]
  have hle : Cardinal.lift.{0} (Cardinal.mk (Set.Iio (Ordinal.omega.{0} 1)))
      ≤ Cardinal.lift.{1} (Cardinal.mk T) := by
    rw [hA, hTcard, Cardinal.lift_lift]
    exact Cardinal.lift_le.2 Cardinal.aleph_one_le_continuum
  obtain ⟨f⟩ : Nonempty (Set.Iio (Ordinal.omega.{0} 1) ↪ T) := Cardinal.lift_mk_le'.1 hle
  refine ⟨fun α => if h : α < Ordinal.omega 1 then dowkerQset (f ⟨α, h⟩ : Quotient dowkerSetoid) else ∅,
    ?_, ?_, ?_⟩
  · intro α hα
    dsimp only
    refine ⟨(f ⟨α, hα⟩ : Quotient dowkerSetoid).out, ?_⟩
    simp only [hα, ↓reduceDIte]
    exact dowkerQset_out _
  · intro α hα β hβ hEq
    dsimp only at hEq
    simp only [hα, hβ, ↓reduceDIte] at hEq
    have h1 := dowkerQset_injective hEq
    have h2 : f ⟨α, hα⟩ = f ⟨β, hβ⟩ := Subtype.ext h1
    exact congrArg Subtype.val (f.injective h2)
  · intro α hα hEq
    dsimp only at hEq
    simp only [hα, ↓reduceDIte] at hEq
    have hr : dowkerRat = dowkerQset c0 := by
      rw [hc0, dowkerQset_mk, dowker_rat_eq_class_zero]
    have hne : (f ⟨α, hα⟩ : Quotient dowkerSetoid) ≠ c0 :=
      Set.mem_compl_singleton_iff.1 (f ⟨α, hα⟩).2
    rw [hr] at hEq
    exact hne (dowkerQset_injective hEq)

/-- Engelking 6.2.20. LOCAL DEF: `S_α = I ∖ ⋃_{γ ≥ α, γ < ω₁} Q_γ`. -/
def dowkerS (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0}) : Set unitInterval :=
  {x | ∀ γ : Ordinal.{0}, α ≤ γ → γ < Ordinal.omega 1 → x ∉ Q γ}

/-- Engelking 6.2.20. LOCAL DEF: `Y = ⋃_{γ < ω₁} ({γ} × S_γ)`, a subspace of `W × I` (`W = OrdinalW`). -/
def dowkerY (Q : Ordinal.{0} → Set unitInterval) : Set (OrdinalW × unitInterval) :=
  {p | p.1.1 < Ordinal.omega 1 ∧ p.2 ∈ dowkerS Q p.1.1}

/-- Engelking 6.2.20. LOCAL DEF: `Y_α = ⋃_{γ ≤ α} ({γ} × S_γ)`, a subspace of `W × I`. -/
def dowkerYalpha (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0}) : Set (OrdinalW × unitInterval) :=
  {p | p ∈ dowkerY Q ∧ p.1.1 ≤ α}

/-- Engelking 6.2.20. LOCAL DEF: `Y* = Y ∪ ({ω₁} × I)`, a subspace of `W × I`. -/
def dowkerYstar (Q : Ordinal.{0} → Set unitInterval) : Set (OrdinalW × unitInterval) :=
  {p | p.1.1 = Ordinal.omega 1 ∨ p ∈ dowkerY Q}

/-- Engelking 6.2.20. For `α < ω₁`, the set `X_α = {γ ∈ W : γ ≤ α}` is closed-and-open in `W`. -/
theorem dowker_Xalpha_clopen (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    IsClopen {w : OrdinalW | w.1 ≤ α} := by
  have hαW : α ≤ Ordinal.omega 1 := hα.le
  set aW : OrdinalW := ⟨α, Set.mem_Iic.2 hαW⟩ with haW
  set top : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩ with htop
  have hltTop : aW < top := hα
  have hopen : IsOpen {w : OrdinalW | w.1 ≤ α} := by
    rw [isOpen_iff_forall_mem_open]
    intro w hw
    by_cases h0 : w.1 = 0
    · refine ⟨{ordinalWZero}, ?_, isOpen_ordinalWZero, ?_⟩
      · intro z hz
        rw [Set.mem_singleton_iff] at hz
        subst hz
        exact (zero_le : (0 : Ordinal.{0}) ≤ α)
      · rw [Set.mem_singleton_iff]
        exact Subtype.ext h0
    · have hpos0 : ordinalWZero ≤ w := (zero_le : (0 : Ordinal.{0}) ≤ w.1)
      have hpos : ordinalWZero < w :=
        lt_of_le_of_ne hpos0 (fun h => h0 (congrArg Subtype.val h).symm)
      have hwaW : w ≤ aW := hw
      have hposaW : ordinalWZero < aW := lt_of_lt_of_le hpos hwaW
      refine ⟨{z | ordinalWZero < z ∧ z ≤ aW}, ?_, ?_, ⟨hpos, hwaW⟩⟩
      · rintro z ⟨_, hz⟩
        exact hz
      · exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨ordinalWZero, aW, hposaW, rfl⟩)
  have hcl : IsClosed {w : OrdinalW | w.1 ≤ α} := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro w hw
    have hw0 : α < w.1 := not_le.1 hw
    have hw' : aW < w := hw0
    have hwtop : w ≤ top := w.2
    refine ⟨{z | aW < z ∧ z ≤ top}, ?_, ?_, ⟨hw', hwtop⟩⟩
    · rintro z ⟨hz, _⟩ hzle
      have hzle' : z.1 ≤ α := hzle
      have hlt' : α < z.1 := hz
      exact absurd hlt' (not_lt.2 hzle')
    · exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨aW, top, hltTop, rfl⟩)
  exact ⟨hcl, hopen⟩

private theorem dowkerClass_eq {x y : unitInterval} (h : dowkerRel x y) :
    dowkerClass x = dowkerClass y := by
  ext z
  exact ⟨fun hz => dowker_rel_equivalence.trans (dowker_rel_equivalence.symm h) hz,
    fun hz => dowker_rel_equivalence.trans h hz⟩

/-- Helper: `S_α` contains no non-degenerate real interval, since every class `Q_α` is dense. -/
private theorem dowker_no_interval (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) (a b : ℝ) (hab : a < b) :
    ∃ t ∈ Set.Ioo a b, ∀ z ∈ dowkerS Q α, (z : ℝ) ≠ t := by
  by_contra hcon
  have key : ∀ t ∈ Set.Ioo a b, ∃ z ∈ dowkerS Q α, (z : ℝ) = t := fun t ht => by
    by_contra h
    exact hcon ⟨t, ht, fun z hz hzt => h ⟨z, hz, hzt⟩⟩
  obtain ⟨x0, hx0⟩ := hQ.1 α hα
  obtain ⟨z0, _, hz0t⟩ := key ((a + b) / 2) ⟨by linarith, by linarith⟩
  obtain ⟨z', hz'ball, hz'cls⟩ :=
    (Metric.dense_iff.1 (dowker_class_dense x0)) z0 ((b - a) / 2) (by linarith)
  have hdist : |(z' : ℝ) - (z0 : ℝ)| < (b - a) / 2 := by
    have := Metric.mem_ball.1 hz'ball
    rwa [Subtype.dist_eq, Real.dist_eq] at this
  rw [hz0t, abs_sub_lt_iff] at hdist
  obtain ⟨w, hwS, hwt⟩ := key (z' : ℝ) ⟨by linarith [hdist.1, hdist.2], by linarith [hdist.1, hdist.2]⟩
  have hw : w = z' := Subtype.ext hwt
  rw [hw] at hwS
  exact hwS α le_rfl hα (by rw [hx0]; exact hz'cls)

/-- Engelking 6.2.20. For `α < ω₁`, the set `S_α` is zero-dimensional. -/
theorem dowker_S_zeroDimensional (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    IsZeroDimensional ↥(dowkerS Q α) := by
  refine isZeroDimensional_iff.2 ⟨⟨⟨0, ?_⟩⟩, inferInstance, ?_⟩
  · show ∀ γ : Ordinal.{0}, α ≤ γ → γ < Ordinal.omega 1 → (0 : unitInterval) ∉ Q γ
    intro γ _ hγ h0
    obtain ⟨xγ, hxγ⟩ := hQ.1 γ hγ
    rw [hxγ] at h0
    have h0' : dowkerRel xγ 0 := h0
    exact hQ.2.2 γ hγ ((hxγ.trans (dowkerClass_eq h0')).trans dowker_rat_eq_class_zero.symm)
  · rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
    intro p
    refine Filter.hasBasis_iff.2 fun t => ⟨fun ht => ?_, fun hK => ?_⟩
    · obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 ht
      obtain ⟨c, hc, hcS⟩ :=
        dowker_no_interval Q hQ α hα ((p.1 : ℝ) - ε) (p.1 : ℝ) (by linarith)
      obtain ⟨d, hd, hdS⟩ :=
        dowker_no_interval Q hQ α hα (p.1 : ℝ) ((p.1 : ℝ) + ε) (by linarith)
      have hcont : Continuous (fun v : ↥(dowkerS Q α) => ((v.1 : unitInterval) : ℝ)) :=
        continuous_subtype_val.comp continuous_subtype_val
      have hKeq : (fun v : ↥(dowkerS Q α) => ((v.1 : unitInterval) : ℝ)) ⁻¹' Set.Icc c d
          = (fun v : ↥(dowkerS Q α) => ((v.1 : unitInterval) : ℝ)) ⁻¹' Set.Ioo c d := by
        ext v
        simp only [Set.mem_preimage, Set.mem_Icc, Set.mem_Ioo]
        constructor
        · rintro ⟨h1, h2⟩
          exact ⟨lt_of_le_of_ne h1 (fun h => hcS v.1 v.2 h.symm),
            lt_of_le_of_ne h2 (fun h => hdS v.1 v.2 h)⟩
        · rintro ⟨h1, h2⟩
          exact ⟨h1.le, h2.le⟩
      have hKopen : IsOpen ((fun v : ↥(dowkerS Q α) => ((v.1 : unitInterval) : ℝ)) ⁻¹' Set.Ioo c d) :=
        isOpen_Ioo.preimage hcont
      have hKclosed : IsClosed ((fun v : ↥(dowkerS Q α) => ((v.1 : unitInterval) : ℝ)) ⁻¹' Set.Ioo c d) := by
        rw [← hKeq]
        exact isClosed_Icc.preimage hcont
      have hpK : p ∈ (fun v : ↥(dowkerS Q α) => ((v.1 : unitInterval) : ℝ)) ⁻¹' Set.Ioo c d := by
        simp only [Set.mem_preimage, Set.mem_Ioo]
        exact ⟨hc.2, hd.1⟩
      refine ⟨(fun v : ↥(dowkerS Q α) => ((v.1 : unitInterval) : ℝ)) ⁻¹' Set.Ioo c d,
        ⟨⟨hKclosed, hKopen⟩, hpK⟩, ?_⟩
      intro v hv
      have hv' : c < ((v.1 : unitInterval) : ℝ) ∧ ((v.1 : unitInterval) : ℝ) < d := hv
      apply hball
      obtain ⟨hv1, hv2⟩ := hv'
      rw [Metric.mem_ball, Subtype.dist_eq, Subtype.dist_eq, Real.dist_eq, abs_sub_lt_iff]
      constructor <;> linarith [hc.1, hd.2]
    · obtain ⟨K, ⟨hKc, hpK⟩, hKt⟩ := hK
      exact Filter.mem_of_superset (hKc.2.mem_nhds hpK) hKt

/-- Engelking 6.2.20. For `α < ω₁`, the set `Y_α` is closed-and-open in `Y`. -/
theorem dowker_Yalpha_clopen_in_Y (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    IsClopen {y : ↥(dowkerY Q) | y.1 ∈ dowkerYalpha Q α} := by
  have _hQ := hQ
  have hset : {y : ↥(dowkerY Q) | y.1 ∈ dowkerYalpha Q α}
      = (fun y : ↥(dowkerY Q) => y.1.1) ⁻¹' {w : OrdinalW | w.1 ≤ α} := by
    ext y
    simp only [Set.mem_preimage, dowkerYalpha]
    exact ⟨fun h => h.2, fun h => ⟨y.2, h⟩⟩
  rw [hset]
  exact (dowker_Xalpha_clopen α hα).preimage (continuous_fst.comp continuous_subtype_val)

/-- Helper: `S_γ ⊆ S_α` whenever `γ ≤ α`, since removing fewer classes gives a larger set. -/
private theorem dowkerS_mono (Q : Ordinal.{0} → Set unitInterval) {γ α : Ordinal.{0}} (h : γ ≤ α) :
    dowkerS Q γ ⊆ dowkerS Q α :=
  fun _ hx δ hδ hδ1 => hx δ (h.trans hδ) hδ1

/-- Helper: the points of `Y_α` have their second coordinate in `S_α`. -/
private theorem dowkerYalpha_snd_mem (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0})
    (p : OrdinalW × unitInterval) (hp : p ∈ dowkerYalpha Q α) : p.2 ∈ dowkerS Q α := by
  obtain ⟨⟨_, hpS⟩, hle⟩ := hp
  exact dowkerS_mono Q hle hpS

/-- Helper: every open set `O` of `W` has, around each of its points `γ < ω₁`, a clopen neighbourhood
inside `O`. Proved by induction on the generation of the topology from the base of segments. -/
private theorem dowker_W_clopen_nbhd (O : Set OrdinalW) (hO : IsOpen O) :
    ∀ γ ∈ O, γ.1 < Ordinal.omega 1 → ∃ C : Set OrdinalW, IsClopen C ∧ γ ∈ C ∧ C ⊆ O := by
  have hG : TopologicalSpace.GenerateOpen ordinalWBase O := hO
  clear hO
  induction hG with
  | basic s hs =>
    intro γ hγ hγ1
    simp only [ordinalWBase, Set.mem_union, Set.mem_singleton_iff] at hs
    rcases hs with ⟨y, x, _, rfl⟩ | rfl
    · obtain ⟨hyγ, hγx⟩ := hγ
      have hyγ' : y.1 < γ.1 := hyγ
      have hγx' : γ.1 ≤ x.1 := hγx
      have hy1 : y.1 < Ordinal.omega 1 := lt_trans hyγ' hγ1
      refine ⟨{w | w.1 ≤ γ.1} ∩ {w | w.1 ≤ y.1}ᶜ,
        (dowker_Xalpha_clopen γ.1 hγ1).inter (dowker_Xalpha_clopen y.1 hy1).compl,
        ⟨(show γ.1 ≤ γ.1 from le_rfl), not_le.2 hyγ'⟩, ?_⟩
      rintro z ⟨hz1, hz2⟩
      have hyz : y.1 < z.1 := not_le.1 hz2
      have hzx : z.1 ≤ x.1 := le_trans hz1 hγx'
      exact ⟨hyz, hzx⟩
    · rw [Set.mem_singleton_iff] at hγ
      subst hγ
      refine ⟨{w | w.1 ≤ ordinalWZero.1}, dowker_Xalpha_clopen ordinalWZero.1 hγ1,
        (show ordinalWZero.1 ≤ ordinalWZero.1 from le_rfl), ?_⟩
      intro z hz
      rw [Set.mem_singleton_iff]
      exact Subtype.ext (le_antisymm hz zero_le)
  | univ =>
    intro γ _ hγ1
    exact ⟨{w | w.1 ≤ γ.1}, dowker_Xalpha_clopen γ.1 hγ1, (show γ.1 ≤ γ.1 from le_rfl),
      Set.subset_univ _⟩
  | inter s t _ _ ih1 ih2 =>
    intro γ hγ hγ1
    obtain ⟨C1, hC1, hm1, hs1⟩ := ih1 γ hγ.1 hγ1
    obtain ⟨C2, hC2, hm2, hs2⟩ := ih2 γ hγ.2 hγ1
    exact ⟨C1 ∩ C2, hC1.inter hC2, ⟨hm1, hm2⟩, Set.inter_subset_inter hs1 hs2⟩
  | sUnion S _ ih =>
    intro γ hγ hγ1
    obtain ⟨s, hsS, hγs⟩ := hγ
    obtain ⟨C, hC, hm, hsub⟩ := ih s hsS γ hγs hγ1
    exact ⟨C, hC, hm, hsub.trans (Set.subset_sUnion_of_mem hsS)⟩

/-- Helper: the ordinals `≤ α` form a countable set, for `α < ω₁`. -/
private theorem dowker_countable_Iic (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    (Set.Iic α).Countable := by
  have hlim : Order.IsSuccLimit (Ordinal.omega 1) := by
    rw [← Cardinal.ord_aleph]
    exact Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph 1)
  exact Set.Countable.mono (fun o ho => show o < Order.succ α from Order.lt_succ_of_le ho)
    (Cardinal.countable_Iio_of_lt_omega_one (hlim.succ_lt hα))

/-- Helper: `{y, x]` with `y < x` and both ends `≤ α`, together with `{0}`: a countable family of
open sets of `W`, which will serve as a base for `X_α`. -/
private def dowkerXBase (α : Ordinal.{0}) : Set (Set OrdinalW) :=
  ((fun pr : OrdinalW × OrdinalW => {z : OrdinalW | pr.1 < z ∧ z ≤ pr.2}) ''
    {pr | pr.1.1 ≤ α ∧ pr.2.1 ≤ α ∧ pr.1 < pr.2}) ∪ {{ordinalWZero}}

private theorem dowkerXBase_countable (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    (dowkerXBase α).Countable := by
  have hD : {w : OrdinalW | w.1 ≤ α}.Countable :=
    (dowker_countable_Iic α hα).preimage (f := fun w : OrdinalW => w.1)
      (fun a b h => Subtype.ext h)
  have hpairs : {pr : OrdinalW × OrdinalW | pr.1.1 ≤ α ∧ pr.2.1 ≤ α ∧ pr.1 < pr.2}.Countable := by
    refine Set.Countable.mono ?_ (hD.prod hD)
    rintro pr ⟨h1, h2, _⟩
    exact Set.mk_mem_prod h1 h2
  exact Set.Countable.union (hpairs.image _) (Set.countable_singleton _)

/-- Helper: a predicate on points of `W`, valid on every open set: each point `γ ∈ O` is either `0`
or has a segment `{y, γ]` (with `y < γ`) inside `O`. -/
private theorem dowkerW_base_aux (O : Set OrdinalW) (hO : IsOpen O) :
    ∀ γ ∈ O, γ = ordinalWZero ∨ ∃ y : OrdinalW, y < γ ∧ {z : OrdinalW | y < z ∧ z ≤ γ} ⊆ O := by
  have hG : TopologicalSpace.GenerateOpen ordinalWBase O := hO
  clear hO
  induction hG with
  | basic s hs =>
    intro γ hγ
    simp only [ordinalWBase, Set.mem_union, Set.mem_singleton_iff] at hs
    rcases hs with ⟨y, x, _, rfl⟩ | rfl
    · obtain ⟨hyγ, hγx⟩ := hγ
      refine Or.inr ⟨y, hyγ, ?_⟩
      rintro z ⟨hz1, hz2⟩
      exact ⟨hz1, le_trans hz2 hγx⟩
    · rw [Set.mem_singleton_iff] at hγ
      exact Or.inl hγ
  | univ =>
    intro γ _
    by_cases h : γ = ordinalWZero
    · exact Or.inl h
    · have hpos0 : ordinalWZero ≤ γ := (zero_le : (0 : Ordinal.{0}) ≤ γ.1)
      exact Or.inr ⟨ordinalWZero,
        lt_of_le_of_ne hpos0 (fun h' => h (Subtype.ext (congrArg Subtype.val h').symm)),
        Set.subset_univ _⟩
  | inter s t _ _ ih1 ih2 =>
    intro γ hγ
    rcases ih1 γ hγ.1 with h1 | ⟨y1, hy1, hs1⟩
    · exact Or.inl h1
    rcases ih2 γ hγ.2 with h2 | ⟨y2, hy2, hs2⟩
    · exact Or.inl h2
    refine Or.inr ⟨max y1 y2, max_lt hy1 hy2, ?_⟩
    rintro z ⟨hz1, hz2⟩
    exact ⟨hs1 ⟨lt_of_le_of_lt (le_max_left _ _) hz1, hz2⟩,
      hs2 ⟨lt_of_le_of_lt (le_max_right _ _) hz1, hz2⟩⟩
  | sUnion S _ ih =>
    intro γ hγ
    obtain ⟨s, hsS, hγs⟩ := hγ
    rcases ih s hsS γ hγs with h | ⟨y, hy, hsub⟩
    · exact Or.inl h
    · exact Or.inr ⟨y, hy, hsub.trans (Set.subset_sUnion_of_mem hsS)⟩

/-- Helper: every member of `dowkerXBase α` is open in `W`. -/
private theorem dowkerXBase_isOpen (α : Ordinal.{0}) (N : Set OrdinalW) (hN : N ∈ dowkerXBase α) :
    IsOpen N := by
  rcases hN with ⟨pr, ⟨_, _, hlt⟩, rfl⟩ | h
  · exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨pr.1, pr.2, hlt, rfl⟩)
  · rw [Set.mem_singleton_iff] at h
    rw [h]
    exact isOpen_ordinalWZero

/-- Helper: `dowkerXBase α` is a local base of `W` at every point `γ ≤ α`. -/
private theorem dowkerXBase_nbhd (α : Ordinal.{0}) (O : Set OrdinalW) (hO : IsOpen O) (γ : OrdinalW)
    (hγO : γ ∈ O) (hγα : γ.1 ≤ α) :
    ∃ N ∈ dowkerXBase α, γ ∈ N ∧ N ⊆ O := by
  rcases dowkerW_base_aux O hO γ hγO with h | ⟨y, hyγ, hsub⟩
  · refine ⟨{ordinalWZero}, Set.mem_union_right _ (Set.mem_singleton _),
      Set.mem_singleton_iff.2 h, ?_⟩
    rw [Set.singleton_subset_iff]
    rw [h] at hγO
    exact hγO
  · have hyγ' : y.1 < γ.1 := hyγ
    have hyα : y.1 ≤ α := le_trans hyγ'.le hγα
    exact ⟨{z | y < z ∧ z ≤ γ},
      Set.mem_union_left _ (Set.mem_image_of_mem _
        (show (y, γ) ∈ {pr : OrdinalW × OrdinalW | pr.1.1 ≤ α ∧ pr.2.1 ≤ α ∧ pr.1 < pr.2} from
          ⟨hyα, hγα, hyγ⟩)), ⟨hyγ, le_rfl⟩, hsub⟩

/-- Helper: the subspace `X_α` is second countable, for `α < ω₁`. -/
private theorem dowkerXsub_secondCountable (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    SecondCountableTopology {w : OrdinalW | w.1 ≤ α} := by
  have hbasis : TopologicalSpace.IsTopologicalBasis
      ((fun N : Set OrdinalW => (Subtype.val ⁻¹' N : Set {w : OrdinalW | w.1 ≤ α})) ''
        dowkerXBase α) := by
    apply TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨N, hN, rfl⟩
      exact IsOpen.preimage continuous_subtype_val (dowkerXBase_isOpen α N hN)
    · intro a V haV hV
      obtain ⟨O, hO, hOV⟩ := isOpen_induced_iff.1 hV
      have haO : a.1 ∈ O := by
        rw [← hOV] at haV
        exact haV
      obtain ⟨N, hN, haN, hNO⟩ := dowkerXBase_nbhd α O hO a.1 haO a.2
      refine ⟨Subtype.val ⁻¹' N, ⟨N, hN, rfl⟩, haN, ?_⟩
      rw [← hOV]
      exact Set.preimage_mono hNO
  exact hbasis.secondCountableTopology ((dowkerXBase_countable α hα).image _)

/-- Helper: a point of `Y_α` has first coordinate `≤ α`. -/
private theorem dowkerYalpha_fst_le (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0})
    (p : OrdinalW × unitInterval) (hp : p ∈ dowkerYalpha Q α) : p.1.1 ≤ α := by
  obtain ⟨_, hle⟩ := hp
  exact hle

/-- Engelking 6.2.20. For `α < ω₁`, the space `Y_α` is metrizable. -/
theorem dowker_Yalpha_metrizable (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    TopologicalSpace.MetrizableSpace ↥(dowkerYalpha Q α) := by
  have _hQ := hQ
  have : CompactSpace OrdinalW := isCompactSpace_ordinalW.2
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  have hXcl : IsClosed {w : OrdinalW | w.1 ≤ α} := (dowker_Xalpha_clopen α hα).1
  have : CompactSpace {w : OrdinalW | w.1 ≤ α} := isCompact_iff_compactSpace.1 hXcl.isCompact
  have : SecondCountableTopology {w : OrdinalW | w.1 ≤ α} := dowkerXsub_secondCountable α hα
  have : TopologicalSpace.MetrizableSpace ({w : OrdinalW | w.1 ≤ α} × unitInterval) := inferInstance
  let f : ↥(dowkerYalpha Q α) → ↥{w : OrdinalW | w.1 ≤ α} × unitInterval :=
    fun q => (⟨(q : OrdinalW × unitInterval).1, dowkerYalpha_fst_le Q α _ q.2⟩,
      (q : OrdinalW × unitInterval).2)
  let g : ↥{w : OrdinalW | w.1 ≤ α} × unitInterval → OrdinalW × unitInterval :=
    Prod.map Subtype.val id
  have hg : Topology.IsEmbedding g :=
    Topology.IsEmbedding.subtypeVal.prodMap Topology.IsEmbedding.id
  have hgf : g ∘ f = Subtype.val := rfl
  have hf : Topology.IsEmbedding f :=
    (Topology.IsEmbedding.of_comp_iff hg).1 (by rw [hgf]; exact Topology.IsEmbedding.subtypeVal)
  exact hf.metrizableSpace

/-- Engelking 6.2.20. For `α < ω₁`, the space `Y_α` is normal. -/
theorem dowker_Yalpha_normal (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    IsNormalSpace ↥(dowkerYalpha Q α) := by
  have := dowker_Yalpha_metrizable Q hQ α hα
  exact isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 6.2.20. For `α < ω₁`, the space `Y_α` is zero-dimensional. -/
theorem dowker_Yalpha_zeroDimensional (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    IsZeroDimensional ↥(dowkerYalpha Q α) := by
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  have hSZ := isZeroDimensional_iff.1 (dowker_S_zeroDimensional Q hQ α hα)
  obtain ⟨x0⟩ := hSZ.1
  have hS_zd : ZeroDimensionalSpace ↥(dowkerS Q α) := hSZ.2.2
  have hS_mem : ∀ q : ↥(dowkerYalpha Q α), (q : OrdinalW × unitInterval).2 ∈ dowkerS Q α :=
    fun q => dowkerYalpha_snd_mem Q α _ q.2
  have hπ1 : Continuous (fun q : ↥(dowkerYalpha Q α) => (q : OrdinalW × unitInterval).1) :=
    continuous_fst.comp continuous_subtype_val
  have hπ2 : Continuous (fun q : ↥(dowkerYalpha Q α) =>
      (⟨(q : OrdinalW × unitInterval).2, hS_mem q⟩ : ↥(dowkerS Q α))) :=
    Continuous.subtype_mk (continuous_snd.comp continuous_subtype_val) hS_mem
  refine isZeroDimensional_iff.2 ⟨?_, inferInstance, ?_⟩
  · refine ⟨⟨((⟨α, Set.mem_Iic.2 hα.le⟩ : OrdinalW), x0.1), ?_⟩⟩
    exact ⟨⟨hα, x0.2⟩, le_rfl⟩
  · refine zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.2 fun p =>
      Filter.hasBasis_iff.2 fun t => ⟨fun ht => ?_, fun hK => ?_⟩
    · obtain ⟨U, hUt, hUo, hpU⟩ := mem_nhds_iff.1 ht
      obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.1 hUo
      have hpO : p.1 ∈ O := by
        rw [← hOU] at hpU
        exact hpU
      obtain ⟨u, v, hu, hv, hpu, hpv, huv⟩ := isOpen_prod_iff.1 hO p.1.1 p.1.2 hpO
      obtain ⟨⟨hγ1, hpS⟩, hγα⟩ := p.2
      have hpS' : p.1.2 ∈ dowkerS Q α := dowkerS_mono Q hγα hpS
      obtain ⟨C, hCc, hCm, hCu⟩ := dowker_W_clopen_nbhd u hu p.1.1 hpu hγ1
      have hVo : IsOpen (Subtype.val ⁻¹' v : Set ↥(dowkerS Q α)) :=
        IsOpen.preimage continuous_subtype_val hv
      have hs0V : (⟨p.1.2, hpS'⟩ : ↥(dowkerS Q α)) ∈ (Subtype.val ⁻¹' v : Set ↥(dowkerS Q α)) := hpv
      obtain ⟨K, ⟨hKc, hsK⟩, hKV⟩ := (Filter.HasBasis.mem_iff
        (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.1 hS_zd ⟨p.1.2, hpS'⟩)).1
          (hVo.mem_nhds hs0V)
      let Kf : Set ↥(dowkerYalpha Q α) :=
        ((fun q : ↥(dowkerYalpha Q α) => (q : OrdinalW × unitInterval).1) ⁻¹' C) ∩
        ((fun q : ↥(dowkerYalpha Q α) =>
          (⟨(q : OrdinalW × unitInterval).2, hS_mem q⟩ : ↥(dowkerS Q α))) ⁻¹' K)
      have hKfc : IsClopen Kf := (hCc.preimage hπ1).inter (hKc.preimage hπ2)
      have hpKf : p ∈ Kf := ⟨hCm, hsK⟩
      have hKfU : Kf ⊆ U := by
        rintro q ⟨hqC, hqK⟩
        have hqv : (q : OrdinalW × unitInterval).2 ∈ v := hKV hqK
        have hqu : (q : OrdinalW × unitInterval).1 ∈ u := hCu hqC
        have hqO : (q : OrdinalW × unitInterval) ∈ O := huv ⟨hqu, hqv⟩
        rw [← hOU]
        exact hqO
      exact ⟨Kf, ⟨hKfc, hpKf⟩, fun q hq => hUt (hKfU hq)⟩
    · obtain ⟨K', ⟨hKc', hpK'⟩, hKt'⟩ := hK
      exact Filter.mem_of_superset (hKc'.2.mem_nhds hpK') hKt'

/-- Engelking 6.2.20. The space `Y` of Dowker's example is zero-dimensional. -/
theorem dowker_Y_zeroDimensional (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    IsZeroDimensional ↥(dowkerY Q) := by
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  have hS0 := isZeroDimensional_iff.1 (dowker_S_zeroDimensional Q hQ 0 (Ordinal.omega_pos 1))
  obtain ⟨x0⟩ := hS0.1
  refine isZeroDimensional_iff.2 ⟨⟨(ordinalWZero, x0.1), ⟨Ordinal.omega_pos 1, x0.2⟩⟩, inferInstance, ?_⟩
  have hπ1 : Continuous (fun q : ↥(dowkerY Q) => (q : OrdinalW × unitInterval).1) :=
    continuous_fst.comp continuous_subtype_val
  have hπ2 : Continuous (fun q : ↥(dowkerY Q) => (q : OrdinalW × unitInterval).2) :=
    continuous_snd.comp continuous_subtype_val
  refine zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.2 fun p =>
    Filter.hasBasis_iff.2 fun t => ⟨fun ht => ?_, fun hK => ?_⟩
  · obtain ⟨U, hUt, hUo, hpU⟩ := mem_nhds_iff.1 ht
    obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.1 hUo
    have hpO : p.1 ∈ O := by
      rw [← hOU] at hpU
      exact hpU
    obtain ⟨u, v, hu, hv, hpu, hpv, huv⟩ := isOpen_prod_iff.1 hO p.1.1 p.1.2 hpO
    obtain ⟨hγ1, hpS⟩ := p.2
    -- a clopen neighbourhood of `γ` in `W`, inside `u` and inside `X_γ`
    obtain ⟨C0, hC0c, hC0m, hC0u⟩ := dowker_W_clopen_nbhd u hu p.1.1 hpu hγ1
    set C : Set OrdinalW := C0 ∩ {w | w.1 ≤ p.1.1.1} with hCdef
    have hCc : IsClopen C := hC0c.inter (dowker_Xalpha_clopen p.1.1.1 hγ1)
    have hCm : p.1.1 ∈ C := ⟨hC0m, (show p.1.1.1 ≤ p.1.1.1 from le_rfl)⟩
    have hCu : C ⊆ u := fun w hw => hC0u hw.1
    have hCle : ∀ w ∈ C, w.1 ≤ p.1.1.1 := fun w hw => hw.2
    -- a clopen neighbourhood of `x` in `S_γ`
    have hSZ := isZeroDimensional_iff.1 (dowker_S_zeroDimensional Q hQ p.1.1.1 hγ1)
    have hVo : IsOpen (Subtype.val ⁻¹' v : Set ↥(dowkerS Q p.1.1.1)) :=
      IsOpen.preimage continuous_subtype_val hv
    have hs0V : (⟨p.1.2, hpS⟩ : ↥(dowkerS Q p.1.1.1)) ∈
        (Subtype.val ⁻¹' v : Set ↥(dowkerS Q p.1.1.1)) := hpv
    obtain ⟨K, ⟨hKc, hsK⟩, hKV⟩ := (Filter.HasBasis.mem_iff
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.1 hSZ.2.2 ⟨p.1.2, hpS⟩)).1
        (hVo.mem_nhds hs0V)
    -- `K` is clopen in `S_γ`, so it is the trace of an open set `G` and of a closed set `F` of `I`
    obtain ⟨G, hGo, hGeq⟩ := isOpen_induced_iff.1 hKc.isOpen
    obtain ⟨F, hFc, hFeq⟩ := isClosed_induced_iff.1 hKc.isClosed
    have hGF : ∀ s : unitInterval, ∀ hs : s ∈ dowkerS Q p.1.1.1, s ∈ G ↔ s ∈ F := by
      intro s hs
      have h1 : (⟨s, hs⟩ : ↥(dowkerS Q p.1.1.1)) ∈ (Subtype.val ⁻¹' G : Set ↥(dowkerS Q p.1.1.1)) ↔
          (⟨s, hs⟩ : ↥(dowkerS Q p.1.1.1)) ∈ (Subtype.val ⁻¹' F : Set ↥(dowkerS Q p.1.1.1)) := by
        rw [hGeq, hFeq]
      exact h1
    -- points of `Y` whose first coordinate lies in `C` have second coordinate in `S_γ`
    have hsndS : ∀ q : ↥(dowkerY Q), q.1.1 ∈ C → q.1.2 ∈ dowkerS Q p.1.1.1 := by
      intro q hq
      have hqY : q.1 ∈ dowkerY Q := q.2
      exact dowkerS_mono Q (hCle _ hq) hqY.2
    let Kc : Set ↥(dowkerY Q) := (fun q : ↥(dowkerY Q) => (q : OrdinalW × unitInterval).1) ⁻¹' C
    let KF : Set ↥(dowkerY Q) := (fun q : ↥(dowkerY Q) => (q : OrdinalW × unitInterval).2) ⁻¹' F
    let KG : Set ↥(dowkerY Q) := (fun q : ↥(dowkerY Q) => (q : OrdinalW × unitInterval).2) ⁻¹' G
    have hKeq : Kc ∩ KF = Kc ∩ KG := by
      ext q
      constructor
      · rintro ⟨hqc, hqf⟩
        exact ⟨hqc, (hGF _ (hsndS q hqc)).2 hqf⟩
      · rintro ⟨hqc, hqg⟩
        exact ⟨hqc, (hGF _ (hsndS q hqc)).1 hqg⟩
    have hKc_clopen : IsClopen Kc := hCc.preimage hπ1
    have hKY : IsClopen (Kc ∩ KF) :=
      ⟨hKc_clopen.1.inter (hFc.preimage hπ2), by
        rw [hKeq]
        exact hKc_clopen.2.inter (hGo.preimage hπ2)⟩
    have hpF : p.1.2 ∈ F := by
      have h1 : (⟨p.1.2, hpS⟩ : ↥(dowkerS Q p.1.1.1)) ∈ (Subtype.val ⁻¹' F : Set ↥(dowkerS Q p.1.1.1)) := by
        rw [hFeq]
        exact hsK
      exact h1
    have hKU : Kc ∩ KF ⊆ U := by
      rintro q ⟨hqc, hqf⟩
      have hqu : (q : OrdinalW × unitInterval).1 ∈ u := hCu hqc
      have hqg : (q : OrdinalW × unitInterval).2 ∈ G := (hGF _ (hsndS q hqc)).2 hqf
      have hqK : (⟨(q : OrdinalW × unitInterval).2, hsndS q hqc⟩ : ↥(dowkerS Q p.1.1.1)) ∈ K := by
        rw [← hGeq]
        exact hqg
      have hqv : (q : OrdinalW × unitInterval).2 ∈ v := hKV hqK
      have hqO : (q : OrdinalW × unitInterval) ∈ O := huv ⟨hqu, hqv⟩
      rw [← hOU]
      exact hqO
    exact ⟨Kc ∩ KF, ⟨hKY, ⟨hCm, hpF⟩⟩, fun q hq => hUt (hKU hq)⟩
  · obtain ⟨K', ⟨hKc', hpK'⟩, hKt'⟩ := hK
    exact Filter.mem_of_superset (hKc'.2.mem_nhds hpK') hKt'

/-! ### Auxiliary results for the normality and the dimension facts about `Y` -/

/-- `ω₁` is a successor limit ordinal. -/
private theorem dowker_omega1_isSuccLimit : Order.IsSuccLimit (Ordinal.omega 1) := by
  rw [← Cardinal.ord_aleph]
  exact Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph 1)

/-- For `β < ω₁`, the set of points of `W` lying above `β` is clopen. -/
private theorem dowker_gt_clopen (β : Ordinal.{0}) (hβ : β < Ordinal.omega 1) :
    IsClopen {w : OrdinalW | β < w.1} := by
  have h := (dowker_Xalpha_clopen β hβ).compl
  convert h using 1
  ext w
  simp only [Set.mem_ofPred_eq, Set.mem_compl_iff, not_le]

/-- Every `S_γ` is dense: it contains the dense class `Q` of rational points. -/
private theorem dowkerS_dense (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (γ : Ordinal.{0}) : Dense (dowkerS Q γ) := by
  refine (dowker_class_dense 0).mono ?_
  intro w hw
  show ∀ δ : Ordinal.{0}, γ ≤ δ → δ < Ordinal.omega 1 → w ∉ Q δ
  intro δ _ hδ hwQ
  obtain ⟨x, hx⟩ := hQ.1 δ hδ
  rw [hx] at hwQ
  apply hQ.2.2 δ hδ
  rw [hx, dowker_rat_eq_class_zero]
  exact (dowkerClass_eq (show dowkerRel x w from hwQ)).trans
    (dowkerClass_eq (show dowkerRel 0 w from hw)).symm

/-- Points of a set `S` close to a point `p` lying over `ω₁`: above any `β < ω₁`, and within `ε` in `I`. -/
private theorem dowker_approx (S : Set (OrdinalW × unitInterval)) (p : OrdinalW × unitInterval)
    (hpS : p ∈ closure S) (hp1 : ∀ β : Ordinal.{0}, β < Ordinal.omega 1 → β < p.1.1)
    (β : Ordinal.{0}) (hβ : β < Ordinal.omega 1) (ε : ℝ) (hε : 0 < ε) :
    ∃ a ∈ S, β < a.1.1 ∧ dist a.2 p.2 < ε := by
  have hO : IsOpen ({w : OrdinalW | β < w.1} ×ˢ Metric.ball p.2 ε) :=
    (dowker_gt_clopen β hβ).isOpen.prod Metric.isOpen_ball
  have hpO : p ∈ ({w : OrdinalW | β < w.1} ×ˢ Metric.ball p.2 ε) :=
    ⟨hp1 β hβ, Metric.mem_ball_self hε⟩
  obtain ⟨a, ⟨ha1, ha2⟩, haS⟩ := mem_closure_iff.1 hpS _ hO hpO
  exact ⟨a, haS, ha1, Metric.mem_ball.1 ha2⟩

open Classical in
/-- Choice of an approximating point (or `p` itself if none exists). -/
private noncomputable def dowkerPick (S : Set (OrdinalW × unitInterval)) (p : OrdinalW × unitInterval)
    (β : Ordinal.{0}) (n : ℕ) : OrdinalW × unitInterval :=
  if h : ∃ a ∈ S, β < a.1.1 ∧ dist a.2 p.2 < 1 / ((n : ℝ) + 1) then Classical.choose h else p

private theorem dowkerPick_spec (S : Set (OrdinalW × unitInterval)) (p : OrdinalW × unitInterval)
    (hpS : p ∈ closure S) (hp1 : ∀ β : Ordinal.{0}, β < Ordinal.omega 1 → β < p.1.1)
    (β : Ordinal.{0}) (hβ : β < Ordinal.omega 1) (n : ℕ) :
    dowkerPick S p β n ∈ S ∧ β < (dowkerPick S p β n).1.1 ∧
      dist (dowkerPick S p β n).2 p.2 < 1 / ((n : ℝ) + 1) := by
  have h : ∃ a ∈ S, β < a.1.1 ∧ dist a.2 p.2 < 1 / ((n : ℝ) + 1) :=
    dowker_approx S p hpS hp1 β hβ _ (by positivity)
  unfold dowkerPick
  simp only [h, ↓reduceDIte]
  exact Classical.choose_spec h

/-- The set used at index `j`: `A` for even `j`, `B` for odd `j`. -/
private def dowkerSel (A B : Set (OrdinalW × unitInterval)) (j : ℕ) : Set (OrdinalW × unitInterval) :=
  if j % 2 = 0 then A else B

/-- A sequence alternately approximating `p` from `A` and from `B`, with first coordinates increasing. -/
private noncomputable def dowkerSeq (A B : Set (OrdinalW × unitInterval)) (p : OrdinalW × unitInterval)
    (α : Ordinal.{0}) : ℕ → OrdinalW × unitInterval
  | 0 => dowkerPick (dowkerSel A B 0) p α 0
  | k + 1 => dowkerPick (dowkerSel A B (k + 1)) p (dowkerSeq A B p α k).1.1 (k + 1)

private theorem dowkerSeq_spec (Q : Ordinal.{0} → Set unitInterval)
    (A B : Set (OrdinalW × unitInterval)) (p : OrdinalW × unitInterval)
    (hA : p ∈ closure A) (hB : p ∈ closure B)
    (hp1 : ∀ β : Ordinal.{0}, β < Ordinal.omega 1 → β < p.1.1)
    (hAY : A ⊆ dowkerY Q) (hBY : B ⊆ dowkerY Q) (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    ∀ k : ℕ, (dowkerSeq A B p α k).1.1 < Ordinal.omega 1 ∧
      dowkerSeq A B p α k ∈ dowkerSel A B k ∧
      dist (dowkerSeq A B p α k).2 p.2 < 1 / ((k : ℝ) + 1) := by
  have hcl : ∀ j, p ∈ closure (dowkerSel A B j) := by
    intro j
    unfold dowkerSel
    split_ifs
    · exact hA
    · exact hB
  have hsY : ∀ j, dowkerSel A B j ⊆ dowkerY Q := by
    intro j
    unfold dowkerSel
    split_ifs
    · exact hAY
    · exact hBY
  intro k
  induction k with
  | zero =>
    have h := dowkerPick_spec (dowkerSel A B 0) p (hcl 0) hp1 α hα 0
    exact ⟨(hsY 0 h.1).1, h.1, h.2.2⟩
  | succ k ih =>
    have h := dowkerPick_spec (dowkerSel A B (k + 1)) p (hcl (k + 1)) hp1 _ ih.1 (k + 1)
    exact ⟨(hsY (k + 1) h.1).1, h.1, h.2.2⟩

/-- A point `x` lies in at most one tail: there is `α < ω₁` with `x ∈ S_α`. -/
private theorem dowker_alpha_exists (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (x : unitInterval) : ∃ α : Ordinal.{0}, α < Ordinal.omega 1 ∧ x ∈ dowkerS Q α := by
  by_cases h : ∃ δ : Ordinal.{0}, δ < Ordinal.omega 1 ∧ x ∈ Q δ
  · obtain ⟨δ0, hδ0, hxδ0⟩ := h
    have hcls : ∀ δ : Ordinal.{0}, δ < Ordinal.omega 1 → x ∈ Q δ → Q δ = dowkerClass x := by
      intro δ hδ hx
      obtain ⟨a, ha⟩ := hQ.1 δ hδ
      rw [ha] at hx ⊢
      exact dowkerClass_eq (show dowkerRel a x from hx)
    refine ⟨Order.succ δ0, dowker_omega1_isSuccLimit.succ_lt hδ0, ?_⟩
    intro γ hγ hγω hxγ
    have h1 := (hcls γ hγω hxγ).trans (hcls δ0 hδ0 hxδ0).symm
    have h2 := hQ.2.1 γ hγω δ0 hδ0 h1
    rw [h2] at hγ
    exact absurd hγ (not_le.2 (Order.lt_succ δ0))
  · refine ⟨0, Ordinal.omega_pos 1, ?_⟩
    intro γ _ hγω hxγ
    exact h ⟨γ, hγω, hxγ⟩

/-- A sequence in `W` with monotone first coordinates and supremum `g` converges to `g`. -/
private theorem dowkerW_tendsto (t : ℕ → OrdinalW) (g : OrdinalW) (hg : g.1 ≠ 0)
    (hmono : Monotone fun k => (t k).1) (hle : ∀ k, (t k).1 ≤ g.1)
    (hcof : ∀ y : Ordinal.{0}, y < g.1 → ∃ k, y < (t k).1) :
    Filter.Tendsto t Filter.atTop (nhds g) := by
  rw [tendsto_nhds]
  intro U hU hgU
  rcases dowkerW_base_aux U hU g hgU with h | ⟨y, hyg, hsub⟩
  · exact absurd (congrArg Subtype.val h) hg
  · obtain ⟨k, hk⟩ := hcof y.1 hyg
    refine Filter.eventually_atTop.2 ⟨k, fun m hm => ?_⟩
    apply hsub
    exact ⟨lt_of_lt_of_le hk (hmono hm), hle m⟩

/-- The key closure lemma: for disjoint sets `F ∩ Y`, `G ∩ Y` (with `F`, `G` closed in `W × I`),
no point of `Y*` lies in both closures. -/
private theorem dowker_K (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (F G : Set (OrdinalW × unitInterval)) (hF : IsClosed F) (hG : IsClosed G)
    (hFG : ∀ q ∈ dowkerY Q, q ∈ F → q ∈ G → False)
    (p : OrdinalW × unitInterval) (hp : p ∈ dowkerYstar Q)
    (hpF : p ∈ closure (F ∩ dowkerY Q)) (hpG : p ∈ closure (G ∩ dowkerY Q)) : False := by
  by_cases hpY : p ∈ dowkerY Q
  · exact hFG p hpY (closure_minimal Set.inter_subset_left hF hpF)
      (closure_minimal Set.inter_subset_left hG hpG)
  have hp' : p.1.1 = Ordinal.omega 1 ∨ p ∈ dowkerY Q := hp
  have hp1' : p.1.1 = Ordinal.omega 1 := hp'.resolve_right hpY
  have hp1 : ∀ β : Ordinal.{0}, β < Ordinal.omega 1 → β < p.1.1 := fun β hβ => by
    rw [hp1']
    exact hβ
  obtain ⟨α, hαω, hαS⟩ := dowker_alpha_exists Q hQ p.2
  have hAY : F ∩ dowkerY Q ⊆ dowkerY Q := Set.inter_subset_right
  have hBY : G ∩ dowkerY Q ⊆ dowkerY Q := Set.inter_subset_right
  have hcl : ∀ j, p ∈ closure (dowkerSel (F ∩ dowkerY Q) (G ∩ dowkerY Q) j) := by
    intro j
    unfold dowkerSel
    split_ifs
    · exact hpF
    · exact hpG
  have hspec := dowkerSeq_spec Q (F ∩ dowkerY Q) (G ∩ dowkerY Q) p hpF hpG hp1 hAY hBY α hαω
  set q := dowkerSeq (F ∩ dowkerY Q) (G ∩ dowkerY Q) p α with hqdef
  have hinc : ∀ k, (q k).1.1 < (q (k + 1)).1.1 := fun k =>
    (dowkerPick_spec _ p (hcl (k + 1)) hp1 _ (hspec k).1 (k + 1)).2.1
  have hstart : α < (q 0).1.1 :=
    (dowkerPick_spec _ p (hcl 0) hp1 α hαω 0).2.1
  have hbdd : BddAbove (Set.range fun k => (q k).1.1) := Ordinal.bddAbove_of_small
  set g0 := ⨆ k, (q k).1.1 with hg0def
  have hg0lt : g0 < Ordinal.omega 1 := Ordinal.iSup_lt_omega_one fun k => (hspec k).1
  have hle : ∀ k, (q k).1.1 ≤ g0 := fun k => le_ciSup hbdd k
  have hcof : ∀ y : Ordinal.{0}, y < g0 → ∃ k, y < (q k).1.1 := fun y hy =>
    (lt_ciSup_iff hbdd).1 hy
  have hαg0 : α ≤ g0 := le_trans hstart.le (hle 0)
  have hα0 : (0 : Ordinal.{0}) ≤ α := zero_le
  have hg0pos : g0 ≠ 0 := (lt_of_le_of_lt hα0 (lt_of_lt_of_le hstart (hle 0))).ne'
  set g : OrdinalW := ⟨g0, Set.mem_Iic.2 hg0lt.le⟩ with hgdef
  have hT : Filter.Tendsto (fun k => (q k).1) Filter.atTop (nhds g) :=
    dowkerW_tendsto (fun k => (q k).1) g hg0pos (monotone_nat_of_le_succ fun k => (hinc k).le)
      hle hcof
  have hI : Filter.Tendsto (fun k => (q k).2) Filter.atTop (nhds p.2) :=
    tendsto_iff_dist_tendsto_zero.2 (squeeze_zero (fun k => dist_nonneg)
      (fun k => (hspec k).2.2.le) tendsto_one_div_add_atTop_nhds_zero_nat)
  have hlim : Filter.Tendsto q Filter.atTop (nhds (g, p.2)) := hT.prodMk_nhds hI
  have h2e : Filter.Tendsto (fun n : ℕ => 2 * n) Filter.atTop Filter.atTop :=
    Filter.tendsto_atTop_atTop.2 fun b => ⟨b, fun n hn => by omega⟩
  have h2o : Filter.Tendsto (fun n : ℕ => 2 * n + 1) Filter.atTop Filter.atTop :=
    Filter.tendsto_atTop_atTop.2 fun b => ⟨b, fun n hn => by omega⟩
  have hev : Filter.Tendsto (fun n : ℕ => q (2 * n)) Filter.atTop (nhds (g, p.2)) :=
    hlim.comp h2e
  have hod : Filter.Tendsto (fun n : ℕ => q (2 * n + 1)) Filter.atTop (nhds (g, p.2)) :=
    hlim.comp h2o
  have hevF : ∀ n, q (2 * n) ∈ F := fun n => by
    have h := (hspec (2 * n)).2.1
    have hpar : dowkerSel (F ∩ dowkerY Q) (G ∩ dowkerY Q) (2 * n) = F ∩ dowkerY Q := by
      simp [dowkerSel, show (2 * n) % 2 = 0 by omega]
    rw [hpar] at h
    exact h.1
  have hodG : ∀ n, q (2 * n + 1) ∈ G := fun n => by
    have h := (hspec (2 * n + 1)).2.1
    have hpar : dowkerSel (F ∩ dowkerY Q) (G ∩ dowkerY Q) (2 * n + 1) = G ∩ dowkerY Q := by
      simp [dowkerSel]
    rw [hpar] at h
    exact h.1
  have hFlim : (g, p.2) ∈ F := hF.mem_of_tendsto hev (Filter.Eventually.of_forall fun n => hevF n)
  have hGlim : (g, p.2) ∈ G := hG.mem_of_tendsto hod (Filter.Eventually.of_forall fun n => hodG n)
  have hYlim : (g, p.2) ∈ dowkerY Q := ⟨hg0lt, dowkerS_mono Q hαg0 hαS⟩
  exact hFG (g, p.2) hYlim hFlim hGlim

/-- The point `ω₁` of `W`, as an element of `W`. -/
private noncomputable def dowkerTop : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

/-- Compactness step: if a closed set `F` meets the level `ω₁` only inside an open `U`, then points of
`F` with first coordinate far enough below `ω₁` also lie in `U`. -/
private theorem dowker_claimD (Q : Ordinal.{0} → Set unitInterval)
    (F U : Set (OrdinalW × unitInterval)) (hF : IsClosed F) (hU : IsOpen U)
    (hFU : ∀ q : OrdinalW × unitInterval, q ∈ F → q.1 = dowkerTop → q ∈ U) :
    ∃ α : Ordinal.{0}, α < Ordinal.omega 1 ∧
      ∀ q ∈ dowkerYstar Q, q ∈ F → α < q.1.1 → q ∈ U := by
  by_contra hcon
  have hcon' : ∀ α : Ordinal.{0}, α < Ordinal.omega 1 →
      ∃ q, q ∈ dowkerYstar Q ∧ q ∈ F ∧ α < q.1.1 ∧ q ∉ U := by
    intro α hα
    by_contra h
    exact hcon ⟨α, hα, fun q hqYs hqF hqα => by_contra fun hqU => h ⟨q, hqYs, hqF, hqα, hqU⟩⟩
  have : CompactSpace OrdinalW := isCompactSpace_ordinalW.2
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  let E : Ordinal.{0} → Set (OrdinalW × unitInterval) :=
    fun α => {q | q ∈ F ∧ q ∈ dowkerYstar Q ∧ α < q.1.1 ∧ q ∉ U}
  have hE : ∀ (α : Ordinal.{0}) (q : OrdinalW × unitInterval),
      q ∈ E α ↔ (q ∈ F ∧ q ∈ dowkerYstar Q ∧ α < q.1.1 ∧ q ∉ U) := fun _ _ => Iff.rfl
  have hEmono : ∀ α β : Ordinal.{0}, α ≤ β → E β ⊆ E α := fun α β hαβ q hq =>
    (hE α q).2 ⟨((hE β q).1 hq).1, ((hE β q).1 hq).2.1,
      lt_of_le_of_lt hαβ ((hE β q).1 hq).2.2.1, ((hE β q).1 hq).2.2.2⟩
  have : Nonempty (Set.Iio (Ordinal.omega 1)) := ⟨⟨0, Set.mem_Iio.2 (Ordinal.omega_pos 1)⟩⟩
  have hne : ∀ α : Set.Iio (Ordinal.omega 1), (closure (E α.1)).Nonempty := by
    intro α
    obtain ⟨q, hqYs, hqF, hqα, hqU⟩ := hcon' α.1 (Set.mem_Iio.1 α.2)
    exact ⟨q, subset_closure ((hE _ q).2 ⟨hqF, hqYs, hqα, hqU⟩)⟩
  have hdir : Directed (· ⊇ ·) (fun α : Set.Iio (Ordinal.omega 1) => closure (E α.1)) := by
    intro a b
    exact ⟨⟨max a.1 b.1, Set.mem_Iio.2 (max_lt (Set.mem_Iio.1 a.2) (Set.mem_Iio.1 b.2))⟩,
      closure_mono (hEmono _ _ (le_max_left _ _)),
      closure_mono (hEmono _ _ (le_max_right _ _))⟩
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun α : Set.Iio (Ordinal.omega 1) => closure (E α.1)) hdir hne
    (fun _ => isClosed_closure.isCompact) (fun _ => isClosed_closure)
  have hpα : ∀ α : Ordinal.{0}, α < Ordinal.omega 1 → p ∈ closure (E α) := fun α hα =>
    Set.mem_iInter.1 hp ⟨α, hα⟩
  have hgt : ∀ α : Ordinal.{0}, α < Ordinal.omega 1 → α < p.1.1 := by
    intro α hα
    have hcl : IsClosed {q : OrdinalW × unitInterval | α < q.1.1} :=
      (dowker_gt_clopen α hα).isClosed.preimage continuous_fst
    have hsub : closure (E α) ⊆ {q | α < q.1.1} :=
      closure_minimal (fun q hq => ((hE α q).1 hq).2.2.1) hcl
    exact hsub (hpα α hα)
  have hp1 : p.1.1 = Ordinal.omega 1 := by
    by_contra hne'
    have hle : p.1.1 ≤ Ordinal.omega 1 := Set.mem_Iic.1 p.1.2
    exact lt_irrefl _ (hgt p.1.1 (lt_of_le_of_ne hle hne'))
  have hpYs : p ∈ dowkerYstar Q := Or.inl hp1
  have hpF : p ∈ F :=
    closure_minimal (fun q hq => ((hE 0 q).1 hq).1) hF (hpα 0 (Ordinal.omega_pos 1))
  have hpt : p.1 = dowkerTop := Subtype.ext hp1
  have hpU : p ∈ U := hFU p hpF hpt
  obtain ⟨q, hqU', hqE⟩ := mem_closure_iff.1 (hpα 0 (Ordinal.omega_pos 1)) U hU hpU
  exact ((hE 0 q).1 hqE).2.2.2 hqU'

/-- Core of the normality of `Y*`: two closed subsets of `W × I` disjoint on `Y*` can be separated
by open sets of `W × I` which are disjoint on `Y*`. -/
private theorem dowker_Ystar_core (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (F G : Set (OrdinalW × unitInterval)) (hF : IsClosed F) (hG : IsClosed G)
    (hFG : ∀ q ∈ dowkerYstar Q, q ∈ F → q ∈ G → False) :
    ∃ W1 W2 : Set (OrdinalW × unitInterval), IsOpen W1 ∧ IsOpen W2 ∧
      (∀ q ∈ dowkerYstar Q, q ∈ F → q ∈ W1) ∧ (∀ q ∈ dowkerYstar Q, q ∈ G → q ∈ W2) ∧
      (∀ q ∈ dowkerYstar Q, q ∈ W1 → q ∈ W2 → False) := by
  have : CompactSpace OrdinalW := isCompactSpace_ordinalW.2
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  have hlev : IsClosed {p : OrdinalW × unitInterval | p.1 = dowkerTop} :=
    isClosed_singleton.preimage continuous_fst
  have hdisjlev : Disjoint (F ∩ {p : OrdinalW × unitInterval | p.1 = dowkerTop})
      (G ∩ {p : OrdinalW × unitInterval | p.1 = dowkerTop}) := by
    rw [Set.disjoint_left]
    rintro q ⟨hqF, hqt⟩ ⟨hqG, _⟩
    exact hFG q (Or.inl (congrArg Subtype.val hqt)) hqF hqG
  obtain ⟨U0, V0, hU0, hV0, hFl, hGl, hUV⟩ :=
    normal_separation (hF.inter hlev) (hG.inter hlev) hdisjlev
  have hFU : ∀ q : OrdinalW × unitInterval, q ∈ F → q.1 = dowkerTop → q ∈ U0 :=
    fun q h1 h2 => hFl ⟨h1, h2⟩
  have hGV : ∀ q : OrdinalW × unitInterval, q ∈ G → q.1 = dowkerTop → q ∈ V0 :=
    fun q h1 h2 => hGl ⟨h1, h2⟩
  obtain ⟨αF, hαF, hαF'⟩ := dowker_claimD Q F U0 hF hU0 hFU
  obtain ⟨αG, hαG, hαG'⟩ := dowker_claimD Q G V0 hG hV0 hGV
  set α := max αF αG with hαdef
  have hα : α < Ordinal.omega 1 := max_lt hαF hαG
  have hFα : ∀ q ∈ dowkerYstar Q, q ∈ F → α < q.1.1 → q ∈ U0 := fun q hq hqF hqα =>
    hαF' q hq hqF (lt_of_le_of_lt (le_max_left _ _) hqα)
  have hGα : ∀ q ∈ dowkerYstar Q, q ∈ G → α < q.1.1 → q ∈ V0 := fun q hq hqG hqα =>
    hαG' q hq hqG (lt_of_le_of_lt (le_max_right _ _) hqα)
  have hXsO : IsOpen {q : OrdinalW × unitInterval | q.1.1 ≤ α} :=
    (dowker_Xalpha_clopen α hα).isOpen.preimage continuous_fst
  have hgtO : IsOpen {q : OrdinalW × unitInterval | α < q.1.1} :=
    (dowker_gt_clopen α hα).isOpen.preimage continuous_fst
  have hYα_sub : ∀ q ∈ dowkerYstar Q, q.1.1 ≤ α → q ∈ dowkerYalpha Q α := by
    intro q hq hqα
    rcases (show q.1.1 = Ordinal.omega 1 ∨ q ∈ dowkerY Q from hq) with h | h
    · exact absurd (h ▸ hqα) (not_le.2 hα)
    · exact ⟨h, hqα⟩
  have hYα_Ys : dowkerYalpha Q α ⊆ dowkerYstar Q := fun q hq => Or.inr hq.1
  have hcl1 : IsClosed (Subtype.val ⁻¹' F : Set ↥(dowkerYalpha Q α)) :=
    hF.preimage continuous_subtype_val
  have hcl2 : IsClosed (Subtype.val ⁻¹' G : Set ↥(dowkerYalpha Q α)) :=
    hG.preimage continuous_subtype_val
  have hdisjY : Disjoint (Subtype.val ⁻¹' F : Set ↥(dowkerYalpha Q α))
      (Subtype.val ⁻¹' G) := by
    rw [Set.disjoint_left]
    intro y hyF hyG
    exact hFG y.1 (hYα_Ys y.2) hyF hyG
  have : NormalSpace ↥(dowkerYalpha Q α) :=
    (isNormalSpace_iff.1 (dowker_Yalpha_normal Q hQ α hα)).2
  obtain ⟨O1, O2, hO1, hO2, hF1O, hG2O, hO12⟩ := normal_separation hcl1 hcl2 hdisjY
  obtain ⟨G1, hG1, hG1eq⟩ := isOpen_induced_iff.1 hO1
  obtain ⟨G2, hG2, hG2eq⟩ := isOpen_induced_iff.1 hO2
  have hF1 : ∀ q ∈ dowkerYalpha Q α, q ∈ F → q ∈ G1 := fun q hqY hqF => by
    have h := hF1O (show (⟨q, hqY⟩ : ↥(dowkerYalpha Q α)) ∈ Subtype.val ⁻¹' F from hqF)
    rw [← hG1eq] at h
    exact h
  have hG2' : ∀ q ∈ dowkerYalpha Q α, q ∈ G → q ∈ G2 := fun q hqY hqG => by
    have h := hG2O (show (⟨q, hqY⟩ : ↥(dowkerYalpha Q α)) ∈ Subtype.val ⁻¹' G from hqG)
    rw [← hG2eq] at h
    exact h
  have hdisjG : ∀ q ∈ dowkerYalpha Q α, q ∈ G1 → q ∈ G2 → False := by
    intro q hqY h1 h2
    have h1' : (⟨q, hqY⟩ : ↥(dowkerYalpha Q α)) ∈ O1 := by
      rw [← hG1eq]
      exact h1
    have h2' : (⟨q, hqY⟩ : ↥(dowkerYalpha Q α)) ∈ O2 := by
      rw [← hG2eq]
      exact h2
    exact Set.disjoint_left.1 hO12 h1' h2'
  refine ⟨(G1 ∩ {q : OrdinalW × unitInterval | q.1.1 ≤ α}) ∪
      (U0 ∩ {q : OrdinalW × unitInterval | α < q.1.1}),
    (G2 ∩ {q : OrdinalW × unitInterval | q.1.1 ≤ α}) ∪
      (V0 ∩ {q : OrdinalW × unitInterval | α < q.1.1}),
    (hG1.inter hXsO).union (hU0.inter hgtO), (hG2.inter hXsO).union (hV0.inter hgtO), ?_, ?_, ?_⟩
  · intro q hq hqF
    by_cases hqα : q.1.1 ≤ α
    · exact Or.inl ⟨hF1 q (hYα_sub q hq hqα) hqF, hqα⟩
    · exact Or.inr ⟨hFα q hq hqF (not_le.1 hqα), not_le.1 hqα⟩
  · intro q hq hqG
    by_cases hqα : q.1.1 ≤ α
    · exact Or.inl ⟨hG2' q (hYα_sub q hq hqα) hqG, hqα⟩
    · exact Or.inr ⟨hGα q hq hqG (not_le.1 hqα), not_le.1 hqα⟩
  · intro q hq h1 h2
    rcases h1 with ⟨h1a, h1b⟩ | ⟨h1a, h1b⟩
    · rcases h2 with ⟨h2a, h2b⟩ | ⟨h2a, h2b⟩
      · exact hdisjG q (hYα_sub q hq h1b) h1a h2a
      · exact absurd (show q.1.1 ≤ α from h1b) (not_le.2 (show α < q.1.1 from h2b))
    · rcases h2 with ⟨h2a, h2b⟩ | ⟨h2a, h2b⟩
      · exact absurd (show q.1.1 ≤ α from h2b) (not_le.2 (show α < q.1.1 from h1b))
      · exact Set.disjoint_left.1 hUV h1a h2a

/-- Engelking 6.2.20. The space `Y*` of Dowker's example is normal. -/
theorem dowker_Ystar_normal (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    IsNormalSpace ↥(dowkerYstar Q) := by
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  unfold IsNormalSpace
  refine ⟨inferInstance, ?_⟩
  intro A B hA hB hAB
  obtain ⟨F, hF, rfl⟩ := isClosed_induced_iff.1 hA
  obtain ⟨G, hG, rfl⟩ := isClosed_induced_iff.1 hB
  have hFG : ∀ q ∈ dowkerYstar Q, q ∈ F → q ∈ G → False := fun q hq hqF hqG =>
    (Set.eq_empty_iff_forall_notMem.1 hAB ⟨q, hq⟩) ⟨hqF, hqG⟩
  obtain ⟨W1, W2, hW1, hW2, hP1, hP2, hP3⟩ := dowker_Ystar_core Q hQ F G hF hG hFG
  refine ⟨Subtype.val ⁻¹' W1, Subtype.val ⁻¹' W2, hW1.preimage continuous_subtype_val,
    hW2.preimage continuous_subtype_val, fun x hx => hP1 x.1 x.2 hx,
    fun x hx => hP2 x.1 x.2 hx, ?_⟩
  exact Set.eq_empty_iff_forall_notMem.2 fun x hx => hP3 x.1 x.2 hx.1 hx.2

/-- Engelking 6.2.20. The space `Y` of Dowker's example is normal. -/
theorem dowker_Y_normal (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    IsNormalSpace ↥(dowkerY Q) := by
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  unfold IsNormalSpace
  refine ⟨inferInstance, ?_⟩
  intro A B hA hB hAB
  obtain ⟨F, hF, rfl⟩ := isClosed_induced_iff.1 hA
  obtain ⟨G, hG, rfl⟩ := isClosed_induced_iff.1 hB
  have hYYs : dowkerY Q ⊆ dowkerYstar Q := fun p hp => Or.inr hp
  have hFGY : ∀ q ∈ dowkerY Q, q ∈ F → q ∈ G → False := fun q hq hqF hqG =>
    (Set.eq_empty_iff_forall_notMem.1 hAB ⟨q, hq⟩) ⟨hqF, hqG⟩
  have hFG' : ∀ q ∈ dowkerYstar Q, q ∈ closure (F ∩ dowkerY Q) →
      q ∈ closure (G ∩ dowkerY Q) → False :=
    fun q hq h1 h2 => dowker_K Q hQ F G hF hG hFGY q hq h1 h2
  obtain ⟨W1, W2, hW1, hW2, hP1, hP2, hP3⟩ :=
    dowker_Ystar_core Q hQ _ _ isClosed_closure isClosed_closure hFG'
  refine ⟨Subtype.val ⁻¹' W1, Subtype.val ⁻¹' W2, hW1.preimage continuous_subtype_val,
    hW2.preimage continuous_subtype_val, ?_, ?_, ?_⟩
  · intro x hx
    exact hP1 x.1 (hYYs x.2) (subset_closure ⟨hx, x.2⟩)
  · intro x hx
    exact hP2 x.1 (hYYs x.2) (subset_closure ⟨hx, x.2⟩)
  · exact Set.eq_empty_iff_forall_notMem.2 fun x hx => hP3 x.1 (hYYs x.2) hx.1 hx.2

/-- The class of `0` lies in every `S_γ`. -/
private theorem dowkerClass0_sub (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (γ : Ordinal.{0}) : dowkerClass 0 ⊆ dowkerS Q γ := by
  intro w hw
  show ∀ δ : Ordinal.{0}, γ ≤ δ → δ < Ordinal.omega 1 → w ∉ Q δ
  intro δ _ hδ hwQ
  obtain ⟨x, hx⟩ := hQ.1 δ hδ
  rw [hx] at hwQ
  apply hQ.2.2 δ hδ
  rw [hx, dowker_rat_eq_class_zero]
  exact (dowkerClass_eq (show dowkerRel x w from hwQ)).trans
    (dowkerClass_eq (show dowkerRel 0 w from hw)).symm

/-- A point over `ω₁` with second coordinate in the closure of `T` lies in the closure of the
points over `ω₁`-segments with second coordinate in `T`. -/
private theorem dowker_level_mem_closure (T : Set unitInterval) (x0 : unitInterval)
    (hx0 : x0 ∈ closure T) :
    (dowkerTop, x0) ∈ closure {z : OrdinalW × unitInterval | z.1.1 < Ordinal.omega 1 ∧ z.2 ∈ T} := by
  rw [mem_closure_iff]
  intro O hO hpO
  obtain ⟨u, v, hu, hv, hpu, hpv, huv⟩ := isOpen_prod_iff.1 hO dowkerTop x0 hpO
  rcases dowkerW_base_aux u hu dowkerTop hpu with h | ⟨y, hyt, hsub⟩
  · exact absurd (congrArg Subtype.val h) (Ordinal.omega_pos 1).ne'
  · have hyω : y.1 < Ordinal.omega 1 := hyt
    have hγω : Order.succ y.1 < Ordinal.omega 1 := dowker_omega1_isSuccLimit.succ_lt hyω
    let γ : OrdinalW := ⟨Order.succ y.1, Set.mem_Iic.2 hγω.le⟩
    have hyγ : y < γ := Order.lt_succ y.1
    have hγt : γ ≤ dowkerTop := hγω.le
    have hγu : γ ∈ u := hsub ⟨hyγ, hγt⟩
    obtain ⟨x', hx'v, hx'T⟩ := mem_closure_iff.1 hx0 v hv hpv
    exact ⟨(γ, x'), huv ⟨hγu, hx'v⟩, hγω, hx'T⟩

/-- Every point of `Y*` lies in the closure of `Y` (the sets `S_γ` are dense). -/
private theorem dowker_Ystar_sub_closure (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (p : OrdinalW × unitInterval) (hp : p ∈ dowkerYstar Q) : p ∈ closure (dowkerY Q) := by
  by_cases hpY : p ∈ dowkerY Q
  · exact subset_closure hpY
  have hp' : p.1.1 = Ordinal.omega 1 ∨ p ∈ dowkerY Q := hp
  have hp1' : p.1.1 = Ordinal.omega 1 := hp'.resolve_right hpY
  rw [mem_closure_iff]
  intro O hO hpO
  obtain ⟨u, v, hu, hv, hpu, hpv, huv⟩ := isOpen_prod_iff.1 hO p.1 p.2 hpO
  have htop : p.1 = dowkerTop := Subtype.ext hp1'
  rw [htop] at hpu
  rcases dowkerW_base_aux u hu dowkerTop hpu with h | ⟨y, hyt, hsub⟩
  · exact absurd (congrArg Subtype.val h) (Ordinal.omega_pos 1).ne'
  · have hyω : y.1 < Ordinal.omega 1 := hyt
    have hγω : Order.succ y.1 < Ordinal.omega 1 := dowker_omega1_isSuccLimit.succ_lt hyω
    let γ : OrdinalW := ⟨Order.succ y.1, Set.mem_Iic.2 hγω.le⟩
    have hyγ : y < γ := Order.lt_succ y.1
    have hγt : γ ≤ dowkerTop := hγω.le
    have hγu : γ ∈ u := hsub ⟨hyγ, hγt⟩
    obtain ⟨x', hx'S, hx'v⟩ := (dowkerS_dense Q hQ γ.1).exists_mem_open hv ⟨p.2, hpv⟩
    exact ⟨(γ, x'), huv ⟨hγu, hx'v⟩, hγω, hx'S⟩

/-- The space `Y` is Tychonoff, being a subspace of the compact Hausdorff space `W × I`. -/
private theorem dowker_Y_tychonoff (Q : Ordinal.{0} → Set unitInterval) :
    IsTychonoff ↥(dowkerY Q) := by
  have : CompactSpace OrdinalW := isCompactSpace_ordinalW.2
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  exact isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 6.2.20. The space `Y` of Dowker's example is not strongly zero-dimensional. -/
theorem dowker_Y_not_stronglyZeroDimensional (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    ¬ IsStronglyZeroDimensional ↥(dowkerY Q) := by
  intro hSZ
  have : CompactSpace OrdinalW := isCompactSpace_ordinalW.2
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  have hT : IsTychonoff ↥(dowkerY Q) := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  have hne : Nonempty ↥(dowkerY Q) := hSZ.1
  -- the sets `A = {y₂ = 0}` and `B = {y₂ = 1}` of `Y` are completely separated by the projection
  let A : Set ↥(dowkerY Q) := {y | (y : OrdinalW × unitInterval).2 = 0}
  let B : Set ↥(dowkerY Q) := {y | (y : OrdinalW × unitInterval).2 = 1}
  have hsep : CompletelySeparated A B :=
    ⟨fun y => (y : OrdinalW × unitInterval).2, continuous_snd.comp continuous_subtype_val,
      fun y hy => hy, fun y hy => hy⟩
  obtain ⟨U, hUc, hAU, hUB⟩ := (isStronglyZeroDimensional_iff_clopen_between hne hT).1 hSZ A B hsep
  obtain ⟨t, ht, hUt⟩ := isClosed_induced_iff.1 hUc.isClosed
  obtain ⟨s, hs, hUs⟩ := isClosed_induced_iff.1 hUc.isOpen.isClosed_compl
  have hmemU : ∀ y : ↥(dowkerY Q), y ∈ U ↔ (y : OrdinalW × unitInterval) ∈ t := fun y => by
    rw [← hUt]
    rfl
  have hmemUc : ∀ y : ↥(dowkerY Q), y ∈ Uᶜ ↔ (y : OrdinalW × unitInterval) ∈ s := fun y => by
    rw [← hUs]
    rfl
  have hdisjYs : ∀ q ∈ dowkerY Q, q ∈ t → q ∈ s → False := by
    intro q hqY hqt hqs
    exact (hmemUc ⟨q, hqY⟩).2 hqs ((hmemU ⟨q, hqY⟩).2 hqt)
  have hYcov : dowkerY Q ⊆ (t ∩ dowkerY Q) ∪ (s ∩ dowkerY Q) := by
    intro q hqY
    by_cases hqt : q ∈ t
    · exact Or.inl ⟨hqt, hqY⟩
    · refine Or.inr ⟨?_, hqY⟩
      exact (hmemUc ⟨q, hqY⟩).1 (fun hU => hqt ((hmemU ⟨q, hqY⟩).1 hU))
  have hBU : ∀ y ∈ B, y ∈ Uᶜ := fun y hyB hyU => hUB hyU hyB
  have hAsub : {z : OrdinalW × unitInterval | z.1.1 < Ordinal.omega 1 ∧ z.2 ∈ ({0} : Set unitInterval)}
      ⊆ t ∩ dowkerY Q := by
    rintro z ⟨hzω, hz0⟩
    have hz0' : z.2 = 0 := hz0
    have h0cls : (0 : unitInterval) ∈ dowkerClass 0 := ⟨0, by simp⟩
    have hzY : z ∈ dowkerY Q := ⟨hzω, by rw [hz0']; exact dowkerClass0_sub Q hQ _ h0cls⟩
    have hzA : (⟨z, hzY⟩ : ↥(dowkerY Q)) ∈ A := hz0'
    exact ⟨(hmemU ⟨z, hzY⟩).1 (hAU hzA), hzY⟩
  have hBsub : {z : OrdinalW × unitInterval | z.1.1 < Ordinal.omega 1 ∧ z.2 ∈ ({1} : Set unitInterval)}
      ⊆ s ∩ dowkerY Q := by
    rintro z ⟨hzω, hz1⟩
    have hz1' : z.2 = 1 := hz1
    have h1cls : (1 : unitInterval) ∈ dowkerClass 0 := ⟨1, by simp⟩
    have hzY : z ∈ dowkerY Q := ⟨hzω, by rw [hz1']; exact dowkerClass0_sub Q hQ _ h1cls⟩
    have hzB : (⟨z, hzY⟩ : ↥(dowkerY Q)) ∈ B := hz1'
    exact ⟨(hmemUc ⟨z, hzY⟩).1 (hBU _ hzB), hzY⟩
  have hpA0 : (dowkerTop, (0 : unitInterval)) ∈ closure (t ∩ dowkerY Q) :=
    closure_mono hAsub (dowker_level_mem_closure {0} 0 (subset_closure (Set.mem_singleton _)))
  have hpB1 : (dowkerTop, (1 : unitInterval)) ∈ closure (s ∩ dowkerY Q) :=
    closure_mono hBsub (dowker_level_mem_closure {1} 1 (subset_closure (Set.mem_singleton _)))
  let T1 : Set unitInterval := {x | (dowkerTop, x) ∈ closure (t ∩ dowkerY Q)}
  let T2 : Set unitInterval := {x | (dowkerTop, x) ∈ closure (s ∩ dowkerY Q)}
  have hT1 : IsClosed T1 := isClosed_closure.preimage (continuous_const.prodMk continuous_id)
  have hT2 : IsClosed T2 := isClosed_closure.preimage (continuous_const.prodMk continuous_id)
  have hcov : (Set.univ : Set unitInterval) ⊆ T1 ∪ T2 := by
    intro x _
    have hx : (dowkerTop, x) ∈ closure (dowkerY Q) :=
      dowker_Ystar_sub_closure Q hQ (dowkerTop, x) (Or.inl rfl)
    have hx2 := closure_mono hYcov hx
    rw [closure_union] at hx2
    rcases hx2 with h | h
    · exact Or.inl h
    · exact Or.inr h
  have hdisj : (Set.univ : Set unitInterval) ∩ (T1 ∩ T2) = ∅ := by
    ext x
    constructor
    · rintro ⟨_, h1, h2⟩
      exact (dowker_K Q hQ t s ht hs hdisjYs (dowkerTop, x) (Or.inl rfl) h1 h2).elim
    · intro h
      exact ((Set.mem_empty_iff_false x).1 h).elim
  rcases (isPreconnected_iff_subset_of_disjoint_closed.1 isPreconnected_univ) T1 T2 hT1 hT2 hcov hdisj
    with h | h
  · exact dowker_K Q hQ t s ht hs hdisjYs (dowkerTop, 1) (Or.inl rfl) (h (Set.mem_univ 1)) hpB1
  · exact dowker_K Q hQ t s ht hs hdisjYs (dowkerTop, 0) (Or.inl rfl) hpA0 (h (Set.mem_univ 0))

/-! ### Transport of properties along homeomorphisms (for the superspace remark) -/

private theorem dowker_isZD_of_homeo {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hY : IsZeroDimensional Y) : IsZeroDimensional X := by
  obtain ⟨hne, ht1, hZ⟩ := isZeroDimensional_iff.1 hY
  obtain ⟨y⟩ := hne
  have hB := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 hZ
  have hB' := e.isInducing.isTopologicalBasis hB
  have hZ' : ZeroDimensionalSpace X := ZeroDimensionalSpace.of_isTopologicalBasis (by
    rintro U ⟨V, hV, rfl⟩
    exact hV.preimage e.continuous) hB'
  exact isZeroDimensional_iff.2 ⟨⟨e.symm y⟩, e.isEmbedding.t1Space, hZ'⟩

private theorem dowker_normal_of_homeo {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hY : IsNormalSpace Y) : IsNormalSpace X := by
  rw [isNormalSpace_iff_t4Space] at hY ⊢
  exact e.symm.t4Space

private theorem dowker_sz_of_homeo {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hX : IsTychonoff X) (hY : IsTychonoff Y) (hSZ : IsStronglyZeroDimensional X) :
    IsStronglyZeroDimensional Y := by
  have hneX : Nonempty X := hSZ.1
  have hneY : Nonempty Y := ⟨e (Classical.choice hneX)⟩
  rw [isStronglyZeroDimensional_iff_clopen_between hneY hY]
  intro A B hAB
  obtain ⟨f, hf⟩ := hAB
  unfold Separates at hf
  obtain ⟨hfc, hf0, hf1⟩ := hf
  have hAB' : CompletelySeparated (e ⁻¹' A) (e ⁻¹' B) := by
    refine ⟨fun x => f (e x), ?_⟩
    unfold Separates
    exact ⟨hfc.comp e.continuous, fun x hx => hf0 (e x) hx, fun x hx => hf1 (e x) hx⟩
  obtain ⟨U, hUc, hAU, hUB⟩ :=
    (isStronglyZeroDimensional_iff_clopen_between hneX hX).1 hSZ _ _ hAB'
  refine ⟨e.symm ⁻¹' U, hUc.preimage e.symm.continuous, ?_, ?_⟩
  · intro y hy
    exact hAU (show e.symm y ∈ e ⁻¹' A by simpa using hy)
  · intro y hyU hyB
    exact hUB hyU (show e.symm y ∈ e ⁻¹' B by simpa using hyB)

/-- Engelking 6.2.20 (remark). A strongly zero-dimensional space may contain a non-empty normal subspace
which is not strongly zero-dimensional. This is the book's consequence of the zero-dimensionality of `Y`,
Corollary 6.2.17 and Theorem 6.2.7. -/
theorem dowker_strongZD_superspace_with_normal_subspace :
    ∃ (Z : Type u) (_ : TopologicalSpace Z), IsStronglyZeroDimensional Z ∧
      ∃ A : Set Z, A.Nonempty ∧ IsNormalSpace ↥A ∧ ¬ IsStronglyZeroDimensional ↥A := by
  obtain ⟨Q, hQ⟩ := dowker_exists_sequence
  have hY := dowker_Y_zeroDimensional Q hQ
  have hYne : Nonempty ↥(dowkerY Q) := hY.1
  have hW : Small.{0} OrdinalW := by
    unfold OrdinalW
    infer_instance
  have hsmall : Small.{u} ↥(dowkerY Q) := small_lift _
  -- a copy `X` of `Y` living in the universe `u`
  let X : Type u := Shrink.{u} ↥(dowkerY Q)
  let eX : ↥(dowkerY Q) ≃ₜ X := Shrink.homeomorph (dowkerY Q)
  have hXZD : IsZeroDimensional X := dowker_isZD_of_homeo eX.symm hY
  obtain ⟨K, hKZD, -⟩ := exists_isZeroDimensional_compactification_weight hXZD _ rfl
  have hSZZ : IsStronglyZeroDimensional K.Y :=
    isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace hKZD
      (isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩)
  obtain ⟨y0⟩ := hYne
  have hAne : (Set.range K.c).Nonempty := ⟨K.c (eX y0), Set.mem_range_self _⟩
  let eA : ↥(dowkerY Q) ≃ₜ ↥(Set.range K.c) := eX.trans K.isEmbedding.toHomeomorph
  have hTyA : IsTychonoff ↥(Set.range K.c) := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  refine ⟨K.Y, inferInstance, hSZZ, Set.range K.c, hAne, ?_, ?_⟩
  · exact dowker_normal_of_homeo eA.symm (dowker_Y_normal Q hQ)
  · intro hS
    exact dowker_Y_not_stronglyZeroDimensional Q hQ
      (dowker_sz_of_homeo eA.symm hTyA (dowker_Y_tychonoff Q) hS)

/-- Engelking 6.2.20 (remark). Zero-dimensionality of `Y` does not imply that the Čech–Stone compactification
of `Y` is zero-dimensional. -/
theorem dowker_stoneCech_Y_not_zeroDimensional (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    ¬ IsZeroDimensional (StoneCech ↥(dowkerY Q)) := by
  intro hZ
  have hL : IsLindelofSpace (StoneCech ↥(dowkerY Q)) :=
    isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩
  have hSZ : IsStronglyZeroDimensional (StoneCech ↥(dowkerY Q)) :=
    isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace hZ hL
  exact dowker_Y_not_stronglyZeroDimensional Q hQ
    ((isStronglyZeroDimensional_stoneCech_iff (dowker_Y_tychonoff Q)).1 hSZ)

/-- Engelking 6.2.20. LOCAL DEF: the inclusion `Y ⊂ Y*`, sending a point of `Y` to the same point of `Y*`. -/
def dowkerInclYstar (Q : Ordinal.{0} → Set unitInterval) (y : ↥(dowkerY Q)) : ↥(dowkerYstar Q) :=
  ⟨y.1, Or.inr y.2⟩

/-! ### Extension of bounded continuous functions from `Y` to `Y*` -/

/-- The closed set `P_r = cl {y ∈ Y : f y ≤ r}` of `W × I`. -/
private noncomputable def dowkerPZ (Q : Ordinal.{0} → Set unitInterval) (f : ↥(dowkerY Q) → unitInterval) (r : ℝ) :
    Set (OrdinalW × unitInterval) :=
  closure (Subtype.val '' {y : ↥(dowkerY Q) | (f y : ℝ) ≤ r})

/-- The closed set `Q_r = cl {y ∈ Y : r ≤ f y}` of `W × I`. -/
private noncomputable def dowkerQZ (Q : Ordinal.{0} → Set unitInterval) (f : ↥(dowkerY Q) → unitInterval) (r : ℝ) :
    Set (OrdinalW × unitInterval) :=
  closure (Subtype.val '' {y : ↥(dowkerY Q) | r ≤ (f y : ℝ)})

/-- A point of `Y` lying in `P_r` satisfies `f ≤ r` (the set `{f ≤ r}` is closed in `Y`). -/
private theorem dowkerPZ_Y (Q : Ordinal.{0} → Set unitInterval) (f : ↥(dowkerY Q) → unitInterval)
    (hf : Continuous f) (r : ℝ) (q : OrdinalW × unitInterval) (hq : q ∈ dowkerY Q)
    (hqP : q ∈ dowkerPZ Q f r) : (f ⟨q, hq⟩ : ℝ) ≤ r := by
  have hc : Continuous (fun y : ↥(dowkerY Q) => (f y : ℝ)) := continuous_subtype_val.comp hf
  obtain ⟨T, hT, hTA⟩ := isClosed_induced_iff.1 (isClosed_le hc continuous_const)
  have hsub : Subtype.val '' {y : ↥(dowkerY Q) | (f y : ℝ) ≤ r} ⊆ T := by
    rintro _ ⟨y, hy, rfl⟩
    have hy' : y ∈ Subtype.val ⁻¹' T := by
      rw [hTA]
      exact hy
    exact hy'
  have hqT : q ∈ T := closure_minimal hsub hT hqP
  have hq' : (⟨q, hq⟩ : ↥(dowkerY Q)) ∈ Subtype.val ⁻¹' T := hqT
  rw [hTA] at hq'
  exact hq'

/-- A point of `Y` lying in `Q_r` satisfies `r ≤ f`. -/
private theorem dowkerQZ_Y (Q : Ordinal.{0} → Set unitInterval) (f : ↥(dowkerY Q) → unitInterval)
    (hf : Continuous f) (r : ℝ) (q : OrdinalW × unitInterval) (hq : q ∈ dowkerY Q)
    (hqP : q ∈ dowkerQZ Q f r) : r ≤ (f ⟨q, hq⟩ : ℝ) := by
  have hc : Continuous (fun y : ↥(dowkerY Q) => (f y : ℝ)) := continuous_subtype_val.comp hf
  obtain ⟨T, hT, hTA⟩ := isClosed_induced_iff.1 (isClosed_le continuous_const hc)
  have hsub : Subtype.val '' {y : ↥(dowkerY Q) | r ≤ (f y : ℝ)} ⊆ T := by
    rintro _ ⟨y, hy, rfl⟩
    have hy' : y ∈ Subtype.val ⁻¹' T := by
      rw [hTA]
      exact hy
    exact hy'
  have hqT : q ∈ T := closure_minimal hsub hT hqP
  have hq' : (⟨q, hq⟩ : ↥(dowkerY Q)) ∈ Subtype.val ⁻¹' T := hqT
  rw [hTA] at hq'
  exact hq'

/-- The sets `P_r` increase with `r`. -/
private theorem dowkerPZ_mono (Q : Ordinal.{0} → Set unitInterval) (f : ↥(dowkerY Q) → unitInterval)
    {r s : ℝ} (h : r ≤ s) : dowkerPZ Q f r ⊆ dowkerPZ Q f s :=
  closure_mono (Set.image_mono fun y hy => le_trans (show (f y : ℝ) ≤ r from hy) h)

/-- `P_r` is empty for `r < 0`. -/
private theorem dowkerPZ_neg (Q : Ordinal.{0} → Set unitInterval) (f : ↥(dowkerY Q) → unitInterval)
    {r : ℝ} (hr : r < 0) : dowkerPZ Q f r = ∅ := by
  have h : Subtype.val '' {y : ↥(dowkerY Q) | (f y : ℝ) ≤ r} = ∅ := by
    apply Set.image_eq_empty.2
    apply Set.eq_empty_iff_forall_notMem.2
    intro y hy
    have h0 : (0 : ℝ) ≤ (f y : ℝ) := (f y).2.1
    have hy' : (f y : ℝ) ≤ r := hy
    linarith
  unfold dowkerPZ
  rw [h, closure_empty]

/-- `P_r` contains `Y*` for `r ≥ 1`. -/
private theorem dowkerPZ_one (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (f : ↥(dowkerY Q) → unitInterval) {r : ℝ} (hr : 1 ≤ r) (p : ↥(dowkerYstar Q)) :
    p.1 ∈ dowkerPZ Q f r := by
  have hsub : dowkerY Q ⊆ Subtype.val '' {y : ↥(dowkerY Q) | (f y : ℝ) ≤ r} := fun z hz =>
    ⟨⟨z, hz⟩, ((f ⟨z, hz⟩).2.2).trans hr, rfl⟩
  exact closure_mono hsub (dowker_Ystar_sub_closure Q hQ p.1 p.2)

/-- `P_r` and `Q_s` are disjoint in `Y*` when `r < s` (by the closure lemma). -/
private theorem dowkerPZ_disjoint (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (f : ↥(dowkerY Q) → unitInterval) (hf : Continuous f) {r s : ℝ} (hrs : r < s)
    (p : ↥(dowkerYstar Q)) (h1 : p.1 ∈ dowkerPZ Q f r) (h2 : p.1 ∈ dowkerQZ Q f s) : False := by
  have hpF : p.1 ∈ closure (dowkerPZ Q f r ∩ dowkerY Q) := by
    refine closure_mono ?_ h1
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨subset_closure ⟨y, hy, rfl⟩, y.2⟩
  have hpG : p.1 ∈ closure (dowkerQZ Q f s ∩ dowkerY Q) := by
    refine closure_mono ?_ h2
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨subset_closure ⟨y, hy, rfl⟩, y.2⟩
  have hFG : ∀ q ∈ dowkerY Q, q ∈ dowkerPZ Q f r → q ∈ dowkerQZ Q f s → False := fun q hq h1' h2' => by
    have e1 := dowkerPZ_Y Q f hf r q hq h1'
    have e2 := dowkerQZ_Y Q f hf s q hq h2'
    linarith
  exact dowker_K Q hQ (dowkerPZ Q f r) (dowkerQZ Q f s) isClosed_closure isClosed_closure hFG
    p.1 p.2 hpF hpG

/-- Interpolation: `P_r` lies in the interior (in `Y*`) of `P_s` when `r < s`. -/
private theorem dowker_interior (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (f : ↥(dowkerY Q) → unitInterval) (hf : Continuous f) {r s : ℝ} (hrs : r < s) :
    {p : ↥(dowkerYstar Q) | p.1 ∈ dowkerPZ Q f r} ⊆
      interior {p : ↥(dowkerYstar Q) | p.1 ∈ dowkerPZ Q f s} := by
  have : NormalSpace ↥(dowkerYstar Q) := (isNormalSpace_iff.1 (dowker_Ystar_normal Q hQ)).2
  have hrm : r < (r + s) / 2 := by linarith
  have hms : (r + s) / 2 < s := by linarith
  have hAc : IsClosed {p : ↥(dowkerYstar Q) | p.1 ∈ dowkerPZ Q f r} :=
    isClosed_closure.preimage continuous_subtype_val
  have hBc : IsClosed {p : ↥(dowkerYstar Q) | p.1 ∈ dowkerQZ Q f ((r + s) / 2)} :=
    isClosed_closure.preimage continuous_subtype_val
  have hdisj : Disjoint {p : ↥(dowkerYstar Q) | p.1 ∈ dowkerPZ Q f r}
      {p : ↥(dowkerYstar Q) | p.1 ∈ dowkerQZ Q f ((r + s) / 2)} :=
    Set.disjoint_left.2 fun p hpA hpB => dowkerPZ_disjoint Q hQ f hf hrm p hpA hpB
  obtain ⟨U1, U2, hU1, hU2, hAU1, hBU2, hU12⟩ := normal_separation hAc hBc hdisj
  have hU1S : U1 ⊆ {p : ↥(dowkerYstar Q) | p.1 ∈ dowkerPZ Q f s} := by
    intro q hq
    have hqB : q.1 ∉ dowkerQZ Q f ((r + s) / 2) := fun hqB =>
      Set.disjoint_left.1 hU12 hq (hBU2 hqB)
    show q.1 ∈ dowkerPZ Q f s
    unfold dowkerPZ
    rw [mem_closure_iff]
    intro O hO hqO
    have hO' : IsOpen (O ∩ (dowkerQZ Q f ((r + s) / 2))ᶜ) := hO.inter isClosed_closure.isOpen_compl
    obtain ⟨z, hzO', hzY⟩ := mem_closure_iff.1 (dowker_Ystar_sub_closure Q hQ q.1 q.2) _ hO'
      ⟨hqO, hqB⟩
    have hfz : (f ⟨z, hzY⟩ : ℝ) ≤ s := by
      by_contra hcon
      apply hzO'.2
      apply subset_closure
      refine ⟨⟨z, hzY⟩, ?_, rfl⟩
      show (r + s) / 2 ≤ (f ⟨z, hzY⟩ : ℝ)
      linarith [not_le.1 hcon]
    exact ⟨z, hzO'.1, ⟨⟨z, hzY⟩, hfz, rfl⟩⟩
  intro p hp
  exact interior_maximal hU1S hU1 (hAU1 hp)

/-- The extension value at `p ∈ Y*`: the infimum of the `r` with `p ∈ P_r`. -/
private noncomputable def dowkerFn (Q : Ordinal.{0} → Set unitInterval)
    (f : ↥(dowkerY Q) → unitInterval) (p : ↥(dowkerYstar Q)) : ℝ :=
  sInf {r : ℝ | p.1 ∈ dowkerPZ Q f r}

private theorem dowkerFn_nonempty (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (f : ↥(dowkerY Q) → unitInterval) (p : ↥(dowkerYstar Q)) :
    {r : ℝ | p.1 ∈ dowkerPZ Q f r}.Nonempty :=
  ⟨1, dowkerPZ_one Q hQ f le_rfl p⟩

private theorem dowkerFn_bddBelow (Q : Ordinal.{0} → Set unitInterval)
    (f : ↥(dowkerY Q) → unitInterval) (p : ↥(dowkerYstar Q)) :
    BddBelow {r : ℝ | p.1 ∈ dowkerPZ Q f r} := by
  refine ⟨0, fun r hr => ?_⟩
  by_contra h
  have hr' : p.1 ∈ dowkerPZ Q f r := hr
  rw [dowkerPZ_neg Q f (not_le.1 h)] at hr'
  exact hr'

private theorem dowkerFn_le (Q : Ordinal.{0} → Set unitInterval) (f : ↥(dowkerY Q) → unitInterval)
    (p : ↥(dowkerYstar Q)) {r : ℝ} (hr : p.1 ∈ dowkerPZ Q f r) : dowkerFn Q f p ≤ r :=
  csInf_le (dowkerFn_bddBelow Q f p) hr

/-- On `Y`, the function `dowkerFn` agrees with `f`. -/
private theorem dowkerFn_incl (Q : Ordinal.{0} → Set unitInterval)
    (f : ↥(dowkerY Q) → unitInterval) (hf : Continuous f) (y : ↥(dowkerY Q)) :
    dowkerFn Q f (dowkerInclYstar Q y) = (f y : ℝ) := by
  unfold dowkerFn
  have hset : {r : ℝ | (dowkerInclYstar Q y).1 ∈ dowkerPZ Q f r} = Set.Ici (f y : ℝ) := by
    ext r
    constructor
    · intro hr
      exact dowkerPZ_Y Q f hf r y.1 y.2 hr
    · intro hr
      exact subset_closure ⟨y, hr, rfl⟩
  rw [hset, csInf_Ici]

private theorem dowkerFn_lt_open (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (f : ↥(dowkerY Q) → unitInterval) (hf : Continuous f) (a : ℝ) :
    IsOpen {p : ↥(dowkerYstar Q) | dowkerFn Q f p < a} := by
  rw [isOpen_iff_forall_mem_open]
  intro p hp
  obtain ⟨r, hr, hra⟩ := exists_lt_of_csInf_lt (dowkerFn_nonempty Q hQ f p) hp
  obtain ⟨s, hrs, hsa⟩ := exists_between hra
  refine ⟨interior {q : ↥(dowkerYstar Q) | q.1 ∈ dowkerPZ Q f s}, fun q hq => ?_, isOpen_interior,
    dowker_interior Q hQ f hf hrs hr⟩
  have hq' : q.1 ∈ dowkerPZ Q f s :=
    (interior_subset hq : q ∈ {q : ↥(dowkerYstar Q) | q.1 ∈ dowkerPZ Q f s})
  exact lt_of_le_of_lt (dowkerFn_le Q f q hq') hsa

private theorem dowkerFn_gt_open (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (f : ↥(dowkerY Q) → unitInterval) (a : ℝ) :
    IsOpen {p : ↥(dowkerYstar Q) | a < dowkerFn Q f p} := by
  rw [isOpen_iff_forall_mem_open]
  intro p hp
  obtain ⟨r, har, hrF⟩ := exists_between (show a < dowkerFn Q f p from hp)
  have hpn : p.1 ∉ dowkerPZ Q f r := fun h => absurd (dowkerFn_le Q f p h) (not_le.2 hrF)
  refine ⟨{q : ↥(dowkerYstar Q) | q.1 ∉ dowkerPZ Q f r}, fun q hq => ?_, ?_, hpn⟩
  · have hlow : ∀ s' ∈ {r' : ℝ | q.1 ∈ dowkerPZ Q f r'}, r ≤ s' := fun s' hs' => by
      by_contra hlt
      exact hq (dowkerPZ_mono Q f (not_le.1 hlt).le hs')
    have hrq : r ≤ dowkerFn Q f q := le_csInf (dowkerFn_nonempty Q hQ f q) hlow
    exact lt_of_lt_of_le har hrq
  · exact (isClosed_closure.isOpen_compl).preimage continuous_subtype_val

private theorem dowkerFn_continuous (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (f : ↥(dowkerY Q) → unitInterval) (hf : Continuous f) :
    Continuous (dowkerFn Q f) := by
  rw [continuous_iff_continuousAt]
  intro p
  refine tendsto_order.2 ⟨fun a ha => ?_, fun a ha => ?_⟩
  · exact Filter.eventually_of_mem ((dowkerFn_gt_open Q hQ f a).mem_nhds ha) fun q hq => hq
  · exact Filter.eventually_of_mem ((dowkerFn_lt_open Q hQ f hf a).mem_nhds ha) fun q hq => hq

/-- Every bounded continuous function on `Y` extends continuously to `Y*`. -/
private theorem dowker_realExt (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (f : ↥(dowkerY Q) → unitInterval) (hf : Continuous f) :
    ∃ F : ↥(dowkerYstar Q) → unitInterval, Continuous F ∧ ∀ y, F (dowkerInclYstar Q y) = f y := by
  refine ⟨fun p => Set.projIcc (0 : ℝ) 1 zero_le_one (dowkerFn Q f p), ?_, ?_⟩
  · exact continuous_projIcc.comp (dowkerFn_continuous Q hQ f hf)
  · intro y
    apply Subtype.ext
    show (Set.projIcc (0 : ℝ) 1 zero_le_one (dowkerFn Q f (dowkerInclYstar Q y)) : ℝ) = (f y : ℝ)
    rw [dowkerFn_incl Q f hf y, Set.projIcc_of_mem _ ⟨(f y).2.1, (f y).2.2⟩]

/-- Engelking 6.2.20 (step of the proof). `β Y* = β Y`: there is a homeomorphism `β Y ≃ₜ β Y*` that
extends the inclusion `Y ⊂ Y*` through the unit maps, so the two compactifications coincide. -/
theorem dowker_stoneCech_Ystar_eq_Y (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    ∃ h : Homeomorph (StoneCech ↥(dowkerY Q)) (StoneCech ↥(dowkerYstar Q)),
      ∀ y : ↥(dowkerY Q), h (stoneCechUnit y) = stoneCechUnit (dowkerInclYstar Q y) := by
  have : NormalSpace ↥(dowkerYstar Q) := (isNormalSpace_iff.1 (dowker_Ystar_normal Q hQ)).2
  have hj : Continuous (dowkerInclYstar Q) := by
    unfold dowkerInclYstar
    exact Continuous.subtype_mk continuous_subtype_val _
  have hg : Continuous (fun y : ↥(dowkerY Q) => stoneCechUnit (dowkerInclYstar Q y)) :=
    continuous_stoneCechUnit.comp hj
  -- the extension `φ : βY → βY*` of the unit map of `Y*` restricted to `Y`
  have hφ : Continuous (stoneCechExtend hg) := continuous_stoneCechExtend hg
  have hφu : ∀ y : ↥(dowkerY Q), stoneCechExtend hg (stoneCechUnit y) =
      stoneCechUnit (dowkerInclYstar Q y) := fun y => stoneCechExtend_stoneCechUnit hg y
  -- `Y` is dense in `Y*`, so the image of the `Y`-units is dense in `βY*`
  have hjd : ∀ p : ↥(dowkerYstar Q), p ∈ closure (Set.range (dowkerInclYstar Q)) := by
    intro p
    rw [mem_closure_iff]
    intro O hO hpO
    obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.1 hO
    obtain ⟨z, hzO', hzY⟩ := mem_closure_iff.1 (dowker_Ystar_sub_closure Q hQ p.1 p.2) O' hO' hpO
    exact ⟨dowkerInclYstar Q ⟨z, hzY⟩, hzO', ⟨⟨z, hzY⟩, rfl⟩⟩
  have hdense : Dense (Set.range (fun y : ↥(dowkerY Q) => stoneCechUnit (dowkerInclYstar Q y))) := by
    have hsub : Set.range (stoneCechUnit : ↥(dowkerYstar Q) → StoneCech ↥(dowkerYstar Q)) ⊆
        closure (Set.range (fun y : ↥(dowkerY Q) => stoneCechUnit (dowkerInclYstar Q y))) := by
      rintro _ ⟨p, rfl⟩
      refine map_mem_closure continuous_stoneCechUnit (hjd p) ?_
      rintro _ ⟨y, rfl⟩
      exact ⟨y, rfl⟩
    intro x
    exact closure_minimal hsub isClosed_closure (denseRange_stoneCechUnit x)
  -- surjectivity: the image is compact, hence closed, and contains a dense set
  have hsurj : Function.Surjective (stoneCechExtend hg) := by
    intro x
    have hsub2 : Set.range (fun y : ↥(dowkerY Q) => stoneCechUnit (dowkerInclYstar Q y)) ⊆
        Set.range (stoneCechExtend hg) := by
      rintro _ ⟨y, rfl⟩
      exact ⟨stoneCechUnit y, hφu y⟩
    have hcl := closure_minimal hsub2 (isCompact_range hφ).isClosed
    exact hcl (hdense x)
  -- injectivity: distinct points of `βY` are separated by functions, which extend to `βY*`
  have hinj : Function.Injective (stoneCechExtend hg) := by
    intro a b hab
    by_contra hne
    obtain ⟨g0, hg0, hg0a, hg0b⟩ : ∃ g0 : StoneCech ↥(dowkerY Q) → unitInterval,
        Continuous g0 ∧ g0 a = 0 ∧ g0 b = 1 := by
      obtain ⟨f, hf0, hf1, hfI⟩ := exists_continuous_zero_one_of_isClosed
        (isClosed_singleton : IsClosed ({a} : Set (StoneCech ↥(dowkerY Q))))
        (isClosed_singleton : IsClosed ({b} : Set (StoneCech ↥(dowkerY Q))))
        (Set.disjoint_singleton.2 hne)
      refine ⟨fun x => ⟨f x, hfI x⟩, Continuous.subtype_mk f.continuous _, ?_, ?_⟩
      · exact Subtype.ext (hf0 (Set.mem_singleton a))
      · exact Subtype.ext (hf1 (Set.mem_singleton b))
    have hf0c : Continuous (g0 ∘ stoneCechUnit) := hg0.comp continuous_stoneCechUnit
    obtain ⟨F, hF, hFy⟩ := dowker_realExt Q hQ (g0 ∘ stoneCechUnit) hf0c
    have hcomp : stoneCechExtend hF ∘ stoneCechExtend hg = g0 := by
      apply stoneCech_hom_ext ((continuous_stoneCechExtend hF).comp hφ) hg0
      funext y
      simp only [Function.comp_apply]
      rw [hφu y, stoneCechExtend_stoneCechUnit hF (dowkerInclYstar Q y), hFy y]
      rfl
    have h1 : stoneCechExtend hF (stoneCechExtend hg a) = g0 a := congrFun hcomp a
    have h2 : stoneCechExtend hF (stoneCechExtend hg b) = g0 b := congrFun hcomp b
    have h3 : g0 a = g0 b := by
      rw [← h1, ← h2, hab]
    rw [hg0a, hg0b] at h3
    exact zero_ne_one h3
  refine ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective _ ⟨hinj, hsurj⟩) hφ,
    fun y => hφu y⟩

end Engelking
