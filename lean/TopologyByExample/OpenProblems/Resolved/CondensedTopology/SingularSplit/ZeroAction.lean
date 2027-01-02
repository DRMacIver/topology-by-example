/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ZeroLocal
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyAction
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Cohen
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Renaming and flipping the digits of a Cohen condition

An index permutation and arbitrary involutions on the individual
bits carry finite valid conditions bijectively onto finite valid conditions.
On the full common carrier a permutation agreeing with this rule on
tagged digits preserves the pullback order, including at malformed codes.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Zero

open Forcing Forcing.TransitiveModel Atoms SplitCopy

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I L d p q x y i ν n b : ZFSet.{u}}

/-- An address together with the bit assigned there. -/
def assignment (i ν n b : ZFSet.{u}) := ZFSet.pair (ZFSet.pair (ZFSet.pair i ν) n) b

theorem assignment_mem (hi : i ∈ I) (hv : ν ∈ d) (hn : n ∈ ZFSet.omega) (hb : b ∈ zfNat 2) :
    assignment i ν n b ∈ digits d I :=
  ZFSet.pair_mem_prod.2 ⟨ZFSet.pair_mem_prod.2 ⟨ZFSet.pair_mem_prod.2 ⟨hi, hv⟩, hn⟩, hb⟩

theorem assignment_cases (hx : x ∈ digits d I) :
    ∃ i ∈ I, ∃ ν ∈ d, ∃ n ∈ ZFSet.omega, ∃ b ∈ zfNat 2, x = assignment i ν n b := by
  obtain ⟨w, hw, b, hb, rfl⟩ := ZFSet.mem_prod.1 hx
  obtain ⟨u, hu, n, hn, rfl⟩ := ZFSet.mem_prod.1 hw
  obtain ⟨i, hi, ν, hv, rfl⟩ := ZFSet.mem_prod.1 hu
  exact ⟨_, hi, _, hv, _, hn, _, hb, rfl⟩

open Classical in
/-- Invert an ordered pair and default to empty components elsewhere. -/
def unpair (x : ZFSet.{u}) : ZFSet.{u} × ZFSet.{u} :=
  if h : ∃ t : ZFSet.{u} × ZFSet.{u}, x = ZFSet.pair t.1 t.2 then h.choose else (∅, ∅)

private theorem unpair_pair (x y : ZFSet.{u}) : unpair (ZFSet.pair x y) = (x, y) := by
  have h : ∃ t : ZFSet.{u} × ZFSet.{u}, ZFSet.pair x y = ZFSet.pair t.1 t.2 := ⟨(x, y), rfl⟩
  rw [unpair, dite_eq_left h]
  exact Prod.ext (ZFSet.pair_inj.1 h.choose_spec.symm).1 (ZFSet.pair_inj.1 h.choose_spec.symm).2

/-- Bit change at a specified address. -/
abbrev BitMap := ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}

variable (e : Equiv.Perm ZFSet.{u}) (F : BitMap.{u})

/-- Action on one assignment. -/
def change (x : ZFSet.{u}) : ZFSet.{u} :=
  let u := unpair x
  let v := unpair u.1
  let w := unpair v.1
  assignment (e w.1) w.2 v.2 (F w.1 w.2 v.2 u.2)

theorem change_assignment (i ν n b : ZFSet.{u}) :
    change e F (assignment i ν n b) = assignment (e i) ν n (F i ν n b) := by
  simp only [change, assignment, unpair_pair]

/-- Action on an entire condition. -/
def push (p : ZFSet.{u}) : ZFSet.{u} := mapset (change e F) p

theorem mem_push : x ∈ push e F p ↔ ∃ a ∈ p, change e F a = x := mem_mapset

theorem push_mono (h : p ⊆ q) : push e F p ⊆ push e F q := by
  intro x hx
  obtain ⟨a, ha, he⟩ := (mem_push e F).1 hx
  exact (mem_push e F).2 ⟨a, h ha, he⟩

