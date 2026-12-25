/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
import TopologyByExample.Theorems.DeLaVega.GdeltaDensity
import TopologyByExample.Theorems.LayeredPairingExistence
import TopologyByExample.Theorems.LeafBundle016
import TopologyByExample.Axioms.ProperForcingAxiom

/-!
# Open and closed images of compact weakly first countable spaces under CH

Let `f` be an open continuous map from a compact Hausdorff weakly first countable space `X` onto a
Hausdorff space `Y`. If every fibre `P` has a point that is a `G_δ`-point of `P`, then the images
of the weak neighbourhoods of these points form a weak base of `Y`. The continuum hypothesis gives
such points: by a lemma of I. Juhász a compact Hausdorff sequential space has a nonempty closed
`G_δ`-subset `H` in the closure of a countable set. Then `H` has at most `𝔠 = ℵ₁` points, so by the
theorem of Čech and Pospíšil some point of `H` has countable character in `H`.

This gives one direction of a question in the survey of C. Liu and Y. Tanaka in *Open Problems in
Topology II*: a positive answer is consistent with ZFC.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.OpenClosedWeakBases

open GeneralAndOrdered

variable {X : Type} [TopologicalSpace X]

/-! ### Points of countable character in sequential compacta -/

private theorem countablyTight [SequentialSpace X] : CountablyTightSpace X where
  out A x hx := by
    let B : Set X := ⋃ (C : Set X) (_ : C ⊆ A ∧ C.Countable), closure C
    have hB : IsSeqClosed B := by
      intro u y hu hy
      have h (n : ℕ) : ∃ C : Set X, C ⊆ A ∧ C.Countable ∧ u n ∈ closure C := by
        obtain ⟨C, ⟨hCA, hC⟩, huC⟩ := mem_iUnion₂.mp (hu n)
        exact ⟨C, hCA, hC, huC⟩
      choose C hCA hC huC using h
      refine mem_iUnion₂.mpr ⟨⋃ n, C n, ⟨iUnion_subset hCA, countable_iUnion hC⟩, ?_⟩
      exact isClosed_closure.mem_of_tendsto hy
        (Eventually.of_forall fun n ↦ closure_mono (subset_iUnion C n) (huC n))
    have hAB : A ⊆ B := fun a ha ↦ mem_iUnion₂.mpr
      ⟨{a}, ⟨singleton_subset_iff.mpr ha, countable_singleton a⟩, subset_closure rfl⟩
    obtain ⟨C, ⟨hCA, hC⟩, hxC⟩ := mem_iUnion₂.mp (closure_minimal hAB hB.isClosed hx)
    exact ⟨C, hCA, hC, hxC⟩

private theorem mk_closure_le [T2Space X] [SequentialSpace X] {S : Set X} (hS : S.Countable) :
    #(closure S) ≤ 𝔠 := by
  classical
  let T (_ : Unit) (u : ℕ → X) : X := if h : ∃ x, Tendsto u atTop (𝓝 x) then h.choose else u 0
  obtain ⟨B, hSB, hB, hT⟩ := exists_closed_under_operations T
    (by rw [mk_unit]; exact one_le_aleph0.trans aleph0_le_continuum)
    ((mk_le_aleph0_iff.mpr hS.to_subtype).trans aleph0_le_continuum)
  have hc : IsSeqClosed B := by
    intro u x hu hx
    have h1 : ∃ x, Tendsto u atTop (𝓝 x) := ⟨x, hx⟩
    have h2 : T () u = h1.choose := dite_eq_left h1
    have h3 := hT () u hu
    rwa [h2, tendsto_nhds_unique h1.choose_spec hx] at h3
  exact (mk_le_mk_of_subset (closure_minimal hSB hc.isClosed)).trans hB

