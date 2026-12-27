/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiModels.Step
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.HechlerIteration.Preserve
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.Proper.LaverDecision
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.QSetIteration.Preserve
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Finite support iterations of tame orders

Let `F` be a function in the extension by a limit stage `α` of a finite support iteration, and let
`b i`, for `i < ω₁`, be cofinal in `α`. In the extension by the stage `b i` one can find a value
which some condition forces for `F y`, where the restriction of the condition to `b i` belongs to
the generic filter, and an index `j` such that the domain of the condition is contained in
`b i ∪ b j`. By induction the ground model has a function whose catching runs suffice for this value
and for `j`. By the countable chain condition countably many functions suffice for each `i`, and
all of them are combined to one function `F'`. A run at `δ` which catches `F'` gives values at the
stages `b i` for `i < δ`, whose conditions have domains bounded by stages `b j` with `j < δ`. So
these conditions are compatible with a given condition, if `i` is chosen suitably.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Runs

namespace Book

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {α b Φ E : ZFSet.{u}}

/-- The value `v ⊆ z` at `y` is forced by a condition whose restriction to `β` belongs to `g`, and
whose domain is contained in the union of `β` and some `b j` with `j ∈ z`. -/
private def Val (P Φ E g b β y z : ZFSet.{u}) : Prop :=
  ∃ v ∈ Φ, v ⊆ z ∧ ∃ r ∈ P, Tr E r y v ∧
    (∃ r' ∈ g, r' ⊆ r ∧ ∀ x ∈ r, x ∈ r' ↔ ∃ a c, x = ZFSet.pair a c ∧ a ∈ β) ∧
    ∃ j ∈ z, ∃ γ ∈ ran b, ZFSet.pair j γ ∈ b ∧ ∀ x ∈ dom r, x ∈ β ∨ x ∈ γ

private theorem delta0_val (P Φ E g b β y z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Val (ρ P) (ρ Φ) (ρ E) (ρ g) (ρ b) (ρ β) (ρ y) (ρ z)) :=
  PureDelta0.bex Φ ((PureDelta0.subset 0 (z + 1)).and (PureDelta0.bex (P + 1)
    ((delta0_tr (E + 2) 0 (y + 2) 1).and ((PureDelta0.bex (g + 2)
      (Hechler.delta0_isRestrict 0 1 (β + 3))).and (PureDelta0.bex (z + 2)
        (PureDelta0.bex_ran (b + 3) ((PureDelta0.pair_mem 1 0 (b + 4)).and
          (PureDelta0.ball_dom 2 ((PureDelta0.mem 0 (β + 5)).or (PureDelta0.mem 0 1))))))))))

/-- The functions found at the stage `b i`. -/
private theorem exists_keeper_at (hΦ : Φ ∈ M.carrier) (hΦf : IsFins (aleph1In M.carrier) Φ)
    (hα : B.Index α) (hG : IsGeneric (B.poset hα) G) (hb : b ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph1In M.carrier) α b)
    (hbc : ∀ d ⊆ α, IsFiniteIn M.carrier d → ∃ i ∈ aleph1In M.carrier, d ⊆ apply b i)
    (hE : E ∈ M.carrier)
    (hEt : ∀ y ∈ Φ, ∃ v ∈ Φ, ∃ p ∈ G, Tr E p y v) {β : ZFSet.{u}} (hβ : β ∈ α)
    (ih : ∀ hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β),
      Kept M.carrier M.carrier (M.extend _ hK).carrier (aleph1In M.carrier) Φ) :
    ∃ F ∈ M.carrier, ZFSet.IsFunc Φ Φ F ∧ ∀ δ ∈ aleph1In M.carrier, ∀ t ∈ M.carrier, IsRun Φ δ t →
      Caught Φ t F → Often Φ t
        (Val (fsDomain M.carrier α) Φ E (genericSet (B.poset hα) G) b β) := by
  have hβi := B.index_of_mem hα hβ
  have hs := B.subset_of_mem hα hβ
  have hK := res_generic hα hβi hs hG
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hαM := B.index_mem hα
  have hPM := fsDomain_mem (M := M.carrier) hαM
  have hg := genericSet_mem_genericExtension (B.poset hβi) hK.toIsFilter
  obtain ⟨F, hF, hFf, hFV⟩ := exists_selector_of_definable (M := (M.extend _ hK).carrier)
    (P := fun y w ↦ Val (fsDomain M.carrier α) Φ E (genericSet (B.poset hβi) (B.res G β)) b β y w)
    (hMK hΦ) (hMK hΦ) (((delta0_val 2 3 4 5 6 7 0 1).toDefinable2 (M := (M.extend _ hK).carrier)
      [fsDomain M.carrier α, Φ, E, genericSet (B.poset hβi) (B.res G β), b, β] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
        exact ⟨hMK hPM, hMK hΦ, hMK hE, hg, hMK hb, hMK (trans hαM hβ)⟩)).of_iff
          fun _ _ ↦ Iff.rfl) fun y hy ↦ by
      obtain ⟨v, hv, p, hp, hpE⟩ := hEt y hy
      obtain ⟨hpM, hps, -, hpf⟩ := (mem_fsDomain hαM).mp (hG.subset hp)
      obtain ⟨j, hj, hpj⟩ := hbc _ (fun x hx ↦ by
        obtain ⟨z, hz⟩ := mem_dom.mp hx
        exact (ZFSet.pair_mem_prod.mp (hps hz)).1) hpf
      obtain ⟨w, hw, hwS⟩ := hΦf.exists_eq (S := insert j {x | x ∈ v})
        (((hΦf v).mp hv).2.insert j) fun x hx ↦ by
          rcases hx with rfl | hx
          exacts [hj, ((hΦf v).mp hv).1 hx]
      have hjb : ZFSet.pair j (apply b j) ∈ b :=
        pair_apply_mem (isFunction_of_isFunc hbf) ((dom_eq_of_isFunc hbf).symm ▸ hj)
      exact ⟨w, hw, v, hv, fun x hx ↦ (hwS x).mpr (.inr hx), p, hG.subset hp, hpE,
        ⟨_, (mem_genericSet hK.subset).mpr (restrict_mem_res hα hβi hs hG hp),
          Hechler.isRestrict_iff.mpr rfl⟩, j, (hwS j).mpr (.inl rfl), _, mem_ran.mpr ⟨j, hjb⟩, hjb,
        fun x hx ↦ .inr (hpj hx)⟩
  obtain ⟨F', hF', hFf', h⟩ := ih hK F hF hFf
  refine ⟨F', hF', hFf', fun δ hδ t ht hr hc ↦ (h δ hδ t ht hr hc).mono ?_⟩
  rintro y hy z - ⟨w, hw, hwF, hwz⟩
  have hV := hFV y hy
  rw [apply_eq_of_mem (isFunction_of_isFunc hFf) hwF] at hV
  obtain ⟨v, hv, hvw, r, hr, hrE, ⟨r', hr', hrr⟩, j, hj, h⟩ := hV
  exact ⟨v, hv, fun x hx ↦ hwz (hvw hx), r, hr, hrE, ⟨r', (mem_genericSet hG.subset).mpr
    ((mem_genericSet hK.subset).mp hr').1, hrr⟩, j, hwz hj, h⟩

/-- In the ground model there are countably many functions for each `i` which contain one as in
`exists_keeper_at` for the stage `b i`. -/
private theorem exists_keepers (hΦ : Φ ∈ M.carrier) (hΦf : IsFins (aleph1In M.carrier) Φ)
    (hα : B.Index α) (hG : IsGeneric (B.poset hα) G) (hb : b ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph1In M.carrier) α b)
    (hbc : ∀ d ⊆ α, IsFiniteIn M.carrier d → ∃ i ∈ aleph1In M.carrier, d ⊆ apply b i)
    (hE : E ∈ M.carrier) (hEt : ∀ y ∈ Φ, ∃ v ∈ Φ, ∃ p ∈ G, Tr E p y v)
    (ih : ∀ β ∈ α, ∀ (hβ : B.Index β) (hK : IsGeneric (B.poset hβ) (B.res G β)),
      Kept M.carrier M.carrier (M.extend _ hK).carrier (aleph1In M.carrier) Φ) :
    ∃ e ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier)
      (funsIn M.carrier ZFSet.omega (funsIn M.carrier Φ Φ)) e ∧ ∀ i ∈ aleph1In M.carrier,
        ∃ k ∈ ZFSet.omega, ∀ δ ∈ aleph1In M.carrier, ∀ t ∈ M.carrier, IsRun Φ δ t →
          Caught Φ t (apply (apply e i) k) → Often Φ t (Val (fsDomain M.carrier α) Φ E
            (genericSet (B.poset hα) G) b (apply b i)) := by
  have hαM := B.index_mem hα
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hW := aleph1In_mem (M := M.carrier)
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hPM := fsDomain_mem (M := M.carrier) hαM
  have hI := prod_mem hw (prod_mem hΦ hΦ)
  have hFn : funsIn M.carrier Φ Φ ∈ M.carrier := funsIn_mem hΦ hΦ
  let g := genericSet (B.poset hα) G
  have hg : g ∈ (M.extend _ hG).carrier := genericSet_mem_genericExtension _ hG.toIsFilter
  let T := powersetIn M.carrier (ZFSet.prod ZFSet.omega (ZFSet.prod Φ Φ))
  have hT : T ∈ M.carrier := powersetIn_mem hI
  have hbp {i : ZFSet.{u}} (hi : i ∈ aleph1In M.carrier) : ZFSet.pair i (apply b i) ∈ b :=
    pair_apply_mem (isFunction_of_isFunc hbf) ((dom_eq_of_isFunc hbf).symm ▸ hi)
  obtain ⟨φ, hφ, hφf, hφs⟩ := exists_selector_of_definable (M := (M.extend _ hG).carrier)
    (P := fun i f ↦ ∀ t ∈ T, (∃ δ ∈ aleph1In M.carrier, (∀ n ∈ ZFSet.omega, n ∈ δ) ∧
      (∀ n ∈ ZFSet.omega, ∀ y ∈ Φ, ∀ z ∈ Φ, Tr t n y z → ∀ x ∈ z, x ∈ δ) ∧
      ∀ x ∈ δ, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n →
        ∀ y ∈ Φ, ∀ z ∈ Φ, Tr t n y z → x ∈ y) → Caught Φ t f →
      ∃ β ∈ ran b, ZFSet.pair i β ∈ b ∧ Often Φ t (Val (fsDomain M.carrier α) Φ E g b β))
    (hMG hW) (hMG hFn) (((PureDelta0.ball 2 ((PureDelta0.bex 4 (delta0_run 7 0 1 6)).imp
      ((delta0_often 6 0 5 (L := fun ρ y z ↦ ∃ v ∈ ρ 6, ZFSet.pair y v ∈ ρ 2 ∧ v ⊆ z)
        (PureDelta0.bex 10 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.subset 0 1)))).imp
      (PureDelta0.bex_ran 7 ((PureDelta0.pair_mem 2 0 8).and (delta0_often 7 1 6
        (L := fun ρ y z ↦ Val (ρ 9) (ρ 7) (ρ 10) (ρ 11) (ρ 8) (ρ 0) y z)
          (delta0_val 13 11 14 15 12 4 1 0))))))).toDefinable2 (M := (M.extend _ hG).carrier)
      [T, aleph1In M.carrier, ZFSet.omega, Φ, b, fsDomain M.carrier α, E, g] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
        exact ⟨hMG hT, hMG hW, hMG hw, hMG hΦ, hMG hb, hMG hPM, hMG hE, hg⟩)).of_iff
          fun _ _ ↦ Iff.rfl) fun i hi ↦ by
      have hβ := apply_mem_codomain hbf hi
      obtain ⟨F, hF, hFf, h⟩ := exists_keeper_at hΦ hΦf hα hG hb hbf hbc hE hEt hβ
        fun hK ↦ ih _ hβ _ hK
      refine ⟨F, (mem_funsIn hΦ hΦ).mpr ⟨hF, hFf⟩, fun t ht ⟨δ, hδ, hr⟩ hc ↦
        ⟨_, mem_ran.mpr ⟨i, hbp hi⟩, hbp hi, ?_⟩⟩
      obtain ⟨htM, hts⟩ := (mem_powersetIn hI).mp ht
      exact h δ hδ t htM ((isRun_iff hts).mpr hr) hc
  obtain ⟨H, hH, hHf, hHd, hHc, hHm⟩ := ccc_countable_approx M _
    (fsIter_hasCCC M B.mem B.func _ hα) hG hW hFn hφ hφf
  have hHp {i : ZFSet.{u}} (hi : i ∈ aleph1In M.carrier) : ZFSet.pair i (apply H i) ∈ H :=
    pair_apply_mem hHf (hHd.symm ▸ hi)
  obtain ⟨e, he, hef, hes⟩ := exists_selector_of_definable (M := M.carrier)
    (P := fun i e ↦ ∃ c ∈ ran H, ZFSet.pair i c ∈ H ∧ ∀ x ∈ c, x ∈ ran e) hW
    (funsIn_mem hw hFn) (((PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and
      (PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)))).toDefinable2 (M := M.carrier) [H] (by
        simp [hH])).of_iff fun _ _ ↦ Iff.rfl) fun i hi ↦ by
      have hc := trans (ran_mem hH) (mem_ran.mpr ⟨i, hHp hi⟩)
      obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hc hw (hHm i hi) (hHc i hi).2
      refine ⟨f, (mem_funsIn hw hFn).mpr ⟨hf, fun z hz ↦ ?_, hff.2⟩, _,
        mem_ran.mpr ⟨i, hHp hi⟩, hHp hi, fun x hx ↦ ?_⟩
      · obtain ⟨a, ha, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨ha, (hHc i hi).1 hc⟩
      · obtain ⟨a, -, h⟩ := hfs x hx
        exact mem_ran.mpr ⟨a, h⟩
  refine ⟨e, he, hef, fun i hi ↦ ?_⟩
  obtain ⟨c, -, hic, hc⟩ := hes i hi
  rw [← apply_eq_of_mem hHf hic] at hc
  obtain ⟨k, hk⟩ := mem_ran.mp (hc _ (hHm i hi))
  have hei := ((mem_funsIn hw hFn).mp (apply_mem_codomain hef hi)).2
  refine ⟨k, (ZFSet.pair_mem_prod.mp (hei.1 hk)).1, fun δ hδ t ht hr hcau ↦ ?_⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hei) hk] at hcau
  obtain ⟨β, -, hβ, h⟩ := hφs i hi t ((mem_powersetIn hI).mpr ⟨ht, hr.subset⟩)
    ⟨δ, hδ, (isRun_iff hr.subset).mp hr⟩ hcau
  exact (apply_eq_of_mem (isFunction_of_isFunc hbf) hβ).symm ▸ h

