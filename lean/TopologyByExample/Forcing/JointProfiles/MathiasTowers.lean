/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Archimedean.Basic
public import Mathlib.Data.Set.Finite.Lattice
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.Mathias.Real
public import TopologyByExample.Forcing.Mathias.Slalom
public import TopologyByExample.Forcing.Model.Elements
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Order.Interval.Set.Infinite
import TopologyByExample.Forcing.HigherSouslin.Cardinals
import TopologyByExample.Forcing.HigherSouslin.Chains
import TopologyByExample.Forcing.HigherSouslin.Distributive
import TopologyByExample.Forcing.HigherSouslin.GenericTree
import TopologyByExample.Forcing.HigherSouslin.LowerBounds
import TopologyByExample.Forcing.HigherSouslin.Model
import TopologyByExample.Forcing.HigherSouslin.Poset
import TopologyByExample.Forcing.HigherSouslin.PosetSize
import TopologyByExample.Forcing.HigherSouslin.Sealing
import TopologyByExample.Forcing.HigherSouslin.Sentence
import TopologyByExample.Forcing.HigherSouslin.Sequences
import TopologyByExample.Forcing.HigherSouslin.SmallForcing
import TopologyByExample.Forcing.HigherSouslin.Souslin
import TopologyByExample.Forcing.PPoint.Chain
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinFree.Countable.Family
import TopologyByExample.Forcing.SouslinFree.Countable.Preserved

/-!
# Mathias forcing keeps towers

Let `𝒯` be a family of sets of naturals in the ground model such that every countable subfamily has
a member of `𝒯` as a pseudointersection. If `𝒯` has no infinite pseudointersection in the ground
model then it has none in the extension by a Mathias real.

For a name `A` of an infinite set, call a condition critical for `x ∈ 𝒯` if below each condition
with the same stem arbitrarily large numbers outside `x` are forced into `A`. Critical conditions
are dense, and a fusion gives a condition below which one member of `𝒯` serves for all stems.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Every countable subfamily of `𝒯` in the model has a pseudointersection which belongs to `𝒯`. -/
structure CountablyDirected (M : Set ZFSet.{u}) [TransitiveModel M] (𝒯 : ZFSet.{u}) : Prop where
  mem : 𝒯 ∈ M
  directed : ∀ C ∈ M, C ⊆ 𝒯 → IsCountableIn M C → ∃ y ∈ 𝒯, ∀ x ∈ C, AlmostSubset y x

/-- The family `𝒯` has no infinite pseudointersection in `W`. -/
@[expose] def NoPseudointersection (W : Set ZFSet.{u}) (𝒯 : ZFSet.{u}) : Prop :=
  ∀ a ∈ W, IsInfiniteSubOmega a → ∃ x ∈ 𝒯, ¬ AlmostSubset a x

namespace Mathias

section Critical

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s t A B X Y Z n m k j p q x y τ 𝒯 : ZFSet.{u}}

/-- The condition `q` puts `j` into the set named by `τ`. -/
private def Into (N : Set ZFSet.{u}) [TransitiveModel N] (τ j q : ZFSet.{u}) : Prop :=
  ForcesMem (mathiasPoset N) q (check (mathiasPoset N).one j) τ

private theorem Into.mono (h : Into N τ j p) (hq : (mathiasPoset N).Le q p) : Into N τ j q :=
  ForcesMem.mono h hq

private theorem definable_into (hτ : τ ∈ N) (j q : ℕ) :
    DefinablePred N fun ρ ↦ Into N τ (ρ j) (ρ q) := by
  let P := mathiasPoset N
  have hd : DefinablePred N (fun ρ ↦ ∃ σ ∈ N, σ = check P.one (ρ j) ∧ ForcesMem P (ρ q) σ τ) :=
    DefinablePred.ex (((definable2_check P.one_mem).reindex (fun | 0 => j + 1 | _ => 0)).and
      (((definable3_forcesMem P).reindex (fun | 0 => q + 2 | 1 => 1 | _ => 0)).spec hτ))
  refine hd.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ⟨_, check_mem P.one_mem (hρ j), rfl, h⟩⟩
  rintro ⟨_, _, rfl, h⟩
  exact h

private theorem definable_into_code (hτ : τ ∈ N) (j t X : ℕ) :
    DefinablePred N fun ρ ↦ Into N τ (ρ j) (code (ρ t) (ρ X)) :=
  (definable_subst (g := fun ρ ↦ code (ρ t) (ρ X)) (definable_eq_code 0 (t + 1) (X + 1))
    (fun _ h ↦ code_mem (h t) (h X)) (definable_into hτ (j + 1) 0)).of_iff fun _ _ ↦ Iff.rfl

private theorem definable_into_successor (hτ : τ ∈ N) (hB : B ∈ N) (ht : t ∈ N) :
    Definable2 N fun k j ↦ Into N τ j (code (snoc t k) (tail (snoc t k) B)) := by
  have h2 : DefinablePred N (fun ρ ↦ Into N τ (ρ 3) (code (ρ 1) (ρ 0))) :=
    definable_into_code hτ 3 1 0
  have h1 : DefinablePred N (fun ρ ↦ Into N τ (ρ 2) (code (ρ 0) (tail (ρ 0) B))) :=
    (definable_subst (g := fun ρ ↦ tail (ρ 0) B)
      (((definable_eq_tail 1 2 0).spec hB).of_iff fun _ _ ↦ Iff.rfl)
      (fun _ h ↦ tail_mem (h 0) hB) h2).of_iff fun _ _ ↦ Iff.rfl
  exact (definable_subst (g := fun ρ ↦ snoc t (ρ 0))
    (((PureDelta0.isSnoc 0 2 1).toDefinablePred.spec ht).of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ])
    (fun _ h ↦ extBin_mem ht (h 0)) h1).of_iff fun _ _ ↦ Iff.rfl

