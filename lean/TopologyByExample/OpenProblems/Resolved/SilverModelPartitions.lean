/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SilverModelArithmetic
public import TopologyByExample.OpenProblems.Resolved.SilverModelReals
public import TopologyByExample.Forcing.PPoint.Basic
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer028

/-!
# P-points and partitions by initial counts

Following Chodounský and Guzmán, *There are no P-points in Silver extensions*,
choose a cell of each finite partition by the residue of an initial count.
A pseudointersection and the slalom property turn this into an eventual
restriction at each level, with the cutoffs and narrow slalom in the ground model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Forcing.TransitiveModel
open ZFSet (pair)

open Forcing.PartitionTight Forcing.PointKept Forcing.MeasuredModel Forcing.PartitionForcing

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {U R : ZFSet.{u}}

/-- More residues than pairs of possible errors and guesses. -/
def modulus (n : ℕ) := (n+1)*(n+2)*((n+1)*(n+2))+1

/-- The moduli are primitive recursive. -/
theorem prim_modulus : Primrec modulus := by
  have h := arithClosed_reals (V := (Set.univ : Set ZFSet.{0}))
  unfold modulus
  arith h [Primrec.nat_mul]

/-- The graph of the partitions, indexed first by the level, then by the position. -/
def parts (r : Set ℕ) := triples.{u} fun n k a ↦ tally r k % modulus n = a

/-- The sequence of partitions belongs to every transitive model containing the real. -/
theorem parts_mem {r : Set ℕ} (hr : r ∈ reals M) : parts.{u} r ∈ M := by
  have h := arithClosed_reals (V := M)
  have ht : Ar (reals M) (At (tally r)) := graph_tally h (MeasuredQSet.ar_mem hr)
  have ha : Ar (reals M) fun p : ℕ × ℕ × ℕ ↦ ∃ v : ℕ, At (tally r) (p.2.1, v) ∧
      v % modulus p.1 = p.2.2 := by arith h [ht, Primrec.nat_mod, prim_modulus]
  exact triples_mem (ha.of_iff fun p ↦ by simp [At])

private theorem finite_cell (hu : IsPPointIn M U) (hR : R ∈ M) {n : ZFSet.{u}}
    (hn : n ∈ ZFSet.omega) (d : ℕ)
    (hd : ∀ k ∈ ZFSet.omega, ∃ a < d, pair (pair n k) (zfNat a) ∈ R) :
    ∃ a ∈ ZFSet.omega, ∃ A ∈ U, ∀ k ∈ A, pair (pair n k) a ∈ R := by
  have hn' := trans (omega_mem (M := M)) hn
  by_contra h
  have aux (m : ℕ) : ∃ B ∈ U, ∀ a < m, ∀ k ∈ B, pair (pair n k) (zfNat a) ∉ R := by
    induction m with
    | zero => exact ⟨_, hu.omega_mem, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
    | succ m ih =>
      obtain ⟨B, hb, he⟩ := ih
      have hm := trans (omega_mem (M := M)) (zfNat_mem_omega m)
      have ha := sep_mem_of_definable (P := fun k ↦ pair (pair n k) (zfNat m) ∈ R)
        (M := M) (by zfdef) omega_mem
      rcases hu.dichotomy ha ZFSet.sep_subset with hc | hc
      · exact (h ⟨_, zfNat_mem_omega m, _, hc, fun _ h ↦ (ZFSet.mem_sep.mp h).2⟩).elim
      refine ⟨_, hu.inter hb hc, fun a hlt k hk ↦ ?_⟩
      obtain ⟨hkB, hkC⟩ := ZFSet.mem_inter.mp hk
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hlt) with hlt | rfl
      · exact he a hlt k hkB
      exact fun h ↦ (ZFSet.mem_sdiff.mp hkC).2 (ZFSet.mem_sep.mpr ⟨hu.subset hb hkB, h⟩)
  obtain ⟨B, hb, he⟩ := aux d
  obtain ⟨k, hk⟩ := hu.nonempty hb
  obtain ⟨a, ha, hr⟩ := hd k (hu.subset hb hk)
  exact he _ ha _ hk hr

