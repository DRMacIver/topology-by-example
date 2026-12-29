/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.HasClosedPoint
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Ultrafilter

/-!
# Pairs attached to a dense set of real labels

Use a dense set of labels as isolated points. Each real number supplies a
pair of indistinguishable points. Its neighbourhoods are determined by an
ultrafilter on the isolated points along which their labels converge to
the given number. At a label already present we use the principal
ultrafilter. The resulting space is extremally disconnected, has finite
singleton closures and maps continuously onto the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UltrafilterPairs

/-- An ultrafilter for each real number, principal at labels already present. -/
structure Labels (A : Type) where
  /-- The labels of isolated points. -/
  f : A → ℝ
  /-- An ultrafilter approaching each real number. -/
  u : ℝ → Ultrafilter A
  /-- The convergence condition. -/
  limit : ∀ r, Tendsto f (u r) (𝓝 r)
  /-- A label already present uses its own point. -/
  principal : ∀ a, u (f a) = pure a

variable {A : Type}

/-- Choose principal ultrafilters whenever possible. -/
noncomputable def ofDense (f : A → ℝ) (hi : Function.Injective f) (hd : DenseRange f) :
    Labels A := by
  have h (r : ℝ) : ∃ p : Ultrafilter A, Tendsto f p (𝓝 r) ∧
      ∀ a, f a = r → p = pure a := by
    by_cases hr : r ∈ range f
    · obtain ⟨a, rfl⟩ := hr
      refine ⟨pure a, ?_, fun b hb ↦ congrArg pure (hi hb).symm⟩
      exact fun _ hu ↦ Ultrafilter.mem_pure.mpr (mem_of_mem_nhds hu)
    obtain ⟨p, hp⟩ := exists_ultrafilter_iff.mpr
      (show (comap f (𝓝 r)).NeBot from comap_neBot_iff.mpr fun _ hu ↦ hd.mem_nhds hu)
    exact ⟨p, tendsto_iff_comap.mpr hp, fun a ha ↦ (hr ⟨a, ha⟩).elim⟩
  choose p hp he using h
  exact ⟨f, p, hp, fun a ↦ he _ a rfl⟩

/-- Isolated points and two points over each real number. -/
inductive Space (L : Labels A)
  | pt (a : A)
  | twin (r : ℝ) (b : Bool)

open Space

variable {L : Labels A}

instance : Nontrivial (Space L) :=
  ⟨twin 0 false, twin 0 true, by intro h; cases h⟩

/-- The label map on the enlarged space. -/
def label : Space L → ℝ
  | pt a => L.f a
  | twin r _ => r

theorem surjective_label : Function.Surjective (label (L := L)) :=
  fun r ↦ ⟨twin r false, rfl⟩

instance : TopologicalSpace (Space L) where
  IsOpen U := ∀ r b, twin r b ∈ U → (∀ c, twin r c ∈ U) ∧ pt ⁻¹' U ∈ L.u r
  isOpen_univ := fun _ _ _ ↦ ⟨fun _ ↦ trivial, univ_mem⟩
  isOpen_inter U V h k r b hx :=
    ⟨fun c ↦ ⟨(h r b hx.1).1 c, (k r b hx.2).1 c⟩,
      inter_mem (h r b hx.1).2 (k r b hx.2).2⟩
  isOpen_sUnion S ho r b hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    exact ⟨fun c ↦ mem_sUnion.mpr ⟨U, hu, (ho U hu r b hx).1 c⟩,
      mem_of_superset (ho U hu r b hx).2 (preimage_mono (subset_sUnion_of_mem hu))⟩

theorem open_pt (a : A) : IsOpen ({pt a} : Set (Space L)) := by
  intro r b h
  cases h

/-- An open neighbourhood of a pair with a specified trace. -/
def block (L : Labels A) (r : ℝ) (B : Set A) : Set (Space L) :=
  range (twin r) ∪ pt '' B

theorem twin_mem (r : ℝ) (b : Bool) (B : Set A) : twin r b ∈ block L r B :=
  Or.inl (mem_range_self _)

theorem twin_mem_iff {r s : ℝ} {b : Bool} {B : Set A} :
    twin r b ∈ block L s B ↔ r = s := by
  refine ⟨?_, fun h ↦ h ▸ twin_mem _ _ _⟩
  rintro (⟨c, h⟩ | ⟨a, -, h⟩) <;> cases h
  rfl

theorem open_block {B : Set A} {r : ℝ} (h : B ∈ L.u r) : IsOpen (block L r B) := by
  intro s b hs
  obtain rfl := twin_mem_iff.mp hs
  exact ⟨fun c ↦ twin_mem _ _ _, mem_of_superset h fun a ha ↦
    Or.inr (mem_image_of_mem _ ha)⟩

theorem denseIsolatedPoints : DenseIsolatedPoints (Space L) := by
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨a | ⟨r, b⟩, hx⟩
  · exact ⟨_, hx, open_pt _⟩
  obtain ⟨a, ha⟩ := Filter.nonempty_of_mem (ho r b hx).2
  exact ⟨pt a, ha, open_pt _⟩

theorem continuous_label : Continuous (label (L := L)) := by
  refine continuous_def.mpr fun U ho r b hx ↦ ?_
  exact ⟨fun _ ↦ hx, L.limit r (ho.mem_nhds hx)⟩

theorem not_hasClosedPoint : ¬ HasClosedPoint (Space L) := by
  rintro ⟨x, hx⟩
  cases x with
  | pt a =>
    have h := (hx.isOpen_compl (L.f a) false (by simp)).2
    rw [L.principal, Ultrafilter.mem_pure] at h
    exact h rfl
  | twin r b =>
    have h := (hx.isOpen_compl r (!b) (by cases b <;> simp)).1 b
    exact h rfl

theorem finite_closure_singleton (x : Space L) : (closure {x}).Finite := by
  refine ((finite_singleton x).union (finite_range (twin (L := L) (label x)))).subset ?_
  rintro (a | ⟨r, b⟩) hx
  · exact Or.inl ((specializes_iff_mem_closure.mpr hx).mem_open (open_pt a) rfl).symm
  have he : label x = r :=
    ((specializes_iff_mem_closure.mpr hx).map continuous_label).eq
  exact Or.inr ⟨b, by rw [he]⟩

instance : ExtremallyDisconnected (Space L) where
  open_closure U ho := by
    intro r b hx
    have he : pt ⁻¹' U ∈ L.u r := by
      by_contra hn
      have hc := Ultrafilter.compl_mem_iff_notMem.mpr hn
      obtain ⟨x, hm, hu⟩ := mem_closure_iff.mp hx _ (open_block hc) (twin_mem _ _ _)
      rcases hm with ⟨c, rfl⟩ | ⟨a, ha, rfl⟩
      · exact hn (ho r c hu).2
      exact ha hu
    refine ⟨fun c ↦ ?_, mem_of_superset he (preimage_mono subset_closure)⟩
    exact mem_closure_iff.mpr fun V hv hm ↦ mem_closure_iff.mp hx V hv ((hv r c hm).1 b)

end TopologyByExample.UltrafilterPairs
