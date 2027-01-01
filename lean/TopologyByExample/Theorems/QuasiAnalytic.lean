/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactlyAnalyticGroupable
public import TopologyByExample.Theorems.QuasiImages
public import TopologyByExample.Theorems.QuasiPolish

/-!
# Quasi-Polish spaces as open images of Baire space

Index the nonempty basic refinements of all possible replies at a position
by natural numbers. A branch then determines a convergent play. Conversely
we can continue from any node towards any point of its region by requiring
the successive moves to refine a local base there. This extra requirement
matters in a non-Hausdorff space, where belonging to every move alone need
not identify the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

namespace QuasiAnalytic

variable {X : Type*} [TopologicalSpace X]

private structure Node (X : Type*) [TopologicalSpace X] (n : ℕ) where
  hist : Fin n → X × Set X
  region : Set X
  nonempty : region.Nonempty
  isOpen : IsOpen region

private abbrev Strategy (X : Type*) :=
  (n : ℕ) → (Fin n → X × Set X) → X × Set X → Set X

private structure Tree (X : Type*) [TopologicalSpace X] (V : Strategy X) where
  next : ∀ n, Node X n → ℕ → Node X (n + 1)
  mark : ∀ n, Node X n → ℕ → X
  marked : ∀ n s i, mark n s i ∈ s.region
  record : ∀ n s i, (next n s i).hist =
    Fin.snoc (α := fun _ ↦ X × Set X) s.hist (mark n s i, s.region)
  legal : ∀ n s i, (next n s i).region ⊆ V n s.hist (mark n s i, s.region)
  refineAt : ∀ n (s : Node X n) x, x ∈ s.region → ∀ U ∈ 𝓝 x,
    ∃ i, x ∈ (next n s i).region ∧ (next n s i).region ⊆ U

private theorem build (B : ℕ → Set X) (hb : IsTopologicalBasis (range B)) (V : Strategy X)
    (hv : ∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2) :
    Nonempty (Tree X V) := by
  let A (n) (s : Node X n) := {k : ℕ | (B k).Nonempty ∧
    ∃ x ∈ s.region, B k ⊆ V n s.hist (x, s.region)}
  have cover (n) (s : Node X n) (x : X) (hx : x ∈ s.region) (U : Set X) (hu : U ∈ 𝓝 x) :
      ∃ k ∈ A n s, x ∈ B k ∧ B k ⊆ U := by
    obtain ⟨_, ⟨k, rfl⟩, hk, hs⟩ := hb.mem_nhds_iff.mp
      (inter_mem hu (hv n s.hist (x, s.region) (s.isOpen.mem_nhds hx)).1)
    exact ⟨k, ⟨⟨x, hk⟩, x, hx, hs.trans inter_subset_right⟩, hk, hs.trans inter_subset_left⟩
  have ne (n) (s : Node X n) : (A n s).Nonempty := by
    obtain ⟨x, hx⟩ := s.nonempty
    obtain ⟨k, hk, _⟩ := cover n s x hx univ univ_mem
    exact ⟨k, hk⟩
  choose code hc using fun n s ↦ (to_countable (A n s)).exists_eq_range (ne n s)
  have ha (n) (s : Node X n) (i) : code n s i ∈ A n s := by rw [hc]; exact mem_range_self _
  choose mark hm hr using fun n s i ↦ (ha n s i).2
  refine ⟨⟨fun n s i ↦ ⟨Fin.snoc (α := fun _ ↦ X × Set X) s.hist (mark n s i, s.region),
    B (code n s i), (ha n s i).1, hb.isOpen (mem_range_self _)⟩, mark, hm,
    fun _ _ _ ↦ rfl, hr, ?_⟩⟩
  intro n s x hx U hu
  obtain ⟨k, hk, h⟩ := cover n s x hx U hu
  rw [hc] at hk
  obtain ⟨i, rfl⟩ := hk
  exact ⟨i, h⟩

variable [Nonempty X] {V : Strategy X} (T : Tree X V)

private noncomputable def path (a : ℕ → ℕ) : (n : ℕ) → Node X n :=
  Nat.rec (motive := Node X) ⟨Fin.elim0, univ, univ_nonempty, isOpen_univ⟩
    (fun n s ↦ T.next n s (a n))

