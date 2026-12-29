/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.Punctures.Trace
public import TopologyByExample.Theorems.UniverseProperties.Punctures.Color

/-!
# Reducing failed separation to overlaps with fixed tests

Choose one upper test at every point which sees all earlier members of a
base. Given any proposed neighborhoods and cutoffs, shrink each neighborhood
to see the test at its cutoff and split into countably many classes. Within
a class, each point sees a basic neighborhood of each predecessor. Thus an
overlap within that class can be witnessed on the test of the later point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures

open Set Filter Cardinal Topology

open OrdinalCombinatorics

variable {I J Γ X : Type} [TopologicalSpace X] {e : X → Γ → ℝ}

/-- A fixed test detects all approaches through a countable family of sets. -/
theorem exists_test (he : IsEmbedding e) (hs : ∀ x, {i | e x i ≠ 0}.Countable)
    (t : X) {B : Set X} (hk : IsCompact B) (hb : B ∈ 𝓝 t) [NormalSpace ↥(B \ {t})]
    [Countable J] (V : J → Set X) :
    ∃ T : Test t, ∀ n, ∃ W ∈ 𝓝 t, ∀ j, t ∉ V j → (V j ∩ W).Nonempty →
      ∃ x ∈ V j, x ∈ B ∧ x ∈ T.sets n := by
  obtain ⟨P, f, hp, ht, hf, hv⟩ := exists_trace he hs t V
  obtain ⟨T, hT⟩ := exists_test_of_trace hk hp f ht hf
  refine ⟨T, fun n ↦ ?_⟩
  obtain ⟨W, hw, h⟩ := hv _ (inter_mem hb (hT n))
  refine ⟨W, hw, fun j hj h' ↦ ?_⟩
  obtain ⟨x, ⟨hx, hxb, hxt⟩, hxp⟩ := h j h'
  exact ⟨x, hx, hxb, hxt hxb hxp (fun he ↦ hj (he ▸ hx))⟩

/-- Failure of disjoint open separation in weight at most `ℵ₁` gives a family of
compact punctures with unavoidable overlaps against fixed tests. -/
theorem exists_meets [NormalSpace X] (he : IsEmbedding e)
    (hs : ∀ x, {i | e x i ≠ 0}.Countable) (V : OmegaOne → Set X)
    (hv : ∀ x, ∀ U ∈ 𝓝 x, ∃ a, V a ∈ 𝓝 x ∧ V a ⊆ U)
    {d : I → X} (hi : Function.Injective d) (hc : ∀ A, IsClosed (d '' A))
    (hcard : #I ≤ ℵ₁) {B : I → Set X} (hk : ∀ i, IsCompact (B i))
    (hb : ∀ i, B i ∈ 𝓝 (d i)) (ha : ∀ i j, i ≠ j → d j ∉ B i)
    (hN : ∀ i, NormalSpace ↥(B i \ {d i}))
    (hno : ¬∃ O : I → Set X, (∀ i, IsOpen (O i) ∧ d i ∈ O i) ∧
      Pairwise (fun i j ↦ Disjoint (O i) (O j))) :
    ∃ T, (Frame.mk d B T hi hc hcard hk).Meets := by
  obtain ⟨g⟩ : Nonempty (I ↪ OmegaOne) := by
    rw [← Cardinal.le_def]
    exact hcard.trans (by simp [Cardinal.mk_toType])
  have ht (j : I) : ∃ T : Test (d j), ∀ n, ∃ W ∈ 𝓝 (d j),
      ∀ a ≤ g j, d j ∉ V a → (V a ∩ W).Nonempty →
        ∃ x ∈ V a, x ∈ B j ∧ x ∈ T.sets n := by
    have : NormalSpace ↥(B j \ {d j}) := hN j
    have : Countable (Iic (g j)) := countable_Iic _
    obtain ⟨T, ht⟩ := exists_test he hs _ (hk j) (hb j) (fun a : Iic (g j) ↦ V a)
    refine ⟨T, fun n ↦ ?_⟩
    obtain ⟨W, hw, h⟩ := ht n
    exact ⟨W, hw, fun a ha ↦ h ⟨a, ha⟩⟩
  choose T ht using ht
  refine ⟨T, fun c p U hu ↦ ?_⟩
  choose W hw h using fun i ↦ ht i (p i)
  choose r hr hr' using fun i ↦ hv _ _ (inter_mem (hu i) (hb i))
  obtain ⟨q, hq⟩ := rank_color g r
  let C (i : I) := Nat.pair (c i) (q i)
  let A (i : I) := V (r i) ∩ W i
  obtain ⟨i, j, hij, heq, hmeet⟩ : ∃ i j, g i < g j ∧ C i = C j ∧
      (A i ∩ A j).Nonempty := by
    obtain ⟨i, j, hij, heq, hmeet⟩ := overlap hi hc hno C A (fun i ↦ inter_mem (hr i) (hw i))
    rcases lt_or_gt_of_ne (g.injective.ne hij) with h | h
    · exact ⟨i, j, h, heq, hmeet⟩
    exact ⟨j, i, h, heq.symm, by rwa [inter_comm]⟩
  have heq' : c i = c j ∧ q i = q j := by
    simpa [C] using congrArg Nat.unpair heq
  have hne := g.injective.ne_iff.mp hij.ne
  obtain ⟨x, hx, hxb, hxt⟩ := h j _ (hq i j hij heq'.2).le
    (fun h ↦ ha i j hne (hr' i h).2)
    (hmeet.mono (inter_subset_inter (inter_subset_left) (inter_subset_right)))
  exact ⟨i, j, hne, heq'.1, x, ⟨(hr' i hx).2, fun h ↦ ha j i hne.symm
    ((show x = d i from h) ▸ hxb)⟩, (hr' i hx).1, hxt⟩

end TopologyByExample.CoherentNormality.Punctures
