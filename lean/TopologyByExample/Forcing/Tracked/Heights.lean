/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Cylinders
public import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Bounding the histories and basic sets

The marked ordinals on any path have countable supremum. At a countable stage
only countably many nodes can split. Consequently all earlier basic tests together
form a countable family, even though the terminal paths need not be countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {x p a b s i H A B : ZFSet.{u}}

theorem countable_labels : IsCountableIn V labels :=
  isCountableIn_insert omega_mem omega_mem isCountableIn_omega

theorem countable_nodes (ha : a ∈ aleph1In V) : IsCountableIn V (nodes V a) := by
  have hm := trans aleph1In_mem ha
  have hp := prod_mem hm labels_mem
  refine isCountableIn_of_subset (nodes_mem hm) (finSubsetsIn_mem hp) ?_
    (isCountableIn_finSubsetsIn hp (isCountableIn_prod hm labels_mem
      (isCountableIn_of_mem_aleph1In ha) countable_labels))
  intro p h
  obtain ⟨hp', hd⟩ := mem_nodes.mp h
  obtain ⟨hx, hl⟩ := mem_branches.mp hp'
  refine mem_finSubsetsIn_of_finite hp hl.1 fun z hz ↦ ?_
  obtain ⟨b, i, rfl⟩ := hx.fn.1 z hz
  exact ZFSet.pair_mem_prod.mpr
    ⟨hd (mem_dom.mpr ⟨_, hz⟩), (ZFSet.pair_mem_prod.mp (hx.sub hz)).2⟩

