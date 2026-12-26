/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Width

/-!
# A calculus of tests on finite configurations

A finite configuration is encoded by one set. Its ingredients may themselves be
configurations. Ordered pairing keeps all parameters of a test in the same domain.
We use the tests in a fixed family of subsets of this domain. Closure under projections
will follow from the countable witnesses for sections, and allows arbitrary finite
strings of quantifiers over configurations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

/-- Decode an ordered pair, returning two empty sets on a malformed input. -/
def unpack (x : ZFSet.{u}) : ZFSet.{u} × ZFSet.{u} := by
  classical
  exact if h : ∃ p : ZFSet.{u} × ZFSet.{u}, x = ZFSet.pair p.1 p.2 then h.choose else (∅, ∅)

/-- Both projections read an ordered pair correctly. -/
@[simp] theorem unpack_pair (x y : ZFSet.{u}) : unpack (ZFSet.pair x y) = (x, y) := by
  have h : ∃ p : ZFSet.{u} × ZFSet.{u}, ZFSet.pair x y = ZFSet.pair p.1 p.2 :=
    ⟨(x, y), rfl⟩
  rw [unpack, dite_eq_left h]
  exact Prod.ext (ZFSet.pair_inj.mp h.choose_spec.symm).1 (ZFSet.pair_inj.mp h.choose_spec.symm).2

/-- All inputs are pairs or have the default projections. -/
theorem unpack_cases (x : ZFSet.{u}) :
    x = ZFSet.pair (unpack x).1 (unpack x).2 ∨ unpack x = (∅, ∅) := by
  unfold unpack
  split
  · exact .inl (Exists.choose_spec ‹_›)
  · exact .inr rfl

/-- The domain of configurations is transitive and closed under finite sets. -/
structure Domain (S : ZFSet.{u}) : Prop where
  /-- Constituents of configurations are themselves configurations. -/
  trans : ∀ ⦃t⦄, t ∈ S → t ⊆ S
  /-- Every finite set of configurations is a configuration. -/
  finite : ∀ ⦃t⦄, {x | x ∈ t}.Finite → t ⊆ S → t ∈ S

variable {S B x y t : ZFSet.{u}}

namespace Domain

/-- The empty configuration. -/
theorem empty (h : Domain S) : ∅ ∈ S :=
  h.finite (by simp) (fun _ ha ↦ (ZFSet.notMem_empty _ ha).elim)

/-- All the natural numbers belong to the domain. -/
theorem nat (h : Domain S) : ZFSet.omega ⊆ S := by
  rintro _ hx
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
  clear hx
  induction n with
  | zero => exact h.empty
  | succ n ih =>
    refine h.finite (Set.encard_ne_top_iff.mp ?_) fun i hi ↦ ?_
    · rw [show {x | x ∈ zfNat.{u} (n+1)}.encard = _ from PartitionForcing.size_zfNat _]
      exact ENat.natCast_ne_top _
    · exact (ZFSet.mem_insert_iff.mp hi).elim (fun he ↦ he.symm ▸ ih) (fun ha ↦ h.trans ih ha)

/-- Insert one element into a finite configuration. -/
theorem insert (h : Domain S) (hx : x ∈ S) (ht : t ⊆ S) (hf : {y | y ∈ t}.Finite) :
    insert x t ∈ S := by
  refine h.finite ?_ (fun _ he ↦ (ZFSet.mem_insert_iff.mp he).elim
    (fun he ↦ he.symm ▸ hx) (fun ha ↦ ht ha))
  exact (hf.insert x).subset fun _ hy ↦ ZFSet.mem_insert_iff.mp hy

/-- The domain contains ordered pairs. -/
theorem pair (h : Domain S) (hx : x ∈ S) (hy : y ∈ S) : ZFSet.pair x y ∈ S := by
  have hsingle {a} (ha : a ∈ S) : {a} ∈ S :=
    h.finite (by simp) (fun _ he ↦ (ZFSet.mem_singleton.mp he).symm ▸ ha)
  refine h.insert (hsingle hx) (h.trans (hsingle (h.insert hx (h.trans (hsingle hy))
    (by simp)))) (by simp)

