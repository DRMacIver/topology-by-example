/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.NamedOrder
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.LaverHitting.Names
import all TopologyByExample.Forcing.QSetIteration.Truth

/-!
# The least name for an order with a given property

Let `Φ` be a property of orders on subsets of `X` which is given by a formula. Its parameters are
sets of the ground model and one more set which has a name at each stage of the iteration. We choose
at each stage the least name for an order with this property, with respect to a well-order of the
ground model. This is a definable operation. So there is a countable support iteration in which the
iterand at each stage is an order with the property `Φ`, if there is one in the model of the stage.
It is not necessary that the property determines the order, or that the order is definable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.NamedOrder

open TransitiveModel PartitionForcing PartitionForcing.Different ProperIteration TreePoset

/-- A definable predicate may be specialised at infinitely many variables. -/
theorem definable_specialise {V : Set ZFSet.{u}} [TransitiveModel V]
    {R : (ℕ → ZFSet.{u}) → Prop} (hR : DefinablePred V R) {c : ℕ → ZFSet.{u}}
    (hc : ∀ i, c i ∈ V) : DefinablePred V fun ρ ↦ R (interleave ρ c) := by
  obtain ⟨φ, σ, hσ, h⟩ := hR
  have hi {a b : ℕ → ZFSet.{u}} (ha : ∀ i, a i ∈ V) (hb : ∀ i, b i ∈ V) (i : ℕ) :
      interleave a b i ∈ V := by
    unfold interleave
    split_ifs
    exacts [ha _, hb _]
  let f (n : ℕ) : ℕ := if n % 2 = 0 then (if (n / 2) % 2 = 0 then 2 * (n / 2 / 2)
    else 2 * (2 * (n / 2 / 2)) + 1) else 2 * (2 * (n / 2) + 1) + 1
  refine ⟨φ.reindex f, interleave c σ, hi hc hσ, fun ρ hρ ↦ ?_⟩
  refine (h _ (hi hρ hc)).trans ?_
  rw [realize_reindex]
  have he : interleave ρ (interleave c σ) ∘ f = interleave (interleave ρ c) σ := by
    funext n
    simp only [Function.comp_apply, f, interleave]
    split_ifs <;> first | omega | (congr 1; omega)
  rw [he]

/-! ### The property -/

