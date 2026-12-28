/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.Bookkeeping
public import TopologyByExample.Forcing.Iteration.FiniteSupport.LateNames
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Iteration.FiniteSupport.Recursion
import TopologyByExample.Forcing.Iteration.NamedPoset
import TopologyByExample.Forcing.Iteration.UniformForces
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Iterands with a first-order property

Let `Φ` be a first-order property of two relations on `W`, an ordinal, and parameters from the
ground model. Its second argument is the relation named by a given name. The forcing theorem makes
it definable in the ground model whether the relation named by `F` always has the property at a
stage. The maximum principle gives a name for a relation with the property if each extension by the
stage has such a relation. Hence there is an iteration in which every iterand has the property.

* `FSBook.exists_choice`: a definable relation can be made functional.
* `FSFrame.exists_definable_with_generic` and `FSFrame.exists_name_with_generic` also allow
  the property to depend directly on the generic filter.
* `FSFrame.exists_definable_always`: the definable form of the assertion that a relation always has
  the property.
* `FSFrame.exists_name_always`: the maximum principle for relations on `W`.
* `FSFrame.exists_glued_name`: names chosen along a maximal antichain are glued to one name.
* `FSFrame.exists_book_of_names`: the iteration all of whose iterands have a property, which may
  depend on a list of names.
* `FSFrame.exists_always_book`: the same without a list of names.
* `FSFrame.exists_property_book`: the iteration whose active iterands have a property and which uses
  each name for a relation with this property.

This file was written by Claude (Anthropic's AI model) and extended by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- A definable relation stays definable if some of its variables are replaced by parameters, of
which there may be infinitely many. -/
theorem DefinablePred.interleave_params {M : Set ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (h : DefinablePred M P) {σ : ℕ → ZFSet.{u}} (hσ : ∀ i, σ i ∈ M) :
    DefinablePred M fun ρ ↦ P (interleave ρ σ) := by
  obtain ⟨φ, τ, hτ, hφ⟩ := h
  let g : ℕ → ℕ := fun n ↦ if n % 2 = 0 then (if n / 2 % 2 = 0 then 2 * (n / 2 / 2) else
    2 * (2 * (n / 2 / 2)) + 1) else 2 * (2 * (n / 2) + 1) + 1
  refine ⟨φ.reindex g, interleave σ τ, interleave_mem hσ hτ, fun ρ hρ ↦ ?_⟩
  refine (hφ _ (interleave_mem hρ hσ)).trans (Iff.trans ?_ (realize_reindex ..).symm)
  refine Iff.of_eq (congrArg _ (funext fun n ↦ ?_))
  simp only [Function.comp_apply, g]
  split_ifs with h1 h2
  · rw [interleave_even, interleave, ite_eq_left h1, interleave, ite_eq_left h2]
  · rw [interleave_odd, interleave_even, interleave, ite_eq_left h1, interleave, ite_eq_right h2]
  · rw [interleave_odd, interleave_odd, interleave, ite_eq_right h1]

/-- A definable relation between a pair of objects and a member of a fixed set can be made
functional. -/
theorem FSBook.exists_choice {M : Set ZFSet.{u}} [TransitiveModel M] {B b₀ : ZFSet.{u}}
    {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hB : B ∈ M) (h0 : b₀ ∈ B)
    (hP : Definable3 M P) :
    ∃ C, Definable3 M C ∧ (∀ x ∈ M, ∀ y ∈ M, ∃! b, b ∈ B ∧ C x y b) ∧
      ∀ x y b, C x y b → (∃ c ∈ B, P x y c) → P x y b := by
  obtain ⟨γ, hγ, ho, e, he, hf, hs⟩ := TransitiveModel.choice hB
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  let Q (x y b : ZFSet.{u}) := P x y b ∧ ∃ ξ ∈ γ, ZFSet.pair ξ b ∈ e ∧
    ∀ η ∈ ξ, ∀ c ∈ B, ZFSet.pair η c ∈ e → ¬ P x y c
  have hQ : Definable3 M Q := by
    refine (DefinablePred.and hP (DefinablePred.bex_const ht hγ
      ((Delta0Pred.pair_mem_const ht hn he 0 3).toDefinable.and
        (DefinablePred.ball ht 0 (DefinablePred.ball_const ht hB
          ((Delta0Pred.pair_mem_const ht hn he 1 0).toDefinable.imp
            (DefinablePred.reindex hP (fun | 0 => 3 | 1 => 4 | _ => 0)).not)))))).of_iff
              fun _ _ ↦ ?_
    simp only [Q, Function.comp_apply, envCons_zero, envCons_succ]
  let C (x y b : ZFSet.{u}) := Q x y b ∨ (¬ ∃ c ∈ B, P x y c) ∧ b = b₀
  have hC : Definable3 M C := by
    refine (DefinablePred.or hQ ((DefinablePred.bex_const ht hB
      (DefinablePred.reindex hP (fun | 0 => 1 | 1 => 2 | _ => 0))).not.and
        (DefinablePred.eq_const (ht hB h0) 2))).of_iff fun _ _ ↦ ?_
    simp only [C, Function.comp_apply, envCons_zero, envCons_succ]
  refine ⟨C, hC, fun x _ y _ ↦ ?_, ?_⟩
  · by_cases hex : ∃ c ∈ B, P x y c
    · obtain ⟨b, hb, hpb⟩ := hex
      obtain ⟨ξ, hξ, hξb⟩ := hs b hb
      let A : Set Ordinal.{u} :=
        {r | ∃ α ∈ γ, r = α.rank ∧ ∃ c ∈ B, ZFSet.pair α c ∈ e ∧ P x y c}
      obtain ⟨α, hα, hr, c, hc, hαc, hpc⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) A
          ⟨ξ.rank, ξ, hξ, rfl, b, hb, hξb, hpb⟩
      have hmin (η) (hη : η ∈ α) (d) (hd : d ∈ B) (hed : ZFSet.pair η d ∈ e) : ¬ P x y d :=
        fun hpd ↦ WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) A
          ⟨η, ho.isTransitive _ hα hη, rfl, d, hd, hed, hpd⟩ (hr ▸ ZFSet.rank_lt_of_mem hη)
      refine ⟨c, ⟨hc, Or.inl ⟨hpc, α, hα, hαc, hmin⟩⟩, fun d ⟨hd, h⟩ ↦ ?_⟩
      rcases h with ⟨hpd, β, hβ, hβd, hmin'⟩ | ⟨hno, -⟩
      · rcases (ho.mem hβ).mem_trichotomous (ho.mem hα) with hlt | rfl | hgt
        · exact (hmin β hlt d hd hβd hpd).elim
        · exact (isFunction_of_isFunc hf).2 _ _ _ hβd hαc
        · exact (hmin' α hgt c hc hαc hpc).elim
      · exact (hno ⟨b, hb, hpb⟩).elim
    · refine ⟨b₀, ⟨h0, Or.inr ⟨hex, rfl⟩⟩, fun d ⟨hd, h⟩ ↦ ?_⟩
      rcases h with ⟨hpd, -⟩ | ⟨-, h⟩
      · exact (hex ⟨d, hd, hpd⟩).elim
      · exact h
  · rintro x y b (h | ⟨h, -⟩) hex
    · exact h.1
    · exact (h hex).elim

namespace FSFrame

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] (I : FSFrame M)