/-- Below each condition with stem `t` and infinite part in `X`, arbitrarily large numbers outside
`x` are put into the set named by `τ`. -/
private def Critical (N : Set ZFSet.{u}) [TransitiveModel N] (τ x t X : ZFSet.{u}) : Prop :=
  ∀ Y ∈ powersetIn N ZFSet.omega, IsInfiniteSubOmega Y → Y ⊆ X → ∀ m ∈ ZFSet.omega,
    ∃ q ∈ (mathiasPoset N).P, (mathiasPoset N).Le q (code t Y) ∧
      ∃ j ∈ ZFSet.omega, m ∈ j ∧ j ∉ x ∧ Into N τ j q

private theorem Critical.mono (h : Critical N τ x t X) (hs : Y ⊆ X) : Critical N τ x t Y :=
  fun Z hZ hi hZY ↦ h Z hZ hi fun _ hk ↦ hs (hZY hk)

private theorem definable_critical (hτ : τ ∈ N) : Definable3 N (Critical N τ) := by
  have hT : IsTransitiveClass N := trans
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  -- The variables are `j, q, m, Y, x, t, X`.
  have h1 := DefinablePred.bex_const hT hω ((PureDelta0.mem 2 0).toDefinablePred.and
    ((PureDelta0.mem 0 4).not.toDefinablePred.and (definable_into hτ 0 1)))
  have h2 : DefinablePred N (fun ρ ↦ (mathiasPoset N).Le (ρ 0) (code (ρ 4) (ρ 2))) :=
    (definable_subst (g := fun ρ ↦ code (ρ 4) (ρ 2)) (definable_eq_code 0 5 3)
      (fun _ h ↦ code_mem (h 4) (h 2)) ((mathiasPoset N).delta0_le 1 0).toDefinable).of_iff
        fun _ _ ↦ Iff.rfl
  exact (DefinablePred.ball_const hT (powersetIn_mem hω)
    ((definable1_infiniteSubOmega.reindex (fun _ ↦ 0)).imp
    ((PureDelta0.subset 0 3).toDefinablePred.imp (DefinablePred.ball_const hT hω
      (DefinablePred.bex_const hT (mathiasPoset N).P_mem (h2.and h1)))))).of_iff
        fun _ _ ↦ Iff.rfl

/-- Infinite sets of naturals in terms of natural numbers. -/
private theorem inf_iff (h : A ⊆ ZFSet.omega) :
    IsInfiniteSubOmega A ↔ {i : ℕ | zfNat i ∈ A}.Infinite := by
  refine ⟨fun hi ↦ Set.infinite_of_forall_exists_gt fun a ↦ ?_, fun hi ↦ ⟨h, fun n hn ↦ ?_⟩⟩
  · obtain ⟨k, hk, hak⟩ := hi.2 _ (zfNat_mem_omega a)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (h hk)
    exact ⟨i, hk, zfNat_mem_iff.mp hak⟩
  · obtain ⟨a, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨i, hi, hai⟩ := hi.exists_gt a
    exact ⟨_, hi, zfNat_mem_iff.mpr hai⟩

/-- A condition whose infinite part consists of successors in `B` is compatible with the part of
the condition above one of them. -/
private theorem exists_successor (h : Cond N t B) (hK : Cond N t X) (hXB : X ⊆ B)
    (hq : (mathiasPoset N).Le q (code t X)) :
    ∃ r, (mathiasPoset N).Le r q ∧ ∃ k ∈ X,
      (mathiasPoset N).Le r (code (snoc t k) (tail (snoc t k) B)) := by
  obtain ⟨v, Z, hZ, rfl, hv, hZX⟩ := cond_of_le hK hq
  have key {v Z k : ZFSet.{u}} (hZ : Cond N v Z) (hk : k ∈ X) (hv : Node (snoc t k) X v)
      (hZX : Z ⊆ X) :
      (mathiasPoset N).Le (code v Z) (code (snoc t k) (tail (snoc t k) B)) := by
    have hn : Node t B (snoc t k) := .step .base (hXB hk) (h.above k (hXB hk))
    have hc := h.node hn
    refine code_le_code hc hZ ?_ fun l hl ↦
      mem_tail.mpr ⟨hXB (hZX hl), hv.above (hZ.above l hl)⟩
    exact ((hn.trans (hv.mono hXB) fun _ h ↦ h).of_subset h.seq h.inf.1 hn hv.subset)
  rcases hv.eq_or_first with rfl | ⟨k, hk, -, hv⟩
  · obtain ⟨k, hk⟩ := nonempty_of_inf hZ.inf
    have hn : Node v Z (snoc v k) := .step .base hk (hZ.above k hk)
    exact ⟨_, code_le_code hZ (hZ.node hn) hn (tail_subset _ _), k, hZX hk,
      key (hZ.node hn) (hZX hk) .base fun _ h ↦ hZX (tail_subset _ _ h)⟩
  · exact ⟨_, (mathiasPoset N).le_refl _ hq.mem_left, k, hk, key hZ hk hv hZX⟩

