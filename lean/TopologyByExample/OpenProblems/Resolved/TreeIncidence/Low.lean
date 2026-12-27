/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableFunctions
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Packet
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Read

/-!
# Countably many labels exclude only countably many petals

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0

open CoherentTree

variable (N : CTM.{0}) {S : Z} (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S)

local notation "κ" => aleph1In N.carrier
local notation "P" => b3SouslinTreePoset S hS hT
local notation "w" => ZFSet.omega

variable {G : Set Z} (hg : IsGeneric (b3SouslinTreePoset S hS hT) G)
local notation "K" => CTM.carrier (N.extend (b3SouslinTreePoset S hS hT) hg)

variable {σ r f R B A u v : Z} {k : ℕ} {g : ℕ → Z}
local notation "X" => Sites S κ f r

private theorem site_fibre (d : System N hS hT σ r f R) {a : Z} (ha : a ∈ κ) :
    ∃ L ∈ N.carrier, IsCountableIn N.carrier L ∧
      ∀ s, ZFSet.pair s a ∈ X → s ∈ L := by
  obtain ⟨δ, hδ, -⟩ := d.levels.2 a ha
  have hd := trans (aleph1In_mem (M := N.carrier)) (ZFSet.pair_mem_prod.mp (d.levels.1 hδ)).2
  let Y := ZFSet.sep (fun s ↦ dom s = δ) S
  have hm : Y ∈ N.carrier := by
    have he : PureDelta0 (fun ρ : ℕ → Z ↦ dom (ρ 0) = ρ 1) := by
      refine ((ball_dom 0 (mem 0 2)).and (ball 1 (PureDelta0.mem_dom 0 1))).of_iff fun ρ ↦ ?_
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun h ↦ ZFSet.ext fun _ ↦ ⟨h.1 _, h.2 _⟩, by rintro h; rw [h]; simp⟩
    exact sep_mem_of_definable ((he.toDefinable1 [δ] (by simp [hd])).of_iff fun _ _ ↦ Iff.rfl) hS
  have hc : IsCountableIn N.carrier Y := by
    apply hT.2.2.2.2.2 _ hm ZFSet.sep_subset
    intro s hs t ht hn h
    obtain ⟨_, _, hf⟩ := hT.1 _ (ZFSet.sep_subset hs)
    obtain ⟨_, _, hf'⟩ := hT.1 _ (ZFSet.sep_subset ht)
    exact hn (eq_of_subset_of_dom_eq hf hf' h
      ((ZFSet.mem_sep.mp hs).2.trans (ZFSet.mem_sep.mp ht).2.symm))
  have hr := trans hS d.root
  refine ⟨_, insert_mem hr hm, isCountableIn_insert hr hm hc, fun s hs ↦ ?_⟩
  obtain ⟨hss, -, -, β, -, hβ, hl, he⟩ := site.mp hs
  rcases he with h | h
  · have eq := (isFunction_of_isFunc d.levels).2 _ _ _ hβ hδ
    exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr ⟨hss,
      (ZFSet.ext fun _ ↦ ⟨@h _, @hl _⟩).trans eq⟩)
  exact ZFSet.mem_insert_iff.mpr (.inl h)

/-- A token in the petal carrying a particular ordinal. -/
def Uses (u p a : Z) : Prop :=
  ∃ y ∈ p, y ∉ u ∧ ∃ x n, y = ZFSet.pair x n ∧ ∃ s b, x = ZFSet.pair s b ∧ a = b

include hg

private theorem uses_def (h : u ∈ K) : Definable2 K (Uses u) := by
  have hd : PureDelta0 (fun ρ : ℕ → Z ↦ Uses (ρ 2) (ρ 0) (ρ 1)) :=
    bex 0 ((mem 0 3).not.and (bex_pair 0 (bex_pair 1 (eq 6 0))))
  exact (hd.toDefinable2 (M := K) [u] (by simp [h])).of_iff fun _ _ ↦ Iff.rfl

/-- Exclude any internal countable collection of labels. -/
theorem rare_labels (d : System N hS hT σ r f R) (c : Packet K X B A u v k g)
    {D : Z} (hd : D ∈ K) (hc : IsCountableIn K D) (hs : D ⊆ κ) :
    Rare K A (fun p ↦ ∃ a ∈ D, Uses u p a) := by
  have hnk : N.carrier ⊆ K := subset_genericExtension _ hg.one_mem
  refine rare_bex c.mem hd hc (uses_def N hS hT hg c.root) fun a ha ↦ ?_
  obtain ⟨L, hl, ⟨i, hi, hi'⟩, he⟩ := site_fibre N hS hT d (hs ha)
  let T := ZFSet.prod (ZFSet.prod L (insert a ∅)) w
  have hak := trans hd ha
  have hm : T ∈ K := prod_mem (prod_mem (hnk hl) (insert_mem hak (empty_mem K))) omega_mem
  have ht : IsCountableIn K T := isCountableIn_prod
    (prod_mem (hnk hl) (insert_mem hak (empty_mem K))) omega_mem
    (isCountableIn_prod (hnk hl) (insert_mem hak (empty_mem K))
      ⟨i, hnk hi, hi'⟩ (isCountableIn_insert hak (empty_mem K) isCountableIn_empty))
    isCountableIn_omega
  have hr : Definable2 K (fun p y ↦ y ∈ p ∧ y ∉ u) :=
    ((DefinablePred.mem nonempty 1 0).and (DefinablePred.mem_const c.root 1).not).of_iff
      fun _ _ ↦ Iff.rfl
  refine (rare_bex c.mem hm ht hr fun y _ ↦
    rare_single c.mem (fun p hp q hq h h' ↦
    Classical.byContradiction fun hn ↦ h.2 (c.common _ hp _ hq hn ▸
      ZFSet.mem_inter.mpr ⟨h.1, h'.1⟩))).mono ?_
  rintro p hp ⟨y, hy, hn, x, n, rfl, s, b, rfl, rfl⟩
  obtain ⟨hsa, hnm⟩ := ZFSet.pair_mem_prod.mp (c.sub p hp hy)
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨he _ hsa, ZFSet.mem_insert _ _⟩, hnm⟩, hy, hn⟩

end TopologyByExample.Forcing.Incidence
