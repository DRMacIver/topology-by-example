/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityComparisons
import TopologyByExample.Theorems.NodecDensePart
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import TopologyByExample.Theorems.VolterraSpaces
import all TopologyByExample.Theorems.BasisMultiplicityComponents

/-!
# Locally countable layers and discrete π-base families

Keep the nonempty basic sets which meet only countably many members
of the whole basis. If they form a π-base, then each locally countable
layer splits into countably many discrete families by numbering the
components of the intersection graph of its local traces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HasSigmaLocallyCountableBase

variable {X : Type*}

open HasLocallyCountableBase in
/-- A family of countable sets, each meeting countably many others,
admits a common numbering which is injective on each of them. -/
private theorem number {α : Type*} {M : Set (Set α)}
    (hc : ∀ A ∈ M, A.Countable)
    (hs : ∀ A ∈ M, {D ∈ M | (D ∩ A).Nonempty}.Countable) :
    ∃ c : α → ℕ, ∀ A ∈ M, InjOn c A := by
  have hu (A) (ha : A ∈ M) : (⋃₀ component M A).Countable := by
    refine (countable_component hs ha).sUnion fun T ht ↦ ?_
    exact hc T (ht M ha fun _ _ _ h _ ↦ h)
  choose! f hf using fun A : Set α ↦ fun h : A.Countable ↦ countable_iff_exists_injOn.mp h
  choose! g hg hg' using fun x (h : x ∈ ⋃₀ M) ↦ mem_sUnion.mp h
  refine ⟨fun x ↦ f (⋃₀ component M (g x)) x, fun A ha x hx y hy he ↦ ?_⟩
  have eq {z} (hz : z ∈ A) : component M (g z) = component M A := by
    have hm := mem_sUnion_of_mem hz ha
    exact component_eq (hg z hm) ha ⟨z, hg' z hm, hz⟩
  simp only [eq hx, eq hy] at he
  exact hf _ (hu A ha) (mem_sUnion_of_mem hx (self_mem M A))
    (mem_sUnion_of_mem hy (self_mem M A)) he

/-- The members of a family intersecting a test set. -/
def hits (B : Set (Set X)) (V : Set X) :=
  {U ∈ B | (U ∩ V).Nonempty}

private theorem hits_mono {B C : Set (Set X)} (h : B ⊆ C)
    {U V : Set X} (k : U ⊆ V) : hits B U ⊆ hits C V :=
  fun _ hu ↦ ⟨h hu.1, hu.2.mono (inter_subset_inter_right _ k)⟩

private theorem number_layer (B G : Set (Set X))
    (hc : ∀ U ∈ G, (hits B U).Countable) :
    ∃ c : Set X → ℕ, ∀ V ∈ B, (hits G V).Countable → InjOn c (hits G V) := by
  let M := hits G '' {V ∈ B | (hits G V).Countable}
  have h (A) (ha : A ∈ M) : A.Countable := by
    obtain ⟨V, hv, rfl⟩ := ha
    exact hv.2
  have hs (A) (ha : A ∈ M) : {D ∈ M | (D ∩ A).Nonempty}.Countable := by
    have sub : A ⊆ G := by
      obtain ⟨V, hv, rfl⟩ := ha
      exact fun _ hu ↦ hu.1
    refine ((h A ha).biUnion fun U hu ↦ (hc U (sub hu)).image (hits G)).mono ?_
    rintro D ⟨⟨V, hv, rfl⟩, U, hu, hu'⟩
    exact mem_iUnion₂.mpr ⟨U, hu', mem_image_of_mem _ ⟨hv.1, inter_comm U V ▸ hu.2⟩⟩
  obtain ⟨c, hci⟩ := number h hs
  exact ⟨c, fun V hv hm ↦ hci _ (mem_image_of_mem _ ⟨hv, hm⟩)⟩

variable [TopologicalSpace X]

/-- Select the basic sets meeting only countably many members
of the whole basis and number them one layer at a time. -/
theorem piBase_of_hits (B : ℕ → Set (Set X))
    (hb : IsTopologicalBasis (⋃ n, B n))
    (hc : ∀ n x, ∃ V ∈ 𝓝 x, (hits (B n) V).Countable)
    (hp : ∀ U : Set X, IsOpen U → U.Nonempty →
      ∃ V ⊆ U, IsOpen V ∧ V.Nonempty ∧ (hits (⋃ n, B n) V).Countable) :
    SigmaLocallyFinitePiBase X := by
  let G (n : ℕ) := {V ∈ B n | V.Nonempty ∧ (hits (⋃ n, B n) V).Countable}
  choose c hci using fun n ↦ number_layer (⋃ n, B n) (G n) (fun _ h ↦ h.2.2)
  obtain ⟨p, hp'⟩ := exists_surjective_nat (ℕ × ℕ)
  let D (k : ℕ) := {V ∈ G (p k).1 | c (p k).1 V = (p k).2}
  refine ⟨D, ⟨?_, ?_⟩, fun k ↦ BasisMultiplicity.locallyFinite_iff.mp ?_⟩
  · intro V hv
    obtain ⟨k, hv, _⟩ := mem_iUnion.mp hv
    exact ⟨hb.isOpen (mem_iUnion.mpr ⟨_, hv.1⟩), hv.2.1⟩
  · intro U hu hn
    obtain ⟨V, hv, ho, ⟨x, hx⟩, hcV⟩ := hp U hu hn
    obtain ⟨W, hw, hxw, hs⟩ := hb.mem_nhds_iff.mp (ho.mem_nhds hx)
    obtain ⟨n, hw⟩ := mem_iUnion.mp hw
    obtain ⟨k, hk⟩ := hp' (n, c n W)
    refine ⟨W, mem_iUnion.mpr ⟨k, ?_⟩, hs.trans hv⟩
    unfold D
    rw [hk]
    exact ⟨⟨hw, ⟨x, hxw⟩, hcV.mono (hits_mono Subset.rfl hs)⟩, rfl⟩
  intro x
  let n := (p k).1
  obtain ⟨V, hv, hV⟩ := hc n x
  obtain ⟨W, hw, hx, hs⟩ := hb.mem_nhds_iff.mp hv
  have hW : (hits (G n) W).Countable :=
    hV.mono (hits_mono (B := G n) (fun _ h ↦ h.1) hs)
  refine ⟨W, (hb.isOpen hw).mem_nhds hx, ?_⟩
  change (hits (D k) W).Finite
  apply Set.Subsingleton.finite
  intro A hA E hE
  exact hci n W hw hW ⟨hA.1.1, hA.2⟩ ⟨hE.1.1, hE.2⟩ (hA.1.2.trans hE.1.2.symm)

