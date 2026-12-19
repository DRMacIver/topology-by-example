/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.Ring
import TopologyByExample.Theorems.TwinPoints
import Mathlib.Tactic.LinearCombination

/-!
# A hyperconnected space with arcs in every open set

Append a countable tail of finite support to a product of real lines. Retain
only the product-subspace opens whose complements have a uniform bound on
tail support, together with the empty set. Every two nonempty opens meet.
Compact embeddings in a bounded stage survive this coarsening.

To join two points of an open set, interpolate between them and add a bump
in a fresh tail coordinate. At every interior time this takes the arc outside
the stage containing the complement. A coordinate where the endpoints differ
still records the time.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.HighArcs

open FrontierMined

private abbrev Index := (C(Ultrafilter ℕ, ℝ) ⊕ Set ℝ) ⊕ ℕ

private structure Point where
  v : Index → ℝ
  stop : ∃ n : ℕ, ∀ i ≥ n, v (.inr i) = 0

private theorem inj : Function.Injective Point.v := by
  rintro ⟨_, _⟩ ⟨_, _⟩ e
  cases e
  rfl

private def Bounded (s : Set Point) : Prop :=
  ∃ n : ℕ, ∀ x ∈ s, ∀ i ≥ n, x.v (.inr i) = 0

private abbrev ordinary := TopologicalSpace.induced Point.v inferInstance

