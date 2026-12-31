/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SlowBranches.Ambient

/-!
# The graph closure and its connected remainder

Take the closure of the graph of the slowly varying sequence over the
one-point compactification of the natural numbers. Its isolated points are
dense and the remainder projects injectively to the set of branch readings.
Disjoint ambient neighbourhoods there lift to give complete normality here.

This adapts the graph construction in ConnectedEfimov.Labels to the interval tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting work directed by Deklan Webster.
-/

open Set Filter Topology Function TopologicalSpace

@[expose] public noncomputable section

namespace TopologyByExample.IntervalSplitting.Slow

open OnePoint

variable (h : System)

/-- The points of the graph of the seed. -/
def pts (n : ℕ) : OnePoint ℕ × Cube := ((n : OnePoint ℕ), seed h.D n)

/-- The closure of the graph of the seed. -/
def LSet : Set (OnePoint ℕ × Cube) := closure (range (pts h))

/-- The label space. -/
abbrev Lab : Type := LSet h

instance : CompactSpace (Lab h) :=
  isCompact_iff_compactSpace.mp isClosed_closure.isCompact

/-- The labels. -/
def lab : ℕ ↪ Lab h :=
  ⟨fun n ↦ ⟨pts h n, subset_closure (mem_range_self n)⟩, fun _ _ e ↦
    OnePoint.coe_injective (congrArg (fun p : Lab h ↦ p.val.1) e)⟩

theorem lab_val (n : ℕ) : (lab h n).val = ((n : OnePoint ℕ), seed h.D n) := rfl

/-- The remainder: points over `∞`. -/
def rem : Set (Lab h) := {x | x.val.1 = ∞}

theorem isClosed_rem : IsClosed (rem h) :=
  isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)

theorem lab_not_mem_rem (n : ℕ) : lab h n ∉ rem h :=
  OnePoint.coe_ne_infty n

theorem isOpen_fst_eq (n : ℕ) : IsOpen {p : OnePoint ℕ × Cube | p.1 = (n : OnePoint ℕ)} := by
  have : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
    rw [← image_singleton]
    exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _)
  exact this.preimage continuous_fst

theorem eq_lab_of_fst {x : Lab h} {n : ℕ} (hx : x.val.1 = (n : OnePoint ℕ)) :
    x = lab h n := by
  have hm : x.val ∈ closure (range (pts h) ∩ {p | p.1 = (n : OnePoint ℕ)}) :=
    (isOpen_fst_eq n).closure_inter ⟨x.property, hx⟩
  have hs : range (pts h) ∩ {p | p.1 = (n : OnePoint ℕ)} = {pts h n} := by
    ext p
    simp only [mem_inter_iff, mem_range, mem_ofPred_eq, mem_singleton_iff]
    constructor
    · rintro ⟨⟨m, rfl⟩, hm⟩
      rw [OnePoint.coe_injective hm]
    · rintro rfl
      exact ⟨⟨n, rfl⟩, rfl⟩
  rw [hs, closure_singleton] at hm
  exact Subtype.ext hm

theorem isOpen_singleton_lab (n : ℕ) : IsOpen ({lab h n} : Set (Lab h)) := by
  have : ({lab h n} : Set (Lab h)) =
      (fun x : Lab h ↦ x.val) ⁻¹' {p | p.1 = (n : OnePoint ℕ)} := by
    ext x
    simp only [mem_singleton_iff, mem_preimage, mem_ofPred_eq]
    exact ⟨fun hx ↦ hx ▸ rfl, eq_lab_of_fst h⟩
  rw [this]
  exact (isOpen_fst_eq n).preimage continuous_subtypeVal

theorem mem_rem_or_eq_lab (x : Lab h) : x ∈ rem h ∨ ∃ n, x = lab h n := by
  cases hx : x.val.1 with
  | infty => exact Or.inl hx
  | coe n => exact Or.inr ⟨n, eq_lab_of_fst h hx⟩

theorem isOpen_of_subset_compl_rem {S : Set (Lab h)} (hS : S ⊆ (rem h)ᶜ) : IsOpen S := by
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  rcases mem_rem_or_eq_lab h x with hr | ⟨n, rfl⟩
  · exact (hS hx hr).elim
  exact ⟨{lab h n}, singleton_subset_iff.2 hx, isOpen_singleton_lab h n, rfl⟩

theorem denseRange_lab : DenseRange (lab h) := by
  intro x
  have hx : x.val ∈ closure (Subtype.val '' range (lab h)) := by
    have : Subtype.val '' range (lab h) = range (pts h) := by
      rw [← range_comp]; rfl
    rw [this]
    exact x.property
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
  exact hx

