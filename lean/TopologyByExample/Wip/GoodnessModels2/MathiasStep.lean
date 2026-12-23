/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GoodnessModels.Submodel
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.NoNewReals.Eval
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.TreePoset.Params
import TopologyByExample.Forcing.GoodnessModels.Bounded

/-!
# The Mathias–Prikry forcing keeps good submodels

Let `J` be a set of data and `I` a set of indices in a transitive model. A set `Ms` tells which data
miss which indices, and a set `Ex` tells which data extend a datum for an index; for each datum and
index these are finitely many. A subset `B` of `J` is extendable if for each datum in `B` and each
index some extension of the datum belongs to `B`.

A submodel `K` is good for sets `L` and `Ht` if each extendable subset `B` of `J` in `K` has the
following property. If for each index in `K` some member of `B` in `L` misses the index, then some
member of `B` in `L` belongs to `Ht`. In the applications a datum is a finite part of a label with a
finite set of finite patterns, `L` consists of the data in `K` for one label, and `Ht` consists of
the data all of whose patterns hit a given point.

An ultrafilter `U` treats the proposals in `K` if the same holds for the subsets of `S × J` in `K`,
where `S` is the set of finite sets of natural numbers, and only pairs whose first coordinate is
contained in a given member of `U` are considered.

* `ExtendableData`, `GoodData`, `TreatsData`: the definitions;
* `IsMathias`: a poset whose conditions are coded by a stem and a member of `U`;
* `GoodData.extend`: if `U` treats the proposals in `K`, then `K[G]` is good for each generic filter
  `G` of the Mathias–Prikry forcing with `U`.

For a name of an extendable set and a stem `t`, the proposal consists of the pairs `(s, j)` such
that no condition with stem `t ∪ s` forces that `j` is not in the set. It is extendable, because a
datum has only finitely many extensions for an index.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel Forcing.PPointLimit

/-! ### Definitions -/

/-- For each datum in `B` and each index some extension of the datum belongs to `B`. -/
@[expose] def ExtendableData (I Ex B : ZFSet.{u}) : Prop :=
  ∀ j ∈ B, ∀ h ∈ I, ∃ j' ∈ B, ZFSet.pair (ZFSet.pair j h) j' ∈ Ex

/-- Let `B` be an extendable set of data in `K`. If for each index in `K` some member of `B` in `L`
misses the index, then some member of `B` in `L` belongs to `Ht`. -/
@[expose] def GoodData (K J I Ex Ms L Ht : ZFSet.{u}) : Prop :=
  ∀ B ∈ K, B ⊆ J → ExtendableData I Ex B → (∀ h ∈ I, h ∈ K → ∃ j ∈ B, j ∈ L ∧ ZFSet.pair j h ∈ Ms) →
    ∃ j ∈ B, j ∈ L ∧ j ∈ Ht

