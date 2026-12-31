/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.LocalProperties
public import Mathlib.Topology.Spectral.Prespectral
import Mathlib.Topology.Compactness.LocallyFinite

/-!
# Branches on a common sequence

Each branch has two isolated points, joined by a pair of indistinguishable
vertices. One of the two points also has its own pair of vertices at which
the common sequence converges. A parameter controls whether the joining
vertices also see that sequence. On the sequence itself each consecutive
pair of points has a common specialization.

Each point has a countable basis of countable compact open neighbourhoods.
There are no closed points, and every continuous real function is constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SharedSequence

/-- The shared sequence and the two isolated points of each branch. -/
abbrev Index (I : Type) := ℕ ⊕ I × Bool

/-- Each isolated point has two specializations. -/
inductive Space (I : Type) (full : Bool)
  | pt (s : Index I)
  | joint (s : Index I) (b : Bool)

open Space

variable {I : Type} {full : Bool}

/-- The other point always included at a joint. -/
def other : Index I → Index I
  | .inl n => .inl (n + 1)
  | .inr (i, _) => .inr (i, true)

/-- Which joints are limits of the shared sequence? -/
def attached (full : Bool) : Index I → Prop
  | .inl _ => False
  | .inr (_, b) => b = true ∨ full = true

/-- The finite part of a neighbourhood of either joint. -/
def fixed (full : Bool) (s : Index I) : Set (Space I full) :=
  {pt s, pt (other s)} ∪ range (joint s)

/-- Include a tail of the shared sequence precisely at attached joints. -/
def block (full : Bool) (s : Index I) (k : ℕ) : Set (Space I full) :=
  fixed full s ∪ {x | attached full s ∧ ∃ n ≥ k, pt (.inl n) = x}

instance : Nontrivial (Space I full) :=
  ⟨pt (.inl 0), pt (.inl 1), fun h ↦ Nat.zero_ne_one (Sum.inl.inj (pt.inj h))⟩

theorem finite_fixed (full : Bool) (s : Index I) : (fixed full s).Finite :=
  (finite_singleton _ |>.insert _).union (finite_range _)

theorem antitone_block (full : Bool) (s : Index I) : Antitone (block full s) := by
  rintro k l h x (hx | ⟨ht, n, hn, rfl⟩)
  · exact Or.inl hx
  exact Or.inr ⟨ht, n, h.trans hn, rfl⟩

theorem joint_mem {s : Index I} {k : ℕ} {b : Bool} :
    joint s b ∈ block full s k := Or.inl (Or.inr (mem_range_self b))

theorem joint_mem_iff {s t : Index I} {k : ℕ} {b : Bool} :
    joint t b ∈ block full s k ↔ t = s := by
  cases b <;> simp [block, fixed]

instance : TopologicalSpace (Space I full) where
  IsOpen U := ∀ s b, joint s b ∈ U → ∃ k, block full s k ⊆ U
  isOpen_univ _ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ ha hb s b h := by
    obtain ⟨k, hk⟩ := ha s b h.1
    obtain ⟨l, hl⟩ := hb s b h.2
    exact ⟨max k l, subset_inter ((antitone_block _ _ (le_max_left _ _)).trans hk)
      ((antitone_block _ _ (le_max_right _ _)).trans hl)⟩
  isOpen_sUnion _ h s b hx := by
    obtain ⟨V, hv, hx⟩ := mem_sUnion.mp hx
    obtain ⟨k, hk⟩ := h V hv s b hx
    exact ⟨k, hk.trans (subset_sUnion_of_mem hv)⟩

theorem isOpen_pt (full : Bool) (s : Index I) : IsOpen ({pt s} : Set (Space I full)) := by
  intro t b h
  cases h

theorem isOpen_block (full : Bool) (s : Index I) (k : ℕ) : IsOpen (block full s k) := by
  intro t b h
  rw [joint_mem_iff.mp h]
  exact ⟨k, Subset.rfl⟩

theorem joint_basis (full : Bool) (s : Index I) (b : Bool) :
    (𝓝 (joint s b : Space I full)).HasBasis (fun _ : ℕ ↦ True) (block full s) := by
  refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
  · obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨k, hk⟩ := ho s b hx
    exact ⟨k, trivial, hk.trans hv⟩
  exact fun ⟨k, _, hk⟩ ↦ mem_of_superset ((isOpen_block _ _ k).mem_nhds joint_mem) hk

instance : FirstCountableTopology (Space I full) where
  nhds_generated_countable p := by
    cases p with
    | pt s =>
      rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (isOpen_pt full s)]
      infer_instance
    | joint s b => exact (joint_basis full s b).isCountablyGenerated

instance : LocallyCountableSpace (Space I full) where
  out := by
    rintro (s | ⟨s, b⟩)
    · exact ⟨_, (isOpen_pt full s).mem_nhds rfl, countable_singleton _⟩
    refine ⟨_, (isOpen_block full s 0).mem_nhds joint_mem, (finite_fixed _ _).countable.union ?_⟩
    refine (countable_range (fun n ↦ (pt (.inl n) : Space I full))).mono ?_
    rintro _ ⟨_, n, _, rfl⟩
    exact mem_range_self _

