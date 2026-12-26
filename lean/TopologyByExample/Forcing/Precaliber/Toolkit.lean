/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Finite
public import TopologyByExample.Forcing.FilterMiller.Calculus
public import TopologyByExample.Forcing.FSRandom.TreeSpec
public import Mathlib.Order.Lattice.Nat
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.Layer010

/-!
# Countable unions, pigeonhole and definability in a transitive model

Tools for proofs inside a transitive model: a union of countably many countable sets given by a
definable relation is countable in the model, so an uncountable set of the model divided by a
definable relation into pieces numbered by the natural numbers has an uncountable piece. The
tactic `tvdef` derives definability when sets of the model and natural numbers occur together.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.CccPrecaliber

open Forcing Forcing.TransitiveModel Forcing.FilterMiller
open TopologyByExample.Forcing (isOrdinal_omega)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Definability -/

section Definability

variable {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} {a : (ℕ → ZFSet.{u}) → ℕ}

/-- A definable relation between sets and natural numbers can be applied to definable terms. -/
theorem mixed {Q : ZFSet.{u} → ℕ → Prop} (h : Definable2 M (fun x n ↦ Q x (de ℕ n)))
    (ht : DefTerm M t) (ha : FilterMiller.Term M a) : DefinablePred M (fun ρ ↦ Q (t ρ) (a ρ)) :=
  (ex_coded (P := fun n ρ ↦ n = a ρ ∧ Q (t ρ) n) (DefinablePred.and ha
    (Definable2.app h ht.shift (.var 0)))).of_iff fun _ _ ↦
      ⟨fun ⟨_, h, h'⟩ ↦ h ▸ h', fun h ↦ ⟨_, rfl, h⟩⟩

/-- A definable function of two sets with natural values can be applied to definable terms. -/
theorem natFun₂ {f : ZFSet.{u} → ZFSet.{u} → ℕ} (h : Definable3 M (fun n x y ↦ de ℕ n = f x y))
    (ht : DefTerm M t) (hs : DefTerm M s) : FilterMiller.Term M (fun ρ ↦ f (t ρ) (s ρ)) :=
  Definable3.app h (.var 0) ht.shift hs.shift