/-- One function of the ground model whose catching runs catch many functions of a family. -/
private theorem exists_join (hΦ : Φ ∈ M.carrier) (hΦf : IsFins (aleph1In M.carrier) Φ)
    {e : ZFSet.{u}} (he : e ∈ M.carrier) (hef : ZFSet.IsFunc (aleph1In M.carrier)
      (funsIn M.carrier ZFSet.omega (funsIn M.carrier Φ Φ)) e) :
    ∃ F ∈ M.carrier, ZFSet.IsFunc Φ Φ F ∧ ∀ δ ∈ aleph1In M.carrier, ∀ t, IsRun Φ δ t →
      Caught Φ t F → ∀ i ∈ δ, ∀ k ∈ ZFSet.omega, Caught Φ t (apply (apply e i) k) := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hFn : funsIn M.carrier Φ Φ ∈ M.carrier := funsIn_mem hΦ hΦ
  have hei {i : ZFSet.{u}} (hi : i ∈ aleph1In M.carrier) :=
    ((mem_funsIn hw hFn).mp (apply_mem_codomain hef hi)).2
  have heik {i k : ZFSet.{u}} (hi : i ∈ aleph1In M.carrier) (hk : k ∈ ZFSet.omega) :=
    ((mem_funsIn hΦ hΦ).mp (apply_mem_codomain (hei hi) hk)).2
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (M := M.carrier)
    (P := fun y w ↦ ∀ i ∈ y, ∀ k ∈ y, k ∈ ZFSet.omega → ∀ g ∈ ran e, ZFSet.pair i g ∈ e →
      ∀ f ∈ ran g, ZFSet.pair k f ∈ g → ∀ v ∈ ran f, ZFSet.pair y v ∈ f → v ⊆ w) hΦ hΦ
    (((PureDelta0.ball 0 (PureDelta0.ball 1 ((PureDelta0.mem 0 4).imp (PureDelta0.ball_ran 5
      ((PureDelta0.pair_mem 2 0 6).imp (PureDelta0.ball_ran 0 ((PureDelta0.pair_mem 2 0 1).imp
        (PureDelta0.ball_ran 0 ((PureDelta0.pair_mem 5 0 1).imp
          (PureDelta0.subset 0 6)))))))))).toDefinable2 (M := M.carrier) [ZFSet.omega, e] (by
        simp [hw, he])).of_iff fun _ _ ↦ Iff.rfl) fun y hy ↦ by
      obtain ⟨hyW, hyf⟩ := (hΦf y).mp hy
      have hyf' : {k | k ∈ y ∧ k ∈ ZFSet.omega}.Finite := hyf.subset fun _ h ↦ h.1
      obtain ⟨w, hw', hwS⟩ := hΦf.exists_eq
        (S := ⋃ i ∈ {i | i ∈ y}, ⋃ k ∈ {k | k ∈ y ∧ k ∈ ZFSet.omega},
          {x | x ∈ apply (apply (apply e i) k) y})
        (Set.Finite.biUnion hyf fun i hi ↦ Set.Finite.biUnion hyf' fun k hk ↦
          ((hΦf _).mp (apply_mem_codomain (heik (hyW hi) hk.2) hy)).2) fun x hx ↦ by
            obtain ⟨i, hi, hx⟩ := Set.mem_iUnion₂.mp hx
            obtain ⟨k, hk, hx⟩ := Set.mem_iUnion₂.mp hx
            exact ((hΦf _).mp (apply_mem_codomain (heik (hyW hi) hk.2) hy)).1 hx
      refine ⟨w, hw', fun i hi k hk hkω g _ hig f _ hkf v _ hv x hx ↦ (hwS x).mpr ?_⟩
      refine Set.mem_iUnion₂.mpr ⟨i, hi, Set.mem_iUnion₂.mpr ⟨k, ⟨hk, hkω⟩, ?_⟩⟩
      obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hef) hig
      obtain rfl := apply_eq_of_mem (isFunction_of_isFunc (hei (hyW hi))) hkf
      change x ∈ apply _ y
      rwa [apply_eq_of_mem (isFunction_of_isFunc (heik (hyW hi) hkω)) hv]
  refine ⟨F, hF, hFf, fun δ hδ t hr hc i hi k hk ↦ ?_⟩
  have hiW := isOrdinal_aleph1In.isTransitive.mem_trans hi hδ
  refine (hc.and_mem hr (S := {i, k}) (Set.toFinite _) fun x hx ↦ ?_).mono ?_
  · rcases hx with rfl | rfl
    exacts [hi, hr.omega hk]
  · rintro y hy z - ⟨⟨w, hw, hwF, hwz⟩, -, h⟩
    have hs := hFs y hy i (h i (.inl rfl)) k (h k (.inr rfl)) hk
    rw [apply_eq_of_mem (isFunction_of_isFunc hFf) hwF] at hs
    have h₁ := pair_apply_mem (isFunction_of_isFunc hef) ((dom_eq_of_isFunc hef).symm ▸ hiW)
    have h₂ := pair_apply_mem (isFunction_of_isFunc (hei hiW))
      ((dom_eq_of_isFunc (hei hiW)).symm ▸ hk)
    have h₃ := pair_apply_mem (isFunction_of_isFunc (heik hiW hk))
      ((dom_eq_of_isFunc (heik hiW hk)).symm ▸ hy)
    exact ⟨_, apply_mem_codomain (heik hiW hk) hy, h₃, fun x hx ↦ hwz (hs _ (mem_ran.mpr ⟨_, h₁⟩)
      h₁ _ (mem_ran.mpr ⟨_, h₂⟩) h₂ _ (mem_ran.mpr ⟨_, h₃⟩) h₃ hx)⟩

