/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GatedControl
public import TopologyByExample.Spaces.GatedWindow

/-!
# Local connectedness through auxiliary coordinates

Move a finite list of gates into a region where only finitely many constraints
matter. The moved image of a small connected neighbourhood is connected and
feasible. Each nearby feasible point can reach this image through a box of
auxiliary coordinates along which no constraint in the list becomes stronger.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.Gated.Tests

variable {X J : Type} [TopologicalSpace X] (T : Tests X J)

local notation "B" => X × (ℕ → I)

/-- Use an independent free parameter for each new interval. -/
def raw (q : B × (J → I)) : T.space :=
  ⟨(q.1, fun j ↦ T.clamp q.1 j (q.2 j)), fun j ↦ T.allowed_clamp q.1 j (q.2 j)⟩

private def baseMove (m : C((ℕ → I), ℕ → I)) : C(B, B) :=
  ⟨fun b ↦ (b.1, m b.2), continuous_fst.prodMk (m.continuous.comp continuous_snd)⟩

private theorem control {p : T.space} {U : Set T.space} (W : T.Window p U) :
    ∃ m : C((ℕ → I), ℕ → I),
      (∀ s, ∀ i ∈ W.K, m s i = s i) ∧
      (∀ s t, (∀ i, t i ∈ uIcc (s i) (m s i)) →
        ∀ j ∈ W.F, ∀ n, T.G.g j n t ≤ T.G.g j n s) ∧
      ∀ᶠ q in 𝓝 (baseMove m (T.proj p), p.val.2), q.1 ∈ W.V ∧ T.raw q ∈ T.box W.l W.h := by
  obtain ⟨m, O, N, ho, hm, hk, hn, hw⟩ := T.G.escape W.F W.K
  refine ⟨m, hk, hw, ?_⟩
  let b := baseMove m (T.proj p)
  let y := (b, p.val.2)
  have hv : b ∈ W.V := W.stay _ W.mem _ (hk _)
  have hq : ∀ᶠ q in 𝓝 y, ∀ j ∈ W.F, T.trim N q.1 j (q.2 j) ∈ Icc (W.l j) (W.h j) := by
    apply (eventually_all_finset W.F).mpr
    intro j hj
    have he : T.trim N b j (p.val.2 j) = p.val.2 j := T.trim_eq _ _ _ _
      (T.weaken (p.property j) (hw _ _ (fun _ ↦ right_mem_uIcc) j hj))
    have hc : Continuous (fun q : B × (J → I) ↦ T.trim N q.1 j (q.2 j)) :=
      (T.cont_trim N j).comp (continuous_fst.prodMk ((continuous_apply j).comp continuous_snd))
    exact (hc.tendsto y).eventually (show Icc (W.l j) (W.h j) ∈ 𝓝 (T.trim N b j (p.val.2 j))
      by rw [he]; exact W.nh j)
  have hO : ∀ᶠ q in 𝓝 y, q.1.2 ∈ O :=
    continuous_fst.snd.continuousAt.preimage_mem_nhds (ho.mem_nhds (hm _))
  have hV : ∀ᶠ q in 𝓝 y, q.1 ∈ W.V :=
    continuous_fst.continuousAt.preimage_mem_nhds (W.op.mem_nhds hv)
  filter_upwards [hq, hO, hV] with q hq' hO' hV'
  refine ⟨hV', fun j ↦ ?_⟩
  by_cases hj : j ∈ W.F
  · change T.clamp q.1 j (q.2 j) ∈ _
    rw [T.clamp_eq_trim N _ _ _ (hn _ hO' _ hj)]
    exact hq' j hj
  exact W.free j hj _

/-- Every nonempty open set can be reached throughout a nonempty open set of parameters. -/
theorem raw_dense (U : Set T.space) (ho : IsOpen U) (hu : U.Nonempty) :
    (interior (T.raw ⁻¹' U)).Nonempty := by
  obtain ⟨p, hp⟩ := hu
  obtain ⟨W⟩ := T.window p (ho.mem_nhds hp)
  obtain ⟨m, -, -, hm⟩ := T.control W
  exact ⟨_, mem_interior_iff_mem_nhds.mpr (hm.mono fun q h ↦ W.sub _ h.2 h.1)⟩

instance [CompactSpace X] [T2Space X] [LocallyConnectedSpace X] :
    LocallyConnectedSpace T.space := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro p U hu
  obtain ⟨W⟩ := T.window p hu
  obtain ⟨m, hk, hw, hm⟩ := T.control W
  let f : C(B, B) := baseMove m
  let E := {b ∈ W.V | T.feasible W.l W.h b}
  have hE : ∀ᶠ b in 𝓝 (T.proj p), f b ∈ E := by
    have ht := (f.continuous.prodMk (continuous_const (y := p.val.2))).tendsto (T.proj p)
    refine (ht.eventually hm).mono fun b hb ↦ ⟨hb.1, fun j ↦ ?_⟩
    exact ⟨_, hb.2 j, T.allowed_clamp (f b) j (p.val.2 j)⟩
  have : LocallyConnectedSpace I := locallyConnectedSpace_of_orderTopology
  obtain ⟨D, hd, hc, hs⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    (inferInstance : LocallyConnectedSpace B) (T.proj p) _ hE
  let C := connectedComponentIn E (f (T.proj p))
  have hC : C ⊆ E := connectedComponentIn_subset _ _
  refine ⟨T.box W.l W.h ∩ T.proj ⁻¹' C, inter_mem W.box_mem ?_,
    T.connected_box _ _ isPreconnected_connectedComponentIn (fun b hb ↦ (hC hb).2),
    fun q hq ↦ W.sub q hq.1 (hC hq.2).1⟩
  have hd' : T.proj ⁻¹' D ∈ 𝓝 p := T.proj.continuous.continuousAt.preimage_mem_nhds hd
  have hv : T.proj ⁻¹' W.V ∈ 𝓝 p := T.proj.continuous.continuousAt.preimage_mem_nhds
    (W.op.mem_nhds W.mem)
  filter_upwards [hd', hv, W.box_mem] with q hq hV hbox
  let b := T.proj q
  let L := {b.1} ×ˢ pi univ (fun i ↦ uIcc (b.2 i) (m b.2 i))
  have hl : IsPreconnected L :=
    isPreconnected_singleton.prod (isPreconnected_univ_pi fun _ ↦ isPreconnected_uIcc)
  have hf : f b ∈ L := ⟨rfl, fun _ _ ↦ right_mem_uIcc⟩
  have hL : L ⊆ E := by
    rintro ⟨x, t⟩ ⟨(rfl : x = b.1), ht⟩
    refine ⟨W.stay b hV t (fun i hi ↦ ?_), fun j ↦ ?_⟩
    · have he : t i ∈ uIcc (b.2 i) (m b.2 i) := ht i trivial
      simpa [hk _ i hi] using he
    · by_cases hj : j ∈ W.F
      · exact ⟨_, hbox j, T.weaken (q.property j) (hw b.2 t (fun i ↦ ht i trivial) j hj)⟩
      · exact ⟨_, W.free j hj _, T.allowed_clamp (b.1, t) j 0⟩
  have hconn := (hc.image f f.continuous.continuousOn).union' ⟨_, mem_image_of_mem f hq, hf⟩ hl
  exact hconn.subset_connectedComponentIn
    (Or.inl (mem_image_of_mem f (mem_of_mem_nhds hd)))
    (union_subset (image_subset_iff.mpr hs) hL)
    (Or.inr ⟨rfl, fun _ _ ↦ left_mem_uIcc⟩)

end TopologyByExample.Gated.Tests
