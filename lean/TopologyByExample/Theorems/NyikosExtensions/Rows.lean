/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NyikosExtensions.Coordinates
public import TopologyByExample.Theorems.CantorCubeSequences
import Mathlib.Topology.Sequences

/-!
# Shrinking neighbourhoods with controlled coordinate values

For each coordinate and each basic interval, thin a sequence of filters so
that membership of the inverse image stabilizes. The bounding number then
gives a choice of open neighbourhoods along the subsequence on which each
coordinate converges uniformly in the sense of the conclusion below.
If no old point is a cluster point these neighbourhoods are locally finite
at every old point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal unitInterval

namespace TopologyByExample.Nyikos.Coordinates

open CardinalCharacteristics Point

variable {X : Type} [TopologicalSpace X] {s : Data X} {v : ℕ → Point X}

/-- A neighbourhood on which the coordinate is identically one. -/
def region (f : X → I) : Set X := interior {x | f x = 1}

/-- Every point of the region belongs to the support of the coordinate. -/
theorem region_subset (f : X → I) : region f ⊆ Function.support f :=
  fun x hx ↦ (show f x = 1 from interior_subset hx).trans_ne one_ne_zero

/-- Decreasing sequences of neighbourhoods, one at each point of v. -/
structure Rows (s : Data X) (v : ℕ → Point X) where
  /-- The chosen functions. -/
  f : ℕ → ℕ → X → I
  /-- Each function belongs to the old family. -/
  old : ∀ n i, f n i ∈ s.2
  /-- Each row gives neighbourhoods at the corresponding point. -/
  mem : ∀ n i, region (f n i) ∈ (v n).F
  /-- The next function is supported on the previous region. -/
  sub : ∀ n i, Function.support (f n (i + 1)) ⊆ region (f n i)
  /-- All old coordinates approach limits along the chosen neighbourhoods. -/
  controls : ∀ g ∈ s.2, ∃ y, ∀ W ∈ 𝓝 y, ∀ᶠ n in atTop, region (f n 0) ⊆ g ⁻¹' W

variable [FirstCountableTopology X]

/-- A decreasing base of regions with supports nested inside them. -/
private theorem Good.shrinking (hs : Good s) {p : Point X} (hp : p ∈ s.1) :
    ∃ f : ℕ → X → I, (∀ i, f i ∈ s.2) ∧ (∀ i, region (f i) ∈ p.F) ∧
      (∀ i, Function.support (f (i + 1)) ⊆ region (f i)) ∧
      ∀ W ∈ p.F, ∀ᶠ i in atTop, region (f i) ⊆ W := by
  obtain ⟨U, hu⟩ := p.F.exists_antitone_basis
  let R := {g : X → I | g ∈ s.2 ∧ region g ∈ p.F}
  have he (i : ℕ) (g : R) : ∃ h : R, Function.support h.val ⊆ region g.val ∩ U i := by
    obtain ⟨h, hm, h', ht⟩ := hs.refine p hp _ (inter_mem g.property.2 (hu.mem i))
    exact ⟨⟨h, hm, p.interior_mem h'⟩, ht⟩
  choose next hnext using he
  obtain ⟨g, hg, hp', -⟩ := hs.refine p hp univ univ_mem
  let f : ℕ → R := Nat.rec ⟨g, hg, p.interior_mem hp'⟩ next
  refine ⟨fun i ↦ (f i).val, fun i ↦ (f i).property.1, fun i ↦ (f i).property.2,
    fun i ↦ (hnext i (f i)).trans inter_subset_left, fun W hw ↦ ?_⟩
  obtain ⟨k, hk⟩ := hu.mem_iff.mp hw
  refine eventually_atTop.mpr ⟨k + 1, ?_⟩
  rintro (_ | j) hj
  · exact (Nat.not_succ_le_zero _ hj).elim
  exact (region_subset _).trans ((hnext j (f j)).trans (inter_subset_right.trans
    ((hu.antitone (Nat.le_of_succ_le_succ hj)).trans hk)))

private abbrev Test (s : Data X) := s.2 × ↥(countableBasis I)

private def target (m : Test s) : Set X := m.1.val ⁻¹' m.2.val

