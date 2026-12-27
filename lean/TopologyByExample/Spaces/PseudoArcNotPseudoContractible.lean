/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Tactic.TypeStar

/-!
# The pseudo-arc is not pseudo-contractible

A space `X` is *pseudo-contractible* if there are a compact connected space `C`, points
`b, c ∈ C` and a continuous map `H : X × C → X` with `H (·, b)` the identity and `H (·, c)`
constant. We show that the pseudo-arc is not, even allowing `C` to be any compact connected space.
This is a consequence of Sobolewski's characterization of pseudo-contractible chainable continua;
the proof adapts the obstruction of Illanes, *Pseudo-homotopies of the pseudo-arc*, Theorem 3.

* **Interval charts.** Keep both endpoint identities in the stage construction of the arc-like
  maps. Compactness makes two sufficiently short end intervals pull back close to their
  respective endpoints.
* **Folding.** The two endpoint components in opposite truncations are disjoint by hereditary
  indecomposability. Relative clopen neighbourhoods of them support a continuous fold of the
  interval coordinate.
* **The square.** A nonvanishing field pointing out on all four sides of the square of the
  pseudo-arc would descend, at the level of signs, to a forbidden cover of the ordinary square
  (the Brouwer argument for finite cubes).
* **Conclusion.** The folded coordinate produces a diamond on the square. A pseudo-contraction
  would supply a nonvanishing extension of its boundary data
  (`ExtendsNonvanishing.of_connectedSpace`), contradicting the two-dimensional obstruction.
  The two end regions of the interval chart are left unscaled; this can introduce an error of
  twice their width at each fold, which the choice of chart allows.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
The fold and its estimates were generalized by Codex under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.PseudoArcPseudoContraction

open TopologyByExample.PseudoArcConstruction

/-- Retained left endpoint. -/
def p : Space := ⟨(0, 0), zero_mem_carrier⟩

/-- Retained right endpoint. -/
def q : Space := ⟨(1, 0), one_mem_carrier⟩

/-- The two retained endpoints are at distance one. -/
theorem dist_pq : dist p q = 1 := by
  simp [p, q, Subtype.dist_eq, Prod.dist_eq, Real.dist_eq]

/-- An endpoint-preserving version of `PseudoArcConstruction.arc_like`. -/
theorem charts {ε : ℝ} (hε : 0 < ε) :
    ∃ f : C(Space, unitInterval), Surjective f ∧ f p = 0 ∧ f q = 1 ∧
      ∀ x y, f x = f y → dist x y < ε := by
  obtain ⟨n, hn⟩ := exists_metricCrooked hε
  let S := stage n
  refine ⟨S.intervalMap, S.surjective_intervalMap, S.intervalMap_zero,
    S.intervalMap_one, fun x y h => ?_⟩
  obtain ⟨i, hx, hy⟩ := S.intervalMap_fiber_link (iInter_subset _ n) h
  exact hn.hasMesh i x.val hx y.val hy