/-- It suffices that densely many points belong only to Gδ sets
with nonempty interior. -/
private theorem piBase_of_dense (h : HasSigmaLocallyCountableBase X)
    (hd : Dense {x : X | ∀ V : Set X, IsGδ V → x ∈ V → (interior V).Nonempty}) :
    SigmaLocallyFinitePiBase X := by
  obtain ⟨B, hb, hc⟩ := h
  refine piBase_of_hits B hb hc fun U hu hn ↦ ?_
  obtain ⟨x, hx, hg⟩ := hd.inter_open_nonempty U hu hn
  choose V hv hh using fun n ↦ hc n x
  let W := U ∩ ⋂ n, interior (V n)
  have ho : IsGδ W := hu.isGδ.inter (IsGδ.iInter_of_isOpen fun _ ↦ isOpen_interior)
  have hxW : x ∈ W := ⟨hx, mem_iInter.mpr fun n ↦ mem_interior_iff_mem_nhds.mpr (hv n)⟩
  refine ⟨interior W, interior_subset.trans inter_subset_left,
    isOpen_interior, hg W ho hxW, (countable_iUnion hh).mono ?_⟩
  rintro A ⟨ha, y, hy, hy'⟩
  obtain ⟨n, ha⟩ := mem_iUnion.mp ha
  exact mem_iUnion.mpr ⟨n, ha, y, hy, interior_subset (mem_iInter.mp (interior_subset hy').2 n)⟩

/-- Almost P-spaces with a σ-locally countable basis have a σ-locally finite π-base. -/
theorem piBase_of_almostP (h : HasSigmaLocallyCountableBase X)
    (ha : AlmostPSpace X) : SigmaLocallyFinitePiBase X := by
  refine h.piBase_of_dense (dense_iff_inter_open.mpr ?_)
  rintro U hu ⟨x, hx⟩
  exact ⟨x, hx, fun V hv hx ↦ ha V hv ⟨x, hx⟩⟩

/-- Dense isolated points suffice in place of the almost P property. -/
theorem piBase_of_denseIsolated (h : HasSigmaLocallyCountableBase X)
    (hd : DenseIsolatedPoints X) : SigmaLocallyFinitePiBase X := by
  refine h.piBase_of_dense (hd.mono ?_)
  intro x hx V _ hv
  exact ⟨x, interior_maximal (singleton_subset_iff.mpr hv) hx rfl⟩

/-- A nodec space with a σ-locally countable base has a σ-locally
finite π-base. Its hyperconnected open subsets each meet countably
many basis members. -/
theorem piBase_of_nodec (h : HasSigmaLocallyCountableBase X)
    (hd : NodecSpace X) : SigmaLocallyFinitePiBase X := by
  have := h.pointCountable.firstCountable
  obtain ⟨B, hb, hc⟩ := h
  refine piBase_of_hits B hb hc fun U hu hn ↦ ?_
  obtain ⟨x, hx, W, hw, hxw, hi⟩ := hd.dense_part.inter_open_nonempty U hu hn
  refine ⟨U ∩ W, inter_subset_left, hu.inter hw, ⟨x, hx, hxw⟩, ?_⟩
  choose V hv hV using fun n ↦ hc n x
  refine (countable_iUnion hV).mono ?_
  rintro A ⟨ha, y, hy, -, hyw⟩
  obtain ⟨n, ha⟩ := mem_iUnion.mp ha
  obtain ⟨z, -, hz, hz'⟩ := hi A (interior (V n)) (hb.isOpen (mem_iUnion.mpr ⟨n, ha⟩))
    isOpen_interior ⟨y, hyw, hy⟩ ⟨x, hxw, mem_interior_iff_mem_nhds.mpr (hv n)⟩
  exact mem_iUnion.mpr ⟨n, ha, z, hz, interior_subset hz'⟩

end TopologyByExample.HasSigmaLocallyCountableBase
