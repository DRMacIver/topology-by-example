/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Cuts
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Recursion

/-!
# Gluing translates along their common initial parts

An edge belongs to the relation read at a given translate, except that
a loop at zero signals the empty order. A block is needed at height
`i` if changing just that block can affect an edge up to that height.
Discarding all other blocks preserves those edges. Only finitely many
flags have to be discarded.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit.Forest

open TransitiveModel FSFrame

variable {O C R g h a b i j x y k : ZFSet.{u}}

/-- Edges of the translate at `g`. -/
def Edge (R g x y : ZFSet.{u}) :=
  ZFSet.pair g (ZFSet.pair x y) ∈ R ∧ ZFSet.pair g (ZFSet.pair ∅ ∅) ∉ R

/-- Changing block `k` alone can affect some edge up to height `i`. -/
def Needed (O C R i k : ZFSet.{u}) :=
  ∃ a ∈ C, ∃ b ∈ C, Only O k a b ∧ ∃ y ∈ insert i i, ∃ x ∈ y,
    ¬ (Edge R a x y ↔ Edge R b x y)

/-- The flags on the blocks needed up to height `i`. -/
def trim (O C R i g : ZFSet.{u}) :=
  ZFSet.sep (fun z ↦ Needed O C R i (pairFst z)) g

theorem mem_trim : x ∈ trim O C R i g ↔ x ∈ g ∧ Needed O C R i (pairFst x) := ZFSet.mem_sep

theorem trim_subset (O C R i g : ZFSet.{u}) : trim O C R i g ⊆ g := ZFSet.sep_subset

theorem trim_empty (O C R i : ZFSet.{u}) : trim O C R i ∅ = ∅ :=
  ZFSet.ext fun _ ↦ iff_of_false (fun h ↦ ZFSet.notMem_empty _ (mem_trim.mp h).1)
    (ZFSet.notMem_empty _)

theorem trim_mem (hc : Blocks O C) (hg : g ∈ C) : trim O C R i g ∈ C :=
  hc.mem.mpr ⟨fun _ h ↦ (hc.mem.mp hg).1 ((mem_trim.mp h).1),
    (hc.mem.mp hg).2.subset fun _ h ↦ (mem_trim.mp h).1⟩

theorem trim_self (O C R i g : ZFSet.{u}) : trim O C R i (trim O C R i g) = trim O C R i g :=
  ZFSet.ext fun _ ↦ by simp only [mem_trim, and_assoc, and_self]

theorem trim_mix (O C R i g h : ZFSet.{u}) :
    trim O C R i (mix g h) = mix (trim O C R i g) (trim O C R i h) := by
  refine ZFSet.ext fun z ↦ ?_
  by_cases he : Needed O C R i (pairFst z) <;>
    simp only [mem_trim, mem_mix, he, and_false, and_true, iff_self, not_true_eq_false]

theorem trim_trim (hj : ZFSet.IsOrdinal j) (hij : i ∈ j) :
    trim O C R i (trim O C R j g) = trim O C R i g := by
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
  · obtain ⟨hz, hn⟩ := mem_trim.mp hz
    exact mem_trim.mpr ⟨(mem_trim.mp hz).1, hn⟩
  obtain ⟨hz, hn⟩ := mem_trim.mp hz
  refine mem_trim.mpr ⟨mem_trim.mpr ⟨hz, ?_⟩, hn⟩
  obtain ⟨a, ha, b, hb, hs, y, hy, h⟩ := hn
  have hyj : y ∈ j := (ZFSet.mem_insert_iff.mp hy).elim (fun e ↦ e ▸ hij)
    (hj.isTransitive _ hij ·)
  exact ⟨a, ha, b, hb, hs, y, ZFSet.mem_insert_of_mem _ hyj, h⟩

theorem trim_eq (hc : Blocks O C) (hg : g ∈ C) (hh : h ∈ C) (e : Only O k g h)
    (hk : ¬ Needed O C R i k) : trim O C R i g = trim O C R i h := by
  refine hc.ext (trim_mem hc hg) (trim_mem hc hh) fun j hj n hn ↦ ?_
  simp only [mem_trim, pairFst_pair]
  exact and_congr_left fun hu ↦ e j hj (fun he ↦ hk (he ▸ hu)) n hn

private theorem discard (hc : Blocks O C) (hy : y ∈ insert i i) (hx : x ∈ y)
    (s : Set ZFSet.{u}) (hs : s.Finite) :
    ∀ g ∈ C, (∀ z ∈ g, ¬ Needed O C R i (pairFst z) → z ∈ s) →
      (Edge R g x y ↔ Edge R (trim O C R i g) x y) := by
  induction s, hs using Set.Finite.induction_on with
  | empty =>
    intro g _ h
    have e : trim O C R i g = g := ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_trim.mp hz).1,
      fun hz ↦ mem_trim.mpr ⟨hz, Classical.byContradiction fun hn ↦ h z hz hn⟩⟩
    rw [e]
  | @insert z s _ _ ih =>
    intro g hg h
    by_cases hz : z ∈ g ∧ ¬ Needed O C R i (pairFst z)
    · obtain ⟨k, -, n, -, rfl⟩ := ZFSet.mem_prod.mp ((hc.mem.mp hg).1 hz.1)
      rw [pairFst_pair] at hz
      let d := ZFSet.sep (fun w ↦ w ≠ ZFSet.pair k n) g
      have hd : d ∈ C := hc.mem.mpr ⟨fun _ hw ↦ (hc.mem.mp hg).1 (ZFSet.mem_sep.mp hw).1,
        (hc.mem.mp hg).2.subset fun _ hw ↦ (ZFSet.mem_sep.mp hw).1⟩
      have e : Only O k g d := fun j _ hj m _ ↦ ⟨fun hw ↦ ZFSet.mem_sep.mpr
        ⟨hw, fun he ↦ hj (ZFSet.pair_inj.mp he).1⟩, fun hw ↦ (ZFSet.mem_sep.mp hw).1⟩
      rw [trim_eq hc hg hd e hz.2]
      exact Iff.trans (Classical.byContradiction fun hbad ↦
        hz.2 ⟨g, hg, d, hd, e, y, hy, x, hx, hbad⟩)
        (ih d hd fun w hw hwn ↦ by
          obtain ⟨hw, hne⟩ := ZFSet.mem_sep.mp hw
          exact (Set.mem_insert_iff.mp (h w hw hwn)).resolve_left hne)
    exact ih g hg fun w hw hn ↦ (Set.mem_insert_iff.mp (h w hw hn)).resolve_left
      fun e ↦ hz (e ▸ And.intro hw hn)

theorem edge_trim (hc : Blocks O C) (hg : g ∈ C) (hy : y ∈ insert i i) (hx : x ∈ y) :
    Edge R g x y ↔ Edge R (trim O C R i g) x y :=
  discard hc hy hx _ (hc.mem.mp hg).2 g hg fun _ hz _ ↦ hz

/-- The node at height `i` belongs to the branch of the node at height `j`. -/
def Below (O C R a i b j : ZFSet.{u}) :=
  i ∈ j ∧ Edge R b i j ∧ a = trim O C R i b

end TopologyByExample.Forcing.MixedTower.Orbit.Forest
