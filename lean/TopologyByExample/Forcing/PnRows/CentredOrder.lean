/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MartinAxiom.CentredColours
public import TopologyByExample.Forcing.OstaszewskiFull.Basic
public import TopologyByExample.Forcing.PnRows.SetNames
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# σ-centred orders on `ω₁` in the stages of an iteration

A preorder on `ω₁` is σ-centred if its elements can be coloured by natural numbers such that
finitely many elements of the same colour have a lower bound. We express this by a first-order
formula. For a stage of a finite support iteration and a first-order property `Θ` of pairs of
relations we obtain names for the following relations.

* `Book.exists_companion_name`: a relation which is a companion of a given one in all extensions.
* `exists_colours_name`: a colouring, if the relation used at the stage is always σ-centred.
* `exists_centred_name`: a σ-centred order which is a companion in all extensions in which there is
  a σ-centred companion.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel SubOstaszewski ZFFormula

variable {M : CTM.{u}} {α : ZFSet.{u}}

/-- **Names for companions.** If a named relation has a companion with the first-order property `Θ`
in each extension by a stage, then there is a name for a companion. -/
theorem Book.exists_companion_name (B : Book M) (hα : α ∈ aleph2In M.carrier)
    {Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΘ : PureFormula Θ) {F₀ c : ZFSet.{u}}
    (hF₀ : F₀ ∈ fsNicePreorders M.carrier) (hc : c ∈ M.carrier)
    (hex : ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, ∃ R ∈ (M.extend _ hK).carrier,
      R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧ Θ (M.extend _ hK).carrier
        (Avoid.env R (B.listed (B.index_lt hα) F₀ K) (aleph1In M.carrier) c)) :
    ∃ F ∈ fsNicePreorders M.carrier, ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      Θ (M.extend _ hK).carrier (Avoid.env (B.listed (B.index_lt hα) F K)
        (B.listed (B.index_lt hα) F₀ K) (aleph1In M.carrier) c) := by
  obtain ⟨θ, hθ⟩ := FSBook.exists_formula_pair hΘ
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  have hp : ZFSet.pair F₀ c ∈ M.carrier := pair_mem (trans hNM hF₀) hc
  have hreal {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M B.mem B.func hα) K) : Realize
        (M.extend _ hK).carrier θ (FSBook.env' F (genericSet (FSBook.before M B.mem B.func hα) K)
          (aleph1In M.carrier) (ZFSet.pair F₀ c)) ↔ Θ (M.extend _ hK).carrier
            (Avoid.env (fsEvalRel M.carrier F (genericSet (FSBook.before M B.mem B.func hα) K))
              (fsEvalRel M.carrier F₀ (genericSet (FSBook.before M B.mem B.func hα) K))
              (aleph1In M.carrier) c) := by
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hG : genericSet (FSBook.before M B.mem B.func hα) K ∈ (M.extend _ hK).carrier :=
      genericSet_mem_genericExtension _ hK.toIsFilter
    have hE {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) :=
      fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs hF hG
    exact hθ _ (trans (M := (M.extend _ hK).carrier)) F (hs (trans hNM hF)) F₀
      (hs (trans hNM hF₀)) _ hG _ (hs aleph1In_mem) c (hs hc) (hs hp) _ (hE hF) _ (hE hF₀)
      (FSBook.mem_evalRel_iff hF) (FSBook.mem_evalRel_iff hF₀)
  obtain ⟨F, hF, hl⟩ := FSBook.exists_loc_of_realize M θ hp B.mem B.func hα
    (Q := fun K hK R ↦ Θ (M.extend _ hK).carrier (Avoid.env R
      (fsEvalRel M.carrier F₀ (genericSet (FSBook.before M B.mem B.func hα) K))
        (aleph1In M.carrier) c)) (fun K hK F hF ↦ hreal hF K hK) hex
  exact ⟨F, hF, fun K hK ↦ (hreal hF K hK).mp
    ((FSBook.loc_iff_realize M B.mem B.func hp hF hα).mp hl K hK)⟩

namespace PnRows

