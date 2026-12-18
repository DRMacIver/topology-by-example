/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWWildAttach
import TopologyByExample.Spaces.CWWildWedge
import Mathlib.Tactic.Lemma

/-!
# `TopologyByExample.Spaces.CWWildTwins`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CWWildPrism
section _Consolidated_001

/-!
# Marked vertices on the ends of a cylinder

Prisms over the cells of a finite CW-complex, together with copies of the cells
at both ends, give a cell structure containing the two copies of each vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function Metric Filter
open scoped unitInterval

namespace TopologyByExample.Wild.Prism

variable {X : Type} [TopologicalSpace X] (a : CWComplex (univ : Set X))

private def endPt (b : Bool) : I := if b then 1 else 0

private def param (x : ℝ) : I := projIcc 0 1 zero_le_one ((x + 1) / 2)

private lemma param_val (x : I) : param (2 * x.val - 1) = x := by
  rw [param, show (2 * x.val - 1 + 1) / 2 = x.val by ring,
    projIcc_of_mem zero_le_one x.property]

private def tail {n : ℕ} (v : Fin (n + 1) → ℝ) (i : Fin n) := v i.succ

private lemma split_lt {n : ℕ} (v : Fin (n + 1) → ℝ) :
    v ∈ ball 0 1 ↔ |v 0| < 1 ∧ tail v ∈ ball 0 1 := by
  simp only [mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one, Real.norm_eq_abs, tail]
  exact Fin.forall_fin_succ

private lemma split_le {n : ℕ} (v : Fin (n + 1) → ℝ) :
    v ∈ closedBall 0 1 ↔ |v 0| ≤ 1 ∧ tail v ∈ closedBall 0 1 := by
  simp only [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one,
    Real.norm_eq_abs, tail]
  exact Fin.forall_fin_succ

private lemma interior {n : ℕ} {v : Fin (n + 1) → ℝ} (hv : v ∈ ball 0 1) :
    0 < param (v 0) ∧ param (v 0) < 1 ∧ 2 * (param (v 0)).val - 1 = v 0 := by
  obtain ⟨hl, hr⟩ := abs_lt.mp ((split_lt v).mp hv).1
  have hm : (v 0 + 1) / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  rw [param, projIcc_of_mem zero_le_one hm]
  exact ⟨show 0 < (v 0 + 1) / 2 by linarith, show (v 0 + 1) / 2 < 1 by linarith,
    by dsimp; ring⟩

private def ends (n : ℕ) (b : Bool) (i : a.cell n) :
    PartialEquiv (Fin n → ℝ) (X × I) where
  toFun v := (a.map n i v, endPt b)
  invFun z := (a.map n i).symm z.1
  source := ball 0 1
  target := (a.map n i).target ×ˢ {endPt b}
  map_source' _ hv := ⟨(a.map n i).map_source (by rwa [a.source_eq]), rfl⟩
  map_target' _ hz := by rw [← a.source_eq n i]; exact (a.map n i).map_target hz.1
  left_inv' _ hv := (a.map n i).left_inv (by rwa [a.source_eq])
  right_inv' z hz := Prod.ext ((a.map n i).right_inv hz.1) (Eq.symm hz.2)

private def slab (n : ℕ) (i : a.cell n) : PartialEquiv (Fin (n + 1) → ℝ) (X × I) where
  toFun v := (a.map n i (tail v), param (v 0))
  invFun z := Fin.cons (2 * z.2.val - 1) ((a.map n i).symm z.1)
  source := ball 0 1
  target := (a.map n i).target ×ˢ Ioo 0 1
  map_source' v hv := by
    obtain ⟨hl, hr, _⟩ := interior hv
    refine ⟨(a.map n i).map_source ?_, hl, hr⟩
    rw [a.source_eq]
    exact ((split_lt v).mp hv).2
  map_target' z hz := by
    rw [split_lt]
    constructor
    · have h₀ : 0 < z.2.val := hz.2.1
      have h₁ : z.2.val < 1 := hz.2.2
      rw [Fin.cons_zero]
      exact abs_lt.mpr ⟨by linarith, by linarith⟩
    · have h := (a.map n i).map_target hz.1
      rw [a.source_eq] at h
      exact h
  left_inv' v hv := by
    have h : tail v ∈ (a.map n i).source := by rw [a.source_eq]; exact ((split_lt v).mp hv).2
    rw [(a.map n i).left_inv h, (interior hv).2.2]
    ext j
    cases j using Fin.cases with
    | zero => simp only [Fin.cons_zero]
    | succ j => simp only [Fin.cons_succ, tail]
  right_inv' z hz := by
    simp only [Fin.cons_zero, param_val]
    exact Prod.ext ((a.map n i).right_inv hz.1) rfl