private instance : TopologicalSpace Point where
  IsOpen U := IsOpen[ordinary] U ∧ (U.Nonempty → Bounded Uᶜ)
  isOpen_univ := ⟨@isOpen_univ Point ordinary, fun _ ↦ ⟨0, fun _ h ↦ (h trivial).elim⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨@IsOpen.inter Point ordinary _ _ hu.1 hv.1, ?_⟩
    rintro ⟨x, hx, hy⟩
    obtain ⟨n, hn⟩ := hu.2 ⟨x, hx⟩
    obtain ⟨m, hm⟩ := hv.2 ⟨x, hy⟩
    refine ⟨max n m, ?_⟩
    intro y h i hi
    by_cases h' : y ∈ U
    · exact hm y (fun h'' ↦ h ⟨h', h''⟩) i ((le_max_right _ _).trans hi)
    exact hn y h' i ((le_max_left _ _).trans hi)
  isOpen_sUnion S hs := by
    refine ⟨@isOpen_sUnion Point ordinary _ (fun U hu ↦ (hs U hu).1), ?_⟩
    rintro ⟨x, U, hu, hx⟩
    obtain ⟨n, hn⟩ := (hs U hu).2 ⟨x, hx⟩
    exact ⟨n, fun y hy ↦ hn y (fun h ↦ hy ⟨U, hu, h⟩)⟩

private theorem closed_of_bounded {s : Set Point} (hs : IsClosed (Point.v '' s))
    (hb : Bounded s) : IsClosed s := by
  refine isOpen_compl_iff.mp ⟨?_, fun _ ↦ by rwa [compl_compl]⟩
  exact isOpen_induced_iff.mpr ⟨_, hs.isOpen_compl, by rw [preimage_compl,
    preimage_image_eq _ inj]⟩

private instance : T1Space Point := by
  refine ⟨fun x ↦ closed_of_bounded (by rw [image_singleton]; exact isClosed_singleton) ?_⟩
  obtain ⟨n, hn⟩ := x.stop
  exact ⟨n, by rintro _ rfl; exact hn⟩

private theorem compact_embedding {Y : Type} [TopologicalSpace Y] [CompactSpace Y]
    (f : Y → Point) (hc : Continuous (Point.v ∘ f)) (hi : Function.Injective f)
    (hb : Bounded (range f)) : IsEmbedding f := by
  refine (IsClosedEmbedding.of_continuous_injective_isClosedMap ?_ hi ?_).isEmbedding
  · refine continuous_def.mpr fun U hu ↦ ?_
    obtain ⟨W, hw, hw'⟩ := isOpen_induced_iff.mp hu.1
    rw [← hw']
    exact hw.preimage hc
  · intro C hC
    refine closed_of_bounded ?_ ?_
    · rw [image_image]
      exact (hC.isCompact.image hc).isClosed
    obtain ⟨n, hn⟩ := hb
    exact ⟨n, fun y hy ↦ hn y (image_subset_range f C hy)⟩

private noncomputable def peak (n : ℕ) : Point :=
  ⟨fun k ↦ match k with
    | .inr i => if i = n then 1 else 0
    | _ => 0, n + 1, fun i hi ↦ by
    simp [show i ≠ n by omega]⟩

private instance : PreirreducibleSpace Point := by
  refine ⟨?_⟩
  rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
  obtain ⟨n, hn⟩ := hu.2 ⟨x, hx⟩
  obtain ⟨m, hm⟩ := hv.2 ⟨y, hy⟩
  let p := peak (max n m)
  have h : p.v (.inr (max n m)) ≠ 0 := by simp [p, peak]
  exact ⟨p, mem_univ _, Classical.byContradiction fun he ↦ h (hn p he _ (le_max_left _ _)),
    Classical.byContradiction fun he ↦ h (hm p he _ (le_max_right _ _))⟩

private theorem beta : ContainsBetaNat Point := by
  let f : Ultrafilter ℕ → Point := fun x ↦
    ⟨fun i ↦ match i with
      | .inl (.inl g) => g x
      | _ => 0, 0, fun _ _ ↦ rfl⟩
  refine ⟨f, compact_embedding f (continuous_pi fun i ↦ ?_) ?_ ?_⟩
  · rcases i with (g | k) | n
    · exact g.continuous
    · exact continuous_const
    · exact continuous_const
  · intro x y h
    by_contra hne
    obtain ⟨g, hx, hy, _⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
      isClosed_singleton (disjoint_singleton.mpr hne)
    have he : g x = g y := congrArg (fun p ↦ p.v (.inl (.inl g))) h
    exact zero_ne_one ((hx (mem_singleton x)).symm.trans (he.trans (hy (mem_singleton y))))
  · exact ⟨0, by rintro _ ⟨_, rfl⟩ _ _; rfl⟩

private theorem weight : ¬ WeightAtMostContinuum Point := by
  classical
  intro h
  let f : Set (Set ℝ) → Point := fun s ↦
    ⟨fun i ↦ match i with
      | .inl (.inr t) => if t ∈ s then 1 else 0
      | _ => 0, 0, fun _ _ ↦ rfl⟩
  have hi : Function.Injective f := by
    intro s t h
    ext a
    have he := congrArg (fun p ↦ p.v (.inl (.inr a))) h
    by_cases hs : a ∈ s <;> by_cases ht : a ∈ t <;> simp [f, hs, ht] at he ⊢
  have ht := (Cardinal.mk_le_of_injective hi).trans
    CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum
  rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real] at ht
  exact (Cardinal.cantor _).not_ge ht

private theorem arc_open (U : Set Point) (hu : IsOpen U) : ArcConnectedSpace U := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨a, ha⟩ := x.val.stop
  obtain ⟨b, hb⟩ := y.val.stop
  obtain ⟨c, hc⟩ := hu.2 ⟨x, x.property⟩
  let n := max (max a b) c
  have hna : a ≤ n := le_trans (le_max_left _ _) (le_max_left _ _)
  have hnb : b ≤ n := le_trans (le_max_right _ _) (le_max_left _ _)
  have hnc : c ≤ n := le_max_right _ _
  let f (t : I) (k : Index) := (1 - t.val) * x.val.v k + t.val * y.val.v k +
    t.val * (1 - t.val) * (peak n).v k
  have hf : Continuous f := by
    apply continuous_pi
    intro k
    unfold f
    fun_prop
  let g (t : I) : Point := ⟨f t, n + 1, fun i hi ↦ by
    have hi' : n < i := hi
    simp [f, peak, hi'.ne', ha i (hna.trans hi'.le), hb i (hnb.trans hi'.le)]⟩
  have h0 : g 0 = x.val := inj (funext fun k ↦ by simp [g, f])
  have h1 : g 1 = y.val := inj (funext fun k ↦ by simp [g, f])
  have hg (t : I) : g t ∈ U := by
    by_cases he : t = 0
    · rw [he, h0]; exact x.property
    by_cases he' : t = 1
    · rw [he', h1]; exact y.property
    by_contra hn
    have h := hc (g t) hn n hnc
    have ht : t.val ≠ 0 := fun e ↦ he (Subtype.ext e)
    have ht' : 1 - t.val ≠ 0 := sub_ne_zero.mpr (fun e ↦ he' (Subtype.ext e.symm))
    exact (mul_ne_zero ht ht') (by simpa [g, f, peak, ha _ hna, hb _ hnb] using h)
  have hi : Function.Injective g := by
    have hne : ¬ ∀ k, x.val.v k = y.val.v k := fun h ↦ hxy (Subtype.ext (inj (funext h)))
    obtain ⟨k, hk⟩ := not_forall.mp hne
    have hpk : (peak n).v k = 0 := by
      rcases k with k | i
      · rfl
      have he : i ≠ n := by
        rintro rfl
        exact hk ((ha _ hna).trans (hb _ hnb).symm)
      simp [peak, he]
    intro s t h
    have he : f s k = f t k := congrArg (fun p ↦ p.v k) h
    simp only [f, hpk, mul_zero, add_zero] at he
    refine Subtype.ext (sub_eq_zero.mp ((mul_eq_zero.mp ?_).resolve_right (sub_ne_zero.mpr hk)))
    linear_combination -he
  have hem : IsEmbedding g := by
    refine compact_embedding g hf hi ⟨n + 1, ?_⟩
    rintro _ ⟨t, rfl⟩ i hi
    have hi' : n < i := hi
    simp [g, f, peak, hi'.ne', ha i (hna.trans hi'.le), hb i (hnb.trans hi'.le)]
  let p : Path x y := ⟨⟨fun t ↦ ⟨g t, hg t⟩, hem.continuous.subtype_mk hg⟩,
    Subtype.ext h0, Subtype.ext h1⟩
  exact ⟨p, IsEmbedding.subtypeVal.of_comp_iff.mp hem⟩

private theorem local_arcs : LocallyArcConnectedSpace Point :=
  ⟨fun _ U hu hx ↦ ⟨U, hu, hx, Subset.rfl, arc_open U hu⟩⟩

private theorem arcs : ArcConnectedSpace Point :=
  arcConnectedSpace_of_homeomorph (Homeomorph.Set.univ _) (arc_open _ isOpen_univ)

/-- TBE-OP-11210. -/
public theorem op11210 : Curated100Frontier11210 :=
  ⟨Point, inferInstance, inferInstance, local_arcs, weight⟩

/-- TBE-OP-11211. -/
public theorem op11211 : Curated100Frontier11211 :=
  ⟨Point, inferInstance, beta, inferInstance, local_arcs⟩

/-- TBE-OP-11212. -/
public theorem op11212 : Curated100Frontier11212 :=
  ⟨Point, inferInstance, arcs, beta, inferInstance⟩

/-- TBE-OP-11213. -/
public theorem op11213 : Curated100Frontier11213 :=
  ⟨Point, inferInstance, beta, inferInstance, local_arcs⟩

/-- TBE-OP-11214. -/
public theorem op11214 : Curated100Frontier11214 :=
  ⟨Point, inferInstance, arcs, inferInstance, weight⟩

assert_standard_axioms op11210
assert_standard_axioms op11211
assert_standard_axioms op11212
assert_standard_axioms op11213
assert_standard_axioms op11214

/-! ## Two origins with the same punctured neighbourhoods -/

private abbrev Split := WithOrigins Point (peak 0) Bool

private theorem local_split : LocallyArcConnectedSpace Split := by
  refine ⟨fun q U hu hq ↦ ?_⟩
  obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk q
  let f : Point → Split := WithOrigins.chart i
  have hf : IsOpenEmbedding f := WithOrigins.isOpenEmbedding_chart _
  let W := f ⁻¹' U
  have hw : IsOpen W := hu.preimage hf.continuous
  exact ⟨f '' W, hf.isOpenMap W hw, ⟨x, hq, rfl⟩, image_preimage_subset _ _,
    arcConnectedSpace_of_homeomorph (hf.isEmbedding.homeomorphImage W) (arc_open _ hw)⟩

private theorem hyper_split : PreirreducibleSpace Split := by
  refine ⟨?_⟩
  rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
  obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk x
  obtain ⟨y, j, rfl⟩ := WithOrigins.exists_mk y
  have hu' : IsOpen ((WithOrigins.chart i : Point → Split) ⁻¹' U) :=
    hu.preimage (WithOrigins.continuous_chart i)
  have hv' : IsOpen ((WithOrigins.chart j : Point → Split) ⁻¹' V) :=
    hv.preimage (WithOrigins.continuous_chart j)
  obtain ⟨a, ha⟩ := hu'.2 ⟨x, hx⟩
  obtain ⟨b, hb⟩ := hv'.2 ⟨y, hy⟩
  let n := max a b + 1
  have hn : (peak n).v (.inr n) ≠ 0 := by simp [peak]
  have hne : peak n ≠ peak 0 := by
    intro he
    apply hn
    rw [he]
    simp [peak, n]
  refine ⟨WithOrigins.mk (peak n) i, mem_univ _, ?_, ?_⟩
  · exact Classical.byContradiction fun h ↦ hn (ha _ h n (by unfold n; omega))
  · rw [WithOrigins.mk_eq_mk_of_ne hne i j]
    exact Classical.byContradiction fun h ↦ hn (hb _ h n (by unfold n; omega))

