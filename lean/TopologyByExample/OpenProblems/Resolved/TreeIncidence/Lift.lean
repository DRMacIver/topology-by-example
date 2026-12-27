/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Flip
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Meeting
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Poset
import TopologyByExample.Forcing.MartinAxiom.SouslinTrees

/-!
# Lifting columns of a name to deciding nodes

Use only one level per index, raised where necessary to the height of the
condition forcing admissibility. The relation on these nodes tests membership
in a column on a comparable extension.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0


open CoherentTree

variable {M : Set Z} [TransitiveModel M] {S κ f r E C a b s t x y : Z}

/-- The level of a row must suffice for reading that column, and no higher
level than the maximum of this level and the root height is used. -/
def Level (κ f r t b : Z) : Prop :=
  r ⊆ t ∧ ∃ δ ∈ κ, ZFSet.pair b δ ∈ f ∧ δ ⊆ dom t ∧ (dom t ⊆ δ ∨ t = r)

/-- The nodes paired with indices that are read at them. -/
def Sites (S κ f r : Z) : Z := ZFSet.pairSep (Level κ f r) S κ

/-- Membership criterion for sites. -/
theorem site : ZFSet.pair t b ∈ Sites S κ f r ↔ t ∈ S ∧ b ∈ κ ∧ Level κ f r t b := by
  rw [Sites, ZFSet.mem_pairSep]
  exact ⟨fun ⟨t', ht, b', hb, he, h⟩ ↦ by
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ht, hb, h⟩, fun ⟨ht, hb, h⟩ ↦ ⟨_, ht, _, hb, rfl, h⟩⟩

/-- Every site is a node-index pair. -/
theorem site_subset : Sites S κ f r ⊆ ZFSet.prod S κ := by
  intro z hz
  obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩

/-- The sites are in the ground model. -/
theorem sites_mem (hS : S ∈ M) (hκ : κ ∈ M) (hf : f ∈ M) (hr : r ∈ M) :
    Sites S κ f r ∈ M := by
  have hd : PureDelta0 (fun ρ : ℕ → Z ↦ Level (ρ 2) (ρ 3) (ρ 4) (ρ 0) (ρ 1)) :=
    (subset 4 0).and (bex 2 ((pair_mem 2 0 4).and ((ball 0 (PureDelta0.mem_dom 0 2)).and
      ((ball_dom 1 (mem 0 1)).or (eq 1 5)))))
  exact pairSep_mem ((hd.toDefinable2 [κ, f, r] (by simp [hκ, hf, hr])).of_iff
    fun _ _ ↦ Iff.rfl) hS hκ

/-- There are at most ℵ₁ sites. -/
theorem sites_small (hS : S ∈ M) (hT : IsBinarySouslinTreeIn M S)
    (hX : Sites S (aleph1In M) f r ∈ M) :
    HasInjectionIn M (Sites S (aleph1In M) f r) (aleph1In M) :=
  hasInjectionIn_trans hX (prod_mem hS aleph1In_mem) aleph1In_mem
    (hasInjectionIn_of_subset hX site_subset)
    (small_prod hS aleph1In_mem (souslinTree_empty_and_inj hS hT).2
      (hasInjectionIn_of_subset aleph1In_mem fun _ h ↦ h))

/-- Every index is represented along every branch containing the root. -/
theorem exists_site {G : Set Z} (hT : IsBinarySouslinTreeIn M S)
    (hb : IsBranch M S G) (hr : r ∈ G)
    (hf : ZFSet.IsFunc (aleph1In M) (aleph1In M) f) (ha : a ∈ aleph1In M) :
    ∃ t ∈ G, ZFSet.pair t a ∈ Sites S (aleph1In M) f r := by
  obtain ⟨δ, hδ, -⟩ := hf.2 a ha
  have hd := (ZFSet.pair_mem_prod.mp (hf.1 hδ)).2
  have hrs := hb.subset _ hr
  rcases (isOrdinal_aleph1In.mem (hT.isOrdinal_dom hrs)).mem_or_subset
    (isOrdinal_aleph1In.mem hd) with hl | h
  · obtain ⟨t, ht, he⟩ := hb.node_at hT hd
    have hrt : r ⊆ t := by
      rcases hb.chain r hr t ht with h | h
      · exact h
      obtain ⟨i, hi⟩ := mem_dom.mp (he.symm ▸ hl : dom r ∈ dom t)
      exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨i, h hi⟩)).elim
    exact ⟨t, ht, site.mpr ⟨hb.subset _ ht, ha, hrt, δ, hd, hδ,
      he.symm ▸ (fun _ h ↦ h), .inl (he ▸ fun _ h ↦ h)⟩⟩
  exact ⟨r, hr, site.mpr ⟨hrs, ha, fun _ h ↦ h, δ, hd, hδ, h, .inr rfl⟩⟩

/-- The two sites are comparable and an extension of the second node
decides positively that its column contains the first index. -/
def Hits (S C E x y : Z) : Prop :=
  ∃ s a, x = ZFSet.pair s a ∧ ∃ t b, y = ZFSet.pair t b ∧
    (s ⊆ t ∨ t ⊆ s) ∧ ∃ p ∈ S, t ⊆ p ∧ ∃ A ∈ C,
      ZFSet.pair p (ZFSet.pair b A) ∈ E ∧ a ∈ A

/-- The lifted relation restricted to the chosen sites. -/
def Lift (S C E X : Z) : Z := ZFSet.pairSep (Hits S C E) X X

/-- Membership in the lifted relation. -/
theorem lift_iff {X : Z} : ZFSet.pair x y ∈ Lift S C E X ↔ x ∈ X ∧ y ∈ X ∧ Hits S C E x y := by
  rw [Lift, ZFSet.mem_pairSep]
  exact ⟨fun ⟨x', hx, y', hy, he, h⟩ ↦ by
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hx, hy, h⟩, fun ⟨hx, hy, h⟩ ↦ ⟨_, hx, _, hy, rfl, h⟩⟩

/-- The lifted relation is in the ground model. -/
theorem lift_mem {X : Z} (hS : S ∈ M) (hC : C ∈ M) (hE : E ∈ M) (hX : X ∈ M) :
    Lift S C E X ∈ M := by
  have ht : PureDelta0 (fun ρ : ℕ → Z ↦ ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 0)) ∈ ρ 10) := by
    refine (bex_ran 10 ((isPair 3 1 0).and (pair_mem 2 0 11))).of_iff fun ρ ↦ ?_
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨_, _, e, h⟩ ↦ e ▸ h, fun h ↦ ⟨_, mem_ran.mpr ⟨_, h⟩, rfl, h⟩⟩
  have hd : PureDelta0 (fun ρ : ℕ → Z ↦ Hits (ρ 2) (ρ 3) (ρ 4) (ρ 0) (ρ 1)) :=
    bex_pair 0 (bex_pair 3 (((subset 3 1).or (subset 1 3)).and (bex 6
      ((subset 2 0).and (bex 8 (ht.and (mem 4 0)))))))
  exact pairSep_mem ((hd.toDefinable2 [S, C, E] (by simp [hS, hC, hE])).of_iff
    fun _ _ ↦ Iff.rfl) hX hX

end TopologyByExample.Forcing.Incidence