private abbrev cells (n : ℕ) := (Bool × a.cell n) ⊕ (match n with
  | 0 => Empty
  | m + 1 => a.cell m)

private def cell : (n : ℕ) → cells a n → PartialEquiv (Fin n → ℝ) (X × I)
  | n, .inl (b, i) => ends a n b i
  | 0, .inr e => nomatch e
  | n + 1, .inr i => slab a n i

private theorem cont (n : ℕ) (i : cells a n) :
    ContinuousOn (cell a n i) (closedBall 0 1) := by
  match n, i with
  | n, .inl (b, j) => exact (a.continuousOn n j).prodMk continuousOn_const
  | 0, .inr e => nomatch e
  | n + 1, .inr j =>
    have ht : Continuous (tail (n := n)) := continuous_pi fun k ↦ continuous_apply _
    have hp : Continuous (fun v : Fin (n + 1) → ℝ ↦ param (v 0)) := by unfold param; fun_prop
    exact ((a.continuousOn n j).comp ht.continuousOn
      fun v hv ↦ ((split_le v).mp hv).2).prodMk hp.continuousOn

private theorem cont_inv (n : ℕ) (i : cells a n) :
    ContinuousOn (cell a n i).symm (cell a n i).target := by
  match n, i with
  | n, .inl (b, j) =>
    exact (a.continuousOn_symm n j).comp continuous_fst.continuousOn fun _ hz ↦ hz.1
  | 0, .inr e => nomatch e
  | n + 1, .inr j =>
    refine continuousOn_pi.mpr fun k ↦ ?_
    cases k using Fin.cases with
    | zero =>
      change ContinuousOn (fun z : X × I ↦ 2 * z.2.val - 1) _
      fun_prop
    | succ k =>
      change ContinuousOn (fun z : X × I ↦ (a.map n j).symm z.1 k) _
      exact (continuous_apply k).comp_continuousOn
        ((a.continuousOn_symm n j).comp continuous_fst.continuousOn fun _ hz ↦ hz.1)

private theorem mixed (n m : ℕ) (b : Bool) (i : a.cell n) (j : a.cell m) :
    Disjoint (ends a n b i '' ball 0 1) (slab a m j '' ball 0 1) := by
  apply Set.disjoint_left.mpr
  rintro _ ⟨v, _, rfl⟩ ⟨w, hw, he⟩
  have h : param (w 0) = endPt b := congrArg Prod.snd he
  cases b
  · exact (interior hw).1.ne' h
  · exact (interior hw).2.1.ne h