/-- Under CH a nonempty compact Hausdorff sequential space has a `G_δ`-point. -/
private theorem exists_point (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) [CompactSpace X] [T2Space X]
    [SequentialSpace X] [Nonempty X] : ∃ x : X, IsGδ {x} := by
  have := countablyTight (X := X)
  obtain ⟨H, hHc, hHδ, hHn, S, hS, hHS⟩ :=
    Solutions.TbeOp0080.exists_isClosed_isGδ_subset_closure_countable (X := X)
  have := hHn.to_subtype
  have := isCompact_iff_compactSpace.mp hHc.isCompact
  have hz : ∃ z : H, (𝓝 z).IsCountablyGenerated := by
    by_contra! h
    refine (cantor (ℵ₁ : Cardinal.{0})).not_ge ?_
    refine (CardinalFunctions.two_power_le_cardinal_of_le_localCharacter (X := H)
      aleph0_lt_aleph_one.le fun z ↦ ?_).trans
        (((mk_le_mk_of_subset hHS).trans (mk_closure_le hS)).trans hCH.le)
    refine aleph_one_le_iff.mpr (lt_of_not_ge fun hy ↦ h z ?_)
    exact (CompactHausdorff.localCharacter_le_aleph0_iff_isCountablyGenerated z).mp hy
  obtain ⟨z, hz⟩ := hz
  obtain ⟨U, hU, hUb⟩ := (nhds_basis_opens z).exists_antitone_subbasis
  choose O hO hOU using fun n ↦ isOpen_induced_iff.mp (hU n).2
  refine ⟨z.val, ?_⟩
  have h1 : {z.val} = H ∩ ⋂ n, O n := by
    refine Subset.antisymm ?_ fun x hx ↦ ?_
    · rintro _ rfl
      refine ⟨z.property, mem_iInter.mpr fun n ↦ ?_⟩
      have := (hU n).1
      rwa [← hOU n] at this
    · by_contra hxz
      have h2 : ({⟨x, hx.1⟩}ᶜ : Set H) ∈ 𝓝 z :=
        isOpen_compl_singleton.mem_nhds fun h ↦ hxz (congrArg Subtype.val h).symm
      obtain ⟨n, -, hn⟩ := hUb.toHasBasis.mem_iff.mp h2
      have h3 : (⟨x, hx.1⟩ : H) ∈ U n := by
        rw [← hOU n]
        exact mem_iInter.mp hx.2 n
      exact hn h3 rfl
  rw [h1]
  exact hHδ.inter (IsGδ.iInter fun n ↦ (hO n).isGδ)

/-! ### Weak bases -/

variable {ℬ : X → Set (Set X)}

