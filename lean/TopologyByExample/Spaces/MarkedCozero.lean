/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformAttachment
public import TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.CozeroComplements

/-!
# Cozero sets in ultrafilter attachments

The ultrafilter converges to all marked points, tying the values of
every continuous real function there. This preserves separation of the
closures of disjoint cozero sets, but can obstruct their enlargement to
disjoint zero sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.UltrafilterAttachment

open ZeroSets

variable {A D : Type*} [TopologicalSpace D] {F : Ultrafilter A} {K U V : Set D}

private theorem tends_to_mark {x : UltrafilterAttachment F K} (hx : marked x) :
    Tendsto core (F : Filter A) (𝓝 x) := by
  apply tendsto_nhds.mpr
  intro W hw hxw
  exact hw.2 x hxw hx

/-- Real functions cannot distinguish any two marked points, including
all the points of the core. -/
theorem eq_of_marked {x y : UltrafilterAttachment F K} (hx : marked x) (hy : marked y)
    {f : UltrafilterAttachment F K → ℝ} (hf : Continuous f) : f x = f y :=
  tendsto_nhds_unique ((hf.tendsto x).comp (tends_to_mark hx))
    ((hf.tendsto y).comp (tends_to_mark hy))

private theorem marked_cozero {x y : UltrafilterAttachment F K}
    {S : Set (UltrafilterAttachment F K)} (hs : IsCozero S)
    (hx : marked x) (hy : marked y) (h : x ∈ S) : y ∈ S := by
  obtain ⟨f, rfl⟩ := cozero_repr hs
  exact fun he ↦ h ((eq_of_marked hx hy f.continuous).trans he)

private theorem open_core : IsOpen (range (core (F := F) (K := K))) := by
  refine ⟨?_, fun _ _ _ ↦ mem_of_superset univ_mem fun a _ ↦ mem_range_self a⟩
  have he : base ⁻¹' range (core (F := F) (K := K)) = ∅ := by
    apply eq_empty_of_forall_notMem
    rintro d ⟨a, h⟩
    exact Sum.inl_ne_inr h
  rw [he]
  exact isOpen_empty

private theorem core_in_closure {S : Set (UltrafilterAttachment F K)}
    (hs : IsCozero S) {a : A} (ha : core a ∈ closure S) : core a ∈ S := by
  obtain ⟨_, ⟨b, rfl⟩, hb⟩ := mem_closure_iff.mp ha _ open_core (mem_range_self a)
  exact marked_cozero (x := core b) hs trivial trivial hb

