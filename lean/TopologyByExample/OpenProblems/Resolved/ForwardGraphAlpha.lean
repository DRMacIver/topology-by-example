/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.Resolved.ForwardGraph
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A locally arc connected space without the property α₁

Take the oriented graph with vertices `x`, `y j` and `p n m`, an edge from `x` to each `y j`, and
an edge from `y j` to `p n m` for `n < j ≤ m`. In the topology in which almost all edges starting
at a vertex are near this vertex, each sequence `p n` converges to `x`. A set that contains almost
all points of every sequence `p n` contains a set `{p n (φ n)}`, which is closed, and so it does not
converge to `x`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.ForwardGraph

/-- The vertices. -/
private inductive Vert : Type
  | x : Vert
  | y : ℕ → Vert
  | p : ℕ → ℕ → Vert

private instance : Countable Vert := by
  let f : Vert → Option (ℕ ⊕ ℕ × ℕ)
    | .x => none
    | .y j => some (.inl j)
    | .p n m => some (.inr (n, m))
  refine Function.Injective.countable (f := f) fun a b h ↦ ?_
  cases a <;> cases b <;> simp_all [f]

/-- The adjacency relation. -/
private def Adj : Vert → Vert → Prop
  | .x, .y _ => True
  | .y j, .p n m => n < j ∧ j ≤ m
  | _, _ => False

/-- The graph. -/
private def fan : Graph Vert where
  adj := Adj
  asymm u v h h' := by cases u <;> cases v <;> simp_all [Adj]
  isFiniteIn_of_finite v := by
    cases v with
    | x => exact finite_empty.subset fun u hu ↦ by cases u <;> exact hu
    | y j =>
      refine (finite_singleton Vert.x).subset fun u hu ↦ ?_
      cases u with
      | x => rfl
      | y => exact hu.elim
      | p => exact hu.elim
    | p n m =>
      refine ((finite_Iic m).image Vert.y).subset fun u hu ↦ ?_
      cases u with
      | x => exact hu.elim
      | y j => exact ⟨j, hu.2, rfl⟩
      | p => exact hu.elim

/-- The edges starting at the first vertex. -/
private def xy (j : ℕ) : Edge fan := ⟨(.x, .y j), trivial⟩

/-- The other edges. -/
private def yp (j n m : ℕ) (h : n < j ∧ j ≤ m) : Edge fan := ⟨(.y j, .p n m), h⟩

/-- The points of the sequences; the edge used starts at the vertex with the next index. -/
private def seq (n k : ℕ) : Space fan := pt (yp (n + 1) n (n + 1 + k) (by omega)) 1

private theorem seq_injective (n : ℕ) : Function.Injective (seq n) := fun k l h ↦ by
  rcases eq_of_one h with h | h
  · exact absurd h.1 (by simp)
  · have := (Vert.p.inj h.2).2
    omega

/-- The base point. -/
private def base : Space fan := pt (xy 0) 0

private theorem converges (n : ℕ) : Alpha.Converges base (range (seq n)) := by
  intro U hU
  obtain ⟨O, hOU, hO, hx⟩ := mem_nhds_iff.mp hU
  have h₁ := (isOpen_space.mp hO).2 (xy 0) hx
  have h₂ : {j | ¬ ∀ t, (pt (xy j) t : Space fan) ∈ O}.Finite :=
    (h₁.preimage (f := xy) fun i _ j _ h ↦ Vert.y.inj (congrArg (fun e : Edge fan ↦ e.val.2) h)
      ).subset fun j hj ↦ ⟨rfl, hj⟩
  obtain ⟨j, hj, hj'⟩ := (Ioi_infinite n).exists_notMem_finite h₂
  have hj₁ : (pt (xy j) 1 : Space fan) ∈ O := not_not.mp hj' 1
  have hnj : n < j := hj
  have hy : (pt (yp j n j ⟨hnj, le_rfl⟩) 0 : Space fan) ∈ O :=
    pt_one_eq_zero (e := xy j) (f := yp j n j ⟨hnj, le_rfl⟩) rfl ▸ hj₁
  have h₃ := (isOpen_space.mp hO).2 _ hy
  let e (k : ℕ) : Edge fan := yp j n (j + k) ⟨hnj, by omega⟩
  have h₄ : {k | ¬ ∀ t, (pt (e k) t : Space fan) ∈ O}.Finite :=
    (h₃.preimage (f := e) fun i _ j _ h ↦ by
      have := (Vert.p.inj (congrArg (fun e : Edge fan ↦ e.val.2) h)).2
      omega).subset fun k hk ↦ ⟨rfl, hk⟩
  refine (((h₄.image fun k ↦ j + k).union (finite_Iio (n + 1 + j))).image
    fun m ↦ seq n (m - (n + 1))).subset ?_
  rintro _ ⟨⟨k, rfl⟩, hk⟩
  refine ⟨n + 1 + k, ?_, by simp⟩
  by_cases hkj : n + 1 + k < n + 1 + j
  · exact Or.inr hkj
  · refine Or.inl ⟨n + 1 + k - j, fun h ↦ hk (hOU ?_), by simp; omega⟩
    have he : seq n k = pt (e (n + 1 + k - j)) 1 := pt_one_eq (by
      change Vert.p _ _ = Vert.p _ _
      congr 1
      omega)
    exact he ▸ h 1

