/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinExtension.Cardinals
import all TopologyByExample.Forcing.RandomExtension.Bounding
import all TopologyByExample.Forcing.SouslinExtension.Cardinals

/-!
# Borel's conjecture after forcing with a Souslin tree

Forcing with a Souslin tree `S` preserves the failure of Borel's conjecture, and it preserves the
conjecture itself if `𝔟 > ℵ₁`. For the second statement let `X` be a strong measure zero set of
size `ℵ₁` in the extension, given by a nested family of sequences. The way in which values
determine earlier values is coded by a real `r` in the ground model, and `X` is contained in a
ground-model set `C` of size `ℵ₁` of sequences obeying `r`. For a node `t` let `W_t` be the
set of `x ∈ C` such that some node above `t` puts `x` in `X`. For every `f` some node `t` of the
branch is such that `W_t` can be caught at `f`. As `𝔟 > ℵ₁` and there are `ℵ₁` nodes, one node
`t` works for a dominating family of `f`, and hence for every `f` because the sequences are
nested. So `W_t` has strong measure zero in the ground model. It is countable, and it contains `X`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The predictors `g` and `h` together guess `x` at `f` infinitely often. -/
private def Caught (f g h x : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, k ⊆ m ∧ ∃ a ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega,
    ZFSet.pair m a ∈ f ∧ ZFSet.pair a b ∈ x ∧ (ZFSet.pair m b ∈ g ∨ ZFSet.pair m b ∈ h)

private theorem pair_mem_iff {f n a : ZFSet.{u}} (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f)
    (hn : n ∈ ZFSet.omega) : ZFSet.pair n a ∈ f ↔ apply f n = a := by
  have hi := isFunction_of_isFunc hf
  exact ⟨apply_eq_of_mem hi, fun h ↦ h ▸ pair_apply_mem hi ((dom_eq_of_isFunc hf).symm ▸ hn)⟩

private theorem caught_iff {f g h x : ZFSet.{u}} (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f)
    (hg : ZFSet.IsFunc ZFSet.omega ZFSet.omega g) (hh : ZFSet.IsFunc ZFSet.omega ZFSet.omega h)
    (hx : ZFSet.IsFunc ZFSet.omega ZFSet.omega x) :
    Caught f g h x ↔ ∀ N ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, N ⊆ n ∧
      (apply x (apply f n) = apply g n ∨ apply x (apply f n) = apply h n) := by
  refine forall_congr' fun k ↦ imp_congr_right fun _ ↦ exists_congr fun m ↦
    and_congr_right fun hm ↦ and_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨a, ha, b, hb, h1, h2, h3⟩
    rw [pair_mem_iff hf hm] at h1
    subst h1
    rw [pair_mem_iff hx ha] at h2
    rw [pair_mem_iff hg hm, pair_mem_iff hh hm] at h3
    exact h2 ▸ h3.imp Eq.symm Eq.symm
  · intro h
    have ha := apply_mem_codomain hf hm
    refine ⟨_, ha, _, apply_mem_codomain hx ha, (pair_mem_iff hf hm).mpr rfl,
      (pair_mem_iff hx ha).mpr rfl, ?_⟩
    rw [pair_mem_iff hg hm, pair_mem_iff hh hm]
    exact h.imp Eq.symm Eq.symm

/-- Some node above `t` puts `x` in the set named by `E`. -/
private def Possible (S E t x : ZFSet.{u}) : Prop :=
  ∃ y ∈ S, t ⊆ y ∧ ZFSet.pair y x ∈ E

/-- One pair of predictors catches at `f` all the points of `C` possible at `t`. -/
private def CatchAt (F S E C t f : ZFSet.{u}) : Prop :=
  ∃ g ∈ F, ∃ h ∈ F, ∀ x ∈ C, Possible S E t x → Caught f g h x

/-- The sequence `x` obeys the relation `r` between values, and is bounded by the identity. -/
private def Obeys (r x : ZFSet.{u}) : Prop :=
  (∀ p ∈ x, ∀ q ∈ x, ZFSet.pair p q ∈ r) ∧
    ∀ i ∈ ZFSet.omega, ∀ a ∈ ZFSet.omega, ZFSet.pair i a ∈ x → a ⊆ i

/-- The values determined by a relation: `w` is the value at `f n` forced by the value `g' n` at
`f' n`, if there is one. -/
private def Determined (r f f' g' n w : ZFSet.{u}) : Prop :=
  ∀ a ∈ ZFSet.omega, ∀ a' ∈ ZFSet.omega, ∀ b ∈ ZFSet.omega, ZFSet.pair n a ∈ f →
    ZFSet.pair n a' ∈ f' → ZFSet.pair n b ∈ g' → a ⊆ a' → ∀ v ∈ ZFSet.omega,
      ∀ p ∈ ZFSet.prod ZFSet.omega ZFSet.omega, ∀ q ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
        p = ZFSet.pair a' b → q = ZFSet.pair a v → ZFSet.pair p q ∈ r → v = w

section Ground

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem definable2_catchAt {F S E C : ZFSet.{u}} (hF : F ∈ M) (hS : S ∈ M) (hE : E ∈ M)
    (hC : C ∈ M) : Definable2 M (CatchAt F S E C) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ g ∈ ρ 2, ∃ h ∈ ρ 2, ∀ x ∈ ρ 5,
      (∃ y ∈ ρ 3, ρ 0 ⊆ y ∧ ZFSet.pair y x ∈ ρ 4) →
      ∀ k ∈ ρ 6, ∃ m ∈ ρ 6, k ⊆ m ∧ ∃ a ∈ ρ 6, ∃ b ∈ ρ 6,
        ZFSet.pair m a ∈ ρ 1 ∧ ZFSet.pair a b ∈ x ∧ (ZFSet.pair m b ∈ g ∨ ZFSet.pair m b ∈ h)) :=
    PureDelta0.bex 2 (PureDelta0.bex 3 (PureDelta0.ball 7 (.imp
      (PureDelta0.bex 6 ((PureDelta0.subset 4 0).and (PureDelta0.pair_mem 0 1 8)))
      (PureDelta0.ball 9 (PureDelta0.bex 10 ((PureDelta0.subset 1 0).and
        (PureDelta0.bex 11 (PureDelta0.bex 12 ((PureDelta0.pair_mem 2 1 8).and
          ((PureDelta0.pair_mem 1 0 4).and
            ((PureDelta0.pair_mem 2 0 6).or (PureDelta0.pair_mem 2 0 5))))))))))))
  exact (h.toDefinable2 (M := M) [F, S, E, C, ZFSet.omega]
    (by simp [hF, hS, hE, hC, omega_mem (M := M)])).of_iff fun _ _ ↦ Iff.rfl