private theorem trace_in_closure {S : Set (UltrafilterAttachment F K)}
    (hs : IsCozero S) {d : D} (hd : base d ∈ closure S) :
    d ∈ closure (base ⁻¹' S) := by
  refine mem_closure_iff.mpr fun W hw hwd ↦ ?_
  let O : Set (UltrafilterAttachment F K) :=
    {x | Sum.elim (fun _ ↦ (W ∩ K).Nonempty) (· ∈ W) x}
  have ho : IsOpen O := by
    refine ⟨hw, fun x hx hm ↦ mem_of_superset univ_mem fun _ _ ↦ ?_⟩
    rcases x with a | y
    · exact hx
    exact ⟨y, hx, hm⟩
  obtain ⟨a | y, ha, h⟩ := mem_closure_iff.mp hd O ho hwd
  · obtain ⟨z, hz, hzk⟩ := (show (W ∩ K).Nonempty from ha)
    exact ⟨z, hz, marked_cozero (x := core a) (y := base z) hs trivial hzk h⟩
  exact ⟨y, ha, h⟩

/-- An ultrafilter attachment along any subset of an F-space is an F-space. -/
theorem fSpace [FSpace D] : FSpace (UltrafilterAttachment F K) := by
  constructor
  intro f g hd
  let b : C(D, UltrafilterAttachment F K) := ⟨base, isClosedEmbedding_base.continuous⟩
  have ht := FSpace.out (f.comp b) (g.comp b) (hd.preimage base)
  apply disjoint_left.mpr
  rintro (a | d) hf hg
  · exact disjoint_left.mp hd (core_in_closure (cozero_ne f) hf) (core_in_closure (cozero_ne g) hg)
  exact disjoint_left.mp ht (trace_in_closure (cozero_ne f) hf)
    (trace_in_closure (cozero_ne g) hg)

/-- A cozero set missing all marks stays cozero after the attachment. -/
theorem isCozero_base (hu : IsCozero U) (hku : Disjoint U K) :
    IsCozero (base (F := F) (K := K) '' U) := by
  obtain ⟨f, rfl⟩ := cozero_repr hu
  let g : UltrafilterAttachment F K → ℝ := Sum.elim (fun _ ↦ 0) f
  have hg : Continuous g := by
    refine continuous_def.mpr fun W hw ↦ ⟨hw.preimage f.continuous, fun x hx hm ↦ ?_⟩
    refine mem_of_superset univ_mem fun a _ ↦ ?_
    rcases x with b | d
    · exact hx
    have he : f d = 0 := not_not.mp (disjoint_left.mp hku.symm hm)
    exact show (0 : ℝ) ∈ W from he ▸ (show f d ∈ W from hx)
  convert cozero_ne ⟨g, hg⟩ using 1
  ext x
  constructor
  · rintro ⟨d, hd, rfl⟩
    exact hd
  rcases x with a | d
  · exact fun h ↦ (h rfl).elim
  exact fun h ↦ ⟨d, h, rfl⟩

/-- A cozero set avoiding the marks but accumulating at a mark cannot
have a disjoint cozero complement with dense union in the attachment. -/
theorem not_cozeroComplemented (hu : IsCozero U) (hku : Disjoint U K)
    (hu' : (closure U ∩ K).Nonempty) :
    ¬ CozeroComplementedSpace (UltrafilterAttachment F K) := by
  intro h
  obtain ⟨d, hd, hdk⟩ := hu'
  obtain ⟨W, hw, hdis, hdense⟩ := h.out _ (isCozero_base (F := F) hu hku)
  obtain ⟨a, -⟩ := F.nonempty_of_mem univ_mem
  obtain ⟨_, ⟨b, rfl⟩, hb⟩ := hdense.inter_open_nonempty _ open_core ⟨_, mem_range_self a⟩
  have hb' : core b ∈ W := hb.resolve_left (by rintro ⟨_, _, he⟩; exact Sum.inr_ne_inl he)
  have hdw : base d ∈ W := marked_cozero (x := core b) hw trivial hdk hb'
  obtain ⟨y, hy, hyu⟩ := mem_closure_iff.mp hd _ hw.isOpen.1 hdw
  exact disjoint_left.mp hdis (mem_image_of_mem base hyu) hy

private theorem core_in_zero {S : Set (UltrafilterAttachment F K)} (hs : IsZeroSet S)
    (hu : base '' U ⊆ S) (h : (closure U ∩ K).Nonempty) (a : A) : core a ∈ S := by
  obtain ⟨d, hd, hdk⟩ := h
  have hd' : base d ∈ S :=
    closure_minimal (image_subset_iff.mp hu) (hs.isClosed.preimage
      isClosedEmbedding_base.continuous) hd
  have hc : IsCozero Sᶜ := by rw [IsCozero, compl_compl]; exact hs
  by_contra hn
  exact marked_cozero (x := core a) (y := base d) hc trivial hdk hn hd'

/-- Two disjoint cozero sets avoiding the marks, each accumulating at
some mark, obstruct separation by zero sets after attachment. -/
theorem not_zeroSetFSpace (hu : IsCozero U) (hv : IsCozero V) (hd : Disjoint U V)
    (hku : Disjoint U K) (hkv : Disjoint V K) (hu' : (closure U ∩ K).Nonempty)
    (hv' : (closure V ∩ K).Nonempty) : ¬ ZeroSetFSpace (UltrafilterAttachment F K) := by
  intro h
  have hd' : Disjoint (base (F := F) (K := K) '' U) (base '' V) := by
    exact disjoint_image_of_injective (show Function.Injective base from Sum.inr_injective) hd
  obtain ⟨S, T, hs, ht, hus, hvt, hst⟩ := h.out _ _ (isCozero_base hu hku)
    (isCozero_base hv hkv) hd'
  obtain ⟨a, -⟩ := F.nonempty_of_mem univ_mem
  exact disjoint_left.mp hst (core_in_zero hs hus hu' a) (core_in_zero ht hvt hv' a)

end TopologyByExample.UltrafilterAttachment
