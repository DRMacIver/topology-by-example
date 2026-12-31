/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitShield.Guard
import TopologyByExample.Forcing.Definability.Choice

/-!
# Products of orders with ground labels

Use disjoint sets of coordinates for the two factors. Each intersection between
the two labels in the product then comes from one of the two factors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitShield

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {D E X X' Y Y' n n' c p p' q q' i k : ZFSet.{u}}

private def sum (n n' : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod {∅} n ∪ ZFSet.prod {{∅}} n'

private theorem sum_mem (hn : n ∈ M) (hn' : n' ∈ M) : sum n n' ∈ M := by
  have h := singleton_mem (empty_mem M)
  exact union_mem (prod_mem h hn) (prod_mem (singleton_mem h) hn')

private theorem mem_sum :
    i ∈ sum n n' ↔ (∃ j ∈ n, i = ZFSet.pair ∅ j) ∨ (∃ j ∈ n', i = ZFSet.pair {∅} j) := by
  simp [sum, ZFSet.mem_union, ZFSet.mem_prod]

private theorem finite_sum (hn : Set.Finite {i | i ∈ n}) (hn' : Set.Finite {i | i ∈ n'}) :
    Set.Finite {i | i ∈ sum n n'} := by
  refine ((hn.image (ZFSet.pair ∅)).union (hn'.image (ZFSet.pair {∅}))).subset fun i hi ↦ ?_
  rcases mem_sum.mp hi with ⟨j, hj, rfl⟩ | ⟨j, hj, rfl⟩
  exacts [.inl ⟨j, hj, rfl⟩, .inr ⟨j, hj, rfl⟩]

private def side (X X' p p' i k : ZFSet.{u}) : Prop :=
  (∃ j, i = ZFSet.pair ∅ j ∧ ZFSet.pair j k ∈ apply X p) ∨
    ∃ j, i = ZFSet.pair {∅} j ∧ ZFSet.pair j k ∈ apply X' p'

private theorem tags_ne : (∅ : ZFSet.{u}) ≠ {∅} := by
  intro h
  have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  rw [← h] at h0
  exact ZFSet.mem_irrefl _ h0

private theorem side_left :
    side X X' p p' (ZFSet.pair ∅ i) k ↔ ZFSet.pair i k ∈ apply X p := by
  simp [side, ZFSet.pair_inj, tags_ne]

private theorem side_right :
    side X X' p p' (ZFSet.pair {∅} i) k ↔ ZFSet.pair i k ∈ apply X' p' := by
  simp [side, ZFSet.pair_inj, tags_ne.symm]

private def Encodes (D E n n' X X' Z : ZFSet.{u}) : Prop :=
  ∀ p ∈ D, ∀ p' ∈ E, ∀ i ∈ sum n n', ∀ k ∈ ZFSet.omega,
    ZFSet.pair i k ∈ apply Z (ZFSet.pair p p') ↔ side X X' p p' i k

private theorem encode (hd : D ∈ M) (he : E ∈ M) (hn : n ∈ M) (hn' : n' ∈ M)
    (hx : X ∈ M) (hx' : X' ∈ M) :
    ∃ Z ∈ M, ZFSet.IsFunc (ZFSet.prod D E) (powersetIn M
      (ZFSet.prod (sum n n') ZFSet.omega)) Z ∧ Encodes D E n n' X X' Z := by
  have hw := omega_mem (M := M)
  have h0 := empty_mem M
  have h1 := singleton_mem h0
  have ht := sum_mem hn hn'
  have hu := prod_mem ht hw
  let F (p p' i k : ZFSet.{u}) := (∃ j ∈ n, i = ZFSet.pair ∅ j ∧ ZFSet.pair j k ∈ apply X p) ∨
    ∃ j ∈ n', i = ZFSet.pair {∅} j ∧ ZFSet.pair j k ∈ apply X' p'
  have hF (p p' i k : ZFSet.{u}) (hi : i ∈ sum n n') :
      F p p' i k ↔ side X X' p p' i k := by
    rcases mem_sum.mp hi with ⟨j, hj, rfl⟩ | ⟨j, hj, rfl⟩
    · simp [F, side_left, ZFSet.pair_inj, hj, tags_ne]
    · simp [F, side_right, ZFSet.pair_inj, hj, tags_ne.symm]
  let R (u v : ZFSet.{u}) :=
    ∃ p ∈ D, ∃ p' ∈ E, u = ZFSet.pair p p' ∧ ∀ i ∈ sum n n', ∀ k ∈ ZFSet.omega,
      ZFSet.pair i k ∈ v ↔ F p p' i k
  have hR : Definable2 M R := by unfold R F; zfdef
  have h : ∀ u ∈ ZFSet.prod D E, ∃ v ∈ powersetIn M (ZFSet.prod (sum n n') ZFSet.omega),
      R u v := by
    intro u hu'
    obtain ⟨p, hp, p', hp', rfl⟩ := ZFSet.mem_prod.mp hu'
    have hpM := trans hd hp
    have hpM' := trans he hp'
    let v := ZFSet.sep (fun z ↦ ∃ i ∈ sum n n', ∃ k ∈ ZFSet.omega,
      z = ZFSet.pair i k ∧ F p p' i k) (ZFSet.prod (sum n n') ZFSet.omega)
    have hv : v ∈ M := sep_mem_of_definable (by unfold F; zfdef) hu
    refine ⟨v, (mem_powersetIn hu).mpr ⟨hv, ZFSet.sep_subset⟩, p, hp, p', hp', rfl,
      fun i hi k hk ↦ ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩, i, hi, k, hk, rfl, h⟩⟩⟩
    obtain ⟨-, j, -, m, -, h, h'⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact h'
  obtain ⟨Z, hz, hf, hzv⟩ :=
    exists_selector_of_definable (prod_mem hd he) (powersetIn_mem hu) hR h
  refine ⟨Z, hz, hf, fun p hp p' hp' i hi k hk ↦ ?_⟩
  obtain ⟨_, -, _, -, ha, hb⟩ := hzv _ (ZFSet.pair_mem_prod.mpr ⟨hp, hp'⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ha
  exact (hb i hi k hk).trans (hF _ _ _ _ hi)

private theorem finite_pairs {A B : ZFSet.{u}} (h : Set.Finite {z | z ∈ A ∧ z ∈ B}) :
    Set.Finite {r : ZFSet.{u} × ZFSet.{u} |
      ZFSet.pair r.1 r.2 ∈ A ∧ ZFSet.pair r.1 r.2 ∈ B} :=
  h.preimage (f := fun r : ZFSet.{u} × ZFSet.{u} ↦ ZFSet.pair r.1 r.2)
    (fun _ _ _ _ e ↦ Prod.ext (ZFSet.pair_inj.mp e).1 (ZFSet.pair_inj.mp e).2)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {P Q : ForcingPoset N}

/-- The two orders may use the same real. Their labels acquire disjoint tags. -/
theorem Shield.prod (hp : Shield M c P) (hq : Shield M c Q) :
    Shield M c (prodPoset P Q) := by
  obtain ⟨X, Y, n, h⟩ := hp
  obtain ⟨X', Y', n', h'⟩ := hq
  obtain ⟨Z, hz, hzf, hze⟩ := encode h.domain h'.domain h.index h'.index h.x_mem h'.x_mem
  obtain ⟨W, hw, hwf, hwe⟩ := encode h.domain h'.domain h.index h'.index h.y_mem h'.y_mem
  have hn := sum_mem h.index h'.index
  have reduce (p) (hp : p ∈ P.P) (p') (hp' : p' ∈ Q.P) (q) (hq : q ∈ P.P)
      (q') (hq' : q' ∈ Q.P) (hf : Fits Z W (sum n n') c (ZFSet.pair p p') (ZFSet.pair q q')) :
      Fits X Y n c p q ∧ Fits X' Y' n' c p' q' := by
    constructor
    · intro i hi k hk hx hy
      have hik := (mem_powersetIn (prod_mem h.index omega_mem)).mp
        (apply_mem_codomain h.x_func hp)
      have hkω := (ZFSet.pair_mem_prod.mp (hik.2 hx)).2
      have ht : ZFSet.pair ∅ i ∈ sum n n' := mem_sum.mpr (.inl ⟨i, hi, rfl⟩)
      specialize hf _ ht k hk
      simp only [hze p hp p' hp' _ ht _ hkω, hze q hq q' hq' _ ht _ hkω,
        hwe p hp p' hp' _ ht _ hkω, hwe q hq q' hq' _ ht _ hkω, side_left] at hf
      exact hf hx hy
    · intro i hi k hk hx hy
      have hik := (mem_powersetIn (prod_mem h'.index omega_mem)).mp
        (apply_mem_codomain h'.x_func hp')
      have hkω := (ZFSet.pair_mem_prod.mp (hik.2 hx)).2
      have ht : ZFSet.pair {∅} i ∈ sum n n' := mem_sum.mpr (.inr ⟨i, hi, rfl⟩)
      specialize hf _ ht k hk
      simp only [hze p hp p' hp' _ ht _ hkω, hze q hq q' hq' _ ht _ hkω,
        hwe p hp p' hp' _ ht _ hkω, hwe q hq q' hq' _ ht _ hkω, side_right] at hf
      exact hf hx hy
  refine ⟨Z, W, sum n n', prod_mem h.domain h'.domain, hn, finite_sum h.finite h'.finite,
    hz, hw, hzf, hwf, ?_, ?_⟩
  · intro u hu v hv
    obtain ⟨p, hp, p', hp', rfl⟩ := ZFSet.mem_prod.mp hu
    obtain ⟨q, hq, q', hq', rfl⟩ := ZFSet.mem_prod.mp hv
    have hs := (mem_powersetIn (prod_mem hn omega_mem)).mp (apply_mem_codomain hzf hu)
    have hl := (finite_pairs (h.cross p hp q hq)).image fun r ↦
      ZFSet.pair (ZFSet.pair ∅ r.1) r.2
    have hr := (finite_pairs (h'.cross p' hp' q' hq')).image fun r ↦
      ZFSet.pair (ZFSet.pair {∅} r.1) r.2
    refine (hl.union hr).subset ?_
    rintro z ⟨hz, hw⟩
    obtain ⟨i, hi, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hs.2 hz)
    rw [hze p hp p' hp' i hi k hk] at hz
    rw [hwe q hq q' hq' i hi k hk] at hw
    rcases mem_sum.mp hi with ⟨j, hj, rfl⟩ | ⟨j, hj, rfl⟩
    · exact .inl ⟨(j, k), ⟨side_left.mp hz, side_left.mp hw⟩, rfl⟩
    · exact .inr ⟨(j, k), ⟨side_right.mp hz, side_right.mp hw⟩, rfl⟩
  · intro u hu v hv hf hg
    obtain ⟨p, hp, p', hp', rfl⟩ := ZFSet.mem_prod.mp hu
    obtain ⟨q, hq, q', hq', rfl⟩ := ZFSet.mem_prod.mp hv
    obtain ⟨h₁, h₁'⟩ := reduce _ hp _ hp' _ hq _ hq' hf
    obtain ⟨h₂, h₂'⟩ := reduce _ hq _ hq' _ hp _ hp' hg
    exact (prodPoset_compat_iff hp hp' hq hq').mpr
      ⟨h.compat p hp q hq h₁ h₂, h'.compat p' hp' q' hq' h₁' h₂'⟩

end TopologyByExample.Forcing.OrbitShield
