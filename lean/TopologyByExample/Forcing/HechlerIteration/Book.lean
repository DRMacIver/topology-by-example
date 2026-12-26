/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SigmaCentredModel7b
public import TopologyByExample.Forcing.Miller.Uniform
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Finite support iterations of definable forcing

Let `Φ` be a first-order property of binary relations on `ω₁`. Suppose that each stage of a
finite support iteration of length `ω₂` has a relation with property `Φ`. Then there is an
iteration in which the iterand at every stage has property `Φ`. The iterand is chosen by mixing
over a maximal antichain, and definability of forcing puts the sequence of choices in the ground
model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- The assignment `R, S, O, c, c, …`. -/
@[expose] def Avoid.env (R S O c : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  envCons R (envCons S (envCons O fun _ ↦ c))

namespace FSBook

/-- The assignment `R, O, p, p, …`. -/
@[expose] def env (R O p : ZFSet.{u}) : ℕ → ZFSet.{u} := envCons R (envCons O fun _ ↦ p)

private def env' (F G O p : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  envCons F (envCons G (envCons O fun _ ↦ p))

private theorem env'_mem {T : Set ZFSet.{u}} {F G O p : ZFSet.{u}} (hF : F ∈ T) (hG : G ∈ T)
    (hO : O ∈ T) (hp : p ∈ T) : ∀ i, env' F G O p i ∈ T
  | 0 => hF
  | 1 => hG
  | 2 => hO
  | _ + 3 => hp

/-- The formula `φ` says about a name for a relation on `O` that the relation has property `Φ`. -/
private abbrev Expresses (φ : ZFFormula) (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) : Prop :=
  ∀ T : Set ZFSet.{u}, IsTransitiveClass T → ∀ F ∈ T, ∀ G ∈ T, ∀ O ∈ T, ∀ p ∈ T, ∀ R ∈ T,
    (∀ z, z ∈ R ↔ (∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) ∧
      ∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ ∃ t ∈ A, t ∈ G) →
    (Realize T φ (env' F G O p) ↔ Φ T (env R O p))

private theorem exists_formula {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hΦ : PureFormula Φ) : ∃ φ : ZFFormula, Expresses φ Φ := by
  have h1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ a ∈ ρ 4, ∃ b ∈ ρ 4, ρ 0 = ZFSet.pair a b) :=
    PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.isPair 1 0 2))
  have h2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ A ∈ ran (ρ 2), ZFSet.pair (ρ 0) A ∈ ρ 2 ∧
      ∃ t ∈ A, t ∈ ρ 3) :=
    PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.bex 0 (PureDelta0.mem 0 5)))
  have h3 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ z ∈ ρ 0,
      (∃ a ∈ ρ 3, ∃ b ∈ ρ 3, z = ZFSet.pair a b) ∧
        ∃ A ∈ ran (ρ 1), ZFSet.pair z A ∈ ρ 1 ∧ ∃ t ∈ A, t ∈ ρ 2) :=
    PureDelta0.ball 0 (h1.and h2)
  have h4 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ z ∈ dom (ρ 1),
      (∃ a ∈ ρ 3, ∃ b ∈ ρ 3, z = ZFSet.pair a b) →
        (∃ A ∈ ran (ρ 1), ZFSet.pair z A ∈ ρ 1 ∧ ∃ t ∈ A, t ∈ ρ 2) → z ∈ ρ 0) :=
    PureDelta0.ball_dom 1 (h1.imp (h2.imp (PureDelta0.mem 0 1)))
  obtain ⟨φ, h⟩ := ((h3.and h4).toPureFormula.and
    (hΦ.reindex (fun | 0 => 0 | 1 => 3 | _ => 4))).ex
  refine ⟨φ, fun T hT F hF G hG O hO p hp R hR hs ↦ ?_⟩
  rw [h T hT _ (env'_mem hF hG hO hp)]
  have he (S : ZFSet.{u}) : (envCons S (env' F G O p)) ∘ (fun | 0 => 0 | 1 => 3 | _ => 4) =
      env S O p := by
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | _ + 2 => rfl
  constructor
  · rintro ⟨S, -, ⟨ha, hb⟩, hc⟩
    rw [he] at hc
    have : S = R := by
      ext z
      rw [hs]
      exact ⟨ha z, fun ⟨h1, A, hA, h2, h3⟩ ↦ hb z (mem_dom.mpr ⟨A, h2⟩) h1 ⟨A, hA, h2, h3⟩⟩
    exact this ▸ hc
  · intro hc
    exact ⟨R, hR, ⟨fun z hz ↦ (hs z).mp hz, fun z _ h1 h2 ↦ (hs z).mpr ⟨h1, h2⟩⟩, by rwa [he]⟩

private theorem exists_formula_pair {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hΦ : PureFormula Φ) : ∃ φ : ZFFormula, ∀ T : Set ZFSet.{u}, IsTransitiveClass T →
      ∀ F ∈ T, ∀ F₀ ∈ T, ∀ G ∈ T, ∀ O ∈ T, ∀ c ∈ T, ZFSet.pair F₀ c ∈ T → ∀ R ∈ T, ∀ S ∈ T,
        (∀ z, z ∈ R ↔ (∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) ∧
          ∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ ∃ t ∈ A, t ∈ G) →
        (∀ z, z ∈ S ↔ (∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) ∧
          ∃ A ∈ ran F₀, ZFSet.pair z A ∈ F₀ ∧ ∃ t ∈ A, t ∈ G) →
        (Realize T φ (env' F G O (ZFSet.pair F₀ c)) ↔ Φ T (Avoid.env R S O c)) := by
  -- the assertion that `R` is the relation named by `F`
  have h (R F G O : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      (∀ z ∈ ρ R, (∃ a ∈ ρ O, ∃ b ∈ ρ O, z = ZFSet.pair a b) ∧
        ∃ A ∈ ran (ρ F), ZFSet.pair z A ∈ ρ F ∧ ∃ t ∈ A, t ∈ ρ G) ∧
      ∀ z ∈ dom (ρ F), (∃ a ∈ ρ O, ∃ b ∈ ρ O, z = ZFSet.pair a b) →
        (∃ A ∈ ran (ρ F), ZFSet.pair z A ∈ ρ F ∧ ∃ t ∈ A, t ∈ ρ G) → z ∈ ρ R) := by
    have h1 := PureDelta0.bex.{u} (O + 1) (PureDelta0.bex (O + 2) (PureDelta0.isPair 1 0 2))
    have h2 := PureDelta0.bex_ran.{u} (F + 1) ((PureDelta0.pair_mem 1 0 (F + 2)).and
      (PureDelta0.bex 0 (PureDelta0.mem 0 (G + 3))))
    exact (PureDelta0.ball R (h1.and h2)).and
      (PureDelta0.ball_dom F (h1.imp (h2.imp (PureDelta0.mem 0 (R + 1)))))
  have hs {F G O R S : ZFSet.{u}} (hS : ∀ z, z ∈ S ↔ (∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) ∧
      ∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ ∃ t ∈ A, t ∈ G) :
      ((∀ z ∈ R, (∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) ∧
        ∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ ∃ t ∈ A, t ∈ G) ∧
      ∀ z ∈ dom F, (∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) →
        (∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ ∃ t ∈ A, t ∈ G) → z ∈ R) ↔ R = S := by
    constructor
    · rintro ⟨h1, h2⟩
      ext z
      rw [hS]
      exact ⟨h1 z, fun ⟨h3, A, hA, h4, h5⟩ ↦ h2 z (mem_dom.mpr ⟨A, h4⟩) h3 ⟨A, hA, h4, h5⟩⟩
    · rintro rfl
      exact ⟨fun z hz ↦ (hS z).mp hz, fun z _ h1 h2 ↦ (hS z).mpr ⟨h1, h2⟩⟩
  -- the variables are `S, R, c, F₀, F, G, O, p`
  obtain ⟨φ, hφ⟩ := PureFormula.bex_pair 3 ((h 0 3 4 5).toPureFormula.and
    ((h 0 3 5 6).toPureFormula.and
      (hΦ.reindex (fun | 0 => 1 | 1 => 0 | 2 => 6 | _ => 2))).ex).ex
  refine ⟨φ, fun T hT F hF F₀ hF₀ G hG O hO c hc hp R hR S hS hRe hSe ↦ ?_⟩
  rw [hφ T hT _ (env'_mem hF hG hO hp)]
  have he (R S : ZFSet.{u}) : (envCons S (envCons R (envCons c (envCons F₀
      (env' F G O (ZFSet.pair F₀ c)))))) ∘ (fun | 0 => 1 | 1 => 0 | 2 => 6 | _ => 2 : ℕ → ℕ) =
      Avoid.env R S O c := by
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | 2 => rfl
    | _ + 3 => rfl
  constructor
  · rintro ⟨F₁, c₁, hpair, R', -, hR', S', -, hS', hc'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair F₀ c = ZFSet.pair F₁ c₁ from hpair)
    obtain rfl : R' = R := (hs hRe).mp hR'
    obtain rfl : S' = S := (hs hSe).mp hS'
    rwa [he] at hc'
  · intro hc'
    exact ⟨F₀, c, rfl, R, hR, (hs hRe).mpr rfl, S, hS, (hs hSe).mpr rfl, by rwa [he]⟩

private theorem mem_evalRel_iff {M : Set ZFSet.{u}} [TransitiveModel M] {F G : ZFSet.{u}}
    (hF : F ∈ fsNicePreorders M) (z : ZFSet.{u}) : z ∈ fsEvalRel M F G ↔
      (∃ a ∈ aleph1In M, ∃ b ∈ aleph1In M, z = ZFSet.pair a b) ∧
        ∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ ∃ t ∈ A, t ∈ G := by
  have hf := ((mem_funsIn (prod_mem aleph1In_mem aleph1In_mem)
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp hF).2
  have ha {z : ZFSet.{u}} (hz : z ∈ ZFSet.prod (aleph1In M) (aleph1In M)) :=
    pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hz)
  constructor
  · intro h
    obtain ⟨hz, t, ht, hG⟩ := ZFSet.mem_sep.mp h
    exact ⟨by simpa only [ZFSet.mem_prod] using hz, _, mem_ran.mpr ⟨z, ha hz⟩, ha hz, t, ht, hG⟩
  · rintro ⟨⟨a, h1, b, h2, rfl⟩, A, -, hA, t, ht, hG⟩
    have hz := ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩
    exact ZFSet.mem_sep.mpr ⟨hz, t, (isFunction_of_isFunc hf).2 _ _ _ hA (ha hz) ▸ ht, hG⟩

private def names (P F O p : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  env' (check ∅ F) (gDot P ∅) (check ∅ O) (check ∅ p)

section Stage

variable (M : CTM.{u}) {book α p : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
  (hα : α ∈ aleph2In M.carrier)

/-- The poset before stage `α` of an iteration of length `ω₂`. -/
abbrev before : ForcingPoset M.carrier :=
  fsIterPoset M.carrier book hb hbf α (ZFSet.mem_insert_of_mem _ hα)

include hb hbf hα

private theorem names_mem {F : ZFSet.{u}} (hF : F ∈ M.carrier) (hp : p ∈ M.carrier) (i : ℕ) :
    names (fsDomain M.carrier α) F (aleph1In M.carrier) p i ∈ M.carrier :=
  have h0 := empty_mem M.carrier
  env'_mem (check_mem h0 hF) (gDot_mem (before M hb hbf hα)) (check_mem h0 aleph1In_mem)
    (check_mem h0 hp) i

private theorem names_isName {F : ZFSet.{u}} : ∀ i, IsName (fsDomain M.carrier α)
    (names (fsDomain M.carrier α) F (aleph1In M.carrier) p i)
  | 0 => isName_check (before M hb hbf hα).one_mem_P _
  | 1 => isName_gDot (before M hb hbf hα).one_mem_P
  | 2 => isName_check (before M hb hbf hα).one_mem_P _
  | _ + 3 => isName_check (before M hb hbf hα).one_mem_P _

private theorem val_names {F : ZFSet.{u}} {K : Set ZFSet.{u}}
    (hK : IsGeneric (before M hb hbf hα) K) :
    val K ∘ names (fsDomain M.carrier α) F (aleph1In M.carrier) p =
      env' F (genericSet (before M hb hbf hα) K) (aleph1In M.carrier) p := by
  funext i
  match i with
  | 0 => exact val_check hK.one_mem _
  | 1 => exact val_gDot hK.toIsFilter
  | 2 => exact val_check hK.one_mem _
  | _ + 3 => exact val_check hK.one_mem _

private theorem realize_iff (φ : ZFFormula) (hp : p ∈ M.carrier) {F : ZFSet.{u}}
    (hF : F ∈ M.carrier) {K : Set ZFSet.{u}} (hK : IsGeneric (before M hb hbf hα) K) :
    Realize (M.extend _ hK).carrier φ
        (env' F (genericSet (before M hb hbf hα) K) (aleph1In M.carrier) p) ↔
      ∃ q ∈ K, UniformForces M.carrier (fsDomain M.carrier α) (fsIterLe M.carrier book α) φ q
        (names (fsDomain M.carrier α) F (aleph1In M.carrier) p) := by
  have hnm := names_mem M hb hbf hα hF hp
  rw [← val_names M hb hbf hα hK]
  refine (truth_lemma hK φ hnm (names_isName M hb hbf hα)).trans ?_
  exact exists_congr fun q ↦ and_congr_right fun hq ↦ (uniformForces_iff_forces
    (before M hb hbf hα) φ (trans (before M hb hbf hα).P_mem (hK.subset hq)) hnm).symm

private theorem realize_env {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} {φ : ZFFormula}
    (hφ : Expresses φ Φ) (hp : p ∈ M.carrier) {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier)
    {K : Set ZFSet.{u}} (hK : IsGeneric (before M hb hbf hα) K) :
    Realize (M.extend _ hK).carrier φ
        (env' F (genericSet (before M hb hbf hα) K) (aleph1In M.carrier) p) ↔
      Φ (M.extend _ hK).carrier (env (fsEvalRel M.carrier F
        (genericSet (before M hb hbf hα) K)) (aleph1In M.carrier) p) := by
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hG : genericSet (before M hb hbf hα) K ∈ (M.extend _ hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  exact hφ _ (trans (M := (M.extend _ hK).carrier)) F (hs (trans fsNicePreorders_mem hF)) _ hG _
    (hs aleph1In_mem) p (hs hp) _ (fsEvalRel_mem_ext hs hF hG) (mem_evalRel_iff hF)

private theorem truth {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} {φ : ZFFormula}
    (hφ : Expresses φ Φ)
    (hp : p ∈ M.carrier) {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (before M hb hbf hα) K) :
    Φ (M.extend _ hK).carrier (env (fsEvalRel M.carrier F (genericSet (before M hb hbf hα) K))
        (aleph1In M.carrier) p) ↔
      ∃ q ∈ K, UniformForces M.carrier (fsDomain M.carrier α) (fsIterLe M.carrier book α) φ q
        (names (fsDomain M.carrier α) F (aleph1In M.carrier) p) :=
  (realize_env M hb hbf hα hφ hp hF hK).symm.trans
    (realize_iff M hb hbf hα φ hp (trans fsNicePreorders_mem hF) hK)

private theorem mono {φ : ZFFormula} {F q r : ZFSet.{u}} (hF : F ∈ M.carrier) (hp : p ∈ M.carrier)
    (hrq : (before M hb hbf hα).Le r q)
    (h : UniformForces M.carrier (fsDomain M.carrier α) (fsIterLe M.carrier book α) φ q
      (names (fsDomain M.carrier α) F (aleph1In M.carrier) p)) :
    UniformForces M.carrier (fsDomain M.carrier α) (fsIterLe M.carrier book α) φ r
      (names (fsDomain M.carrier α) F (aleph1In M.carrier) p) := by
  have hnm := names_mem M hb hbf hα hF hp
  have hP := (before M hb hbf hα).P_mem
  exact (uniformForces_iff_forces (before M hb hbf hα) φ (trans hP hrq.mem_left) hnm).mpr
    (((uniformForces_iff_forces (before M hb hbf hα) φ (trans hP hrq.mem_right) hnm).mp h).mono hrq)

private theorem of_all_generic {φ : ZFFormula} {F : ZFSet.{u}} (hF : F ∈ M.carrier)
    (hp : p ∈ M.carrier) (h : ∀ K, IsGeneric (before M hb hbf hα) K → ∃ q ∈ K,
      UniformForces M.carrier (fsDomain M.carrier α) (fsIterLe M.carrier book α) φ q
        (names (fsDomain M.carrier α) F (aleph1In M.carrier) p)) :
    UniformForces M.carrier (fsDomain M.carrier α) (fsIterLe M.carrier book α) φ ∅
      (names (fsDomain M.carrier α) F (aleph1In M.carrier) p) := by
  have hnm := names_mem M hb hbf hα hF hp
  refine (uniformForces_iff_forces (before M hb hbf hα) φ (empty_mem M.carrier) hnm).mpr ?_
  refine Forces.of_dense (before M hb hbf hα).one_mem_P fun r hr _ ↦ ?_
  obtain ⟨K, hK, hrK⟩ := exists_generic M _ hr
  obtain ⟨q, hqK, hq⟩ := h K hK
  obtain ⟨s, hs, hsr, hsq⟩ := hK.directed hrK hqK
  exact ⟨s, hK.subset hs, hsr, (uniformForces_iff_forces (before M hb hbf hα) φ
    (trans (before M hb hbf hα).P_mem (hK.subset hs)) hnm).mp (mono M hb hbf hα hF hp hsq hq)⟩

end Stage

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem definable_forces_names (φ : ZFFormula)
    (a l q F p : ℕ) : DefinablePred M (fun ρ ↦ ρ a ∈ aleph2In M ∧
      UniformForces M (fsDomain M (ρ a)) (ρ l) φ (ρ q)
        (names (fsDomain M (ρ a)) (ρ F) (aleph1In M) (ρ p))) := by
  have h0 := empty_mem M
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hP2 : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hck := definable2_check h0
  have hD : DefinablePred M (fun ρ ↦ ρ (a + 1) ∈ aleph2In M ∧ ρ 0 = fsDomain M (ρ (a + 1))) := by
    have h1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ x ∈ dom (ρ 0), x ∈ ρ (a + 2)) :=
      PureDelta0.ball_dom 0 (PureDelta0.mem 0 (a + 3))
    refine ((DefinablePred.mem_const aleph2In_mem (a + 1)).and
      ((DefinablePred.ball ht 0 ((DefinablePred.mem_const hP2 0).and h1.toDefinablePred)).and
        (DefinablePred.ball_const ht hP2 (h1.toDefinablePred.imp
          (DefinablePred.mem hn 0 1))))).of_iff fun ρ hρ ↦ and_congr_right fun hα ↦ ?_
    have hiff (x : ZFSet.{u}) := mem_fsDomain_iff_dom_subset (p := x) (hρ (a + 1)) aleph2In_mem
      (isOrdinal_aleph2In.isTransitive _ hα)
    constructor
    · rintro ⟨h1, h2⟩
      ext x
      exact ⟨fun hx ↦ (hiff x).mpr ⟨(h1 x hx).1, (h1 x hx).2⟩,
        fun hx ↦ h2 x ((hiff x).mp hx).1 ((hiff x).mp hx).2⟩
    · intro h
      simp only [envCons_zero, envCons_succ, h]
      exact ⟨fun x hx ↦ (hiff x).mp hx, fun x hx h' ↦ (hiff x).mpr ⟨hx, h'⟩⟩
  have hΓ : DefinablePred M (fun ρ ↦ ρ 0 = gDot (ρ 1) ∅) := by
    refine ((DefinablePred.ball ht 0 (DefinablePred.bex ht 2 (DefinablePred.ex
      ((hck.reindex (fun | 0 => 1 | _ => 0)).and (PureDelta0.isPair 0 1 2).toDefinablePred)))).and
      (DefinablePred.ball ht 1 (DefinablePred.ex ((hck.reindex (fun | 0 => 1 | _ => 0)).and
        (PureDelta0.pair_mem 0 1 2).toDefinablePred)))).of_iff fun ρ hρ ↦ ?_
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
      refine ⟨fun z hz ↦ ?_, fun p hp ↦ ⟨_, check_mem h0 (ht (hρ 1) hp), rfl,
        mem_gDot.mpr ⟨p, hp, rfl⟩⟩⟩
      obtain ⟨p, hp, rfl⟩ := mem_gDot.mp hz
      exact ⟨p, hp, _, check_mem h0 (ht (hρ 1) hp), rfl, rfl⟩
  have hU := DefinablePred.uniformForces (M := M) φ 1 (l + 5) (q + 5)
    (fun | 0 => 2 | 1 => 0 | 2 => 3 | _ => 4)
  have h1 : DefinablePred M (fun ρ ↦ ρ 4 = check ∅ (ρ (p + 5)) ∧ ρ 3 = check ∅ (aleph1In M) ∧
      ρ 2 = check ∅ (ρ (F + 5)) ∧ (ρ (a + 5) ∈ aleph2In M ∧ ρ 1 = fsDomain M (ρ (a + 5))) ∧
      ρ 0 = gDot (ρ 1) ∅ ∧ UniformForces M (ρ 1) (ρ (l + 5)) φ (ρ (q + 5))
        (env' (ρ 2) (ρ 0) (ρ 3) (ρ 4))) := by
    refine (hck.reindex (fun | 0 => p + 5 | _ => 4)).and
      ((DefinablePred.eq_const (check_mem h0 aleph1In_mem) 3).and
      ((hck.reindex (fun | 0 => F + 5 | _ => 2)).and
      ((hD.reindex (fun | 0 => 1 | i + 1 => i + 5)).and (hΓ.and (hU.of_iff fun ρ _ ↦ ?_)))))
    have : (ρ ∘ (fun | 0 => 2 | 1 => 0 | 2 => 3 | _ => 4 : ℕ → ℕ)) =
        env' (ρ 2) (ρ 0) (ρ 3) (ρ 4) := by
      funext i
      match i with
      | 0 => rfl
      | 1 => rfl
      | 2 => rfl
      | _ + 3 => rfl
    rw [this]
  refine h1.ex.ex.ex.ex.ex.of_iff fun ρ hρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  constructor
  · rintro ⟨_, -, _, -, _, -, _, -, _, -, rfl, rfl, rfl, ⟨hα, rfl⟩, rfl, h⟩
    exact ⟨hα, h⟩
  · rintro ⟨hα, h⟩
    have hDM : fsDomain M (ρ a) ∈ M := fsDomain_mem (hρ a)
    let P : ForcingPoset M := {
      P := fsDomain M (ρ a)
      le := ZFSet.prod (fsDomain M (ρ a)) (fsDomain M (ρ a))
      one := ∅
      P_mem := hDM
      le_mem := prod_mem hDM hDM
      one_mem := h0
      one_mem_P := empty_mem_fsDomain (hρ a)
      le_subset := fun _ h ↦ h
      le_refl := fun _ h ↦ ZFSet.pair_mem_prod.mpr ⟨h, h⟩
      le_trans := fun _ _ _ h h' ↦ ZFSet.pair_mem_prod.mpr
        ⟨(ZFSet.pair_mem_prod.mp h).1, (ZFSet.pair_mem_prod.mp h').2⟩
      le_one := fun _ h ↦ ZFSet.pair_mem_prod.mpr ⟨h, empty_mem_fsDomain (hρ a)⟩ }
    exact ⟨_, check_mem h0 (hρ p), _, check_mem h0 aleph1In_mem, _, check_mem h0 (hρ F), _, hDM, _,
      gDot_mem P, rfl, rfl, rfl, ⟨hα, rfl⟩, rfl, h⟩

/-- Some generic filter through a poset has a member of a dense set given in the model. -/
private theorem meets {P : ForcingPoset M} {K : Set ZFSet.{u}} (hK : IsGeneric P K)
    {q : ZFSet.{u}} (hq : q ∈ K) {A : ZFSet.{u}} (hA : A ∈ M)
    (h : ∀ v ∈ P.P, P.Le v q → ∃ a ∈ A, P.Compat v a) : ∃ w ∈ K, ∃ a ∈ A, P.Le w a := by
  have hD : ZFSet.sep (fun w ↦ ∃ a ∈ A, P.Le w a) P.P ∈ M :=
    sep_mem_of_definable ((DefinablePred.bex_const trans hA (P.delta0_le 1 0).toDefinable).of_iff
      fun _ _ ↦ Iff.rfl) P.P_mem
  obtain ⟨w, hw, hD, -⟩ := hK.meets_denseBelow hq hD fun v hv hvq ↦ by
    obtain ⟨a, ha, w, hw, hwv, hwa⟩ := h v hv hvq
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, a, ha, hwa⟩, hwv⟩
  exact ⟨w, hw, (ZFSet.mem_sep.mp hD).2⟩

private theorem glue (M : CTM.{u}) {book α A f : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ aleph2In M.carrier) (hA : A ∈ antichainsIn M.carrier (before M hb hbf hα))
    (hm : ∀ u ∈ (before M hb hbf hα).P, ∃ q ∈ A, (before M hb hbf hα).Compat u q)
    (hf : f ∈ M.carrier) (hff : ZFSet.IsFunc A (fsNicePreorders M.carrier) f) :
    ∃ F ∈ fsNicePreorders M.carrier, ∀ K, IsGeneric (before M hb hbf hα) K → ∃ q ∈ K, q ∈ A ∧
      fsEvalRel M.carrier F (genericSet (before M hb hbf hα) K) =
        fsEvalRel M.carrier (apply f q) (genericSet (before M hb hbf hα) K) := by
  let P := before M hb hbf hα
  obtain ⟨hAM, hAa⟩ := (mem_antichainsIn P).mp hA
  obtain ⟨F, hF, hg⟩ := b3_stage7b_glue_antichain hb hbf hα
    (fsIter_hasCCC M hb hbf α (ZFSet.mem_insert_of_mem _ hα)) hAM hf hff
  refine ⟨F, hF, fun K hK ↦ ?_⟩
  obtain ⟨w, hw, q, hq, hwq⟩ := meets hK hK.one_mem hAM fun v hv _ ↦ hm v hv
  have hqK : q ∈ K := hK.upward hw (hAa.1 hq) hwq
  refine ⟨q, hqK, hq, ZFSet.ext fun z ↦ ?_⟩
  simp only [fsEvalRel, ZFSet.mem_sep]
  refine and_congr_right fun hz ↦ ?_
  obtain ⟨hFz, h1, h2⟩ := hg z hz
  constructor
  · rintro ⟨r, hr, hrK⟩
    have hrK := (mem_genericSet hK.subset).mp hrK
    obtain ⟨q', hq', hrq, t, ht, htP, hrt⟩ := h1 r hr
    have hqq : q' = q := by
      by_contra hne
      obtain ⟨v, hv, h3, h4⟩ := hK.directed (hK.upward hrK (hAa.1 hq') hrq) hqK
      exact hAa.2 q' hq' q hq hne ⟨v, hK.subset hv, h3, h4⟩
    exact ⟨t, hqq ▸ ht, (mem_genericSet hK.subset).mpr (hK.upward hrK htP hrt)⟩
  · rintro ⟨t, ht, htK⟩
    have htK := (mem_genericSet hK.subset).mp htK
    obtain ⟨v, hv, hvq, hvt⟩ := hK.directed hqK htK
    obtain ⟨w, hw, a, ha, hwa⟩ := meets hK hv ((mem_antichainsIn P).mp hFz).1 fun u hu huv ↦
      h2 u hu ⟨q, hq, P.le_trans huv hvq, t, ht, hK.subset htK, P.le_trans huv hvt⟩
    exact ⟨a, ha, (mem_genericSet hK.subset).mpr
      (hK.upward hw (((mem_antichainsIn P).mp hFz).2.1 ha) hwa)⟩

/-- A definable relation between a pair of objects and a member of a fixed set can be made
functional. -/
private theorem exists_choice {B b₀ : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hB : B ∈ M) (h0 : b₀ ∈ B) (hP : Definable3 M P) :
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

/-- The name with the empty values is a nice name. -/
theorem empty_nice : ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) {∅} ∈
    fsNicePreorders M := by
  have h1 := prod_mem (aleph1In_mem (M := M)) aleph1In_mem
  have hP2 : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have h0 := empty_mem M
  refine (mem_funsIn h1 (cntSubsetsIn_mem hP2)).mpr
    ⟨prod_mem h1 (singleton_mem h0), fun z hz ↦ ?_, fun z hz ↦ ?_⟩
  · obtain ⟨x, hx, A, hA, rfl⟩ := ZFSet.mem_prod.mp hz
    rw [ZFSet.mem_singleton.mp hA]
    exact ZFSet.pair_mem_prod.mpr ⟨hx, (mem_cntSubsetsIn hP2).mpr ⟨h0,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim, isCountableIn_of_isFiniteIn h0 isFiniteIn_empty⟩⟩
  · exact ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩,
      fun A hA ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hA).2⟩

/-- The condition `q` forces the relation named by `F` to have the property. -/
private def Loc (M : Set ZFSet.{u}) [TransitiveModel M] (φ : ZFFormula) (p α le q F : ZFSet.{u}) :
    Prop :=
  α ∈ aleph2In M ∧ UniformForces M (fsDomain M α) le φ q
    (names (fsDomain M α) F (aleph1In M) p)

private theorem definable_loc (φ : ZFFormula) {p : ZFSet.{u}} (hp : p ∈ M) (a l q F : ℕ) :
    DefinablePred M (fun ρ ↦ Loc M φ p (ρ a) (ρ l) (ρ q) (ρ F)) :=
  ((definable_forces_names φ (a + 1) (l + 1) (q + 1) (F + 1) 0).spec hp).of_iff fun _ _ ↦ Iff.rfl

private theorem exists_loc_of_realize (M : CTM.{u}) (φ : ZFFormula)
    {p book α : ZFSet.{u}} (hp : p ∈ M.carrier) (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ aleph2In M.carrier)
    {Q : ∀ K, IsGeneric (before M hb hbf hα) K → ZFSet.{u} → Prop}
    (hφ : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (before M hb hbf hα) K),
      ∀ F ∈ fsNicePreorders M.carrier, (Realize (M.extend _ hK).carrier φ
        (env' F (genericSet (before M hb hbf hα) K) (aleph1In M.carrier) p) ↔
          Q K hK (fsEvalRel M.carrier F (genericSet (before M hb hbf hα) K))))
    (hex : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (before M hb hbf hα) K),
      ∃ R ∈ (M.extend _ hK).carrier,
        R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧ Q K hK R) :
    ∃ F ∈ fsNicePreorders M.carrier, Loc M.carrier φ p α (fsIterLe M.carrier book α) ∅ F := by
  let P := before M hb hbf hα
  have hPM : P.P ∈ M.carrier := P.P_mem
  let D := ZFSet.sep (fun q ↦ ∃ F ∈ fsNicePreorders M.carrier,
    Loc M.carrier φ p α (fsIterLe M.carrier book α) q F) P.P
  have hq (F : ℕ) (q : ℕ) : DefinablePred M.carrier (fun ρ ↦
      Loc M.carrier φ p α (fsIterLe M.carrier book α) (ρ q) (ρ F)) :=
    (((definable_loc φ hp 0 1 (q + 2) (F + 2)).spec (trans aleph2In_mem hα)).spec P.le_mem).of_iff
      fun _ _ ↦ Iff.rfl
  have hD : D ∈ M.carrier := sep_mem_of_definable (DefinablePred.of_iff
    (DefinablePred.bex_const trans fsNicePreorders_mem (hq 0 1)) fun _ _ ↦ Iff.rfl) hPM
  have hDd : P.IsDense D := by
    intro v hv
    obtain ⟨K, hK, hvK⟩ := exists_generic M P hv
    obtain ⟨R, hR, hRs, hΦR⟩ := hex K hK
    obtain ⟨F, hF, -, hFR⟩ := b3_exists_fsNicePreorder_of_subset M hb hbf
      (ZFSet.mem_insert_of_mem _ hα) hK hR hRs
    obtain ⟨q, hqK, h⟩ := (realize_iff M hb hbf hα φ hp (trans fsNicePreorders_mem hF) hK).mp
      ((hφ K hK F hF).mpr (hFR.symm ▸ hΦR))
    obtain ⟨r, hr, hrv, hrq⟩ := hK.directed hvK hqK
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hK.subset hr, F, hF, hα,
      mono M hb hbf hα (trans fsNicePreorders_mem hF) hp hrq h⟩, hrv⟩
  obtain ⟨A, hA, hAD, hAm⟩ := exists_max_antichain_in_subset P hD ZFSet.sep_subset
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable ((mem_antichainsIn P).mp hA).1
    fsNicePreorders_mem
    (P := fun q F ↦ Loc M.carrier φ p α (fsIterLe M.carrier book α) q F) (hq 1 0)
    fun q hq ↦ (ZFSet.mem_sep.mp (hAD hq)).2
  obtain ⟨F, hF, hg⟩ := glue M hb hbf hα hA (fun v hv ↦ by
    obtain ⟨d, hd, hdv⟩ := hDd v hv
    obtain ⟨q, hqA, w, hw, hwd, hwq⟩ := hAm d hd
    exact ⟨q, hqA, w, hw, P.le_trans hwd hdv, hwq⟩) hf hff
  refine ⟨F, hF, hα, of_all_generic M hb hbf hα (trans fsNicePreorders_mem hF) hp fun K hK ↦ ?_⟩
  obtain ⟨q, hqK, hqA, he⟩ := hg K hK
  have hfq := apply_mem_codomain hff hqA
  refine (realize_iff M hb hbf hα φ hp (trans fsNicePreorders_mem hF) hK).mp ?_
  rw [hφ K hK F hF, he, ← hφ K hK _ hfq]
  exact (realize_iff M hb hbf hα φ hp (trans fsNicePreorders_mem hfq) hK).mpr
    ⟨q, hqK, (hfs q hqA).2⟩

private theorem exists_loc (M : CTM.{u}) {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    {φ : ZFFormula} (hφ : Expresses φ Φ)
    {p book α : ZFSet.{u}} (hp : p ∈ M.carrier) (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ aleph2In M.carrier)
    (hex : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (before M hb hbf hα) K),
      ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        Φ (M.extend _ hK).carrier (env R (aleph1In M.carrier) p)) :
    ∃ F ∈ fsNicePreorders M.carrier, Loc M.carrier φ p α (fsIterLe M.carrier book α) ∅ F :=
  exists_loc_of_realize M φ hp hb hbf hα
    (Q := fun _ hK R ↦ Φ (M.extend _ hK).carrier (env R (aleph1In M.carrier) p))
    (fun _ hK _ hF ↦ realize_env M hb hbf hα hφ hp hF hK) hex

/-- The members of `K` force the formula exactly if it holds in each extension. -/
private theorem loc_iff_realize (M : CTM.{u}) {φ : ZFFormula} {book p F α : ZFSet.{u}}
    (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book) (hp : p ∈ M.carrier)
    (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier) :
    Loc M.carrier φ p α (fsIterLe M.carrier book α) ∅ F ↔
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (before M hb hbf hα) K),
        Realize (M.extend _ hK).carrier φ
          (env' F (genericSet (before M hb hbf hα) K) (aleph1In M.carrier) p) :=
  have hFM := trans fsNicePreorders_mem hF
  ⟨fun h _ hK ↦ (realize_iff M hb hbf hα φ hp hFM hK).mpr ⟨∅, hK.one_mem, h.2⟩,
    fun h ↦ ⟨hα, of_all_generic M hb hbf hα hFM hp
      fun K hK ↦ (realize_iff M hb hbf hα φ hp hFM hK).mp (h K hK)⟩⟩

private theorem definable_loc_pair (φ : ZFFormula) {c : ZFSet.{u}} (hc : c ∈ M) (a l F F₀ : ℕ) :
    DefinablePred M (fun ρ ↦ Loc M φ (ZFSet.pair (ρ F₀) c) (ρ a) (ρ l) ∅ (ρ F)) := by
  -- the variables of the first part are the empty set, the pair, `c`, and the given ones
  have h := ((definable_forces_names (M := M) φ (a + 3) (l + 3) 0 (F + 3) 1).and
    ((DefinablePred.eq_const hc 2).and (PureDelta0.isPair (F₀ + 3) 2 1).toDefinablePred)).spec
      (empty_mem M)
  refine h.ex.ex.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ⟨c, hc, _, pair_mem (hρ F₀) hc, h, rfl, rfl⟩⟩
  rintro ⟨c', -, p, -, h, h1, h2⟩
  have h1 : c' = c := h1
  have h2 : p = ZFSet.pair (ρ F₀) c' := h2
  exact (h2.trans (h1 ▸ rfl) : p = ZFSet.pair (ρ F₀) c) ▸ h

/-- If every stage of every finite support iteration of length `ω₂` has a relation on `ω₁` with
the first-order property `Φ`, then some iteration has iterands with property `Φ` throughout. -/
theorem exists_book (M : CTM.{u}) {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hΦ : PureFormula Φ) {p : ZFSet.{u}} (hp : p ∈ M.carrier)
    (hex : ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
      (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (before M hb hbf hα) K), ∃ R ∈ (M.extend _ hK).carrier,
        R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        Φ (M.extend _ hK).carrier (env R (aleph1In M.carrier) p)) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book),
      ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
        (hK : IsGeneric (before M hb hbf hα) K), Φ (M.extend _ hK).carrier
          (env (fsEvalRel M.carrier (apply book α) (genericSet (before M hb hbf hα) K))
            (aleph1In M.carrier) p) := by
  obtain ⟨φ, hφ⟩ := exists_formula hΦ
  have hGood : Definable3 M.carrier (fun α le F ↦ Loc M.carrier φ p α le ∅ F) :=
    ((definable_loc φ hp 1 2 0 3).spec (empty_mem M.carrier)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨C, hC, hu, hs⟩ := exists_choice (M := M.carrier) fsNicePreorders_mem empty_nice hGood
  obtain ⟨book, hb, hbf, hbC⟩ := b3_exists_dynamic_fsBook hC hu
  refine ⟨book, hb, hbf, fun α hα K hK ↦ ?_⟩
  have hbα := apply_mem_codomain hbf hα
  refine (truth M hb hbf hα hφ hp hbα hK).mpr ⟨∅, hK.one_mem,
    (hs _ _ _ (hbC α hα) (exists_loc M hφ hp hb hbf hα (hex book hb hbf α hα))).2⟩

section Always

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- The relation named by `F` has property `Φ` in every generic extension by stage `α`. -/
@[expose] def Always (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (p F : ZFSet.{u})
    {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) : Prop :=
  ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (before M hb hbf hα) K), Φ (M.extend _ hK).carrier
    (env (fsEvalRel M.carrier F (genericSet (before M hb hbf hα) K)) (aleph1In M.carrier) p)

private theorem loc_iff {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} {φ : ZFFormula}
    (hφ : Expresses φ Φ)
    {p F α : ZFSet.{u}} (hp : p ∈ M.carrier) (hF : F ∈ fsNicePreorders M.carrier)
    (hα : α ∈ aleph2In M.carrier) :
    Loc M.carrier φ p α (fsIterLe M.carrier book α) ∅ F ↔ Always M hb hbf Φ p F hα :=
  (loc_iff_realize M hb hbf hp hF hα).trans
    (forall₂_congr fun _ hK ↦ realize_env M hb hbf hα hφ hp hF hK)

end Always

end FSBook

end TopologyByExample.Forcing
