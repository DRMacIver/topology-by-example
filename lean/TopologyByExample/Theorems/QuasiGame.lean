/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiBase

/-!
# Countably many covers from a convergent strategy

At depth n decide whether to intersect the current open set with basic
open n. Each possible basic refinement of a reply needs just one
representative marked point. A sequence eventually choosing a member of
each relevant cover can follow a branch, and convergence of play realizes
precisely its eventual basic neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

namespace QuasiGame

variable {X : Type*}


private structure Node (X : Type*) (n : ℕ) where
  hist : Fin n → X × Set X
  region : Set X

variable (B : ℕ → Set X) (V : (m : ℕ) → (Fin m → X × Set X) → X × Set X → Set X) {n : ℕ}

private def move (s : Node X n) (b : Bool) :=
  if b then s.region ∩ B n else s.region

private def cover (s : Node X n) (b : Bool) : Set ℕ :=
  {k | ∃ x ∈ move B s b, B k ⊆ V n s.hist (x, move B s b)}

variable [Nonempty X]

private noncomputable def mark (s : Node X n) (b : Bool) (k : ℕ) : X := by
  classical
  exact if h : k ∈ cover B V s b then Classical.choose
    (show ∃ x ∈ move B s b, B k ⊆ V n s.hist (x, move B s b) from h)
  else Classical.arbitrary X

private theorem mark_spec (s : Node X n) (b : Bool) (k : ℕ)
    (hk : k ∈ cover B V s b) :
    mark B V s b k ∈ move B s b ∧
      B k ⊆ V n s.hist (mark B V s b k, move B s b) := by
  unfold mark
  rw [dite_eq_left hk]
  exact Classical.choose_spec (show ∃ x ∈ move B s b,
    B k ⊆ V n s.hist (x, move B s b) from hk)

private abbrev Code := Bool × ℕ

private noncomputable def child (s : Node X n) (c : Code) : Node X (n + 1) :=
  ⟨Fin.snoc (α := fun _ ↦ X × Set X) s.hist
    (mark B V s c.1 c.2, move B s c.1), B c.2⟩

private noncomputable def node : (m : ℕ) → (Fin m → Code) → Node X m
  | 0, _ => ⟨Fin.elim0, univ⟩
  | m + 1, t => child B V (node m (Fin.init t)) (t (Fin.last m))

private theorem node_snoc (t : Fin n → Code) (c : Code) :
    node B V (n + 1) (Fin.snoc (α := fun _ ↦ Code) t c) =
      child B V (node B V n t) c := by
  rw [node, Fin.snoc_last]
  have e : Fin.init (Fin.snoc (α := fun _ ↦ Code) t c) = t := by
    funext i
    exact Fin.snoc_castSucc _ _ _
  rw [e]

private abbrev Index := Σ m : ℕ, (Fin m → Code) × Bool

private noncomputable def covers (i : Index) : Set ℕ :=
  cover B V (node B V i.1 i.2.1) i.2.2

variable [TopologicalSpace X]

private def Good (u : ℕ → X) (s : Node X n) : Prop :=
  IsOpen s.region ∧ ∀ᶠ i in atTop, u i ∈ s.region

private theorem step (hb : IsTopologicalBasis (range B))
    (hv : ∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2)
    (u : ℕ → X)
    (hc : ∀ i, (∀ᶠ j in atTop, ∃ k ∈ covers B V i, u j ∈ B k) →
      ∃ k ∈ covers B V i, ∀ᶠ j in atTop, u j ∈ B k)
    (t : Fin n → Code) (ht : Good u (node B V n t)) :
    ∃ c : Code, let s := node B V n t
                let p := (mark B V s c.1 c.2, move B s c.1)
                p.2 ∈ 𝓝 p.1 ∧ B c.2 ⊆ V n s.hist p ∧
                Good u (child B V s c) ∧ p.2 ⊆ s.region ∧
                (∀ᶠ j in atTop, u j ∈ p.2) ∧
                ((∀ᶠ j in atTop, u j ∈ B n) → p.2 ⊆ B n) := by
  classical
  let s := node B V n t
  obtain ⟨b, ho, he, hs, hd⟩ : ∃ b : Bool, IsOpen (move B s b) ∧
      (∀ᶠ j in atTop, u j ∈ move B s b) ∧ move B s b ⊆ s.region ∧
      ((∀ᶠ j in atTop, u j ∈ B n) → move B s b ⊆ B n) := by
    by_cases h : ∀ᶠ j in atTop, u j ∈ B n
    · exact ⟨true, ht.1.inter (hb.isOpen (mem_range_self n)), ht.2.and h,
        inter_subset_left, fun _ ↦ inter_subset_right⟩
    · exact ⟨false, ht.1, ht.2, Subset.rfl, fun hh ↦ (h hh).elim⟩
  obtain ⟨k, hk, hu⟩ := hc ⟨n, t, b⟩ (he.mono fun j hj ↦ by
    obtain ⟨_, ⟨k, rfl⟩, hm, hi⟩ := hb.mem_nhds_iff.mp
      (hv n s.hist (u j, move B s b) (ho.mem_nhds hj)).1
    exact ⟨k, ⟨u j, hj, hi⟩, hm⟩)
  obtain ⟨hx, hr⟩ := mark_spec B V s b k hk
  exact ⟨(b, k), ho.mem_nhds hx, hr, ⟨hb.isOpen (mem_range_self k), hu⟩, hs, he, hd⟩

