import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_3.I1_3_9
import Engelking.Ch1.S1_4.I1_4_4
import Engelking.Ch1.S1_5.I1_5_D_sorgenfrey_perfectly_normal
import Engelking.Ch2.S2_1.I2_1_D_perfectly_normal_is_hereditarily_normal
import Engelking.Ch2.S2_1.I2_1_10
open Set Topology
namespace Engelking

-- LOCAL DEF: the discrete space `D(𝔠)`, a set of cardinality continuum with the discrete topology.
-- Only used by 2.3.12; the book's notation `D(𝔪)` is not otherwise needed here.
def DiscreteContinuum : Type := (Cardinal.continuum.{0}).out

-- LOCAL DEF
instance : TopologicalSpace DiscreteContinuum := ⊥

-- LOCAL DEF
instance : DiscreteTopology DiscreteContinuum := ⟨rfl⟩

-- LOCAL DEF: the set of pairs `(x, y)` in `K × K` with `y = -x`, as named in 2.3.12.
def sorgenfreyAntidiagonal : Set (SorgenfreyLine × SorgenfreyLine) :=
  {p | (p.2 : ℝ) = @Neg.neg ℝ _ (p.1 : ℝ)}

-- LOCAL DEF: the set of pairs in `K × K` whose two coordinates are both rational, as named in 2.3.12.
def sorgenfreyRationalPoints : Set (SorgenfreyLine × SorgenfreyLine) :=
  {p | (p.1 : ℝ) ∈ Set.range (Rat.cast : ℚ → ℝ) ∧ (p.2 : ℝ) ∈ Set.range (Rat.cast : ℚ → ℝ)}

/-- A point of the Sorgenfrey line read as a real number (the two topologies share the carrier). -/
private def toR (x : SorgenfreyLine) : ℝ := x

/-! Auxiliary facts used in the proofs below. -/

/-- A half-open interval `[x, r)` with rational right end is open in the Sorgenfrey line. -/
private theorem sorg_isOpen_Ico (x : ℝ) (r : ℚ) (h : x < r) :
    IsOpen {p : SorgenfreyLine | x ≤ (id p : ℝ) ∧ (id p : ℝ) < (r : ℝ)} :=
  (isClopen_sorgenfreyLine_Ico x r h).isOpen

/-- The antidiagonal is closed. For a point `(a, b)` with `a + b ≠ 0`, a product of two small
Sorgenfrey intervals around it misses the antidiagonal. -/
private theorem antidiagonal_isClosed_aux : IsClosed sorgenfreyAntidiagonal := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  rintro ⟨a, b⟩ hab
  have hab' : toR b ≠ -(toR a) := hab
  have hs : toR a + toR b ≠ 0 := fun h => hab' (by linarith)
  have hpos : 0 < |toR a + toR b| := abs_pos.2 hs
  obtain ⟨q, hq1, hq2⟩ :=
    exists_rat_btwn (show toR a < toR a + |toR a + toR b| / 2 by linarith)
  obtain ⟨r, hr1, hr2⟩ :=
    exists_rat_btwn (show toR b < toR b + |toR a + toR b| / 2 by linarith)
  refine ⟨{p : SorgenfreyLine | toR a ≤ (id p : ℝ) ∧ (id p : ℝ) < (q : ℝ)} ×ˢ
      {p : SorgenfreyLine | toR b ≤ (id p : ℝ) ∧ (id p : ℝ) < (r : ℝ)}, ?_, ?_, ?_⟩
  · rintro ⟨y, z⟩ ⟨⟨hy1, hy2⟩, ⟨hz1, hz2⟩⟩ hyz
    have hy1' : toR a ≤ toR y := hy1
    have hy2' : toR y < (q : ℝ) := hy2
    have hz1' : toR b ≤ toR z := hz1
    have hz2' : toR z < (r : ℝ) := hz2
    have hyz' : toR z = -(toR y) := hyz
    rcases lt_or_gt_of_ne hs with h | h
    · have habs := abs_of_neg h
      linarith
    · have habs := abs_of_pos h
      linarith
  · exact (sorg_isOpen_Ico (toR a) q (by linarith)).prod
      (sorg_isOpen_Ico (toR b) r (by linarith))
  · exact ⟨⟨le_refl _, hq1⟩, ⟨le_refl _, hr1⟩⟩

