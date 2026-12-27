/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Alephs
public import TopologyByExample.Forcing.Cardinals.FiniteSequences
public import TopologyByExample.Forcing.Cardinals.PartialFunctions
public import TopologyByExample.Forcing.Poset.Generic
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The finite subsets of a set in a model

A set of a model is finite in the model if and only if it is finite. The set of finite subsets of
`A` in the model `M` is `finSubsetsIn M A`.

* `isFiniteIn_iff_exists_hasInjectionIn_omega`: finite sets inject into natural numbers.
* `hasInjectionIn_finSubsetsIn`: if `A` injects into an infinite cardinal `κ` then so does the set
  of its finite subsets.
* `hasInjectionIn_finPartialFunsIn`: there are at most `κ` finite partial functions between sets of
  size at most `κ`.
* `isCountableIn_funsIn_of_isFiniteIn`: there are countably many functions from a finite set to a
  countable set.
* `finSubset_mem_ground`, `finSubsetsIn_eq_of_subset`: a larger model has the same finite subsets of
  a set `A ∈ M`.
* `filter_finite_lower_bound`: finitely many conditions of a filter have a lower bound.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Every natural number is finite in `M`. -/
theorem isFiniteIn_zfNat (k : ℕ) : IsFiniteIn M (zfNat.{u} k) :=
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
  isFiniteIn_of_hasInjectionIn_zfNat (ran_mem hs)
    (hasInjectionIn_ran_of_func (trans omega_mem (zfNat_mem_omega k)) hs hsF)

/-- A set `F` is finite in `M` if and only if it injects into some natural number in `M`. -/
theorem isFiniteIn_iff_exists_hasInjectionIn_omega {F : ZFSet.{u}} (hFM : F ∈ M) :
    IsFiniteIn M F ↔ ∃ n ∈ ZFSet.omega.{u}, HasInjectionIn M F n := by
  refine ⟨fun ⟨k, h⟩ ↦ ?_, fun ⟨n, hn, h⟩ ↦ ?_⟩
  · obtain ⟨f, hf, hfi, -⟩ := hasBijectionIn_symm (trans omega_mem (zfNat_mem_omega k)) hFM h
    exact ⟨zfNat k, zfNat_mem_omega k, f, hf, hfi⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact isFiniteIn_of_hasInjectionIn_zfNat hFM h

/-- Each finite subset of `A` is the range of a finite sequence in `A`. -/
theorem hasSurjectionIn_finSeqs_finSubsetsIn {A : ZFSet.{u}} (hA : A ∈ M) :
    HasSurjectionIn M (finSeqs A) (finSubsetsIn M A) := by
  have hS := finSeqs_mem_of_mem (M := M) hA
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := M) hS (finSubsetsIn_mem hA)
    (P := fun s F ↦ (∀ z ∈ F, ∃ i ∈ ZFSet.omega, ZFSet.pair i z ∈ s) ∧
      ∀ i ∈ ZFSet.omega, ∀ z ∈ A, ZFSet.pair i z ∈ s → z ∈ F) (by unfold Definable2; zfdef)
    fun s hs ↦ by
      obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hs
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      have hr := ran_mem (trans hS hs)
      have hi {i z : ZFSet.{u}} (h : ZFSet.pair i z ∈ s) := ZFSet.pair_mem_prod.mp (hsf.1 h)
      refine ⟨ran s, (mem_finSubsetsIn hA).mpr ⟨hr, fun z hz ↦ ?_, isFiniteIn_of_finite hr
        (((isFiniteIn_zfNat (M := M) k).finite.image (apply s)).subset fun z hz ↦ ?_)⟩,
          fun z hz ↦ ?_, fun i _ z _ h ↦ mem_ran.mpr ⟨i, h⟩⟩
      all_goals obtain ⟨i, h⟩ := mem_ran.mp hz
      exacts [(hi h).2, ⟨i, (hi h).1, apply_eq_of_mem (isFunction_of_isFunc hsf) h⟩,
        ⟨i, isOrdinal_omega.isTransitive _ hn (hi h).1, h⟩]
  refine ⟨g, hg, hgf, fun F hF ↦ ?_⟩
  obtain ⟨-, hFA, k, f, hf, hfb⟩ := (mem_finSubsetsIn hA).mp hF
  have hfs : f ∈ finSeqs A := mem_finSeqs.mpr ⟨zfNat k, zfNat_mem_omega k, fun p hp ↦ by
    obtain ⟨i, hi, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hfb.1.1.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hFA hz⟩, hfb.1.1.2⟩
  obtain ⟨h1, h2⟩ := hgs f hfs
  have he : apply g f = F := by
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨i, -, h⟩ := h1 z hz
      exact (ZFSet.pair_mem_prod.mp (hfb.1.1.1 h)).2
    · obtain ⟨i, hi, h⟩ := hfb.2.2 z hz
      exact h2 i (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hi) z (hFA hz) h
  exact ⟨f, hfs, he ▸ pair_apply_mem (isFunction_of_isFunc hgf) (dom_eq_of_isFunc hgf ▸ hfs)⟩

