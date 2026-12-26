/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.JointTables
public import TopologyByExample.Forcing.Capture.Signs.Small.JointField
public import TopologyByExample.Forcing.Capture.Signs.Small.VariableList

/-!
# Arrays of selected variables on a joint field

On a countable basis select the variables supporting all the large
coefficients at each scale, including the basis itself. The result is
one array on the configuration alphabet with the requested index
bundled into the parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Capture.Trace Language Walsh

variable {m : Language.{u}} {S B v b u : ZFSet.{u}}

/-- Read an arithmetic function on the first component of a parameter. -/
theorem Language.Fn.first {α β : Type*} [Codec m α] [Codec m β]
    {g : ZFSet.{u} → α → β} (h : m.Fn fun t _ ↦ g t) :
    m.Fn fun w _ ↦ g (unpack w).1 :=
  Arith.first (m := m) (Q := fun t (p : α × β) ↦ g t p.1 = p.2) h

namespace Germ

/-- The graph of a ternary test giving a unique output on every pair of arguments. -/
theorem joint_array {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (a : Algebra S B) (hr : Ternary S B R)
    (hu : ∀ x ∈ S, ∀ z ∈ S, ∃! y, y ∈ S ∧ R x z y) :
    ∃ f ∈ arraysOn S B S, ∀ x ∈ S, ∀ z ∈ S, R x z (atLetter f x z) := by
  let T (w : ZFSet.{u}) := ∃ x ∈ S, ∃ z ∈ S, ∃ y ∈ S,
    w = ZFSet.pair (ZFSet.pair x z) y ∧ R x z y
  have ht : Unary S B T := by unfold T; trace_def a [hr]
  let f := ZFSet.sep T S
  have he x (hx : x ∈ S) z (hz : z ∈ S) y :
      row f (ZFSet.pair x z) y ↔ y ∈ S ∧ R x z y := by
    constructor
    · intro h
      obtain ⟨x', -, z', -, y', hy, h', hv⟩ := (ZFSet.mem_sep.mp h).2
      obtain ⟨hp, rfl⟩ := ZFSet.pair_inj.mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨hy, hv⟩
    exact fun ⟨hy, hv⟩ ↦ ZFSet.mem_sep.mpr
      ⟨a.pair (a.pair hx hz) hy, x, hx, z, hz, y, hy, rfl, hv⟩
  have hf : f ∈ arraysOn S B S := by
    refine ZFSet.mem_sep.mpr ⟨ht.test, ?_, ?_⟩
    · intro w hw
      obtain ⟨x, hx, z, hz, y, hy, rfl, -⟩ := (ZFSet.mem_sep.mp hw).2
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hz⟩, hy⟩
    intro p hp
    obtain ⟨x, hx, z, hz, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨y, hy, hh⟩ := hu x hx z hz
    exact ⟨_, (he x hx z hz _).mpr hy, fun _ hv ↦ hh _ ((he x hx z hz _).mp hv)⟩
  exact ⟨f, hf, fun _ hx _ hz ↦
    ((he _ hx _ hz _).mp ((row_atLetter hf hx hz).mpr rfl)).2⟩

/-- Write a numerical choice from the basis as a joint array. -/
theorem joint_positions {G : ZFSet.{u} → ZFSet.{u} → ℕ → ℕ}
    (hv : Array m.space m.tests v) (h : m.Fn fun w _ ↦ G (unpack w).1 (unpack w).2) :
    ∃ f ∈ arraysOn m.space m.tests m.space, ∀ t ∈ m.space, ∀ z ∈ m.space, ∀ j,
      atLetter f (joinArg t j) z = seq v t (G t z j) := by
  obtain ⟨R, hr, he⟩ := Arith.eval h m.blank
  have a := m.alg
  have hω := m.naturals
  let P x z y := ∃ i ∈ ZFSet.omega,
    R (ZFSet.pair (unpack x).1 z) (ZFSet.pair (unpack x).2 i) ∧
    row v (ZFSet.pair (unpack x).1 i) y
  let Q x z y := ((unpack x).2 ∈ ZFSet.omega ∧ P x z y) ∨
    ((unpack x).2 ∉ ZFSet.omega ∧ y = ∅)
  have hq : Ternary m.space m.tests Q := by
    unfold Q P
    trace_def a [hr, binary_row a hv.mem]
  have hh x (hx : x ∈ m.space) z (hz : z ∈ m.space) (j : ℕ) (hj : (unpack x).2 = zfNat j) y :
      Q x z y ↔ seq v (unpack x).1 (G (unpack x).1 z j) = y := by
    have ht := (a.projections hx).1
    have hh (i : ℕ) := he _ (a.pair ht hz) (j,i)
    simp only [unpack_pair, write_pair, write_nat] at hh
    simp only [Q, P, hj, zfNat_mem_omega, true_and, not_true_eq_false, false_and, or_false]
    constructor
    · rintro ⟨i, hi, hR, hv'⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      rw [(hh i).mp hR]
      exact (hv.at_iff ht hi).mp hv'
    exact fun h ↦ ⟨_, zfNat_mem_omega _, (hh _).mpr rfl, (hv.at_iff ht (zfNat_mem_omega _)).mpr h⟩
  have hu x (hx : x ∈ m.space) z (hz : z ∈ m.space) : ∃! y, y ∈ m.space ∧ Q x z y := by
    by_cases hn : (unpack x).2 ∈ ZFSet.omega
    · obtain ⟨j, hj⟩ := mem_omega_iff.mp hn
      have he := hh x hx z hz j hj
      exact ⟨_, ⟨hv.seq_mem (a.projections hx).1 _, (he _).mpr rfl⟩,
        fun _ h ↦ ((he _).mp h.2).symm⟩
    exact ⟨∅, ⟨a.empty, .inr ⟨hn, rfl⟩⟩, fun _ h ↦ (h.2.resolve_left fun e ↦ hn e.1).2⟩
  obtain ⟨f, hf, hall⟩ := joint_array a hq hu
  refine ⟨f, hf, fun t ht z hz j ↦ ?_⟩
  have hv := arg_mem a ht j
  have hh' := (hh _ hv z hz j (by rw [joinArg, unpack_pair]) _).mp (hall _ hv z hz)
  simpa only [joinArg, unpack_pair] using hh'.symm

variable {F : ZFSet.{u} → ZFSet.{u} → ℕ → Series ℕ}

/-- Selected positions include every constant and every heavy variable. -/
def chosen (F : ZFSet.{u} → ZFSet.{u} → ℕ → Series ℕ) (t z : ZFSet.{u}) :=
  selectVar id (F t z)

/-- Take the selected position at the first occurrence of each output label. -/
def substitute (F : ZFSet.{u} → ZFSet.{u} → ℕ → Series ℕ) (b u t z : ZFSet.{u}) (i : ℕ) :=
  chosen F t z (source b u t i)

theorem chosen_code [Numerical m]
    (h : m.Expansion fun w _ ↦ F (unpack w).1 (unpack w).2) :
    m.Fn fun w _ ↦ chosen F (unpack w).1 (unpack w).2 := by
  have hv : m.Fn fun w _ (p : ℕ × ℕ) ↦ chosen F (unpack w).1 (unpack w).2 p.2 :=
    Expansion.selectVar (F := fun w _ (_ : ℕ) ↦ F (unpack w).1 (unpack w).2)
      (u := fun _ _ _ ↦ id) (h.comp Simple.id.snd.fn) Simple.id.snd.fn
  exact hv.pull ((Simple.const 0).pair Simple.id)

/-- The field with its new substitution is arithmetic on pairs. -/
theorem joint_field [Numerical m] (h : m.Expansion fun w _ ↦ F (unpack w).1 (unpack w).2)
    (hu : Enumerates m.space m.tests b u) : m.JointField F (substitute F b u) :=
  ⟨h, (chosen_code (F := F) h).comp (Enumerates.source_code (m := m) hu).first⟩

end Germ

end TopologyByExample.Forcing.CaptureSmall