private theorem branches
    (hw : ∀ p : ℕ → X × Set X, (∀ n, (p n).2 ∈ 𝓝 (p n).1) →
      (∀ n, (p (n + 1)).2 ⊆ V n (fun i ↦ p i) (p n)) →
      ∃ x, (∀ n, x ∈ (p n).2) ∧ ∀ U ∈ 𝓝 x, ∃ n, (p n).2 ⊆ U)
    (a : ℕ → ℕ) : ∃ x : X, (∀ n, x ∈ (path T a n).region) ∧
      ∀ U ∈ 𝓝 x, ∃ n, (path T a n).region ⊆ U := by
  let p (n) := (T.mark n (path T a n) (a n), (path T a n).region)
  have hist (n) : (path T a n).hist = fun i : Fin n ↦ p i.val := by
    induction n with
    | zero => exact funext fun i ↦ Fin.elim0 i
    | succ n ih =>
      change (T.next n (path T a n) (a n)).hist = _
      rw [T.record, ih]
      funext i
      refine Fin.lastCases ?_ (fun j ↦ ?_) i
      · rw [Fin.snoc_last]
        rfl
      · rw [Fin.snoc_castSucc]
        rfl
  refine hw p (fun n ↦ (path T a n).isOpen.mem_nhds (T.marked _ _ _)) ?_
  intro n
  rw [← hist]
  exact T.legal n (path T a n) (a n)

private theorem local_path (a : ℕ → ℕ) (n : ℕ) :
    ∀ᶠ b in 𝓝 a, path T b n = path T a n := by
  induction n with
  | zero => exact Eventually.of_forall fun _ ↦ rfl
  | succ n ih =>
    have h : ∀ᶠ b in 𝓝 a, b n = a n :=
      (continuous_apply n).continuousAt.preimage_mem_nhds
        ((isOpen_discrete {a n}).mem_nhds rfl)
    filter_upwards [ih, h] with b hb he
    exact congrArg₂ (T.next n) hb he

private theorem nested
    (hv : ∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2)
    (a : ℕ → ℕ) : Antitone (fun n ↦ (path T a n).region) := by
  refine antitone_nat_of_succ_le fun n ↦ ?_
  let s := path T a n
  exact (T.legal n s (a n)).trans
    (hv n s.hist (T.mark n s (a n), s.region)
      (s.isOpen.mem_nhds (T.marked n s (a n)))).2

private theorem extension (a : ℕ → ℕ) (N : ℕ) (x : X) (hx : x ∈ (path T a N).region)
    (W : ℕ → Set X) (hw : ∀ n, W n ∈ 𝓝 x) :
    ∃ b : ℕ → ℕ, (∀ i < N, b i = a i) ∧ (∀ n ≥ N, x ∈ (path T b n).region) ∧
      ∀ i, (path T b (N + i + 1)).region ⊆ W i := by
  have h (n) (s : Node X n) : ∃ i, (n < N → i = a n) ∧
      (N ≤ n → x ∈ s.region → x ∈ (T.next n s i).region ∧
        (T.next n s i).region ⊆ W (n - N)) := by
    by_cases h : N ≤ n ∧ x ∈ s.region
    · obtain ⟨i, hi⟩ := T.refineAt n s x h.2 _ (hw (n - N))
      exact ⟨i, fun h' ↦ (h.1.not_gt h').elim, fun _ _ ↦ hi⟩
    exact ⟨a n, fun _ ↦ rfl, fun h' hx ↦ (h ⟨h', hx⟩).elim⟩
  choose code hc hs using h
  let s := Nat.rec (motive := Node X) (path T a 0)
    (fun n t ↦ T.next n t (code n t))
  let b (n) := code n (s n)
  have he (n) : path T b n = s n := by
    induction n with
    | zero => rfl
    | succ n ih => exact congrArg (fun t ↦ T.next n t (b n)) ih
  have hp (n) (hn : n ≤ N) : path T b n = path T a n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      exact congrArg₂ (T.next n) (ih (Nat.le_of_succ_le hn)) (hc n (s n) hn)
  have hm (n) (hn : N ≤ n) : x ∈ (path T b n).region := by
    induction n, hn using Nat.le_induction with
    | base => rwa [hp N le_rfl]
    | succ n hn ih =>
      have hr := (hs n (s n) hn (by rwa [← he])).1
      rw [he]
      exact hr
  refine ⟨b, fun i ↦ hc i (s i), hm, fun i ↦ ?_⟩
  have hn := Nat.le_add_right N i
  have hr := (hs _ (s (N + i)) hn (by rw [← he]; exact hm _ hn)).2
  rw [Nat.add_sub_cancel_left] at hr
  rw [he]
  exact hr

