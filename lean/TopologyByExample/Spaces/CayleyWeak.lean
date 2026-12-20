/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyGraph

/-!
# Failure of first countability for the weak graph

At any vertex, choose distinct incident edges for the members of a
proposed countable neighbourhood base. Each member contains an interior
point of its assigned edge. The complement of the selected points is
open in the weak topology and excludes every member of the base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval
open scoped UniformConvergence

namespace TopologyByExample.Cayley

open PuncturedRigidSquareSum (puncture puncture_injective)


namespace Plan

variable {V E : Type} (P : Plan V E)

theorem not_firstCountable (hw : P.weak = true) (v : V) :
    ¬FirstCountableTopology P.Space := by
  intro h
  let f := (P.many v).natEmbedding
  obtain ⟨s, -, hs⟩ := (𝓝 (P.vertex v)).exists_antitone_seq
  have hb (n : ℕ) : s n ∈ 𝓝 (P.vertex v) := hs.mpr ⟨n, Subset.rfl⟩
  have hit (n : ℕ) : (s n ∩ P.strip (f n).val).Nonempty := by
    have ha : P.vertex v ∈ closure (P.strip (f n).val) := by
      rw [P.closure_strip]
      rcases (f n).property with he | he
      · exact ⟨_, (P.put_src _).trans (congrArg P.vertex he)⟩
      · exact ⟨_, (P.put_dst _).trans (congrArg P.vertex he)⟩
    exact mem_closure_iff_nhds.mp ha _ (hb n)
  choose x hx using hit
  have hi (e : E) (n : ℕ) (hn : x n ∈ range (P.put e)) : (f n).val = e := by
    obtain ⟨z, hz⟩ := hn
    by_contra hne
    exact (hx n).2 (hz ▸ P.signal_other (f n).val e hne z)
  have ho : IsOpen (range x)ᶜ := by
    refine (P.weak_open hw _).mpr fun e ↦ ?_
    have hu : (P.put e ⁻¹' range x).Subsingleton := by
      rintro a ⟨n, hn⟩ b ⟨m, hm⟩
      have he := hi e n ⟨a, hn.symm⟩
      have hf := hi e m ⟨b, hm.symm⟩
      have eq := f.injective (Subtype.ext (he.trans hf.symm))
      subst m
      exact P.put_injective e (hn.symm.trans hm)
    let := RigidSquare.t2Space
    exact hu.finite.isClosed.isOpen_compl
  have hv : P.vertex v ∈ (range x)ᶜ := by
    rintro ⟨n, hn⟩
    exact P.not_vertex _ (hx n).2 ⟨v, hn.symm⟩
  obtain ⟨n, hn⟩ := hs.mp (ho.mem_nhds hv)
  exact hn (hx n).1 (mem_range_self n)

end Plan

variable (G : Type) (n : ℕ) (J : Type) [Group G] [Fits G] [Fits J] [Nontrivial G] [Infinite J]

theorem weak_not_metrizable : ¬MetrizableSpace (Space G n J true) :=
  fun _ ↦ (graph G n J true).not_firstCountable rfl (Sum.inl 1) inferInstance

end TopologyByExample.Cayley