theorem push_mem (hi : I ∈ V) (he : ∀ i, e i ∈ I ↔ i ∈ I)
    (hb : ∀ i ν n, ∀ b ∈ zfNat 2, F i ν n b ∈ zfNat 2) (hp : p ∈ (poset hi).P) :
    push e F p ∈ (poset hi).P := by
  obtain ⟨hs, hf, hg⟩ := (mem_poset hi).1 hp
  have hc (x) (h : x ∈ push e F p) :
      ∃ i ∈ I, ∃ ν ∈ aleph1In V, ∃ n ∈ ZFSet.omega, ∃ b ∈ zfNat 2,
        assignment i ν n b ∈ p ∧ x = assignment (e i) ν n (F i ν n b) := by
    obtain ⟨a, ha, rfl⟩ := (mem_push e F).1 h
    obtain ⟨i, h1, ν, h2, n, h3, b, h4, rfl⟩ := assignment_cases (hs ha)
    exact ⟨_, h1, _, h2, _, h3, _, h4, ha, change_assignment e F i ν n b⟩
  refine (mem_poset hi).2 ⟨?_, (hf.image (change e F)).subset (fun _ h ↦ (mem_push e F).1 h),
    ?_, ?_⟩
  · intro x hx
    obtain ⟨i, h1, ν, h2, n, h3, b, h4, _, rfl⟩ := hc _ hx
    exact assignment_mem ((he _).2 h1) h2 h3 (hb _ _ _ _ h4)
  · intro x hx
    obtain ⟨_, _, _, _, _, _, _, _, _, rfl⟩ := hc _ hx
    exact ⟨_, _, rfl⟩
  intro a b c h h'
  obtain ⟨i, _, v, _, n, _, b', _, hu, h₁⟩ := hc _ h
  obtain ⟨j, _, w, _, m, _, c', _, hv, h₂⟩ := hc _ h'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 h₁
  obtain ⟨ha, rfl⟩ := ZFSet.pair_inj.1 h₂
  obtain ⟨hv', rfl⟩ := ZFSet.pair_inj.1 ha
  obtain ⟨he', rfl⟩ := ZFSet.pair_inj.1 hv'
  obtain rfl := e.injective he'
  obtain rfl := hg.2 _ _ _ hu hv
  rfl

/-- Use the same bit involution at the original column. -/
def back : BitMap.{u} := fun i ↦ F (e.symm i)

theorem push_back (hi : I ∈ V) (ht : ∀ i ν n, ∀ b ∈ zfNat 2, F i ν n (F i ν n b) = b)
    (hp : p ∈ (poset hi).P) : push e.symm (back e F) (push e F p) = p := by
  have h (x) (hx : x ∈ p) : change e.symm (back e F) (change e F x) = x := by
    obtain ⟨i, _, ν, _, n, _, b, hb, rfl⟩ := assignment_cases (((mem_poset hi).1 hp).1 hx)
    rw [change_assignment, change_assignment]
    simp only [back, Equiv.symm_apply_apply, ht _ _ _ _ hb]
  ext x
  rw [mem_push]
  constructor
  · rintro ⟨a, ha, rfl⟩
    obtain ⟨y, hy, rfl⟩ := (mem_push e F).1 ha
    rwa [h _ hy]
  intro hx
  exact ⟨_, (mem_push e F).2 ⟨x, hx, rfl⟩, h x hx⟩

/-- A motion with a prescribed action on the individual digit atoms. -/
structure Action (hi : I ∈ V) (hl : L ∈ V) (m : Equiv.Perm ZFSet.{u})
    (e : Equiv.Perm ZFSet.{u}) (F : BitMap.{u}) : Prop where
  /-- The indices are permuted among themselves. -/
  indices : ∀ i, e i ∈ I ↔ i ∈ I
  /-- The action permutes the bits at each address. -/
  bits : ∀ i ν n, ∀ b ∈ zfNat 2, F i ν n b ∈ zfNat 2
  /-- Each local bit action is involutive. -/
  twice : ∀ i ν n, ∀ b ∈ zfNat 2, F i ν n (F i ν n b) = b
  /-- The code carrier is preserved. -/
  carrier : ∀ x ∈ (frame hi hl).W, m x ∈ (frame hi hl).W
  /-- Renaming is hereditary and acts on digit atoms as prescribed. -/
  digits : ∃ g : ZFSet.{u} → ZFSet.{u},
    (∀ x ∈ (frame hi hl).W, m x = Syntax.move (alphabet (aleph1In V) I L) g x) ∧
    ∀ i ∈ I, ∀ ν ∈ aleph1In V, ∀ n ∈ ZFSet.omega, ∀ b ∈ zfNat 2,
      g (digitAt (aleph1In V) i ν n b) = digitAt (aleph1In V) (e i) ν n (F i ν n b)

namespace Action

variable {hi : I ∈ V} {hl : L ∈ V} {m : Equiv.Perm ZFSet.{u}}
  {e : Equiv.Perm ZFSet.{u}} {F : BitMap.{u}} (h : Action hi hl m e F)

include h