private theorem realize (hb : IsTopologicalBasis (range B))
    (hv : ∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2)
    (hw : ∀ p : ℕ → X × Set X, (∀ n, (p n).2 ∈ 𝓝 (p n).1) →
      (∀ n, (p (n + 1)).2 ⊆ V n (fun i ↦ p i) (p n)) →
      ∃ x, (∀ n, x ∈ (p n).2) ∧ ∀ U ∈ 𝓝 x, ∃ n, (p n).2 ⊆ U)
    (u : ℕ → X)
    (hc : ∀ i, (∀ᶠ j in atTop, ∃ k ∈ covers B V i, u j ∈ B k) →
      ∃ k ∈ covers B V i, ∀ᶠ j in atTop, u j ∈ B k) :
    ∃ x, ∀ k, x ∈ B k ↔ ∀ᶠ j in atTop, u j ∈ B k := by
  let Path (m : ℕ) := {t : Fin m → Code // Good u (node B V m t)}
  have hs (m : ℕ) (t : Path m) := step B V hb hv u hc t.val t.property
  choose code H using hs
  let nextPath (m : ℕ) (t : Path m) : Path (m + 1) :=
    ⟨Fin.snoc (α := fun _ ↦ Code) t.val (code m t), by
      rw [node_snoc]
      exact (H m t).2.2.1⟩
  let t : (m : ℕ) → Path m := Nat.rec (motive := Path)
    ⟨Fin.elim0, isOpen_univ, Eventually.of_forall fun _ ↦ mem_univ _⟩ nextPath
  let s (m : ℕ) := node B V m (t m).val
  let c (m : ℕ) := code m (t m)
  let p (m : ℕ) := (mark B V (s m) (c m).1 (c m).2, move B (s m) (c m).1)
  have eq (m) : s (m + 1) = child B V (s m) (c m) := node_snoc B V (t m).val (c m)
  have hist (m) : (s m).hist = fun i : Fin m ↦ p i.val := by
    induction m with
    | zero => exact funext fun i ↦ Fin.elim0 i
    | succ m ih =>
      rw [eq]
      change Fin.snoc (α := fun _ ↦ X × Set X) (s m).hist (p m) = _
      funext i
      refine Fin.lastCases ?_ (fun j ↦ ?_) i
      · rw [Fin.snoc_last]
        rfl
      · rw [Fin.snoc_castSucc, ih]
        rfl
  have legal (m) : (p (m + 1)).2 ⊆ V m (fun i ↦ p i) (p m) := by
    rw [← hist]
    apply Subset.trans _ (H m (t m)).2.1
    have sub : (p (m + 1)).2 ⊆ (s (m + 1)).region := (H _ (t (m + 1))).2.2.2.1
    rw [eq] at sub
    exact sub
  obtain ⟨x, hx, hlim⟩ := hw p (fun m ↦ (H m (t m)).1) legal
  refine ⟨x, fun k ↦ ⟨fun hk ↦ ?_, fun hk ↦ (H k (t k)).2.2.2.2.2 hk (hx k)⟩⟩
  obtain ⟨m, hm⟩ := hlim _ ((hb.isOpen (mem_range_self k)).mem_nhds hk)
  exact (H m (t m)).2.2.2.2.1.mono fun _ h ↦ hm h

end QuasiGame

open QuasiGame

/-- A countable base and a convergent winning strategy give a Smyth-complete
quasi-metric on a Kolmogorov space. -/
public theorem quasiPolish_of_convergent {X : Type*} [TopologicalSpace X] [T0Space X]
    [SecondCountableTopology X] (h : ConvergentlyStronglyChoquetSpace X) :
    QuasiPolishSpace X := by
  refine ⟨inferInstance, ?_⟩
  rcases isEmpty_or_nonempty X with _ | _
  · obtain ⟨q⟩ := quasiMetrizable_of_secondCountable (X := X)
    exact ⟨q, fun u _ ↦ isEmptyElim (u 0)⟩
  obtain ⟨b, hc, _, hb⟩ := exists_countable_basis X
  obtain ⟨B, he⟩ := (hc.insert ∅).exists_eq_range (insert_nonempty _ _)
  have hb' : IsTopologicalBasis (range B) := he ▸ hb.insert_empty
  obtain ⟨V, hv, hw⟩ := h
  exact complete_of_covers B hb' (covers B V) fun u _ ↦ realize B V hb' hv hw u

end TopologyByExample
end
