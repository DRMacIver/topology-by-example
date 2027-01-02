/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.PacketScott.TokenConvergence

/-!
# Compact levels with rank codes

Coding the full profile in the rank permits compactness even when
incomplete packets have unbounded ranks. This is a variant of the
level construction in TopologyByExample.Spaces.HeCompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.SeqPacket

open PacketScott

variable {R : Type} [LinearOrder R] {G : Grid R}

/-- Distinct profiles can be coded above any given rank. -/
class RankCodes (G : Grid R) where
  /-- Move above the given rank to a rank encoding the specified binary sequence. -/
  jump : R → Set ℕ → R
  high : ∀ a d, a < jump a d
  distinguish : ∀ {a b d e}, jump a d = jump b e → d = e

variable [RankCodes G]

/-- To make the compact levels, code each strict profile at height s at one
specific rank. An ultrafilter with variable labels then loses every token at
height s, even if the limiting strict profile acquires new full packets. -/
def chosenRank {s : ℚ} {E : Board R} (h : Strict G s E) : R :=
  RankCodes.jump (G := G) h.wide.bound.choose
    (code G (table G (fun _ ↦ E) fun _ ↦ ⟨s, h.wide⟩))

theorem chosenBound {s : ℚ} {E : Board R} (h : Strict G s E) : Below E (chosenRank h) :=
  fun c a ha ↦ (h.wide.bound.choose_spec c a ha).trans (RankCodes.high (G := G) _ _)

/-- Label a strict row table by the particular rank coding it. -/
def chosenLabel {s : ℚ} {E : Board R} (h : Strict G s E) : X G :=
  label h (chosenBound h)

theorem chosen_unique {s : ℚ} {E F : Board R} (h : Strict G s E) (h' : Strict G s F)
    (eq : (chosenLabel h).rk = (chosenLabel h').rk) : chosenLabel h = chosenLabel h' := by
  change chosenRank h = chosenRank h' at eq
  unfold chosenRank at eq
  have hc := RankCodes.distinguish (G := G) eq
  have e : E = F := congrFun (code_inj hc) 0
  subst E
  rfl

/-- Canonical labels at height s omitting the prescribed tokens above s. -/
def level (G : Grid R) [RankCodes G] (s : ℚ) (F : Finset (Token R)) : Set (X G) :=
  {x | ∃ E, ∃ he : Strict G s E, (∀ z ∈ F, z ∉ E) ∧ x = chosenLabel he}

theorem compact_level (G : Grid R) [RankCodes G] (s : ℚ) (F : Finset (Token R)) :
    IsCompact (level G s F) := by
  classical
  apply isCompact_iff_ultrafilter_le_nhds'.mpr
  intro f hf
  have he : ∀ᶠ x in (f : Filter (X G)), x ∈ level G s F := hf
  by_cases hr : ∃ a, ∀ᶠ x in (f : Filter (X G)), x.rk = a
  · obtain ⟨a, ha⟩ := hr
    obtain ⟨x, hl, hx⟩ := (he.and ha).exists
    refine ⟨x, hl, fun U hu ↦ ?_⟩
    change ∀ᶠ y in (f : Filter (X G)), y ∈ U
    filter_upwards [he, ha] with y hy h
    obtain ⟨_, h₁, _, rfl⟩ := hl
    obtain ⟨_, h₂, _, rfl⟩ := hy
    exact chosen_unique h₁ h₂ (hx.trans h.symm) ▸ mem_of_mem_nhds hu
  have hex (x : X G) : ∃ E, Strict G s E ∧ (∀ z ∈ F, z ∉ E) ∧
      (x ∈ level G s F → x.E = labeled s x.rk E ∧ x.ht = s) := by
    by_cases hx : x ∈ level G s F
    · obtain ⟨E, hs, h, rfl⟩ := hx
      exact ⟨E, hs, h, fun _ ↦ ⟨rfl, rfl⟩⟩
    exact ⟨∅, strict_empty _ _, fun _ _ h ↦ h.elim, fun h ↦ (hx h).elim⟩
  choose p hp hm hx using hex
  let E := limSet f p
  have hs : Strict G s E := strict_lim _ _ hp
  refine ⟨chosenLabel hs, ⟨E, hs, ?_, rfl⟩, ?_⟩
  · intro z hz h
    obtain ⟨x, h'⟩ := (show ∀ᶠ x in (f : Filter (X G)), z ∈ p x from h).exists
    exact hm x z hz h'
  refine converges (p := id) (f := (f : Filter (X G))) ?_ ?_
  · intro t ht
    exact he.mono fun x h ↦ lt_of_lt_of_eq (show t < s from ht) (hx x h).2.symm
  intro z hz
  have hm' : ∀ᶠ x in (f : Filter (X G)), z ∉ p x :=
    Ultrafilter.eventually_not.mpr fun h ↦ hz (Or.inr h)
  have ha : ∀ᶠ x in (f : Filter (X G)), ¬x.rk = z.2.1 :=
    Ultrafilter.eventually_not.mpr fun h ↦ hr ⟨_, h⟩
  filter_upwards [he, hm', ha] with x hl hn h hz'
  change z ∈ x.E at hz'
  rw [(hx x hl).1] at hz'
  exact h (Or.resolve_right hz' hn).2.symm

theorem locally_compact (G : Grid R) [RankCodes G] : LocallyCompactSpace (X G) where
  local_compact_nhds x U hu := by
    classical
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨s, F, hw, hs⟩ := basis ho hx
    obtain ⟨t, ⟨hst, htx⟩, ht⟩ := (Ioo_infinite hw.1).exists_notMem_finset
      (F.image fun z ↦ z.1.1)
    refine ⟨saturation (level G t F), ?_, ?_, IsCompact.saturation (compact_level G t F)⟩
    · refine mem_of_superset ((open_W G t F).mem_nhds
        (show x ∈ W G t F from ⟨htx, hw.2⟩)) ?_
      intro y hy
      exact mem_saturation_iff.mpr
        ⟨chosenLabel (y.strict hy.1), ⟨y.E, y.strict hy.1, hy.2, rfl⟩,
          spec_iff.mpr fun _ h ↦ Or.inr h⟩
    intro y hy
    obtain ⟨p, ⟨E, he, hm, rfl⟩, hp⟩ := mem_saturation_iff.mp hy
    apply hv
    apply hs
    have hle := spec_iff.mp hp
    refine ⟨hst.trans_le (X.hmono hle), fun z hz h ↦ ?_⟩
    have e : z.1 = (t, 0) := (Or.resolve_right (hle h) (hm z hz)).1
    have ee : z.1.1 = t := congrArg Prod.fst e
    exact ht (ee ▸ Finset.mem_image_of_mem (fun z : Token R ↦ z.1.1) hz)

end TopologyByExample.SeqPacket