/-- The least number with a definable property is definable. -/
theorem term_sInf {V : (ℕ → ZFSet.{u}) → ℕ → Prop}
    (h : DefinablePred M (fun ρ ↦ V (fun n ↦ ρ (n + 1)) (de ℕ (ρ 0)))) :
    FilterMiller.Term M (fun ρ ↦ sInf {n | V ρ n}) := by
  have h' : DefinablePred M (fun ρ ↦ V (fun n ↦ ρ (n + 2)) (de ℕ (ρ 0))) :=
    h.reindex (fun | 0 => 0 | n + 1 => n + 2)
  have h1 : DefinablePred M (fun ρ ↦
      (V (fun n ↦ ρ (n + 1)) (de ℕ (ρ 0)) ∧ ∀ m, m < de ℕ (ρ 0) → ¬ V (fun n ↦ ρ (n + 1)) m) ∨
      (de ℕ (ρ 0) = 0 ∧ ∀ m, ¬ V (fun n ↦ ρ (n + 1)) m)) :=
    .or (.and h (all_coded (.imp (Term.lt (.ofDef (.var 0)) (.ofDef (.var 1))) h'.not)))
      (.and (Term.eq (.ofDef (.var 0)) (.const 0)) (all_coded h'.not))
  refine h1.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
    · exact le_antisymm (by
        by_contra! h
        exact h2 _ h (Nat.sInf_mem (s := {n | V (fun n ↦ ρ (n + 1)) n}) ⟨_, h1⟩)) (Nat.sInf_le h1)
    · rw [h1]
      exact (Nat.sInf_eq_zero.mpr (.inr (Set.eq_empty_of_forall_notMem h2))).symm
  · have h : de ℕ (ρ 0) = sInf {n | V (fun n ↦ ρ (n + 1)) n} := h
    by_cases hne : {n | V (fun n ↦ ρ (n + 1)) n}.Nonempty
    · exact .inl ⟨h ▸ Nat.sInf_mem hne, fun m hm ↦ Nat.notMem_of_lt_sInf (h ▸ hm)⟩
    · rw [Set.not_nonempty_iff_eq_empty] at hne
      refine .inr ⟨by rw [h, hne, Nat.sInf_empty], fun m hm ↦ ?_⟩
      exact (Set.eq_empty_iff_forall_notMem.mp hne) m hm

/-- Adding an element is definable. -/
theorem defTerm_insert (ht : DefTerm M t) (hs : DefTerm M s) :
    DefTerm M (fun ρ ↦ insert (t ρ) (s ρ)) := by
  have h : DefinablePred M (fun ρ ↦ ∀ z ∈ M, z ∈ ρ 0 ↔ z = ρ 1 ∨ z ∈ ρ 2) := by zfdef
  refine .app2 (F := fun a b ↦ insert a b) (h.of_iff fun ρ hρ ↦ ?_)
    (fun _ ha _ hb ↦ insert_mem ha hb) ht hs
  refine ⟨fun h ↦ ZFSet.ext fun z ↦ ?_, fun h z _ ↦ by rw [h, ZFSet.mem_insert_iff]⟩
  rw [ZFSet.mem_insert_iff]
  exact ⟨fun hz ↦ (h z (trans (hρ 0) hz)).mp hz, fun hz ↦ (h z (hz.elim (fun h ↦ h ▸ hρ 1)
    (trans (hρ 2)))).mpr hz⟩

/-- Unions of two sets are definable. -/
theorem defTerm_union (ht : DefTerm M t) (hs : DefTerm M s) :
    DefTerm M (fun ρ ↦ t ρ ∪ s ρ) := by
  have h : DefinablePred M (fun ρ ↦ ∀ z ∈ M, z ∈ ρ 0 ↔ z ∈ ρ 1 ∨ z ∈ ρ 2) := by zfdef
  refine .app2 (F := fun a b ↦ a ∪ b) (h.of_iff fun ρ hρ ↦ ?_)
    (fun _ ha _ hb ↦ union_mem ha hb) ht hs
  refine ⟨fun h ↦ ZFSet.ext fun z ↦ ?_, fun h z _ ↦ by rw [h, ZFSet.mem_union]⟩
  rw [ZFSet.mem_union]
  exact ⟨fun hz ↦ (h z (trans (hρ 0) hz)).mp hz, fun hz ↦ (h z (hz.elim (trans (hρ 1))
    (trans (hρ 2)))).mpr hz⟩

end Definability

/-- Derive definability over a transitive model from the shape of a formula in which sets and
natural numbers occur. The optional list gives definability results for its relations. -/
syntax "tvdef" ("[" term,* "]")? : tactic

open Lean in
macro_rules
| `(tactic| tvdef) => `(tactic| tvdef [])
| `(tactic| tvdef [$hs,*]) => do
  let ts := hs.getElems
  let alts ← ts.mapM fun h ↦ `(tactic| first
    | shifted $h
    | with_reducible apply Definable1.app $h
    | with_reducible apply Definable2.app $h
    | with_reducible apply Definable3.app $h
    | with_reducible apply $h)
  let user ← alts.foldrM (init := ← `(tactic| fail)) fun a b ↦
    `(tactic| first | ($a:tactic) | ($b:tactic))
  `(tactic| (
    try unfold Definable1
    try unfold Definable2
    try unfold Definable3
    repeat' ((try beta_reduce); first
      | with_reducible exact DefTerm.var _
      | with_reducible exact DefTerm.const (by assumption)
      | with_reducible exact DefTerm.const TransitiveModel.omega_mem
      | with_reducible exact DefTerm.const aleph1In_mem
      | with_reducible exact DefTerm.const (ForcingPoset.P_mem _)
      | with_reducible exact Term.ofDef (.var _)
      | with_reducible exact FilterMiller.Term.const _
      | with_reducible exact DefinablePred.prop' _
      | ($user:tactic)
      | with_reducible refine DefTerm.pair ?_ ?_
      | with_reducible refine defTerm_insert ?_ ?_
      | with_reducible refine defTerm_union ?_ ?_
      | with_reducible exact Definable1.app definable1_isCountableIn (by tvdef)
      | with_reducible refine FilterMiller.Term.succ ?_
      | with_reducible refine FilterMiller.Term.add ?_ ?_
      | with_reducible refine FilterMiller.Term.mul ?_ ?_
      | with_reducible refine FilterMiller.Term.natPair ?_ ?_
      | with_reducible refine FilterMiller.Term.finInsert ?_ ?_
      | with_reducible refine FilterMiller.Term.code ?_
      | with_reducible refine FilterMiller.Term.fs ?_
      | with_reducible refine FilterMiller.Term.ofDef ?_
      | with_reducible refine DefinablePred.mem' ?_ ?_
      | with_reducible refine DefinablePred.eq' ?_ ?_
      | with_reducible refine DefinablePred.subset' ?_ ?_
      | with_reducible refine FilterMiller.Term.finMem ?_ ?_
      | with_reducible refine FilterMiller.Term.lt ?_ ?_
      | with_reducible refine FilterMiller.Term.le ?_ ?_
      | with_reducible refine FilterMiller.Term.eq ?_ ?_
      | with_reducible refine DefinablePred.not ?_
      | with_reducible refine DefinablePred.and ?_ ?_
      | with_reducible refine DefinablePred.or ?_ ?_
      | with_reducible refine DefinablePred.iff ?_ ?_
      | with_reducible refine DefinablePred.ex' ?_
      | with_reducible refine DefinablePred.all' ?_
      | with_reducible refine DefinablePred.bex' ?_ ?_
      | with_reducible refine DefinablePred.ball' ?_ ?_
      | with_reducible refine ex_coded ?_
      | with_reducible refine all_coded ?_
      | with_reducible refine DefinablePred.imp ?_ ?_)))

/-! ### Countable unions and pigeonhole -/

/-- A definable part of a set of the model belongs to the model. -/
theorem sep_mem₂ {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R) {E x : ZFSet.{u}}
    (hE : E ∈ M) (hx : x ∈ M) : ZFSet.sep (R x) E ∈ M :=
  sep_mem_of_definable (P := R x) (by tvdef [hR]) hE

/-- A union of countably many countable sets given by a definable relation is countable. -/
theorem isCountableIn_biUnion {A E : ZFSet.{u}} (hA : A ∈ M) (hE : E ∈ M)
    (hAc : IsCountableIn M A) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (h : ∀ x ∈ A, IsCountableIn M (ZFSet.sep (R x) E)) :
    IsCountableIn M (ZFSet.sep (fun e ↦ ∃ x ∈ A, R x e) E) := by
  have hpE := powersetIn_mem (M := M) hE
  let S (x B : ZFSet.{u}) : Prop := B ⊆ E ∧ ∀ e ∈ E, e ∈ B ↔ R x e
  have hS : Definable2 M S := by tvdef [hR]
  have hSe {x B : ZFSet.{u}} (h : S x B) : B = ZFSet.sep (R x) E := by
    ext e
    rw [ZFSet.mem_sep]
    exact ⟨fun he ↦ ⟨h.1 he, (h.2 e (h.1 he)).mp he⟩, fun he ↦ (h.2 e he.1).mpr he.2⟩
  have hSs (x : ZFSet.{u}) : S x (ZFSet.sep (R x) E) :=
    ⟨ZFSet.sep_subset, fun e he ↦ by simp [ZFSet.mem_sep, he]⟩
  let F := ZFSet.sep (fun B ↦ ∃ x ∈ A, S x B) (powersetIn M E)
  have hF : F ∈ M := sep_mem_of_definable (by tvdef [hS]) hpE
  have hmem (x : ZFSet.{u}) (hx : x ∈ A) : ZFSet.sep (R x) E ∈ F :=
    ZFSet.mem_sep.mpr ⟨(mem_powersetIn hE).mpr ⟨sep_mem₂ hR hE (trans hA hx), ZFSet.sep_subset⟩,
      x, hx, hSs x⟩
  have hFc : IsCountableIn M F := by
    refine isCountableIn_of_hasSurjectionIn hF hA ⟨ZFSet.pairSep S A F, pairSep_mem hS hA hF,
      ⟨fun z hz ↦ ?_, fun x hx ↦ ⟨ZFSet.sep (R x) E, ?_, fun B hB ↦ ?_⟩⟩, fun B hB ↦ ?_⟩ hAc
    · obtain ⟨x, hx, B, hB, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hB⟩
    · exact ZFSet.mem_pairSep.mpr ⟨x, hx, _, hmem x hx, rfl, hSs x⟩
    · obtain ⟨x', -, B', -, he, hB'⟩ := ZFSet.mem_pairSep.mp hB
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hSe hB'
    · obtain ⟨-, x, hx, hB'⟩ := ZFSet.mem_sep.mp hB
      exact ⟨x, hx, ZFSet.mem_pairSep.mpr ⟨x, hx, B, hB, rfl, hB'⟩⟩
  have hU : ZFSet.sep (fun e ↦ ∃ x ∈ A, R x e) E = ZFSet.sUnion F := by
    ext e
    rw [ZFSet.mem_sep, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨he, x, hx, h⟩
      exact ⟨_, hmem x hx, ZFSet.mem_sep.mpr ⟨he, h⟩⟩
    · rintro ⟨B, hB, he⟩
      obtain ⟨-, x, hx, hB'⟩ := ZFSet.mem_sep.mp hB
      rw [hSe hB'] at he
      exact ⟨(ZFSet.mem_sep.mp he).1, x, hx, (ZFSet.mem_sep.mp he).2⟩
  rw [hU]
  refine isCountableIn_sUnion_of_isCountableIn hF hFc fun B hB ↦ ?_
  obtain ⟨-, x, hx, hB'⟩ := ZFSet.mem_sep.mp hB
  exact hSe hB' ▸ h x hx

/-- A set covered by countably many countable sets given by a definable relation is countable. -/
theorem isCountableIn_of_cover {A E : ZFSet.{u}} (hA : A ∈ M) (hE : E ∈ M)
    (hAc : IsCountableIn M A) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (h : ∀ x ∈ A, IsCountableIn M (ZFSet.sep (R x) E)) (hc : ∀ e ∈ E, ∃ x ∈ A, R x e) :
    IsCountableIn M E := by
  have he : ZFSet.sep (fun e ↦ ∃ x ∈ A, R x e) E = E :=
    ZFSet.ext fun e ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).1, fun h ↦ ZFSet.mem_sep.mpr ⟨h, hc e h⟩⟩
  exact he ▸ isCountableIn_biUnion hA hE hAc hR h

/-- An uncountable set divided into pieces numbered by the natural numbers has an uncountable
piece. -/
theorem exists_uncountable_piece {E : ZFSet.{u}} (hE : E ∈ M) (hEu : ¬ IsCountableIn M E)
    {Q : ZFSet.{u} → ℕ → Prop} (hQ : Definable2 M (fun x n ↦ Q x (de ℕ n)))
    (h : ∀ x ∈ E, ∃ n, Q x n) :
    ∃ n, ZFSet.sep (fun x ↦ Q x n) E ∈ M ∧ ¬ IsCountableIn M (ZFSet.sep (fun x ↦ Q x n) E) := by
  by_contra! hno
  have hm (n : ℕ) : ZFSet.sep (fun x ↦ Q x n) E ∈ M :=
    sep_mem_of_definable (P := fun x ↦ Q x n) (mixed hQ (.var 0) (.const n)) hE
  refine hEu (isCountableIn_of_cover (R := fun n x ↦ Q x (de ℕ n)) omega_mem hE
    isCountableIn_omega (by tvdef [hQ]) (fun n _ ↦ hno (de ℕ n) (hm _)) fun x hx ↦ ?_)
  obtain ⟨n, hn⟩ := h x hx
  exact ⟨en n, en_mem_omega n, by simpa using hn⟩

/-- A set of the model with only finitely many members is countable in the model. -/
theorem isCountableIn_of_finite {A : ZFSet.{u}} (hA : A ∈ M) (h : {x | x ∈ A}.Finite) :
    IsCountableIn M A :=
  isCountableIn_of_isFiniteIn hA (CohenSymmetry.finite_in hA h)

/-- An uncountable set of the model has infinitely many members. -/
theorem infinite_of_uncountable {A : ZFSet.{u}} (hA : A ∈ M) (h : ¬ IsCountableIn M A) :
    {x | x ∈ A}.Infinite := fun hf ↦ h (isCountableIn_of_finite hA hf)

/-- A finite set of members of a set of the model is a finite set of the model. -/
theorem exists_finite_mem {A : ZFSet.{u}} (hA : A ∈ M) (S : Finset ZFSet.{u})
    (hS : ∀ x ∈ S, x ∈ A) : ∃ F ∈ b3FinSubsetsIn M A, ∀ x, x ∈ F ↔ x ∈ S := by
  refine ⟨ZFSet.sep (· ∈ S) A, finset_image_mem_b3FinSubsetsIn hA S id hS fun z ↦ ?_, fun x ↦ ?_⟩
  · rw [ZFSet.mem_sep]
    exact ⟨fun h ↦ ⟨z, h.2, rfl⟩, fun ⟨_, h, he⟩ ↦ he ▸ ⟨hS _ h, h⟩⟩
  · rw [ZFSet.mem_sep]
    exact ⟨fun h ↦ h.2, fun h ↦ ⟨hS x h, h⟩⟩

/-- An uncountable set of the model has two different members. -/
theorem exists_ne_of_uncountable {A : ZFSet.{u}} (hA : A ∈ M) (h : ¬ IsCountableIn M A) :
    ∃ x ∈ A, ∃ y ∈ A, x ≠ y := by
  obtain ⟨x, hx, y, hy, hne⟩ := (infinite_of_uncountable hA h).nontrivial
  exact ⟨x, hx, y, hy, hne⟩

/-- A set is countable if each of its members is related to a member of a countable set, and no
two different members are related to the same one. -/
theorem isCountableIn_of_injective {A B : ZFSet.{u}} (hA : A ∈ M) (hB : B ∈ M)
    (hBc : IsCountableIn M B) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (h : ∀ a ∈ A, ∃ b ∈ B, R b a) (hi : ∀ b ∈ B, ∀ a ∈ A, ∀ a' ∈ A, R b a → R b a' → a = a') :
    IsCountableIn M A := by
  refine isCountableIn_of_cover hB hA hBc hR (fun b hb ↦ ?_) h
  refine isCountableIn_of_finite (sep_mem₂ hR hA (trans hB hb))
    (Set.Subsingleton.finite fun a ha a' ha' ↦ ?_)
  have h1 := ZFSet.mem_sep.mp ha
  have h2 := ZFSet.mem_sep.mp ha'
  exact hi b hb a h1.1 a' h2.1 h1.2 h2.2

/-- An uncountable set of the model has a countable infinite subset in the model. -/
theorem exists_countable_infinite {A : ZFSet.{u}} (hA : A ∈ M) (h : ¬ IsCountableIn M A) :
    ∃ A₀ ∈ M, A₀ ⊆ A ∧ IsCountableIn M A₀ ∧ {x | x ∈ A₀}.Infinite := by
  obtain ⟨f, hf, hff, hi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA h
  have hfn := isFunction_of_isFunc hff
  have hA₀ : ZFSet.sep (fun x ↦ ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair n x ∈ f) A ∈ M :=
    sep_mem_of_definable (by tvdef) hA
  refine ⟨_, hA₀, ZFSet.sep_subset, ?_, ?_⟩
  · exact isCountableIn_of_injective (R := fun n x ↦ ZFSet.pair n x ∈ f) hA₀ omega_mem
      isCountableIn_omega (by tvdef) (fun x hx ↦ (ZFSet.mem_sep.mp hx).2)
      fun n _ x _ y _ h1 h2 ↦ hfn.2 n x y h1 h2
  · have hn (n : ℕ) : zfNat.{u} n ∈ aleph1In M := omega_subset_aleph1In (zfNat_mem_omega n)
    have hp (n : ℕ) := pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ hn n)
    refine Set.infinite_of_injective_forall_mem (f := fun n : ℕ ↦ apply f (zfNat n)) ?_ ?_
    · intro n m he
      have he : apply f (zfNat n) = apply f (zfNat m) := he
      exact zfNat_injective (hi _ (hn n) _ (hn m) _ (apply_mem_codomain hff (hn n)) (hp n)
        (he ▸ hp m))
    · exact fun n ↦ ZFSet.mem_sep.mpr ⟨apply_mem_codomain hff (hn n), _, zfNat_mem_omega n, hp n⟩

/-- An uncountable set of countable ordinals has a member above any countable set. -/
theorem exists_mem_above {X Z : ZFSet.{u}} (hX : X ∈ M) (hXu : ¬ IsCountableIn M X)
    (hX₁ : X ⊆ aleph1In M) (hZ : Z ∈ M) (hZ₁ : Z ⊆ aleph1In M) (hZc : IsCountableIn M Z) :
    ∃ β ∈ X, ∀ ζ ∈ Z, ζ ∈ β := by
  obtain ⟨δ, hδ, h⟩ := exists_bound_of_isCountableIn_aleph1 hZ hZ₁ hZc
  by_contra! hno
  refine hXu (isCountableIn_of_subset hX (trans aleph1In_mem hδ) (fun β hβ ↦ ?_)
    (isCountableIn_of_mem_aleph1In hδ))
  obtain ⟨ζ, hζ, hζβ⟩ := hno β hβ
  have ho := isOrdinal_aleph1In (M := M)
  rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem (hX₁ hβ)) (ho.mem hδ) with h1 | rfl | h1
  · exact h1
  · exact (hζβ (h ζ hζ)).elim
  · exact (hζβ ((ho.mem (hX₁ hβ)).isTransitive _ h1 (h ζ hζ))).elim

open Classical in
/-- The members of a set with finitely many members. -/
noncomputable def fset (F : ZFSet.{u}) : Finset ZFSet.{u} :=
  if h : {x | x ∈ F}.Finite then h.toFinset else ∅

theorem mem_fset {F x : ZFSet.{u}} (h : {x | x ∈ F}.Finite) : x ∈ fset F ↔ x ∈ F := by
  rw [fset, dite_eq_left h]
  exact h.mem_toFinset

theorem finite_of_mem_fin {A F : ZFSet.{u}} (hA : A ∈ M) (h : F ∈ b3FinSubsetsIn M A) :
    {x | x ∈ F}.Finite := CohenSymmetry.finite_out ((mem_b3FinSubsetsIn hA).mp h).2.2

theorem mem_fset_fin {A F x : ZFSet.{u}} (hA : A ∈ M) (h : F ∈ b3FinSubsetsIn M A) :
    x ∈ fset F ↔ x ∈ F := mem_fset (finite_of_mem_fin hA h)

/-- Cardinalities of finite sets are computed correctly in a transitive model. -/
theorem hasInjectionIn_zfNat_iff {S : ZFSet.{u}} (hS : S ∈ M) (hf : {x | x ∈ S}.Finite) (n : ℕ) :
    HasInjectionIn M (zfNat.{u} n) S ↔ n ≤ (fset S).card := by
  constructor
  · rintro ⟨f, -, hf', hi⟩
    have := Finset.card_le_card_of_injOn (s := Finset.range n) (t := fset S)
      (fun k ↦ apply f (zfNat k)) (fun k hk ↦ by
        exact (mem_fset hf).mpr (apply_mem_codomain hf' (zfNat_mem_iff.mpr (by simpa using hk))))
      (fun k hk l hl he ↦ by
        have hk' := zfNat_mem_iff.{u}.mpr (Finset.mem_range.mp (Finset.mem_coe.mp hk))
        have hl' := zfNat_mem_iff.{u}.mpr (Finset.mem_range.mp (Finset.mem_coe.mp hl))
        have h1 := pair_apply_mem (isFunction_of_isFunc hf') ((dom_eq_of_isFunc hf').symm ▸ hk')
        have h2 := pair_apply_mem (isFunction_of_isFunc hf') ((dom_eq_of_isFunc hf').symm ▸ hl')
        have he' : apply f (zfNat k) = apply f (zfNat l) := he
        exact zfNat_injective (hi _ hk' _ hl' _ (apply_mem_codomain hf' hk') h1 (he' ▸ h2)))
    simpa using this
  · intro hn
    let e := (fset S).equivFin
    let g (k : ℕ) (hk : k < n) : ZFSet.{u} := e.symm ⟨k, hk.trans_le hn⟩
    have hg (k : ℕ) (hk : k < n) : g k hk ∈ S :=
      (mem_fset hf).mp (e.symm ⟨k, hk.trans_le hn⟩).property
    have hginj (k l : ℕ) (hk : k < n) (hl : l < n) (h : g k hk = g l hl) : k = l := by
      simpa using e.symm.injective (Subtype.ext h)
    obtain ⟨f, hfM, -, hfm⟩ := CohenSymmetry.realise_finite (M := M)
      (s := Set.range fun k : Fin n ↦ ZFSet.pair (zfNat.{u} k) (g k k.isLt))
      (Set.finite_range _) (by
        rintro _ ⟨k, rfl⟩
        exact pair_mem (trans omega_mem (zfNat_mem_omega k)) (trans hS (hg k k.isLt)))
    have hp (k : ℕ) (hk : k < n) (y : ZFSet.{u}) : ZFSet.pair (zfNat k) y ∈ f ↔ y = g k hk := by
      rw [hfm]
      constructor
      · rintro ⟨l, hl⟩
        obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hl
        obtain rfl := zfNat_injective h1
        exact h2.symm
      · rintro rfl
        exact ⟨⟨k, hk⟩, rfl⟩
    have hnat {x : ZFSet.{u}} (hx : x ∈ zfNat.{u} n) : ∃ k < n, x = zfNat k := by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hx)
      exact ⟨k, zfNat_mem_iff.mp hx, rfl⟩
    refine ⟨f, hfM, ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩, fun x hx y hy z _ h1 h2 ↦ ?_⟩
    · obtain ⟨k, rfl⟩ := (hfm z).mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr k.isLt, hg k k.isLt⟩
    · obtain ⟨k, hk, rfl⟩ := hnat hx
      exact ⟨g k hk, (hp k hk _).mpr rfl, fun y hy ↦ (hp k hk y).mp hy⟩
    · obtain ⟨k, hk, rfl⟩ := hnat hx
      obtain ⟨l, hl, rfl⟩ := hnat hy
      rw [hp k hk] at h1
      rw [hp l hl] at h2
      exact congrArg zfNat (hginj k l hk hl (h1.symm.trans h2))

end TopologyByExample.CccPrecaliber
