/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.QSetIteration.Truth
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Submodels.BoundedSeparation
public import TopologyByExample.Forcing.Submodels.Elementary
public import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Reflecting finite requests inside the generic filter

In the argument of A. Dow, *Compact C-closed spaces need not be sequential*, it is
important to choose a second condition inside a countable elementary submodel and
in the same generic filter. We prove this for arbitrary ground-model sets of
conditions in the submodel. They need not be open or dense.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow

open TopologyByExample.Forcing TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {G : Set ZFSet.{u}} {N A X E z : ZFSet.{u}}

/-- A countable elementary submodel containing the forcing data. -/
structure Hull (P : ForcingPoset V) (N : ZFSet.{u}) : Prop where
  model : ∃ θ ∈ V, IsRegularCardinalIn V θ ∧ aleph1In V ∈ θ ∧
    IsCountableElemSubmodel V N (heredCardLtIn V θ)
  domain : P.P ∈ N
  order : P.le ∈ N

namespace Hull

/-- Choose the submodel containing all the requested parameters. -/
theorem choose (P : ForcingPoset V) (hx : X ∈ V) (hc : IsCountableIn V X) :
    ∃ N, Hull P N ∧ X ⊆ N := by
  let Y := insert P.P (insert P.le X)
  have hm : Y ∈ V := insert_mem P.P_mem (insert_mem P.le_mem hx)
  have hy : IsCountableIn V Y := isCountableIn_insert P.P_mem (insert_mem P.le_mem hx)
    (isCountableIn_insert P.le_mem hx hc)
  obtain ⟨θ, ht, hr, ho, hY⟩ := exists_regular_uncountable_cardinal_with hm
  obtain ⟨N, -, hn, he⟩ := exists_countable_elemSubmodel (heredCardLtIn_mem ht) hm
    (heredCardLtIn_isTransitive ht hr.1 _ hY) hy
  exact ⟨N, ⟨⟨θ, ht, hr, ho, he⟩, hn (ZFSet.mem_insert _ _),
    hn (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))⟩,
    fun _ h ↦ hn (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ h))⟩

/-- The submodel cuts out a countable initial segment of the first uncountable ordinal. -/
theorem cut (h : Hull P N) : N ∩ aleph1In V ∈ aleph1In V := by
  obtain ⟨θ, ht, hr, ho, he⟩ := h.model
  exact (elemSubmodel_inter_aleph1In_isOrdinal ht hr ho he).2

/-- An element of the submodel which is countable in the ground model is
contained in the submodel. -/
theorem small (h : Hull P N) (ha : A ∈ N) (hc : IsCountableIn V A) : A ⊆ N := by
  obtain ⟨θ, ht, hr, ho, he⟩ := h.model
  exact elemSubmodel_countable_subset ht hr (hr.1.1.isTransitive.mem_trans omega_mem_aleph1In ho)
    he.2.2 ha hc

/-- Nonempty members of the submodel meet it. -/
theorem witness (h : Hull P N) (ha : A ∈ N) (hex : ∃ a, a ∈ A) : ∃ a ∈ A, a ∈ N := by
  obtain ⟨θ, ht, hr, -, he⟩ := h.model
  obtain ⟨a, ha'⟩ := hex
  have hh := heredCardLtIn_isTransitive ht hr.1 _ (he.2.2.1 ha) ha'
  obtain ⟨b, hb, hb'⟩ := elemSubmodel_witness he.2.2 (φ := .mem 0 1)
    (ρ := fun _ ↦ A) (fun _ ↦ ha) ⟨a, hh, ha'⟩
  exact ⟨b, hb', hb⟩

/-- Bounded separation from a set of conditions or possible decisions. -/
theorem sep (h : Hull P N) (ha : A ∈ N) {Q : ZFSet.{u} → Prop}
    {R : (ℕ → ZFSet.{u}) → Prop} (hd : PureDelta0 R)
    (l : List ZFSet.{u}) (hl : ∀ a ∈ l, a ∈ N)
    (heq : ∀ a ∈ A, R (envCons a (envOfList l)) ↔ Q a) : ZFSet.sep Q A ∈ N := by
  obtain ⟨θ, ht, hr, ho, he⟩ := h.model
  exact elemSubmodel_sep_mem_of_pureDelta0 ht hr
    (hr.1.1.isTransitive.mem_trans omega_mem_aleph1In ho) he ha hd l hl heq

