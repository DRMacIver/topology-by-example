/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchPair
public import TopologyByExample.Theorems.KCSquare

/-!
# Finite branch covers of compact sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BranchPair

open Space

private theorem away {a b : Branch} (h : a ≠ b) :
    ∀ᶠ n in atTop, «prefix» a n ≠ «prefix» b n := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  exact (eventually_gt_atTop i).mono fun n hn he ↦
    hi (List.map_inj_left.mp he i (List.mem_range.mpr hn))

private theorem local_cover {K : Set Space} (hk : IsCompact K) (b : Branch) :
    ∃ k : ℕ, ∀ c : Branch, (∀ i < k, c i = b i) →
      ∀ n ≥ k, dot («prefix» c n) ∈ K → «prefix» c n = «prefix» b n := by
  by_contra! h
  choose c hc n hn hm he using h
  let f (i : ℕ) := dot («prefix» (c i) (n i))
  have hi : (range f).Infinite := by
    intro hf
    let depth : Space → ℕ
      | dot s => s.length
      | _ => 0
    obtain ⟨N, hN⟩ := (hf.image depth).bddAbove
    have hle : n (N+1) ≤ N := by
      simpa [depth, f] using hN (mem_image_of_mem depth (mem_range_self (f := f) (N+1)))
    exact (Nat.not_succ_le_self N) ((hn _).trans hle)
  have avoid (a : Branch) : ∀ᶠ m in atTop, dot («prefix» a m) ∉ range f := by
    by_cases ha : a = b
    · subst a
      refine Eventually.of_forall fun m ↦ ?_
      rintro ⟨i, h⟩
      have eq := dot.inj h
      have len : n i = m := by simpa using congrArg List.length eq
      exact he i (len.symm ▸ eq)
    obtain ⟨k, hk'⟩ := Function.ne_iff.mp ha
    obtain ⟨M, hM⟩ := ((finite_Iic k).image n).bddAbove
    filter_upwards [eventually_gt_atTop k, eventually_gt_atTop M] with m hkm hmm
    rintro ⟨i, h⟩
    have eq := dot.inj h
    have len : n i = m := by simpa using congrArg List.length eq
    have hki : k < i := by
      by_contra! hle
      exact hmm.not_ge (len ▸ hM (mem_image_of_mem n hle))
    have eq' : «prefix» (c i) m = «prefix» a m := by rwa [len] at eq
    exact hk' ((List.map_inj_left.mp eq' k (List.mem_range.mpr hkm)).symm.trans (hc i k hki))
  have ho : IsOpen (range f)ᶜ := ⟨fun _ a _ ↦ avoid a, fun _ a _ ↦ avoid a⟩
  obtain ⟨x, _, hx⟩ := hi.exists_accPt_of_subset_isCompact hk (range_subset_iff.mpr hm)
  have hx' : x ∈ range f := (isOpen_compl_iff.mp ho).closure_subset (hx.clusterPt.mem_closure)
  obtain ⟨i, rfl⟩ := hx'
  obtain ⟨y, ⟨hy, _⟩, hne⟩ := accPt_iff_nhds.mp hx _ ((open_dot _).mem_nhds rfl)
  exact hne hy

/-- A compact set meets infinitely many initial segments on only finitely many branches. -/
theorem finite_cover {K : Set Space} (hk : IsCompact K) :
    ∃ S : Finset Branch, ∀ b : Branch, ∀ᶠ n in atTop, dot («prefix» b n) ∈ K → b ∈ S := by
  choose k h using local_cover hk
  let U (b : Branch) := ⋂ i ∈ Iio (k b), {c : Branch | c i = b i}
  have ho (b : Branch) : IsOpen (U b) := (finite_Iio _).isOpen_biInter fun i _ ↦
    (isOpen_discrete ({b i} : Set Bool)).preimage
      (show Continuous (fun c : Branch ↦ c i) from continuous_apply i)
  have hc : univ ⊆ ⋃ b, U b := fun b _ ↦ mem_iUnion.mpr ⟨b, mem_iInter₂.mpr fun _ _ ↦ rfl⟩
  obtain ⟨S, hs⟩ := isCompact_univ.elim_finite_subcover U ho hc
  refine ⟨S, fun b ↦ ?_⟩
  obtain ⟨a, ha, hb⟩ := mem_iUnion₂.mp (hs (mem_univ b))
  by_cases he : b = a
  · exact Eventually.of_forall fun _ _ ↦ he.symm ▸ ha
  filter_upwards [eventually_ge_atTop (k a), away he] with n hn hne hK
  exact (hne (h a b (fun i hi ↦ mem_iInter₂.mp hb i hi) n hn hK)).elim

