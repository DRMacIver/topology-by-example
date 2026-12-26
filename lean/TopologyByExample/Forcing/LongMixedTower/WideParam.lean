/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.WideBook
public import TopologyByExample.Forcing.HechlerQSet.Poset
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.CompactnessFails.WideRecursion
import all TopologyByExample.Forcing.CompactnessFails.WideBook
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerQSet.Poset

/-!
# Iterations whose iterands depend on listed names

Let `raw` be a sequence of names for relations on `W`, and let `Φ` be a first-order property of
pairs of relations on `W`. Suppose that each stage with ccc iterands has a relation which has the
property `Φ` together with the relation named by the entry of `raw` at that stage, and that iterands
with this property are ccc. Then some iteration has such an iterand at every stage.

The proofs are adapted from `TopologyByExample.Forcing.CompactnessFails.WideBook` and
`TopologyByExample.Forcing.HechlerQSet.Book`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

namespace Frame

private theorem exists_formula_param {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hΦ : PureFormula Φ) : ∃ φ : ZFFormula, ∀ T : Set ZFSet.{u}, IsTransitiveClass T →
      ∀ F ∈ T, ∀ G ∈ T, ∀ O ∈ T, ∀ a ∈ T, ∀ raw c, ZFSet.pair raw c ∈ T →
        IsFunction raw → ∀ F₀ ∈ T, ZFSet.pair a F₀ ∈ raw → ∀ R ∈ T, ∀ S ∈ T,
        (∀ z, z ∈ R ↔ (∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) ∧
          ∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ ∃ t ∈ A, t ∈ G) →
        (∀ z, z ∈ S ↔ (∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) ∧
          ∃ A ∈ ran F₀, ZFSet.pair z A ∈ F₀ ∧ ∃ t ∈ A, t ∈ G) →
        (Realize T φ (env' F G O (ZFSet.pair raw c) a) ↔ Φ T (Avoid.env R S O c)) := by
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
  -- the variables are `S, R, F₀, c, raw, F, G, O, p, a`
  obtain ⟨φ, hφ⟩ := PureFormula.bex_pair 3 (PureFormula.ex
    ((PureDelta0.pair_mem 7 0 2).toPureFormula.and
      (PureFormula.ex ((h 0 4 5 6).toPureFormula.and
        (PureFormula.ex ((h 0 2 6 7).toPureFormula.and
          (hΦ.reindex (fun | 0 => 1 | 1 => 0 | 2 => 7 | _ => 3))))))))
  refine ⟨φ, fun T hT F hF G hG O hO a ha raw c hp hrf F₀ hF₀T hF₀ R hR S hS hRe hSe ↦ ?_⟩
  rw [hφ T hT _ (env'_mem hF hG hO hp ha)]
  have he (R S : ZFSet.{u}) : (envCons S (envCons R (envCons F₀ (envCons c (envCons raw
      (env' F G O (ZFSet.pair raw c) a)))))) ∘
        (fun | 0 => 1 | 1 => 0 | 2 => 7 | _ => 3 : ℕ → ℕ) = Avoid.env R S O c := by
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | 2 => rfl
    | _ + 3 => rfl
  constructor
  · rintro ⟨raw₁, c₁, hpair, F₁, -, hF₁, R', -, hR', S', -, hS', hc'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair raw c = ZFSet.pair raw₁ c₁ from hpair)
    obtain rfl : F₁ = F₀ := hrf.2 _ _ _ hF₁ hF₀
    obtain rfl : R' = R := (hs hRe).mp hR'
    obtain rfl : S' = S := (hs hSe).mp hS'
    rwa [he] at hc'
  · intro hc'
    exact ⟨raw, c, rfl, F₀, hF₀T, hF₀, R, hR, (hs hRe).mpr rfl, S, hS, (hs hSe).mpr rfl, by
      rwa [he]⟩

section CTM

variable {M : CTM.{u}} (I : Frame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc I.L I.names book)

section Names

variable {α p : ZFSet.{u}} (hα : α ∈ I.L)

private theorem realize_iff (φ : ZFFormula) (hp : p ∈ M.carrier) {F : ZFSet.{u}}
    (hF : F ∈ M.carrier) {K : Set ZFSet.{u}} (hK : IsGeneric (I.before hb hbf hα) K) :
    Realize (M.extend _ hK).carrier φ (env' F (genericSet (I.before hb hbf hα) K) I.W p α) ↔
      ∃ q ∈ K, UniformForces M.carrier (I.conds α) (I.le book α) φ q
        (fnames (I.conds α) F I.W p α) := by
  have hnm := I.fnames_mem hb hbf hα hF hp
  rw [← I.val_fnames hb hbf hα hK]
  refine (truth_lemma hK φ hnm (I.fnames_isName hb hbf hα)).trans ?_
  exact exists_congr fun q ↦ and_congr_right fun hq ↦ (uniformForces_iff_forces
    (I.before hb hbf hα) φ (trans (I.before hb hbf hα).P_mem (hK.subset hq)) hnm).symm

private theorem exists_loc_of_realize (φ : ZFFormula)
    {Q : ∀ K, IsGeneric (I.before hb hbf hα) K → ZFSet.{u} → Prop}
    (hφ : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K), ∀ F ∈ I.names,
      (Realize (M.extend _ hK).carrier φ (env' F (genericSet (I.before hb hbf hα) K) I.W p α) ↔
          Q K hK (I.eval F (genericSet (I.before hb hbf hα) K))))
    (hc : HasCCC M.carrier (I.before hb hbf hα)) (hp : p ∈ M.carrier)
    (hex : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
      ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod I.W I.W ∧ Q K hK R) :
    ∃ F ∈ I.names, I.Loc φ p α (I.le book α) ∅ F := by
  let P := I.before hb hbf hα
  have hPM : P.P ∈ M.carrier := P.P_mem
  let D := ZFSet.sep (fun q ↦ ∃ F ∈ I.names,
    I.Loc φ p α (I.le book α) q F) P.P
  have hq (F : ℕ) (q : ℕ) : DefinablePred M.carrier (fun ρ ↦
      I.Loc φ p α (I.le book α) (ρ q) (ρ F)) :=
    (((I.definable_loc φ hp 0 1 (q + 2) (F + 2)).spec (trans I.L_mem hα)).spec P.le_mem).of_iff
      fun _ _ ↦ Iff.rfl
  have hD : D ∈ M.carrier := sep_mem_of_definable (DefinablePred.of_iff
    (DefinablePred.bex_const trans I.names_mem (hq 0 1)) fun _ _ ↦ Iff.rfl) hPM
  have hDd : P.IsDense D := by
    intro v hv
    obtain ⟨K, hK, hvK⟩ := exists_generic M P hv
    obtain ⟨R, hR, hRs, hΦR⟩ := hex K hK
    obtain ⟨F, hF, -, hFR⟩ := I.exists_name_of_subset hb hbf
      (ZFSet.mem_insert_of_mem _ hα) hc hK hR hRs
    obtain ⟨q, hqK, h⟩ := (I.realize_iff hb hbf hα φ hp (trans I.names_mem hF) hK).mp
      ((hφ K hK F hF).mpr (hFR.symm ▸ hΦR))
    obtain ⟨r, hr, hrv, hrq⟩ := hK.directed hvK hqK
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hK.subset hr, F, hF, hα,
      I.mono hb hbf hα (trans I.names_mem hF) hp hrq h⟩, hrv⟩
  obtain ⟨A, hA, hAD, hAm⟩ := exists_max_antichain_in_subset P hD ZFSet.sep_subset
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable ((mem_antichainsIn P).mp hA).1
    I.names_mem
    (P := fun q F ↦ I.Loc φ p α (I.le book α) q F) (hq 1 0)
    fun q hq ↦ (ZFSet.mem_sep.mp (hAD hq)).2
  obtain ⟨F, hF, hg⟩ := I.glue hb hbf hα hc hA (fun v hv ↦ by
    obtain ⟨d, hd, hdv⟩ := hDd v hv
    obtain ⟨q, hqA, w, hw, hwd, hwq⟩ := hAm d hd
    exact ⟨q, hqA, w, hw, P.le_trans hwd hdv, hwq⟩) hf hff
  refine ⟨F, hF, hα, I.of_all_generic hb hbf hα (trans I.names_mem hF) hp fun K hK ↦ ?_⟩
  obtain ⟨q, hqK, hqA, he⟩ := hg K hK
  have hfq := apply_mem_codomain hff hqA
  refine (I.realize_iff hb hbf hα φ hp (trans I.names_mem hF) hK).mp ?_
  rw [hφ K hK F hF, he, ← hφ K hK _ hfq]
  exact (I.realize_iff hb hbf hα φ hp (trans I.names_mem hfq) hK).mpr ⟨q, hqK, (hfs q hqA).2⟩

end Names

/-- Suppose that every stage with ccc iterands has a relation on `W` with the first-order property
`Φ`, which may depend on the relation named by the entry of `raw` at that stage, and that iterands
with this property are ccc. Then some iteration has iterands with this property throughout. -/
theorem exists_param_book {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΦ : PureFormula Φ)
    {c raw : ZFSet.{u}} (hc : c ∈ M.carrier) (hr : raw ∈ M.carrier)
    (hrf : ZFSet.IsFunc I.L I.names raw)
    (hccc : ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
      (α : ZFSet.{u}) (hα : α ∈ I.L), HasCCC M.carrier (I.before hb hbf hα) →
      (∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
        Φ (M.extend _ hK).carrier (Avoid.env
          (I.eval (apply book α) (genericSet (I.before hb hbf hα) K))
          (I.eval (apply raw α) (genericSet (I.before hb hbf hα) K)) I.W c)) →
      I.StageCCC hb hbf (pointPoset M.carrier) hα)
    (hex : ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
      (α : ZFSet.{u}) (hα : α ∈ I.L), HasCCC M.carrier (I.before hb hbf hα) →
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
        ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod I.W I.W ∧
          Φ (M.extend _ hK).carrier (Avoid.env R
            (I.eval (apply raw α) (genericSet (I.before hb hbf hα) K)) I.W c)) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book),
      ∀ (α : ZFSet.{u}) (hα : α ∈ I.L), HasCCC M.carrier (I.before hb hbf hα) ∧
        ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
          Φ (M.extend _ hK).carrier (Avoid.env
            (I.eval (apply book α) (genericSet (I.before hb hbf hα) K))
            (I.eval (apply raw α) (genericSet (I.before hb hbf hα) K)) I.W c) := by
  obtain ⟨φ, hφ⟩ := exists_formula_param hΦ
  have hp : ZFSet.pair raw c ∈ M.carrier := pair_mem hr hc
  have hGood : Definable3 M.carrier (fun α le F ↦ I.Loc φ (ZFSet.pair raw c) α le ∅ F) :=
    ((I.definable_loc φ hp 1 2 0 3).spec (empty_mem M.carrier)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨C, hC, hu, hs⟩ := FSBook.exists_choice (M := M.carrier) I.names_mem I.empty_nice hGood
  obtain ⟨book, hb, hbf, hbC⟩ := I.exists_dynamic_book I.empty_nice hC
    fun α hα l hl ↦ hu α (trans I.L_mem hα) l hl
  have key (α : ZFSet.{u}) (hα : α ∈ I.L) (K : Set ZFSet.{u})
      (hK : IsGeneric (I.before hb hbf hα) K) (F : ZFSet.{u}) (hF : F ∈ I.names) :
      Realize (M.extend _ hK).carrier φ
        (env' F (genericSet (I.before hb hbf hα) K) I.W (ZFSet.pair raw c) α) ↔
      Φ (M.extend _ hK).carrier (Avoid.env (I.eval F (genericSet (I.before hb hbf hα) K))
        (I.eval (apply raw α) (genericSet (I.before hb hbf hα) K)) I.W c) := by
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hG : genericSet (I.before hb hbf hα) K ∈ (M.extend _ hK).carrier :=
      genericSet_mem_genericExtension _ hK.toIsFilter
    have hF₀ := apply_mem_codomain hrf hα
    have hE {F : ZFSet.{u}} (hF : F ∈ I.names) :=
      I.eval_mem_ext (N := (M.extend _ hK).carrier) hs hF hG
    exact hφ _ (trans (M := (M.extend _ hK).carrier)) F (hs (trans I.names_mem hF)) _ hG _
      (hs I.W_mem) α (hs (trans I.L_mem hα)) raw c (hs hp) (isFunction_of_isFunc hrf) _
      (hs (trans I.names_mem hF₀)) (pair_apply_mem (isFunction_of_isFunc hrf)
        ((dom_eq_of_isFunc hrf).symm ▸ hα)) _ (hE hF) _ (hE hF₀)
      (I.mem_evalRel_iff hF) (I.mem_evalRel_iff hF₀)
  refine ⟨book, hb, hbf, fun α ↦ ?_⟩
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  intro hα
  have hc : HasCCC M.carrier (I.before hb hbf hα) :=
    I.ccc hb hbf α _ fun β hβ hβα ↦ hccc book hb hbf β hβ (ih β hβα hβ).1 (ih β hβα hβ).2
  refine ⟨hc, fun K hK ↦ ?_⟩
  have hbα := apply_mem_codomain hbf hα
  exact (key α hα K hK _ hbα).mp ((I.realize_iff hb hbf hα φ hp (trans I.names_mem hbα) hK).mpr
    ⟨∅, hK.one_mem, (hs _ _ _ (hbC α hα) (I.exists_loc_of_realize hb hbf hα φ
      (fun K hK F hF ↦ key α hα K hK F hF) hc hp (hex book hb hbf α hα hc))).2⟩)

end CTM

end Frame

end TopologyByExample.Forcing
