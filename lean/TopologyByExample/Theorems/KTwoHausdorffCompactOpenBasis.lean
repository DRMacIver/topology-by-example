/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Topology.Compactness.Compact
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# KC spaces with compact neighbourhoods; the depth construction

A KC space in which every point has a neighbourhood base of compact sets (in particular one with a
basis of compact open sets) is Hausdorff. A `k₂`-Hausdorff space with a basis of compact open sets,
in which the complement of some point is Hausdorff, is Hausdorff: the argument builds, from a point
`p` and a point `q` inseparable from it, two continuous maps on a compact Hausdorff space whose
coincidence set is not closed (`not_kTwoHausdorff_of_depth`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample.SatP

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A KC space with a neighbourhood base of compact sets is Hausdorff: a compact neighbourhood of
`x` missing `y` is closed, so its interior and complement separate the two points. -/
theorem t2_of_kc_locallyCompact [KCSpace X] [LocallyCompactSpace X] : T2Space X := by
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := X)
  have h1 : T1Space X := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  refine t2Space_iff_disjoint_nhds.2 fun x y hxy => ?_
  obtain ⟨K, hK, hKsub, hKc⟩ := local_compact_nhds (isOpen_compl_singleton.mem_nhds hxy)
  have hcl : IsClosed K := KCSpace.isClosed_of_isCompact K hKc
  refine Filter.disjoint_iff.2 ⟨K, hK, Kᶜ, hcl.isOpen_compl.mem_nhds ?_, disjoint_compl_right⟩
  intro hyK
  exact hKsub hyK rfl

/-- A space with a basis of compact open sets is locally compact. -/
theorem locallyCompact_of_prespectral [PrespectralSpace X] : LocallyCompactSpace X where
  local_compact_nhds x n hn := by
    obtain ⟨U, hUn, hU, hxU⟩ := mem_nhds_iff.1 hn
    obtain ⟨K, ⟨hKopen, hKcomp⟩, hxK, hKU⟩ :=
      PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hxU hU
    exact ⟨K, hKopen.mem_nhds hxK, hKU.trans hUn, hKcomp⟩

/-- A KC space with a basis of compact open sets is Hausdorff. -/
theorem t2_of_kc_prespectral [PrespectralSpace X] [KCSpace X] : T2Space X := by
  have := locallyCompact_of_prespectral (X := X)
  exact t2_of_kc_locallyCompact

section Depth