private theorem not_alpha : ¬ Alpha.Space .one (Space fan) := by
  intro h
  obtain ⟨A, -, -, -, hA, hcap⟩ := h.out base (fun n ↦ range (seq n)) (fun n ↦ ⟨countable_range _,
    infinite_range_of_injective (seq_injective n), converges n⟩) fun h ↦ nomatch h
  have hk (n : ℕ) : ∃ k, seq n k ∈ A := by
    obtain ⟨_, ⟨k, rfl⟩, hk⟩ := (infinite_range_of_injective (seq_injective n)).exists_notMem_finite
      (show (range (seq n) \ A).Finite from hcap n)
    exact ⟨k, by_contra fun h ↦ hk ⟨⟨k, rfl⟩, h⟩⟩
  choose k hk using hk
  let F : Set (Space fan) := range fun n ↦ seq n (k n)
  -- the points of `F` lie on an edge only as final vertices
  have hF {e : Edge fan} {t : I} (h : (pt e t : Space fan) ∈ F) :
      t = 1 ∧ ∃ n, e.val.2 = .p n (n + 1 + k n) := by
    obtain ⟨n, hn⟩ := h
    rcases eq_of_one hn with h | h
    · have h₂ := e.property
      rw [h.2] at h₂
      exact h₂.elim
    · exact ⟨h.1, n, h.2⟩
  have hc : IsOpen Fᶜ := by
    refine isOpen_space.mpr ⟨fun e ↦ ?_, fun e he ↦ ?_⟩
    · suffices h : IsClosed {t : I | (pt e t : Space fan) ∈ F} from h.isOpen_compl
      exact ((finite_singleton 1).subset fun t ht ↦ (hF ht).1).isClosed
    · have hb (f : Edge fan) (hn : ¬ ∀ t, (pt f t : Space fan) ∈ Fᶜ) :
          ∃ n, f.val.2 = .p n (n + 1 + k n) := by
        obtain ⟨t, ht⟩ := not_forall.mp hn
        exact (hF (not_not.mp ht)).2
      rcases hu : e.val.1 with _ | j | ⟨n, m⟩
      · refine finite_empty.subset ?_
        rintro f ⟨hf, hn⟩
        obtain ⟨n, hn⟩ := hb f hn
        have := f.property
        rw [hf, hn] at this
        exact this
      · refine Finite.of_finite_image (f := fun f : Edge fan ↦ f.val.2)
          (((finite_Iio j).image fun n ↦ Vert.p n (n + 1 + k n)).subset ?_) ?_
        · rintro _ ⟨f, ⟨hf, hn⟩, rfl⟩
          obtain ⟨n, hn⟩ := hb f hn
          have := f.property
          rw [hf, hn] at this
          exact ⟨n, this.1, hn.symm⟩
        · exact fun f hf g hg h ↦ Subtype.ext (Prod.ext (hf.1.trans hg.1.symm) h)
      · have := e.property
        rw [hu] at this
        exact this.elim
  have hx : base ∈ Fᶜ := fun h ↦ absurd (hF h).1 (by simp)
  have hmem (n : ℕ) : seq n (k n) ∈ A \ Fᶜ := ⟨hk n, not_not.mpr (mem_range_self n)⟩
  refine infinite_of_injective_forall_mem (fun n m h ↦ ?_) hmem (hA Fᶜ (hc.mem_nhds hx))
  rcases eq_of_one h with h | h
  · exact absurd h.1 (by simp)
  · exact (Vert.p.inj h.2).1.symm

/-- TBE-OP-11419 holds: a locally arc connected weakly first countable space need not have the
property `α₁`. -/
theorem op11419 : FrontierMined.RankedTriple0669 :=
  ⟨Space fan, inferInstance, not_alpha, locallyArcConnected, weak⟩

end TopologyByExample.OpenProblems.Resolved.ForwardGraph