/-- **The limit step.** -/
theorem kept_limit (hΦ : Φ ∈ M.carrier) (hΦf : IsFins (aleph1In M.carrier) Φ)
    (hα : B.Index α) (hG : IsGeneric (B.poset hα) G) (hb : b ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph1In M.carrier) α b)
    (hbc : ∀ d ⊆ α, IsFiniteIn M.carrier d → ∃ i ∈ aleph1In M.carrier, d ⊆ apply b i)
    (ih : ∀ β ∈ α, ∀ (hβ : B.Index β) (hK : IsGeneric (B.poset hβ) (B.res G β)),
      Kept M.carrier M.carrier (M.extend _ hK).carrier (aleph1In M.carrier) Φ) :
    Kept M.carrier M.carrier (M.extend _ hG).carrier (aleph1In M.carrier) Φ := by
  intro F hF hFf
  have hαM := B.index_mem hα
  have hαo := B.index_ordinal hα
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hPM := fsDomain_mem (M := M.carrier) hαM
  obtain ⟨E, hE, hEm, hEF⟩ := exists_decisions M _ hG hF (prod_mem hΦ hΦ)
  obtain ⟨e, he, hef, hes⟩ := exists_keepers hΦ hΦf hα hG hb hbf hbc hE (fun y hy ↦ by
    obtain ⟨v, hv, -⟩ := hFf.2 y hy
    have hyv := hFf.1 hv
    obtain ⟨p, hp, h⟩ := (hEF _ hyv).mp hv
    exact ⟨v, (ZFSet.pair_mem_prod.mp hyv).2, p, hp, h⟩) ih
  obtain ⟨F', hF', hFf', hF's⟩ := exists_join hΦ hΦf he hef
  refine ⟨F', hF', hFf', fun δ hδ t ht hr hc m hm ↦ ?_⟩
  let D := ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega, m ∈ n ∧ ∃ y ∈ Φ, ∃ z ∈ Φ, Tr t n y z ∧
    ∃ v ∈ Φ, Tr E p y v ∧ v ⊆ z) (fsDomain M.carrier α)
  have hD : D ∈ M.carrier := by
    have hraw := PureDelta0.bex.{u} 1 ((PureDelta0.mem 5 0).and (PureDelta0.bex 3
      (PureDelta0.bex 4 ((delta0_tr 6 2 1 0).and (PureDelta0.bex 5
        ((delta0_tr 9 4 2 0).and (PureDelta0.subset 0 1)))))))
    exact sep_mem_of_definable ((hraw.toDefinable1 (M := M.carrier)
      [ZFSet.omega, Φ, t, m, E] (by simp [hΦ, ht, trans hw hm, hE, hw])).of_iff
        fun _ _ ↦ Iff.rfl) hPM
  by_cases hmeet : ∃ p ∈ D, p ∈ G
  · obtain ⟨p, hpD, hpG⟩ := hmeet
    obtain ⟨-, n, hn, hmn, y, hy, z, hz, hyz, v, hv, hvE, hvz⟩ := ZFSet.mem_sep.mp hpD
    exact ⟨n, hn, hmn, y, hy, z, hz, hyz, v, hv,
      (hEF _ (ZFSet.pair_mem_prod.mpr ⟨hy, hv⟩)).mpr ⟨p, hpG, hvE⟩, hvz⟩
  push Not at hmeet
  exfalso
  obtain ⟨p, hp, -, hav⟩ := b3_exists_cond_avoiding_of_generic _ hG hG.one_mem hD hmeet
  have hpP := hG.subset hp
  have hbo {i : ZFSet.{u}} (hi : i ∈ δ) : apply b i ∈ α :=
    apply_mem_codomain hbf (isOrdinal_aleph1In.isTransitive.mem_trans hi hδ)
  have h0 : ∅ ∈ δ := hr.omega ZFSet.omega_zero
  -- the part of the domain which is covered by the stages below `δ`
  obtain ⟨i, hi, hpi⟩ : ∃ i ∈ δ, ∀ x ∈ {x | x ∈ dom p ∧ ∃ j ∈ δ, x ∈ apply b j},
      x ∈ apply b i := by
    have hf : {x | x ∈ dom p ∧ ∃ j ∈ δ, x ∈ apply b j}.Finite :=
      (IsFiniteIn.finite ((mem_fsDomain hαM).mp hpP).2.2.2).subset fun x h ↦ h.1
    have hs : ∀ x ∈ {x | x ∈ dom p ∧ ∃ j ∈ δ, x ∈ apply b j}, ∃ j ∈ δ, x ∈ apply b j :=
      fun x h ↦ h.2
    generalize {x | x ∈ dom p ∧ ∃ j ∈ δ, x ∈ apply b j} = X at hf hs
    induction X, hf using Set.Finite.induction_on with
    | empty => exact ⟨∅, h0, fun x hx ↦ hx.elim⟩
    | @insert a X _ _ ihX =>
      obtain ⟨i, hi, h⟩ := ihX fun x hx ↦ hs x (.inr hx)
      obtain ⟨j, hj, ha⟩ := hs a (.inl rfl)
      have hio := hαo.mem (hbo hi)
      have hjo := hαo.mem (hbo hj)
      rcases hio.mem_trichotomous hjo with hij | hij | hij
      · refine ⟨j, hj, fun x hx ↦ ?_⟩
        rcases hx with rfl | hx
        exacts [ha, hjo.isTransitive.mem_trans (h x hx) hij]
      · refine ⟨j, hj, fun x hx ↦ ?_⟩
        rcases hx with rfl | hx
        exacts [ha, hij ▸ h x hx]
      · refine ⟨i, hi, fun x hx ↦ ?_⟩
        rcases hx with rfl | hx
        exacts [hio.isTransitive.mem_trans ha hij, h x hx]
  have hβ := hbo hi
  have hβi := B.index_of_mem hα hβ
  have hs := B.subset_of_mem hα hβ
  have hK := res_generic hα hβi hs hG
  obtain ⟨k, hk, hV⟩ := hes i (isOrdinal_aleph1In.isTransitive.mem_trans hi hδ)
  obtain ⟨n, hn, hmn, y, hy, z, hz, hyz, ⟨v, hv, hvz, r, hrP, hrE, ⟨r', hr', hrr⟩, j, hj, γ, -,
    hjγ, hrd⟩, hzδ, -⟩ := ((hV δ hδ t ht hr (hF's δ hδ t hr hc i hi k hk)).and_mem hr
      Set.finite_empty fun x hx ↦ hx.elim) m hm
  obtain rfl := Hechler.isRestrict_iff.mp hrr
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hbf) hjγ
  have hr'G : restrict r (apply b i) ∈ B.res G (apply b i) :=
    ⟨(mem_genericSet hG.subset).mp hr', restrict_mem_domain hα hβi hs hrP⟩
  obtain ⟨u, hu, hup, hur⟩ := hK.directed (restrict_mem_res hα hβi hs hG hp) hr'G
  obtain ⟨c, hc, hcp, hcr⟩ : (B.poset hα).Compat p r := by
    refine b3_fsIter_limit_amalgamate B.mem B.func hα hβ hpP hrP (fun x hx ↦ ?_)
      (hK.subset hu) hβi hup hur
    obtain ⟨hxp, hxr⟩ := ZFSet.mem_inter.mp hx
    exact (hrd x hxr).elim id fun h ↦ hpi x ⟨hxp, j, hzδ hj, h⟩
  exact hav c hc hcp (ZFSet.mem_sep.mpr ⟨hc, n, hn, hmn, y, hy, z, hz, hyz, v, hv,
    hEm _ _ _ hcr hrE, hvz⟩)

/-- **Finite support iterations of tame orders.** Every function on the finite sets of countable
ordinals in the extension by a stage has a function of the ground model whose catching runs catch
it. -/
theorem kept_extend (hΦ : Φ ∈ M.carrier) (hΦf : IsFins (aleph1In M.carrier) Φ)
    (hΦc : HasInjectionIn M.carrier Φ (aleph1In M.carrier))
    (hT : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
        Tame (M.extend _ hK).carrier (aleph1In M.carrier) Φ (B.rel hβ K)) (α : ZFSet.{u}) :
    ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
      Kept M.carrier M.carrier (M.extend _ hG).carrier (aleph1In M.carrier) Φ := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hα G hG
  have hαM := B.index_mem hα
  have hαo := B.index_ordinal hα
  have hW := aleph1In_mem (M := M.carrier)
  have hI := prod_mem hΦ hΦ
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · -- the trivial stage
    refine Kept.of_no_new fun F hF hFf ↦ ?_
    obtain ⟨E, hE, -, hEF⟩ := exists_decisions M _ hG hF hI
    have h1 (p : ZFSet.{u}) (hp : p ∈ G) : p = ∅ := by
      have hs := ((mem_fsDomain (empty_mem M.carrier)).mp (hG.subset hp)).2.1
      refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
      obtain ⟨γ, hγ, -⟩ := ZFSet.mem_prod.mp (hs hz)
      exact ZFSet.notMem_empty _ hγ
    obtain ⟨p₀, hp₀⟩ : ∃ p, p ∈ G := ⟨_, hG.one_mem⟩
    have he : F = ZFSet.sep (fun z ↦ ZFSet.pair ∅ z ∈ E) (ZFSet.prod Φ Φ) := by
      ext z
      rw [ZFSet.mem_sep]
      refine ⟨fun hz ↦ ?_, fun ⟨hz, h⟩ ↦ (hEF z hz).mpr ⟨p₀, hp₀, h1 p₀ hp₀ ▸ h⟩⟩
      obtain ⟨p, hp, h⟩ := (hEF z (hFf.1 hz)).mp hz
      exact ⟨hFf.1 hz, h1 p hp ▸ h⟩
    exact he ▸ sep_mem_of_definable (((PureDelta0.pair_mem.{u} 1 0 2).toDefinable1 (M := M.carrier)
      [∅, E] (by simp [hE, empty_mem])).of_iff fun _ _ ↦ Iff.rfl) hI
  · have hK := res_generic hα (B.index_lt hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    refine (ih β (ZFSet.mem_insert β β) (B.index_lt hβ) _ hK).trans ?_
    by_cases hgood : B.Good β
    · exact kept_succ hΦ hΦf hβ hgood hG hK (hT β hβ hgood _ hK)
    · exact Kept.of_no_new fun F hF hFf ↦ no_new_bad hβ hgood hG hK hI hF hFf.1
  · by_cases hno : ∀ K ∈ M.carrier, HasInjectionIn M.carrier K (aleph1In M.carrier) → K ⊆ α →
        ∃ γ ∈ α, K ⊆ γ
    · intro F hF hFf
      obtain ⟨β, hβ, hK, hFK⟩ := no_new_limit hα h0 hlim hW omega_subset_aleph1In hno hG hI
        (hasInjectionIn_prod_of_bounds hW isCardinalIn_aleph1In omega_subset_aleph1In hΦ hΦ hΦc
          hΦc) hF hFf.1
      exact ih β hβ _ _ hK F hFK hFf
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      have h0α : ∅ ∈ α := by
        rcases ZFSet.isOrdinal_empty.mem_trichotomous hαo with h | h | h
        exacts [h, (h0 h.symm).elim, (ZFSet.notMem_empty _ h).elim]
      obtain ⟨κ, hκ⟩ : ∃ κ, κ ∈ K := by
        by_contra! h
        exact hcof ∅ h0α fun x hx ↦ (h x hx).elim
      obtain ⟨b, hb, hbf, hbs⟩ := hasSurjectionIn_of_hasInjectionIn hK hW hκ hKc
      refine kept_limit hΦ hΦf hα hG hb ⟨fun z hz ↦ ?_, hbf.2⟩ (fun d hd hdf ↦ ?_)
        fun β hβ hβi hK ↦ ih β hβ hβi _ hK
      · obtain ⟨i, hi, γ, hγ, rfl⟩ := ZFSet.mem_prod.mp (hbf.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hi, hKα hγ⟩
      · obtain ⟨γ, hγ, hdγ⟩ := exists_bound_finite_subset_limit hαo h0 hlim hd hdf
        obtain ⟨β, hβK, hβγ⟩ : ∃ β ∈ K, β ∉ γ := by
          by_contra! h
          exact hcof γ hγ h
        have hγβ : γ ⊆ β := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem hγ) (hαo.mem (hKα hβK)) with h | rfl | h
          exacts [(hαo.mem (hKα hβK)).isTransitive _ h, fun _ h ↦ h, (hβγ h).elim]
        obtain ⟨i, hi⟩ := hbs β hβK
        exact ⟨i, hi.1, (apply_eq_of_mem (isFunction_of_isFunc hbf) hi.2).symm ▸
          fun x hx ↦ hγβ (hdγ hx)⟩

end Book

end TopologyByExample.Forcing
