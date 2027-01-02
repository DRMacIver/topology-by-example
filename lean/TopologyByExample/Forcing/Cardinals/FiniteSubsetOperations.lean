/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Operations on the finite subsets of a set of a model

The set `finSubsetsIn M A` of the finite subsets of `A` in a transitive model `M` consists of all
finite subsets of `A`. It contains the empty set and the singletons, and it is closed under unions,
subsets and the addition of a point.

This file was written by Claude (Anthropic's AI model), Gemini (Google's AI model) and
Codex (OpenAI's AI model) working under the direction of David R. MacIver.
The finite image lemma was adapted from Gemini's proof in `FSRandom.TreeSpec` by
Codex (OpenAI's AI model) working under the direction of Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {A F G x : ZFSet.{u}}

/-- A finite set of members of `A` is a member of `finSubsetsIn M A`. -/
theorem mem_finSubsetsIn_of_finite (hA : A ∈ M) (hF : {x | x ∈ F}.Finite) (h : F ⊆ A) :
    F ∈ finSubsetsIn M A := by
  obtain ⟨B, hB, hf, he⟩ := exists_isFiniteIn_of_finite hF fun x hx ↦ trans hA (h hx)
  obtain rfl : B = F := ZFSet.ext he
  exact (mem_finSubsetsIn hA).mpr ⟨hB, h, hf⟩

/-- An image of a finite set of indices, all of whose values lie in `X`, is an
element of `finSubsetsIn M X`. The indexing function need not belong to the model. -/
theorem finset_image_mem_finSubsetsIn {ι : Type*}
    {X A : ZFSet.{u}} (hXM : X ∈ M) (S : Finset ι) (g : ι → ZFSet.{u})
    (hgX : ∀ i ∈ S, g i ∈ X) (hEq : ∀ z, z ∈ A ↔ ∃ i ∈ S, g i = z) :
    A ∈ finSubsetsIn M X := by
  refine mem_finSubsetsIn_of_finite hXM ((S.finite_toSet.image g).subset ?_) ?_
  · exact fun z hz ↦ (hEq z).mp hz
  · intro z hz
    obtain ⟨i, hi, rfl⟩ := (hEq z).mp hz
    exact hgX i hi

/-- The members of `finSubsetsIn M A` are the finite subsets of `A`. -/
theorem mem_finSubsetsIn_iff (hA : A ∈ M) :
    F ∈ finSubsetsIn M A ↔ F ⊆ A ∧ {x | x ∈ F}.Finite :=
  ⟨fun h ↦ ((mem_finSubsetsIn hA).mp h).2.imp_right IsFiniteIn.finite,
    fun h ↦ mem_finSubsetsIn_of_finite hA h.2 h.1⟩

/-- The members of `finSubsetsIn M A` are subsets of `A`. -/
theorem subset_of_mem_finSubsetsIn (hA : A ∈ M) (hF : F ∈ finSubsetsIn M A) : F ⊆ A :=
  ((mem_finSubsetsIn hA).mp hF).2.1

/-- The members of `finSubsetsIn M A` belong to the model. -/
theorem mem_of_mem_finSubsetsIn (hA : A ∈ M) (hF : F ∈ finSubsetsIn M A) : F ∈ M :=
  ((mem_finSubsetsIn hA).mp hF).1

/-- The members of `finSubsetsIn M A` are finite. -/
theorem finite_of_mem_finSubsetsIn (hA : A ∈ M) (hF : F ∈ finSubsetsIn M A) :
    {x | x ∈ F}.Finite :=
  ((mem_finSubsetsIn hA).mp hF).2.2.finite

/-- A subset of a finite subset is a finite subset. -/
theorem mem_finSubsetsIn_of_subset (hA : A ∈ M) (hF : F ∈ finSubsetsIn M A) (h : G ⊆ F) :
    G ∈ finSubsetsIn M A :=
  mem_finSubsetsIn_of_finite hA ((finite_of_mem_finSubsetsIn hA hF).subset fun _ hx ↦ h hx)
    fun _ hx ↦ subset_of_mem_finSubsetsIn hA hF (h hx)

/-- The empty set is a finite subset. -/
theorem empty_mem_finSubsetsIn (hA : A ∈ M) : ∅ ∈ finSubsetsIn M A :=
  (mem_finSubsetsIn hA).mpr ⟨empty_mem M, ZFSet.empty_subset A, isFiniteIn_empty⟩

/-- The union of two finite subsets is a finite subset. -/
theorem union_mem_finSubsetsIn (hA : A ∈ M) (hF : F ∈ finSubsetsIn M A)
    (hG : G ∈ finSubsetsIn M A) : F ∪ G ∈ finSubsetsIn M A :=
  mem_finSubsetsIn_of_finite hA
    (((finite_of_mem_finSubsetsIn hA hF).union (finite_of_mem_finSubsetsIn hA hG)).subset
      fun _ hx ↦ ZFSet.mem_union.mp hx)
    fun _ hx ↦ (ZFSet.mem_union.mp hx).elim (subset_of_mem_finSubsetsIn hA hF ·)
      (subset_of_mem_finSubsetsIn hA hG ·)

/-- A finite subset with one more point is a finite subset. -/
theorem insert_mem_finSubsetsIn (hA : A ∈ M) (hx : x ∈ A) (hF : F ∈ finSubsetsIn M A) :
    insert x F ∈ finSubsetsIn M A :=
  mem_finSubsetsIn_of_finite hA
    (((finite_of_mem_finSubsetsIn hA hF).insert x).subset fun _ h ↦ ZFSet.mem_insert_iff.mp h)
    fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim (· ▸ hx) (subset_of_mem_finSubsetsIn hA hF ·)

/-- The set of one point of `A` is a finite subset. -/
theorem singleton_mem_finSubsetsIn (hA : A ∈ M) (hx : x ∈ A) : {x} ∈ finSubsetsIn M A :=
  mem_finSubsetsIn_of_finite hA
    ((Set.finite_singleton x).subset fun _ h ↦ ZFSet.mem_singleton.mp h)
    fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hx

/-- A set of finitely many members of `A` is represented in `finSubsetsIn M A`. -/
theorem exists_mem_finSubsetsIn {S : Set ZFSet.{u}} (hA : A ∈ M) (hS : S.Finite)
    (h : ∀ x ∈ S, x ∈ A) : ∃ F ∈ finSubsetsIn M A, ∀ x, x ∈ F ↔ x ∈ S := by
  obtain ⟨F, -, -, hF⟩ := exists_isFiniteIn_of_finite hS fun x hx ↦ trans hA (h x hx)
  refine ⟨F, mem_finSubsetsIn_of_finite hA ?_ fun x hx ↦ h x ((hF x).mp hx), hF⟩
  exact hS.subset fun x hx ↦ (hF x).mp hx

/-- A set of the model with only finitely many members is countable in the model. -/
theorem isCountableIn_of_finite (hA : A ∈ M) (h : {x | x ∈ A}.Finite) : IsCountableIn M A :=
  isCountableIn_of_isFiniteIn hA (isFiniteIn_of_finite hA h)

/-- Induction over the internal finite subsets of a set. -/
theorem finSubsetsIn_induction {A : ZFSet.{u}} (hA : A ∈ M) (P : ZFSet.{u} → Prop)
    (he : P ∅) (hi : ∀ F ∈ finSubsetsIn M A, ∀ a ∈ A, P F → P (insert a F)) :
    ∀ F ∈ finSubsetsIn M A, P F := by
  intro F hF
  suffices ∀ S : Set ZFSet.{u}, S.Finite → ∀ F ∈ finSubsetsIn M A, (∀ x, x ∈ F ↔ x ∈ S) → P F
    from this _ (finite_of_mem_finSubsetsIn hA hF) F hF (fun _ ↦ Iff.rfl)
  intro S hf
  induction S, hf using Set.Finite.induction_on with
  | empty =>
    intro G _ h
    obtain rfl : G = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦ (h x).mp hx
    exact he
  | @insert a S _ hf ih =>
    intro G hG h
    have hs := subset_of_mem_finSubsetsIn hA hG
    obtain ⟨H, hH, h'⟩ := exists_mem_finSubsetsIn hA hf fun x hx ↦
      hs ((h x).mpr (Set.mem_insert_of_mem _ hx))
    have ha := hs ((h a).mpr (Set.mem_insert _ _))
    obtain rfl : G = insert a H := ZFSet.ext fun x ↦ by
      rw [h x, Set.mem_insert_iff, ZFSet.mem_insert_iff, h' x]
    exact hi H hH a ha (ih H hH h')

/-- Every natural number is finite in `M`. -/
theorem isFiniteIn_zfNat (k : ℕ) :
    IsFiniteIn M (zfNat.{u} k) :=
  ⟨k, idFunc (zfNat k), idFunc_mem (trans omega_mem (zfNat_mem_omega k)),
    isBijection_idFunc (zfNat k)⟩

/-- If `F ∈ M` injects into a natural number in `M`, then `F` is finite in `M`. -/
theorem isFiniteIn_of_hasInjectionIn_zfNat {F : ZFSet.{u}} {k : ℕ} (hFM : F ∈ M)
    (hInj : HasInjectionIn M F (zfNat.{u} k)) : IsFiniteIn M F := by
  obtain ⟨e, -, he⟩ := hInj
  have hp {x : ZFSet.{u}} (hx : x ∈ F) : ZFSet.pair x (apply e x) ∈ e :=
    pair_apply_mem (isFunction_of_isFunc he.1) (dom_eq_of_isFunc he.1 ▸ hx)
  have hk {x : ZFSet.{u}} (hx : x ∈ F) := (ZFSet.pair_mem_prod.mp (he.1.1 (hp hx))).2
  exact isFiniteIn_of_finite hFM (Set.Finite.of_injOn (f := apply e) (fun x hx ↦ hk hx)
    (fun x hx y hy h ↦ he.2 x hx y hy _ (hk hx) (hp hx) (h ▸ hp hy))
      (isFiniteIn_zfNat (M := M) k).finite)

/-- The range of a finite sequence in `M` is finite in `M`. -/
theorem isFiniteIn_ran_of_finSeq {A s : ZFSet.{u}} {k : ℕ} (hs : s ∈ M)
    (hsF : ZFSet.IsFunc (zfNat.{u} k) A s) : IsFiniteIn M (ran s) :=
  isFiniteIn_of_finite (ran_mem hs) (((isFiniteIn_zfNat (M := M) k).finite.image (apply s)).subset
    fun y hy ↦ by
      obtain ⟨i, hi, rfl⟩ := (mem_ran_iff (isFunction_of_isFunc hsF)).mp hy
      rw [dom_eq_of_isFunc hsF] at hi
      exact ⟨i, hi, rfl⟩)

/-- A set `F` is finite in `M` if and only if it injects into some natural number in `M`. -/
theorem isFiniteIn_iff_exists_hasInjectionIn_omega {F : ZFSet.{u}} (hFM : F ∈ M) :
    IsFiniteIn M F ↔ ∃ n ∈ ZFSet.omega.{u}, HasInjectionIn M F n := by
  refine ⟨fun ⟨k, h⟩ ↦ ?_, fun ⟨n, hn, h⟩ ↦ ?_⟩
  · obtain ⟨f, hf, hfi, -⟩ := hasBijectionIn_symm (trans omega_mem (zfNat_mem_omega k)) hFM h
    exact ⟨zfNat k, zfNat_mem_omega k, f, hf, hfi⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact isFiniteIn_of_hasInjectionIn_zfNat hFM h

/-- Every finite set of natural numbers is bounded. -/
theorem finSubset_omega_bounded {N : Set ZFSet.{u}} [TransitiveZF N]
    {s : ZFSet.{u}} (hs : s ∈ finSubsetsIn N ZFSet.omega) :
    ∃ N₀ ∈ ZFSet.omega, ∀ m ∈ s, m ∈ N₀ :=
  have ⟨_, h, h'⟩ := (mem_finSubsetsIn TransitiveModel.omega_mem).mp hs
  exists_bound_finite_subset_limit isOrdinal_omega (fun h ↦ ZFSet.notMem_empty ∅
    (h ▸ ZFSet.omega_zero)) (fun _ ↦ ZFSet.omega_succ) h h'

end TopologyByExample.Forcing
