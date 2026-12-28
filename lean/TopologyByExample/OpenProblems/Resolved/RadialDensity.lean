/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import Mathlib.Data.W.Cardinal
import Mathlib.Topology.NatEmbedding
import TopologyByExample.Theorems.Sapirovskii.Mapping
import TopologyByExample.Theorems.TinyBundle064

/-!
# Density of compact radial spaces under GCH

A dense set of points of countable π-character allows a closing-off
construction controlled by the cellularity. The points selected at each
step are indexed by well-founded trees whose branching is at most the
cellularity. Under CH, Šapirovskiĭ's theorem supplies the dense set for
compact Hausdorff radial spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.RadialDensity

open Sapirovskii

private def arity (κ : Cardinal.{0}) : Option (κ.out → ℕ) → Type
  | none => Empty
  | some _ => κ.out

private theorem size {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    #(WType (arity κ)) ≤ 2 ^ κ := by
  have hi := hκ.trans (Cardinal.cantor κ).le
  have he : ((2 : Cardinal) ^ κ) ^ κ = 2 ^ κ := by rw [← power_mul, mul_eq_self hκ]
  apply WType.cardinalMk_le_of_le
  refine (sum_le_mk_mul_iSup _).trans (mul_le_of_le hi ?_ ?_)
  · rw [mk_option, mk_arrow, lift_id, lift_id, mk_nat, mk_out]
    exact add_le_of_le hi ((power_le_power_right hi).trans_eq he) (one_le_aleph0.trans hi)
  apply ciSup_le'
  intro s
  cases s with
  | none =>
    change ((2 : Cardinal) ^ κ) ^ #Empty ≤ _
    rw [mk_empty, power_zero]
    exact one_le_aleph0.trans hi
  | some f =>
    change ((2 : Cardinal) ^ κ) ^ #κ.out ≤ _
    rw [mk_out, he]

private theorem close {D : Type} {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    (seed : D) (op : (κ.out → D) → (κ.out → ℕ) → D) :
    ∃ S : Set D, S.Nonempty ∧ #S ≤ 2 ^ κ ∧
      ∀ g : κ.out → D, (∀ i, g i ∈ S) → ∀ a, op g a ∈ S := by
  let step : (Σ s, arity κ s → D) → D
    | ⟨none, _⟩ => seed
    | ⟨some a, g⟩ => op g a
  let value := WType.elim D step
  let leaf : WType (arity κ) := ⟨none, Empty.elim⟩
  refine ⟨range value, ⟨_, mem_range_self leaf⟩, mk_range_le.trans (size hκ), ?_⟩
  intro g hg a
  choose f hf using hg
  refine ⟨⟨some a, f⟩, ?_⟩
  change op (fun i ↦ value (f i)) a = _
  rw [funext hf]

variable {X : Type} [TopologicalSpace X]

private theorem cells {ι : Type} (V : ι → Set X) (hv : ∀ i, IsOpen (V i) ∧ (V i).Nonempty)
    (hd : Pairwise fun i j ↦ Disjoint (V i) (V j)) : #ι ≤ topCellularity X := by
  have hi : Injective V := by
    intro i j h
    by_contra hn
    obtain ⟨x, hx⟩ := (hv i).2
    exact disjoint_left.mp (hd hn) hx (h ▸ hx)
  have hb : BddAbove {κ | ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) ∧
      𝒰.PairwiseDisjoint id ∧ #𝒰 = κ} := by
    refine ⟨#(Set X), ?_⟩
    rintro _ ⟨𝒰, _, _, rfl⟩
    exact mk_set_le _
  refine le_csSup hb ⟨range V, forall_mem_range.mpr hv, ?_,
    by simpa using mk_range_eq_of_injective hi⟩
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
  exact hd (fun e ↦ h (congrArg V e))

private theorem maximal {ι : Type} (V : ι → Set X)
    (hv : ∀ i, IsOpen (V i) ∧ (V i).Nonempty) (U : Set X) :
    ∃ M : Set ι, #M ≤ topCellularity X ∧ (∀ i ∈ M, Disjoint (V i) U) ∧
      ∀ j, Disjoint (V j) U → ∃ i ∈ M, ((V j) ∩ (V i)).Nonempty := by
  let P (S : Set ι) := (∀ i ∈ S, Disjoint (V i) U) ∧
    S.Pairwise (fun i j ↦ Disjoint (V i) (V j))
  obtain ⟨M, ⟨hu, hd⟩, hm⟩ := zorn_subset {S | P S} fun c hc hchain ↦ by
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
    · rintro i ⟨s, hs, hi⟩
      exact (hc hs).1 _ hi
    rintro i ⟨s, hs, hi⟩ j ⟨t, ht, hj⟩ h
    obtain ⟨v, hv, h₁, h₂⟩ := hchain.directedOn _ hs _ ht
    exact (hc hv).2 (h₁ hi) (h₂ hj) h
  refine ⟨M, cells (fun i : M ↦ V i) (fun i ↦ hv i)
    (fun i j h ↦ hd i.property j.property (Subtype.coe_ne_coe.mpr h)), hu, ?_⟩
  intro j hj
  by_contra h
  have hd' (i : ι) (hi : i ∈ M) : Disjoint (V j) (V i) :=
    disjoint_left.mpr fun x ha hb ↦ h ⟨i, hi, x, ha, hb⟩
  have hin : P (insert j M) := by
    constructor
    · rintro i (rfl | hi)
      · exact hj
      exact hu _ hi
    rintro i (rfl | hi) k (rfl | hk) hne
    · exact (hne rfl).elim
    · exact hd' _ hk
    · exact (hd' _ hi).symm
    exact hd hi hk hne
  obtain ⟨x, hx⟩ := (hv j).2
  exact disjoint_left.mp (hd' j (hm hin (subset_insert _ _) (mem_insert _ _))) hx hx

private def smallPoints (X : Type) [TopologicalSpace X] : Set X :=
  {x | topPiCharacterAt X x ≤ ℵ₀}

private theorem local_base (x : smallPoints X) :
    ∃ B : ℕ → Set X, IsLocalPiBase x.val (range B) := by
  obtain ⟨𝒱, h, hc⟩ := topPiCharacterAt_le_aleph0_iff.mp x.property
  obtain ⟨V, hv, _⟩ := h.2 univ isOpen_univ trivial
  obtain ⟨B, rfl⟩ := hc.exists_eq_range ⟨V, hv⟩
  exact ⟨B, h⟩

/-- A dense set of points of countable π-character controls the density. -/
public theorem bound [RegularSpace X] [Nonempty X] (hκ : ℵ₀ ≤ topCellularity X)
    (hd : Dense {x : X | topPiCharacterAt X x ≤ ℵ₀}) :
    topDensity X ≤ 2 ^ topCellularity X := by
  classical
  let D := smallPoints X
  let κ := topCellularity X
  have hD : Dense D := hd
  obtain ⟨x, hx⟩ := hD.nonempty
  let seed : D := ⟨x, hx⟩
  choose B hb using local_base (X := X)
  have hchoose (U : Set X) : ∃ d : D, (closure U)ᶜ.Nonempty → d.val ∉ closure U := by
    by_cases h : (closure U)ᶜ.Nonempty
    · obtain ⟨y, hy, hy'⟩ := hD.inter_open_nonempty _ isClosed_closure.isOpen_compl h
      exact ⟨⟨y, hy'⟩, fun _ ↦ hy⟩
    exact ⟨seed, fun he ↦ (h he).elim⟩
  choose pick hp using hchoose
  let op (g : κ.out → D) (a : κ.out → ℕ) := pick (⋃ i, B (g i) (a i))
  obtain ⟨S, ⟨z, hz⟩, hs, hclose⟩ := close hκ seed op
  let H : Set X := Subtype.val '' S
  suffices Dense H by
    exact (csInf_le' (s := {μ | ∃ A : Set X, Dense A ∧ #A = μ}) ⟨H, this, rfl⟩).trans
      (mk_image_le.trans hs)
  by_contra h
  obtain ⟨y, hy⟩ : ∃ y, y ∉ closure H := not_forall.mp h
  obtain ⟨F, hf, hfc, hfsub⟩ :=
    exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hy)
  let V (p : S × ℕ) := B p.1.val p.2
  have hv (p : S × ℕ) : IsOpen (V p) ∧ (V p).Nonempty :=
    (hb p.1.val).1 _ (mem_range_self _)
  obtain ⟨M, hm, hdis, hmax⟩ := maximal V hv F
  let W := ⋃ m : M, V m
  have hr (w : S) : w.val.val ∈ closure W := by
    refine mem_closure_iff.mpr fun U hu hwu ↦ ?_
    have hnf : w.val.val ∉ F := fun h ↦ hfsub h (subset_closure ⟨_, w.property, rfl⟩)
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := (hb w.val).2 (U \ F) (hu.sdiff hfc) ⟨hwu, hnf⟩
    have hsep : Disjoint (V (w, i)) F := disjoint_left.mpr fun _ h ↦ (hi h).2
    obtain ⟨j, hj, t, ht, ht'⟩ := hmax (w, i) hsep
    exact ⟨t, (hi ht).1, mem_iUnion.mpr ⟨⟨j, hj⟩, ht'⟩⟩
  have hne : Nonempty M := by
    obtain ⟨t, ht, hw⟩ := mem_closure_iff.mp (hr ⟨z, hz⟩) univ isOpen_univ trivial
    obtain ⟨i, _⟩ := mem_iUnion.mp hw
    exact ⟨i⟩
  have hy' : y ∉ closure W := by
    intro h
    obtain ⟨t, ht, hw⟩ := mem_closure_iff_nhds.mp h F hf
    obtain ⟨i, hi⟩ := mem_iUnion.mp hw
    exact disjoint_left.mp (hdis _ i.property) hi ht
  obtain ⟨e⟩ := (le_def M κ.out).mp (hm.trans_eq (mk_out κ).symm)
  let g := invFun e
  have hg : Surjective g := invFun_surjective e.injective
  let a (i : κ.out) := (g i).val.2
  let d (i : κ.out) := (g i).val.1.val
  have he : (⋃ i, B (d i) (a i)) = W := by
    change (⋃ i, V (g i).val) = ⋃ j : M, V j.val
    exact hg.iUnion_comp (fun j : M ↦ V j.val)
  have hmem := hclose d (fun i ↦ (g i).val.1.property) a
  unfold op at hmem
  rw [he] at hmem
  exact hp W ⟨y, hy'⟩ (hr ⟨_, hmem⟩)

private theorem localize {V : Set X} (hv : IsOpen V) (x : closure V)
    (h : topPiCharacterAt (closure V) x ≤ ℵ₀) : topPiCharacterAt X x.val ≤ ℵ₀ := by
  obtain ⟨𝒱, h𝒱, hc⟩ := topPiCharacterAt_le_aleph0_iff.mp h
  have hex (A : 𝒱) : ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧ W ⊆ Subtype.val '' A.val := by
    obtain ⟨ho, ⟨a, ha⟩⟩ := h𝒱.1 _ A.property
    obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp ho
    have haw : a.val ∈ W := show a ∈ Subtype.val ⁻¹' W from he.symm ▸ ha
    refine ⟨W ∩ V, hw.inter hv, mem_closure_iff.mp a.property W hw haw, ?_⟩
    rintro y ⟨hy, h'⟩
    refine ⟨⟨y, subset_closure h'⟩, ?_, rfl⟩
    rw [← he]
    exact hy
  choose W hw hn hs using hex
  have : Countable 𝒱 := hc.to_subtype
  refine topPiCharacterAt_le_aleph0_iff.mpr ⟨range W, ⟨?_, ?_⟩, countable_range _⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨hw i, hn i⟩
  intro U hu hx
  obtain ⟨A, ha, hsub⟩ := h𝒱.2 (Subtype.val ⁻¹' U) (hu.preimage continuous_subtypeVal) hx
  exact ⟨_, mem_range_self ⟨A, ha⟩, (hs _).trans (image_subset_iff.mpr hsub)⟩

private theorem radial (hg : Cardinals.GCH.{0})
    (hs : ∀ (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] [Nonempty Y],
      (∃ g : Ultrafilter ℕ → Y, Topology.IsClosedEmbedding g) ∨
        ∃ y : Y, topPiCharacterAt Y y ≤ ℵ₀) :
    PearlTopologyProceedings2.ArhangelskiiS13P2CompactRadialDensityLeSuccCellularity := by
  intro X _ _ _ hr
  rcases finite_or_infinite X with h | h
  · have : DiscreteTopology X := inferInstance
    have hle : #X ≤ topCellularity X :=
      cells (fun x : X ↦ {x}) (fun x ↦ ⟨isOpen_discrete _, singleton_nonempty _⟩)
        (fun _ _ h ↦ disjoint_singleton.mpr h)
    exact (csInf_le' (s := {μ | ∃ A : Set X, Dense A ∧ #A = μ})
      ⟨univ, dense_univ, rfl⟩).trans (mk_univ.le.trans (hle.trans (Order.le_succ _)))
  obtain ⟨U, hi, ho, hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint X
  have hκ : ℵ₀ ≤ topCellularity X :=
    mk_nat.symm.le.trans (cells U (fun i ↦ ⟨ho i, (hi i).nonempty⟩) hd)
  rw [← hg _ hκ]
  apply bound hκ
  refine dense_iff_inter_open.mpr ?_
  rintro O hO ⟨x, hx⟩
  obtain ⟨F, hf, hfc, hfsub⟩ := exists_mem_nhds_isClosed_subset (hO.mem_nhds hx)
  let V := interior F
  have hv : closure V ⊆ O := (closure_minimal interior_subset hfc).trans hfsub
  have : Nonempty (closure V) :=
    ⟨⟨x, subset_closure (mem_interior_iff_mem_nhds.mpr hf)⟩⟩
  have : CompactSpace (closure V) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  rcases hs (closure V) with ⟨f, hf⟩ | ⟨y, hy⟩
  · have : ContainsBetaNat X :=
      ⟨⟨_, Topology.IsEmbedding.subtypeVal.comp hf.isEmbedding⟩⟩
    exact (containsBetaNat_not_radialSpace hr).elim
  exact ⟨y.val, hv y.property, localize isOpen_interior y hy⟩

/-- TBE-OP-2953 holds under GCH. -/
public theorem of_gch (hg : Cardinals.GCH.{0}) :
    PearlTopologyProceedings2.ArhangelskiiS13P2CompactRadialDensityLeSuccCellularity := by
  have hch : (𝔠 : Cardinal.{0}) = aleph 1 :=
    Cardinals.ch_of_gch hg
  exact radial hg (fun _ _ _ _ _ ↦
    exists_isClosedEmbedding_ultrafilter_or_topPiCharacterAt_le_aleph0 hch)

end TopologyByExample.OpenProblems.Resolved.RadialDensity