/-- Both components of an ordered pair are configurations. -/
theorem projections (h : Domain S) (ht : t ∈ S) :
    (unpack t).1 ∈ S ∧ (unpack t).2 ∈ S := by
  rcases unpack_cases t with he | he
  · rw [he] at ht
    have hh := h.trans ht (ZFSet.mem_pair.mpr (.inr rfl))
    exact ⟨h.trans hh (ZFSet.mem_pair.mpr (.inl rfl)), h.trans hh (ZFSet.mem_pair.mpr (.inr rfl))⟩
  · rw [he]
    exact ⟨h.empty, h.empty⟩

end Domain

/-- An expression assembled by pairing, projection and substitution of parameters. -/
inductive Expr (S : ZFSet.{u}) : (ZFSet.{u} → ZFSet.{u}) → Prop
  | var : Expr S fun z ↦ z
  | const {x : ZFSet.{u}} : x ∈ S → Expr S fun _ ↦ x
  | pair {f g} : Expr S f → Expr S g → Expr S fun z ↦ ZFSet.pair (f z) (g z)
  | left {f} : Expr S f → Expr S fun z ↦ (unpack (f z)).1
  | right {f} : Expr S f → Expr S fun z ↦ (unpack (f z)).2

/-- Evaluation stays in the domain. -/
theorem Expr.mem {f} (hf : Expr S f) (h : Domain S) (hx : x ∈ S) : f x ∈ S := by
  induction hf with
  | var => exact hx
  | const hc => exact hc
  | pair _ _ hi hj => exact h.pair hi hj
  | left _ hi => exact (h.projections hi).1
  | right _ hi => exact (h.projections hi).2

/-- Expressions are closed under composition. -/
theorem Expr.comp {f g} (hf : Expr S f) (hg : Expr S g) : Expr S fun z ↦ f (g z) := by
  induction hf with
  | var => exact hg
  | const hc => exact .const hc
  | pair _ _ hi hj => exact .pair hi hj
  | left _ hi => exact .left hi
  | right _ hi => exact .right hi

/-- The trace of a predicate on the domain is in the specified family of tests. -/
def Test (S B : ZFSet.{u}) (P : ZFSet.{u} → Prop) : Prop := ZFSet.sep P S ∈ B

/-- Allowed formulas in an environment of finitely many free inputs. -/
def Read (S B : ZFSet.{u}) (P : (ℕ → ZFSet.{u}) → Prop) : Prop :=
  ∀ e : ℕ → ZFSet.{u} → ZFSet.{u}, (∀ i, Expr S (e i)) → Test S B fun x ↦ P (fun i ↦ e i x)

/-- An expression in several variables. -/
def Term (S : ZFSet.{u}) (F : (ℕ → ZFSet.{u}) → ZFSet.{u}) : Prop :=
  ∀ e : ℕ → ZFSet.{u} → ZFSet.{u}, (∀ i, Expr S (e i)) → Expr S fun x ↦ F (fun i ↦ e i x)

/-- First-order operations on tests. -/
structure Algebra (S B : ZFSet.{u}) : Prop extends Domain S where
  /-- Each test belongs to the domain's power set. -/
  sub : ∀ ⦃A⦄, A ∈ B → A ⊆ S
  /-- Negation. -/
  neg : ∀ ⦃P⦄, Test S B P → Test S B fun x ↦ ¬ P x
  /-- Conjunction. -/
  conj : ∀ ⦃P Q⦄, Test S B P → Test S B Q → Test S B fun x ↦ P x ∧ Q x
  /-- Projection on the second factor. -/
  proj : ∀ ⦃P⦄, Test S B P → Test S B fun z ↦ ∃ y ∈ S, P (ZFSet.pair y z)
  /-- Substitution of expressions. -/
  pred : ∀ ⦃A⦄, A ∈ B → ∀ ⦃f⦄, Expr S f → Test S B fun z ↦ f z ∈ A
  /-- Equality of configurations. -/
  eq : ∀ ⦃f g⦄, Expr S f → Expr S g → Test S B fun z ↦ f z = g z
  /-- Checking membership in a configuration. -/
  mem : ∀ ⦃f g⦄, Expr S f → Expr S g → Test S B fun z ↦ f z ∈ g z

end Trace

end TopologyByExample.Forcing.Capture
