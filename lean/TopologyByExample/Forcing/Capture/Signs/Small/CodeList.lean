/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Expressions
public import TopologyByExample.Forcing.Capture.Signs.Small.PathChoice

/-!
# Enumerating finite codes

A schedule for the hereditarily finite objects induces an arithmetic
enumeration of any nonempty type with a codec. Finite maps can be coded
as finite sets of pairs by supplying a default for ambiguous entries.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Language

open Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}
  {α β γ : Type*}

/-- All values of a coded type occur in one arithmetic list. -/
theorem code_list (D : Frame V S X B) [Codec (language D) α] (d : α) :
    ∃ e : ℕ → α, Function.Surjective e ∧ (language D).Fn (fun _ _ ↦ e) := by
  classical
  let m := language D
  obtain ⟨s, hs⟩ := Pruning.schedule D
  let e n := if h : ∃ a : α, m.write a = s n then h.choose else d
  have he (n) (a : α) (ha : m.write a = s n) : e n = a := by
    have h : ∃ b : α, m.write b = s n := ⟨_, ha⟩
    exact (dite_eq_left h).trans (m.inj (h.choose_spec.trans ha.symm))
  refine ⟨e, fun a ↦ ?_, ?_⟩
  · obtain ⟨n, hn⟩ := hs.onto _ (m.written a)
    exact ⟨n, he n a hn.symm⟩
  let T i x := ∃ n, i = zfNat n ∧ x = s n
  have ht : Binary m.space m.tests T := hs.test
  have hr : Binary m.space m.tests fun _ y ↦
      T (unpack y).1 (unpack y).2 ∨
      (¬ (∃ x ∈ m.space, T (unpack y).1 x ∧ ∃ a : α, m.write a = x)) ∧
        m.write d = (unpack y).2 := by
    have hd := m.arg d
    trace_def m.alg [ht, m.encoded α]
  have ht' (n) x : T (zfNat n) x ↔ x = s n := by
    simp [T, PartitionForcing.zfNat_injective.eq_iff]
  refine Arith.start hr ?_
  rintro _ _ ⟨n, a⟩
  rw [write_pair, unpack_pair]
  change T (zfNat n) (m.write a) ∨
    (¬ (∃ x ∈ m.space, T (zfNat n) x ∧ ∃ b : α, m.write b = x)) ∧
    m.write d = m.write a ↔ e n = a
  simp only [ht', m.inj.eq_iff]
  constructor
  · rintro (ha | ⟨h, rfl⟩)
    · exact he n a ha
    exact dite_eq_right fun ⟨b, hb⟩ ↦ h ⟨_, m.arg b, hb, b, rfl⟩
  rintro rfl
  by_cases h : ∃ b : α, m.write b = s n
  · exact .inl (by rw [show e n = h.choose from dite_eq_left h]; exact h.choose_spec)
  exact .inr ⟨fun ⟨_, _, hx, b, hb⟩ ↦ h ⟨_, hb.trans hx⟩, (show e n = d from dite_eq_right h).symm⟩

open Classical in
/-- Read the unique value at a key, with a default if the key is absent or ambiguous. -/
def lookup (d : γ) (G : Finset (β × γ)) (i : β) : γ :=
  if h : ∃ a, (i, a) ∈ G ∧ ∀ b, (i, b) ∈ G → b = a then h.choose else d

theorem lookup_iff {d a : γ} {G : Finset (β × γ)} {i : β} :
    lookup d G i = a ↔ ((i, a) ∈ G ∧ ∀ b, (i, b) ∈ G → b = a) ∨
      (¬ ∃ c, (i, c) ∈ G ∧ ∀ b, (i, b) ∈ G → b = c) ∧ d = a := by
  unfold lookup
  split
  · rename_i h
    exact ⟨by rintro rfl; exact .inl h.choose_spec,
      fun hh ↦ (hh.resolve_right fun h' ↦ h'.1 h).2 _ h.choose_spec.1⟩
  rename_i h
  exact ⟨fun he ↦ .inr ⟨h, he⟩, fun hh ↦ (hh.resolve_left fun hh ↦ h ⟨_, hh⟩).2⟩

theorem lookup_graph [Fintype β] [DecidableEq β] [DecidableEq γ] (d : γ) (f : β → γ) (i : β) :
    lookup d (Finset.univ.image fun j ↦ (j, f j)) i = f i :=
  lookup_iff.mpr (.inl ⟨Finset.mem_image_of_mem _ (Finset.mem_univ i), by simp⟩)

/-- Finite graph evaluation is an arithmetic function. -/
theorem Fn.lookup {m : Language.{u}} [Codec m α] [Codec m β] [Codec m γ]
    {G : ZFSet.{u} → Oracle.{u} → α → Finset (β × γ)} {i : ZFSet.{u} → Oracle.{u} → α → β}
    (hG : m.Fn G) (hi : m.Fn i) (d : γ) :
    m.Fn fun t f a ↦ Language.lookup d (G t f a) (i t f a) := by
  unfold Fn
  simp_rw [lookup_iff]
  aform [hG, hi]

end TopologyByExample.Forcing.CaptureSmall.Language
