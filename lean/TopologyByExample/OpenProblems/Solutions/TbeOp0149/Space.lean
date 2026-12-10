/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0149.Cantor
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Compactness.Compact

/-!
# The double arrow space over a set of binary sequences

For `Y ⊆ ℕ → Bool` we split every point of `Y` of the Cantor cube into a left and a right copy.
Concretely, a point of `Space Y` is an assignment of a bit to each digit `i : ℕ` (these bits form
the *base* point `x` of the Cantor cube) and to each `v ∈ Y` (its *coordinate* at `v`), such that
the coordinate at `v` records whether `v` lies lexicographically below `x`; only at `v = x` is
the coordinate free, and it says whether the point is the right copy of `x`. This is a closed
subset of a compact Hausdorff cube, hence a compact Hausdorff space. It is our coordinate model of
the double arrow space `A(Y)` of Hernández-Gutiérrez, Hrušák and van Mill; the order topology is
never used.

The sets `N p k` (agree with the base of `p` below `k`, and lie on the same side of the base of `p`
when that base is in `Y`) form a neighbourhood base of clopen sets at `p`; away from `p`, `N p k`
is the disjoint union of cones of the base of `p`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology PiNat Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0149

variable (Y : Set Cantor)

/-- The coordinates of the double arrow space: digits and points of `Y`. -/
abbrev Coord := ℕ ⊕ Y

/-- The base point of an assignment of bits to coordinates. -/
def baseOf (p : Coord Y → Bool) : Cantor := fun i ↦ p (.inl i)

/-- The admissible assignments: the coordinate at `v` records the position of `v`. -/
def IsPt (p : Coord Y → Bool) : Prop :=
  ∀ v : Y, (LexLt v.val (baseOf Y p) → p (.inr v) = true) ∧
    (LexLt (baseOf Y p) v.val → p (.inr v) = false)

