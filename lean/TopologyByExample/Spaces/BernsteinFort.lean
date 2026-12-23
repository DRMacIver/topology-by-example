/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle028
public import TopologyByExample.Theorems.MengerNotHurewicz
public import TopologyByExample.Theorems.MillerStageCurves
public import TopologyByExample.Theorems.SparseTwin001
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Sequences

/-!
# One-point extension by the closed subsets of a Bernstein set

Isolate the points of a Bernstein set and let the new point avoid exactly the
subsets whose real closure stays in the Bernstein set.

This file was written by Codex (OpenAI's AI model) and extended by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample

open BernsteinUncountableClosed

/-- A discrete Bernstein set with one additional point. -/
def BernsteinFort := Option bern

namespace BernsteinFort

/-- The nonisolated point. -/
def p : BernsteinFort := (none : Option bern)

/-- The isolated point indexed by a member of the Bernstein set. -/
def pt (x : bern) : BernsteinFort := (some x : Option bern)

instance : Inhabited BernsteinFort := ⟨p⟩

private theorem cases_pt (x : BernsteinFort) : x = p ∨ ∃ y, x = pt y := by
  cases (show Option bern from x) with
  | none => exact Or.inl rfl
  | some y => exact Or.inr ⟨y, rfl⟩

private theorem ne_p (x : bern) : pt x ≠ p := Option.some_ne_none x

instance : TopologicalSpace BernsteinFort where
  IsOpen U := p ∈ U → ∃ C : Set ℝ, IsClosed C ∧ C ⊆ bern ∧ ∀ x : bern, x.val ∉ C → pt x ∈ U
  isOpen_univ _ := ⟨∅, isClosed_empty, empty_subset _, fun _ _ ↦ trivial⟩
  isOpen_inter U V hu hv hp := by
    obtain ⟨C, hc, hs, hm⟩ := hu hp.1
    obtain ⟨D, hd, ht, hn⟩ := hv hp.2
    exact ⟨C ∪ D, hc.union hd, union_subset hs ht, fun x h ↦
      ⟨hm x (fun c ↦ h (Or.inl c)), hn x (fun d ↦ h (Or.inr d))⟩⟩
  isOpen_sUnion S ho hp := by
    obtain ⟨U, hu, hpU⟩ := mem_sUnion.mp hp
    obtain ⟨C, hc, hs, hm⟩ := ho U hu hpU
    exact ⟨C, hc, hs, fun x h ↦ mem_sUnion.mpr ⟨U, hu, hm x h⟩⟩

private theorem countable_closed {C : Set ℝ} (hc : IsClosed C) (hs : C ⊆ bern) : C.Countable := by
  by_contra h
  obtain ⟨_, hx, hn⟩ := meets_compl hc h
  exact hn (hs hx)

private theorem isolated (x : bern) : IsOpen ({pt x} : Set BernsteinFort) :=
  fun h ↦ ((ne_p x) (Eq.symm h)).elim

instance : AlmostDiscreteSpace BernsteinFort := by
  refine ⟨p, ?_, fun x hx ↦ ?_⟩
  · intro h
    obtain ⟨C, hc, hs, hm⟩ := h rfl
    refine not_countable_bern ((countable_closed hc hs).mono fun x hx ↦ ?_)
    by_contra hn
    exact ne_p ⟨x, hx⟩ (hm ⟨x, hx⟩ hn)
  · obtain ⟨y, rfl⟩ := (cases_pt x).resolve_left hx
    exact isolated y

instance : T1Space BernsteinFort where
  t1 x := by
    rcases cases_pt x with rfl | ⟨y, rfl⟩
    · exact ⟨fun h ↦ (h rfl).elim⟩
    · refine ⟨fun _ ↦ ⟨{y.val}, isClosed_singleton, singleton_subset_iff.mpr y.property,
        fun z hz he ↦ hz ?_⟩⟩
      exact congrArg Subtype.val (Option.some.inj he)

instance : LindelofSpace BernsteinFort := by
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} U ho hcov ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ p))
  obtain ⟨C, hc, hs, hm⟩ := ho i hi
  have hv : (U i)ᶜ.Countable := by
    refine (((countable_closed hc hs).preimage
      (show Function.Injective (Subtype.val : bern → ℝ) from
        Subtype.val_injective)).image pt).mono ?_
    intro z hz
    obtain ⟨x, rfl⟩ := (cases_pt z).resolve_left fun h ↦ hz (h.symm ▸ hi)
    exact ⟨x, by by_contra h; exact hz (hm x h), rfl⟩
  obtain ⟨J, hJ, hcov'⟩ := hv.isLindelof.elim_countable_subcover U ho fun z _ ↦ hcov (mem_univ z)
  refine ⟨insert i J, hJ.insert i, fun z _ ↦ ?_⟩
  by_cases hz : z ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, mem_insert _ _, hz⟩
  obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp (hcov' hz)
  exact mem_iUnion₂.mpr ⟨j, mem_insert_of_mem _ hj, hzj⟩

private def coords (A : Set BernsteinFort) : Set ℝ := Subtype.val '' (pt ⁻¹' A)

instance : FrechetUrysohnSpace BernsteinFort := by
  refine ⟨fun A x hx ↦ ?_⟩
  rcases cases_pt x with rfl | ⟨b, rfl⟩
  · by_cases hp : p ∈ A
    · exact subset_seqClosure hp
    have hn : ¬closure (coords A) ⊆ bern := by
      intro hs
      have ho : IsOpen Aᶜ := fun _ ↦ ⟨_, isClosed_closure, hs, fun x h hx ↦
        h (subset_closure ⟨x, hx, rfl⟩)⟩
      rw [(isOpen_compl_iff.mp ho).closure_eq] at hx
      exact hp hx
    obtain ⟨y, hy, hny⟩ := not_subset.mp hn
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hy
    choose v hv he using hu
    refine ⟨pt ∘ v, hv, tendsto_def.mpr fun U hU ↦ ?_⟩
    obtain ⟨V, hVU, ho, hpV⟩ := mem_nhds_iff.mp hU
    obtain ⟨C, hc, hs, hm⟩ := ho hpV
    have hyC : y ∈ Cᶜ := fun h ↦ hny (hs h)
    exact (ht.eventually (hc.isOpen_compl.mem_nhds hyC)).mono fun n h ↦
      hVU (hm (v n) (by rw [he]; exact h))
  · obtain ⟨y, hy, hm⟩ := mem_closure_iff.mp hx _ (isolated b) rfl
    exact subset_seqClosure ((mem_singleton_iff.mp hy) ▸ hm)

/-- The Bernstein set and its one-point extension both have cardinality continuum. -/
theorem cardinal : #BernsteinFort = 𝔠 := by
  have h : #bern = 𝔠 := by
    exact (mk_range_eq _ (BernsteinRecursion.first_injective
      (fun a ↦ (enumeration a).val) (fun _ ↦ cardinal_member _))).trans
        BernsteinRecursion.cardinal_index
  change #(Option bern) = _
  rw [mk_option, h]
  simpa using continuum_add_nat 1

private theorem finite_inter {K : Set BernsteinFort} (hK : IsCompact K)
    {C : Set ℝ} (hc : IsClosed C) (hs : C ⊆ bern) :
    (coords K ∩ C).Finite := by
  let S := pt '' (Subtype.val ⁻¹' C : Set bern)
  have hsc : IsClosed S := by
    refine ⟨fun _ ↦ ⟨C, hc, hs, fun x h hx ↦ ?_⟩⟩
    obtain ⟨y, hy, he⟩ := hx
    exact h ((show y = x from Option.some.inj he) ▸ hy)
  have hf : (K ∩ S).Finite := by
    apply (hK.inter_right hsc).finite
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
    obtain ⟨y, _, rfl⟩ := hx.2
    exact ⟨_, isolated y, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  have hpi : Function.Injective pt := fun _ _ h ↦ Option.some.inj h
  refine ((hf.preimage hpi.injOn).image (Subtype.val : bern → ℝ)).subset ?_
  rintro _ ⟨⟨x, hx, rfl⟩, hc'⟩
  exact ⟨x, ⟨hx, x, hc', rfl⟩, rfl⟩

private theorem countable_coords {K : Set BernsteinFort} (hK : IsCompact K) :
    (coords K).Countable := by
  have hd : IsDiscrete (coords K) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
    have hs : coords K ⊆ bern := image_subset_iff.mpr fun y _ ↦ y.property
    have hn : x ∉ closure (coords K \ {x}) := by
      intro h
      obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp h
      have he : insert x (range u) ⊆ coords K :=
        insert_subset hx (range_subset_iff.mpr fun n ↦ (hu n).1)
      have hf := finite_inter hK ht.isCompact_insert_range.isClosed (he.trans hs)
      rw [inter_eq_right.mpr he] at hf
      have hcl : IsClosed (range u) := (hf.subset (subset_insert _ _)).isClosed
      obtain ⟨n, hn⟩ := hcl.mem_of_tendsto ht (Eventually.of_forall mem_range_self)
      exact (hu n).2 hn
    refine ⟨(closure (coords K \ {x}))ᶜ, isClosed_closure.isOpen_compl, Set.ext fun y ↦ ?_⟩
    exact ⟨fun h ↦ by by_contra hy; exact h.1 (subset_closure ⟨h.2, hy⟩),
      fun h ↦ (mem_singleton_iff.mp h).symm ▸ ⟨hn, hx⟩⟩
  exact (HereditarilyLindelofSpace.isLindelof (coords K)).countable_of_isDiscrete hd

/-- Every compact set has only countably many isolated coordinates. -/
theorem not_sigmaCompact : ¬SigmaCompactSpace BernsteinFort := by
  rintro ⟨⟨K, hk, he⟩⟩
  refine not_countable_bern ((countable_iUnion fun n ↦ countable_coords (hk n)).mono ?_)
  intro x hx
  have hm : pt ⟨x, hx⟩ ∈ ⋃ n, K n := by rw [he]; trivial
  obtain ⟨n, hn⟩ := mem_iUnion.mp hm
  exact mem_iUnion.mpr ⟨n, ⟨x, hx⟩, hn, rfl⟩

/-! ### Covers of compact sets -/

private theorem mem_coords {A : Set BernsteinFort} {x : bern} : x.val ∈ coords A ↔ pt x ∈ A :=
  ⟨fun ⟨_, hy, he⟩ ↦ Subtype.ext he ▸ hy, fun h ↦ ⟨x, h, rfl⟩⟩

private theorem coords_subset (A : Set BernsteinFort) : coords A ⊆ bern :=
  image_subset_iff.mpr fun y _ ↦ y.property

/-- The Bernstein set accumulates uncountably at a point outside it. -/
private theorem exists_condensation :
    ∃ q ∉ bern, ∀ ε > 0, ¬(bern ∩ Metric.ball q ε).Countable := by
  by_contra! h
  let D : Set ℝ := {x | ∀ ε > 0, ¬(bern ∩ Metric.ball x ε).Countable}
  have hDb : D ⊆ bern := fun x hx ↦ by_contra fun hn ↦ by
    obtain ⟨ε, hε, hc⟩ := h x hn
    exact hx ε hε hc
  have hD : IsClosed D := by
    refine isClosed_of_closure_subset fun x hx ε hε hc ↦ ?_
    obtain ⟨y, hy, hxy⟩ := Metric.mem_closure_iff.mp hx (ε / 2) (half_pos hε)
    refine hy (ε / 2) (half_pos hε) (hc.mono (inter_subset_inter_right _ ?_))
    exact Metric.ball_subset_ball' (by rw [dist_comm]; linarith)
  have hR : (bern \ D).Countable := by
    have hloc (x) (hx : x ∈ bern \ D) : ∃ U ∈ 𝓝 x, (bern ∩ U).Countable := by
      have := hx.2
      simp only [D, mem_ofPred_eq, not_forall, not_not] at this
      obtain ⟨ε, hε, hc⟩ := this
      exact ⟨_, Metric.ball_mem_nhds x hε, hc⟩
    choose! U hU hc using hloc
    obtain ⟨t, ht, htD, hcov⟩ :=
      (HereditarilyLindelofSpace.isLindelof (bern \ D)).elim_nhds_subcover U hU
    refine (ht.biUnion fun x hx ↦ hc x (htD x hx)).mono fun x hx ↦ ?_
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov hx)
    exact mem_iUnion₂.mpr ⟨y, hy, hx.1, hxy⟩
  exact not_countable_bern (((countable_closed hD hDb).union hR).mono fun x hx ↦
    (em (x ∈ D)).imp id fun h ↦ ⟨hx, h⟩)

open CoverGames in
/-- Finitely many members of each of a sequence of k-covers need not form a k-cover. -/
theorem not_kMenger : ¬Wins .compact .fin .sequence BernsteinFort := by
  classical
  rintro ⟨F, _, hw⟩
  obtain ⟨q, hq, hcon⟩ := exists_condensation
  let U (n : ℕ) : Set (Set BernsteinFort) :=
    {u | ∃ b : bern, b.val ∈ Metric.ball q (1 / (n + 1)) ∧ ({pt b}ᶜ : Set BernsteinFort) = u}
  have hfree (n : ℕ) {A : Set ℝ} (hA : A.Countable) :
      ∃ b : bern, b.val ∈ Metric.ball q (1 / ((n : ℝ) + 1)) ∧ b.val ∉ A := by
    by_contra! h
    exact hcon _ Nat.one_div_pos_of_nat (hA.mono fun x hx ↦ h ⟨x, hx.1⟩ hx.2)
  have hU (n : ℕ) : Legal .compact (U n) := by
    refine ⟨?_, ?_, ?_, fun K hK ↦ ?_⟩
    · obtain ⟨b, hb, _⟩ := hfree n countable_empty
      exact ⟨_, b, hb, rfl⟩
    · rintro _ ⟨b, _, rfl⟩
      exact isOpen_compl_singleton
    · rintro _ ⟨b, _, he⟩
      have hb : pt b ∈ ({pt b}ᶜ : Set BernsteinFort) := he ▸ mem_univ _
      exact hb rfl
    · obtain ⟨b, hb, hn⟩ := hfree n (countable_coords (show IsCompact K from hK))
      exact ⟨_, ⟨b, hb, rfl⟩, subset_compl_singleton_iff.mpr fun h ↦ hn (mem_coords.mpr h)⟩
  obtain ⟨hs, hc⟩ := hw U hU
  let P (n : ℕ) : Set BernsteinFort := {x | ∃ b : bern, x = pt b ∧ {pt b}ᶜ ∈ F U n}
  have hP (n) : (P n).Finite := by
    refine Set.Finite.of_finite_image (f := fun x : BernsteinFort ↦ ({x} : Set BernsteinFort))
      (((hs n).2.image compl).subset ?_) singleton_injective.injOn
    rintro _ ⟨_, ⟨b, rfl, hb⟩, rfl⟩
    exact ⟨_, hb, compl_compl _⟩
  have hnear (n) (b : bern) (hb : pt b ∈ P n) : b.val ∈ Metric.ball q (1 / ((n : ℝ) + 1)) := by
    obtain ⟨b', he, hb'⟩ := hb
    obtain ⟨b'', hb'', he'⟩ := (hs n).1 hb'
    have h1 : b = b' := Option.some.inj he
    have h2 : b'' = b' := Option.some.inj (singleton_injective (compl_injective he'))
    rwa [h1, ← h2]
  have hK : IsCompact (insert p (⋃ n, P n)) := by
    refine isCompact_iff_finite_subcover.mpr fun V ho hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_insert _ _))
    obtain ⟨C, hC, hCb, hm⟩ := ho i hi
    obtain ⟨ε, hε, hd⟩ := Metric.isOpen_iff.mp hC.isOpen_compl q fun h ↦ hq (hCb h)
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    have hf : (insert p (⋃ n, P n) \ V i).Finite := by
      refine ((finite_Iic N).biUnion fun n _ ↦ hP n).subset ?_
      rintro x ⟨rfl | hx, hn⟩
      · exact (hn hi).elim
      obtain ⟨n, hx⟩ := mem_iUnion.mp hx
      refine mem_biUnion (by_contra fun h ↦ ?_) hx
      obtain ⟨b, rfl, _⟩ := id hx
      refine hn (hm b fun hb ↦ hd (Metric.ball_subset_ball ?_ (hnear n b hx)) hb)
      exact (Nat.one_div_le_one_div (le_of_not_ge h)).trans hN.le
    obtain ⟨T, hT⟩ := hf.isCompact.elim_finite_subcover V ho (sdiff_subset.trans hcov)
    refine ⟨insert i T, fun x hx ↦ ?_⟩
    by_cases h : x ∈ V i
    · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
    · obtain ⟨j, hj, hjx⟩ := mem_iUnion₂.mp (hT ⟨hx, h⟩)
      exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hjx⟩
  obtain ⟨u, hu, hKu⟩ := hc _ hK
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  obtain ⟨b, _, rfl⟩ := (hs n).1 hn
  exact hKu (mem_insert_of_mem _ (mem_iUnion.mpr ⟨n, b, rfl, hn⟩)) rfl

