/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Space
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Submodels.CountableModel
public import TopologyByExample.Forcing.NoNewReals.Criterion
import TopologyByExample.Forcing.Definability.PurePairs
import TopologyByExample.Forcing.PartitionForcing.Cardinals

/-!
# Reflection for countable sets of possible values

Over an earlier generic, reflect a countable witness for adherence and the
height from which its closure contains a full fibre. The witness is an old set
because the earlier forcing adds no countable sets of ground elements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel PPointLimit NoNewReals

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {D X : ZFSet.{u}}

/-- Recover an old countable set of ground elements. -/
theorem ground_countable (h : NoNew Q) (hG : IsGeneric Q G)
    (h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier)
    (hX : X ∈ M.carrier) (hD : D ∈ (M.extend _ hG).carrier) (hs : D ⊆ X)
    (hc : IsCountableIn (M.extend _ hG).carrier D) :
    D ∈ cntSubsetsIn M.carrier X := by
  have hd := h _ hG X hX D hD hs hc
  refine (mem_cntSubsetsIn hX).mpr ⟨hd, hs, ?_⟩
  exact Classical.byContradiction fun hn ↦
    PartitionForcing.not_isCountableIn_of_aleph1_eq (W := (M.extend _ hG).carrier)
      (subset_genericExtension _ hG.one_mem) h1 hd hn hc

namespace Space

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {T : Space.{u}} {p θ N a x b Y : ZFSet.{u}}

/-- Every basic set meeting the fibre at the height meets the part of the family
in the elementary submodel. -/
theorem reflect (h : T.Good V) (hs : V ⊆ W) (hN : Model W θ N) (hX : T.X ∈ N)
    (hB : T.B ∈ N) (ht : T.tails ∈ N) (hp : p ∈ T.R) (hpN : p ∈ N)
    (hw : aleph1In V ∈ N) (hc : cntSubsetsIn V T.X ∈ N) (hY : Y ∈ N)
    (hh : ∃ d ∈ cntSubsetsIn V T.X, d ⊆ Y ∧ T.Adh d p)
    (ha : ∀ u ∈ N, u ∈ aleph1In V → u ∈ a)
    (hxa : T.At p a x) (hb : b ∈ T.B) (hxb : x ∈ b) :
    ∃ y ∈ Y, y ∈ N ∧ y ∈ b := by
  obtain ⟨d, hdN, hd, hdY, hdp⟩ := hN.witness hc (P := fun d ↦ d ⊆ Y ∧ T.Adh d p)
    ((PureDelta0.subset 0 1).and
      (.ball 2 ((PureDelta0.mem 4 0).imp (.bex 1 (.mem 0 1)))))
    [Y, T.B, p] (by simp [hY, hB, hpN]) (fun _ _ ↦ Iff.rfl) hh
  obtain ⟨hdV, hdx, hdc⟩ := (mem_cntSubsetsIn h.x_mem).mp hd
  obtain ⟨u, huN, hu, hsat⟩ := hN.witness hw
    (P := fun u ↦ ∀ x ∈ T.X, T.At p u x → T.Adh d x)
    (.ball 1 ((rnd_pureDelta0_pairPairMem 3 1 0 4).imp
      (.ball 5 ((PureDelta0.mem 1 0).imp (.bex 7 (.mem 0 1))))))
    [T.X, p, T.tails, T.B, d] (by simp [hX, hpN, ht, hB, hdN])
    (fun _ _ ↦ Iff.rfl) (h.sat d hdV hdx hdc p hp hdp)
  obtain ⟨y, hy, hyb⟩ := hsat x (h.at_sub hxa).2.2 (h.at_mono (ha u huN hu) hxa) b hb hxb
  exact ⟨y, hdY hy, hN.countable_subset hdN (HasInjectionIn.mono hdc hs) hy, hyb⟩

end Space

end TopologyByExample.Forcing.Tracked