private theorem definable1_decides {S E C f g h : ZFSet.{u}} (hS : S ∈ M) (hE : E ∈ M)
    (hC : C ∈ M) (hf : f ∈ M) (hg : g ∈ M) (hh : h ∈ M) :
    Definable1 M (fun t ↦ (∀ x ∈ C, Possible S E t x → Caught f g h x) ∨
      ∃ x ∈ C, ZFSet.pair t x ∈ E ∧ ¬ Caught f g h x) := by
  have hc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ k ∈ ρ 8, ∃ m ∈ ρ 8, k ⊆ m ∧
      ∃ a ∈ ρ 8, ∃ b ∈ ρ 8, ZFSet.pair m a ∈ ρ 5 ∧ ZFSet.pair a b ∈ ρ 0 ∧
        (ZFSet.pair m b ∈ ρ 6 ∨ ZFSet.pair m b ∈ ρ 7)) :=
    PureDelta0.ball 8 (PureDelta0.bex 9 ((PureDelta0.subset 1 0).and
      (PureDelta0.bex 10 (PureDelta0.bex 11 ((PureDelta0.pair_mem 2 1 9).and
        ((PureDelta0.pair_mem 1 0 4).and
          ((PureDelta0.pair_mem 2 0 10).or (PureDelta0.pair_mem 2 0 11))))))))
  have h' : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      (∀ x ∈ ρ 3, (∃ y ∈ ρ 1, ρ 0 ⊆ y ∧ ZFSet.pair y x ∈ ρ 2) →
        ∀ k ∈ ρ 7, ∃ m ∈ ρ 7, k ⊆ m ∧
        ∃ a ∈ ρ 7, ∃ b ∈ ρ 7, ZFSet.pair m a ∈ ρ 4 ∧ ZFSet.pair a b ∈ x ∧
          (ZFSet.pair m b ∈ ρ 5 ∨ ZFSet.pair m b ∈ ρ 6)) ∨
      ∃ x ∈ ρ 3, ZFSet.pair (ρ 0) x ∈ ρ 2 ∧ ¬ ∀ k ∈ ρ 7, ∃ m ∈ ρ 7, k ⊆ m ∧
        ∃ a ∈ ρ 7, ∃ b ∈ ρ 7, ZFSet.pair m a ∈ ρ 4 ∧ ZFSet.pair a b ∈ x ∧
          (ZFSet.pair m b ∈ ρ 5 ∨ ZFSet.pair m b ∈ ρ 6)) :=
    (PureDelta0.ball 3 (.imp (PureDelta0.bex 2 ((PureDelta0.subset 2 0).and
      (PureDelta0.pair_mem 0 1 4))) hc)).or
      (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 3).and hc.not))
  exact (h'.toDefinable1 (M := M) [S, E, C, f, g, h, ZFSet.omega]
    (by simp [hS, hE, hC, hf, hg, hh, omega_mem (M := M)])).of_iff fun _ _ ↦ Iff.rfl