private theorem bounded_coords {K : Set BernsteinFort} (hK : IsCompact K) :
    Bornology.IsBounded (coords K) := by
  by_contra h
  have hx (n : ℕ) : ∃ x ∈ coords K, (n : ℝ) < ‖x‖ := by
    by_contra! hn
    exact h (isBounded_iff_forall_norm_le.mpr ⟨n, hn⟩)
  choose x hxK hx using hx
  have hlf : LocallyFinite fun n ↦ ({x n} : Set ℝ) := by
    intro y
    refine ⟨_, Metric.ball_mem_nhds y one_pos, ?_⟩
    obtain ⟨N, hN⟩ := exists_nat_gt (‖y‖ + 1)
    refine (finite_Iic N).subset ?_
    rintro n ⟨_, rfl, hy⟩
    by_contra hn
    have h1 : (N : ℝ) ≤ n := Nat.cast_le.mpr (le_of_not_ge hn)
    have h2 := norm_le_norm_add_norm_sub' (x n) y
    have h3 : ‖x n - y‖ < 1 := by simpa [dist_eq_norm] using hy
    have h4 := hx n
    linarith
  have hcl : IsClosed (range x) := by
    rw [← iUnion_singleton_eq_range]
    exact hlf.isClosed_iUnion fun _ ↦ isClosed_singleton
  have hsub : range x ⊆ coords K := range_subset_iff.mpr hxK
  have hfin := finite_inter hK hcl (hsub.trans (coords_subset K))
  rw [inter_eq_right.mpr hsub] at hfin
  obtain ⟨M, hM⟩ := isBounded_iff_forall_norm_le.mp hfin.isBounded
  obtain ⟨n, hn⟩ := exists_nat_gt M
  exact (hn.trans (hx n)).not_ge (hM _ ⟨n, rfl⟩)

