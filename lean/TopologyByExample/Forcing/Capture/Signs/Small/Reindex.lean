/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.ArithmeticMove
public import TopologyByExample.Forcing.Capture.Signs.Small.Basis

/-!
# Reindexing on a common basis

The position of a listed variable is unique, with position zero as
default for unlisted variables. When the new list contains the old one
the change of index is an embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Germ

open CaptureVertices Partition

variable {A E P U r w c f g h x y z t v k a d η : ZFSet.{u}}

open Language Program

variable {m : Language.{u}} {W W' : ZFSet.{u}} {q : ZFSet.{u} → ZFSet.{u}}

open Classical in
/-- The position of a variable, with default zero. -/
def slot (v t x : ZFSet.{u}) : ℕ :=
  if h : x ∈ Set.range (seq v t) then Exists.choose h else 0

theorem seq_slot (h : x ∈ Set.range (seq v t)) : seq v t (slot v t x) = x := by
  rw [slot, dite_eq_left h]
  exact Exists.choose_spec h

theorem slot_eq (hv : Basis S B W v) (ht : t ∈ S) (n : ℕ) :
    slot v t x = n ↔ seq v t n = x ∨ (¬ ∃ i, seq v t i = x) ∧ n = 0 := by
  by_cases he : x ∈ Set.range (seq v t)
  · exact ⟨fun h ↦ .inl (h ▸ seq_slot he),
      fun h ↦ hv.inj ht ((seq_slot he).trans (h.resolve_right fun h ↦ h.1 he).symm)⟩
  rw [slot, dite_eq_right he]
  exact ⟨fun h ↦ .inr ⟨he, h.symm⟩, fun h ↦ (h.resolve_left fun h ↦ he ⟨n, h⟩).2.symm⟩

/-- Equality on two lists, with one parameter projected out of the other. -/
theorem same_term (hv : Array m.space m.tests v) (hf : Array m.space m.tests f)
    (hq : Term m.space fun ρ ↦ q (ρ 0)) :
    m.Arith fun t _ (p : ℕ × ℕ) ↦ seq v t p.2 = seq f (q t) p.1 := by
  have a := m.alg
  have h₁ := hv.mem
  have h₂ := hf.mem
  have hb : Binary m.space m.tests fun t p ↦ ∃ x ∈ m.space,
      row v (ZFSet.pair t (unpack p).2) x ∧ row f (ZFSet.pair (q t) (unpack p).1) x := by
    unfold row
    trace_def a [hq]
    exact fun e he ↦ hq (fun _ ↦ e 1) (fun _ ↦ he 1)
  refine Arith.start hb ?_
  rintro t ht ⟨i, j⟩
  have hq' := hq.mem a.toDomain (fun _ ↦ t) (fun _ ↦ ht)
  simp only [write_pair, unpack_pair, write_nat, hv.at_iff ht (zfNat_mem_omega j),
    hf.at_iff hq' (zfNat_mem_omega i)]
  exact ⟨fun ⟨_, _, h, h'⟩ ↦ h.trans h'.symm,
    fun h ↦ ⟨_, hf.seq_mem hq' i, h, rfl⟩⟩

theorem slots (hv : Basis m.space m.tests W v) (hf : Array m.space m.tests f)
    (hq : Term m.space fun ρ ↦ q (ρ 0)) :
    m.Fn fun t _ i ↦ slot v t (seq f (q t) i) := by
  have h := same_term hv.toArray hf hq
  refine (h.or ((Arith.not (Arith.ex (h.pull (Simple.id.fst.fst.pair Simple.id.snd)))).and
    (Arith.eq Simple.id.snd.fn (Fn.const 0)))).of_iff fun _ ht _ _ _ ↦ (slot_eq hv ht _).symm

open Classical in
/-- Use a change of index when it is an injection. -/
def embed (g : ℕ → ℕ) : ℕ ↪ ℕ :=
  if h : Function.Injective g then ⟨g, h⟩ else Function.Embedding.refl _

theorem embedded {g : ZFSet.{u} → ℕ → ℕ} (h : m.Fn fun t _ ↦ g t) :
    m.Fn fun t _ i ↦ embed (g t) i := by
  classical
  have hp : m.Arith fun t _ (_ : ℕ) ↦ Function.Injective (g t) := by
    have ha : m.Arith fun t _ (_ : ℕ) ↦ ∀ i j, g t i = g t j → i = j := by aform [h]
    exact ha.of_iff fun _ _ _ _ _ ↦ ⟨fun h _ _ ↦ h _ _, fun h _ _ e ↦ h e⟩
  refine Arith.of_iff (Fn.ite hp h Fn.id) ?_
  intro t _ f _ p
  simp only [embed]
  split <;> simp_all

/-- Change from one basis into another. -/
def move (v t w x : ZFSet.{u}) := embed (fun i ↦ slot v t (seq w x i))

theorem move_spec (hw : Basis S B W w) (hx : x ∈ S)
    (h : Set.range (seq w x) ⊆ Set.range (seq v t)) (i : ℕ) :
    seq v t (move v t w x i) = seq w x i := by
  have hi : Function.Injective fun i ↦ slot v t (seq w x i) := by
    intro i j he
    exact hw.inj hx ((seq_slot (h ⟨i, rfl⟩)).symm.trans
      ((congrArg (seq v t) he).trans (seq_slot (h ⟨j, rfl⟩))))
  rw [move, embed, dite_eq_left hi]
  exact seq_slot (h ⟨i, rfl⟩)

theorem signs_move (hw : Basis S B W w) (hx : x ∈ S)
    (h : Set.range (seq w x) ⊆ Set.range (seq v t)) (Z : ZFSet.{u}) :
    signs Z v t ∘ move v t w x = signs Z w x := by
  funext i
  exact Bool.eq_iff_iff.mpr (by simp only [Function.comp_apply, signs_true, move_spec hw hx h])

theorem moves (hv : Basis m.space m.tests W v) (hw : Array m.space m.tests w)
    (hq : Term m.space fun ρ ↦ q (ρ 0)) :
    m.Fn fun t _ i ↦ move v t w (q t) i :=
  embedded (slots hv hw hq)

end Germ

end TopologyByExample.Forcing.CaptureSmall
