/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Closure
import TopologyByExample.Forcing.TreePoset.Fusion
import TopologyByExample.Forcing.SymmetricSystems.InfPoset

/-!
# Cluster points on countably many coordinates

At each coordinate thin the remaining set of indices of the sequence to get
convergence at this coordinate. Every finite set of coordinates is then handled
by a single step of the construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel FarRelationRows SymmetricSystems

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I i A B T U W x y z v w b N σ : ZFSet.{u}}

/-- The subsequence with indices in `N` converges to the label `x` at `i`. -/
private def Converges (V : Set ZFSet.{u}) [TransitiveModel V] (σ i N x : ZFSet.{u}) :=
  ∀ A ∈ realsIn V, Inside V (rel i) (fam i) x A →
    ∃ m ∈ ZFSet.omega, ∀ n ∈ N, m ∈ n → Within V i (apply σ n) A

private theorem definable_converges (hσ : σ ∈ V) : Definable3 V (Converges V σ) := by
  have hd : Definable3 V (fun i x A ↦ Inside V (rel i) (fam i) x A) :=
    .bex' (.const realsIn_mem) (.and
      (.mem' (.pair (.var 2) (.var 0)) (defTerm_fst (defTerm_snd (.var 1))))
      (.mem' (.pair (defTerm_co (.var 3)) (.var 0)) (defTerm_fst (.var 1))))
  have he : Definable3 V (fun i n A ↦ Within V i (apply σ n) A) :=
    definable_within.app (.var 0) (.apply (.const hσ) (.var 1)) (.var 2)
  have hr := realsIn_mem (V := V)
  have hω := omega_mem (M := V)
  unfold Converges
  zfdef [hd, he]

namespace System

variable (S : System V I)
include S

private theorem exists_converges (hσ : σ ∈ V) (hσf : ZFSet.IsFunc ZFSet.omega (tuples V I) σ)
    (hi : i ∈ I) (hN : N ∈ infs V) :
    ∃ N' ∈ infs V, N' ⊆ N ∧ ∃ x ∈ realsIn V, Converges V σ i N' x := by
  have hω := omega_mem (M := V)
  have hiV := trans S.mem hi
  obtain ⟨hN, hin⟩ := mem_infs.mp hN
  obtain ⟨g, hg, hgf, hgv⟩ := exists_selector_of_definable hω hN
    (P := fun n m ↦ n ∈ m) (by zfdef) hin.2
  have hval {n} (hn : n ∈ ZFSet.omega) := S.val hi
    (apply_mem_codomain hσf (hin.1 (apply_mem_codomain hgf hn)))
  have hs : Definable2 V fun n m ↦ m ∈ apply (apply σ (apply g n)) i :=
    .mem' (.var 1) (.apply (.apply (.const hσ) (.apply (.const hg) (.var 0))) (.const hiV))
  obtain ⟨b, hb, hbu, x, hx, h⟩ := (S.omits i hi).compact.2 _ (pairSep_mem hs hω hω)
  let N' := ZFSet.sep (fun l ↦ ∃ n ∈ b, ZFSet.pair n l ∈ g) N
  have hbV := (mem_reals.mp hb).1
  have hm {l} : l ∈ N' ↔ ∃ n ∈ b, l = apply g n := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, n, hn, h⟩
      exact ⟨n, hn, (apply_eq_of_mem (isFunction_of_isFunc hgf) h).symm⟩
    · rintro ⟨n, hn, rfl⟩
      exact ⟨apply_mem_codomain hgf (sub_omega hb hn), n, hn,
        pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ sub_omega hb hn)⟩
  have hn : N' ⊆ N := ZFSet.sep_subset
  refine ⟨N', mem_infs.mpr ⟨sep_mem_of_definable (by zfdef) hN,
    fun _ hl ↦ hin.1 (hn hl), fun k hk ↦ ?_⟩, hn, x, hx, fun A hA ha ↦ ?_⟩
  · obtain ⟨n, hn, hkn⟩ := hbu k hk
    have hnω := sub_omega hb hn
    exact ⟨_, hm.mpr ⟨n, hn, rfl⟩,
      (isOrdinal_omega.mem (hin.1 (apply_mem_codomain hgf hnω))).mem_trans
      hkn (hgv n hnω)⟩
  · obtain ⟨C, hc, hxc, hf⟩ := ha
    obtain ⟨B, hB, hAB, hBC⟩ := (S.far hi).between (co_mem hA) hc hf
    obtain ⟨k, hk, h⟩ := h C hc _ (co_mem hB) ((S.far hi).symm (co_mem hB) hc hBC) hxc
    obtain ⟨m, hmω, hbound⟩ := exists_omega_bound_finite
      ((finite_of_mem_omega (ZFSet.omega_succ hk)).image (apply g)) fun y hy ↦ by
        obtain ⟨n, hn, rfl⟩ := hy
        exact hin.1 (apply_mem_codomain hgf
          (isOrdinal_omega.isTransitive _ (ZFSet.omega_succ hk) hn))
    refine ⟨m, hmω, fun l hl hml ↦ ?_⟩
    obtain ⟨n, hn, rfl⟩ := hm.mp hl
    have hnω := sub_omega hb hn
    have hkn : k ∈ n := by
      rcases (isOrdinal_omega.mem hk).mem_trichotomous (isOrdinal_omega.mem hnω) with h | rfl | h
      · exact h
      · exact (ZFSet.mem_asymm hml (hbound _ ⟨_, ZFSet.mem_insert _ _, rfl⟩)).elim
      · exact (ZFSet.mem_asymm hml
          (hbound _ ⟨_, ZFSet.mem_insert_iff.mpr (.inr h), rfl⟩)).elim
    have hu := S.ultra hi (apply_mem_codomain hσf (hin.1 (apply_mem_codomain hgf hnω)))
    exact ⟨B, hB, (hu.ultra hB).resolve_right (h n hn hkn _ (hval hnω)
      fun j hj ↦ by rw [pair_mem_pairSep, and_iff_right hnω, and_iff_right hj]), hAB⟩

/-- A sequence has a cluster point on any countable set of coordinates. -/
theorem cluster (hσ : σ ∈ V) (hσf : ZFSet.IsFunc ZFSet.omega (tuples V I) σ)
    (hv : v ∈ V) (hs : v ⊆ I) (hc : IsCountableIn V v) :
    ∃ x ∈ tuples V I, ∀ U ∈ opens V I v, x ∈ U →
      ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ apply σ n ∈ U := by
  by_cases hn : ∃ i, i ∈ v
  swap
  · have ha := apply_mem_codomain hσf ZFSet.omega_zero
    refine ⟨_, ha, fun U hu hx m hm ↦ ⟨_, ZFSet.omega_succ hm, ZFSet.mem_insert _ _,
      agree_mem hu (fun i hi ↦ (hn ⟨i, hi⟩).elim) hx (apply_mem_codomain hσf
        (ZFSet.omega_succ hm))⟩⟩
  obtain ⟨i, hi⟩ := hn
  have hr := realsIn_mem (V := V)
  have hd := definable_converges hσ
  obtain ⟨f, hf, -, r, a, hf', hR, -, hstep, ha⟩ := TreePoset.exists_run infs_mem
    omega_mem_infs hv hc hi
    (R := fun i N N' ↦ N' ⊆ N ∧ ∃ x ∈ realsIn V, Converges V σ i N' x)
    (by zfdef [hd]) fun _ h _ hN ↦ S.exists_converges hσ hσf (hs h) hN
  have hrf := ran_mem hf
  obtain ⟨x, hx, hxf, hp⟩ := exists_selector_of_definable S.mem hr
    (P := fun i t ↦ i ∈ v → ∃ N ∈ ran f, Converges V σ i N t)
    (by zfdef [hd]) fun j _ ↦ by
      by_cases hj : j ∈ v
      · obtain ⟨n, -, rfl⟩ := ha j hj 0
        obtain ⟨t, ht, h⟩ := (hstep n).2
        exact ⟨t, ht, fun _ ↦ ⟨_, (hf' _).mpr ⟨n + 1, rfl⟩, h⟩⟩
      · exact ⟨_, omega_reals, fun h ↦ (hj h).elim⟩
  have hm {n k : ℕ} (h : n ≤ k) : r k ⊆ r n := by
    induction k, h using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ k _ ih => exact fun _ h ↦ ih ((hstep k).1 h)
  have hi (n) := (mem_infs.mp (hR n)).2
  refine ⟨x, (mem_tuples S.mem).mpr ⟨hx, hxf⟩, fun U hu hx m hmω ↦ ?_⟩
  obtain ⟨b, hb, ho, hx, h⟩ := ((mem_opens S.mem).mp hu).2.2 x hx
  suffices ∃ n : ℕ, ∃ k ∈ ZFSet.omega, ∀ l ∈ r n, k ∈ l → Meets V b (apply σ l) by
    obtain ⟨n, k, hk, h'⟩ := this
    obtain ⟨t, ht, he⟩ := omega_max hmω hk
    obtain ⟨l, hl, htl⟩ := (hi n).2 t ht
    have hlω := (hi n).1 hl
    exact ⟨l, hlω, (he l hlω htl).1, h _ (apply_mem_codomain hσf hlω)
      (h' l hl (he l hlω htl).2)⟩
  clear h
  revert ho hx
  refine fin_induction (prod_mem S.mem hr) hb
    (P := fun b ↦ On v b → Meets V b x →
      ∃ n : ℕ, ∃ k ∈ ZFSet.omega, ∀ l ∈ r n, k ∈ l → Meets V b (apply σ l))
    (fun _ _ ↦ ⟨0, _, ZFSet.omega_zero, fun _ _ _ _ hz ↦ (ZFSet.notMem_empty _ hz).elim⟩) ?_
  intro z hz b _ ih ho hx
  obtain ⟨j, -, A, hA, rfl⟩ := ZFSet.mem_prod.mp hz
  have hj : j ∈ v := by simpa using ho _ (ZFSet.mem_insert _ _)
  have hA' : Within V j x A := by simpa using hx _ (ZFSet.mem_insert _ _)
  obtain ⟨N, hN, hc⟩ := hp j (hs hj) hj
  obtain ⟨n, rfl⟩ := (hf' _).mp hN
  obtain ⟨t, ht, h⟩ := hc A hA hA'
  obtain ⟨n', t', ht', h'⟩ := ih (fun _ hz ↦ ho _ (ZFSet.mem_insert_iff.mpr (.inr hz)))
    (fun _ hz ↦ hx _ (ZFSet.mem_insert_iff.mpr (.inr hz)))
  obtain ⟨k, hk, he⟩ := omega_max ht ht'
  refine ⟨max n n', k, hk, fun l hl hkl z hz ↦ ?_⟩
  obtain ⟨htl, htl'⟩ := he l ((hi _).1 hl) hkl
  rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
  · simpa using h l (hm (le_max_left _ _) hl) htl
  · exact h' l (hm (le_max_right _ _) hl) htl' z hz

end System

end TopologyByExample.Forcing.CompactPoints.Joint