theorem tendsto_coe_atTop :
    Tendsto (fun n : ℕ ↦ (n : OnePoint ℕ)) atTop (𝓝 (∞ : OnePoint ℕ)) := by
  have := OnePoint.tendsto_coe_infty (X := ℕ)
  rwa [Filter.coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop] at this

/-- Every point of the remainder is a cluster point of the labels. -/
theorem mapClusterPt_of_mem_rem {x : Lab h} (hx : x ∈ rem h) :
    MapClusterPt x atTop (lab h) := by
  rw [mapClusterPt_iff_frequently]
  intro U hU
  rw [frequently_atTop]
  intro N
  have hW : U ∩ (fun y : Lab h ↦ y.val.1) ⁻¹' ((↑) '' Iic N)ᶜ ∈ 𝓝 x := by
    refine inter_mem hU ((IsOpen.preimage (continuous_fst.comp continuous_subtypeVal)
      ((finite_Iic N).image _).isClosed.isOpen_compl).mem_nhds ?_)
    rintro ⟨m, -, hm⟩
    exact OnePoint.coe_ne_infty m (hm.trans hx)
  obtain ⟨_, ⟨m, rfl⟩, hy⟩ := (denseRange_lab h).inter_nhds_nonempty hW
  refine ⟨m, ?_, hy.1⟩
  by_contra hmN
  exact hy.2 ⟨m, mem_Iic.2 (not_le.1 hmN).le, rfl⟩

/-- Limits of labels with indices tending to infinity lie in the remainder. -/
theorem mem_rem_of_tendsto {ι : Type*} {l : Filter ι} [l.NeBot] {m : ι → ℕ} {x : Lab h}
    (hm : Tendsto m l atTop) (hx : Tendsto (fun i ↦ lab h (m i)) l (𝓝 x)) : x ∈ rem h := by
  have h1 : Tendsto (fun i ↦ (lab h (m i)).val.1) l (𝓝 x.val.1) :=
    ((continuous_fst.comp continuous_subtypeVal).tendsto x).comp hx
  exact tendsto_nhds_unique h1 (tendsto_coe_atTop.comp hm)

theorem snd_mem_KSet {x : Lab h} (hx : x ∈ rem h) : x.val.2 ∈ KSet h :=
  cluster h.D
    ((mapClusterPt_of_mem_rem h hx).continuousAt_comp
      (continuous_snd.comp continuous_subtypeVal).continuousAt)

theorem rem_inj {x y : Lab h} (hx : x ∈ rem h) (hy : y ∈ rem h)
    (he : x.val.2 = y.val.2) : x = y :=
  Subtype.ext (Prod.ext ((show x.val.1 = ∞ from hx).trans hy.symm) he)

