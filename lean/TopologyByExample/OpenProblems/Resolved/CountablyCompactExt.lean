/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.NbhdSystem

/-!
# A first countable space with no countably compact first countable extension

The space has isolated points `q s j` for finite strings `s` and `j : ℕ`; points `a n` whose
neighbourhoods contain `q s j` for all `s` of length `n` and all large `j`; and points `b x` for
sequences `x`, which are limits of the points `q (x↾n) (x n)`. Suppose that it embeds in a first
countable Hausdorff space in which some subsequence of `a n` converges to `y`. For a decreasing
base at `y` one can choose `x` so that infinitely many of the points `q (x↾n) (x n)` converge
to `y`. So `y = b x`, but `b x` is not in the closure of the points `a n`.

S. Bardyla, P. Nyikos and L. Zdomskyy, *Countably compact extensions and cardinal
characteristics of the continuum*, give in ZFC a Mrówka space with the same property.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CountablyCompactExtension

open PearlTopologyProceedings2

/-- The initial segment of length `m`. -/
private def cut (x : ℕ → ℕ) (m : ℕ) : List ℕ := (List.range m).map x

private theorem length_cut (x : ℕ → ℕ) (m : ℕ) : (cut x m).length = m := by simp [cut]

private theorem exists_cut_ne {x y : ℕ → ℕ} (h : x ≠ y) :
    ∃ n, ∀ m ≥ n, ∀ k, cut x m ≠ cut y k := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  refine ⟨i + 1, fun m hm k he ↦ hi ?_⟩
  obtain rfl : m = k := by simpa [length_cut] using congrArg List.length he
  exact List.map_inj_left.mp he i (List.mem_range.mpr hm)

/-- The points of the space. -/
private inductive X
  | a (n : ℕ)
  | b (x : ℕ → ℕ)
  | q (s : List ℕ) (j : ℕ)

/-- Basic neighbourhoods. -/
private def g (n : ℕ) : X → Set X
  | .a l => {z | match z with
    | .a k => k = l
    | .b _ => False
    | .q s j => s.length = l ∧ n ≤ j}
  | .b x => {z | match z with
    | .a _ => False
    | .b y => y = x
    | .q s j => ∃ m ≥ n, s = cut x m ∧ j = x m}
  | .q s j => {.q s j}

private def S : NbhdSystem X where
  g := g
  self n z := by
    cases z with
    | a l => exact rfl
    | b x => exact rfl
    | q s j => exact rfl
  anti z m n h := by
    cases z with
    | a l =>
      rintro (k | y | ⟨s, j⟩) hw
      · exact hw
      · exact hw
      · exact ⟨hw.1, h.trans hw.2⟩
    | b x =>
      rintro (k | y | ⟨s, j⟩) hw
      · exact hw
      · exact hw
      · exact hw.imp fun l hl ↦ ⟨h.trans hl.1, hl.2⟩
    | q s j => exact Subset.rfl
  nbhd n z w hw := by
    cases w with
    | q s j => exact ⟨0, singleton_subset_iff.mpr hw⟩
    | a k =>
      cases z with
      | a l =>
        obtain rfl : k = l := hw
        exact ⟨n, Subset.rfl⟩
      | b x => exact hw.elim
      | q s j => cases hw
    | b y =>
      cases z with
      | a l => exact hw.elim
      | b x =>
        obtain rfl : y = x := hw
        exact ⟨n, Subset.rfl⟩
      | q s j => cases hw

private instance : TopologicalSpace X := S.topology

private instance : S.Compatible := ⟨rfl⟩

private theorem firstCountable : FirstCountableTopology X :=
  ⟨fun z ↦ (S.hasBasis z).isCountablyGenerated⟩