private theorem no_arc_split : ¬ ArcConnectedSpace Split := by
  intro h
  let o : Bool → Split := WithOrigins.origin
  obtain ⟨p, hp⟩ := h.exists_arc (o false) (o true)
    (WithOrigins.origin_injective.ne Bool.false_ne_true)
  have comap (t : I) : 𝓝[≠] t = Filter.comap p (𝓝[≠] p t) := by
    have he : p ⁻¹' {p t} = {t} := by
      ext s
      exact hp.injective.eq_iff
    rw [nhdsWithin, nhdsWithin, hp.isInducing.nhds_eq_comap, Filter.comap_inf,
      Filter.comap_principal, preimage_compl, he]
  have ht : (𝓝[≠] (0 : I)) = 𝓝[≠] (1 : I) := by
    rw [comap, comap, p.source, p.target]
    exact congrArg (Filter.comap p) (WithOrigins.nhdsNE_origin_eq false true)
  have hs : Filter.Tendsto id (𝓝[≠] (0 : I)) (𝓝 0) :=
    Filter.tendsto_id.mono_right nhdsWithin_le_nhds
  have ht' : Filter.Tendsto id (𝓝[≠] (0 : I)) (𝓝 1) := by
    rw [ht]
    exact Filter.tendsto_id.mono_right nhdsWithin_le_nhds
  exact zero_ne_one (tendsto_nhds_unique hs ht')

/-- TBE-OP-11082. Splitting one point preserves the local arcs and destroys
the possibility of an embedded arc between the two new points. -/
public theorem op11082 : Curated100Frontier11082 :=
  ⟨Split, inferInstance, hyper_split, local_split, no_arc_split⟩

assert_standard_axioms op11082

end TopologyByExample.OpenProblems.Resolved.HighArcs
