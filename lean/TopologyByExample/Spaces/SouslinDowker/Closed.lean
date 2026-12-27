/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SouslinDowker.Topology
public import TopologyByExample.Spaces.SouslinDowker.Full
public import Mathlib.Topology.DiscreteSubset

/-!
# Closed sets on the countable stack of trees

On sufficiently high cones, any two disjoint closed sets occur in different cones.
Fullness supplies entire levels of each closed set, and horizontal convergence
propagates these levels to all higher ranks. The same argument shows that the bottom
rank cannot be covered by countably many discrete subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.SouslinDowker

namespace Point

variable {T : Tree} {A B : Set (Point T)} {n : ℕ} {x y : T.Node}

/-- The trace of a subset on one copy of the tree. -/
def traceAt (A : Set (Point T)) (n : ℕ) : Set T.Node := {x | (⟨x, n⟩ : Point T) ∈ A}

/-- Accumulation from below gives points of the trace in every neighbourhood. -/
theorem meets_trace (h : T.Accumulates y (traceAt A n)) (hl : IsSuccLimit (T.height y))
    {u : Set (Point T)} (ho : IsOpen u) (hm : (⟨y, n⟩ : Point T) ∈ u) :
    ∃ z, T.height z < T.height y ∧ (⟨z, n⟩ : Point T) ∈ u ∩ A := by
  obtain ⟨k, hk⟩ := ho _ hm
  obtain ⟨d, hd, hv⟩ := (valid (⟨y, n⟩ : Point T)).vertical k _ hl.bot_lt
  obtain ⟨z, hz, hp, hlt, hlt'⟩ := h d hd
  exact ⟨z, hlt', hk (hv z hp hlt), hz⟩

/-- A closed trace contains its vertical limits. -/
theorem mem_of_accumulates (hc : IsClosed A) (h : T.Accumulates y (traceAt A n))
    (hl : IsSuccLimit (T.height y)) : (⟨y, n⟩ : Point T) ∈ A := by
  by_contra hn
  obtain ⟨z, _, hz⟩ := meets_trace h hl hc.isOpen_compl hn
  exact hz.1 hz.2

/-- At a limit level above `x`, membership of every node in a closed trace at one rank
implies membership at all larger ranks. -/
theorem propagate (hc : IsClosed A) {b : OmegaOne} (hl : IsSuccLimit b)
    (hx : T.height x < b)
    (h : ∀ y, T.Prefix x y → T.height y = b → (⟨y, n⟩ : Point T) ∈ A)
    (m : ℕ) (hm : n ≤ m) :
    ∀ y, T.Prefix x y → T.height y = b → (⟨y, m⟩ : Point T) ∈ A := by
  induction m, hm using Nat.le_induction with
  | base => exact h
  | succ m _ ih =>
    intro y hxy hy
    by_contra hn
    let p : Point T := ⟨y, m + 1⟩
    have hmem : p ∈ Aᶜ ∩ cone x := ⟨hn, hxy, hx.trans_eq hy.symm⟩
    obtain ⟨k, hk⟩ := (hc.isOpen_compl.inter (open_cone x)) p hmem
    have hp : p.ht = b := hy
    obtain ⟨z, hz, hzk⟩ := (valid p).horizontal (hp.symm ▸ hl) k m rfl
    exact (hk hzk).1 (ih z (hk hzk).2.1 (hz.trans hp))

/-- Above a suitable level no strict cone meets both of two disjoint closed sets. -/
theorem separate_cones (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B) :
    ∃ a, ∀ x, T.height x = a → ∀ p ∈ A, p ∈ cone x → ∀ q ∈ B, q ∉ cone x := by
  let Q := fun i : Bool × ℕ ↦ traceAt (if i.1 then B else A) i.2
  obtain ⟨a, h⟩ := T.decide Q
  obtain ⟨b, hab, hl, hc⟩ := T.simultaneous Q a
  refine ⟨a, fun x hx p hp hpx q hq hqx ↦ ?_⟩
  have hh := hx.trans_lt hab
  obtain ⟨y, hy, hxy⟩ := T.normal x b hh.le
  have hpa := h x hx.ge (false, p.rank) ⟨p.node, hp, hpx.1⟩
  have hqb := h x hx.ge (true, q.rank) ⟨q.node, hq, hqx.1⟩
  have hA (z) (hz : T.Prefix x z) (he : T.height z = b) :
      (⟨z, p.rank⟩ : Point T) ∈ A :=
    mem_of_accumulates ha (hc x hx _ hpa z hz he) (he.symm ▸ hl)
  have hB (z) (hz : T.Prefix x z) (he : T.height z = b) :
      (⟨z, q.rank⟩ : Point T) ∈ B :=
    mem_of_accumulates hb (hc x hx _ hqb z hz he) (he.symm ▸ hl)
  exact disjoint_left.mp hd (propagate ha hl hh hA _ (le_max_left p.rank q.rank) y hxy hy)
    (propagate hb hl hh hB _ (le_max_right _ _) y hxy hy)

/-- This locally compact refinement retains branch convergence on the bottom copy.
In particular it is not a countable union of discrete spaces. -/
theorem not_sigma_discrete (T : Tree) :
    ¬∃ D : ℕ → Set (Point T), (∀ n, IsDiscrete (D n)) ∧ ⋃ n, D n = univ := by
  rintro ⟨D, hd, hu⟩
  let Q := fun n ↦ traceAt (D n) 0
  obtain ⟨a, h⟩ := T.decide Q
  obtain ⟨b, hab, hl, hc⟩ := T.simultaneous Q a
  obtain ⟨x, hx⟩ := T.onto a
  obtain ⟨y, hy, hxy⟩ := T.normal x b (hx.le.trans hab.le)
  let p : Point T := ⟨y, 0⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hu.symm ▸ mem_univ p : p ∈ ⋃ n, D n)
  have hf := h x hx.ge n ⟨y, hn, hxy⟩
  obtain ⟨u, ho, hU⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd n) p hn
  have hp : p ∈ u := (show p ∈ u ∩ D n from hU.symm ▸ mem_singleton _).1
  obtain ⟨z, hlt, hz⟩ := meets_trace (hc x hx n hf y hxy hy) (hy.symm ▸ hl) ho hp
  rw [hU, mem_singleton_iff] at hz
  exact hlt.ne (congrArg (fun t : Point T ↦ t.ht) hz)

end Point

end TopologyByExample.SouslinDowker