/-- The names for the value of the variables: the names `F` and `F₀`, the generic filter, the set
`Y`, the stage, and the parameters. -/
private def alwaysNames (P F F₀ Y α : ZFSet.{u}) (σ : ℕ → ZFSet.{u}) : ℕ → ZFSet.{u} :=
  envCons (check ∅ F) (envCons (check ∅ F₀) (envCons (gDot P ∅) (envCons (check ∅ Y)
    (envCons (check ∅ α) fun i ↦ check ∅ (σ i)))))

private theorem definable_gDot : Definable2 M fun P g ↦ g = gDot P ∅ := by
  have h0 := empty_mem M
  have ht := trans (M := M)
  have hck := definable2_check h0
  refine ((DefinablePred.ball ht 1 (DefinablePred.bex ht 1 (DefinablePred.ex
    ((hck.reindex (fun | 0 => 1 | _ => 0)).and (PureDelta0.isPair 0 1 2).toDefinablePred)))).and
    (DefinablePred.ball ht 0 (DefinablePred.ex ((hck.reindex (fun | 0 => 1 | _ => 0)).and
      (PureDelta0.pair_mem 0 1 3).toDefinablePred)))).of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨h1, h2⟩
    ext z
    rw [mem_gDot]
    constructor
    · intro hz
      obtain ⟨p, hp, c, -, rfl, h⟩ := h1 z hz
      exact ⟨p, hp, h⟩
    · rintro ⟨p, hp, rfl⟩
      obtain ⟨c, -, rfl, h⟩ := h2 p hp
      exact h
  · intro h
    rw [h]
    refine ⟨fun z hz ↦ ?_, fun p hp ↦ ⟨_, check_mem h0 (ht (hρ 0) hp), rfl,
      mem_gDot.mpr ⟨p, hp, rfl⟩⟩⟩
    obtain ⟨p, hp, rfl⟩ := mem_gDot.mp hz
    exact ⟨p, hp, _, check_mem h0 (ht (hρ 0) hp), rfl, rfl⟩

private theorem definable_conds : Definable2 M fun α P ↦ α ∈ I.L ∧ P = I.conds α := by
  have hL := I.L_mem
  have hP := I.conds_mem hL
  have h : Definable2 M fun α P ↦ α ∈ I.L ∧ (∀ x ∈ P, x ∈ I.conds I.L ∧ dom x ⊆ α) ∧
      ∀ x ∈ I.conds I.L, dom x ⊆ α → x ∈ P := by zfdef
  refine DefinablePred.of_iff h fun ρ hρ ↦ and_congr_right fun hα ↦ ?_
  have hiff (x : ZFSet.{u}) := I.mem_conds_iff (p := x) (hρ 0) hL (I.L_ord.isTransitive _ hα)
  exact ⟨fun h ↦ ZFSet.ext fun x ↦ ⟨fun hx ↦ (hiff x).mpr (h.1 x hx), fun hx ↦
    h.2 x ((hiff x).mp hx).1 ((hiff x).mp hx).2⟩, fun h ↦ h ▸ ⟨fun x hx ↦ (hiff x).mp hx,
      fun x hx h' ↦ (hiff x).mpr ⟨hx, h'⟩⟩⟩