/-- The set `E` of pairs `(x, n)` assigns natural numbers to the elements of `O` such that finitely
many elements with the same number have a lower bound for `R`. -/
structure Colours (O R E : ZFSet.{u}) : Prop where
  /-- The colouring is a relation on `O`. -/
  subset : E ⊆ ZFSet.prod O O
  /-- Each element has a colour. -/
  total : ∀ x ∈ O, ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ E
  /-- Finitely many elements of the same colour have a lower bound. -/
  bound : ∀ n ∈ ZFSet.omega, ∀ F : Finset ZFSet.{u}, (∀ x ∈ F, x ∈ O ∧ ZFSet.pair x n ∈ E) →
    ∃ z ∈ O, ∀ x ∈ F, ZFSet.pair z x ∈ R

/-- The relation `R` is a preorder on `O` with greatest element `∅` which has a colouring in `N`
such that finitely many elements of the same colour have a lower bound. -/
structure IsCentredOrder (N : Set ZFSet.{u}) (O R : ZFSet.{u}) : Prop where
  /-- The relation is a relation on `O`. -/
  subset : R ⊆ ZFSet.prod O O
  /-- The relation is reflexive. -/
  refl : ∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R
  /-- The empty set is the greatest element. -/
  top : ∀ ξ ∈ O, ZFSet.pair ξ ∅ ∈ R
  /-- The relation is transitive. -/
  trans : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R
  /-- There is a colouring. -/
  colours : ∃ E ∈ N, Colours O R E

/-- A σ-centred order satisfies the countable chain condition. -/
theorem IsCentredOrder.isCccOrder {N : Set ZFSet.{u}} [TransitiveModel N] {O R : ZFSet.{u}}
    (h : IsCentredOrder N O R) : Book.IsCccOrder N O R := by
  classical
  refine ⟨h.refl, h.top, h.trans, fun A hA hAO hAa ↦ ?_⟩
  obtain ⟨E, hE, hc⟩ := h.colours
  refine SouslinPair.countable_of_relation (R := fun x n ↦ ZFSet.pair x n ∈ E) hA omega_mem
    isCountableIn_omega (by zfdef) (fun x hx ↦ hc.total x (hAO hx)) fun x hx y hy n hn h1 h2 ↦ ?_
  by_contra hne
  obtain ⟨z, hz, h⟩ := hc.bound n hn {x, y} fun v hv ↦ by
    rcases Finset.mem_insert.mp hv with rfl | hv
    · exact ⟨hAO hx, h1⟩
    · exact Finset.mem_singleton.mp hv ▸ ⟨hAO hy, h2⟩
  exact hAa x hx y hy hne ⟨z, hz, h x (by simp), h y (by simp)⟩