/-- The antidiagonal is a discrete subspace: each of its points is isolated by a product of
Sorgenfrey intervals, since any other point of the antidiagonal in that box would have to be equal
to it. -/
private theorem antidiagonal_discrete_aux : DiscreteTopology sorgenfreyAntidiagonal := by
  rw [discreteTopology_iff_isOpen_singleton]
  rintro ⟨⟨a, b⟩, hab⟩
  have hab' : toR b = -(toR a) := hab
  obtain ⟨q, hq⟩ := exists_rat_gt (toR a)
  obtain ⟨r, hr⟩ := exists_rat_gt (toR b)
  rw [isOpen_induced_iff]
  refine ⟨{p : SorgenfreyLine | toR a ≤ (id p : ℝ) ∧ (id p : ℝ) < (q : ℝ)} ×ˢ
      {p : SorgenfreyLine | toR b ≤ (id p : ℝ) ∧ (id p : ℝ) < (r : ℝ)},
    (sorg_isOpen_Ico (toR a) q hq).prod (sorg_isOpen_Ico (toR b) r hr), ?_⟩
  ext ⟨⟨y, z⟩, hyz⟩
  have hyz' : toR z = -(toR y) := hyz
  constructor
  · rintro ⟨⟨hy1, _⟩, hz1, _⟩
    have hy1' : toR a ≤ toR y := hy1
    have hz1' : toR b ≤ toR z := hz1
    have hy : toR y = toR a := by linarith
    have hz : toR z = toR b := by linarith
    exact Subtype.ext (Prod.ext hy hz)
  · intro h
    have h' : (y, z) = (a, b) := congrArg Subtype.val h
    have hy : toR y = toR a := congrArg (fun p : SorgenfreyLine × SorgenfreyLine => toR p.1) h'
    have hz : toR z = toR b := congrArg (fun p : SorgenfreyLine × SorgenfreyLine => toR p.2) h'
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
    · exact le_of_eq hy.symm
    · show toR y < (q : ℝ)
      rw [hy]; exact hq
    · exact le_of_eq hz.symm
    · show toR z < (r : ℝ)
      rw [hz]; exact hr