theorem move_code (hp : p ∈ (poset hi).P) :
    m (code (aleph1In V) p) = code (aleph1In V) (push e F p) := by
  obtain ⟨g, hm, hg⟩ := h.digits
  have hA := alphabet_mem aleph1In_mem hi hl
  have hc := code_mem hi hl hp
  have hv := trans (Syntax.W_mem hA) hc
  have hn := fun hh ↦ large hi hl _ hh (isCountableIn_of_isFiniteIn hv
    (isFiniteIn_of_finite hv (finite_code hi hp)))
  have hd (a) (ha : a ∈ p) : Syntax.move (alphabet (aleph1In V) I L) g (digit (aleph1In V) a) =
      digit (aleph1In V) (change e F a) := by
    have hs := ((mem_poset hi).1 hp).1 ha
    rw [Syntax.move_atom ((mem_digit isOrdinal_aleph1In).2 hs)]
    obtain ⟨i, hi', ν, hv', n, hn', b, hb, rfl⟩ := assignment_cases hs
    rw [change_assignment]
    exact hg _ hi' _ hv' _ hn' _ hb
  ext z
  rw [hm _ hc, Syntax.mem_move hn, mem_code]
  constructor
  · rintro ⟨a, ha, rfl⟩
    obtain ⟨t, ht, rfl⟩ := mem_code.1 ha
    exact ⟨_, (mem_push e F).2 ⟨_, ht, rfl⟩, (hd _ ht).symm⟩
  rintro ⟨a, ha, rfl⟩
  obtain ⟨t, ht, rfl⟩ := (mem_push e F).1 ha
  exact ⟨_, mem_code.2 ⟨_, ht, rfl⟩, (hd _ ht).symm⟩

theorem onto (hp : p ∈ (poset hi).P) : ∃ q ∈ (poset hi).P, push e F q = p := by
  have he (i) : e.symm i ∈ I ↔ i ∈ I := by
    rw [← h.indices (e.symm i), Equiv.apply_symm_apply]
  have hq := push_mem e.symm (back e F) hi he (fun _ ↦ h.bits _) hp
  refine ⟨_, hq, ?_⟩
  have hb := push_back e.symm (back e F) hi (fun _ ↦ h.twice _) hp
  have heq : back e.symm (back e F) = F := by
    funext i
    simp only [back, Equiv.symm_symm, Equiv.symm_apply_apply]
  rwa [Equiv.symm_symm, heq] at hb

theorem move_decode (x : ZFSet.{u}) : decode hi (m x) = push e F (decode hi x) := by
  rcases decode_cases hi x with ⟨hp, he⟩ | ⟨hp, hn⟩
  · have hc := h.move_code hp
    rw [he] at hc
    rw [hc, decode_code hi (push_mem e F hi h.indices h.bits hp)]
  rcases decode_cases hi (m x) with ⟨hq, he⟩ | ⟨hq, _⟩
  · obtain ⟨r, hr, he'⟩ := h.onto hq
    apply False.elim
    exact hn ⟨r, hr, m.injective ((h.move_code hr).trans ((congrArg _ he').trans he))⟩
  rw [hp, hq]
  ext z
  simp [mem_push]

theorem order (hx : x ∈ (frame hi hl).W) (hy : y ∈ (frame hi hl).W) :
    ZFSet.pair (m x) (m y) ∈ rel hi (frame hi hl).W ↔
      ZFSet.pair x y ∈ rel hi (frame hi hl).W := by
  rw [mem_rel, mem_rel, and_iff_right (h.carrier x hx), and_iff_right (h.carrier y hy),
    and_iff_right hx, and_iff_right hy, h.move_decode, h.move_decode]
  refine ⟨fun hs ↦ ?_, push_mono e F⟩
  have hh := push_mono e.symm (back e F) hs
  rwa [push_back e F hi h.twice (decode_mem hi y), push_back e F hi h.twice (decode_mem hi x)] at hh

end Action

variable {D : Memory V}

/-- The initial order is invariant under every automorphism of the memory. -/
theorem order_image (T : AtomAction D) (a : Memory.Aut D)
    (hx : x ∈ (frame D.memI D.memL).W) (hy : y ∈ (frame D.memI D.memL).W) :
    ZFSet.pair ((T.motion a).fn x) ((T.motion a).fn y) ∈ rel D.memI (frame D.memI D.memL).W ↔
      ZFSet.pair x y ∈ rel D.memI (frame D.memI D.memL).W := by
  have h : Action D.memI D.memL (T.motion a).fn a.i (fun _ _ _ b ↦ b) :=
    ⟨a.i_mem, fun _ _ _ _ hb ↦ hb, fun _ _ _ _ _ ↦ rfl, fun _ h ↦ (T.motion_mem a _).2 h,
      T.atom a, T.motion_eq a, T.bit a⟩
  exact h.order hx hy

assert_standard_axioms order_image

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Zero