private theorem quotient [T0Space X] (B : ℕ → Set X) (hb : IsTopologicalBasis (range B))
    (hv : ∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2)
    (g : (ℕ → ℕ) → X) (hg : ∀ a n, g a ∈ (path T a n).region)
    (hl : ∀ a, ∀ U ∈ 𝓝 (g a), ∃ n, (path T a n).region ⊆ U) :
    IsOpenQuotientMap g := by
  classical
  have hit (a : ℕ → ℕ) (N : ℕ) (x : X) (hx : x ∈ (path T a N).region) :
      ∃ b, (∀ i < N, b i = a i) ∧ g b = x := by
    let W (n) := if x ∈ B n then B n else univ
    have hw (n) : W n ∈ 𝓝 x := by
      unfold W
      split
      · exact (hb.isOpen (mem_range_self n)).mem_nhds ‹_›
      · exact univ_mem
    obtain ⟨b, he, hm, ht⟩ := extension T a N x hx W hw
    refine ⟨b, he, nhds_eq_nhds_iff.mp (Filter.ext fun U ↦ ⟨fun hu ↦ ?_, fun hu ↦ ?_⟩)⟩
    · obtain ⟨n, hn⟩ := hl b U hu
      have hsub : (path T b (N + n)).region ⊆ U :=
        (nested T hv b (Nat.le_add_left n N)).trans hn
      exact mem_of_superset ((path T b _).isOpen.mem_nhds (hm _ (Nat.le_add_right N n))) hsub
    · obtain ⟨_, ⟨i, rfl⟩, hi, hs⟩ := hb.mem_nhds_iff.mp hu
      have hsub := ht i
      rw [show W i = B i from ite_eq_left hi] at hsub
      exact mem_of_superset ((path T b _).isOpen.mem_nhds (hg b _)) (hsub.trans hs)
  refine ⟨fun x ↦ ?_, continuous_iff_continuousAt.mpr fun a ↦ ?_, ?_⟩
  · obtain ⟨b, _, he⟩ := hit (fun _ ↦ 0) 0 x (mem_univ _)
    exact ⟨b, he⟩
  · refine tendsto_def.mpr fun U hu ↦ ?_
    obtain ⟨n, hn⟩ := hl a U hu
    filter_upwards [local_path T a n] with b he
    exact hn (he ▸ hg b n)
  · refine isOpenMap_iff_nhds_le.mpr fun a U hu ↦ ?_
    rw [mem_map, nhds_pi, Filter.mem_pi'] at hu
    obtain ⟨I, t, ht, hs⟩ := hu
    let N := I.sup id + 1
    refine mem_of_superset ((path T a N).isOpen.mem_nhds (hg a N)) fun x hx ↦ ?_
    obtain ⟨b, he, rfl⟩ := hit a N x hx
    refine hs (Set.mem_pi.mpr fun i hi ↦ ?_)
    rw [he i (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi))]
    exact mem_of_mem_nhds (ht i)

end QuasiAnalytic

open QuasiAnalytic

variable {X : Type*} [TopologicalSpace X]

/-- A nonempty quasi-Polish space is a continuous open image of Baire space. -/
public theorem QuasiPolishSpace.exists_openQuotient [Nonempty X] (h : QuasiPolishSpace X) :
    ∃ g : (ℕ → ℕ) → X, IsOpenQuotientMap g := by
  obtain ⟨_, _, V, hv, hw⟩ := QuasiPolishSpace.game_iff.mp h
  obtain ⟨b, hc, _, hb⟩ := exists_countable_basis X
  obtain ⟨B, he⟩ := (hc.insert ∅).exists_eq_range (insert_nonempty _ _)
  have hb' : IsTopologicalBasis (range B) := he ▸ hb.insert_empty
  obtain ⟨T⟩ := build B hb' V hv
  choose g hg hl using branches T hw
  exact ⟨g, quotient T B hb' hv g hg hl⟩

/-- The open mapping characterization for nonempty Kolmogorov spaces. -/
public theorem QuasiPolishSpace.openQuotient_iff [Nonempty X] [T0Space X] :
    QuasiPolishSpace X ↔ ∃ g : (ℕ → ℕ) → X, IsOpenQuotientMap g := by
  refine ⟨QuasiPolishSpace.exists_openQuotient, ?_⟩
  rintro ⟨g, hg⟩
  have h : CompletelyQuasiMetrizableSpace (ℕ → ℕ) := .of_completelyMetrizable
  exact QuasiPolishSpace.game_iff.mpr ⟨hg.secondCountableTopology, inferInstance,
    h.convergentlyStronglyChoquet.openImage hg⟩

/-- A nonempty quasi-Polish space is a continuous image of Baire space. -/
public theorem QuasiPolishSpace.exists_nat_nat_continuous_surjective [Nonempty X]
    (h : QuasiPolishSpace X) : ∃ g : (ℕ → ℕ) → X, Continuous g ∧ Surjective g := by
  obtain ⟨g, hg⟩ := h.exists_openQuotient
  exact ⟨g, hg.continuous, hg.surjective⟩

/-- All quasi-Polish spaces are K-analytic, including the empty space. -/
public theorem QuasiPolishSpace.compactlyAnalytic (h : QuasiPolishSpace X) :
    CompactlyAnalytic X := by
  cases isEmpty_or_nonempty X
  · exact ⟨fun _ ↦ ∅, fun _ ↦ isCompact_empty, fun _ _ _ _ ↦ .of_forall fun _ ↦ empty_subset _,
      isEmptyElim⟩
  obtain ⟨g, hg, hs⟩ := h.exists_nat_nat_continuous_surjective
  exact CompactlyAnalytic.of_surjective hg hs

end TopologyByExample

end