/-- If `A ∈ M` injects into an infinite cardinal `κ ∈ M`, then so does the set of its finite
subsets. -/
theorem hasInjectionIn_finSubsetsIn {A κ : ZFSet.{u}} (hA : A ∈ M) (hκ : κ ∈ M)
    (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ) (hInj : HasInjectionIn M A κ) :
    HasInjectionIn M (finSubsetsIn M A) κ :=
  hasInjectionIn_trans (finSubsetsIn_mem hA) (finSeqs_mem_of_mem hA) hκ
    (hasInjectionIn_of_hasSurjectionIn (finSubsetsIn_mem hA) (finSeqs_mem_of_mem hA)
      (hasSurjectionIn_finSeqs_finSubsetsIn hA))
    (hasInjectionIn_trans (finSeqs_mem_of_mem hA) (finSeqs_mem_of_mem hκ) hκ
      (hasInjectionIn_finSeqs_map hA hκ hInj)
      (hasInjectionIn_finSeqs_card hκ hκCard hWκ (finSeqs_mem_of_mem hκ)))

/-- There are at most `κ` finite partial functions between sets of size at most `κ`. -/
theorem hasInjectionIn_finPartialFunsIn {A B κ : ZFSet.{u}} (hA : A ∈ M) (hB : B ∈ M) (hκ : κ ∈ M)
    (hκc : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ) (hAκ : HasInjectionIn M A κ)
    (hBκ : HasInjectionIn M B κ) : HasInjectionIn M (finPartialFunsIn M A B) κ := by
  have hAB := prod_mem hA hB
  have hP := finPartialFunsIn_mem hA hB
  refine hasInjectionIn_trans hP (finSubsetsIn_mem hAB) hκ
    (hasInjectionIn_of_subset hP fun p hp ↦ ?_)
    (hasInjectionIn_finSubsetsIn hAB hκ hκc hωκ
      (hasInjectionIn_prod_of_bounds hκ hκc hωκ hA hB hAκ hBκ))
  obtain ⟨hpM, hps, hpf, hd⟩ := (mem_finPartialFunsIn hA hB).mp hp
  refine (mem_finSubsetsIn hAB).mpr ⟨hpM, hps, isFiniteIn_of_finite hpM
    ((hd.finite.image fun x ↦ ZFSet.pair x (apply p x)).subset fun z hz ↦ ?_)⟩
  obtain ⟨x, y, rfl⟩ := hpf.1 z hz
  exact ⟨x, mem_dom.mpr ⟨y, hz⟩, congrArg _ (apply_eq_of_mem hpf hz)⟩

/-- A countable set has countably many finite subsets. -/
theorem isCountableIn_finSubsetsIn {A : ZFSet.{u}} (hA : A ∈ M) (hACnt : IsCountableIn M A) :
    IsCountableIn M (finSubsetsIn M A) :=
  hasInjectionIn_finSubsetsIn hA omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) hACnt

/-- There are countably many finite sets of natural numbers. -/
theorem isCountableIn_finSubsetsIn_omega : IsCountableIn M (finSubsetsIn M ZFSet.omega) :=
  isCountableIn_finSubsetsIn omega_mem (hasInjectionIn_refl TransitiveModel.omega_mem)

/-- If `R ∈ M` is finite and `C ∈ M` is countable, then `funsIn M R C` is countable in `M`. -/
theorem isCountableIn_funsIn_of_isFiniteIn {R C : ZFSet.{u}} (hRM : R ∈ M) (hCM : C ∈ M)
    (hRFin : IsFiniteIn M R) (hCCnt : IsCountableIn M C) :
    IsCountableIn M (funsIn M R C) := by
  have hR := isCountableIn_of_isFiniteIn hRM hRFin
  have hP := prod_mem hRM hCM
  refine isCountableIn_of_subset (funsIn_mem hRM hCM) (finSubsetsIn_mem hP) (fun f hf ↦ ?_)
    (isCountableIn_finSubsetsIn hP (isCountableIn_prod hRM hCM hR hCCnt))
  obtain ⟨hfM, hff⟩ := (mem_funsIn hRM hCM).mp hf
  refine (mem_finSubsetsIn hP).mpr ⟨hfM, hff.1, isFiniteIn_of_finite hfM
    ((hRFin.finite.image fun x ↦ ZFSet.pair x (apply f x)).subset fun z hz ↦ ?_)⟩
  obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
  exact ⟨x, hx, congrArg _ (apply_eq_of_mem (isFunction_of_isFunc hff) hz)⟩