/-- The chart is fine even for pairs whose coordinates differ by a small amount.
Reserve two small end regions at a distance at least half a unit from one another. -/
theorem fine {δ : ℝ} (hδ : 0 < δ) :
    ∃ (u : Space → ℝ) (a : ℝ), Continuous u ∧ u p = 0 ∧ u q = 1 ∧
      0 < a ∧ a < 1 - a ∧ (∀ x, u x ∈ Icc (0 : ℝ) 1) ∧
      (∀ x y, |u x - u y| ≤ 4 * a → dist x y < δ) ∧
      ∀ x y, u x = 1 - a → u y = a → 1 / 2 ≤ dist x y := by
  let ε := min δ (1 / 4)
  have hε : 0 < ε := lt_min hδ (by norm_num)
  obtain ⟨f, _, hp, hq, hs⟩ := charts hε
  let u : Space → ℝ := fun x => (f x : ℝ)
  have hu : Continuous u := continuous_subtypeVal.comp f.continuous
  have hu0 : u p = 0 := by simp [u, hp]
  have hu1 : u q = 1 := by simp [u, hq]
  let T := {z : Space × Space | ε ≤ dist z.1 z.2}
  have ht : IsClosed T := isClosed_le continuous_const (continuous_fst.dist continuous_snd)
  have hfar (z) (hz : z ∈ T) : 0 < |u z.1 - u z.2| :=
    abs_pos.mpr (sub_ne_zero.mpr fun he => (hs z.1 z.2 (Subtype.ext he)).not_ge hz)
  obtain ⟨r, hr, hr'⟩ := exists_pos_forall_le_of_isCompact ht.isCompact
    (((hu.comp continuous_fst).sub (hu.comp continuous_snd)).abs) hfar
  obtain ⟨a, ha, ha'⟩ := exists_between (lt_min (show 0 < r / 4 by positivity)
    (show (0 : ℝ) < 1 / 2 by norm_num))
  obtain ⟨har, ha2⟩ := lt_min_iff.mp ha'
  have near (x y) (h : |u x - u y| ≤ 4 * a) : dist x y < ε := by
    by_contra! h'
    have h'' : r ≤ |u x - u y| := hr' (x, y) h'
    linarith
  refine ⟨u, a, hu, hu0, hu1, ha, by linarith, fun x => (f x).property, fun x y h =>
    (near x y h).trans_le (min_le_left _ _), fun x y hx hy => ?_⟩
  have hxp : dist x q < 1 / 4 :=
    (near x q (by rw [abs_le]; constructor <;> linarith)).trans_le (min_le_right _ _)
  have hyp : dist y p < 1 / 4 :=
    (near y p (by rw [abs_le]; constructor <;> linarith)).trans_le (min_le_right _ _)
  linarith [dist_triangle p y q, dist_triangle y x q, dist_comm y p, dist_comm x y, dist_pq]

/-- A single scale works for every parameter, by compactness. -/
theorem uniform_scale {C : Type*} [TopologicalSpace C] [CompactSpace C] (H : Space × C → Space)
    (hH : Continuous H) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x y : Space, dist x y < δ →
      ∀ c, dist (H (x, c)) (H (y, c)) < 1 / 2 := by
  let bad := {z : (Space × Space) × C |
    1 / 2 ≤ dist (H (z.1.1, z.2)) (H (z.1.2, z.2))}
  have hbad : IsClosed bad := isClosed_le continuous_const (by fun_prop)
  have hc := hbad.isCompact.image continuous_fst
  have hn : ∀ z ∈ Prod.fst '' bad, 0 < dist z.1 z.2 := by
    rintro _ ⟨⟨⟨x, y⟩, c⟩, hz, rfl⟩
    change 0 < dist x y
    apply dist_pos.mpr
    rintro rfl
    norm_num [bad] at hz
  obtain ⟨δ, hd, hmin⟩ :=
    exists_pos_forall_le_of_isCompact hc (continuous_fst.dist continuous_snd) hn
  refine ⟨δ, hd, fun x y h c => lt_of_not_ge fun hk => ?_⟩
  exact h.not_ge (hmin (x, y) ⟨((x, y), c), hk, rfl⟩)

private def component (L : Set Space) (x : L) :=
  (Subtype.val : L → Space) '' connectedComponent x

private theorem compact_component {L : Set Space} (hL : IsClosed L) (x : L) :
    IsCompact (component L x) := by
  have : CompactSpace L := isCompact_iff_compactSpace.mp hL.isCompact
  exact isClosed_connectedComponent.isCompact.image continuous_subtypeVal