/-- The formula for orders on a subset of the set given by the variable `2`. The variable `3` is the
order with one element. -/
def OrderF (r : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  (∀ z ∈ r, ∃ x ∈ ρ 0, ∃ y ∈ ρ 0, z = ZFSet.pair x y) ∧ (∀ z ∈ ρ 1, z ∈ r) ∧
    (∀ x ∈ ρ 0, ∀ y ∈ ρ 0, ZFSet.pair x y ∈ r → (ZFSet.pair x x ∈ r ∧ ZFSet.pair y y ∈ r) ∧
      ∀ e ∈ ρ 0, ZFSet.pair e e ∈ ρ 1 → ZFSet.pair x e ∈ r) ∧
    ∀ x ∈ ρ 0, ∀ y ∈ ρ 0, ∀ z ∈ ρ 0, ZFSet.pair x y ∈ r → ZFSet.pair y z ∈ r → ZFSet.pair x z ∈ r

/-- The formula describes the orders. -/
theorem orderF_iff {X r : ZFSet.{u}} (h0 : ∅ ∈ X) {ρ : ℕ → ZFSet.{u}} (h : ρ 0 = X)
    (h' : ρ 1 = trivialOrder) : OrderF r ρ ↔ IsOrderOn X r := by
  unfold OrderF IsOrderOn
  rw [h, h']
  have hm {x y : ZFSet.{u}} : ZFSet.pair x y ∈ trivialOrder.{u} ↔ x = ∅ ∧ y = ∅ :=
    ZFSet.mem_singleton.trans ZFSet.pair_inj
  refine and_congr ⟨fun h z hz ↦ ZFSet.mem_prod.mpr (h z hz),
    fun h z hz ↦ ZFSet.mem_prod.mp (h hz)⟩ (and_congr ?_ (and_congr_left' ?_))
  · exact ⟨fun h ↦ h _ (ZFSet.mem_singleton.mpr rfl),
      fun h z hz ↦ (ZFSet.mem_singleton.mp hz).symm ▸ h⟩
  · refine forall₂_congr fun x _ ↦ forall₂_congr fun y _ ↦ imp_congr_right fun _ ↦
      and_congr_right fun _ ↦ ⟨fun h ↦ h ∅ h0 (hm.mpr ⟨rfl, rfl⟩), fun h e _ he ↦ ?_⟩
    rw [(hm.mp he).1]
    exact h

/-- The variables for a property: the order, the set which depends on the stage, and the
parameters. -/
def vars (r a : ZFSet.{u}) (par : ℕ → ZFSet.{u}) : ℕ → ZFSet.{u} := envCons r (envCons a par)

/-- The order `r` has the property `Φ`, or no order has this property and `r` has one element. -/
def Chosen (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (X a : ZFSet.{u}) (par : ℕ → ZFSet.{u})
    (T : Set ZFSet.{u}) (r : ZFSet.{u}) : Prop :=
  IsOrderOn X r ∧ (Φ T (vars r a par) ∨
    (¬∃ s ∈ T, IsOrderOn X s ∧ Φ T (vars s a par)) ∧ r = trivialOrder)

/-- The formula for `Chosen`. The variables `2` and `3` are the set and the order with one
element. -/
def ChosenF (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (T : Set ZFSet.{u})
    (ρ : ℕ → ZFSet.{u}) : Prop :=
  OrderF (ρ 0) (fun i ↦ ρ (i + 2)) ∧ (Φ T (vars (ρ 0) (ρ 1) fun i ↦ ρ (i + 4)) ∨
    (¬∃ s ∈ T, OrderF s (fun i ↦ ρ (i + 2)) ∧ Φ T (vars s (ρ 1) fun i ↦ ρ (i + 4))) ∧
      ρ 0 = ρ 3)

open CanjarIteration in
/-- The formula for orders is uniform. -/
theorem pure_orderF (k : ℕ) :
    PureFormula fun _ (ρ : ℕ → ZFSet.{u}) ↦ OrderF (ρ 0) (fun i ↦ ρ (i + k + 1)) := by
  have h : PureFormula fun _ (ρ : ℕ → ZFSet.{u}) ↦ OrderF (ρ 0) (fun i ↦ ρ (i + 1)) := by
    unfold OrderF
    refine .and (pure_ball 0 (pure_bex 2 (pure_bex 3 (PureDelta0.isPair 1 0 2).toPureFormula))) ?_
    pure_terms
  refine (h.reindex (fun | 0 => 0 | i + 1 => i + k + 1)).of_iff fun _ _ _ _ ↦ Iff.rfl

/-- The property is given by a formula. -/
theorem pure_chosenF {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΦ : PureFormula Φ) :
    PureFormula (ChosenF Φ) := by
  have h1 : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
      Φ T (vars (ρ 0) (ρ 1) fun i ↦ ρ (i + 4)) := by
    refine (hΦ.reindex (fun | 0 => 0 | 1 => 1 | i + 2 => i + 4)).of_iff fun T _ ρ _ ↦ ?_
    apply Iff.of_eq
    congr 1
    funext i
    rcases i with _ | _ | i <;> rfl
  have h2 : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
      Φ T (vars (ρ 0) (ρ 2) fun i ↦ ρ (i + 5)) := by
    refine (hΦ.reindex (fun | 0 => 0 | 1 => 2 | i + 2 => i + 5)).of_iff fun T _ ρ _ ↦ ?_
    apply Iff.of_eq
    congr 1
    funext i
    rcases i with _ | _ | i <;> rfl
  exact (pure_orderF 1).and (h1.or ((PureFormula.ex ((pure_orderF 2).and h2)).not.and
    (PureDelta0.eq 0 3).toPureFormula))

/-! ### The least name -/

/-- The poset with the set of conditions `P` and the order `le` has the `ℵ₂`-chain condition, and
its conditions are small. -/
def Fine (V : Set ZFSet.{u}) [TransitiveModel V] (P le : ZFSet.{u}) : Prop :=
  P ⊆ PartitionForcing.Small V ∧ ∀ A ∈ V, A ⊆ P →
    (∀ p ∈ A, ∀ q ∈ A, p ≠ q → ¬∃ r ∈ P, ZFSet.pair r p ∈ le ∧ ZFSet.pair r q ∈ le) →
      HasInjectionIn V A (aleph1In V)

theorem fine_iff {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V) :
    Fine V P.P P.le ↔ HasAleph2CC V P ∧ P.P ⊆ PartitionForcing.Small V :=
  ⟨fun ⟨h, h'⟩ ↦ ⟨fun A hA ha ↦ h' A hA ha.1 ha.2, h⟩,
    fun ⟨h, h'⟩ ↦ ⟨h', fun A hA hs ha ↦ h A hA ⟨hs, ha⟩⟩⟩

/-- Being fine is definable. -/
theorem definable_fine {V : Set ZFSet.{u}} [TransitiveModel V] : Definable2 V (Fine V) := by
  have h1 := aleph1In_mem (M := V)
  have hs := small_mem (V := V)
  unfold Fine HasInjectionIn IsInjection
  zfdef

/-- The data for the choice of orders. -/
structure Choice (M : CTM.{u}) (X : ZFSet.{u}) where
  /-- The property of orders. -/
  form : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop
  /-- The parameters. -/
  par : ℕ → ZFSet.{u}
  /-- The name for the set which depends on the stage. -/
  aux : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}
  pure : PureFormula form
  par_mem : ∀ i, par i ∈ M.carrier
  X_mem : X ∈ M.carrier
  X_small : X ⊆ PartitionForcing.Small M.carrier
  empty_mem_X : ∅ ∈ X
  aux_mem : ∀ {β P le}, β ∈ M.carrier → P ∈ M.carrier → le ∈ M.carrier → aux β P le ∈ M.carrier
  definable_aux : DefinablePred M.carrier fun ρ ↦ ρ 3 = aux (ρ 0) (ρ 1) (ρ 2)
  isName_aux : ∀ {β}, β ∈ M.carrier → ∀ P : ForcingPoset M.carrier, P.one = ∅ →
    IsName P.P (aux β P.P P.le)

namespace Choice

variable {M : CTM.{u}} {X : ZFSet.{u}} (E : Choice M X)

/-- The names in the formula: a name for the order, the name for the set which depends on the stage,
and the canonical names of the parameters. -/
def env (β P le τ : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  envCons τ <| envCons (E.aux β P le) <| envCons (check ∅ X) <| envCons (check ∅ trivialOrder)
    fun i ↦ check ∅ (E.par i)

/-- The set `τ` is a name for an order with the property, or for the order with one element if there
is no order with the property. -/
def Good (β P le τ : ZFSet.{u}) : Prop :=
  IsName P τ ∧
    UniformForces M.carrier P le (pure_chosenF E.pure).exists_formula.choose ∅ (E.env β P le τ)

private theorem trivialOrder_mem {V : Set ZFSet.{u}} [TransitiveModel V] :
    trivialOrder.{u} ∈ V :=
  singleton_mem (pair_mem (empty_mem V) (empty_mem V))

/-- Being good is definable. -/
theorem definable_good : DefinablePred M.carrier fun ρ ↦ E.Good (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have he := empty_mem M.carrier
  let c : ℕ → ZFSet.{u} := fun
    | 0 => ∅
    | 1 => check ∅ X
    | 2 => check ∅ trivialOrder
    | i + 3 => check ∅ (E.par i)
  have hc (i) : c i ∈ M.carrier := by
    rcases i with _ | _ | _ | i
    exacts [he, check_mem he E.X_mem, check_mem he trivialOrder_mem, check_mem he (E.par_mem i)]
  let σ : ℕ → ℕ := fun
    | 0 => 8
    | 1 => 0
    | i + 2 => 2 * (i + 1) + 1
  have h := definable_specialise (DefinablePred.uniformForces (M := M.carrier)
    (pure_chosenF E.pure).exists_formula.choose 4 6 1 σ) hc
  have ha := E.definable_aux.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)
  refine ((DefinablePred.isName 1 3).and (DefinablePred.ex (ha.and h))).of_iff fun ρ hρ ↦
    and_congr_right fun _ ↦ ?_
  have key (a : ZFSet.{u}) : interleave (envCons a ρ) c ∘ σ = envCons (ρ 3) (envCons a <|
      envCons (check ∅ X) <| envCons (check ∅ trivialOrder) fun i ↦ check ∅ (E.par i)) := by
    funext i
    rcases i with _ | _ | i
    · have h0 : σ 0 = 2 * 4 := by simp [σ]
      rw [Function.comp_apply, h0]
      exact interleave_even _ _ 4
    · have h0 : σ (0 + 1) = 2 * 0 := by simp [σ]
      rw [Function.comp_apply, h0]
      exact interleave_even _ _ 0
    · refine (interleave_odd _ _ _).trans ?_
      rcases i with _ | _ | i <;> rfl
  constructor
  · rintro ⟨a, -, ha, h⟩
    have ha' : a = E.aux (ρ 0) (ρ 1) (ρ 2) := ha
    subst ha'
    change UniformForces _ (ρ 1) (ρ 2) _ ∅ _ at h
    rw [key] at h
    exact h
  · intro h
    refine ⟨_, E.aux_mem (hρ 0) (hρ 1) (hρ 2), rfl, ?_⟩
    change UniformForces _ (ρ 1) (ρ 2) _ ∅ _
    rw [key]
    exact h

section Forcing

variable {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier) (ho : P.one = ∅)

include hβ in
private theorem env_mem {τ : ZFSet.{u}} (hτ : τ ∈ M.carrier) (i : ℕ) :
    E.env β P.P P.le τ i ∈ M.carrier := by
  have he := empty_mem M.carrier
  rcases i with _ | _ | _ | _ | i
  exacts [hτ, E.aux_mem hβ P.P_mem P.le_mem, check_mem he E.X_mem, check_mem he trivialOrder_mem,
    check_mem he (E.par_mem i)]

include hβ ho in
private theorem isName_env {τ : ZFSet.{u}} (hτ : IsName P.P τ) (i : ℕ) :
    IsName P.P (E.env β P.P P.le τ i) := by
  have h0 : ∅ ∈ P.P := ho ▸ P.one_mem_P
  rcases i with _ | _ | _ | _ | i
  exacts [hτ, E.isName_aux hβ P ho, isName_check h0 _, isName_check h0 _, isName_check h0 _]

include hβ ho in
/-- The formula in a generic extension. -/
private theorem realize_iff {τ : ZFSet.{u}} (hτ : τ ∈ M.carrier) (hn : IsName P.P τ)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    Realize (genericExtension M.carrier P.P G) (pure_chosenF E.pure).exists_formula.choose
      (val G ∘ E.env β P.P P.le τ) ↔ Chosen E.form X (val G (E.aux β P.P P.le)) E.par
        (M.extend P hG).carrier (val G τ) := by
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  refine ((pure_chosenF E.pure).exists_formula.choose_spec (genericExtension M.carrier P.P G)
    (M.extend P hG).model.trans _ fun i ↦ ⟨_, E.env_mem hβ P hτ i, E.isName_env hβ P ho hn i,
      rfl⟩).trans ?_
  have he : val G ∘ E.env β P.P P.le τ = envCons (val G τ) (envCons (val G (E.aux β P.P P.le)) <|
      envCons X <| envCons trivialOrder E.par) := by
    funext i
    rcases i with _ | _ | _ | _ | i
    exacts [rfl, rfl, val_check h0 _, val_check h0 _, val_check h0 _]
  change ChosenF E.form _ (val G ∘ E.env β P.P P.le τ) ↔ _
  rw [he]
  have ho (s : ZFSet.{u}) : OrderF s (fun i ↦ (envCons (val G τ)
      (envCons (val G (E.aux β P.P P.le)) <| envCons X <| envCons trivialOrder E.par)) (i + 2)) ↔
        IsOrderOn X s := orderF_iff E.empty_mem_X rfl rfl
  unfold ChosenF Chosen
  simp only [ho]
  exact Iff.rfl

include hβ ho in
/-- The meaning of good names. -/
theorem good_iff {τ : ZFSet.{u}} (hτ : τ ∈ M.carrier) : E.Good β P.P P.le τ ↔ IsName P.P τ ∧
    ∀ G (hG : IsGeneric P G), Chosen E.form X (val G (E.aux β P.P P.le)) E.par
      (M.extend P hG).carrier (val G τ) := by
  refine and_congr_right fun hn ↦ ?_
  have h0 : ∅ ∈ P.P := ho ▸ P.one_mem_P
  rw [uniformForces_iff_forces P _ (empty_mem _) (E.env_mem hβ P hτ),
    forces_iff_forall_generic M P _ h0 (E.env_mem hβ P hτ) (E.isName_env hβ P ho hn)]
  exact ⟨fun h G hG ↦ (E.realize_iff hβ P ho hτ hn hG).mp (h G hG (ho ▸ hG.one_mem)),
    fun h G hG _ ↦ (E.realize_iff hβ P ho hτ hn hG).mpr (h G hG)⟩

/-- The set in which we choose names: all sets of small sets. -/
def ambient (M : CTM.{u}) : ZFSet.{u} := powersetIn M.carrier (PartitionForcing.Small M.carrier)

theorem ambient_mem : ambient M ∈ M.carrier := powersetIn_mem small_mem

include hβ ho in
/-- There are good names if the poset has the `ℵ₂`-chain condition and its conditions are small. -/
theorem exists_good (hf : Fine M.carrier P.P P.le) : ∃ τ ∈ ambient M, E.Good β P.P P.le τ := by
  have hP := P.P_mem
  have h0 : ∅ ∈ P.P := ho ▸ P.one_mem_P
  have hXX := prod_mem E.X_mem E.X_mem
  have hC := checkN_mem hXX
  let B := powN M.carrier P.P (checkN (ZFSet.prod X X))
  have hB : B ∈ M.carrier := powN_mem hP hC
  have hBn (σ) (hσ : σ ∈ B) : IsName P.P σ := by
    rw [isName_iff]
    intro z hz
    obtain ⟨c, hc, p, hp, rfl⟩ := ZFSet.mem_prod.mp (((mem_powN hP hC).mp hσ).2 hz)
    obtain ⟨x, -, rfl⟩ := mem_checkN.mp hc
    exact ⟨_, p, rfl, hp, isName_check h0 x⟩
  let φ := (pure_chosenF E.pure).exists_formula.choose
  have hBM {σ} (hσ : σ ∈ B) : σ ∈ M.carrier := trans hB hσ
  have hex {G : Set ZFSet.{u}} (hG : IsGeneric P G) : ∃ σ ∈ B,
      Chosen E.form X (val G (E.aux β P.P P.le)) E.par (M.extend P hG).carrier (val G σ) := by
    obtain ⟨r, hr, h⟩ : ∃ r ∈ (M.extend P hG).carrier,
        Chosen E.form X (val G (E.aux β P.P P.le)) E.par (M.extend P hG).carrier r := by
      by_cases h : ∃ s ∈ (M.extend P hG).carrier, IsOrderOn X s ∧
          E.form (M.extend P hG).carrier (vars s (val G (E.aux β P.P P.le)) E.par)
      · obtain ⟨s, hs, h, h'⟩ := h
        exact ⟨s, hs, h, .inl h'⟩
      · exact ⟨_, trivialOrder_mem, isOrderOn_trivialOrder E.empty_mem_X, .inr ⟨h, rfl⟩⟩
    obtain ⟨σ, hσ, hσn, rfl⟩ := hr
    obtain ⟨τ, hτ, hv⟩ := exists_niceN M P ho hXX hσ hσn
    exact ⟨τ, (ZFSet.mem_sep.mp hτ).1, (hv G hG h.1.1).symm ▸ h⟩
  obtain ⟨A, μ, hA, hAa, hspec, hpred, hμ, hμn⟩ := mixName_exists M P h0 hB hBn
    (definable_forces_cons M P φ (ν := fun i ↦ E.env β P.P P.le ∅ (i + 1))
      fun i ↦ E.env_mem hβ P (empty_mem _) (i + 1)) fun r hr _ ↦ by
    obtain ⟨G, hG, hrG⟩ := exists_generic M P hr
    obtain ⟨σ, hσ, h⟩ := hex hG
    obtain ⟨a, ha, haf⟩ := (truth_lemma hG φ (E.env_mem hβ P (hBM hσ))
      (E.isName_env hβ P ho (hBn σ hσ))).mp
        ((E.realize_iff hβ P ho (hBM hσ) (hBn σ hσ) hG).mpr h)
    obtain ⟨v, hv, hvr, hva⟩ := hG.directed hrG ha
    exact ⟨v, hG.subset hv, hvr, σ, hσ, Forces.mono haf hva⟩
  have hall {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
      Chosen E.form X (val G (E.aux β P.P P.le)) E.par (M.extend P hG).carrier (val G μ) := by
    obtain ⟨a, haG, haA⟩ := LaverHitting.generic_meets hG (ho ▸ hG.one_mem) hA hAa.1 hpred
    obtain ⟨-, σ, hσ, hf, he⟩ := hspec a haA
    rw [(truth_eq hG hμ (hBM hσ) hμn (hBn _ hσ)).mpr ⟨a, haG, he⟩]
    exact (E.realize_iff hβ P ho (hBM hσ) (hBn σ hσ) hG).mp
      ((truth_lemma hG φ (E.env_mem hβ P (hBM hσ)) (E.isName_env hβ P ho (hBn σ hσ))).mpr
        ⟨a, haG, hf⟩)
  obtain ⟨τ, hτ, hv⟩ := exists_niceN M P ho hXX hμ hμn
  have hτB := (ZFSet.mem_sep.mp hτ).1
  refine ⟨τ, (mem_powersetIn small_mem).mpr ⟨hBM hτB, fun z hz ↦ ?_⟩,
    (E.good_iff hβ P ho (hBM hτB)).mpr ⟨hBn τ hτB, fun G hG ↦ ?_⟩⟩
  · obtain ⟨c, hc, p, hp, rfl⟩ := ZFSet.mem_prod.mp (((mem_powN hP hC).mp hτB).2 hz)
    obtain ⟨x, hx, rfl⟩ := mem_checkN.mp hc
    obtain ⟨y, hy, y', hy', rfl⟩ := ZFSet.mem_prod.mp hx
    exact small_pair (small_check (small_pair (E.X_small hy) (E.X_small hy'))) (hf.1 hp)
  · rw [hv G hG (hall hG).1.1]
    exact hall hG

end Forcing

/-- A well-order of the sets of small sets. -/
def wellOrder (M : CTM.{u}) : ZFSet.{u} :=
  (exists_strictWellOrder_mem (ambient_mem (M := M))).choose

theorem wellOrder_mem : wellOrder M ∈ M.carrier :=
  (exists_strictWellOrder_mem (ambient_mem (M := M))).choose_spec.1

theorem isStrictWellOrder_wellOrder : IsStrictWellOrder (ambient M) (wellOrder M) :=
  (exists_strictWellOrder_mem (ambient_mem (M := M))).choose_spec.2

/-- The set `τ` is the least good name. -/
def Least (β P le τ : ZFSet.{u}) : Prop :=
  τ ∈ ambient M ∧ E.Good β P le τ ∧
    ∀ σ ∈ ambient M, ZFSet.pair σ τ ∈ wellOrder M → ¬E.Good β P le σ

/-- There is at most one least good name. -/
theorem Least.unique {E : Choice M X} {β P le σ τ : ZFSet.{u}} (h : E.Least β P le σ)
    (h' : E.Least β P le τ) : σ = τ := by
  rcases isStrictWellOrder_wellOrder.2.2.2.1 σ h.1 τ h'.1 with hl | he | hl
  exacts [(h'.2.2 σ h.1 hl h.2.1).elim, he, (h.2.2 τ h'.1 hl h'.2.1).elim]

/-- If there is a good name, then there is a least one. -/
theorem exists_least {β P le : ZFSet.{u}} (h : ∃ τ ∈ ambient M, E.Good β P le τ) :
    ∃ τ, E.Least β P le τ := by
  obtain ⟨τ, hτ, h⟩ := h
  obtain ⟨⟨m, hm⟩, hg, hmin⟩ := isStrictWellOrder_wellOrder.2.2.2.2.has_min
    {x : {z // z ∈ ambient M} | E.Good β P le x.val} ⟨⟨τ, hτ⟩, h⟩
  exact ⟨m, hm, hg, fun σ hσ hl h' ↦ hmin ⟨σ, hσ⟩ h' hl⟩

open Classical in
/-- The least good name over a poset with the `ℵ₂`-chain condition and small conditions. Over other
posets this is the canonical name for the order with one element. -/
def name (β P le : ZFSet.{u}) : ZFSet.{u} :=
  if h : Fine M.carrier P le ∧ ∃ τ, E.Least β P le τ then h.2.choose else check ∅ trivialOrder

theorem name_eq {β P le : ZFSet.{u}} (hf : Fine M.carrier P le) (h : ∃ τ, E.Least β P le τ) :
    E.Least β P le (E.name β P le) := by
  have h' : Fine M.carrier P le ∧ ∃ τ, E.Least β P le τ := ⟨hf, h⟩
  rw [name, dite_eq_left h']
  exact h'.2.choose_spec

theorem name_eq_check {β P le : ZFSet.{u}}
    (h : ¬(Fine M.carrier P le ∧ ∃ τ, E.Least β P le τ)) :
    E.name β P le = check ∅ trivialOrder := dite_eq_right h

/-- **The choice of orders.** -/
def orders : Orders M X where
  name := E.name
  X_mem := E.X_mem
  X_small := E.X_small
  name_mem {β P le} _ _ _ := by
    by_cases h : Fine M.carrier P le ∧ ∃ τ, E.Least β P le τ
    · exact trans ambient_mem (E.name_eq h.1 h.2).1
    · rw [E.name_eq_check h]
      exact check_mem (empty_mem _) trivialOrder_mem
  definable_name := by
    have hg := E.definable_good
    have hw := wellOrder_mem (M := M)
    have ha := ambient_mem (M := M)
    have ht : check ∅ trivialOrder.{u} ∈ M.carrier := check_mem (empty_mem _) trivialOrder_mem
    have hl : DefinablePred M.carrier fun ρ ↦ E.Least (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
      have h1 : DefinablePred M.carrier fun ρ ↦ ρ 3 ∈ ambient M := by zfdef
      have h2 := hg.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)
      have h3 : DefinablePred M.carrier fun ρ ↦ ZFSet.pair (ρ 0) (ρ 4) ∈ wellOrder M := by zfdef
      exact h1.and (hg.and (DefinablePred.ball_const trans ha (h3.imp h2.not)))
    have hf : DefinablePred M.carrier fun ρ ↦ Fine M.carrier (ρ 1) (ρ 2) :=
      definable_fine.reindex (fun | 0 => 1 | _ => 2)
    have he : DefinablePred M.carrier fun ρ ↦ ρ 3 = check ∅ trivialOrder := by zfdef
    have hx := DefinablePred.ex (hl.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0))
    refine ((hf.and hl).or ((hf.and hx).not.and he)).of_iff fun ρ hρ ↦ ?_
    have hx' : (∃ x ∈ M.carrier, E.Least (ρ 0) (ρ 1) (ρ 2) x) ↔ ∃ x, E.Least (ρ 0) (ρ 1) (ρ 2) x :=
      ⟨fun ⟨x, _, h⟩ ↦ ⟨x, h⟩, fun ⟨x, h⟩ ↦ ⟨x, trans ha h.1, h⟩⟩
    change (Fine M.carrier (ρ 1) (ρ 2) ∧ E.Least (ρ 0) (ρ 1) (ρ 2) (ρ 3) ∨
      ¬(Fine M.carrier (ρ 1) (ρ 2) ∧ ∃ x ∈ M.carrier, E.Least (ρ 0) (ρ 1) (ρ 2) x) ∧
        ρ 3 = check ∅ trivialOrder) ↔ _
    rw [hx']
    by_cases h : Fine M.carrier (ρ 1) (ρ 2) ∧ ∃ x, E.Least (ρ 0) (ρ 1) (ρ 2) x
    · have hn := E.name_eq h.1 h.2
      constructor
      · rintro (⟨-, h'⟩ | ⟨h', -⟩)
        exacts [h'.unique hn, (h' h).elim]
      · exact fun h' ↦ .inl ⟨h.1, h' ▸ hn⟩
    · rw [E.name_eq_check h]
      exact ⟨fun h' ↦ h'.elim (fun h' ↦ (h ⟨h'.1, _, h'.2⟩).elim) (·.2), fun h' ↦ .inr ⟨h, h'⟩⟩
  isName {β} hβ P ho := by
    by_cases h : Fine M.carrier P.P P.le ∧ ∃ τ, E.Least β P.P P.le τ
    · exact (E.name_eq h.1 h.2).2.1.1
    · rw [E.name_eq_check h]
      exact isName_check (ho ▸ P.one_mem_P) _
  isOrderOn {β} hβ P ho G hG := by
    by_cases h : Fine M.carrier P.P P.le ∧ ∃ τ, E.Least β P.P P.le τ
    · have hn := E.name_eq h.1 h.2
      exact (((E.good_iff hβ P ho (trans ambient_mem hn.1)).mp hn.2.1).2 G hG).1
    · rw [E.name_eq_check h, val_check (ho ▸ hG.one_mem)]
      exact isOrderOn_trivialOrder E.empty_mem_X
  trivial_or {β} hβ P ho := by
    by_cases h : Fine M.carrier P.P P.le ∧ ∃ τ, E.Least β P.P P.le τ
    · exact .inl ((fine_iff P).mp h.1)
    · refine .inr fun G hG ↦ ?_
      rw [E.name_eq_check h, val_check (ho ▸ hG.one_mem)]

/-- **The property of the chosen orders.** Over a poset with the `ℵ₂`-chain condition and small
conditions, the chosen order has the property if some order in the model of the stage has it, and
otherwise it has one element. -/
theorem chosen {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    Chosen E.form X (val G (E.aux β P.P P.le)) E.par (M.extend P hG).carrier
      (val G (E.orders.name β P.P P.le)) := by
  have hf := (fine_iff P).mpr ⟨hcc, hs⟩
  have hn := E.name_eq hf (E.exists_least (E.exists_good hβ P ho hf))
  exact ((E.good_iff hβ P ho (trans ambient_mem hn.1)).mp hn.2.1).2 G hG

end Choice

end TopologyByExample.Forcing.NamedOrder
