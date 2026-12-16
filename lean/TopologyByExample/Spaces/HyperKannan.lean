/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KannanPropagation
import all TopologyByExample.Spaces.KannanPropagation
import Mathlib.Order.Filter.AtTopBot.CountablyGenerated
import Mathlib.Topology.Irreducible

/-!
# A hyperconnected Kannan space

Keep the nonempty open sets containing many entire odd layers, measured
by the product filter of two incomparable ultrafilters. The new topology
has the same continuous self-maps as the original one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.HyperKannan

open Kannan Kannan.Space

/-- The product filter from two distinct roots. -/
def G : Filter (D × D) := (u 0 [] : Filter D) ×ˢ (u 1 [] : Filter D)

instance : G.NeBot := by unfold G; infer_instance

/-- Encode pairs of letters by odd integers. -/
def index (p : D × D) : ℤ := 2 * reindex (D × D) ℤ p + 1

/-- The pair indexing the layer at an odd node, with arbitrary values elsewhere. -/
def read : Kannan.Space → D × D
  | .pt i _ => (reindex (D × D) ℤ).symm ((i - 1) / 2)
  | _ => default

private theorem read_layer {p : D × D} {x : Kannan.Space} (h : x ∈ layer (index p)) :
    read x = p := by
  obtain ⟨y, rfl⟩ := h
  simp [read, index]

private theorem no_map (i : ℤ) (x : Node) (g : D → D × D)
    (hg : Tendsto g (u i x : Filter D) G) : False := by
  by_cases he : pt i x = pt 0 []
  · apply u_ne (show pt i x ≠ pt 1 [] by simp [he]) (Prod.snd ∘ g)
    exact Ultrafilter.eq_of_le (tendsto_snd.comp hg)
  apply u_ne he (Prod.fst ∘ g)
  exact Ultrafilter.eq_of_le (tendsto_fst.comp hg)

/-- The points of the coarser topology. -/
def Space := Kannan.Space

/-- The original point set identified with the new one. -/
def old : Kannan.Space ≃ Space := Equiv.refl _

instance : Nontrivial Space := old.injective.nontrivial
instance : Countable Space := old.surjective.countable

