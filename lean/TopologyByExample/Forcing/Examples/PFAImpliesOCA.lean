/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.PFAModel
public import TopologyByExample.Forcing.Examples.OCAFull

/-!
# `PFA` implies the full Open Coloring Axiom inside a countable transitive model

`pfaIn_implies_ocaAleph1In` (in `PFAModel`) proves Todorčević's theorem `PFA → OCA` inside a
countable transitive model `M` for sets `X ⊆ ω^ω` of size at most `ℵ₁`: it collapses `𝒫(ω)` to
`ω₁` by the `σ`-closed poset `collapsePoset`, builds in the extension (where `CH` holds) a ccc poset
of finite `K₀`-homogeneous subsets of `X`, and applies `PFA` in `M` to the two-step iteration. The
size restriction enters only through a ground-model injection `X → ω₁` used to index the
`ℵ₁` dense sets.

This file removes the restriction. After the collapse, `X ⊆ ω^ω` has size at most `ℵ₁` in every
generic extension, because `CH` holds there; a name `Ė` for an injection `X → ω₁` in the extension
replaces the ground injection. The ccc poset, its density property and the name `Ė` are mixed
along one maximal antichain into a single `ForcedPosetData`. The dense sets ask a condition to
decide that some point of the generic homogeneous set has `Ė`-value at least `γ`, and the
extracted homogeneous set is uncountable because two compatible conditions cannot force different
values of `Ė` at the same point.

## Main results

* `ZFFormula.ocaInjF`, `ZFFormula.ocaGoodPosetNamedF`: the first-order description of the forced
  poset together with the named function `X → ω₁`.
* `collapsePoset_oca_namedForcedPosetData`: the forced poset over `collapsePoset` and the name `Ė`.
* `pfaIn_implies_ocaIn`: `PFAIn M → OCAIn M` for every countable transitive model `M`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section PFAImpliesOCA

/-! ### Auxiliary facts -/

/-- Every countable subset of `aleph1In M` is bounded below `aleph1In M`. -/
theorem exists_mem_aleph1In_forall_mem_of_isCountableIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {S : ZFSet.{u}} (hSM : S ∈ M) (hSSub : S ⊆ aleph1In M) (hSCnt : IsCountableIn M S) :
    ∃ γ ∈ aleph1In M, ∀ α ∈ S, α ∈ γ := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let u := ZFSet.sUnion S
  have huM : u ∈ M := TransitiveModel.sUnion_mem hSM
  have huOrd : ZFSet.IsOrdinal u :=
    isOrdinal_sUnion fun α hα => isOrdinal_aleph1In.mem (hSSub hα)
  have huCnt : IsCountableIn M u :=
    isCountableIn_sUnion_of_isCountableIn hSM hSCnt
      fun α hα => isCountableIn_of_mem_aleph1In (hSSub hα)
  have hu1 : u ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous huOrd (isOrdinal_aleph1In (M := M)) with
        hlt | hEq | hgt
    · exact hlt
    · exact (not_isCountableIn_aleph1In (hEq ▸ huCnt)).elim
    · exact (not_isCountableIn_aleph1In (isCountableIn_of_subset h1M huM
        (fun _ hz => huOrd.isTransitive.mem_trans hz hgt) huCnt)).elim
  have hSucc : insert u u ∈ aleph1In M := (isLimitOrdinal_aleph1In (M := M)).2.2 u hu1
  refine ⟨insert u u, hSucc, fun α hαS => ?_⟩
  have hαLe : α ⊆ u := fun z hz => ZFSet.mem_sUnion.mpr ⟨α, hαS, hz⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous
      ((isOrdinal_aleph1In (M := M)).mem (hSSub hαS)) huOrd with hlt | rfl | hgt
  · exact ZFSet.mem_insert_of_mem _ hlt
  · exact ZFSet.mem_insert _ _
  · exact (ZFSet.mem_irrefl u (hαLe hgt)).elim

/-- Under `CH`, every subset of `ω^ω` in `M` injects into `ω₁` inside `M`. -/
theorem hasInjectionIn_aleph1In_of_chIn {M : Set ZFSet.{u}} [TransitiveModel M] (hCH : CHIn M)
    {X : ZFSet.{u}} (hXM : X ∈ M)
    (hXSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u}) :
    HasInjectionIn M X (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M) := fun f hf => by
    obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW hW).mp (hXSub hf)
    refine (TransitiveModel.mem_funsIn hW h1M).mpr ⟨hfM, fun z hz => ?_, hfF.2⟩
    obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, omega_subset_aleph1In hm⟩
  exact hasInjectionIn_trans hXM (TransitiveModel.funsIn_mem hW h1M) h1M
    (hasInjectionIn_of_subset hXM hSub) (hasInjectionIn_funsIn_omega_aleph1_of_ch hCH)

/-- The singleton of a point of `X` is a finite subset of `X`. -/
theorem singleton_mem_ocaFinSubsetsIn {M : Set ZFSet.{u}} [TransitiveModel M] {X x : ZFSet.{u}}
    (hXM : X ∈ M) (hx : x ∈ X) : ({x} : ZFSet.{u}) ∈ ocaFinSubsetsIn M X := by
  have hxM : x ∈ M := TransitiveModel.trans hXM hx
  refine (mem_ocaFinSubsetsIn hXM).mpr ⟨TransitiveModel.singleton_mem hxM,
    fun _ hz => (ZFSet.mem_singleton.mp hz) ▸ hx, ?_⟩
  have : ({x} : ZFSet.{u}) = insert x ∅ := by ext z; simp
  rw [this]
  exact isFiniteIn_insert hxM (TransitiveModel.empty_mem M) isFiniteIn_empty

/-- Split a function `f : A → D₁ × D₂` in `M` into its two coordinate functions in `M`. -/
theorem exists_isFunc_fst_snd {M : Set ZFSet.{u}} [TransitiveModel M]
    {A D₁ D₂ f : ZFSet.{u}} (hAM : A ∈ M) (h1M : D₁ ∈ M) (h2M : D₂ ∈ M) (hfM : f ∈ M)
    (hfF : ZFSet.IsFunc A (ZFSet.prod D₁ D₂) f) :
    ∃ f₁ f₂ : ZFSet.{u}, f₁ ∈ M ∧ f₂ ∈ M ∧ ZFSet.IsFunc A D₁ f₁ ∧ ZFSet.IsFunc A D₂ f₂ ∧
      ∀ a ∈ A, ZFSet.pair a (ZFSet.pair (apply f₁ a) (apply f₂ a)) ∈ f := by
  have h12M : ZFSet.prod D₁ D₂ ∈ M := TransitiveModel.prod_mem h1M h2M
  let f₁ := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ x ∈ D₁, pr = ZFSet.pair a x ∧
    ∃ y ∈ D₂, ∃ t ∈ ZFSet.prod D₁ D₂, t = ZFSet.pair x y ∧ ZFSet.pair a t ∈ f) (ZFSet.prod A D₁)
  let f₂ := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ y ∈ D₂, pr = ZFSet.pair a y ∧
    ∃ x ∈ D₁, ∃ t ∈ ZFSet.prod D₁ D₂, t = ZFSet.pair x y ∧ ZFSet.pair a t ∈ f) (ZFSet.prod A D₂)
  have hf₁M : f₁ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair a x ∧
          ∃ y ∈ ρ 3, ∃ t ∈ ρ 4, t = ZFSet.pair x y ∧ ZFSet.pair a t ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 2 1 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD := hRaw.toDefinable1 (M := M) [A, D₁, D₂, ZFSet.prod D₁ D₂, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hAM
      · exact h1M
      · exact h2M
      · exact h12M
      · exact hfM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hAM h1M)
  have hf₂M : f₂ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a ∈ ρ 1, ∃ y ∈ ρ 3, ρ 0 = ZFSet.pair a y ∧
          ∃ x ∈ ρ 2, ∃ t ∈ ρ 4, t = ZFSet.pair x y ∧ ZFSet.pair a t ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 7 ((PureDelta0.isPair 1 2 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD := hRaw.toDefinable1 (M := M) [A, D₁, D₂, ZFSet.prod D₁ D₂, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hAM
      · exact h1M
      · exact h2M
      · exact h12M
      · exact hfM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hAM h2M)
  have hAt : ∀ a ∈ A, ∃ x ∈ D₁, ∃ y ∈ D₂, ZFSet.pair a (ZFSet.pair x y) ∈ f := fun a haA => by
    obtain ⟨t, hat, _⟩ := hfF.2 a haA
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hfF.1 hat)).2
    exact ⟨x, hx, y, hy, hat⟩
  have hf₁F : ZFSet.IsFunc A D₁ f₁ := ⟨ZFSet.sep_subset, fun a haA => by
    obtain ⟨x, hx, y, hy, hat⟩ := hAt a haA
    refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, hx⟩, a, haA, x, hx, rfl,
      y, hy, ZFSet.pair x y, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, rfl, hat⟩, fun x' h' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, _, _, _, _, rfl, hat'⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hfF).2 a _ _ hat' hat)).1⟩
  have hf₂F : ZFSet.IsFunc A D₂ f₂ := ⟨ZFSet.sep_subset, fun a haA => by
    obtain ⟨x, hx, y, hy, hat⟩ := hAt a haA
    refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, hy⟩, a, haA, y, hy, rfl,
      x, hx, ZFSet.pair x y, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, rfl, hat⟩, fun y' h' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, _, _, _, _, rfl, hat'⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hfF).2 a _ _ hat' hat)).2⟩
  refine ⟨f₁, f₂, hf₁M, hf₂M, hf₁F, hf₂F, fun a haA => ?_⟩
  obtain ⟨x, hx, y, hy, hat⟩ := hAt a haA
  have h1 : apply f₁ a = x := apply_eq_of_mem (isFunction_of_isFunc hf₁F)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, hx⟩, a, haA, x, hx, rfl,
      y, hy, ZFSet.pair x y, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, rfl, hat⟩)
  have h2 : apply f₂ a = y := apply_eq_of_mem (isFunction_of_isFunc hf₂F)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, hy⟩, a, haA, y, hy, rfl,
      x, hx, ZFSet.pair x y, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, rfl, hat⟩)
  rwa [h1, h2]