/-- The point `z` can be separated from the set `g n w` that does not contain it. -/
private theorem disj (n : ℕ) (z w : X) (hw : w ∉ g n z) : ∃ k, Disjoint (g k w) (g n z) := by
  cases w with
  | q s j => exact ⟨0, disjoint_singleton_left.mpr hw⟩
  | a k =>
    cases z with
    | a l =>
      refine ⟨0, Set.disjoint_left.mpr ?_⟩
      rintro (i | y | ⟨s, j⟩) h1 h2
      · exact hw ((show i = k from h1).symm.trans h2)
      · exact h1
      · exact hw (h1.1.symm.trans h2.1)
    | b x =>
      refine ⟨x k + 1, Set.disjoint_left.mpr ?_⟩
      rintro (i | y | ⟨s, j⟩) h1 h2
      · exact h2
      · exact h1
      · obtain ⟨m, -, rfl, rfl⟩ := h2
        obtain ⟨h, h'⟩ := h1
        rw [length_cut] at h
        subst h
        omega
    | q s j => exact ⟨j + 1, disjoint_singleton_right.mpr fun h ↦ absurd h.2 (by omega)⟩
  | b y =>
    cases z with
    | a l =>
      refine ⟨l + 1, Set.disjoint_left.mpr ?_⟩
      rintro (i | v | ⟨s, j⟩) h1 h2
      · exact h1
      · exact h2
      · obtain ⟨m, hm, rfl, -⟩ := h1
        have h : (cut y m).length = l := h2.1
        rw [length_cut] at h
        omega
    | b x =>
      obtain ⟨k, hk⟩ := exists_cut_ne (show y ≠ x from hw)
      refine ⟨k, Set.disjoint_left.mpr ?_⟩
      rintro (i | v | ⟨s, j⟩) h1 h2
      · exact h1
      · exact hw ((show v = y from h1).symm.trans h2)
      · obtain ⟨m, hm, h, -⟩ := h1
        obtain ⟨l, -, h', -⟩ := h2
        exact hk m hm l (h.symm.trans h')
    | q s j =>
      refine ⟨s.length + 1, disjoint_singleton_right.mpr ?_⟩
      rintro ⟨m, hm, h, -⟩
      have := congrArg List.length h
      rw [length_cut] at this
      omega

private theorem regular : RegularSpace X := S.regularSpace disj

private theorem t1 : T1Space X := by
  refine S.t1Space fun z w hzw ↦ ?_
  cases z with
  | a l =>
    cases w with
    | a k => exact ⟨0, fun h ↦ hzw (congrArg X.a (show k = l from h).symm)⟩
    | b y => exact ⟨0, id⟩
    | q s j => exact ⟨j + 1, fun h ↦ absurd h.2 (by omega)⟩
  | b x =>
    cases w with
    | a k => exact ⟨0, id⟩
    | b y => exact ⟨0, fun h ↦ hzw (congrArg X.b (show y = x from h).symm)⟩
    | q s j =>
      refine ⟨s.length + 1, ?_⟩
      rintro ⟨m, hm, h, -⟩
      have := congrArg List.length h
      rw [length_cut] at this
      omega
  | q s j => exact ⟨0, fun h ↦ hzw h.symm⟩

private theorem not_embeds {Y : Type} [TopologicalSpace Y] [T2Space Y] [CountablyCompactSpace Y]
    [FirstCountableTopology Y] {e : X → Y} (he : IsEmbedding e) : False := by
  obtain ⟨y, -, hy⟩ := isCountablyCompact_iff_seq_clusterPt.mp
    (CountablyCompactSpace.isCountablyCompact_univ (E := Y)) (fun n ↦ e (.a n)) (by simp)
  obtain ⟨φ, hφ, hlim⟩ := hy.tendsto_subseq
  obtain ⟨W, hW⟩ := (𝓝 y).exists_antitone_basis
  have hWo (i : ℕ) : interior (W i) ∈ 𝓝 y :=
    interior_mem_nhds.mpr (hW.toHasBasis.mem_of_mem trivial)
  obtain ⟨ψ, hψ, hψW⟩ := extraction_forall_of_eventually fun i ↦ hlim.eventually (hWo i)
  have hk (i : ℕ) : ∃ k, g k (.a (φ (ψ i))) ⊆ e ⁻¹' interior (W i) :=
    S.isOpen_iff.mp (isOpen_interior.preimage he.continuous) _ (hψW i)
  choose k hk using hk
  have hinj : Function.Injective fun i ↦ φ (ψ i) := (hφ.comp hψ).injective
  let x : ℕ → ℕ := Function.extend (fun i ↦ φ (ψ i)) k 0
  have hx (i : ℕ) : x (φ (ψ i)) = k i := hinj.extend_apply k 0 i
  have h1 : Tendsto (fun i ↦ e (.q (cut x (φ (ψ i))) (x (φ (ψ i))))) atTop (𝓝 y) :=
    hW.tendsto fun i ↦ interior_subset (hk i ⟨length_cut _ _, (hx i).ge⟩)
  have h2 : Tendsto (fun i ↦ e (.q (cut x (φ (ψ i))) (x (φ (ψ i))))) atTop (𝓝 (e (.b x))) := by
    refine (he.continuous.tendsto _).comp ((S.hasBasis _).tendsto_right_iff.mpr fun n _ ↦ ?_)
    exact eventually_atTop.mpr ⟨n, fun i hi ↦
      ⟨φ (ψ i), hi.trans ((hφ.comp hψ).id_le i), rfl, rfl⟩⟩
  have hyb : y = e (.b x) := tendsto_nhds_unique h1 h2
  have h3 : Tendsto (fun i ↦ X.a (φ i)) atTop (𝓝 (.b x)) :=
    he.tendsto_nhds_iff.mpr (hyb ▸ hlim)
  obtain ⟨i, hi⟩ := (h3.eventually (S.mem_nhds 0 (.b x))).exists
  exact hi

public section

/-- TBE-OP-2690: some first countable regular `T₁` space does not embed in any countably compact
first countable regular `T₁` space. -/
theorem op2690 : ¬ ArhangelskiiS23FirstCountableEmbedsCountablyCompactFirstCountable := by
  intro h
  obtain ⟨Y, _, e, _, _, _, _, he⟩ := h X regular t1 firstCountable
  exact not_embeds he

end

end TopologyByExample.OpenProblems.Resolved.CountablyCompactExtension