/-- Every finite set of natural numbers is bounded. -/
theorem finSubset_omega_bounded {N : Set ZFSet.{u}} [TransitiveModel N]
    {s : ZFSet.{u}} (hs : s ∈ finSubsetsIn N ZFSet.omega) :
    ∃ N₀ ∈ ZFSet.omega, ∀ m ∈ s, m ∈ N₀ :=
  have ⟨_, h, h'⟩ := (mem_finSubsetsIn TransitiveModel.omega_mem).mp hs
  exists_bound_finite_subset_limit isOrdinal_omega (fun h ↦ ZFSet.notMem_empty ∅
    (h ▸ ZFSet.omega_zero)) (fun _ ↦ ZFSet.omega_succ) h h'

/-- Every finite subset in an outer model `N ⊇ M` of a ground-model set `A ∈ M` belongs to
`finSubsetsIn M A`. -/
theorem finSubset_mem_ground {M N : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel N] {A F : ZFSet.{u}} (hAM : A ∈ M) (_ : F ∈ N)
    (hFA : F ⊆ A) (hFin : IsFiniteIn N F) : F ∈ finSubsetsIn M A := by
  obtain ⟨b, hb, hf, hi⟩ := exists_isFiniteIn_of_finite (M := M) hFin.finite fun x hx ↦
    TransitiveModel.trans hAM (hFA hx)
  obtain rfl : b = F := ZFSet.ext hi
  exact (mem_finSubsetsIn hAM).mpr ⟨hb, hFA, hf⟩

/-- The set of finite subsets of `A ∈ M` is the same in `M` and in a larger model. -/
theorem finSubsetsIn_eq_of_subset {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (hMN : M ⊆ N) {A : ZFSet.{u}} (hA : A ∈ M) : finSubsetsIn N A = finSubsetsIn M A := by
  ext F
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨hF, hs, hf⟩ := (mem_finSubsetsIn (hMN hA)).mp h
    exact finSubset_mem_ground hA hF hs hf
  · obtain ⟨hF, hs, hf⟩ := (mem_finSubsetsIn hA).mp h
    exact (mem_finSubsetsIn (hMN hA)).mpr ⟨hMN hF, hs, isFiniteIn_of_finite (hMN hF) hf.finite⟩

/-- Finitely many conditions of a filter have a lower bound in the filter. The conditions are given
by a relation `P` with a finite set of indices. -/
theorem filter_finite_lower_bound {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {G : Set ZFSet.{u}} (hG : IsFilter poset G)
    {X A r : ZFSet.{u}} (hXM : X ∈ M) (hA : A ∈ finSubsetsIn M X) (hrG : r ∈ G)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hEach : ∀ x ∈ A, ∃ t ∈ G, P x t) :
    ∃ q ∈ G, poset.Le q r ∧ ∀ x ∈ A, ∃ t ∈ G, P x t ∧ poset.Le q t := by
  have key (S : Set ZFSet.{u}) (hS : S.Finite) : (∀ x ∈ S, ∃ t ∈ G, P x t) →
      ∃ q ∈ G, poset.Le q r ∧ ∀ x ∈ S, ∃ t ∈ G, P x t ∧ poset.Le q t := by
    induction S, hS using Set.Finite.induction_on with
    | empty => exact fun _ ↦ ⟨r, hrG, poset.le_refl r (hG.subset hrG), fun _ h ↦ h.elim⟩
    | @insert y S _ _ ih =>
      intro h
      obtain ⟨q, hq, hqr, hqS⟩ := ih fun x hx ↦ h x (.inr hx)
      obtain ⟨t, ht, hyt⟩ := h y (.inl rfl)
      obtain ⟨q', hq', h1, h2⟩ := hG.directed hq ht
      refine ⟨q', hq', poset.le_trans h1 hqr, fun x hx ↦ ?_⟩
      rcases hx with rfl | hx
      · exact ⟨t, ht, hyt, h2⟩
      · obtain ⟨s, hs, hxs, hqs⟩ := hqS x hx
        exact ⟨s, hs, hxs, poset.le_trans h1 hqs⟩
  exact key _ ((mem_finSubsetsIn hXM).mp hA).2.2.finite hEach

end TopologyByExample.Forcing
