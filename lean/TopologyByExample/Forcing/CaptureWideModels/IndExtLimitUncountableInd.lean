/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtLimitUncountable
public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanMain
public import TopologyByExample.Forcing.Tools.ElemGeneric

/-!
# `HasIndExt` at uncountable-cofinality limit cuts

Proves `indGenAt_limit_uncountable_cof`, `elemExtAt_limit_uncountable_cof`,
and `hasIndExt_limit_uncountable_cof` for a limit cut `δ` of uncountable
cofinality (`cf(δ) > ω`) on `RemapStageData s c P_tag δ`:

1. `pair_stage_le_iff` and `pair_stage_compat_of_compat`: on conditions
   supported below `j ∈ δ`, the stage order coincides with the full order
   and full compatibility restricts down to `j`.
2. `pair_maxAntichain_lift`: a maximal antichain of `(I.stage j hj).poset`
   remains a maximal antichain of `I.poset` (using `I.hasProjection_cut.lift`).
3. `elem_bound_of_mem_P` and `elem_bound_of_max_antichain`: every condition
   and every countable maximal antichain `A ∈ N` of `(S.iters n).poset`
   (with `N ≺ H(θ)^{s.middle}`) has all coordinate supports bounded below
   some cut `j ∈ N ∩ δ`, and `A` remains a maximal antichain at `j`.
4. `restrict_elemGeneric_of_stage`: restricting an `N`-generic filter from
   `δ` (or `j₂ ∈ δ`) down to `j₁ ⊆ j₂` preserves `IsElemGeneric`,
   `MatchesBase`, and `ExtendsElem`.
5. `indGenAt_limit_uncountable_cof`: assembles `G_x := ⋃_{j ∈ N ∩ δ} G_{x, j}`
   inside `W₀ := s.middle[G₀]`, proving membership in `W₀` by Separation via
   `elemUnique_of_towerRO` and bounded definability, and verifying
   `IsElemGeneric`, `MatchesBase`, and `ExtendsElem` via
   `isElemGeneric_of_meets_countable_max_antichain`.
6. `elemExtAt_limit_uncountable_cof` and `hasIndExt_limit_uncountable_cof`:
   lift `ElemExtAt` from the cut `j ∈ N ∩ δ` bounding `dom q` (with
   forbidden set `E₀ ∪ V₀`) back to `δ` via `indGenAt_limit_uncountable_cof`
   and `elemUnique_of_towerRO`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta
open Tools (exists_elem_max_antichain_countable isElemGeneric_of_meets_countable_max_antichain
  HThetaFormula HThetaTerm elem_witness_of_HTheta)

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Stage-order agreement and lifting maximal antichains -/

/-- Transport `IsGeneric` across an equality of forcing posets. -/
theorem isGeneric_congr_poset {M : Set ZFSet.{u}} [TransitiveModel M]
    {P₁ P₂ : ForcingPoset M} (h : P₁ = P₂) {G : Set ZFSet.{u}} (hG : IsGeneric P₁ G) :
    IsGeneric P₂ G := by subst h; exact hG

private theorem mem_P_congr_poset {M : Set ZFSet.{u}} [TransitiveModel M]
    {P₁ P₂ : ForcingPoset M} (h : P₁ = P₂) {x : ZFSet.{u}} :
    x ∈ P₁.P ↔ x ∈ P₂.P := by subst h; rfl

private theorem le_congr_poset {M : Set ZFSet.{u}} [TransitiveModel M]
    {P₁ P₂ : ForcingPoset M} (h : P₁ = P₂) {x y : ZFSet.{u}} :
    P₁.Le x y ↔ P₂.Le x y := by subst h; rfl

private theorem stage_le_0n {S : RemapStageData s c P_tag δ} {n : ℕ} {x y : ZFSet.{u}} :
    (S.iters (0 + n)).poset.Le x y ↔ (S.iters n).poset.Le x y := by
  have aux : ∀ m (hm : m = 0 + n),
      (S.iters (0 + n)).poset.Le x y ↔ (S.iters m).poset.Le x y := by
    rintro _ rfl; exact Iff.rfl
  exact aux n (Nat.zero_add n).symm

/-- `apply (S.emb 0 n).fn p` lies in `(S.iters n).poset.P` (handling `0 + n = n`). -/
private theorem stage_emb0_mem_P {S : RemapStageData s c P_tag δ}
    {n : ℕ} {p : ZFSet.{u}} (hp : p ∈ (S.iters 0).poset.P) :
    apply (S.emb 0 n).fn p ∈ (S.iters n).poset.P := by
  have aux : ∀ m (hm : m = 0 + n),
      apply (S.emb 0 n).fn p ∈ (S.iters m).poset.P := by
    rintro _ rfl; exact (S.emb 0 n).apply_mem_P hp
  exact aux n (Nat.zero_add n).symm

/-- On conditions belonging to `(I.stage j hj).poset.P`, the stage ordering
coincides with the full ordering `I.poset.Le`. -/
theorem pair_stage_le_iff {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ) {j : ZFSet.{u}} (hj : j ∈ δ)
    {p q : ZFSet.{u}}
    (hp : p ∈ (I.stage j hj).poset.P) (hq : q ∈ (I.stage j hj).poset.P) :
    (I.stage j hj).poset.Le p q ↔ I.poset.Le p q := by
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
  obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hq
  have hsub : j ⊆ δ := I.ord.isTransitive j hj
  rw [(I.stage j hj).le_iff, I.le_iff]
  constructor
  · rintro ⟨_, _, _, _, hle, hpe⟩
    exact ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono hsub), hb,
      mem_pool.mpr ((mem_pool.mp hv).mono hsub), hle, hpe⟩
  · rintro ⟨_, _, _, _, hle, hpe⟩
    exact ⟨ha, hu, hb, hv, hle, hpe⟩

/-- Restricting a condition of `I.stage j hj` to `j` is the identity. -/
private theorem restrict_eq_self_of_pool {M : CTM.{u}} {C : Plan M.carrier true}
    {j z : ZFSet.{u}} (hz : z ∈ C.pool j) : restrict z j = z :=
  ZFSet.ext fun x ↦ by
    simp only [mem_restrict]
    exact ⟨And.left, fun hx ↦ by
      obtain ⟨k, _, y, _, rfl⟩ := ZFSet.mem_prod.mp ((mem_pool.mp hz).sub hx)
      exact ⟨hx, k, (mem_pool.mp hz).bound (mem_dom.mpr ⟨y, hx⟩), y, rfl⟩⟩

/-- Restricting a common lower bound to `j ∈ δ` projects compatibility from
`I.poset` down to `(I.stage j hj).poset`. -/
theorem pair_stage_compat_of_compat {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ) {j : ZFSet.{u}} (hj : j ∈ δ)
    {p q : ZFSet.{u}}
    (hp : p ∈ (I.stage j hj).poset.P) (hq : q ∈ (I.stage j hj).poset.P)
    (hc : I.poset.Compat p q) :
    (I.stage j hj).poset.Compat p q := by
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
  obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hq
  obtain ⟨w, hwP, hwp, hwq⟩ := hc
  obtain ⟨cw, hcw, uw, huw, rfl⟩ := ZFSet.mem_prod.mp hwP
  have hjm : j ∈ M.carrier := TransitiveModel.trans I.mem hj
  have hjo : j.IsOrdinal := I.ord.mem hj
  have huwj : restrict uw j ∈ C.pool j := mem_pool.mpr ((mem_pool.mp huw).cut hjm)
  refine ⟨ZFSet.pair cw (restrict uw j), ZFSet.pair_mem_prod.mpr ⟨hcw, huwj⟩, ?_, ?_⟩
  · obtain ⟨_, _, _, _, hble, hpe⟩ := I.le_iff.mp hwp
    have hcut := hpe.cut (mem_pool.mp huw).fn (mem_pool.mp hu).fn hjo
    rw [restrict_eq_self_of_pool hu] at hcut
    exact (I.stage j hj).le_iff.mpr ⟨hcw, huwj, ha, hu, hble, hcut⟩
  · obtain ⟨_, _, _, _, hble, hqe⟩ := I.le_iff.mp hwq
    have hcut := hqe.cut (mem_pool.mp huw).fn (mem_pool.mp hv).fn hjo
    rw [restrict_eq_self_of_pool hv] at hcut
    exact (I.stage j hj).le_iff.mpr ⟨hcw, huwj, hb, hv, hble, hcut⟩

/-- Every condition extends its restriction to an earlier cut `j ⊆ δ`. -/
theorem pair_le_cut {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ) {j : ZFSet.{u}} (hj : j ⊆ δ)
    (hjm : j ∈ M.carrier) (hjo : j.IsOrdinal)
    {a u : ZFSet.{u}} (ha : a ∈ B.P) (hu : u ∈ C.pool δ) :
    I.poset.Le (ZFSet.pair a u) (ZFSet.pair a (restrict u j)) := by
  have huj : restrict u j ∈ C.pool δ :=
    mem_pool.mpr (((mem_pool.mp hu).cut hjm).mono hj)
  have hdom : dom (restrict u j) ⊆ dom u := fun k hk ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hk
    exact mem_dom.mpr ⟨y, (mem_restrict.mp hy).1⟩
  refine I.le_iff.mpr ⟨ha, hu, ha, huj, B.le_refl a ha, hdom, fun k hk ↦ ?_⟩
  obtain ⟨y, hy⟩ := mem_dom.mp hk
  obtain ⟨_, k', hk', _, he⟩ := mem_restrict.mp hy
  have hkj : k ∈ j := (ZFSet.pair_inj.mp he).1 ▸ hk'
  have h1 : restrict u k = restrict (restrict u j) k := ZFSet.ext fun x ↦ by
    simp only [mem_restrict]
    exact ⟨fun ⟨hx, l, hl, z, hz⟩ ↦
        ⟨⟨hx, l, hjo.isTransitive k hkj hl, z, hz⟩, l, hl, z, hz⟩,
      fun ⟨⟨hx, _⟩, l, hl, z, hz⟩ ↦ ⟨hx, l, hl, z, hz⟩⟩
  have h2 : apply u k = apply (restrict u j) k :=
    (apply_restrict (mem_pool.mp hu).fn (hdom hk) hkj).symm
  rw [← h2]
  exact (I.le_iff.mp (I.poset.le_refl _ (ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩))).2.2.2.2.2.2
    k (hdom hk)

/-- If `apply (cutGraph I (I.stage j hj)) q ≤ r` for `r ∈ (I.stage j hj).poset.P`,
then `q ≤ r` in `I.poset`. -/
theorem pair_le_of_cut_le {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ) {j : ZFSet.{u}} (hj : j ∈ δ)
    {q r : ZFSet.{u}} (hq : q ∈ I.poset.P) (hr : r ∈ (I.stage j hj).poset.P)
    (hle : (I.stage j hj).poset.Le (apply (PairIter.cutGraph I (I.stage j hj)) q) r) :
    I.poset.Le q r := by
  have hsub : j ⊆ δ := I.ord.isTransitive j hj
  obtain ⟨aq, haq, uq, huq, rfl⟩ := ZFSet.mem_prod.mp hq
  obtain ⟨ar, har, ur, hur, rfl⟩ := ZFSet.mem_prod.mp hr
  rw [PairIter.apply_cutGraph I (I.stage j hj) hsub haq huq] at hle
  obtain ⟨_, _, _, _, hble, hpe⟩ := (I.stage j hj).le_iff.mp hle
  have hdom : dom ur ⊆ dom uq := fun k hk ↦ by
    have h1 := hpe.1 hk
    rw [dom_restrict] at h1
    exact (ZFSet.mem_inter.mp h1).1
  refine I.le_iff.mpr ⟨haq, huq, har, mem_pool.mpr ((mem_pool.mp hur).mono hsub), hble, hdom,
    fun k hk ↦ ?_⟩
  have hkj := (mem_pool.mp hur).bound hk
  have h1 : restrict uq k = restrict (restrict uq j) k := ZFSet.ext fun x ↦ by
    simp only [mem_restrict]
    exact ⟨fun ⟨hx, l, hl, y, he⟩ ↦
        ⟨⟨hx, l, (I.ord.mem hj).isTransitive k hkj hl, y, he⟩, l, hl, y, he⟩,
      fun ⟨⟨hx, _⟩, l, hl, y, he⟩ ↦ ⟨hx, l, hl, y, he⟩⟩
  have h2 : apply uq k = apply (restrict uq j) k :=
    (apply_restrict (mem_pool.mp huq).fn (hdom hk) hkj).symm
  rw [h1, h2]
  exact hpe.2 k hk

