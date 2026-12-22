/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Poset
public import TopologyByExample.Forcing.HechlerSouslin.Book
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.HechlerSouslin.Book
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Iterations whose iterands depend on a listed relation

Let `B` be a sequence of sets of natural numbers. For each relation `S` on `ω₁` there is a poset
which avoids the ideal given by `B` and `S`. Under GCH there is a finite support iteration of length
`ω₂` which uses the poset for each relation `S` in the final model, computed in the model of the
stage at which it is used. The iteration also uses Hechler forcing cofinally often, and each name
which has a given first-order property at all late stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

namespace FSBook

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

section Stage

variable (M : CTM.{u}) {book α p : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
  (hα : α ∈ aleph2In M.carrier)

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

end Stage

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem definable_forces_names_var (φ : ZFFormula)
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
  have h := ((definable_forces_names_var (M := M) φ (a + 3) (l + 3) 0 (F + 3) 1).and
    ((DefinablePred.eq_const hc 2).and (PureDelta0.isPair (F₀ + 3) 2 1).toDefinablePred)).spec
      (empty_mem M)
  refine h.ex.ex.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ⟨c, hc, _, pair_mem (hρ F₀) hc, h, rfl, rfl⟩⟩
  rintro ⟨c', -, p, -, h, h1, h2⟩
  have h1 : c' = c := h1
  have h2 : p = ZFSet.pair (ρ F₀) c' := h2
  exact (h2.trans (h1 ▸ rfl) : p = ZFSet.pair (ρ F₀) c) ▸ h

end FSBook

namespace Avoid

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- In every generic extension by stage `α` the name `F` denotes a copy of the poset which avoids
the ideal given by `B` and the relation named by `F₀`. -/
@[expose] def AlwaysCopy (B F₀ F : ZFSet.{u}) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    Prop :=
  ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
    ∃ e ∈ (M.extend _ hK).carrier, IsCopy (small (M.extend _ hK).carrier B
        (fsEvalRel M.carrier F₀ (genericSet (FSBook.before M hb hbf hα) K)))
      (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K)) (aleph1In M.carrier) e

private theorem exists_copy (hCH : CHIn M.carrier) {B S α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (FSBook.before M hb hbf hα) K) (hB : B ∈ (M.extend _ hK).carrier)
    (hS : S ∈ (M.extend _ hK).carrier) :
    ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      ∃ e ∈ (M.extend _ hK).carrier,
        IsCopy (small (M.extend _ hK).carrier B S) R (aleph1In M.carrier) e := by
  have hccc := fsIter_hasCCC M hb hbf α (ZFSet.mem_insert_of_mem _ hα)
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hK
  have hCH' : CHIn (M.extend _ hK).carrier := by
    have := b3_ch_ccc_powerset_omega_bound M _ hccc aleph1In_mem omega_subset_aleph1In
      (b3_hasInjectionIn_funsIn_omega_aleph1_of_ch hCH) (b3_hasInjectionIn_fsDomain_aleph1 hα) hK
    change HasInjectionIn _ (powersetIn _ ZFSet.omega) (aleph1In _)
    rwa [h1]
  obtain ⟨R, hR, hRs, h⟩ := exists_isCopy hCH' hB hS
  rw [h1] at hRs h
  exact ⟨R, hR, hRs, h⟩

/-- A name for copies of the poset is good, and its values are σ-centred. -/
theorem AlwaysCopy.stageGood {B F₀ F α : ZFSet.{u}} {hα : α ∈ aleph2In M.carrier}
    (hB : B ∈ M.carrier) (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
    (hF : F ∈ fsNicePreorders M.carrier) (hc : AlwaysCopy M hb hbf B F₀ F hα) :
    ∃ hG : FSStageGood M.carrier α (fsIterLe M.carrier book α) F,
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
        IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf
          (ZFSet.mem_insert_of_mem _ hα) hF hG.1 hK) := by
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F := by
    refine (fsIter_isPreorder_iff M hb hbf hα' hF).mpr fun K hK ↦ ?_
    obtain ⟨e, he, hc⟩ := hc K hK
    refine ⟨fun ξ hξ ↦ hc.refl hξ, fun ξ hξ ↦ hc.le_zero hξ, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact hc.trans hξ hη (mem_fsEvalRel.mp h2).2.1 h1 h2
  have hs (K) (hK : IsGeneric (FSBook.before M hb hbf hα) K) :
      IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf hα' hF hpre hK) := by
    obtain ⟨e, he, hc⟩ := hc K hK
    have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    exact hc.isSigmaCentredIn (hsub hB) (fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub hF₀
      (genericSet_mem_genericExtension _ hK.toIsFilter)) rfl rfl he
  exact ⟨⟨hpre, (fsIter_isCCC_iff M hb hbf hα' hF hpre (fsIter_hasCCC M hb hbf α hα')).mpr
    fun K hK ↦ isSigmaCentredIn_implies_hasCCC _ (hs K hK)⟩, hs⟩

