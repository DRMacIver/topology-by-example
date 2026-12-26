/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Maps
public import TopologyByExample.Forcing.PsiCohenStatement
public import TopologyByExample.Spaces.PsiRecognition

/-!
# Interpreting the matrix obstruction in the universe

The countability test on coded indices agrees with ordinary countability.
The resulting matrix property says exactly that there is no λ-set of size ℵ₂.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.PsiCohen

open CohenSymmetry PsiPartitions Cardinal

variable {I : Type} {a X Z : ZFSet.{0}} {A : I → Set ℕ}

/-- Code the incidence relation of a matrix. -/
def array (e : Coding I a) (A : I → Set ℕ) : ZFSet.{0} :=
  ZFSet.range fun p : Σ i, A i ↦ ZFSet.pair (e.enc p.1) (zfNat p.2.val)

private theorem mem_array (e : Coding I a) (i : I) (n : ℕ) :
    ZFSet.pair (e.enc i) (zfNat n) ∈ array e A ↔ n ∈ A i := by
  constructor
  · intro h
    obtain ⟨⟨j, m, hm⟩, he⟩ := ZFSet.mem_range.mp h
    obtain ⟨rfl, rfl⟩ := And.intro (e.inj (ZFSet.pair_inj.mp he).1)
      (zfNat_injective (ZFSet.pair_inj.mp he).2)
    exact hm
  exact fun h ↦ ZFSet.mem_range.mpr ⟨⟨i, n, h⟩, rfl⟩

private theorem many_iff (e : Coding I a) (h : ∀ i n,
    ZFSet.pair (e.enc i) (zfNat n) ∈ X ↔ n ∈ A i) {U : Set ℕ}
    (hz : ∀ n, zfNat n ∈ Z ↔ n ∈ U) (i : I) :
    Many ZFSet.omega X Z (e.enc i) ↔ (A i ∩ U).Infinite := by
  rw [Set.infinite_iff_exists_gt]
  constructor
  · intro hi k
    obtain ⟨n, hn, hkn, hnz, hnx⟩ := hi _ (zfNat_mem_omega k)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨m, ⟨(h i m).mp hnx, (hz m).mp hnz⟩, zfNat_mem_iff.mp hkn⟩
  intro hi k hk
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨n, ⟨hnx, hnz⟩, hln⟩ := hi l
  exact ⟨_, zfNat_mem_omega n, zfNat_mem_iff.mpr hln, (hz n).mpr hnz, (h i n).mpr hnx⟩

/-- The coded obstruction excludes exactly the recognising matrices. -/
theorem noPartitionAt_iff (e : Coding I a) :
    NoPartitionAt Set.univ ZFSet.omega a ↔ ¬ ∃ A : I → Set ℕ, Recognizes A := by
  constructor
  · rintro h ⟨A, ha⟩
    obtain ⟨B, _, hs, hc, hB⟩ := h (array e A) (Set.mem_univ _)
    obtain ⟨f⟩ := ((e.fibre B hs).injection_iff Coding.naturals).mp hc
    have hb : (e.pre B).Countable := Set.countable_iff_exists_injective.mpr ⟨f, f.injective⟩
    obtain ⟨U, hu⟩ := ha _ hb
    have hm (i : I) : Many ZFSet.omega (array e A) (Coding.naturals.image U) (e.enc i) ↔
        e.enc i ∈ B := (many_iff e (mem_array e) (fun _ ↦ Coding.naturals.mem_image) i).trans
          (hu i).symm
    obtain ⟨j, hj, hjb, hjz⟩ := hB (Coding.naturals.image U) (Set.mem_univ _) (by
      intro i hi
      obtain ⟨l, rfl⟩ := e.onto _ (hs hi)
      exact (hm l).mpr hi)
    obtain ⟨l, rfl⟩ := e.onto _ hj
    exact hjb ((hm l).mp hjz)
  intro h X _
  let A : I → Set ℕ := fun i ↦ {n | ZFSet.pair (e.enc i) (zfNat n) ∈ X}
  have hno : ¬ Recognizes A := fun ha ↦ h ⟨A, ha⟩
  unfold Recognizes at hno
  push Not at hno
  obtain ⟨S, hs, hS⟩ := hno
  have := hs.to_subtype
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat S
  refine ⟨e.image S, Set.mem_univ _, e.image_sub S,
    ((e.restrict S).injection_iff Coding.naturals).mpr ⟨⟨f, hf⟩⟩, fun Z _ hz ↦ ?_⟩
  have hm (i : I) : Many ZFSet.omega X Z (e.enc i) ↔ (A i ∩ Coding.naturals.pre Z).Infinite :=
    many_iff e (fun _ _ ↦ Iff.rfl) (fun _ ↦ Iff.rfl) i
  obtain ⟨i, ⟨his, hi⟩ | ⟨his, hi⟩⟩ := hS (Coding.naturals.pre Z)
  · exact ((hm i).mp (hz _ (e.mem_image.mpr his)) hi).elim
  exact ⟨_, e.mem i, fun hb ↦ his (e.mem_image.mp hb), (hm i).mpr hi⟩

/-- In the universe the matrix obstruction says precisely that no λ-set
has size ℵ₂. -/
theorem noPartitionIn_univ_iff :
    NoPartitionIn (Set.univ : Set ZFSet.{0}) ↔
      ¬ ∃ T : Set Bits, LambdaSet T ∧ #T = aleph 2 := by
  let a := aleph2In (Set.univ : Set ZFSet.{0})
  have he : #(Shrink.{0} a) = aleph 2 := by
    apply Cardinal.lift_injective.{1, 0}
    rw [lift_mk_shrink'', ZFSet.cardinalMk_coe_sort, card_aleph2In_univ]
  rw [NoPartitionIn, noPartitionAt_iff (Coding.small a), recognition_iff, he]

end TopologyByExample.Forcing.PsiCohen
