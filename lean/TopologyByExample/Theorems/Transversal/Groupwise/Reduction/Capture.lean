/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Groupwise.Reduction.Assembly
public import TopologyByExample.Theorems.Transversal.Groupwise.Reduction.Support
public import TopologyByExample.Theorems.Transversal.Product.Joint
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaJoins.Refinements

/-!
# Unrestricted full transversals on almost disjoint copies

For an array admitting full hits after all thinnings, use the
finitely many branch topologies needed to cover all rows modulo
finite sets. Their common refinement has the unrestricted dichotomy.
Restrict the witness to the union of the chosen branches.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Transversal

open CardinalCharacteristics

/-- For the unrestricted dichotomy only the distinguished point of
the apex construction needs to be tested. -/
theorem Apex.unrestricted {X : Type*} {o : X} {P : Set X → Prop}
    (h : @UnrestrictedFullAt X (Apex.top o P) o) :
    @UnrestrictedFullTransversalDichotomy X (Apex.top o P) := by
  let := Apex.top o P
  refine ⟨fun x ↦ ?_⟩
  by_cases hx : x = o
  · exact hx.symm ▸ h
  intro s hs
  have hf := (hs 0).2.2 _ ((Apex.isolated o P x hx).mem_nhds rfl)
  exact ((hs 0).2.1 (hf.of_sdiff (finite_singleton x))).elim

namespace Reduction.Branches

variable {I : Type} (B : Branches I) {T : I → TopologicalSpace ℕ} {a : ℕ}

private theorem test_unrestricted (h : ∀ i, @UnrestrictedFullAt ℕ (T i) a) (i : I) :
    @UnrestrictedFullAt ℕ (B.test T a i) 0 := by
  refine @UnrestrictedFullAt.of_inducing ℕ ℕ (B.test T a i) (T i) 0 (B.read a i) ?_
    (@IsInducing.induced ℕ ℕ (T i) (B.read a i))
  rw [B.read_other a i (B.zero i)]
  exact h i

/-- Almost disjoint copies of fewer than 𝔟 unrestricted tests give
a single space with the unrestricted full dichotomy. -/
theorem unrestricted (hi : #I < boundingNumber) (h : ∀ i, @UnrestrictedFullAt ℕ (T i) a) :
    @UnrestrictedFullTransversalDichotomy ℕ (B.top T a) := by
  apply Apex.unrestricted
  intro s hs ht
  have hp : ∀ S, B.prescribed T a S → ∃ i, S ⊆ range (B.code i) := by
    rintro _ ⟨i, A, -, rfl⟩
    exact ⟨i, image_subset_range _ _⟩
  obtain ⟨F, hf, hm⟩ := B.finite_support hi hp hs ht
  have : Countable F := hf.countable.to_subtype
  let W (i : F) := B.test T a i
  let := ⨅ i, W i
  have hj := jointConvergence_iInf 0 W
  have hu : UnrestrictedFullAt (0 : ℕ) := hj.unrestrictedFullAt
    (mk_le_aleph0.trans_lt aleph0_lt_boundingNumber)
    (mk_le_aleph0.trans_lt aleph0_lt_distributivityNumber) fun i ↦ B.test_unrestricted h i
  have lift (S : Set ℕ) (hc : @Converges ℕ (B.top T a) 0 S) : Converges 0 S :=
    (hj S).mpr fun i ↦ B.converges_test T a i hc
  have hr : Rows 0 s := fun n ↦ ⟨(hs n).1, (hs n).2.1, lift _ (hs n).2.2⟩
  have hh : HasFull 0 s := by
    intro t hsub hin
    obtain ⟨A, ha, he⟩ := ht t hsub hin
    exact ⟨A, lift _ ha, he⟩
  obtain ⟨A, ha, hc⟩ := hu s hr hh
  refine ⟨_, B.converges_finite T a hf (fun i hi ↦ (hj A).mp ha ⟨i, hi⟩), ?_⟩
  simp only [Captures] at hc ⊢
  refine hc.mono fun n hn ↦ ?_
  rw [mem_ofPred_eq] at hn ⊢
  rw [sdiff_inter]
  exact hn.union (hm n)

end Reduction.Branches

end TopologyByExample.Alpha.Transversal
