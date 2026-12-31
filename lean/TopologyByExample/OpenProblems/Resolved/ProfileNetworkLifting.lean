/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Point-regular cs* networks and lifting sequences term by term

Attach a convergent sequence at each point of Cantor space. Every sequence
converging to a point of the Cantor set eventually stays in that set together
with the one attached sequence at the point. This gives a point-regular
cs* network.

Lifting interleaved sequences term by term would give an uncountable discrete
subset of a separable metrizable space. Thus the conclusion in terms of
compact images of convergent sequences with their limits cannot be strengthened
to require these lifts.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.OpenProblems.Resolved.NetworkLifting

open Opit2Ch57To70

/-- The variant of TBE-OP-4113 requiring a convergent lift of each sequence. -/
@[expose] public def PointRegularCsStarNetworkLifting : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], T2Space Y →
    (∃ P : Set (Set Y), IsPointRegularFamily P ∧ IsCsStarNetwork P) →
      ∃ (X : Type) (_ : TopologicalSpace X) (f : X → Y), MetrizableSpace X ∧
        SpmAndArxivSurveys.IsSequenceCoveringMap f ∧ ∀ y, IsCompact (f ⁻¹' {y})

private abbrev K := ℕ → Bool

private inductive Y
  | base (p : K)
  | post (p : K) (m : ℕ)

open Y

private instance : TopologicalSpace Y where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ ∀ p, base p ∈ U → ∀ᶠ m in atTop, post p m ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hU hV :=
    ⟨hU.1.inter hV.1, fun p hp ↦ (hU.2 p hp.1).and (hV.2 p hp.2)⟩
  isOpen_sUnion S h := by
    refine ⟨?_, ?_⟩
    · rw [sUnion_eq_biUnion, preimage_iUnion₂]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    · rintro p ⟨U, hu, hp⟩
      exact ((h U hu).2 p hp).mono fun _ hm ↦ mem_sUnion.mpr ⟨U, hu, hm⟩

private def label : Y → K
  | base p => p
  | post p _ => p

private theorem label_cont : Continuous label := by
  refine continuous_def.mpr fun _ hu ↦ ⟨hu, fun _ hp ↦ ?_⟩
  exact Eventually.of_forall fun _ ↦ hp

private theorem isolated (p : K) (m : ℕ) : IsClopen {post p m} := by
  refine ⟨isOpen_compl_iff.mp ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · rw [preimage_compl, show base ⁻¹' {post p m} = ∅ by ext; simp]
    simp
  · intro q _
    filter_upwards [eventually_gt_atTop m] with n hn
    exact fun h ↦ hn.ne (post.inj h).2.symm
  · rw [show base ⁻¹' {post p m} = ∅ by ext; simp]
    exact isOpen_empty
  · simp

private instance : T2Space Y := by
  constructor
  rintro (⟨p⟩ | ⟨p, m⟩) (⟨q⟩ | ⟨q, n⟩) h
  · obtain ⟨U, V, hu, hv, hp, hq, hd⟩ := t2_separation
      (show p ≠ q from fun he ↦ h (congrArg base he))
    exact ⟨_, _, hu.preimage label_cont, hv.preimage label_cont, hp, hq, hd.preimage _⟩
  · have hc := isolated q n
    exact ⟨_, _, hc.isClosed.isOpen_compl, hc.isOpen, h, rfl, disjoint_compl_left⟩
  all_goals
    have hc := isolated p m
    exact ⟨_, _, hc.isOpen, hc.isClosed.isOpen_compl, rfl, Ne.symm h, disjoint_compl_right⟩

private def away (p : K) : Set Y := {y | ∃ q ≠ p, ∃ n, y = post q n}

/-- A convergent sequence cannot keep visiting other branches. -/
private theorem eventually_near {p : K} {s : ℕ → Y} (hs : Tendsto s atTop (𝓝 (base p))) :
    ∀ᶠ n in atTop, s n ∉ away p := by
  let U := (range s ∩ away p)ᶜ
  have hb (q : K) : base q ∈ U := fun h ↦ by simpa [away] using h.2
  have ho : IsOpen U := by
    refine ⟨?_, ?_⟩
    · rw [show base ⁻¹' U = univ from eq_univ_of_forall hb]
      exact isOpen_univ
    · intro q _
      by_cases h : q = p
      · subst q
        exact Eventually.of_forall fun m hm ↦ by simpa [away] using hm.2
      have he : ∀ᶠ n in atTop, label (s n) ≠ q :=
        ((label_cont.tendsto _).comp hs).eventually_mem
          (isClosed_singleton.isOpen_compl.mem_nhds (show p ∉ ({q} : Set K) from Ne.symm h))
      obtain ⟨N, hN⟩ := eventually_atTop.1 he
      have hi : Injective (post q) := fun _ _ h ↦ (post.inj h).2
      have hf := (((finite_Iio N).image s).preimage hi.injOn).eventually_cofinite_notMem
      rw [Nat.cofinite_eq_atTop] at hf
      filter_upwards [hf] with m hm
      rintro ⟨⟨n, hn⟩, -⟩
      exact hm ⟨n, lt_of_not_ge (fun h ↦ hN n h (congrArg label hn)), hn⟩
  exact (hs.eventually_mem (ho.mem_nhds (hb p))).mono fun n hn hm ↦ hn ⟨mem_range_self _, hm⟩

private def cyl (p : K) (n : ℕ) := {q : K | ∀ i < n, q i = p i}

private theorem cyl_open (p : K) (n : ℕ) : IsOpen (cyl p n) := by
  have he : cyl p n = ⋂ i ∈ Iio n, (fun q : K ↦ q i) ⁻¹' {p i} := by
    ext q
    simp [cyl]
  rw [he]
  exact (finite_Iio n).isOpen_biInter fun i _ ↦
    (isOpen_discrete {p i}).preimage (continuous_apply _)

private def horiz (p : K) (n : ℕ) := base '' cyl p n
private def vert (p : K) (n : ℕ) := insert (base p) (post p '' Ici n)
private def family : Set (Set Y) :=
  (⋃ p, range (horiz p)) ∪ (⋃ p, range (vert p)) ∪ range (fun y : Y ↦ {y})

private theorem refines {U : Set Y} (hu : IsOpen U) {p : K} (hp : base p ∈ U) :
    ∀ᶠ n in atTop, horiz p n ⊆ U ∧ vert p n ⊆ U := by
  obtain ⟨I, W, hw, hsub⟩ := isOpen_pi_iff.mp hu.1 p hp
  obtain ⟨M, hm⟩ := eventually_atTop.mp (hu.2 p hp)
  filter_upwards [eventually_gt_atTop (I.sup id), eventually_ge_atTop M] with n hn hM
  constructor
  · rintro _ ⟨q, hq, rfl⟩
    apply hsub
    intro i hi
    have he : q i = p i := hq i (lt_of_le_of_lt (Finset.le_sup (f := id) hi) hn)
    rw [he]
    exact (hw i hi).2
  · exact insert_subset hp (image_subset_iff.mpr fun _ hi ↦ hm _ (hM.trans hi))

private theorem regular : IsPointRegularFamily family := by
  rintro (⟨p⟩ | ⟨p, m⟩) U hu hx
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (refines hu hx)
    refine (((finite_Iio N).image (horiz p)).union ((finite_Iio N).image (vert p))).subset ?_
    rintro A ⟨((ha | ha) | ⟨y, rfl⟩), hA, hn⟩
    · obtain ⟨q, n, rfl⟩ := mem_iUnion.mp ha
      obtain ⟨r, hr, he⟩ := hA
      obtain rfl : r = p := base.inj he
      have hc : cyl r n = cyl q n := by
        ext t
        exact ⟨fun h i hi ↦ (h i hi).trans (hr i hi),
          fun h i hi ↦ (h i hi).trans (hr i hi).symm⟩
      have hd : horiz r n = horiz q n := congrArg (base '' ·) hc
      exact Or.inl ⟨n, lt_of_not_ge (fun h ↦ hn (hd ▸ (hN n h).1)), hd⟩
    · obtain ⟨q, n, rfl⟩ := mem_iUnion.mp ha
      have he : p = q := by simpa [vert] using hA
      subst q
      exact Or.inr ⟨n, lt_of_not_ge (fun h ↦ hn (hN n h).2), rfl⟩
    · obtain rfl : base p = y := hA
      exact (hn (singleton_subset_iff.mpr hx)).elim
  · refine ((finite_Iic m).image (vert p)).subset ?_
    rintro A ⟨((ha | ha) | ⟨y, rfl⟩), hA, hn⟩
    · obtain ⟨q, n, rfl⟩ := mem_iUnion.mp ha
      obtain ⟨r, -, he⟩ := hA
      cases he
    · obtain ⟨q, n, rfl⟩ := mem_iUnion.mp ha
      rcases hA with he | ⟨k, hk, he⟩
      · cases he
      obtain ⟨rfl, rfl⟩ := post.inj he
      exact ⟨n, hk, rfl⟩
    · obtain rfl : post p m = y := hA
      exact (hn (singleton_subset_iff.mpr hx)).elim

private theorem cs : IsCsStarNetwork family := by
  rintro s (⟨p⟩ | ⟨p, m⟩) U hs hu hx
  · obtain ⟨n, hh, hv⟩ := (refines hu hx).exists
    have he : ∀ᶠ k in atTop, s k ∈ horiz p n ∪ vert p n := by
      have ho := (cyl_open p n).preimage label_cont
      have hf := ((finite_Iio n).image (post p)).isClosed.isOpen_compl
      have hp : base p ∈ label ⁻¹' cyl p n := fun _ _ ↦ rfl
      have hm : base p ∉ post p '' Iio n := by simp
      filter_upwards [eventually_near hs, hs.eventually_mem (ho.mem_nhds hp),
        hs.eventually_mem (hf.mem_nhds hm)] with k h1 h2 h3
      cases e : s k with
      | base q =>
        rw [e] at h2
        exact Or.inl ⟨q, h2, rfl⟩
      | post q m =>
        have he : q = p := of_not_not fun h ↦ h1 ⟨q, h, m, e⟩
        subst q
        exact Or.inr (Or.inr ⟨m, show n ≤ m from le_of_not_gt fun h ↦ h3 ⟨m, h, e.symm⟩, rfl⟩)
    by_cases h : ∃ᶠ k in atTop, s k ∈ horiz p n
    · obtain ⟨φ, hφ, hf⟩ := extraction_of_frequently_atTop h
      exact ⟨_, φ, Or.inl (Or.inl (mem_iUnion.mpr ⟨p, mem_range_self n⟩)),
        hφ, ⟨p, fun _ _ ↦ rfl, rfl⟩, hf, hh⟩
    · have hv' : ∀ᶠ k in atTop, s k ∈ vert p n :=
        (he.and (not_frequently.mp h)).mono fun _ hk ↦ hk.1.resolve_left hk.2
      obtain ⟨φ, hφ, hf⟩ := extraction_of_frequently_atTop hv'.frequently
      exact ⟨_, φ, Or.inl (Or.inr (mem_iUnion.mpr ⟨p, mem_range_self n⟩)),
        hφ, Or.inl rfl, hf, hv⟩
  · have he := hs.eventually_mem ((isolated p m).isOpen.mem_nhds (mem_singleton _))
    obtain ⟨φ, hφ, hf⟩ := extraction_of_frequently_atTop he.frequently
    exact ⟨_, φ, Or.inr (mem_range_self _), hφ, rfl, hf, singleton_subset_iff.mpr hx⟩

variable {M : Type} [TopologicalSpace M] [MetrizableSpace M] {f : M → Y}

omit [MetrizableSpace M] in
private theorem mixed (hf : SpmAndArxivSurveys.IsSequenceCoveringMap f)
    {D : Set K} (hd : Dense D) (p : K) :
    ∃ x : M, f x = base p ∧ x ∈ closure (f ⁻¹' (base '' D)) ∧
      x ∈ closure (f ⁻¹' range (post p)) := by
  obtain ⟨a, ha, hlim⟩ := mem_closure_iff_seq_limit.mp (hd p)
  let s := fun n : ℕ ↦ if n % 2 = 0 then base (a (n / 2)) else post p (n / 2)
  have hs : Tendsto s atTop (𝓝 (base p)) := by
    apply tendsto_nhds.mpr
    intro U hu hp
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hlim.eventually_mem (hu.1.mem_nhds hp))
    obtain ⟨L, hL⟩ := eventually_atTop.mp (hu.2 p hp)
    filter_upwards [eventually_ge_atTop (2 * (N + L))] with n hn
    rw [mem_preimage]
    unfold s
    split
    · exact hN _ (show N ≤ n / 2 by omega)
    · exact hL _ (by omega)
  obtain ⟨u, x, hu, hx, he⟩ := hf.2.2 s (base p) hs
  refine ⟨x, hx, mem_closure_iff.mpr ?_, mem_closure_iff.mpr ?_⟩
  · intro V ho hv
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hu.eventually_mem (ho.mem_nhds hv))
    refine ⟨u (2 * N), hN _ (by omega), ?_⟩
    rw [mem_preimage, he]
    unfold s
    rw [ite_eq_left (show 2 * N % 2 = 0 by omega)]
    exact ⟨_, ha _, rfl⟩
  · intro V ho hv
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hu.eventually_mem (ho.mem_nhds hv))
    refine ⟨u (2 * N + 1), hN _ (by omega), ?_⟩
    rw [mem_preimage, he]
    unfold s
    rw [ite_eq_right (show ¬ (2 * N + 1) % 2 = 0 by omega)]
    exact mem_range_self _

private theorem impossible (hf : SpmAndArxivSurveys.IsSequenceCoveringMap f)
    (hc : ∀ y, IsCompact (f ⁻¹' {y})) : False := by
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense K
  choose x hx hhor hvert using mixed hf hdense
  have hi : Injective x := by
    intro p q h
    apply base.inj
    rw [← hx, h, hx]
  have hsep : IsSeparable (f ⁻¹' (base '' D)) := by
    have : Countable D := hd
    refine (IsSeparable.iUnion fun p : D ↦ (hc (base p)).isSeparable).mono ?_
    rintro z ⟨p, hp, he⟩
    exact mem_iUnion.mpr ⟨⟨p, hp⟩, he.symm⟩
  have hs : SeparableSpace (range x) :=
    (hsep.closure.mono (range_subset_iff.mpr hhor)).separableSpace
  have hd : IsDiscrete (range x) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨p, rfl⟩
    let V := closure (f ⁻¹' away p)
    have hn : x p ∉ V := by
      intro h
      obtain ⟨s, hmem, hlim⟩ := mem_closure_iff_seq_limit.mp h
      have he := (hf.1.tendsto _).comp hlim
      rw [hx] at he
      obtain ⟨n, hn⟩ := (eventually_near he).exists
      exact hn (hmem n)
    refine ⟨Vᶜ, isClosed_closure.isOpen_compl, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨hn, mem_range_self _⟩)⟩
    rintro _ ⟨h, q, rfl⟩
    have he : q = p := by
      by_contra hne
      apply h
      refine closure_mono ?_ (hvert q)
      rintro z ⟨m, hm⟩
      exact ⟨q, hne, m, hm.symm⟩
    rw [he]
    rfl
  have : DiscreteTopology (range x) := isDiscrete_iff_discreteTopology.mp hd
  have : Countable (range x) := separableSpace_iff_countable.mp hs
  have hj : Injective (rangeFactorization x) := fun _ _ h ↦ hi (congrArg Subtype.val h)
  have : Countable K := hj.countable
  obtain ⟨g, hg⟩ := countable_iff_exists_surjective.mp this
  obtain ⟨m, hm⟩ := hg fun i ↦ !(g i i)
  have he := congrFun hm m
  simp at he

/-- The version asking for termwise convergent lifts is false. -/
public theorem not_lifting : ¬ PointRegularCsStarNetworkLifting := by
  intro h
  obtain ⟨M, _, f, hm, hf, hc⟩ := h Y inferInstance ⟨_, regular, cs⟩
  exact impossible hf hc

assert_standard_axioms not_lifting

end TopologyByExample.OpenProblems.Resolved.NetworkLifting
