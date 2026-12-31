/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.CccOrder
public import TopologyByExample.Forcing.MixedIteration.Rule
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.OCAZFC.Books
public import TopologyByExample.Forcing.OpenColouring.CliqueMap
import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple
import TopologyByExample.Forcing.Iteration.FiniteSupport.SouslinTree

/-!
# A rule for iterands which add uncountable cliques

A set `EX` of pairs codes the sequence of its sections, and a set `EB` of pairs of finite sequences
gives an open colouring of the reals. In a model `N` we consider the relation on `ω₁` which consists
of the pairs of indices of distinct sections with the first colour (`colouredPairs`). An order
answers `EX` and `EB` if it has the countable chain condition and has a clique map for this relation
whenever some order has one (`IsAnswer`). Names for `EX` and `EB` in the ground model are listed for
the stages of a finite support iteration. We show that the ground model can define the rule to use a
name for an order which answers the values of the listed names, and that this rule can always be
followed. More generally we can restrict both the orders and the clique maps to a given
first-order class of orders, and combine the rule with any other followable rule on the
remaining stages (`exists_answering_book_for`).

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OCAZFC

open TransitiveModel CaptureVertices

theorem mem_ocaVal {D τ g k : ZFSet.{u}} : k ∈ nameValue D τ g ↔ k ∈ D ∧ ∃ t ∈ apply τ k, t ∈ g :=
  ZFSet.mem_sep

theorem ocaVal_mem {N : Set ZFSet.{u}} [TransitiveModel N] {D τ g : ZFSet.{u}} (hD : D ∈ N)
    (hτ : τ ∈ N) (hg : g ∈ N) : nameValue D τ g ∈ N :=
  sep_mem_of_definable (by zfdef) hD

/-- The sections of `EX` at `ξ` and `η` are distinct and form a pair of the first colour. -/
@[expose] def SectionPair (N : Set ZFSet.{u}) (EX EB ξ η : ZFSet.{u}) : Prop :=
  (∃ p ∈ N, ¬ (ZFSet.pair ξ p ∈ EX ↔ ZFSet.pair η p ∈ EX)) ∧ ∃ s ∈ N, ∃ t ∈ N,
    ZFSet.pair s t ∈ EB ∧ (∀ p ∈ s, ZFSet.pair ξ p ∈ EX) ∧ ∀ p ∈ t, ZFSet.pair η p ∈ EX

