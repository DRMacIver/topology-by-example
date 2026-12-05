import Engelking.Glossary.Ch7
import Engelking.Ch6.S6_2.I6_2_20
import Engelking.Ch7.S7_1.I7_1_15
import Engelking.Ch7.S7_1.I7_1_17
open Set Topology
namespace Engelking

/-! ## Local constructions for the space `Y` of Example 6.2.20

The glossary leaves Example 6.2.20 (Dowker's space) to the translators, and this remark needs its space `Y`.
Everything in this block is specific to this remark, so it is defined here and not in the glossary.
The example's sequence `Q` is "chosen" in the book, so `Y` is built from an arbitrary sequence `Q`
satisfying the example's properties (`ind_remark_IsSequence`). -/

/-- Engelking 7.1.D.ind-Y-remark. LOCAL DEF: the set `Q` of all rational points of `I`. -/
def ind_remark_rat : Set unitInterval :=
  {x | ∃ q : ℚ, (x : ℝ) = (q : ℝ)}

/-- Engelking 7.1.D.ind-Y-remark. LOCAL DEF: the equivalence class of `x` under the relation
`x E y` on `I` (`|x - y|` is rational). -/
def ind_remark_class (x : unitInterval) : Set unitInterval :=
  {y | ∃ q : ℚ, |(x : ℝ) - (y : ℝ)| = (q : ℝ)}

/-- Engelking 7.1.D.ind-Y-remark. LOCAL DEF: `Q` is a transfinite sequence `(Q_α)_{α < ω₁}` of distinct
`E`-classes, none of which is the class `Q` of rational points. -/
def ind_remark_IsSequence (Q : Ordinal.{0} → Set unitInterval) : Prop :=
  (∀ α < Ordinal.omega 1, ∃ x : unitInterval, Q α = ind_remark_class x) ∧
  (∀ α < Ordinal.omega 1, ∀ β < Ordinal.omega 1, Q α = Q β → α = β) ∧
  (∀ α < Ordinal.omega 1, Q α ≠ ind_remark_rat)

/-- Engelking 7.1.D.ind-Y-remark. LOCAL DEF: the set `S_α = I ∖ ⋃_{γ ≥ α, γ < ω₁} Q_γ`. -/
def ind_remark_S (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0}) : Set unitInterval :=
  {x | ∀ γ : Ordinal.{0}, α ≤ γ → γ < Ordinal.omega 1 → x ∉ Q γ}

/-- Engelking 7.1.D.ind-Y-remark. LOCAL DEF: Dowker's space `Y = ⋃_{γ < ω₁} ({γ} × S_γ)`, as a subset of
`W × I` with `W` the ordinal space `OrdinalW` from §3.1. -/
def ind_remark_Y (Q : Ordinal.{0} → Set unitInterval) : Set (OrdinalW × unitInterval) :=
  {p | p.1.1 < Ordinal.omega 1 ∧ p.2 ∈ ind_remark_S Q p.1.1}

/-! ## The remark -/

/-- Helper: a zero-dimensional space has `ind ≤ 0`, since each point has a clopen neighbourhood inside any given
neighbourhood, and a clopen set has empty frontier. -/
private lemma ind_remark_le_zero_of_zeroDim {X : Type*} [TopologicalSpace X] (hX : IsZeroDimensional X) :
    ind X ≤ 0 := by
  obtain ⟨-, -, B, hB, hcl⟩ := hX
  have key : ∀ (x : X) (V : Set X), IsNbhd x V →
      ∃ U : Set X, IsNbhd x U ∧ U ⊆ V ∧ IndLEShift 0 ↥(frontier U) := by
    intro x V hV
    obtain ⟨U, hUB, hxU, hUV⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x V hV
    refine ⟨U, ⟨(hcl U hUB).isOpen, hxU⟩, hUV, ?_⟩
    show IsEmpty ↥(frontier U)
    rw [Set.isEmpty_coe_sort, (hcl U hUB).frontier_eq]
  have h := (ind_le_iff X 0).2 key
  simpa using h

