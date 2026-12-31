/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Algebra.Module.Basic
public import Mathlib.Topology.Ultrafilter
import Mathlib.Tactic

/-!
# Characters on a countable union of compact Boolean groups

A sequence escaping an increasing compact exhaustion admits a subsequence
on which arbitrary binary patterns can be prescribed by a character
continuous on each compact piece. The correction for the next term vanishes
on all earlier pieces and all the previously selected terms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.ProfileEscape

/-- The two-element field, with the discrete topology. -/
abbrev F := ZMod 2

variable {I : Type} {K : Submodule F (I → F)}

theorem two (x : F) : x = 0 ∨ x = 1 := by revert x; decide

theorem separate (hK : IsCompact (K : Set (I → F))) {x : I → F} (hx : x ∉ K) :
    ∃ f : (I → F) →ₗ[F] F, Continuous f ∧ f x = 1 ∧ ∀ y ∈ K, f y = 0 := by
  classical
  obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp hK.isClosed.isOpen_compl x hx
  let r : (I → F) →ₗ[F] (s → F) := LinearMap.pi fun i ↦ LinearMap.proj i.val
  have hr : r x ∉ K.map r := by
    rintro ⟨y, hy, he⟩
    apply hs _ hy
    intro i hi
    rw [show y i = x i from congrFun he ⟨i, hi⟩]
    exact (hu i hi).2
  obtain ⟨g, hg, hg'⟩ := Submodule.exists_dual_map_eq_bot_of_notMem hr inferInstance
  refine ⟨g.comp r, (continuous_of_discreteTopology (f := g)).comp ?_,
    (two _).resolve_left hg, fun y hy ↦ ?_⟩
  · exact continuous_pi fun i ↦ continuous_apply i.val
  have h : g (r y) ∈ (K.map r).map g := ⟨_, ⟨_, hy, rfl⟩, rfl⟩
  rwa [hg', Submodule.mem_bot] at h

/-- An increasing exhaustion by compact Boolean subgroups. -/
structure Pieces (I : Type) where
  /-- The successive pieces. -/
  K : ℕ → Submodule F (I → F)
  mono : Monotone K
  compact (k : ℕ) : IsCompact ((K k) : Set (I → F))

namespace Pieces

variable (P : Pieces I)

/-- Continuous on each piece. -/
def Good (f : (I → F) →ₗ[F] F) := ∀ n : ℕ, ContinuousOn f (P.K n)


/-- A binary ultrafilter limit is constant on some member. -/
theorem constant (p : Ultrafilter ℕ) (a : ℕ → F) :
    ∃ y : F, ∀ᶠ n in (p : Filter ℕ), a n = y := by
  by_cases h : ∀ᶠ n in (p : Filter ℕ), a n = 0
  · exact ⟨0, h⟩
  exact ⟨1, (Ultrafilter.eventually_not.mpr h).mono fun n hn ↦ (two _).resolve_left hn⟩

/-- Pointwise ultrafilter limit of characters. -/
theorem limit (f : ℕ → (I → F) →ₗ[F] F) :
    ∃ g : (I → F) →ₗ[F] F, ∀ x, ∀ᶠ n in (Ultrafilter.of atTop : Ultrafilter ℕ),
      f n x = g x := by
  let p : Ultrafilter ℕ := Ultrafilter.of atTop
  choose g hg using fun x ↦ constant p fun n ↦ f n x
  refine ⟨⟨⟨g, ?_⟩, ?_⟩, hg⟩
  · intro x y
    obtain ⟨n, hx, hy, hz⟩ := ((hg x).and ((hg y).and (hg (x + y)))).exists
    rw [← hx, ← hy, ← hz, map_add]
  intro c x
  obtain ⟨n, hx, hy⟩ := ((hg x).and (hg (c • x))).exists
  change g (c • x) = c • g x
  rw [← hx, ← hy, map_smul]

/-- Modify a character on a point outside a compact subgroup. -/
private theorem changeAt (j : ℕ) (x : I → F) (hx : x ∉ P.K j) (c : F)
    (f : (I → F) →ₗ[F] F) (hf : Continuous f) :
    ∃ g : (I → F) →ₗ[F] F, Continuous g ∧ g x = c ∧ EqOn g f (P.K j) := by
  obtain ⟨h, hh, hv, hz⟩ := separate (P.compact j) hx
  refine ⟨f + (c - f x) • h, hf.add (hh.const_smul _), ?_, fun y hy ↦ ?_⟩
  · simp [hv]
  simp [hz y hy]

private abbrev Step (I : Type) := ℕ × {f : (I → F) →ₗ[F] F // Continuous f}

/-- Given an escaping sequence on an infinite set of indices, interpolate
an arbitrary prescription on some increasing subsequence. -/
theorem prescribe (x : ℕ → I → F) (hx : ∀ n, ∃ k, x n ∈ P.K k) (j : ℕ)
    (S : Set ℕ) (hs : S.Infinite) (he : ∀ k, {n ∈ S | x n ∈ P.K k}.Finite)
    (v : ℕ → ℕ → F) :
    ∃ g : (I → F) →ₗ[F] F, P.Good g ∧ (∀ y ∈ P.K j, g y = 0) ∧
      ∀ i, ∃ n ∈ S, i < n ∧ g (x n) = v i n := by
  have next (i : ℕ) (s : Step I) :
      ∃ t : Step I, s.1 < t.1 ∧ EqOn t.2.val s.2.val (P.K s.1) ∧
        ∃ n ∈ S, i < n ∧ t.2.val (x n) = v i n ∧ x n ∈ P.K t.1 := by
    obtain ⟨n, hn, hi⟩ := (hs.sdiff (he s.1)).exists_gt i
    obtain ⟨k, hk⟩ := hx n
    obtain ⟨g, hg, hb, h⟩ := P.changeAt s.1 (x n) (fun h ↦ hn.2 ⟨hn.1, h⟩) (v i n)
      s.2.val s.2.property
    exact ⟨(max (s.1 + 1) k, ⟨g, hg⟩), lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _),
      h, n, hn.1, hi, hb, P.mono (le_max_right _ _) hk⟩
  choose t ht ha hb using next
  let s : ℕ → Step I := Nat.rec (motive := fun _ ↦ Step I) (j, ⟨0, continuous_const⟩) t
  have hm : StrictMono (fun i ↦ (s i).1) := strictMono_nat_of_lt_succ fun i ↦ ht i (s i)
  obtain ⟨g, hg⟩ := limit fun i ↦ (s i).2.val
  have eq (i) : EqOn g (s i).2.val (P.K (s i).1) := by
    intro y hy
    obtain ⟨k, hk, he⟩ := (((eventually_ge_atTop i).filter_mono (Ultrafilter.of_le _)).and
      (hg y)).exists
    rw [← he]
    clear he
    induction k, hk using Nat.le_induction with
    | base => rfl
    | succ k hk ih => exact (ha k (s k) (P.mono (hm.monotone hk) hy)).trans ih
  refine ⟨g, fun i ↦ ((s i).2.property.continuousOn).congr (fun _ hy ↦ eq i
    (P.mono (hm.id_le i) hy)), fun _ hy ↦ eq 0 hy, fun i ↦ ?_⟩
  obtain ⟨n, hn, hi, hv, hk⟩ := hb i (s i)
  exact ⟨n, hn, hi, (eq (i + 1) hk).trans hv⟩



/-- A character retaining the ultrafilter value one and vanishing on an
infinite subsequence. -/
theorem thin (x : ℕ → I → F) (hx : ∀ n, ∃ k, x n ∈ P.K k) (j : ℕ)
    (S : Set ℕ) (hs : S.Infinite) (p : Ultrafilter ℕ) (e : ℕ → I → F) (q : I → F)
    (hq : Tendsto e p (𝓝 q)) (hn : ∀ k, q ∉ P.K k) :
    ∃ g : (I → F) →ₗ[F] F, P.Good g ∧ (∀ y ∈ P.K j, g y = 0) ∧
      (∀ᶠ n in p, g (e n) = 1) ∧ {n ∈ S | g (x n) = 0}.Infinite := by
  have sep (k) : ∃ f : (I → F) →ₗ[F] F, Continuous f ∧ (∀ y ∈ P.K k, f y = 0) ∧
      ∀ᶠ n in p, f (e n) = 1 := by
    obtain ⟨f, hf, hv, hz⟩ := separate (P.compact k) (hn k)
    exact ⟨f, hf, hz, ((hf.tendsto q).comp hq).eventually
      ((isOpen_discrete {1}).mem_nhds hv)⟩
  by_cases he : ∀ k, {n ∈ S | x n ∈ P.K k}.Finite
  swap
  · obtain ⟨k, hk⟩ := not_forall.mp he
    obtain ⟨f, hf, hz, hu⟩ := sep (max j k)
    exact ⟨f, fun _ ↦ hf.continuousOn, fun _ hy ↦ hz _ (P.mono (le_max_left _ _) hy), hu,
      Set.Infinite.mono (fun n (h : n ∈ {n ∈ S | x n ∈ P.K k}) ↦
        ⟨h.1, hz _ (P.mono (le_max_right _ _) h.2)⟩) hk⟩
  obtain ⟨f, hf, hz, hu⟩ := sep j
  obtain ⟨g, hg, hgz, ht⟩ :=
    P.prescribe x hx j S hs he (fun i n ↦ if i % 2 = 0 then 0 else f (x n))
  by_cases h : ∀ᶠ n in p, g (e n) = 1
  · refine ⟨g, hg, hgz, h, Set.infinite_iff_exists_gt.mpr fun i ↦ ?_⟩
    obtain ⟨n, hn, hi, hv⟩ := ht (2 * i)
    exact ⟨n, ⟨hn, by simpa using hv⟩, by omega⟩
  refine ⟨f - g, fun k ↦ hf.continuousOn.sub (hg k), fun y hy ↦ by
    simp [hz y hy, hgz y hy], ?_, Set.infinite_iff_exists_gt.mpr fun i ↦ ?_⟩
  · filter_upwards [hu, Ultrafilter.eventually_not.mpr h] with n hn hv
    simp [hn, (two _).resolve_right hv]
  obtain ⟨n, hn, hi, hv⟩ := ht (2 * i + 1)
  rw [ite_eq_right (by omega)] at hv
  exact ⟨n, ⟨hn, by rw [LinearMap.sub_apply, hv, sub_self]⟩, by omega⟩

private abbrev State := {s : Finset ℕ × Set ℕ // s.2.Infinite ∧ (s.1 : Set ℕ) ⊆ s.2}

/-- All characters can be chosen to vanish on the same infinite subsequence. -/
theorem capture (x : ℕ → I → F) (hx : ∀ n, ∃ k, x n ∈ P.K k)
    (p : Ultrafilter ℕ) (e : ℕ → I → F) (q : I → F)
    (hq : Tendsto e p (𝓝 q)) (hn : ∀ k, q ∉ P.K k) :
    ∃ g : ℕ → (I → F) →ₗ[F] F, (∀ k, P.Good (g k) ∧ (∀ y ∈ P.K k, g k y = 0) ∧
      ∀ᶠ n in p, g k (e n) = 1) ∧ {n | ∀ k, g k (x n) = 0}.Infinite := by
  classical
  choose m hm using (fun n ↦ hx n)
  have next (i : ℕ) (s : State) :
      ∃ (t : State) (g : (I → F) →ₗ[F] F), P.Good g ∧ (∀ y ∈ P.K i, g y = 0) ∧
        (∀ᶠ n in p, g (e n) = 1) ∧ s.val.1 ⊆ t.val.1 ∧ t.val.2 ⊆ s.val.2 ∧
        (∃ n ∈ t.val.1, i < n) ∧ ∀ n ∈ t.val.2, g (x n) = 0 := by
    obtain ⟨b, hb⟩ := (s.val.1.finite_toSet.image m).bddAbove
    obtain ⟨g, hg, hz, hu, hi⟩ := P.thin x hx (max i b) s.val.2 s.property.1 p e q hq hn
    obtain ⟨n, hn, hni⟩ := hi.exists_gt i
    have ht : (↑(insert n s.val.1) : Set ℕ) ⊆ {a ∈ s.val.2 | g (x a) = 0} := by
      intro a ha
      rcases Finset.mem_insert.mp ha with rfl | ha
      · exact hn
      exact ⟨s.property.2 ha, hz _ (P.mono ((hb (mem_image_of_mem _ ha)).trans
        (le_max_right i _)) (hm a))⟩
    exact ⟨⟨(_, _), hi, ht⟩, g, hg, fun _ hy ↦ hz _ (P.mono (le_max_left _ _) hy),
      hu, Finset.subset_insert _ _, fun _ h ↦ h.1, ⟨n, Finset.mem_insert_self _ _, hni⟩,
      fun _ h ↦ h.2⟩
  choose t g hg hz hu hD hS hN hv using next
  let s : ℕ → State := Nat.rec (motive := fun _ ↦ State)
    ⟨(∅, univ), infinite_univ, subset_univ _⟩ t
  have up : Monotone (fun i ↦ (s i).val.1) := monotone_nat_of_le_succ fun i ↦ hD i (s i)
  have down : Antitone (fun i ↦ (s i).val.2) := antitone_nat_of_succ_le fun i ↦ hS i (s i)
  refine ⟨fun i ↦ g i (s i), fun i ↦ ⟨hg i _, hz i _, hu i _⟩,
    Set.infinite_iff_exists_gt.mpr fun i ↦ ?_⟩
  obtain ⟨n, hmem, hi⟩ := hN i (s i)
  refine ⟨n, fun k ↦ hv k (s k) n ?_, hi⟩
  change n ∈ (s (i + 1)).val.1 at hmem
  exact down (le_max_left (k + 1) (i + 1))
    ((s _).property.2 (up (le_max_right _ _) hmem))

end Pieces

end TopologyByExample.OpenProblems.Resolved.ProfileEscape
