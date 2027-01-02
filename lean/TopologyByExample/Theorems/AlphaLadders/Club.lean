/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLadders.Ordinals

/-!
# Stationarity decides the game after all bounded cuts succeed

A closed unbounded set missing the tips partitions the ladders by
the next member above each tip. Late enough rungs belong to the
same part as their tip. Disjointify separately within each part
using the cuts below its bound. In the other direction, pressing
down on a stationary family prevents simultaneous disjoint tails.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Order TopologicalSpace OnePoint

namespace TopologyByExample.LadderSystems.Ladders

open Alpha.Choice

variable {Γ T : Type} [LinearOrder Γ] {S : Set Γ} {L : Ladders S} {tag : ℕ → T}

private theorem tail_in_gap {C : Set Γ} (hc : IsClub C) (hd : Disjoint S C)
    (i : S) (s : Ladder i.val) : ∃ k, ∀ n ≥ k, ∀ c ∈ C, s.rung n ≤ c → i.val ≤ c := by
  by_contra! h
  have hl : IsLUB (C ∩ Iio i.val) i.val := by
    refine ⟨fun _ hx ↦ (show _ < i.val from hx.2).le, fun b hb ↦ le_of_not_gt fun he ↦ ?_⟩
    obtain ⟨k, hk⟩ := s.cofinal b he
    obtain ⟨n, hn, c, hC, he, hi⟩ := h k
    exact hk.not_ge ((s.strict.monotone hn).trans (he.trans (hb ⟨hC, hi⟩)))
  obtain ⟨_, _, c, hC, _, hi⟩ := h 0
  exact disjoint_left.mp hd i.property (hc.isLUB_mem inter_subset_left ⟨c, hC, hi⟩ hl)

variable [WellFoundedLT Γ]

/-- Patch bounded choices of disjoint tails across a club. -/
theorem SeparatesInitial.separated (h : L.SeparatesInitial tag) (hs : ¬IsStationary S) :
    (L.system tag).Separated Set.univ := by
  obtain ⟨C, hc, hd⟩ := not_isStationary_iff.mp hs
  have least (i : S) : ∃ b, IsLeast (C ∩ Ici i.val) b := by
    obtain ⟨b, hb, hm⟩ := wellFounded_lt.has_min _ (show (C ∩ Ici i.val).Nonempty from
      hc.isCofinal i.val)
    exact ⟨b, hb, fun _ hu ↦ le_of_not_gt (hm _ hu)⟩
  choose b hb using least
  choose k hk using fun i ↦ tail_in_gap hc hd i (L i)
  choose f hf using h
  have le (i j : S) (n m : ℕ) (hn : k i ≤ n) (he : (L i).rung n = (L j).rung m) : b i ≤ b j :=
    (hb i).2 ⟨(hb j).1.1, hk i n hn _ (hb j).1.1
      ((he.trans_le ((L j).below m).le).trans (hb j).1.2)⟩
  refine ⟨fun i ↦ max (k i) (f (b i) i), ?_⟩
  intro i _ j _ n hn m hm he
  have e : (L i).rung n = (L j).rung m := congrArg Prod.fst he
  have eq := le_antisymm (le i j n m (le_trans (le_max_left _ _) hn) e)
    (le j i m n (le_trans (le_max_left _ _) hm) e.symm)
  change max (k i) (f (b i) i) ≤ n at hn
  rw [eq] at hn
  exact hf (b j) i ((show i.val ≤ b i from (hb i).1.2).trans_eq eq) j (hb j).1.2
    n ((le_max_right _ _).trans hn) m ((le_max_right _ _).trans hm) he

variable [IsRegularCardinalOrder Γ]

/-- For a regular uncountable ordinal, once all bounded cuts exist,
the two full-memory games are decided by stationarity. -/
theorem SeparatesInitial.games (h : L.SeparatesInitial tag) (hc : ℵ₀ < Order.cof Γ) :
    (WSpace (OnePoint (L.system tag).Space) ↔ ¬IsStationary S) ∧
    (History (∞ : OnePoint (L.system tag).Space) ↔ ¬IsStationary S) := by
  have := (h.profile hc).2.1
  have he : (L.system tag).Separated Set.univ ↔ ¬IsStationary S :=
    ⟨fun hs ht ↦ L.not_separated tag hc ht hs, h.separated⟩
  exact ⟨(L.system tag).onePoint_w_iff.trans he, (L.system tag).history_iff.trans he⟩

end TopologyByExample.LadderSystems.Ladders