private theorem Good.rows (hs : Good s) (hb : #(Test s) < boundingNumber)
    (hv : ∀ n, v n ∈ s.1)
    (hd : ∀ m : Test s, (∀ᶠ n in atTop, target m ∈ (v n).F) ∨
      (∀ᶠ n in atTop, target m ∉ (v n).F)) : Nonempty (Rows s v) := by
  choose A hA hm hn hf using fun n ↦ hs.shrinking (hv n)
  obtain ⟨b, h⟩ := eventual_choice hb
    (fun m n k ↦ target m ∈ (v n).F → region (A n k) ⊆ target m) (by
      intro m
      refine Eventually.of_forall fun n ↦ ?_
      by_cases hx : target m ∈ (v n).F
      · exact (hf n _ hx).mono fun _ hsub _ ↦ hsub
      exact Eventually.of_forall fun _ h' ↦ (hx h').elim)
  refine ⟨⟨fun n i ↦ A n (b n + i), fun n i ↦ hA n _, fun n i ↦ hm n _,
    fun n i ↦ hn n (b n + i), ?_⟩⟩
  intro g hg
  choose z hz using fun n ↦ hs.limits _ (hv n) _ hg
  obtain ⟨y, φ, hφ, ht⟩ := CompactSpace.tendsto_subseq z
  refine ⟨y, fun W hw ↦ ?_⟩
  obtain ⟨V, hv', hy, hvw⟩ := (isBasis_countableBasis I).mem_nhds_iff.mp hw
  let m : Test s := (⟨g, hg⟩, ⟨V, hv'⟩)
  have hpos : ∀ᶠ n in atTop, target m ∈ (v n).F := by
    apply (hd m).resolve_right
    intro hneg
    have ho := isOpen_of_mem_countableBasis hv'
    obtain ⟨n, hmem, hnot⟩ :=
      ((ht.eventually (ho.mem_nhds hy)).and (hφ.tendsto_atTop.eventually hneg)).exists
    exact hnot (hz _ (ho.mem_nhds hmem))
  exact ((h m).and hpos).mono fun n hx ↦ (hx.1 hx.2).trans (preimage_mono hvw)

/-- Thin the sequence and choose rows controlling all coordinate values. -/
theorem Good.subsequence (h : Good s) (hc : #s.2 < 𝔠)
    (hb : boundingNumber = 𝔠) (hs : splittingNumber = 𝔠) (hv : ∀ n, v n ∈ s.1) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Nonempty (Rows s (v ∘ φ)) := by
  have hsize : #(Test s) < 𝔠 := by
    simp only [Test, mk_prod, lift_id]
    exact (mul_le_of_le (le_max_left ℵ₀ (#s.2)) (le_max_right _ _)
      ((mk_le_aleph0 (α := ↥(countableBasis I))).trans (le_max_left _ _))).trans_lt
      (max_lt aleph0_lt_continuum hc)
  let T (m : Test s) : Set ℕ := {n | target m ∈ (v n).F}
  obtain ⟨φ, hφ, hd⟩ := exists_subsequence_of_lt_splittingNumber T (hsize.trans_eq hs.symm)
  exact ⟨φ, hφ, h.rows (hsize.trans_eq hb.symm) (fun n ↦ hv (φ n)) hd⟩

/-- An old point which is not a cluster point has a neighbourhood on which
all sufficiently late rows vanish. -/
theorem Rows.locally_finite (r : Rows s v) (hs : Good s)
    {p : Point X} (hp : p ∈ s.1) (hn : ¬ MapClusterPt p atTop v) :
    ∃ k, ∀ᶠ x in p.F, ∀ n ≥ k, x ∉ region (r.f n 0) := by
  obtain ⟨U, hu, he⟩ := exists_patch_avoided hn
  obtain ⟨g, hg, h1, h0⟩ := hs.refine _ hp _ hu
  obtain ⟨y, hy⟩ := r.controls g hg
  have hz : y = 0 := by
    by_contra h
    obtain ⟨n, hnot, hsub⟩ := (he.and (hy _ (isClosed_singleton.isOpen_compl.mem_nhds h))).exists
    exact hnot (mem_of_superset (r.mem n 0) (hsub.trans h0))
  subst y
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hy {1}ᶜ
    (isClosed_singleton.isOpen_compl.mem_nhds zero_ne_one))
  exact ⟨k, mem_of_superset h1 fun x hx n hn h ↦ hk n hn h hx⟩

end TopologyByExample.Nyikos.Coordinates
