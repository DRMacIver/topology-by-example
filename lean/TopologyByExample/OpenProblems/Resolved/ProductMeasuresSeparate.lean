/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProductMeasuresControl
public import TopologyByExample.Theorems.CountablyParacompactCwh
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# Separation in first countable spaces from finite control

If every set has finite control, then every normal first countable space is collectionwise normal,
and in every regular `T₁` first countable countably paracompact space each closed discrete set
expands to a discrete family of open sets. The arguments follow P. J. Nyikos, *A provisional
solution to the normal Moore space problem* (Proc. Amer. Math. Soc. 78 (1980)) and D. K. Burke,
*PMEA and first countable, countably paracompact spaces* (Proc. Amer. Math. Soc. 92 (1984)), with
finite control in place of a measure extending the product measure.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.FiniteControl

variable {X : Type} [TopologicalSpace X]

/-- With finite control, normal first countable spaces are collectionwise normal. -/
theorem isCollectionwiseNormal (h : Principle) [NormalSpace X] [FirstCountableTopology X] :
    IsCollectionwiseNormal X := by
  classical
  intro ι F hF hd
  have hdF {i j : ι} {x : X} (hi : x ∈ F i) (hj : x ∈ F j) : i = j := by
    obtain ⟨U, _, hx, hU⟩ := hd x
    exact hU i j ⟨x, hx, hi⟩ ⟨x, hx, hj⟩
  have hcl (z : Set ι) : IsClosed (⋃ i ∈ z, F i) := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hx
    obtain ⟨U, hUo, hxU, hU⟩ := hd x
    by_cases hz : ∃ i ∈ z, (U ∩ F i).Nonempty
    · obtain ⟨i, hi, hUi⟩ := hz
      refine mem_of_superset ((hUo.inter (hF i).isOpen_compl).mem_nhds
        ⟨hxU, fun h ↦ hx (mem_biUnion hi h)⟩) fun y hy hy' ↦ ?_
      obtain ⟨j, _, hyj⟩ := mem_iUnion₂.mp hy'
      exact hy.2 (hU i j hUi ⟨y, hy.1, hyj⟩ ▸ hyj)
    · refine mem_of_superset (hUo.mem_nhds hxU) fun y hy hy' ↦ hz ?_
      obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp hy'
      exact ⟨j, hj, y, hy, hyj⟩
  have hsep (z : Set ι) : ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ (⋃ i ∈ z, F i) ⊆ U ∧
      (⋃ i ∈ zᶜ, F i) ⊆ V ∧ Disjoint U V := by
    refine normal_separation (hcl z) (hcl zᶜ) (disjoint_left.mpr fun x h1 h2 ↦ ?_)
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp h1
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h2
    exact hj (hdF hxi hxj ▸ hi)
  choose U V hU hV hFU hFV hUV using hsep
  choose B hB using fun x : X ↦ (𝓝 x).exists_antitone_basis
  have hf (x : X) (z : Set ι) : ∃ n, (∀ i, x ∈ F i → i ∈ z → B x n ⊆ U z) ∧
      ∀ i, x ∈ F i → i ∉ z → B x n ⊆ V z := by
    by_cases hx : ∃ i, x ∈ F i
    · obtain ⟨i, hi⟩ := hx
      by_cases hz : i ∈ z
      · obtain ⟨n, hn⟩ := (hB x).toHasBasis.mem_iff.mp
          ((hU z).mem_nhds (hFU z (mem_biUnion hz hi)))
        exact ⟨n, fun _ _ _ ↦ hn.2, fun j hj hjz ↦ (hjz (hdF hi hj ▸ hz)).elim⟩
      · obtain ⟨n, hn⟩ := (hB x).toHasBasis.mem_iff.mp
          ((hV z).mem_nhds (hFV z (mem_biUnion hz hi)))
        exact ⟨n, fun j hj hjz ↦ (hz (hdF hi hj ▸ hjz)).elim, fun _ _ _ ↦ hn.2⟩
    · push Not at hx
      exact ⟨0, fun i hi ↦ (hx i hi).elim, fun i hi ↦ (hx i hi).elim⟩
  choose f hfU hfV using hf
  obtain ⟨m, hm⟩ := (h (X ⊕ ι)).pairs f
  refine ⟨fun i ↦ ⋃ x ∈ F i, interior (B x (m x)), fun i ↦
    ⟨isOpen_biUnion fun _ _ ↦ isOpen_interior, fun x hx ↦ mem_biUnion hx
      (mem_interior_iff_mem_nhds.mpr ((hB x).toHasBasis.mem_of_mem trivial))⟩, ?_⟩
  intro i j hij
  refine disjoint_left.mpr fun p hp hq ↦ ?_
  obtain ⟨x, hx, hpx⟩ := mem_iUnion₂.mp hp
  obtain ⟨y, hy, hpy⟩ := mem_iUnion₂.mp hq
  obtain ⟨z, hi, hj, h1, h2⟩ := hm x y i j hij
  exact disjoint_left.mp (hUV z)
    (hfU x z i hx hi ((hB x).antitone h1 (interior_subset hpx)))
    (hfV y z j hy hj ((hB y).antitone h2 (interior_subset hpy)))

