/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Generic

/-!
# Transfer of `IsName`, `ForcesEq`, `ForcesMem`, and `ForcesInHTheta` across `ElemBridge`

Provides `M`-independent `PureFormula` characterizations of `IsName`, `ForcesEq`
(on names), and `ForcesMem` (on names), and proves that any `ElemBridge V W θ K`
preserves and reflects `IsName`, `ForcesEq`, `ForcesMem`, and `ForcesInHTheta`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel

/-! ### 1. `IsName` transfer -/

private theorem rank_lt_of_pair_mem {τ p x : ZFSet.{u}} (h : ZFSet.pair τ p ∈ x) :
    τ.rank < x.rank :=
  lt_trans (ZFSet.rank_lt_of_mem (ZFSet.mem_pair.mpr (.inl rfl)))
    (lt_trans (ZFSet.rank_lt_of_mem (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.rank_lt_of_mem h))

/-- `M`-independent `PureFormula` expressing `IsName (ρ 0) (ρ 1)` inside `H(θ)`. -/
theorem pureFormula_isName :
    PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ ∃ S ∈ T, ρ 1 ∈ S ∧
      ∀ x ∈ S, ∀ z ∈ x, ∃ τ p, z = ZFSet.pair τ p ∧ τ ∈ S ∧ p ∈ ρ 0 := by
  have hD0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ρ 2 ∈ ρ 0 ∧ ∀ x ∈ ρ 0, ∀ z ∈ x, ∃ τ p, z = ZFSet.pair τ p ∧ τ ∈ ρ 0 ∧ p ∈ ρ 1 := by
    pure_delta0
  exact hD0.toPureFormula.ex

private theorem nameClosure_spec {V : Set ZFSet.{u}} [TransitiveModel V] {θ P σ : ZFSet.{u}}
    (s : HThetaSize V θ) (hPV : P ∈ V) (hσH : σ ∈ HThetaSpace V θ) (hN : IsName P σ) :
    let S := ZFSet.sep (IsName P) (insert σ (tc σ))
    S ∈ HThetaSpace V θ ∧ σ ∈ S ∧
      ∀ x ∈ S, ∀ z ∈ x, ∃ τ p, z = ZFSet.pair τ p ∧ τ ∈ S ∧ p ∈ P := by
  let D := insert σ (tc σ)
  let S := ZFSet.sep (IsName P) D
  have hDH : D ∈ HThetaSpace V θ := s.insert hσH (tc_mem_heredCardLtIn s.mem s.regular.1 hσH)
  have hSV : S ∈ V := sep_mem_of_definable (definable1_isName hPV) (s.mem_V hDH)
  refine ⟨s.subset hSV hDH ZFSet.sep_subset, ZFSet.mem_sep.mpr ⟨ZFSet.mem_insert _ _, hN⟩,
    fun x hx z hz ↦ ?_⟩
  have hxN : IsName P x := (ZFSet.mem_sep.mp hx).2
  have hxD : x ∈ D := (ZFSet.mem_sep.mp hx).1
  obtain ⟨τ, p, rfl, hpP, hτN⟩ := (isName_iff.mp hxN) z hz
  have hτtc : τ ∈ tc x := mem_tc_iff.mpr (.inr ⟨ZFSet.pair τ p, hz,
    mem_tc_iff.mpr (.inr ⟨({τ, p} : ZFSet.{u}), ZFSet.mem_pair.mpr (.inr rfl),
      subset_tc _ (ZFSet.mem_pair.mpr (.inl rfl))⟩)⟩)
  refine ⟨τ, p, rfl, ZFSet.mem_sep.mpr ⟨ZFSet.mem_insert_of_mem _ ?_, hτN⟩, hpP⟩
  rcases ZFSet.mem_insert_iff.mp hxD with rfl | hxt
  · exact hτtc
  · exact tc_subset_of_isTransitive (fun _ h ↦ isTransitive_tc σ x hxt h) (isTransitive_tc σ) hτtc

theorem isName_iff_pure {V : Set ZFSet.{u}} [TransitiveModel V] {θ P σ : ZFSet.{u}}
    (s : HThetaSize V θ) (hPV : P ∈ V) (hσH : σ ∈ HThetaSpace V θ) :
    (∃ S ∈ HThetaSpace V θ, σ ∈ S ∧
      ∀ x ∈ S, ∀ z ∈ x, ∃ τ p, z = ZFSet.pair τ p ∧ τ ∈ S ∧ p ∈ P) ↔ IsName P σ := by
  constructor
  · rintro ⟨S, -, hσS, hcl⟩
    have hgo : ∀ rk : Ordinal.{u}, ∀ x, x.rank = rk → x ∈ S → IsName P x := fun rk ↦ by
      induction rk using WellFounded.induction (wellFounded_lt (α := Ordinal.{u})) with
      | h rk ih =>
        intro x hrk hxS; rw [isName_iff]
        intro z hz; obtain ⟨τ, p, rfl, hτS, hpP⟩ := hcl x hxS z hz
        exact ⟨τ, p, rfl, hpP, ih τ.rank (hrk ▸ rank_lt_of_pair_mem hz) τ rfl hτS⟩
    exact hgo σ.rank σ rfl hσS
  · intro hN; exact ⟨_, nameClosure_spec s hPV hσH hN⟩

/-- `ElemBridge` preserves `IsName`. -/
theorem bridge_isName {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {θ K τ : ZFSet.{u}} (b : ElemBridge V W θ K) {P : ForcingPoset V} {Q : ForcingPoset W}
    (hPK : P.P ∈ K) (hPM : b.map P.P = Q.P) (hτK : τ ∈ K) (hτN : IsName P.P τ) :
    IsName Q.P (b.map τ) := by
  obtain ⟨φ, hφ⟩ := pureFormula_isName
  have hρK : ∀ i, (fun | 0 => P.P | _ => τ) i ∈ K := fun i ↦ by cases i <;> assumption
  have h1 := (isName_iff_pure b.source.toHThetaSize P.P_mem (b.source.member hτK)).mpr hτN
  have h2 := (hφ (HThetaSpace V θ) (fun _ _ hu hv ↦ b.source.down hu hv)
    (fun | 0 => P.P | _ => τ) (fun i ↦ b.source.member (hρK i))).mpr h1
  have h3 := (b.transfer φ (fun | 0 => P.P | _ => τ) hρK).mp h2
  have h4 := (hφ (HThetaSpace W θ) (fun _ _ hu hv ↦ b.target.down hu hv)
    (b.map ∘ fun | 0 => P.P | _ => τ) (fun i ↦ b.image (hρK i))).mp h3
  exact (isName_iff_pure b.target Q.P_mem (b.image hτK)).mp (by simpa [hPM] using h4)

/-! ### 2. `ForcesEq` transfer on names -/

/-- Uniform name-restricted `ForcesEq` approximation predicate. -/
private def EqApprox (pSet le F : ZFSet.{u}) : Prop :=
  IsFunction F ∧
  (∀ pr ∈ F, ∃ z w, pr = ZFSet.pair z w ∧
    ∃ x y, z = ZFSet.pair x y ∧ (∀ q0 ∈ w, q0 ∈ pSet) ∧
      (∀ p1 ∈ x, ∃ π s, p1 = ZFSet.pair π s ∧ True) ∧
      (∀ p2 ∈ y, ∃ t u, p2 = ZFSet.pair t u ∧ True) ∧
      (∀ p1 ∈ x, ∃ π s, p1 = ZFSet.pair π s ∧
        ∀ p2 ∈ y, ∃ t u, p2 = ZFSet.pair t u ∧
          ∃ pr' ∈ F, ∃ z' w', pr' = ZFSet.pair z' w' ∧ z' = ZFSet.pair π t) ∧
      (∀ q0 ∈ pSet, q0 ∈ w ↔
        ((∀ p1 ∈ x, ∃ π s, p1 = ZFSet.pair π s ∧
            (s ∈ pSet → ∀ q ∈ pSet, ZFSet.pair q q0 ∈ le → ZFSet.pair q s ∈ le →
              ∃ r ∈ pSet, ZFSet.pair r q ∈ le ∧ ∃ p2 ∈ y, ∃ t u, p2 = ZFSet.pair t u ∧
                u ∈ pSet ∧ ZFSet.pair r u ∈ le ∧
                ∃ pr' ∈ F, ∃ z' w', pr' = ZFSet.pair z' w' ∧
                  z' = ZFSet.pair π t ∧ r ∈ w')) ∧
         (∀ p2 ∈ y, ∃ t u, p2 = ZFSet.pair t u ∧
            (u ∈ pSet → ∀ q ∈ pSet, ZFSet.pair q q0 ∈ le → ZFSet.pair q u ∈ le →
              ∃ r ∈ pSet, ZFSet.pair r q ∈ le ∧ ∃ p1 ∈ x, ∃ π s, p1 = ZFSet.pair π s ∧
                s ∈ pSet ∧ ZFSet.pair r s ∈ le ∧
                ∃ pr' ∈ F, ∃ z' w', pr' = ZFSet.pair z' w' ∧
                  z' = ZFSet.pair π t ∧ r ∈ w')))))

private theorem d0_eqApprox :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ EqApprox (ρ 0) (ρ 1) (ρ 2) := by
  unfold EqApprox
  pure_delta0 [pureDelta0_isFunction]

private theorem eqApprox_to_isForcesEqApprox {U : Set ZFSet.{u}} [TransitiveModel U]
    (R : ForcingPoset U) {F : ZFSet.{u}} (hF : EqApprox R.P R.le F) : IsForcesEqApprox R F := by
  obtain ⟨hfn, hstep⟩ := hF
  refine ⟨hfn, fun z hz ↦ ?_, fun x y hxy ↦ ?_⟩
  · obtain ⟨w, hw⟩ := mem_dom.mp hz
    obtain ⟨z', w', he, a', b', hze, -⟩ := hstep _ hw
    exact ⟨a', b', (ZFSet.pair_inj.mp he).1 ▸ hze⟩
  · obtain ⟨w, hw⟩ := mem_dom.mp hxy
    obtain ⟨z', w', he, a', b', hze, hwSub, hxP, hyP, hcl, hiff⟩ := hstep _ hw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hze
    refine ⟨fun π hπ t ht ↦ ?_, fun q0 ↦ ?_⟩
    · obtain ⟨s, hs⟩ := mem_dom.mp hπ; obtain ⟨u, hu⟩ := mem_dom.mp ht
      obtain ⟨_, _, e1, h2⟩ := hcl _ hs; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
      obtain ⟨_, _, e2, pr', hpr', _, w', ep, ez⟩ := h2 _ hu
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2; rw [ep, ez] at hpr'
      exact mem_dom.mpr ⟨w', hpr'⟩
    · have hweq : apply F (ZFSet.pair x y) = w := apply_eq_of_mem hfn hw
      rw [hweq]; constructor
      · intro hq
        have hqR := hwSub q0 hq
        refine ⟨hqR, fun π _ s hs hπs q hqP hqp hqs ↦ ?_,
          fun t _ u hu htu q hqP hqp hqu ↦ ?_⟩
        · obtain ⟨_, _, e1, h1⟩ := ((hiff q0 hqR).mp hq).1 _ hπs
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
          obtain ⟨r, hrR, hrq, _, hp2, t, u, e2, huR, hru, pr', hpr', _, w', ep, ez, hrw⟩ :=
            h1 hs q hqP hqp hqs
          rw [ep, ez] at hpr'
          exact ⟨r, hrR, hrq, t, mem_dom.mpr ⟨u, e2 ▸ hp2⟩, u, huR, e2 ▸ hp2, hru,
            (apply_eq_of_mem hfn hpr').symm ▸ hrw⟩
        · obtain ⟨_, _, e2, h2⟩ := ((hiff q0 hqR).mp hq).2 _ htu
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
          obtain ⟨r, hrR, hrq, _, hp1, π, s, e1, hsR, hrs, pr', hpr', _, w', ep, ez, hrw⟩ :=
            h2 hu q hqP hqp hqu
          rw [ep, ez] at hpr'
          exact ⟨r, hrR, hrq, π, mem_dom.mpr ⟨s, e1 ▸ hp1⟩, s, hsR, e1 ▸ hp1, hrs,
            (apply_eq_of_mem hfn hpr').symm ▸ hrw⟩
      · intro hS; refine (hiff q0 hS.1).mpr ⟨fun p1 hp1 ↦ ?_, fun p2 hp2 ↦ ?_⟩
        · obtain ⟨π, s, e1, -⟩ := hxP p1 hp1
          refine ⟨π, s, e1, fun hsR q hqP hqp hqs ↦ ?_⟩
          obtain ⟨r, hrR, hrq, t, _, u, huR, htu, hru, hrm⟩ :=
            hS.2.1 π (mem_dom.mpr ⟨s, e1 ▸ hp1⟩) s hsR (e1 ▸ hp1) q hqP hqp hqs
          obtain ⟨_, _, e1', hcl2⟩ := hcl _ hp1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (e1'.symm.trans e1)
          obtain ⟨_, _, e2, pr', hpr', _, w', ep, ez⟩ := hcl2 _ htu
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2; rw [ep, ez] at hpr'
          exact ⟨r, hrR, hrq, ZFSet.pair t u, htu, t, u, rfl, huR, hru, _, hpr', _, _, rfl, rfl,
            (apply_eq_of_mem hfn hpr') ▸ hrm⟩
        · obtain ⟨t, u, e2, -⟩ := hyP p2 hp2
          refine ⟨t, u, e2, fun huR q hqP hqp hqu ↦ ?_⟩
          obtain ⟨r, hrR, hrq, π, _, s, hsR, hπs, hrs, hrm⟩ :=
            hS.2.2 t (mem_dom.mpr ⟨u, e2 ▸ hp2⟩) u huR (e2 ▸ hp2) q hqP hqp hqu
          obtain ⟨_, _, e1, hcl2⟩ := hcl _ hπs
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
          obtain ⟨_, _, e2', pr', hpr', _, w', ep, ez⟩ := hcl2 _ hp2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (e2'.symm.trans e2); rw [ep, ez] at hpr'
          exact ⟨r, hrR, hrq, ZFSet.pair π s, hπs, π, s, rfl, hsR, hrs, _, hpr', _, _, rfl, rfl,
            (apply_eq_of_mem hfn hpr') ▸ hrm⟩

private theorem eqApprox_of_isForcesEqApprox {U : Set ZFSet.{u}} [TransitiveModel U]
    (R : ForcingPoset U) {F : ZFSet.{u}} (hF : IsForcesEqApprox R F)
    (hnames : ∀ x y, ZFSet.pair x y ∈ dom F → IsName R.P x ∧ IsName R.P y) :
    EqApprox R.P R.le F := by
  refine ⟨hF.1, fun pr hpr ↦ ?_⟩
  obtain ⟨z, w, rfl⟩ := hF.1.1 pr hpr
  have hzD := mem_dom.mpr ⟨w, hpr⟩
  obtain ⟨x, y, rfl⟩ := hF.2.1 z hzD
  obtain ⟨hxN, hyN⟩ := hnames x y hzD
  obtain ⟨hcl, hst⟩ := hF.2.2 x y hzD
  have hw : apply F (ZFSet.pair x y) = w := apply_eq_of_mem hF.1 hpr
  have hxP p1 (hp1 : p1 ∈ x) : ∃ π s, p1 = ZFSet.pair π s ∧ True :=
    let ⟨π, s, e, _, _⟩ := (isName_iff.mp hxN) p1 hp1; ⟨π, s, e, trivial⟩
  have hyP p2 (hp2 : p2 ∈ y) : ∃ t u, p2 = ZFSet.pair t u ∧ True :=
    let ⟨t, u, e, _, _⟩ := (isName_iff.mp hyN) p2 hp2; ⟨t, u, e, trivial⟩
  refine ⟨_, w, rfl, x, y, rfl, fun q0 hq ↦ ((hst q0).mp (hw ▸ hq)).1, hxP, hyP,
    fun p1 hp1 ↦ ?_, fun q0 hqR ↦ ?_⟩
  · obtain ⟨π, s, e1, -⟩ := hxP p1 hp1
    refine ⟨π, s, e1, fun p2 hp2 ↦ ?_⟩
    obtain ⟨t, u, e2, -⟩ := hyP p2 hp2
    have hπt := hcl π (mem_dom.mpr ⟨s, e1 ▸ hp1⟩) t (mem_dom.mpr ⟨u, e2 ▸ hp2⟩)
    exact ⟨t, u, e2, _, pair_apply_mem hF.1 hπt, _, _, rfl, rfl⟩
  · rw [← hw, hst q0]; constructor
    · intro hS
      refine ⟨fun p1 hp1 ↦ ?_, fun p2 hp2 ↦ ?_⟩
      · obtain ⟨π, s, e1, -⟩ := hxP p1 hp1
        refine ⟨π, s, e1, fun hsR q hqP hqp hqs ↦ ?_⟩
        obtain ⟨r, hrR, hrq, t, _, u, huR, htu, hru, hrm⟩ :=
          hS.2.1 π (mem_dom.mpr ⟨s, e1 ▸ hp1⟩) s hsR (e1 ▸ hp1) q hqP hqp hqs
        have hπt := hcl π (mem_dom.mpr ⟨s, e1 ▸ hp1⟩) t (mem_dom.mpr ⟨u, htu⟩)
        exact ⟨r, hrR, hrq, _, htu, t, u, rfl, huR, hru, _, pair_apply_mem hF.1 hπt,
          _, _, rfl, rfl, hrm⟩
      · obtain ⟨t, u, e2, -⟩ := hyP p2 hp2
        refine ⟨t, u, e2, fun huR q hqP hqp hqu ↦ ?_⟩
        obtain ⟨r, hrR, hrq, π, _, s, hsR, hπs, hrs, hrm⟩ :=
          hS.2.2 t (mem_dom.mpr ⟨u, e2 ▸ hp2⟩) u huR (e2 ▸ hp2) q hqP hqp hqu
        have hπt := hcl π (mem_dom.mpr ⟨s, hπs⟩) t (mem_dom.mpr ⟨u, e2 ▸ hp2⟩)
        exact ⟨r, hrR, hrq, _, hπs, π, s, rfl, hsR, hrs, _, pair_apply_mem hF.1 hπt,
          _, _, rfl, rfl, hrm⟩
    · rintro ⟨h1, h2⟩
      refine ⟨hqR, fun π _ s hs hπs q hqP hqp hqs ↦ ?_,
        fun t _ u hu htu q hqP hqp hqu ↦ ?_⟩
      · obtain ⟨_, _, e1, h1'⟩ := h1 _ hπs
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
        obtain ⟨r, hrR, hrq, _, hp2, t, u, e2, huR, hru, _, hpr', _, _, ep, ez, hrw⟩ :=
          h1' hs q hqP hqp hqs
        rw [ep, ez] at hpr'
        exact ⟨r, hrR, hrq, t, mem_dom.mpr ⟨u, e2 ▸ hp2⟩, u, huR, e2 ▸ hp2, hru,
          (apply_eq_of_mem hF.1 hpr').symm ▸ hrw⟩
      · obtain ⟨_, _, e2, h2'⟩ := h2 _ htu
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
        obtain ⟨r, hrR, hrq, _, hp1, π, s, e1, hsR, hrs, _, hpr', _, _, ep, ez, hrw⟩ :=
          h2' hu q hqP hqp hqu
        rw [ep, ez] at hpr'
        exact ⟨r, hrR, hrq, π, mem_dom.mpr ⟨s, e1 ▸ hp1⟩, s, hsR, e1 ▸ hp1, hrs,
          (apply_eq_of_mem hF.1 hpr').symm ▸ hrw⟩

/-- `M`-independent `PureFormula` expressing `ForcesEq` on names inside `H(θ)`
(indices: `0 = P.P, 1 = P.le, 2 = p, 3 = a, 4 = b`). -/
theorem pureFormula_forcesEq_on_names :
    ∃ φ : ZFFormula, ∀ {U : Set ZFSet.{u}} [TransitiveModel U] {θ : ZFSet.{u}}
      (_s : HThetaSize U θ) (R : ForcingPoset U),
      TransitiveModel.powersetIn U R.P ∈ HThetaSpace U θ →
      R.le ∈ HThetaSpace U θ →
      ∀ {p a b : ZFSet.{u}}, p ∈ HThetaSpace U θ → a ∈ HThetaSpace U θ →
      b ∈ HThetaSpace U θ → IsName R.P a → IsName R.P b →
      ∀ (ρ : ℕ → ZFSet.{u}), ρ 0 = R.P → ρ 1 = R.le → ρ 2 = p → ρ 3 = a → ρ 4 = b →
      (∀ i, ρ i ∈ HThetaSpace U θ) →
      (Realize (HThetaSpace U θ) φ ρ ↔ ForcesEq R p a b) := by
  have hPF : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
      ∃ F ∈ T, EqApprox (ρ 0) (ρ 1) F ∧
        ∃ pr ∈ F, ∃ z w, pr = ZFSet.pair z w ∧ z = ZFSet.pair (ρ 3) (ρ 4) ∧ ρ 2 ∈ w := by
    have hD1 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        EqApprox (ρ 1) (ρ 2) (ρ 0) :=
      d0_eqApprox.reindex fun | 0 => 1 | 1 => 2 | _ => 0
    have hD2 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ∃ pr ∈ ρ 0, ∃ z w, pr = ZFSet.pair z w ∧ z = ZFSet.pair (ρ 4) (ρ 5) ∧ ρ 3 ∈ w := by
      pure_delta0
    exact (hD1.and hD2).toPureFormula.ex
  obtain ⟨φ, hφ⟩ := hPF
  refine ⟨φ, fun {U} _ {θ} s R hPowH _ {p a b} _ haH hbH haN hbN ρ e0 e1 e2 e3 e4 hρH ↦ ?_⟩
  rw [hφ (HThetaSpace U θ) (fun _ _ hu hv ↦ s.down hu hv) ρ hρH, e0, e1, e2, e3, e4]
  constructor
  · rintro ⟨F, -, hEA, pr, hpr, z, w, rfl, rfl, hp⟩
    have hAp := eqApprox_to_isForcesEqApprox R hEA
    exact (hAp.mem_apply_iff (mem_dom.mpr ⟨w, hpr⟩)).mp ((apply_eq_of_mem hAp.1 hpr).symm ▸ hp)
  · intro hFE
    obtain ⟨F₀, hF₀H, hF₀A, habD⟩ :=
      exists_forcesEqApprox_mem_heredCardLtIn s.mem s.regular s.omega R hPowH haH hbH
    obtain ⟨hSaH, haSa, hSaCl⟩ := nameClosure_spec s R.P_mem haH haN
    obtain ⟨hSbH, hbSb, hSbCl⟩ := nameClosure_spec s R.P_mem hbH hbN
    let Sa := ZFSet.sep (IsName R.P) (insert a (tc a))
    let Sb := ZFSet.sep (IsName R.P) (insert b (tc b))
    let F := restrict F₀ (ZFSet.prod Sa Sb)
    have hFV : F ∈ U := restrict_mem (s.mem_V hF₀H) (prod_mem (s.mem_V hSaH) (s.mem_V hSbH))
    have hFH : F ∈ HThetaSpace U θ := s.subset hFV hF₀H fun _ h ↦ (mem_restrict.mp h).1
    have hFn : IsFunction F :=
      ⟨fun pr hpr ↦ hF₀A.1.1 pr (mem_restrict.mp hpr).1,
       fun z w1 w2 h1 h2 ↦ hF₀A.1.2 z w1 w2 (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
    have hFA : IsForcesEqApprox R F :=
      ⟨hFn, fun z hz ↦ hF₀A.2.1 z (mem_dom.mpr (let ⟨w, hw⟩ := mem_dom.mp hz
          ⟨w, (mem_restrict.mp hw).1⟩)),
       fun x y hxy ↦ by
         obtain ⟨w, hw⟩ := mem_dom.mp hxy
         obtain ⟨h0, _, hzD, _, he⟩ := mem_restrict.mp hw
         have hxy0 : ZFSet.pair x y ∈ dom F₀ := mem_dom.mpr ⟨w, h0⟩
         obtain ⟨hxSa, hySb⟩ := ZFSet.pair_mem_prod.mp ((ZFSet.pair_inj.mp he).1 ▸ hzD)
         have hcl0 := (hF₀A.2.2 x y hxy0).1
         have hmem_dom_F π t (hπ : π ∈ dom x) (ht : t ∈ dom y) :
             ZFSet.pair π t ∈ dom F ∧ apply F (ZFSet.pair π t) = apply F₀ (ZFSet.pair π t) := by
           obtain ⟨s0, hs0⟩ := mem_dom.mp hπ; obtain ⟨u0, hu0⟩ := mem_dom.mp ht
           obtain ⟨_, _, e1', hπSa, -⟩ := hSaCl x hxSa _ hs0
           obtain ⟨_, _, e2', htSb, -⟩ := hSbCl y hySb _ hu0
           rw [← (ZFSet.pair_inj.mp e1').1] at hπSa
           rw [← (ZFSet.pair_inj.mp e2').1] at htSb
           obtain ⟨w', hw'⟩ := mem_dom.mp (hcl0 π hπ t ht)
           have hwf := mem_restrict.mpr ⟨hw', _, ZFSet.pair_mem_prod.mpr ⟨hπSa, htSb⟩, _, rfl⟩
           exact ⟨mem_dom.mpr ⟨w', hwf⟩,
             (apply_eq_of_mem hFn hwf).trans (apply_eq_of_mem hF₀A.1 hw').symm⟩
         refine ⟨fun π hπ t ht ↦ (hmem_dom_F π t hπ ht).1, fun q ↦ ?_⟩
         rw [(apply_eq_of_mem hFn hw).trans (apply_eq_of_mem hF₀A.1 h0).symm,
           (hF₀A.2.2 x y hxy0).2 q]
         unfold ForcesEqStep
         refine and_congr_right fun _ ↦ and_congr ?_ ?_
         · refine forall_congr' fun π ↦ forall_congr' fun hπ ↦ forall_congr' fun _ ↦
             forall_congr' fun _ ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦
             forall_congr' fun _ ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦
             exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
             exists_congr fun t ↦ and_congr_right fun ht ↦ exists_congr fun _ ↦
             and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ by
               rw [(hmem_dom_F π t hπ ht).2]
         · refine forall_congr' fun t ↦ forall_congr' fun ht ↦ forall_congr' fun _ ↦
             forall_congr' fun _ ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦
             forall_congr' fun _ ↦ forall_congr' fun _ ↦ forall_congr' fun _ ↦
             exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
             exists_congr fun π ↦ and_congr_right fun hπ ↦ exists_congr fun _ ↦
             and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ by
               rw [(hmem_dom_F π t hπ ht).2]⟩
    have hNames : ∀ x y, ZFSet.pair x y ∈ dom F → IsName R.P x ∧ IsName R.P y := fun x y hxy ↦ by
      obtain ⟨w, hw⟩ := mem_dom.mp hxy
      obtain ⟨_, _, hzD, _, he⟩ := mem_restrict.mp hw
      obtain ⟨hxSa, hySb⟩ := ZFSet.pair_mem_prod.mp ((ZFSet.pair_inj.mp he).1 ▸ hzD)
      exact ⟨(ZFSet.mem_sep.mp hxSa).2, (ZFSet.mem_sep.mp hySb).2⟩
    have habF : ZFSet.pair a b ∈ dom F := by
      obtain ⟨w, hw⟩ := mem_dom.mp habD
      exact mem_dom.mpr ⟨w, mem_restrict.mpr ⟨hw, _, ZFSet.pair_mem_prod.mpr ⟨haSa, hbSb⟩, _, rfl⟩⟩
    exact ⟨F, hFH, eqApprox_of_isForcesEqApprox R hFA hNames, _, pair_apply_mem hFn habF,
      _, _, rfl, rfl, (hFA.mem_apply_iff habF).mpr hFE⟩

/-- `ElemBridge` preserves `ForcesEq` on names in both directions. -/
theorem bridge_forcesEq {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {θ K p a b : ZFSet.{u}} (b0 : ElemBridge V W θ K)
    {P : ForcingPoset V} {Q : ForcingPoset W}
    (hPK : P.P ∈ K) (hPL : P.le ∈ K) (hpK : p ∈ K) (haK : a ∈ K) (hbK : b ∈ K)
    (hPm : b0.map P.P = Q.P) (hLm : b0.map P.le = Q.le)
    (hPowV : TransitiveModel.powersetIn V P.P ∈ HThetaSpace V θ)
    (hPowW : TransitiveModel.powersetIn W Q.P ∈ HThetaSpace W θ)
    (haN : IsName P.P a) (hbN : IsName P.P b) :
    ForcesEq P p a b ↔ ForcesEq Q (b0.map p) (b0.map a) (b0.map b) := by
  obtain ⟨φ, hφ⟩ := pureFormula_forcesEq_on_names
  let ρ : ℕ → ZFSet.{u} := fun | 0 => P.P | 1 => P.le | 2 => p | 3 => a | _ => b
  have hρK i : ρ i ∈ K := by rcases i with _ | _ | _ | _ | _ <;> assumption
  rw [← hφ b0.source.toHThetaSize P hPowV (b0.source.member hPL)
        (b0.source.member hpK) (b0.source.member haK) (b0.source.member hbK) haN hbN
        ρ rfl rfl rfl rfl rfl (fun i ↦ b0.source.member (hρK i)),
      b0.transfer φ ρ hρK,
      hφ b0.target Q hPowW (hLm ▸ b0.image hPL)
        (b0.image hpK) (b0.image haK) (b0.image hbK)
        (bridge_isName b0 hPK hPm haK haN) (bridge_isName b0 hPK hPm hbK hbN)
        (b0.map ∘ ρ) hPm hLm rfl rfl rfl (fun i ↦ b0.image (hρK i))]

/-- `ElemBridge` preserves `ForcesMem` on names in both directions. -/
theorem bridge_forcesMem {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {θ K p σ τ : ZFSet.{u}} (b0 : ElemBridge V W θ K)
    {P : ForcingPoset V} {Q : ForcingPoset W}
    (hPK : P.P ∈ K) (hPL : P.le ∈ K) (hpK : p ∈ K) (hσK : σ ∈ K) (hτK : τ ∈ K)
    (hPm : b0.map P.P = Q.P) (hLm : b0.map P.le = Q.le)
    (hPowV : TransitiveModel.powersetIn V P.P ∈ HThetaSpace V θ)
    (hPowW : TransitiveModel.powersetIn W Q.P ∈ HThetaSpace W θ)
    (hσN : IsName P.P σ) (hτN : IsName P.P τ) :
    ForcesMem P p σ τ ↔ ForcesMem Q (b0.map p) (b0.map σ) (b0.map τ) := by
  obtain ⟨φEq, hφEq⟩ := pureFormula_forcesEq_on_names
  let sh : ℕ → ℕ := fun | 0 => 6 | 1 => 7 | 2 => 5 | 3 => 9 | _ => 2
  have hPairPF : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
      ∃ u ∈ ρ 0, ∃ η ∈ u, ∃ v ∈ ρ 0, ∃ t ∈ v,
        ρ 0 = ZFSet.pair η t ∧ ZFSet.pair (ρ 1) t ∈ ρ 3 ∧
          Realize T φEq (fun | 0 => ρ 2 | 1 => ρ 3 | 2 => ρ 1 | 3 => ρ 5 | _ => η) := by
    have hAtom : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
        ρ 4 = ZFSet.pair (ρ 2) (ρ 0) ∧ ZFSet.pair (ρ 5) (ρ 0) ∈ ρ 7 ∧
          Realize T φEq (ρ ∘ sh) :=
      (PureDelta0.isPair 2 0 4).toPureFormula.and
        ((PureDelta0.pair_mem 5 0 7).toPureFormula.and
          ⟨φEq.reindex sh, fun T _ η _ ↦ realize_reindex T sh φEq η⟩)
    let hB := PureFormula.bex 0 (PureFormula.bex 0 (PureFormula.bex 2 (PureFormula.bex 0 hAtom)))
    exact hB.of_iff fun T _ ρ _ ↦ by
        simp only [envCons_zero, envCons_succ, sh]
        refine exists_congr fun u ↦ and_congr_right fun _ ↦
          exists_congr fun η ↦ and_congr_right fun _ ↦
          exists_congr fun v ↦ and_congr_right fun _ ↦
          exists_congr fun t ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦
          iff_of_eq (congrArg (Realize T φEq) (funext fun i ↦ by
            rcases i with _ | _ | _ | _ | _ <;> rfl))
  have hPF : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
      ρ 2 ∈ ρ 0 ∧ ∀ q ∈ ρ 0, ZFSet.pair q (ρ 2) ∈ ρ 1 →
        ∃ r ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧
          ∃ pr ∈ ρ 4, ∃ u ∈ pr, ∃ η ∈ u, ∃ v ∈ pr, ∃ t ∈ v,
            pr = ZFSet.pair η t ∧ ZFSet.pair r t ∈ ρ 1 ∧
              Realize T φEq (fun | 0 => ρ 0 | 1 => ρ 1 | 2 => r | 3 => ρ 3 | _ => η) := by
    have hIn : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
        ∃ u ∈ ρ 0, ∃ η ∈ u, ∃ v ∈ ρ 0, ∃ t ∈ v,
          ρ 0 = ZFSet.pair η t ∧ ZFSet.pair (ρ 1) t ∈ ρ 3 ∧
            Realize T φEq (fun | 0 => ρ 2 | 1 => ρ 3 | 2 => ρ 1 | 3 => ρ 5 | _ => η) := hPairPF
    exact (PureDelta0.mem 2 0).toPureFormula.and
      (PureFormula.ball 0 ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp
        (PureFormula.bex 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.and
          (PureFormula.bex 6 (hIn.reindex fun
            | 0 => 0 | 1 => 1 | 2 => 3 | 3 => 4 | 4 => 5 | _ => 6))))))
  have hIff {U : Set ZFSet.{u}} [TransitiveModel U] (s : HThetaSize U θ) (R : ForcingPoset U)
      (hPow : TransitiveModel.powersetIn U R.P ∈ HThetaSpace U θ)
      (hRL : R.le ∈ HThetaSpace U θ) {p0 σ0 τ0 : ZFSet.{u}}
      (hp0 : p0 ∈ HThetaSpace U θ) (hσ0 : σ0 ∈ HThetaSpace U θ) (hτ0 : τ0 ∈ HThetaSpace U θ)
      (hσ0N : IsName R.P σ0) (hτ0N : IsName R.P τ0) :
      (p0 ∈ R.P ∧ ∀ q ∈ R.P, R.Le q p0 →
        ∃ r ∈ R.P, R.Le r q ∧
          ∃ pr ∈ τ0, ∃ u ∈ pr, ∃ η ∈ u, ∃ v ∈ pr, ∃ t ∈ v,
            pr = ZFSet.pair η t ∧ R.Le r t ∧
              Realize (HThetaSpace U θ) φEq
                (fun | 0 => R.P | 1 => R.le | 2 => r | 3 => σ0 | _ => η)) ↔
      ForcesMem R p0 σ0 τ0 := by
    unfold ForcesMem
    have hRP : R.P ∈ HThetaSpace U θ :=
      s.down hPow ((mem_powersetIn R.P_mem).mpr ⟨R.P_mem, fun _ h ↦ h⟩)
    refine and_congr_right fun _ ↦ forall_congr' fun q ↦ forall_congr' fun _ ↦
      imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun hrR ↦
      and_congr_right fun _ ↦ ?_
    constructor
    · rintro ⟨pr, hpr, _, _, η, _, _, _, t, _, rfl, hrt, hEq⟩
      have hηH : η ∈ HThetaSpace U θ :=
        s.down (s.down (s.down hτ0 hpr) (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_pair.mpr (.inl rfl))
      have hηN' : IsName R.P η := by
        obtain ⟨η', t', e, -, hN'⟩ := (isName_iff.mp hτ0N) _ hpr
        exact (ZFSet.pair_inj.mp e).1 ▸ hN'
      have hFE := (hφEq s R hPow hRL (s.down hRP hrR) hσ0 hηH hσ0N hηN'
        (fun | 0 => R.P | 1 => R.le | 2 => r | 3 => σ0 | _ => η) rfl rfl rfl rfl rfl
        (fun i ↦ by rcases i with _ | _ | _ | _ | _ <;>
          first | exact hRP | exact hRL | exact s.down hRP hrR | exact hσ0 | exact hηH)).mp hEq
      exact ⟨η, t, hpr, hrt.mem_right, hrt, hFE⟩
    · rintro ⟨η, t, hpr, -, hrt, hFE⟩
      have hηH : η ∈ HThetaSpace U θ :=
        s.down (s.down (s.down hτ0 hpr) (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_pair.mpr (.inl rfl))
      have hηN' : IsName R.P η := by
        obtain ⟨η', t', e, -, hN'⟩ := (isName_iff.mp hτ0N) _ hpr
        exact (ZFSet.pair_inj.mp e).1 ▸ hN'
      have hEq := (hφEq s R hPow hRL (s.down hRP hrR) hσ0 hηH hσ0N hηN'
        (fun | 0 => R.P | 1 => R.le | 2 => r | 3 => σ0 | _ => η) rfl rfl rfl rfl rfl
        (fun i ↦ by rcases i with _ | _ | _ | _ | _ <;>
          first | exact hRP | exact hRL | exact s.down hRP hrR | exact hσ0 | exact hηH)).mpr hFE
      exact ⟨ZFSet.pair η t, hpr, {η}, ZFSet.mem_insert _ _, η, ZFSet.mem_singleton.mpr rfl,
        {η, t}, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl),
        t, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), rfl, hrt, hEq⟩
  obtain ⟨φM, hφM⟩ := hPF
  let ρ : ℕ → ZFSet.{u} := fun | 0 => P.P | 1 => P.le | 2 => p | 3 => σ | _ => τ
  have hρK i : ρ i ∈ K := by rcases i with _ | _ | _ | _ | _ <;> assumption
  have hV : ForcesMem P p σ τ ↔ Realize (HThetaSpace V θ) φM ρ :=
    (hIff b0.source.toHThetaSize P hPowV (b0.source.member hPL)
      (b0.source.member hpK) (b0.source.member hσK) (b0.source.member hτK) hσN hτN).symm.trans
      (hφM (HThetaSpace V θ) (fun _ _ hu hv ↦ b0.source.down hu hv) ρ
        (fun i ↦ b0.source.member (hρK i))).symm
  have hW : Realize (HThetaSpace W θ) φM (b0.map ∘ ρ) ↔
      ForcesMem Q (b0.map p) (b0.map σ) (b0.map τ) :=
    (hφM (HThetaSpace W θ) (fun _ _ hu hv ↦ b0.target.down hu hv) (b0.map ∘ ρ)
      (fun i ↦ b0.image (hρK i))).trans (by
      have h := hIff b0.target Q hPowW (hLm ▸ b0.image hPL)
        (b0.image hpK) (b0.image hσK) (b0.image hτK)
        (bridge_isName b0 hPK hPm hσK hσN) (bridge_isName b0 hPK hPm hτK hτN)
      simpa only [ρ, hPm, hLm, ForcingPoset.Le, Function.comp_apply] using h)
  exact hV.trans ((b0.transfer φM ρ hρK).trans hW)

end TopologyByExample.Forcing.Elementary