/-- Let `f` be a set of pairs of a finite set and a datum in `K`, such that the data for each finite
set are extendable. If for each index in `K` and each `A ∈ U` some pair in `f` consists of a subset
of `A` and a datum in `L` which misses the index, then for each `A ∈ U` some pair in `f` consists of
a subset of `A` and a datum in `L` which belongs to `Ht`. -/
@[expose] def TreatsData (K S U J I Ex Ms L Ht : ZFSet.{u}) : Prop :=
  ∀ f ∈ K, f ⊆ ZFSet.prod S J →
    (∀ s j, ZFSet.pair s j ∈ f → ∀ h ∈ I, ∃ j', ZFSet.pair s j' ∈ f ∧
      ZFSet.pair (ZFSet.pair j h) j' ∈ Ex) →
    (∀ h ∈ I, h ∈ K → ∀ A ∈ U, ∃ s j, ZFSet.pair s j ∈ f ∧ s ⊆ A ∧ j ∈ L ∧ ZFSet.pair j h ∈ Ms) →
      ∀ A ∈ U, ∃ s j, ZFSet.pair s j ∈ f ∧ s ⊆ A ∧ j ∈ L ∧ j ∈ Ht

/-- The Mathias–Prikry forcing with `U`, where `e` relates the conditions to pairs of a finite set
of natural numbers and a member of `U`. -/
structure IsMathias {N : Set ZFSet.{u}} [TransitiveModel N] (P : ForcingPoset N)
    (U e : ZFSet.{u}) : Prop where
  /-- Each condition has a code. -/
  code : ∀ p ∈ P.P, ∃ t ∈ b3FinSubsetsIn N ZFSet.omega, ∃ A ∈ U,
    ZFSet.pair p (ZFSet.pair t A) ∈ e
  /-- Each pair is a code. -/
  onto : ∀ t ∈ b3FinSubsetsIn N ZFSet.omega, ∀ A ∈ U, ∃ p ∈ P.P,
    ZFSet.pair p (ZFSet.pair t A) ∈ e
  /-- The order: the stem is extended by elements of the second coordinate. -/
  le_iff : ∀ q p t A' s A, ZFSet.pair q (ZFSet.pair t A') ∈ e → ZFSet.pair p (ZFSet.pair s A) ∈ e →
    (P.Le q p ↔ s ⊆ t ∧ (∀ k ∈ t, k ∈ s ∨ k ∈ A) ∧ A' ⊆ A)

/-- An enumeration of the pairs codes the forcing. This is the form of the forcing at the stages of
an iteration. -/
theorem IsMathias.of_surjection {N : Set ZFSet.{u}} [TransitiveModel N] {P : ForcingPoset N}
    {U e : ZFSet.{u}}
    (he : IsSurjection P.P (ZFSet.prod (b3FinSubsetsIn N ZFSet.omega) U) e)
    (hle : ∀ η ξ t A' s A, ZFSet.pair η (ZFSet.pair t A') ∈ e → ZFSet.pair ξ (ZFSet.pair s A) ∈ e →
      (ZFSet.pair η ξ ∈ P.le ↔ s ⊆ t ∧ (∀ k ∈ t, k ∈ s ∨ k ∈ A) ∧ A' ⊆ A)) : IsMathias P U e where
  code p hp := by
    obtain ⟨x, hx, -⟩ := he.1.2 p hp
    obtain ⟨t, ht, A, hA, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (he.1.1 hx)).2
    exact ⟨t, ht, A, hA, hx⟩
  onto t ht A hA := he.2 _ (ZFSet.pair_mem_prod.mpr ⟨ht, hA⟩)
  le_iff := hle

/-! ### Names -/

section Names

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {θ K J I Ex Ms L Ht U B e : ZFSet.{u}}

/-- `E` is a name, given by decisions, of an extendable set of data. -/
private structure IsNameOf (Q le J I Ex E : ZFSet.{u}) : Prop where
  down : ∀ p ∈ Q, ∀ q ∈ Q, ZFSet.pair q p ∈ le → ∀ j ∈ J, ZFSet.pair p j ∈ E → ZFSet.pair q j ∈ E
  ext : ∀ q ∈ Q, ∀ j ∈ J, ZFSet.pair q j ∈ E → ∀ h ∈ I, ∃ r ∈ Q, ZFSet.pair r q ∈ le ∧
    ∃ j' ∈ J, ZFSet.pair (ZFSet.pair j h) j' ∈ Ex ∧ ZFSet.pair r j' ∈ E

/-- A generic filter meets an open set of the model or contains a condition without extensions in
the set. -/
private theorem exists_decide (hG : IsGeneric P G) {D : ZFSet.{u}} (hD : D ∈ M.carrier)
    (h : ∀ p ∈ D, p ∉ G) : ∃ p ∈ G, ∀ q ∈ P.P, ZFSet.pair q p ∈ P.le → q ∉ D := by
  have hP := P.P_mem
  have hle := P.le_mem
  let D' := ZFSet.sep (fun p ↦ p ∈ D ∨ ∀ q ∈ P.P, ZFSet.pair q p ∈ P.le → q ∉ D) P.P
  have hD' : D' ∈ M.carrier := sep_mem_of_definable (by tvdef) hP
  obtain ⟨p, hp, hpD⟩ := hG.meets_dense D' hD' fun p hp ↦ by
    by_cases h1 : ∃ q ∈ P.P, ZFSet.pair q p ∈ P.le ∧ q ∈ D
    · obtain ⟨q, hq, hqp, hqD⟩ := h1
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inl hqD⟩, hqp⟩
    · push Not at h1
      exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr h1⟩, P.le_refl p hp⟩
  exact ⟨p, hp, (ZFSet.mem_sep.mp hpD).2.resolve_left fun h' ↦ h p h' hp⟩

/-- An extendable set of data in the extension has a name in the ground model. -/
private theorem exists_name (hG : IsGeneric P G) (hJ : J ∈ M.carrier) (hI : I ∈ M.carrier)
    (hEx : Ex ∈ M.carrier) (hB : B ∈ (M.extend P hG).carrier) (hBJ : B ⊆ J)
    (hBe : ExtendableData I Ex B) : ∃ E ∈ powersetIn M.carrier (ZFSet.prod P.P J),
      IsNameOf P.P P.le J I Ex E ∧ ∀ j ∈ J, j ∈ B ↔ ∃ p ∈ G, ZFSet.pair p j ∈ E := by
  have hP := P.P_mem
  have hle := P.le_mem
  have hPJ := prod_mem hP hJ
  obtain ⟨E, hE, hdown, hEB⟩ := exists_decisions M P hG hB hJ
  -- the conditions which decide against an extension
  let D := ZFSet.sep (fun q ↦ ∃ j ∈ J, ZFSet.pair q j ∈ E ∧ ∃ h ∈ I, ∀ r ∈ P.P,
    ZFSet.pair r q ∈ P.le → ∀ j' ∈ J, ZFSet.pair (ZFSet.pair j h) j' ∈ Ex →
      ZFSet.pair r j' ∉ E) P.P
  have hD : D ∈ M.carrier := sep_mem_of_definable (by tvdef) hP
  obtain ⟨p₁, hp₁, hp₁D⟩ := exists_decide hG hD fun q hqD hq ↦ by
    obtain ⟨-, j, hj, hjE, h, hh, hno⟩ := ZFSet.mem_sep.mp hqD
    obtain ⟨j', hj', hx⟩ := hBe j ((hEB j hj).mpr ⟨q, hq, hjE⟩) h hh
    obtain ⟨p, hp, hpE⟩ := (hEB j' (hBJ hj')).mp hj'
    obtain ⟨r, hr, hrq, hrp⟩ := hG.directed hq hp
    exact hno r (hG.subset hr) hrq j' (hBJ hj') hx (hdown _ _ _ hrp hpE)
  let E' := ZFSet.sep (fun z ↦ ∃ p ∈ P.P, ∃ j ∈ J, z = ZFSet.pair p j ∧ z ∈ E ∧
    ∀ q ∈ P.P, ZFSet.pair q p ∈ P.le → q ∉ D) (ZFSet.prod P.P J)
  have hE' : E' ∈ M.carrier := sep_mem_of_definable (by tvdef) hPJ
  have hm {p j : ZFSet.{u}} : ZFSet.pair p j ∈ E' ↔ p ∈ P.P ∧ j ∈ J ∧ ZFSet.pair p j ∈ E ∧
      ∀ q ∈ P.P, ZFSet.pair q p ∈ P.le → q ∉ D := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨h1, h2⟩, p', -, j', -, h, h3, h4⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨h1, h2, h3, h4⟩
    · rintro ⟨h1, h2, h3, h4⟩
      exact ⟨⟨h1, h2⟩, p, h1, j, h2, rfl, h3, h4⟩
  refine ⟨E', (mem_powersetIn hPJ).mpr ⟨hE', ZFSet.sep_subset⟩,
    ⟨fun p hp q hq hqp j hj hjE ↦ ?_, fun q hq j hj hjE h hh ↦ ?_⟩, fun j hj ↦ ?_⟩
  · obtain ⟨-, -, h1, h2⟩ := hm.mp hjE
    exact hm.mpr ⟨hq, hj, hdown _ _ _ hqp h1, fun r hr hrq ↦ h2 r hr (P.le_trans hrq hqp)⟩
  · obtain ⟨-, -, h1, h2⟩ := hm.mp hjE
    have h3 := h2 q hq (P.le_refl q hq)
    by_contra! hno
    exact h3 (ZFSet.mem_sep.mpr ⟨hq, j, hj, h1, h, hh, fun r hr hrq j' hj' hx hrE ↦
      hno r hr hrq j' hj' hx (hm.mpr ⟨hr, hj', hrE, fun s hs hsr ↦
        h2 s hs (P.le_trans hsr hrq)⟩)⟩)
  · rw [hEB j hj]
    constructor
    · rintro ⟨p, hp, hpE⟩
      obtain ⟨r, hr, hrp, hr1⟩ := hG.directed hp hp₁
      exact ⟨r, hr, hm.mpr ⟨hG.subset hr, hj, hdown _ _ _ hrp hpE, fun s hs hsr ↦
        hp₁D s hs (P.le_trans hsr hr1)⟩⟩
    · rintro ⟨p, hp, hpE⟩
      exact ⟨p, hp, (hm.mp hpE).2.2.1⟩

