/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.WeakSaturation
import all TopologyByExample.Theorems.CoverGames

/-!
# Fan tightness and local countability of the nonisolated points

At each point take the weak basic sets at all nearby nonisolated
points. Fan tightness ensures that finite unions of their saturations
supply neighbourhoods, without any separation axiom.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

variable {X : Type*} [TopologicalSpace X] [Weak X] [hf : FanTightness .fin X]

/-- If only countably many nonisolated points occur near each point,
finite unions of saturations of weak basic sets give a local base. -/
theorem first_of_local_nonisolated
    (h : ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
      {y ∈ V | ¬IsOpen ({y} : Set X)}.Countable) : FirstCountableTopology X where
  nhds_generated_countable x := by
    obtain ⟨B, -, hm, ho⟩ := Weak.out (X := X)
    obtain ⟨V, hv, hx, hd⟩ := h x
    let D := {y ∈ V | ¬IsOpen ({y} : Set X)}
    let L := ⋃ y ∈ D, range fun n ↦ saturation (B y n)
    have hl : L.Countable := hd.biUnion fun y _ ↦ countable_range _
    let A := {F : Set (Set X) | F.Finite ∧ F ⊆ L}
    have : Countable A := (countable_ofPred_finite_subset hl).to_subtype
    let T (F : Set (Set X)) := saturation {x} ∪ ⋃₀ F
    suffices (𝓝 x).HasBasis (fun F : A ↦ T F.val ∈ 𝓝 x) (fun F ↦ T F.val) from
      this.isCountablyGenerated
    refine ⟨fun U ↦ ⟨fun hu ↦ ?_, fun ⟨_, hn, hs⟩ ↦ mem_of_superset hn hs⟩⟩
    obtain ⟨W, hw, hopen, hxw⟩ := mem_nhds_iff.mp (inter_mem hu (hv.mem_nhds hx))
    obtain ⟨e, he⟩ := (hl.insert ∅).exists_eq_range (insert_nonempty _ _)
    let G (n : ℕ) := (e '' Iic n) ∩ {K | K ∈ L ∧ K ⊆ W}
    have good (n : ℕ) : G n ∈ A :=
      ⟨((finite_Iic n).image e).inter_of_left _, fun _ h ↦ h.2.1⟩
    suffices ∃ n, T (G n) ∈ 𝓝 x by
      obtain ⟨n, hn⟩ := this
      exact ⟨⟨G n, good n⟩, hn, (show T (G n) ⊆ W from union_subset
        (sInter_subset_of_mem ⟨hopen, singleton_subset_iff.mpr hxw⟩)
        (sUnion_subset fun _ h ↦ h.2.2)).trans (hw.trans inter_subset_left)⟩
    by_contra! hn
    have hc (n) : x ∈ closure (T (G n))ᶜ := by
      rw [closure_compl]
      exact fun h ↦ hn n (mem_interior_iff_mem_nhds.mp h)
    obtain ⟨P, hp, hfin, hcl⟩ := hf.out x _ hc
    let Z := ⋃ z ∈ ⋃ i, P i, closure ({z} : Set X)
    have hxz : x ∉ Z := by
      intro h
      obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp h
      obtain ⟨i, hi⟩ := mem_iUnion.mp hz
      exact hp i hi (.inl (mem_saturation_iff.mpr ⟨x, rfl, hxz⟩))
    have hop : IsOpen (W \ Z) := by
      apply (ho _).mpr
      intro y hy
      by_cases hy' : IsOpen ({y} : Set X)
      · obtain ⟨j, hj⟩ := (ho _).mp hy' y rfl
        exact ⟨j, hj.trans (singleton_subset_iff.mpr hy)⟩
      obtain ⟨k, hk⟩ := (ho _).mp hopen y hy.1
      have hmem : saturation (B y k) ∈ L :=
        mem_iUnion₂.mpr ⟨y, ⟨(hw hy.1).2, hy'⟩, mem_range_self k⟩
      obtain ⟨m, heq⟩ := show saturation (B y k) ∈ range e by rw [← he]; exact .inr hmem
      let F := ⋃ i ∈ Iio m, P i
      have hF : F.Finite := (finite_Iio m).biUnion fun i _ ↦ hfin i
      have hW := hopen.sdiff (hF.isClosed_biUnion (f := fun z ↦ closure ({z} : Set X))
        fun _ _ ↦ isClosed_closure)
      obtain ⟨j, hj⟩ := (ho _).mp hW y ⟨hy.1, fun h ↦ hy.2 (by
        obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp h
        obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp hz
        exact mem_iUnion₂.mpr ⟨z, mem_iUnion.mpr ⟨i, hi⟩, hyz⟩)⟩
      refine ⟨max j k, fun t ht ↦ ⟨(hj (hm y (le_max_left ..) ht)).1, ?_⟩⟩
      intro h
      obtain ⟨z, hz, htz⟩ := mem_iUnion₂.mp h
      obtain ⟨i, hi⟩ := mem_iUnion.mp hz
      rcases lt_or_ge i m with hlt | hle
      · exact (hj (hm y (le_max_left ..) ht)).2
          (mem_iUnion₂.mpr ⟨z, mem_iUnion₂.mpr ⟨i, hlt, hi⟩, htz⟩)
      have hg : saturation (B y k) ∈ G i :=
        ⟨⟨m, hle, heq⟩, hmem, sInter_subset_of_mem ⟨hopen, hk⟩⟩
      exact hp i hi (.inr (mem_sUnion.mpr ⟨_, hg,
        mem_saturation_iff.mpr ⟨t, hm y (le_max_right ..) ht, htz⟩⟩))
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hcl _ hop ⟨hxw, hxz⟩
    exact hz.2 (mem_iUnion₂.mpr ⟨z, hz', subset_closure rfl⟩)

end TopologyByExample.RadialMore.Weak