private theorem obeying_mem {r : ZFSet.{u}} (hr : r ∈ M) :
    ZFSet.sep (Obeys r) (omegaFunsIn M) ∈ M := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ p ∈ ρ 0, ∀ q ∈ ρ 0, ZFSet.pair p q ∈ ρ 1) ∧
      ∀ i ∈ ρ 2, ∀ a ∈ ρ 2, ZFSet.pair i a ∈ ρ 0 → a ⊆ i) :=
    (PureDelta0.ball 0 (PureDelta0.ball 1 (PureDelta0.pair_mem 1 0 3))).and
      (PureDelta0.ball 2 (PureDelta0.ball 3 ((PureDelta0.pair_mem 1 0 2).imp
        (PureDelta0.subset 0 1))))
  exact sep_mem_of_definable ((h.toDefinable1 (M := M) [r, ZFSet.omega]
    (by simp [hr, omega_mem (M := M)])).of_iff fun _ _ ↦ Iff.rfl) omegaFunsIn_mem

/-- The relation between values realised in a nested family determines earlier values. -/
private def Functional (r : ZFSet.{u}) : Prop :=
  ∀ i j v w w', i ⊆ j → ZFSet.pair (ZFSet.pair j v) (ZFSet.pair i w) ∈ r →
    ZFSet.pair (ZFSet.pair j v) (ZFSet.pair i w') ∈ r → w = w'

private theorem exists_determined {r f f' g' : ZFSet.{u}} (hr : r ∈ M) (hrf : Functional r)
    (hf : f ∈ omegaFunsIn M) (hf' : f' ∈ omegaFunsIn M) (hg' : g' ∈ omegaFunsIn M) :
    ∃ g ∈ omegaFunsIn M, ∀ n ∈ ZFSet.omega, Determined r f f' g' n (apply g n) := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hR : Definable2 M (Determined r f f' g') := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ a ∈ ρ 2, ∀ a' ∈ ρ 2, ∀ b ∈ ρ 2,
        ZFSet.pair (ρ 0) a ∈ ρ 5 → ZFSet.pair (ρ 0) a' ∈ ρ 6 → ZFSet.pair (ρ 0) b ∈ ρ 7 →
        a ⊆ a' → ∀ v ∈ ρ 2, ∀ p ∈ ρ 3, ∀ q ∈ ρ 3, p = ZFSet.pair a' b → q = ZFSet.pair a v →
          ZFSet.pair p q ∈ ρ 4 → v = ρ 1) :=
      PureDelta0.ball 2 (PureDelta0.ball 3 (PureDelta0.ball 4 ((PureDelta0.pair_mem 3 2 8).imp
        ((PureDelta0.pair_mem 3 1 9).imp ((PureDelta0.pair_mem 3 0 10).imp
          ((PureDelta0.subset 2 1).imp (PureDelta0.ball 5 (PureDelta0.ball 7 (PureDelta0.ball 8
            ((PureDelta0.isPair 4 3 1).imp ((PureDelta0.isPair 5 2 0).imp
              ((PureDelta0.pair_mem 1 0 10).imp (PureDelta0.eq 2 7)))))))))))))
    exact (h.toDefinable2 (M := M) [ZFSet.omega, ZFSet.prod ZFSet.omega ZFSet.omega, r, f, f', g']
      (by simp [hW, prod_mem hW hW, hr, (mem_omegaFunsIn.mp hf).1, (mem_omegaFunsIn.mp hf').1,
        (mem_omegaFunsIn.mp hg').1])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hW hW hR fun n hn ↦ by
    by_cases h : ∃ v ∈ ZFSet.omega, apply f n ⊆ apply f' n ∧
      ZFSet.pair (ZFSet.pair (apply f' n) (apply g' n)) (ZFSet.pair (apply f n) v) ∈ r
    · obtain ⟨w, hw, hsub, hwr⟩ := h
      refine ⟨w, hw, ?_⟩
      rintro a - a' - b - ha ha' hb - v - _ - _ - rfl rfl hv
      rw [pair_mem_iff (mem_omegaFunsIn.mp hf).2 hn] at ha
      rw [pair_mem_iff (mem_omegaFunsIn.mp hf').2 hn] at ha'
      rw [pair_mem_iff (mem_omegaFunsIn.mp hg').2 hn] at hb
      subst ha ha' hb
      exact hrf _ _ _ _ _ hsub hv hwr
    · refine ⟨∅, ZFSet.omega_zero, ?_⟩
      rintro a - a' - b - ha ha' hb hsub v hv' _ - _ - rfl rfl hv
      rw [pair_mem_iff (mem_omegaFunsIn.mp hf).2 hn] at ha
      rw [pair_mem_iff (mem_omegaFunsIn.mp hf').2 hn] at ha'
      rw [pair_mem_iff (mem_omegaFunsIn.mp hg').2 hn] at hb
      subst ha ha' hb
      exact (h ⟨v, hv', hsub, hv⟩).elim
  exact ⟨g, mem_omegaFunsIn.mpr ⟨hg, hgf⟩, hgs⟩

/-- A family obeying a functional relation is countable if Borel's conjecture holds and the family
can be caught at a dominating set of functions. -/
private theorem countable_of_catch (hB : BorelIn M) {r W : ZFSet.{u}} (hr : r ∈ M)
    (hrf : Functional r) (hW : W ∈ M) (hWs : W ⊆ ZFSet.sep (Obeys r) (omegaFunsIn M))
    (h1 : HasInjectionIn M W (aleph1In M))
    (hc : ∀ f ∈ omegaFunsIn M, ∃ f' ∈ omegaFunsIn M, EventuallyLe f f' ∧
      ∃ g ∈ omegaFunsIn M, ∃ h ∈ omegaFunsIn M, ∀ x ∈ W, Caught f' g h x) :
    IsCountableIn M W := by
  have hfun (x) (hx : x ∈ W) : ZFSet.IsFunc ZFSet.omega ZFSet.omega x :=
    (mem_omegaFunsIn.mp (ZFSet.mem_sep.mp (hWs hx)).1).2
  have hob (x) (hx : x ∈ W) : Obeys r x := (ZFSet.mem_sep.mp (hWs hx)).2
  have hval (x) (hx : x ∈ W) (i) (hi : i ∈ ZFSet.omega) : ZFSet.pair i (apply x i) ∈ x :=
    (pair_mem_iff (hfun x hx) hi).mpr rfl
  refine hB W hW (fun x hx ↦ (ZFSet.mem_sep.mp (hWs hx)).1) h1
    (fun x hx i hi ↦ (hob x hx).2 i hi _ (apply_mem_codomain (hfun x hx) hi) (hval x hx i hi))
    (fun x hx y hy i hi j hj hij he ↦ ?_) fun f hf ↦ ?_
  · exact hrf i j _ _ _ hij ((hob x hx).1 _ (hval x hx j hj) _ (hval x hx i hi))
      (he ▸ (hob y hy).1 _ (hval y hy j hj) _ (hval y hy i hi))
  obtain ⟨f', hf', ⟨N₀, hN₀, hle⟩, g', hg', h', hh', hcat⟩ := hc f hf
  obtain ⟨g, hg, hgd⟩ := exists_determined hr hrf hf hf' hg'
  obtain ⟨h, hh, hhd⟩ := exists_determined hr hrf hf hf' hh'
  refine ⟨g, hg, h, hh, fun x hx N hN ↦ ?_⟩
  have hff := (mem_omegaFunsIn.mp hf).2
  have hff' := (mem_omegaFunsIn.mp hf').2
  obtain ⟨N₀, rfl⟩ := mem_omega_iff.mp hN₀
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
  obtain ⟨m, hm, hNm, hcm⟩ := (caught_iff hff' (mem_omegaFunsIn.mp hg').2
    (mem_omegaFunsIn.mp hh').2 (hfun x hx)).mp (hcat x hx) _ (zfNat_mem_omega (max N₀ N))
  have hsub : apply f m ⊆ apply f' m :=
    hle m hm fun _ hz ↦ hNm (zfNat_subset_iff.mpr (le_max_left N₀ N) hz)
  have ha := apply_mem_codomain hff hm
  have ha' := apply_mem_codomain hff' hm
  have hxa := apply_mem_codomain (hfun x hx) ha
  have key {k l : ZFSet.{u}} (hk : k ∈ omegaFunsIn M)
      (hl : ∀ n ∈ ZFSet.omega, Determined r f f' k n (apply l n))
      (he : apply x (apply f' m) = apply k m) : apply x (apply f m) = apply l m := by
    have hk' := (mem_omegaFunsIn.mp hk).2
    have hb := apply_mem_codomain hk' hm
    exact hl m hm _ ha _ ha' _ hb ((pair_mem_iff hff hm).mpr rfl) ((pair_mem_iff hff' hm).mpr rfl)
      ((pair_mem_iff hk' hm).mpr rfl) hsub _ hxa _ (ZFSet.pair_mem_prod.mpr ⟨ha', hb⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨ha, hxa⟩) rfl rfl
      (he ▸ (hob x hx).1 _ (hval x hx _ ha') _ (hval x hx _ ha))
  exact ⟨m, hm, fun _ hz ↦ hNm (zfNat_subset_iff.mpr (le_max_right N₀ N) hz),
    hcm.imp (key hg' hgd) (key hh' hhd)⟩

/-- If `𝔟 > ℵ₁` and the functions are covered by an increasing family of at most `ℵ₁` sets, one of
the sets is dominating. -/
private theorem exists_dominating_piece (hb : ¬ BoundingNumberEqAleph1In M) {I : ZFSet.{u}}
    (hI : I ∈ M) (h1 : HasInjectionIn M I (aleph1In M)) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 M R) (hcov : ∀ f ∈ omegaFunsIn M, ∃ i ∈ I, R i f) :
    ∃ i ∈ I, ∀ f ∈ omegaFunsIn M, ∃ f' ∈ omegaFunsIn M, EventuallyLe f f' ∧ R i f' := by
  by_contra hno
  push Not at hno
  have hF : omegaFunsIn M ∈ M := omegaFunsIn_mem
  let Q (i f : ZFSet.{u}) := ∀ f' ∈ omegaFunsIn M, GraphLe f f' → ¬ R i f'
  have hQ : Definable2 M Q := (DefinablePred.ball_const trans hF
    ((definable2_graphLe.reindex (fun | 0 => 2 | _ => 0)).imp
      (hR.reindex (fun | 0 => 1 | _ => 0)).not)).of_iff fun _ _ ↦ Iff.rfl
  have hle {f f' : ZFSet.{u}} (hf : f ∈ omegaFunsIn M) (hf' : f' ∈ omegaFunsIn M) :
      GraphLe f f' ↔ EventuallyLe f f' :=
    graphLe_iff (mem_omegaFunsIn.mp hf).2 (mem_omegaFunsIn.mp hf').2
  obtain ⟨φ, hφ, hφf, hφs⟩ := exists_selector_of_definable hI hF hQ fun i hi ↦ by
    obtain ⟨f, hf, h⟩ := hno i hi
    exact ⟨f, hf, fun f' hf' hle' ↦ h f' hf' ((hle hf hf').mp hle')⟩
  have hran : ran φ ⊆ omegaFunsIn M := fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hφf.1 hx)).2
  refine hb ⟨ran φ, ran_mem hφ, hasInjectionIn_trans (ran_mem hφ) hI aleph1In_mem
    (hasInjectionIn_of_hasSurjectionIn (ran_mem hφ) hI ⟨φ, hφ, ⟨fun z hz ↦ ?_, hφf.2⟩,
      fun y hy ↦ ?_⟩) h1, hran, fun g hg ↦ ?_⟩
  · obtain ⟨a, ha, b, -, rfl⟩ := ZFSet.mem_prod.mp (hφf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hz⟩⟩
  · obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact ⟨x, (ZFSet.pair_mem_prod.mp (hφf.1 hx)).1, hx⟩
  · obtain ⟨i, hi, hig⟩ := hcov g hg
    have hφi := apply_mem_codomain hφf hi
    exact ⟨apply φ i, mem_ran.mpr ⟨i, pair_apply_mem (isFunction_of_isFunc hφf)
      ((dom_eq_of_isFunc hφf).symm ▸ hi)⟩, fun h ↦ hφs i hi g hg ((hle hφi hg).mpr h) hig⟩

end Ground

variable (M : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
  (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
  (hG : IsGeneric (b3SouslinTreePoset S hS hT) G)

/-- If Borel's conjecture holds after forcing with a Souslin tree, it held before. -/
theorem borelIn_of_souslinTree
    (h : BorelIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier) : BorelIn M.carrier := by
  intro X hX hXs h1 hb hn hc
  have hs : M.carrier ⊆ (M.extend (b3SouslinTreePoset S hS hT) hG).carrier :=
    subset_genericExtension _ hG.one_mem
  have hF := souslinTree_omegaFunsIn_eq M hS hT hG
  refine (souslinTree_hasInjectionIn_iff M hS hT hG hX omega_mem).mp
    (h X (hs hX) (hF ▸ hXs) ?_ hb hn (hF ▸ hc))
  rw [souslinTree_aleph1In_eq M hS hT hG]
  exact (souslinTree_hasInjectionIn_iff M hS hT hG hX aleph1In_mem).mpr h1

include hT hG in
/-- Some node of the branch settles that the remaining candidates for members of `X` are caught at a
given function. -/
private theorem exists_catching_node {E C X f : ZFSet.{u}} (hE : E ∈ M.carrier)
    (hC : C ∈ M.carrier) (hXE : ∀ x ∈ C, x ∈ X ↔ ∃ p ∈ G, ZFSet.pair p x ∈ E)
    (hf : f ∈ omegaFunsIn M.carrier) (hX : ∃ g ∈ omegaFunsIn M.carrier,
      ∃ h ∈ omegaFunsIn M.carrier, ∀ x ∈ X, Caught f g h x) :
    ∃ t ∈ G, CatchAt (omegaFunsIn M.carrier) S E C t f := by
  obtain ⟨g, hg, h, hh, hc⟩ := hX
  have hle := @souslinTreePoset_le_iff M S hS hT
  obtain ⟨t, htG, ht, -⟩ := hG.meets_definable_denseBelow hG.one_mem (definable1_decides hS hE hC
    (mem_omegaFunsIn.mp hf).1 (mem_omegaFunsIn.mp hg).1 (mem_omegaFunsIn.mp hh).1) fun q hq _ ↦ by
      by_cases hall : ∀ x ∈ C, Possible S E q x → Caught f g h x
      · exact ⟨q, hq, hle.mpr ⟨hq, hq, fun _ hz ↦ hz⟩, .inl hall⟩
      · push Not at hall
        obtain ⟨x, hx, ⟨y, hy, hqy, hyx⟩, hno⟩ := hall
        exact ⟨y, hy, hle.mpr ⟨hy, hq, hqy⟩, .inr ⟨x, hx, hyx, hno⟩⟩
  rcases ht with ht | ⟨x, hx, htx, hno⟩
  · exact ⟨t, htG, g, hg, h, hh, ht⟩
  · exact (hno (hc x ((hXE x hx).mpr ⟨t, htG, htx⟩))).elim

/-- Forcing with a Souslin tree preserves Borel's conjecture if `𝔟 > ℵ₁`. -/
theorem souslinTree_borelIn (hB : BorelIn M.carrier)
    (hb : ¬ BoundingNumberEqAleph1In M.carrier) :
    BorelIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier := by
  let P := b3SouslinTreePoset S hS hT
  let N := (M.extend P hG).carrier
  intro X hX hXs h1 hbd hn hc
  have hs : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hF : omegaFunsIn N = omegaFunsIn M.carrier := souslinTree_omegaFunsIn_eq M hS hT hG
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hWW := prod_mem hW hW
  change X ⊆ omegaFunsIn N at hXs
  change ∀ f ∈ omegaFunsIn N, ∃ g ∈ omegaFunsIn N, ∃ h ∈ omegaFunsIn N, _ at hc
  rw [hF] at hXs hc
  have hfun (x) (hx : x ∈ X) := (mem_omegaFunsIn.mp (hXs hx)).2
  let R (p q : ZFSet.{u}) := ∃ x ∈ X, p ∈ x ∧ q ∈ x
  have hR : Definable2 N R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ x ∈ ρ 2, ρ 0 ∈ x ∧ ρ 1 ∈ x) :=
      PureDelta0.bex 2 ((PureDelta0.mem 1 0).and (PureDelta0.mem 2 0))
    exact (h.toDefinable2 (M := N) [X] (by simp [N, P, hX])).of_iff fun _ _ ↦ Iff.rfl
  let W := ZFSet.prod ZFSet.omega.{u} ZFSet.omega
  let r := ZFSet.pairSep R W W
  have hrm (p q : ZFSet.{u}) : ZFSet.pair p q ∈ r ↔ p ∈ W ∧ q ∈ W ∧ R p q := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨p, ha, q, hb, rfl, h⟩⟩
  have hWc := isCountableIn_prod hW hW isCountableIn_omega isCountableIn_omega
  have hr : r ∈ M.carrier := souslinTree_subset_mem M hS hT hG
    (pairSep_mem hR (hs hWW) (hs hWW)) (prod_mem hWW hWW)
    (isCountableIn_prod hWW hWW hWc hWc) fun z hz ↦ by
      obtain ⟨n, hn, s, hs, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hs⟩
  have hrf : Functional r := by
    intro i j v w w' hij h h'
    obtain ⟨hj, hi, x, hx, hxj, hxi⟩ := (hrm _ _).mp h
    obtain ⟨-, -, y, hy, hyj, hyi⟩ := (hrm _ _).mp h'
    have hjω := (ZFSet.pair_mem_prod.mp hj).1
    have hiω := (ZFSet.pair_mem_prod.mp hi).1
    rw [pair_mem_iff (hfun x hx) hjω] at hxj
    rw [pair_mem_iff (hfun x hx) hiω] at hxi
    rw [pair_mem_iff (hfun y hy) hjω] at hyj
    rw [pair_mem_iff (hfun y hy) hiω] at hyi
    exact hxi ▸ hyi ▸ hn x hx y hy i hiω j hjω hij (hxj.trans hyj.symm)
  obtain ⟨C, hC, hC1, hCZ, hXC⟩ := ccc_exists_ground_cover M P (b3SouslinTreePoset_hasCCC S hS hT)
    hG hX (obeying_mem hr) (fun x hx ↦ ZFSet.mem_sep.mpr ⟨hXs hx, fun p hp q hq ↦
      (hrm p q).mpr ⟨(hfun x hx).1 hp, (hfun x hx).1 hq, x, hx, hp, hq⟩, fun i hi a _ h ↦
        (pair_mem_iff (hfun x hx) hi).mp h ▸ hbd x hx i hi⟩) h1
  obtain ⟨E, hE, hmono, hXE⟩ := exists_decisions M P hG hX hC
  have hle := @souslinTreePoset_le_iff M S hS hT
  have hGN : genericSet P G ∈ N := genericSet_mem_genericExtension P hG.toIsFilter
  have hG1 : HasInjectionIn N (genericSet P G) (aleph1In N) :=
    hasInjectionIn_trans hGN (hs hS) aleph1In_mem
      (hasInjectionIn_of_subset hGN fun t ht ↦ hG.subset ((mem_genericSet hG.subset).mp ht))
      (small_up M hS hT hG hS (souslinTree_empty_and_inj hS hT).2)
  have hbN : ¬ BoundingNumberEqAleph1In N :=
    fun h ↦ hb ((souslinTree_boundingNumberEqAleph1In_iff M hS hT hG).mp h)
  have hFN : omegaFunsIn M.carrier ∈ N := hs omegaFunsIn_mem
  obtain ⟨t, ht, hdom⟩ := exists_dominating_piece hbN hGN hG1
    (definable2_catchAt hFN (hs hS) (hs hE) (hs hC)) (by
      rw [hF]
      intro f hf
      obtain ⟨g, hg, h, hh, hcat⟩ := hc f hf
      obtain ⟨t, htG, ht⟩ := exists_catching_node M hS hT hG hE hC
        (fun x hx ↦ hXE x hx) hf ⟨g, hg, h, hh, fun x hx ↦
          (caught_iff (mem_omegaFunsIn.mp hf).2 (mem_omegaFunsIn.mp hg).2
            (mem_omegaFunsIn.mp hh).2 (hfun x hx)).mpr (hcat x hx)⟩
      exact ⟨t, (mem_genericSet hG.subset).mpr htG, ht⟩)
  have htG := (mem_genericSet hG.subset).mp ht
  have htM : t ∈ M.carrier := M.model.trans hS (hG.subset htG)
  rw [hF] at hdom
  let D := ZFSet.sep (Possible S E t) C
  have hD : D ∈ M.carrier := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ y ∈ ρ 1, ρ 3 ⊆ y ∧ ZFSet.pair y (ρ 0) ∈ ρ 2) :=
      PureDelta0.bex 1 ((PureDelta0.subset 4 0).and (PureDelta0.pair_mem 0 1 3))
    exact sep_mem_of_definable ((h.toDefinable1 (M := M.carrier) [S, E, t]
      (by simp [hS, hE, htM])).of_iff fun _ _ ↦ Iff.rfl) hC
  have hDc : IsCountableIn M.carrier D := countable_of_catch hB hr hrf hD
    (fun x hx ↦ hCZ (ZFSet.mem_sep.mp hx).1) (hasInjectionIn_trans hD hC aleph1In_mem
      (hasInjectionIn_of_subset hD ZFSet.sep_subset) hC1) fun f hf ↦ by
        obtain ⟨f', hf', hff', g, hg, h, hh, hcat⟩ := hdom f hf
        exact ⟨f', hf', hff', g, hg, h, hh, fun x hx ↦
          hcat x (ZFSet.mem_sep.mp hx).1 (ZFSet.mem_sep.mp hx).2⟩
  refine isCountableIn_of_subset hX (hs hD) (fun x hx ↦ ZFSet.mem_sep.mpr ⟨hXC hx, ?_⟩)
    ((souslinTree_hasInjectionIn_iff M hS hT hG hD omega_mem).mpr hDc)
  obtain ⟨p, hpG, hp⟩ := (hXE x (hXC hx)).mp hx
  obtain ⟨y, -, hyt, hyp⟩ := hG.directed htG hpG
  exact ⟨y, (hle.mp hyt).1, (hle.mp hyt).2.2, hmono p y x hyp hp⟩

end TopologyByExample.Forcing