private theorem definable_always (φ : ZFFormula) {Y : ZFSet.{u}} (hY : Y ∈ M) {σ : ℕ → ZFSet.{u}}
    (hσ : ∀ i, σ i ∈ M) : DefinablePred M fun ρ ↦ ρ 0 ∈ I.L ∧ UniformForces M (I.conds (ρ 0))
      (ρ 1) φ ∅ (alwaysNames (I.conds (ρ 0)) (ρ 2) (ρ 3) Y (ρ 0) σ) := by
  have h0 := empty_mem M
  have hck := definable2_check h0
  let σ' : ℕ → ZFSet.{u} := envCons ∅ (envCons (check ∅ Y) fun i ↦ check ∅ (σ i))
  have hσ' : ∀ i, σ' i ∈ M
    | 0 => h0
    | 1 => check_mem h0 hY
    | i + 2 => check_mem h0 (hσ i)
  -- the variables are the name for the filter, the poset, the names for `F`, `F₀` and the stage
  have hU : DefinablePred M fun ρ ↦ UniformForces M (ρ 1) (ρ 6) φ ∅ (envCons (ρ 2) (envCons (ρ 3)
      (envCons (ρ 0) (envCons (check ∅ Y) (envCons (ρ 4) fun i ↦ check ∅ (σ i)))))) := by
    let f : ℕ → ℕ
      | 0 => 2 * 2
      | 1 => 2 * 3
      | 2 => 2 * 0
      | 3 => 2 * 1 + 1
      | 4 => 2 * 4
      | i + 5 => 2 * (i + 2) + 1
    refine ((DefinablePred.uniformForces (M := M) φ (2 * 1) (2 * 6) (2 * 0 + 1)
      f).interleave_params hσ').of_iff fun ρ _ ↦ ?_
    rw [interleave_even, interleave_even, interleave_odd]
    refine Iff.of_eq (congrArg _ (funext fun i ↦ ?_))
    match i with
    | 0 => simp [f, interleave, σ']
    | 1 => simp [f, interleave, σ']
    | 2 => simp [f, interleave, σ']
    | 3 => simp [f, interleave, σ']
    | 4 => simp [f, interleave, σ']
    | i + 5 => exact Eq.trans (interleave_odd ρ σ' (i + 2)) rfl
  have h : DefinablePred M fun ρ ↦ ρ 4 = check ∅ (ρ 5) ∧ ρ 3 = check ∅ (ρ 8) ∧
      ρ 2 = check ∅ (ρ 7) ∧ (ρ 5 ∈ I.L ∧ ρ 1 = I.conds (ρ 5)) ∧ ρ 0 = gDot (ρ 1) ∅ ∧
      UniformForces M (ρ 1) (ρ 6) φ ∅ (envCons (ρ 2) (envCons (ρ 3) (envCons (ρ 0)
        (envCons (check ∅ Y) (envCons (ρ 4) fun i ↦ check ∅ (σ i)))))) :=
    (hck.reindex (fun | 0 => 5 | _ => 4)).and ((hck.reindex (fun | 0 => 8 | _ => 3)).and
      ((hck.reindex (fun | 0 => 7 | _ => 2)).and ((I.definable_conds.reindex
        (fun | 0 => 5 | _ => 1)).and ((definable_gDot.reindex (fun | 0 => 1 | _ => 0)).and hU))))
  refine h.ex.ex.ex.ex.ex.of_iff fun ρ hρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨_, -, _, -, _, -, _, -, _, -, rfl, rfl, rfl, ⟨hα, rfl⟩, rfl, h⟩
    exact ⟨hα, h⟩
  · rintro ⟨hα, h⟩
    have hP := I.conds_mem (hρ 0)
    refine ⟨_, check_mem h0 (hρ 0), _, check_mem h0 (hρ 3), _, check_mem h0 (hρ 2), _, hP, _, ?_,
      rfl, rfl, rfl, ⟨hα, rfl⟩, rfl, h⟩
    -- the name for the filter does not depend on the order
    have hPP := prod_mem hP hP
    exact gDot_mem ({
      P := I.conds (ρ 0)
      le := ZFSet.prod (I.conds (ρ 0)) (I.conds (ρ 0))
      one := ∅
      P_mem := hP
      le_mem := hPP
      one_mem := h0
      one_mem_P := I.empty_mem_conds (hρ 0)
      le_subset := fun _ h ↦ h
      le_refl := fun _ h ↦ ZFSet.pair_mem_prod.mpr ⟨h, h⟩
      le_trans := fun _ _ _ h h' ↦ ZFSet.pair_mem_prod.mpr
        ⟨(ZFSet.pair_mem_prod.mp h).1, (ZFSet.pair_mem_prod.mp h').2⟩
      le_one := fun _ h ↦ ZFSet.pair_mem_prod.mpr ⟨h, I.empty_mem_conds (hρ 0)⟩ } :
        ForcingPoset M)

/-- The assertion that `ρ R` is the value of the name `ρ F` for a subset of `ρ Y`. -/
private theorem pureDelta0_nameValue (R F G Y : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    (∀ z ∈ ρ R, z ∈ ρ Y ∧ ∃ A ∈ ran (ρ F), ZFSet.pair z A ∈ ρ F ∧ ∃ t ∈ A, t ∈ ρ G) ∧
      ∀ z ∈ ρ Y, (∃ A ∈ ran (ρ F), ZFSet.pair z A ∈ ρ F ∧ ∃ t ∈ A, t ∈ ρ G) → z ∈ ρ R := by
  have h := PureDelta0.bex_ran.{u} (F + 1) ((PureDelta0.pair_mem 1 0 (F + 2)).and
    (PureDelta0.bex 0 (PureDelta0.mem 0 (G + 3))))
  exact (PureDelta0.ball R ((PureDelta0.mem 0 (Y + 1)).and h)).and
    (PureDelta0.ball Y (h.imp (PureDelta0.mem 0 (R + 1))))

private theorem eq_nameValue_iff {F Y B R G : ZFSet.{u}} (hF : ZFSet.IsFunc Y B F) :
    ((∀ z ∈ R, z ∈ Y ∧ ∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ ∃ t ∈ A, t ∈ G) ∧
      ∀ z ∈ Y, (∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ ∃ t ∈ A, t ∈ G) → z ∈ R) ↔
        R = nameValue Y F G := by
  have hi := isFunction_of_isFunc hF
  have h {z : ZFSet.{u}} (hz : z ∈ Y) : (∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ ∃ t ∈ A, t ∈ G) ↔
      ∃ t ∈ apply F z, t ∈ G := by
    have hp := pair_apply_mem hi ((dom_eq_of_isFunc hF).symm ▸ hz)
    exact ⟨fun ⟨A, _, hA, h⟩ ↦ apply_eq_of_mem hi hA ▸ h,
      fun h ↦ ⟨_, mem_ran.mpr ⟨z, hp⟩, hp, h⟩⟩
  constructor
  · rintro ⟨h1, h2⟩
    ext z
    rw [mem_nameValue]
    exact ⟨fun hz ↦ ⟨(h1 z hz).1, (h (h1 z hz).1).mp (h1 z hz).2⟩,
      fun hz ↦ h2 z hz.1 ((h hz.1).mpr hz.2)⟩
  · rintro rfl
    exact ⟨fun z hz ↦ ⟨(mem_nameValue.mp hz).1, (h (mem_nameValue.mp hz).1).mpr
      (mem_nameValue.mp hz).2⟩, fun z hz h' ↦ mem_nameValue.mpr ⟨hz, (h hz).mp h'⟩⟩

end

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc I.L I.names book)

/-- **Gluing names along an antichain.** Let `f` assign names for relations on `W` to the members of
a maximal antichain `A` of a stage. Then some name names, in the extension by any generic filter,
the same relation as the name assigned to the member of `A` in the filter. -/
theorem exists_glued_name {α : ZFSet.{u}} (hα : α ∈ insert I.L I.L)
    (hc : HasCCC M.carrier (I.poset book hb hbf α hα)) {A f : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hAP : A ⊆ I.conds α)
    (hm : ∀ u ∈ I.conds α, ∃ q ∈ A, (I.poset book hb hbf α hα).Compat u q)
    (hf : f ∈ M.carrier) (hff : ZFSet.IsFunc A I.names f) :
    ∃ F ∈ I.names, ∀ K, IsGeneric (I.poset book hb hbf α hα) K → ∃ q ∈ K, q ∈ A ∧
      I.eval F (genericSet (I.poset book hb hbf α hα) K) =
        I.eval (apply f q) (genericSet (I.poset book hb hbf α hα) K) := by
  let P := I.poset book hb hbf α hα
  have hWW := prod_mem I.W_mem I.W_mem
  have h0 := empty_mem M.carrier
  have hfi := isFunction_of_isFunc hff
  have hfn {F : ZFSet.{u}} (hF : F ∈ I.names) := ((mem_funsIn hWW (cntSubsetsIn_mem
    (I.conds_mem I.L_mem))).mp hF).2
  -- the variables are the relation, `A`, `f`, the filter and `W × W`
  have hΘ := (PureDelta0.bex.{u} 1 ((PureDelta0.mem 0 4).and (PureDelta0.bex_ran 3
    ((PureDelta0.pair_mem 1 0 4).and (pureDelta0_nameValue 2 0 5 6))))).toPureFormula
  let c : ℕ → ZFSet.{u} := envCons (check ∅ A) (envCons (check ∅ f) (envCons (gDot P.P ∅)
    fun _ ↦ check ∅ (ZFSet.prod I.W I.W)))
  have hv {K : Set ZFSet.{u}} (hK : IsGeneric P K) : val K ∘ c =
      envCons A (envCons f (envCons (genericSet P K) fun _ ↦ ZFSet.prod I.W I.W)) := by
    funext i
    match i with
    | 0 => exact val_check hK.one_mem _
    | 1 => exact val_check hK.one_mem _
    | 2 => exact val_gDot hK.toIsFilter
    | _ + 3 => exact val_check hK.one_mem _
  obtain ⟨τ, hτ, hτn, h⟩ := hΘ.exists_name_of_forall P (c := c)
    (fun | 0 => check_mem h0 hA | 1 => check_mem h0 hf | 2 => gDot_mem P
         | _ + 3 => check_mem h0 hWW)
    (fun | 0 => isName_check P.one_mem_P _ | 1 => isName_check P.one_mem_P _
         | 2 => isName_gDot P.one_mem_P | _ + 3 => isName_check P.one_mem_P _) fun K hK ↦ by
      obtain ⟨w, hw, q, hq, hwq⟩ := hK.exists_le_of_predense hK.one_mem hA fun v hv _ ↦ hm v hv
      have hqf := apply_mem_codomain hff hq
      have hqp := pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hq)
      refine ⟨I.eval (apply f q) (genericSet P K), I.eval_mem_ext (N := (M.extend P hK).carrier)
        (subset_genericExtension P hK.one_mem) hqf (genericSet_mem_genericExtension P
          hK.toIsFilter), ?_⟩
      rw [hv hK]
      exact ⟨q, hq, (mem_genericSet hK.subset).mpr (hK.upward hw (hAP hq) hwq), _,
        mem_ran.mpr ⟨q, hqp⟩, hqp, (eq_nameValue_iff (hfn hqf)).mpr rfl⟩
  obtain ⟨F, hF, -, hFτ⟩ := I.exists_nice_name hb hbf hα hc hWW hτ hτn
  refine ⟨F, hF, fun K hK ↦ ?_⟩
  have h := h K hK
  rw [hv hK] at h
  obtain ⟨x, hx, hxG, F', -, hp, h⟩ := h
  obtain rfl : apply f x = F' := apply_eq_of_mem hfi hp
  have h : val K τ = _ := (eq_nameValue_iff (hfn (apply_mem_codomain hff hx))).mp h
  exact ⟨x, (mem_genericSet hK.subset).mp hxG, hx,
    (hFτ K hK (h ▸ nameValue_subset)).trans h⟩

section Always

variable {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΦ : PureFormula Φ) {σ : ℕ → ZFSet.{u}}
  (hσ : ∀ i, σ i ∈ M.carrier)

/-- The names have the intended values. -/
private theorem val_alwaysNames {α : ZFSet.{u}} (hα : α ∈ I.L) {F F₀ Y : ZFSet.{u}}
    {K : Set ZFSet.{u}} (hK : IsGeneric (I.before hb hbf hα) K) :
    val K ∘ alwaysNames (I.conds α) F F₀ Y α σ = envCons F (envCons F₀ (envCons
      (genericSet (I.before hb hbf hα) K) (envCons Y (envCons α σ)))) := by
  funext i
  match i with
  | 0 => exact val_check hK.one_mem _
  | 1 => exact val_check hK.one_mem _
  | 2 => exact val_gDot hK.toIsFilter
  | 3 => exact val_check hK.one_mem _
  | 4 => exact val_check hK.one_mem _
  | _ + 5 => exact val_check hK.one_mem _

include hb hbf hσ in
private theorem alwaysNames_mem {α : ZFSet.{u}} (hα : α ∈ I.L) {F F₀ Y : ZFSet.{u}}
    (hF : F ∈ M.carrier) (hF₀ : F₀ ∈ M.carrier) (hY : Y ∈ M.carrier) :
    ∀ i, alwaysNames (I.conds α) F F₀ Y α σ i ∈ M.carrier ∧
      IsName (I.conds α) (alwaysNames (I.conds α) F F₀ Y α σ i) :=
  have h0 := empty_mem M.carrier
  have hP := (I.before hb hbf hα).one_mem_P
  fun
  | 0 => ⟨check_mem h0 hF, isName_check hP _⟩
  | 1 => ⟨check_mem h0 hF₀, isName_check hP _⟩
  | 2 => ⟨gDot_mem (I.before hb hbf hα), isName_gDot hP⟩
  | 3 => ⟨check_mem h0 hY, isName_check hP _⟩
  | 4 => ⟨check_mem h0 (trans I.L_mem hα), isName_check hP _⟩
  | _ + 5 => ⟨check_mem h0 (hσ _), isName_check hP _⟩

include hΦ hσ in
/-- **The definability of forcing for a property of relations.** Some definable relation between a
stage, the order of the stage, and two names holds exactly if the relations named by them have the
property `Φ` in every extension by this stage. Its third argument is the generic filter. -/
theorem exists_definable_with_generic : ∃ A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
    (DefinablePred M.carrier fun ρ ↦ A (ρ 0) (ρ 1) (ρ 2) (ρ 3)) ∧
      ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
        (α : ZFSet.{u}) (hα : α ∈ I.L), ∀ F ∈ I.names, ∀ F₀ ∈ I.names,
          (A α (I.le book α) F F₀ ↔ ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
            Φ (M.extend _ hK).carrier (envCons (I.eval F (genericSet (I.before hb hbf hα) K))
              (envCons (I.eval F₀ (genericSet (I.before hb hbf hα) K))
                (envCons (genericSet (I.before hb hbf hα) K) (envCons α σ))))) := by
  have hWW := prod_mem I.W_mem I.W_mem
  -- the variables of the last part are the two relations, `F`, `F₀`, the filter and `W × W`
  obtain ⟨φ, hφ⟩ := (((pureDelta0_nameValue 1 2 4 5).and
    (pureDelta0_nameValue 0 3 4 5)).toPureFormula.and
      (hΦ.reindex (fun | 0 => 1 | 1 => 0 | 2 => 4 | i + 3 => i + 6))).ex.ex.exists_formula
  refine ⟨fun α l F F₀ ↦ α ∈ I.L ∧ UniformForces M.carrier (I.conds α) l φ ∅
    (alwaysNames (I.conds α) F F₀ (ZFSet.prod I.W I.W) α σ), I.definable_always φ hWW hσ,
    fun book hb hbf α hα F hF F₀ hF₀ ↦ ?_⟩
  have hnm := I.alwaysNames_mem hb hbf hσ hα (trans I.names_mem hF) (trans I.names_mem hF₀) hWW
  have hPα := I.before hb hbf hα
  refine (and_iff_right hα).trans (((uniformForces_iff_forces (I.before hb hbf hα) φ
    (empty_mem M.carrier) fun i ↦ (hnm i).1).trans (forces_iff_forall_generic M
      (I.before hb hbf hα) φ (I.before hb hbf hα).one_mem_P (fun i ↦ (hnm i).1)
        fun i ↦ (hnm i).2)).trans (forall₂_congr fun K hK ↦ ?_))
  rw [forall_prop_of_true hK.one_mem, I.val_alwaysNames hb hbf hα hK]
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hg : genericSet (I.before hb hbf hα) K ∈ (M.extend _ hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hm : ∀ i, envCons F (envCons F₀ (envCons (genericSet (I.before hb hbf hα) K)
      (envCons (ZFSet.prod I.W I.W) (envCons α σ)))) i ∈ (M.extend _ hK).carrier
    | 0 => hs (trans I.names_mem hF)
    | 1 => hs (trans I.names_mem hF₀)
    | 2 => hg
    | 3 => hs hWW
    | 4 => hs (trans I.L_mem hα)
    | _ + 5 => hs (hσ _)
  refine (hφ _ (trans (M := (M.extend _ hK).carrier)) _ hm).trans ?_
  have hf {F : ZFSet.{u}} (hF : F ∈ I.names) := ((mem_funsIn hWW (cntSubsetsIn_mem
    (I.conds_mem I.L_mem))).mp hF).2
  have he (R R₀ : ZFSet.{u}) : (envCons R₀ (envCons R (envCons F (envCons F₀ (envCons
      (genericSet (I.before hb hbf hα) K) (envCons (ZFSet.prod I.W I.W) (envCons α σ))))))) ∘
        (fun | 0 => 1 | 1 => 0 | 2 => 4 | i + 3 => i + 6 : ℕ → ℕ) =
          envCons R (envCons R₀ (envCons (genericSet (I.before hb hbf hα) K) (envCons α σ))) := by
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | 2 => rfl
    | 3 => rfl
    | _ + 4 => rfl
  constructor
  · rintro ⟨R, -, R₀, -, ⟨h1, h2⟩, h⟩
    rw [he] at h
    have h1 : R = _ := (eq_nameValue_iff (hf hF)).mp h1
    have h2 : R₀ = _ := (eq_nameValue_iff (hf hF₀)).mp h2
    rw [h1, h2] at h
    exact h
  · intro h
    refine ⟨_, I.eval_mem_ext (N := (M.extend _ hK).carrier) hs hF hg, _,
      I.eval_mem_ext (N := (M.extend _ hK).carrier) hs hF₀ hg,
      ⟨(eq_nameValue_iff (hf hF)).mpr rfl, (eq_nameValue_iff (hf hF₀)).mpr rfl⟩, ?_⟩
    rw [he]
    exact h

include hΦ hσ in
/-- **The maximum principle for relations on `W`.** If each extension by a ccc stage has a relation
on `W` satisfying `Φ` with the generic filter, a single name works in all the extensions. -/
theorem exists_name_with_generic {α : ZFSet.{u}} (hα : α ∈ I.L)
    (hc : HasCCC M.carrier (I.before hb hbf hα)) {F₀ : ZFSet.{u}} (hF₀ : F₀ ∈ I.names)
    (hex : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
      ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod I.W I.W ∧
        Φ (M.extend _ hK).carrier (envCons R (envCons
          (I.eval F₀ (genericSet (I.before hb hbf hα) K))
            (envCons (genericSet (I.before hb hbf hα) K) (envCons α σ))))) :
    ∃ F ∈ I.names, ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
      Φ (M.extend _ hK).carrier (envCons (I.eval F (genericSet (I.before hb hbf hα) K))
        (envCons (I.eval F₀ (genericSet (I.before hb hbf hα) K))
          (envCons (genericSet (I.before hb hbf hα) K) (envCons α σ)))) := by
  have hWW := prod_mem I.W_mem I.W_mem
  have hF₀M := trans I.names_mem hF₀
  have hnm := I.alwaysNames_mem hb hbf hσ hα hF₀M hF₀M hWW
  have hf := ((mem_funsIn hWW (cntSubsetsIn_mem (I.conds_mem I.L_mem))).mp hF₀).2
  let c := alwaysNames (I.conds α) F₀ F₀ (ZFSet.prod I.W I.W) α σ
  -- the variables are the two relations, `F₀` twice, the filter and `W × W`
  have hΘ := ((PureDelta0.subset 1 5).and (pureDelta0_nameValue 0 2 4 5)).toPureFormula.and
    (hΦ.reindex (fun | 0 => 1 | 1 => 0 | 2 => 4 | i + 3 => i + 6)) |>.ex
  have he (R R₀ : ZFSet.{u}) (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K) :
      (envCons R₀ (envCons R (val K ∘ c))) ∘
        (fun | 0 => 1 | 1 => 0 | 2 => 4 | i + 3 => i + 6 : ℕ → ℕ) =
        envCons R (envCons R₀ (envCons (genericSet (I.before hb hbf hα) K) (envCons α σ))) := by
    rw [I.val_alwaysNames hb hbf hα hK]
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | 2 => rfl
    | 3 => rfl
    | _ + 4 => rfl
  have key (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K) (R R₀ : ZFSet.{u}) :
      ((R ⊆ ZFSet.prod I.W I.W ∧ R₀ = I.eval F₀ (genericSet (I.before hb hbf hα) K)) ∧
        Φ (M.extend _ hK).carrier (envCons R (envCons R₀
          (envCons (genericSet (I.before hb hbf hα) K) (envCons α σ))))) ↔ _ :=
    Iff.of_eq (by rw [← he R R₀ K hK, eval, ← eq_nameValue_iff hf])
  obtain ⟨A, hA, hAn, h⟩ := hΘ.exists_name_of_forall (I.before hb hbf hα) (c := c)
    (fun i ↦ (hnm i).1) (fun i ↦ (hnm i).2) fun K hK ↦ by
      obtain ⟨R, hR, hRs, h⟩ := hex K hK
      refine ⟨R, hR, _, I.eval_mem_ext (N := (M.extend _ hK).carrier) (subset_genericExtension _
        hK.one_mem) hF₀ (genericSet_mem_genericExtension _ hK.toIsFilter), ?_⟩
      have := (key K hK _ _).mp ⟨⟨hRs, rfl⟩, h⟩
      rw [I.val_alwaysNames hb hbf hα hK] at this ⊢
      exact this
  obtain ⟨F, hF, -, hFA⟩ := I.exists_nice_name hb hbf (ZFSet.mem_insert_of_mem _ hα) hc hWW hA hAn
  refine ⟨F, hF, fun K hK ↦ ?_⟩
  obtain ⟨R₀, -, h⟩ := h K hK
  have h : (val K A ⊆ ZFSet.prod I.W I.W ∧ R₀ = I.eval F₀ (genericSet (I.before hb hbf hα) K)) ∧
      Φ (M.extend _ hK).carrier (envCons (val K A) (envCons R₀
        (envCons (genericSet (I.before hb hbf hα) K) (envCons α σ)))) := by
    refine (key K hK _ _).mpr ?_
    rw [I.val_alwaysNames hb hbf hα hK] at h ⊢
    exact h
  obtain ⟨⟨hs, rfl⟩, h⟩ := h
  have he : I.eval F (genericSet (I.before hb hbf hα) K) = val K A := hFA K hK hs
  rwa [he]

private theorem omit_generic (R R₀ G α : ZFSet.{u}) (σ : ℕ → ZFSet.{u}) :
    (envCons R (envCons R₀ (envCons G (envCons α σ)))) ∘
      (fun | 0 => 0 | 1 => 1 | i + 2 => i + 3 : ℕ → ℕ) = envCons R (envCons R₀ (envCons α σ)) := by
  funext i
  match i with
  | 0 => rfl
  | 1 => rfl
  | _ + 2 => rfl

include hΦ hσ in
/-- **The definability of forcing for a property of relations.** Some definable relation between a
stage, the order of the stage, and two names holds exactly if the relations named by them have the
property `Φ` in every extension by this stage. -/
theorem exists_definable_always : ∃ A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
    (DefinablePred M.carrier fun ρ ↦ A (ρ 0) (ρ 1) (ρ 2) (ρ 3)) ∧
      ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
        (α : ZFSet.{u}) (hα : α ∈ I.L), ∀ F ∈ I.names, ∀ F₀ ∈ I.names,
          (A α (I.le book α) F F₀ ↔ ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
            Φ (M.extend _ hK).carrier (envCons (I.eval F (genericSet (I.before hb hbf hα) K))
              (envCons (I.eval F₀ (genericSet (I.before hb hbf hα) K)) (envCons α σ)))) := by
  obtain ⟨A, hA, h⟩ := I.exists_definable_with_generic
    (hΦ.reindex (fun | 0 => 0 | 1 => 1 | i + 2 => i + 3)) hσ
  refine ⟨A, hA, fun book hb hbf α hα F hF F₀ hF₀ ↦ ?_⟩
  simpa only [omit_generic] using h book hb hbf α hα F hF F₀ hF₀

include hΦ hσ in
/-- **The maximum principle for relations on `W`.** If each extension by a ccc stage has a relation
on `W` with the property `Φ`, then some name names such a relation in all these extensions. -/
theorem exists_name_always {α : ZFSet.{u}} (hα : α ∈ I.L)
    (hc : HasCCC M.carrier (I.before hb hbf hα)) {F₀ : ZFSet.{u}} (hF₀ : F₀ ∈ I.names)
    (hex : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
      ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod I.W I.W ∧
        Φ (M.extend _ hK).carrier (envCons R (envCons
          (I.eval F₀ (genericSet (I.before hb hbf hα) K)) (envCons α σ)))) :
    ∃ F ∈ I.names, ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
      Φ (M.extend _ hK).carrier (envCons (I.eval F (genericSet (I.before hb hbf hα) K))
        (envCons (I.eval F₀ (genericSet (I.before hb hbf hα) K)) (envCons α σ))) := by
  have h := I.exists_name_with_generic hb hbf
    (hΦ.reindex (fun | 0 => 0 | 1 => 1 | i + 2 => i + 3)) hσ hα hc hF₀
  simp only [omit_generic] at h
  exact h hex

include hΦ hσ in
/-- **Iterands with a property that depends on a list of names.** Suppose that each ccc stage has a
relation on `W` which has the property `Φ` together with the relation named by the entry of `raw`,
and that a stage is ccc if all earlier iterands have this property. Then some iteration has iterands
with this property at every stage. -/
theorem exists_book_of_names {raw : ZFSet.{u}} (hr : raw ∈ M.carrier)
    (hrf : ZFSet.IsFunc I.L I.names raw)
    (hccc : ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
      (α : ZFSet.{u}) (hα : α ∈ I.L), (∀ (β : ZFSet.{u}) (hβ : β ∈ I.L), β ∈ α →
        ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hβ) K), Φ (M.extend _ hK).carrier
          (envCons (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)) (envCons
            (I.eval (apply raw β) (genericSet (I.before hb hbf hβ) K)) (envCons β σ)))) →
      HasCCC M.carrier (I.before hb hbf hα))
    (hex : ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
      (α : ZFSet.{u}) (hα : α ∈ I.L), HasCCC M.carrier (I.before hb hbf hα) →
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
        ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod I.W I.W ∧ Φ (M.extend _ hK).carrier
          (envCons R (envCons (I.eval (apply raw α) (genericSet (I.before hb hbf hα) K))
            (envCons α σ)))) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book),
      ∀ (α : ZFSet.{u}) (hα : α ∈ I.L), HasCCC M.carrier (I.before hb hbf hα) ∧
        ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K), Φ (M.extend _ hK).carrier
          (envCons (I.eval (apply book α) (genericSet (I.before hb hbf hα) K)) (envCons
            (I.eval (apply raw α) (genericSet (I.before hb hbf hα) K)) (envCons α σ))) := by
  obtain ⟨A, hA, hAi⟩ := I.exists_definable_always hΦ hσ
  have hrM {α : ZFSet.{u}} (hα : α ∈ I.L) := apply_mem_codomain hrf hα
  have hD : Definable3 M.carrier fun α l F ↦ ∃ F₀ ∈ I.names, ZFSet.pair α F₀ ∈ raw ∧ A α l F F₀ :=
    DefinablePred.bex_const trans I.names_mem ((Delta0Pred.pair_mem_const trans nonempty hr 1
      0).toDefinable.and (hA.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)))
  have hDi {α : ZFSet.{u}} (hα : α ∈ I.L) (l F : ZFSet.{u}) :
      (∃ F₀ ∈ I.names, ZFSet.pair α F₀ ∈ raw ∧ A α l F F₀) ↔ A α l F (apply raw α) :=
    ⟨fun ⟨F₀, _, h, h'⟩ ↦ apply_eq_of_mem (isFunction_of_isFunc hrf) h ▸ h', fun h ↦ ⟨_, hrM hα,
      pair_apply_mem (isFunction_of_isFunc hrf) ((dom_eq_of_isFunc hrf).symm ▸ hα), h⟩⟩
  obtain ⟨C, hC, hu, hs⟩ := FSBook.exists_choice I.names_mem (I.emptyName_mem) hD
  obtain ⟨book, hb, hbf, hbC⟩ := I.exists_dynamic_book I.emptyName_mem hC
    fun α hα l hl ↦ hu α (trans I.L_mem hα) l hl
  refine ⟨book, hb, hbf, fun α ↦ ?_⟩
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  intro hα
  have hc := hccc book hb hbf α hα fun β hβ hβα ↦ (ih β hβα hβ).2
  obtain ⟨F, hF, h⟩ := I.exists_name_always hb hbf hΦ hσ hα hc (hrM hα) (hex book hb hbf α hα hc)
  exact ⟨hc, (hAi book hb hbf α hα _ (apply_mem_codomain hbf hα) _ (hrM hα)).mp ((hDi hα _ _).mp
    (hs _ _ _ (hbC α hα) ⟨F, hF, (hDi hα _ _).mpr
      ((hAi book hb hbf α hα F hF _ (hrM hα)).mpr h)⟩))⟩

include hΦ hσ in
/-- **Iterands with a property.** Suppose that each ccc stage has a relation on `W` with the
property `Φ`, and that a stage is ccc if all earlier iterands have this property. Then some
iteration has iterands with this property at every stage. -/
theorem exists_always_book
    (hccc : ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
      (α : ZFSet.{u}) (hα : α ∈ I.L), (∀ (β : ZFSet.{u}) (hβ : β ∈ I.L), β ∈ α →
        ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hβ) K), Φ (M.extend _ hK).carrier
          (envCons (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)) (envCons β σ))) →
      HasCCC M.carrier (I.before hb hbf hα))
    (hex : ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
      (α : ZFSet.{u}) (hα : α ∈ I.L), HasCCC M.carrier (I.before hb hbf hα) →
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
        ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod I.W I.W ∧ Φ (M.extend _ hK).carrier
          (envCons R (envCons α σ))) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book),
      ∀ (α : ZFSet.{u}) (hα : α ∈ I.L), HasCCC M.carrier (I.before hb hbf hα) ∧
        ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K), Φ (M.extend _ hK).carrier
          (envCons (I.eval (apply book α) (genericSet (I.before hb hbf hα) K)) (envCons α σ)) := by
  have he (R R₀ α : ZFSet.{u}) : (envCons R (envCons R₀ (envCons α σ))) ∘
      (fun | 0 => 0 | i + 1 => i + 2 : ℕ → ℕ) = envCons R (envCons α σ) := by
    funext i
    cases i <;> rfl
  have h := I.exists_book_of_names (hΦ.reindex (fun | 0 => 0 | i + 1 => i + 2)) hσ
    (prod_mem I.L_mem (singleton_mem (trans I.names_mem I.emptyName_mem))) ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mp hb ▸ I.emptyName_mem⟩,
      fun a ha ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mpr rfl⟩, fun b hb ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩
  simp only [he] at h
  exact h hccc hex