/-- The set of arguments at which the function `g` takes the value `j`. -/
private def fibre (B g j : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun k ↦ ZFSet.pair k j ∈ g) B

private theorem fibre_mem (hB : B ∈ N) {g : ZFSet.{u}} (hg : g ∈ N) (hj : j ∈ N) :
    fibre B g j ∈ N :=
  sep_mem_of_definable (by zfdef) hB

private theorem exists_values {g : ZFSet.{u}} (hf : ZFSet.IsFunc B ZFSet.omega g) :
    ∃ G : ℕ → ℕ, ∀ i, zfNat i ∈ B → ZFSet.pair (zfNat i) (zfNat (G i)) ∈ g := by
  have h (i : ℕ) : ∃ j : ℕ, zfNat i ∈ B → ZFSet.pair (zfNat i) (zfNat j) ∈ g := by
    by_cases hi : zfNat i ∈ B
    · obtain ⟨j, hj⟩ := mem_omega_iff.mp (apply_mem_codomain hf hi)
      exact ⟨j, fun _ ↦ hj ▸ pair_apply_mem (isFunction_of_isFunc hf)
        ((dom_eq_of_isFunc hf).symm ▸ hi)⟩
    · exact ⟨0, fun h ↦ (hi h).elim⟩
  choose G hG using h
  exact ⟨G, hG⟩

/-- A finite-to-one function is unbounded on each infinite set. -/
private theorem unbounded {g : ZFSet.{u}} (hB : B ⊆ ZFSet.omega)
    (hf : ZFSet.IsFunc B ZFSet.omega g)
    (hfib : ∀ j ∈ ZFSet.omega, ¬ IsInfiniteSubOmega (fibre B g j)) (hY : IsInfiniteSubOmega Y)
    (hYB : Y ⊆ B) (hm : m ∈ ZFSet.omega) :
    ∃ k ∈ Y, ∃ j ∈ ZFSet.omega, m ∈ j ∧ ZFSet.pair k j ∈ g := by
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨G, hG⟩ := exists_values hf
  by_contra! hno
  refine (inf_iff hY.1).mp hY ((Set.Finite.biUnion (Set.finite_Iic a) (t := fun j ↦
    {i : ℕ | zfNat.{u} i ∈ fibre B g (zfNat j)}) fun j _ ↦ ?_).subset fun i hi ↦ ?_)
  · by_contra h
    exact hfib _ (zfNat_mem_omega j) ((inf_iff fun _ h ↦ hB (ZFSet.sep_subset h)).mpr h)
  · have hp := hG i (hYB hi)
    refine Set.mem_biUnion (x := G i) ?_ (ZFSet.mem_sep.mpr ⟨hYB hi, hp⟩)
    by_contra h
    exact hno _ hi _ (zfNat_mem_omega _) (zfNat_mem_iff.mpr (not_le.mp h)) hp

/-- A finite-to-one function avoids a member of the family on an infinite set. -/
private theorem exists_thin (h𝒯 : 𝒯 ∈ N) (hno : NoPseudointersection N 𝒯) {g : ZFSet.{u}}
    (hB : B ∈ N) (hi : IsInfiniteSubOmega B) (hg : g ∈ N) (hf : ZFSet.IsFunc B ZFSet.omega g)
    (hfib : ∀ j ∈ ZFSet.omega, ¬ IsInfiniteSubOmega (fibre B g j)) :
    ∃ x ∈ 𝒯, ∃ K ∈ N, IsInfiniteSubOmega K ∧ K ⊆ B ∧
      ∀ k ∈ K, ∀ j, ZFSet.pair k j ∈ g → j ∉ x := by
  have hJ : IsInfiniteSubOmega (ran g) := by
    refine ⟨fun j hj ↦ ?_, fun m hm ↦ ?_⟩
    · obtain ⟨k, hk⟩ := mem_ran.mp hj
      exact (ZFSet.pair_mem_prod.mp (hf.1 hk)).2
    · obtain ⟨k, -, j, -, hmj, hk⟩ := unbounded hi.1 hf hfib hi (fun _ h ↦ h) hm
      exact ⟨j, mem_ran.mpr ⟨k, hk⟩, hmj⟩
  obtain ⟨x, hx, hJx⟩ := hno _ (ran_mem hg) hJ
  have hxN : x ∈ N := trans h𝒯 hx
  let K := ZFSet.sep (fun k ↦ ∀ j ∈ ZFSet.omega, ZFSet.pair k j ∈ g → j ∉ x) B
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hKB : K ⊆ B := ZFSet.sep_subset
  refine ⟨x, hx, K, sep_mem_of_definable (by zfdef) hB, ?_, hKB, fun k hk j hj ↦
    (ZFSet.mem_sep.mp hk).2 j (ZFSet.pair_mem_prod.mp (hf.1 hj)).2 hj⟩
  rw [inf_iff fun _ h ↦ hi.1 (hKB h)]
  intro hfin
  obtain ⟨G, hG⟩ := exists_values hf
  obtain ⟨a, ha⟩ := (hfin.image G).bddAbove
  refine hJx ⟨_, zfNat_mem_omega a, fun j hj haj ↦ ?_⟩
  by_contra hjx
  obtain ⟨k, hk⟩ := mem_ran.mp hj
  obtain ⟨hkB, hjω⟩ := ZFSet.pair_mem_prod.mp (hf.1 hk)
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hi.1 hkB)
  have hi := isFunction_of_isFunc hf
  obtain rfl := hi.2 _ _ _ hk (hG i hkB)
  refine (zfNat_mem_iff.mp haj).not_ge (ha ⟨i, ZFSet.mem_sep.mpr ⟨hkB, fun l _ hl ↦ ?_⟩, rfl⟩)
  rwa [hi.2 _ _ _ hl hk]