/-- **The depth construction.** Let `X` be `T₁`, let `C` be a compact Hausdorff neighbourhood of `q`
not containing `p`, and let `p` have a neighbourhood base `{p} ∪ O`, `O` in a filter base `𝒪` of
subsets of `X \ {p}` such that each `O \ O'` (for `O' ⊆ O`) is closed in `X \ {p}`. If `p` and `q`
are inseparable then `X` is not `k₂`-Hausdorff. The two maps are the projection of the closure `M`
of the graph of `w ↦ (O ↦ [w ∈ O])` in `C × 2^𝒪`, and the same map with the points that lie in
every `O` sent to `p`; they agree off the nonempty, nowhere dense closed set of such points. -/
theorem not_kTwoHausdorff_of_depth [T1Space X] {p q : X} {C : Set X} (hCc : IsCompact C)
    [T2Space C] (hCq : C ∈ 𝓝 q) (hpC : p ∉ C) {𝒪 : Set (Set X)}
    (hmem : ∀ O ∈ 𝒪, insert p O ∈ 𝓝 p) (hbase : ∀ N ∈ 𝓝 p, ∃ O ∈ 𝒪, insert p O ⊆ N)
    (hdir : ∀ O₁ ∈ 𝒪, ∀ O₂ ∈ 𝒪, ∃ O₃ ∈ 𝒪, O₃ ⊆ O₁ ∩ O₂)
    (hclosed : ∀ O ∈ 𝒪, ∀ O' ∈ 𝒪, O' ⊆ O → ∀ w, w ≠ p → w ∈ closure (O \ O') → w ∈ O \ O')
    (hinsep : ∀ N ∈ 𝓝 p, ∀ N' ∈ 𝓝 q, (N ∩ N').Nonempty) :
    ¬ CompactTests.KTwoHausdorff X := by
  intro hk
  classical
  have : CompactSpace C := isCompact_iff_compactSpace.1 hCc
  let D : C → (↥𝒪 → Bool) := fun w O => decide (w.val ∈ O.val)
  let e : C → C × (↥𝒪 → Bool) := fun w => (w, D w)
  let M : Set (C × (↥𝒪 → Bool)) := closure (range e)
  have : CompactSpace M := isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  have hcoord : ∀ O : ↥𝒪, Continuous (fun m : M => m.val.2 O) := fun O =>
    (continuous_apply O).comp (continuous_snd.comp continuous_subtypeVal)
  have hcoord' : ∀ O : ↥𝒪, Continuous (fun z : C × (↥𝒪 → Bool) => z.2 O) := fun O =>
    (continuous_apply O).comp continuous_snd
  let g : M → X := fun m => m.val.1.val
  have hg : Continuous g :=
    continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)
  let Z : Set M := {m | ∀ O : ↥𝒪, m.val.2 O = true}
  have hZc : IsClosed Z := by
    have : Z = ⋂ O : ↥𝒪, {m : M | m.val.2 O = true} := by ext m; simp [Z]
    rw [this]
    exact isClosed_iInter fun O => (isClosed_discrete ({true} : Set Bool)).preimage (hcoord O)
  have hpne : ∀ w : C, w.val ≠ p := fun w h => hpC (h ▸ w.property)
  -- monotonicity on the closure of the graph
  have hmono : ∀ O₁ O₂ : ↥𝒪, O₁.val ⊆ O₂.val → ∀ m : M, m.val.2 O₁ = true → m.val.2 O₂ = true := by
    intro O₁ O₂ h m h1
    have hS : IsClosed {z : C × (↥𝒪 → Bool) | z.2 O₁ = false ∨ z.2 O₂ = true} :=
      ((isClosed_discrete ({false} : Set Bool)).preimage (hcoord' O₁)).union
        ((isClosed_discrete ({true} : Set Bool)).preimage (hcoord' O₂))
    have hsub : range e ⊆ {z : C × (↥𝒪 → Bool) | z.2 O₁ = false ∨ z.2 O₂ = true} := by
      rintro _ ⟨c, rfl⟩
      by_cases hc : c.val ∈ O₁.val
      · right; simpa [e, D] using h hc
      · left; simpa [e, D] using hc
    rcases closure_minimal hsub hS m.property with h2 | h2
    · rw [h1] at h2; exact absurd h2 (by simp)
    · exact h2
  -- the point (q, 1)
  have hqC : q ∈ C := mem_of_mem_nhds hCq
  have hq0 : ((⟨q, hqC⟩ : C), fun _ => true) ∈ M := by
    refine mem_closure_iff_nhds.2 fun s hs => ?_
    rw [nhds_prod_eq, Filter.mem_prod_iff] at hs
    obtain ⟨t₁, ht₁, t₂, ht₂, hts⟩ := hs
    rw [nhds_pi, Filter.mem_pi'] at ht₂
    obtain ⟨J, t, ht, hJ⟩ := ht₂
    obtain ⟨u, hu, hut⟩ := mem_nhds_subtype _ _ _ |>.1 ht₁
    have hN : (⋂ O ∈ J, insert p O.val) ∈ 𝓝 p :=
      (Filter.biInter_finset_mem J).2 fun O _ => hmem O.val O.property
    obtain ⟨w, hwN, hwu, hwC⟩ := hinsep _ hN (u ∩ C) (inter_mem hu hCq)
    refine ⟨e ⟨w, hwC⟩, hts ⟨hut hwu, hJ ?_⟩, ⟨_, rfl⟩⟩
    intro O hO
    have hO' : O ∈ J := by simpa using hO
    have hwO : w ∈ O.val := by
      have := mem_iInter₂.1 hwN O hO'
      exact this.resolve_left (hpne ⟨w, hwC⟩)
    have : D ⟨w, hwC⟩ O = true := by simpa [D] using hwO
    rw [show e ⟨w, hwC⟩ = (⟨w, hwC⟩, D ⟨w, hwC⟩) from rfl]
    simp only
    rw [this]
    exact mem_of_mem_nhds (ht O)
  -- the graph misses Z
  have hgraph : ∀ c : C, ¬ ∀ O : ↥𝒪, D c O = true := by
    intro c hc
    obtain ⟨O, hO, hON⟩ := hbase {c.val}ᶜ (isOpen_compl_singleton.mem_nhds (hpne c).symm)
    have := hc ⟨O, hO⟩
    simp only [D, decide_eq_true_eq] at this
    exact hON (mem_insert_of_mem _ this) rfl
  let f : M → X := fun m => if m ∈ Z then p else g m
  have hf : Continuous f := by
    refine continuous_iff_continuousAt.2 fun m => ?_
    by_cases hm : m ∈ Z
    · have hfm : f m = p := by simp [f, hm]
      rw [ContinuousAt, hfm]
      refine Filter.tendsto_def.2 fun N hN => ?_
      obtain ⟨O, hO, hON⟩ := hbase N hN
      have hS : {m' : M | m'.val.2 ⟨O, hO⟩ = true} ∈ 𝓝 m :=
        ((isOpen_discrete ({true} : Set Bool)).preimage (hcoord ⟨O, hO⟩)).mem_nhds (hm _)
      refine Filter.mem_of_superset hS fun m' hm'S => ?_
      change f m' ∈ N
      by_cases hm'Z : m' ∈ Z
      · rw [show f m' = p from by simp [f, hm'Z]]; exact hON (mem_insert _ _)
      · rw [show f m' = g m' from by simp [f, hm'Z]]
        simp only [Z, mem_ofPred_eq, not_forall, Bool.not_eq_true] at hm'Z
        obtain ⟨O₂, hO₂⟩ := hm'Z
        obtain ⟨O₃, hO₃, hO₃sub⟩ := hdir O hO O₂.val O₂.property
        have h3 : m'.val.2 ⟨O₃, hO₃⟩ = false := by
          by_contra hne
          have := hmono ⟨O₃, hO₃⟩ O₂ (hO₃sub.trans inter_subset_right) m'
            (by simpa using hne)
          rw [hO₂] at this; exact absurd this (by simp)
        let A : Set C := {c | c.val ∈ O ∧ c.val ∉ O₃}
        have hT : IsOpen {z : C × (↥𝒪 → Bool) | z.2 ⟨O, hO⟩ = true ∧ z.2 ⟨O₃, hO₃⟩ = false} :=
          ((isOpen_discrete ({true} : Set Bool)).preimage (hcoord' ⟨O, hO⟩)).inter
            ((isOpen_discrete ({false} : Set Bool)).preimage (hcoord' ⟨O₃, hO₃⟩))
        have hwA : m'.val.1 ∈ closure A := by
          refine mem_closure_iff.2 fun V hV hwV => ?_
          obtain ⟨z, ⟨hzV, hzT⟩, c, rfl⟩ := mem_closure_iff.1 m'.property _
            ((hV.preimage continuous_fst).inter hT) ⟨hwV, hm'S, h3⟩
          refine ⟨c, hzV, ?_, ?_⟩
          · simpa [e, D] using hzT.1
          · simpa [e, D] using hzT.2
        have hwX : m'.val.1.val ∈ closure (O \ O₃) :=
          map_mem_closure continuous_subtypeVal hwA fun c hc => hc
        have := hclosed O hO O₃ hO₃ (hO₃sub.trans inter_subset_left) _ (hpne _) hwX
        exact hON (mem_insert_of_mem _ this.1)
    · have hev : f =ᶠ[𝓝 m] g :=
        Filter.eventuallyEq_of_mem (hZc.isOpen_compl.mem_nhds hm) fun m' hm' => by
          simp [f, show m' ∉ Z from hm']
      exact hg.continuousAt.congr hev.symm
  have hcl := hk.out M f g hf hg
  have hEq : {m : M | f m = g m} = Zᶜ := by
    ext m
    by_cases hm : m ∈ Z
    · simp only [mem_ofPred_eq, mem_compl_iff, hm, not_true_eq_false, iff_false]
      rw [show f m = p from by simp [f, hm]]
      exact fun h => hpne m.val.1 h.symm
    · simp only [mem_ofPred_eq, mem_compl_iff, hm, not_false_eq_true, iff_true]
      exact by simp [f, hm]
  rw [hEq, isClosed_compl_iff] at hcl
  have hm0 : (⟨((⟨q, hqC⟩ : C), fun _ => true), hq0⟩ : M) ∈ Z := fun _ => rfl
  obtain ⟨t, ht, htZ⟩ := Topology.IsInducing.subtypeVal.isOpen_iff.1 hcl
  have hm0t : ((⟨q, hqC⟩ : C), fun _ => (true : Bool)) ∈ t := by
    have : (⟨((⟨q, hqC⟩ : C), fun _ => true), hq0⟩ : M) ∈ Subtype.val ⁻¹' t := htZ ▸ hm0
    exact this
  obtain ⟨z, hzt, c, rfl⟩ := mem_closure_iff.1 hq0 t ht hm0t
  have hcZ : (⟨e c, subset_closure ⟨c, rfl⟩⟩ : M) ∈ Z := by
    rw [← htZ]; exact hzt
  exact hgraph c fun O => hcZ O

/-- In a space whose complement of `p` is Hausdorff, a point other than `p` in the closure of a
compact set missing `p` lies in that set. -/
theorem mem_of_mem_closure_of_isCompact {p w : X} [T2Space ↥({p}ᶜ : Set X)] {S : Set X}
    (hS : IsCompact S) (hSp : S ⊆ {p}ᶜ) (hw : w ≠ p) (hwS : w ∈ closure S) : w ∈ S := by
  have hS' : IsCompact (Subtype.val ⁻¹' S : Set ↥({p}ᶜ : Set X)) := by
    rw [Topology.IsInducing.subtypeVal.isCompact_iff, Subtype.image_preimage_coe,
      inter_eq_right.2 hSp]
    exact hS
  have hcl := hS'.isClosed
  have hw' : (⟨w, hw⟩ : ↥({p}ᶜ : Set X)) ∈ closure (Subtype.val ⁻¹' S : Set ↥({p}ᶜ : Set X)) := by
    rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image, mem_preimage,
      Subtype.image_preimage_coe, inter_eq_right.2 hSp]
    exact hwS
  rw [hcl.closure_eq] at hw'
  exact hw'

/-- A `k₂`-Hausdorff space with a basis of compact open sets in which the complement of some
point is Hausdorff is Hausdorff. -/
theorem t2_of_kTwoHausdorff_prespectral [CompactTests.KTwoHausdorff X] [PrespectralSpace X]
    (p : X) (hp : T2Space ↥({p}ᶜ : Set X)) : T2Space X := by
  have hT1 : T1Space X := by
    have := CompactTests.k2h_us (X := X)
    exact t1Space_of_uniqueSequentialLimitsSpace
  have hbasis : ∀ {x : X} {W : Set X}, IsOpen W → x ∈ W →
      ∃ V, IsOpen V ∧ IsCompact V ∧ x ∈ V ∧ V ⊆ W := by
    intro x W hW hx
    obtain ⟨K, ⟨hKo, hKc⟩, hxK, hKW⟩ :=
      PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hx hW
    exact ⟨K, hKo, hKc, hxK, hKW⟩
  have key : ∀ q : X, q ≠ p → ¬ ∀ N ∈ 𝓝 p, ∀ N' ∈ 𝓝 q, (N ∩ N').Nonempty := by
    intro q hq hinsep
    obtain ⟨U, hUo, hUc, hqU, hUsub⟩ :=
      hbasis isOpen_compl_singleton (show q ∈ ({p}ᶜ : Set X) from hq)
    have : T2Space ↥U := (Topology.IsEmbedding.inclusion hUsub).t2Space
    let 𝒪 : Set (Set X) := {O | ∃ V, IsOpen V ∧ IsCompact V ∧ p ∈ V ∧ O = V \ {p}}
    refine not_kTwoHausdorff_of_depth (p := p) (q := q) (C := U) (𝒪 := 𝒪) hUc
      (hUo.mem_nhds hqU) (fun h => hUsub h rfl) ?_ ?_ ?_ ?_ hinsep inferInstance
    · rintro _ ⟨V, hVo, -, hpV, rfl⟩
      rw [insert_sdiff_singleton, insert_eq_of_mem hpV]
      exact hVo.mem_nhds hpV
    · intro N hN
      obtain ⟨W, hWN, hWo, hpW⟩ := mem_nhds_iff.1 hN
      obtain ⟨V, hVo, hVc, hpV, hVW⟩ := hbasis hWo hpW
      refine ⟨V \ {p}, ⟨V, hVo, hVc, hpV, rfl⟩, ?_⟩
      rw [insert_sdiff_singleton, insert_eq_of_mem hpV]
      exact hVW.trans hWN
    · rintro _ ⟨V₁, hV₁o, -, hpV₁, rfl⟩ _ ⟨V₂, hV₂o, -, hpV₂, rfl⟩
      obtain ⟨V, hVo, hVc, hpV, hV⟩ := hbasis (hV₁o.inter hV₂o) ⟨hpV₁, hpV₂⟩
      exact ⟨V \ {p}, ⟨V, hVo, hVc, hpV, rfl⟩,
        fun x hx => ⟨⟨(hV hx.1).1, hx.2⟩, ⟨(hV hx.1).2, hx.2⟩⟩⟩
    · rintro _ ⟨V, hVo, hVc, hpV, rfl⟩ _ ⟨V', hV'o, -, hpV', rfl⟩ hsub w hwp hw
      have hdiff : (V \ {p}) \ (V' \ {p}) = V \ V' := by
        ext x
        constructor
        · rintro ⟨⟨hxV, hxp⟩, hx'⟩
          exact ⟨hxV, fun h => hx' ⟨h, hxp⟩⟩
        · rintro ⟨hxV, hxV'⟩
          exact ⟨⟨hxV, fun h => hxV' (h ▸ hpV')⟩, fun h => hxV' h.1⟩
      rw [hdiff] at hw ⊢
      exact mem_of_mem_closure_of_isCompact (hVc.diff hV'o)
        (fun x hx h => hx.2 (by rw [mem_singleton_iff.1 h]; exact hpV')) hwp hw
  refine t2Space_iff_disjoint_nhds.2 fun a b hab => ?_
  by_contra hnd
  have hinsep : ∀ N ∈ 𝓝 a, ∀ N' ∈ 𝓝 b, (N ∩ N').Nonempty := by
    intro N hN N' hN'
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    exact hnd (Filter.disjoint_iff.2 ⟨N, hN, N', hN', Set.disjoint_iff_inter_eq_empty.2 h⟩)
  by_cases ha : a = p
  · subst ha
    exact key b hab.symm hinsep
  by_cases hb : b = p
  · subst hb
    exact key a ha fun N hN N' hN' => by rw [inter_comm]; exact hinsep N' hN' N hN
  have hHo : IsOpen ({p}ᶜ : Set X) := isOpen_compl_singleton
  obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ :=
    t2_separation (X := ↥({p}ᶜ : Set X)) (x := ⟨a, ha⟩) (y := ⟨b, hb⟩)
      (fun h => hab (congrArg Subtype.val h))
  obtain ⟨z, hzU, hzV⟩ := hinsep (Subtype.val '' U)
    ((hHo.isOpenMap_subtypeVal U hU).mem_nhds ⟨_, haU, rfl⟩) (Subtype.val '' V)
    ((hHo.isOpenMap_subtypeVal V hV).mem_nhds ⟨_, hbV, rfl⟩)
  obtain ⟨u, huU, rfl⟩ := hzU
  obtain ⟨v, hvV, hv⟩ := hzV
  have := Subtype.ext hv
  subst this
  exact Set.disjoint_left.1 hUV huU hvV

end Depth

end TopologyByExample.SatP