/-- The countable chain condition makes the generic meet every dense subset
in the submodel at a condition of the submodel. -/
theorem dense (h : Hull P N) (hc : HasCCC V P) (hg : IsGeneric P G) (ha : A ∈ N)
    (hs : A ⊆ P.P) (hd : P.IsDense A) : ∃ p ∈ G, p ∈ A ∩ N := by
  obtain ⟨θ, ht, hr, -, he⟩ := h.model
  have hm : IsNGenericIn V P N P.one := by
    refine ⟨P.one_mem_P, fun D hD hsub hdense r hr' ↦ ?_⟩
    obtain ⟨C, hC, hmax, hCD⟩ := elemSubmodel_exists_maxAntichain_in ht hr he.2.2 P
      h.domain h.order hD hsub hdense
    have hCN := h.small hC (hc C (trans he.1 hC) hmax.1)
    obtain ⟨a, ha', har⟩ := hmax.2 r hr'.mem_left
    exact ⟨a, ZFSet.mem_inter.mpr ⟨hCD ha', hCN ha'⟩, har⟩
  exact generic_meets_dense_inter_submodel P he.1 (trans he.1 ha) ha hs hd hm hg hg.one_mem

/-- Reflect even a non-dense set of conditions met by this generic. -/
theorem reflect (h : Hull P N) (hc : HasCCC V P) (hg : IsGeneric P G) (ha : A ∈ N)
    (hs : A ⊆ P.P) (hh : ∃ p ∈ G, p ∈ A) : ∃ p ∈ G, p ∈ A ∩ N := by
  let D := ZFSet.sep (fun p ↦ (∃ a ∈ A, P.Le p a) ∨ ∀ a ∈ A, P.Incompat p a) P.P
  have hD : D ∈ N := h.sep h.domain
    ((PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).or
      (PureDelta0.ball 1 (PureDelta0.bex 4
        ((PureDelta0.pair_mem 0 2 4).and (PureDelta0.pair_mem 0 1 4))).not))
    [A, P.le, P.P] (by simp [ha, h.order, h.domain]) (fun _ _ ↦ Iff.rfl)
  have hd : P.IsDense D := by
    intro p hp
    by_cases hn : ∀ a ∈ A, P.Incompat p a
    · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr hn⟩, P.le_refl p hp⟩
    push Not at hn
    obtain ⟨a, ha', hn⟩ := hn
    obtain ⟨r, hr, h1, h2⟩ := (show P.Compat p a from not_not.mp hn)
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl ⟨a, ha', h2⟩⟩, h1⟩
  obtain ⟨q, hq, hq'⟩ := h.dense hc hg hD ZFSet.sep_subset hd
  obtain ⟨hqD, hqN⟩ := ZFSet.mem_inter.mp hq'
  obtain ⟨p, hp, hp'⟩ := hh
  obtain ⟨r, hr, h1, h2⟩ := hg.directed hq hp
  obtain ⟨a, ha', hqa⟩ := (ZFSet.mem_sep.mp hqD).2.resolve_right fun h' ↦
    h' p hp' ⟨r, hg.subset hr, h1, h2⟩
  have ht : ZFSet.sep (fun x ↦ P.Le q x) A ∈ N := h.sep ha (PureDelta0.pair_mem 1 0 2)
    [q, P.le] (by simp [hqN, h.order]) fun _ _ ↦ Iff.rfl
  obtain ⟨b, hb, hb'⟩ := h.witness ht ⟨a, ZFSet.mem_sep.mpr ⟨ha', hqa⟩⟩
  obtain ⟨hbA, hqb⟩ := ZFSet.mem_sep.mp hb
  exact ⟨b, hg.upward hq (hs hbA) hqb, ZFSet.mem_inter.mpr ⟨hbA, hb'⟩⟩

/-- Reflect a request with parameters coded by `z`. The condition in the
generic and a corresponding ground-model witness can both be chosen in the hull. -/
theorem request (h : Hull P N) (hc : HasCCC V P) (hg : IsGeneric P G)
    (he : E ∈ N) (hz : z ∈ N) (hx : X ∈ N)
    (hh : ∃ p ∈ G, ∃ x ∈ X, ZFSet.pair p (ZFSet.pair z x) ∈ E) :
    ∃ p ∈ G, p ∈ N ∧ ∃ x ∈ X, x ∈ N ∧ ZFSet.pair p (ZFSet.pair z x) ∈ E := by
  let D := ZFSet.sep (fun p ↦ ∃ x ∈ X, ZFSet.pair p (ZFSet.pair z x) ∈ E) P.P
  have raw (p z x e : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ρ p) (ZFSet.pair (ρ z) (ρ x)) ∈ ρ e) := by
    refine (PureDelta0.bex_ran e ((PureDelta0.isPair (z+1) (x+1) 0).and
      (PureDelta0.pair_mem (p+1) 0 (e+1)))).of_iff fun ρ ↦ ?_
    exact ⟨fun ⟨_, _, eq, h'⟩ ↦ eq ▸ h', fun h' ↦ ⟨_, mem_ran.mpr ⟨_, h'⟩, rfl, h'⟩⟩
  have hd : D ∈ N := h.sep h.domain (PureDelta0.bex 1 (raw 1 3 0 4))
    [X, z, E] (by simp [hx, hz, he]) fun _ _ ↦ Iff.rfl
  obtain ⟨p, hp, hm⟩ := hh
  obtain ⟨q, hq, hq'⟩ := h.reflect hc hg hd ZFSet.sep_subset
    ⟨p, hp, ZFSet.mem_sep.mpr ⟨hg.subset hp, hm⟩⟩
  obtain ⟨hqd, hqn⟩ := ZFSet.mem_inter.mp hq'
  obtain ⟨x, hx', ha⟩ := (ZFSet.mem_sep.mp hqd).2
  have ht : ZFSet.sep (fun y ↦ ZFSet.pair q (ZFSet.pair z y) ∈ E) X ∈ N :=
    h.sep hx (raw 1 2 0 3) [q, z, E] (by simp [hqn, hz, he]) fun _ _ ↦ Iff.rfl
  obtain ⟨y, hy, hyn⟩ := h.witness ht ⟨x, ZFSet.mem_sep.mpr ⟨hx', ha⟩⟩
  exact ⟨q, hq, hqn, y, (ZFSet.mem_sep.mp hy).1, hyn, (ZFSet.mem_sep.mp hy).2⟩

