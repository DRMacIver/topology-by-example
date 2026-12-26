/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Class
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Miller.Uniform
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a

/-!
# Bookkeeping for a class of relations given by a formula

If `ω₁` has at most `ℵ₂` subsets, then there is a bookkeeping function whose stages use only
relations of the class `Nice`, and which returns cofinally often to every name that is forced to
belong to the class at all late stages (`Book.exists_nice_of_pow`). This holds under the generalised
continuum hypothesis (`Book.exists_nice`). The continuum hypothesis may fail.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- All but the first `k` variables of a definable predicate may be replaced by constants. -/
private theorem DefinablePred.spec_tail {M : Set ZFSet.{u}} {Q : (ℕ → ZFSet.{u}) → Prop}
    (hQ : DefinablePred M Q) (k : ℕ) {ν : ℕ → ZFSet.{u}} (hν : ∀ i, ν i ∈ M) :
    DefinablePred M (fun ρ ↦ Q (fun i ↦ if i < k then ρ i else ν (i - k))) := by
  obtain ⟨ψ, σ, hσ, hψ⟩ := hQ
  let f (n : ℕ) : ℕ := if n % 2 = 1 then 2 * (2 * (n / 2) + 1) + 1 else
    if n / 2 < k then n else 2 * (2 * (n / 2 - k)) + 1
  refine ⟨ψ.reindex f, interleave ν σ, interleave_mem hν hσ, fun η hη ↦ ?_⟩
  rw [realize_reindex]
  have he : interleave η (interleave ν σ) ∘ f =
      interleave (fun i ↦ if i < k then η i else ν (i - k)) σ := by
    funext n
    rcases Nat.even_or_odd' n with ⟨i, rfl | rfl⟩
    · by_cases hi : i < k
      · have h : f (2 * i) = 2 * i := by simp only [f]; split_ifs <;> omega
        rw [Function.comp_apply, h, interleave_even, interleave_even, ite_eq_left hi]
      · have h : f (2 * i) = 2 * (2 * (i - k)) + 1 := by simp only [f]; split_ifs <;> omega
        rw [Function.comp_apply, h, interleave_odd, interleave_even, interleave_even,
          ite_eq_right hi]
    · have h : f (2 * i + 1) = 2 * (2 * i + 1) + 1 := by
        simp only [f]; split_ifs <;> omega
      rw [Function.comp_apply, h, interleave_odd, interleave_odd, interleave_odd]
  rw [he, ← hψ _ fun i ↦ ?_]
  split_ifs
  exacts [hη i, hν _]

variable {d : EscapeData.{u}} {Fn I : ZFSet.{u}} {s : Prop}

/-- The parameters of the stage test. -/
private noncomputable def testParams (M : Set ZFSet.{u}) [TransitiveModel M] (d : EscapeData.{u})
    (Fn I : ZFSet.{u}) : List ZFSet.{u} :=
  ZFSet.prod (aleph1In M) (aleph1In M) :: niceParams d Fn I

