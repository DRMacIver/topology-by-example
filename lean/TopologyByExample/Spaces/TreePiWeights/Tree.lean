/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TreePiWeights.Basic
public import TopologyByExample.Cardinals.TinyBundle001
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Theorems.SparseTwin009

/-!
# Topologies from varying ultrafilters on a countable tree

An assignment to the full set of labels determines a topology on the layer at zero. We use
the lower bound by the dominating number for arbitrary assignments extending the row filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.TreePiWeights

open Cardinal Kannan Cardinals Cardinals.Standard CardinalCharacteristics

/-- The ultrafilter selecting children of a given node on layer zero. -/
def children (v : ℕ → Ultrafilter D) (x : Node) : Filter D := v (label (0, x))

instance (v : ℕ → Ultrafilter D) (x : Node) : (children v x).NeBot := by
  unfold children
  infer_instance

/-- Openness at a node requires a large set of its immediate children. -/
@[instance_reducible] def treeTopology (v : ℕ → Ultrafilter D) : TopologicalSpace Node where
  IsOpen U := ∀ x ∈ U, ∀ᶠ d in children v x, d :: x ∈ U
  isOpen_univ _ _ := Eventually.of_forall (fun _ ↦ mem_univ _)
  isOpen_inter _ _ hs ht x hx := (hs x hx.1).and (ht x hx.2)
  isOpen_sUnion _ hs x hx := by
    obtain ⟨U, hu, hx⟩ := hx
    exact (hs U hu x hx).mono fun _ hd ↦ mem_sUnion.mpr ⟨U, hu, hd⟩

/-- The prescribed open sets determine the topology uniquely. -/
theorem admits_iff (κ : Cardinal.{0}) :
    AdmitsTreePiWeight κ ↔ ∃ v : ℕ → Ultrafilter D,
      (∀ n, (v n : Filter D) ≤ rows) ∧ RKIncomparable v ∧
        @piWeight Node (treeTopology v) = κ := by
  constructor
  · rintro ⟨v, hv, hr, t, ht, he⟩
    have heq : t = treeTopology v := TopologicalSpace.ext (funext fun _ ↦
      propext (ht _))
    exact ⟨v, hv, hr, heq ▸ he⟩
  rintro ⟨v, hv, hr, he⟩
  exact ⟨v, hv, hr, _, fun _ ↦ Iff.rfl, he⟩

variable {v : ℕ → Ultrafilter D}

/-- The root and all nodes reached by the given choices at successive edges. -/
def path (A : Node → Set D) : Node → Prop
  | [] => True
  | d :: x => d ∈ A x ∧ path A x

theorem path_open {A : Node → Set D} (h : ∀ x, A x ∈ children v x) :
    @IsOpen Node (treeTopology v) {x | path A x} := by
  intro x hx
  exact (show ∀ᶠ d in children v x, d ∈ A x from h x).mono fun _ hd ↦ ⟨hd, hx⟩

/-- A nonempty open set meets each sufficiently deep level. -/
theorem at_depth {U : Set Node} (ho : @IsOpen Node (treeTopology v) U)
    {x : Node} (hx : x ∈ U) {n : ℕ} (hn : x.length ≤ n) :
    ∃ y : Node, y ∈ U ∧ y.length = n := by
  induction n, hn using Nat.le_induction with
  | base => exact ⟨x, hx, rfl⟩
  | succ n _ ih =>
    obtain ⟨y, hy, he⟩ := ih
    obtain ⟨d, hd⟩ := (ho y hy).exists
    exact ⟨d :: y, hd, by simp [he]⟩

private def high (g : ℕ → ℕ) (x : Node) := {d : D | g x.length < d.1}

private theorem high_open (hv : ∀ n, (v n : Filter D) ≤ rows) (g : ℕ → ℕ) :
    @IsOpen Node (treeTopology v) {x | path (high g) x} := by
  apply path_open
  intro x
  apply hv
  exact mem_bind.mpr ⟨_, eventually_gt_atTop (g x.length), fun _ hn ↦
    mem_map.mpr (univ_mem' fun _ ↦ hn)⟩

private theorem exists_bound {U : Set Node} (ho : @IsOpen Node (treeTopology v) U)
    (hne : U.Nonempty) :
    ∃ f : ℕ → ℕ, ∀ g, U ⊆ {x | path (high g) x} → g ≤ᶠ[atTop] f := by
  obtain ⟨x, hx⟩ := hne
  have h (n : ℕ) : ∃ m : ℕ, ∀ g, U ⊆ {x | path (high g) x} → x.length ≤ n → g n ≤ m := by
    by_cases hn : x.length ≤ n
    · obtain ⟨y, hy, he⟩ := at_depth ho hx hn
      obtain ⟨d, hd⟩ := (ho y hy).exists
      refine ⟨d.1, fun g hs _ ↦ ?_⟩
      have hh : path (high g) (d :: y) := hs hd
      rw [← he]
      exact (show g y.length < d.1 from hh.1).le
    exact ⟨0, fun _ _ he ↦ (hn he).elim⟩
  choose f hf using h
  exact ⟨f, fun g hs ↦ (eventually_ge_atTop x.length).mono fun n hn ↦ hf n g hs hn⟩

/-- The row condition alone gives a lower bound by the dominating number. -/
theorem piWeight_lower (hv : ∀ n, (v n : Filter D) ≤ rows) :
    dominatingNumber ≤ @piWeight Node (treeTopology v) := by
  let : TopologicalSpace Node := treeTopology v
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := exists_piBase_mk_le_piWeight Node
  choose f hf using fun b : B ↦ exists_bound (ho _ b.property).1 (ho _ b.property).2
  refine le_trans (b := #(range f)) (IsDominating.dominatingNumber_le ?_) (mk_range_le.trans hb)
  intro g
  obtain ⟨b, hm, hs⟩ := hr _ (high_open hv g) ⟨[], trivial⟩
  exact ⟨_, mem_range_self ⟨b, hm⟩, hf ⟨b, hm⟩ g hs⟩

/-- Every tree topology has weight at most the continuum. -/
theorem weight_upper (v : ℕ → Ultrafilter D) :
    @weight Node (treeTopology v) ≤ 𝔠 := by
  let : TopologicalSpace Node := treeTopology v
  exact (weight_le_two_pow_card Node).trans_eq (by rw [card_eq_aleph0_iff.mpr inferInstance]; rfl)

end TopologyByExample.TreePiWeights
