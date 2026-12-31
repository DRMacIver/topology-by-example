/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Rates.Steps
import TopologyByExample.Forcing.MeasuredTrees.Tables

/-!
# Arithmetic of the states used in preservation

The active rows are numbered. A cone deciding a test has a witness in the
submodel, so the relation on row, condition, node and value is arithmetic.
This also gives an arithmetic predicate for the available budget.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open Forcing.CreatureQSet
open SplittingTrees (str num str_num primrec_str)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N θ E : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V} (e : Numbering V (N ∩ (measured hV).P))

theorem Numbering.ar_table (g : Numbering V E) :
    Ar (reals V) fun p : ℕ × ℕ × ℕ × ℕ ↦
      ZFSet.pair (e.x p.2.1) (ZFSet.pair (zfNat p.2.2.1) (zfNat p.2.2.2)) ∈ g.x p.1 := by
  have h := arithClosed_reals (V := V)
  have hω := omega_mem (M := V)
  have he := e.mem
  have hE := e.carrier
  have hg := g.mem
  have hG := g.carrier
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  refine ((ar_three (W := V) (R := fun i j x ↦ ∃ D ∈ E, ZFSet.pair i D ∈ g.graph ∧
    ∃ p ∈ N ∩ (measured hV).P, ZFSet.pair j p ∈ e.graph ∧ ∃ m ∈ ZFSet.omega, ∃ a ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair m a) x ∈ φ ∧ ZFSet.pair p (ZFSet.pair m a) ∈ D)
      (by zfdef)).comp h (f := fun p : ℕ × ℕ × ℕ × ℕ ↦
        (p.1, p.2.1, Nat.pair p.2.2.1 p.2.2.2)) (by arith h [Primrec₂.natPair])).of_iff fun p ↦ ?_
  simp only [exists_mem_omega, hp, Nat.pair_eq_pair, and_assoc]
  refine ⟨fun ⟨_, _, h, _, _, h', _, _, hx, hy, ha⟩ ↦ ?_, fun ha ↦
    ⟨_, g.hit _, g.pair _, _, e.hit _, e.pair _, _, _, rfl, rfl, ha⟩⟩
  rwa [g.eq h, e.eq h', hx, hy]

namespace Rows

theorem decides_numbered {s : ℕ → ℕ → Prop} (K : Rows N (measured hV) s)
    (h : ArithModel V θ N) (hp : (measured hV).P ∈ N) (i : ℕ) (t : Str) (k m a : ℕ) :
    K.Decides (e.x i) t k m a ↔ ∃ j, K.K (e.x j) (zfNat k) (zfNat m) (zfNat a) ∧
      BelowAt (e.x i) t (e.x j) := by
  refine ⟨?_, fun ⟨j, h, h'⟩ ↦ ⟨_, e.inP _, h, h'⟩⟩
  have hne := h.nonempty
  have ho := h.omega
  have hi := e.inN i
  have ht := h.nat (num t)
  have hk := h.nat k
  have hm := h.nat m
  have ha := h.nat a
  obtain ⟨B, hB, eB⟩ := bounded_below h
  let X := ZFSet.sep (fun r ↦ ∃ p ∈ (measured hV).P, p = e.x i ∧ ∃ u ∈ ZFSet.omega,
    u = zfNat (num t) ∧ B p r u ∧ ∃ x ∈ ZFSet.omega, x = zfNat k ∧
    ∃ y ∈ ZFSet.omega, y = zfNat m ∧ ∃ z ∈ ZFSet.omega, z = zfNat a ∧ K.K r x y z) (measured hV).P
  have hX : X ∈ N := sep_mem_model h.model hp (by bdef hne [hB _ _ _, K.form _ _ _ _])
  have hxr (r) (hr : r ∈ (measured hV).P) :
      B (e.x i) r (zfNat (num t)) ↔ BelowAt (e.x i) t r := by
    rw [eB _ _ (e.valid i) ((mem_measured hV).mp hr).2, str_num]
  rintro ⟨r, hr, hK, hb⟩
  obtain ⟨u, hun, hu⟩ := h.model.pick hX ⟨r, ZFSet.mem_sep.mpr ⟨hr, _, e.inP i, rfl,
    _, zfNat_mem_omega _, rfl, (hxr _ hr).mpr hb, _, zfNat_mem_omega _, rfl,
    _, zfNat_mem_omega _, rfl, _, zfNat_mem_omega _, rfl, hK⟩⟩
  obtain ⟨hu, _, -, rfl, _, -, rfl, hb, _, -, rfl, _, -, rfl, _, -, rfl, h'⟩ := ZFSet.mem_sep.mp hu
  obtain ⟨j, rfl⟩ := e.surj (ZFSet.mem_inter.mpr ⟨hun, hu⟩)
  exact ⟨j, h', (hxr _ hu).mp hb⟩

variable {S : ℕ → ℕ → ℕ → Prop} (R : ∀ j, Rows N (measured hV) (S j)) {bad : Set ℕ}
  (g : Numbering V E)
  (hR : ∀ j p k m a, (R j).K p k m a ↔ ZFSet.pair p (ZFSet.pair m a) ∈ g.x j)

include hR in
theorem ar_budget (h : ArithModel V θ N) (hp : (measured hV).P ∈ N)
    (hb : Ar (reals V) fun a ↦ a ∈ bad) :
    (Ar (reals V) fun p : (ℕ × Marks) × Str ↦ p.2 ∈ (Loss R bad (e.x p.1.1) p.1.2 Set.univ)ᶜ) ∧
    Ar (reals V) fun p : ℕ × ℕ × Marks ↦ Budget R bad p.1 (e.x p.2.1) p.2.2 := by
  have ha := arithClosed_reals (V := V)
  obtain ⟨U, hU, eU⟩ : ∃ U, Ar (reals V) U ∧ ∀ i t, t ∈ tree (e.x i) ↔ U (i,t) :=
    ⟨_, e.ar_mass.pos ha, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨Z, hZ, eZ⟩ : ∃ Z, Ar (reals V) Z ∧ ∀ i j m a,
      ZFSet.pair (e.x j) (ZFSet.pair (zfNat m) (zfNat a)) ∈ g.x i ↔ Z (i,j,m,a) :=
    ⟨_, e.ar_table g, fun _ _ _ _ ↦ Iff.rfl⟩
  have hc : Ar (reals V) fun p : (ℕ × Marks) × Str ↦
      p.2 ∈ (Loss R bad (e.x p.1.1) p.1.2 Set.univ)ᶜ := by
    simp only [Loss, Fails, Set.mem_compl_iff, Set.mem_ofPred_eq, Set.mem_univ, true_and,
      decides_numbered e _ h hp, hR, BelowAt, eU, eZ]
    arith ha [hb, hU, hZ]
  refine ⟨hc, Ar.and ha ?_ ((ar_retained ha e.ar_mass
    (C := fun x ↦ (Loss R bad (e.x x.1) x.2 Set.univ)ᶜ) hc).of_iff fun p ↦
    (low_iff (e.valid p.2.1)).symm)⟩
  simp only [Ready, Reads, decides_numbered e _ h hp, hR, BelowAt, eU, eZ]
  arith ha [hU, hZ]

end Rows

end TopologyByExample.MeasuredTrees