/-- Finitely many basic open sets cover the part of a compact set outside `C`, and miss `C`. -/
private theorem separate {K : Set BernsteinFort} (hK : IsCompact K) {C : Set ℝ}
    (hC : IsClosed C) (hCb : C ⊆ bern) : ∃ W : Finset (countableBasis ℝ),
      (coords K \ C ⊆ ⋃ w ∈ W, w.val) ∧ Disjoint (⋃ w ∈ W, w.val) C := by
  classical
  have hdis : Disjoint (closure (coords K \ C)) C := by
    refine disjoint_left.mpr fun z hz hzC ↦ ?_
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hz
    have he : insert z (range u) ⊆ bern :=
      insert_subset (hCb hzC) (range_subset_iff.mpr fun n ↦ coords_subset K (hu n).1)
    have hf := finite_inter hK ht.isCompact_insert_range.isClosed he
    have hcl : IsClosed (range u) := (hf.subset
      (range_subset_iff.mpr fun n ↦ ⟨(hu n).1, Or.inr ⟨n, rfl⟩⟩)).isClosed
    obtain ⟨n, hn⟩ := hcl.mem_of_tendsto ht (Eventually.of_forall mem_range_self)
    exact (hu n).2 (hn ▸ hzC)
  have hcomp : IsCompact (closure (coords K \ C)) :=
    ((bounded_coords hK).subset sdiff_subset).isCompact_closure
  have hb (x : ℝ) (hx : x ∈ closure (coords K \ C)) :
      ∃ w : countableBasis ℝ, x ∈ w.val ∧ w.val ⊆ Cᶜ := by
    obtain ⟨w, hw, hxw, hwC⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
      (disjoint_left.mp hdis hx) hC.isOpen_compl
    exact ⟨⟨w, hw⟩, hxw, hwC⟩
  have : Nonempty (countableBasis ℝ) := by
    obtain ⟨w, hw, _⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
      (mem_univ (0 : ℝ)) isOpen_univ
    exact ⟨⟨w, hw⟩⟩
  choose! w hxw hwC using hb
  obtain ⟨t, ht, hcov⟩ := hcomp.elim_nhds_subcover (fun x ↦ (w x).val) fun x hx ↦
    (isOpen_of_mem_countableBasis (w x).property).mem_nhds (hxw x hx)
  refine ⟨t.image w, fun x hx ↦ ?_, ?_⟩
  · obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov (subset_closure hx))
    exact mem_iUnion₂.mpr ⟨w y, Finset.mem_image_of_mem w hy, hxy⟩
  · refine disjoint_iUnion₂_left.mpr fun v hv ↦ ?_
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hv
    exact disjoint_left.mpr fun y hy ↦ hwC x (ht x hx) hy