theorem Path.bounded (hx : Path V x) : ∃ a ∈ aleph1In V, dom x ⊆ a := by
  have ho := isOrdinal_aleph1In (M := V)
  by_contra hn
  have hu (a) (ha : a ∈ aleph1In V) : ∃ b ∈ aleph1In V, a ∈ b ∧ b ∈ dom x := by
    by_contra h
    refine hn ⟨_, isLimitOrdinal_aleph1In.2.2 a ha, fun b hb ↦ ?_⟩
    rcases (ho.mem ha).mem_trichotomous (ho.mem (hx.dom_sub hb)) with h' | rfl | h'
    exacts [(h ⟨b, hx.dom_sub hb, h', hb⟩).elim, ZFSet.mem_insert _ _,
      ZFSet.mem_insert_of_mem _ h']
  have hdom := dom_mem hx.mem
  obtain ⟨C, -, hC, hc⟩ := exists_club_closed (M := V)
    (R := fun a b ↦ a ∈ b ∧ b ∈ dom x) (by zfdef) hu
  obtain ⟨a, ha, -⟩ := hC.2.1 _ omega_mem_aleph1In
  obtain ⟨b, hb, hab, hx'⟩ := hu a (hC.1 ha)
  have hf : {z | z ∈ dom x ∩ a}.Finite := by
    rw [← dom_restrict]
    exact finite_dom ((hx.prior _ hx').mono fun _ hz ↦ mem_restrict.mpr
      ⟨(mem_restrict.mp hz).1, by
        obtain ⟨c, hc', e⟩ := (mem_restrict.mp hz).2
        exact ⟨c, (ho.mem hb).isTransitive.mem_trans hc' hab, e⟩⟩).1
  obtain ⟨c, hc', hbound⟩ := exists_bound_of_finite hf (fun _ hz ↦ (ZFSet.mem_inter.mp hz).2)
    (hC.1 ha) (hc _ ha).1 fun z hz ↦ by
      obtain ⟨d, hd, hzd, -⟩ := (hc _ ha).2 z hz
      exact ⟨d, hd, hzd⟩
  obtain ⟨d, hd, -, e, he, hce, hdx⟩ := (hc _ ha).2 _ hc'
  exact ZFSet.mem_asymm hce (hbound (ZFSet.mem_inter.mpr
    ⟨hdx, (ho.mem (hC.1 ha)).isTransitive.mem_trans he hd⟩))

theorem branch_node (hp : p ∈ branches V) (ha : a ∈ V) : restrict p a ∈ nodes V a := by
  obtain ⟨hx, hl⟩ := mem_branches.mp hp
  refine mem_nodes.mpr ⟨mem_branches.mpr ⟨hx.initial ha,
    hl.mono fun _ hz ↦ (mem_restrict.mp hz).1⟩, ?_⟩
  rw [dom_restrict]
  exact fun _ hz ↦ (ZFSet.mem_inter.mp hz).2

theorem nodes_path (hs : s ∈ nodes V a) : Path V s :=
  (mem_branches.mp (mem_nodes.mp hs).1).1

theorem nodes_full (hs : s ∈ nodes V a) : restrict s a = s :=
  (nodes_path hs).full (mem_nodes.mp hs).2

theorem countable_lits (hH : H ∈ V) (ha : a ∈ aleph1In V) : IsCountableIn V (lits V H a) := by
  have hm := trans aleph1In_mem ha
  have hL := lits_mem hH hm
  have hN := nodes_mem hm
  have hK := paths_mem (V := V)
  have hw := omega_mem (M := V)
  have h0 := empty_mem V
  have hI := prod_mem hm hN
  have hJ := prod_mem hw labels_mem
  refine isCountableIn_of_hasInjectionIn hL (prod_mem hI hJ) ?_
    (isCountableIn_prod hI hJ
      (isCountableIn_prod hm hN (isCountableIn_of_mem_aleph1In ha) (countable_nodes ha))
      (isCountableIn_prod hw labels_mem isCountableIn_omega countable_labels))
  let R (A z : ZFSet.{u}) := ∃ b ∈ a, ∃ s ∈ nodes V a, ∃ i ∈ ZFSet.omega,
    ∃ j ∈ labels, z = ZFSet.pair (ZFSet.pair b s) (ZFSet.pair i j) ∧
      ∀ x ∈ paths V, x ∈ A ↔ (read H b s x = i ↔ j = ∅)
  have hl := labels_mem (V := V)
  refine hasInjectionIn_of_rel (R := R) hL (prod_mem hI hJ) (by unfold R read; zfdef) ?_ ?_
  · intro B hb
    obtain ⟨b, hba, s, hs, i, hi, h⟩ := (mem_lits hH hm).mp hb
    have hs' := nodes_mono ((isOrdinal_aleph1In.mem ha).isTransitive b hba) hs
    have ht : ∃ j ∈ labels, ∀ x ∈ paths V, x ∈ B ↔ (read H b s x = i ↔ j = ∅) := by
      rcases (lit_iff.mp h).2 with h | h
      · exact ⟨_, ZFSet.mem_insert_of_mem _ ZFSet.omega_zero, fun x hx ↦ by
          simpa only [iff_true] using h x hx⟩
      · exact ⟨_, ZFSet.mem_insert _ _, fun x hx ↦ by
          simpa only [isLimitOrdinal_omega.2.1, iff_false] using h x hx⟩
    obtain ⟨j, hj, hj'⟩ := ht
    exact ⟨_, ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hba, hs'⟩, ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩⟩,
      b, hba, s, hs', i, hi, j, hj, rfl, hj'⟩
  · rintro B hb A hA _ ⟨b, -, s, -, i, -, j, -, rfl, he⟩ ⟨c, -, t, -, k, -, l, -, eq, hf⟩
    obtain ⟨e₁, e₂⟩ := ZFSet.pair_inj.mp eq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e₂
    ext x
    exact ⟨fun hx ↦ (hf x (lits_sub hb hx)).mpr ((he x (lits_sub hb hx)).mp hx),
      fun hx ↦ (he x (lits_sub hA hx)).mpr ((hf x (lits_sub hA hx)).mp hx)⟩

theorem countable_base (hH : H ∈ V) (ha : a ∈ aleph1In V) : IsCountableIn V (base V H a) := by
  have hm := trans aleph1In_mem ha
  have hL := lits_mem hH hm
  have hK := paths_mem (V := V)
  refine isCountableIn_of_hasInjectionIn (base_mem hH hm) (finSubsetsIn_mem hL) ?_
    (isCountableIn_finSubsetsIn hL (countable_lits hH ha))
  refine hasInjectionIn_of_rel (R := fun B d ↦ ∀ x ∈ paths V, x ∈ B ↔ ∀ A ∈ d, x ∈ A)
    (base_mem hH hm) (finSubsetsIn_mem hL) (by zfdef) ?_ ?_
  · intro B hb
    obtain ⟨d, hd, rfl⟩ := (mem_base hH hm).mp hb
    exact ⟨d, hd, fun x hx ↦ mem_meet.trans (and_iff_right hx)⟩
  · intro A ha B hb d he hf
    ext x
    exact ⟨fun hx ↦ (hf x (base_sub ha hx)).mpr ((he x (base_sub ha hx)).mp hx),
      fun hx ↦ (he x (base_sub hb hx)).mpr ((hf x (base_sub hb hx)).mp hx)⟩

theorem bound_finite_family {S : Set ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hl : IsLimitOrdinal a) (hf : S.Finite) (h : ∀ x ∈ S, ∃ b ∈ a, P x b) :
    ∃ c ∈ a, ∀ x ∈ S, ∃ b ∈ c, P x b := by
  classical
  choose! f hm hp using h
  obtain ⟨c, hc, hb⟩ := exists_bound_finite hl.1 (empty_mem_of_isOrdinal hl.1 hl.2.1)
    (fun b ha ↦ ⟨_, hl.2.2 b ha, ZFSet.mem_insert _ _⟩) (hf.image f)
    (by rintro _ ⟨x, hx, rfl⟩; exact hm x hx)
  exact ⟨c, hc, fun x hx ↦ ⟨_, hb _ ⟨x, hx, rfl⟩, hp x hx⟩⟩

theorem base_limit (hH : H ∈ V) (ha : a ∈ V) (hl : IsLimitOrdinal a) (hA : A ∈ base V H a) :
    ∃ b ∈ a, A ∈ base V H b := by
  obtain ⟨d, hd, rfl⟩ := (mem_base hH ha).mp hA
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (lits_mem hH ha)).mp hd
  obtain ⟨c, hc, h⟩ := bound_finite_family (P := fun B b ↦
      ∃ s ∈ nodes V b, ∃ i ∈ ZFSet.omega, Lit (paths V) H b s i B)
    hl hf fun _ hz ↦ (mem_lits hH ha).mp (hs hz)
  have hc' := trans ha hc
  exact ⟨c, hc, (mem_base hH hc').mpr ⟨_, mem_finSubsetsIn_of_finite
    (lits_mem hH hc') hf (fun B hz ↦ (mem_lits hH hc').mpr (h B hz)), rfl⟩⟩

theorem base_bound (hH : H ∈ V) (hA : A ∈ base V H (aleph1In V)) :
    ∃ b ∈ aleph1In V, A ∈ base V H b :=
  base_limit hH aleph1In_mem isLimitOrdinal_aleph1In hA

end TopologyByExample.Forcing.Tracked