include hΦ hσ in
/-- **Bookkeeping for a property of relations.** Suppose that `raw` has each name as value at
arbitrarily late stages. Then there is an iteration such that the relation named at each active
stage always has the property `Φ`, and which uses, at arbitrarily late stages, each name for a
relation that always has the property at all late stages. -/
theorem exists_property_book {raw : ZFSet.{u}} (hr : raw ∈ M.carrier)
    (hrf : ZFSet.IsFunc I.L I.names raw)
    (hhit : ∀ F ∈ I.names, ∀ α₀ ∈ I.L, ∃ α ∈ I.L, α₀ ∈ α ∧ apply raw α = F) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book),
      (∀ (β : ZFSet.{u}) (hβ : β ∈ I.L), I.Good β (I.le book β) (apply book β) →
        ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hβ) K), Φ (M.extend _ hK).carrier
          (envCons (I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)) σ)) ∧
      ∀ F ∈ I.names, ∀ α₀ ∈ I.L, (∀ (α : ZFSet.{u}) (hα : α ∈ I.L), α₀ ∈ α →
        ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K), Φ (M.extend _ hK).carrier
          (envCons (I.eval F (genericSet (I.before hb hbf hα) K)) σ)) →
        ∃ α ∈ I.L, α₀ ∈ α ∧ apply book α = F := by
  obtain ⟨A, hA, hAi⟩ := I.exists_definable_always
    (hΦ.reindex (fun | 0 => 0 | i + 1 => i + 3)) hσ
  have he (R R₀ α : ZFSet.{u}) : (envCons R (envCons R₀ (envCons α σ))) ∘
      (fun | 0 => 0 | i + 1 => i + 3 : ℕ → ℕ) = envCons R σ := by
    funext i
    cases i <;> rfl
  have hD : Definable3 M.carrier fun α l F ↦ F ∈ I.names ∧ A α l F F :=
    (DefinablePred.mem_const (i := 2) I.names_mem).and
      (hA.reindex (fun | 0 => 0 | 1 => 1 | _ => 2))
  obtain ⟨b, hb, hbf, hbA, hbh⟩ := I.exists_restricted_book I.emptyName_mem hr hrf hhit hD
  refine ⟨b, hb, hbf, fun β hβ hg K hK ↦ ?_, fun F hF α₀ hα₀ h ↦ hbh F hF α₀ hα₀
    fun α hα h0 ↦ ⟨hF, (hAi b hb hbf α hα F hF F hF).mpr fun K hK ↦ ?_⟩⟩
  · have hF := apply_mem_codomain hbf hβ
    obtain ⟨-, h⟩ := (hbA β hβ).resolve_left fun h ↦
      I.not_good_emptyName (ZFSet.mem_insert_of_mem _ hβ) (h ▸ hg)
    have := (hAi b hb hbf β hβ _ hF _ hF).mp h K hK
    rwa [he] at this
  · rw [he]
    exact h α hα h0 K hK

end Always

end FSFrame

end TopologyByExample.Forcing