/-- Under GCH, for each first-order property `Ψ` of relations on `ω₁` which fails for the empty
relation, there is an iteration whose iterands have property `Ψ`, or are copies of Hechler forcing,
or copies of a poset which avoids the ideal given by `B` and some relation. Each of the three kinds
is used cofinally often: the first for each name which has property `Ψ` at all late stages, and the
last for each nontrivial name which does not. -/
theorem exists_mixed_book (hGCH : GCHIn M.carrier) (hCH : CHIn M.carrier)
    {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΨ : PureFormula Ψ) {p B : ZFSet.{u}}
    (hp : p ∈ M.carrier) (h0 : ∀ T O, ¬ Ψ T (FSBook.env ∅ O p)) (hB : B ∈ M.carrier) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book),
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
        FSBook.Always M hb hbf Ψ p (apply book α) hα ∨
          Hechler.AlwaysCopy M hb hbf (apply book α) hα ∨
          ∃ F₀ ∈ fsNicePreorders M.carrier, AlwaysCopy M hb hbf B F₀ (apply book α) hα) ∧
      (∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          FSBook.Always M hb hbf Ψ p F hα) →
        ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F) ∧
      (∀ α₀ ∈ aleph2In M.carrier, ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
        Hechler.AlwaysCopy M hb hbf (apply book α) hα) ∧
      ∀ F₀ ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          ¬ FSBook.Always M hb hbf Ψ p F₀ hα ∧ ∃ K, IsGeneric (FSBook.before M hb hbf hα) K ∧
            fsEvalRel M.carrier F₀ (genericSet (FSBook.before M hb hbf hα) K) ≠ ∅) →
        ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
          AlwaysCopy M hb hbf B F₀ (apply book α) hα := by
  obtain ⟨raw, hr, hrf, hrh⟩ := exists_fsBookkeeping_of_gch (M := M.carrier) hGCH
  obtain ⟨Φ, hΦ, hspec⟩ := Hechler.exists_property.{u}
  obtain ⟨Θ, hΘ, hspecΘ⟩ := exists_property.{u}
  obtain ⟨φ, hφ⟩ := FSBook.exists_formula hΦ
  obtain ⟨ψ, hψ⟩ := FSBook.exists_formula hΨ
  obtain ⟨θ, hθ⟩ := FSBook.exists_formula_pair hΘ
  have hri := isFunction_of_isFunc hrf
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  have hFSM : Hechler.FS.{u} ∈ M.carrier := Hechler.FS_mem
  have hbad : b3FBad M.carrier ∈ fsNicePreorders M.carrier := b3FBad_mem_fsNicePreorders
  let c := ZFSet.pair Hechler.FS B
  have hcM : c ∈ M.carrier := pair_mem hFSM hB
  let L₁ (α l F : ZFSet.{u}) := FSBook.Loc M.carrier ψ p α l ∅ F
  let L₂ (α l F : ZFSet.{u}) := FSBook.Loc M.carrier φ Hechler.FS α l ∅ F
  let L₃ (α l F₀ F : ZFSet.{u}) := FSBook.Loc M.carrier θ (ZFSet.pair F₀ c) α l ∅ F
  let P (α l F : ZFSet.{u}) := ∃ F₀ ∈ fsNicePreorders M.carrier, ZFSet.pair α F₀ ∈ raw ∧
    ((L₁ α l F₀ ∧ F = F₀) ∨ (¬ L₁ α l F₀ ∧ ((F₀ = b3FBad M.carrier ∧ L₂ α l F) ∨
      (F₀ ≠ b3FBad M.carrier ∧ L₃ α l F₀ F))))
  have hP : Definable3 M.carrier P := by
    -- the variables are `F₀, α, l, F`
    have h₁ := (FSBook.definable_loc (M := M.carrier) ψ hp 2 3 0 1).spec (empty_mem M.carrier)
    have h₂ := (FSBook.definable_loc (M := M.carrier) φ hFSM 2 3 0 4).spec (empty_mem M.carrier)
    have h₃ := FSBook.definable_loc_pair (M := M.carrier) θ hcM 1 2 3 0
    exact (DefinablePred.bex_const trans hNM
      ((Delta0Pred.pair_mem_const trans nonempty hr 1 0).toDefinable.and
        ((h₁.and (DefinablePred.eq nonempty 3 0)).or (h₁.not.and
          (((DefinablePred.eq_const (trans hNM hbad) 0).and h₂).or
            ((DefinablePred.eq_const (trans hNM hbad) 0).not.and h₃)))))).of_iff
              fun _ _ ↦ Iff.rfl
  obtain ⟨C, hC, hu, hs⟩ := FSBook.exists_choice (M := M.carrier) hNM FSBook.empty_nice hP
  obtain ⟨book, hb, hbf, hbC⟩ := b3_exists_dynamic_fsBook hC hu
  have h₁ {F α : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier) :
      L₁ α (fsIterLe M.carrier book α) F ↔ FSBook.Always M hb hbf Ψ p F hα :=
    FSBook.loc_iff M hb hbf hψ hp hF hα
  have h₂ {F α : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier)
      (h : L₂ α (fsIterLe M.carrier book α) F) : Hechler.AlwaysCopy M hb hbf F hα := fun K hK ↦
    (hspec _ _ _).mp ((FSBook.loc_iff M hb hbf hφ hFSM hF hα).mp h K hK)
  have hreal {F₀ F α : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hα) K) : Realize (M.extend _ hK).carrier θ
        (FSBook.env' F (genericSet (FSBook.before M hb hbf hα) K) (aleph1In M.carrier)
          (ZFSet.pair F₀ c)) ↔ ∃ e ∈ (M.extend _ hK).carrier,
            IsCopy (small (M.extend _ hK).carrier B
                (fsEvalRel M.carrier F₀ (genericSet (FSBook.before M hb hbf hα) K)))
              (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K))
              (aleph1In M.carrier) e := by
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hG : genericSet (FSBook.before M hb hbf hα) K ∈ (M.extend _ hK).carrier :=
      genericSet_mem_genericExtension _ hK.toIsFilter
    have hE {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) :=
      fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs hF hG
    rw [hθ _ (trans (M := (M.extend _ hK).carrier)) F (hs (trans hNM hF)) F₀
      (hs (trans hNM hF₀)) _ hG _ (hs aleph1In_mem) c (hs hcM)
      (hs (pair_mem (trans hNM hF₀) hcM)) _ (hE hF) _ (hE hF₀)
      (FSBook.mem_evalRel_iff hF) (FSBook.mem_evalRel_iff hF₀)]
    exact hspecΘ _ _ _ _ _ (hs hB) (hE hF₀)
  have hpM {F₀ : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier) : ZFSet.pair F₀ c ∈ M.carrier :=
    pair_mem (trans hNM hF₀) hcM
  have h₃ {F₀ F α : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) (hα : α ∈ aleph2In M.carrier)
      (h : L₃ α (fsIterLe M.carrier book α) F₀ F) : AlwaysCopy M hb hbf B F₀ F hα := fun K hK ↦
    (hreal hF₀ hF hα K hK).mp ((FSBook.loc_iff_realize M hb hbf (hpM hF₀) hF hα).mp h K hK)
  have hraw {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (h : apply raw α = F) :
      ZFSet.pair α F ∈ raw := h ▸ pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hα)
  have hbP (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) :
      P α (fsIterLe M.carrier book α) (apply book α) := by
    refine hs _ _ _ (hbC α hα) ?_
    have hF₀ := apply_mem_codomain hrf hα
    by_cases h : L₁ α (fsIterLe M.carrier book α) (apply raw α)
    · exact ⟨_, hF₀, _, hF₀, hraw hα rfl, .inl ⟨h, rfl⟩⟩
    by_cases hbd : apply raw α = b3FBad M.carrier
    · obtain ⟨F, hF, hl⟩ := FSBook.exists_loc M hφ hFSM hb hbf hα fun K hK ↦ by
        obtain ⟨R, hR, hRs, h⟩ := Hechler.exists_copy M hb hbf hCH hα hK
        exact ⟨R, hR, hRs, (hspec _ _ _).mpr h⟩
      exact ⟨F, hF, _, hF₀, hraw hα rfl, .inr ⟨h, .inl ⟨hbd, hl⟩⟩⟩
    · obtain ⟨F, hF, hl⟩ := FSBook.exists_loc_of_realize M θ (hpM hF₀) hb hbf hα
        (Q := fun K hK R ↦ ∃ e ∈ (M.extend _ hK).carrier, IsCopy (small (M.extend _ hK).carrier B
          (fsEvalRel M.carrier (apply raw α) (genericSet (FSBook.before M hb hbf hα) K))) R
            (aleph1In M.carrier) e) (fun K hK F hF ↦ hreal hF₀ hF hα K hK) fun K hK ↦ by
          have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
          exact exists_copy M hb hbf hCH hα hK (hs hB) (fsEvalRel_mem_ext
            (N := (M.extend _ hK).carrier) hs hF₀ (genericSet_mem_genericExtension _ hK.toIsFilter))
      exact ⟨F, hF, _, hF₀, hraw hα rfl, .inr ⟨h, .inr ⟨hbd, hl⟩⟩⟩
  have hbe {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u}) :
      fsEvalRel M.carrier (b3FBad M.carrier) (genericSet (FSBook.before M hb hbf hα) K) = ∅ := by
    refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
    obtain ⟨hz, t, ht, -⟩ := ZFSet.mem_sep.mp hz
    have hf := ((mem_funsIn (prod_mem aleph1In_mem aleph1In_mem)
      (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp hbad).2
    rw [apply_eq_of_mem (isFunction_of_isFunc hf)
      (ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩)] at ht
    exact ZFSet.notMem_empty _ ht
  refine ⟨book, hb, hbf, fun α hα ↦ ?_, fun F hF α₀ hα₀ h ↦ ?_, fun α₀ hα₀ ↦ ?_,
    fun F₀ hF₀ α₀ hα₀ h ↦ ?_⟩
  · have hF := apply_mem_codomain hbf hα
    obtain ⟨F₀, hF₀, -, ⟨h, he⟩ | ⟨-, ⟨-, h⟩ | ⟨-, h⟩⟩⟩ := hbP α hα
    · exact .inl ((h₁ hF hα).mp (he ▸ h))
    · exact .inr (.inl (h₂ hF hα h))
    · exact .inr (.inr ⟨F₀, hF₀, h₃ hF₀ hF hα h⟩)
  · obtain ⟨α, hα, hα₀α, hrα⟩ := hrh F hF α₀ hα₀
    obtain ⟨F₀, hF₀, hr₀, h'⟩ := hbP α hα
    obtain rfl := hri.2 _ _ _ hr₀ (hraw hα hrα)
    exact ⟨α, hα, hα₀α, (h'.resolve_right fun h' ↦ h'.1 ((h₁ hF hα).mpr (h α hα hα₀α))).2⟩
  · obtain ⟨α, hα, hα₀α, hrα⟩ := hrh _ hbad α₀ hα₀
    obtain ⟨F₀, hF₀, hr₀, h'⟩ := hbP α hα
    obtain rfl := hri.2 _ _ _ hr₀ (hraw hα hrα)
    refine ⟨α, hα, hα₀α, h₂ (apply_mem_codomain hbf hα) hα ?_⟩
    rcases h' with ⟨h', -⟩ | ⟨-, h' | h'⟩
    · obtain ⟨K, hK⟩ := exists_generic M (FSBook.before M hb hbf hα)
        (FSBook.before M hb hbf hα).one_mem_P
      have := (h₁ hbad hα).mp h' K hK.1
      exact (h0 _ _ (hbe hα K ▸ this)).elim
    · exact h'.2
    · exact (h'.1 rfl).elim
  · obtain ⟨α, hα, hα₀α, hrα⟩ := hrh F₀ hF₀ α₀ hα₀
    obtain ⟨F₁, hF₁, hr₁, h'⟩ := hbP α hα
    obtain rfl := hri.2 _ _ _ hr₁ (hraw hα hrα)
    refine ⟨α, hα, hα₀α, h₃ hF₀ (apply_mem_codomain hbf hα) hα ?_⟩
    rcases h' with ⟨h', -⟩ | ⟨-, h' | h'⟩
    · exact ((h α hα hα₀α).1 ((h₁ hF₀ hα).mp h')).elim
    · obtain ⟨K, -, hK⟩ := (h α hα hα₀α).2
      exact (hK (h'.1 ▸ hbe hα K)).elim
    · exact h'.2

end Avoid

end TopologyByExample.Forcing
