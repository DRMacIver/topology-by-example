/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.ThinBranchCoding
public import TopologyByExample.Forcing.Examples.ThinBranchFrame

/-!
# Coding relations and interpreting the sparse-family sentence

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.ThinBranch

open Cardinal CohenSymmetry TopologyByExample.ThinBranch

theorem statement_iff : Statement Set.univ ZFSet.omega ↔ Principle := by
  constructor
  · rintro ⟨a, -, B, -, hx, hf, hn⟩
    let e := Coding.small a
    have hb : B ⊆ powersetIn Set.univ a :=
      fun b h ↦ mem_powersetIn_univ.mpr (hx.2 b h).1
    rw [← e.power.image_pre hb] at hx hf hn
    obtain ⟨hinf, hc⟩ := (candidates_iff e _).mp hx
    exact ⟨_, hinf, _, hc, lt_of_not_ge fun hi ↦ hn
      (((e.power.restrict _).injection_iff e).mpr hi), (few_iff e _).mp hf⟩
  rintro ⟨I, hi, D, hd, hl, hs⟩
  obtain ⟨a, ⟨e⟩⟩ := coding I
  exact ⟨_, Set.mem_univ _, _, Set.mem_univ _, (candidates_iff e D).mpr ⟨hi, hd⟩,
    (few_iff e D).mpr hs, fun h ↦ hl.not_ge (((e.power.restrict D).injection_iff e).mp h)⟩

variable {A B : Type} {a b : ZFSet.{0}} (e : Coding A a) (d : Coding B b)

/-- Encode an arbitrary binary relation by a set of ordered pairs. -/
def encode (R : A → B → Prop) :=
  ZFSet.range fun t : {t : A × B // R t.1 t.2} ↦ ZFSet.pair (e.enc t.val.1) (d.enc t.val.2)

theorem mem_encode (R : A → B → Prop) (x : A) (y : B) :
    ZFSet.pair (e.enc x) (d.enc y) ∈ encode e d R ↔ R x y := by
  constructor
  · intro h
    obtain ⟨⟨⟨u, v⟩, huv⟩, he⟩ := ZFSet.mem_range.mp h
    obtain rfl := e.inj (ZFSet.pair_inj.mp he).1
    obtain rfl := d.inj (ZFSet.pair_inj.mp he).2
    exact huv
  exact fun h ↦ ZFSet.mem_range.mpr ⟨⟨(x, y), h⟩, rfl⟩

theorem encoded_order [Preorder A] [OrderTop A] :
    Ordered a (encode e e (· ≤ ·)) (e.enc ⊤) := by
  refine ⟨e.mem _, fun z hz ↦ ?_, fun p hp ↦ ?_, fun p hp q hq r hr ↦ ?_, fun p hp ↦ ?_⟩
  · obtain ⟨t, rfl⟩ := ZFSet.mem_range.mp hz
    exact ⟨_, e.mem _, _, e.mem _, rfl⟩
  · obtain ⟨x, rfl⟩ := e.onto _ hp
    exact (mem_encode e e _ x x).mpr le_rfl
  · obtain ⟨x, rfl⟩ := e.onto _ hp
    obtain ⟨y, rfl⟩ := e.onto _ hq
    obtain ⟨z, rfl⟩ := e.onto _ hr
    rw [mem_encode, mem_encode, mem_encode]
    exact le_trans
  obtain ⟨x, rfl⟩ := e.onto _ hp
  exact (mem_encode e e _ _ _).mpr le_top

end TopologyByExample.Forcing.ThinBranch