/-- A maximal antichain of `(I.stage j hj).poset` remains a maximal antichain
of `I.poset`. -/
theorem pair_maxAntichain_lift {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ) {j : ZFSet.{u}} (hj : j ∈ δ) {A : ZFSet.{u}}
    (hmax : (I.stage j hj).poset.IsMaxAntichain A) :
    I.poset.IsMaxAntichain A := by
  have hsub : j ⊆ δ := I.ord.isTransitive j hj
  have hAP : ∀ p ∈ A, p ∈ (I.stage j hj).poset.P := hmax.1.1
  have hliftP : ∀ {p}, p ∈ (I.stage j hj).poset.P → p ∈ I.poset.P := fun hp ↦ by
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono hsub)⟩
  refine ⟨⟨fun p hp ↦ hliftP (hAP p hp), fun p hp q hq hne hc ↦
      hmax.1.2 p hp q hq hne (pair_stage_compat_of_compat I hj (hAP p hp) (hAP q hq) hc)⟩,
    fun p hp ↦ ?_⟩
  have hπ := I.hasProjection_cut (I.stage j hj) hsub
  obtain ⟨r, hrA, w, hwP, hwp, hwr⟩ := hmax.2 _ (apply_mem_codomain hπ.func hp)
  obtain ⟨q', hq'P, hq'p, hq'w⟩ := hπ.lift p hp w hwP hwp
  refine ⟨r, hrA, q', hq'P, hq'p, pair_le_of_cut_le I hj hq'P (hAP r hrA)
    (hq'w.trans hwr)⟩

/-! ### 2. Bounding supports in `N ∩ δ` -/

/-- Helper: every condition in `I.poset.P ∩ N` has its support bounded by
some cut `j ∈ N ∩ δ`. -/
theorem elem_bound_of_mem_P {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ)
    (hcof : ∀ Z ∈ M.carrier, Z ⊆ δ → IsCountableIn M.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    {θ N p : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hδN : δ ∈ N) (hpP : p ∈ I.poset.P) (hpN : p ∈ N) :
    ∃ j, ∃ hj : j ∈ δ, j ∈ N ∧ p ∈ (I.stage j hj).poset.P := by
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  obtain ⟨a, ha, u, hu, hpeq⟩ := ZFSet.mem_prod.mp hpP
  have hcnt := isCountableIn_dom_of_mem_pool hu
  have hsub : dom u ⊆ δ := (mem_pool.mp hu).bound
  obtain ⟨j₀, hj₀, hbd₀⟩ := hcof (dom u) (dom_mem (mem_pool.mp hu).mem) hsub hcnt
  have hfm : HThetaFormula M.carrier θ fun ρ ↦
      ∀ a' ∈ heredCardLtIn M.carrier θ, ∀ u' ∈ heredCardLtIn M.carrier θ,
        ρ 2 = ZFSet.pair a' u' →
        ∀ l ∈ heredCardLtIn M.carrier θ,
          (∃ y ∈ heredCardLtIn M.carrier θ, ZFSet.pair l y ∈ u') → l ∈ ρ 0 :=
    HThetaFormula.all (HThetaFormula.all
      ((HThetaFormula.eq (HThetaTerm.var 4)
          (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))).imp
       (HThetaFormula.all
         ((HThetaFormula.ex (HThetaFormula.mem
             (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))
             (HThetaTerm.var 2))).imp
          (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 3))))))
  have hfm_ex : HThetaFormula M.carrier θ fun ρ ↦
      ρ 0 ∈ ρ 1 ∧
      ∀ a' ∈ heredCardLtIn M.carrier θ, ∀ u' ∈ heredCardLtIn M.carrier θ,
        ρ 2 = ZFSet.pair a' u' →
        ∀ l ∈ heredCardLtIn M.carrier θ,
          (∃ y ∈ heredCardLtIn M.carrier θ, ZFSet.pair l y ∈ u') → l ∈ ρ 0 :=
    (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1)).and hfm
  have huH : u ∈ heredCardLtIn M.carrier θ := by
    have hp_pair : ZFSet.pair a u ∈ heredCardLtIn M.carrier θ := hpeq.symm ▸ hEl.1 hpN
    exact hH _ (hH _ hp_pair (ZFSet.mem_pair.mpr (.inr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  have haH : a ∈ heredCardLtIn M.carrier θ := by
    have hp_pair : ZFSet.pair a u ∈ heredCardLtIn M.carrier θ := hpeq.symm ▸ hEl.1 hpN
    exact hH _ (hH _ hp_pair (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  obtain ⟨j, hjN, hjδ, hbd⟩ := Tools.elem_witness_of_HTheta hθM hθReg hωθ hEl hfm_ex
    (l := [δ, p]) (by intro z hz; rcases List.mem_cons.mp hz with rfl | hz
                      · exact hδN
                      · exact (List.mem_singleton.mp hz) ▸ hpN)
    ⟨δ, hδN⟩
    ⟨j₀, hH _ (hEl.1 hδN) hj₀, hj₀, fun a' _ u' _ he l _ ⟨y, _, hly⟩ ↦ by
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hpeq.symm.trans he)
      exact hbd₀ l (mem_dom.mpr ⟨y, hly⟩)⟩
  refine ⟨j, hjδ, hjN, ?_⟩
  rw [hpeq]
  refine ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr
    ⟨(mem_pool.mp hu).mem, (mem_pool.mp hu).sub, (mem_pool.mp hu).fn,
      fun l hl ↦ ?_, (mem_pool.mp hu).pattern⟩⟩
  obtain ⟨y, hy⟩ := mem_dom.mp hl
  have hlH : l ∈ heredCardLtIn M.carrier θ :=
    hH _ (hH _ (hH _ huH hy) (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  have hyH : y ∈ heredCardLtIn M.carrier θ :=
    hH _ (hH _ (hH _ huH hy) (ZFSet.mem_pair.mpr (.inr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  exact hbd a haH u huH hpeq l hlH ⟨y, hyH, hy⟩

/-- Every countable maximal antichain `A ∈ N` of `I.poset` has all supports
bounded below some cut `j ∈ N ∩ δ`, and remains a maximal antichain of
`(I.stage j hj).poset`. -/
theorem elem_bound_of_max_antichain {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ)
    (hcof : ∀ Z ∈ M.carrier, Z ⊆ δ → IsCountableIn M.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    {θ N A : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hδN : δ ∈ N) (hAN : A ∈ N)
    (hAcnt : IsCountableIn M.carrier A) (hAMax : I.poset.IsMaxAntichain A) :
    ∃ j, ∃ hj : j ∈ δ, j ∈ N ∧
      A ⊆ (I.stage j hj).poset.P ∧
      (I.stage j hj).poset.IsMaxAntichain A := by
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hAM : A ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
  have hδM : δ ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hδN)).1
  let Z := ZFSet.sep (fun l ↦ ∃ p ∈ A, ∃ a ∈ B.P, ∃ u ∈ C.pool δ,
    p = ZFSet.pair a u ∧ l ∈ dom u) δ
  have hZM : Z ∈ M.carrier := by
    have _ := hAM; have _ := B.P_mem; have _ := C.pool_mem I.mem
    exact sep_mem_of_definable (by zfdef) hδM
  have hZcnt : IsCountableIn M.carrier Z := by
    let g_dom (p : ZFSet.{u}) : ZFSet.{u} :=
      ZFSet.sep (fun l ↦ ∃ a ∈ B.P, ∃ u ∈ C.pool δ, p = ZFSet.pair a u ∧ l ∈ dom u) δ
    have hg_def : Definable2 M.carrier fun p y ↦ y = g_dom p := by
      have _ := B.P_mem; have _ := C.pool_mem I.mem
      have h1 : Definable2 M.carrier fun p y ↦
          ∀ l ∈ M.carrier, l ∈ y ↔ l ∈ δ ∧ ∃ a ∈ B.P, ∃ u ∈ C.pool δ,
            p = ZFSet.pair a u ∧ l ∈ dom u := by zfdef
      exact h1.of_iff fun ρ hρ ↦ by
        have hgm : g_dom (ρ 0) ∈ M.carrier := by
          have _ := hρ 0; exact sep_mem_of_definable (by zfdef) hδM
        constructor
        · intro hall; exact ZFSet.ext fun l ↦ by
            by_cases hl : l ∈ M.carrier
            · exact (hall l hl).trans (by
                change (l ∈ δ ∧ ∃ a ∈ B.P, ∃ u ∈ C.pool δ, ρ 0 = ZFSet.pair a u ∧ l ∈ dom u) ↔
                  l ∈ ZFSet.sep (fun l ↦ ∃ a ∈ B.P, ∃ u ∈ C.pool δ,
                    ρ 0 = ZFSet.pair a u ∧ l ∈ dom u) δ
                rw [ZFSet.mem_sep])
            · exact ⟨fun h ↦ (hl (TransitiveModel.trans (hρ 1) h)).elim,
                fun h ↦ (hl (TransitiveModel.trans hgm h)).elim⟩
        · intro he l _; rw [he]; exact ZFSet.mem_sep
    obtain ⟨F, hFm, hFf, hFs⟩ := exists_selector_of_definable hAM (powersetIn_mem hδM) hg_def
      fun p hp ↦ by
        have hgm : g_dom p ∈ M.carrier := by
          have _ : p ∈ M.carrier := TransitiveModel.trans hAM hp
          have _ := B.P_mem; have _ := C.pool_mem I.mem
          exact sep_mem_of_definable (by zfdef) hδM
        exact ⟨g_dom p, (mem_powersetIn hδM).mpr ⟨hgm, ZFSet.sep_subset⟩, rfl⟩
    have hZ_eq : Z = ZFSet.sUnion (ran F) := by
      ext l; simp only [Z, ZFSet.mem_sep, ZFSet.mem_sUnion, mem_ran]; constructor
      · rintro ⟨hlδ, p, hpA, h⟩
        exact ⟨g_dom p, ⟨p, hFs p hpA ▸ CaptureVertices.graph hFf hpA⟩,
          ZFSet.mem_sep.mpr ⟨hlδ, h⟩⟩
      · rintro ⟨y, ⟨p, hp⟩, hl⟩
        have hpA := (ZFSet.pair_mem_prod.mp (hFf.1 hp)).1
        have hye : y = g_dom p :=
          (apply_eq_of_mem (isFunction_of_isFunc hFf) hp).symm.trans (hFs p hpA)
        rw [hye, ZFSet.mem_sep] at hl
        exact ⟨hl.1, p, hpA, hl.2⟩
    rw [hZ_eq]
    refine isCountableIn_sUnion_of_isCountableIn (ran_mem hFm)
      (countable_range hAM hAcnt hFm hFf) fun y hy ↦ ?_
    obtain ⟨p, hp⟩ := mem_ran.mp hy
    have hpA := (ZFSet.pair_mem_prod.mp (hFf.1 hp)).1
    have hye : y = g_dom p :=
      (apply_eq_of_mem (isFunction_of_isFunc hFf) hp).symm.trans (hFs p hpA)
    rw [hye]
    obtain ⟨a, ha, u, hu, hpeq⟩ := ZFSet.mem_prod.mp (hAMax.1.1 hpA)
    have hsub : g_dom p = dom u := ZFSet.ext fun l ↦ by
      simp only [g_dom, ZFSet.mem_sep]; constructor
      · rintro ⟨_, _, _, u', _, he, hl⟩
        obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hpeq.symm.trans he); exact hl
      · intro hl; exact ⟨(mem_pool.mp hu).bound hl, a, ha, u, hu, hpeq, hl⟩
    rw [hsub]
    exact isCountableIn_dom_of_mem_pool hu
  obtain ⟨j₀, hj₀, hbd₀⟩ := hcof Z hZM ZFSet.sep_subset hZcnt
  have hfm :=
    (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1)).and
      (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 3)).imp
        (HThetaFormula.all (HThetaFormula.all
          ((HThetaFormula.eq (HThetaTerm.var 2)
              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))).imp
           (HThetaFormula.all
             ((HThetaFormula.ex (HThetaFormula.mem
                 (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))
                 (HThetaTerm.var 2))).imp
              (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 4)))))))))
  obtain ⟨j, hjN, hjδ, hbd⟩ := Tools.elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
    (l := [δ, A]) (by intro z hz; rcases List.mem_cons.mp hz with rfl | hz
                      · exact hδN
                      · exact (List.mem_singleton.mp hz) ▸ hAN)
    ⟨δ, hδN⟩
    ⟨j₀, hH _ (hEl.1 hδN) hj₀, hj₀, fun p _ hpA a _ u _ he l _ ⟨y, _, hly⟩ ↦ by
      dsimp only [envCons, envOfList] at hpA he hly ⊢
      obtain ⟨a₀, ha₀, u₀, hu₀, hpeq⟩ := ZFSet.mem_prod.mp (hAMax.1.1 hpA)
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hpeq.symm.trans he)
      exact hbd₀ l (ZFSet.mem_sep.mpr
        ⟨(mem_pool.mp hu₀).bound (mem_dom.mpr ⟨y, hly⟩),
          p, hpA, a₀, ha₀, u₀, hu₀, hpeq, mem_dom.mpr ⟨y, hly⟩⟩)⟩
  dsimp only [envCons, envOfList] at hbd
  have hAsub : A ⊆ (I.stage j hjδ).poset.P := fun p hpA ↦ by
    obtain ⟨a, ha, u, hu, hpeq⟩ := ZFSet.mem_prod.mp (hAMax.1.1 hpA)
    have hpH : p ∈ heredCardLtIn M.carrier θ := hH _ (hEl.1 hAN) hpA
    have hp_pair : ZFSet.pair a u ∈ heredCardLtIn M.carrier θ := hpeq.symm ▸ hpH
    have haH : a ∈ heredCardLtIn M.carrier θ :=
      hH _ (hH _ hp_pair (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
    have huH : u ∈ heredCardLtIn M.carrier θ :=
      hH _ (hH _ hp_pair (ZFSet.mem_pair.mpr (.inr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    rw [hpeq]
    refine ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr
      ⟨(mem_pool.mp hu).mem, (mem_pool.mp hu).sub, (mem_pool.mp hu).fn,
        fun l hl ↦ ?_, (mem_pool.mp hu).pattern⟩⟩
    obtain ⟨y, hy⟩ := mem_dom.mp hl
    have hlH : l ∈ heredCardLtIn M.carrier θ :=
      hH _ (hH _ (hH _ huH hy) (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
    have hyH : y ∈ heredCardLtIn M.carrier θ :=
      hH _ (hH _ (hH _ huH hy) (ZFSet.mem_pair.mpr (.inr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    exact hbd p hpH hpA a haH u huH hpeq l hlH ⟨y, hyH, hy⟩
  refine ⟨j, hjδ, hjN, hAsub, ⟨hAsub, fun p hp q hq hne hc ↦ ?_⟩, fun p hp ↦ ?_⟩
  · obtain ⟨w, hwP, hwp, hwq⟩ := hc
    have hsub : j ⊆ δ := I.ord.isTransitive j hjδ
    exact hAMax.1.2 p hp q hq hne
      ⟨w, by
        obtain ⟨aw, haw, uw, huw, rfl⟩ := ZFSet.mem_prod.mp hwP
        exact ZFSet.pair_mem_prod.mpr ⟨haw, mem_pool.mpr ((mem_pool.mp huw).mono hsub)⟩,
       (pair_stage_le_iff I hjδ hwP (hAsub hp)).mp hwp,
       (pair_stage_le_iff I hjδ hwP (hAsub hq)).mp hwq⟩
  · have hsub : j ⊆ δ := I.ord.isTransitive j hjδ
    have hp' : p ∈ I.poset.P := by
      obtain ⟨ap, hap, up, hup, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hap, mem_pool.mpr ((mem_pool.mp hup).mono hsub)⟩
    obtain ⟨r, hrA, hrc⟩ := hAMax.2 p hp'
    exact ⟨r, hrA, pair_stage_compat_of_compat I hjδ hp (hAsub hrA) hrc⟩

/-! ### 3. Cut helper in `N`, restricting `N`-generics, and `genericSet` membership -/

/-- For `p ∈ I.poset.P ∩ N` and `j ∈ N ∩ δ`, the restricted condition
`apply (cutGraph I (I.stage j hj)) p` belongs to `N`. -/
theorem cut_mem_elem {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ) {θ N j p : ZFSet.{u}} (hj : j ∈ δ)
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hjN : j ∈ N) (hpP : p ∈ I.poset.P) (hpN : p ∈ N) :
    apply (PairIter.cutGraph I (I.stage j hj)) p ∈ N := by
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  obtain ⟨a, ha, u, hu, hpeq⟩ := ZFSet.mem_prod.mp hpP
  have hsub : j ⊆ δ := I.ord.isTransitive j hj
  have hjm : j ∈ M.carrier := TransitiveModel.trans I.mem hj
  have hcg : apply (PairIter.cutGraph I (I.stage j hj)) p = ZFSet.pair a (restrict u j) := by
    rw [hpeq]; exact PairIter.apply_cutGraph I (I.stage j hj) hsub ha hu
  rw [hcg]
  have hru_H : restrict u j ∈ heredCardLtIn M.carrier θ := by
    have hp_pair : ZFSet.pair a u ∈ heredCardLtIn M.carrier θ := hpeq.symm ▸ hEl.1 hpN
    have huH := hH _ (hH _ hp_pair (ZFSet.mem_pair.mpr (.inr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    exact subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (restrict_mem (mem_pool.mp hu).mem hjm)
      huH (fun _ hz ↦ (mem_restrict.mp hz).1)
  have haH : a ∈ heredCardLtIn M.carrier θ := by
    have hp_pair : ZFSet.pair a u ∈ heredCardLtIn M.carrier θ := hpeq.symm ▸ hEl.1 hpN
    exact hH _ (hH _ hp_pair (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  have huH : u ∈ heredCardLtIn M.carrier θ := by
    have hp_pair : ZFSet.pair a u ∈ heredCardLtIn M.carrier θ := hpeq.symm ▸ hEl.1 hpN
    exact hH _ (hH _ hp_pair (ZFSet.mem_pair.mpr (.inr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  have hcutH : ZFSet.pair a (restrict u j) ∈ heredCardLtIn M.carrier θ :=
    pair_mem_heredCardLtIn hθM hθReg hωθ haH hru_H
  have hfm :=
    HThetaFormula.ex (HThetaFormula.ex
      ((HThetaFormula.eq (HThetaTerm.var 3)
          (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))).and
       (HThetaFormula.ex
         ((HThetaFormula.eq (HThetaTerm.var 3)
             (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 0))).and
          (HThetaFormula.all (HThetaFormula.iff
            (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
            ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
              (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 7)).and
                (HThetaFormula.ex (HThetaFormula.eq (HThetaTerm.var 2)
                  (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)))))))))))))
  obtain ⟨c', hc'N, a', _, u', _, he, r', _, hce, hiff⟩ :=
    Tools.elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [p, j]) (by intro z hz; rcases List.mem_cons.mp hz with rfl | hz
                        · exact hpN
                        · exact (List.mem_singleton.mp hz) ▸ hjN)
      ⟨j, hjN⟩
      ⟨ZFSet.pair a (restrict u j), hcutH, a, haH, u, huH, hpeq,
        restrict u j, hru_H, rfl, fun z _ ↦ by
          dsimp only [envCons, envOfList]
          rw [mem_restrict]
          refine and_congr_right fun hz ↦ exists_congr fun l ↦ ?_
          constructor
          · rintro ⟨hlj, y, hy⟩
            have hzH := hH _ huH hz
            have hlH := hH _ (hH _ (hy ▸ hzH) (ZFSet.mem_pair.mpr (.inl rfl)))
              (ZFSet.mem_singleton.mpr rfl)
            have hyH := hH _ (hH _ (hy ▸ hzH) (ZFSet.mem_pair.mpr (.inr rfl)))
              (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
            exact ⟨hlH, hlj, y, hyH, hy⟩
          · rintro ⟨_, hlj, y, _, hy⟩; exact ⟨hlj, y, hy⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpeq.symm.trans he)
  have hr_eq : r' = restrict u j := ZFSet.ext fun z ↦ by
    by_cases hz : z ∈ heredCardLtIn M.carrier θ
    · have h := hiff z hz
      dsimp only [envCons, envOfList] at h
      rw [h, mem_restrict]
      refine and_congr_right fun hzu ↦ exists_congr fun l ↦ ?_
      constructor
      · rintro ⟨_, hlj, y, _, hy⟩; exact ⟨hlj, y, hy⟩
      · rintro ⟨hlj, y, hy⟩
        have hzH := hH _ huH hzu
        have hlH := hH _ (hH _ (hy ▸ hzH) (ZFSet.mem_pair.mpr (.inl rfl)))
          (ZFSet.mem_singleton.mpr rfl)
        have hyH := hH _ (hH _ (hy ▸ hzH) (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
        exact ⟨hlH, hlj, y, hyH, hy⟩
    · dsimp only [envCons, envOfList] at hce
      exact ⟨fun h ↦ (hz (hH _ (hH _ (hH _ (hce ▸ hEl.1 hc'N)
          (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))) h)).elim,
        fun h ↦ (hz (hH _ hru_H h)).elim⟩
  exact (hce.trans (congrArg (ZFSet.pair a) hr_eq)) ▸ hc'N

/-- For any generic filter `G` on `P`, `genericSet P G` belongs to `(M.extend P hG).carrier`. -/
theorem genericSet_mem_extend {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    genericSet P G ∈ (M.extend P hG).carrier := by
  let τ := ZFSet.sep (fun z ↦ ∃ p ∈ P.P, z = ZFSet.pair (check P.one p) p)
    (ZFSet.prod (RandomGuess.checks P.one P.P) P.P)
  have hτm : τ ∈ M.carrier := by
    have hck := definable2_check (M := M.carrier) P.one_mem
    have hck' : DefinablePred M.carrier fun ρ ↦ ρ 0 = check P.one (ρ 1) :=
      hck.reindex (fun | 0 => 1 | _ => 0)
    have heq_p : DefinablePred M.carrier fun ρ ↦ ρ 2 = ZFSet.pair (ρ 0) (ρ 1) := by zfdef
    have hpair := DefinablePred.bex_const (TransitiveModel.trans (M := M.carrier)) P.P_mem
      (DefinablePred.ex (hck'.and heq_p))
    exact sep_mem_of_definable (hpair.of_iff fun ρ _ ↦
      ⟨fun ⟨p, hp, _, _, h1, h2⟩ ↦ ⟨p, hp, h1 ▸ h2⟩,
       fun ⟨p, hp, h2⟩ ↦ ⟨p, hp, check P.one p,
         check_mem P.one_mem (TransitiveModel.trans P.P_mem hp), rfl, h2⟩⟩)
      (prod_mem (RandomGuess.checks_mem P.one_mem P.P_mem) P.P_mem)
  have hτN : IsName P.P τ := isName_iff.mpr fun z hz ↦ by
    obtain ⟨_, p, hp, rfl⟩ := ZFSet.mem_sep.mp hz
    exact ⟨check P.one p, p, rfl, hp, isName_check P.one_mem_P p⟩
  have hval : val G τ = genericSet P G := ZFSet.ext fun r ↦ by
    unfold genericSet
    rw [mem_val, ZFSet.mem_sep]; constructor
    · rintro ⟨_, p, hsp, hpG, rfl⟩
      obtain ⟨_, p', hp', he⟩ := ZFSet.mem_sep.mp hsp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [val_check hG.one_mem]; exact ⟨hp', hpG⟩
    · rintro ⟨hrP, hrG⟩
      exact ⟨check P.one r, r, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨RandomGuess.mem_checks.mpr ⟨r, hrP, rfl⟩, hrP⟩, r, hrP, rfl⟩,
        hrG, val_check hG.one_mem r⟩
  exact ⟨τ, hτm, hτN, hval⟩

/-- Restricting an `N`-generic filter on `(I.stage j₂ hj₂).poset` down to
`j₁ ⊆ j₂` preserves `IsElemGeneric`. -/
theorem restrict_elemGeneric_of_stage {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ) (hccc : HasCCC M.carrier I.poset)
    {j₁ j₂ : ZFSet.{u}} (hj₁ : j₁ ∈ δ) (hj₂ : j₂ ∈ δ) (h12 : j₁ ⊆ j₂)
    {θ N : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hP₁N : (I.stage j₁ hj₁).poset.P ∈ N) (hL₁N : (I.stage j₁ hj₁).poset.le ∈ N)
    (hP₂N : (I.stage j₂ hj₂).poset.P ∈ N) (hL₂N : (I.stage j₂ hj₂).poset.le ∈ N)
    (hj₁N : j₁ ∈ N)
    {G₂ : Set ZFSet.{u}} (hG₂ : IsElemGeneric (I.stage j₂ hj₂).poset N G₂) :
    IsElemGeneric (I.stage j₁ hj₁).poset N
      { p | p ∈ G₂ ∧ p ∈ (I.stage j₁ hj₁).poset.P } := by
  let I₁ := I.stage j₁ hj₁
  let I₂ := I.stage j₂ hj₂
  have hj₁j₂ : j₁ ∈ insert j₂ j₂ := by
    by_cases he : j₁ = j₂
    · exact he ▸ ZFSet.mem_insert_iff.mpr (.inl rfl)
    · rcases ZFSet.IsOrdinal.mem_trichotomous (I.ord.mem hj₁) (I.ord.mem hj₂) with
          hlt | heq | hgt
      · exact ZFSet.mem_insert_of_mem _ hlt
      · exact (he heq).elim
      · exact (ZFSet.mem_irrefl _ (h12 hgt)).elim
  have hccc₁ : HasCCC M.carrier I₁.poset :=
    hasCCC_of_projection (I.hasProjection_cut I₁ (I.ord.isTransitive j₁ hj₁)) hccc
  have hliftP : ∀ {p}, p ∈ I₁.poset.P → p ∈ I₂.poset.P := fun hp ↦ by
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono h12)⟩
  have hle_eq : ∀ {p q}, p ∈ I₁.poset.P → q ∈ I₁.poset.P →
      (I₁.poset.Le p q ↔ I₂.poset.Le p q) := fun hp hq ↦
    (pair_stage_le_iff I hj₁ hp hq).trans (pair_stage_le_iff I hj₂ (hliftP hp) (hliftP hq)).symm
  let res : Tools.IsElemGeneric I₁.poset N { p | p ∈ G₂ ∧ p ∈ I₁.poset.P } :=
    isElemGeneric_of_meets_countable_max_antichain hccc₁ hθM hθReg h1θ hEl hP₁N hL₁N
      (fun p hp ↦ ⟨hp.2, (hG₂.subset p hp.1).2⟩)
      ⟨hG₂.one_mem, I₁.poset.one_mem_P⟩
      (fun hp hqP hqN hle ↦
        ⟨hG₂.upward hp.1 (hliftP hqP) hqN ((hle_eq hp.2 hqP).mp hle), hqP⟩)
      (by
        rintro p q ⟨hpG, hpP⟩ ⟨hqG, hqP⟩
        obtain ⟨r, hrG, hrp, hrq⟩ := hG₂.directed hpG hqG
        have hrP₂ := (hG₂.subset r hrG).1
        have hrN := (hG₂.subset r hrG).2
        have hπ := I₂.hasProjection_cut I₁ h12
        have hr_le_cut : I₂.poset.Le r (apply (PairIter.cutGraph I₂ I₁) r) := by
          obtain ⟨ar, har, ur, hur, rfl⟩ := ZFSet.mem_prod.mp hrP₂
          rw [PairIter.apply_cutGraph I₂ I₁ h12 har hur]
          exact pair_le_cut I₂ h12 (TransitiveModel.trans I.mem hj₁) (I.ord.mem hj₁) har hur
        let rc := apply (PairIter.cutGraph I₂ I₁) r
        have hrcP₁ : rc ∈ I₁.poset.P := apply_mem_codomain hπ.func hrP₂
        have hrcN : rc ∈ N := by
          by_cases he : j₁ = j₂
          · subst he
            have : rc = r := by
              obtain ⟨ar, har, ur, hur, rfl⟩ := ZFSet.mem_prod.mp hrP₂
              dsimp only [rc]
              rw [PairIter.apply_cutGraph I₂ I₁ h12 har hur, restrict_eq_self_of_pool hur]
            exact this ▸ hrN
          · rcases ZFSet.IsOrdinal.mem_trichotomous (I.ord.mem hj₁) (I.ord.mem hj₂) with
                hlt | heq | hgt
            · exact cut_mem_elem I₂ hlt hθM hθReg h1θ hEl hj₁N hrP₂ hrN
            · exact (he heq).elim
            · exact (ZFSet.mem_irrefl _ (h12 hgt)).elim
        have hrcG : rc ∈ G₂ := hG₂.upward hrG (hliftP hrcP₁) hrcN hr_le_cut
        refine ⟨rc, ⟨hrcG, hrcP₁⟩, ?_, ?_⟩
        · obtain ⟨ap, hap, up, hup, rfl⟩ := ZFSet.mem_prod.mp hpP
          have hcut_p : apply (PairIter.cutGraph I₂ I₁) (ZFSet.pair ap up) = ZFSet.pair ap up := by
            rw [PairIter.apply_cutGraph I₂ I₁ h12 hap (mem_pool.mpr ((mem_pool.mp hup).mono h12)),
              restrict_eq_self_of_pool hup]
          exact hcut_p ▸ hπ.mono r hrP₂ _ (hliftP hpP) hrp
        · obtain ⟨aq, haq, uq, huq, rfl⟩ := ZFSet.mem_prod.mp hqP
          have hcut_q : apply (PairIter.cutGraph I₂ I₁) (ZFSet.pair aq uq) = ZFSet.pair aq uq := by
            rw [PairIter.apply_cutGraph I₂ I₁ h12 haq (mem_pool.mpr ((mem_pool.mp huq).mono h12)),
              restrict_eq_self_of_pool huq]
          exact hcut_q ▸ hπ.mono r hrP₂ _ (hliftP hqP) hrq)
      (by
        intro A hAN hAsubN _ hAMax
        have hmax₂ : I₂.poset.IsMaxAntichain A := by
          by_cases he : j₁ = j₂
          · subst he; exact hAMax
          · rcases ZFSet.IsOrdinal.mem_trichotomous (I.ord.mem hj₁) (I.ord.mem hj₂) with
                hlt | heq | hgt
            · exact pair_maxAntichain_lift I₂ hlt hAMax
            · exact (he heq).elim
            · exact (ZFSet.mem_irrefl _ (h12 hgt)).elim
        have hH := heredCardLtIn_isTransitive hθM hθReg.1
        have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
        let D := ZFSet.sep (fun q ↦ ∃ a ∈ A, ZFSet.pair q a ∈ I₂.poset.le) I₂.poset.P
        have hDM : D ∈ M.carrier := by
          have _ : A ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
          have _ : I₂.poset.le ∈ M.carrier := I₂.poset.le_mem
          exact sep_mem_of_definable (by zfdef) I₂.poset.P_mem
        have hDH : D ∈ heredCardLtIn M.carrier θ :=
          subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDM (hEl.1 hP₂N) ZFSet.sep_subset
        have hDN : D ∈ N := by
          have hfm := HThetaFormula.all (HThetaFormula.iff
            (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
            ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
              (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 4)).and
                (HThetaFormula.mem
                  (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))
                  (HThetaTerm.var 5))))))
          obtain ⟨D', hD'N, hD'R⟩ := Tools.elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
            (l := [I₂.poset.P, A, I₂.poset.le])
            (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                rcases hz with rfl | rfl | rfl <;> assumption)
            ⟨I₂.poset.P, hP₂N⟩
            ⟨D, hDH, fun q _ ↦ by
              change q ∈ D ↔ q ∈ I₂.poset.P ∧
                ∃ a ∈ heredCardLtIn M.carrier θ, a ∈ A ∧ ZFSet.pair q a ∈ I₂.poset.le
              rw [ZFSet.mem_sep]
              exact and_congr_right fun _ ↦
                ⟨fun ⟨a, haA, hqa⟩ ↦ ⟨a, hH _ (hEl.1 hAN) haA, haA, hqa⟩,
                 fun ⟨a, _, haA, hqa⟩ ↦ ⟨a, haA, hqa⟩⟩⟩
          have hEq : D = D' := ZFSet.ext fun q ↦ by
            by_cases hq : q ∈ heredCardLtIn M.carrier θ
            · have h := hD'R q hq
              change q ∈ D' ↔ q ∈ I₂.poset.P ∧
                ∃ a ∈ heredCardLtIn M.carrier θ, a ∈ A ∧ ZFSet.pair q a ∈ I₂.poset.le at h
              rw [ZFSet.mem_sep, h]
              exact and_congr_right fun _ ↦
                ⟨fun ⟨a, haA, hqa⟩ ↦ ⟨a, hH _ (hEl.1 hAN) haA, haA, hqa⟩,
                 fun ⟨a, _, haA, hqa⟩ ↦ ⟨a, haA, hqa⟩⟩
            · exact ⟨fun h ↦ (hq (hH _ hDH h)).elim,
                fun h ↦ (hq (hH _ (hEl.1 hD'N) h)).elim⟩
          exact hEq ▸ hD'N
        have hDD : I₂.poset.IsDense D := fun p hp ↦ by
          obtain ⟨a, haA, w, hwP, hwp, hwa⟩ := hmax₂.2 p hp
          exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, a, haA, hwa⟩, hwp⟩
        obtain ⟨q, hqG, hqD⟩ := hG₂.meets_dense D hDN hDD
        obtain ⟨_, a, haA, hqa⟩ := ZFSet.mem_sep.mp hqD
        exact ⟨a, ⟨hG₂.upward hqG (hliftP (hAMax.1.1 haA)) (hAsubN haA) hqa,
          hAMax.1.1 haA⟩, haA⟩)
  exact ⟨res.subset, res.one_mem, res.upward, res.directed, res.meets_dense⟩

/-! ### 4. `indGenAt`, `elemExtAt`, and `hasIndExt` at uncountable cofinality -/

set_option linter.longDeclaration false in
/-- `IndGenAt` at an uncountable-cofinality limit cut `δ`, assembling
`G_x := ⋃_{j ∈ N ∩ δ} G_{x, j}` inside `s.middle[G₀]` via
`elemUnique_of_towerRO` and bounded Separation. -/
theorem indGenAt_limit_uncountable_cof (S : RemapStageData s c P_tag δ)
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (stj : ∀ j, ∀ _hj : j ∈ δ, IndExtState s c P_tag j θ)
    (hkinds : ∀ j, ∀ hj : j ∈ δ, restrict S.kinds j = restrict (stj j hj).stage.kinds j)
    (hres : ∀ j, ∀ hj : j ∈ δ, ∀ m, restrict (S.books m) j = restrict ((stj j hj).stage.books m) j)
    (hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    (h0_mem_δ : (∅ : ZFSet.{u}) ∈ δ)
    (hpow_P0 : powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hmp_prev : ∀ j, ∀ hj : j ∈ δ, j ∈ gm.middleSubmodel →
      ModelParams (stj j hj).stage (stj j hj).params gm ∧
      (∀ n, ((stj j hj).stage.emb 0 n).fn ∈ gm.middleSubmodel) ∧
      (∀ n, ∀ p ∈ ((stj j hj).stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
        apply ((stj j hj).stage.emb 0 n).fn p ∈ gm.middleSubmodel))
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {V₀ : ZFSet.{u}}
    (hV₀_ind : ∀ j, ∀ hj : j ∈ δ, j ∈ gm.middleSubmodel →
      IndGenAt (stj j hj).stage gm
        ((S.iters 0).projFilter ((S.iters 0).stage j hj) G₀)
        (isGeneric_congr_poset
          (pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj (hres j hj 0))
          ((S.iters 0).projFilter_generic _
            ((S.iters 0).ord.isTransitive j hj) hG₀)) V₀) :
    IndGenAt S gm G₀ hG₀ V₀ := by
  let N := gm.middleSubmodel
  let W₀ := (s.middle.extend (S.iters 0).poset hG₀).carrier
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hMW₀ : s.middle.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
  have hδN : δ ∈ N := gm.M₀_subset_middleSubmodel (by
    have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix.aleph1]; exact h1θ) mp.delta_mem
  have h0N : (∅ : ZFSet.{u}) ∈ N := empty_mem_N' mp
  have hNW₀ : N ∈ W₀ := hMW₀ ((mem_heredCardLtIn hθM hθReg.1).mp
    (subset_mem_heredCardLtIn_of_mem hθM hθReg.1
      ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hδN)).1 (hEl.1 hδN) (fun _ h ↦ h)) |> fun _ ↦ by
        exact mp.elem.1)
  have hG₀_m : genericSet (S.iters 0).poset G₀ ∈ W₀ := genericSet_mem_extend hG₀
  intro n x hx hxd hxN hxV
  have hsub_stage : ∀ j, ∀ hj : j ∈ δ, j ∈ N →
      (s.middle.extend ((stj j hj).stage.iters 0).poset
        (isGeneric_congr_poset
          (pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj (hres j hj 0))
          ((S.iters 0).projFilter_generic _
            ((S.iters 0).ord.isTransitive j hj) hG₀))).carrier ⊆ W₀ := by
    intro j hj _
    have hpeq := pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj (hres j hj 0)
    have hsub := pair_stage_carrier_sub (S.iters 0) hG₀ hj
    have aux : ∀ {P₁ P₂ : ForcingPoset s.middle.carrier}, P₁ = P₂ →
        ∀ (h1 : IsGeneric P₁ ((S.iters 0).projFilter ((S.iters 0).stage j hj) G₀))
          (h2 : IsGeneric P₂ ((S.iters 0).projFilter ((S.iters 0).stage j hj) G₀)),
          (s.middle.extend P₂ h2).carrier = (s.middle.extend P₁ h1).carrier := by
      rintro _ _ rfl _ _; rfl
    exact fun z hz ↦ hsub (aux hpeq _ _ ▸ hz)
  have hmem_stage_G0 : ∀ j, ∀ hj : j ∈ δ, ∀ p ∈ ((stj j hj).stage.iters 0).poset.P,
      p ∈ (S.iters 0).projFilter ((S.iters 0).stage j hj) G₀ ↔ p ∈ G₀ := fun j hj p hp ↦
    pair_projFilter_mem_iff (S.iters 0) hG₀ hj
      (pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj (hres j hj 0) ▸ hp)
  have hemb_eq : ∀ j, ∀ hj : j ∈ δ, ∀ p ∈ ((stj j hj).stage.iters 0).poset.P,
      apply ((stj j hj).stage.emb 0 n).fn p = apply (S.emb 0 n).fn p := fun j hj p hp ↦
    (apply_emb_stage_eq (S := S) (Sj := (stj j hj).stage) hj (hkinds j hj) (hres j hj)
      0 n (pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj
        (hres j hj 0) ▸ hp)).symm
  let IsGoodStage (j g : ZFSet.{u}) : Prop :=
    j ∈ δ ∧ j ∈ N ∧
    (∀ p ∈ g, p ∈ (S.iters n).poset.P ∧ p ∈ N ∧
      ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ, p = ZFSet.pair a u ∧ dom u ⊆ j) ∧
    ZFSet.pair (extraZeroLift s c n).one ∅ ∈ g ∧
    (∀ p ∈ g, ∀ q ∈ (S.iters n).poset.P, q ∈ N →
      (∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ, q = ZFSet.pair a u ∧ dom u ⊆ j) →
      (S.iters n).poset.Le p q → q ∈ g) ∧
    (∀ p ∈ g, ∀ q ∈ g, ∃ r ∈ g, (S.iters n).poset.Le r p ∧ (S.iters n).poset.Le r q) ∧
    (∀ D ∈ N,
      (∀ r ∈ (S.iters n).poset.P,
        (∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ, r = ZFSet.pair a u ∧ dom u ⊆ j) →
        ∃ d ∈ D, d ∈ (S.iters n).poset.P ∧
          (∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ, d = ZFSet.pair a u ∧ dom u ⊆ j) ∧
          (S.iters n).poset.Le d r) →
      ∃ r ∈ g, r ∈ D) ∧
    (∀ a ∈ (extraZeroLift s c n).P, a ∈ N → (ZFSet.pair a ∅ ∈ g ↔ On (zfNat n) x a)) ∧
    (∀ p ∈ (S.iters 0).poset.P, p ∈ N →
      (∃ a ∈ (extraZeroLift s c 0).P, ∃ u ∈ s.base.pool δ, p = ZFSet.pair a u ∧ dom u ⊆ j) →
      (p ∈ genericSet (S.iters 0).poset G₀ ↔
        ∃ q ∈ g, (S.iters n).poset.Le q (apply (S.emb 0 n).fn p)))
  have hmem_stgP : ∀ m, ∀ j, ∀ hj : j ∈ δ, ∀ p,
      p ∈ ((S.iters m).stage j hj).poset.P ↔
        p ∈ (S.iters m).poset.P ∧
        ∃ a ∈ (extraZeroLift s c m).P, ∃ u ∈ s.base.pool δ, p = ZFSet.pair a u ∧ dom u ⊆ j := by
    intro m j hj p; constructor
    · intro hp
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
      have huv := mem_pool.mp hu
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr
          (huv.mono ((S.iters m).ord.isTransitive j hj))⟩,
        a, ha, u, mem_pool.mpr (huv.mono ((S.iters m).ord.isTransitive j hj)), rfl, huv.bound⟩
    · rintro ⟨_, a, ha, u, hu, rfl, hbd⟩
      have huv := mem_pool.mp hu
      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr
        ⟨huv.mem, huv.sub, huv.fn, hbd, huv.pattern⟩⟩
  have hgood_iff : ∀ j (hj : j ∈ δ) (hjN : j ∈ N) (g : ZFSet.{u}),
      IsGoodStage j g ↔
        IsElemGeneric ((stj j hj).stage.iters n).poset N { r | r ∈ g } ∧
        MatchesBase (stj j hj).stage n N x { r | r ∈ g } ∧
        ExtendsElem (stj j hj).stage 0 n N
          ((S.iters 0).projFilter ((S.iters 0).stage j hj) G₀) { r | r ∈ g } := by
    intro j hj hjN g
    have hpeq_n := pair_stage_poset_eq_of_res (S.iters n) ((stj j hj).stage.iters n) hj
      (hres j hj n)
    have hpeq_0 := pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj
      (hres j hj 0)
    have hle_j : ∀ {p q}, p ∈ ((S.iters n).stage j hj).poset.P →
        q ∈ ((S.iters n).stage j hj).poset.P →
        (((stj j hj).stage.iters n).poset.Le p q ↔ (S.iters n).poset.Le p q) := fun hp hq ↦
      (le_congr_poset hpeq_n.symm).trans (pair_stage_le_iff (S.iters n) hj hp hq)
    constructor
    · rintro ⟨_, _, hsub, hone, hup, hdir, hmeet, hmb, hext⟩
      have hsub' : ∀ p, p ∈ g → p ∈ ((stj j hj).stage.iters n).poset.P ∧ p ∈ N := fun p hp ↦
        ⟨hpeq_n ▸ (hmem_stgP n j hj p).mpr ⟨(hsub p hp).1, (hsub p hp).2.2⟩, (hsub p hp).2.1⟩
      refine ⟨⟨hsub', hone, fun hp hqP hqN hle ↦ by
          have hqS := (hmem_stgP n j hj _).mp ((mem_P_congr_poset hpeq_n.symm).mp hqP)
          exact hup _ hp _ hqS.1 hqN hqS.2
            ((hle_j ((mem_P_congr_poset hpeq_n.symm).mp (hsub' _ hp).1)
              ((mem_P_congr_poset hpeq_n.symm).mp hqP)).mp hle),
        fun hp hq ↦ by
          obtain ⟨r, hr, h1, h2⟩ := hdir _ hp _ hq
          exact ⟨r, hr,
            (hle_j ((mem_P_congr_poset hpeq_n.symm).mp (hsub' _ hr).1)
              ((mem_P_congr_poset hpeq_n.symm).mp (hsub' _ hp).1)).mpr h1,
            (hle_j ((mem_P_congr_poset hpeq_n.symm).mp (hsub' _ hr).1)
              ((mem_P_congr_poset hpeq_n.symm).mp (hsub' _ hq).1)).mpr h2⟩,
        fun D hDN hDD ↦ hmeet D hDN fun r hrP hrB ↦ by
          obtain ⟨d, hdD, hdl⟩ := hDD r
            ((mem_P_congr_poset hpeq_n).mp ((hmem_stgP n j hj r).mpr ⟨hrP, hrB⟩))
          have hdl' : (S.iters n).poset.Le d r :=
            (hle_j ((mem_P_congr_poset hpeq_n.symm).mp hdl.mem_left)
              ((hmem_stgP n j hj r).mpr ⟨hrP, hrB⟩)).mp hdl
          have hdS := (hmem_stgP n j hj d).mp ((mem_P_congr_poset hpeq_n.symm).mp hdl.mem_left)
          exact ⟨d, hdD, hdS.1, hdS.2, hdl'⟩⟩,
        hmb, fun p hpP hpN ↦ by
          have hpS := (hmem_stgP 0 j hj p).mp ((mem_P_congr_poset hpeq_0.symm).mp hpP)
          rw [hmem_stage_G0 j hj p hpP, ← mem_genericSet hG₀.subset]
          refine (hext p hpS.1 hpN hpS.2).trans (exists_congr fun q ↦ and_congr_right fun hq ↦ ?_)
          rw [hemb_eq j hj p hpP]
          have hamp : apply (S.emb 0 n).fn p ∈ ((S.iters n).stage j hj).poset.P :=
            (mem_P_congr_poset hpeq_n.symm).mp (hemb_eq j hj p hpP ▸ stage_emb0_mem_P hpP)
          exact (hle_j ((mem_P_congr_poset hpeq_n.symm).mp (hsub' q hq).1) hamp).symm.trans
            (stage_le_0n (S := (stj j hj).stage)).symm⟩
    · rintro ⟨hG, hmb, hext⟩
      refine ⟨hj, hjN, fun p hp ↦ by
          have hS := (hmem_stgP n j hj p).mp ((mem_P_congr_poset hpeq_n.symm).mp (hG.subset p hp).1)
          exact ⟨hS.1, (hG.subset p hp).2, hS.2⟩,
        hG.one_mem, fun p hp q hqP hqN hqB hle ↦ by
          have hqS := (hmem_stgP n j hj q).mpr ⟨hqP, hqB⟩
          exact hG.upward hp ((mem_P_congr_poset hpeq_n).mp hqS) hqN
            ((hle_j ((mem_P_congr_poset hpeq_n.symm).mp (hG.subset p hp).1) hqS).mpr hle),
        fun p hp q hq ↦ by
          obtain ⟨r, hr, h1, h2⟩ := hG.directed hp hq
          exact ⟨r, hr,
            (hle_j ((mem_P_congr_poset hpeq_n.symm).mp (hG.subset r hr).1)
              ((mem_P_congr_poset hpeq_n.symm).mp (hG.subset p hp).1)).mp h1,
            (hle_j ((mem_P_congr_poset hpeq_n.symm).mp (hG.subset r hr).1)
              ((mem_P_congr_poset hpeq_n.symm).mp (hG.subset q hq).1)).mp h2⟩,
        fun D hDN hDD ↦ hG.meets_dense D hDN fun r hrP ↦ by
          have hrS := (hmem_stgP n j hj r).mp ((mem_P_congr_poset hpeq_n.symm).mp hrP)
          obtain ⟨d, hdD, hdP, hdB, hdl⟩ := hDD r hrS.1 hrS.2
          have hdS := (hmem_stgP n j hj d).mpr ⟨hdP, hdB⟩
          exact ⟨d, hdD, (hle_j hdS ((mem_P_congr_poset hpeq_n.symm).mp hrP)).mpr hdl⟩,
        hmb, fun p hpP hpN hpB ↦ by
          have hpS := (mem_P_congr_poset hpeq_0).mp ((hmem_stgP 0 j hj p).mpr ⟨hpP, hpB⟩)
          rw [mem_genericSet hG₀.subset, ← hmem_stage_G0 j hj p hpS]
          refine (hext p hpS hpN).trans (exists_congr fun q ↦ and_congr_right fun hq ↦ ?_)
          rw [hemb_eq j hj p hpS]
          have hamp : apply (S.emb 0 n).fn p ∈ ((S.iters n).stage j hj).poset.P :=
            (mem_P_congr_poset hpeq_n.symm).mp (hemb_eq j hj p hpS ▸ stage_emb0_mem_P hpS)
          exact (stage_le_0n (S := (stj j hj).stage)).trans
            (hle_j ((mem_P_congr_poset hpeq_n.symm).mp (hG.subset q hq).1) hamp)⟩
  -- Define `G_x` by bounded Separation in `W₀`.
  let U_set := (S.iters n).poset.P ∩ N
  have hU_m : U_set ∈ W₀ := inter_mem (hMW₀ (S.iters n).poset.P_mem) hNW₀
  let G_x : Set ZFSet.{u} :=
    { p | p ∈ U_set ∧ ∃ j ∈ δ, ∃ g ∈ powersetIn W₀ U_set, IsGoodStage j g ∧ p ∈ g }
  have hGx_mem : ∃ gx ∈ W₀, ∀ p, p ∈ G_x ↔ p ∈ gx := by
    have _ : δ ∈ W₀ := hMW₀ (S.iters n).mem
    have _ : N ∈ W₀ := hNW₀
    have _ : (S.iters n).poset.P ∈ W₀ := hMW₀ (S.iters n).poset.P_mem
    have _ : (S.iters n).poset.le ∈ W₀ := hMW₀ (S.iters n).poset.le_mem
    have _ : (S.iters 0).poset.P ∈ W₀ := hMW₀ (S.iters 0).poset.P_mem
    have _ : (extraZeroLift s c n).P ∈ W₀ := hMW₀ (extraZeroLift s c n).P_mem
    have _ : (extraZeroLift s c 0).P ∈ W₀ := hMW₀ (extraZeroLift s c 0).P_mem
    have _ : s.base.pool δ ∈ W₀ := hMW₀ (s.base.pool_mem (S.iters n).mem)
    have _ : ZFSet.pair (extraZeroLift s c n).one ∅ ∈ W₀ :=
      pair_mem (hMW₀ (extraZeroLift s c n).one_mem) (empty_mem _)
    have _ : (∅ : ZFSet.{u}) ∈ W₀ := empty_mem _
    have _ : zfNat.{u} n ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
    have _ : x ∈ W₀ := hMW₀ (TransitiveModel.trans
      (tuples_mem _ (s.ground_sub c.mem_X) _
        (TransitiveModel.trans omega_mem (zfNat_mem_omega n))) hx)
    have _ : genericSet (S.iters 0).poset G₀ ∈ W₀ := hG₀_m
    have _ : (S.emb 0 n).fn ∈ W₀ := hMW₀ (S.emb 0 n).fn_mem
    have _ : powersetIn W₀ U_set ∈ W₀ := powersetIn_mem hU_m
    have hdef_on : Definable1 W₀ (On (zfNat n) x) := by
      unfold On; zfdef [def_app, app_mem, definable_body]
    have hdef_good : Definable2 W₀ IsGoodStage := by
      have hle_d : Definable2 W₀ (S.iters n).poset.Le := by
        change Definable2 W₀ fun a b ↦ ZFSet.pair a b ∈ (S.iters n).poset.le; zfdef
      have hExt_iff : ∀ (_j g p : ZFSet.{u}), p ∈ (S.iters 0).poset.P →
          ((∃ q ∈ g, (S.iters n).poset.Le q (apply (S.emb 0 n).fn p)) ↔
            (∃ q ∈ g, ∃ y ∈ (S.iters n).poset.P,
              ZFSet.pair p y ∈ (S.emb 0 n).fn ∧ (S.iters n).poset.Le q y)) := by
        intro j g p hpP
        have hfp := (S.emb 0 n).isFunc
        have hamp : apply (S.emb 0 n).fn p ∈ (S.iters n).poset.P := stage_emb0_mem_P hpP
        have hmem_fn : ZFSet.pair p (apply (S.emb 0 n).fn p) ∈ (S.emb 0 n).fn :=
          pair_apply_mem (isFunction_of_isFunc hfp) ((dom_eq_of_isFunc hfp).symm ▸ hpP)
        exact exists_congr fun q ↦ and_congr_right fun _ ↦
          ⟨fun hle ↦ ⟨_, hamp, hmem_fn, hle⟩,
           fun ⟨y, _, hy, hle⟩ ↦ (apply_eq_of_mem (isFunction_of_isFunc hfp) hy) ▸ hle⟩
      have hgs : Definable2 W₀ fun j g ↦
          j ∈ δ ∧ j ∈ N ∧
          (∀ p ∈ g, p ∈ (S.iters n).poset.P ∧ p ∈ N ∧
            ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ, p = ZFSet.pair a u ∧ dom u ⊆ j) ∧
          ZFSet.pair (extraZeroLift s c n).one ∅ ∈ g ∧
          (∀ p ∈ g, ∀ q ∈ (S.iters n).poset.P, q ∈ N →
            (∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ, q = ZFSet.pair a u ∧ dom u ⊆ j) →
            (S.iters n).poset.Le p q → q ∈ g) ∧
          (∀ p ∈ g, ∀ q ∈ g, ∃ r ∈ g, (S.iters n).poset.Le r p ∧ (S.iters n).poset.Le r q) ∧
          (∀ D ∈ N,
            (∀ r ∈ (S.iters n).poset.P,
              (∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
                r = ZFSet.pair a u ∧ dom u ⊆ j) →
              ∃ d ∈ D, d ∈ (S.iters n).poset.P ∧
                (∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
                  d = ZFSet.pair a u ∧ dom u ⊆ j) ∧
                (S.iters n).poset.Le d r) →
            ∃ r ∈ g, r ∈ D) ∧
          (∀ a ∈ (extraZeroLift s c n).P, a ∈ N → (ZFSet.pair a ∅ ∈ g ↔ On (zfNat n) x a)) ∧
          (∀ p ∈ (S.iters 0).poset.P, p ∈ N →
            (∃ a ∈ (extraZeroLift s c 0).P, ∃ u ∈ s.base.pool δ, p = ZFSet.pair a u ∧ dom u ⊆ j) →
            (p ∈ genericSet (S.iters 0).poset G₀ ↔
              ∃ q ∈ g, ∃ y ∈ (S.iters n).poset.P,
                ZFSet.pair p y ∈ (S.emb 0 n).fn ∧ (S.iters n).poset.Le q y)) := by
        zfdef [hle_d, hdef_on]
      exact hgs.of_iff fun ρ _ ↦ by
        dsimp only [IsGoodStage]
        refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦
          forall_congr' fun p ↦ imp_congr_right fun hpP ↦
          imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
          iff_congr Iff.rfl (hExt_iff (ρ 0) (ρ 1) p hpP).symm
    have hgx_m : ZFSet.sep (fun p ↦ ∃ j ∈ δ, ∃ g ∈ powersetIn W₀ U_set,
        IsGoodStage j g ∧ p ∈ g) U_set ∈ W₀ :=
      sep_mem_of_definable (by zfdef [hdef_good]) hU_m
    exact ⟨_, hgx_m, fun p ↦ (ZFSet.mem_sep (p := fun p ↦
      ∃ j ∈ δ, ∃ g ∈ powersetIn W₀ U_set, IsGoodStage j g ∧ p ∈ g)).symm⟩
  -- Witness `g_j ∈ powersetIn W₀ U_set` at every `j ∈ N ∩ δ`.
  have huniq : ∀ j (hj : j ∈ δ) (hjN : j ∈ N),
      ∃ g_j ∈ powersetIn W₀ U_set, IsGoodStage j g_j ∧
        ∀ g', IsGoodStage j g' → ∀ p, p ∈ g' ↔ p ∈ g_j := by
    intro j hj hjN
    obtain ⟨mp_j, _, hemb_j⟩ := hmp_prev j hj hjN
    obtain ⟨Gj, ⟨gj, hgj_m, hgj_iff⟩, hGj_el, hGj_mb, hGj_ext⟩ :=
      hV₀_ind j hj hjN n x hx hxd hxN hxV
    have hgj_W₀ : gj ∈ W₀ := hsub_stage j hj hjN hgj_m
    have hpeq_n := pair_stage_poset_eq_of_res (S.iters n) ((stj j hj).stage.iters n) hj
      (hres j hj n)
    have hgj_sub : gj ⊆ U_set := fun p hp ↦ by
      have h := hGj_el.subset p ((hgj_iff p).mpr hp)
      exact ZFSet.mem_inter.mpr ⟨((hmem_stgP n j hj p).mp (hpeq_n.symm ▸ h.1)).1, h.2⟩
    have hgj_good : IsGoodStage j gj :=
      (hgood_iff j hj hjN gj).mpr ⟨by
          have hEqG : { r | r ∈ gj } = Gj := Set.ext fun r ↦ (hgj_iff r).symm
          rwa [hEqG],
        by have hEqG : { r | r ∈ gj } = Gj := Set.ext fun r ↦ (hgj_iff r).symm; rwa [hEqG],
        fun p hpP hpN ↦ by
          have h := hGj_ext p hpP hpN
          refine h.trans (exists_congr fun q ↦ and_congr ?_ ?_)
          · exact hgj_iff q
          · exact (stage_le_0n (S := (stj j hj).stage)).symm⟩
    refine ⟨gj, (mem_powersetIn hU_m).mpr ⟨hgj_W₀, hgj_sub⟩, hgj_good, fun g' hg' p ↦ ?_⟩
    obtain ⟨h1, h2, h3⟩ := (hgood_iff j hj hjN g').mp hg'
    have hpow_j : powersetIn s.middle.carrier ((stj j hj).stage.iters 0).poset.P ∈
        heredCardLtIn s.middle.carrier θ := by
      have hpeq_0 := pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj
        (hres j hj 0)
      refine subset_mem_heredCardLtIn_of_mem hθM hθReg.1
        (powersetIn_mem ((stj j hj).stage.iters 0).poset.P_mem) hpow_P0 fun z hz ↦ ?_
      obtain ⟨hzm, hzs⟩ := (mem_powersetIn ((stj j hj).stage.iters 0).poset.P_mem).mp hz
      exact (mem_powersetIn (S.iters 0).poset.P_mem).mpr
        ⟨hzm, fun q hq ↦ ((hmem_stgP 0 j hj q).mp (hpeq_0.symm ▸ hzs hq)).1⟩
    have hG₀j : IsGeneric ((stj j hj).stage.iters 0).poset
        ((S.iters 0).projFilter ((S.iters 0).stage j hj) G₀) := by
      have hpeq_0 := pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj
        (hres j hj 0)
      exact isGeneric_congr_poset hpeq_0
        ((S.iters 0).projFilter_generic _ ((S.iters 0).ord.isTransitive j hj) hG₀)
    have hGj_ext' : ExtendsElem (stj j hj).stage 0 n gm.middleSubmodel
        ((S.iters 0).projFilter ((S.iters 0).stage j hj) G₀) Gj :=
      fun p hpP hpN ↦ (hGj_ext p hpP hpN).trans
        (exists_congr fun q ↦ and_congr_right fun _ ↦ (stage_le_0n (S := (stj j hj).stage)).symm)
    have hEq := elemUnique_of_towerRO mp_j (stj j hj).towerRO hpow_j
      (hmp_prev j hj hjN).2.1 hemb_j hG₀j
      hx hxd hxN h1 hGj_el h2 hGj_mb h3 hGj_ext'
    have hp1 : p ∈ g' ↔ p ∈ Gj := by
      change p ∈ { r | r ∈ g' } ↔ p ∈ Gj; rw [hEq]
    exact hp1.trans (hgj_iff p)
  -- Compatibility: for `j₁ ⊆ j₂` in `N ∩ δ`, `g_{j₂} ∩ P_{j₁} = g_{j₁}`.
  have hord_tot : ∀ a ∈ δ, ∀ b ∈ δ, a ⊆ b ∨ b ⊆ a := fun a ha b hb ↦ by
    rcases ZFSet.IsOrdinal.mem_trichotomous ((S.iters n).ord.mem ha)
        ((S.iters n).ord.mem hb) with hlt | heq | hgt
    · exact .inl (((S.iters n).ord.mem hb).isTransitive a hlt)
    · exact .inl (heq ▸ fun _ h ↦ h)
    · exact .inr (((S.iters n).ord.mem ha).isTransitive b hgt)
  have hpair_ge : ∀ j (hj : j ∈ δ) (hjN : j ∈ N) k (hk : k ∈ δ) (hkN : k ∈ N),
      j ⊆ k → ∀ g_k, IsGoodStage k g_k →
      ∀ r, (r ∈ g_k ∧ r ∈ ((S.iters n).stage j hj).poset.P) ↔
        r ∈ (Classical.choose (huniq j hj hjN)) := by
    intro j hj hjN k hk hkN hjk g_k hgk
    let gr := ZFSet.sep (fun r ↦ r ∈ ((S.iters n).stage j hj).poset.P) g_k
    have hres_el : IsElemGeneric ((S.iters n).stage j hj).poset N { r | r ∈ gr } := by
      have hpeq_nj := pair_stage_poset_eq_of_res (S.iters n) ((stj j hj).stage.iters n) hj
        (hres j hj n)
      have hpeq_nk := pair_stage_poset_eq_of_res (S.iters n) ((stj k hk).stage.iters n) hk
        (hres k hk n)
      have hrel := restrict_elemGeneric_of_stage (S.iters n) (S.cccs n) hj hk hjk
        hθM hθReg h1θ hEl
        (congrArg ForcingPoset.P hpeq_nj ▸ (hmp_prev j hj hjN).1.iterP_mem n)
        (congrArg ForcingPoset.le hpeq_nj ▸ (hmp_prev j hj hjN).1.iterLe_mem n)
        (congrArg ForcingPoset.P hpeq_nk ▸ (hmp_prev k hk hkN).1.iterP_mem n)
        (congrArg ForcingPoset.le hpeq_nk ▸ (hmp_prev k hk hkN).1.iterLe_mem n)
        hjN (hpeq_nk.symm ▸ ((hgood_iff k hk hkN g_k).mp hgk).1)
      have hEqR : { r | r ∈ gr } = { r | r ∈ g_k ∧ r ∈ ((S.iters n).stage j hj).poset.P } :=
        Set.ext fun r ↦ ZFSet.mem_sep
      rwa [hEqR]
    have hgr_good : IsGoodStage j gr := (hgood_iff j hj hjN gr).mpr ⟨by
        have hpeq_nj := pair_stage_poset_eq_of_res (S.iters n) ((stj j hj).stage.iters n) hj
          (hres j hj n)
        exact hpeq_nj ▸ hres_el,
      fun a ha haN ↦ by
        have hp0 : ZFSet.pair a ∅ ∈ ((S.iters n).stage j hj).poset.P :=
          ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid j)⟩
        have h1 : ZFSet.pair a ∅ ∈ gr ↔ ZFSet.pair a ∅ ∈ g_k ∧
            ZFSet.pair a ∅ ∈ ((S.iters n).stage j hj).poset.P := ZFSet.mem_sep
        exact h1.trans ((and_iff_left hp0).trans (((hgood_iff k hk hkN g_k).mp hgk).2.1 a ha haN)),
      fun q hqP hqN ↦ by
        have hpeq_0j := pair_stage_poset_eq_of_res (S.iters 0) ((stj j hj).stage.iters 0) hj
          (hres j hj 0)
        have hpeq_0k := pair_stage_poset_eq_of_res (S.iters 0) ((stj k hk).stage.iters 0) hk
          (hres k hk 0)
        have hqPk : q ∈ ((stj k hk).stage.iters 0).poset.P := by
          rw [← hpeq_0k]
          obtain ⟨aq, haq, uq, huq, rfl⟩ := ZFSet.mem_prod.mp (hpeq_0j.symm ▸ hqP)
          exact ZFSet.pair_mem_prod.mpr ⟨haq, mem_pool.mpr ((mem_pool.mp huq).mono hjk)⟩
        rw [hmem_stage_G0 j hj q hqP, ← hmem_stage_G0 k hk q hqPk]
        refine (((hgood_iff k hk hkN g_k).mp hgk).2.2 q hqPk hqN).trans ⟨?_, ?_⟩
        · rintro ⟨w, hwg, hwl⟩
          rw [hemb_eq k hk q hqPk] at hwl
          have hpeq_nj := pair_stage_poset_eq_of_res (S.iters n) ((stj j hj).stage.iters n) hj
            (hres j hj n)
          have hpeq_nk := pair_stage_poset_eq_of_res (S.iters n) ((stj k hk).stage.iters n) hk
            (hres k hk n)
          have hwPk : w ∈ ((S.iters n).stage k hk).poset.P :=
            hpeq_nk.symm ▸ (((hgood_iff k hk hkN g_k).mp hgk).1.subset w hwg).1
          have hamp_j : apply (S.emb 0 n).fn q ∈ ((S.iters n).stage j hj).poset.P :=
            hpeq_nj.symm ▸ (hemb_eq j hj q hqP ▸ stage_emb0_mem_P hqP)
          have hamp_k : apply (S.emb 0 n).fn q ∈ ((S.iters n).stage k hk).poset.P :=
            hpeq_nk.symm ▸ (hemb_eq k hk q hqPk ▸ stage_emb0_mem_P hqPk)
          have hπ := ((S.iters n).stage k hk).hasProjection_cut ((S.iters n).stage j hj) hjk
          let wc := apply (PairIter.cutGraph ((S.iters n).stage k hk) ((S.iters n).stage j hj)) w
          have hwcP : wc ∈ ((S.iters n).stage j hj).poset.P := apply_mem_codomain hπ.func hwPk
          have hamp_eq : apply (PairIter.cutGraph ((S.iters n).stage k hk)
              ((S.iters n).stage j hj)) (apply (S.emb 0 n).fn q) = apply (S.emb 0 n).fn q := by
            obtain ⟨aa, haa, uu, huu, hqe⟩ := ZFSet.mem_prod.mp hamp_j
            rw [hqe, PairIter.apply_cutGraph _ _ hjk haa
              (mem_pool.mpr ((mem_pool.mp huu).mono hjk)), restrict_eq_self_of_pool huu]
          have hwc_le : ((S.iters n).stage j hj).poset.Le wc (apply (S.emb 0 n).fn q) :=
            hamp_eq ▸ hπ.mono w hwPk _ hamp_k ((le_congr_poset hpeq_nk).mpr (stage_le_0n.mp hwl))
          have hwcN : wc ∈ N := by
            have hwN := (((hgood_iff k hk hkN g_k).mp hgk).1.subset w hwg).2
            by_cases he : j = k
            · subst he
              have : wc = w := by
                obtain ⟨aw, haw, uw, huw, hwe⟩ := ZFSet.mem_prod.mp hwPk
                dsimp only [wc]
                rw [hwe, PairIter.apply_cutGraph _ _ hjk haw huw, restrict_eq_self_of_pool huw]
              exact this ▸ hwN
            · rcases ZFSet.IsOrdinal.mem_trichotomous ((S.iters n).ord.mem hj)
                  ((S.iters n).ord.mem hk) with hlt | heq | hgt
              · exact cut_mem_elem ((S.iters n).stage k hk) hlt hθM hθReg h1θ hEl hjN hwPk hwN
              · exact (he heq).elim
              · exact (ZFSet.mem_irrefl _ (hjk hgt)).elim
          have hwc_g : wc ∈ g_k :=
            hgk.2.2.2.2.1 w hwg wc ((hmem_stgP n j hj wc).mp hwcP).1 hwcN
              (by
                obtain ⟨a', ha', u', hu', he', hbd'⟩ := ((hmem_stgP n j hj wc).mp hwcP).2
                exact ⟨a', ha', u', hu', he', fun z hz ↦ hjk (hbd' hz)⟩) (by
                obtain ⟨aw, haw, uw, huw, hwe⟩ := ZFSet.mem_prod.mp hwPk
                have hwce : wc = ZFSet.pair aw (restrict uw j) := by
                  simp only [wc, hwe, PairIter.apply_cutGraph _ _ hjk haw huw]
                rw [hwce, hwe]
                exact pair_le_cut (S.iters n) ((S.iters n).ord.isTransitive j hj)
                  (TransitiveModel.trans (S.iters n).mem hj) ((S.iters n).ord.mem hj) haw
                  (mem_pool.mpr ((mem_pool.mp huw).mono ((S.iters n).ord.isTransitive k hk))))
          exact ⟨wc, ZFSet.mem_sep.mpr ⟨hwc_g, hwcP⟩,
            by rw [hemb_eq j hj q hqP]
               exact stage_le_0n.mpr ((le_congr_poset hpeq_nj).mp hwc_le)⟩
        · rintro ⟨w, hwg, hwl⟩
          obtain ⟨hwg_k, hwP⟩ := ZFSet.mem_sep.mp hwg
          have hpeq_nj := pair_stage_poset_eq_of_res (S.iters n) ((stj j hj).stage.iters n) hj
            (hres j hj n)
          have hpeq_nk := pair_stage_poset_eq_of_res (S.iters n) ((stj k hk).stage.iters n) hk
            (hres k hk n)
          rw [hemb_eq j hj q hqP] at hwl
          have hamp_j : apply (S.emb 0 n).fn q ∈ ((S.iters n).stage j hj).poset.P :=
            hpeq_nj.symm ▸ (hemb_eq j hj q hqP ▸ stage_emb0_mem_P hqP)
          have hamp_k : apply (S.emb 0 n).fn q ∈ ((S.iters n).stage k hk).poset.P :=
            hpeq_nk.symm ▸ (hemb_eq k hk q hqPk ▸ stage_emb0_mem_P hqPk)
          have hwPk : w ∈ ((S.iters n).stage k hk).poset.P := by
            obtain ⟨aw, haw, uw, huw, rfl⟩ := ZFSet.mem_prod.mp hwP
            exact ZFSet.pair_mem_prod.mpr ⟨haw, mem_pool.mpr ((mem_pool.mp huw).mono hjk)⟩
          exact ⟨w, hwg_k, by
            rw [hemb_eq k hk q hqPk]
            exact stage_le_0n.mpr ((le_congr_poset hpeq_nk).mp
              ((pair_stage_le_iff (S.iters n) hk hwPk hamp_k).mpr
                ((pair_stage_le_iff (S.iters n) hj hwP hamp_j).mp
                  ((le_congr_poset hpeq_nj).mpr (stage_le_0n.mp hwl)))))⟩⟩
    intro r
    exact ZFSet.mem_sep.symm.trans ((Classical.choose_spec (huniq j hj hjN)).2.2 gr hgr_good r)
  have hcoh : ∀ j (hj : j ∈ δ) (hjN : j ∈ N) (p : ZFSet.{u}),
      p ∈ ((S.iters n).stage j hj).poset.P →
      (p ∈ G_x ↔ p ∈ Classical.choose (huniq j hj hjN)) := by
    intro j hj hjN p hpP
    constructor
    · rintro ⟨_, k, hk, g_k, _, hgk, hpg⟩
      have hkN := hgk.2.1
      rcases hord_tot j hj k hk with hjk | hkj
      · exact (hpair_ge j hj hjN k hk hkN hjk g_k hgk p).mp ⟨hpg, hpP⟩
      · have hpPk : p ∈ ((S.iters n).stage k hk).poset.P := (hpg |> hgk.2.2.1 p |> fun h ↦
          (hmem_stgP n k hk p).mpr ⟨h.1, h.2.2⟩)
        have hg_j := (Classical.choose_spec (huniq j hj hjN)).2.1
        have h1 := (hpair_ge k hk hkN j hj hjN hkj _ hg_j p).mpr
          (((Classical.choose_spec (huniq k hk hkN)).2.2 g_k hgk p).mp hpg)
        exact h1.1
    · intro hpg
      have hg_j := (Classical.choose_spec (huniq j hj hjN)).2.1
      exact ⟨ZFSet.mem_inter.mpr ⟨(hg_j.2.2.1 p hpg).1, (hg_j.2.2.1 p hpg).2.1⟩,
        j, hj, Classical.choose (huniq j hj hjN), (Classical.choose_spec (huniq j hj hjN)).1,
        hg_j, hpg⟩
  have hGx_sub : ∀ p ∈ G_x, p ∈ (S.iters n).poset.P ∧ p ∈ N := fun p hp ↦
    ZFSet.mem_inter.mp hp.1
  have hGx_elem : IsElemGeneric (S.iters n).poset N G_x :=
    let res : Tools.IsElemGeneric (S.iters n).poset N G_x :=
      isElemGeneric_of_meets_countable_max_antichain (S.cccs n) hθM hθReg h1θ hEl
        (mp.iterP_mem n) (mp.iterLe_mem n) hGx_sub
        (by
          have h0g := (Classical.choose_spec (huniq ∅ h0_mem_δ h0N)).2.1
          exact (hcoh ∅ h0_mem_δ h0N _
            (((S.iters n).stage ∅ h0_mem_δ).poset.one_mem_P)).mpr h0g.2.2.2.1)
        (fun {p q} hp hqP hqN hle ↦ by
          have hp_copy := hp
          obtain ⟨_, jp, hjp, gp, _, hgp_g, hpgp⟩ := hp_copy
          obtain ⟨jq, hjq, hjqN, hqPj⟩ :=
            elem_bound_of_mem_P (S.iters n) hcof hθM hθReg h1θ hEl hδN hqP hqN
          have ⟨jm, hjmδ, hjmN, h1m, h2m⟩ :
              ∃ jm, jm ∈ δ ∧ jm ∈ N ∧ jp ⊆ jm ∧ jq ⊆ jm := by
            rcases hord_tot jp hjp jq hjq with h | h
            · exact ⟨jq, hjq, hjqN, h, fun _ h' ↦ h'⟩
            · exact ⟨jp, hjp, hgp_g.2.1, fun _ h' ↦ h', h⟩
          have hpPjm : p ∈ ((S.iters n).stage jm hjmδ).poset.P :=
            (hmem_stgP n jm hjmδ p).mpr ⟨(hgp_g.2.2.1 p hpgp).1, by
              obtain ⟨a, ha, u, hu, hpe, hbd⟩ := (hgp_g.2.2.1 p hpgp).2.2
              exact ⟨a, ha, u, hu, hpe, fun z hz ↦ h1m (hbd hz)⟩⟩
          have hqPjm : q ∈ ((S.iters n).stage jm hjmδ).poset.P :=
            (hmem_stgP n jm hjmδ q).mpr ⟨hqP, by
              obtain ⟨a, ha, u, hu, hpe, hbd⟩ := ((hmem_stgP n jq hjq q).mp hqPj).2
              exact ⟨a, ha, u, hu, hpe, fun z hz ↦ h2m (hbd hz)⟩⟩
          have hpgm := (hcoh jm hjmδ hjmN p hpPjm).mp hp
          have hgm_g := (Classical.choose_spec (huniq jm hjmδ hjmN)).2.1
          have hqgm := hgm_g.2.2.2.2.1 p hpgm q hqP hqN ((hmem_stgP n jm hjmδ q).mp hqPjm).2 hle
          exact (hcoh jm hjmδ hjmN q hqPjm).mpr hqgm)
        (fun {p q} hp hq ↦ by
          have hp_copy := hp
          have hq_copy := hq
          obtain ⟨_, jp, hjp, gp, _, hgp_g, hpgp⟩ := hp_copy
          obtain ⟨_, jq, hjq, gq, _, hgq_g, hgqq⟩ := hq_copy
          have ⟨jm, hjmδ, hjmN, h1m, h2m⟩ :
              ∃ jm, jm ∈ δ ∧ jm ∈ N ∧ jp ⊆ jm ∧ jq ⊆ jm := by
            rcases hord_tot jp hjp jq hjq with h | h
            · exact ⟨jq, hjq, hgq_g.2.1, h, fun _ h' ↦ h'⟩
            · exact ⟨jp, hjp, hgp_g.2.1, fun _ h' ↦ h', h⟩
          have hpPjm : p ∈ ((S.iters n).stage jm hjmδ).poset.P :=
            (hmem_stgP n jm hjmδ p).mpr ⟨(hgp_g.2.2.1 p hpgp).1, by
              obtain ⟨a, ha, u, hu, hpe, hbd⟩ := (hgp_g.2.2.1 p hpgp).2.2
              exact ⟨a, ha, u, hu, hpe, fun z hz ↦ h1m (hbd hz)⟩⟩
          have hqPjm : q ∈ ((S.iters n).stage jm hjmδ).poset.P :=
            (hmem_stgP n jm hjmδ q).mpr ⟨(hgq_g.2.2.1 q hgqq).1, by
              obtain ⟨a, ha, u, hu, hpe, hbd⟩ := (hgq_g.2.2.1 q hgqq).2.2
              exact ⟨a, ha, u, hu, hpe, fun z hz ↦ h2m (hbd hz)⟩⟩
          have hpgm := (hcoh jm hjmδ hjmN p hpPjm).mp hp
          have hqgm := (hcoh jm hjmδ hjmN q hqPjm).mp hq
          have hgm_g := (Classical.choose_spec (huniq jm hjmδ hjmN)).2.1
          obtain ⟨r, hr, hrp, hrq⟩ := hgm_g.2.2.2.2.2.1 p hpgm q hqgm
          have hrPjm : r ∈ ((S.iters n).stage jm hjmδ).poset.P :=
            (hmem_stgP n jm hjmδ r).mpr ⟨(hgm_g.2.2.1 r hr).1, (hgm_g.2.2.1 r hr).2.2⟩
          exact ⟨r, (hcoh jm hjmδ hjmN r hrPjm).mpr hr, hrp, hrq⟩)
        (fun A hAN hAsubN hAcnt hAMax ↦ by
          obtain ⟨j, hj, hjN, hAsub, hAmax_j⟩ :=
            elem_bound_of_max_antichain (S.iters n) hcof hθM hθReg h1θ hEl hδN hAN hAcnt hAMax
          have hpeq_n := pair_stage_poset_eq_of_res (S.iters n) ((stj j hj).stage.iters n) hj
            (hres j hj n)
          have hPjN : ((S.iters n).stage j hj).poset.P ∈ N := by
            rw [hpeq_n]; exact (hmp_prev j hj hjN).1.iterP_mem n
          have hLjN : ((S.iters n).stage j hj).poset.le ∈ N := by
            rw [hpeq_n]; exact (hmp_prev j hj hjN).1.iterLe_mem n
          have hH := heredCardLtIn_isTransitive hθM hθReg.1
          let D := ZFSet.sep (fun r ↦ ∃ a ∈ A, ZFSet.pair r a ∈ ((S.iters n).stage j hj).poset.le)
            ((S.iters n).stage j hj).poset.P
          have hDM : D ∈ s.middle.carrier := by
            have _ : A ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
            have _ := ((S.iters n).stage j hj).poset.le_mem
            exact sep_mem_of_definable (by zfdef) ((S.iters n).stage j hj).poset.P_mem
          have hDH : D ∈ heredCardLtIn s.middle.carrier θ :=
            subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDM (hEl.1 hPjN) ZFSet.sep_subset
          have hDN : D ∈ N := by
            have hfm := HThetaFormula.all (HThetaFormula.iff
              (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
              ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
                (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 4)).and
                  (HThetaFormula.mem
                    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))
                    (HThetaTerm.var 5))))))
            obtain ⟨D', hD'N, hD'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
              (l := [((S.iters n).stage j hj).poset.P, A, ((S.iters n).stage j hj).poset.le])
              (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                  rcases hz with rfl | rfl | rfl <;> assumption)
              ⟨δ, hδN⟩
              ⟨D, hDH, fun r _ ↦ by
                change r ∈ D ↔ r ∈ ((S.iters n).stage j hj).poset.P ∧
                  ∃ a ∈ heredCardLtIn s.middle.carrier θ,
                    a ∈ A ∧ ZFSet.pair r a ∈ ((S.iters n).stage j hj).poset.le
                rw [ZFSet.mem_sep]
                exact and_congr_right fun _ ↦
                  ⟨fun ⟨a, haA, hra⟩ ↦ ⟨a, hH _ (hEl.1 hAN) haA, haA, hra⟩,
                   fun ⟨a, _, haA, hra⟩ ↦ ⟨a, haA, hra⟩⟩⟩
            have hEq : D = D' := ZFSet.ext fun r ↦ by
              by_cases hr : r ∈ heredCardLtIn s.middle.carrier θ
              · have h := hD'R r hr
                change r ∈ D' ↔ r ∈ ((S.iters n).stage j hj).poset.P ∧
                  ∃ a ∈ heredCardLtIn s.middle.carrier θ,
                    a ∈ A ∧ ZFSet.pair r a ∈ ((S.iters n).stage j hj).poset.le at h
                rw [ZFSet.mem_sep, h]
                exact and_congr_right fun _ ↦
                  ⟨fun ⟨a, haA, hra⟩ ↦ ⟨a, hH _ (hEl.1 hAN) haA, haA, hra⟩,
                   fun ⟨a, _, haA, hra⟩ ↦ ⟨a, haA, hra⟩⟩
              · exact ⟨fun h ↦ (hr (hH _ hDH h)).elim,
                  fun h ↦ (hr (hH _ (hEl.1 hD'N) h)).elim⟩
            exact hEq ▸ hD'N
          have hDD : ∀ r ∈ (S.iters n).poset.P,
              (∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
                r = ZFSet.pair a u ∧ dom u ⊆ j) →
              ∃ d ∈ D, d ∈ (S.iters n).poset.P ∧
                (∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
                  d = ZFSet.pair a u ∧ dom u ⊆ j) ∧
                (S.iters n).poset.Le d r := by
            intro r hrP hrB
            have hrS := (hmem_stgP n j hj r).mpr ⟨hrP, hrB⟩
            obtain ⟨a, haA, w, hwP, hwr, hwa⟩ := hAmax_j.2 r hrS
            exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, a, haA, hwa⟩,
              ((hmem_stgP n j hj w).mp hwP).1, ((hmem_stgP n j hj w).mp hwP).2,
              (pair_stage_le_iff (S.iters n) hj hwP hrS).mp hwr⟩
          have hgj_g := (Classical.choose_spec (huniq j hj hjN)).2.1
          obtain ⟨r, hrG, hrD⟩ := hgj_g.2.2.2.2.2.2.1 D hDN hDD
          obtain ⟨hrPj, a, haA, hra⟩ := ZFSet.mem_sep.mp hrD
          have ha_g := hgj_g.2.2.2.2.1 r hrG a ((hmem_stgP n j hj a).mp (hAsub haA)).1
            (hAsubN haA) ((hmem_stgP n j hj a).mp (hAsub haA)).2
            ((pair_stage_le_iff (S.iters n) hj hrPj (hAsub haA)).mp hra)
          exact ⟨a, (hcoh j hj hjN a (hAsub haA)).mpr ha_g, haA⟩)
    ⟨res.subset, res.one_mem, res.upward, res.directed, res.meets_dense⟩
  refine ⟨G_x, hGx_mem, hGx_elem, ?_, ?_⟩
  · intro a ha haN
    have hp0 : ZFSet.pair a ∅ ∈ ((S.iters n).stage ∅ h0_mem_δ).poset.P :=
      ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid ∅)⟩
    rw [hcoh ∅ h0_mem_δ h0N _ hp0]
    exact (Classical.choose_spec (huniq ∅ h0_mem_δ h0N)).2.1.2.2.2.2.2.2.2.1 a ha haN
  · intro p hpP hpN
    obtain ⟨j, hj, hjN, hpPj⟩ :=
      elem_bound_of_mem_P (S.iters 0) hcof hθM hθReg h1θ hEl hδN hpP hpN
    have hgj_g := (Classical.choose_spec (huniq j hj hjN)).2.1
    have hiff := hgj_g.2.2.2.2.2.2.2.2 p hpP hpN ((hmem_stgP 0 j hj p).mp hpPj).2
    rw [mem_genericSet hG₀.subset] at hiff
    refine hiff.trans ⟨fun ⟨q, hqg, hql⟩ ↦
        ⟨q, (hcoh j hj hjN q ((hmem_stgP n j hj q).mpr
          ⟨(hgj_g.2.2.1 q hqg).1, (hgj_g.2.2.1 q hqg).2.2⟩)).mpr hqg, hql⟩,
      fun ⟨q, hqG, hql⟩ ↦ by
        have hqG_copy := hqG
        obtain ⟨_, jq, hjq, gq, _, hgq_g, hgqq⟩ := hqG_copy
        have ⟨jm, hjmδ, hjmN, h1m, h2m⟩ :
            ∃ jm, jm ∈ δ ∧ jm ∈ N ∧ j ⊆ jm ∧ jq ⊆ jm := by
          rcases hord_tot j hj jq hjq with h | h
          · exact ⟨jq, hjq, hgq_g.2.1, h, fun _ h' ↦ h'⟩
          · exact ⟨j, hj, hjN, fun _ h' ↦ h', h⟩
        have hqPjm : q ∈ ((S.iters n).stage jm hjmδ).poset.P :=
          (hmem_stgP n jm hjmδ q).mpr ⟨(hgq_g.2.2.1 q hgqq).1, by
            obtain ⟨a, ha, u, hu, hpe, hbd⟩ := (hgq_g.2.2.1 q hgqq).2.2
            exact ⟨a, ha, u, hu, hpe, fun z hz ↦ h2m (hbd hz)⟩⟩
        have hpPjm : p ∈ ((S.iters 0).stage jm hjmδ).poset.P :=
          (hmem_stgP 0 jm hjmδ p).mpr ⟨hpP, by
            obtain ⟨a, ha, u, hu, hpe, hbd⟩ := ((hmem_stgP 0 j hj p).mp hpPj).2
            exact ⟨a, ha, u, hu, hpe, fun z hz ↦ h1m (hbd hz)⟩⟩
        have hqgm := (hcoh jm hjmδ hjmN q hqPjm).mp hqG
        have hgm_g := (Classical.choose_spec (huniq jm hjmδ hjmN)).2.1
        have hp_in := (hgm_g.2.2.2.2.2.2.2.2 p hpP hpN
          ((hmem_stgP 0 jm hjmδ p).mp hpPjm).2).mpr ⟨q, hqgm, hql⟩
        rw [mem_genericSet hG₀.subset] at hp_in
        exact (hgj_g.2.2.2.2.2.2.2.2 p hpP hpN ((hmem_stgP 0 j hj p).mp hpPj).2).mp
          ((mem_genericSet hG₀.subset).mpr hp_in)⟩

end TopologyByExample.Forcing.CaptureWideModels
