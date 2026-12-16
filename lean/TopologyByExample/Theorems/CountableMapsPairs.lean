/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Topology.Piecewise
public import TopologyByExample.Spaces.KannanPropagation
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Spaces with countably many continuous self-maps

At the ends of the Kannan–Rajagopalan–Hart space whole layers converge, but
in the odd layers the free ultrafilters obstruct sequentiality. A separate
diagonal argument excludes countable local π-bases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace Kannan

open Space

/-- A constant map cannot be a homeomorphism. -/
theorem rigidSpace : RigidSpace Space := by
  constructor
  intro e
  rcases rigid e e.continuous with h | ⟨t, ht⟩
  · exact Homeomorph.ext fun x ↦ congrFun h x
  exact absurd (e.injective ((ht top).trans (ht bot).symm)) (by simp)

/-- A clopen partition would yield a map of rank two. -/
theorem connected : PreconnectedSpace Space := by
  classical
  apply preconnectedSpace_iff_clopen.mpr
  intro s hs
  let f := piecewise s (fun _ ↦ top) (fun _ ↦ bot)
  have hc : Continuous f :=
    Continuous.piecewise (by simp [hs.frontier_eq]) continuous_const continuous_const
  rcases rigid f hc with hi | ⟨t, ht⟩
  · have h := congrFun hi (pt 0 [])
    by_cases hg : pt 0 [] ∈ s <;> simp [f, hg] at h
  by_cases he : s = ∅
  · exact .inl he
  right
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp he
  apply eq_univ_of_forall
  intro y
  by_contra hy
  have h := (ht x).trans (ht y).symm
  simp [f, hx, hy] at h

/-- A homeomorphism onto a proper subspace would yield a nonidentity injection. -/
theorem not_toronto : ¬ TorontoSpace Space := by
  intro h
  let f : Space → Space := fun x ↦ pt (reindex Space ℤ x) []
  have inj : Function.Injective f := fun _ _ he ↦
    (reindex Space ℤ).injective (pt.inj he).1
  obtain ⟨e⟩ := h.out (range f) ⟨Equiv.ofInjective f inj⟩
  rcases rigid (fun z ↦ (e z).val) (continuous_subtypeVal.comp e.continuous) with hi | ⟨t, ht⟩
  · obtain ⟨z, hz⟩ := (e top).property
    exact absurd (hz.trans (congrFun hi top)) (by simp [f])
  exact absurd (e.injective (Subtype.ext ((ht top).trans (ht bot).symm))) (by simp)

/-- The roots of successive layers converge to the positive end. -/
theorem nontrivialSequence : HasNontrivialConvergentSequence Space := by
  refine ⟨fun n ↦ pt n [], top, fun m n e ↦ by exact_mod_cast (pt.inj e).1, ?_⟩
  apply tendsto_nhds.mpr
  intro U ho hu
  exact (tendsto_natCast_atTop_atTop.eventually ((open_iff.mp ho).upper hu)).mono
    fun _ h ↦ h []

private def row : Node → ℕ
  | [] => 0
  | d :: _ => d.1

