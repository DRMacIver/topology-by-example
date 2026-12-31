/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
public import Mathlib.Topology.Ultrafilter
import Mathlib.Order.Filter.Finite

/-!
# Ramsey triangles in bisequential spaces

Use the same free ultrafilter to take the limit of the rows and that of their
limits. A decreasing family inside the resulting ultrafilter allows the
indices to be chosen recursively. The argument only needs ultrafilters
supported by countable sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha

/-- Every converging ultrafilter contains a decreasing sequence of sets
converging to the same point. -/
@[expose] def Bisequential (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (p : Ultrafilter X), (p : Filter X) ≤ 𝓝 x →
    ∃ B : ℕ → Set X, (∀ n, B n ∈ p) ∧ Antitone B ∧ ∀ V ∈ 𝓝 x, ∃ n, B n ⊆ V

/-- The iterated-limit form of the Ramsey property. -/
@[expose] def Ramsey (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (s : ℕ → ℕ → X) (y : ℕ → X),
    (∀ i, Tendsto (s i) atTop (𝓝 (y i))) → Tendsto y atTop (𝓝 x) →
    ∃ M : Set ℕ, M.Infinite ∧ ∀ V ∈ 𝓝 x, ∃ k : ℕ,
      ∀ i ∈ M, ∀ j ∈ M, k < i → i < j → s i j ∈ V

variable {X : Type*} [TopologicalSpace X]

/-- A converging ultrafilter containing the given set supplies a sequence
from it to the given closure point. -/
theorem Bisequential.frechet (h : Bisequential X) : FrechetUrysohnSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨p, ha, hp⟩ := mem_closure_iff_ultrafilter.mp hx
  obtain ⟨B, hb, hd, hv⟩ := h x p hp
  choose u hu using fun n ↦ Ultrafilter.nonempty_of_mem (inter_mem ha (hb n))
  refine ⟨u, fun n ↦ (hu n).1, fun V hV ↦ ?_⟩
  obtain ⟨n, hn⟩ := hv V hV
  exact (eventually_ge_atTop n).mono fun i hi ↦ hn (hd hi (hu i).2)

omit [TopologicalSpace X] in
/-- Choose increasing indices and depths. A new index meets the finitely
many earlier row requirements and gives a large section at its own depth. -/
private theorem triangle (s : ℕ → ℕ → X) (B : ℕ → Set X)
    (hb : ∀ k, ∀ᶠ i in hyperfilter ℕ, ∀ᶠ j in hyperfilter ℕ, s i j ∈ B k) :
    ∃ f : ℕ → ℕ × ℕ, StrictMono (fun n ↦ (f n).1) ∧ StrictMono (fun n ↦ (f n).2) ∧
      ∀ i j, i < j → s (f i).1 (f j).1 ∈ B (f i).2 := by
  let P (a : ℕ × ℕ) := ∀ᶠ j in hyperfilter ℕ, s a.1 j ∈ B a.2
  let R (a b : ℕ × ℕ) := a.1 < b.1 ∧ a.2 < b.2 ∧ s a.1 b.1 ∈ B a.2
  have step (F : Finset (ℕ × ℕ)) (hf : ∀ a ∈ F, P a) : ∃ b, P b ∧ ∀ a ∈ F, R a b := by
    let k := F.sup Prod.snd + 1
    have he : ∀ᶠ j in hyperfilter ℕ, ∀ a ∈ F, a.1 < j ∧ s a.1 j ∈ B a.2 :=
      (eventually_all_finset F).mpr fun a ha ↦
        ((eventually_gt_atTop a.1).filter_mono Nat.hyperfilter_le_atTop).and (hf a ha)
    obtain ⟨j, hj, he'⟩ := ((hb k).and he).exists
    exact ⟨(j, k), hj, fun a ha ↦ ⟨(he' a ha).1,
      Nat.lt_succ_of_le (Finset.le_sup (f := Prod.snd) ha), (he' a ha).2⟩⟩
  obtain ⟨f, -, h⟩ := exists_seq_of_forall_finset_exists P R step
  exact ⟨f, fun i j hij ↦ (h i j hij).1, fun i j hij ↦ (h i j hij).2.1,
    fun i j hij ↦ (h i j hij).2.2⟩

/-- Even restricting the bisequentiality assumption to countably supported
ultrafilters suffices for the triangular selection. -/
theorem ramsey_of_ultrafilters
    (h : ∀ (x : X) (p : Ultrafilter X), (p : Filter X) ≤ 𝓝 x →
      ∀ C : Set X, C.Countable → C ∈ p →
      ∃ B : ℕ → Set X, (∀ n, B n ∈ p) ∧ Antitone B ∧ ∀ V ∈ 𝓝 x, ∃ n, B n ⊆ V) :
    Ramsey X := by
  intro x s y hs hy
  let p := (hyperfilter ℕ).bind fun i ↦ (hyperfilter ℕ).map (s i)
  have hp : (p : Filter X) ≤ 𝓝 x := by
    refine le_nhds_iff.mpr fun U hx hu ↦ ?_
    change ∀ᶠ i in hyperfilter ℕ, ∀ᶠ j in hyperfilter ℕ, s i j ∈ U
    filter_upwards [(hy.eventually (hu.eventually_mem hx)).filter_mono
      Nat.hyperfilter_le_atTop] with i hi
    exact ((hs i).eventually (hu.eventually_mem hi)).filter_mono Nat.hyperfilter_le_atTop
  have hc : (⋃ i, range (s i)) ∈ p := by
    change ∀ᶠ i in hyperfilter ℕ, ∀ᶠ j in hyperfilter ℕ, s i j ∈ ⋃ n, range (s n)
    exact Eventually.of_forall fun i ↦ Eventually.of_forall fun j ↦
      mem_iUnion.mpr ⟨i, mem_range_self _⟩
  obtain ⟨B, hb, hd, hv⟩ := h x p hp _ (countable_iUnion fun _ ↦ countable_range _) hc
  obtain ⟨f, hi, hk, he⟩ := triangle s B hb
  refine ⟨range (fun n ↦ (f n).1), infinite_range_of_injective hi.injective, fun V hV ↦ ?_⟩
  obtain ⟨n, hn⟩ := hv V hV
  refine ⟨(f n).1, ?_⟩
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hni hij
  exact hn (hd ((hi.lt_iff_lt.mp hni).le.trans (hk.id_le i)) (he i j (hi.lt_iff_lt.mp hij)))

/-- Bisequential spaces have the Ramsey property. -/
theorem Bisequential.ramsey (h : Bisequential X) : Ramsey X :=
  ramsey_of_ultrafilters fun x p hp _ _ _ ↦ h x p hp

/-- The triangle contains infinitely many points of every selected row.
A neighbourhood may have exceptions in only finitely many selected rows,
and in each of them only finitely many exceptions. -/
theorem Ramsey.three (h : Ramsey X) : Space .three X := by
  refine ⟨fun x S hs _ ↦ ?_⟩
  choose s hi hm ht using fun i ↦ tendsto_of_infinite (hs i).2.2 (hs i).2.1
  obtain ⟨M, hM, he⟩ := h x s (fun _ ↦ x) ht tendsto_const_nhds
  let A := ⋃ i ∈ M, s i '' (M \ Iic i)
  have hit (i) (h : i ∈ M) : (S i ∩ A).Infinite := by
    refine ((hM.sdiff (finite_Iic i)).image (hi i).injOn).mono ?_
    rintro _ ⟨j, hj, rfl⟩
    exact ⟨hm i j, mem_iUnion₂.mpr ⟨i, h, j, hj, rfl⟩⟩
  have ha : A ⊆ ⋃ n, S n := by
    intro v hv
    obtain ⟨i, -, j, -, rfl⟩ := mem_iUnion₂.mp hv
    exact mem_iUnion.mpr ⟨i, hm i j⟩
  obtain ⟨i, hi'⟩ := hM.nonempty
  refine ⟨A, ha, (countable_iUnion fun n ↦ (hs n).1).mono ha, (hit i hi').mono
    inter_subset_right, ?_, hM.mono hit⟩
  intro V hV
  obtain ⟨k, hk⟩ := he V hV
  refine ((finite_Iic k).biUnion fun n _ ↦ (hs n).2.2 V hV).subset ?_
  rintro v ⟨hv, hn⟩
  obtain ⟨a, ha, b, hb, rfl⟩ := mem_iUnion₂.mp hv
  exact mem_iUnion₂.mpr ⟨a, le_of_not_gt fun h' ↦ hn (hk a ha b hb.1 h'
    (lt_of_not_ge hb.2)), hm a b, hn⟩

end TopologyByExample.Alpha