end Hull

/-- A condition from the hull has all its coordinates and values in the hull.
In particular all its values are below the cut. -/
theorem Hull.support (h : Hull P N) {p α β : ZFSet.{u}} (ha : α ∈ V)
    (hp : p ∈ fsDomain V α) (hn : p ∈ N) (hb : β ∈ dom p) :
    β ∈ N ∧ apply p β ∈ N ∩ aleph1In V := by
  obtain ⟨hm, hs, hf, hd⟩ := (mem_fsDomain ha).mp hp
  have hfin : Set.Finite {x | x ∈ p} := by
    refine ((IsFiniteIn.finite hd).image (fun x ↦ ZFSet.pair x (apply p x))).subset ?_
    intro y hy
    obtain ⟨x, -, z, -, rfl⟩ := ZFSet.mem_prod.mp (hs hy)
    exact ⟨x, mem_dom.mpr ⟨z, hy⟩, congrArg (ZFSet.pair x) (apply_eq_of_mem hf hy)⟩
  have hsub := h.small hn (isCountableIn_of_isFiniteIn hm (isFiniteIn_of_finite hm hfin))
  obtain ⟨θ, ht, hr, -, he⟩ := h.model
  have hpair := pair_apply_mem hf hb
  obtain ⟨h1, h2⟩ := elemSubmodel_pair_proj_mem ht hr he.2.2 (hsub hpair)
  exact ⟨h1, ZFSet.mem_inter.mpr ⟨h2, (ZFSet.pair_mem_prod.mp (hs hpair)).2⟩⟩

/-- For a formula of a pair of ground-model arguments, prepare one table before
choosing the hull. For each parameter in the hull, a true request in a generic
extension has a witness in the hull forced by a condition in the same filter and
the same hull. -/
theorem reflect_formula {M : CTM.{u}} (Q : ForcingPoset M.carrier)
    (hc : HasCCC M.carrier Q) {T : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (ht : PureFormula T) {Z : ZFSet.{u}} (hz : Z ∈ M.carrier) (hx : X ∈ M.carrier)
    {names consts : List ZFSet.{u}} (hn : ∀ σ ∈ names, σ ∈ M.carrier ∧ IsName Q.P σ)
    (hk : ∀ c ∈ consts, c ∈ M.carrier) :
    ∃ E ∈ M.carrier, ∀ N, Hull Q N → E ∈ N → X ∈ N → ∀ z ∈ Z, z ∈ N →
      ∀ G (hG : IsGeneric Q G), (∃ x ∈ X, T (M.extend Q hG).carrier
        (genericEnv Q.P G (ZFSet.pair z x) names consts)) →
      ∃ p ∈ G, p ∈ N ∧ ∃ x ∈ X, x ∈ N ∧
        ∀ K (hK : IsGeneric Q K), p ∈ K → T (M.extend Q hK).carrier
          (genericEnv Q.P K (ZFSet.pair z x) names consts) := by
  obtain ⟨E, he, hf, hval⟩ := exists_forcing_relation M Q ht (prod_mem hz hx) hn hk
  refine ⟨E, he, ?_⟩
  rintro N h hen hxn z hz' hzn G hg ⟨x, hx', ha⟩
  obtain ⟨p, hp, hp'⟩ := (hval G hg _ (ZFSet.pair_mem_prod.mpr ⟨hz', hx'⟩)).mp ha
  obtain ⟨q, hq, hqn, y, hy, hyn, hqy⟩ := h.request hc hg hen hzn hxn ⟨p, hp, x, hx', hp'⟩
  exact ⟨q, hq, hqn, y, hy, hyn, ((hf _ _).mp hqy).2.2⟩

end TopologyByExample.OpenProblems.Resolved.Dow