/-- The antidiagonal has cardinality continuum: `x ↦ (x, -x)` is a bijection from `ℝ`. -/
private theorem antidiagonal_card_aux :
    Cardinal.mk sorgenfreyAntidiagonal = Cardinal.continuum.{0} := by
  let e : ℝ ≃ sorgenfreyAntidiagonal :=
    { toFun := fun x => ⟨(((x : ℝ) : SorgenfreyLine), ((-x : ℝ) : SorgenfreyLine)), rfl⟩
      invFun := fun p => toR p.1.1
      left_inv := fun x => rfl
      right_inv := by
        intro p
        obtain ⟨⟨y, z⟩, hyz⟩ := p
        have hyz' : toR z = -(toR y) := hyz
        apply Subtype.ext
        apply Prod.ext
        · rfl
        · exact hyz'.symm }
  rw [← Cardinal.mk_real]
  exact (Cardinal.mk_congr e).symm

/-- The rational points of `K × K` form a countable set. -/
private theorem rationalPoints_countable_aux : sorgenfreyRationalPoints.Countable := by
  let f : ℚ × ℚ → SorgenfreyLine × SorgenfreyLine :=
    fun p => (((p.1 : ℝ) : SorgenfreyLine), ((p.2 : ℝ) : SorgenfreyLine))
  refine (Set.countable_range f).mono ?_
  rintro ⟨x, y⟩ ⟨⟨q1, hq1⟩, ⟨q2, hq2⟩⟩
  exact ⟨(q1, q2), Prod.ext hq1 hq2⟩

/-- The rational points of `K × K` are dense in `K × K`: they form the product of two dense sets. -/
private theorem rationalPoints_dense_aux : Dense sorgenfreyRationalPoints :=
  Dense.prod dense_ratSet_sorgenfrey dense_ratSet_sorgenfrey

/-- Engelking 2.3.12. The Sorgenfrey line is perfectly normal; this is recalled from the
earlier section on normality, where it was proved. -/
theorem sorgenfreyLine_isPerfectlyNormal_recalled : IsPerfectlyNormal SorgenfreyLine :=
  sorgenfreyLine_isPerfectlyNormal

/-- Engelking 2.3.12. Since the Sorgenfrey line is perfectly normal, it is also hereditarily normal. -/
theorem sorgenfreyLine_isHereditarilyNormal : IsHereditarilyNormal SorgenfreyLine :=
  isHereditarilyNormal_of_isPerfectlyNormal SorgenfreyLine sorgenfreyLine_isPerfectlyNormal_recalled

/-- Engelking 2.3.12. The product of the Sorgenfrey line with itself is not normal, even though
the factor is hereditarily normal. -/
theorem sorgenfreyLine_prod_sorgenfreyLine_not_isNormalSpace :
    ¬ IsNormalSpace (SorgenfreyLine × SorgenfreyLine) := by
  intro hN
  have hsep : Engelking.Separable (SorgenfreyLine × SorgenfreyLine) :=
    separable_iff.2 ⟨⟨sorgenfreyRationalPoints, rationalPoints_countable_aux,
      rationalPoints_dense_aux⟩⟩
  have : DiscreteTopology sorgenfreyAntidiagonal := antidiagonal_discrete_aux
  exact not_exists_isClosed_discrete_card_eq_continuum hsep hN
    ⟨sorgenfreyAntidiagonal, antidiagonal_isClosed_aux, antidiagonal_discrete_aux,
      antidiagonal_card_aux⟩

/-- Engelking 2.3.12. The antidiagonal `{(x, y) : y = -x}` is a closed subset of `K × K`. -/
theorem sorgenfreyAntidiagonal_isClosed : IsClosed sorgenfreyAntidiagonal :=
  antidiagonal_isClosed_aux

/-- Engelking 2.3.12. The antidiagonal of `K × K` is homeomorphic to the discrete space of
cardinality continuum. -/
theorem sorgenfreyAntidiagonal_homeomorphic_discreteContinuum :
    Homeomorphic (↥sorgenfreyAntidiagonal) DiscreteContinuum := by
  rw [homeomorphic_iff_nonempty]
  have : DiscreteTopology sorgenfreyAntidiagonal := antidiagonal_discrete_aux
  have hcard : Cardinal.mk sorgenfreyAntidiagonal = Cardinal.mk DiscreteContinuum := by
    rw [antidiagonal_card_aux]
    unfold DiscreteContinuum
    rw [Cardinal.mk_out]
  obtain ⟨e⟩ := Cardinal.eq.1 hcard
  exact ⟨{ toEquiv := e,
           continuous_toFun := continuous_of_discreteTopology,
           continuous_invFun := continuous_of_discreteTopology }⟩

/-- Engelking 2.3.12. The set of points of `K × K` with both coordinates rational is countable. -/
theorem sorgenfreyRationalPoints_countable : sorgenfreyRationalPoints.Countable :=
  rationalPoints_countable_aux

/-- Engelking 2.3.12. The set of points of `K × K` with both coordinates rational is dense in `K × K`. -/
theorem sorgenfreyRationalPoints_dense : Dense sorgenfreyRationalPoints :=
  rationalPoints_dense_aux

end Engelking