theorem tendsto_joint {s : Index I} (h : attached full s) (b : Bool) :
    Tendsto (fun n ↦ pt (.inl n)) atTop (𝓝 (joint s b : Space I full)) := by
  apply (joint_basis full s b).tendsto_right_iff.mpr
  intro k _
  exact eventually_atTop.mpr ⟨k, fun n hn ↦ Or.inr ⟨h, n, hn, rfl⟩⟩

theorem isCompact_block (full : Bool) (s : Index I) (k : ℕ) : IsCompact (block full s k) := by
  by_cases h : attached full s
  · have ht := (tendsto_joint h false).comp (tendsto_add_atTop_nat k)
    have he : block full s k =
        fixed full s ∪ insert (joint s false) (range fun n ↦ pt (.inl (n + k))) := by
      apply Subset.antisymm
      · rintro _ (hx | ⟨_, n, hn, rfl⟩)
        · exact Or.inl hx
        exact Or.inr (Or.inr ⟨n - k, by simp only [Nat.sub_add_cancel hn]⟩)
      rintro _ (hx | rfl | ⟨n, rfl⟩)
      · exact Or.inl hx
      · exact joint_mem
      exact Or.inr ⟨h, _, Nat.le_add_left _ _, rfl⟩
    rw [he]
    exact (finite_fixed _ _).isCompact.union ht.isCompact_insert_range
  simpa only [block, h, false_and, ofPred_false, union_empty] using
    (finite_fixed full s).isCompact

instance : PrespectralSpace (Space I full) where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
    rintro (s | ⟨s, b⟩) U hp ho
    · exact ⟨_, ⟨isOpen_pt full s, isCompact_singleton⟩, rfl, singleton_subset_iff.mpr hp⟩
    obtain ⟨k, hk⟩ := ho s b hp
    exact ⟨_, ⟨isOpen_block _ _ k, isCompact_block _ _ _⟩, joint_mem, hk⟩

theorem denseIsolatedPoints : DenseIsolatedPoints (Space I full) := by
  apply DenseIsolatedPoints.iff.mpr
  rintro U hu ⟨s | ⟨s, b⟩, h⟩
  · exact ⟨_, h, isOpen_pt _ _⟩
  obtain ⟨k, hk⟩ := hu s b h
  exact ⟨_, hk (Or.inl (Or.inl (Or.inl rfl))), isOpen_pt _ _⟩

theorem specializes_joint {s : Index I} {x : Space I full} (h : x ∈ fixed full s) (b : Bool) :
    x ⤳ joint s b := by
  apply specializes_iff_forall_open.mpr
  intro U hu hx
  obtain ⟨k, hk⟩ := hu s b hx
  exact hk (Or.inl h)

theorem not_hasClosedPoint : ¬ HasClosedPoint (Space I full) := by
  rintro ⟨x, hx⟩
  cases x with
  | pt s =>
    have h : (pt s : Space I full) ⤳ joint s false :=
      specializes_joint (Or.inl (Or.inl rfl)) _
    cases h.mem_closed hx (mem_singleton _)
  | joint s b =>
    have h : (joint s b : Space I full) ⤳ joint s (!b) :=
      specializes_joint (Or.inr (mem_range_self b)) _
    have he := (joint.inj (h.mem_closed hx (mem_singleton _) : joint s (!b) = joint s b)).2
    cases b <;> cases he

instance : StronglyConnectedSpace (Space I full) where
  apply_eq_apply f x y := by
    have hj (s : Index I) (b : Bool) : f (pt s) = f (joint s b) :=
      ((specializes_joint (Or.inl (Or.inl rfl)) b).map f.continuous).eq
    have ho (s : Index I) : f (pt (other s)) = f (pt s) :=
      ((specializes_joint (Or.inl (Or.inr rfl)) false).map f.continuous).eq.trans (hj s _).symm
    have hn (n : ℕ) : f (pt (.inl n)) = f (pt (.inl 0)) := by
      induction n with
      | zero => rfl
      | succ n ih => exact (ho (.inl n)).trans ih
    have he (s : Index I) : f (pt s) = f (pt (.inl 0)) := by
      rcases s with n | ⟨i, b⟩
      · exact hn n
      refine (ho (.inr (i, b))).symm.trans ((hj (.inr (i, true)) false).trans ?_)
      have ht := (f.continuous.tendsto _).comp
        (tendsto_joint (s := Sum.inr (i, true)) (full := full) (Or.inl rfl) false)
      exact tendsto_nhds_unique ht (tendsto_const_nhds.congr fun n ↦ (hn n).symm)
    have h (z : Space I full) : f z = f (pt (.inl 0)) := by
      cases z with
      | pt s => exact he s
      | joint s b => exact (hj s b).symm.trans (he s)
    exact (h x).trans (h y).symm

end TopologyByExample.SharedSequence