/-- If `σ^G ⊆ A` for a generic `G`, some condition of `G` forces `σ ⊆ Ǎ`. -/
theorem exists_mem_forces_subset_check (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {σ A : ZFSet.{u}} (hσM : σ ∈ M.carrier)
    (hσN : IsName P.P σ) (hAM : A ∈ M.carrier) (h : val G σ ⊆ A) :
    ∃ r ∈ G, Forces P (ZFFormula.subset 0 1) r
      (envCons σ (envCons (check P.one A) (fun _ => ∅))) := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  let ρ := envCons σ (envCons (check P.one A) (fun _ => ∅))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => hσM | 1 => check_mem P.one_mem hAM | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName P.P (ρ i) := fun
    | 0 => hσN | 1 => isName_check P.one_mem_P A | _ + 2 => isName_empty P.P
  refine (truth_lemma hG (ZFFormula.subset 0 1) hρM hρN).mp ?_
  change Realize (M.extend P hG).carrier _ _
  rw [realize_subset (TransitiveModel.trans (M := (M.extend P hG).carrier))
    (show (val G ∘ ρ) 0 ∈ (M.extend P hG).carrier from ⟨σ, hσM, hσN, rfl⟩)]
  simpa [ρ, val_check hG.one_mem] using h

/-- A condition forcing `σ ⊆ Ǎ` forces `σ` to equal a nice name for a subset of `A`. -/
theorem exists_subCheckPool_forcesEq_of_forces_subset (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {A r σ : ZFSet.{u}} (hAM : A ∈ M.carrier) (hrP : r ∈ P.P) (hσM : σ ∈ M.carrier)
    (hσN : IsName P.P σ)
    (hF : Forces P (ZFFormula.subset 0 1) r (envCons σ (envCons (check P.one A) (fun _ => ∅)))) :
    ∃ τ ∈ subCheckPool P A, ForcesEq P r τ σ := by
  have : TransitiveModel M.carrier := M.model
  let ρ := envCons σ (envCons (check P.one A) (fun _ => ∅))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => hσM | 1 => check_mem P.one_mem hAM | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName P.P (ρ i) := fun
    | 0 => hσN | 1 => isName_check P.one_mem_P A | _ + 2 => isName_empty P.P
  refine exists_subCheckPool_eq M P hAM hrP hσM hσN fun G' hG' hrG' => ?_
  have hR : Realize (M.extend P hG').carrier (ZFFormula.subset 0 1) (val G' ∘ ρ) :=
    (truth_lemma hG' (ZFFormula.subset 0 1) hρM hρN).mpr ⟨r, hrG', hF⟩
  have : TransitiveModel (M.extend P hG').carrier := (M.extend P hG').model
  rw [realize_subset (TransitiveModel.trans (M := (M.extend P hG').carrier))
    (show (val G' ∘ ρ) 0 ∈ (M.extend P hG').carrier from ⟨σ, hσM, hσN, rfl⟩)] at hR
  simpa [ρ, val_check hG'.one_mem] using hR

/-! ### The formula for the named function -/

/-- First-order formula, in the variables of `ocaGoodPosetF`, saying that `ρ 5 = e` is defined
and single-valued with values in `ρ 6 = ω₁` at every point of every member of `ρ 3 = S`. -/
def ZFFormula.ocaInjF : ZFFormula :=
  .and (ball 3 (ball 0 (bex 8 (pairMemF 1 0 8))))
    (ball 3 (ball 0 (ball 8 (ball 9 ((pairMemF 2 1 9).imp ((pairMemF 2 0 9).imp (.eq 1 0)))))))

theorem realize_ocaInjF {M : Set ZFSet.{u}} [TransitiveModel M] {ρ : ℕ → ZFSet.{u}}
    (hSM : ρ 3 ∈ M) (heM : ρ 5 ∈ M) (hw1M : ρ 6 ∈ M) :
    Realize M ZFFormula.ocaInjF ρ ↔
      (∀ q ∈ ρ 3, ∀ x ∈ q, ∃ δ ∈ ρ 6, ZFSet.pair x δ ∈ ρ 5) ∧
      (∀ q ∈ ρ 3, ∀ x ∈ q, ∀ δ₁ ∈ ρ 6, ∀ δ₂ ∈ ρ 6,
        ZFSet.pair x δ₁ ∈ ρ 5 → ZFSet.pair x δ₂ ∈ ρ 5 → δ₁ = δ₂) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.ocaInjF
  rw [realize_and]
  refine and_congr ?_ ?_
  · rw [realize_ball_of_transitive hT hSM]
    refine forall_congr' fun q => imp_congr_right fun hq => ?_
    rw [realize_ball_of_transitive hT (hT hSM hq)]
    refine forall_congr' fun x => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using hw1M)]
    refine exists_congr fun δ => and_congr_right fun _ => ?_
    rw [realize_pairMemF (by simpa using heM)]
    rfl
  · rw [realize_ball_of_transitive hT hSM]
    refine forall_congr' fun q => imp_congr_right fun hq => ?_
    rw [realize_ball_of_transitive hT (hT hSM hq)]
    refine forall_congr' fun x => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using hw1M)]
    refine forall_congr' fun δ₁ => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using hw1M)]
    refine forall_congr' fun δ₂ => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_imp, realize_pairMemF (by simpa using heM),
      realize_pairMemF (by simpa using heM), realize_eq]
    rfl

/-- `ocaGoodPosetF` together with `ocaInjF`: a proper poset of finite `K₀`-homogeneous subsets
of `X`, ordered by `⊇`, dense sets avoiding initial segments of `ρ 5 = e`, and `e` a function
from `X` into `ω₁`. -/
def ZFFormula.ocaGoodPosetNamedF : ZFFormula :=
  .and ZFFormula.ocaGoodPosetF ZFFormula.ocaInjF

/-! ### The forced poset with a named injection -/

/-- For every `r ∈ collapsePoset M`, some `r' ≤ r` and nice names `τP, τLe, τOne, τe` satisfy:
`r'` forces `ocaGoodPosetNamedF` of these names, where `τe` names a function `X → ω₁`. -/
theorem collapsePoset_oca_named_good_dense (M : CTM.{u})
    {X B r : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hXSub : X ⊆ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u})
    (hBM : B ∈ M.carrier) (hBSymm : OCABasisSymm B)
    (hNot : ¬ OCASigmaK1HomIn M.carrier X B)
    (hrP : r ∈ (collapsePoset M.carrier).P) :
    ∃ r' ∈ (collapsePoset M.carrier).P, (collapsePoset M.carrier).Le r' r ∧
      ∃ τP ∈ subCheckPool (collapsePoset M.carrier) (ocaFinSubsetsIn M.carrier X),
      ∃ τLe ∈ subCheckPool (collapsePoset M.carrier)
        (ZFSet.prod (ocaFinSubsetsIn M.carrier X) (ocaFinSubsetsIn M.carrier X)),
      ∃ τOne ∈ dom (check (collapsePoset M.carrier).one (ocaFinSubsetsIn M.carrier X)),
      ∃ τe ∈ subCheckPool (collapsePoset M.carrier) (ZFSet.prod X (aleph1In M.carrier)),
        Forces (collapsePoset M.carrier) ZFFormula.ocaGoodPosetNamedF r'
          (envCons τP (envCons τLe (envCons τOne
            (envCons (check (collapsePoset M.carrier).one (ocaFinSubsetsIn M.carrier X))
              (envCons (check (collapsePoset M.carrier).one B) (envCons τe
                (envCons (check (collapsePoset M.carrier).one (aleph1In M.carrier))
                  (envCons (check (collapsePoset M.carrier).one (finSeqs ZFSet.omega.{u}))
                    (fun _ => ∅))))))))) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let P := collapsePoset M.carrier
  let S := ocaFinSubsetsIn M.carrier X
  have hSM : S ∈ M.carrier := ocaFinSubsetsIn_mem hXM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hX1M : ZFSet.prod X (aleph1In M.carrier) ∈ M.carrier := TransitiveModel.prod_mem hXM h1M
  obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  have hSubM : M.carrier ⊆ MG := subset_genericExtension P hG.one_mem
  have hCH : CHIn MG := collapsePoset_CH M hG
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    sigmaClosed_aleph1In_eq M P collapsePoset_isSigmaClosed hG
  have hNotMG : ¬ OCASigmaK1HomIn MG X B :=
    sigmaClosed_preserves_not_ocaSigmaK1HomIn M P collapsePoset_isSigmaClosed hG hXM hXSub hNot
  have hSEq : ocaFinSubsetsIn MG X = S := ocaFinSubsetsIn_eq_of_extension M P hG hXM
  have hXSubMG : X ⊆ TransitiveModel.funsIn MG ZFSet.omega.{u} ZFSet.omega.{u} := fun x hx =>
    (TransitiveModel.mem_funsIn TransitiveModel.omega_mem TransitiveModel.omega_mem).mpr
      ⟨hSubM (hTrans hXM hx),
       ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem TransitiveModel.omega_mem).mp
         (hXSub hx)).2⟩
  obtain ⟨e', he'MG, he'Inj⟩ := hasInjectionIn_aleph1In_of_chIn hCH (hSubM hXM) hXSubMG
  rw [h1Eq] at he'Inj
  obtain ⟨Q, hQCCC, hQPSubS, hQOpen, hQLe, hQDense⟩ :=
    oca_exists_ccc_poset_of_ch hCH (hSubM hXM) hXSubMG he'MG (h1Eq.symm ▸ he'Inj)
      (hSubM hBM) hBSymm hNotMG
  have hQProp : IsProperIn MG Q := isProperIn_of_hasCCC Q hQCCC
  have hQRaw : IsRawForcingPoset Q.P Q.le Q.one :=
    ⟨Q.one_mem_P, Q.le_subset, Q.le_refl, fun _ _ _ _ _ _ h1 h2 => Q.le_trans h1 h2,
      Q.le_one⟩
  have hQPSub : Q.P ⊆ S := hSEq ▸ hQPSubS
  have hQLeSub : Q.le ⊆ ZFSet.prod S S := fun pr hpr => by
    obtain ⟨q₁, hq₁, q₂, hq₂, rfl⟩ := ZFSet.mem_prod.mp (Q.le_subset hpr)
    exact ZFSet.pair_mem_prod.mpr ⟨hQPSub hq₁, hQPSub hq₂⟩
  have hQOneS : Q.one ∈ S := hQPSub Q.one_mem_P
  obtain ⟨σP, hσPM, hσPN, hσPV⟩ := Q.P_mem
  obtain ⟨σLe, hσLeM, hσLeN, hσLeV⟩ := Q.le_mem
  obtain ⟨σe, hσeM, hσeN, hσeV⟩ := he'MG
  let τOne := check P.one Q.one
  have hτOneM : τOne ∈ M.carrier := check_mem P.one_mem (hTrans hSM hQOneS)
  have hτOneN : IsName P.P τOne := isName_check P.one_mem_P Q.one
  have hτOneDom : τOne ∈ dom (check P.one S) := mem_dom_check_iff.mpr ⟨Q.one, hQOneS, rfl⟩
  -- Conditions in `G` forcing `σP ⊆ Š`, `σLe ⊆ (S × S)ˇ`, `σe ⊆ (X × ω₁)ˇ`.
  obtain ⟨r₁, hr₁G, hr₁F⟩ := exists_mem_forces_subset_check M P hG hσPM hσPN hSM
    (by rw [hσPV]; exact hQPSub)
  obtain ⟨r₂, hr₂G, hr₂F⟩ := exists_mem_forces_subset_check M P hG hσLeM hσLeN
    (TransitiveModel.prod_mem hSM hSM) (by rw [hσLeV]; exact hQLeSub)
  obtain ⟨r₄, hr₄G, hr₄F⟩ := exists_mem_forces_subset_check M P hG hσeM hσeN hX1M
    (by rw [hσeV]; exact he'Inj.1.1)
  let ρGood := envCons σP (envCons σLe (envCons τOne (envCons (check P.one S)
    (envCons (check P.one B) (envCons σe
      (envCons (check P.one (aleph1In M.carrier))
        (envCons (check P.one (finSeqs ZFSet.omega.{u})) (fun _ => ∅))))))))
  have hρGoodM : ∀ i, ρGood i ∈ M.carrier := fun
    | 0 => hσPM | 1 => hσLeM | 2 => hτOneM | 3 => check_mem P.one_mem hSM
    | 4 => check_mem P.one_mem hBM | 5 => hσeM
    | 6 => check_mem P.one_mem h1M | 7 => check_mem P.one_mem hFM
    | _ + 8 => TransitiveModel.empty_mem M.carrier
  have hρGoodN : ∀ i, IsName P.P (ρGood i) := fun
    | 0 => hσPN | 1 => hσLeN | 2 => hτOneN | 3 => isName_check P.one_mem_P S
    | 4 => isName_check P.one_mem_P B | 5 => hσeN
    | 6 => isName_check P.one_mem_P (aleph1In M.carrier)
    | 7 => isName_check P.one_mem_P (finSeqs ZFSet.omega.{u}) | _ + 8 => isName_empty P.P
  have hRealGood : Realize MG ZFFormula.ocaGoodPosetNamedF (fun i => val G (ρGood i)) := by
    have hEnvEq : (fun i => val G (ρGood i)) =
        envCons Q.P (envCons Q.le (envCons Q.one (envCons S (envCons B (envCons e'
          (envCons (aleph1In M.carrier) (envCons (finSeqs ZFSet.omega.{u}) (fun _ => ∅)))))))) := by
      funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
      · exact hσPV
      · exact hσLeV
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact hσeV
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_empty G
    have he'MG : e' ∈ MG := ⟨σe, hσeM, hσeN, hσeV⟩
    rw [hEnvEq, ZFFormula.ocaGoodPosetNamedF, realize_and,
      realize_ocaGoodPosetF Q.P_mem Q.le_mem Q.one_mem (hSubM hBM) he'MG (hSubM h1M),
      realize_ocaInjF (by simpa using hSubM hSM) (by simpa using he'MG)
        (by simpa using hSubM h1M)]
    refine ⟨⟨⟨hQRaw, ?_⟩, hQPSub, hQOpen, hQLe, fun γ hγ => hQDense γ (h1Eq.symm ▸ hγ)⟩, ?_, ?_⟩
    · have hQEq : mkForcingPosetOfRaw Q.P_mem Q.le_mem Q.one_mem hQRaw = Q := by
        cases Q; rfl
      rwa [hQEq]
    · intro q hq x hx
      have hxX : x ∈ X := ((mem_ocaFinSubsetsIn hXM).mp hq).2.1 hx
      obtain ⟨δ, hxδ, _⟩ := he'Inj.1.2 x hxX
      exact ⟨δ, (ZFSet.pair_mem_prod.mp (he'Inj.1.1 hxδ)).2, hxδ⟩
    · intro q hq x hx δ₁ _ δ₂ _ h₁ h₂
      have hxX : x ∈ X := ((mem_ocaFinSubsetsIn hXM).mp hq).2.1 hx
      obtain ⟨δ, _, hUniq⟩ := he'Inj.1.2 x hxX
      exact (hUniq δ₁ h₁).trans (hUniq δ₂ h₂).symm
  obtain ⟨r₃, hr₃G, hr₃F⟩ :=
    (truth_lemma hG ZFFormula.ocaGoodPosetNamedF hρGoodM hρGoodN).mp hRealGood
  -- Combine `r, r₁, r₂, r₃, r₄ ∈ G` into a single `r' ∈ G`.
  obtain ⟨r12, hr12G, hr12_1, hr12_2⟩ := hG.directed hr₁G hr₂G
  obtain ⟨r3r, hr3rG, hr3r_3, hr3r_r⟩ := hG.directed hr₃G hrG
  obtain ⟨r124, hr124G, hr124_12, hr124_4⟩ := hG.directed hr12G hr₄G
  obtain ⟨r', hr'G, hr'124, hr'3r⟩ := hG.directed hr124G hr3rG
  have hr'P : r' ∈ P.P := hG.subset hr'G
  have hr'r : P.Le r' r := hr'3r.trans hr3r_r
  have hr'1 : P.Le r' r₁ := hr'124.trans (hr124_12.trans hr12_1)
  have hr'2 : P.Le r' r₂ := hr'124.trans (hr124_12.trans hr12_2)
  have hr'3 : P.Le r' r₃ := hr'3r.trans hr3r_3
  have hr'4 : P.Le r' r₄ := hr'124.trans hr124_4
  obtain ⟨τP, hτPPool, hτPEq⟩ :=
    exists_subCheckPool_forcesEq_of_forces_subset M P hSM hr'P hσPM hσPN (hr₁F.mono hr'1)
  obtain ⟨τLe, hτLePool, hτLeEq⟩ := exists_subCheckPool_forcesEq_of_forces_subset M P
    (TransitiveModel.prod_mem hSM hSM) hr'P hσLeM hσLeN (hr₂F.mono hr'2)
  obtain ⟨τe, hτePool, hτeEq⟩ :=
    exists_subCheckPool_forcesEq_of_forces_subset M P hX1M hr'P hσeM hσeN (hr₄F.mono hr'4)
  have hτPM : τP ∈ M.carrier := hTrans (subCheckPool_mem P hSM) hτPPool
  have hτPN : IsName P.P τP := isName_of_mem_subCheckPool P hSM hτPPool
  have hτLeM : τLe ∈ M.carrier :=
    hTrans (subCheckPool_mem P (TransitiveModel.prod_mem hSM hSM)) hτLePool
  have hτLeN : IsName P.P τLe :=
    isName_of_mem_subCheckPool P (TransitiveModel.prod_mem hSM hSM) hτLePool
  have hτeM : τe ∈ M.carrier := hTrans (subCheckPool_mem P hX1M) hτePool
  have hτeN : IsName P.P τe := isName_of_mem_subCheckPool P hX1M hτePool
  let ρNice := envCons τP (envCons τLe (envCons τOne (envCons (check P.one S)
    (envCons (check P.one B) (envCons τe
      (envCons (check P.one (aleph1In M.carrier))
        (envCons (check P.one (finSeqs ZFSet.omega.{u})) (fun _ => ∅))))))))
  have hρNiceM : ∀ i, ρNice i ∈ M.carrier := fun
    | 0 => hτPM | 1 => hτLeM | 2 => hτOneM | 3 => check_mem P.one_mem hSM
    | 4 => check_mem P.one_mem hBM | 5 => hτeM
    | 6 => check_mem P.one_mem h1M | 7 => check_mem P.one_mem hFM
    | _ + 8 => TransitiveModel.empty_mem M.carrier
  have hρNiceN : ∀ i, IsName P.P (ρNice i) := fun
    | 0 => hτPN | 1 => hτLeN | 2 => hτOneN | 3 => isName_check P.one_mem_P S
    | 4 => isName_check P.one_mem_P B | 5 => hτeN
    | 6 => isName_check P.one_mem_P (aleph1In M.carrier)
    | 7 => isName_check P.one_mem_P (finSeqs ZFSet.omega.{u}) | _ + 8 => isName_empty P.P
  refine ⟨r', hr'P, hr'r, τP, hτPPool, τLe, hτLePool, τOne, hτOneDom, τe, hτePool, ?_⟩
  rw [forces_iff_forall_generic M P ZFFormula.ocaGoodPosetNamedF hr'P hρNiceM hρNiceN]
  intro G' hG' hr'G'
  have hEqP : val G' τP = val G' σP :=
    (truth_eq hG' hτPM hσPM hτPN hσPN).mpr ⟨r', hr'G', hτPEq⟩
  have hEqLe : val G' τLe = val G' σLe :=
    (truth_eq hG' hτLeM hσLeM hτLeN hσLeN).mpr ⟨r', hr'G', hτLeEq⟩
  have hEqE : val G' τe = val G' σe :=
    (truth_eq hG' hτeM hσeM hτeN hσeN).mpr ⟨r', hr'G', hτeEq⟩
  have hEnv' : (val G' ∘ ρNice) = (val G' ∘ ρGood) := by
    funext i
    rcases i with _ | _ | _ | _ | _ | _ | i
    · exact hEqP
    · exact hEqLe
    · rfl
    · rfl
    · rfl
    · exact hEqE
    · rfl
  rw [hEnv']
  exact (truth_lemma hG' ZFFormula.ocaGoodPosetNamedF hρGoodM hρGoodN).mpr
    ⟨r', hr'G', hr₃F.mono hr'3⟩

/-- Definability of "`t` is a quadruple `(((τP, τLe), τOne), τe)` of names from `D₁, …, D₄`
and `p` forces `φ` at the environment `τP, τLe, τOne, cS, cB, τe, c1, cF`". -/
theorem definable2_exists_quadruple_forces {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) (φ : ZFFormula) {D₁ D₂ D₃ D₄ cS cB c1 cF : ZFSet.{u}}
    (hD₁M : D₁ ∈ M) (hD₂M : D₂ ∈ M) (hD₃M : D₃ ∈ M) (hD₄M : D₄ ∈ M)
    (hcSM : cS ∈ M) (hcBM : cB ∈ M) (hc1M : c1 ∈ M) (hcFM : cF ∈ M) :
    Definable2 M (fun p t =>
      ∃ τP ∈ D₁, ∃ τLe ∈ D₂, ∃ τOne ∈ D₃, ∃ τe ∈ D₄,
        t = ZFSet.pair (ZFSet.pair (ZFSet.pair τP τLe) τOne) τe ∧
        Forces P φ p
          (envCons τP (envCons τLe (envCons τOne (envCons cS (envCons cB (envCons τe
            (envCons c1 (envCons cF (fun _ => ∅)))))))))) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP12M : ZFSet.prod D₁ D₂ ∈ M := TransitiveModel.prod_mem hD₁M hD₂M
  have hP123M : ZFSet.prod (ZFSet.prod D₁ D₂) D₃ ∈ M := TransitiveModel.prod_mem hP12M hD₃M
  let params : ℕ → ZFSet.{u} := fun
    | 0 => P.P | 1 => P.le | 2 => cS | 3 => cB | 4 => c1 | 5 => cF | _ => ∅
  have hFDef : DefinablePred M (fun ρ =>
      Forces P φ (ρ 0)
        (envCons (ρ 1) (envCons (ρ 2) (envCons (ρ 3) (envCons cS (envCons cB (envCons (ρ 4)
          (envCons c1 (envCons cF (fun _ => ∅)))))))))) := by
    refine ⟨(ZFFormula.forcesF φ).reindex
        (fun | 0 => 1 | 1 => 3 | 2 => 0 | 3 => 2 | 4 => 4 | 5 => 6
             | 6 => 5 | 7 => 7 | 8 => 8 | 9 => 9 | 10 => 11 | _ => 13),
      params, fun i => by
        rcases i with _ | _ | _ | _ | _ | _ | i
        · exact P.P_mem
        · exact P.le_mem
        · exact hcSM
        · exact hcBM
        · exact hc1M
        · exact hcFM
        · exact TransitiveModel.empty_mem M,
      fun ρ hρ => ?_⟩
    rw [realize_reindex]
    have hEnv : (interleave ρ params ∘
        fun | 0 => 1 | 1 => 3 | 2 => 0 | 3 => 2 | 4 => 4 | 5 => 6
            | 6 => 5 | 7 => 7 | 8 => 8 | 9 => 9 | 10 => 11 | _ => 13) =
        envCons P.P (envCons P.le (envCons (ρ 0)
          (envCons (ρ 1) (envCons (ρ 2) (envCons (ρ 3) (envCons cS (envCons cB
            (envCons (ρ 4) (envCons c1 (envCons cF (fun _ => ∅))))))))))) := by
      funext n; rcases n with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | n <;>
        simp [interleave, params, envCons]
    rw [hEnv]
    exact (realize_forcesF P φ (fun i => by
      rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
      · exact hρ 1
      · exact hρ 2
      · exact hρ 3
      · exact hcSM
      · exact hcBM
      · exact hρ 4
      · exact hc1M
      · exact hcFM
      · exact TransitiveModel.empty_mem M)).symm
  have hGood' : Definable2 M (fun p t =>
      ∃ τP ∈ D₁, ∃ τLe ∈ D₂, ∃ τOne ∈ D₃, ∃ τe ∈ D₄,
        (∃ w ∈ ZFSet.prod D₁ D₂, w = ZFSet.pair τP τLe ∧
          ∃ v ∈ ZFSet.prod (ZFSet.prod D₁ D₂) D₃, v = ZFSet.pair w τOne ∧
            t = ZFSet.pair v τe) ∧
        Forces P φ p
          (envCons τP (envCons τLe (envCons τOne (envCons cS (envCons cB (envCons τe
            (envCons c1 (envCons cF (fun _ => ∅)))))))))) :=
    (DefinablePred.bex_const hTrans hD₁M
      (DefinablePred.bex_const hTrans hD₂M
        (DefinablePred.bex_const hTrans hD₃M
          (DefinablePred.bex_const hTrans hD₄M
            ((Delta0Pred.bex_const hTrans hP12M
                ((Delta0Pred.isPair hTrans hNe 4 3 0).and
                  (Delta0Pred.bex_const hTrans hP123M
                    ((Delta0Pred.isPair hTrans hNe 1 3 0).and
                      (Delta0Pred.isPair hTrans hNe 0 2 7))))).toDefinable.and
              (hFDef.reindex
              (fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | 4 => 0 | n => n))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hGood'.of_iff fun ρ _ => ?_
  refine exists_congr fun τP => and_congr_right fun h1 =>
    exists_congr fun τLe => and_congr_right fun h2 =>
    exists_congr fun τOne => and_congr_right fun h3 =>
    exists_congr fun τe => and_congr_right fun _ => and_congr_left fun _ => ?_
  exact ⟨fun ⟨_, _, hW, _, _, hV, hT⟩ => hW ▸ hV ▸ hT,
    fun hT => ⟨ZFSet.pair τP τLe, ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, rfl,
      ZFSet.pair (ZFSet.pair τP τLe) τOne,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩, rfl, hT⟩⟩

/-- A maximal antichain `A` of `collapsePoset M` and four functions in `M` assigning to each
`a ∈ A` nice names `(τP, τLe, τOne, τe)` such that `a` forces `ocaGoodPosetNamedF` of them. -/
theorem collapsePoset_oca_named_antichain_choice (M : CTM.{u})
    {X B : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hXSub : X ⊆ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u})
    (hBM : B ∈ M.carrier) (hBSymm : OCABasisSymm B)
    (hNot : ¬ OCASigmaK1HomIn M.carrier X B) :
    ∃ A fP fLe fOne fE : ZFSet.{u},
      A ∈ M.carrier ∧ (collapsePoset M.carrier).IsAntichain A ∧
      (∀ r ∈ (collapsePoset M.carrier).P, ∃ a ∈ A, ∃ w ∈ (collapsePoset M.carrier).P,
        (collapsePoset M.carrier).Le w r ∧ (collapsePoset M.carrier).Le w a) ∧
      fP ∈ M.carrier ∧ fLe ∈ M.carrier ∧ fOne ∈ M.carrier ∧ fE ∈ M.carrier ∧
      ZFSet.IsFunc A
        (subCheckPool (collapsePoset M.carrier) (ocaFinSubsetsIn M.carrier X)) fP ∧
      ZFSet.IsFunc A (subCheckPool (collapsePoset M.carrier)
        (ZFSet.prod (ocaFinSubsetsIn M.carrier X) (ocaFinSubsetsIn M.carrier X))) fLe ∧
      ZFSet.IsFunc A
        (dom (check (collapsePoset M.carrier).one (ocaFinSubsetsIn M.carrier X))) fOne ∧
      ZFSet.IsFunc A (subCheckPool (collapsePoset M.carrier)
        (ZFSet.prod X (aleph1In M.carrier))) fE ∧
      ∀ a ∈ A, Forces (collapsePoset M.carrier) ZFFormula.ocaGoodPosetNamedF a
        (envCons (apply fP a) (envCons (apply fLe a) (envCons (apply fOne a)
          (envCons (check (collapsePoset M.carrier).one (ocaFinSubsetsIn M.carrier X))
            (envCons (check (collapsePoset M.carrier).one B) (envCons (apply fE a)
              (envCons (check (collapsePoset M.carrier).one (aleph1In M.carrier))
                (envCons (check (collapsePoset M.carrier).one (finSeqs ZFSet.omega.{u}))
                  (fun _ => ∅))))))))) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let P := collapsePoset M.carrier
  let S := ocaFinSubsetsIn M.carrier X
  have hSM : S ∈ M.carrier := ocaFinSubsetsIn_mem hXM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hX1M : ZFSet.prod X (aleph1In M.carrier) ∈ M.carrier := TransitiveModel.prod_mem hXM h1M
  let PoolP := subCheckPool P S
  let PoolLe := subCheckPool P (ZFSet.prod S S)
  let PoolOne := dom (check P.one S)
  let PoolE := subCheckPool P (ZFSet.prod X (aleph1In M.carrier))
  have hPoolPM : PoolP ∈ M.carrier := subCheckPool_mem P hSM
  have hPoolLeM : PoolLe ∈ M.carrier := subCheckPool_mem P (TransitiveModel.prod_mem hSM hSM)
  have hPoolOneM : PoolOne ∈ M.carrier := dom_mem (check_mem P.one_mem hSM)
  have hPoolEM : PoolE ∈ M.carrier := subCheckPool_mem P hX1M
  have hP12M : ZFSet.prod PoolP PoolLe ∈ M.carrier := TransitiveModel.prod_mem hPoolPM hPoolLeM
  have hP123M : ZFSet.prod (ZFSet.prod PoolP PoolLe) PoolOne ∈ M.carrier :=
    TransitiveModel.prod_mem hP12M hPoolOneM
  let Pool := ZFSet.prod (ZFSet.prod (ZFSet.prod PoolP PoolLe) PoolOne) PoolE
  have hPoolM : Pool ∈ M.carrier := TransitiveModel.prod_mem hP123M hPoolEM
  let cS := check P.one S
  let cB := check P.one B
  let c1 := check P.one (aleph1In M.carrier)
  let cF := check P.one (finSeqs ZFSet.omega.{u})
  have hcSM : cS ∈ M.carrier := check_mem P.one_mem hSM
  have hcBM : cB ∈ M.carrier := check_mem P.one_mem hBM
  have hc1M : c1 ∈ M.carrier := check_mem P.one_mem h1M
  have hcFM : cF ∈ M.carrier := check_mem P.one_mem hFM
  let Good (p t : ZFSet.{u}) : Prop :=
    ∃ τP ∈ PoolP, ∃ τLe ∈ PoolLe, ∃ τOne ∈ PoolOne, ∃ τe ∈ PoolE,
      t = ZFSet.pair (ZFSet.pair (ZFSet.pair τP τLe) τOne) τe ∧
      Forces P ZFFormula.ocaGoodPosetNamedF p
        (envCons τP (envCons τLe (envCons τOne (envCons cS (envCons cB (envCons τe
          (envCons c1 (envCons cF (fun _ => ∅)))))))))
  have hGoodDef : Definable2 M.carrier Good :=
    definable2_exists_quadruple_forces P ZFFormula.ocaGoodPosetNamedF hPoolPM hPoolLeM hPoolOneM
      hPoolEM hcSM hcBM hc1M hcFM
  -- A maximal antichain `A` of conditions admitting some `t ∈ Pool` with `Good p t`.
  let W := ZFSet.sep (fun p => ∃ t ∈ Pool, Good p t) P.P
  have hWM : W ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hPoolM
      (hGoodDef.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]) P.P_mem
  obtain ⟨A, hAIn, hASubW, hAMaxW⟩ := exists_max_antichain_in_subset P hWM ZFSet.sep_subset
  obtain ⟨hAM, hAAnti⟩ := (mem_antichainsIn P).mp hAIn
  have hADense : ∀ r ∈ P.P, ∃ a ∈ A, ∃ w ∈ P.P, P.Le w r ∧ P.Le w a := fun r hrP => by
    obtain ⟨r', hr'P, hr'r, τP, h1, τLe, h2, τOne, h3, τe, h4, hr'F⟩ :=
      collapsePoset_oca_named_good_dense M hXM hXSub hBM hBSymm hNot hrP
    have hr'W : r' ∈ W := ZFSet.mem_sep.mpr ⟨hr'P,
      ZFSet.pair (ZFSet.pair (ZFSet.pair τP τLe) τOne) τe,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩, h4⟩,
      τP, h1, τLe, h2, τOne, h3, τe, h4, rfl, hr'F⟩
    obtain ⟨a, haA, w, hwP, hwr', hwa⟩ := hAMaxW r' hr'W
    exact ⟨a, haA, w, hwP, hwr'.trans hr'r, hwa⟩
  -- Well-order `Pool` to pick a canonical tuple for each `a ∈ A`.
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hPoolM
  let Pick (a t : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γ, ZFSet.pair ξ t ∈ e ∧ Good a t ∧
      ∀ η ∈ ξ, ∀ t' ∈ Pool, ZFSet.pair η t' ∈ e → ¬ Good a t'
  have hPickDef : Definable2 M.carrier Pick :=
    (DefinablePred.bex_const hTrans hγM
      ((Delta0Pred.pair_mem_const hTrans hNe heM 0 2).toDefinable.and
        ((hGoodDef.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and
          (DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans hPoolM
            ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).toDefinable.imp
              (hGoodDef.reindex (fun | 0 => 3 | 1 => 0 | n => n)).not)))))).of_iff fun _ _ => by
      simp only [Pick, Function.comp_apply, envCons_zero, envCons_succ]
  let fT := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ t ∈ Pool, pr = ZFSet.pair a t ∧ Pick a t)
    (ZFSet.prod A Pool)
  have hfTM : fT ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hAM (DefinablePred.bex_const hTrans hPoolM
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hPickDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hAM hPoolM)
  have hPickUniq : ∀ a ∈ A, ∃! t, t ∈ Pool ∧ Pick a t := fun a haA => by
    obtain ⟨_, t₁, ht₁P, hG₁⟩ := ZFSet.mem_sep.mp (hASubW haA)
    obtain ⟨ξ₁, hξ₁γ, hξ₁t₁⟩ := heSurj t₁ ht₁P
    let T : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ t ∈ Pool, ZFSet.pair ξ t ∈ e ∧ Good a t }
    obtain ⟨ξ₀, hξ₀γ, hξ₀rk, t₀, ht₀P, hξ₀t₀, hG₀⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T
        ⟨ξ₁.rank, ξ₁, hξ₁γ, rfl, t₁, ht₁P, hξ₁t₁, hG₁⟩
    have hMin₀ : ∀ η ∈ ξ₀, ∀ t' ∈ Pool, ZFSet.pair η t' ∈ e → ¬ Good a t' :=
      fun η hη t' ht' hηt' hGt' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T
          ⟨η, hγOrd.isTransitive _ hξ₀γ hη, rfl, t', ht', hηt', hGt'⟩
          (hξ₀rk ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨t₀, ⟨ht₀P, ξ₀, hξ₀γ, hξ₀t₀, hG₀, hMin₀⟩,
      fun t' ⟨ht'P, ξ', hξ'γ, hξ't', hGt', hMin'⟩ => ?_⟩
    have hξEq : ξ' = ξ₀ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξ₀γ) with
        hlt | heq | hgt
      · exact (hMin₀ ξ' hlt t' ht'P hξ't' hGt').elim
      · exact heq
      · exact (hMin' ξ₀ hgt t₀ ht₀P hξ₀t₀ hG₀).elim
    exact (isFunction_of_isFunc heFunc).2 ξ₀ t' t₀ (hξEq ▸ hξ't') hξ₀t₀
  have hfTFunc : ZFSet.IsFunc A Pool fT := by
    refine ⟨ZFSet.sep_subset, fun a haA => ?_⟩
    obtain ⟨t₀, ⟨ht₀P, hP₀⟩, hUniq⟩ := hPickUniq a haA
    refine ⟨t₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, ht₀P⟩, a, haA, t₀, ht₀P, rfl,
      hP₀⟩, fun t' ht' => ?_⟩
    obtain ⟨_, _, _, _, ht'P, hEq, hP'⟩ := ZFSet.mem_sep.mp ht'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact hUniq t' ⟨ht'P, hP'⟩
  -- Split `fT` into its four coordinate functions.
  obtain ⟨f123, fE, hf123M, hfEM, hf123F, hfEF, hSplit1⟩ :=
    exists_isFunc_fst_snd hAM hP123M hPoolEM hfTM hfTFunc
  obtain ⟨f12, fOne, hf12M, hfOneM, hf12F, hfOneF, hSplit2⟩ :=
    exists_isFunc_fst_snd hAM hP12M hPoolOneM hf123M hf123F
  obtain ⟨fP, fLe, hfPM, hfLeM, hfPF, hfLeF, hSplit3⟩ :=
    exists_isFunc_fst_snd hAM hPoolPM hPoolLeM hf12M hf12F
  refine ⟨A, fP, fLe, fOne, fE, hAM, hAAnti, hADense, hfPM, hfLeM, hfOneM, hfEM,
    hfPF, hfLeF, hfOneF, hfEF, fun a haA => ?_⟩
  obtain ⟨t, hat, _⟩ := hfTFunc.2 a haA
  obtain ⟨_, _, _, _, _, hEq, _, _, _, ⟨τP, _, τLe, _, τOne, _, τe, _, rfl, hF⟩, _⟩ :=
    ZFSet.mem_sep.mp hat
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  have h1 := (isFunction_of_isFunc hfTFunc).2 a _ _ (hSplit1 a haA) hat
  obtain ⟨h123, hE⟩ := ZFSet.pair_inj.mp h1
  have h2 := apply_eq_of_mem (isFunction_of_isFunc hf123F) (hSplit2 a haA)
  rw [h123] at h2
  obtain ⟨h12, hOne⟩ := ZFSet.pair_inj.mp h2.symm
  have h3 := apply_eq_of_mem (isFunction_of_isFunc hf12F) (hSplit3 a haA)
  rw [h12] at h3
  obtain ⟨hP, hLe⟩ := ZFSet.pair_inj.mp h3.symm
  rwa [hP, hLe, hOne, hE]

/-- **The forced OCA poset with a named injection.** Over `collapsePoset M` there are a
`ForcedPosetData` `Q` and a name `Ė ∈ M` such that in every generic extension `M[G]`: `Q^G` is a
proper poset of finite `K₀`-homogeneous subsets of `X` ordered by `⊇`; `Ė^G` is defined and
single-valued with values in `ω₁` at every point of `X`; and below every condition there is one
containing a point whose `Ė^G`-value is at least any given `γ < ω₁`. -/
theorem collapsePoset_oca_namedForcedPosetData (M : CTM.{u})
    {X B : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hXSub : X ⊆ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u})
    (hBM : B ∈ M.carrier) (hBSymm : OCABasisSymm B)
    (hNot : ¬ OCASigmaK1HomIn M.carrier X B) :
    ∃ Q : ForcedPosetData M (collapsePoset M.carrier), ∃ E ∈ M.carrier,
      IsName (collapsePoset M.carrier).P E ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (collapsePoset M.carrier) G),
        IsProperIn (M.extend (collapsePoset M.carrier) hG).carrier (Q.eval hG) ∧
        (Q.eval hG).P ⊆ ocaFinSubsetsIn M.carrier X ∧
        (∀ q ∈ (Q.eval hG).P, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
        (∀ q₁ ∈ (Q.eval hG).P, ∀ q₂ ∈ (Q.eval hG).P, (Q.eval hG).Le q₁ q₂ ↔ q₂ ⊆ q₁) ∧
        (∀ γ ∈ aleph1In M.carrier, ∀ p ∈ (Q.eval hG).P,
          ∃ q ∈ (Q.eval hG).P, (Q.eval hG).Le q p ∧
            ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ val G E) ∧
        (∀ q ∈ ocaFinSubsetsIn M.carrier X, ∀ x ∈ q,
          ∃ δ ∈ aleph1In M.carrier, ZFSet.pair x δ ∈ val G E) ∧
        (∀ q ∈ ocaFinSubsetsIn M.carrier X, ∀ x ∈ q, ∀ δ₁ ∈ aleph1In M.carrier,
          ∀ δ₂ ∈ aleph1In M.carrier,
            ZFSet.pair x δ₁ ∈ val G E → ZFSet.pair x δ₂ ∈ val G E → δ₁ = δ₂) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let P := collapsePoset M.carrier
  let S := ocaFinSubsetsIn M.carrier X
  have hSM : S ∈ M.carrier := ocaFinSubsetsIn_mem hXM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hX1M : ZFSet.prod X (aleph1In M.carrier) ∈ M.carrier := TransitiveModel.prod_mem hXM h1M
  have hPoolPM : subCheckPool P S ∈ M.carrier := subCheckPool_mem P hSM
  have hPoolLeM : subCheckPool P (ZFSet.prod S S) ∈ M.carrier :=
    subCheckPool_mem P (TransitiveModel.prod_mem hSM hSM)
  have hPoolOneM : dom (check P.one S) ∈ M.carrier := dom_mem (check_mem P.one_mem hSM)
  have hPoolEM : subCheckPool P (ZFSet.prod X (aleph1In M.carrier)) ∈ M.carrier :=
    subCheckPool_mem P hX1M
  obtain ⟨A, fP, fLe, fOne, fE, hAM, hAAnti, hADense, hfPM, hfLeM, hfOneM, hfEM,
    hfPF, hfLeF, hfOneF, hfEF, hForceA⟩ :=
    collapsePoset_oca_named_antichain_choice M hXM hXSub hBM hBSymm hNot
  have hRanPNames : ∀ τ ∈ ran fP, IsName P.P τ := fun τ hτ => by
    obtain ⟨a, haτ⟩ := mem_ran.mp hτ
    exact isName_of_mem_subCheckPool P hSM (ZFSet.pair_mem_prod.mp (hfPF.1 haτ)).2
  have hRanLeNames : ∀ τ ∈ ran fLe, IsName P.P τ := fun τ hτ => by
    obtain ⟨a, haτ⟩ := mem_ran.mp hτ
    exact isName_of_mem_subCheckPool P (TransitiveModel.prod_mem hSM hSM)
      (ZFSet.pair_mem_prod.mp (hfLeF.1 haτ)).2
  have hRanOneNames : ∀ τ ∈ ran fOne, IsName P.P τ := fun τ hτ => by
    obtain ⟨a, haτ⟩ := mem_ran.mp hτ
    obtain ⟨q, _, rfl⟩ := mem_dom_check_iff.mp (ZFSet.pair_mem_prod.mp (hfOneF.1 haτ)).2
    exact isName_check P.one_mem_P q
  have hRanENames : ∀ τ ∈ ran fE, IsName P.P τ := fun τ hτ => by
    obtain ⟨a, haτ⟩ := mem_ran.mp hτ
    exact isName_of_mem_subCheckPool P hX1M (ZFSet.pair_mem_prod.mp (hfEF.1 haτ)).2
  let QP := mixOverAntichain P A fP
  let QLe := mixOverAntichain P A fLe
  let QOne := mixOverAntichain P A fOne
  let QE := mixOverAntichain P A fE
  have hQPM : QP ∈ M.carrier := mixOverAntichain_mem P hAM hfPM
  have hQLeM : QLe ∈ M.carrier := mixOverAntichain_mem P hAM hfLeM
  have hQOneM : QOne ∈ M.carrier := mixOverAntichain_mem P hAM hfOneM
  have hQEM : QE ∈ M.carrier := mixOverAntichain_mem P hAM hfEM
  have hQPN : IsName P.P QP := isName_mixOverAntichain P hRanPNames
  have hQLeN : IsName P.P QLe := isName_mixOverAntichain P hRanLeNames
  have hQOneN : IsName P.P QOne := isName_mixOverAntichain P hRanOneNames
  have hQEN : IsName P.P QE := isName_mixOverAntichain P hRanENames
  -- In every generic extension, `G` meets `A`, and the mixed names satisfy the formula.
  have hEvalGood : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      let MG := (M.extend P hG).carrier
      haveI : TransitiveModel MG := (M.extend P hG).model
      ((∃ hRaw : IsRawForcingPoset (val G QP) (val G QLe) (val G QOne),
        IsProperIn MG (mkForcingPosetOfRaw ⟨QP, hQPM, hQPN, rfl⟩ ⟨QLe, hQLeM, hQLeN, rfl⟩
          ⟨QOne, hQOneM, hQOneN, rfl⟩ hRaw)) ∧
      val G QP ⊆ S ∧
      (∀ q ∈ val G QP, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
      (∀ q₁ ∈ val G QP, ∀ q₂ ∈ val G QP, ZFSet.pair q₁ q₂ ∈ val G QLe ↔ q₂ ⊆ q₁) ∧
      (∀ γ ∈ aleph1In M.carrier, ∀ p ∈ val G QP,
        ∃ q ∈ val G QP, ZFSet.pair q p ∈ val G QLe ∧
          ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ val G QE)) ∧
      (∀ q ∈ S, ∀ x ∈ q, ∃ δ ∈ aleph1In M.carrier, ZFSet.pair x δ ∈ val G QE) ∧
      (∀ q ∈ S, ∀ x ∈ q, ∀ δ₁ ∈ aleph1In M.carrier, ∀ δ₂ ∈ aleph1In M.carrier,
        ZFSet.pair x δ₁ ∈ val G QE → ZFSet.pair x δ₂ ∈ val G QE → δ₁ = δ₂) := by
    intro G hG
    let MG := (M.extend P hG).carrier
    have : TransitiveModel MG := (M.extend P hG).model
    have hSubM := subset_genericExtension P hG.one_mem
    let DA := ZFSet.sep (fun p => ∃ a ∈ A, P.Le p a) P.P
    have hDAM : DA ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans hAM (P.delta0_le 1 0)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) P.P_mem
    have hDADense : P.IsDense DA := fun p hp => by
      obtain ⟨a, haA, w, hwP, hwp, hwa⟩ := hADense p hp
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, a, haA, hwa⟩, hwp⟩
    obtain ⟨p, hpG, hpDA⟩ := hG.meets_dense DA hDAM hDADense
    obtain ⟨_, a, haA, hpa⟩ := ZFSet.mem_sep.mp hpDA
    have haG : a ∈ G := hG.upward hpG (hAAnti.1 haA) hpa
    have hVP : val G QP = val G (apply fP a) := val_mixOverAntichain P hG hAAnti
      (isFunction_of_isFunc hfPF) haA ((dom_eq_of_isFunc hfPF).symm ▸ haA) haG
    have hVLe : val G QLe = val G (apply fLe a) := val_mixOverAntichain P hG hAAnti
      (isFunction_of_isFunc hfLeF) haA ((dom_eq_of_isFunc hfLeF).symm ▸ haA) haG
    have hVOne : val G QOne = val G (apply fOne a) := val_mixOverAntichain P hG hAAnti
      (isFunction_of_isFunc hfOneF) haA ((dom_eq_of_isFunc hfOneF).symm ▸ haA) haG
    have hVE : val G QE = val G (apply fE a) := val_mixOverAntichain P hG hAAnti
      (isFunction_of_isFunc hfEF) haA ((dom_eq_of_isFunc hfEF).symm ▸ haA) haG
    let ρA := envCons (apply fP a) (envCons (apply fLe a) (envCons (apply fOne a)
      (envCons (check P.one S) (envCons (check P.one B) (envCons (apply fE a)
        (envCons (check P.one (aleph1In M.carrier))
          (envCons (check P.one (finSeqs ZFSet.omega.{u})) (fun _ => ∅))))))))
    have hρAM : ∀ i, ρA i ∈ M.carrier := fun
      | 0 => hTrans hPoolPM (apply_mem_codomain hfPF haA)
      | 1 => hTrans hPoolLeM (apply_mem_codomain hfLeF haA)
      | 2 => hTrans hPoolOneM (apply_mem_codomain hfOneF haA)
      | 3 => check_mem P.one_mem hSM | 4 => check_mem P.one_mem hBM
      | 5 => hTrans hPoolEM (apply_mem_codomain hfEF haA)
      | 6 => check_mem P.one_mem h1M | 7 => check_mem P.one_mem hFM
      | _ + 8 => TransitiveModel.empty_mem M.carrier
    have hρAN : ∀ i, IsName P.P (ρA i) := fun
      | 0 => isName_of_mem_subCheckPool P hSM (apply_mem_codomain hfPF haA)
      | 1 => isName_of_mem_subCheckPool P (TransitiveModel.prod_mem hSM hSM)
          (apply_mem_codomain hfLeF haA)
      | 2 => by
          dsimp only [ρA, envCons]
          obtain ⟨q, _, hEq⟩ := mem_dom_check_iff.mp (apply_mem_codomain hfOneF haA)
          exact hEq ▸ isName_check P.one_mem_P q
      | 3 => isName_check P.one_mem_P S | 4 => isName_check P.one_mem_P B
      | 5 => isName_of_mem_subCheckPool P hX1M (apply_mem_codomain hfEF haA)
      | 6 => isName_check P.one_mem_P (aleph1In M.carrier)
      | 7 => isName_check P.one_mem_P (finSeqs ZFSet.omega.{u}) | _ + 8 => isName_empty P.P
    have hReal : Realize MG ZFFormula.ocaGoodPosetNamedF (val G ∘ ρA) :=
      (truth_lemma hG ZFFormula.ocaGoodPosetNamedF hρAM hρAN).mpr ⟨a, haG, hForceA a haA⟩
    have hEnvEq : (val G ∘ ρA) =
        envCons (val G QP) (envCons (val G QLe) (envCons (val G QOne)
          (envCons S (envCons B (envCons (val G QE) (envCons (aleph1In M.carrier)
            (envCons (finSeqs ZFSet.omega.{u}) (fun _ => ∅)))))))) := by
      funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
      · exact hVP.symm
      · exact hVLe.symm
      · exact hVOne.symm
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact hVE.symm
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_empty G
    have hVPM : val G QP ∈ MG := ⟨QP, hQPM, hQPN, rfl⟩
    have hVLeM : val G QLe ∈ MG := ⟨QLe, hQLeM, hQLeN, rfl⟩
    have hVOneM : val G QOne ∈ MG := ⟨QOne, hQOneM, hQOneN, rfl⟩
    have hVEM : val G QE ∈ MG := ⟨QE, hQEM, hQEN, rfl⟩
    rw [hEnvEq, ZFFormula.ocaGoodPosetNamedF, realize_and,
      realize_ocaGoodPosetF hVPM hVLeM hVOneM (hSubM hBM) hVEM (hSubM h1M),
      realize_ocaInjF (M := MG) (show S ∈ MG from hSubM hSM) hVEM
        (show aleph1In M.carrier ∈ MG from hSubM h1M)] at hReal
    exact ⟨hReal.1, hReal.2.1, hReal.2.2⟩
  let QData : ForcedPosetData M P := {
    B := insert QOne (niceNamePool M.carrier P.P QP)
    qP := QP
    qLe := QLe
    qOne := QOne
    B_mem := TransitiveModel.insert_mem hQOneM (niceNamePool_mem P.P_mem hQPM)
    Q_P_mem := hQPM
    Q_le_mem := hQLeM
    Q_one_mem := hQOneM
    B_names := fun τ hτ => (ZFSet.mem_insert_iff.mp hτ).elim (fun h => h ▸ hQOneN)
      (fun h => ((mem_niceNamePool P.P_mem hQPM).mp h).2.2)
    Q_P_name := hQPN
    Q_le_name := hQLeN
    Q_one_name := hQOneN
    Q_one_mem_B := ZFSet.mem_insert_iff.mpr (Or.inl rfl)
    evalPoset := fun {G} hG => by
      let MG := (M.extend P hG).carrier
      have : TransitiveModel MG := (M.extend P hG).model
      have hVPM : val G QP ∈ MG := ⟨QP, hQPM, hQPN, rfl⟩
      have hVLeM : val G QLe ∈ MG := ⟨QLe, hQLeM, hQLeN, rfl⟩
      have hVOneM : val G QOne ∈ MG := ⟨QOne, hQOneM, hQOneN, rfl⟩
      obtain ⟨⟨⟨hRaw, _⟩, _⟩, _⟩ := hEvalGood G hG
      exact ⟨mkForcingPosetOfRaw hVPM hVLeM hVOneM hRaw, rfl, rfl, rfl⟩
    B_full := fun r hrP σ hσM hσN hrMem => by
      obtain ⟨τ, hτPool, hEq⟩ := niceNamePool_full M P hQPM hQPN r hrP σ hσM hσN hrMem
      exact ⟨τ, ZFSet.mem_insert_iff.mpr (Or.inr hτPool), hEq⟩
  }
  refine ⟨QData, QE, hQEM, hQEN, fun G hG => ?_⟩
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  have hVPM : val G QP ∈ MG := ⟨QP, hQPM, hQPN, rfl⟩
  have hVLeM : val G QLe ∈ MG := ⟨QLe, hQLeM, hQLeN, rfl⟩
  have hVOneM : val G QOne ∈ MG := ⟨QOne, hQOneM, hQOneN, rfl⟩
  obtain ⟨⟨⟨hRaw, hProp⟩, hSubS, hOpen, hLe, hDense⟩, hTot, hFun⟩ := hEvalGood G hG
  have hQEq : QData.eval hG = mkForcingPosetOfRaw hVPM hVLeM hVOneM hRaw := by
    have h1 := QData.eval_P hG
    have h2 := QData.eval_le hG
    have h3 := QData.eval_one hG
    cases hQ : QData.eval hG
    simp only [hQ] at h1 h2 h3
    congr
  rw [hQEq]
  exact ⟨hProp, hSubS, hOpen, hLe, hDense, hTot, hFun⟩

end PFAImpliesOCA

end TopologyByExample.Forcing
