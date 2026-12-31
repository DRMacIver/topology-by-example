/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Project
import TopologyByExample.Forcing.Tracked.Projections
public import TopologyByExample.Forcing.Tracked.PathCompact
import TopologyByExample.Forcing.Combinatorics.Centred
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Closed subspaces of the remainder have isolated points

If such a subspace has no isolated point, at some countable height
every basic set meeting it sees two distinct projections. Thin a basic
set repeatedly while avoiding the countably many possible projections
one by one. Compactness gives a point with none of these projections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Splits

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H G a A s : ZFSet.{u}}

private theorem avoid_projection (h : Splits V H a) (ha : a ∈ V) (ho : ZFSet.IsOrdinal a)
    (hA : A ∈ base V H a) (hs : s ∈ nodes V a)
    (hp : ∃ x ∈ G, ∃ y ∈ G, x ∈ A ∧ y ∈ A ∧ restrict x a ≠ restrict y a) :
    ∃ B ∈ base V H a, (∃ x ∈ G, x ∈ B) ∧ B ⊆ A ∧ s ∉ B := by
  have he : ∃ x ∈ G, x ∈ A ∧ restrict x a ≠ restrict s a := by
    obtain ⟨x, hx, y, hy, hxA, hyA, hn⟩ := hp
    by_cases hne : restrict x a = restrict s a
    · exact ⟨y, hy, hyA, fun he ↦ hn (hne.trans he.symm)⟩
    exact ⟨x, hx, hxA, hne⟩
  obtain ⟨x, hx, hxA, hn⟩ := he
  obtain ⟨C, hC, hxC, hsC⟩ := h.separate ha ho (base_sub hA hxA)
    (mem_paths.mpr (nodes_path hs)) hn
  exact ⟨_, base_inter h.mem ha hA hC, ⟨x, hx, ZFSet.mem_inter.mpr ⟨hxA, hxC⟩⟩,
    fun _ hz ↦ (ZFSet.mem_inter.mp hz).1, fun he ↦ hsC (ZFSet.mem_inter.mp he).2⟩

/-- Every nonempty closed set consisting of live paths has an isolated point. -/
theorem scattered (h : Splits V H (aleph1In V)) :
    ∀ G ∈ V, (space V H).Closed G → G ⊆ branches V → (∃ x, x ∈ G) →
      ∃ x ∈ G, ∃ b ∈ base V H (aleph1In V), x ∈ b ∧ ∀ y ∈ G, y ∈ b → y = x := by
  rintro G hG hc hs ⟨x, hx⟩
  by_contra! hn
  obtain ⟨a, ha, he⟩ := exists_distinct_projections h.mem hG hc.1 hn
  have haV := trans aleph1In_mem ha
  have ho := isOrdinal_aleph1In.mem ha
  have ha' := isOrdinal_aleph1In.isTransitive _ ha
  have haH := h.sub ha'
  obtain ⟨u, hu, huf, hus⟩ := hasSurjectionIn_of_hasInjectionIn (nodes_mem haV) omega_mem
    (branch_node (hs hx) haV) (countable_nodes ha)
  let I := ZFSet.sep (fun A ↦ ∃ x ∈ G, x ∈ A) (base V H a)
  have hI : I ∈ V := sep_mem_of_definable (by zfdef) (base_mem h.mem haV)
  have h₀ : paths V ∈ I := ZFSet.mem_sep.mpr ⟨base_top h.mem haV, x, hx, hc.1 hx⟩
  obtain ⟨f, hf, hff, -, hstep⟩ := exists_sequence_of_definable hI h₀
    (R := fun n A B ↦ B ⊆ A ∧ apply u n ∉ B) (by zfdef) fun n hn A hA ↦ by
      obtain ⟨hA, hm⟩ := ZFSet.mem_sep.mp hA
      obtain ⟨B, hB, hB', hb⟩ := haH.avoid_projection haV ho hA (apply_mem_codomain huf hn)
        (he _ hA hm)
      exact ⟨B, ZFSet.mem_sep.mpr ⟨hB, hB'⟩, hb⟩
  have hm (n) (hn : n ∈ ZFSet.omega) := ZFSet.mem_sep.mp (apply_mem_codomain hff hn)
  have hcl : ∀ D ∈ insert G (ran f), (space V H).Closed D := by
    intro D hD
    rcases ZFSet.mem_insert_iff.mp hD with rfl | hD
    · exact hc
    obtain ⟨n, hn⟩ := mem_ran.mp hD
    have hD := (ZFSet.pair_mem_prod.mp (hff.1 hn)).2
    exact (h.clopen (base_mono h.mem haV aleph1In_mem ha' (ZFSet.mem_sep.mp hD).1)).1
  obtain ⟨y, hy, hy'⟩ := h.compact _ (insert_mem hG (ran_mem hf)) hcl
    (CentredOn.of_decreasing hc.1 hff (fun n hn ↦ (hm n hn).2) fun n hn ↦ (hstep n hn).1)
  have hp := branch_node (hs (hy' _ (ZFSet.mem_insert _ _))) haV
  obtain ⟨n, hn, hn'⟩ := hus _ hp
  have hn1 := ZFSet.omega_succ hn
  have hb := hy' _ (ZFSet.mem_insert_of_mem G (mem_ran.mpr
    ⟨_, pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hn1)⟩))
  apply (hstep n hn).2
  rw [apply_eq_of_mem (isFunction_of_isFunc huf) hn']
  exact haH.agree haV ho hy (mem_paths.mpr (nodes_path hp)) (nodes_full hp).symm
    (hm _ hn1).1 hb

end TopologyByExample.Forcing.Tracked.Splits
