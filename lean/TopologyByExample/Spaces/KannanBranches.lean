/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableMapsPairs
public import TopologyByExample.Spaces.BranchFan
import all TopologyByExample.Spaces.BranchFan
import all TopologyByExample.Spaces.KannanPropagation
import all TopologyByExample.Theorems.CoverGames

/-!
# The Kannan–Rajagopalan–Hart space with a branching fan of roots

Refine the topology at the upper end on the nonnegative roots only.
The propagation argument from KannanPropagation still works since an
open set meeting a layer meets it at a nonroot. The nonnegative roots
and the upper end now form a closed subspace failing the k-Lindelöf property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

namespace CoverGames

/-- Extend a relative open set by including all points outside the closed subspace. -/
theorem kLindelof_closed {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsClosedEmbedding f) (h : CountableSubcover .compact Y) :
    CountableSubcover .compact X := by
  constructor
  intro U hu
  let enlarge (A : Set X) := (f '' Aᶜ)ᶜ
  have back (A) : f ⁻¹' enlarge A = A := by
    simp [enlarge, hf.injective.preimage_image]
  have hl : Legal .compact (enlarge '' U) := by
    refine ⟨hu.1.image _, ?_, ?_, ?_⟩
    · rintro _ ⟨A, ha, rfl⟩
      exact (hf.isClosedMap _ (hu.2.1 _ ha).isClosed_compl).isOpen_compl
    · rintro _ ⟨A, ha, he⟩
      have hu' := back A
      rw [he, preimage_univ] at hu'
      exact hu.2.2.1 (by simp) (hu'.symm ▸ ha)
    intro K hk
    obtain ⟨A, ha, hs⟩ := hu.2.2.2 _ (hf.isCompact_preimage hk)
    refine ⟨_, mem_image_of_mem _ ha, ?_⟩
    rintro _ h ⟨x, hx, rfl⟩
    exact hx (hs h)
  obtain ⟨V, hv, hc, cover⟩ := h.out _ hl
  refine ⟨Set.preimage f '' V, ?_, hc.image _, ?_⟩
  · rintro _ ⟨B, hb, rfl⟩
    obtain ⟨A, ha, rfl⟩ := hv hb
    rwa [show Set.preimage f (enlarge A) = A from back A]
  intro K hk
  obtain ⟨A, ha, hs⟩ := cover _ ((show IsCompact K from hk).image hf.continuous)
  exact ⟨_, mem_image_of_mem _ ha, image_subset_iff.mp hs⟩

end CoverGames

namespace KannanBranches

open Kannan Kannan.Space

/-- A numbering of the finite words. -/
def index := Kannan.reindex BranchFan.Node ℕ

/-- The fan points viewed in the original space. -/
def place : BranchFan.Space → Kannan.Space
  | .tip => top
  | .pt s => pt (index s) []

private theorem place_injective : Function.Injective place := by
  rintro (s | _) (t | _) h <;>
    simp only [place, pt.injEq, Nat.cast_inj, index.injective.eq_iff, and_true,
      BranchFan.Space.pt.injEq, reduceCtorEq] at *
  exact h

/-- The refined space has the same points. -/
def Space := Kannan.Space

/-- The identity on the underlying set. -/
def old : Kannan.Space ≃ Space := Equiv.refl _

/-- The nonnegative roots and the positive end. -/
def embed : BranchFan.Space → Space := old ∘ place

instance : Countable Space := old.surjective.countable
instance : Nontrivial Space := old.injective.nontrivial

/-- Only the requirement on the nonnegative roots at the positive end changes. -/
structure Open (U : Set Space) : Prop where
  /-- Unchanged topology away from the upper end. -/
  away : IsOpen ((old ⁻¹' U) ∩ {top}ᶜ)
  /-- All sufficiently late nonroots still belong. -/
  high : old top ∈ U → ∀ᶠ i : ℤ in atTop, ∀ x ≠ [], old (pt i x) ∈ U
  /-- On the nonnegative roots use the branching fan condition. -/
  roots : IsOpen (embed ⁻¹' U)

instance : TopologicalSpace Space where
  IsOpen := Open
  isOpen_univ := ⟨by simp,
    fun _ ↦ Eventually.of_forall fun _ _ _ ↦ trivial, isOpen_univ⟩
  isOpen_inter U V hu hv := by
    refine ⟨?_, fun ht ↦ ?_, hu.roots.inter hv.roots⟩
    · rw [preimage_inter, inter_inter_distrib_right]
      exact hu.away.inter hv.away
    filter_upwards [hu.high ht.1, hv.high ht.2] with i hi hj
    exact fun x hx ↦ ⟨hi x hx, hj x hx⟩
  isOpen_sUnion U hu := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion, iUnion_inter]
      simp_rw [iUnion_inter]
      exact isOpen_biUnion fun V hv ↦ (hu _ hv).away
    · rintro ⟨V, hv, ht⟩
      exact ((hu _ hv).high ht).mono fun i hi x hx ↦ mem_sUnion_of_mem (hi x hx) hv
    rw [preimage_sUnion]
    exact isOpen_biUnion fun V hv ↦ (hu _ hv).roots

private theorem op {U : Set Space} : IsOpen U ↔ Open U := Iff.rfl

private theorem project_cont : Continuous old.symm := by
  refine continuous_def.mpr fun U hu ↦ op.mpr ⟨hu.inter isOpen_compl_singleton,
    fun ht ↦ ((open_iff.mp hu).upper ht).mono fun _ hi x _ ↦ hi x, BranchFan.open_iff.mpr ?_⟩
  intro ht s hs
  have hinj : Function.Injective s :=
    (strictMono_nat_of_lt_succ (f := fun n ↦ (s n).length) fun n ↦
      (BranchFan.grows hs (Nat.lt_succ_self n)).2).injective.of_comp
  have he := (show Tendsto (Nat.cast : ℕ → ℤ) atTop atTop from
    tendsto_natCast_atTop_atTop).comp (index.injective.comp hinj).nat_tendsto_atTop
  exact (he.eventually ((open_iff.mp hu).upper ht)).mono fun n hn ↦ hn []

instance : T2Space Space := T2Space.of_injective_continuous old.symm.injective project_cont

/-- On the nonnegative roots the fan is a closed subspace. -/
theorem closed_embedding : IsClosedEmbedding embed := by
  have hi : Function.Injective embed := old.injective.comp place_injective
  refine .of_continuous_injective_isClosedMap
    (continuous_def.mpr fun U hu ↦ (op.mp hu).roots) hi ?_
  intro A ha
  have miss {i : ℤ} {x : Node} (h : x ≠ [] ∨ i < 0) : old (pt i x) ∉ embed '' A := by
    rintro ⟨s, _, he⟩
    have he' : place s = pt i x := old.injective he
    cases s with
    | tip => cases he'
    | pt t =>
      obtain ⟨rfl, rfl⟩ := pt.inj he'
      simp at h
      omega
  refine isOpen_compl_iff.mp (op.mpr ⟨open_iff.mpr ⟨?_, ?_, ?_, ?_⟩, ?_, ?_⟩)
  · exact fun i x _ ↦ Eventually.of_forall fun d ↦
      ⟨miss (.inl (by simp)), by simp⟩
  · intro i _ x _ _ s
    refine Eventually.of_forall fun b y hy ↦ ⟨miss (.inl ?_), by simp⟩
    rintro rfl
    simp [arm] at hy
  · intro _
    filter_upwards [eventually_lt_atBot (0 : ℤ)] with i hi
    exact fun _ ↦ ⟨miss (.inr hi), by simp⟩
  · exact fun h ↦ (h.2 rfl).elim
  · exact fun _ ↦ Eventually.of_forall fun _ _ h ↦ miss (.inl h)
  rw [preimage_compl, hi.preimage_image]
  exact ha.isOpen_compl

/-- A k-cover witnessing the failure on the fan obstructs the same property here. -/
theorem not_kLindelof : ¬ CoverGames.CountableSubcover .compact Space :=
  fun h ↦ BranchFan.not_kLindelof (CoverGames.kLindelof_closed closed_embedding h)

private structure Good (f : Kannan.Space → Kannan.Space) : Prop where
  localAt : ∀ x, x ≠ top → ContinuousAt f x
  high : ∀ U : Set Kannan.Space, IsOpen U → f top ∈ U →
    ∀ᶠ i : ℤ in atTop, ∀ x ≠ [], f (pt i x) ∈ U

variable {f : Kannan.Space → Kannan.Space} {i j : ℤ} {t : Kannan.Space}

private theorem Good.restrict (hf : Good f) {V U : Set Kannan.Space} (hv : IsOpen V)
    (hm : ∀ z ∈ V, z ≠ top) (hu : IsOpen U) : IsOpen (V ∩ f ⁻¹' U) :=
  isOpen_iff_mem_nhds.mpr fun _ hz ↦
    inter_mem (hv.mem_nhds hz.1) (hf.localAt _ (hm _ hz.1) (hu.mem_nhds hz.2))

private theorem Good.moved (hf : Good f) :
    IsOpen {z | z ≠ top ∧ f z ≠ z} := by
  refine isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
  obtain ⟨U, V, hu, hv, hfz, hzv, hd⟩ := t2_separation hz.2
  filter_upwards [isOpen_compl_singleton.mem_nhds hz.1, hv.mem_nhds hzv,
    hf.localAt _ hz.1 (hu.mem_nhds hfz)] with w hw hwv hwu
  exact ⟨hw, fun he ↦ disjoint_left.mp hd (he ▸ hwu) hwv⟩

-- Propagate constant values as in KannanPropagation, with continuity only off the upper end.
private theorem constant_children (hf : Good f)
    {i j : ℤ} {x y : Node} (he : f (pt i x) = pt j y) (hn : pt i x ≠ pt j y)
    (h : ∀ᶠ d in (u i x : Filter D), f (pt i (d :: x)) ∈ layer j) :
    ∀ᶠ d in (u i x : Filter D), f (pt i (d :: x)) = pt j y := by
  by_contra ha
  have hb : ∀ᶠ d in (u i x : Filter D), f (pt i (d :: x)) ≠ pt j y :=
    Ultrafilter.compl_mem_iff_notMem.mpr ha
  apply u_ne hn (fun d ↦ project j y (f (pt i (d :: x))))
  apply Ultrafilter.eq_of_le
  intro S hs
  have ht := (hf.localAt (pt i x) (by simp)).tendsto.comp (child_tendsto i x)
  rw [he] at ht
  apply Ultrafilter.mem_map.mpr
  filter_upwards [h, hb, ht.eventually (test_child j y hs)] with d hd hd' h'
  exact h' hd hd'

private theorem one_layer (hf : Good f) {V : Set Kannan.Space} (hv : IsOpen V)
    (hsub : ∀ z ∈ V, f z ≠ z) (him : ∀ z, pt i z ∈ V → f (pt i z) ∈ layer j)
    {z : Node} (hz : pt i z ∈ V) : Patch f i (f (pt i z)) := by
  obtain ⟨y, hy⟩ := him z hz
  rw [← hy]
  refine ⟨{w | pt i w ∈ V ∧ f (pt i w) = pt j y}, ?_, ⟨z, hz, hy.symm⟩,
    fun _ hw ↦ hw.2⟩
  rintro w ⟨hw, he⟩
  have hl := (open_iff.mp hv).tree i w hw
  exact hl.and (constant_children hf he (fun e ↦ hsub _ hw (he.trans e.symm))
    (hl.mono fun _ h' ↦ him _ h'))

private theorem moved_patch (hf : Good f) {V : Set Kannan.Space} (hv : IsOpen V)
    (hmv : ∀ z ∈ V, z ≠ top)
    (hsub : ∀ z ∈ V, f z ≠ z) (h : ∃ x, pt i x ∈ V) :
    ∃ x, pt i x ∈ V ∧ Patch f i (f (pt i x)) := by
  classical
  by_cases hodd : ∃ (z : Node) (k : ℤ), pt i z ∈ V ∧ k % 2 = 1 ∧ f (pt i z) ∈ layer k
  · obtain ⟨z, k, hz, hk, hm⟩ := hodd
    exact ⟨z, hz, one_layer hf (hf.restrict hv hmv (odd_open hk))
      (fun _ h' ↦ hsub _ h'.1) (j := k) (fun _ h' ↦ h'.2) ⟨hz, hm⟩⟩
  by_cases hfin : ∃ (z : Node) (k : ℤ) (y : Node), pt i z ∈ V ∧ f (pt i z) = pt k y
  · obtain ⟨z, k, y, hz, he⟩ := hfin
    have hk : k % 2 = 0 := by
      by_contra hn
      exact hodd ⟨z, k, hz, by omega, y, he.symm⟩
    refine ⟨z, hz, one_layer hf (hf.restrict hv hmv (band_open hk))
      (fun _ h' ↦ hsub _ h'.1) (j := k) ?_ ⟨hz, ?_⟩⟩
    · exact fun a ha ↦ even_image (fun l hl hm ↦ hodd ⟨a, l, ha.1, hl, hm⟩) hk ha.2
    rw [mem_preimage, he]
    exact ⟨by omega, by omega⟩
  push Not at hfin
  obtain ⟨x, hx⟩ := h
  have ends (w : Node) (hw : pt i w ∈ V) : f (pt i w) = top ∨ f (pt i w) = bot := by
    cases he : f (pt i w) with
    | pt k y => exact (hfin w k y hw he).elim
    | top => exact .inl rfl
    | bot => exact .inr rfl
  obtain ⟨b, hn, hb⟩ : ∃ b : Kannan.Space, f (pt i x) ≠ b ∧
      ∀ w, pt i w ∈ V → f (pt i w) ≠ b → f (pt i w) = f (pt i x) := by
    rcases ends x hx with h | h
    · exact ⟨bot, by rw [h]; simp, fun w hw hn ↦ ((ends w hw).resolve_right hn).trans h.symm⟩
    exact ⟨top, by rw [h]; simp, fun w hw hn ↦ ((ends w hw).resolve_left hn).trans h.symm⟩
  let W := V ∩ f ⁻¹' {b}ᶜ
  have hw : IsOpen W := hf.restrict hv hmv isOpen_compl_singleton
  exact ⟨x, hx, pt i ⁻¹' W, fun _ h' ↦ (open_iff.mp hw).tree _ _ h',
    ⟨x, hx, hn⟩, fun w h' ↦ hb w h'.1 h'.2⟩


private theorem neighbour (hf : Good f) (hi : i % 2 = 1)
    (hj : j = i + 1 ∨ j = i - 1) (h : Patch f i t) :
    ∃ x, pt j x ≠ t ∧ f (pt j x) = t := by
  obtain ⟨A, ha, hn, hh⟩ := h
  obtain ⟨x, hx, hc⟩ := hit_even hi hj ha hn t
  refine ⟨x, hx, ?_⟩
  by_contra he
  obtain ⟨_, hz, y, hy, rfl⟩ := mem_closure_iff_nhds.mp hc _
    (hf.localAt _ (by simp) (isOpen_compl_singleton.mem_nhds he))
  exact hz (hh _ hy)

private theorem joint (hf : Good f) {V : Set Kannan.Space} (hv : IsOpen V)
    (hall : ∀ i : ℤ, ∃ x, pt i x ∈ V) {a : Kannan.Space} (ha : a = top ∨ a = bot)
    {U W : Set Kannan.Space} (hu : IsOpen U) (hw : IsOpen W)
    (hfa : f a ∈ U) (hwa : a ∈ W) : ∃ z ∈ V, f z ∈ U ∧ z ∈ W := by
  rcases ha with rfl | rfl
  · obtain ⟨i, hi, hi'⟩ := ((hf.high _ hu hfa).and ((open_iff.mp hw).upper hwa)).exists
    obtain ⟨x, hx⟩ := hall i
    obtain ⟨d, hd⟩ := ((open_iff.mp hv).tree i _ hx).exists
    exact ⟨_, hd, hi _ (by simp), hi' _⟩
  obtain ⟨z, ⟨hz, hz'⟩, hzv⟩ := mem_closure_iff_nhds.mp (ends hall).2 _
    (inter_mem (hf.localAt bot (by simp) (hu.mem_nhds hfa)) (hw.mem_nhds hwa))
  exact ⟨z, hzv, hz, hz'⟩

private theorem ends_moved (hf : Good f) {x : Node} (hx : f (pt i x) ≠ pt i x) :
    f top = f (pt i x) ∧ f bot = f (pt i x) := by
  have aux (a : Kannan.Space) (ha : a = top ∨ a = bot) : f a = f (pt i x) := by
    by_contra hn
    obtain ⟨S, T, hs, ht, hfa, hft, hd⟩ := t2_separation hn
    let V := {z | z ≠ top ∧ f z ≠ z} ∩ f ⁻¹' T
    have hv : IsOpen V := hf.restrict hf.moved (fun _ h ↦ h.1) ht
    have hall : ∀ k : ℤ, ∃ y, pt k y ∈ V := by
      refine all_layers hv ⟨x, ⟨by simp, hx⟩, hft⟩ ?_
      intro k hk hm j hj
      obtain ⟨z, hz, hp⟩ := moved_patch hf hv (fun _ h ↦ h.1.1) (fun _ h ↦ h.1.2) hm
      obtain ⟨w, hw, he⟩ := neighbour hf hk hj hp
      refine ⟨w, ⟨by simp, fun e ↦ hw (e.symm.trans he)⟩, ?_⟩
      change f (pt j w) ∈ T
      rw [he]
      exact hz.2
    obtain ⟨z, hz, hfz,_⟩ := joint hf hv hall ha hs isOpen_univ hfa (mem_univ _)
    exact disjoint_left.mp hd hfz hz.2
  exact ⟨aux _ (.inl rfl), aux _ (.inr rfl)⟩

private theorem ends_fixed (hf : Good f) {V : Set Kannan.Space} (hv : IsOpen V)
    (hall : ∀ i : ℤ, ∃ x, pt i x ∈ V) (hfix : ∀ z ∈ V, f z = z) :
    f top = top ∧ f bot = bot := by
  have aux (a : Kannan.Space) (ha : a = top ∨ a = bot) : f a = a := by
    by_contra hn
    obtain ⟨U, W, hu, hw, hfa, hwa, hd⟩ := t2_separation hn
    obtain ⟨z, hz, hfz, hwz⟩ := joint hf hv hall ha hu hw hfa hwa
    exact disjoint_left.mp hd (hfix z hz ▸ hfz) hwz
  exact ⟨aux _ (.inl rfl), aux _ (.inr rfl)⟩

private theorem classify (hf : Good f) : f = id ∨ ∃ t, ∀ z, f z = t := by
  by_cases he : ∀ i x, f (pt i x) = pt i x
  · have hall (i) : ∃ x, pt i x ∈ ({top, bot}ᶜ : Set Kannan.Space) := ⟨[], by simp⟩
    have hend := ends_fixed hf (show IsClosed ({top, bot} : Set Kannan.Space) from
      (finite_singleton bot).insert top |>.isClosed).isOpen_compl hall (by
      rintro (a | a | ⟨i, x⟩) h
      · simp at h
      · simp at h
      exact he _ _)
    left
    funext z
    cases z with
    | top => exact hend.1
    | bot => exact hend.2
    | pt i x => exact he _ _
  push Not at he
  obtain ⟨i, x, hx⟩ := he
  obtain ⟨ht, hb⟩ := ends_moved hf hx
  let t := f (pt i x)
  refine .inr ⟨t, fun z ↦ ?_⟩
  by_contra hn
  let U := {top}ᶜ ∩ f ⁻¹' {t}ᶜ
  have hu : IsOpen U :=
    hf.restrict isOpen_compl_singleton (fun _ h ↦ h) isOpen_compl_singleton
  have fixed : ∀ a ∈ U, f a = a := by
    rintro (a | a | ⟨k, y⟩) ha
    · exact (ha.2 hb).elim
    · exact (ha.1 rfl).elim
    by_contra h
    exact ha.2 ((ends_moved hf h).1.symm.trans ht)
  have hz : z ∈ U := ⟨fun h ↦ hn ((show z = top from h).symm ▸ ht), hn⟩
  obtain ⟨k, _, hk⟩ := odd_meets hu ⟨z, hz⟩
  have hall : ∀ j : ℤ, ∃ y, pt j y ∈ U := by
    refine all_layers hu hk ?_
    intro l hl hm j hj
    have ha : TreeOpen l (pt l ⁻¹' U) := fun _ h ↦ (open_iff.mp hu).tree _ _ h
    obtain ⟨w, hw, hc⟩ := hit_even hl hj ha hm t
    refine ⟨w, by simp, fun e ↦ ?_⟩
    have hmov : pt j w ∈ {z | z ≠ top ∧ f z ≠ z} :=
      ⟨by simp, fun h ↦ hw (h.symm.trans e)⟩
    obtain ⟨q, hq, hq'⟩ := mem_closure_iff.mp (closure_mono (image_preimage_subset _ U) hc)
      _ hf.moved hmov
    exact hq.2 (fixed q hq')
  obtain ⟨ht', hb'⟩ := ends_fixed hf hu hall fixed
  exact Kannan.Space.noConfusion (ht'.symm.trans (ht.trans (hb.symm.trans hb')))

/-- As for the original Kannan space, every self-map is constant or the identity. -/
theorem rigid (g : Space → Space) (hg : Continuous g) :
    g = id ∨ ∃ t, ∀ z, g z = t := by
  let f := old.symm ∘ g ∘ old
  have hf : Good f := by
    constructor
    · intro x hx
      apply tendsto_nhds.mpr
      intro U hu hfx
      have ho := op.mp ((hu.preimage project_cont).preimage hg)
      exact mem_of_superset (ho.away.mem_nhds ⟨hfx, hx⟩) inter_subset_left
    intro U hu hft
    exact (op.mp ((hu.preimage project_cont).preimage hg)).high hft
  rcases classify hf with h | ⟨t, h⟩
  · exact .inl h
  exact .inr ⟨old t, h⟩

instance : CountableEndomorphisms Space := by
  let g : Option Space → C(Space, Space)
    | none => ContinuousMap.id _
    | some t => ContinuousMap.const _ t
  have hs : Function.Surjective g := by
    intro f
    rcases rigid f f.continuous with h | ⟨t, h⟩
    · exact ⟨none, ContinuousMap.ext fun x ↦ (congrFun h x).symm⟩
    exact ⟨some t, ContinuousMap.ext fun x ↦ (h x).symm⟩
  exact ⟨hs.countable⟩

end KannanBranches

end TopologyByExample
