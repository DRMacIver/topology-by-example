/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.RadialMore
import all TopologyByExample.Theorems.CozeroComplements
import Mathlib.Tactic.TypeStar

/-!
# Closed cozero sets in F-spaces

Disjoint open intervals around alternate terms of a decreasing null
sequence give disjoint cozero sets. This forces cozero sets in an F-space
to be closed under either pseudoradiality or local connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.FSpace

variable {X : Type*} [TopologicalSpace X] [FSpace X]

private theorem disjoint_preimages {f : X → ℝ} (hf : Continuous f)
    {A B : Set ℝ} (ha : IsOpen A) (hb : IsOpen B) (hd : Disjoint A B) :
    Disjoint (closure (f ⁻¹' A)) (closure (f ⁻¹' B)) := by
  have ca : IsCozero A := isZeroSet_of_closed_perfectlyNormal ha.isClosed_compl
  have cb : IsCozero B := isZeroSet_of_closed_perfectlyNormal hb.isClosed_compl
  obtain ⟨g, hg⟩ := cozero_repr (ca.preimage hf)
  obtain ⟨h, hh⟩ := cozero_repr (cb.preimage hf)
  have he := FSpace.out g h
  rw [hg, hh] at he
  exact he (hd.preimage f)

private theorem no_alternation {f : X → ℝ} (hf : Continuous f) {x : X}
    {r : ℕ → ℝ} (hr : StrictAnti r)
    (hit : ∀ U ∈ 𝓝 x, ∀ᶠ n in atTop, r n ∈ f '' U) : False := by
  let A := ⋃ n : ℕ, Ioo (r (4 * n + 2)) (r (4 * n))
  let B := ⋃ n : ℕ, Ioo (r (4 * n + 4)) (r (4 * n + 2))
  have ha : IsOpen A := isOpen_iUnion fun _ ↦ isOpen_Ioo
  have hb : IsOpen B := isOpen_iUnion fun _ ↦ isOpen_Ioo
  have hd : Disjoint A B := by
    refine disjoint_left.mpr fun y hy hy' ↦ ?_
    obtain ⟨i, hi, hi'⟩ := mem_iUnion.mp hy
    obtain ⟨j, hj, hj'⟩ := mem_iUnion.mp hy'
    rcases le_or_gt i j with h | h
    · exact (hr.antitone (show 4 * i + 2 ≤ 4 * j + 2 by omega)).not_gt (hi.trans hj')
    exact (hr.antitone (show 4 * j + 4 ≤ 4 * i by omega)).not_gt (hj.trans hi')
  refine disjoint_left.mp (disjoint_preimages hf ha hb hd)
    (show x ∈ closure (f ⁻¹' A) from ?_) ?_
  · apply mem_closure_iff_nhds.mpr
    intro U hu
    obtain ⟨k, hk⟩ := eventually_atTop.mp (hit U hu)
    obtain ⟨y, hy, he⟩ := hk (4 * k + 1) (by omega)
    refine ⟨y, hy, ?_⟩
    change f y ∈ A
    rw [he]
    exact mem_iUnion.mpr ⟨k, hr (by omega), hr (by omega)⟩
  apply mem_closure_iff_nhds.mpr
  intro U hu
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hit U hu)
  obtain ⟨y, hy, he⟩ := hk (4 * k + 3) (by omega)
  refine ⟨y, hy, ?_⟩
  change f y ∈ B
  rw [he]
  exact mem_iUnion.mpr ⟨k, hr (by omega), hr (by omega)⟩

private theorem no_net {I : Type*} [LinearOrder I] [Nonempty I] {u : I → X} {x : X}
    (ht : Tendsto u atTop (𝓝 x)) {f : X → ℝ} (hf : Continuous f) (hx : f x = 0)
    (hpos : ∀ i, 0 < f (u i)) : False := by
  obtain ⟨V, hv⟩ := (𝓝 (0 : ℝ)).exists_antitone_basis
  have h0 : Tendsto (fun i ↦ f (u i)) atTop (𝓝 0) := by
    rw [← hx]
    exact (hf.tendsto x).comp ht
  choose b hb using fun n ↦ eventually_atTop.mp (h0 (hv.mem n))
  have ht' : Tendsto b atTop atTop := by
    refine tendsto_atTop.2 fun i ↦ ?_
    obtain ⟨n, hn⟩ := hv.mem_iff.mp (Iio_mem_nhds (hpos i))
    filter_upwards [eventually_ge_atTop n] with m hm
    exact le_of_not_gt fun h ↦ lt_irrefl _ (show f (u i) < f (u i) from
      hn (hv.antitone hm (hb m i h.le)))
  have hstep (n : ℕ) : ∃ k : ℕ, n < k ∧ f (u (b k)) < f (u (b n)) := by
    obtain ⟨k, hk, hk'⟩ := ((eventually_gt_atTop n).and
      ((h0.comp ht') (Iio_mem_nhds (hpos (b n))))).exists
    exact ⟨k, hk, hk'⟩
  choose k hk hs using hstep
  let a : ℕ → ℕ := Nat.rec 0 (fun _ i ↦ k i)
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ hk (a n)
  have hr : StrictAnti (fun n ↦ f (u (b (a n)))) :=
    strictAnti_nat_of_succ_lt fun n ↦ hs (a n)
  apply no_alternation (x := x) hf hr
  intro U hu
  filter_upwards [((ht.comp ht').comp ha.tendsto_atTop) hu] with n hn
  exact ⟨_, hn, rfl⟩

/-- In a pseudoradial F-space cozero sets are closed. -/
theorem closed_of_pseudoradial [RadialMore.Pseudo X] {U : Set X} (hu : IsCozero U) :
    IsClosed U := by
  obtain ⟨f, rfl⟩ := cozero_repr hu
  apply RadialMore.Pseudo.out
  intro S _ _ _ hs x ht hx
  exact no_net ht f.continuous.abs (by simp [show f x = 0 from hx])
    (fun i ↦ abs_pos.mpr (hs i.property))

/-- In a locally connected F-space cozero sets are closed. -/
theorem closed_of_locallyConnected [LocallyConnectedSpace X] {U : Set X} (hu : IsCozero U) :
    IsClosed U := by
  obtain ⟨f, rfl⟩ := cozero_repr hu
  apply isClosed_of_closure_subset
  intro x hx he
  obtain ⟨r, hr, hr0, hlim⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  apply no_alternation (x := x) f.continuous.abs hr
  intro U hu
  obtain ⟨V, hv, ho, hxv⟩ := mem_nhds_iff.mp hu
  let K := connectedComponentIn V x
  have hco : IsOpen K := ho.connectedComponentIn
  have hxk : x ∈ K := mem_connectedComponentIn hxv
  obtain ⟨y, hy, hfy⟩ := mem_closure_iff.mp hx K hco hxk
  have hp : (0 : ℝ) < |f y| := abs_pos.mpr hfy
  have hi : IsPreconnected ((fun y ↦ |f y|) '' K) :=
    isPreconnected_connectedComponentIn.image _ f.continuous.abs.continuousOn
  have hzero : (0 : ℝ) ∈ (fun y ↦ |f y|) '' K :=
    ⟨x, hxk, by simp [show f x = 0 from he]⟩
  filter_upwards [hlim (Iio_mem_nhds hp)] with n hn
  exact image_mono ((connectedComponentIn_subset V x).trans hv)
    (hi.ordConnected.out hzero ⟨y, hy, rfl⟩ ⟨(hr0 n).le, le_of_lt hn⟩)

/-- Pseudoradial F-spaces are basically disconnected. -/
theorem basicallyDisconnected_of_pseudoradial [RadialMore.Pseudo X] :
    BasicallyDisconnectedSpace X := by
  constructor
  intro U hu
  rw [(closed_of_pseudoradial hu).closure_eq]
  exact hu.isOpen

/-- Locally connected F-spaces are basically disconnected. -/
theorem basicallyDisconnected_of_locallyConnected [LocallyConnectedSpace X] :
    BasicallyDisconnectedSpace X := by
  constructor
  intro U hu
  rw [(closed_of_locallyConnected hu).closure_eq]
  exact hu.isOpen

end TopologyByExample.FSpace
