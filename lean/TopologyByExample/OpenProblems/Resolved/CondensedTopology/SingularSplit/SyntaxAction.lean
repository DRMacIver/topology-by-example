/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyAction
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SyntaxPair
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Lifting memory permutations to all codes

Each countable set of atoms sees internal pieces of both memory permutations.
Their recursive action on sets is thus internal on each countable domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V}


namespace Concrete

variable {x y t a i ν n b : ZFSet.{u}}

/-- Graph of the action on the two sorts of atoms. -/
def Acts (D : Memory V) (f g : ZFSet.{u} → ZFSet.{u}) (x y : ZFSet.{u}) : Prop :=
  (∃ a ∈ D.L, x = label (aleph1In V) a ∧ y = label (aleph1In V) (g a)) ∨
  ∃ i ∈ D.I, ∃ ν ∈ aleph1In V, ∃ n ∈ ZFSet.omega, ∃ b ∈ zfNat 2,
    x = digitAt (aleph1In V) i ν n b ∧ y = digitAt (aleph1In V) (f i) ν n b

variable {f g : ZFSet.{u} → ZFSet.{u}}

theorem Acts.unique (hy : Acts D f g x y) (ht : Acts D f g x t) : y = t := by
  have ho := isOrdinal_aleph1In (M := V)
  rcases hy with ⟨a, _, rfl, rfl⟩ | ⟨i, _, ν, _, n, _, b, _, rfl, rfl⟩ <;>
    rcases ht with ⟨c, _, eq, rfl⟩ | ⟨j, _, μ, _, m, _, d, _, eq, rfl⟩
  · rw [label_injective ho eq]
  · exact (label_ne_digit ho eq).elim
  · exact (label_ne_digit ho eq.symm).elim
  · obtain ⟨rfl, rfl, rfl, rfl⟩ := digitAt_injective ho eq
    rfl

theorem exists_act (e : Memory.Aut D) (hx : x ∈ atoms D) : ∃ y, Acts D e.i e.b x y := by
  rcases atom_cases hx with ⟨a, ha, rfl⟩ | ⟨i, hi, ν, hv, n, hn, b, hb, rfl⟩
  · exact ⟨_, .inl ⟨_, ha, rfl, rfl⟩⟩
  · exact ⟨_, .inr ⟨_, hi, _, hv, _, hn, _, hb, rfl, rfl⟩⟩

open Classical in
/-- Rename an atom according to its sort. -/
def rename (e : Memory.Aut D) (x : ZFSet.{u}) :=
  if hx : x ∈ atoms D then (exists_act e hx).choose else x

theorem spec (e : Memory.Aut D) (hx : x ∈ atoms D) : Acts D e.i e.b x (rename e x) := by
  rw [rename, dite_eq_left hx]
  exact (exists_act e hx).choose_spec

theorem rename_label (e : Memory.Aut D) (ha : a ∈ D.L) :
    rename e (label (aleph1In V) a) = label (aleph1In V) (e.b a) :=
  (spec e ((mem_label isOrdinal_aleph1In).2 ha)).unique (.inl ⟨_, ha, rfl, rfl⟩)

theorem rename_bit (e : Memory.Aut D) (hi : i ∈ D.I) (hv : ν ∈ aleph1In V)
    (hn : n ∈ ZFSet.omega) (hb : b ∈ zfNat 2) :
    rename e (digitAt (aleph1In V) i ν n b) = digitAt (aleph1In V) (e.i i) ν n b :=
  (spec e ((digitAt_mem isOrdinal_aleph1In).2 ⟨hi, hv, hn, hb⟩)).unique
    (.inr ⟨_, hi, _, hv, _, hn, _, hb, rfl, rfl⟩)
end Concrete


namespace Concrete

variable {x : ZFSet.{u}}

theorem rename_mem (e : Memory.Aut D) (hx : x ∈ atoms D) : rename e x ∈ atoms D := by
  rcases atom_cases hx with ⟨a, ha, rfl⟩ | ⟨i, hi, ν, hv, n, hn, b, hb, rfl⟩
  · rw [rename_label e ha]
    exact (mem_label isOrdinal_aleph1In).2 ((e.b_mem _).2 ha)
  · rw [rename_bit e hi hv hn hb]
    exact (digitAt_mem isOrdinal_aleph1In).2 ⟨(e.i_mem _).2 hi, hv, hn, hb⟩

theorem rename_inv (e : Memory.Aut D) (hx : x ∈ atoms D) : rename e.symm (rename e x) = x := by
  rcases atom_cases hx with ⟨a, ha, rfl⟩ | ⟨i, hi, ν, hv, n, hn, b, hb, rfl⟩
  · rw [rename_label e ha, rename_label e.symm ((e.b_mem _).2 ha)]
    exact congrArg _ (e.b.symm_apply_apply _)
  · rw [rename_bit e hi hv hn hb, rename_bit e.symm ((e.i_mem _).2 hi) hv hn hb]
    exact congrArg (fun j ↦ digitAt _ j ν n b) (e.i.symm_apply_apply _)