private theorem avoid {L K : Set Space} (hL : IsClosed L) (x : L)
    (hK : IsClosed K) (h : Disjoint K (component L x)) :
    ∃ A : Set Space, IsClosed A ∧ x.val ∈ A ∧ A ⊆ L ∧
      frontier A ⊆ frontier L ∧ Disjoint K A := by
  have : CompactSpace L := isCompact_iff_compactSpace.mp hL.isCompact
  have hd : Disjoint ((Subtype.val : L → Space) ⁻¹' K) (connectedComponent x) :=
    disjoint_left.mpr fun y hy hc => disjoint_left.mp h hy ⟨y, hc, rfl⟩
  rw [connectedComponent_eq_iInter_isClopen] at hd
  obtain ⟨I, hI⟩ := (hK.preimage
    (show Continuous (Subtype.val : L → Space) from continuous_subtypeVal)).isCompact
    |>.elim_finite_subfamily_closed (fun s : {s : Set L // IsClopen s ∧ x ∈ s} => s.val)
      (fun s : {s : Set L // IsClopen s ∧ x ∈ s} => s.property.1.1) hd
  let V := ⋂ s ∈ I, s.val
  have hv : IsClopen V := isClopen_biInter_finset fun s _ => s.property.1
  have hx : x ∈ V := mem_iInter₂.mpr fun s _ => s.property.2
  let A := (Subtype.val : L → Space) '' V
  have ha : IsClosed A := hL.isClosedMap_subtypeVal V hv.1
  have hl : A ⊆ L := by rintro _ ⟨y, _, rfl⟩; exact y.property
  refine ⟨A, ha, ⟨x, hx, rfl⟩, hl, ?_, disjoint_left.mpr ?_⟩
  · obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp hv.2
    intro y hy
    refine ⟨subset_closure (hl (ha.frontier_subset hy)), fun hi => hy.2 ?_⟩
    have hs : U ∩ interior L ⊆ A :=
      fun z hz => ⟨⟨z, interior_subset hz.2⟩, he ▸ hz.1, rfl⟩
    refine interior_maximal hs (hu.inter isOpen_interior) ⟨?_, hi⟩
    obtain ⟨z, hz, rfl⟩ := ha.frontier_subset hy
    exact show z ∈ Subtype.val ⁻¹' U by rwa [he]
  · rintro _ hy ⟨z, hz, rfl⟩
    exact disjoint_left.mp hI hy hz

private theorem opposite_pieces {p q : Space} {L R : Set Space} (hL : IsClosed L) (hR : IsClosed R)
    (hp : p ∈ L) (hq : q ∈ R) (hpr : p ∉ R) (hql : q ∉ L) :
    ∃ A B : Set Space, IsClosed A ∧ IsClosed B ∧ p ∈ A ∧ q ∈ B ∧ A ⊆ L ∧ B ⊆ R ∧
      frontier A ⊆ frontier L ∧ frontier B ⊆ frontier R ∧ Disjoint A B := by
  let x : L := ⟨p, hp⟩
  let y : R := ⟨q, hq⟩
  have hcx := compact_component hL x
  have hcy := compact_component hR y
  have h : Disjoint (component R y) (component L x) := by
    refine disjoint_left.mpr fun z hz hw => ?_
    rcases hasNestedSubcontinua _ _ hcy
      (isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn)
      hcx (isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn)
      ⟨z, hz, hw⟩ with h | h
    · obtain ⟨w, _, he⟩ := h (show q ∈ component R y from ⟨y, mem_connectedComponent, rfl⟩)
      exact hql (he ▸ w.property)
    · obtain ⟨w, _, he⟩ := h (show p ∈ component L x from ⟨x, mem_connectedComponent, rfl⟩)
      exact hpr (he ▸ w.property)
  obtain ⟨A, ha, hpa, hal, hfa, hd⟩ := avoid hL x hcy.isClosed h
  obtain ⟨B, hb, hqb, hbr, hfb, hab⟩ := avoid hR y ha hd.symm
  exact ⟨A, B, ha, hb, hpa, hqb, hal, hbr, hfa, hfb, hab⟩

/-- The outer arms of the fold are increasing, the middle arm decreasing.
The formulas meet along the two specified levels. -/
theorem fold {p q : Space} (u : Space → ℝ) (hu : Continuous u) (hp : u p = 0) (hq : u q = 1)
    (a : ℝ) (ha : 0 < a) (ha' : a < 1 - a) :
    ∃ v : Space → ℝ, Continuous v ∧ v p = 0 ∧ v q = 3 - 4 * a ∧
      ∀ x, (v x = u x ∧ u x ≤ 1 - a) ∨ v x = 2 - 2 * a - u x ∨
        (v x = 2 - 4 * a + u x ∧ a ≤ u x) := by
  classical
  let L := {x | u x ≤ 1 - a}
  let R := {x | a ≤ u x}
  have hl : IsClosed L := isClosed_le hu continuous_const
  have hr : IsClosed R := isClosed_le continuous_const hu
  obtain ⟨A, B, hA, hB, hpa, hqb, hal, hbr, hfa, hfb, hab⟩ :=
    opposite_pieces (p := p) (q := q) hl hr (by change u p ≤ 1 - a; linarith)
      (by change a ≤ u q; linarith) (by change ¬ a ≤ u p; linarith)
      (by change ¬ u q ≤ 1 - a; linarith)
  let w := B.piecewise (fun x => 2 - 4 * a + u x) (fun x => 2 - 2 * a - u x)
  have hw : Continuous w := by
    refine continuous_piecewise ?_ (continuous_const.add hu).continuousOn
      (continuous_const.sub hu).continuousOn
    intro x hx
    have h : a ≤ u x := hr.frontier_subset (hfb hx)
    have he : u x = a := le_antisymm (le_of_not_gt fun h' => (hfb hx).2
      (interior_maximal (fun _ h => le_of_lt h) (isOpen_lt continuous_const hu) h')) h
    linarith
  let v := A.piecewise u w
  have hv : Continuous v := by
    refine continuous_piecewise ?_ hu.continuousOn hw.continuousOn
    intro x hx
    have h : u x ≤ 1 - a := hl.frontier_subset (hfa hx)
    have he : u x = 1 - a := le_antisymm h (le_of_not_gt fun h' => (hfa hx).2
      (interior_maximal (fun _ h => le_of_lt h) (isOpen_lt hu continuous_const) h'))
    have hx' := disjoint_left.mp hab (hA.frontier_subset hx)
    simp only [w, piecewise_eq_of_notMem _ _ _ hx']
    linarith
  refine ⟨v, hv, by simp [v, hpa, hp], ?_, ?_⟩
  · have hn : q ∉ A := disjoint_right.mp hab hqb
    simp [v, hn, w, hqb, hq]
    ring
  · intro x
    by_cases hx : x ∈ A
    · exact Or.inl ⟨by simp [v, hx], hal hx⟩
    by_cases hy : x ∈ B
    · exact Or.inr (Or.inr ⟨by simp [v, w, hx, hy], hbr hy⟩)
    · exact Or.inr (Or.inl (by simp [v, w, hx, hy]))

private abbrev I₂ := Fin 2 → unitInterval

private theorem crossing (A B : Fin 2 → Set I₂)
    (hA : ∀ i, IsClosed (A i)) (hB : ∀ i, IsClosed (B i))
    (hc : ∀ i x, x ∈ A i ∨ x ∈ B i)
    (hr : ∀ i (x : I₂), x i = 1 → x ∈ A i)
    (hl : ∀ i (x : I₂), x i = 0 → x ∈ B i) :
    ∃ x, ∀ i, x ∈ A i ∩ B i := by
  let d := fun (i : Fin 2) (x : I₂) => Metric.infDist x (A i) - Metric.infDist x (B i)
  have hd (i) : Continuous (d i) :=
    (Metric.continuous_infDist_pt _).sub (Metric.continuous_infDist_pt _)
  let f := fun (x : I₂) i => Set.projIcc (0 : ℝ) 1 zero_le_one ((x i : ℝ) + d i x)
  have hf : Continuous f := continuous_pi fun i => continuous_projIcc.comp
    ((continuous_subtypeVal.comp (continuous_apply i)).add (hd i))
  obtain ⟨x, hx⟩ := (TopologyByExample.PolishSpaces.fixedPointProperty_fin_unitInterval 2).out f hf
  refine ⟨x, fun i => ?_⟩
  have he : (f x i : ℝ) = (x i : ℝ) := congrArg (fun y : I₂ => (y i : ℝ)) hx
  simp only [f, coe_projIcc] at he
  constructor
  · by_contra hn
    have h1 : (x i : ℝ) < 1 :=
      lt_of_le_of_ne (x i).property.2 fun h => hn (hr i x (Subtype.ext h))
    have ha : (A i).Nonempty := ⟨fun _ => 1, hr i _ rfl⟩
    have hd' : 0 < d i x := by
      simp only [d, Metric.infDist_zero_of_mem ((hc i x).resolve_left hn), sub_zero]
      exact ((hA i).notMem_iff_infDist_pos ha).mp hn
    exact he.symm.not_lt (lt_max_of_lt_right (lt_min h1 (lt_add_of_pos_right _ hd')))
  · by_contra hn
    have h0 : 0 < (x i : ℝ) :=
      lt_of_le_of_ne (x i).property.1 fun h => hn (hl i x (Subtype.ext h.symm))
    have hb : (B i).Nonempty := ⟨fun _ => 0, hl i _ rfl⟩
    have hd' : d i x < 0 := by
      simp only [d, Metric.infDist_zero_of_mem ((hc i x).resolve_right hn), zero_sub, neg_lt_zero]
      exact ((hB i).notMem_iff_infDist_pos hb).mp hn
    exact he.not_lt (max_lt h0 (min_lt_of_right_lt (add_lt_of_neg_right _ hd')))

/-- A continuous vector field on the pseudo-arc square cannot avoid zero while
pointing outwards on the four endpoint sides. -/
theorem square (F : (Fin 2 → Space) → Fin 2 → ℝ) (hF : Continuous F) (hn : ∀ x, F x ≠ 0)
    (hl : ∀ x i, x i = p → F x i < 0) (hr : ∀ x i, x i = q → 0 < F x i) : False := by
  obtain ⟨r, hpos, hbound⟩ := exists_pos_forall_le_of_isCompact isCompact_univ hF.norm
    (fun x _ => norm_pos_iff.mpr (hn x))
  obtain ⟨δ, hd, ht⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hF) r hpos
  obtain ⟨f, hf, hp, hq, hsmall⟩ := charts hd
  let π : (Fin 2 → Space) → I₂ := fun x i => f (x i)
  have hπ : IsClosedMap π :=
    (continuous_pi fun i => f.continuous.comp (continuous_apply i)).isClosedMap
  have hs : Surjective π := by
    intro x
    choose y hy using fun i => hf (x i)
    exact ⟨y, funext hy⟩
  let A := fun i => π '' {x | 0 ≤ F x i}
  let B := fun i => π '' {x | F x i ≤ 0}
  have hc (i) : Continuous (fun x => F x i) := (continuous_apply i).comp hF
  have hA (i) : IsClosed (A i) := hπ _ (isClosed_le continuous_const (hc i))
  have hB (i) : IsClosed (B i) := hπ _ (isClosed_le (hc i) continuous_const)
  have hab (i x) : x ∈ A i ∨ x ∈ B i := by
    obtain ⟨y, rfl⟩ := hs x
    exact (le_total 0 (F y i)).imp (fun h => ⟨y, h, rfl⟩) (fun h => ⟨y, h, rfl⟩)
  have hface (i : Fin 2) (x : I₂) (z : Space) (hz : x i = f z) :
      ∃ y : Fin 2 → Space, y i = z ∧ π y = x := by
    obtain ⟨y, rfl⟩ := hs x
    refine ⟨update y i z, update_self .., ?_⟩
    ext j : 1
    by_cases hij : j = i
    · subst j
      simpa [π] using hz.symm
    · simp [π, hij]
  have hright (i) (x : I₂) (hx : x i = 1) : x ∈ A i := by
    obtain ⟨y, hy, he⟩ := hface i x q (hx.trans hq.symm)
    exact ⟨y, (hr y i hy).le, he⟩
  have hleft (i) (x : I₂) (hx : x i = 0) : x ∈ B i := by
    obtain ⟨y, hy, he⟩ := hface i x p (hx.trans hp.symm)
    exact ⟨y, (hl y i hy).le, he⟩
  obtain ⟨w, hw⟩ := crossing A B hA hB hab hright hleft
  obtain ⟨x, hx⟩ := hs w
  have hclose (i : Fin 2) (y) (hy : π y = w) : |F x i - F y i| < r := by
    have he := hx.trans hy.symm
    have hxy := (dist_pi_lt_iff hd).mpr (fun j => hsmall (x j) (y j) (congrFun he j))
    exact (Real.dist_eq _ _).symm.trans_lt ((dist_pi_lt_iff hpos).mp (ht hxy) i)
  apply (hbound x (mem_univ _)).not_gt
  rw [pi_norm_lt_iff hpos]
  intro i
  obtain ⟨⟨y, hy, hy'⟩, ⟨z, hz, hz'⟩⟩ := hw i
  change 0 ≤ F y i at hy
  change F z i ≤ 0 at hz
  rw [Real.norm_eq_abs, abs_lt]
  constructor <;> linarith [(abs_lt.mp (hclose i y hy')).1, (abs_lt.mp (hclose i z hz')).2]

/-- The three possible branches of the fold at chart value `t`. -/
def Arm (a t z : ℝ) : Prop :=
  (z = t ∧ t ≤ 1 - a) ∨ z = 2 - 2 * a - t ∨ (z = 2 - 4 * a + t ∧ a ≤ t)

private theorem first_arm {a t z : ℝ} (ha : 0 < a) (ht : t ∈ Icc (0 : ℝ) 1)
    (h : Arm a t z) (hz : |z - (1 - a)| ≤ 1 - 2 * a) :
    |t - (1 - a - |z - (1 - a)|)| ≤ 2 * a := by
  have h1 := ht.2
  have h2 := (abs_le.mp hz).2
  rw [abs_le]
  rcases h with ⟨h, h'⟩ | h | ⟨h, h'⟩ <;>
    rcases le_total 0 (z - (1 - a)) with he | he
  all_goals
    first | rw [abs_of_nonneg he] | rw [abs_of_nonpos he]
    constructor <;> linarith

private theorem second_arm {a t z : ℝ} (ha : 0 < a) (ht : t ∈ Icc (0 : ℝ) 1)
    (h : Arm a t z) (hz : |z - (2 - 3 * a)| ≤ 1 - 2 * a) :
    |t - (a + |z - (2 - 3 * a)|)| ≤ 2 * a := by
  have h1 := ht.1
  have h2 := (abs_le.mp hz).1
  rw [abs_le]
  rcases h with ⟨h, h'⟩ | h | ⟨h, h'⟩ <;>
    rcases le_total 0 (z - (2 - 3 * a)) with he | he
  all_goals
    first | rw [abs_of_nonneg he] | rw [abs_of_nonpos he]
    constructor <;> linarith

/-- On the boundary diamond, the two chart values differ by at most four end widths. -/
theorem diamond {a : ℝ} {u v : Space → ℝ} (ha : 0 < a)
    (hu : ∀ x, u x ∈ Icc (0 : ℝ) 1) (hv : ∀ x, Arm a (u x) (v x)) (x y : Space)
    (h : |v x - (1 - a)| + |v y - (2 - 3 * a)| = 1 - 2 * a) :
    |u x - u y| ≤ 4 * a := by
  have hx := abs_le.mp (first_arm ha (hu x) (hv x)
    (by linarith [abs_nonneg (v y - (2 - 3 * a))]))
  have hy := abs_le.mp (second_arm ha (hu y) (hv y)
    (by linarith [abs_nonneg (v x - (1 - a))]))
  rw [abs_le]
  constructor <;> linarith

/-- The centre of the diamond forces the two chart values to be the two turning levels. -/
theorem center {a : ℝ} {u v : Space → ℝ} (ha : a < 1 - a)
    (hv : ∀ x, Arm a (u x) (v x)) {x y : Space} (hx : v x = 1 - a)
    (hy : v y = 2 - 3 * a) : u x = 1 - a ∧ u y = a := by
  constructor
  · rcases hv x with ⟨h, h'⟩ | h | ⟨h, h'⟩ <;> linarith
  · rcases hv y with ⟨h, h'⟩ | h | ⟨h, h'⟩ <;> linarith

private abbrev Box := Fin 2 → Space
private abbrev Plane := Fin 2 → ℝ

/-- No continuous `H : P × C → P`, with `C` compact and connected, joins the identity of the
pseudo-arc `P` (at `b`) to a constant map (at `c`). -/
theorem false_of_pseudoContraction {C : Type*} [TopologicalSpace C] [CompactSpace C]
    [ConnectedSpace C] {H : Space × C → Space} (hH : Continuous H) (b c : C) (z : Space)
    (hb : ∀ x, H (x, b) = x) (hc : ∀ x, H (x, c) = z) : False := by
  obtain ⟨δ, hδ, hscale⟩ := uniform_scale H hH
  obtain ⟨u, a, hu, hup, huq, ha, ha', huI, hnear, hfar⟩ := fine hδ
  obtain ⟨v, hv, hvp, hvq, harms⟩ := fold u hu hup huq a ha ha'
  let d : Plane := ![1 - a, 2 - 3 * a]
  let r := 1 - 2 * a
  have hr : 0 < r := by unfold r; linarith
  have hd (i : Fin 2) : r < d i ∧ d i + r < 3 - 4 * a := by
    fin_cases i <;> simp [r, d] <;> constructor <;> linarith
  let E := fun (w : Box × C) (i : Fin 2) => v (H (w.1 i, w.2)) - d i
  have he : Continuous E := continuous_pi fun i => by unfold E; fun_prop
  let V := fun (x : Box) => E (x, b)
  have hV : Continuous V := he.comp (continuous_id.prodMk continuous_const)
  have hval (x : Box) (i : Fin 2) : V x i = v (x i) - d i := by simp [V, E, hb]
  let ρ := fun (x : Box) => |V x 0| + |V x 1|
  have hρ : Continuous ρ := by unfold ρ; fun_prop
  have hle (x : Box) (i : Fin 2) : |V x i| ≤ ρ x := by
    rw [show ρ x = |V x 0| + |V x 1| from rfl]
    fin_cases i
    · exact le_add_of_nonneg_right (abs_nonneg _)
    · exact le_add_of_nonneg_left (abs_nonneg _)
  let S := {x : Box | ρ x = r}
  have hS : IsClosed S := isClosed_eq hρ continuous_const
  have hne (x : Box) (hx : x ∈ S) (t : C) : E (x, t) ≠ 0 := by
    intro h
    have h0 : v (H (x 0, t)) = 1 - a := sub_eq_zero.mp (congrFun h 0)
    have h1 : v (H (x 1, t)) = 2 - 3 * a := sub_eq_zero.mp (congrFun h 1)
    obtain ⟨h0', h1'⟩ := center (u := u) ha' harms h0 h1
    have hxy : |u (x 0) - u (x 1)| ≤ 4 * a := by
      apply diamond ha huI (v := v) harms
      change |V x 0| + |V x 1| = r at hx
      rw [hval, hval] at hx
      exact hx
    exact (hscale _ _ (hnear _ _ hxy) t).not_ge (hfar _ _ h0' h1')
  have hend : ExtendsNonvanishing S (fun x => E (x, c)) := by
    refine ⟨_, he.comp (continuous_id.prodMk continuous_const), ?_, fun _ _ => rfl⟩
    intro x h
    have h0 : v (H (x 0, c)) = 1 - a := sub_eq_zero.mp (congrFun h 0)
    have h1 : v (H (x 1, c)) = 2 - 3 * a := sub_eq_zero.mp (congrFun h 1)
    rw [hc] at h0 h1
    linarith
  obtain ⟨W, hw, hn, heq⟩ := ExtendsNonvanishing.of_connectedSpace hS E he hne b c hend
  let F := fun x => if ρ x ≤ r then W x else V x
  have hF : Continuous F := hw.if_le hV hρ continuous_const fun _ h => heq h
  have hnonzero (x) : F x ≠ 0 := by
    unfold F
    split
    · exact hn x
    · rename_i h
      intro hzero
      have : ρ x = 0 := by simp [ρ, hzero]
      exact h (this.trans_le hr.le)
  refine square F hF hnonzero ?_ ?_
  · intro x i hi
    have H : V x i = 0 - d i := by rw [hval, hi, hvp]
    have hout : ¬ ρ x ≤ r := by linarith [hle x i, (hd i).1, neg_le_abs (V x i)]
    simp only [F, ite_eq_right hout, H]
    linarith [(hd i).1]
  · intro x i hi
    have H : V x i = 3 - 4 * a - d i := by rw [hval, hi, hvq]
    have hout : ¬ ρ x ≤ r := by linarith [hle x i, (hd i).2, le_abs_self (V x i)]
    simp only [F, ite_eq_right hout, H]
    linarith [(hd i).2]

end TopologyByExample.PseudoArcPseudoContraction

namespace TopologyByExample.PseudoArcConstruction

/-- **The pseudo-arc is not pseudo-contractible.** There are no compact connected space `C`,
points `a, b ∈ C`, point `x₀` of the pseudo-arc and continuous map `F : P × C → P` with
`F (·, a)` the identity and `F (·, b)` constantly `x₀`. -/
theorem not_pseudoContractible :
    ¬ ∃ (C : Type) (_ : TopologicalSpace C) (a b : C) (x₀ : Space) (F : Space × C → Space),
      CompactSpace C ∧ ConnectedSpace C ∧ Continuous F ∧ (∀ x, F (x, a) = x) ∧
        ∀ x, F (x, b) = x₀ := by
  rintro ⟨C, _, a, b, x₀, F, _, _, hF, ha, hb⟩
  exact PseudoArcPseudoContraction.false_of_pseudoContraction hF a b x₀ ha hb

end TopologyByExample.PseudoArcConstruction
