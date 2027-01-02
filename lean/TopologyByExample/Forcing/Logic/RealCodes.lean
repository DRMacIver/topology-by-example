/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.PairingNumbers
public import TopologyByExample.Forcing.Logic.FiniteChoice
public import TopologyByExample.Forcing.Logic.Cube

/-!
# Finite lists of reals approaching the zero point

A point whose first one is at n codes a list of length n. Digits
of its ith entry are stored at the positions obtained by pairing
n with the pair of the row and column. Every such position exceeds n.
The relation R specifies which entries are allowed in each row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology.Cube.Coding

open Arithmetic

variable (M : MembershipModel.{u})

/-- The position of digit k of row i in a list of length n. -/
def Place (w d n i k j : M.Domain) : Prop :=
  ∃ p ∈ w, Packs M w d i k p ∧ Packs M w d n p j

derive_membership Place

/-- The first one of the code. -/
def First (y n : M.Domain) : Prop := n ∈ y ∧ ∀ j ∈ n, j ∉ y

derive_membership First

/-- The real x is stored in row i of the code y. -/
def Reads (w d y n i x : M.Domain) : Prop :=
  ∀ k ∈ w, k ∈ x ↔ ∃ j ∈ y, Place M w d n i k j

derive_membership Reads

/-- An initial segment of a selector for R. -/
def Valid (w d B R y : M.Domain) : Prop :=
  ∃ n ∈ w, First M y n ∧ ∀ i ∈ n, ∃ x ∈ B, M.Edge R i x ∧ Reads M w d y n i x

derive_membership Valid

variable {M} {w d o B R n m i j k x y z : M.Domain}

theorem Reads.unique [M.Has .extensionality] (h : Reads M w d y n i x)
    (t : Reads M w d y n i z) (hx : x ⊆ w) (hz : z ⊆ w) : x = z :=
  ext fun k => ⟨fun e => (t k (hx k e)).mpr ((h k (hx k e)).mp e),
    fun e => (h k (hz k e)).mpr ((t k (hz k e)).mp e)⟩

variable [M.Has .extensionality] [M.Has .separation]

theorem First.unique (h : First M y n) (t : First M y m)
    (hw : M.Naturals w) (hn : n ∈ w) (hm : m ∈ w) : n = m := by
  rcases hw.compare hn hm with e | e | e
  · exact (t.2 _ e h.1).elim
  · exact e
  · exact (h.2 _ e t.1).elim

variable [M.Has .pairing]

theorem Place.above (h : Place M w d n i k j) (hw : M.Naturals w) (hd : Doubles M w o d)
    (hn : n ∈ w) : n ∈ j := by
  obtain ⟨_, _, _, he⟩ := h
  exact hd.above hw hn he

theorem Place.injective {a b : M.Domain} (h : Place M w d n i k j)
    (h' : Place M w d n a b j) (hw : M.Naturals w) (hd : Doubles M w o d)
    (hn : n ∈ w) (hi : i ∈ w) (ha : a ∈ w) : i = a ∧ k = b := by
  obtain ⟨p, _, hp, he⟩ := h
  obtain ⟨q, _, hq, hf⟩ := h'
  obtain rfl := (hd.unpack hw hn hn he hf).2
  exact hd.unpack hw hi ha hp hq

variable [M.Has .union] [M.Has .powerset]

theorem place_exists (hw : M.Naturals w) (hd : Doubles M w o d)
    (hn : n ∈ w) (hi : i ∈ w) (hk : k ∈ w) : ∃ j ∈ w, Place M w d n i k j := by
  obtain ⟨p, hp, he⟩ := hd.pack hw hi hk
  obtain ⟨j, hj, ht⟩ := hd.pack hw hn hp
  exact ⟨j, hj, p, hp, he, ht⟩

theorem encode (hw : M.Naturals w) (hd : Doubles M w o d)
    (ht : ∀ i ∈ w, ∃ x ∈ B, M.Edge R i x) (hn : n ∈ w) :
    ∃ y ∈ M.power w, First M y n ∧ Valid M w d B R y := by
  have total (i) (hi : i ∈ n) := ht i (hw.down hn i hi)
  obtain ⟨f, hf, he⟩ := ((Finite.of_mem hn).selects hw B).graph
    (P := M.Edge R) total
  let y := M.cut w fun j =>
    j = n ∨ ∃ i ∈ n, ∃ x, M.Edge f i x ∧ ∃ k ∈ x, Place M w d n i k j
  have ey (j) : j ∈ y ↔ j ∈ w ∧
      (j = n ∨ ∃ i ∈ n, ∃ x, M.Edge f i x ∧ ∃ k ∈ x, Place M w d n i k j) := mem_cut
  have hfirst : First M y n := by
    refine ⟨(ey n).mpr ⟨hn, .inl rfl⟩, fun j hj hy => ?_⟩
    rcases ((ey j).mp hy).2 with rfl | ⟨i, _, _, _, k, _, hk⟩
    · exact hw.irrefl hn hj
    · exact hw.asymm hn hj (hk.above hw hd hn)
  refine ⟨y, mem_power.mpr (fun _ h => (mem_cut.mp h).1), hfirst, n, hn, hfirst, ?_⟩
  intro i hi
  obtain ⟨x, hx, hix⟩ := hf.total hi
  refine ⟨x, hx, he _ hi _ hix, fun k hk => ?_⟩
  constructor
  · intro h
    obtain ⟨j, hj, hp⟩ := place_exists hw hd hn (hw.down hn i hi) hk
    exact ⟨j, (ey j).mpr ⟨hj, .inr ⟨i, hi, x, hix, k, h, hp⟩⟩, hp⟩
  · rintro ⟨j, hj, hp⟩
    rcases ((ey j).mp hj).2 with rfl | ⟨a, ha, b, hb', l, hl, hp'⟩
    · exact (hw.irrefl hn (hp.above hw hd hn)).elim
    obtain ⟨rfl, rfl⟩ := hp.injective hp' hw hd hn (hw.down hn _ hi) (hw.down hn _ ha)
    exact hf.unique hb' hix ▸ hl

end Topology.Cube.Coding

end TopologyByExample.Forcing.MembershipModel
