/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.NetworkMultiplicity
public import TopologyByExample.Theorems.LeafBundle027
public import TopologyByExample.Cardinals.Inequalities
import all TopologyByExample.Theorems.NetworkMultiplicity

/-!
# Coding points by closures of countable sets

Record the sequences in a fixed dense set whose range has the point in its closure.
Countable tightness ensures this record determines membership in all regular open
sets, even for boundary points. In a semiregular space its fibres consist of
indistinguishable points. In a semi-Hausdorff space it determines the point.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.DenseClosureCodes

universe u

variable {X : Type u} [TopologicalSpace X] {D : Set X}

private def code (D : Set X) (x : X) : Set (ℕ → D) :=
  {p | x ∈ closure (range (fun n ↦ (p n).val))}

private theorem bound (hd : Cardinals.density X ≤ 𝔠)
    (h : ∀ D : Set X, Dense D → ∀ x : X, #{y : X | code D y = code D x} ≤ 2 ^ 𝔠) :
    #X ≤ 2 ^ 𝔠 := by
  obtain ⟨D, hD, hc⟩ := Cardinals.exists_dense_mk_le_density X
  have hs : #(Set (ℕ → D)) ≤ 2 ^ 𝔠 := by
    rw [mk_set]
    exact power_le_power_left two_ne_zero (PiBounds.seq_size (hc.trans hd))
  have hle := aleph0_le_continuum.trans (cantor 𝔠).le
  refine le_trans (b := #(Set (ℕ → D)) * 2 ^ 𝔠) ?_
    ((mul_le_mul' hs le_rfl).trans_eq (mul_eq_self hle))
  apply mk_le_mk_mul_of_mk_preimage_le (code D)
  intro t
  rcases (code D ⁻¹' {t}).eq_empty_or_nonempty with he | ⟨x, hx⟩
  · simp [he]
  change code D x = t at hx
  subst t
  exact h D hD x

private theorem transfer [CountablyTightSpace X] (hD : Dense D)
    {x y : X} (he : code D x = code D y) {U : Set X} (ho : IsRegularOpen U)
    (hx : x ∈ U) : y ∈ U := by
  by_contra hy
  have hy' : y ∈ closure (closure U)ᶜ := by
    rw [closure_compl, isRegularOpen_iff.mp ho]
    exact hy
  have hcl : y ∈ closure ((closure U)ᶜ ∩ D) :=
    closure_minimal (hD.open_subset_closure_inter isClosed_closure.isOpen_compl)
      isClosed_closure hy'
  obtain ⟨C, hc, hcnt, hcy⟩ := CountablyTightSpace.out _ y hcl
  obtain ⟨g, rfl⟩ := hcnt.exists_eq_range (closure_nonempty_iff.mp ⟨y, hcy⟩)
  let p (n : ℕ) : D := ⟨g n, (hc (mem_range_self n)).2⟩
  have hm : p ∈ code D y := hcy
  rw [← he] at hm
  obtain ⟨z, hz, hzg⟩ := mem_closure_iff.mp (show x ∈ closure (range g) from hm) U ho.isOpen hx
  exact (hc hzg).1 (subset_closure hz)

/-- Even without Hausdorff separation, regular open separators distinguish codes. -/
public theorem semi [SemiHausdorffSpace X] [CountablyTightSpace X]
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 2 ^ 𝔠 := by
  refine bound hd fun D hD x ↦ ?_
  have hs : {y : X | code D y = code D x} ⊆ {x} := by
    intro y he
    by_contra hne
    obtain ⟨U, ho, hy, hx⟩ := SemiHausdorffSpace.out (show y ≠ x from hne)
    exact hx (transfer hD he ho hy)
  exact (mk_le_mk_of_subset hs).trans ((mk_singleton x).trans_le
    (one_le_aleph0.trans (aleph0_le_continuum.trans (cantor 𝔠).le)))

/-- Countable local π-bases allow sampling the dense set in arbitrarily small
neighbourhoods of a point. In Hausdorff spaces the resulting codes separate points. -/
public theorem pi [T2Space X] [CountablePiCharacter X]
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 2 ^ 𝔠 := by
  refine bound hd fun D hD x ↦ ?_
  have hs : {y : X | code D y = code D x} ⊆ {x} := by
    intro y he
    by_contra hne
    obtain ⟨U, V, ho, hv, hy, hx, hdis⟩ := t2_separation (show y ≠ x from hne)
    obtain ⟨B, hb⟩ := PiBounds.local_family y
    have hex (n : ℕ) : ∃ z : D, z.val ∈ U ∧ (B n ⊆ U → z.val ∈ B n) := by
      by_cases hsub : B n ⊆ U
      · obtain ⟨ho', hn⟩ := hb.1 _ (mem_range_self (f := B) n)
        obtain ⟨z, hz, hzD⟩ := hD.inter_open_nonempty _ ho' hn
        exact ⟨⟨z, hzD⟩, hsub hz, fun _ ↦ hz⟩
      · obtain ⟨z, hz, hzD⟩ := hD.inter_open_nonempty _ ho ⟨y, hy⟩
        exact ⟨⟨z, hzD⟩, hz, fun h ↦ (hsub h).elim⟩
    choose p hp hb' using hex
    have hm : p ∈ code D y := by
      refine mem_closure_iff.mpr fun W hw hyw ↦ ?_
      obtain ⟨_, ⟨m, rfl⟩, hsub⟩ := hb.2 _ (hw.inter ho) ⟨hyw, hy⟩
      exact ⟨_, (hsub (hb' m (hsub.trans inter_subset_right))).1, m, rfl⟩
    rw [show code D y = code D x from he] at hm
    obtain ⟨_, hz, k, rfl⟩ := mem_closure_iff.mp hm V hv hx
    exact disjoint_left.mp hdis (hp k) hz
  exact (mk_le_mk_of_subset hs).trans ((mk_singleton x).trans_le
    (one_le_aleph0.trans (aleph0_le_continuum.trans (cantor 𝔠).le)))

variable [SemiregularSpace X] [CountablyTightSpace X]

private theorem small (hd : Cardinals.density X ≤ 𝔠)
    (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : #X ≤ 2 ^ 𝔠 := by
  refine bound hd fun D hD x ↦ ?_
  have move {y z : X} (he : code D y = code D z) {V : Set X} (ho : IsOpen V)
      (hy : y ∈ V) : z ∈ V := by
    obtain ⟨U, hu, hyu, hs⟩ :=
      (semiregularSpace_iff_isRegularOpen.mp ‹_›).exists_subset_of_mem_open hy ho
    exact hs (transfer hD he hu hyu)
  have hs : {y : X | code D y = code D x} ⊆ {y : X | Inseparable y x} := by
    intro y he
    change code D y = code D x at he
    exact inseparable_iff_forall_isOpen.mpr fun _ ho ↦ ⟨move he ho, move he.symm ho⟩
  exact (le_aleph0_iff_set_countable.mpr ((hf x).mono hs)).trans
    (aleph0_le_continuum.trans (cantor 𝔠).le)

/-- In T₀ spaces the codes are injective. -/
public theorem t0 [T0Space X] (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 2 ^ 𝔠 :=
  small hd fun x ↦ (countable_singleton x).mono fun _ hy ↦ Inseparable.eq hy

/-- Counting with an abelian homeomorphism group. -/
public theorem abelian [AbelianHomeomorphismGroup X]
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 2 ^ 𝔠 :=
  small hd NetworkMultiplicity.abelian

/-- Counting with a torsion homeomorphism group. -/
public theorem torsion [TorsionHomeomorphismGroup X]
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 2 ^ 𝔠 :=
  small hd NetworkMultiplicity.torsion

/-- Counting with a countable homeomorphism group. -/
public theorem countable [CountableHomeomorphismGroup X]
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 2 ^ 𝔠 :=
  small hd NetworkMultiplicity.countable

/-- Counting with a countable dispersion set. -/
public theorem dispersion [HasCountableDispersionSet X]
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 2 ^ 𝔠 :=
  small hd NetworkMultiplicity.dispersion

/-- Counting in the absence of nontrivial convergent sequences. -/
public theorem sequence (hd : Cardinals.density X ≤ 𝔠)
    (h : ¬HasNontrivialConvergentSequence X) : #X ≤ 2 ^ 𝔠 :=
  small hd (NetworkMultiplicity.sequence h)

end TopologyByExample.DenseClosureCodes