private theorem sequentialSpace (hℬ : IsWeakBase ℬ) (hc : ∀ x, (ℬ x).Countable) :
    SequentialSpace X := by
  refine ⟨fun A hA ↦ isOpen_compl_iff.mp ((hℬ.2 _).mpr fun x hx ↦ ?_)⟩
  by_contra! h
  obtain ⟨e, he⟩ := (hc x).exists_eq_range (hℬ.1 x).1
  have hstep (V W : ℬ x) : ∃ U : ℬ x, U.val ⊆ V.val ∩ W.val := by
    obtain ⟨U, hU, h1⟩ := (hℬ.1 x).2.2 V V.property W W.property
    exact ⟨⟨U, hU⟩, h1⟩
  choose m hm using hstep
  let e' (n : ℕ) : ℬ x := ⟨e n, he.ge (mem_range_self n)⟩
  let W (n : ℕ) : ℬ x := Nat.rec (e' 0) (fun n V ↦ m V (e' (n + 1))) n
  have hW (n : ℕ) : W (n + 1) = m (W n) (e' (n + 1)) := rfl
  have hWa : Antitone fun n ↦ (W n).val := antitone_nat_of_succ_le fun n ↦ by
    rw [hW]
    exact (hm _ _).trans inter_subset_left
  have hWe (n : ℕ) : (W n).val ⊆ e n := by
    cases n with
    | zero => exact subset_rfl
    | succ n =>
      rw [hW]
      exact (hm _ _).trans inter_subset_right
  choose a haW haA using fun n ↦ not_subset.mp (h _ (W n).property)
  refine hx (hA (fun n ↦ not_notMem.mp (haA n)) (tendsto_nhds.mpr fun U hU hxU ↦ ?_))
  obtain ⟨V, hV, hVU⟩ := (hℬ.2 U).mp hU x hxU
  obtain ⟨n, rfl⟩ := he.le hV
  filter_upwards [eventually_ge_atTop n] with k hk
  exact hVU (hWe n (hWa hk (haW k)))

/-- A set that misses a weak neighbourhood of `p` is closed if adding `p` makes it closed. -/
private theorem isClosed_of_insert (hℬ : IsWeakBase ℬ) {p : X} {W : Set X} (hW : W ∈ ℬ p)
    {S : Set X} (hWS : ∀ x ∈ W, x ∉ S) (hS : IsClosed (insert p S)) : IsClosed S := by
  refine isOpen_compl_iff.mp ((hℬ.2 _).mpr fun x hx ↦ ?_)
  by_cases hxp : x = p
  · exact hxp ▸ ⟨W, hW, hWS⟩
  · obtain ⟨V, hV, h⟩ := (hℬ.2 _).mp hS.isOpen_compl x fun h ↦ h.elim hxp hx
    exact ⟨V, hV, fun y hy hyS ↦ h hy (.inr hyS)⟩

/-- Weak neighbourhoods of a `G_δ`-point `p` of a closed set `P` meet a disjoint set `G` that has
`p` in its closure if `G ∪ P` is closed. -/
private theorem exists_mem_weak [CompactSpace X] [T2Space X] (hℬ : IsWeakBase ℬ) {P G : Set X}
    (hGP : IsClosed (G ∪ P)) (hd : Disjoint G P) {p : X} (hpP : p ∈ P) (hpG : p ∈ closure G)
    {O : ℕ → Set X} (hO : ∀ n, IsOpen (O n)) (hOP : P ∩ ⋂ n, O n = {p}) {W : Set X}
    (hW : W ∈ ℬ p) : ∃ x ∈ W, x ∈ G := by
  by_contra! hWG
  have hpO (n : ℕ) : p ∈ O n := mem_iInter.mp (hOP.ge rfl).2 n
  have hpG' : p ∉ G := fun h ↦ disjoint_left.mp hd h hpP
  let Q := {U : Set X // IsOpen U ∧ p ∈ U}
  have hstep (n : ℕ) (U : Q) : ∃ V : Q, closure V.val ⊆ U.val ∩ O n := by
    obtain ⟨C, hC, hCc, hCU⟩ := exists_mem_nhds_isClosed_subset
      ((U.property.1.inter (hO n)).mem_nhds ⟨U.property.2, hpO n⟩)
    exact ⟨⟨interior C, isOpen_interior, mem_interior_iff_mem_nhds.mpr hC⟩,
      (closure_minimal interior_subset hCc).trans hCU⟩
  choose s hs using hstep
  let U (n : ℕ) : Q := Nat.rec ⟨univ, isOpen_univ, trivial⟩ s n
  have hU (n : ℕ) : U (n + 1) = s n (U n) := rfl
  have hUs (n : ℕ) : closure (U (n + 1)).val ⊆ (U n).val ∩ O n := by
    rw [hU]
    exact hs n _
  have hUa : Antitone fun n ↦ (U n).val := antitone_nat_of_succ_le fun n ↦
    subset_closure.trans ((hUs n).trans inter_subset_left)
  let T : Set X := ⋂ n, closure (U n).val
  have hT : IsClosed T := isClosed_iInter fun n ↦ isClosed_closure
  have hTP {x : X} (hxT : x ∈ T) (hxP : x ∈ P) : x = p :=
    hOP.le ⟨hxP, mem_iInter.mpr fun n ↦ (hUs n (mem_iInter.mp hxT (n + 1))).2⟩
  have hpT : p ∈ T := mem_iInter.mpr fun n ↦ subset_closure (U n).property.2
  -- `p` is not in the closure of `G ∩ T`
  have h1 : IsClosed (G ∩ T) := by
    refine isClosed_of_insert hℬ hW (fun x hx h ↦ hWG x hx h.1) ?_
    rw [show insert p (G ∩ T) = (G ∪ P) ∩ T from Subset.antisymm
      (insert_subset ⟨.inr hpP, hpT⟩ (inter_subset_inter_left _ subset_union_left))
      (fun x hx ↦ hx.1.elim (fun h ↦ .inr ⟨h, hx.2⟩) fun h ↦ .inl (hTP hx.2 h))]
    exact hGP.inter hT
  obtain ⟨V, hV, hVc, hVT⟩ := exists_mem_nhds_isClosed_subset
    (h1.isOpen_compl.mem_nhds fun h ↦ hpG' h.1)
  -- points of `G` that converge to `p`
  have hx (n : ℕ) : ∃ x ∈ G, x ∈ V ∧ x ∈ (U n).val := by
    obtain ⟨x, hx, hxG⟩ := mem_closure_iff_nhds.mp hpG _
      (inter_mem hV ((U n).property.1.mem_nhds (U n).property.2))
    exact ⟨x, hxG, hx⟩
  choose x hxG hxV hxU using hx
  have hlim : Tendsto x atTop (𝓝 p) := by
    refine isCompact_univ.tendsto_nhds_of_unique_mapClusterPt (univ_mem' fun _ ↦ trivial)
      fun q _ hq ↦ ?_
    have hmem {C : Set X} (hC : IsClosed C) (h : ∀ᶠ n in atTop, x n ∈ C) : q ∈ C :=
      hC.mem_of_mapClusterPt hq h
    have hqT : q ∈ T := mem_iInter.mpr fun n ↦ hmem isClosed_closure (by
      filter_upwards [eventually_ge_atTop n] with k hk
      exact subset_closure (hUa hk (hxU k)))
    rcases hmem hGP (Eventually.of_forall fun n ↦ (.inl (hxG n) : x n ∈ G ∪ P)) with h | h
    · exact (hVT (hmem hVc (Eventually.of_forall hxV)) ⟨h, hqT⟩).elim
    · exact hTP hqT h
  have h2 : IsClosed (range x) := isClosed_of_insert hℬ hW
    (fun y hy h ↦ by obtain ⟨n, rfl⟩ := h; exact hWG _ hy (hxG n))
    hlim.isCompact_insert_range.isClosed
  obtain ⟨n, hn⟩ := h2.mem_of_tendsto hlim (Eventually.of_forall fun n ↦ mem_range_self n)
  exact hpG' (hn ▸ hxG n)

/-- **TBE-OP-4724 under CH.** Hausdorff images of compact weakly first countable spaces under open
and closed continuous maps are weakly first countable. -/
public theorem op4724_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    LiuTanakaOpenClosedImageCompactWeaklyFirstCountable := by
  intro X Y _ _ _ _ _ ⟨ℬ, hℬ, hc⟩ f hf hfo _ hfs
  have hseq := sequentialSpace hℬ hc
  -- a `G_δ`-point in each fibre
  have hp (y : Y) : ∃ p, f p = y ∧ ∃ O : ℕ → Set X, (∀ n, IsOpen (O n)) ∧
      f ⁻¹' {y} ∩ ⋂ n, O n = {p} := by
    have hP : IsClosed (f ⁻¹' {y}) := isClosed_singleton.preimage hf
    have := isCompact_iff_compactSpace.mp hP.isCompact
    have : SequentialSpace (f ⁻¹' {y}) := ⟨fun A hA ↦ by
      have h1 : IsSeqClosed (Subtype.val '' A) := by
        intro u x hu hx
        choose v hvA hvu using hu
        have hxP : x ∈ f ⁻¹' {y} := hP.mem_of_tendsto hx
          (Eventually.of_forall fun n ↦ hvu n ▸ (v n).property)
        refine ⟨⟨x, hxP⟩, hA hvA (tendsto_subtype_rng.mpr ?_), rfl⟩
        simpa only [hvu] using hx
      have h2 := h1.isClosed.preimage (continuous_subtypeVal (p := (· ∈ f ⁻¹' {y})))
      rwa [Subtype.val_injective.preimage_image] at h2⟩
    have : Nonempty (f ⁻¹' {y}) := let ⟨x, hx⟩ := hfs y; ⟨⟨x, hx⟩⟩
    obtain ⟨p, hp⟩ := exists_point (X := f ⁻¹' {y}) hCH
    obtain ⟨U, hU, hpU⟩ := isGδ_iff_eq_iInter_nat.mp hp
    choose O hO hOU using fun n ↦ isOpen_induced_iff.mp (hU n)
    refine ⟨p, p.property, O, hO, Set.ext fun x ↦ ⟨fun hx ↦ ?_, ?_⟩⟩
    · have h1 : (⟨x, hx.1⟩ : f ⁻¹' {y}) ∈ ({p} : Set _) := by
        rw [hpU]
        refine mem_iInter.mpr fun n ↦ ?_
        rw [← hOU n]
        exact mem_iInter.mp hx.2 n
      exact congrArg Subtype.val h1
    · rintro rfl
      refine ⟨p.property, mem_iInter.mpr fun n ↦ ?_⟩
      have h1 : p ∈ U n := mem_iInter.mp (hpU.le rfl) n
      rwa [← hOU n] at h1
  choose p hfp O hO hOp using hp
  refine ⟨fun y ↦ image f '' ℬ (p y), ⟨fun y ↦ ⟨(hℬ.1 _).1.image _, ?_, ?_⟩, fun V ↦ ⟨?_, ?_⟩⟩,
    fun y ↦ (hc _).image _⟩
  · rintro _ ⟨W, hW, rfl⟩
    exact ⟨p y, (hℬ.1 _).2.1 W hW, hfp y⟩
  · rintro _ ⟨W, hW, rfl⟩ _ ⟨W', hW', rfl⟩
    obtain ⟨U, hU, h⟩ := (hℬ.1 _).2.2 W hW W' hW'
    exact ⟨_, ⟨U, hU, rfl⟩, (image_mono h).trans (image_inter_subset _ _ _)⟩
  · intro hV y hy
    obtain ⟨W, hW, hWV⟩ := (hℬ.2 _).mp (hV.preimage hf) (p y) (by rwa [mem_preimage, hfp])
    exact ⟨_, ⟨W, hW, rfl⟩, image_subset_iff.mpr hWV⟩
  · intro h
    rw [← hfs.image_preimage V]
    refine hfo _ (isClosed_compl_iff.mp (IsSeqClosed.isClosed ?_))
    intro u x hu hx hxV
    have hu' (n : ℕ) : f (u n) ∉ V := hu n
    obtain ⟨_, ⟨W, hW, rfl⟩, hWV⟩ := h (f x) hxV
    have hlim : Tendsto (fun n ↦ f (u n)) atTop (𝓝 (f x)) := (hf.tendsto x).comp hx
    obtain ⟨w, hwW, n, hn⟩ := exists_mem_weak hℬ (P := f ⁻¹' {f x})
      (G := f ⁻¹' range fun n ↦ f (u n)) (by
        rw [← preimage_union, union_singleton]
        exact hlim.isCompact_insert_range.isClosed.preimage hf)
      (disjoint_left.mpr fun w hw hw' ↦ by
        obtain ⟨n, hn⟩ := hw
        exact hu' n (by rw [show f (u n) = f x from hn.trans hw']; exact hxV)) (hfp _) (by
        refine mem_closure_iff.mpr fun U hU hpU ↦ ?_
        obtain ⟨n, z, hz, hzn⟩ := (hlim.eventually
          ((hfo U hU).mem_nhds ⟨p (f x), hpU, hfp _⟩)).exists
        exact ⟨z, hz, n, hzn.symm⟩) (hO _) (hOp _) hW
    exact hu' n (by
      have : f w ∈ V := hWV ⟨w, hwW, rfl⟩
      rwa [show f (u n) = f w from hn])

end TopologyByExample.OpenProblems.Resolved.OpenClosedWeakBases
