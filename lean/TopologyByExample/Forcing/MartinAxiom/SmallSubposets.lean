/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Poset.Inclusion
import TopologyByExample.Forcing.Cardinals.AlephOneUnions
import TopologyByExample.Forcing.Cardinals.CountableUnions
import TopologyByExample.Forcing.Cardinals.Hessenberg
import TopologyByExample.Forcing.PPoint.Recursion

/-!
# Martin's axiom for posets of any size

Any `ℵ₁` dense sets of a poset are dense in a subposet of size at most `ℵ₁` in which finite sets
with a lower bound in the poset have a lower bound. So Martin's axiom at `ℵ₁` for σ-centred posets
of size at most `ℵ₁` implies the axiom for σ-centred posets of any size. If `𝔠 = ℵ₂`, then this is
Martin's axiom for σ-centred posets and fewer than `𝔠` dense sets.

* `exists_closed_subset_aleph1`: a set of size at most `ℵ₁` closed under `ℵ₁` definable operations
  on finite sets.
* `MartinAxiomAleph1SigmaCentredIn.hasFiltersFor`: filters for σ-centred posets of any size.
* `ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn`: the implication if `𝔠 = ℵ₂`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Suppose that for each `d ∈ D` and each finite `E ⊆ I` some `x ∈ I` satisfies `R d E x`, where
`D` has size at most `ℵ₁`. Then some `S ⊆ I` of size at most `ℵ₁` which contains a given element
has the same property. -/
theorem exists_closed_subset_aleph1 {I D a : ZFSet.{u}} (hI : I ∈ M) (hD : D ∈ M)
    (hDi : HasInjectionIn M D (aleph1In M)) (ha : a ∈ I)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 M R)
    (h : ∀ d ∈ D, ∀ E ∈ finSubsetsIn M I, ∃ x ∈ I, R d E x) :
    ∃ S ∈ M, S ⊆ I ∧ a ∈ S ∧ HasInjectionIn M S (aleph1In M) ∧
      ∀ d ∈ D, ∀ E ∈ finSubsetsIn M S, ∃ x ∈ S, R d E x := by
  have h1 := aleph1In_mem (M := M)
  have hω := omega_mem (M := M)
  have hFin := finSubsetsIn_mem hI
  have hDF := prod_mem hD hFin
  have haM := trans hI ha
  obtain ⟨w, hw, hwf, hwR⟩ := exists_selector_of_definable hDF hI
    (P := fun j x ↦ ∀ d ∈ D, ∀ E ∈ finSubsetsIn M I, j = ZFSet.pair d E → R d E x)
    (by zfdef [hR]) fun j hj ↦ by
      obtain ⟨d, hd, E, hE, rfl⟩ := ZFSet.mem_prod.mp hj
      obtain ⟨x, hx, hr⟩ := h d hd E hE
      refine ⟨x, hx, fun d' _ E' _ he ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hr
  -- One step adds the chosen values at the finite subsets of a set.
  let Add (A x : ZFSet.{u}) := x ∈ A ∨ ∃ d ∈ D, ∃ E ∈ finSubsetsIn M I, E ⊆ A ∧
    x = apply w (ZFSet.pair d E)
  have hAdd : Definable2 M Add := by unfold Add; zfdef
  obtain ⟨T, hT, hTf, hTR⟩ := exists_recursion_of_definable hω isOrdinal_omega (powersetIn_mem hI)
    ((mem_powersetIn hI).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩)
    (R := fun n r y ↦ ∀ x ∈ I, x ∈ y ↔ x = a ∨ ∃ m ∈ n, Add (apply r m) x) (by zfdef [hAdd])
  have hTI (n) (hn : n ∈ ZFSet.omega) := (mem_powersetIn hI).mp (apply_mem_codomain hTf hn)
  have hTx (n) (hn : n ∈ ZFSet.omega) (x) (hx : x ∈ I) :
      x ∈ apply T n ↔ x = a ∨ ∃ m ∈ n, Add (apply T m) x := by
    have hr := restrict_mem hT (trans hω hn)
    have he (m) (hm : m ∈ n) : apply (restrict T n) m = apply T m :=
      apply_restrict (isFunction_of_isFunc hTf)
        ((dom_eq_of_isFunc hTf).symm ▸ isOrdinal_omega.isTransitive _ hn hm) hm
    refine (hTR n hn ⟨ZFSet.sep (fun x ↦ x = a ∨ ∃ m ∈ n, Add (apply (restrict T n) m) x) I,
      (mem_powersetIn hI).mpr ⟨sep_mem_of_definable (by have := trans hω hn; zfdef [hAdd]) hI,
        ZFSet.sep_subset⟩, fun x hx ↦ ZFSet.mem_sep.trans (and_iff_right hx)⟩ x hx).trans
      (or_congr_right (exists_congr fun m ↦ and_congr_right fun hm ↦ by rw [he m hm]))
  have hmono (n) (hn : n ∈ ZFSet.omega) (m) (hm : m ∈ n) : apply T m ⊆ apply T n := fun x hx ↦
    (hTx n hn x ((hTI m (isOrdinal_omega.isTransitive _ hn hm)).2 hx)).mpr (.inr ⟨m, hm, .inl hx⟩)
  have hinc {A : ZFSet.{u}} (hA : A ∈ M) (h : A ⊆ ZFSet.omega) : HasInjectionIn M A (aleph1In M) :=
    hasInjectionIn_of_subset hA (h.trans omega_subset_aleph1In)
  have hran {g : ZFSet.{u}} (hg : g ∈ M) (hgf : IsFunction g)
      (h : HasInjectionIn M (dom g) (aleph1In M)) : HasInjectionIn M (ran g) (aleph1In M) :=
    hasInjectionIn_trans (ran_mem hg) (dom_mem hg) h1
      (hasInjectionIn_ran_of_func (dom_mem hg) hg hgf.isFunc_dom_ran) h
  have hTF := isFunction_of_isFunc hTf
  have hTd := dom_eq_of_isFunc hTf
  have hsize (n) (hn : n ∈ ZFSet.omega) : HasInjectionIn M (apply T n) (aleph1In M) := by
    induction n using ZFSet.inductionOn with
    | h n ih =>
      have hnω := isOrdinal_omega.isTransitive _ hn
      have hr := restrict_mem hT (trans hω hn)
      -- The union of the earlier stages, and the values chosen at its finite subsets.
      let U := ZFSet.sUnion (ran (restrict T n))
      have hU : U ∈ M := sUnion_mem (ran_mem hr)
      have hUI : U ⊆ I := fun x hx ↦ by
        obtain ⟨X, hX, hx⟩ := ZFSet.mem_sUnion.mp hx
        obtain ⟨m, hm⟩ := mem_ran.mp hX
        exact ((mem_powersetIn hI).mp
          (ZFSet.pair_mem_prod.mp (hTf.1 (pair_mem_restrict.mp hm).1)).2).2 hx
      have hUi : HasInjectionIn M U (aleph1In M) := by
        refine hasInjectionIn_sUnion_of_aleph1 (ran_mem hr) (hran hr (isFunction_restrict hTF)
          (hinc (dom_mem hr) fun m hm ↦ hnω (ZFSet.mem_inter.mp (dom_restrict ▸ hm)).2))
          fun X hX ↦ ?_
        obtain ⟨m, hm⟩ := mem_ran.mp hX
        obtain ⟨hm, hmn⟩ := pair_mem_restrict.mp hm
        exact apply_eq_of_mem hTF hm ▸ ih m hmn (hnω hmn)
      have hUm {m x : ZFSet.{u}} (hm : m ∈ n) (hx : x ∈ apply T m) : x ∈ U :=
        ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨m, pair_mem_restrict.mpr
          ⟨pair_apply_mem hTF (hTd ▸ hnω hm), hm⟩⟩, hx⟩
      have hB := prod_mem hD (finSubsetsIn_mem hU)
      have hv := restrict_mem hw hB
      have hvi := hran hv (isFunction_restrict (isFunction_of_isFunc hwf))
        (hasInjectionIn_trans (dom_mem hv) hB h1 (hasInjectionIn_of_subset (dom_mem hv)
          fun j hj ↦ (ZFSet.mem_inter.mp (dom_restrict ▸ hj)).2)
          (hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In omega_subset_aleph1In hD
            (finSubsetsIn_mem hU) hDi
            (hasInjectionIn_finSubsetsIn hU h1 isCardinalIn_aleph1In omega_subset_aleph1In hUi)))
      have hV := union_mem hU (ran_mem hv)
      refine hasInjectionIn_trans (hTI n hn).1 (union_mem (singleton_mem haM) hV) h1
        (hasInjectionIn_of_subset (hTI n hn).1 fun x hx ↦ ?_)
        (hasInjectionIn_union_aleph1 (singleton_mem haM) hV ?_
          (hasInjectionIn_union_aleph1 hU (ran_mem hv) hUi hvi))
      · rcases (hTx n hn x ((hTI n hn).2 hx)).mp hx with rfl | ⟨m, hm, h⟩
        · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_singleton.mpr rfl))
        rcases h with hx | ⟨d, hd, E, hE, hEm, rfl⟩
        · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl (hUm hm hx))))
        · obtain ⟨hEM, -, hEf⟩ := (mem_finSubsetsIn hI).mp hE
          refine ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr (mem_ran.mpr
            ⟨ZFSet.pair d E, pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hwf)
              ((dom_eq_of_isFunc hwf).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hd, hE⟩),
              ZFSet.pair_mem_prod.mpr ⟨hd, (mem_finSubsetsIn hU).mpr
                ⟨hEM, fun e he ↦ hUm hm (hEm he), hEf⟩⟩⟩⟩))))
      · exact hasInjectionIn_trans (singleton_mem haM) hω h1 (isCountableIn_singleton haM)
          (hinc hω fun _ h ↦ h)
  have hS {x : ZFSet.{u}} : x ∈ ZFSet.sUnion (ran T) ↔ ∃ n ∈ ZFSet.omega, x ∈ apply T n := by
    refine ZFSet.mem_sUnion.trans ⟨fun ⟨X, hX, hx⟩ ↦ ?_, fun ⟨n, hn, hx⟩ ↦
      ⟨_, mem_ran.mpr ⟨n, pair_apply_mem hTF (hTd ▸ hn)⟩, hx⟩⟩
    obtain ⟨n, hn⟩ := mem_ran.mp hX
    exact ⟨n, (ZFSet.pair_mem_prod.mp (hTf.1 hn)).1, (apply_eq_of_mem hTF hn).symm ▸ hx⟩
  have hSM := sUnion_mem (ran_mem hT)
  refine ⟨ZFSet.sUnion (ran T), hSM, fun x hx ↦ ?_, hS.mpr ⟨_, ZFSet.omega_zero, (hTx _
    ZFSet.omega_zero a ha).mpr (.inl rfl)⟩, hasInjectionIn_sUnion_of_aleph1 (ran_mem hT)
      (hran hT hTF (hTd ▸ hinc hω fun _ h ↦ h)) fun X hX ↦ ?_, fun d hd E hE ↦ ?_⟩
  · obtain ⟨n, hn, hx⟩ := hS.mp hx
    exact (hTI n hn).2 hx
  · obtain ⟨n, hn⟩ := mem_ran.mp hX
    exact apply_eq_of_mem hTF hn ▸ hsize n (ZFSet.pair_mem_prod.mp (hTf.1 hn)).1
  · obtain ⟨hEM, hES, hEf⟩ := (mem_finSubsetsIn hSM).mp hE
    -- A finite subset of the union is a subset of one stage.
    have key (K : Set ZFSet.{u}) (hK : K.Finite) : (∀ x ∈ K, x ∈ ZFSet.sUnion (ran T)) →
        ∃ n ∈ ZFSet.omega, ∀ x ∈ K, x ∈ apply T n := by
      induction K, hK using Set.Finite.induction_on with
      | empty => exact fun _ ↦ ⟨∅, ZFSet.omega_zero, fun _ h ↦ h.elim⟩
      | @insert x K _ _ ih =>
        intro hK
        obtain ⟨n, hn, h⟩ := ih fun y hy ↦ hK y (.inr hy)
        obtain ⟨m, hm, hx⟩ := hS.mp (hK x (.inl rfl))
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hn) (isOrdinal_omega.mem hm)
          with hlt | rfl | hlt
        · exact ⟨m, hm, fun y hy ↦ hy.elim (· ▸ hx) fun hy ↦ hmono m hm n hlt (h y hy)⟩
        · exact ⟨n, hn, fun y hy ↦ hy.elim (· ▸ hx) (h y)⟩
        · exact ⟨n, hn, fun y hy ↦ hy.elim (· ▸ hmono n hn m hlt hx) (h y)⟩
    obtain ⟨n, hn, hEn⟩ := key _ hEf.finite fun _ h ↦ hES h
    have hEI := (mem_finSubsetsIn hI).mpr ⟨hEM, fun x hx ↦ (hTI n hn).2 (hEn x hx), hEf⟩
    have hj := ZFSet.pair_mem_prod.mpr ⟨hd, hEI⟩
    exact ⟨_, hS.mpr ⟨_, ZFSet.omega_succ hn, (hTx _ (ZFSet.omega_succ hn) _
      (apply_mem_codomain hwf hj)).mpr (.inr ⟨n, ZFSet.mem_insert _ _, .inr ⟨d, hd, E, hEI, hEn,
        rfl⟩⟩)⟩, hwR _ hj d hd E hEI rfl⟩