open CoverGames in
/-- Every k-cover has a countable k-subcover. -/
instance kLindelof : CountableSubcover .compact BernsteinFort := by
  classical
  refine ⟨fun 𝒰 h𝒰 ↦ ?_⟩
  obtain ⟨U₀, hU₀, hp₀⟩ := h𝒰.2.2.2 {p} (isCompact_singleton (x := p))
  let Good (W : Finset (countableBasis ℝ)) (G : Finset ℝ) (U : Set BernsteinFort) : Prop :=
    ∀ x : bern, (x.val ∈ ⋃ w ∈ W, w.val) ∨ x.val ∈ G → pt x ∈ U
  have hex (W : Finset (countableBasis ℝ)) (G : Finset ℝ) :
      ∃ U ∈ 𝒰, p ∈ U ∧ ((∃ U' ∈ 𝒰, p ∈ U' ∧ Good W G U') → Good W G U) := by
    by_cases h : ∃ U' ∈ 𝒰, p ∈ U' ∧ Good W G U'
    · obtain ⟨U, hU, hp, hg⟩ := h
      exact ⟨U, hU, hp, fun _ ↦ hg⟩
    · exact ⟨U₀, hU₀, hp₀ rfl, fun h' ↦ (h h').elim⟩
  choose U hU hpU hgood using hex
  have hbad (W G) : (coords (U W G)ᶜ).Countable := by
    obtain ⟨C, hC, hCb, hm⟩ := h𝒰.2.1 _ (hU W G) (hpU W G)
    refine (countable_closed hC hCb).mono ?_
    rintro _ ⟨x, hx, rfl⟩
    exact by_contra fun hn ↦ hx (hm x hn)
  let Z : ℕ → Set ℝ := Nat.rec ∅ fun _ A ↦
    A ∪ ⋃ W : Finset (countableBasis ℝ), ⋃ G ∈ {G : Finset ℝ | (G : Set ℝ) ⊆ A}, coords (U W G)ᶜ
  have hfs {A : Set ℝ} (hA : A.Countable) : {G : Finset ℝ | (G : Set ℝ) ⊆ A}.Countable := by
    refine ((countable_ofPred_finite_subset hA).preimage Finset.coe_injective).mono fun G hG ↦ ?_
    exact And.intro G.finite_toSet hG
  have hZ (n) : (Z n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih =>
      exact ih.union (countable_iUnion fun W ↦ (hfs ih).biUnion fun G _ ↦ hbad W G)
  have hmono : Monotone Z := monotone_nat_of_le_succ fun n ↦ subset_union_left
  refine ⟨⋃ W : Finset (countableBasis ℝ), U W '' {G | (G : Set ℝ) ⊆ ⋃ n, Z n}, ?_,
    countable_iUnion fun W ↦ (hfs (countable_iUnion hZ)).image _, fun K hK ↦ ?_⟩
  · refine iUnion_subset fun W ↦ ?_
    rintro _ ⟨G, _, rfl⟩
    exact hU W G
  change IsCompact K at hK
  obtain ⟨V, hV, hKV⟩ := h𝒰.2.2.2 (insert p K) (hK.insert p)
  obtain ⟨C, hC, hCb, hm⟩ := h𝒰.2.1 V hV (hKV (mem_insert _ _))
  obtain ⟨W, hW, hWC⟩ := separate hK hC hCb
  have hF := (finite_inter hK hC hCb).inter_of_left (⋃ n, Z n)
  let G := hF.toFinset
  have hGm {x : ℝ} : x ∈ G ↔ (x ∈ coords K ∧ x ∈ C) ∧ x ∈ ⋃ n, Z n := hF.mem_toFinset
  have hg : Good W G (U W G) := by
    refine hgood W G ⟨V, hV, hKV (mem_insert _ _), fun x hx ↦ ?_⟩
    rcases hx with hx | hx
    · exact hm x (disjoint_left.mp hWC hx)
    · exact hKV (mem_insert_of_mem _ (mem_coords.mp (hGm.mp hx).1.1))
  refine ⟨U W G, mem_iUnion.mpr ⟨W, G, fun x hx ↦ (hGm.mp hx).2, rfl⟩, fun y hy ↦ ?_⟩
  obtain rfl | ⟨x, rfl⟩ := cases_pt y
  · exact hpU W G
  have hxK := mem_coords.mpr hy
  by_cases hxC : x.val ∈ C
  · by_contra hn
    obtain ⟨n, hGn⟩ : ∃ n, (G : Set ℝ) ⊆ Z n := by
      refine ((Filter.eventually_all_finset G).mpr fun z hz ↦ ?_ :
        ∀ᶠ n in atTop, ∀ z ∈ G, z ∈ Z n).exists
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hGm.mp hz).2
      filter_upwards [eventually_ge_atTop n] with m hm
      exact hmono hm hn
    have hxZ : x.val ∈ Z (n + 1) := Or.inr (mem_iUnion.mpr ⟨W, mem_biUnion
      (show G ∈ {G : Finset ℝ | (G : Set ℝ) ⊆ Z n} from hGn) (mem_coords.mpr hn)⟩)
    exact hn (hg x (Or.inr (hGm.mpr ⟨⟨hxK, hxC⟩, mem_iUnion.mpr ⟨n + 1, hxZ⟩⟩)))
  · exact hg x (Or.inl (hW ⟨hxK, hxC⟩))

end BernsteinFort

end TopologyByExample