private theorem unique_cell {n m : ℕ} {i : a.cell n} {j : a.cell m}
    {v : Fin n → ℝ} {w : Fin m → ℝ} (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1)
    (he : a.map n i v = a.map m j w) : (⟨n, i⟩ : Σ k, a.cell k) = ⟨m, j⟩ := by
  by_contra h
  exact Set.disjoint_left.mp (a.pairwiseDisjoint' (mem_univ _) (mem_univ _) h)
    ⟨v, hv, he⟩ ⟨w, hw, rfl⟩

private theorem disj :
    (univ : Set (Σ n, cells a n)).PairwiseDisjoint
      (fun c ↦ cell a c.1 c.2 '' ball 0 1) := by
  rintro ⟨n, i⟩ _ ⟨m, j⟩ _ hne
  match n, i, m, j with
  | n, .inl (b, i), m, .inl (c, j) =>
    apply Set.disjoint_left.mpr
    rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
    have h : endPt c = endPt b := congrArg Prod.snd he
    have heq : c = b := by cases b <;> cases c <;> simp_all [endPt]
    subst c
    have hc := unique_cell a (i := j) (j := i) hw hv (congrArg Prod.fst he)
    cases hc
    exact hne rfl
  | n, .inl (b, i), m + 1, .inr j => exact mixed a n m b i j
  | n + 1, .inr i, m, .inl (b, j) => exact (mixed a m n b j i).symm
  | n + 1, .inr i, m + 1, .inr j =>
    apply Set.disjoint_left.mpr
    rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
    have hc := unique_cell a (i := j) (j := i) ((split_lt w).mp hw).2
      ((split_lt v).mp hv).2 (congrArg Prod.fst he)
    cases hc
    exact hne rfl
  | 0, .inr e, _, _ => nomatch e
  | _, _, 0, .inr e => nomatch e

private lemma closed_slab (n : ℕ) (i : a.cell n) {v : Fin n → ℝ}
    (hv : v ∈ closedBall 0 1) (t : I) :
    (a.map n i v, t) ∈ slab a n i '' closedBall 0 1 := by
  refine ⟨Fin.cons (2 * t.val - 1) v, ?_, ?_⟩
  · rw [split_le, Fin.cons_zero]
    exact ⟨abs_le.mpr ⟨by linarith [t.property.1], by linarith [t.property.2]⟩, hv⟩
  · change (_, param _) = _
    rw [Fin.cons_zero, param_val]
    rfl

private lemma front (n : ℕ) (i : cells a n) :
    MapsTo (cell a n i) (sphere 0 1)
      (⋃ (m < n) (j : cells a m), cell a m j '' closedBall 0 1) := by
  intro v hv
  simp only [mem_iUnion, exists_prop]
  match n, i with
  | n, .inl (b, j) =>
    obtain ⟨_, hk⟩ := a.mapsTo' n j
    have h := hk hv
    simp only [mem_iUnion, exists_prop] at h
    obtain ⟨m, hm, k, _, w, hw, he⟩ := h
    exact ⟨m, hm, .inl (b, k), w, hw, Prod.ext he rfl⟩
  | 0, .inr e => nomatch e
  | n + 1, .inr j =>
    obtain ⟨h₀, ht⟩ := (split_le v).mp (sphere_subset_closedBall hv)
    rcases h₀.eq_or_lt with h | h
    · obtain ⟨b, hb⟩ : ∃ b, param (v 0) = endPt b := by
        rcases (abs_eq zero_le_one).mp h with h | h
        · exact ⟨true, by rw [h]; norm_num [endPt, param, projIcc, Subtype.ext_iff]⟩
        · exact ⟨false, by rw [h]; norm_num [endPt, param, projIcc, Subtype.ext_iff]⟩
      exact ⟨n, by omega, .inl (b, j), tail v, ht, Prod.ext rfl hb.symm⟩
    · have hs : tail v ∈ sphere 0 1 := by
        rw [mem_sphere]
        refine le_antisymm ht (le_of_not_gt fun hlt ↦ ?_)
        exact (mem_sphere.mp hv).not_lt (mem_ball.mp ((split_lt v).mpr ⟨h, hlt⟩))
      obtain ⟨_, hk⟩ := a.mapsTo' n j
      have hk' := hk hs
      simp only [mem_iUnion, exists_prop] at hk'
      obtain ⟨m, hm, k, _, w, hw, he⟩ := hk'
      refine ⟨m + 1, by omega, .inr k, ?_⟩
      change (a.map n j (tail v), param (v 0)) ∈ slab a m k '' closedBall 0 1
      rw [← he]
      exact closed_slab a m k hw _

/-- One can mark any given vertices on the two ends of a prism. -/
theorem markedPair [T2Space X] [CompactSpace X] (u v : a.cell 0) :
    ∃ b : CWComplex (univ : Set (X × I)), ∃ i j, b.map 0 i 0 = (a.map 0 u 0, 0) ∧
      b.map 0 j 0 = (a.map 0 v 0, 1) := by
  let := a
  have fa : CWComplex.Finite (univ : Set X) := CWComplexes.cw_compact_finiteCells
  refine ⟨CWComplex.mkFinite univ (cells a) (cell a) ?_ ?_ ?_ (cont a) (cont_inv a)
    (disj a) (front a) ?_, .inl (false, u), .inl (true, v), rfl, rfl⟩
  · obtain ⟨N, hN⟩ := eventually_atTop.1 fa.eventually_isEmpty_cell
    filter_upwards [eventually_ge_atTop (N + 1)] with n hn
    cases n with
    | zero => omega
    | succ n =>
      exact ⟨fun z ↦ z.elim (fun j ↦ (hN _ (by omega)).false j.2)
        (fun j ↦ (hN _ (by omega)).false j)⟩
  · intro n
    have : _root_.Finite (a.cell n) := fa.finite_cell n
    cases n with
    | zero => infer_instance
    | succ n =>
      have : _root_.Finite (a.cell n) := fa.finite_cell n
      infer_instance
  · intro n i
    match n, i with
    | n, .inl (_, _) => rfl
    | 0, .inr e => nomatch e
    | _ + 1, .inr _ => rfl
  · refine eq_univ_of_forall fun ⟨x, t⟩ ↦ ?_
    have h := mem_univ x
    rw [← a.union'] at h
    simp only [mem_iUnion] at h ⊢
    obtain ⟨n, i, v, hv, rfl⟩ := h
    exact ⟨n + 1, .inr i, closed_slab a n i hv t⟩

/-- The two ends of the prism contain copies of every vertex. -/
theorem marked [T2Space X] [CompactSpace X] (u : a.cell 0) :
    ∃ b : CWComplex (univ : Set (X × I)), ∃ i j, b.map 0 i 0 = (a.map 0 u 0, 0) ∧
      b.map 0 j 0 = (a.map 0 u 0, 1) :=
  markedPair a u u

end TopologyByExample.Wild.Prism

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.CWWildTwins
section _Consolidated_002

/-!
# Paired oscillating cylinders

Attaching two copies of the oscillating cylinder at points exchanged by a
fixed-point-free homeomorphism produces examples with infinitely many orbits
and a fixed-point-free homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.Wild

open WedgeAt CWComplexes GraphStick

variable {X : Type} [TopologicalSpace X] {x y : X}

/-- Attach one oscillating cylinder at each of two points. -/
abbrev Twins (x y : X) := Attach (inl y : Attach x)

private abbrev core (z : X) : Twins x y := inl (inl z)
private abbrev first (p : OscillatingCylinder) : Twins x y := inl (inr p)

private def exchange (e : X ≃ₜ X) : Twins x y → Twins x y :=
  paste (paste (fun z ↦ core (e z)) inr) first

omit [TopologicalSpace X] in
private theorem core_first : (core x : Twins x y) = first origin := by
  unfold core first
  rw [inl_base, inr_base]

omit [TopologicalSpace X] in
private theorem core_second : (core y : Twins x y) = inr origin := by
  unfold core
  rw [inl_base, inr_base]

private theorem exchange_cont (e : X ≃ₜ X) (hx : e x = y) (hy : e y = x) :
    Continuous (exchange (x := x) (y := y) e) := by
  refine continuous_paste (continuous_paste ?_ WedgeAt.continuous_inr ?_) ?_ ?_
  · exact WedgeAt.continuous_inl.comp (WedgeAt.continuous_inl.comp e.continuous)
  · rw [hx]; exact core_second
  · exact WedgeAt.continuous_inl.comp WedgeAt.continuous_inr
  · rw [paste_inl, hy]; exact core_first

private theorem exchange_core (e : X ≃ₜ X) (z : X) :
    exchange e (core z : Twins x y) = core (e z) := by
  simp only [exchange, core, paste_inl]

private theorem exchange_first (e : X ≃ₜ X) (hx : e x = y) (p : OscillatingCylinder) :
    exchange e (first p : Twins x y) = inr p := by
  unfold exchange first
  rw [paste_inl]
  exact paste_inr _ _ (by rw [hx]; exact core_second) _

private theorem exchange_second (e : X ≃ₜ X) (hy : e y = x) (p : OscillatingCylinder) :
    exchange e (inr p : Twins x y) = first p :=
  paste_inr _ _ (by rw [paste_inl, hy]; exact core_first) _

omit [TopologicalSpace X] in
private theorem decompose (z : Twins x y) :
    (∃ u, z = core u) ∨ (∃ p, z = first p) ∨ (∃ q, z = inr q) := by
  have hz : z ∈ range inl ∪ range inr := by rw [WedgeAt.range_inl_union_range_inr]; trivial
  rcases hz with ⟨u, rfl⟩ | ⟨p, rfl⟩
  · have hu : u ∈ range inl ∪ range inr := by rw [WedgeAt.range_inl_union_range_inr]; trivial
    rcases hu with ⟨u, rfl⟩ | ⟨p, rfl⟩
    · exact Or.inl ⟨u, rfl⟩
    · exact Or.inr (Or.inl ⟨p, rfl⟩)
  · exact Or.inr (Or.inr ⟨p, rfl⟩)

private theorem exchange_inv (e : X ≃ₜ X) (hx : e x = y) (hy : e y = x) :
    LeftInverse (exchange (x := x) (y := y) e.symm) (exchange e) := by
  intro z
  rcases decompose z with ⟨z, rfl⟩ | ⟨p, rfl⟩ | ⟨q, rfl⟩
  · rw [exchange_core, exchange_core, e.symm_apply_apply]
  · rw [exchange_first e hx, exchange_second e.symm (e.symm_apply_eq.mpr hx.symm)]
  · rw [exchange_second e hy, exchange_first e.symm (e.symm_apply_eq.mpr hy.symm)]

/-- A fixed-point-free homeomorphism exchanging the two attachment points extends
by exchanging the attached copies. -/
theorem twins_noHfpp (e : X ≃ₜ X) (hx : e x = y) (hy : e y = x)
    (hf : ∀ z, e z ≠ z) : ¬HomeomorphismFixedPointProperty (Twins x y) := by
  have hs := e.symm_apply_eq.mpr hy.symm
  have ht := e.symm_apply_eq.mpr hx.symm
  let E : Twins x y ≃ₜ Twins x y :=
    { toFun := exchange e
      invFun := exchange e.symm
      left_inv := exchange_inv e hx hy
      right_inv := exchange_inv e.symm hs ht
      continuous_toFun := exchange_cont e hx hy
      continuous_invFun := exchange_cont e.symm hs ht }
  have h (p : OscillatingCylinder) : (first p : Twins x y) ≠ inr p := by
    intro he
    have h' := (inl_eq_inr_iff.mp he).1
    have heq : (inl y : Attach x) = inr p := h'.symm
    exact hf x (hx.trans (inl_eq_inr_iff.mp heq).1)
  intro hfp
  obtain ⟨z, hz⟩ := hfp.out E
  change exchange e z = z at hz
  rcases decompose z with ⟨z, rfl⟩ | ⟨p, rfl⟩ | ⟨q, rfl⟩
  · rw [exchange_core] at hz
    exact hf z (inl_injective (inl_injective hz))
  · rw [exchange_first e hx] at hz
    exact h p hz.symm
  · rw [exchange_second e hy] at hz
    exact h q hz

/-- The first attachment preserves the marked vertex used by the second. -/
theorem twins_cw [T2Space X] [CompactSpace X] (a : CWComplex (univ : Set X))
    (u v : a.cell 0) :
    CWComplexSpace (Twins (a.map 0 u 0) (a.map 0 v 0)) := by
  obtain ⟨b, j, hj⟩ := cwVertex teeth_zero teeth_one
  unfold Twins Attach origin
  rw [← hj]
  obtain ⟨c, hc⟩ := wedge_marked a b u j
  obtain ⟨k, hk⟩ := hc v
  have : CompactSpace (WedgeAt X OscillatingCylinder (a.map 0 u 0) (b.map 0 j 0)) := by
    rw [hj]; exact attach_compact
  have := (wedge_cw a b u j).t2
  rw [← hk]
  exact wedge_cw c b k j

/-- The two attachments have infinitely many homeomorphism orbits. -/
theorem twins_infinite [T2Space X] [PreconnectedSpace X]
    (hx : ∀ z : X, IsPreconnected ({z}ᶜ : Set X)) :
    ¬FinitelyManyOrbitsSpace (Twins x y) := by
  have := OscillatingCylinder.contractible
  have : T2Space (Attach x) :=
    (t2Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩
  have : PreconnectedSpace (Attach x) := attach_connected
  have : Nontrivial (Attach x) := nontrivial_of_right
  refine infinite_of_finite_cuts oscillating_no_cut ?_ OscillatingCylinder.infinite_orbits
  refine (Set.finite_singleton glue).subset fun z hz ↦ ?_
  rcases cut_cases z hz with he | ⟨a, _, h⟩ | ⟨b, _, h⟩
  · exact he
  · exact (h (hx a)).elim
  · exact (h (oscillating_no_cut b)).elim

/-- Two attachments on opposite ends of the prism over a space. -/
abbrev Paired (x : X) := Twins (x, (0 : I)) (x, (1 : I))

/-- The prism construction retains both endpoints as vertices. -/
theorem paired_cw [h : CWComplexSpace X] [CompactSpace X] [Nonempty X] :
    CWComplexSpace (Paired (point X)) := by
  have := h.t2
  obtain ⟨a, i, j, hi, hj⟩ := Prism.marked (Classical.choice h.cw)
    (Classical.choice (cwComplex_exists_zeroCell _ (Classical.arbitrary X)))
  have hc := twins_cw a i j
  rw [hi, hj] at hc
  exact hc

/-- The union is compact. -/
theorem paired_compact [CompactSpace X] : CompactSpace (Paired x) := by
  have : CompactSpace (Attach (x, (0 : I))) := attach_compact
  exact attach_compact

/-- The union is connected. -/
theorem paired_connected [PreconnectedSpace X] : PreconnectedSpace (Paired x) := by
  have : PreconnectedSpace (Attach (x, (0 : I))) := attach_connected
  exact attach_connected

/-- Punctured nontrivial products are connected. -/
theorem paired_infinite [T2Space X] [PathConnectedSpace X] [Nontrivial X] :
    ¬FinitelyManyOrbitsSpace (Paired x) := by
  have : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  exact twins_infinite (fun p ↦ prod_compl_singleton_isPreconnected p.1 p.2)

private def triangle (t : I) : I :=
  ⟨1 - |2*t.val - 1|, sub_nonneg.mpr
    (abs_le.mpr ⟨by linarith [t.property.1], by linarith [t.property.2]⟩),
    sub_le_self _ (abs_nonneg _)⟩

private theorem triangle_cont : Continuous triangle := by unfold triangle; fun_prop

/-- A family fixing the marked vertex at time zero and free at time one gives
a fixed-point-free homeomorphism exchanging the two attached copies. -/
theorem paired_motion (g : I → X ≃ₜ X) (hg : Continuous (fun z : I × X ↦ g z.1 z.2))
    (hi : Continuous (fun z : I × X ↦ (g z.1).symm z.2)) (h₀ : g 0 x = x)
    (h₁ : ∀ p, g 1 p ≠ p) : ¬HomeomorphismFixedPointProperty (Paired x) := by
  let E : (X × I) ≃ₜ (X × I) :=
    { toFun := fun z ↦ (g (triangle z.2) z.1, σ z.2)
      invFun := fun z ↦ ((g (triangle (σ z.2))).symm z.1, σ z.2)
      left_inv := by intro z; simp only [unitInterval.symm_symm, Homeomorph.symm_apply_apply,
          Prod.mk.eta]
      right_inv := by intro z; simp only [Homeomorph.apply_symm_apply, unitInterval.symm_symm,
          Prod.mk.eta]
      continuous_toFun :=
        (hg.comp ((triangle_cont.comp continuous_snd).prodMk continuous_fst)).prodMk
          (unitInterval.continuous_symm.comp continuous_snd)
      continuous_invFun :=
        (hi.comp ((triangle_cont.comp (unitInterval.continuous_symm.comp continuous_snd)).prodMk
          continuous_fst)).prodMk (unitInterval.continuous_symm.comp continuous_snd) }
  have ht₀ : triangle 0 = 0 := by norm_num [triangle, Subtype.ext_iff]
  have ht₁ : triangle 1 = 0 := by norm_num [triangle, Subtype.ext_iff]
  refine twins_noHfpp E ?_ ?_ ?_
  · simp only [Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, ht₀, h₀, unitInterval.symm_zero, E]
  · simp only [Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, ht₁, h₀, unitInterval.symm_one, E]
  rintro ⟨p, t⟩ h
  have ht : 1 - t.val = t.val := congrArg (fun z ↦ z.2.val) h
  have hmid : triangle t = 1 := by
    apply Subtype.ext
    change 1 - |2*t.val - 1| = 1
    rw [show 2*t.val - 1 = 0 by linarith, abs_zero, sub_zero]
  have hp : g (triangle t) p = p := congrArg Prod.fst h
  rw [hmid] at hp
  exact h₁ p hp

section Group
variable [Group X] [IsTopologicalGroup X] [PathConnectedSpace X] [Nontrivial X]

/-- Translate along a path starting at the identity and ending elsewhere. -/
theorem paired_group : ¬HomeomorphismFixedPointProperty (Paired x) := by
  obtain ⟨a, ha⟩ := exists_ne (1 : X)
  obtain ⟨p⟩ := PathConnectedSpace.joined 1 a
  refine paired_motion (fun t ↦ Homeomorph.mulLeft (p t)) ?_ ?_ ?_ ?_
  · exact (p.continuous.comp continuous_fst).mul continuous_snd
  · exact (p.continuous.comp continuous_fst).inv.mul continuous_snd
  · change p 0 * x = x
    rw [p.source, one_mul]
  · intro z h
    change p 1 * z = z at h
    rw [p.target] at h
    exact ha (mul_right_cancel (h.trans (one_mul _).symm))

/-- Translation in one factor suffices. -/
theorem paired_group_prod {Y : Type} [TopologicalSpace Y] {z : X × Y} :
    ¬HomeomorphismFixedPointProperty (Paired z) := by
  obtain ⟨a, ha⟩ := exists_ne (1 : X)
  obtain ⟨p⟩ := PathConnectedSpace.joined 1 a
  refine paired_motion
    (fun t ↦ (Homeomorph.mulLeft (p t)).prodCongr (Homeomorph.refl Y)) ?_ ?_ ?_ ?_
  · exact ((p.continuous.comp continuous_fst).mul continuous_snd.fst).prodMk continuous_snd.snd
  · exact ((p.continuous.comp continuous_fst).inv.mul continuous_snd.fst).prodMk continuous_snd.snd
  · change (p 0 * z.1, z.2) = z
    rw [p.source, one_mul]
  · intro w h
    have he : p 1 * w.1 = w.1 := congrArg Prod.fst h
    rw [p.target] at he
    exact ha (mul_right_cancel (he.trans (one_mul _).symm))

end Group

private lemma t2_attach [T2Space X] : T2Space (Attach x) :=
  (t2Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩

/-- Collapse both attachments, then forget the interval coordinate. -/
def pairedEquiv [T2Space X] (x : X) : ContinuousMap.HomotopyEquiv (Paired x) X := by
  have : T2Space (Attach (x, (0 : I))) := t2_attach
  have : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  exact (attachEquiv _).trans ((attachEquiv _).trans
    ((Homeomorph.prodComm X I).toHomotopyEquiv.trans (prodContractibleSndHomotopyEquiv I X)))

/-- Multiplication lifts through both pointed retractions. -/
theorem paired_hSpace [T2Space X] (h : AdmitsHSpaceStructure X) :
    AdmitsHSpaceStructure (Paired x) := by
  have : T2Space (Attach (x, (0 : I))) := t2_attach
  exact attach_hSpace (attach_hSpace (prod_admitsHSpaceStructure_iff.mpr
    ⟨h, CWManifolds.unitInterval_admitsHSpaceStructure⟩))

private theorem extend_path {Z : Type} [TopologicalSpace Z] (z : Z)
    {r : C(Z, X)} {j : C(X, Z)} (hr : ∀ y, r (j y) = y)
    (hp : ∀ y, JoinedIn {a | r a = r y} (j (r y)) y) :
    ∃ (R : C(Attach z, X)) (J : C(X, Attach z)), (∀ y, R (J y) = y) ∧
      ∀ y, JoinedIn {a | R a = R y} (J (R y)) y := by
  let R : C(Attach z, X) := ⟨fun y ↦ r (retractLeft y), r.continuous.comp continuous_retractLeft⟩
  let J : C(X, Attach z) := ⟨fun u ↦ inl (j u), WedgeAt.continuous_inl.comp j.continuous⟩
  refine ⟨R, J, fun u ↦ by simp [R, J, hr], fun y ↦ ?_⟩
  have aux (b : Z) : JoinedIn {a | R a = r b} (J (r b)) (inl b) := by
    obtain ⟨γ, hγ⟩ := hp b
    refine ⟨γ.map WedgeAt.continuous_inl, fun t ↦ ?_⟩
    change r (retractLeft (inl (γ t) : Attach z)) = r b
    rw [retractLeft_inl]
    exact hγ t
  have hy : y ∈ range inl ∪ range inr := by rw [WedgeAt.range_inl_union_range_inr]; trivial
  rcases hy with ⟨b, rfl⟩ | ⟨b, rfl⟩
  · rw [show R (inl b) = r b by simp [R]]
    exact aux b
  · rw [show R (inr b) = r z by simp [R]]
    apply (aux z).trans
    have := OscillatingCylinder.contractible
    obtain ⟨γ⟩ := PathConnectedSpace.joined origin b
    rw [inl_base, ← inr_base]
    refine ⟨γ.map WedgeAt.continuous_inr, fun t ↦ ?_⟩
    change r (retractLeft (inr (γ t) : Attach z)) = r z
    rw [retractLeft_inr]

/-- A multiplication on the paired construction descends to a homogeneous base. -/
theorem paired_noHSpace [CWComplexSpace X] [CompactSpace X] [HomogeneousSpace X]
    (h : ¬AdmitsHSpaceStructure X) : ¬AdmitsHSpaceStructure (Paired x) := by
  let j : C(X, X × I) := ⟨fun z ↦ (z, 0), continuous_id.prodMk continuous_const⟩
  have hp (y : X × I) : JoinedIn {a | a.1 = y.1} (j y.1) y := by
    refine ⟨⟨⟨fun t ↦ (y.1, t * y.2), by fun_prop⟩, ?_, ?_⟩, fun t ↦ rfl⟩
    · exact Prod.ext rfl (zero_mul y.2)
    · exact Prod.ext rfl (one_mul y.2)
  obtain ⟨r, i, hr, hi⟩ := extend_path (x, (0 : I)) (r := ContinuousMap.fst) (j := j)
    (fun _ ↦ rfl) hp
  obtain ⟨R, J, hR, hJ⟩ := extend_path (inl (x, (1 : I)) : Attach (x, (0 : I))) hr hi
  intro hm
  apply h
  refine hSpace_of_fiber_paths R J hR ?_ hm
  intro y
  obtain ⟨γ, hγ⟩ := hJ y
  exact ⟨γ.toContinuousMap, γ.source, γ.target, hγ⟩

end TopologyByExample.Wild

end
end _Consolidated_002