/-- One formula says that the relation given by a name belongs to the class. -/
private theorem exists_test_formula (s : Prop) :
    ∃ T : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula T ∧
      ∀ (M : Set ZFSet.{u}) [TransitiveModel M] (d : EscapeData.{u}) (Fn I : ZFSet.{u})
        (N : Set ZFSet.{u}) [TransitiveModel N] (F g : ZFSet.{u}), F ∈ fsNicePreorders M →
        M ⊆ N → g ∈ N →
        (T N (envCons F (envCons g (envOfList (testParams M d Fn I)))) ↔
          Nice d Fn I s N (fsEvalRel M F g)) := by
  obtain ⟨T, hT, h⟩ := exists_niceBy_formula.{u} s 2 1 0 6
  have hE : PureFormula (fun (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) ↦
      (∀ a ∈ ρ 2, a ∈ ρ 5 ∧ ∃ S ∈ T, ZFSet.pair a S ∈ ρ 3 ∧ ∃ t ∈ S, t ∈ ρ 4) ∧
      ∀ a ∈ ρ 5, (∃ S ∈ T, ZFSet.pair a S ∈ ρ 3 ∧ ∃ t ∈ S, t ∈ ρ 4) → a ∈ ρ 2) := by
    have h1 : PureFormula (fun (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) ↦
        ∃ S ∈ T, ZFSet.pair (ρ 0) S ∈ ρ 4 ∧ ∃ t ∈ S, t ∈ ρ 5) :=
      PureFormula.ex ((PureDelta0.pair_mem 1 0 5).and
        (PureDelta0.bex 0 (PureDelta0.mem 0 7))).toPureFormula
    exact (PureFormula.ball 2 ((PureDelta0.mem 0 6).toPureFormula.and h1)).and
      (PureFormula.ball 5 (h1.imp (PureDelta0.mem 0 3).toPureFormula))
  refine ⟨_, PureFormula.ex (PureFormula.ex (PureFormula.ex (hE.and hT))),
    fun M _ d Fn I N _ F g hF hMN hg ↦ ?_⟩
  have hW := aleph1In_mem (M := M)
  have hFM := trans (fsNicePreorders_mem (M := M)) hF
  have hFf := ((mem_funsIn (prod_mem hW hW) (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp
    hF).2
  have hff := isFunction_of_isFunc hFf
  have hmem (a : ZFSet.{u}) (ha : a ∈ ZFSet.prod (aleph1In M) (aleph1In M)) :
      (∃ S ∈ N, ZFSet.pair a S ∈ F ∧ ∃ t ∈ S, t ∈ g) ↔ a ∈ fsEvalRel M F g := by
    have hp := pair_apply_mem hff (dom_eq_of_isFunc hFf ▸ ha)
    simp only [fsEvalRel, ZFSet.mem_sep]
    constructor
    · rintro ⟨S, -, hS, t, ht, htg⟩
      exact ⟨ha, t, hff.2 _ _ _ hS hp ▸ ht, htg⟩
    · exact fun ⟨_, t, ht, htg⟩ ↦ ⟨_, hMN (trans (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))
        (apply_mem_codomain hFf ha)), hp, t, ht, htg⟩
  constructor
  · rintro ⟨R, hR, c, hc, e, he, ⟨h1, h2⟩, h3⟩
    replace h3 := (h d Fn I N _ fun i ↦ rfl).mp h3
    have hRe : R = fsEvalRel M F g := by
      ext a
      constructor
      · intro ha
        obtain ⟨haW, haF⟩ := h1 a ha
        exact (hmem a haW).mp haF
      · intro ha
        have haW := (ZFSet.mem_sep.mp ha).1
        exact h2 a haW ((hmem a haW).mpr ha)
    exact ⟨c, hc, e, he, hRe ▸ h3⟩
  · rintro ⟨c, hc, e, he, h3⟩
    refine ⟨_, fsEvalRel_mem_ext hMN hF hg, c, hc, e, he, ⟨fun a ha ↦ ?_, fun a ha h ↦ ?_⟩,
      (h d Fn I N _ fun i ↦ rfl).mpr h3⟩
    · have ha : a ∈ fsEvalRel M F g := ha
      have haW := (ZFSet.mem_sep.mp ha).1
      exact ⟨haW, (hmem a haW).mpr ha⟩
    · exact (hmem a ha).mp h

/-- The names used in the stage test. -/
private noncomputable def testNames (M : Set ZFSet.{u}) [TransitiveModel M] (d : EscapeData.{u})
    (Fn I F P : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  envCons (check ∅ F) (envCons (gDot P ∅) (envOfList ((testParams M d Fn I).map (check ∅))))

private theorem testNames_spec {M : Set ZFSet.{u}} [TransitiveModel M] (hl : ∀ x ∈ testParams M d
    Fn I, x ∈ M) {F : ZFSet.{u}} (hF : F ∈ M) (P : ForcingPoset M) (h1 : P.one = ∅) (i : ℕ) :
    testNames M d Fn I F P.P i ∈ M ∧ IsName P.P (testNames M d Fn I F P.P i) := by
  have h0 : ∅ ∈ M := empty_mem M
  have h0P : ∅ ∈ P.P := h1 ▸ P.one_mem_P
  rcases i with _ | _ | i
  · exact ⟨check_mem h0 hF, isName_check h0P F⟩
  · change gDot P.P ∅ ∈ M ∧ IsName P.P (gDot P.P ∅)
    exact h1 ▸ ⟨gDot_mem P, isName_gDot P.one_mem_P⟩
  · change envOfList _ i ∈ M ∧ IsName P.P (envOfList _ i)
    have hl' : ∀ x ∈ (testParams M d Fn I).map (check ∅), x ∈ M ∧ IsName P.P x := by
      intro x hx
      obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
      exact ⟨check_mem h0 (hl y hy), isName_check h0P y⟩
    generalize (testParams M d Fn I).map (check ∅) = l at hl'
    induction l generalizing i with
    | nil => exact ⟨h0, isName_empty P.P⟩
    | cons x l ih =>
      rw [envOfList_cons]
      cases i with
      | zero => exact hl' x (.head _)
      | succ i => exact ih i fun y hy ↦ hl' y (.tail _ hy)

private theorem val_testNames {M : CTM.{u}} {F : ZFSet.{u}} (P : ForcingPoset M.carrier)
    (h1 : P.one = ∅) {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
    val K ∘ testNames M.carrier d Fn I F P.P =
      envCons F (envCons (genericSet P K) (envOfList (testParams M.carrier d Fn I))) := by
  have h0 : ∅ ∈ K := h1 ▸ hK.one_mem
  funext i
  rcases i with _ | _ | i
  · exact val_check h0 F
  · change val K (gDot P.P ∅) = genericSet P K
    exact h1 ▸ val_gDot hK.toIsFilter
  · change val K (envOfList _ i) = envOfList _ i
    generalize testParams M.carrier d Fn I = l
    induction l generalizing i with
    | nil => exact val_empty K
    | cons x l ih =>
      rw [List.map_cons, envOfList_cons, envOfList_cons]
      cases i with
      | zero => exact val_check h0 x
      | succ i => exact ih i

/-- The stage test is definable. -/
private theorem definable3_test {M : Set ZFSet.{u}} [TransitiveModel M]
    (hl : ∀ x ∈ testParams M d Fn I, x ∈ M) (φ : ZFFormula) :
    Definable3 M (fun α leα F ↦ α ∈ aleph2In M ∧
      UniformForces M (fsDomain M α) leα φ ∅ (testNames M d Fn I F (fsDomain M α))) := by
  have h0 : ∅ ∈ M := empty_mem M
  have h2 := aleph2In_mem (M := M)
  have hP₂ := fsDomain_mem h2
  let ν : ℕ → ZFSet.{u} := envCons ∅ (envOfList ((testParams M d Fn I).map (check ∅)))
  have hν : ∀ i, ν i ∈ M := fun
    | 0 => h0
    | i + 1 => by
      change envOfList _ i ∈ M
      have hl' : ∀ x ∈ (testParams M d Fn I).map (check ∅), x ∈ M := by
        intro x hx
        obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
        exact check_mem h0 (hl y hy)
      generalize (testParams M d Fn I).map (check ∅) = l at hl'
      induction l generalizing i with
      | nil => exact h0
      | cons x l ih =>
        rw [envOfList_cons]
        cases i with
        | zero => exact hl' x (.head _)
        | succ i => exact ih i fun y hy ↦ hl' y (.tail _ hy)
  have hU : DefinablePred M (fun ρ ↦ UniformForces M (ρ 0) (ρ 1) φ ∅
      (envCons (ρ 2) (envCons (ρ 3) (envOfList ((testParams M d Fn I).map (check ∅)))))) := by
    refine ((DefinablePred.uniformForces φ 0 1 4
      (fun | 0 => 2 | 1 => 3 | i + 2 => i + 5)).spec_tail 4 hν).of_iff fun ρ _ ↦ Iff.of_eq ?_
    congr 1
    funext i
    rcases i with _ | _ | i <;> rfl
  -- The set of conditions of a stage and the name of its generic filter.
  have hPd : DefinablePred M (fun ρ ↦ (∀ x ∈ ρ 0, x ∈ fsDomain M (aleph2In M) ∧
      ∀ y ∈ dom x, y ∈ ρ 1) ∧ ∀ x ∈ fsDomain M (aleph2In M), (∀ y ∈ dom x, y ∈ ρ 1) →
        x ∈ ρ 0) :=
    (((PureDelta0.ball 0 ((PureDelta0.mem 0 3).and
      (PureDelta0.ball_dom 0 (PureDelta0.mem 0 3)))).and (PureDelta0.ball 2
        ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 3)).imp (PureDelta0.mem 0 1)))).toDefinable2
          (M := M) [fsDomain M (aleph2In M)] (by simp [hP₂])).of_iff fun _ _ ↦ Iff.rfl
  have hck := definable2_check (M := M) h0
  have hgd : DefinablePred M (fun ρ ↦ (∀ t ∈ ρ 0, ∃ p ∈ ρ 1, ∃ c ∈ M, c = check ∅ p ∧
      t = ZFSet.pair c p) ∧ ∀ p ∈ ρ 1, ∃ t ∈ ρ 0, ∃ c ∈ M, c = check ∅ p ∧
        t = ZFSet.pair c p) :=
    (DefinablePred.ball trans 0 (DefinablePred.bex trans 2 (DefinablePred.ex
      ((hck.reindex (fun | 0 => 1 | _ => 0)).and
        (PureDelta0.isPair 0 1 2).toDefinablePred)))).and
      (DefinablePred.ball trans 1 (DefinablePred.bex trans 1 (DefinablePred.ex
        ((hck.reindex (fun | 0 => 2 | _ => 0)).and
          (PureDelta0.isPair 0 2 1).toDefinablePred))))
  -- Variables: name of the filter, set of conditions, name of `F`, then `α`, the order and `F`.
  refine ((DefinablePred.mem_const h2 0).and (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
    ((hPd.reindex (fun | 0 => 1 | _ => 3)).and ((hgd.reindex (fun | 0 => 0 | _ => 1)).and
      ((hck.reindex (fun | 0 => 5 | _ => 2)).and
        (hU.reindex (fun | 0 => 1 | 1 => 4 | 2 => 2 | _ => 0)))))))) ).of_iff fun ρ hρ ↦ ?_
  refine and_congr_right fun hα ↦ ?_
  have hαM := trans h2 hα
  have hdm (x : ZFSet.{u}) : x ∈ fsDomain M (ρ 0) ↔ x ∈ fsDomain M (aleph2In M) ∧ dom x ⊆ ρ 0 :=
    mem_fsDomain_iff_dom_subset hαM h2 (isOrdinal_aleph2In.isTransitive _ hα)
  constructor
  · rintro ⟨Fc, -, P, -, g, -, ⟨hP1, hP2⟩, ⟨hg1, hg2⟩, hF, h⟩
    have hP : P = fsDomain M (ρ 0) := by
      ext x
      exact ⟨fun hx ↦ (hdm x).mpr ⟨(hP1 x hx).1, fun y hy ↦ (hP1 x hx).2 y hy⟩, fun hx ↦
        hP2 x ((hdm x).mp hx).1 fun y hy ↦ ((hdm x).mp hx).2 hy⟩
    have hgd : g = gDot P ∅ := by
      ext t
      rw [mem_gDot]
      constructor
      · intro ht
        obtain ⟨p, hp, _, -, rfl, he⟩ := hg1 t ht
        exact ⟨p, hp, he⟩
      · rintro ⟨p, hp, rfl⟩
        obtain ⟨t, ht, _, -, rfl, rfl⟩ := hg2 p hp
        exact ht
    change Fc = check ∅ (ρ 2) at hF
    change UniformForces M P (ρ 1) φ ∅ (envCons Fc (envCons g
      (envOfList ((testParams M d Fn I).map (check ∅))))) at h
    rw [hF, hgd, hP] at h
    exact h
  · intro h
    have hPM := fsDomain_mem hαM
    have hgm : ∀ p ∈ fsDomain M (ρ 0), check ∅ p ∈ M := fun p hp ↦ check_mem h0 (trans hPM hp)
    refine ⟨check ∅ (ρ 2), check_mem h0 (hρ 2), fsDomain M (ρ 0), hPM, gDot (fsDomain M (ρ 0)) ∅,
      ?_, ⟨fun x hx ↦ ⟨((hdm x).mp hx).1, fun y hy ↦ ((hdm x).mp hx).2 hy⟩, fun x hx h ↦
        (hdm x).mpr ⟨hx, fun y hy ↦ h y hy⟩⟩, ⟨fun t ht ↦ ?_, fun p hp ↦ ?_⟩, rfl, h⟩
    · let Q : ForcingPoset M :=
        { P := fsDomain M (ρ 0)
          le := ZFSet.prod (fsDomain M (ρ 0)) (fsDomain M (ρ 0))
          one := ∅
          P_mem := hPM
          le_mem := prod_mem hPM hPM
          one_mem := h0
          one_mem_P := empty_mem_fsDomain hαM
          le_subset := fun _ h ↦ h
          le_refl := fun p hp ↦ ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩
          le_trans := fun p q r h h' ↦ ZFSet.pair_mem_prod.mpr
            ⟨(ZFSet.pair_mem_prod.mp h).1, (ZFSet.pair_mem_prod.mp h').2⟩
          le_one := fun p hp ↦ ZFSet.pair_mem_prod.mpr ⟨hp, empty_mem_fsDomain hαM⟩ }
      exact gDot_mem Q
    · obtain ⟨p, hp, rfl⟩ := mem_gDot.mp ht
      exact ⟨p, hp, _, hgm p hp, rfl, rfl⟩
    · exact ⟨_, mem_gDot.mpr ⟨p, hp, rfl⟩, _, hgm p hp, rfl, rfl⟩

namespace Book

/-- The stage test for a bookkeeping function which has already been built. -/
private theorem test_iff {M : CTM.{u}} (B : Book M)
    (hl : ∀ x ∈ testParams M.carrier d Fn I, x ∈ M.carrier) {φ : ZFFormula}
    {T : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hφ : ∀ N, IsTransitiveClass N → ∀ ρ, (∀ i, ρ i ∈ N) → (Realize N φ ρ ↔ T N ρ))
    (hT : ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (F g : ZFSet.{u}),
      F ∈ fsNicePreorders M.carrier → M.carrier ⊆ N → g ∈ N →
        (T N (envCons F (envCons g (envOfList (testParams M.carrier d Fn I)))) ↔
          Nice d Fn I s N (fsEvalRel M.carrier F g))) {α F : ZFSet.{u}} (hα : B.Index α)
    (hF : F ∈ fsNicePreorders M.carrier) :
    UniformForces M.carrier (fsDomain M.carrier α) (fsIterLe M.carrier B.f α) φ ∅
        (testNames M.carrier d Fn I F (fsDomain M.carrier α)) ↔
      ∀ K, ∀ hK : IsGeneric (B.poset hα) K,
        Nice d Fn I s (M.extend _ hK).carrier
          (fsEvalRel M.carrier F (genericSet (B.poset hα) K)) := by
  have hFM := M.model.trans fsNicePreorders_mem hF
  have hn := testNames_spec hl hFM (B.poset hα) rfl
  refine (uniformForces_iff_forces (B.poset hα) φ (empty_mem _) fun i ↦ (hn i).1).trans ?_
  refine (forces_iff_forall_generic M (B.poset hα) φ (B.poset hα).one_mem_P (fun i ↦ (hn i).1)
    fun i ↦ (hn i).2).trans ?_
  refine forall_congr' fun K ↦ ⟨fun h hK ↦ ?_, fun h hK _ ↦ ?_⟩
  · have h := (hφ _ (M.extend _ hK).model.trans _ fun i ↦ ⟨_, (hn i).1, (hn i).2, rfl⟩).mp
      (h hK hK.one_mem)
    change T (M.extend _ hK).carrier (val K ∘ testNames M.carrier d Fn I F (B.poset hα).P) at h
    rw [val_testNames (B.poset hα) rfl hK] at h
    exact (hT (M.extend _ hK).carrier F _ hF (subset_genericExtension _ hK.one_mem)
      (genericSet_mem_genericExtension _ hK.toIsFilter)).mp h
  · refine (hφ _ (M.extend _ hK).model.trans _ fun i ↦ ⟨_, (hn i).1, (hn i).2, rfl⟩).mpr ?_
    change T (M.extend _ hK).carrier (val K ∘ testNames M.carrier d Fn I F (B.poset hα).P)
    rw [val_testNames (B.poset hα) rfl hK]
    exact (hT (M.extend _ hK).carrier F _ hF (subset_genericExtension _ hK.one_mem)
      (genericSet_mem_genericExtension _ hK.toIsFilter)).mpr (h hK)

/-- The bookkeeping function takes cofinally often each name which is forced to belong to the class
at all late stages. -/
@[expose] def Returns {M : CTM.{u}} (B : Book M) (d : EscapeData.{u}) (Fn I : ZFSet.{u})
    (s : Prop) : Prop :=
  ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier,
    (∀ α, ∀ hα : α ∈ aleph2In M.carrier, γ ∈ α → ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
        Nice d Fn I s (M.extend _ hK).carrier
          (fsEvalRel M.carrier F (genericSet (B.poset (B.index_lt hα)) K))) →
    ∃ α ∈ aleph2In M.carrier, γ ∈ α ∧ apply B.f α = F

/-- If `ω₁` has at most `ℵ₂` subsets, then there is a bookkeeping function whose stages use only
relations of the class, and which returns to every name that is forced to be in the class at all
late stages. -/
theorem exists_nice_of_pow (M : CTM.{u}) (hpow : HasInjectionIn M.carrier
    (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) (s : Prop)
    (hl : ∀ x ∈ niceParams d Fn I, x ∈ M.carrier) :
    ∃ B : Book M,
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
        ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
          Nice d Fn I s (M.extend _ hK).carrier (B.rel hβ K)) ∧ B.Returns d Fn I s := by
  obtain ⟨T, ⟨φ, hφ⟩, hT⟩ := exists_test_formula.{u} s
  replace hl : ∀ x ∈ testParams M.carrier d Fn I, x ∈ M.carrier := by
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    exacts [prod_mem aleph1In_mem aleph1In_mem, hl x hx]
  obtain ⟨raw, hraw, hrawf, hhit⟩ := exists_fsBookkeeping_of_pow1To2 hpow
  have hrf := isFunction_of_isFunc hrawf
  have hbad := b3FBad_mem_fsNicePreorders (M := M.carrier)
  have hNM := fsNicePreorders_mem (M := M.carrier)
  let Good (α leα F : ZFSet.{u}) : Prop := ZFSet.pair α F ∈ raw ∧ α ∈ aleph2In M.carrier ∧
    UniformForces M.carrier (fsDomain M.carrier α) leα φ ∅
      (testNames M.carrier d Fn I F (fsDomain M.carrier α))
  have hGd : Definable3 M.carrier Good :=
    (((PureDelta0.pair_mem 0 2 3).toDefinable3 (M := M.carrier) [raw] (by simp [hraw])).of_iff
      fun _ _ ↦ Iff.rfl).and (definable3_test hl φ)
  have hex : DefinablePred M.carrier (fun ρ ↦ ∃ F ∈ M.carrier, Good (ρ 0) (ρ 1) F) :=
    (hGd.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).ex
  obtain ⟨f, hf, hff, hspec⟩ := b3_exists_dynamic_fsBook
    (Choose := fun α leα F ↦ Good α leα F ∨
      (¬ (∃ F' ∈ M.carrier, Good α leα F') ∧ F = b3FBad M.carrier))
    (hGd.or (hex.not.and (DefinablePred.eq_const (i := 2) (trans hNM hbad)))) fun α _ leα _ ↦ by
      by_cases h : ∃ F' ∈ M.carrier, Good α leα F'
      · obtain ⟨F, hF, hG⟩ := h
        refine ⟨F, ⟨(ZFSet.pair_mem_prod.mp (hrawf.1 hG.1)).2, .inl hG⟩, fun F' ⟨_, h'⟩ ↦ ?_⟩
        rcases h' with h' | h'
        exacts [hrf.2 _ _ _ h'.1 hG.1, (h'.1 ⟨F, hF, hG⟩).elim]
      · refine ⟨_, ⟨hbad, .inr ⟨h, rfl⟩⟩, fun F' ⟨hF', h'⟩ ↦ ?_⟩
        rcases h' with h' | h'
        exacts [(h ⟨F', trans hNM hF', h'⟩).elim, h'.2]
  let B : Book M := ⟨f, hf, hff⟩
  have htest {α F : ZFSet.{u}} (hα : B.Index α) (hF : F ∈ fsNicePreorders M.carrier) :=
    test_iff B hl hφ (fun N _ F g ↦ hT M.carrier d Fn I N F g) hα hF
  refine ⟨B, fun β hβ hgood K hK ↦ ?_, fun F hF γ hγ hall ↦ ?_⟩
  · rcases hspec β hβ with h | ⟨-, h⟩
    · exact (htest (B.index_lt hβ) (name_mem hβ)).mp h.2.2 K hK
    · have h' : FSIsPreorder M.carrier β (fsIterLe M.carrier f β) (apply f β) := hgood.1
      rw [h] at h'
      exact (b3_not_fsIsPreorder_fBad (B.poset (B.index_lt hβ)).one_mem_P
        ((B.poset (B.index_lt hβ)).le_refl ∅ (B.poset (B.index_lt hβ)).one_mem_P) h').elim
  · obtain ⟨α, hα, hγα, hFα⟩ := hhit F hF γ hγ
    have hp : ZFSet.pair α F ∈ raw :=
      hFα ▸ pair_apply_mem hrf (dom_eq_of_isFunc hrawf ▸ hα)
    refine ⟨α, hα, hγα, ?_⟩
    rcases hspec α hα with h | ⟨h, -⟩
    · exact hrf.2 _ _ _ h.1 hp
    · exact (h ⟨F, trans hNM hF, hp, hα,
        (htest (B.index_lt hα) hF).mpr (hall α hα hγα)⟩).elim

/-- Under the generalised continuum hypothesis there is a bookkeeping function whose stages use only
relations of the class, and which returns to every name that is forced to be in the class at all
late stages. -/
theorem exists_nice (M : CTM.{u}) (hGCH : GCHIn M.carrier) (s : Prop)
    (hl : ∀ x ∈ niceParams d Fn I, x ∈ M.carrier) :
    ∃ B : Book M,
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
        ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
          Nice d Fn I s (M.extend _ hK).carrier (B.rel hβ K)) ∧ B.Returns d Fn I s :=
  exists_nice_of_pow M (hGCH _ aleph1In_mem isCardinalIn_aleph1In (omega_subset_alephNatIn 1)) s hl

end Book

end TopologyByExample.Forcing