/-- An extendable set of data in the extension of the submodel has a name in the submodel. -/
private theorem exists_name_mem (h : CccBase P θ K) (hG : IsGeneric P G) (hJ : J ∈ K) (hI : I ∈ K)
    (hEx : Ex ∈ K) (hpow : powersetIn M.carrier (ZFSet.prod P.P J) ∈ K)
    (hB : B ∈ genericSubmodel P K G) (hBJ : B ⊆ J) (hBe : ExtendableData I Ex B) :
    ∃ E ∈ K, IsNameOf P.P P.le J I Ex E ∧ ∀ j ∈ J, j ∈ B ↔ ∃ p ∈ G, ZFSet.pair p j ∈ E := by
  have hm := h.model
  have hm' := h.extend hG
  have hGs {p : ZFSet.{u}} : p ∈ genericSet P G ↔ p ∈ G := mem_genericSet hG.subset
  have hGK : genericSet P G ∈ genericSubmodel P K G :=
    (mem_genericSubmodel_iff _ hG.one_mem).mpr ⟨_, NoNewReals.gDot_mem_model hm h.one_mem h.P_mem,
      isName_gDot P.one_mem_P, val_gDot hG.toIsFilter⟩
  have hs {x : ZFSet.{u}} (hx : x ∈ K) := h.sub hG hx
  obtain ⟨E, hE, hEp, hn, hEB⟩ := hm'.witness (hs hpow)
    (P := fun E ↦ IsNameOf P.P P.le J I Ex E ∧
      ∀ j ∈ J, j ∈ B ↔ ∃ p ∈ genericSet P G, ZFSet.pair p j ∈ E)
    (R := fun ρ ↦ ((∀ p ∈ ρ 1, ∀ q ∈ ρ 1, ZFSet.pair q p ∈ ρ 2 → ∀ j ∈ ρ 3,
        ZFSet.pair p j ∈ ρ 0 → ZFSet.pair q j ∈ ρ 0) ∧
      ∀ q ∈ ρ 1, ∀ j ∈ ρ 3, ZFSet.pair q j ∈ ρ 0 → ∀ h ∈ ρ 4, ∃ r ∈ ρ 1, ZFSet.pair r q ∈ ρ 2 ∧
        ∃ j' ∈ ρ 3, ZFSet.pair (ZFSet.pair j h) j' ∈ ρ 5 ∧ ZFSet.pair r j' ∈ ρ 0) ∧
      ∀ j ∈ ρ 3, j ∈ ρ 6 ↔ ∃ p ∈ ρ 7, ZFSet.pair p j ∈ ρ 0) (by bounded)
    [P.P, P.le, J, I, Ex, B, genericSet P G]
    (by simp [hs h.P_mem, hs h.le_mem, hs hJ, hs hI, hs hEx, hB, hGK])
    (fun E _ ↦ and_congr_left' ⟨fun ⟨h1, h2⟩ ↦ ⟨h1, h2⟩, fun ⟨h1, h2⟩ ↦ ⟨h1, h2⟩⟩)
    (by
      obtain ⟨E, hE, hn, hEB⟩ := exists_name hG (hm.trans hJ) (hm.trans hI) (hm.trans hEx)
        (hm'.trans hB) hBJ hBe
      exact ⟨E, hE, hn, by simpa only [hGs] using hEB⟩)
  exact ⟨E, h.ground hG hE hpow hEp, hn, by simpa only [hGs] using hEB⟩

/-! ### The step -/

/-- Finitely many members of a family closed under intersections contain a common member. -/
private theorem exists_common (hU : ∀ A ∈ U, ∀ A' ∈ U, A ∩ A' ∈ U) (hne : ∃ A, A ∈ U)
    {ι : Type*} (F : Finset ι) (A : ι → ZFSet.{u}) (hA : ∀ i ∈ F, A i ∈ U) :
    ∃ A' ∈ U, ∀ i ∈ F, A' ⊆ A i := by
  classical
  induction F using Finset.cons_induction with
  | empty => exact let ⟨A', h⟩ := hne; ⟨A', h, by simp⟩
  | cons i F _ ih =>
    obtain ⟨A', hA', h⟩ := ih fun j hj ↦ hA j (Finset.mem_cons_of_mem hj)
    refine ⟨_, hU _ (hA i (Finset.mem_cons_self _ _)) _ hA', fun j hj x hx ↦ ?_⟩
    obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hx
    rcases Finset.mem_cons.mp hj with rfl | hj
    exacts [h1, h j hj h2]

/-- Suppose that below `q` there are densely many conditions which put a datum in `L` that misses a
given index of the submodel into the named set. Then some extension of `q` puts a datum in `L` and
`Ht` into the set. -/
private theorem exists_step (hm : Model M.carrier θ K) (hP : P.P ∈ K) (hle : P.le ∈ K)
    (hJ : J ∈ K) (hUK : U ∈ K) (he : e ∈ K) (hPe : IsMathias P U e)
    (hU : ∀ A ∈ U, ∀ A' ∈ U, A ∩ A' ∈ U)
    (hfin : ∀ j ∈ J, ∀ h ∈ I, {j' | ZFSet.pair (ZFSet.pair j h) j' ∈ Ex}.Finite)
    (ht : TreatsData K (b3FinSubsetsIn M.carrier ZFSet.omega) U J I Ex Ms L Ht)
    {E : ZFSet.{u}} (hE : E ∈ K) (hEP : IsNameOf P.P P.le J I Ex E) {q : ZFSet.{u}} (hq : q ∈ P.P)
    (hLJ : L ⊆ J)
    (hd : ∀ h ∈ I, h ∈ K → ∀ q' ∈ P.P, P.Le q' q → ∃ r ∈ P.P, P.Le r q' ∧ ∃ j ∈ L,
      ZFSet.pair j h ∈ Ms ∧ ZFSet.pair r j ∈ E) :
    ∃ r ∈ P.P, P.Le r q ∧ ∃ j ∈ L, j ∈ Ht ∧ ZFSet.pair r j ∈ E := by
  classical
  set S := b3FinSubsetsIn M.carrier ZFSet.omega.{u} with hS
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hSm {s : ZFSet.{u}} : s ∈ S ↔ s ⊆ ZFSet.omega ∧ {x | x ∈ s}.Finite :=
    mem_finSubsetsIn_iff hω
  have hωK := hm.omega_mem hP
  have hSK : S ∈ K := TreePoset.model_finSubsets_mem hm hωK
  have hSS {s : ZFSet.{u}} (hs : s ∈ S) : s ∈ K := by
    refine hm.finite_mem hP (hSm.mp hs).2 fun z hz ↦ ?_
    exact hm.countable_subset hωK isCountableIn_omega ((hSm.mp hs).1 hz)
  have hSu {s t : ZFSet.{u}} (hs : s ∈ S) (ht : t ∈ S) : s ∪ t ∈ S := by
    refine hSm.mpr ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim ((hSm.mp hs).1 ·) ((hSm.mp ht).1 ·),
      ((hSm.mp hs).2.union (hSm.mp ht).2).subset fun x hx ↦ ZFSet.mem_union.mp hx⟩
  obtain ⟨t, htS, A, hA, hqe⟩ := hPe.code q hq
  -- the pairs of an addition to the stem and a datum which is not excluded
  let f := ZFSet.sep (fun z ↦ ∃ s ∈ S, ∃ j ∈ J, z = ZFSet.pair s j ∧ ∀ σ ∈ S, σ = t ∪ s →
    ∀ A' ∈ U, ∀ p ∈ P.P, ZFSet.pair p (ZFSet.pair σ A') ∈ e → ∃ r ∈ P.P, ZFSet.pair r p ∈ P.le ∧
      ZFSet.pair r j ∈ E) (ZFSet.prod S J)
  have hf : f ∈ K := hm.sep (TreePoset.model_prod_mem hm hSK hJ)
    (R := fun ρ ↦ ∃ s ∈ ρ 1, ∃ j ∈ ρ 2, ρ 0 = ZFSet.pair s j ∧ ∀ σ ∈ ρ 1, σ = ρ 3 ∪ s →
      ∀ A' ∈ ρ 4, ∀ p ∈ ρ 5, ZFSet.pair p (ZFSet.pair σ A') ∈ ρ 6 → ∃ r ∈ ρ 5,
        ZFSet.pair r p ∈ ρ 7 ∧ ZFSet.pair r j ∈ ρ 8) (by bounded)
    [S, J, t, U, P.P, e, P.le, E] (by simp [hSK, hJ, hSS htS, hUK, hP, he, hle, hE])
    fun _ _ ↦ Iff.rfl
  have hfm {s j : ZFSet.{u}} : ZFSet.pair s j ∈ f ↔ s ∈ S ∧ j ∈ J ∧ ∀ A' ∈ U, ∀ p ∈ P.P,
      ZFSet.pair p (ZFSet.pair (t ∪ s) A') ∈ e → ∃ r ∈ P.P, P.Le r p ∧ ZFSet.pair r j ∈ E := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨h1, h2⟩, s', -, j', -, h, h3⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨h1, h2, h3 _ (hSu htS h1) rfl⟩
    · rintro ⟨h1, h2, h3⟩
      exact ⟨⟨h1, h2⟩, s, h1, j, h2, rfl, fun σ _ hσ ↦ hσ ▸ h3⟩
  have hfe : ∀ s j, ZFSet.pair s j ∈ f → ∀ h ∈ I, ∃ j', ZFSet.pair s j' ∈ f ∧
      ZFSet.pair (ZFSet.pair j h) j' ∈ Ex := by
    intro s j hsj h hh
    -- some extension of the datum is not excluded
    obtain ⟨hs, hj, h1⟩ := hfm.mp hsj
    by_contra! hno
    have hex (j' : ZFSet.{u}) : ∃ A', (j' ∈ J ∧ ZFSet.pair (ZFSet.pair j h) j' ∈ Ex) → A' ∈ U ∧
        ∃ p ∈ P.P, ZFSet.pair p (ZFSet.pair (t ∪ s) A') ∈ e ∧ ∀ r ∈ P.P, P.Le r p →
          ZFSet.pair r j' ∉ E := by
      by_cases hx : j' ∈ J ∧ ZFSet.pair (ZFSet.pair j h) j' ∈ Ex
      · have h2 : ZFSet.pair s j' ∉ f := fun h ↦ hno j' h hx.2
        rw [hfm] at h2
        push Not at h2
        obtain ⟨A', hA', p, hp, hpe, h3⟩ := h2 hs hx.1
        exact ⟨A', fun _ ↦ ⟨hA', p, hp, hpe, h3⟩⟩
      · exact ⟨∅, fun h ↦ (hx h).elim⟩
    choose b hb using hex
    obtain ⟨A', hA', hsub⟩ := exists_common hU ⟨A, hA⟩ ((hfin j hj h hh).toFinset.filter (· ∈ J)) b
      fun j' hj' ↦ by
        obtain ⟨h2, h3⟩ := Finset.mem_filter.mp hj'
        exact (hb j' ⟨h3, (hfin j hj h hh).mem_toFinset.mp h2⟩).1
    obtain ⟨p, hp, hpe⟩ := hPe.onto _ (hSu htS hs) A' hA'
    obtain ⟨r, hr, hrp, hrE⟩ := h1 A' hA' p hp hpe
    obtain ⟨r', hr', hrr, j', hj', hx, hrE'⟩ := hEP.ext r hr j hj hrE h hh
    obtain ⟨-, p', hp', hpe', h3⟩ := hb j' ⟨hj', hx⟩
    refine h3 r' hr' (ForcingPoset.Le.trans hrr (hrp.trans ?_)) hrE'
    exact (hPe.le_iff _ _ _ _ _ _ hpe hpe').mpr ⟨fun _ h ↦ h, fun k hk ↦ .inl hk,
      hsub j' (Finset.mem_filter.mpr ⟨(hfin j hj h hh).mem_toFinset.mpr hx, hj'⟩)⟩
  have hfp : ∀ h ∈ I, h ∈ K → ∀ A₁ ∈ U, ∃ s j, ZFSet.pair s j ∈ f ∧ s ⊆ A₁ ∧ j ∈ L ∧
      ZFSet.pair j h ∈ Ms := by
    intro h hh hhK A₁ hA₁
    -- a condition which puts a datum into the set gives a pair
    obtain ⟨p, hp, hpe⟩ := hPe.onto t htS _ (hU A hA A₁ hA₁)
    have hpq : P.Le p q := (hPe.le_iff _ _ _ _ _ _ hpe hqe).mpr ⟨fun _ h ↦ h,
      fun k hk ↦ .inl hk, fun x hx ↦ (ZFSet.mem_inter.mp hx).1⟩
    obtain ⟨r, hr, hrp, j, hjL, hjh, hrE⟩ := hd h hh hhK p hp hpq
    obtain ⟨σ, hσ, A₂, hA₂, hre⟩ := hPe.code r hr
    obtain ⟨h1, h2, h3⟩ := (hPe.le_iff _ _ _ _ _ _ hre hpe).mp hrp
    have hs : ZFSet.sep (· ∉ t) σ ∈ S := hSm.mpr ⟨fun x hx ↦ (hSm.mp hσ).1 (ZFSet.mem_sep.mp hx).1,
      (hSm.mp hσ).2.subset fun x hx ↦ (ZFSet.mem_sep.mp hx).1⟩
    have hts : t ∪ ZFSet.sep (· ∉ t) σ = σ := by
      ext x
      rw [ZFSet.mem_union, ZFSet.mem_sep]
      by_cases hx : x ∈ t
      · simp [hx, h1 hx]
      · simp [hx]
    refine ⟨_, j, hfm.mpr ⟨hs, hLJ hjL, fun A' hA' p' hp' hpe' ↦ ?_⟩, fun x hx ↦ ?_, hjL, hjh⟩
    · rw [hts] at hpe'
      obtain ⟨r', hr', hre'⟩ := hPe.onto σ hσ _ (hU A₂ hA₂ A' hA')
      refine ⟨r', hr', (hPe.le_iff _ _ _ _ _ _ hre' hpe').mpr ⟨fun _ h ↦ h, fun k hk ↦ .inl hk,
        fun x hx ↦ (ZFSet.mem_inter.mp hx).2⟩, hEP.down r hr r' hr' ?_ j (hLJ hjL) hrE⟩
      exact (hPe.le_iff _ _ _ _ _ _ hre' hre).mpr ⟨fun _ h ↦ h, fun k hk ↦ .inl hk,
        fun x hx ↦ (ZFSet.mem_inter.mp hx).1⟩
    · obtain ⟨h4, h5⟩ := ZFSet.mem_sep.mp hx
      exact (ZFSet.mem_inter.mp ((h2 x h4).resolve_left h5)).2
  obtain ⟨s, j, hsj, hsA, hjL, hjH⟩ := ht f hf ZFSet.sep_subset hfe hfp A hA
  -- a condition for the pair
  obtain ⟨hs, hj, h1⟩ := hfm.mp hsj
  obtain ⟨p, hp, hpe⟩ := hPe.onto _ (hSu htS hs) A hA
  obtain ⟨r, hr, hrp, hrE⟩ := h1 A hA p hp hpe
  refine ⟨r, hr, hrp.trans ((hPe.le_iff _ _ _ _ _ _ hpe hqe).mpr ⟨fun x hx ↦
    ZFSet.mem_union.mpr (.inl hx), fun k hk ↦ (ZFSet.mem_union.mp hk).imp_right (hsA ·),
      fun _ h ↦ h⟩), j, hjL, hjH, hrE⟩

end Names

/-- **The Mathias–Prikry forcing keeps good submodels.** If `U` treats the proposals in `K`, then
the extension of `K` by a generic filter of the Mathias–Prikry forcing with `U` is good. -/
theorem GoodData.extend {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    {θ K J I Ex Ms L Ht U e : ZFSet.{u}} (h : CccBase P θ K) (hG : IsGeneric P G)
    (hPe : IsMathias P U e) (hU : ∀ A ∈ U, ∀ A' ∈ U, A ∩ A' ∈ U)
    (hJ : J ∈ K) (hI : I ∈ K) (hEx : Ex ∈ K) (hUK : U ∈ K) (he : e ∈ K)
    (hpow : powersetIn M.carrier (ZFSet.prod P.P J) ∈ K)
    (hMs : Ms ∈ M.carrier) (hL : L ∈ M.carrier) (hHt : Ht ∈ M.carrier) (hLJ : L ⊆ J)
    (hfin : ∀ j ∈ J, ∀ h ∈ I, {j' | ZFSet.pair (ZFSet.pair j h) j' ∈ Ex}.Finite)
    (ht : TreatsData K (b3FinSubsetsIn M.carrier ZFSet.omega) U J I Ex Ms L Ht) :
    GoodData (genericSubmodel P K G) J I Ex Ms L Ht := by
  intro B hB hBJ hBe hcl
  have hm := h.model
  obtain ⟨E, hE, hEn, hEB⟩ := exists_name_mem h hG hJ hI hEx hpow hB hBJ hBe
  have hP := P.P_mem
  have hle := P.le_mem
  have hEM := hm.trans hE
  have hIM := hm.trans hI
  have hKM : K ∈ M.carrier := hm.elem.1
  -- a condition which forces the hypothesis
  let D := ZFSet.sep (fun p ↦ ∃ h ∈ I, h ∈ K ∧ ∀ r ∈ P.P, ZFSet.pair r p ∈ P.le → ∀ j ∈ L,
    ZFSet.pair j h ∈ Ms → ZFSet.pair r j ∉ E) P.P
  have hD : D ∈ M.carrier := sep_mem_of_definable (by tvdef) hP
  obtain ⟨p₀, hp₀, hp₀D⟩ := exists_decide hG hD fun p hpD hp ↦ by
    obtain ⟨-, i, hi, hiK, hno⟩ := ZFSet.mem_sep.mp hpD
    obtain ⟨j, hj, hjL, hji⟩ := hcl i hi (h.sub hG hiK)
    obtain ⟨p', hp', hpE⟩ := (hEB j (hBJ hj)).mp hj
    obtain ⟨r, hr, hrp, hrp'⟩ := hG.directed hp hp'
    exact hno r (hG.subset hr) hrp j hjL hji
      (hEn.down p' (hG.subset hp') r (hG.subset hr) hrp' j (hBJ hj) hpE)
  -- the conditions which force the conclusion
  let D' := ZFSet.sep (fun r ↦ ∃ j ∈ L, j ∈ Ht ∧ ZFSet.pair r j ∈ E) P.P
  have hD' : D' ∈ M.carrier := sep_mem_of_definable (by tvdef) hP
  obtain ⟨r, hr, hrD, -⟩ := hG.meets_denseBelow hp₀ hD' fun q hq hqp ↦ by
    obtain ⟨r, hr, hrq, hj⟩ := exists_step hm h.P_mem h.le_mem hJ hUK he hPe hU hfin ht hE hEn hq
      hLJ fun i hi hiK q' hq' hqq ↦ by
        by_contra! hno
        exact hp₀D q' hq' (P.le_trans hqq hqp) (ZFSet.mem_sep.mpr ⟨hq', i, hi, hiK,
          fun r hr hrq j hj hji hrE ↦ hno r hr hrq j hj hji hrE⟩)
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, hj⟩, hrq⟩
  obtain ⟨-, j, hjL, hjH, hrE⟩ := ZFSet.mem_sep.mp hrD
  exact ⟨j, (hEB j (hLJ hjL)).mpr ⟨r, hr, hrE⟩, hjL, hjH⟩

end TopologyByExample.GoodnessModels
