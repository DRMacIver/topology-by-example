/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LineBooks
public import TopologyByExample.OpenProblems.Resolved.Separation
import TopologyByExample.OpenProblems.Resolved.LineProducts
import all TopologyByExample.OpenProblems.Resolved.Separation
import all TopologyByExample.OpenProblems.Resolved.GenericPoints
import all TopologyByExample.OpenProblems.Resolved.NoIrreducible
import all TopologyByExample.OpenProblems.Resolved.ExplicitCells
import all TopologyByExample.OpenProblems.Resolved.FanCover
import all TopologyByExample.OpenProblems.Resolved.Transfer
import all TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import Mathlib.Tactic

/-!
# Triples with a fixed vertex

Let `Φ` be a homeomorphism of `F_3(X)` onto `F_3(Y)` for dendrites `X` and `Y`. We compare the
two-dimensional books near a set `A` and its image. If a set `B` near `A` in a union of finite fans
consists of a vertex and at most two other points and if its image has three elements, then the
image contains not exactly one vertex of `Φ A` (`eventually_not_single`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval Metric
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {m n c d : ℕ}

/-- A dendrite has only countably many vertices of simple triods. -/
public theorem countable_isVertex (hX : DendriteSpace X) : {v : X | IsVertex v}.Countable := by
  have := hX.1
  have := hX.2.1
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  let := metrizableSpaceMetric X
  obtain ⟨S, hS, hSd⟩ := exists_countable_dense X
  have h1 : {v : X | IsVertex v} ⊆ ⋃ a ∈ S, ⋃ b ∈ S,
      {v | IsVertex v ∧ v ∈ arcHull a b ∧ a ≠ b} := by
    intro v hv
    obtain ⟨k, ℓ, h, -⟩ := exists_fanSystem_arcs (c := 1) hX (x := fun _ ↦ v)
      (fun i j _ ↦ Subsingleton.elim i j) (fun _ ↦ IsVertex.isMiddle hv) (E := ∅) finite_empty
    have hk := h.three 0 hv
    have hne : ∀ i, ℓ 0 i 1 ≠ v := fun i hi ↦
      one_ne_zero ((h.fan 0).inj i i 1 0 zero_le_one le_rfl (hi.trans ((h.fan 0).zero i).symm)).1
    have hd : ∀ i, ∃ a ∈ S, v ∉ arcHull (ℓ 0 i 1) a := fun i ↦ by
      obtain ⟨a, ha, haS⟩ := hSd.exists_mem_open (isOpen_side hX v (ℓ 0 i 1))
        ⟨ℓ 0 i 1, by rw [mem_ofPred_eq, arcHull_self]; exact fun h ↦ hne i h.symm⟩
      exact ⟨a, ha, haS⟩
    obtain ⟨a, haS, ha⟩ := hd ⟨0, by omega⟩
    obtain ⟨b, hbS, hb⟩ := hd ⟨1, by omega⟩
    have h2 : v ∈ arcHull a b := by
      by_contra h3
      refine not_mem_arcHull_trans hX (not_mem_arcHull_trans hX ha h3)
        (by rw [arcHull_comm]; exact hb) ((h.fan 0).mem_arcHull hX ?_ zero_le_one zero_le_one)
      exact fun h4 ↦ zero_ne_one (congrArg Fin.val h4)
    refine mem_iUnion₂.2 ⟨a, haS, mem_iUnion₂.2 ⟨b, hbS, hv, h2, fun hab ↦ ha ?_⟩⟩
    rw [← hab, arcHull_self] at h2
    rw [mem_singleton_iff.1 h2]
    exact right_mem_arcHull _ _
  refine Countable.mono h1 (hS.biUnion fun a _ ↦ hS.biUnion fun b _ ↦ ?_)
  by_cases hab : a = b
  · exact countable_empty.mono fun v hv ↦ (hv.2.2 hab).elim
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path a b hab
  refine ((countable_vertices hX p hp).image p).mono ?_
  rintro v ⟨hv, hv', -⟩
  rw [← range_eq_arcHull hX.2.2.2.2 p hp] at hv'
  obtain ⟨t, rfl⟩ := hv'
  exact ⟨t, hv, rfl⟩

/-- The points of a set near the centres have small parameters. -/
theorem IsFanSystem.eventually_lt {k : Fin c → ℕ} {ℓ : ∀ j, Fin (k j) → ℝ → X}
    {x : Fin c → X} (h : IsFanSystem ℓ x) {A : SymmetricProductSpace X n} (hA : pts A = range x)
    {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ B in 𝓝 A, ∀ j i t, 0 ≤ t → ℓ j i t ∈ pts B → t < ε := by
  obtain ⟨U, hU, hℓU, hd⟩ := h.sep
  choose N hN hNo hxN using fun j ↦ _root_.mem_nhds_iff.1 ((h.fan j).near ε hε)
  have h1 : pts A ⊆ ⋃ j, N j ∩ U j := by
    rw [hA]
    rintro _ ⟨j, rfl⟩
    exact mem_iUnion.2 ⟨j, hxN j,
      (h.fan j).zero ⟨0, by have := h.two j; omega⟩ ▸ hℓU j _ 0⟩
  filter_upwards [(isOpen_subset (isOpen_iUnion fun j ↦ (hNo j).inter (hU j))).mem_nhds h1]
    with B hB j i t ht hy
  obtain ⟨j', hj', hjU⟩ := mem_iUnion.1 (hB hy)
  have hjj : j' = j := by
    by_contra hjj
    exact disjoint_left.1 (hd j' j hjj) hjU (hℓU j i t)
  subst hjj
  exact hN j' hj' i t ht rfl

/-- The elements of a finite set in the form of a finite sequence. -/
theorem exists_enum {F : Type} {s : Set F} (hs : s.Finite) :
    ∃ y : Fin s.ncard → F, Function.Injective y ∧ range y = s := by
  have := hs.to_subtype
  have e := Finite.equivFinOfCardEq (α := s) (n := s.ncard) rfl
  exact ⟨fun i ↦ e.symm i, Subtype.val_injective.comp e.symm.injective, by
    rw [range_comp' Subtype.val e.symm, e.symm.range_eq_univ, image_univ, Subtype.range_coe]⟩

/-- If the image of a set of the form `{r, b, u}`, where `b` is a vertex, has three elements, then
it contains not exactly one vertex of the image of the centre. -/
theorem eventually_not_single (hX : DendriteSpace X) (hY : DendriteSpace Y)
    (Φ : SymmetricProductSpace X 3 ≃ₜ SymmetricProductSpace Y 3)
    {k : Fin c → ℕ} {ℓ : ∀ j, Fin (k j) → ℝ → X} {x : Fin c → X} (h : IsFanSystem ℓ x)
    {A : SymmetricProductSpace X 3} (hA : pts A = range x) (hc : IsLarge c 3) :
    ∀ᶠ B in 𝓝 A, pts B ⊆ ⋃ j, legs (ℓ j) → ∀ j₁ j₀ j₂ u, IsVertex (x j₁) → IsVertex (x j₀) →
      j₂ ≠ j₁ → j₂ ≠ j₀ → u ∈ legs (ℓ j₂) → pts B = {x j₁, x j₀, u} → (pts (Φ B)).ncard = 3 →
        ∀ a ∈ pts (Φ A), IsVertex a → a ∈ pts (Φ B) →
          ∃ a' ∈ pts (Φ A), IsVertex a' ∧ a' ∈ pts (Φ B) ∧ a' ≠ a := by
  have := hX.1
  have := hX.2.1
  have := hY.1
  have := hY.2.1
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric Y
  obtain ⟨y, hyi, hy⟩ := exists_enum (pts_finite (Φ A))
  obtain ⟨k', ℓ', h', h1⟩ := exists_image_fans hY Φ h hA hc hyi hy
  have hΦ : Tendsto Φ (𝓝 A) (𝓝 (Φ A)) := Φ.continuous.tendsto A
  filter_upwards [(h1.and ((eventually_vertex (m := 2) lineEmbeds_two hY Φ h hA hc).and
    (hΦ.eventually (h'.eventually_shortLegs hy.symm)))).eventually_nhds]
    with B hB hBℓ j₁ j₀ j₂ u hv₁ hv₀ hj₁ hj₀ hu hBu hBn a ha hav haB
  by_contra hcon
  push Not at hcon
  have h3 : ∀ᶠ C in 𝓝 B, ∀ v ∈ {v ∈ pts (Φ A) | IsVertex v ∧ v ≠ a}, v ∉ pts (Φ C) := by
    refine (eventually_all_finite ((pts_finite (Φ A)).subset (sep_subset _ _))).2 fun v hv ↦ ?_
    have h4 : IsOpen {C : SymmetricProductSpace Y 3 | pts C ⊆ {v}ᶜ} :=
      isOpen_subset isOpen_compl_singleton
    filter_upwards [(h4.preimage Φ.continuous).mem_nhds
      (show pts (Φ B) ⊆ {v}ᶜ from fun z hz hzv ↦
        hv.2.2 (hcon v hv.1 hv.2.1 (hzv ▸ hz)))] with C hC hvC
    exact hC hvC rfl
  have h5 := (isBookCenter_triple h hv₀ hj₁ hj₀ hu hBu).inter_nhds (inter_mem hB h3)
  have h6 := h5.map (ψ := Φ) Φ.continuous.continuousOn Φ.injective.injOn
  -- the other two elements of the image
  have h7 : (pts (Φ B) \ {a}).ncard = 2 := by
    rw [ncard_sdiff_singleton_of_mem haB, hBn]
  obtain ⟨u₁, u₂, hu₁₂, hu'⟩ := ncard_eq_two.1 h7
  have hmem : ∀ i, (![u₁, u₂] : Fin 2 → Y) i ∈ pts (Φ B) \ {a} := fun i ↦ by
    rw [hu']
    fin_cases i
    · exact Or.inl rfl
    · exact Or.inr rfl
  have hshort : pts (Φ B) ⊆ shortLegs ℓ' := by
    have h8 := hB.self_of_nhds
    exact h8.2.2 (h8.1 hBℓ)
  refine not_isBookCenter_fixed (m := 1) h' le_rfl (u := ![u₁, u₂]) (fun i j hij ↦ ?_)
    (fun i ↦ (hmem i).2) (fun i ↦ hshort (hmem i).1) (fun i j hj hji ↦ ?_) (r := a) ?_
    (h6.mono ?_)
  · fin_cases i <;> fin_cases j
    · rfl
    · exact (hu₁₂ hij).elim
    · exact (hu₁₂ hij.symm).elim
    · rfl
  · refine (hmem i).2 (hcon _ (hji ▸ hy ▸ mem_range_self j) (hji ▸ hj) (hmem i).1)
  · simp only [Matrix.range_cons, Matrix.range_empty, union_empty]
    rw [show ({u₁} ∪ {u₂} : Set Y) = {u₁, u₂} from rfl, ← hu', insert_sdiff_singleton,
      insert_eq_of_mem haB]
  · rintro _ ⟨C, ⟨⟨hC1, hC2⟩, ⟨hC3, hC4, hC5⟩, hC6⟩, rfl⟩
    refine ⟨?_, fun z hz ↦ ?_, pts_ncard _⟩
    · obtain ⟨v, hv, hvv, hvC⟩ := hC4 hC2 j₁ hv₁ hC1
      by_contra hne
      exact hC6 v ⟨hv, hvv, fun hva ↦ hne (hva ▸ hvC)⟩ hvC
    · obtain ⟨j, i, t, ht, ht1, rfl⟩ := hC5 (hC3 hC2) hz
      exact ⟨j, i, t, ht, ht1.le, rfl⟩

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
