/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalCodeConnected
public import TopologyByExample.OpenProblems.Resolved.NormalCodeDiagonal
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03

/-!
# A connected perfectly normal left-separated space in ZFC

The initial segment restrictions witness left separation in the sense of Tkachenko's
question. The example is sequentially discrete and fails total disconnectedness.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CodedSpaces

namespace Plain

private theorem nontrivial_pt : Nontrivial Pt := by
  obtain ⟨x⟩ := (inferInstance : Nonempty Pt)
  obtain ⟨y, hy⟩ := manyPt {x} (countable_singleton _)
  exact ⟨y, x, hy⟩

private theorem not_total (s : System (cfg False)) : ¬ @TotallyDisconnectedSpace Pt s.space := by
  let := s.space
  let := connected s
  intro h
  obtain ⟨x, y, hne⟩ := nontrivial_pt.exists_pair_ne
  exact hne (subsingleton_of_preconnected_totallyDisconnected.elim x y)

private theorem initial (s : System (cfg False)) (x : Pt) :
    IsClosed[s.space] {y | y < x} := by
  let := s.space
  apply isOpen_compl_iff.mp
  rw [isOpen_iff_forall_mem_open]
  intro y hy
  obtain ⟨U, ho, hm, h⟩ := isolate s y ∅ countable_empty
  refine ⟨U, fun z hz => ?_, ho, hm⟩
  rcases eq_or_ne z y with rfl | he
  · exact hy
  · exact fun hzx => hy ((h z hz he).1.trans hzx)

end Plain

/-- Tkachenko's normal connected left-separated example exists in ZFC. -/
theorem op2584 :
    PearlTopologyProceedings2.ArhangelskiiP11TkachenkoNormalConnectedLeftSeparatedZfc := by
  obtain ⟨s⟩ := system_exists (Plain.cfg False)
  let := s.space
  let := s.perfect
  exact ⟨Pt, s.space, Plain.nontrivial_pt, inferInstance, Plain.t1 s, Plain.connected s,
    inferInstance, inferInstance, Plain.initial s⟩

/-- Perfect normality and sequential discreteness need not give total disconnectedness. -/
theorem op8268 : FrontierMined.Curated100Frontier8268 := by
  obtain ⟨s⟩ := system_exists (Plain.cfg False)
  exact ⟨Pt, s.space, s.perfect, Plain.sequential s, Plain.not_total s⟩

/-- The same example also gives complete normality. -/
theorem op8073 : FrontierMined.Curated100Frontier8073 := by
  obtain ⟨s⟩ := system_exists (Plain.cfg False)
  let := s.space
  let := s.perfect
  exact ⟨Pt, s.space, inferInstance, Plain.sequential s, Plain.not_total s⟩

end TopologyByExample.OpenProblems.Resolved.CodedSpaces
