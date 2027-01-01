/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Selection
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Finitely many sites in each quasicomponent

For a fixed bit, colour a whole class by this bit as soon as any of its members
has this colour. On finite classes this gives a continuous open map between cubes.
This reduces the case of finitely many sites per quasicomponent to one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace PiNat

namespace TopologyByExample.LiphamComplexity
namespace Variable

variable {ι : Type*} {d : ℕ → (ℕ → ℕ) → ι} {b : Bool}

variable {κ : Type*}

open scoped Classical in
private noncomputable def collapse (q : ι → κ) (b : Bool) (c : ι → Bool) (k : κ) : Bool :=
  if ∃ i, q i = k ∧ c i = b then b else !b

private theorem collapse_iff {q : ι → κ} {c : ι → Bool} {k : κ} :
    collapse q b c k = b ↔ ∃ i, q i = k ∧ c i = b := by
  classical
  unfold collapse
  split
  · exact iff_of_true rfl ‹_›
  · exact iff_of_false (fun h ↦ (Bool.not_eq_self _).mp h) ‹_›

private theorem continuous_collapse (b : Bool) {q : ι → κ}
    (hf : ∀ k, (q ⁻¹' {k}).Finite) : Continuous (collapse q b) := by
  apply continuous_pi
  intro k
  rw [continuous_bool_rng b]
  have he : (fun c ↦ collapse q b c k) ⁻¹' {b} =
      ⋃ i ∈ q ⁻¹' {k}, {c : ι → Bool | c i = b} := by
    ext c
    simp only [mem_preimage, mem_singleton_iff, collapse_iff, mem_iUnion, mem_ofPred_eq,
      exists_prop]
  rw [he]
  exact (hf k).isClopen_biUnion fun i _ ↦ (isClopen_discrete {b}).preimage
    (show Continuous (fun c : ι → Bool ↦ c i) from continuous_apply i)

private theorem open_collapse (b : Bool) {q : ι → κ} (hq : Function.Surjective q) :
    IsOpenMap (collapse q b) := by
  classical
  intro U hu
  apply isOpen_iff_forall_mem_open.mpr
  rintro _ ⟨c, hc, rfl⟩
  let s (v : κ → Bool) (i : ι) :=
    if v (q i) = collapse q b c (q i) then c i else v (q i)
  have hs : Continuous s := by
    refine continuous_pi fun i ↦ ?_
    let f (u : Bool) := if u = collapse q b c (q i) then c i else u
    exact (continuous_of_discreteTopology (f := f)).comp (continuous_apply (q i))
  have hr (v : κ → Bool) : collapse q b (s v) = v := by
    funext k
    have hh : collapse q b (s v) k = b ↔ v k = b := by
      rw [collapse_iff]
      by_cases h : v k = collapse q b c k
      · have he (i) (hi : q i = k) : s v i = c i := by simp [s, hi, h]
        rw [h, collapse_iff]
        exact ⟨fun ⟨i, hi, h'⟩ ↦ ⟨i, hi, (he i hi).symm.trans h'⟩,
          fun ⟨i, hi, h'⟩ ↦ ⟨i, hi, (he i hi).trans h'⟩⟩
      · have he (i) (hi : q i = k) : s v i = v k := by simp [s, hi, h]
        refine ⟨fun ⟨i, hi, h'⟩ ↦ (he i hi).symm.trans h', fun h' ↦ ?_⟩
        obtain ⟨i, hi⟩ := hq k
        exact ⟨i, hi, (he i hi).trans h'⟩
    exact (show ∀ u w t : Bool, (u = t ↔ w = t) → u = w from by decide) _ _ _ hh
  have hsc : s (collapse q b c) = c := by funext i; simp [s]
  refine ⟨s ⁻¹' U, fun v hv ↦ ⟨s v, hv, hr v⟩, hu.preimage hs, ?_⟩
  rwa [mem_preimage, hsc]

variable {Y : Type*} [TopologicalSpace Y] {e : ι → Y}

/-- Each site can be separated by a clopen from all but finitely many other
sites, with the clopen allowed to depend on the pair. -/
def FiniteClasses (e : ι → Y) : Prop :=
  ∀ i, ∃ F : Set ι, F.Finite ∧
    ∀ j ∉ F, ∃ C : Set Y, IsClopen C ∧ e i ∈ C ∧ e j ∉ C

theorem Distinguishes.finiteClasses (he : Distinguishes e) : FiniteClasses e :=
  fun i ↦ ⟨{i}, finite_singleton i, fun j hj ↦ he i j (Ne.symm hj)⟩

private theorem reduce_classes {T : Type*} [TopologicalSpace T] [TotallySeparatedSpace T]
    [T1Space T]
    {r : Y → T} (hr : Continuous r) (hf : ∀ k, ((r ∘ e) ⁻¹' {k}).Finite)
    (hd : ∀ n, Continuous (e ∘ d n)) (hp : ¬IsMeagre (masks d b univ)) :
    ∃ f : Y → (ℕ → ℕ), Continuous f ∧ ∃ F : Set ι, F.Finite ∧
      ∀ i n, d n (f (e i)) = i → i ∈ F := by
  let q := Set.rangeFactorization (r ∘ e)
  have hfs (k : range (r ∘ e)) : (q ⁻¹' {k}).Finite :=
    (hf k.val).subset fun _ h ↦ congrArg Subtype.val (show q _ = k from h)
  let u (n : ℕ) := q ∘ d n
  have hu (n) : Continuous (Subtype.val ∘ u n) := hr.comp (hd n)
  have hn : ¬IsMeagre (masks u b univ) := by
    intro hm
    apply hp ((hm.preimage_of_isOpenMap (continuous_collapse b hfs)
      (open_collapse b (show Function.Surjective q from
        Set.rangeFactorization_surjective))).mono ?_)
    rintro c ⟨z, hz, h⟩
    exact ⟨z, hz, fun n ↦ collapse_iff.mpr ⟨d n z, rfl, h n⟩⟩
  have he : Distinguishes (Subtype.val : range (r ∘ e) → T) :=
    fun _ _ h ↦ exists_isClopen_of_totally_separated (mt Subtype.ext h)
  obtain ⟨g, hg, F, hF, h⟩ := continuous_choice he hu hn
  refine ⟨g ∘ r, hg.comp hr, q ⁻¹' F, ?_, fun i n hi ↦ h (q i) n (congrArg q hi)⟩
  exact (hF.biUnion fun k _ ↦ hfs k).subset fun i hi ↦
    mem_iUnion₂.mpr ⟨q i, hi, mem_singleton _⟩

/-- The diagonal selection with finitely many sites in each quasicomponent.
No separation axiom on the region itself is needed. -/
theorem continuous_choice_finite (he : FiniteClasses e)
    (hd : ∀ n, Continuous (e ∘ d n)) (hp : ¬IsMeagre (masks d b univ)) :
    ∃ f : Y → (ℕ → ℕ), Continuous f ∧ ∃ F : Set ι, F.Finite ∧
      ∀ i n, d n (f (e i)) = i → i ∈ F := by
  classical
  let A := {C : Set Y // IsClopen C}
  let r (y : Y) (C : A) : Bool := decide (y ∈ C.val)
  have hr : Continuous r := by
    refine continuous_pi fun C ↦ (continuous_bool_rng true).mpr ?_
    convert C.property using 1
    ext
    simp [r]
  refine reduce_classes hr (fun k ↦ ?_) hd hp
  by_cases hn : ∃ i, r (e i) = k
  · obtain ⟨i, rfl⟩ := hn
    obtain ⟨F, hF, h⟩ := he i
    refine hF.subset fun j hj ↦ ?_
    by_contra h'
    obtain ⟨C, hc, hi, hj'⟩ := h j h'
    have hq := congrFun (show r (e j) = r (e i) from hj) (⟨C, hc⟩ : A)
    simp [r, hi, hj'] at hq
  · exact finite_empty.subset fun i h ↦ (hn ⟨i, h⟩).elim

end Variable
end TopologyByExample.LiphamComplexity