/-- The label space is completely normal. -/
instance : CompletelyNormalSpace (Lab h) where
  completely_normal {A B} hAB hBA := by
    rw [← separatedNhds_iff_disjoint]
    let σ : Lab h → Cube := fun x ↦ x.val.2
    have hσ : Continuous σ := continuous_snd.comp continuous_subtypeVal
    have hcl (S : Set (Lab h)) : closure (σ '' S) = σ '' closure S :=
      hσ.isClosedMap.closure_image_eq_of_continuous hσ S
    have hsep {P Q : Set (Lab h)} (hPQ : Disjoint (closure P) Q) :
        Disjoint (closure (σ '' (P ∩ rem h))) (σ '' (Q ∩ rem h)) := by
      rw [hcl, disjoint_left]
      rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, he⟩
      have hare : a ∈ rem h := closure_minimal inter_subset_right (isClosed_rem h) ha
      have hab : b = a := rem_inj h hb.2 hare he
      exact disjoint_left.1 hPQ (closure_mono inter_subset_left ha) (hab ▸ hb.1)
    have hK {P : Set (Lab h)} : σ '' (P ∩ rem h) ⊆ KSet h :=
      image_subset_iff.2 fun x hx ↦ snd_mem_KSet h hx.2
    obtain ⟨U, V, hU, hV, hUV, hAU, hBV⟩ :=
      KSet_separate h hK hK (hsep hAB) (hsep hBA.symm).symm
    refine ⟨(σ ⁻¹' U \ closure B) ∪ (A \ rem h), (σ ⁻¹' V \ closure A) ∪ (B \ rem h),
      ((hU.preimage hσ).sdiff isClosed_closure).union
        (isOpen_of_subset_compl_rem h fun _ hx ↦ hx.2),
      ((hV.preimage hσ).sdiff isClosed_closure).union
        (isOpen_of_subset_compl_rem h fun _ hx ↦ hx.2), ?_, ?_, ?_⟩
    · intro x hx
      by_cases hr : x ∈ rem h
      · exact Or.inl ⟨hAU ⟨x, ⟨hx, hr⟩, rfl⟩, fun hc ↦ disjoint_left.1 hBA hx hc⟩
      · exact Or.inr ⟨hx, hr⟩
    · intro x hx
      by_cases hr : x ∈ rem h
      · exact Or.inl ⟨hBV ⟨x, ⟨hx, hr⟩, rfl⟩, fun hc ↦ disjoint_left.1 hAB hc hx⟩
      · exact Or.inr ⟨hx, hr⟩
    rw [disjoint_left]
    rintro x (⟨hxU, hxB⟩ | ⟨hxA, -⟩) (⟨hxV, hxA'⟩ | ⟨hxB', -⟩)
    · exact disjoint_left.1 hUV hxU hxV
    · exact hxB (subset_closure hxB')
    · exact hxA' (subset_closure hxA)
    · exact disjoint_left.1 (hAB.mono_left subset_closure) hxA hxB'

/-- Consecutive labels become close. -/
theorem lab_slow {ι : Type*} {l : Filter ι} {m : ι → ℕ} {x : Lab h}
    (hm : Tendsto m l atTop) (hx : Tendsto (fun i ↦ lab h (m i)) l (𝓝 x)) :
    Tendsto (fun i ↦ lab h (m i + 1)) l (𝓝 x) := by
  rcases l.eq_or_neBot with rfl | hl
  · exact tendsto_bot
  have hxr : x ∈ rem h := mem_rem_of_tendsto h hm hx
  rw [tendsto_subtype_rng] at hx ⊢
  have hx2 : Tendsto (fun i ↦ seed h.D (m i)) l (𝓝 x.val.2) :=
    (continuous_snd.tendsto _).comp hx
  refine Tendsto.prodMk_nhds ?_ (tendsto_pi_nhds.2 fun γ ↦ ?_)
  · change Tendsto (fun i ↦ ((m i + 1 : ℕ) : OnePoint ℕ)) l (𝓝 x.val.1)
    rw [show x.val.1 = ∞ from hxr]
    exact tendsto_coe_atTop.comp (tendsto_atTop_mono (fun i ↦ Nat.le_succ (m i)) hm)
  have hu := tendsto_pi_nhds.mp hx2 γ
  have hd := Tendsto.comp (seed_gentle h.D γ) hm
  have ht := hd.add (tendsto_iff_dist_tendsto_zero.mp hu)
  rw [zero_add] at ht
  exact tendsto_iff_dist_tendsto_zero.mpr (squeeze_zero (fun i ↦ dist_nonneg)
    (fun i ↦ dist_triangle _ (seed h.D (m i) γ) _) ht)

/-- The label space has no nontrivial convergent sequence. -/
instance : SequentiallyDiscreteSpace (Lab h) where
  eventually_eq_of_tendsto u x hu := by
    classical
    rcases mem_rem_or_eq_lab h x with hx | ⟨n, rfl⟩
    swap
    · exact hu.eventually ((isOpen_singleton_lab h n).mem_nhds rfl)
    have hsnd : Tendsto (fun k ↦ (u k).val.2) atTop (𝓝 x.val.2) :=
      ((continuous_snd.comp continuous_subtypeVal).tendsto x).comp hu
    have hfin : ∀ᶠ k in atTop, u k ∈ rem h := by
      by_contra hP
      rw [not_eventually] at hP
      let P := {k | u k ∉ rem h}
      have : (atTop ⊓ 𝓟 P).NeBot := frequently_iff_neBot.1 hP
      have hnk : ∀ k, ∃ n, k ∈ P → u k = lab h n := fun k ↦ by
        rcases mem_rem_or_eq_lab h (u k) with hr | ⟨n, hn⟩
        · exact ⟨0, fun hk ↦ (hk hr).elim⟩
        · exact ⟨n, fun _ ↦ hn⟩
      choose nk hnk using hnk
      have hfst : Tendsto (fun k ↦ (u k).val.1) atTop (𝓝 (∞ : OnePoint ℕ)) := by
        have := ((continuous_fst.comp continuous_subtypeVal).tendsto x).comp hu
        rw [comp_apply, show x.val.1 = ∞ from hx] at this
        exact this
      have hbig : ∀ N : ℕ, ∀ᶠ k in atTop ⊓ 𝓟 P, N < nk k := by
        intro N
        have hO : ((↑) '' Iic N : Set (OnePoint ℕ))ᶜ ∈ 𝓝 (∞ : OnePoint ℕ) :=
          ((finite_Iic N).image _).isClosed.isOpen_compl.mem_nhds
            (by rintro ⟨m, -, hm⟩; exact OnePoint.coe_ne_infty m hm)
        filter_upwards [mem_inf_of_left (hfst hO), mem_inf_of_right (mem_principal_self P)]
          with k hk hkP
        by_contra hle
        apply hk
        change (u k).val.1 ∈ _
        rw [hnk k hkP]
        exact ⟨nk k, mem_Iic.2 (not_lt.1 hle), rfl⟩
      have hA : (nk '' P).Infinite := by
        refine infinite_of_not_bddAbove ?_
        rintro ⟨N, hN⟩
        obtain ⟨k, hk, hkP⟩ := ((hbig N).and (mem_inf_of_right (mem_principal_self P))).exists
        exact (hN ⟨k, hkP, rfl⟩).not_gt hk
      apply h.diverges hA x.val.2
      intro W hW
      obtain ⟨K0, hK0⟩ := eventually_atTop.1 (hsnd hW)
      have hev : ∀ᶠ n in atTop ⊓ 𝓟 (nk '' P), (Finset.range K0).sup nk < n ∧ n ∈ nk '' P :=
        Eventually.and (show ∀ᶠ n in atTop ⊓ 𝓟 (nk '' P), (Finset.range K0).sup nk < n from
          mem_inf_of_left (eventually_gt_atTop _)) (mem_inf_of_right (mem_principal_self _))
      rw [mem_map]
      filter_upwards [hev] with n ⟨hMn, k, hkP, hkn⟩
      have hk : K0 ≤ k := by
        by_contra hlt
        exact (Finset.le_sup (f := nk) (Finset.mem_range.2 (not_le.1 hlt))).not_gt
          (hkn ▸ hMn)
      have hmem : (u k).val.2 ∈ W := hK0 k hk
      rw [hnk k hkP, lab_val, hkn] at hmem
      exact hmem
    let v : ℕ → KSet h := fun k ↦
      if hk : u k ∈ rem h then ⟨(u k).val.2, snd_mem_KSet h hk⟩ else ⟨x.val.2, snd_mem_KSet h hx⟩
    have hv : Tendsto v atTop (𝓝 ⟨x.val.2, snd_mem_KSet h hx⟩) := by
      rw [tendsto_subtype_rng]
      refine hsnd.congr' ?_
      filter_upwards [hfin] with k hk
      rw [show v k = ⟨(u k).val.2, snd_mem_KSet h hk⟩ from dite_eq_left hk]
    filter_upwards [(KSet_sequentiallyDiscrete h).eventually_eq_of_tendsto v _ hv, hfin]
      with k hk hkr
    have he := congrArg Subtype.val hk
    rw [show v k = ⟨(u k).val.2, snd_mem_KSet h hkr⟩ from dite_eq_left hkr] at he
    exact rem_inj h hkr hx he

/-- The remainder is connected: the labels move slowly, so they cannot pass infinitely often
between two disjoint closed pieces. -/
theorem isPreconnected_rem : IsPreconnected (rem h) := by
  rw [isPreconnected_closed_iff]
  intro t t' ht ht' hcov hne hne'
  by_contra hdis
  have hP : IsClosed (rem h ∩ t) := (isClosed_rem h).inter ht
  have hQ : IsClosed (rem h ∩ t') := (isClosed_rem h).inter ht'
  have hPQ : rem h ∩ t ⊆ (rem h ∩ t')ᶜ := fun x hxP hxQ ↦ hdis ⟨x, hxP.1, hxP.2, hxQ.2⟩
  obtain ⟨U, hUo, hPU, hUQ⟩ := normal_exists_closure_subset hP hQ.isOpen_compl hPQ
  obtain ⟨p, hp⟩ := hne
  obtain ⟨q, hq⟩ := hne'
  have hin : ∃ᶠ n in atTop, lab h n ∈ U :=
    mapClusterPt_iff_frequently.1 (mapClusterPt_of_mem_rem h hp.1) U (hUo.mem_nhds (hPU hp))
  have hout : ∃ᶠ n in atTop, lab h n ∉ U :=
    (mapClusterPt_iff_frequently.1 (mapClusterPt_of_mem_rem h hq.1) _
      (isClosed_closure.isOpen_compl.mem_nhds fun hc ↦ hUQ hc hq)).mono
      fun _ hn h' ↦ hn (subset_closure h')
  have htr : ∃ᶠ n in atTop, lab h n ∈ U ∧ lab h (n + 1) ∉ U := by
    classical
    rw [frequently_atTop] at hin hout ⊢
    intro N
    obtain ⟨n0, hn0, hn0U⟩ := hin N
    obtain ⟨n1, hn1, hn1U⟩ := hout n0
    have hlt : n0 < n1 := lt_of_le_of_ne hn1 fun e ↦ hn1U (e ▸ hn0U)
    have hex : ∃ j, lab h (n0 + j + 1) ∉ U :=
      ⟨n1 - n0 - 1, by rwa [show n0 + (n1 - n0 - 1) + 1 = n1 by omega]⟩
    have hj' : lab h (n0 + Nat.find hex) ∈ U := by
      rcases Nat.eq_zero_or_pos (Nat.find hex) with h0 | hpos
      · rwa [h0, add_zero]
      · have := Nat.find_min hex (show Nat.find hex - 1 < Nat.find hex by omega)
        rw [not_not, show n0 + (Nat.find hex - 1) + 1 = n0 + Nat.find hex by omega] at this
        exact this
    exact ⟨n0 + Nat.find hex, by omega, hj', Nat.find_spec hex⟩
  let T := {n | lab h n ∈ U ∧ lab h (n + 1) ∉ U}
  have : (atTop ⊓ 𝓟 T).NeBot := frequently_iff_neBot.1 htr
  obtain ⟨z, hz⟩ := exists_clusterPt_of_compactSpace (map (lab h) (atTop ⊓ 𝓟 T))
  obtain ⟨𝒰, h𝒰le, h𝒰⟩ := mapClusterPt_iff_ultrafilter.1 hz
  have hm : Tendsto id (𝒰 : Filter ℕ) atTop := h𝒰le.trans inf_le_left
  have hT : ∀ᶠ n in (𝒰 : Filter ℕ), n ∈ T := h𝒰le (mem_inf_of_right (mem_principal_self T))
  have hzr : z ∈ rem h := mem_rem_of_tendsto h hm h𝒰
  have hzU : z ∈ closure U := mem_closure_of_tendsto h𝒰 (hT.mono fun _ hn ↦ hn.1)
  have hzP : z ∈ U := by
    rcases hcov hzr with hzt | hzt'
    · exact hPU ⟨hzr, hzt⟩
    · exact (hUQ hzU ⟨hzr, hzt'⟩).elim
  have h1 : ∀ᶠ n in (𝒰 : Filter ℕ), lab h (n + 1) ∈ U :=
    lab_slow h hm h𝒰 (hUo.mem_nhds hzP)
  obtain ⟨n, hn1, hn2⟩ := (h1.and hT).exists
  exact hn2.2 hn1

/-- The remainder has two distinct points. -/
theorem exists_two_rem : ∃ l ∈ rem h, ∃ r ∈ rem h, l ≠ r := by
  obtain ⟨z, hz⟩ := exists_clusterPt_of_compactSpace (map (lab h) atTop)
  obtain ⟨𝒰, h𝒰le, h𝒰⟩ := mapClusterPt_iff_ultrafilter.1 hz
  have hzr : z ∈ rem h := mem_rem_of_tendsto h (m := id) h𝒰le h𝒰
  by_contra hall
  push Not at hall
  have hlim : Tendsto (lab h) atTop (𝓝 z) := tendsto_nhds_of_unique_mapClusterPt fun y hy ↦ by
    obtain ⟨𝒱, h𝒱le, h𝒱⟩ := mapClusterPt_iff_ultrafilter.1 hy
    exact hall y (mem_rem_of_tendsto h (m := id) h𝒱le h𝒱) z hzr
  apply h.diverges infinite_univ z.val.2
  rw [principal_univ, inf_top_eq]
  exact ((continuous_snd.comp continuous_subtypeVal).tendsto z).comp hlim

/-- The remainder is not covered by two of its points. -/
theorem exists_rem_ne {l r : Lab h} (hl : l ∈ rem h) (hr : r ∈ rem h) (hlr : l ≠ r) :
    ∃ x ∈ rem h, x ≠ l ∧ x ≠ r := by
  by_contra hno
  push Not at hno
  obtain ⟨x, -, hx1, hx2⟩ := isPreconnected_closed_iff.1 (isPreconnected_rem h) {l} {r}
    isClosed_singleton isClosed_singleton (fun x hx ↦ by
      by_cases hxl : x = l
      · exact Or.inl hxl
      · exact Or.inr (hno x hx hxl)) ⟨l, hl, rfl⟩ ⟨r, hr, rfl⟩
  exact hlr ((mem_singleton_iff.1 hx1).symm.trans hx2)

end TopologyByExample.IntervalSplitting.Slow