/-- After shrinking the infinite part, a number above `m` is put into the set. -/
private def Decides (N : Set ZFSet.{u}) [TransitiveModel N] (τ m t X : ZFSet.{u}) : Prop :=
  ∀ Y ∈ powersetIn N ZFSet.omega, IsInfiniteSubOmega Y → Y ⊆ X →
    ∃ Z ∈ powersetIn N ZFSet.omega, IsInfiniteSubOmega Z ∧ Z ⊆ Y ∧
      ∃ j ∈ ZFSet.omega, m ∈ j ∧ Into N τ j (code t Z)

private theorem definable_decides (hτ : τ ∈ N) (hm : m ∈ N) : Definable2 N (Decides N τ m) := by
  have hT : IsTransitiveClass N := trans
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  -- The variables are `j, Z, Y, t, X`.
  have h1 := DefinablePred.bex_const hT hω
    ((Delta0Pred.const_mem hm 0).toDefinable.and (definable_into_code hτ 0 3 1))
  exact (DefinablePred.ball_const hT (powersetIn_mem hω)
    ((definable1_infiniteSubOmega.reindex (fun _ ↦ 0)).imp
    ((PureDelta0.subset 0 2).toDefinablePred.imp (DefinablePred.bex_const hT (powersetIn_mem hω)
      ((definable1_infiniteSubOmega.reindex (fun _ ↦ 0)).and
      ((PureDelta0.subset 0 1).toDefinablePred.and
        h1)))))).of_iff fun _ _ ↦ Iff.rfl

