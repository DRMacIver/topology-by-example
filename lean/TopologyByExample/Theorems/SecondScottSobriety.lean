/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottLimit
public import TopologyByExample.Theorems.ScottRanks

/-!
# Sobriety of second-countable locally compact dcpos

He and Zhang, arXiv:2610.17759, Theorem 4.13. In each irreducible closed set,
take minimal points in compact sets refining all the basic opens it meets.
A diagonal choice of finite chains of unbounded countable rank gives a
dense increasing sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.SecondScott

variable {X : Type*} [TopologicalSpace X] [SecondCountableTopology X]
  [LocallyCompactSpace X] {A : Set X}

private theorem compact_sets (hi : IsIrreducible A) :
    ∃ K : ℕ → Set X, (∀ i, IsCompact (K i)) ∧ (∀ i, (A ∩ interior (K i)).Nonempty) ∧
      ∀ U : Set X, IsOpen U → (A ∩ U).Nonempty → ∀ᶠ i in atTop, K i ⊆ U := by
  classical
  obtain ⟨B, hb, _, hb'⟩ := exists_countable_basis X
  let C := {U ∈ B | (A ∩ U).Nonempty}
  have fine (U : Set X) (ho : IsOpen U) (hn : (A ∩ U).Nonempty) : ∃ V ∈ C, V ⊆ U := by
    obtain ⟨x, hx, hx'⟩ := hn
    obtain ⟨V, hv, hxv, hsub⟩ := hb'.exists_subset_of_mem_open hx' ho
    exact ⟨V, ⟨hv, x, hx, hxv⟩, hsub⟩
  obtain ⟨U, hu, -⟩ := fine univ isOpen_univ (by simpa using hi.nonempty)
  obtain ⟨u, he⟩ := (hb.mono (show C ⊆ B from fun _ h ↦ h.1)).exists_eq_range ⟨U, hu⟩
  have hmem (n) : u n ∈ C := he.symm ▸ mem_range_self n
  let V := fun n ↦ ⋂ j ∈ Finset.range (n+1), u j
  have hv (n) : IsOpen (V n) := isOpen_biInter_finset fun j _ ↦ hb'.isOpen (hmem j).1
  have ne (s : Finset ℕ) : (A ∩ ⋂ j ∈ s, u j).Nonempty := by
    induction s using Finset.induction_on with
    | empty => simpa using hi.nonempty
    | @insert n s _ ih =>
      rw [Finset.set_biInter_insert]
      exact hi.isPreirreducible _ _ (hb'.isOpen (hmem n).1)
        (isOpen_biInter_finset fun j _ ↦ hb'.isOpen (hmem j).1) (hmem n).2 ih
  have sel (n) : ∃ K : Set X, IsCompact K ∧ (A ∩ interior K).Nonempty ∧ K ⊆ V n := by
    obtain ⟨x, hx, hx'⟩ := ne (Finset.range (n+1))
    obtain ⟨K, hn, hs, hk⟩ := LocallyCompactSpace.local_compact_nhds x _ ((hv n).mem_nhds hx')
    exact ⟨K, hk, ⟨x, hx, mem_interior_iff_mem_nhds.mpr hn⟩, hs⟩
  choose K hk hn hs using sel
  refine ⟨K, hk, hn, fun W ho hw ↦ ?_⟩
  obtain ⟨T, ht, htw⟩ := fine W ho hw
  rw [he] at ht
  obtain ⟨j, rfl⟩ := ht
  filter_upwards [eventually_ge_atTop j] with n hj
  exact fun x hx ↦ htw (mem_iInter₂.mp (hs n hx) j (Finset.mem_range.mpr (Nat.lt_succ_of_le hj)))

/-- Every second-countable locally compact dcpo in its Scott topology is sober. -/
theorem soberSpace [ScottTopologySpace X] [DSpace X] : SoberSpace X where
  toT0Space := DSpace.t0
  sober {A} hi ha := by
    let : T0Space X := DSpace.t0
    obtain ⟨K, hk, hn, ht⟩ := compact_sets hi
    let L := fun n ↦ K n ∩ A
    have hl (i) : IsCompact (L i) := (hk i).inter_right ha
    let M := fun i ↦ {x ∈ L i | ∀ y ∈ L i, SpecLE y x → y = x}
    have hm (i) (x) (hx : x ∈ L i) : ∃ y ∈ M i, SpecLE y x := by
      obtain ⟨y, hy, hxy, hmin⟩ := exists_minimal_below (hl i) hx
      exact ⟨y, ⟨hy, hmin⟩, hxy⟩
    have hne (i) : (M i).Nonempty := by
      obtain ⟨x, hx, hx'⟩ := hn i
      obtain ⟨y, hy, -⟩ := hm i x ⟨interior_subset hx', hx⟩
      exact ⟨y, hy⟩
    have h0 (a) : (M 0 ∩ survivors M a).Nonempty := by
      apply survivors_nonempty M K hk hne A ha (fun _ _ h ↦ h.1.2) _ a 0
      intro i
      obtain ⟨j, hj⟩ := (ht _ isOpen_interior (hn i)).exists
      refine ⟨_, isOpen_interior, fun x hx ↦ hm i x ⟨interior_subset hx.1, hx.2⟩, j, hj, ?_⟩
      filter_upwards [ht _ isOpen_interior (hn j)] with n hnj
      exact fun _ h ↦ interior_subset (hnj h.1.1)
    obtain ⟨B, hc, _, hB⟩ := exists_countable_basis X
    obtain ⟨x, hx⟩ := hi.nonempty
    obtain ⟨U, hu, -⟩ := hB.exists_subset_of_mem_open (mem_univ x) isOpen_univ
    obtain ⟨b, rfl⟩ := hc.exists_eq_range ⟨U, hu⟩
    obtain ⟨z, hz, hs⟩ := compact_chain L M b hB hl (fun _ _ h ↦ h)
      (survivors M) (survivors_antitone M) h0 (fun i _ _ _ h β hβ ↦ extend M h β hβ (i+1))
    have hle (i j : ℕ) (hij : i ≤ j) : SpecLE (z i) (z j) := by
      induction hij with
      | refl => exact specLE_refl _
      | step h ih => exact ih.trans (hs _)
    have hd : DirectedOn SpecLE (range z) :=
      directedOn_range.mpr fun i j ↦
        ⟨max i j, hle i _ (le_max_left _ _), hle j _ (le_max_right _ _)⟩
    obtain ⟨p, hp, hp'⟩ := DSpace.exists_lub_and_mem_closure _ (range_nonempty z) hd
    have sub : range z ⊆ A := by
      rintro _ ⟨i, rfl⟩
      obtain ⟨j, -, hj⟩ := hz i
      exact hj.2
    refine ⟨p, subset_antisymm
      (closure_minimal (singleton_subset_iff.mpr (closure_minimal sub ha hp')) ha) ?_⟩
    intro y hy
    apply specLE_iff_forall_isOpen.mpr
    intro V ho hv
    obtain ⟨i, hi'⟩ := eventually_atTop.mp (ht V ho ⟨y, hy, hv⟩)
    obtain ⟨j, hij, hj⟩ := hz i
    exact specLE_iff_forall_isOpen.mp (hp.1 _ (mem_range_self i)) V ho (hi' j hij hj.1)

end TopologyByExample.SecondScott