/-- A nonempty open set must contain whole layers on a filter-large set. -/
structure Open (U : Set Space) : Prop where
  /-- Openness in the original topology. -/
  orig : IsOpen (old ⁻¹' U)
  /-- The additional condition on odd layers. -/
  full : U.Nonempty → ∀ᶠ p in G, layer (index p) ⊆ old ⁻¹' U

instance : TopologicalSpace Space where
  IsOpen := Open
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ Eventually.of_forall fun _ ↦ subset_univ _⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.orig.inter hv.orig, ?_⟩
    rintro ⟨z, hz, hz'⟩
    filter_upwards [hu.full ⟨z, hz⟩, hv.full ⟨z, hz'⟩] with p h h'
    exact subset_inter h h'
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs _ hu).orig
    rintro ⟨z, U, hu, hz⟩
    exact ((hs _ hu).full ⟨z, hz⟩).mono fun _ h ↦ h.trans (preimage_mono (subset_sUnion_of_mem hu))

private theorem op {U : Set Space} : IsOpen U ↔ Open U := Iff.rfl

/-- All nonempty opens share an odd layer in pairs. -/
theorem hyperconnected : PreirreducibleSpace Space := by
  refine ⟨fun U V hu hv hne hne' ↦ ?_⟩
  obtain ⟨p, hp, hp'⟩ := (((op.mp hu).full (hne.mono inter_subset_right)).and
    ((op.mp hv).full (hne'.mono inter_subset_right))).exists
  exact ⟨old (pt (index p) []), trivial, hp (mem_range_self _), hp' (mem_range_self _)⟩

instance : T1Space Space := by
  constructor
  intro z
  apply isOpen_compl_iff.mp
  refine op.mpr ⟨?_, fun _ ↦ ?_⟩
  · have he : old ⁻¹' {z} = {old.symm z} := by ext; simp [Equiv.eq_symm_apply]
    rw [preimage_compl, he]
    exact isOpen_compl_singleton
  have h : ∀ᶠ p in G, (read (old.symm z)).1.1 < p.1.1 :=
    tendsto_fst.eventually (late 0 [] _)
  filter_upwards [h] with p hp x hx
  intro he
  have e : old x = z := he
  rw [← e, Equiv.symm_apply_apply, read_layer hx] at hp
  exact lt_irrefl _ hp

private def extra (S : Set (D × D)) := ⋃ p ∈ S, layer (index p)

private theorem read_extra {S : Set (D × D)} {x : Kannan.Space}
    (h : x ∈ extra S) : read x ∈ S := by
  obtain ⟨p, hp, hx⟩ := mem_iUnion₂.mp h
  exact (read_layer hx).symm ▸ hp

private theorem enlarge {V : Set Kannan.Space} (hv : IsOpen V) {S : Set (D × D)}
    (hs : S ∈ G) : IsOpen (old.symm ⁻¹' (V ∪ extra S)) := by
  apply op.mpr
  have e : old ⁻¹' (old.symm ⁻¹' (V ∪ extra S)) = V ∪ extra S := by ext; simp
  refine ⟨?_, fun _ ↦ ?_⟩
  · rw [e]
    exact hv.union (isOpen_biUnion fun p _ ↦ odd_open (by unfold index; omega))
  rw [e]
  filter_upwards [hs] with p hp x hx
  exact .inr (mem_iUnion₂.mpr ⟨p, hp, hx⟩)

private theorem test {ι : Type} {l : Filter ι} [l.IsCountablyGenerated]
    {V : Set Kannan.Space} (A : ι → Set Kannan.Space)
    (h : ∀ S ∈ G, ∀ᶠ i in l, A i ⊆ V ∪ extra S) : ∀ᶠ i in l, A i ⊆ V := by
  by_contra hn
  obtain ⟨w, hw, hbad⟩ := exists_seq_forall_of_frequently
    (show ∃ᶠ i in l, ¬ A i ⊆ V from not_eventually.mp hn)
  choose a ha hv using fun n ↦ not_subset.mp (hbad n)
  have ht : Tendsto (fun n ↦ read (a n)) atTop G := by
    intro S hs
    apply mem_map.mpr
    filter_upwards [hw.eventually (h S hs)] with n h'
    exact read_extra ((h' (ha n)).resolve_left (hv n))
  have hrow : Tendsto (fun d : D ↦ d.1) (u 0 [] : Filter D) atTop :=
    tendsto_atTop.2 fun n ↦ (late 0 [] n).mono fun _ h ↦ h.le
  exact no_map 0 [] _ (ht.comp hrow)

private theorem original {f : Space → Space} (hf : Continuous f) :
    Continuous (old.symm ∘ f ∘ old) := by
  apply continuous_def.mpr
  intro V hv
  let g := old.symm ∘ f ∘ old
  have ho (S) (hs : S ∈ G) : Kannan.Admissible (g ⁻¹' (V ∪ extra S)) :=
    Kannan.open_iff.mp (op.mp ((enlarge hv hs).preimage hf)).orig
  apply Kannan.open_iff.mpr
  constructor
  · intro i x hx
    by_contra hn
    have hn' : ∀ᶠ d in (u i x : Filter D), g (pt i (d :: x)) ∉ V :=
      Ultrafilter.compl_mem_iff_notMem.mpr hn
    apply no_map i x (fun d ↦ read (g (pt i (d :: x))))
    intro S hs
    apply mem_map.mpr
    filter_upwards [hn', (ho S hs).tree i x (.inl hx)] with d hd hd'
    exact read_extra (hd'.resolve_left hd)
  · intro i hi x hx hm s
    have : (cofinite : Filter Branch).IsCountablyGenerated := by
      rw [← (reindex Branch ℕ).injective.comap_cofinite_eq, Nat.cofinite_eq_atTop]
      infer_instance
    let A (b : Branch) := (g ∘ pt (adj i s)) '' {y | arm (port s x) b y}
    refine (test (l := cofinite) (V := V) A ?_).mono fun _ h y hy ↦ h (mem_image_of_mem _ hy)
    intro S hs
    filter_upwards [(ho S hs).bridge i hi x hx (.inl hm) s] with b hb
    rintro _ ⟨y, hy, rfl⟩
    exact hb y hy
  · intro hx
    refine (test (l := atBot) (V := V) (fun i ↦ range (g ∘ pt i)) ?_).mono
      fun _ h y ↦ h (mem_range_self y)
    intro S hs
    filter_upwards [(ho S hs).lower (.inl hx)] with i hi
    exact range_subset_iff.mpr hi
  · intro hx
    refine (test (l := atTop) (V := V) (fun i ↦ range (g ∘ pt i)) ?_).mono
      fun _ h y ↦ h (mem_range_self y)
    intro S hs
    filter_upwards [(ho S hs).upper (.inl hx)] with i hi
    exact range_subset_iff.mpr hi

/-- The coarsening introduces no new continuous self-maps. -/
theorem rigid (f : Space → Space) (hf : Continuous f) :
    f = id ∨ ∃ z, ∀ x, f x = z := by
  rcases Kannan.rigid _ (original hf) with he | ⟨t, ht⟩
  · exact .inl (funext fun x ↦ by simpa using congrArg old (congrFun he (old.symm x)))
  exact .inr ⟨old t, fun x ↦ by simpa using congrArg old (ht (old.symm x))⟩

/-- A countable list of maps suffices. -/
theorem countableMaps : CountableEndomorphisms Space := by
  let g : Option Space → C(Space, Space)
    | none => ContinuousMap.id _
    | some t => ContinuousMap.const _ t
  have hs : Function.Surjective g := by
    intro f
    rcases rigid f f.continuous with h | ⟨t, h⟩
    · exact ⟨none, ContinuousMap.ext fun x ↦ (congrFun h x).symm⟩
    exact ⟨some t, ContinuousMap.ext fun x ↦ (h x).symm⟩
  exact ⟨hs.countable⟩

end TopologyByExample.HyperKannan