/-- If below a condition nothing is critical, then a number above `m` is put into the set below a
stem if this is so below all its successors. -/
private theorem decides_join (h𝒯 : 𝒯 ∈ N) (hno : NoPseudointersection N 𝒯) (hτ : τ ∈ N)
    (hm : m ∈ ZFSet.omega) (h : Cond N t X)
    (hcrit : ∀ K, Cond N t K → K ⊆ X → ∀ x ∈ 𝒯, ¬ Critical N τ x t K)
    (hs : ∀ k ∈ X, Decides N τ m (snoc t k) (tail (snoc t k) X)) : Decides N τ m t X := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hT : IsTransitiveClass N := trans
  have hmN : m ∈ N := trans hω hm
  have htN : t ∈ N := trans (finSeqs_mem_of_mem hω) h.seq
  intro Y hY hYi hYX
  have hY' := h.shrink ((mem_powersetIn hω).mp hY).1 hYi hYX
  have hsn : DefinablePred N (fun ρ ↦ ρ 1 = snoc t (ρ 0)) :=
    ((PureDelta0.isSnoc 0 1 2).toDefinablePred.spec htN).of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]
  obtain ⟨B, hB, hBY, hall⟩ := fusion hY' (R := fun v Z ↦ ∀ k ∈ ZFSet.omega, v = snoc t k →
      ∃ j ∈ ZFSet.omega, m ∈ j ∧ Into N τ j (code v Z))
    (DefinablePred.ball_const hT hω (hsn.imp (DefinablePred.bex_const hT hω
      ((Delta0Pred.const_mem hmN 0).toDefinable.and (definable_into_code hτ 0 2 3)))))
    (fun v Z Z' _ hZ hZ' _ hs h k hk he ↦ by
      obtain ⟨j, hj, hmj, hi⟩ := h k hk he
      exact ⟨j, hj, hmj, hi.mono (hZ.le_shrink hZ' hs)⟩)
    fun v Z hv hZ hZY ↦ by
      by_cases he : ∃ k ∈ ZFSet.omega, v = snoc t k
      swap
      · exact ⟨Z, hZ, fun _ h ↦ h, fun k hk h ↦ (he ⟨k, hk, h⟩).elim⟩
      obtain ⟨k, hk, rfl⟩ := he
      have hkY : k ∈ Y := by
        have key {v} (hv : Node t Y v) (he : v = snoc t k) : k ∈ Y := by
          cases hv with
          | base => exact (snoc_ne _ _ he.symm).elim
          | @step w l hw hl _ =>
            have hlω := hY'.inf.1 hl
            obtain rfl := snoc_stem_inj (hw.seq h.seq hY'.inf.1) h.seq hlω hk he
            exact snoc_inj h.seq hk hlω he.symm ▸ hl
        exact key hv rfl
      obtain ⟨Z', hZ', hZi, hZZ, j, hj, hmj, hi⟩ := hs k (hYX hkY) Z
        ((mem_powersetIn hω).mpr ⟨hZ.mem, hZ.inf.1⟩) hZ.inf (hZ.subset_tail fun _ h ↦ hYX (hZY h))
      exact ⟨Z', hZ.shrink ((mem_powersetIn hω).mp hZ').1 hZi hZZ, hZZ, fun _ _ _ ↦
        ⟨j, hj, hmj, hi⟩⟩
  -- Choose for each successor a number which is put into the set.
  obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel hB.mem hω
    (R := fun k j ↦ m ∈ j ∧ Into N τ j (code (snoc t k) (tail (snoc t k) B)))
    ((Delta0Pred.const_mem hmN 1).toDefinable.and (definable_into_successor hτ hB.mem htN))
    fun k hk ↦ hall _ (.step .base hk (hB.above k hk)) k (hB.inf.1 hk) rfl
  have hbelow {K q : ZFSet.{u}} (hK : Cond N t K) (hKB : K ⊆ B)
      (hq : (mathiasPoset N).Le q (code t K)) : ∃ r, (mathiasPoset N).Le r q ∧ ∃ k ∈ K, ∃ j,
        ZFSet.pair k j ∈ g ∧ Into N τ j r := by
    obtain ⟨r, hr, k, hk, hrk⟩ := exists_successor hB hK hKB hq
    have hp := pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hKB hk)
    exact ⟨r, hr, k, hk, _, hp, (hgs _ _ hp).2.mono hrk⟩
  by_cases hfib : ∃ j ∈ ZFSet.omega, IsInfiniteSubOmega (fibre B g j)
  · obtain ⟨j, hj, hi⟩ := hfib
    have hKB : fibre B g j ⊆ B := ZFSet.sep_subset
    have hKN := fibre_mem hB.mem hg (trans hω hj)
    have hK := hB.shrink hKN hi hKB
    obtain ⟨k, hk⟩ := nonempty_of_inf hi
    refine ⟨_, (mem_powersetIn hω).mpr ⟨hKN, hi.1⟩, hi, fun _ h ↦ hBY (hKB h), j, hj,
      (hgs _ _ (ZFSet.mem_sep.mp hk).2).1, ForcesMem.of_dense (code_mem_P hK) fun q _ hq ↦ ?_⟩
    obtain ⟨r, hr, k, hk, l, hkl, h'⟩ := hbelow hK hKB hq
    obtain rfl := (isFunction_of_isFunc hgf).2 _ _ _ hkl (ZFSet.mem_sep.mp hk).2
    exact ⟨r, hr.mem_left, hr, h'⟩
  push Not at hfib
  obtain ⟨x, hx, K, hKN, hKi, hKB, hav⟩ := exists_thin h𝒯 hno hB.mem hB.inf hg hgf hfib
  have hK := hB.shrink hKN hKi hKB
  refine (hcrit K hK (fun _ h ↦ hYX (hBY (hKB h))) x hx fun Z hZ hZi hZK n hn ↦ ?_).elim
  obtain ⟨k, hk, j, hj, hnj, hkj⟩ := unbounded hB.inf.1 hgf hfib hZi (fun _ h ↦ hKB (hZK h)) hn
  have hZc := hK.shrink ((mem_powersetIn hω).mp hZ).1 hZi hZK
  have hn' : Node t Z (snoc t k) := .step .base hk (hZc.above k hk)
  have hc := hZc.node hn'
  refine ⟨_, code_mem_P hc, code_le_code hZc hc hn' (tail_subset _ _), j, hj, hnj,
    hav k (hZK hk) j hkj, (hgs _ _ hkj).2.mono ?_⟩
  exact (hB.node (.step .base (hKB (hZK hk)) (hZc.above k hk))).le_shrink hc
    (tail_mono fun _ h ↦ hKB (hZK h))

/-- Critical conditions are dense below a condition which forces the set to be infinite. -/
private theorem exists_critical (h𝒯 : 𝒯 ∈ N) (hno : NoPseudointersection N 𝒯) (hτ : τ ∈ N)
    (hinf : ∀ q, (mathiasPoset N).Le q p → ∀ m ∈ ZFSet.omega, ∃ r, (mathiasPoset N).Le r q ∧
      ∃ j ∈ ZFSet.omega, m ∈ j ∧ Into N τ j r)
    (h : Cond N s X) (hp : (mathiasPoset N).Le (code s X) p) :
    ∃ t Y, Cond N t Y ∧ Node s X t ∧ Y ⊆ X ∧ ∃ x ∈ 𝒯, Critical N τ x t Y := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hT : IsTransitiveClass N := trans
  have hsN : s ∈ N := trans (finSeqs_mem_of_mem hω) h.seq
  by_contra! hcrit
  -- By pure decision numbers are put into the set by conditions with the stem `s`.
  have hstar (Y) (hY : Cond N s Y) (hYX : Y ⊆ X) (m) (hm : m ∈ ZFSet.omega) :
      ∃ Z, Cond N s Z ∧ Z ⊆ Y ∧ ∃ j ∈ ZFSet.omega, m ∈ j ∧ Into N τ j (code s Z) := by
    obtain ⟨B, hB, hBY, h'⟩ := pure_decision hY (R := Decides N τ m)
      (definable_decides hτ (trans hω hm))
      (fun t A B _ _ _ _ hBA h Z hZ hi hZB ↦ h Z hZ hi fun _ hk ↦ hBA (hZB hk))
      fun t A ht hA hAY hs ↦ decides_join h𝒯 hno hτ hm hA (fun K hK hKA x hx ↦
        hcrit t K hK (ht.mono hYX) (fun _ h ↦ hYX (hAY (hKA h))) x hx) hs
    rcases h' with h' | h'
    · obtain ⟨Z, hZ, hi, hZB, hj⟩ := h' B ((mem_powersetIn hω).mpr ⟨hB.mem, hB.inf.1⟩) hB.inf
        fun _ h ↦ h
      exact ⟨Z, hB.shrink ((mem_powersetIn hω).mp hZ).1 hi hZB, fun _ h ↦ hBY (hZB h), hj⟩
    · obtain ⟨r, hr, j, hj, hmj, hi⟩ := hinf (code s B)
        ((h.le_shrink hB fun _ h ↦ hYX (hBY h)).trans hp) m hm
      obtain ⟨t, Z, hZ, rfl, ht, hZB⟩ := cond_of_le hB hr
      refine (h' t Z ht hZ hZB fun W hW hWi hWZ ↦ ⟨W, hW, hWi, fun _ h ↦ h, j, hj, hmj, ?_⟩).elim
      exact hi.mono (hZ.le_shrink (hZ.shrink ((mem_powersetIn hω).mp hW).1 hWi hWZ) hWZ)
  -- A fusion gives one infinite set of such numbers.
  have hR : Definable2 N (fun u Z ↦ ∃ j ∈ ZFSet.omega, Above u j ∧ Into N τ j (code s Z)) := by
    have h1 : DefinablePred N (fun ρ ↦ Into N τ (ρ 0) (code s (ρ 2))) :=
      ((definable_into_code hτ 1 0 3).spec hsN).of_iff fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ]
    exact DefinablePred.bex_const hT hω ((delta0_above 1 0).toDefinablePred.and h1)
  obtain ⟨B, hB, hBX, hall⟩ := fusion h hR
    (fun u Z Z' _ hZ hZ' hZX hs ⟨j, hj, hu, hi⟩ ↦ ⟨j, hj, hu, hi.mono
      ((h.shrink hZ.mem hZ.inf hZX).le_shrink
        (h.shrink hZ'.mem hZ'.inf fun _ h ↦ hZX (hs h)) hs)⟩)
    fun u Z _ hZ hZX ↦ by
      obtain ⟨m, hm, hum⟩ := exists_above hZ.seq hZ.incr
      obtain ⟨Z', hZ', hs, j, hj, hmj, hi⟩ :=
        hstar Z (h.shrink hZ.mem hZ.inf hZX) hZX m hm
      exact ⟨Z', hZ.shrink hZ'.mem hZ'.inf hs, hs, j, hj, hum.mono hmj hj, hi⟩
  let J := ZFSet.sep (fun j ↦ ∃ u ∈ nodes s B, Into N τ j (code s (tail u B))) ZFSet.omega
  have hd : Definable1 N (fun j ↦ ∃ u ∈ nodes s B, Into N τ j (code s (tail u B))) := by
    have h1 : DefinablePred N (fun ρ ↦ Into N τ (ρ 2) (code s (ρ 0))) :=
      ((definable_into_code hτ 3 0 1).spec hsN).of_iff fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ]
    have h2 : DefinablePred N (fun ρ ↦ Into N τ (ρ 1) (code s (tail (ρ 0) B))) :=
      (definable_subst (g := fun ρ ↦ tail (ρ 0) B)
        (((definable_eq_tail 1 2 0).spec hB.mem).of_iff fun _ _ ↦ Iff.rfl)
        (fun _ h ↦ tail_mem (h 0) hB.mem) h1).of_iff fun _ _ ↦ Iff.rfl
    exact DefinablePred.bex_const hT (nodes_mem hB) h2
  have hJ : IsInfiniteSubOmega J := by
    refine ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩
    obtain ⟨k, hk, hnk⟩ := hB.inf.2 n hn
    have hu : Node s B (snoc s k) := .step .base hk (hB.above k hk)
    obtain ⟨j, hj, hkj, hi⟩ := hall _ hu
    exact ⟨j, ZFSet.mem_sep.mpr ⟨hj, _, (mem_nodes hB.seq hB.inf.1).mpr hu, hi⟩,
      mem_trans_of_mem_omega hj hnk (above_snoc_iff.mp hkj).2⟩
  obtain ⟨x, hx, hJx⟩ := hno J (sep_mem_of_definable hd hω) hJ
  refine hcrit s B hB .base hBX x hx fun Y hY hYi hYB m hm ↦ ?_
  have hYc := hB.shrink ((mem_powersetIn hω).mp hY).1 hYi hYB
  obtain ⟨j, hjJ, hmj, hjx⟩ : ∃ j ∈ J, m ∈ j ∧ j ∉ x := by
    by_contra! h
    exact hJx ⟨m, hm, h⟩
  obtain ⟨hj, u, hu, hi⟩ := ZFSet.mem_sep.mp hjJ
  have hu := (mem_nodes hB.seq hB.inf.1).mp hu
  have hut := hB.node hu
  have hW := inf_tail hut.seq hut.incr hYi
  have hc := hYc.shrink (tail_mem (trans (finSeqs_mem_of_mem hω) hut.seq) hYc.mem) hW
    (tail_subset _ _)
  exact ⟨_, code_mem_P hc, hYc.le_shrink hc (tail_subset _ _), j, hj, hmj, hjx, hi.mono
    ((hB.shrink hut.mem hut.inf (tail_subset _ _)).le_shrink hc (tail_mono hYB))⟩