theorem isLocal (e : Memory.Aut D) : Syntax.Local V (atoms D) (rename e) := by
  intro s hs hsub hc
  have ho := isOrdinal_aleph1In (M := V)
  have hd := aleph1In_mem (M := V)
  have ha := atoms_mem D
  have h1 := D.memI
  have h2 := D.memL
  have h3 := zfNat_mem (M := V) 2
  have hw := Syntax.of_countable ha hs hc fun _ hx ↦ Syntax.atom_mem ha (hsub hx)
  obtain ⟨u, hu, _, iu⟩ := e.i_graph (codeIdx_mem hd ha hs)
    (fun _ h ↦ (mem_codeIdx.mp h).1) (codeIdx_countable ho hd ha hw)
  obtain ⟨v, hv, _, bv⟩ := e.b_graph (codeLab_mem hd ha hs)
    (fun _ h ↦ (mem_codeLab.mp h).1) (codeLab_countable ho hd ha hw)
  have hs' : s ⊆ Syntax.support (atoms D) s := by
    intro x hx
    rw [Syntax.mem_support (fun h ↦ atoms_large D _ h hc)]
    exact ⟨x, hx, by rw [Syntax.support_atom (hsub hx)]; simp⟩
  let r := ZFSet.sep (fun p ↦ ∃ x ∈ s, ∃ y ∈ atoms D, p = ZFSet.pair x y ∧
    Acts D (apply u) (apply v) x y) (ZFSet.prod s (atoms D))
  have hr : r ∈ V := by
    refine sep_mem_of_definable ?_ (prod_mem hs ha)
    unfold Acts digitAt digit label mark
    zfdef
  have iff (x y : ZFSet.{u}) (hx : x ∈ s) : ZFSet.pair x y ∈ r ↔ y = rename e x := by
    have he : Acts D (apply u) (apply v) x (rename e x) := by
      rcases atom_cases (hsub hx) with ⟨a, h, rfl⟩ | ⟨i, hi, ν, ht, n, hn, b, hb, rfl⟩
      · exact .inl ⟨a, h, rfl, by rw [bv _ (mem_codeLab.mpr ⟨h, hs' hx⟩), rename_label e h]⟩
      · refine .inr ⟨_, hi, _, ht, _, hn, _, hb, rfl, ?_⟩
        rw [iu _ (mem_codeIdx.mpr ⟨hi, _, ht, _, hn, _, hb, hs' hx⟩), rename_bit e hi ht hn hb]
    constructor
    · intro hp
      obtain ⟨a, _, b, _, eq, h⟩ := (ZFSet.mem_sep.mp hp).2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
      exact h.unique he
    · rintro rfl
      have ht := rename_mem e (hsub hx)
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, ht⟩, _, hx, _, ht, rfl, he⟩
  have hf : ZFSet.IsFunc s (atoms D) r :=
    ⟨fun _ h ↦ (ZFSet.mem_sep.mp h).1, fun x hx ↦
      ⟨_, (iff _ _ hx).2 rfl, fun y hy ↦ (iff _ y hx).1 hy⟩⟩
  exact ⟨r, hr, fun x hx ↦ apply_eq_of_mem (isFunction_of_isFunc hf) ((iff _ _ hx).2 rfl)⟩

end Concrete


namespace Concrete

open Classical in
/-- Extend by the identity outside the set of codes. -/
def push (e : Memory.Aut D) (x : ZFSet.{u}) :=
  if x ∈ Syntax.W V (atoms D) then Syntax.move (atoms D) (rename e) x else x

theorem push_eq (e : Memory.Aut D) {x : ZFSet.{u}} (hx : x ∈ Syntax.W V (atoms D)) :
    push e x = Syntax.move (atoms D) (rename e) x := by rw [push, ite_eq_left hx]

theorem push_mem (e : Memory.Aut D) (x : ZFSet.{u}) :
    push e x ∈ Syntax.W V (atoms D) ↔ x ∈ Syntax.W V (atoms D) := by
  unfold push
  split
  · next h => exact iff_of_true ((isLocal e).maps (atoms_mem D) (atoms_mem D)
      (fun _ ↦ rename_mem e) h) h
  · rfl

theorem push_inv (e : Memory.Aut D) (x : ZFSet.{u}) : push e.symm (push e x) = x := by
  by_cases hx : x ∈ Syntax.W V (atoms D)
  · rw [push_eq e.symm ((push_mem e x).2 hx), push_eq e hx]
    exact (isLocal e).inv (atoms_mem D) (atoms_large D) (fun _ ↦ rename_mem e)
      (fun _ ↦ rename_inv e) hx
  · simp [push, hx]

theorem push_graph (e : Memory.Aut D) :
    ∀ s ∈ V, s ⊆ Syntax.W V (atoms D) → IsCountableIn V s →
      ∃ r ∈ V, ∀ x ∈ s, apply r x = push e x := by
  intro s hs hw hc
  obtain ⟨r, hr, _, he⟩ := (isLocal e).graph (atoms_mem D) (atoms_large D) hs hw hc
    (fun _ hx ↦ (isLocal e).maps (atoms_mem D) (atoms_mem D) (fun _ ↦ rename_mem e) (hw hx))
  exact ⟨_, hr, fun x hx ↦ (he x hx).trans (push_eq e (hw hx)).symm⟩

/-- The permutation on codes associated to a memory automorphism. -/
def motion (e : Memory.Aut D) : Motion V (Syntax.W V (atoms D)) where
  fn := ⟨push e, push e.symm, push_inv e, push_inv e.symm⟩
  graph := push_graph e
  symm_graph := push_graph e.symm

end Concrete

/-- The concrete action of both sorts of the memory on hereditarily countable codes. -/
def AtomAction.standard (D : Memory V) : AtomAction D where
  atom := Concrete.rename
  isLocal := Concrete.isLocal
  label e _ ha := Concrete.rename_label e ha
  bit e _ hi _ hv _ hn _ hb := Concrete.rename_bit e hi hv hn hb
  motion := Concrete.motion
  motion_eq e _ hx := Concrete.push_eq e hx
  motion_mem := Concrete.push_mem

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
