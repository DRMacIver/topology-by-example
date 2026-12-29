/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Diagonal.Tables
public import TopologyByExample.Forcing.QSetIteration.Stage
public import TopologyByExample.Forcing.TraceAut.Basic

/-!
# Reading a table on an initial segment

For each initial segment of a finite support iteration, read a ground
table using just the generic conditions supported on that segment.
This expresses the intermediate model's set of reals inside the final
model, uniformly in the endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

/-- The set `x` is read from a table `D` using only conditions below stage `β`. -/
def PrefixRead (H D β x : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, n ∈ x ↔ ∃ p ∈ H, dom p ⊆ β ∧ ZFSet.pair n p ∈ D

variable {M : CTM.{u}} {B : Book M} {α β D x : ZFSet.{u}} {G : Set ZFSet.{u}}

theorem prefixRead_iff (hα : B.Index α) (hβ : B.Index β) (hs : β ⊆ α)
    (hG : IsGeneric (B.poset hα) G) (hK : IsGeneric (B.poset hβ) (B.res G β))
    (hx : x ⊆ ZFSet.omega) :
    PrefixRead (genericSet (B.poset hα) G) D β x ↔
      Diagonal.read (genericSet (B.poset hβ) (B.res G β)) D = x := by
  have he (n) (hn : n ∈ ZFSet.omega) :
      n ∈ Diagonal.read (genericSet (B.poset hβ) (B.res G β)) D ↔
        ∃ p ∈ genericSet (B.poset hα) G, dom p ⊆ β ∧ ZFSet.pair n p ∈ D := by
    rw [Diagonal.mem_read hK hn]
    refine exists_congr fun p ↦ ?_
    rw [mem_genericSet hG.subset]
    have hd := mem_fsDomain_iff_dom_subset (B.index_mem hβ) (B.index_mem hα) (p := p) hs
    exact ⟨fun ⟨⟨hp, h'⟩, h⟩ ↦ ⟨hp, (hd.mp h').2, h⟩, fun ⟨hp, h', h⟩ ↦
      ⟨⟨hp, hd.mpr ⟨hG.subset hp, h'⟩⟩, h⟩⟩
  refine ⟨fun h ↦ ZFSet.ext fun n ↦ ?_, fun h n hn ↦ h ▸ he n hn⟩
  by_cases hn : n ∈ ZFSet.omega
  · exact (he n hn).trans (h n hn).symm
  exact iff_of_false (fun h ↦ hn (ZFSet.sep_subset h)) (fun h ↦ hn (hx h))

theorem mem_subsets_read {hα : B.Index α} (hG : IsGeneric (B.poset hα) G)
    (hd : D ∈ M.carrier) :
    Diagonal.read (genericSet (B.poset hα) G) D ∈ subsets (M.extend _ hG).carrier :=
  mem_subsets.mpr ⟨Diagonal.read_mem (genericSet_mem_genericExtension _ hG.toIsFilter)
    (subset_genericExtension _ hG.one_mem hd), ZFSet.sep_subset⟩

theorem mem_subsets_stage_iff (hα : B.Index α) (hβ : B.Index β) (hs : β ⊆ α)
    (hG : IsGeneric (B.poset hα) G) (hK : IsGeneric (B.poset hβ) (B.res G β))
    (hx : x ⊆ ZFSet.omega) :
    x ∈ subsets (M.extend _ hK).carrier ↔ ∃ D ∈ Diagonal.tables (B.poset hα),
      PrefixRead (genericSet (B.poset hα) G) D β x := by
  have hr (D) := prefixRead_iff (D := D) hα hβ hs hG hK hx
  constructor
  · intro h
    obtain ⟨D, hd, he⟩ := Diagonal.exists_table hK (mem_subsets.mp h).1 hx
    obtain ⟨hm, hd⟩ := Diagonal.mem_tables.mp hd
    refine ⟨_, Diagonal.mem_tables.mpr ⟨hm, fun z hz ↦ ?_⟩, (hr _).mpr he⟩
    obtain ⟨n, hn, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hd hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, Book.domain_mono hα hβ hs hp⟩
  · rintro ⟨D, hd, he⟩
    rw [← (hr _).mp he]
    exact mem_subsets_read hK (Diagonal.mem_tables.mp hd).1

end TopologyByExample.Forcing.TraceAut