/-- The double arrow space over `Y`. -/
abbrev Space := {p : Coord Y → Bool // IsPt Y p}

theorem continuous_baseOf : Continuous (baseOf Y) :=
  continuous_pi fun i ↦ continuous_apply (A := fun _ : Coord Y ↦ Bool) (Sum.inl i)

theorem isClosed_isPt : IsClosed {p : Coord Y → Bool | IsPt Y p} := by
  have : {p : Coord Y → Bool | IsPt Y p} = ⋂ v : Y,
      (({p | LexLt v.val (baseOf Y p)}ᶜ ∪ {p | p (.inr v) = true}) ∩
        ({p | LexLt (baseOf Y p) v.val}ᶜ ∪ {p | p (.inr v) = false})) := by
    ext p
    simp only [IsPt, mem_ofPred_eq, mem_iInter, mem_inter_iff, mem_union, mem_compl_iff,
      imp_iff_not_or]
  rw [this]
  refine isClosed_iInter fun v ↦ (IsClosed.union ?_ ?_).inter (IsClosed.union ?_ ?_)
  · exact ((isOpen_lexLt_right v.val).preimage (continuous_baseOf Y)).isClosed_compl
  · exact (isClosed_discrete ({true} : Set Bool)).preimage
      (continuous_apply (A := fun _ : Coord Y ↦ Bool) (Sum.inr v))
  · exact ((isOpen_lexLt_left v.val).preimage (continuous_baseOf Y)).isClosed_compl
  · exact (isClosed_discrete ({false} : Set Bool)).preimage
      (continuous_apply (A := fun _ : Coord Y ↦ Bool) (Sum.inr v))

instance : CompactSpace (Space Y) :=
  isCompact_iff_compactSpace.mp (isClosed_isPt Y).isCompact

variable {Y}

/-- The base point in the Cantor cube. -/
def base (p : Space Y) : Cantor := baseOf Y p.val

/-- The coordinate at a point of `Y`. -/
def coord (p : Space Y) (v : Y) : Bool := p.val (.inr v)

theorem continuous_base : Continuous (base (Y := Y)) :=
  (continuous_baseOf Y).comp continuous_subtypeVal

theorem continuous_coord (v : Y) : Continuous fun p : Space Y ↦ coord p v :=
  (continuous_apply (A := fun _ : Coord Y ↦ Bool) (Sum.inr v)).comp continuous_subtypeVal

/-- Away from the base, a coordinate records the lexicographic position. -/
theorem coord_eq {p : Space Y} {v : Y} (hv : v.val ≠ base p) :
    coord p v = lexB v.val (base p) := by
  rcases lexLt_trichotomy v.val (base p) with h | h | h
  · exact absurd h hv
  · rw [(lexB_eq_true).2 h]
    exact (p.property v).1 h
  · rw [(lexB_eq_false).2 (lexLt_asymm h)]
    exact (p.property v).2 h

/-- Points with the same base and the same coordinate at the base are equal. -/
theorem ext_of {p q : Space Y} (hb : base p = base q)
    (hc : ∀ h : base p ∈ Y, coord p ⟨_, h⟩ = coord q ⟨_, h⟩) : p = q := by
  apply Subtype.ext
  funext c
  rcases c with i | v
  · exact congrFun hb i
  · by_cases hv : v.val = base p
    · have := hc (hv ▸ v.property)
      have e : (⟨base p, hv ▸ v.property⟩ : Y) = v := Subtype.ext hv.symm
      rw [e] at this
      exact this
    · change coord p v = coord q v
      rw [coord_eq hv, coord_eq (hb ▸ hv), hb]

open Classical in
theorem isPt_mk (x : Cantor) (t : Bool) :
    IsPt Y (fun c ↦ match c with
      | .inl i => x i
      | .inr v => if v.val = x then t else lexB v.val x) := by
  intro v
  have hb : baseOf Y (fun c ↦ match c with
      | .inl i => x i
      | .inr v => if v.val = x then t else lexB v.val x) = x := rfl
  rw [hb]
  constructor
  · intro h
    have hne : v.val ≠ x := fun e ↦ lexLt_irrefl x (e ▸ h)
    simp [hne, h]
  · intro h
    have hne : v.val ≠ x := fun e ↦ lexLt_irrefl x (e ▸ h)
    simp [hne, lexLt_asymm h]

open Classical in
/-- The point with base `x`; when `x ∈ Y`, `t` says whether it is the right copy. -/
def mk (x : Cantor) (t : Bool) : Space Y :=
  ⟨fun c ↦ match c with
    | .inl i => x i
    | .inr v => if v.val = x then t else lexB v.val x, isPt_mk x t⟩

@[simp] theorem base_mk (x : Cantor) (t : Bool) : base (mk (Y := Y) x t) = x := rfl

theorem coord_congr {p : Space Y} {v w : Y} (h : v.val = w.val) : coord p v = coord p w := by
  rw [Subtype.ext h]

theorem coord_mk_self {x : Cantor} (t : Bool) (h : x ∈ Y) :
    coord (mk (Y := Y) x t) ⟨x, h⟩ = t := by
  simp [coord, mk]

open Classical in
/-- The side of a point: its coordinate at its own base (`true` if the base is not in `Y`). -/
def side (p : Space Y) : Bool := if h : base p ∈ Y then coord p ⟨_, h⟩ else true

theorem mk_base_side (p : Space Y) : mk (base p) (side p) = p := by
  refine ext_of rfl fun h ↦ ?_
  have h' : base p ∈ Y := h
  change coord (mk (base p) (side p)) ⟨base p, h'⟩ = coord p ⟨base p, h'⟩
  rw [coord_mk_self _ h']
  simp [side, h']

theorem mk_eq_mk_of_not_mem {x : Cantor} (h : x ∉ Y) (t t' : Bool) :
    mk (Y := Y) x t = mk x t' :=
  ext_of rfl fun h' ↦ absurd h' h

theorem side_mk {x : Cantor} (t : Bool) (h : x ∈ Y) : side (mk (Y := Y) x t) = t := by
  simp [side, h, coord_mk_self]

theorem coord_mk_of_eq {x : Cantor} {t : Bool} {v : Y} (h : v.val = x) :
    coord (mk (Y := Y) x t) v = t := by
  simp [coord, mk, h]

theorem coord_mk_of_ne {x : Cantor} {t : Bool} {v : Y} (h : v.val ≠ x) :
    coord (mk (Y := Y) x t) v = lexB v.val x := by
  simp [coord, mk, h]

theorem coord_self_eq_side {p : Space Y} {v : Y} (h : v.val = base p) : coord p v = side p := by
  have hp : base p ∈ Y := h ▸ v.property
  simp only [side, hp, dite_true]
  exact coord_congr h

/-! ### The basic clopen neighbourhoods -/

/-- Agree with the base of `p` below `k`, on the same side of it when it is in `Y`. -/
def N (p : Space Y) (k : ℕ) : Set (Space Y) :=
  {q | base q ∈ cylinder (base p) k ∧ ∀ h : base p ∈ Y, coord q ⟨_, h⟩ = coord p ⟨_, h⟩}

theorem mem_N_self (p : Space Y) (k : ℕ) : p ∈ N p k :=
  ⟨self_mem_cylinder _ _, fun _ ↦ rfl⟩

theorem N_anti (p : Space Y) {k k' : ℕ} (h : k ≤ k') : N p k' ⊆ N p k :=
  fun _ hq ↦ ⟨cylinder_anti _ h hq.1, hq.2⟩

theorem isOpen_N (p : Space Y) (k : ℕ) : IsOpen (N p k) := by
  by_cases hp : base p ∈ Y
  · have : N p k = base ⁻¹' cylinder (base p) k ∩
        (fun q : Space Y ↦ coord q ⟨_, hp⟩) ⁻¹' {coord p ⟨_, hp⟩} := by
      ext q
      simp [N, hp]
    rw [this]
    exact ((isOpen_cylinder (E := fun _ ↦ Bool) _ _).preimage continuous_base).inter
      ((isOpen_discrete _).preimage (continuous_coord _))
  · have : N p k = base ⁻¹' cylinder (base p) k := by
      ext q
      simp [N, hp]
    rw [this]
    exact (isOpen_cylinder (E := fun _ ↦ Bool) _ _).preimage continuous_base

theorem isClosed_N (p : Space Y) (k : ℕ) : IsClosed (N p k) := by
  by_cases hp : base p ∈ Y
  · have : N p k = base ⁻¹' cylinder (base p) k ∩
        (fun q : Space Y ↦ coord q ⟨_, hp⟩) ⁻¹' {coord p ⟨_, hp⟩} := by
      ext q
      simp [N, hp]
    rw [this]
    refine IsClosed.inter ?_ ((isClosed_discrete _).preimage (continuous_coord _))
    rw [cylinder_eq_pi]
    exact (isClosed_set_pi fun i _ ↦ isClosed_discrete _).preimage continuous_base
  · have : N p k = base ⁻¹' cylinder (base p) k := by
      ext q
      simp [N, hp]
    rw [this, cylinder_eq_pi]
    exact (isClosed_set_pi fun i _ ↦ isClosed_discrete _).preimage continuous_base

/-- Coordinates at points outside a cylinder are constant on the cylinder. -/
theorem coord_eq_of_not_mem_cylinder {p q : Space Y} {v : Y} {k : ℕ}
    (hv : v.val ∉ cylinder (base p) k) (hq : base q ∈ cylinder (base p) k) :
    coord q v = coord p v := by
  have h1 : v.val ≠ base p := fun e ↦ hv (e ▸ self_mem_cylinder _ _)
  have h2 : v.val ≠ base q := fun e ↦ hv (e ▸ hq)
  rw [coord_eq h1, coord_eq h2]
  exact lexB_congr (lexLt_congr_right hv hq)

/-- The sets `N p k` form a neighbourhood base at `p`. -/
theorem nhds_basis_N (p : Space Y) : (𝓝 p).HasBasis (fun _ : ℕ ↦ True) (N p) := by
  refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨k, _, hk⟩ ↦ mem_of_superset
    ((isOpen_N p k).mem_nhds (mem_N_self p k)) hk⟩⟩
  rw [nhds_induced, mem_comap] at hU
  obtain ⟨V, hV, hVU⟩ := hU
  rw [nhds_pi, Filter.mem_pi] at hV
  obtain ⟨I, hI, t, ht, hIt⟩ := hV
  let f : Coord Y → ℕ := fun c ↦ match c with
    | .inl i => i + 1
    | .inr v => firstDiff v.val (base p) + 1
  obtain ⟨K, hK⟩ := (hI.image f).bddAbove
  refine ⟨K, trivial, fun q hq ↦ hVU (hIt fun c hc ↦ ?_)⟩
  have hfc : f c ≤ K := hK (mem_image_of_mem f hc)
  have hpc : p.val c ∈ t c := by
    have := ht c
    rw [nhds_discrete, Filter.mem_pure] at this
    exact this
  suffices q.val c = p.val c by rw [this]; exact hpc
  rcases c with i | v
  · exact hq.1 i (by simpa [f] using hfc)
  · by_cases hv : v.val = base p
    · have e : (⟨base p, hv ▸ v.property⟩ : Y) = v := Subtype.ext hv.symm
      have := hq.2 (hv ▸ v.property)
      rw [e] at this
      exact this
    · have hlt : firstDiff v.val (base p) < K := by simpa [f] using hfc
      have hnot : v.val ∉ cylinder (base p) K := fun hm ↦
        absurd ((mem_cylinder_iff_le_firstDiff hv K).1 hm) (not_le.2 hlt)
      exact coord_eq_of_not_mem_cylinder hnot hq.1

/-- A continuity criterion in terms of the basic neighbourhoods. -/
theorem continuousAt_of_N {f : Space Y → Space Y} {p : Space Y}
    (h : ∀ k, ∃ k', ∀ q ∈ N p k', f q ∈ N (f p) k) : ContinuousAt f p := by
  refine ((nhds_basis_N p).tendsto_iff (nhds_basis_N (f p))).2 fun k _ ↦ ?_
  obtain ⟨k', hk'⟩ := h k
  exact ⟨k', trivial, hk'⟩

/-! ### Cones -/

/-- The indices of the cones making up `N p k` away from `p`. -/
def J (p : Space Y) (k : ℕ) : Set ℕ :=
  {j | k ≤ j ∧ ∀ h : base p ∈ Y, base p j = !coord p ⟨_, h⟩}

/-- The points of the space lying over a cone of the base of `p`. -/
def coneSet (p : Space Y) (j : ℕ) : Set (Space Y) := {q | base q ∈ cone (base p) j}

theorem isOpen_coneSet (p : Space Y) (j : ℕ) : IsOpen (coneSet p j) :=
  (isOpen_cone _ _).preimage continuous_base

theorem coord_base_of_mem_coneSet {p q : Space Y} {j : ℕ} (hq : q ∈ coneSet p j)
    (h : base p ∈ Y) : coord q ⟨_, h⟩ = !base p j := by
  have hne : base p ≠ base q := by
    intro e
    have h' : base q ∈ cone (base p) j := hq
    rw [← e] at h'
    exact not_mem_cone_self _ _ h'
  rw [coord_eq hne]
  have := lexLt_of_mem_cone hq
  cases hb : base p j
  · exact lexB_eq_true.2 (this.2 hb)
  · exact lexB_eq_false.2 fun h ↦ absurd (this.1 h) (by simp [hb])

theorem coneSet_subset_N {p : Space Y} {k j : ℕ} (hj : j ∈ J p k) : coneSet p j ⊆ N p k := by
  intro q hq
  refine ⟨cone_subset_cylinder hj.1 hq, fun h ↦ ?_⟩
  rw [coord_base_of_mem_coneSet hq h, hj.2 h, Bool.not_not]

/-- Away from `p`, the set `N p k` is the union of the cones indexed by `J p k`. -/
theorem mem_N_iff {p q : Space Y} {k : ℕ} :
    q ∈ N p k ↔ q = p ∨ ∃ j ∈ J p k, q ∈ coneSet p j := by
  constructor
  · intro hq
    by_cases hb : base q = base p
    · exact Or.inl (ext_of hb fun h ↦
        (coord_congr hb).trans ((hq.2 (hb ▸ h)).trans (coord_congr hb.symm)))
    · right
      refine ⟨firstDiff (base q) (base p), ⟨?_, fun h ↦ ?_⟩, mem_cone_firstDiff hb⟩
      · exact (mem_cylinder_iff_le_firstDiff hb k).1 hq.1
      · have := hq.2 h
        rw [coord_base_of_mem_coneSet (mem_cone_firstDiff hb) h] at this
        rw [← this, Bool.not_not]
  · rintro (rfl | ⟨j, hj, hq⟩)
    · exact mem_N_self _ _
    · exact coneSet_subset_N hj hq

/-- Sequences in `Y` take each value infinitely often. -/
def NoEventuallyConst (Y : Set Cantor) : Prop := ∀ x ∈ Y, ∀ b : Bool, ∀ n, ∃ i, n ≤ i ∧ x i = b

theorem J_infinite (hY : NoEventuallyConst Y) (p : Space Y) (k : ℕ) : (J p k).Infinite := by
  refine Set.infinite_of_forall_exists_gt fun n ↦ ?_
  by_cases h : base p ∈ Y
  · obtain ⟨i, hi, hb⟩ := hY _ h (!coord p ⟨_, h⟩) (max k (n + 1))
    exact ⟨i, ⟨le_of_max_le_left hi, fun _ ↦ hb⟩, by omega⟩
  · exact ⟨max k (n + 1), ⟨le_max_left _ _, fun h' ↦ absurd h' h⟩, by omega⟩

/-- Every neighbourhood of a point contains a cone set. -/
theorem exists_coneSet_subset (hY : NoEventuallyConst Y) {U : Set (Space Y)} {p : Space Y}
    (hU : U ∈ 𝓝 p) : ∃ q j, coneSet q j ⊆ U := by
  obtain ⟨k, -, hk⟩ := (nhds_basis_N p).mem_iff.1 hU
  obtain ⟨j, hj⟩ := (J_infinite hY p k).nonempty
  exact ⟨p, j, (coneSet_subset_N hj).trans hk⟩

/-- Every point of the Cantor cube is a base. -/
theorem mem_coneSet_mk {p : Space Y} {j : ℕ} {x : Cantor} (hx : x ∈ cone (base p) j)
    (t : Bool) : mk x t ∈ coneSet p j := hx

/-- A set of sequences meeting every cone lifts to a dense set. -/
theorem dense_image_mk (hY : NoEventuallyConst Y) {T : Set Cantor}
    (hT : ∀ x j, (T ∩ cone x j).Nonempty) (t : Bool) :
    Dense ((fun x ↦ mk (Y := Y) x t) '' T) := by
  refine dense_iff_inter_open.2 fun U hU ⟨p, hp⟩ ↦ ?_
  obtain ⟨q, j, hqj⟩ := exists_coneSet_subset hY (hU.mem_nhds hp)
  obtain ⟨x, hxT, hx⟩ := hT (base q) j
  exact ⟨mk x t, hqj hx, x, hxT, rfl⟩

/-! ### The coordinate lemma -/

/-- If some point over `v` lies outside `N p k`, the coordinate at `v` is constant on it. -/
theorem coord_const {p : Space Y} {k : ℕ} {v : Y} (hv : ∃ r, base r = v.val ∧ r ∉ N p k)
    {q : Space Y} (hq : q ∈ N p k) : coord q v = coord p v := by
  by_cases hc : v.val ∈ cylinder (base p) k
  · by_cases he : v.val = base p
    · have e : (⟨base p, he ▸ v.property⟩ : Y) = v := Subtype.ext he.symm
      have := hq.2 (he ▸ v.property)
      rw [e] at this
      exact this
    · obtain ⟨r, hr, hrN⟩ := hv
      have hpY : base p ∈ Y := by
        by_contra hpY
        exact hrN ⟨hr ▸ hc, fun h ↦ absurd h hpY⟩
      have hrc : coord r ⟨_, hpY⟩ ≠ coord p ⟨_, hpY⟩ := fun e ↦ hrN ⟨hr ▸ hc, fun _ ↦ e⟩
      have hrv : base p ≠ base r := fun e ↦ he (hr ▸ e.symm)
      rw [coord_eq hrv, hr] at hrc
      rw [coord_eq he]
      -- `t` is the side of `p`; `v` lies on the other side.
      by_cases hqb : base q = base p
      · have hv' : v.val ≠ base q := hqb ▸ he
        rw [coord_eq hv', hqb]
      · have hqc := hq.2 hpY
        rw [coord_eq (Ne.symm hqb)] at hqc
        have hv' : v.val ≠ base q := by
          intro e
          rw [← e] at hqc
          exact hrc hqc
        rw [coord_eq hv']
        rcases lexLt_trichotomy v.val (base p) with h1 | h1 | h1
        · exact absurd h1 he
        · -- `v` below `base p`, so `p` is a right copy, and so is `q`
          have hb : lexB (base p) v.val = false := lexB_eq_false.2 (lexLt_asymm h1)
          have : coord p ⟨_, hpY⟩ = true := by
            rw [hb] at hrc
            simpa using hrc.symm
          rw [this] at hqc
          have hq1 : LexLt (base p) (base q) := lexB_eq_true.1 hqc
          rw [lexB_eq_true.2 h1, lexB_eq_true.2 (lexLt_trans h1 hq1)]
        · have hb : lexB (base p) v.val = true := lexB_eq_true.2 h1
          have : coord p ⟨_, hpY⟩ = false := by
            rw [hb] at hrc
            simpa using hrc.symm
          rw [this] at hqc
          have hq1 : ¬ LexLt (base p) (base q) := lexB_eq_false.1 hqc
          rcases lexLt_trichotomy (base q) (base p) with h2 | h2 | h2
          · exact absurd h2 hqb
          · rw [lexB_eq_false.2 (lexLt_asymm h1),
              lexB_eq_false.2 (lexLt_asymm (lexLt_trans h2 h1))]
          · exact absurd h2 hq1
  · exact coord_eq_of_not_mem_cylinder hc hq.1

/-- The coordinate lemma for two points. -/
theorem coord_const₂ {p : Space Y} {k : ℕ} {v : Y} (hv : ∃ r, base r = v.val ∧ r ∉ N p k)
    {q q' : Space Y} (hq : q ∈ N p k) (hq' : q' ∈ N p k) : coord q v = coord q' v :=
  (coord_const hv hq).trans (coord_const hv hq').symm

/-! ### Separability and non-metrizability -/

/-- The sequences that are eventually `false`. -/
def evZero : Set Cantor := {x | TailEq x fun _ ↦ false}

theorem evZero_meets_cone (x : Cantor) (j : ℕ) : (evZero ∩ cone x j).Nonempty := by
  refine ⟨fun i ↦ if i ≤ j then flip x j i else false, ⟨j + 1, j + 1, fun k ↦ ?_⟩, ?_⟩
  · simp only [show ¬ (j + 1 + k ≤ j) by omega, ite_false]
  · rw [cone_eq_cylinder]
    intro i hi
    simp [Nat.le_of_lt_succ hi]

theorem separableSpace (hY : NoEventuallyConst Y) : SeparableSpace (Space Y) :=
  ⟨⟨_, ((countable_tailClass _).image _), dense_image_mk hY evZero_meets_cone true⟩⟩

/-- A compact second countable space has only countably many clopen sets. -/
theorem countable_clopens (X : Type*) [TopologicalSpace X] [CompactSpace X]
    [SecondCountableTopology X] : {U : Set X | IsClopen U}.Countable := by
  obtain ⟨B, hBc, -, hB⟩ := exists_countable_basis X
  have hsub : {U : Set X | IsClopen U} ⊆ (fun F : Set (Set X) ↦ ⋃₀ F) ''
      {F | F.Finite ∧ F ⊆ B} := by
    intro U hU
    have hcov : U ⊆ ⋃₀ {b ∈ B | b ⊆ U} := fun x hx ↦ by
      obtain ⟨b, hb, hxb, hbU⟩ := hB.exists_subset_of_mem_open hx hU.isOpen
      exact ⟨b, ⟨hb, hbU⟩, hxb⟩
    obtain ⟨F, hF, hFfin, hUF⟩ := hU.isClosed.isCompact.elim_finite_subcover_image
      (b := {b ∈ B | b ⊆ U}) (c := id) (fun b hb ↦ hB.isOpen hb.1) (by
        intro x hx
        obtain ⟨b, hb, hxb⟩ := hcov hx
        exact mem_iUnion₂.2 ⟨b, hb, hxb⟩)
    refine ⟨F, ⟨hFfin, fun b hb ↦ (hF hb).1⟩, subset_antisymm ?_ ?_⟩
    · exact sUnion_subset fun b hb ↦ (hF hb).2
    · intro x hx
      obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.1 (hUF hx)
      exact ⟨b, hb, hxb⟩
  exact ((countable_ofPred_finite_subset hBc).image _).mono (by
    intro U hU
    obtain ⟨F, ⟨h1, h2⟩, h3⟩ := hsub hU
    exact ⟨F, ⟨h1, h2⟩, h3⟩)

theorem not_metrizableSpace (hY : ¬ Y.Countable) : ¬ MetrizableSpace (Space Y) := by
  intro hm
  let _ := metrizableSpaceMetric (Space Y)
  have hc := countable_clopens (Space Y)
  let S : Y → Set (Space Y) := fun v ↦ {q | coord q v = true}
  have hS : ∀ v, IsClopen (S v) := fun v ↦
    ⟨(isClosed_discrete ({true} : Set Bool)).preimage (continuous_coord v),
      (isOpen_discrete ({true} : Set Bool)).preimage (continuous_coord v)⟩
  have hinj : Function.Injective S := by
    intro v w hvw
    by_contra hne
    have hne' : v.val ≠ w.val := fun e ↦ hne (Subtype.ext e)
    rcases lexLt_trichotomy v.val w.val with h | h | h
    · exact hne' h
    · have h1 : mk (Y := Y) w.val false ∈ S v := by
        change coord _ v = true
        rw [coord_eq (by simpa using hne')]
        exact lexB_eq_true.2 h
      rw [hvw] at h1
      have : coord (mk (Y := Y) w.val false) w = false := coord_mk_self false w.property
      simp [S, this] at h1
    · have h1 : mk (Y := Y) v.val false ∈ S w := by
        change coord _ w = true
        rw [coord_eq (by simpa using hne'.symm)]
        exact lexB_eq_true.2 h
      rw [← hvw] at h1
      have : coord (mk (Y := Y) v.val false) v = false := coord_mk_self false v.property
      simp [S, this] at h1
  have : (range S).Countable := hc.mono (by rintro _ ⟨v, rfl⟩; exact hS v)
  have := this.to_subtype
  exact hY (countable_coe_iff.1 (Function.Injective.countable (f := rangeFactorization S)
    fun a b h ↦ hinj (congrArg Subtype.val h)))

end TopologyByExample.OpenProblems.Solutions.TbeOp0149