/-- To defeat the nth proposed π-basic set, delete one grandchild with the
penultimate letter in a row later than n. This deletes only finitely many children
at any node. -/
theorem not_countablePiCharacter : ¬ CountablePiCharacter Space := by
  classical
  intro h
  obtain ⟨B, hB, hc⟩ := h.out (pt 1 [])
  let C := {b ∈ B | b ⊆ layer 1}
  have : Countable C := hc.mono (fun _ hb ↦ hb.1)
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C
  have pick (b : C) : ∃ (y : Node) (d : D), e b < row y ∧ pt 1 (d :: y) ∈ b.val := by
    obtain ⟨hb, p, hp⟩ := hB.1 _ b.property.1
    obtain ⟨x, rfl⟩ := b.property.2 hp
    obtain ⟨a, ha, hlate⟩ :=
      (((open_iff.mp hb).tree 1 x hp).and (late 1 x (e b))).exists
    obtain ⟨d, hd⟩ := ((open_iff.mp hb).tree 1 _ ha).exists
    exact ⟨a :: x, d, hlate, hd⟩
  choose y d hy hd using pick
  let U := layer 1 \ range (fun b ↦ pt 1 (d b :: y b))
  have hu : IsOpen U := by
    apply open_iff.mpr
    constructor
    · intro i x hx
      obtain rfl := in_layer.mp hx.1
      have hf := (finite_Iic (row x)).preimage he.injOn
      obtain ⟨m, hm⟩ := (hf.image (fun b ↦ (d b).1)).bddAbove
      filter_upwards [late 1 x m] with a ha
      refine ⟨in_layer.mpr rfl, ?_⟩
      rintro ⟨b, hb⟩
      obtain ⟨ha', hx'⟩ := List.cons.inj (pt.inj hb).2
      have hl : e b ≤ row x := hx' ▸ (hy b).le
      exact ha.not_ge (ha' ▸ hm (mem_image_of_mem _ (show b ∈ e ⁻¹' Iic (row x) from hl)))
    · intro i hi x _ hx
      have := in_layer.mp hx.1
      omega
    · rintro ⟨⟨_, h'⟩, _⟩
      cases h'
    · rintro ⟨⟨_, h'⟩, _⟩
      cases h'
  obtain ⟨b, hb, hb'⟩ := hB.2 U hu (by simp [U])
  let c : C := ⟨b, hb, fun _ hx ↦ (hb' hx).1⟩
  exact (hb' (hd c)).2 ⟨c, rfl⟩

private theorem no_tendsto (v : ℕ → D) (hv : Tendsto v atTop (u 1 [] : Filter D)) :
    False := by
  have ht : Tendsto (fun n ↦ (v n).1) atTop atTop :=
    tendsto_atTop.2 fun m ↦ (hv.eventually (late 1 [] m)).mono fun _ h ↦ h.le
  obtain ⟨φ, hφ, h⟩ := strictMono_subseq_of_tendsto_atTop ht
  let S := range (fun n : ℕ ↦ v (φ (2 * n)))
  by_cases hs : S ∈ u 1 []
  · obtain ⟨n, hn⟩ := eventually_atTop.1 ((hv.comp hφ.tendsto_atTop) hs)
    obtain ⟨m, hm⟩ := hn (2 * n + 1) (by omega)
    have : 2 * m = 2 * n + 1 := h.injective (congrArg Prod.fst hm)
    omega
  obtain ⟨n, hn⟩ := eventually_atTop.1
    ((hv.comp hφ.tendsto_atTop) (Ultrafilter.compl_mem_iff_notMem.mpr hs))
  exact hn (2 * n) (by omega) ⟨n, rfl⟩

/-- No sequence of other points can converge to the root of an odd layer. -/
theorem not_sequential : ¬ SequentialSpace Space := by
  intro h
  have hc : IsSeqClosed ({pt 1 []}ᶜ : Set Space) := by
    intro v p hv ht hp
    change p = pt 1 [] at hp
    subst p
    apply no_tendsto (project 1 [] ∘ v)
    intro S hs
    have hl := ht.eventually ((odd_open (i := 1) (by decide)).eventually_mem
      (show pt 1 [] ∈ layer 1 by simp))
    rw [mem_map]
    filter_upwards [hl, ht.eventually (test_child 1 [] hs)] with n hn hn'
    exact hn' hn (hv n)
  obtain ⟨d, hd⟩ := ((open_iff.mp (isClosed_compl_iff.mp hc.isClosed)).tree 1 []
    (mem_singleton _)).exists
  simp at hd

/-- In an odd layer each of the root's child cones is relatively clopen. -/
theorem not_locallyConnected : ¬ LocallyConnectedSpace Space := by
  intro h
  obtain ⟨V, hs, hv, hx, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h
    (pt 1 []) _ ((odd_open (i := 1) (by decide)).mem_nhds (by simp))
  obtain ⟨d, hd⟩ := ((open_iff.mp hv).tree 1 [] hx).exists
  let P := fun a : D ↦ a = d
  have hP : ∀ᶠ a in (u 1 [] : Filter D), ¬P a :=
    (late 1 [] d.1).mono fun a ha he ↦ ha.ne (congrArg Prod.fst he.symm)
  obtain ⟨W, hw, hw'⟩ := trace_open 1 _ (flare_open 1 [] P)
  obtain ⟨T, ht, ht'⟩ := trace_open 1 _ (compl_flare_open 1 [] hP)
  have hv' : V ⊆ W ∪ T := by
    intro p hp
    obtain ⟨x, rfl⟩ := hs hp
    simp only [mem_union, hw', ht']
    exact Classical.em _
  have hw'' : pt 1 [d] ∈ W := (hw' _).mpr ⟨d, rfl, by rfl⟩
  have ht'' : pt 1 [] ∈ T := (ht' _).mpr fun h' ↦ by simpa using longer h'
  obtain ⟨p, hp, hpw, hpt⟩ := hc.2 W T hw ht hv' ⟨_, hd, hw''⟩ ⟨_, hx, ht''⟩
  obtain ⟨x, rfl⟩ := hs hp
  exact (ht' _).mp hpt ((hw' _).mp hpw)

/-- First-level nodes with tag one. -/
private def markers (i : ℤ) : Set Space :=
  range fun n : ℕ ↦ pt i [(n, 1, default)]

private theorem closed_markers {i : ℤ} {S : Set Space} (hs : S ⊆ markers i) : IsClosed S := by
  apply isOpen_compl_iff.mp
  apply open_iff.mpr
  constructor
  · intro j x _
    apply large
    exact Eventually.of_forall fun n a h ↦ by
      obtain ⟨m, e⟩ := hs h
      simp at e
  · intro j hj x hx _ s
    apply Eventually.of_forall
    intro b y hy h
    obtain ⟨m, e⟩ := hs h
    have hl := hy.length_le
    rw [← (pt.inj e).2] at hl
    simp [port_ne_nil s hx] at hl
  · intro _
    filter_upwards [eventually_lt_atBot i] with j hj x h
    obtain ⟨m, e⟩ := hs h
    exact hj.ne (pt.inj e).1.symm
  · intro _
    filter_upwards [eventually_gt_atTop i] with j hj x h
    obtain ⟨m, e⟩ := hs h
    exact hj.ne (pt.inj e).1

private theorem marker_cover (i : ℤ) :
    CoverGames.Legal .compact {U : Set Space | IsOpen U ∧ (U ∩ markers i).Finite} := by
  have hi : (markers i).Infinite := infinite_range_of_injective
    (fun _ _ e ↦ by simpa using (pt.inj e).2)
  refine ⟨⟨∅, isOpen_empty, by simp⟩, fun _ h ↦ h.1, fun _ hu ↦ hi (by simpa using hu.2), ?_⟩
  intro K hk
  have hd : IsDiscrete (markers i) := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun S hs ↦ ⟨S, closed_markers hs, inter_eq_self_of_subset_left hs⟩
  have hf := (IsCompact.inter_right (s := K) hk (closed_markers (Subset.refl (markers i)))).finite
    (hd.mono inter_subset_right)
  refine ⟨(markers i \ K)ᶜ, ⟨(closed_markers sdiff_subset).isOpen_compl,
    hf.subset ?_⟩, fun x hx h ↦ h.2 hx⟩
  exact fun x hx ↦ ⟨by_contra fun hn ↦ hx.1 ⟨hx.2, hn⟩, hx.2⟩

/-- Finite selections leave out one point in each layer. These points together
with the positive end form a compact set. -/
theorem not_kMenger : ¬ CoverGames.Wins .compact .fin .sequence Space := by
  intro h
  obtain ⟨F, _, hw⟩ := h.out
  let U := fun n : ℕ ↦ {V : Set Space | IsOpen V ∧ (V ∩ markers n).Finite}
  obtain ⟨hs, hc⟩ := hw U (fun n ↦ marker_cover n)
  have pick (n : ℕ) : ∃ y ∈ markers n, ∀ v ∈ F U n, y ∉ v := by
    have hi : (markers n).Infinite := infinite_range_of_injective
      (fun _ _ e ↦ by simpa using (pt.inj e).2)
    have hf : (F U n).Finite := (hs n).2
    have hf' := hf.biUnion (fun v hv ↦ show (v ∩ markers n).Finite from ((hs n).1 hv).2)
    obtain ⟨x, hx, hx'⟩ := not_subset.mp (fun a ↦ hi (hf'.subset a))
    exact ⟨x, hx, fun v hv h' ↦ hx' (mem_iUnion₂.mpr ⟨v, hv, h', hx⟩)⟩
  choose y hy hy' using pick
  have ht : Tendsto y atTop (𝓝 top) := by
    apply tendsto_nhds.mpr
    intro V ho hv
    filter_upwards [tendsto_natCast_atTop_atTop.eventually ((open_iff.mp ho).upper hv)]
      with n hn
    obtain ⟨m, h'⟩ := hy n
    rw [mem_preimage, ← h']
    exact hn _
  obtain ⟨v, hv, hsub⟩ := hc _ ht.isCompact_insert_range
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  exact hy' n v hn (hsub (Or.inr (mem_range_self n)))

end Kannan

end TopologyByExample