end Critical

/-- **A Mathias real adds no pseudointersection.** If every countable subfamily of `𝒯` has a
pseudointersection in `𝒯`, and `𝒯` has no infinite pseudointersection in the ground model, then
`𝒯` has none in the Mathias extension. -/
theorem noPseudointersection {M : CTM.{u}} {G : Set ZFSet.{u}}
    (hG : IsGeneric (mathiasPoset M.carrier) G) {𝒯 : ZFSet.{u}}
    (hd : CountablyDirected M.carrier 𝒯) (hno : NoPseudointersection M.carrier 𝒯) :
    NoPseudointersection (M.extend _ hG).carrier 𝒯 := by
  let P := mathiasPoset M.carrier
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hT : IsTransitiveClass M.carrier := trans
  have h𝒯 := hd.mem
  rintro _ ⟨τ, hτ, hn, rfl⟩ hinf
  -- Values of the name are given by conditions.
  have hval {K} (hK : IsGeneric P K) {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) :
      j ∈ val K τ ↔ ∃ q ∈ K, Into M.carrier τ j q := by
    have h := truth_mem hK (check_mem P.one_mem (hT hω hj)) hτ (isName_check P.one_mem_P j) hn
    rwa [val_check hK.one_mem] at h
  obtain ⟨p, hpG, hp⟩ := RowHitting.exists_forces hG
    (R := fun _ ρ ↦ (∀ n ∈ ρ 1, n ∈ ρ 0) ∧ ∀ n ∈ ρ 0, ∃ k ∈ ρ 1, n ∈ k)
    ((PureDelta0.ball 1 (PureDelta0.mem 0 1)).and
      (PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.mem 1 0)))).toPureFormula
    (ρ := fun | 0 => check P.one ZFSet.omega | _ => τ)
    (fun | 0 => check_mem P.one_mem hω | _ + 1 => hτ)
    (fun | 0 => isName_check P.one_mem_P _ | _ + 1 => hn) (by
      simp only [Function.comp_apply]
      rw [val_check (show P.one ∈ G from hG.one_mem)]
      exact hinf)
  simp only [Function.comp_apply] at hp
  have hinto (q) (hq : P.Le q p) (m) (hm : m ∈ ZFSet.omega) : ∃ r, P.Le r q ∧
      ∃ j ∈ ZFSet.omega, m ∈ j ∧ Into M.carrier τ j r := by
    obtain ⟨K, hK, hqK⟩ := exists_generic M P hq.mem_left
    have h := hp K hK (hK.upward hqK hq.mem_right hq)
    rw [val_check hK.one_mem] at h
    obtain ⟨j, hj, hmj⟩ := h.2 m hm
    obtain ⟨r, hrK, hr⟩ := (hval hK (h.1 j hj)).mp hj
    obtain ⟨v, -, hvq, hvr⟩ := hK.directed hqK hrK
    exact ⟨v, hvq, j, h.1 j hj, hmj, hr.mono hvr⟩
  -- Each stem is critical for some member of the family, or is never critical.
  have hC := definable_critical (N := M.carrier) hτ
  obtain ⟨s, B, hB, hBG, hBp, hall⟩ := generic_fusion hG hpG
    (R := fun t X ↦ (∃ x ∈ 𝒯, Critical M.carrier τ x t X) ∨
      ∀ Y ∈ powersetIn M.carrier ZFSet.omega, IsInfiniteSubOmega Y → Y ⊆ X →
        ∀ x ∈ 𝒯, ¬ Critical M.carrier τ x t Y)
    ((DefinablePred.bex_const hT h𝒯 (hC.reindex (fun | 0 => 0 | 1 => 1 | _ => 2))).or
      (DefinablePred.ball_const hT (powersetIn_mem hω)
      ((definable1_infiniteSubOmega.reindex (fun _ ↦ 0)).imp
        ((PureDelta0.subset 0 2).toDefinablePred.imp (DefinablePred.ball_const hT h𝒯
          (hC.reindex (fun | 0 => 0 | 1 => 2 | _ => 1)).not)))))
    (fun t X Y _ _ hYX _ h ↦ h.imp (fun ⟨x, hx, h⟩ ↦ ⟨x, hx, h.mono hYX⟩)
      fun h Z hZ hi hZY ↦ h Z hZ hi fun _ hk ↦ hYX (hZY hk)) fun t X hX _ ↦ by
      by_cases he : ∃ Y ∈ powersetIn M.carrier ZFSet.omega, IsInfiniteSubOmega Y ∧ Y ⊆ X ∧
          ∃ x ∈ 𝒯, Critical M.carrier τ x t Y
      · obtain ⟨Y, hY, hi, hYX, hx⟩ := he
        exact ⟨Y, hX.shrink ((mem_powersetIn hω).mp hY).1 hi hYX, hYX, .inl hx⟩
      · push Not at he
        exact ⟨X, hX, fun _ h ↦ h, .inr he⟩
  -- One member of the family serves for all stems.
  let I := ZFSet.sep (fun t ↦ ∃ x ∈ 𝒯, Critical M.carrier τ x t (tail t B)) (nodes s B)
  have hCt : Definable2 M.carrier (fun t x ↦ Critical M.carrier τ x t (tail t B)) :=
    (definable_subst (g := fun ρ ↦ tail (ρ 0) B)
      (((definable_eq_tail 1 2 0).spec hB.mem).of_iff fun _ _ ↦ Iff.rfl)
      (fun _ h ↦ tail_mem (h 0) hB.mem)
      (hC.reindex (fun | 0 => 2 | 1 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl
  have hId : Definable1 M.carrier (fun t ↦ ∃ x ∈ 𝒯, Critical M.carrier τ x t (tail t B)) :=
    DefinablePred.bex_const hT h𝒯 (hCt.reindex (fun | 0 => 1 | _ => 0))
  have hI : I ∈ M.carrier := sep_mem_of_definable hId (nodes_mem hB)
  obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel hI h𝒯 hCt fun t ht ↦ (ZFSet.mem_sep.mp ht).2
  have hgi := isFunction_of_isFunc hgf
  have hIc : IsCountableIn M.carrier (dom g) := by
    rw [dom_eq_of_isFunc hgf]
    exact isCountableIn_of_subset hI (finSeqs_mem_of_mem omega_mem)
      (fun _ h ↦ ZFSet.sep_subset (ZFSet.sep_subset h)) isCountableIn_finSeqs_omega
  obtain ⟨y, hy, hyC⟩ := hd.directed (ran g) (ran_mem hg) (fun x hx ↦ by
    obtain ⟨t, ht⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hgf.1 ht)).2) (countable_ran_of_isFunction hg hgi hIc)
  refine ⟨y, hy, fun ⟨n, hn', hAy⟩ ↦ ?_⟩
  obtain ⟨p', hpG', hp'⟩ := RowHitting.exists_forces hG
    (R := fun _ ρ ↦ ∀ j ∈ ρ 2, ρ 0 ∈ j → j ∈ ρ 1)
    (PureDelta0.ball 2 ((PureDelta0.mem 1 0).imp (PureDelta0.mem 0 2))).toPureFormula
    (ρ := fun | 0 => check P.one n | 1 => check P.one y | _ => τ)
    (fun | 0 => check_mem P.one_mem (hT hω hn') | 1 => check_mem P.one_mem (hT h𝒯 hy) | _ + 2 => hτ)
    (fun | 0 => isName_check P.one_mem_P _ | 1 => isName_check P.one_mem_P _ | _ + 2 => hn) (by
      simp only [Function.comp_apply]
      rw [val_check (show P.one ∈ G from hG.one_mem), val_check (show P.one ∈ G from hG.one_mem)]
      exact hAy)
  simp only [Function.comp_apply] at hp'
  obtain ⟨q, -, hqB, hqp⟩ := hG.directed hBG hpG'
  obtain ⟨t, X, hX, rfl, ht, hXB⟩ := cond_of_le hB hqB
  obtain ⟨v, Y, hY, hv, hYX, x', hx', hcrit⟩ :=
    exists_critical h𝒯 hno hτ hinto hX (hqB.trans hBp)
  have hvB : Node s B v := ht.trans hv hXB
  have hYB : Y ⊆ tail v B := hY.subset_tail fun _ h ↦ hXB (hYX h)
  have hvI : v ∈ I := by
    refine ZFSet.mem_sep.mpr ⟨(mem_nodes hB.seq hB.inf.1).mpr hvB, (hall v hvB).resolve_right
      fun h ↦ h Y ((mem_powersetIn hω).mpr ⟨hY.mem, hY.inf.1⟩) hY.inf hYB x' hx' hcrit⟩
  have hpair := pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hvI)
  obtain ⟨n', hn1, hyx⟩ := hyC _ (mem_ran.mpr ⟨v, hpair⟩)
  obtain ⟨m, hm, hnm, hnm'⟩ : ∃ m ∈ ZFSet.omega, n ⊆ m ∧ n' ⊆ m := by
    rcases (isOrdinal_omega.mem hn').subset_total (isOrdinal_omega.mem hn1) with h | h
    · exact ⟨n', hn1, h, fun _ h ↦ h⟩
    · exact ⟨n, hn', fun _ h ↦ h, h⟩
  obtain ⟨r, -, hrY, j, hj, hmj, hjx, hr⟩ := (hgs _ _ hpair) Y
    ((mem_powersetIn hω).mpr ⟨hY.mem, hY.inf.1⟩) hY.inf hYB m hm
  have hbig {l : ZFSet.{u}} (hl : l ∈ ZFSet.omega) (hs : l ⊆ m) : l ∈ j := by
    rcases (isOrdinal_omega.mem hl).mem_trichotomous (isOrdinal_omega.mem hm) with h | rfl | h
    · exact mem_trans_of_mem_omega hj h hmj
    · exact hmj
    · exact (ZFSet.mem_irrefl _ (hs h)).elim
  obtain ⟨K, hK, hrK⟩ := exists_generic M P hrY.mem_left
  have h := hp' K hK (hK.upward hrK (hG.subset hpG')
    ((hrY.trans (code_le_code hX hY hv hYX)).trans hqp))
  rw [val_check hK.one_mem, val_check hK.one_mem] at h
  exact hjx (hyx j (h j ((hval hK hj).mpr ⟨r, hrK, hr⟩) (hbig hn' hnm)) (hbig hn1 hnm'))

end Mathias

end TopologyByExample.Forcing