/-- In a regular space, a locally finite family of open neighbourhoods of the points of a closed
discrete set can be shrunk to a discrete family. -/
theorem exists_discrete_of_locallyFinite [RegularSpace X] {D : Set X}
    (hc : ∀ s ⊆ D, IsClosed s) {V : D → Set X} (hV : ∀ d, IsOpen (V d)) (hdV : ∀ d, d.val ∈ V d)
    (hf : LocallyFinite V) :
    ∃ U : D → Set X, (∀ d, IsOpen (U d) ∧ d.val ∈ U d) ∧ IsDiscreteFamily U := by
  have hreg {d : X} {W : Set X} (hW : IsOpen W) (hd : d ∈ W) :
      ∃ O : Set X, IsOpen O ∧ d ∈ O ∧ closure O ⊆ W := by
    obtain ⟨C, hC, hCc, hCW⟩ := exists_mem_nhds_isClosed_subset (hW.mem_nhds hd)
    exact ⟨interior C, isOpen_interior, mem_interior_iff_mem_nhds.mpr hC,
      (closure_minimal interior_subset hCc).trans hCW⟩
  have h1 (d : D) : ∃ O : Set X, IsOpen O ∧ d.val ∈ O ∧ closure O ⊆ V d ∩ (D \ {d.val})ᶜ :=
    hreg ((hV d).inter (hc _ sdiff_subset).isOpen_compl) ⟨hdV d, fun h ↦ h.2 rfl⟩
  choose O hO hdO hOV using h1
  have hOf : LocallyFinite O := hf.subset fun d ↦
    subset_closure.trans ((hOV d).trans inter_subset_left)
  have hcl (d : D) : IsClosed (⋃ e : {e : D // e ≠ d}, closure (O e.val)) :=
    (hOf.closure.comp_injective Subtype.val_injective).isClosed_iUnion fun _ ↦ isClosed_closure
  have h2 (d : D) : ∃ Q : Set X, IsOpen Q ∧ d.val ∈ Q ∧
      closure Q ⊆ O d ∩ (⋃ e : {e : D // e ≠ d}, closure (O e.val))ᶜ := by
    refine hreg ((hO d).inter (hcl d).isOpen_compl) ⟨hdO d, fun h ↦ ?_⟩
    obtain ⟨e, he⟩ := mem_iUnion.mp h
    exact (hOV _ he).2 ⟨d.property, fun h' ↦ e.property (Subtype.ext h'.symm)⟩
  choose Q hQ hdQ hQO using h2
  have hdisj {d e : D} (hde : d ≠ e) {p : X} (hp : p ∈ closure (Q d)) : p ∉ closure (Q e) :=
    fun hp' ↦ (hQO d hp).2 (mem_iUnion.mpr ⟨⟨e, hde.symm⟩, subset_closure (hQO e hp').1⟩)
  have hQf : LocallyFinite fun d ↦ closure (Q d) :=
    hOf.subset fun d ↦ (hQO d).trans inter_subset_left
  refine ⟨Q, fun d ↦ ⟨hQ d, hdQ d⟩, fun x ↦ ?_⟩
  have hK : IsClosed (⋃ e : {e : D // x ∉ closure (Q e)}, closure (Q e.val)) :=
    (hQf.comp_injective Subtype.val_injective).isClosed_iUnion fun _ ↦ isClosed_closure
  refine ⟨_, hK.isOpen_compl, fun h ↦ ?_, fun d e hd he ↦ ?_⟩
  · obtain ⟨e, he⟩ := mem_iUnion.mp h
    exact e.property he
  · have key {d : D} (hd : ((⋃ e : {e : D // x ∉ closure (Q e)}, closure (Q e.val))ᶜ ∩
        Q d).Nonempty) : x ∈ closure (Q d) := by
      by_contra hx
      obtain ⟨p, hp, hpd⟩ := hd
      exact hp (mem_iUnion.mpr ⟨⟨d, hx⟩, subset_closure hpd⟩)
    by_contra hde
    exact hdisj hde (key hd) (key he)

/-- With finite control, closed discrete sets in first countable countably paracompact spaces
have locally finite open expansions. -/
theorem exists_locallyFinite_expansion (h : Principle) [FirstCountableTopology X]
    [CountablyParacompactSpace X] {D : Set X} (hc : ∀ s ⊆ D, IsClosed s) :
    ∃ V : D → Set X, (∀ d, IsOpen (V d) ∧ d.val ∈ V d) ∧ LocallyFinite V := by
  classical
  have hsing (d : D) : IsClosed ({d.val} : Set X) := hc _ (singleton_subset_iff.mpr d.property)
  have hdisc (x : X) : ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {d : D | (({d.val} : Set X) ∩ W).Nonempty}.Subsingleton := by
    refine ⟨(D \ {x})ᶜ, (hc _ sdiff_subset).isOpen_compl, fun h ↦ h.2 rfl, ?_⟩
    have key {d : D} (hd : (({d.val} : Set X) ∩ (D \ {x})ᶜ).Nonempty) : d.val = x := by
      obtain ⟨_, rfl, hp⟩ := hd
      by_contra hne
      exact hp ⟨d.property, hne⟩
    exact fun d hd e he ↦ Subtype.ext ((key hd).trans (key he).symm)
  have hW (j : D → ℕ) := CountablyParacompactCwh.exists_locallyFinite_open_cover_fibres
    (C := fun d : D ↦ ({d.val} : Set X)) hsing hdisc j
  choose W hWo hWd hWf using hW
  choose B hB using fun x : X ↦ (𝓝 x).exists_antitone_basis
  have hBx (x : X) (n : ℕ) : B x n ∈ 𝓝 x := (hB x).toHasBasis.mem_of_mem trivial
  have hf (x : X) (j : D → ℕ) : ∃ n, (∀ k ≥ n, Disjoint (B x n) (W j k)) ∧
      ∀ hx : x ∈ D, B x n ⊆ W j (j ⟨x, hx⟩) := by
    obtain ⟨A, hA, hfin⟩ := hWf j x
    obtain ⟨K, hK⟩ := hfin.bddAbove
    obtain ⟨n, -, hn⟩ := (hB x).toHasBasis.mem_iff.mp hA
    have h2 : ∃ n', ∀ hx : x ∈ D, B x n' ⊆ W j (j ⟨x, hx⟩) := by
      by_cases hx : x ∈ D
      · obtain ⟨n', -, hn'⟩ := (hB x).toHasBasis.mem_iff.mp
          ((hWo j (j ⟨x, hx⟩)).mem_nhds (hWd j ⟨x, hx⟩ rfl))
        exact ⟨n', fun _ ↦ hn'⟩
      · exact ⟨0, fun h ↦ (hx h).elim⟩
    obtain ⟨n', hn'⟩ := h2
    refine ⟨max (max n n') (K + 1), fun k hk ↦ disjoint_left.mpr fun p hp hpk ↦ ?_,
      fun hx ↦ ((hB x).antitone ((le_max_right _ _).trans (le_max_left _ _))).trans (hn' hx)⟩
    have := hK (show k ∈ {i | (W j i ∩ A).Nonempty} from
      ⟨p, hpk, hn ((hB x).antitone ((le_max_left _ _).trans (le_max_left _ _)) hp)⟩)
    omega
  choose f hf1 hf2 using hf
  obtain ⟨m, b, hb, hm⟩ := (h (X ⊕ D × ℕ)).functions f
  -- the neighbourhoods of the points of `D` at level `k`
  let H (k : ℕ) (d : D) : Set X := B d.val (b k d.val)
  have hHk {k l : ℕ} (hkl : k ≤ l) (d : D) : H l d ⊆ H k d := (hB _).antitone (hb hkl _)
  let O (k : ℕ) : Set X := {x | ∃ A : Set X, IsOpen A ∧ x ∈ A ∧ {d | (H k d ∩ A).Nonempty}.Finite}
  have hOo (k : ℕ) : IsOpen (O k) := isOpen_iff_forall_mem_open.mpr
    fun x ⟨A, hA, hx, hfin⟩ ↦ ⟨A, fun y hy ↦ ⟨A, hA, hy, hfin⟩, hA, hx⟩
  have hOm : Monotone O := fun k l hkl x ⟨A, hA, hx, hfin⟩ ↦ ⟨A, hA, hx,
    hfin.subset fun d hd ↦ hd.mono (inter_subset_inter_left _ (hHk hkl d))⟩
  have hO (x : X) : x ∈ O (m x) := by
    obtain ⟨s, hs, hxs⟩ := hm x
    refine ⟨interior (B x (m x)), isOpen_interior, mem_interior_iff_mem_nhds.mpr (hBx x _),
      hs.subset fun d ⟨p, hpd, hpx⟩ ↦ ?_⟩
    by_contra hds
    obtain ⟨g, hg, h1, h2⟩ := hxs d hds d.val
    exact disjoint_left.mp (hf1 x g (m x) h1) ((hB x).antitone h1 (interior_subset hpx))
      (hg ▸ hf2 d.val g d.property ((hB _).antitone h2 hpd))
  obtain ⟨N, hNo, hON, hNa, hN⟩ := CountablyParacompactSpace.exists_open_iInter_closure_eq_empty
    (F := fun k ↦ (O k)ᶜ) (fun k ↦ (hOo k).isClosed_compl)
    (fun k l hkl ↦ compl_subset_compl.mpr (hOm hkl)) (by
      refine eq_empty_of_forall_notMem fun x hx ↦ mem_iInter.mp hx (m x) (hO x))
  have hEx (x : X) : ∃ k, x ∉ closure (N k) := by
    by_contra! hx
    exact eq_empty_iff_forall_notMem.mp hN x (mem_iInter.mpr hx)
  let j (d : D) : ℕ := Nat.find (hEx d.val)
  have hj (d : D) : d.val ∉ closure (N (j d)) := Nat.find_spec (hEx d.val)
  refine ⟨fun d ↦ interior (H (j d) d) ∩ (closure (N (j d)))ᶜ ∩ W j (j d), fun d ↦
    ⟨(isOpen_interior.inter isClosed_closure.isOpen_compl).inter (hWo j _),
      ⟨mem_interior_iff_mem_nhds.mpr (hBx _ _), hj d⟩, hWd j d rfl⟩, fun x ↦ ?_⟩
  -- finitely many levels near `x`, and finitely many points of each level
  have hlev (k : ℕ) : ∃ A ∈ 𝓝 x, {d : D | j d = k ∧
      (interior (H k d) ∩ (closure (N k))ᶜ ∩ A).Nonempty}.Finite := by
    by_cases hx : x ∈ O k
    · obtain ⟨A, hA, hxA, hfin⟩ := hx
      exact ⟨A, hA.mem_nhds hxA, hfin.subset fun d ⟨_, p, hp, hpA⟩ ↦
        ⟨p, interior_subset hp.1, hpA⟩⟩
    · refine ⟨N k, (hNo k).mem_nhds (hON k hx), (Set.finite_empty).subset ?_⟩
      rintro d ⟨_, p, hp, hpA⟩
      exact hp.2 (subset_closure hpA)
  choose A hA hAf using hlev
  obtain ⟨A₀, hA₀, hfin⟩ := hWf j x
  refine ⟨A₀ ∩ ⋂ k ∈ {k | (W j k ∩ A₀).Nonempty}, A k,
    inter_mem hA₀ ((biInter_mem hfin).mpr fun k _ ↦ hA k),
    (hfin.biUnion fun k _ ↦ hAf k).subset ?_⟩
  rintro d ⟨p, hp, hp0, hpA⟩
  have hk : (W j (j d) ∩ A₀).Nonempty := ⟨p, hp.2, hp0⟩
  exact mem_biUnion (show j d ∈ {k | (W j k ∩ A₀).Nonempty} from hk)
    ⟨rfl, p, hp.1, mem_iInter₂.mp hpA _ hk⟩

/-- With finite control, perfectly normal spaces with a point-countable base are collectionwise
normal. -/
theorem op0365_of_principle (h : Principle) :
    PearlTopologyProceedings1.PearlClassic2PerfectlyNormalPcbIsCwn := by
  intro X _ _ _ ⟨B, hB, hc⟩
  have : FirstCountableTopology X := ⟨fun x ↦
    Filter.HasCountableBasis.isCountablyGenerated ⟨hB.nhds_hasBasis (a := x), hc x⟩⟩
  exact isCollectionwiseNormal h

/-- With finite control, closed discrete sets in regular `T₁` first countable countably paracompact
spaces have discrete open expansions. -/
theorem op3721_of_principle (h : Principle) :
    PearlTopologyProceedings1.PearlD43FirstCountableCpCwhIsStronglyCwh := by
  intro X _ _ _ _ _ _ D hD hd
  have hc (s : Set X) (hs : s ⊆ D) : IsClosed s :=
    isClosed_of_subset_discrete_closed hs hd hD
  obtain ⟨V, hV, hf⟩ := exists_locallyFinite_expansion h hc
  exact exists_discrete_of_locallyFinite hc (fun d ↦ (hV d).1) (fun d ↦ (hV d).2) hf

end TopologyByExample.OpenProblems.Resolved.FiniteControl
