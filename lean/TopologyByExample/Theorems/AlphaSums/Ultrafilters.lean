/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaUltrafilterTests
public import TopologyByExample.Theorems.AlphaTwoBisequential
import all TopologyByExample.Theorems.AlphaCountableTests
import all TopologyByExample.Theorems.AlphaTests
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Bisequentiality restricted to the convergent sets

Test ultrafilters each of whose members contains a converging row.
All pseudointersections on the support of a suitable decreasing sequence
in such an ultrafilter must converge. This suffices to paste together
countably many converging sets, one inside each member of the sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

open Tests

variable {X P : Type*} [TopologicalSpace X] {x : X} {D : Set X} {B : P → Set X}

/-- Every ultrafilter avoiding the orthogonal ideal admits a decreasing
sequence all of whose pseudointersections on D converge. -/
def BisequentialOn (x : X) (D : Set X) : Prop :=
  ∀ p : Ultrafilter X, (∀ U ∈ p, U ∉ testFamily x D) →
    ∃ V : ℕ → Set X, (∀ n, V n ∈ p) ∧ Antitone V ∧
      ∀ A ⊆ D, (∀ n, (A \ V n).Finite) → Converges x A

/-- Every ultrafilter under consideration converges. -/
theorem le_nhds_of_avoids {p : Ultrafilter X} (hp : ∀ U ∈ p, U ∉ testFamily x D) :
    (p : Filter X) ≤ 𝓝 x := by
  intro U hu
  by_contra hn
  exact hp _ (Ultrafilter.compl_mem_iff_notMem.mpr hn) fun _ _ ha ↦ ha U hu

/-- Bisequentiality implies this local condition on every support. -/
theorem Bisequential.on (h : Bisequential X) (x : X) (D : Set X) : BisequentialOn x D := by
  intro p hp
  obtain ⟨V, hv, hd, ht⟩ := h x p (le_nhds_of_avoids hp)
  refine ⟨V, hv, hd, fun A _ ha U hu ↦ ?_⟩
  obtain ⟨n, hn⟩ := ht U hu
  exact (ha n).subset (sdiff_subset_sdiff_right hn)

/-- A second countable, hereditarily Baire presentation by tests upgrades
α₄ on a support to the restricted ultrafilter criterion. -/
theorem TestedBy.bisequentialOn [TopologicalSpace P] [SecondCountableTopology P]
    (hb : TestedBy x D B) (ho : ∀ z ∈ D, IsOpen {q | z ∈ B q})
    (baire : ∀ K : Set P, IsClosed K → BaireSpace K) (h : SelectsOn .four x D) :
    BisequentialOn x D := by
  intro p hp
  obtain ⟨E, he, hc⟩ := h.cover_away hp baire B ho fun q A hd ha ↦ (hb A hd).mp ha q
  let V (n : ℕ) := ⋂ j ≤ n, (E j)ᶜ
  have hv (n) : V n ∈ p := (biInter_mem (finite_Iic n)).mpr fun j _ ↦
    Ultrafilter.compl_mem_iff_notMem.mpr (he j)
  have hd : Antitone V := fun _ _ h _ hy ↦
    mem_iInter₂.mpr fun j hj ↦ mem_iInter₂.mp hy j (hj.trans h)
  refine ⟨V, hv, hd, fun A ha hf ↦ (hb _ ha).mpr fun q ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc q
  exact (hf n).subset fun z hz ↦ ⟨hz.1, fun h ↦
    mem_iInter₂.mp h n le_rfl (hn ⟨ha hz.1, hz.2⟩)⟩

/-- Finite exceptions in the individual rows present no difficulty.
Apply the pseudointersection criterion to the union outside U. -/
theorem BisequentialOn.paste (h : BisequentialOn x D)
    (p : Ultrafilter X) (hp : ∀ U ∈ p, U ∉ testFamily x D) :
    ∃ V : ℕ → Set X, (∀ n, V n ∈ p) ∧ Antitone V ∧
      ∀ A : ℕ → Set X, (∀ n, A n ⊆ D ∩ V n) → (∀ n, Converges x (A n)) →
        Converges x (⋃ n, A n) := by
  obtain ⟨V, hv, hd, ht⟩ := h p hp
  refine ⟨V, hv, hd, fun A ha hf U hu ↦ ?_⟩
  let T := (⋃ n, A n) \ U
  have hs : T ⊆ D := sdiff_subset.trans (iUnion_subset fun n ↦ (ha n).trans inter_subset_left)
  have ht' : Converges x T := by
    apply ht T hs
    intro n
    refine ((finite_Iio n).biUnion fun i _ ↦ hf i U hu).subset ?_
    rintro z ⟨⟨hz, hz'⟩, hn⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    exact mem_iUnion₂.mpr ⟨i, lt_of_not_ge fun he ↦ hn (hd he (ha i hi).2), hi, hz'⟩
  exact (ht' U hu).subset fun _ hz ↦ ⟨hz, hz.2⟩

end TopologyByExample.Alpha
