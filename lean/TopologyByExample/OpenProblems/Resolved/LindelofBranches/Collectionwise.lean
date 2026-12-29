/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofBranches.LindelofCanopy

/-!
# Disjoint expansions of closed discrete sets

A tip has compact neighbourhoods, and ordinary labels inherit closed neighbourhoods from
the label space. A closed discrete set is countable, so each member need only avoid
finitely many earlier closed neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.LindelofBranches

open TopologicalSpace

namespace Canopy

variable {P : Palette}

/-- The map recording a branch and its comparison profile is continuous. -/
theorem tag_cont : Continuous (tag (P := P)) := by
  refine continuous_def.mpr fun U hU => ?_
  constructor
  · intro r b h
    exact ((P.track r).converge b).eventually (hU.mem_nhds h)
  · exact fun _ h => ⟨U, hU.mem_nhds h, 0, fun _ hz _ => hz⟩

private theorem tall_closed (n : ℕ) : IsClosed {x : Canopy P | tall n x} := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)
  rintro (w | r | q) h
  · exact mem_of_superset ((word_open w).mem_nhds rfl) (singleton_subset_iff.mpr h)
  · exact (h trivial).elim
  · exact (h trivial).elim

/-- Each open neighbourhood contains a closed neighbourhood. -/
theorem shrink {x : Canopy P} {U : Set (Canopy P)} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ V ∈ 𝓝 x, IsClosed V ∧ V ⊆ U := by
  cases x with
  | word w =>
    exact ⟨_, (word_open _).mem_nhds rfl, isClosed_singleton, singleton_subset_iff.mpr hx⟩
  | tip r b =>
    let f (k : ℕ) := word (path P r b k) (P := P)
    have h : Tendsto f atTop (𝓝 (tip r b)) := tip_limit _ _
    obtain ⟨n, hn⟩ := eventually_atTop.1 (h.eventually (ho.mem_nhds hx))
    have hk : IsCompact (insert (tip r b) (f '' Ici n)) := by
      have he : f '' Ici n = range (fun m => f (n + m)) := by
        ext z
        constructor
        · rintro ⟨m, hm, rfl⟩
          obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hm
          exact ⟨k, rfl⟩
        · rintro ⟨m, rfl⟩
          exact ⟨_, Nat.le_add_right n m, rfl⟩
      rw [he]
      exact (h.comp (tendsto_atTop_mono (fun m => Nat.le_add_left m n)
        tendsto_id)).isCompact_insert_range
    refine ⟨_, (tip_open r b n).mem_nhds (mem_insert _ _), hk.isClosed, ?_⟩
    rintro z (rfl | ⟨m, hm, rfl⟩)
    · exact hx
    · exact hn m hm
  | plain q =>
    obtain ⟨V, hv, n, ha⟩ := plain_open ho hx
    obtain ⟨W, hw, hc, hs⟩ := exists_mem_nhds_isClosed_subset hv
    exact ⟨_, window (z := plain q) (fun _ e => by cases e) hw n,
      (hc.preimage tag_cont).inter (tall_closed n), fun z hz => ha z (hs hz.1) hz.2⟩

/-- Lindelöfness makes a closed discrete set countable. Trim the chosen neighbourhoods
in order, removing only finitely many closed sets each time. -/
theorem cwh (P : Palette) : IsCollectionwiseHausdorff (Canopy P) := by
  intro D hc hd
  have hcount := hc.isLindelof.countable_of_isDiscrete hd
  have := hcount.to_subtype
  obtain ⟨n, hn⟩ := Countable.exists_injective_nat D
  have hu (x : D) : ∃ V ∈ 𝓝 x.val, IsClosed V ∧ ∀ y : D, y.val ∈ V → y = x := by
    obtain ⟨U, ho, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x.val x.property
    have hx : x.val ∈ U ∩ D := by rw [he]; exact mem_singleton _
    obtain ⟨V, hv, hvc, hs⟩ := shrink ho hx.1
    refine ⟨V, hv, hvc, fun y hy => Subtype.ext ?_⟩
    have hy' : y.val ∈ U ∩ D := ⟨hs hy, y.property⟩
    rwa [he, mem_singleton_iff] at hy'
  choose V hv hvc he using hu
  let S (x : D) := n ⁻¹' Iio (n x)
  let W (x : D) := interior (V x) \ ⋃ y ∈ S x, V y
  have hd' (x y : D) (h : n x < n y) : Disjoint (W x) (W y) :=
    disjoint_left.mpr fun _ hx hy =>
      hy.2 (mem_iUnion₂.mpr ⟨x, h, interior_subset hx.1⟩)
  refine ⟨W, fun x => ⟨?_, mem_interior_iff_mem_nhds.mpr (hv x), ?_⟩, ?_⟩
  · have hs : (S x).Finite := (finite_Iio _).preimage hn.injOn
    exact isOpen_interior.sdiff (hs.isClosed_biUnion fun y _ => hvc y)
  · intro h
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp h
    have hlt : n y < n x := hy
    exact hlt.ne (congrArg n (he y x hxy).symm)
  · intro x y hxy
    exact (lt_or_gt_of_ne (hn.ne hxy)).elim (hd' x y) fun h => (hd' y x h).symm

end Canopy

end TopologyByExample.OpenProblems.Resolved.LindelofBranches
