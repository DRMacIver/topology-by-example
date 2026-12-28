/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalCodeProbe
public import TopologyByExample.OpenProblems.Resolved.NormalCodeCaliber
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.GDeltaProperties

/-!
# Countable tightness and the diagonal

The space without closure coordinates has no Gδ diagonal. Two generic points can
be made indistinguishable by any prescribed countable list of open covers.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CodedSpaces

namespace Plain

variable (s : System (cfg False))

/-- Convergent sequences are eventually equal to their limits. -/
theorem sequential : @SequentiallyDiscreteSpace Pt s.space := by
  let := s.space
  refine ⟨fun u x h => ?_⟩
  have hc := count_closed s (range u \ {x}) ((countable_range _).mono sdiff_subset)
  have hx : x ∈ (range u \ {x})ᶜ := fun he => he.2 rfl
  exact (h.eventually (hc.isOpen_compl.mem_nhds hx)).mono fun n hn =>
    by_contra fun hne => hn ⟨mem_range_self n, hne⟩

/-- Countable tightness would make every subset closed and the topology discrete. -/
theorem not_tight : ¬ @CountablyTightSpace Pt s.space := by
  let := s.space
  intro h
  have hc (A : Set Pt) : IsClosed A := by
    apply isClosed_of_closure_subset
    intro x hx
    obtain ⟨C, hC, hn, hm⟩ := h.out A x hx
    rw [(count_closed s C hn).closure_eq] at hm
    exact hC hm
  obtain ⟨z, y, hy, hm⟩ := caliber s D large (fun x => {x})
    (fun _ => isClosed_compl_iff.mp (hc _)) (fun _ => singleton_nonempty _)
  exact hy.ne Nat.zero_ne_one ((mem_singleton_iff.mp (hm 0).2).symm.trans
    (mem_singleton_iff.mp (hm 1).2))

/-- No coarser metrizable topology exists. -/
theorem not_sub : ¬ @SubmetrizableSpace Pt s.space := by
  let := s.space
  intro h
  obtain ⟨U, ho, he⟩ := (gdeltaDiagonal_of_submetrizable (X := Pt)).eq_iInter_nat
  have aux (n : ℕ) (x : Pt) :
      ∃ W, IsOpen W ∧ x ∈ W ∧ W ×ˢ W ⊆ U n := by
    have hx : (x, x) ∈ diagonal Pt := rfl
    rw [he] at hx
    obtain ⟨A, B, ha, hb, ha', hb', hh⟩ :=
      isOpen_prod_iff.mp (ho n) x x (mem_iInter.mp hx n)
    exact ⟨A ∩ B, ha.inter hb, ⟨ha', hb'⟩, fun _ hm => hh ⟨hm.1.1, hm.2.2⟩⟩
  choose W hw hx hsub using aux
  obtain ⟨d, _⟩ := probe s W hw hx ∅ countable_empty
  let v : Idx → Value := fun _ => (0, none)
  obtain ⟨x, hX, _, h1⟩ := d.rich v ∅ countable_empty
  obtain ⟨z, hz, hn, h2⟩ := d.rich v {x} (countable_singleton _)
  have hdiag : (x, z) ∈ diagonal Pt := by
    rw [he]
    apply mem_iInter.mpr
    intro n
    obtain ⟨R, _, hd, hm, y, hy, hg⟩ := d.track n x hX
    refine hsub n y ⟨hy, hg z hz ?_⟩
    intro i t ht
    left
    rw [← d.agree hX hz i (hd (mem_dom ht)) (fun j hj _ => (h1 j hj).trans (h2 j hj).symm)]
    exact hm i t ht
  exact hn (Eq.symm hdiag)

end Plain

/-- A ccc perfectly normal space can fail countable tightness. -/
theorem op8438 : FrontierMined.Curated100Frontier8438 := by
  obtain ⟨s⟩ := system_exists (Plain.cfg False)
  exact ⟨Pt, s.space, Plain.ccc s, s.perfect, Plain.not_tight s⟩

/-- A perfectly normal sequentially discrete space without a coarser metric topology. -/
theorem op11126 : FrontierMined.Curated100Frontier11126 := by
  obtain ⟨s⟩ := system_exists (Plain.cfg False)
  exact ⟨Pt, s.space, s.perfect, Plain.sequential s, Plain.not_sub s⟩

end TopologyByExample.OpenProblems.Resolved.CodedSpaces
