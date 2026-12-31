/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetGroup.Plays
public import TopologyByExample.Theorems.ChoquetGroup.Series
public import TopologyByExample.Theorems.CompleteProperties
public import Mathlib.Data.Nat.Pairing

/-!
# Kernels of countable systems

A totally bounded kernel gives complete covers. An unbounded kernel
allows every colour to be prescribed within each equivalence class.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ChoquetGroup

noncomputable section

variable {G : Type*} [TopologicalSpace G] [Group G]
  [IsTopologicalGroup G] [LindelofSpace G] [StronglyChoquetSpace G]
variable {A : Set (Window G)}

/-- For each identity neighbourhood V, the union of the translates zV
over the kernel contains one of the chosen neighbourhoods. -/
theorem Good.open_kernel (ha : Good A) (V : Window G) :
    ∃ U ∈ A, ∀ g ∈ U.val, ∃ z ∈ kernel A, g ∈ left z V := by
  obtain ⟨w, W, hw, h⟩ := ha.somewhere_dense (half V).property.1 ⟨_, one _⟩
  refine ⟨half W, ha.down hw, fun g hg => ?_⟩
  have hf (f : G → G) : Small A (pure g) f := by
    intro U hu
    refine ⟨{g}, mem_pure.mpr rfl, ?_⟩
    rintro _ rfl _ rfl
    simpa only [div_self'] using one U
  have hmatch : Match A (pure g) (half V).val (half V).val := by
    refine ⟨w, half W, ha.down hw, fun x hx => h x (half_subset _ hx), eventually_pure.mpr ?_⟩
    intro x hx
    apply h
    change g⁻¹ * x / w ∈ W.val
    rw [mul_div_assoc]
    exact multiply W (inverse hg) hx
  obtain ⟨x, hx, y, hy, hz⟩ :=
    ha.solve ⟨hf _, hf _⟩ (half V).property.1 (half V).property.1 hmatch
  refine ⟨g / (x / y), ?_, ?_⟩
  · intro U hu
    exact right_symm (show x / y ∈ right g U from eventually_pure.mp (hz U hu))
  · change (g / (x / y))⁻¹ * g ∈ V.val
    simpa [div_eq_mul_inv, mul_assoc] using multiply V hx (inverse hy)

/-- A filter Cauchy for both uniformities converges. If not, a Lindelöf
subcover would supply a countable system already witnessing failure. -/
theorem complete {F : Filter G} [F.NeBot] (hf : Both univ F) : ∃ x, F ≤ 𝓝 x := by
  by_contra! h
  have bad (x : G) : ∃ U : Window G, right x U ∉ F := by
    by_contra! h'
    exact h x (fun s hs => by
      obtain ⟨U, hu⟩ := right_subset hs
      exact mem_of_superset (h' U) hu)
  choose V hv using bad
  obtain ⟨g, hg⟩ := subcover (fun x => right x (half (V x))) (fun _ => right_open _ _)
    (fun _ => mem_right _ _)
  obtain ⟨A, ha, hA⟩ := extend (range (fun i => half (V (g i)))) (countable_range _)
  obtain ⟨z, hz⟩ := ha.complete
    ⟨fun U _ => hf.1 U trivial, fun U _ => hf.2 U trivial⟩
  obtain ⟨i, hi⟩ := hg z
  apply hv (g i)
  exact (hz _ (hA (mem_range_self i))).mono fun y hy => right_trans hi (right_symm hy)

end

noncomputable section

variable {G : Type*} [TopologicalSpace G] [Group G]
  [IsTopologicalGroup G] [LindelofSpace G] [StronglyChoquetSpace G]

/-- Total boundedness of the kernel for the left uniformity. -/
@[expose] def Bounded (A : Set (Window G)) : Prop :=
  ∀ V : Window G, ∃ D : Set G, D.Finite ∧ ∀ h ∈ kernel A, ∃ z ∈ D, h ∈ left z V

namespace Good

variable {A : Set (Window G)} (ha : Good A)

include ha

/-- For each target scale some member of the system can be covered
by finitely many left translates of the target. -/
private theorem finite_cover (hb : Bounded A) (V : Window G) :
    ∃ U ∈ A, ∃ D : Set G, D.Finite ∧ ∀ x ∈ U.val, ∃ z ∈ D, x ∈ left z V := by
  obtain ⟨U, hu, hop⟩ := ha.open_kernel (half V)
  obtain ⟨D, hd, hd'⟩ := hb (half V)
  refine ⟨U, hu, D, hd, fun x hx => ?_⟩
  obtain ⟨h, hh, hh'⟩ := hop x hx
  obtain ⟨z, hz, hz'⟩ := hd' h hh
  exact ⟨z, hz, left_trans hz' hh'⟩

/-- An ultrafilter meeting the prescribed covers is Cauchy for both
uniformities, since it picks one member of every finite cover. -/
theorem complete_covers (hb : Bounded A) : CompleteCovers G := by
  obtain ⟨u, hu⟩ := ha.countable.exists_eq_range ⟨_, ha.full_mem⟩
  refine ⟨fun n x => left x (u n) ∩ Inv.inv ⁻¹' left x⁻¹ (u n),
    fun n x => inter_mem ((left_open _ _).mem_nhds (mem_left _ _))
      (continuous_inv.continuousAt.preimage_mem_nhds ((left_open _ _).mem_nhds (mem_left _ _))),
    ?_⟩
  intro F h
  choose x hx using h
  have test (f : G → G) (ok : ∀ n, f ⁻¹' left (f (x n)) (u n) ∈ F) :
      Small univ (F : Filter G) (fun y => (f y)⁻¹) := by
    intro V _
    obtain ⟨U, hU, D, hd, hD⟩ := ha.finite_cover hb (half V)
    obtain ⟨n, rfl⟩ := (show U ∈ range u from hu ▸ hU)
    let s (z : G) := f ⁻¹' left (f (x n) * z) (half V)
    have hs : (⋃ z ∈ D, s z) ∈ F := by
      apply mem_of_superset (ok n)
      intro y hy
      obtain ⟨z, hz, hz'⟩ := hD ((f (x n))⁻¹ * f y) hy
      refine mem_iUnion₂.mpr ⟨z, hz, ?_⟩
      change (f (x n) * z)⁻¹ * f y ∈ (half V).val
      simpa [left, mul_assoc] using hz'
    obtain ⟨z, _, hz⟩ := (Ultrafilter.finite_biUnion_mem_iff hd).mp hs
    refine ⟨s z, hz, fun a ha b hb => ?_⟩
    rw [div_eq_mul_inv, inv_inv]
    exact left_trans (left_symm (show f a ∈ left (f (x n) * z) (half V) from ha)) hb
  apply ChoquetGroup.complete
  have h₁ := test Inv.inv (fun n => mem_of_superset (hx n) inter_subset_right)
  simp only [inv_inv] at h₁
  exact ⟨h₁, test id (fun n => mem_of_superset (hx n) inter_subset_left)⟩

/-- Failure of complete covers forces unboundedness in every system. -/
theorem unbounded (h : ¬ CompleteCovers G) :
    ∃ V : Window G, ∀ D : Set G, D.Finite → ∃ y ∈ kernel A, ∀ z ∈ D, y ∉ left z V := by
  have hn : ¬ Bounded A := fun hb => h (ha.complete_covers hb)
  unfold Bounded at hn
  push Not at hn
  exact hn

end Good

end

noncomputable section

variable {G : Type*} [TopologicalSpace G] [Group G]
  [IsTopologicalGroup G] [LindelofSpace G] [StronglyChoquetSpace G]

/-- Repeatedly take a new, widely separated point in a prescribed
coset. The countably many cosets come from a Lindelöf subcover. -/
theorem Good.label {A : Set (Window G)} (ha : Good A) (h : ¬ CompleteCovers G) :
    ∃ U S O, Label A U S O := by
  obtain ⟨V, hv⟩ := ha.unbounded h
  let W := half (half (half V))
  obtain ⟨g, hg⟩ := subcover (fun x => left x W) (fun _ => left_open _ _) (fun _ => mem_left _ _)
  let a (n : ℕ) := g (Nat.unpair n).1
  have sep (n : ℕ) (t : Fin n → G) :
      ∃ z, (∃ h ∈ kernel A, z = a n * h) ∧ ∀ i : Fin n, z ∉ left (t i) V := by
    obtain ⟨h, hh, ht⟩ := hv (range fun i => (a n)⁻¹ * t i) (finite_range _)
    refine ⟨_, ⟨h, hh, rfl⟩, fun i hi => ht _ (mem_range_self i) ?_⟩
    simpa [left, mul_assoc] using hi
  obtain ⟨c, hc⟩ := play (fun n (t : Fin n → G) =>
    {z | (∃ h ∈ kernel A, z = a n * h) ∧ ∀ i : Fin n, z ∉ left (t i) V}) sep
  have dis (i j : ℕ) (h : i < j) : Disjoint (left (c i) (half V)) (left (c j) (half V)) :=
    disjoint_left.mpr fun _ hi hj => (hc j).2 ⟨i, h⟩ (left_trans hi (left_symm hj))
  let O (n : ℕ) := ⋃ i, left (c (Nat.pair i n)) (half V)
  let E := (⋃ n, ⋃ i, left (c (Nat.pair i n)) (half (half V)))
  refine ⟨W, closure E, O, isClosed_closure, ?_, fun _ => isOpen_iUnion fun _ =>
    left_open _ _, ?_, ?_⟩
  · intro z hz
    obtain ⟨q, hq, hq'⟩ := mem_closure_iff.mp hz _ (left_open z (half (half V))) (mem_left _ _)
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hq'
    exact mem_iUnion₂.mpr ⟨n, i, left_trans hi (left_symm hq)⟩
  · intro m n h
    refine disjoint_iUnion_left.mpr fun i => disjoint_iUnion_right.mpr fun j => ?_
    have hne : Nat.pair i m ≠ Nat.pair j n := fun e => h (Nat.pair_eq_pair.mp e).2
    exact hne.lt_or_gt.elim (dis _ _) (fun h => (dis _ _ h).symm)
  · intro x n
    obtain ⟨i, hi⟩ := hg x
    let k := Nat.pair i n
    let y := c k * ((g i)⁻¹ * x)
    have hy : y ∈ left (c k) W := by simpa [left, y] using hi
    refine ⟨y, ?_, fun z hz => ?_⟩
    · obtain ⟨h, hh, he⟩ := (hc k).1
      have hak : a k = g i := by simp [a, k]
      intro U hu
      obtain ⟨D, hd, hd'⟩ := ha.conjugate hu (g i)
      have eq : y / x = g i * h / g i := by simp [y, he, hak, div_eq_mul_inv, mul_assoc]
      change y / x ∈ U.val
      rw [eq]
      exact hd' _ (hh _ hd)
    · have hz' : z ∈ left (c k) (half (half V)) := left_trans hy hz
      exact ⟨subset_closure (mem_iUnion₂.mpr ⟨n, i, hz'⟩),
        mem_iUnion.mpr ⟨i, half_subset _ hz'⟩⟩

end

end TopologyByExample.ChoquetGroup