/-- Under Martin's axiom at `ℵ₁` for σ-centred posets of size at most `ℵ₁`, filters meet any `ℵ₁`
dense sets of a σ-centred poset of any size. -/
theorem MartinAxiomAleph1SigmaCentredIn.hasFiltersFor (h : MartinAxiomAleph1SigmaCentredIn M)
    {Q : ForcingPoset M} (hQ : IsSigmaCentredIn M Q) : HasFiltersFor M Q (aleph1In M) := by
  intro 𝒟 h𝒟 h𝒟i h𝒟d
  have hP := Q.P_mem
  have hFin := finSubsetsIn_mem hP
  obtain ⟨𝒞, h𝒞, h𝒞c, hcen, hcov⟩ := hQ
  have hle := definable_le Q
  have h𝒟' : {Q.P} ∪ 𝒟 ∈ M := union_mem (singleton_mem hP) h𝒟
  have hd (D) (hD : D ∈ {Q.P} ∪ 𝒟) : Q.IsDense D := by
    rcases ZFSet.mem_union.mp hD with hD | hD
    · exact ZFSet.mem_singleton.mp hD ▸ fun p hp ↦ ⟨p, hp, Q.le_refl p hp⟩
    · exact h𝒟d D hD
  -- Close under lower bounds of finite sets, and under extensions in the dense sets.
  obtain ⟨S, hS, hSP, hS1, hSi, hSc⟩ := exists_closed_subset_aleph1 hP h𝒟'
    (hasInjectionIn_union_aleph1 (singleton_mem hP) h𝒟 (hasInjectionIn_trans (singleton_mem hP)
      omega_mem aleph1In_mem (isCountableIn_singleton hP)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) h𝒟i) Q.one_mem_P
    (R := fun D E x ↦ ((∃ q ∈ Q.P, ∀ p ∈ E, Q.Le q p) → ∀ p ∈ E, Q.Le x p) ∧
      ∀ p ∈ Q.P, E = {p} → x ∈ D ∧ Q.Le x p) (by zfdef [hle]) fun D hD E hE ↦ by
    by_cases hEp : ∃ p ∈ Q.P, E = {p}
    · obtain ⟨p, hp, rfl⟩ := hEp
      obtain ⟨x, hx, hxp⟩ := hd D hD p hp
      refine ⟨x, hxp.mem_left, fun _ q hq ↦ ZFSet.mem_singleton.mp hq ▸ hxp, fun q _ he ↦ ?_⟩
      exact ZFSet.singleton_injective he ▸ ⟨hx, hxp⟩
    · by_cases hq : ∃ q ∈ Q.P, ∀ p ∈ E, Q.Le q p
      · obtain ⟨q, hq, h⟩ := hq
        exact ⟨q, hq, fun _ ↦ h, fun p hp he ↦ (hEp ⟨p, hp, he⟩).elim⟩
      · exact ⟨Q.one, Q.one_mem_P, fun h ↦ (hq h).elim, fun p hp he ↦ (hEp ⟨p, hp, he⟩).elim⟩
  let Q' := Q.restrictTo S hS hSP hS1
  have hQ' : IsSigmaCentredIn M Q' := by
    refine isSigmaCentredIn_of_stems h𝒞 h𝒞c (R := fun C p ↦ p ∈ C) (by zfdef)
      (fun p hp ↦ hcov p (hSP hp)) fun C hC A hA hAC ↦ ?_
    obtain ⟨hAM, hAS, hAf⟩ := (mem_finSubsetsIn hS).mp hA
    obtain ⟨x, hx, hxA, -⟩ :=
      hSc Q.P (ZFSet.mem_union.mpr (.inl (ZFSet.mem_singleton.mpr rfl))) A hA
    exact ⟨x, hx, fun p hp ↦ ForcingPoset.restrictTo_le_iff.mpr
      ⟨hx, hAS hp, hxA ((hcen C hC).2 A hAM hAC hAf) p hp⟩⟩
  obtain ⟨H', hH', hHS, -, -, hdir, hm⟩ := HasFiltersFor.exists_filter (h Q' hQ' hSi) aleph1In_mem
    h𝒟 h𝒟i (R := fun D p ↦ p ∈ D) (by zfdef) fun D hD p hp ↦ by
      have hpM := trans hS hp
      obtain ⟨x, hx, -, hxD⟩ := hSc D (ZFSet.mem_union.mpr (.inr hD)) {p}
        ((mem_finSubsetsIn hS).mpr ⟨singleton_mem hpM, fun q hq ↦ ZFSet.mem_singleton.mp hq ▸ hp,
          isFiniteIn_of_finite (singleton_mem hpM)
            ((Set.finite_singleton p).subset fun q hq ↦ ZFSet.mem_singleton.mp hq)⟩)
      obtain ⟨hxD, hxp⟩ := hxD p (hSP hp) rfl
      exact ⟨x, ForcingPoset.restrictTo_le_iff.mpr ⟨hx, hp, hxp⟩, hxD⟩
  exact ForcingPoset.exists_filter_of_meets hH' (hHS.trans hSP) (fun p hp q hq ↦
    (hdir p hp q hq).imp fun r hr ↦ ⟨hr.1, (ForcingPoset.restrictTo_le_iff.mp hr.2.1).2.2,
      (ForcingPoset.restrictTo_le_iff.mp hr.2.2).2.2⟩) hm

/-- If `𝔠 = ℵ₂`, then Martin's axiom at `ℵ₁` for `σ`-centred posets of size at most `ℵ₁` implies
Martin's axiom for `σ`-centred posets. -/
theorem ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn
    (hMA : MartinAxiomAleph1SigmaCentredIn M) (hC2 : ContinuumEqAleph2In M) :
    MartinAxiomSigmaCentredIn M := fun _ hQ 𝒟 h𝒟 hc ↦
  hMA.hasFiltersFor hQ 𝒟 h𝒟 <| by_contra fun hn ↦ hc <| hasInjectionIn_trans
    (powersetIn_mem omega_mem) aleph2In_mem h𝒟 hC2.2
      (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn h𝒟 aleph1In_mem hn)

/-- If `𝔠 = ℵ₂`, then Martin's axiom at `ℵ₁` implies Martin's axiom for `σ`-centred posets. -/
theorem martinAxiomAleph1In_and_continuumEqAleph2In_implies_martinAxiomSigmaCentredIn
    (hMA1 : MartinAxiomAleph1In M) (hC2 : ContinuumEqAleph2In M) : MartinAxiomSigmaCentredIn M :=
  ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMA1.sigmaCentred hC2

end TopologyByExample.Forcing