/-- The pairs of indices of distinct sections of `EX` which form a pair of the first colour. -/
@[expose] noncomputable def colouredPairs (N : Set ZFSet.{u}) (O EX EB : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (SectionPair N EX EB) O O

theorem mem_colouredPairs {N : Set ZFSet.{u}} {O EX EB ξ η : ZFSet.{u}} :
    ZFSet.pair ξ η ∈ colouredPairs N O EX EB ↔ ξ ∈ O ∧ η ∈ O ∧ SectionPair N EX EB ξ η := by
  refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ ?_, fun ⟨h1, h2, h⟩ ↦
    ⟨ξ, h1, η, h2, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ha, hb, h⟩

theorem colouredPairs_mem {N : Set ZFSet.{u}} [TransitiveModel N] {O EX EB : ZFSet.{u}}
    (hO : O ∈ N) (hX : EX ∈ N) (hB : EB ∈ N) : colouredPairs N O EX EB ∈ N :=
  pairSep_mem (by unfold SectionPair; zfdef) hO hO

/-- The order `R` on `O` has the countable chain condition, and it has a clique map for the coloured
pairs if there is an order with a clique map for them. -/
structure IsAnswer (N : Set ZFSet.{u}) [TransitiveModel N] (O EX EB R : ZFSet.{u}) : Prop where
  subset : R ⊆ ZFSet.prod O O
  ccc : Book.IsCccOrder N O R
  exists_cliqueMap : (∃ R' ∈ N, R' ⊆ ZFSet.prod O O ∧ Book.IsCccOrder N O R' ∧
    ∃ e ∈ N, IsCliqueMap O (colouredPairs N O EX EB) R' e) →
      ∃ e ∈ N, IsCliqueMap O (colouredPairs N O EX EB) R e

/-- There is always an order which answers the names. -/
theorem exists_isAnswer {N : Set ZFSet.{u}} [TransitiveModel N] (EX EB : ZFSet.{u}) :
    ∃ R ∈ N, IsAnswer N (aleph1In N) EX EB R := by
  by_cases h : ∃ R' ∈ N, R' ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
    Book.IsCccOrder N (aleph1In N) R' ∧ ∃ e ∈ N, IsCliqueMap (aleph1In N)
      (colouredPairs N (aleph1In N) EX EB) R' e
  · obtain ⟨R, hR, h1, h2, h3⟩ := h
    exact ⟨R, hR, h1, h2, fun _ ↦ h3⟩
  · exact ⟨_, prod_mem aleph1In_mem aleph1In_mem, subset_rfl, Book.isCccOrder_full,
      fun h' ↦ (h h').elim⟩

/-- A class of orders on `O` in a model, with a parameter. -/
abbrev OrderClass := Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop

/-- The class of admissible orders is first-order in the model. -/
@[expose] def OrderClass.Definable (C : OrderClass.{u}) : Prop :=
  ∀ o r w : ℕ, PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ C T (ρ o) (ρ r) (ρ w)

variable {C : OrderClass.{u}}

/-- An answer using orders from the given class `C`. -/
structure IsAnswerFor (C : OrderClass.{u}) (w : ZFSet.{u}) (N : Set ZFSet.{u})
    (O EX EB R : ZFSet.{u}) : Prop where
  admissible : C N O R w
  exists_cliqueMap : (∃ R' ∈ N, C N O R' w ∧
    ∃ e ∈ N, IsCliqueMap O (colouredPairs N O EX EB) R' e) →
      ∃ e ∈ N, IsCliqueMap O (colouredPairs N O EX EB) R e

/-- Every nonempty class of orders admits an answer. -/
theorem exists_isAnswerFor {N : Set ZFSet.{u}} {O w : ZFSet.{u}} (hex : ∃ R ∈ N, C N O R w)
    (EX EB : ZFSet.{u}) : ∃ R ∈ N, IsAnswerFor C w N O EX EB R := by
  by_cases h : ∃ R' ∈ N, C N O R' w ∧ ∃ e ∈ N, IsCliqueMap O (colouredPairs N O EX EB) R' e
  · obtain ⟨R, hR, h1, h2⟩ := h
    exact ⟨R, hR, h1, fun _ ↦ h2⟩
  · obtain ⟨R, hR, h1⟩ := hex
    exact ⟨R, hR, h1, fun h' ↦ (h h').elim⟩

/-! ### Syntax -/

/-- The set `E` is the value of the name `τ` for the generic set `g`. -/
private def Valued (T : Set ZFSet.{u}) (E τ g : ZFSet.{u}) : Prop :=
  ∀ k ∈ T, k ∈ E ↔ ∃ S ∈ T, ZFSet.pair k S ∈ τ ∧ ∃ t ∈ S, t ∈ g

private theorem valued_def (E τ g : ℕ) : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
    Valued T (ρ E) (ρ τ) (ρ g) :=
  .all ((PureDelta0.mem 0 (E + 1)).toPureFormula.iff (.ex ((PureDelta0.pair_mem 1 0 (τ + 2)).and
    (.bex 0 (.mem 0 (g + 3)))).toPureFormula))

private theorem valued_iff {N : Set ZFSet.{u}} [TransitiveModel N] {E D C τ g : ZFSet.{u}}
    (hE : E ∈ N) (hD : D ∈ N) (hτ : τ ∈ N) (hτf : ZFSet.IsFunc D C τ) (hg : g ∈ N) :
    Valued N E τ g ↔ E = nameValue D τ g := by
  have hv {k : ZFSet.{u}} : k ∈ nameValue D τ g ↔ ∃ S ∈ N, ZFSet.pair k S ∈ τ ∧ ∃ t ∈ S, t ∈ g := by
    rw [mem_ocaVal]
    refine ⟨fun ⟨hk, h⟩ ↦ ⟨_, apply_mem hτ (trans hD hk), (pair_mem_iff_eq_apply hτf hk).mpr rfl,
      h⟩,
      fun ⟨S, _, h1, h2⟩ ↦ ?_⟩
    have hk := (ZFSet.pair_mem_prod.mp (hτf.1 h1)).1
    exact ⟨hk, (pair_mem_iff_eq_apply hτf hk).mp h1 ▸ h2⟩
  refine ⟨fun h ↦ ZFSet.ext fun k ↦ ⟨fun hk ↦ hv.mpr ((h k (trans hE hk)).mp hk),
    fun hk ↦ (h k (trans (ocaVal_mem hD hτ hg) hk)).mpr (hv.mp hk)⟩, ?_⟩
  rintro rfl
  exact fun k _ ↦ hv

private theorem sectionPair_def (EX EB ξ η : ℕ) : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
    SectionPair T (ρ EX) (ρ EB) (ρ ξ) (ρ η) :=
  (PureFormula.ex ((PureDelta0.pair_mem (ξ + 1) 0 (EX + 1)).iff
    (.pair_mem (η + 1) 0 (EX + 1))).not.toPureFormula).and (.ex (.ex
      ((PureDelta0.pair_mem 1 0 (EB + 2)).and ((PureDelta0.ball 1
        (.pair_mem (ξ + 3) 0 (EX + 3))).and (.ball 0 (.pair_mem (η + 3) 0
          (EX + 3))))).toPureFormula))

/-- The first-order form of `IsAnswerFor` for the relation `R` and the values of names, with the
assignment `R, g, O, ((p₁, (τX, τB)), w)`. -/
private def Form (C : OrderClass.{u}) (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ I w, ρ 3 = ZFSet.pair I w ∧ ∃ p₁ q, I = ZFSet.pair p₁ q ∧ ∃ τX τB, q = ZFSet.pair τX τB ∧
    C T (ρ 2) (ρ 0) w ∧ ∃ EX ∈ T, Valued T EX τX (ρ 1) ∧
      ∃ EB ∈ T, Valued T EB τB (ρ 1) ∧ ∃ A ∈ T, (∀ z ∈ T, z ∈ A ↔ ∃ ξ ∈ ρ 2, ∃ η ∈ ρ 2,
        z = ZFSet.pair ξ η ∧ SectionPair T EX EB ξ η) ∧
          ((∃ R' ∈ T, C T (ρ 2) R' w ∧ ∃ e ∈ T, IsCliqueMap (ρ 2) A R' e) →
            ∃ e ∈ T, IsCliqueMap (ρ 2) A (ρ 0) e)

private theorem form_def (hC : C.Definable) : PureFormula (Form C) := by
  -- the variables `A, EB, EX, τB, τX, q, p₁, w, I, R, g, O`
  have hA : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ ∀ z ∈ T, z ∈ ρ 0 ↔ ∃ ξ ∈ ρ 11, ∃ η ∈ ρ 11,
      z = ZFSet.pair ξ η ∧ SectionPair T (ρ 2) (ρ 1) ξ η :=
    .all ((PureDelta0.mem 0 1).toPureFormula.iff (.bex 12 (.bex 13
      ((PureDelta0.isPair 1 0 2).toPureFormula.and (sectionPair_def 5 4 1 0)))))
  have hm (R : ℕ) (e : ℕ) (A : ℕ) (O : ℕ) : PureFormula fun _ (ρ : ℕ → ZFSet.{u}) ↦
      IsCliqueMap (ρ O) (ρ A) (ρ R) (ρ e) :=
    (isCliqueMap_def.reindex (fun | 0 => O | 1 => A | 2 => R | _ => e)).toPureFormula
  have hi := (PureFormula.ex ((hC 12 0 8).and (.ex (hm 1 0 2 13)))).imp
    (.ex (hm 10 0 1 12))
  exact .bex_pair 3 (.bex_pair 1 (.bex_pair 0 ((hC 8 6 4).and
    (.ex ((valued_def 0 2 8).and (.ex ((valued_def 0 2 9).and (.ex (hA.and hi)))))))))

private theorem form_iff {M : CTM.{u}} {N : Set ZFSet.{u}} [TransitiveModel N]
    (hMN : M.carrier ⊆ N) {R g p₁ τX τB c : ZFSet.{u}}
    (hg : g ∈ N) (hX : τX ∈ ocaNamesX M.carrier) (hB : τB ∈ ocaNamesB M.carrier) :
    Form C N (env4 R g (aleph1In M.carrier)
      (ZFSet.pair (ZFSet.pair p₁ (ZFSet.pair τX τB)) c)) ↔
        IsAnswerFor C c N (aleph1In M.carrier) (nameValue (ZFSet.prod (aleph1In M.carrier)
          (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τX g)
            (nameValue (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})) τB g)
            R := by
  have hO := aleph1In_mem (M := M.carrier)
  have hDX := prod_mem hO (prod_mem (omega_mem (M := M.carrier)) omega_mem)
  have hFS := finSeqs_mem_of_mem (omega_mem (M := M.carrier))
  have hDB := prod_mem hFS hFS
  obtain ⟨hXM, hXf⟩ := (mem_ocaNames hDX).mp hX
  obtain ⟨hBM, hBf⟩ := (mem_ocaNames hDB).mp hB
  have hEX := ocaVal_mem (hMN hDX) (hMN hXM) hg
  have hEB := ocaVal_mem (hMN hDB) (hMN hBM) hg
  have hA := colouredPairs_mem (hMN hO) hEX hEB
  have hAe {A EX EB : ZFSet.{u}} (hAN : A ∈ N) : (∀ z ∈ N, z ∈ A ↔ ∃ ξ ∈ aleph1In M.carrier,
      ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair ξ η ∧ SectionPair N EX EB ξ η) ↔
        A = colouredPairs N (aleph1In M.carrier) EX EB := by
    refine ⟨fun h ↦ ZFSet.ext fun z ↦ ⟨fun hz ↦ ZFSet.mem_pairSep.mpr ((h z (trans hAN hz)).mp hz),
      fun hz ↦ ?_⟩, ?_⟩
    · have hz' := ZFSet.mem_pairSep.mp hz
      obtain ⟨a, ha, b, hb, rfl, -⟩ := hz'
      exact (h _ (pair_mem (hMN (trans hO ha)) (hMN (trans hO hb)))).mpr (ZFSet.mem_pairSep.mp hz)
    · rintro rfl
      exact fun z _ ↦ ZFSet.mem_pairSep
  constructor
  · rintro ⟨I, w, hI, p, q, hI', τX', τB', hq, hc, EX, hEX', hX', EB, hEB', hB', A, hA', hAA, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair (ZFSet.pair p₁ (ZFSet.pair τX τB))
      c = ZFSet.pair I w from hI)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hI'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq
    obtain rfl := (valued_iff hEX' (hMN hDX) (hMN hXM) hXf hg).mp hX'
    obtain rfl := (valued_iff hEB' (hMN hDB) (hMN hBM) hBf hg).mp hB'
    obtain rfl := (hAe hA').mp hAA
    exact ⟨hc, h⟩
  · intro h
    exact ⟨_, _, rfl, _, _, rfl, _, _, rfl, h.admissible, _, hEX,
      (valued_iff hEX (hMN hDX) (hMN hXM) hXf hg).mpr rfl, _, hEB,
        (valued_iff hEB (hMN hDB) (hMN hBM) hBf hg).mpr rfl, _, hA, (hAe hA).mpr rfl,
        h.exists_cliqueMap⟩

/-- There is a formula which says about a name for a relation on `ω₁` that the relation answers the
values of `τX` and `τB`. -/
private theorem exists_answerFormula (hC : C.Definable) :
    ∃ φ : ZFFormula, ∀ (M : CTM.{u}) {N : Set ZFSet.{u}}
    [TransitiveModel N], M.carrier ⊆ N → ∀ F ∈ fsNicePreorders M.carrier, ∀ g ∈ N, ∀ p₁ ∈ M.carrier,
      ∀ τX ∈ ocaNamesX M.carrier, ∀ τB ∈ ocaNamesB M.carrier, ∀ c ∈ M.carrier,
        (Realize N φ (env4 F g (aleph1In M.carrier)
          (ZFSet.pair (ZFSet.pair p₁ (ZFSet.pair τX τB)) c)) ↔
            IsAnswerFor C c N (aleph1In M.carrier) (nameValue (ZFSet.prod (aleph1In M.carrier)
              (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τX g)
                (nameValue (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})) τB g)
                  (fsEvalRel M.carrier F g)) := by
  obtain ⟨φ, hφ⟩ := ((valued_def.{u} 0 1 2).and
    ((form_def hC).reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 4))).ex
  refine ⟨φ, fun M N _ hMN F hF g hg p₁ hp₁ τX hX τB hB c hcM ↦ ?_⟩
  have hO := aleph1In_mem (M := M.carrier)
  have hOO := prod_mem hO hO
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hOO (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp hF
  have hc := pair_mem (pair_mem hp₁ (pair_mem (trans ocaNamesX_mem hX) (trans ocaNamesB_mem hB)))
    hcM
  have he {R c : ZFSet.{u}} : envCons R (env4 F g (aleph1In M.carrier) c) ∘
      (fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 4 : ℕ → ℕ) = env4 R g (aleph1In M.carrier) c := by
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | 2 => rfl
    | _ + 3 => rfl
  rw [hφ N trans _ (env4_mem (hMN hFM) hg (hMN hO) (hMN hc))]
  have hR : fsEvalRel M.carrier F g ∈ N := ocaVal_mem (hMN hOO) (hMN hFM) hg
  constructor
  · rintro ⟨R, hR', h1, h2⟩
    obtain rfl := (valued_iff hR' (hMN hOO) (hMN hFM) hFf hg).mp h1
    exact (form_iff hMN hg hX hB).mp (he ▸ h2)
  · exact fun h ↦ ⟨_, hR, (valued_iff hR (hMN hOO) (hMN hFM) hFf hg).mpr rfl,
      he.symm ▸ (form_iff hMN hg hX hB).mpr h⟩

/-! ### The iteration -/

/-- The order which the iteration uses at the stage `α` answers the values of `τX` and `τB`. -/
@[expose] def Answers {M : CTM.{u}} (B : Book M) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (τX τB : ZFSet.{u}) : Prop :=
  ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
    IsAnswer (M.extend _ hK).carrier (aleph1In M.carrier)
    (nameValue (ZFSet.prod (aleph1In M.carrier)
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τX (genericSet (B.poset (B.index_lt hα)) K))
        (nameValue (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})) τB
          (genericSet (B.poset (B.index_lt hα)) K)) (B.rel hα K)

/-- The iteration answers `τX` and `τB` at stage `α` within the class `C`. -/
@[expose] def AnswersFor (C : OrderClass.{u}) (c : ZFSet.{u}) {M : CTM.{u}} (B : Book M)
    {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (τX τB : ZFSet.{u}) : Prop :=
  ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
    IsAnswerFor C c (M.extend _ hK).carrier (aleph1In M.carrier)
    (nameValue (ZFSet.prod (aleph1In M.carrier)
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τX (genericSet (B.poset (B.index_lt hα)) K))
        (nameValue (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})) τB
          (genericSet (B.poset (B.index_lt hα)) K)) (B.rel hα K)

/-- An iteration can follow an arbitrary rule on stages of tag `0` and search for clique maps
in the prescribed class of orders on stages of tag `1`. -/
theorem exists_answering_book_for (M : CTM.{u}) {tag maBook ocaBook c : ZFSet.{u}}
    (hC : C.Definable) (hcM : c ∈ M.carrier)
    (hsub : ∀ {N : Set ZFSet.{u}} [TransitiveModel N] {R : ZFSet.{u}},
      C N (aleph1In M.carrier) R c → R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hex : ∀ {N : Set ZFSet.{u}} [TransitiveModel N], M.carrier ⊆ N →
      aleph1In N = aleph1In M.carrier → ∃ R ∈ N, C N (aleph1In M.carrier) R c)
    {L : Book.Rule M} (hL : L.Followable)
    (htag : tag ∈ M.carrier) (htagf : ZFSet.IsFunc (aleph2In M.carrier) (zfNat.{u} 2) tag)
    (hma : maBook ∈ M.carrier)
    (hmaf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) maBook)
    (hoca : ocaBook ∈ M.carrier)
    (hocaf : ZFSet.IsFunc (aleph2In M.carrier) (ocaInstances M.carrier) ocaBook) :
    ∃ B : Book M, (∀ α, ∀ hα : α ∈ aleph2In M.carrier, apply tag α = zfNat 0 →
      L B (apply maBook α) (apply B.f α) α hα) ∧
      ∀ α, ∀ hα : α ∈ aleph2In M.carrier, apply tag α = zfNat 1 →
        ∀ p₁ τX τB, apply ocaBook α = ZFSet.pair p₁ (ZFSet.pair τX τB) →
          AnswersFor C c B hα τX τB := by
  obtain ⟨φ, hφ⟩ := exists_answerFormula hC
  obtain ⟨P, hP, hPL⟩ := hL.isRule
  have hω := omega_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have hn (n : ℕ) : zfNat.{u} n ∈ M.carrier := trans hω (zfNat_mem_omega n)
  have hGood : Definable3 M.carrier fun α l F ↦
      (ZFSet.pair α (zfNat 0) ∈ tag ∧ ∃ F₀ ∈ fsNicePreorders M.carrier,
        ZFSet.pair α F₀ ∈ maBook ∧ P F₀ α l F) ∨
        (ZFSet.pair α (zfNat 1) ∈ tag ∧ ∃ I ∈ ocaInstances M.carrier, ZFSet.pair α I ∈ ocaBook ∧
          FSBook.Loc M.carrier φ (ZFSet.pair I c) α l ∅ F) := by
    have h0 := hn 0
    have h1 := hn 1
    have hJ := DefinablePred.bex_const trans (fsNicePreorders_mem (M := M.carrier))
      ((Delta0Pred.pair_mem_const trans nonempty hma 1 0).toDefinable.and hP)
    have hL := FSBook.definable_loc_pair φ hcM 1 2 3 0
    have hI := DefinablePred.bex_const trans (ocaInstances_mem (M := M.carrier))
      ((Delta0Pred.pair_mem_const trans nonempty hoca 1 0).toDefinable.and hL)
    exact (DefinablePred.or (DefinablePred.and (by zfdef) hJ)
      (DefinablePred.and (by zfdef) hI)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨D, hD, hu, hs⟩ := FSBook.exists_choice fsNicePreorders_mem FSBook.empty_nice hGood
  obtain ⟨f, hf, hff, hfC⟩ := exists_dynamic_fsBook hD hu
  have h01 : zfNat.{u} 0 ≠ zfNat 1 := fun h ↦ Nat.zero_ne_one (zfNat_injective h)
  refine ⟨⟨f, hf, hff⟩, fun α hα ht ↦ ?_, fun α hα ht p₁ τX τB hI ↦ ?_⟩
  · have htα := (pair_mem_iff_eq_apply htagf hα).mpr ht.symm
    let B : Book M := ⟨f, hf, hff⟩
    have hF₀ := apply_mem_codomain hmaf hα
    obtain ⟨F, hF, he⟩ := hL.exists_name B _ hF₀ α hα
    rcases hs _ _ _ (hfC α hα) ⟨F, hF, .inl ⟨htα, _, hF₀, (pair_mem_iff_eq_apply hmaf hα).mpr rfl,
      (hPL B _ hF₀ F hF α hα).mpr he⟩⟩ with ⟨-, F₀, -, h, hp⟩ | ⟨h, -⟩
    · obtain rfl := (pair_mem_iff_eq_apply hmaf hα).mp h
      exact (hPL B _ hF₀ _ (apply_mem_codomain hff hα) α hα).mp hp
    · exact (h01 (ht.symm.trans ((pair_mem_iff_eq_apply htagf hα).mp h).symm)).elim
  · have htα := (pair_mem_iff_eq_apply htagf hα).mpr ht.symm
    have hIm := hI ▸ apply_mem_codomain hocaf hα
    obtain ⟨hp₁, hXB⟩ := ZFSet.pair_mem_prod.mp hIm
    obtain ⟨hX, hB⟩ := ZFSet.pair_mem_prod.mp hXB
    replace hp₁ := trans (fsDomain_mem h2) hp₁
    have hIα := (pair_mem_iff_eq_apply hocaf hα).mpr hI.symm
    have hc := pair_mem (trans ocaInstances_mem hIm) hcM
    obtain ⟨F, hF, hFL⟩ := FSBook.exists_loc_of_realize M φ hc hf hff hα
      (Q := fun K hK R ↦ IsAnswerFor C c (M.extend _ hK).carrier (aleph1In M.carrier)
        (nameValue (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) τX
          (genericSet (FSBook.before M hf hff hα) K))
          (nameValue (ZFSet.prod (finSeqs ZFSet.omega.{u})
            (finSeqs ZFSet.omega.{u})) τB (genericSet (FSBook.before M hf hff hα) K)) R)
      (fun K hK F hF ↦ hφ M (N := (M.extend _ hK).carrier)
        (subset_genericExtension _ hK.one_mem) F hF _
        (genericSet_mem_genericExtension _ hK.toIsFilter) p₁ hp₁ τX hX τB hB c hcM) fun K hK ↦ by
          have h1 := ccc_aleph1In_eq M _
            (fsIter_hasCCC M hf hff α (ZFSet.mem_insert_of_mem _ hα)) hK
          obtain ⟨R, hR, h⟩ := exists_isAnswerFor (hex (N := (M.extend _ hK).carrier)
            (subset_genericExtension _ hK.one_mem) h1)
            (nameValue (ZFSet.prod (aleph1In M.carrier)
            (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
              τX (genericSet (FSBook.before M hf hff hα) K)) (nameValue (ZFSet.prod
                (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u})) τB
                  (genericSet (FSBook.before M hf hff hα) K))
          exact ⟨R, hR, hsub h.admissible, h⟩
    rcases hs _ _ _ (hfC α hα) ⟨F, hF, .inr ⟨htα, _, hIm, hIα, hFL⟩⟩ with ⟨h, -⟩ | ⟨-, I, -, h, hL⟩
    · exact (h01 (((pair_mem_iff_eq_apply htagf hα).mp h).trans ht)).elim
    · obtain rfl := ((pair_mem_iff_eq_apply hocaf hα).mp h).trans hI
      have hf' := apply_mem_codomain hff hα
      exact fun K hK ↦ (hφ M (N := (M.extend _ hK).carrier)
        (subset_genericExtension _ hK.one_mem) _ hf' _
        (genericSet_mem_genericExtension _ hK.toIsFilter) p₁ hp₁ τX hX τB hB c hcM).mp
          ((FSBook.loc_iff_realize M hf hff hc hf' hα).mp hL K hK)

/-- **Iterations which follow given lists.** For given lists of names there is an iteration which
uses the preorder names listed at the stages of tag `0`, and which answers the triples listed at the
stages of tag `1`. -/
theorem exists_answering_book (M : CTM.{u}) {tag maBook ocaBook : ZFSet.{u}}
    (htag : tag ∈ M.carrier) (htagf : ZFSet.IsFunc (aleph2In M.carrier) (zfNat.{u} 2) tag)
    (hma : maBook ∈ M.carrier)
    (hmaf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) maBook)
    (hoca : ocaBook ∈ M.carrier)
    (hocaf : ZFSet.IsFunc (aleph2In M.carrier) (ocaInstances M.carrier) ocaBook) :
    ∃ B : Book M, (∀ α ∈ aleph2In M.carrier, apply tag α = zfNat 0 →
      apply B.f α = apply maBook α) ∧ ∀ α, ∀ hα : α ∈ aleph2In M.carrier, apply tag α = zfNat 1 →
        ∀ p₁ τX τB, apply ocaBook α = ZFSet.pair p₁ (ZFSet.pair τX τB) → Answers B hα τX τB := by
  have hL : Book.Rule.Followable (fun (_ : Book M) F₀ F _ _ ↦ F = F₀) :=
    ⟨Book.isRule_eq, fun _ F₀ hF₀ _ _ ↦ ⟨F₀, hF₀, rfl⟩⟩
  have hex {N : Set ZFSet.{u}} [TransitiveModel N] (hs : M.carrier ⊆ N)
      (h1 : aleph1In N = aleph1In M.carrier) :
      ∃ R ∈ N, Book.CccForm N (aleph1In M.carrier) R ZFSet.omega := by
    have hO := hs aleph1In_mem
    refine ⟨_, prod_mem hO hO, Book.cccForm_iff.mpr ⟨subset_rfl, ?_⟩⟩
    rw [← h1]
    exact Book.isCccOrder_full
  obtain ⟨B, h0, h1⟩ := exists_answering_book_for M (C := Book.CccForm) Book.cccForm_def
    omega_mem (fun h ↦ (Book.cccForm_iff.mp h).1) hex hL htag htagf hma hmaf hoca hocaf
  refine ⟨B, h0, fun α hα ht p₁ τX τB hI K hK ↦ ?_⟩
  have h := h1 α hα ht p₁ τX τB hI K hK
  obtain ⟨hs, hc⟩ := Book.cccForm_iff.mp h.admissible
  exact ⟨hs, hc, fun ⟨R', hR', h4, h5, h6⟩ ↦
    h.exists_cliqueMap ⟨R', hR', Book.cccForm_iff.mpr ⟨h4, h5⟩, h6⟩⟩

end TopologyByExample.Forcing.OCAZFC
