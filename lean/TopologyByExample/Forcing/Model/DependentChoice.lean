/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Model.Naturals

/-!
# Dependent choice in a transitive model

Let a definable relation give, for each natural number `n` and each element of a set `A` of the
model, a successor in `A`. Then the model has a sequence in `A` with any prescribed first term in
which each term is a successor of the one before. A function in the model chooses the successors,
and recursion along `ω` gives the sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
The recursion adapts the one for countably closed forcing written by Gemini (Google's AI model)
under his direction.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem pureDelta0_transition :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      (ρ 1 = ∅ ∧ ρ 0 = ρ 3) ∨
      (∃ k ∈ ρ 1, ρ 1 = insert k k ∧ ∃ x ∈ ρ 4, ZFSet.pair k x ∈ ρ 2 ∧
        ∃ p ∈ ρ 5, p = ZFSet.pair k x ∧ ZFSet.pair p (ρ 0) ∈ ρ 6)) :=
  ((PureDelta0.isEmpty 1).and (PureDelta0.eq 0 3)).or
    (PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
      (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 4).and
        (PureDelta0.bex 7 ((PureDelta0.isPair 2 1 0).and (PureDelta0.pair_mem 0 3 9)))))))

/-- Internal dependent choice for a definable sequence of total relations.
The index, current value and next value are the arguments of R in that order. -/
theorem exists_sequence_of_definable {A a : ZFSet.{u}}
    (hA : A ∈ M) (ha : a ∈ A) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable3 M R) (htotal : ∀ k ∈ ZFSet.omega, ∀ x ∈ A, ∃ y ∈ A, R k x y) :
    ∃ f ∈ M, ZFSet.IsFunc ZFSet.omega A f ∧ apply f ∅ = a ∧
      ∀ k ∈ ZFSet.omega, R k (apply f k) (apply f (insert k k)) := by
  have ht := TransitiveModel.trans (M := M)
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let I := ZFSet.prod ZFSet.omega A
  have hI : I ∈ M := TransitiveModel.prod_mem hw hA
  let Q (p y : ZFSet.{u}) := ∃ k ∈ ZFSet.omega, ∃ x ∈ A, p = ZFSet.pair k x ∧ R k x y
  have hQ : Definable2 M Q := by
    refine (DefinablePred.bex_const ht hw (DefinablePred.bex_const ht hA
      ((PureDelta0.isPair 1 0 2).toDefinablePred.and
        (hR.reindex (fun | 0 => 1 | 1 => 0 | _ => 3))))).of_iff fun _ _ ↦ ?_
    exact Iff.rfl
  obtain ⟨F, hF, hf, hr⟩ := exists_selector_of_definable hI hA hQ fun p hp ↦ by
    obtain ⟨k, hk, x, hx, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨y, hy, hy'⟩ := htotal _ hk _ hx
    exact ⟨y, hy, k, hk, x, hx, rfl, hy'⟩
  let G (n r : ZFSet.{u}) := ZFSet.sep (fun y ↦ (n = ∅ ∧ y = a) ∨
    (∃ k ∈ n, n = insert k k ∧ ∃ x ∈ A, ZFSet.pair k x ∈ r ∧
      ∃ p ∈ I, p = ZFSet.pair k x ∧ ZFSet.pair p y ∈ F)) A
  let H (n r) := ZFSet.sUnion (G n r)
  have haM := ht hA ha
  obtain ⟨hGM, hGD⟩ := sep_wfRec_mem_and_def pureDelta0_transition hA [a, A, I, F]
    (fun z hz ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
  have hHM : ∀ n ∈ M, ∀ r ∈ M, H n r ∈ M := fun n hn r hr ↦
    TransitiveModel.sUnion_mem (hGM n hn r hr)
  have hHD : Definable3 M (fun n r y ↦ y = H n r) := by
    have h : DefinablePred M (fun ρ ↦ ∃ s ∈ M, s = G (ρ 0) (ρ 1) ∧ ρ 2 = ZFSet.sUnion s) :=
      DefinablePred.ex ((hGD.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).and
        (PureDelta0.isSUnion 0 3).toDefinablePred)
    exact h.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, he, hy⟩ ↦ hy.trans (congrArg ZFSet.sUnion he),
       fun hy ↦ ⟨_, hGM _ (hρ 0) _ (hρ 1), rfl, hy⟩⟩
  have h₀ : wfRec H ∅ = a := by
    rw [wfRec_eq]
    have hG : G ∅ (wfRecGraph H ∅) = {a} := by
      ext y
      simp only [G, ZFSet.mem_sep, ZFSet.mem_singleton, ZFSet.notMem_empty,
        false_and, exists_false, or_false, true_and]
      exact and_iff_right_of_imp fun he ↦ he.symm ▸ ha
    exact (congrArg ZFSet.sUnion hG).trans ZFSet.sUnion_singleton
  have hstep (k) (hk : k ∈ ZFSet.omega) (hx : wfRec H k ∈ A) :
      wfRec H (insert k k) ∈ A ∧ R k (wfRec H k) (wfRec H (insert k k)) := by
    let p := ZFSet.pair k (wfRec H k)
    have hp : p ∈ I := ZFSet.pair_mem_prod.mpr ⟨hk, hx⟩
    have hy := apply_mem_codomain hf hp
    have hpF := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hp)
    have hG : G (insert k k) (wfRecGraph H (insert k k)) = {apply F p} := by
      ext y
      unfold G
      rw [ZFSet.mem_sep, ZFSet.mem_singleton]
      constructor
      · rintro ⟨_, ⟨he, _⟩ | ⟨l, hl, he, x, _, hlx, _, _, rfl, hly⟩⟩
        · exact (ZFSet.notMem_empty k (he ▸ ZFSet.mem_insert k k)).elim
        have hlw := isOrdinal_omega.isTransitive _ (ZFSet.omega_succ hk) hl
        have hel : k = l := by
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp hk
          obtain ⟨i, rfl⟩ := mem_omega_iff.mp hlw
          exact congrArg zfNat (Nat.succ.inj (zfNat_injective
            (show zfNat.{u} (j+1) = zfNat (i+1) from he)))
        subst l
        obtain ⟨m, _, heq⟩ := mem_wfRecGraph.mp hlx
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        exact (apply_eq_of_mem (isFunction_of_isFunc hf) hly).symm
      rintro rfl
      exact ⟨hy, .inr ⟨k, ZFSet.mem_insert _ _, rfl, _, hx,
        mem_wfRecGraph.mpr ⟨k, ZFSet.mem_insert _ _, rfl⟩, p, hp, rfl, hpF⟩⟩
    have he : wfRec H (insert k k) = apply F p := by
      rw [wfRec_eq]
      exact (congrArg ZFSet.sUnion hG).trans ZFSet.sUnion_singleton
    obtain ⟨l, _, x, _, heq, h⟩ := hr p hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    rw [he]
    exact ⟨hy, h⟩
  have hall (k) (hk : k ∈ ZFSet.omega) : wfRec H k ∈ A := by
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hk
    induction j with
    | zero => exact h₀.symm ▸ ha
    | succ j ih => exact (hstep _ (zfNat_mem_omega j) (ih (zfNat_mem_omega j))).1
  let f := wfRecGraph H ZFSet.omega
  have hfn : ZFSet.IsFunc ZFSet.omega A f := by
    refine ⟨fun p hp ↦ ?_, fun k hk ↦ ?_⟩
    · obtain ⟨k, hk, rfl⟩ := mem_wfRecGraph.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hk, hall _ hk⟩
    refine ⟨_, mem_wfRecGraph.mpr ⟨k, hk, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨l, _, he⟩ := mem_wfRecGraph.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rfl
  have happ (k) (hk : k ∈ ZFSet.omega) : apply f k = wfRec H k :=
    apply_eq_of_mem (isFunction_of_isFunc hfn) (mem_wfRecGraph.mpr ⟨k, hk, rfl⟩)
  refine ⟨f, wfRecGraph_mem hHM hHD hw, hfn, (happ _ ZFSet.omega_zero).trans h₀,
    fun k hk ↦ ?_⟩
  rw [happ _ hk, happ _ (ZFSet.omega_succ hk)]
  exact (hstep k hk (hall k hk)).2

end TopologyByExample.Forcing