private theorem split_limits {D : Set Space} (hk : IsCompact D)
    (_hl : left ∈ D) (hr : right ∈ D) :
    ∃ U V : Set Space, IsOpen U ∧ IsOpen V ∧ left ∈ U ∧ right ∈ V ∧
      ∀ x ∈ D, x ∈ U → x ∉ V := by
  obtain ⟨S, hs⟩ := finite_cover hk
  let A : Set Space := insert left {x | ∃ b ∈ S, Left b ∧ ∃ n, x = dot («prefix» b n)}
  have ha : left ∈ A := Or.inl rfl
  have hb : right ∉ A := by simp [A]
  refine ⟨A ∪ Dᶜ, Aᶜ, ⟨?_, fun h ↦ (h.elim hb (fun e ↦ e hr)).elim⟩,
    ⟨fun h ↦ (h ha).elim, ?_⟩, Or.inl ha, hb, ?_⟩
  · intro _ b h
    exact (hs b).mono fun n hn ↦ or_iff_not_imp_right.mpr fun hd ↦
      Or.inr ⟨b, hn (not_not.mp hd), h, n, rfl⟩
  · intro _ b h
    have he : ∀ᶠ n in atTop, ∀ c ∈ S, Left c → «prefix» b n ≠ «prefix» c n := by
      refine (eventually_all_finite S.finite_toSet).mpr fun c _ ↦ ?_
      by_cases hc : Left c
      · exact (away (show b ≠ c from fun e ↦ h (e.symm ▸ hc))).mono fun _ hn _ ↦ hn
      exact Eventually.of_forall fun _ hlc ↦ (hc hlc).elim
    refine he.mono fun n hn hx ↦ ?_
    rcases hx with h' | ⟨c, hc, hcl, m, hm⟩
    · cases h'
    have heq := dot.inj hm
    have hnm : n = m := by simpa using congrArg List.length heq
    subst m
    exact hn c hc hcl heq
  · exact fun _ hd hu hv ↦ hv (hu.resolve_right (not_not.mpr hd))

private theorem sep_dot (s : List Bool) : IsClosed ({dot s} : Set Space) := by
  have ht (b : Branch) : ∀ᶠ n in atTop, dot («prefix» b n) ∉ ({dot s} : Set Space) :=
    (eventually_gt_atTop s.length).mono fun n hn h ↦ hn.ne' (by
      simpa using congrArg List.length (dot.inj h))
  exact isOpen_compl_iff.mp ⟨fun _ b _ ↦ ht b, fun _ b _ ↦ ht b⟩

private theorem hausdorff {D : Set Space} (hk : IsCompact D) (hl : left ∈ D) (hr : right ∈ D) :
    T2Space D := by
  obtain ⟨U, V, hu, hv, hul, hvr, hd⟩ := split_limits hk hl hr
  constructor
  rintro ⟨x, hx⟩ ⟨y, hy⟩ hne
  have hn : x ≠ y := fun h ↦ hne (Subtype.ext h)
  suffices ∃ A B : Set Space, IsOpen A ∧ IsOpen B ∧ x ∈ A ∧ y ∈ B ∧
      ∀ z ∈ D, z ∈ A → z ∉ B by
    obtain ⟨A, B, ha, hb, hxa, hyb, hab⟩ := this
    exact ⟨_, _, ha.preimage continuous_subtypeVal, hb.preimage continuous_subtypeVal,
      hxa, hyb, disjoint_left.mpr fun z ↦ hab z z.property⟩
  cases x with
  | dot s => exact ⟨_, _, open_dot s, (sep_dot s).isOpen_compl, rfl, Ne.symm hn,
      fun _ _ he h ↦ h he⟩
  | _ =>
    cases y with
    | dot s => exact ⟨_, _, (sep_dot s).isOpen_compl, open_dot s, hn, rfl,
        fun _ _ h he ↦ h he⟩
    | _ => first
      | exact (hn rfl).elim
      | exact ⟨U, V, hu, hv, hul, hvr, hd⟩
      | exact ⟨V, U, hv, hu, hvr, hul, fun z hz h h' ↦ hd z hz h' h⟩

instance : KCSquare Space := by
  refine kcSquare_iff.mpr fun K hk ↦ ?_
  let D := insert left (insert right K)
  have hl : left ∈ D := Or.inl rfl
  have hr : right ∈ D := Or.inr (Or.inl rfl)
  have hs : K ⊆ D := fun _ h ↦ Or.inr (Or.inr h)
  have : T2Space D := hausdorff (hk.insert right |>.insert left) hl hr
  have hc : IsClosed D := isOpen_compl_iff.mp ⟨fun h ↦ (h hl).elim, fun h ↦ (h hr).elim⟩
  have he := hc.isClosedEmbedding_subtypeVal
  have hsub : K ⊆ range (Subtype.val : D → Space) := by simpa using hs
  refine ⟨(he.isClosed_iff_preimage_isClosed hsub).mpr ?_, ?_⟩
  · apply IsCompact.isClosed
    rwa [he.isEmbedding.isCompact_iff, image_preimage_eq_of_subset hsub]
  exact (Topology.IsEmbedding.inclusion hs).t2Space

end TopologyByExample.BranchPair
