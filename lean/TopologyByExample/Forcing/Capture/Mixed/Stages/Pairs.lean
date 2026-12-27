/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Threads.Tags
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Pool
public import TopologyByExample.Forcing.Capture.Iteration.Cuts.Values
public import TopologyByExample.Forcing.Boolean.Uniform
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Terms
public import TopologyByExample.Forcing.Capture.Mixed.Canonical.Pool
public import TopologyByExample.Forcing.Capture.Mixed.Stages.Record

/-!
# A uniform description of the actual pairs and their comparison

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStages

open TransitiveModel TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}

/-- Specify an internal set by its members. -/
def Lists (V : Set ZFSet.{u}) (X : ZFSet.{u}) (S : ZFSet.{u} → Prop) : Prop :=
  ∀ z ∈ V, z ∈ X ↔ S z

/-- Extensionality with a membership test. -/
theorem lists_iff {S : ZFSet.{u} → Prop} (hx : X ∈ V) (hy : Y ∈ V)
    (h : ∀ z ∈ V, z ∈ Y ↔ S z) : Lists V X S ↔ X = Y := by
  rw [internal_ext hx hy]
  exact forall_congr' fun _ ↦ forall_congr' fun hz ↦ iff_congr Iff.rfl (h _ hz).symm

/-- Forcing membership with arbitrary variable indices. -/
theorem uMem (A L p a b : ℕ) : Uniform.{u} fun V _ ρ ↦
    UniformForcesMem V (ρ A) (ρ L) (ρ p) (ρ a) (ρ b) :=
  Uniform.forcesMem.reindex (fun | 0 => A | 1 => L | 2 => p | 3 => a | _ => b)

/-- The name of an ordered pair is a term in the ambient model. -/
theorem opTerm {f g t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : Term t) (hf : Term f) (hg : Term g) :
    Term fun V _ ρ ↦ opairName (t V ρ) (f V ρ) (g V ρ) := by
  unfold opairName upairName
  change Term fun V _ ρ ↦ insert _ (insert _ ∅)
  uform [ht, hf, hg]
  · exact Term.insert (hf.pair ht) Term.empty
  · exact Term.insert (hg.pair ht) Term.empty

/-- Membership of the pool using only the names and the old carrier. -/
def Stock (V : Set ZFSet.{u}) [TransitiveModel V] (A a t B : ZFSet.{u}) :=
  Lists V B fun z ↦ z = t ∨ z ∈ powersetIn V (ZFSet.prod (CaptureCanonical.base a) A)

/-- Uniform description of the pool. -/
theorem stock (A a t B : ℕ) :
    Uniform.{u} fun V _ ρ ↦ Stock V (ρ A) (ρ a) (ρ t) (ρ B) := by
  unfold Stock Lists
  exact all ((Uniform.bounded (PureDelta0.mem 0 (B + 1))).iff
    ((Uniform.bounded (PureDelta0.eq 0 (t + 1))).or
      (pool_test.reindex (fun | 0 => 0 | 1 => a + 1 | _ => A + 1))))

/-- The prescribed set really is the reservoir. -/
theorem stock_iff (hA : A ∈ V) (ha : a ∈ V) (ht : t ∈ V) (hb : B ∈ V) :
    Stock V A a t B ↔ B = reservoir V A a t :=
  lists_iff hb (reservoir_mem hA ha ht) fun _ _ ↦ ZFSet.mem_insert_iff

/-- The formula for the carrier of the two-step order. -/
def Pairs (V : Set ZFSet.{u}) (A L B a X : ZFSet.{u}) :=
  Lists V X fun z ↦ ∃ p ∈ A, ∃ x ∈ B, z = ZFSet.pair p x ∧ UniformForcesMem V A L p x a

/-- The formula for the relation of the two-step order. -/
def Compares (V : Set ZFSet.{u}) (A L o B l X Y : ZFSet.{u}) :=
  Lists V Y fun z ↦ ∃ p ∈ A, ∃ x ∈ B, ∃ q ∈ A, ∃ y ∈ B,
    z = ZFSet.pair (ZFSet.pair p x) (ZFSet.pair q y) ∧
    ZFSet.pair p x ∈ X ∧ ZFSet.pair q y ∈ X ∧ ZFSet.pair p q ∈ L ∧
    ∃ u ∈ V, u = opairName o x y ∧ UniformForcesMem V A L p u l

/-- The pair test is uniform. -/
theorem pairs (A L B a X : ℕ) :
    Uniform.{u} fun V _ ρ ↦ Pairs V (ρ A) (ρ L) (ρ B) (ρ a) (ρ X) := by
  unfold Pairs Lists
  uform [uMem]

/-- The comparison test is uniform. -/
theorem compares (A L o B l X Y : ℕ) :
    Uniform.{u} fun V _ ρ ↦ Compares V (ρ A) (ρ L) (ρ o) (ρ B) (ρ l) (ρ X) (ρ Y) := by
  unfold Compares Lists
  uform [opTerm, uMem]

variable {P : ForcingPoset M.carrier} (R : ForcedPosetData M P)

/-- The carrier formula describes exactly the usual two-step conditions. -/
theorem pairs_iff (hx : X ∈ M.carrier) :
    Pairs M.carrier P.P P.le R.B R.qP X ↔ X = twoStepP M P R := by
  refine lists_iff hx (twoStepP_mem _ _ _) fun z _ ↦ ?_
  rw [twoStepP, ZFSet.mem_sep]
  refine (and_iff_right_of_imp ?_).trans (exists_congr fun p ↦ and_congr_right fun hp ↦
    exists_congr fun x ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦
      (uniformForcesMem_iff_forcesMem P (trans P.P_mem hp) (trans R.B_mem hv) R.Q_P_mem).symm)
  rintro ⟨_, hp, _, hv, rfl, -⟩
  exact ZFSet.pair_mem_prod.mpr ⟨hp, hv⟩

/-- The comparison formula describes exactly the usual two-step relation. -/
theorem compares_iff (hy : Y ∈ M.carrier) :
    Compares M.carrier P.P P.le P.one R.B R.qLe (twoStepP M P R) Y ↔ Y = twoStepLe M P R := by
  refine lists_iff hy (twoStepLe_mem _ _ _) fun z _ ↦ ?_
  rw [twoStepLe, ZFSet.mem_sep]
  refine (and_iff_right_of_imp ?_).trans (exists_congr fun p ↦ and_congr_right fun hp ↦
    exists_congr fun x ↦ and_congr_right fun hx ↦ exists_congr fun q ↦ and_congr_right fun _ ↦
      exists_congr fun y ↦ and_congr_right fun hy ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_)
  · rintro ⟨_, -, _, -, _, -, _, -, rfl, ht, hv, -⟩
    exact ZFSet.pair_mem_prod.mpr ⟨ht, hv⟩
  have hm := opairName_mem P.one_mem (trans R.B_mem hx) (trans R.B_mem hy)
  rw [← uniformForcesMem_iff_forcesMem P (trans P.P_mem hp) hm R.Q_le_mem]
  exact ⟨fun h ↦ ⟨_, hm, rfl, h⟩, fun ⟨_, _, he, h⟩ ↦ he ▸ h⟩

end TopologyByExample.Forcing.CaptureStages