/-- Helper: if `ind X ≤ 0` then `X` has a base of clopen sets (the frontier of each member of the level-`0`
cover is empty). -/
private lemma ind_remark_clopen_base_of_le_zero {X : Type*} [TopologicalSpace X] (h : ind X ≤ 0) :
    ∃ B : Set (Set X), IsBase B ∧ ∀ U ∈ B, IsClopen U := by
  have h1 : IndLEShift (0 + 1) X := (ind_le_iff X 0).1 (by simpa using h)
  refine ⟨{U | IsClopen U}, isBase_iff_forall_isNbhd.2 ⟨fun U hU => hU.isOpen, ?_⟩, fun U hU => hU⟩
  intro x V hV
  obtain ⟨U, hU, hUV, hfr⟩ := h1 x V hV
  have hfr' : IsEmpty ↥(frontier U) := hfr
  exact ⟨U, isClopen_iff_frontier_eq_empty.2 (Set.isEmpty_coe_sort.1 hfr'), hU.2, hUV⟩

/-- Helper: `ind X` is always at least `-1`. -/
private lemma ind_remark_neg_one_le_ind {X : Type*} [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ ind X := by
  unfold ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- Helper: a value of `WithTop ℤ` strictly above `-1` is at least `0`. -/
private lemma ind_remark_zero_le_of_neg_one_lt {x : WithTop ℤ} (h : ((-1 : ℤ) : WithTop ℤ) < x) :
    (0 : WithTop ℤ) ≤ x := by
  induction x using WithTop.recTopCoe with
  | top => exact le_top
  | coe n =>
    have hn : (-1 : ℤ) < n := WithTop.coe_lt_coe.1 h
    rw [← WithTop.coe_zero]
    exact WithTop.coe_le_coe.2 (by omega)

/-- Engelking 7.1.D.ind-Y-remark. Dowker's space `Y` of Example 6.2.20 (built from a sequence `Q` as in the
example) has small inductive dimension `ind Y = 0`. This is the book's remark that `ind Y = 0` (in contrast to
Theorems 7.1.15 and 7.1.17). No regularity hypothesis is assumed: `Y` is a subspace of a regular space, so the
book's regularity requirement for `ind` holds without being stated. -/
theorem ind_remark_ind_Y_eq_zero (Q : Ordinal.{0} → Set unitInterval)
    (hQ : ind_remark_IsSequence Q) :
    ind ↥(ind_remark_Y Q) = 0 := by
  have hQ' : IsDowkerSequence Q := hQ
  have hZ : IsZeroDimensional ↥(ind_remark_Y Q) := dowker_Y_zeroDimensional Q hQ'
  have hne : Nonempty ↥(ind_remark_Y Q) := by
    obtain ⟨h, -⟩ := hZ
    exact h
  refine le_antisymm (ind_remark_le_zero_of_zeroDim hZ) ?_
  refine ind_remark_zero_le_of_neg_one_lt (lt_of_le_of_ne ind_remark_neg_one_le_ind ?_)
  intro h
  obtain ⟨y⟩ := hne
  have hE := (ind_eq_neg_one_iff (↥(ind_remark_Y Q))).1 h.symm
  exact isEmptyElim y

/-- Engelking 7.1.D.ind-Y-remark. For the same space `Y` of Example 6.2.20, the Stone-Čech compactification
`βY` has `ind βY > 0`. This is the book's remark that `ind βY > 0` (in contrast to Theorems 7.1.15 and 7.1.17).
No regularity hypothesis is assumed: `Y` is Tychonoff, so `βY` is compact Hausdorff and hence regular. -/
theorem ind_remark_zero_lt_ind_stoneCech_Y (Q : Ordinal.{0} → Set unitInterval)
    (hQ : ind_remark_IsSequence Q) :
    (0 : WithTop ℤ) < ind (StoneCech ↥(ind_remark_Y Q)) := by
  have hQ' : IsDowkerSequence Q := hQ
  have hZ : IsZeroDimensional ↥(ind_remark_Y Q) := dowker_Y_zeroDimensional Q hQ'
  have hne : Nonempty ↥(ind_remark_Y Q) := by
    obtain ⟨h, -⟩ := hZ
    exact h
  obtain ⟨y⟩ := hne
  have hnot : ¬ IsZeroDimensional (StoneCech ↥(ind_remark_Y Q)) :=
    dowker_stoneCech_Y_not_zeroDimensional Q hQ'
  refine not_le.1 ?_
  intro h
  obtain ⟨B, hB, hcl⟩ := ind_remark_clopen_base_of_le_zero h
  refine hnot ?_
  unfold IsZeroDimensional
  exact ⟨⟨stoneCechUnit y⟩, inferInstance, B, hB, hcl⟩

end Engelking