/-- Simultaneous choices of residues and thresholds inside the P-point model. -/
theorem choose_cells (hu : IsPPointIn M U) {r : Set ℕ} (hr : r ∈ reals M) :
    ∃ Z ∈ U, ∃ y ∈ omegaFunsIn M, ∃ f ∈ omegaFunsIn M, ∀ n k : ℕ,
      zfNat k ∈ Z → apply f (zfNat n) ∈ zfNat k →
      apply y (zfNat n) = zfNat (tally r k % modulus n) := by
  have hR := parts_mem hr
  have hw := omega_mem (M := M)
  have huM := hu.mem
  obtain ⟨y, hy, hyf, hyc⟩ := exists_selector_of_definable hw hw
    (P := fun n a ↦ ∃ A ∈ U, ∀ k ∈ A, pair (pair n k) a ∈ parts r) (by zfdef) fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      refine finite_cell hu hR hn (modulus n) fun k hk ↦ ?_
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨_, Nat.mod_lt _ (Nat.succ_pos _), triple_mem.mpr rfl⟩
  obtain ⟨c, hc, hcf, hcc⟩ := exists_selector_of_definable hw huM
    (P := fun n A ↦ ∀ a ∈ ZFSet.omega, pair n a ∈ y → ∀ k ∈ A, pair (pair n k) a ∈ parts r)
    (by zfdef) fun n hn ↦ by
      obtain ⟨A, ha, hh⟩ := hyc n hn
      exact ⟨_, ha, fun a _ h ↦ apply_eq_of_mem (isFunction_of_isFunc hyf) h ▸ hh⟩
  have hsub : ran c ⊆ U := by
    intro A ha
    obtain ⟨x, hx⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hcf.1 hx)).2
  obtain ⟨Z, hz, he⟩ := hu.pseudo (ran_mem hc) hsub (hasInjectionIn_ran_of_func hw hc hcf)
  have hzM := hu.mem_model hz
  obtain ⟨f, hf, hff, hfc⟩ := exists_selector_of_definable hw hw
    (P := fun n b ↦ ∀ A ∈ U, pair n A ∈ c → ∀ k ∈ Z, b ∈ k → k ∈ A)
    (by zfdef) fun n hn ↦ by
      obtain ⟨b, hb, hh⟩ := he _ (mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hcf)
        ((dom_eq_of_isFunc hcf).symm ▸ hn)⟩)
      exact ⟨_, hb, fun A _ h ↦ apply_eq_of_mem (isFunction_of_isFunc hcf) h ▸ hh⟩
  refine ⟨_, hz, _, mem_omegaFunsIn.mpr ⟨hy, hyf⟩, _, mem_omegaFunsIn.mpr ⟨hf, hff⟩,
    fun n k hk hlt ↦ ?_⟩
  have hn := zfNat_mem_omega.{u} n
  have h := hcc _ hn _ (apply_mem_codomain hyf hn)
    (pair_apply_mem (isFunction_of_isFunc hyf) ((dom_eq_of_isFunc hyf).symm ▸ hn)) _
    (hfc _ hn _ (apply_mem_codomain hcf hn)
      (pair_apply_mem (isFunction_of_isFunc hcf) ((dom_eq_of_isFunc hcf).symm ▸ hn)) _ hk hlt)
  obtain ⟨a, ha⟩ := mem_omega_iff.mp (apply_mem_codomain hyf hn)
  rw [ha] at h ⊢
  exact congrArg zfNat (triple_mem.mp h).symm

/-- A ground slalom of width n+1 catches the residues on a member of the P-point
above thresholds given by a single ground function. -/
theorem localize (hs : Slalom V M) (hu : IsPPointIn M U) {r : Set ℕ} (hr : r ∈ reals M) :
    ∃ S, Slim V ZFSet.omega (fun n ↦ n+1) S ∧ ∃ g ∈ omegaFunsIn V, ∃ Z ∈ U,
      ∀ n k : ℕ, zfNat k ∈ Z → apply g (zfNat n) ∈ zfNat k →
        pair (zfNat n) (zfNat (tally r k % modulus n)) ∈ S := by
  obtain ⟨Z, hz, y, hy, f, hf, he⟩ := choose_cells hu hr
  obtain ⟨g, hg, hgf⟩ := hs.dominated hf
  obtain ⟨hyM, hyf⟩ := mem_omegaFunsIn.mp hy
  obtain ⟨γ, hγ⟩ : ∃ γ, Width V (fun n ↦ n + 1) γ :=
    exists_width (V := V) (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
      ⟨fun h ↦ Forcing.zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩
  obtain ⟨S, hS, hys⟩ := hs _ γ hγ (fun k ↦ ⟨k, fun n hn ↦ by omega⟩) (fun n ↦ by omega)
    _ omega_mem _ hyM hyf
  refine ⟨S, hS, g, hg, Z, hz, fun n k hk hlt ↦ ?_⟩
  have h := (isOrdinal_omega.mem (zfNat_mem_omega k)).isTransitive _ hlt
    (hgf _ (zfNat_mem_omega n))
  rw [← he n k hk h]
  exact hys (pair_apply_mem (isFunction_of_isFunc hyf)
    ((dom_eq_of_isFunc hyf).symm ▸ zfNat_mem_omega n))

end TopologyByExample.OpenProblems.Resolved.Silver