/-- The relation in which all elements are equivalent is σ-centred. -/
theorem isCentredOrder_prod {N : Set ZFSet.{u}} [TransitiveModel N] {O : ZFSet.{u}} (hO : O ∈ N)
    (h0 : ∅ ∈ O) : IsCentredOrder N O (ZFSet.prod O O) := by
  refine ⟨fun _ h ↦ h, fun ξ h ↦ ZFSet.pair_mem_prod.mpr ⟨h, h⟩,
    fun ξ h ↦ ZFSet.pair_mem_prod.mpr ⟨h, h0⟩, fun ξ η ζ h h' ↦ ZFSet.pair_mem_prod.mpr
      ⟨(ZFSet.pair_mem_prod.mp h).1, (ZFSet.pair_mem_prod.mp h').2⟩, _, prod_mem hO hO,
        fun _ h ↦ h, fun x hx ↦ ⟨∅, ZFSet.omega_zero, ZFSet.pair_mem_prod.mpr ⟨hx, h0⟩⟩,
          fun n _ F hF ↦ ⟨∅, h0, fun x hx ↦ ZFSet.pair_mem_prod.mpr ⟨h0, (hF x hx).1⟩⟩⟩

/-- The first-order form of `Colours`. The set `Φ` contains the finite subsets of `O`. -/
@[expose] def ColoursForm (O R E w Φ : ZFSet.{u}) : Prop :=
  (∀ z ∈ E, ∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) ∧ (∀ x ∈ O, ∃ n ∈ w, ZFSet.pair x n ∈ E) ∧
    ∀ n ∈ w, ∀ a ∈ Φ, (∀ x ∈ a, ZFSet.pair x n ∈ E) → ∃ z ∈ O, ∀ x ∈ a, ZFSet.pair z x ∈ R

private theorem coloursForm_def (o r e w f : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ColoursForm (ρ o) (ρ r) (ρ e) (ρ w) (ρ f) :=
  (PureDelta0.ball e (.bex (o + 1) (.bex (o + 2) (.isPair 1 0 2)))).and
    ((PureDelta0.ball o (.bex (w + 1) (.pair_mem 1 0 (e + 2)))).and
      (.ball w (.ball (f + 1) ((PureDelta0.ball 0 (.pair_mem 0 2 (e + 3))).imp
        (.bex (o + 2) (.ball 1 (.pair_mem 1 0 (r + 4))))))))

private theorem coloursForm_iff {R E : ZFSet.{u}} :
    ColoursForm (aleph1In M.carrier) R E ZFSet.omega (finSets M.carrier) ↔
      Colours (aleph1In M.carrier) R E := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨fun z hz ↦ ZFSet.mem_prod.mpr (h1 z hz), h2, fun n hn F hF ↦ ?_⟩
    obtain ⟨a, ha, haF⟩ := CccPrecaliber.exists_finite_mem (aleph1In_mem (M := M.carrier)) F
      fun x hx ↦ (hF x hx).1
    obtain ⟨z, hz, h⟩ := h3 n hn a ha fun x hx ↦ (hF x ((haF x).mp hx)).2
    exact ⟨z, hz, fun x hx ↦ h x ((haF x).mpr hx)⟩
  · intro h
    refine ⟨fun z hz ↦ ZFSet.mem_prod.mp (h.subset hz), h.total, fun n hn a ha hE ↦ ?_⟩
    obtain ⟨haO, haf⟩ := mem_finSets.mp ha
    obtain ⟨z, hz, h⟩ := h.bound n hn haf.toFinset fun x hx ↦
      have hx := haf.mem_toFinset.mp hx
      ⟨haO hx, hE x hx⟩
    exact ⟨z, hz, fun x hx ↦ h x (haf.mem_toFinset.mpr hx)⟩

/-- A colouring of a presentation on the ground `ω₁` gives a σ-centred
cover in the extension. -/
theorem IsCentredOrder.isSigmaCentredIn {T : Set ZFSet.{u}} [TransitiveModel T]
    {P : ForcingPoset T} {R : ZFSet.{u}}
    (h : IsCentredOrder T (aleph1In M.carrier) R) (hP : P.P = aleph1In M.carrier)
    (hl : P.le = R) : IsSigmaCentredIn T P := by
  obtain ⟨E, hE, hc⟩ := h.colours
  refine isSigmaCentredIn_of_covering_colours (M := M.carrier) P
    (hP ▸ aleph1In_mem) hE (hP ▸ hc.total) ?_
  rw [hP, hl]
  exact (coloursForm_iff.mpr hc).2.2

/-- The first-order form of `IsCentredOrder`. -/
@[expose] def OrderForm (T : Set ZFSet.{u}) (O R w Φ : ZFSet.{u}) : Prop :=
  ((∀ z ∈ R, ∃ a ∈ O, ∃ b ∈ O, z = ZFSet.pair a b) ∧ (∀ x ∈ O, ZFSet.pair x x ∈ R) ∧
    (∃ z ∈ O, (∀ y ∈ z, y ∉ z) ∧ ∀ x ∈ O, ZFSet.pair x z ∈ R) ∧
      ∀ x ∈ O, ∀ y ∈ O, ∀ z ∈ O, ZFSet.pair x y ∈ R → ZFSet.pair y z ∈ R → ZFSet.pair x z ∈ R) ∧
    ∃ E ∈ T, ColoursForm O R E w Φ

theorem orderForm_def (o r w f : ℕ) : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
    OrderForm T (ρ o) (ρ r) (ρ w) (ρ f) :=
  ((PureDelta0.ball r (.bex (o + 1) (.bex (o + 2) (.isPair 1 0 2)))).and
    ((PureDelta0.ball o (.pair_mem 0 0 (r + 1))).and
      ((PureDelta0.bex o ((PureDelta0.ball 0 (PureDelta0.mem 0 1).not).and
        (.ball (o + 1) (.pair_mem 0 1 (r + 2))))).and
          (.ball o (.ball (o + 1) (.ball (o + 2) ((PureDelta0.pair_mem 2 1 (r + 3)).imp
            ((PureDelta0.pair_mem 1 0 (r + 3)).imp (.pair_mem 2 0 (r + 3)))))))))).toPureFormula.and
    (PureFormula.ex (coloursForm_def (o + 1) (r + 1) 0 (w + 1) (f + 1)).toPureFormula)

theorem orderForm_iff {T : Set ZFSet.{u}} {R : ZFSet.{u}} :
    OrderForm T (aleph1In M.carrier) R ZFSet.omega (finSets M.carrier) ↔
      IsCentredOrder T (aleph1In M.carrier) R := by
  have h0 : ∅ ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  constructor
  · rintro ⟨⟨h1, h2, ⟨z, -, hz, h3⟩, h4⟩, E, hE, h5⟩
    obtain rfl : z = ∅ := (ZFSet.eq_empty z).mpr fun y hy ↦ hz y hy hy
    have hs : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) :=
      fun z hz ↦ ZFSet.mem_prod.mpr (h1 z hz)
    refine ⟨hs, h2, h3, fun ξ η ζ h h' ↦ ?_, E, hE, coloursForm_iff.mp h5⟩
    obtain ⟨m1, m2⟩ := ZFSet.pair_mem_prod.mp (hs h)
    exact h4 ξ m1 η m2 ζ (ZFSet.pair_mem_prod.mp (hs h')).2 h h'
  · intro h
    obtain ⟨E, hE, hc⟩ := h.colours
    exact ⟨⟨fun z hz ↦ ZFSet.mem_prod.mp (h.subset hz), h.refl, ⟨∅, h0,
      fun _ hy ↦ (ZFSet.notMem_empty _ hy).elim, h.top⟩, fun x _ y _ z _ ↦ h.trans x y z⟩, E, hE,
        coloursForm_iff.mpr hc⟩

/-- The parameter for the formulas. -/
@[expose] noncomputable def params (M : CTM.{u}) (c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair c (ZFSet.pair ZFSet.omega (finSets M.carrier))

theorem params_mem {c : ZFSet.{u}} (hc : c ∈ M.carrier) : params M c ∈ M.carrier :=
  pair_mem hc (pair_mem omega_mem finSets_mem)

/-- **A name for the colouring.** If the relation used at a stage is σ-centred in all extensions,
then there is a name for a colouring. -/
theorem exists_colours_name (B : Book M) (hα : α ∈ aleph2In M.carrier)
    (h : ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      IsCentredOrder (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hα K)) :
    ∃ F ∈ fsNicePreorders M.carrier, ∀ K, IsGeneric (B.poset (B.index_lt hα)) K →
      Colours (aleph1In M.carrier) (B.rel hα K) (B.listed (B.index_lt hα) F K) := by
  let Θ (_ : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop := ∃ c q, ρ 3 = ZFSet.pair c q ∧
    ∃ w f, q = ZFSet.pair w f ∧ ColoursForm (ρ 2) (ρ 1) (ρ 0) w f
  have hΘ : PureFormula Θ :=
    .bex_pair 3 (.bex_pair 0 (coloursForm_def 6 5 4 1 0).toPureFormula)
  have he (T : Set ZFSet.{u}) (E R : ZFSet.{u}) :
      Θ T (Avoid.env E R (aleph1In M.carrier) (params M ∅)) ↔ Colours (aleph1In M.carrier) R E := by
    rw [← coloursForm_iff]
    constructor
    · rintro ⟨c, q, h1, w, f, h2, h⟩
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp (show params M ∅ = _ from h1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact h
    · exact fun h ↦ ⟨_, _, rfl, _, _, rfl, h⟩
  have hrel (K : Set ZFSet.{u}) : B.rel hα K = B.listed (B.index_lt hα) (apply B.f α) K := rfl
  obtain ⟨F, hF, hFK⟩ := B.exists_companion_name hα hΘ (Book.name_mem hα)
    (params_mem (empty_mem M.carrier)) fun K hK ↦ by
      obtain ⟨E, hE, hc⟩ := (h K hK).colours
      exact ⟨E, hE, hc.subset, (he (M.extend _ hK).carrier E _).mpr (hrel K ▸ hc)⟩
  exact ⟨F, hF, fun K hK ↦ hrel K ▸ (he (M.extend _ hK).carrier _ _).mp (hFK K hK)⟩

/-- **A name for a σ-centred companion.** For each named relation there is a name for a σ-centred
order which has the first-order property `Θ` in all extensions in which some σ-centred order has
it. -/
theorem exists_centred_name (B : Book M) (hα : α ∈ aleph2In M.carrier)
    {Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΘ : PureFormula Θ) {F₀ c : ZFSet.{u}}
    (hF₀ : F₀ ∈ fsNicePreorders M.carrier) (hc : c ∈ M.carrier) :
    ∃ F ∈ fsNicePreorders M.carrier, ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      IsCentredOrder (M.extend _ hK).carrier (aleph1In M.carrier)
          (B.listed (B.index_lt hα) F K) ∧
        ((∃ R ∈ (M.extend _ hK).carrier,
          IsCentredOrder (M.extend _ hK).carrier (aleph1In M.carrier) R ∧
            Θ (M.extend _ hK).carrier
              (Avoid.env R (B.listed (B.index_lt hα) F₀ K) (aleph1In M.carrier) c)) →
          Θ (M.extend _ hK).carrier (Avoid.env (B.listed (B.index_lt hα) F K)
            (B.listed (B.index_lt hα) F₀ K) (aleph1In M.carrier) c)) := by
  let Ψ (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop := ∃ c q, ρ 3 = ZFSet.pair c q ∧
    ∃ w f, q = ZFSet.pair w f ∧ OrderForm T (ρ 2) (ρ 0) w f ∧
      ((∃ R ∈ T, OrderForm T (ρ 2) R w f ∧ Θ T (Avoid.env R (ρ 1) (ρ 2) c)) →
        Θ T (Avoid.env (ρ 0) (ρ 1) (ρ 2) c))
  have hr (ρ : ℕ → ZFSet.{u}) (r s o c : ℕ) :
      (ρ ∘ fun | 0 => r | 1 => s | 2 => o | _ => c : ℕ → ZFSet.{u}) =
        Avoid.env (ρ r) (ρ s) (ρ o) (ρ c) := by
    funext i
    match i with
    | 0 | 1 | 2 | _ + 3 => rfl
  have hΘr (r s o c : ℕ) : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
      Θ T (Avoid.env (ρ r) (ρ s) (ρ o) (ρ c)) := by
    have h := hΘ.reindex fun | 0 => r | 1 => s | 2 => o | _ => c
    simpa only [hr] using h
  have hΨ : PureFormula Ψ :=
    -- the variables are `f, w, q, c, R, S, O`
    .bex_pair 3 (.bex_pair 0 ((orderForm_def 6 4 1 0).and
      ((PureFormula.ex ((orderForm_def 7 0 2 1).and (hΘr 0 6 7 4))).imp (hΘr 4 5 6 3))))
  have he (T : Set ZFSet.{u}) (R S : ZFSet.{u}) :
      Ψ T (Avoid.env R S (aleph1In M.carrier) (params M c)) ↔
        IsCentredOrder T (aleph1In M.carrier) R ∧
          ((∃ R ∈ T, IsCentredOrder T (aleph1In M.carrier) R ∧
            Θ T (Avoid.env R S (aleph1In M.carrier) c)) →
              Θ T (Avoid.env R S (aleph1In M.carrier) c)) := by
    simp only [← orderForm_iff]
    constructor
    · rintro ⟨c', q, h1, w, f, h2, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show params M c = _ from h1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact h
    · exact fun h ↦ ⟨_, _, rfl, _, _, rfl, h⟩
  obtain ⟨F, hF, hFK⟩ := B.exists_companion_name hα hΨ hF₀ (params_mem hc) fun K hK ↦ by
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hO : aleph1In M.carrier ∈ (M.extend _ hK).carrier := hs aleph1In_mem
    by_cases h : ∃ R ∈ (M.extend _ hK).carrier,
        IsCentredOrder (M.extend _ hK).carrier (aleph1In M.carrier) R ∧
          Θ (M.extend _ hK).carrier
            (Avoid.env R (B.listed (B.index_lt hα) F₀ K) (aleph1In M.carrier) c)
    · obtain ⟨R, hR, hc, hΘR⟩ := h
      exact ⟨R, hR, hc.subset, (he _ _ _).mpr ⟨hc, fun _ ↦ hΘR⟩⟩
    · exact ⟨_, prod_mem hO hO, fun _ h ↦ h, (he _ _ _).mpr ⟨isCentredOrder_prod hO
        (omega_subset_aleph1In ZFSet.omega_zero), fun h' ↦ (h h').elim⟩⟩
  exact ⟨F, hF, fun K hK ↦ (he _ _ _).mp (hFK K hK)⟩

assert_standard_axioms Book.exists_companion_name
assert_standard_axioms exists_colours_name
assert_standard_axioms exists_centred_name

end PnRows

end TopologyByExample.Forcing
