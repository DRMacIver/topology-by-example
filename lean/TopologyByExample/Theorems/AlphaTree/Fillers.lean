/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTree.Selection
public import TopologyByExample.Theorems.AlphaRowIdeals
public import TopologyByExample.Theorems.AlphaSequenceCodes
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Coding a tree of bits by an injective sequence

Assign a distinct first-level edge to every occurrence of a zero and
to both choices on the first level. This keeps all output points
distinct. The selected edges below the first level are unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Obstruction

variable {X : Type*} [TopologicalSpace X] {x : X} {t : Edge → X}

private theorem subset_with_first (h : ReadsTrees x t) {U V : Set Edge}
    (hs : ∀ e, e.1 ≠ [] → e ∈ U → e ∈ V) (hv : Converges x (t '' V)) :
    Converges x (t '' U) := by
  refine (hv.union (h.levels 0)).subset ?_
  rintro _ ⟨e, he, rfl⟩
  by_cases h0 : e.1 = []
  · exact .inr ⟨e, show e.1.length ≤ 0 by rw [h0]; exact le_rfl, rfl⟩
  exact .inl ⟨e, hs _ h0 he, rfl⟩

/-- Selection of first-level edges has no effect on convergence. -/
theorem ReadsTrees.change_first (h : ReadsTrees x t) {U V : Set Edge}
    (hs : ∀ e, e.1 ≠ [] → (e ∈ U ↔ e ∈ V)) :
    Converges x (t '' U) ↔ Converges x (t '' V) :=
  ⟨subset_with_first h fun e he ↦ (hs e he).mpr, subset_with_first h fun e he ↦ (hs e he).mp⟩

private theorem fillers :
    ∃ j : Edge × Bool → Edge, Injective j ∧
      ∀ (w : Edge → Bool) e, e.1 ≠ [] →
        (e ∈ range (fun d ↦ j (d, w d)) ↔ w e = true) := by
  obtain ⟨c, hc⟩ := Countable.exists_injective_nat (Edge × Bool)
  let j (p : Edge × Bool) := if p.2 = true ∧ p.1.1 ≠ [] then p.1 else ([], c p)
  refine ⟨j, ?_, ?_⟩
  · intro p q he
    unfold j at he
    split at he <;> rename_i hp <;> split at he <;> rename_i hq
    · exact Prod.ext he (hp.1.trans hq.1.symm)
    · exact (hp.2 (congr_arg Prod.fst he)).elim
    · exact (hq.2 (congr_arg Prod.fst he.symm)).elim
    exact hc (Prod.mk.inj he).2
  intro w e he
  constructor
  · rintro ⟨d, hd⟩
    change j (d, w d) = e at hd
    unfold j at hd
    split at hd
    · rename_i h
      exact hd ▸ h.1
    exact (he (congr_arg Prod.fst hd.symm)).elim
  intro hw
  exact ⟨e, ite_eq_left ⟨hw, he⟩⟩

private theorem tendsto_iff {u : ℕ → X} (hu : Injective u) :
    Tendsto u atTop (𝓝 x) ↔ Converges x (range u) := by
  refine ⟨converges_range_of_tendsto, fun h ↦ tendsto_def.mpr fun V hv ↦ ?_⟩
  rw [← Nat.cofinite_eq_atTop]
  refine mem_cofinite.mpr ((h V hv).of_injOn (f := u) ?_ hu.injOn)
  exact fun n hn ↦ ⟨mem_range_self n, hn⟩

variable {f : ℕ → X} {i : Edge → ℕ}

/-- The bit cube embeds into the space of sequences of indices so that
each sequence has injective image in X and converges precisely when the
selected labels do. -/
theorem ReadsTrees.sequence (h : ReadsTrees x (f ∘ i)) (hi : Injective (f ∘ i)) :
    ∃ u : (Edge → Bool) → ℕ → ℕ, IsEmbedding u ∧ (∀ w, Injective (f ∘ u w)) ∧
      ∀ w, u w ∈ convergentSequences x f ↔ Converges x ((f ∘ i) '' {e | w e = true}) := by
  obtain ⟨j, hj, he⟩ := fillers
  obtain ⟨b⟩ : Nonempty (ℕ ≃ Edge) := nonempty_equiv_of_countable
  let r (w : Edge → Bool) (e) := j (e, w e)
  let u (w) := i ∘ r w ∘ b
  have hc : Continuous u := by
    refine continuous_pi fun n ↦ ?_
    exact (continuous_of_discreteTopology (f := fun d ↦ i (j (b n, d)))).comp
      (continuous_apply (b n))
  have hu : Injective u := by
    intro v w hvw
    funext e
    obtain ⟨n, rfl⟩ := b.surjective e
    have hj' : (b n, v (b n)) = (b n, w (b n)) :=
      hj (hi (congr_arg f (congr_fun hvw n)))
    exact (Prod.mk.inj hj').2
  have hd (w) : Injective (f ∘ u w) := by
    intro n m hnm
    exact b.injective (Prod.mk.inj (hj (hi hnm))).1
  refine ⟨u, (hc.isClosedEmbedding hu).isEmbedding, hd, fun w ↦ ?_⟩
  change Tendsto (f ∘ u w) atTop (𝓝 x) ↔ _
  have hr : range (f ∘ u w) = (f ∘ i) '' range (r w) := by
    rw [← range_comp, ← b.surjective.range_comp ((f ∘ i) ∘ r w)]
    rfl
  rw [tendsto_iff (hd w), hr]
  exact h.change_first (he w)

end TopologyByExample.Alpha.Obstruction
