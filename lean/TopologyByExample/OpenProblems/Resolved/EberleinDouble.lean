/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.Resolved.Attach
import TopologyByExample.Spaces.CantorSetPerfect
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.Consolidated.DoubleMidset
import TopologyByExample.OpenProblems.Resolved.AttachDim
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.NormalUnion
import TopologyByExample.OpenProblems.Resolved.WhitneyLevel

/-!
# A first-countable Eberlein compactum whose covering and small inductive dimensions differ

Let `l : P → K` be an open map of the pseudo-arc onto a nondegenerate metrizable continuum all of
whose fibres are nondegenerate continua, and let `S` be the Cantor set. Attach to `S × K`, for every
`s ∈ S`, a clopen copy of `P` along the map `p ↦ (s, l p)`. The result is a first-countable
Eberlein compactum of covering dimension one.

Its small inductive dimension is at least two. Let `V` be an open set with zero-dimensional boundary
that meets `{s} × K` but whose closure does not contain it, and let `W` be the complement of the
closure of `V`. For all but countably many `s` the copy of `P` with index `s` is related to
`{s} × K` in such a way that the points of `P` over `V` belong to `V` and the points over `W` belong
to `W`. The closures of the parts of `{s} × K` in `V` and in `W` have a common point, and since `l`
is open, the whole fibre over this point belongs to the boundary of `V`, a contradiction.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.EberleinDouble

open Attach WhitneyLevel

/-- The Cantor set. -/
abbrev S : Type := ℕ → Bool

theorem not_countable_of_isOpen {U : Set S} (hU : IsOpen U) (hne : U.Nonempty) :
    ¬ U.Countable := by
  intro hc
  have hd : Dense (⋂ c ∈ U, ({c}ᶜ : Set S)) :=
    dense_biInter_of_isOpen (fun c _ ↦ isOpen_compl_singleton) hc
      fun c _ ↦ dense_compl_singleton c
  obtain ⟨x, hxU, hx⟩ := hd.inter_open_nonempty U hU hne
  exact mem_iInter₂.1 hx x hxU rfl

theorem small_cantor : SmallInductiveDimLe 0 S := by
  intro x U hU hx
  obtain ⟨V, hV, hxV, hVU⟩ := exists_isClopen_mem_of_isOpen hU hx
  exact ⟨V, hV.isOpen, hxV, hVU, hV.frontier_eq⟩

variable {K P : Type} [MetricSpace K] [CompactSpace K] [MetricSpace P] [CompactSpace P]
  (l : P → K)

/-- The attaching maps. -/
def att (s : S) (p : P) : S × K := (s, l p)

variable {l}

omit [CompactSpace K] [CompactSpace P] in
theorem continuous_att (hl : Continuous l) (s : S) : Continuous (att l s) :=
  continuous_const.prodMk hl

omit [CompactSpace P] in
/-- For all but countably many indices the points of the copy of `P` over an open set belong to the
open set. -/
theorem countable_bad {O : Set (Space (att l))} (hO : IsOpen O) :
    {s | ∃ p, base (att l) (s, l p) ∈ O ∧ block (att l) s p ∉ O}.Countable := by
  classical
  have hK2 : SecondCountableTopology K := EMetric.secondCountable_of_sigmaCompact K
  let N : Set (Set (S × K)) := {N ∈ countableBasis (S × K) |
    ∃ E : Finset S, ∀ i ∉ E, ∀ p, att l i p ∈ N → block (att l) i p ∈ O}
  have hN : N.Countable := (countable_countableBasis _).mono (sep_subset _ _)
  refine (hN.biUnion (t := fun N _ ↦ {s | ∃ p, att l s p ∈ N ∧ block (att l) s p ∉ O})
    fun M hM ↦ ?_).mono ?_
  · obtain ⟨E, hE⟩ := hM.2
    refine E.countable_toSet.mono ?_
    rintro s ⟨p, hp, hpO⟩
    by_contra hs
    exact hpO (hE s hs p hp)
  · rintro s ⟨p, hp, hpO⟩
    obtain ⟨O', E, hO', hb, -, hE⟩ := exists_nhds hO hp
    obtain ⟨M, hM, hbM, hMO⟩ := (isBasis_countableBasis (S × K)).exists_subset_of_mem_open hb hO'
    exact mem_biUnion (show M ∈ N from ⟨hM, E, fun i hi p' hp' ↦ hE i hi p' (hMO hp')⟩)
      ⟨p, hbM, hpO⟩

theorem not_smallInductiveDimLe_one [ConnectedSpace K] [Nontrivial K] (hl : Continuous l)
    (hlo : IsOpenMap l) (hfib : ∀ k, IsPreconnected (l ⁻¹' {k}) ∧ (l ⁻¹' {k}).Nontrivial) :
    ¬ SmallInductiveDimLe 1 (Space (att l)) := by
  intro h
  have hg := continuous_att (l := l) hl
  have hT : T2Space (Space (att l)) := t2Space
  obtain ⟨k₀, k₁, hk⟩ := exists_pair_ne K
  let r := dist k₁ k₀ / 2
  have hr : 0 < r := half_pos (dist_pos.2 hk.symm)
  let s₀ : S := fun _ ↦ false
  let G : Set (Space (att l)) := {z | dist (proj (att l) z).2 k₀ < r}
  have hc : Continuous fun z : Space (att l) ↦ dist (proj (att l) z).2 k₀ :=
    (continuous_snd.comp (continuous_proj _)).dist continuous_const
  have hG : IsOpen G := isOpen_lt hc continuous_const
  obtain ⟨V, hV, hyV, hVG, hfr⟩ := h (base (att l) (s₀, k₀)) G hG (by
    change dist k₀ k₀ < r
    rwa [dist_self])
  let W := (closure V)ᶜ
  have hW : IsOpen W := isClosed_closure.isOpen_compl
  have hbase : ∀ s, Continuous fun k : K ↦ base (att l) (s, k) := fun s ↦
    (continuous_base _).comp (continuous_const.prodMk continuous_id)
  have hW1 : ∀ s, base (att l) (s, k₁) ∈ W := by
    intro s hs
    have h1 : closure V ⊆ {z | dist (proj (att l) z).2 k₀ ≤ r} :=
      closure_minimal (fun z hz ↦ (show dist (proj (att l) z).2 k₀ < r from hVG hz).le)
        (isClosed_le hc continuous_const)
    have h2 : dist k₁ k₀ ≤ r := h1 hs
    linarith [show r = dist k₁ k₀ / 2 from rfl]
  -- an index for which `V` and `W` behave well
  obtain ⟨s, hsV, hsb⟩ : ∃ s, base (att l) (s, k₀) ∈ V ∧
      s ∉ {s | ∃ p, base (att l) (s, l p) ∈ V ∧ block (att l) s p ∉ V} ∪
        {s | ∃ p, base (att l) (s, l p) ∈ W ∧ block (att l) s p ∉ W} := by
    by_contra! hall
    refine not_countable_of_isOpen (U := {s | base (att l) (s, k₀) ∈ V}) (hV.preimage
      ((continuous_base _).comp (continuous_id.prodMk continuous_const))) ⟨s₀, hyV⟩ ?_
    exact ((countable_bad hV).union (countable_bad hW)).mono hall
  have hsV' : ∀ p, base (att l) (s, l p) ∈ V → block (att l) s p ∈ V := fun p hp ↦
    by_contra fun h' ↦ hsb (.inl ⟨p, hp, h'⟩)
  have hsW' : ∀ p, base (att l) (s, l p) ∈ W → block (att l) s p ∈ W := fun p hp ↦
    by_contra fun h' ↦ hsb (.inr ⟨p, hp, h'⟩)
  let A : Set K := {k | base (att l) (s, k) ∈ V}
  let B : Set K := {k | base (att l) (s, k) ∈ W}
  let L : Set K := {k | base (att l) (s, k) ∈ frontier V}
  have hABL : ∀ k, k ∈ A ∨ k ∈ B ∨ k ∈ L := by
    intro k
    by_cases h1 : base (att l) (s, k) ∈ closure V
    · by_cases h2 : base (att l) (s, k) ∈ V
      · exact .inl h2
      · exact .inr (.inr ⟨h1, by rwa [hV.interior_eq]⟩)
    · exact .inr (.inl h1)
  have hLc : IsClosed L := isClosed_frontier.preimage (hbase s)
  -- the boundary has empty interior in the continuum
  have hLi : interior L = ∅ := by
    by_contra hne
    obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.1 hne
    have hAne : interior L ≠ univ := fun h' ↦ by
      have h1 : k₁ ∈ L := interior_subset (h' ▸ mem_univ k₁)
      exact hW1 s (frontier_subset_closure h1)
    obtain ⟨y, hy, hyL⟩ := DoubleMidset.boundary_bumping_open isOpen_interior hAne hx
    have hCL : closure (connectedComponentIn (interior L) x) ⊆ L :=
      closure_minimal ((connectedComponentIn_subset _ _).trans interior_subset) hLc
    have hsub := NormalUnion.subsingleton_of_zero hfr
      (isPreconnected_connectedComponentIn.closure.image _ (hbase s).continuousOn)
      (image_subset_iff.2 hCL)
    have := hsub ⟨y, hy, rfl⟩ ⟨x, subset_closure (mem_connectedComponentIn hx), rfl⟩
    have := congrArg (fun z ↦ (proj (att l) z).2) this
    exact hyL (by
      have h3 : y = x := this
      rwa [h3])
  have hcov : (univ : Set K) ⊆ closure A ∪ closure B := by
    intro k _
    rw [← closure_union]
    by_contra hk'
    refine notMem_empty k (hLi ▸ mem_interior.2 ⟨(closure (A ∪ B))ᶜ, fun x hx ↦ ?_,
      isClosed_closure.isOpen_compl, hk'⟩)
    rcases hABL x with h1 | h1 | h1
    · exact (hx (subset_closure (.inl h1))).elim
    · exact (hx (subset_closure (.inr h1))).elim
    · exact h1
  obtain ⟨q, -, hqA, hqB⟩ := isPreconnected_closed_iff.1 isPreconnected_univ _ _ isClosed_closure
    isClosed_closure hcov ⟨k₀, mem_univ _, subset_closure hsV⟩
    ⟨k₁, mem_univ _, subset_closure (hW1 s)⟩
  have hbl := continuous_block hg s
  have hfV : ∀ p ∈ l ⁻¹' {q}, block (att l) s p ∈ frontier V := by
    intro p hp
    have hp' : l p = q := hp
    have h1 : p ∈ closure (l ⁻¹' A) := hlo.preimage_closure_subset_closure_preimage (by
      rw [mem_preimage, hp']
      exact hqA)
    have h2 : p ∈ closure (l ⁻¹' B) := hlo.preimage_closure_subset_closure_preimage (by
      rw [mem_preimage, hp']
      exact hqB)
    have h3 : block (att l) s p ∈ closure V :=
      map_mem_closure hbl h1 fun p' hp' ↦ hsV' p' hp'
    have h4 : block (att l) s p ∈ closure W :=
      map_mem_closure hbl h2 fun p' hp' ↦ hsW' p' hp'
    refine ⟨h3, fun h5 ↦ ?_⟩
    have h6 : Disjoint (interior V) (closure W) := by
      rw [disjoint_comm]
      refine (disjoint_compl_left_iff_subset.2 ?_).closure_left isOpen_interior
      exact interior_subset.trans subset_closure
    exact h6.le_bot ⟨h5, h4⟩
  have hsub := NormalUnion.subsingleton_of_zero hfr
    ((hfib q).1.image _ hbl.continuousOn) (image_subset_iff.2 hfV)
  obtain ⟨a, ha, b, hb, hab⟩ := (hfib q).2
  exact hab (block_injective (att l) s (hsub ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩))

/-- The extension by zero of a function on a copy of `P`. -/
noncomputable def ext (s : S) (φ : P → ℝ) (z : Space (att l)) : ℝ :=
  open Classical in z.val.2.elim 0 fun p ↦ if p.1 = s then φ p.2 else 0

omit [MetricSpace K] [CompactSpace K] [MetricSpace P] [CompactSpace P] in
theorem ext_base (s : S) (φ : P → ℝ) (b : S × K) : ext s φ (base (att l) b) = 0 := rfl

omit [MetricSpace K] [CompactSpace K] [MetricSpace P] [CompactSpace P] in
theorem ext_block (s : S) (φ : P → ℝ) (p : P) : ext s φ (block (att l) s p) = φ p := by
  classical
  change (if s = s then φ p else 0) = φ p
  exact ite_eq_left rfl

omit [MetricSpace K] [CompactSpace K] [MetricSpace P] [CompactSpace P] in
theorem ext_block_of_ne {s i : S} (h : i ≠ s) (φ : P → ℝ) (p : P) :
    ext s φ (block (att l) i p) = 0 := by
  classical
  change (if i = s then φ p else 0) = 0
  exact ite_eq_right h

omit [CompactSpace K] in
theorem continuous_ext (hl : Continuous l) (s : S) {φ : P → ℝ} (hφ : Continuous φ) :
    Continuous (ext (l := l) s φ) := by
  refine continuous_def.2 fun O hO ↦ (isOpen_iff (continuous_att hl)).2 ⟨fun i ↦ ?_, fun b hb ↦ ?_⟩
  · by_cases h : i = s
    · subst h
      convert hO.preimage hφ using 1
      ext p
      simp only [mem_preimage, ext_block]
    · have : block (att l) i ⁻¹' (ext s φ ⁻¹' O) = {_p | (0 : ℝ) ∈ O} := by
        ext p
        simp only [mem_preimage, ext_block_of_ne h, mem_ofPred_eq]
      rw [this]
      exact isOpen_const
  · refine ⟨univ, {s}, isOpen_univ, mem_univ _, fun c _ ↦ hb, fun i hi p _ ↦ ?_⟩
    change ext s φ (block (att l) i p) ∈ O
    rw [ext_block_of_ne (by simpa using hi)]
    exact hb

theorem eberleinCompactSpace (hl : Continuous l) : EberleinCompactSpace (Space (att l)) := by
  have hcpt : CompactSpace (Space (att l)) := compactSpace (continuous_att hl)
  have hT : T2Space (Space (att l)) := t2Space
  obtain ⟨-, -, Γ₁, e₁, he₁, hf₁⟩ :=
    (CompactHausdorff.compact_metrizable_eberleinCompact (X := S × K)).out
  obtain ⟨-, -, Γ₂, e₂, he₂, hf₂⟩ :=
    (CompactHausdorff.compact_metrizable_eberleinCompact (X := P)).out
  let e : Space (att l) → (Γ₁ ⊕ S × Option Γ₂) → ℝ := fun z ↦
    Sum.elim (e₁ (proj (att l) z)) fun c ↦ ext c.1 (fun p ↦ c.2.elim 1 (e₂ p)) z
  have hc : Continuous e := by
    refine continuous_pi fun c ↦ ?_
    rcases c with γ | ⟨s, γ⟩
    · exact (continuous_apply γ).comp (he₁.continuous.comp (continuous_proj _))
    · change Continuous (ext (l := l) s fun p ↦ γ.elim 1 (e₂ p))
      refine continuous_ext hl s ?_
      cases γ with
      | none => exact continuous_const
      | some γ => exact (continuous_apply γ).comp he₂.continuous
  have hinj : Function.Injective e := by
    have key : ∀ (b : S × K) (s : S) (p : P), e (base (att l) b) ≠ e (block (att l) s p) := by
      intro b s p h
      have h1 : ext s (fun _ ↦ 1) (base (att l) b) = ext s (fun _ ↦ 1) (block (att l) s p) :=
        congrFun h (.inr (s, none))
      rw [ext_base, ext_block] at h1
      exact zero_ne_one h1
    intro z z' h
    rcases cases (att l) z with ⟨b, rfl⟩ | ⟨s, p, rfl⟩ <;>
      rcases cases (att l) z' with ⟨b', rfl⟩ | ⟨s', p', rfl⟩
    · exact congrArg _ (he₁.injective (funext fun γ ↦ congrFun h (.inl γ)))
    · exact (key _ _ _ h).elim
    · exact (key _ _ _ h.symm).elim
    · by_cases hs : s' = s
      · subst hs
        refine congrArg _ (he₂.injective (funext fun γ ↦ ?_))
        have h1 : ext s' (fun p ↦ e₂ p γ) (block (att l) s' p) =
          ext s' (fun p ↦ e₂ p γ) (block (att l) s' p') := congrFun h (.inr (s', some γ))
        rwa [ext_block, ext_block] at h1
      · have h1 : ext s (fun _ ↦ 1) (block (att l) s p) =
          ext s (fun _ ↦ 1) (block (att l) s' p') := congrFun h (.inr (s, none))
        rw [ext_block, ext_block_of_ne hs] at h1
        exact (one_ne_zero h1).elim
  refine ⟨hcpt, hT, _, e, (hc.isClosedEmbedding hinj).isEmbedding, fun z ε hε ↦ ?_⟩
  have h1 : (Sum.inl '' {γ | ε ≤ |e₁ (proj (att l) z) γ|} : Set (Γ₁ ⊕ S × Option Γ₂)).Finite :=
    (hf₁ _ ε hε).image _
  rcases cases (att l) z with ⟨b, rfl⟩ | ⟨s, p, rfl⟩
  · refine h1.subset ?_
    rintro (γ | ⟨s, γ⟩) hγ
    · exact ⟨γ, hγ, rfl⟩
    · have h2 : ε ≤ |ext s (fun p ↦ γ.elim 1 (e₂ p)) (base (att l) b)| := hγ
      rw [ext_base, abs_zero] at h2
      exact (not_lt.2 h2 hε).elim
  · have h3 : ((fun γ ↦ .inr (s, γ)) '' (insert none (some '' {γ | ε ≤ |e₂ p γ|})) :
        Set (Γ₁ ⊕ S × Option Γ₂)).Finite := (((hf₂ p ε hε).image _).insert _).image _
    refine (h1.union h3).subset ?_
    rintro (γ | ⟨s', γ⟩) hγ
    · exact .inl ⟨γ, hγ, rfl⟩
    · by_cases hs : s = s'
      · subst hs
        cases γ with
        | none => exact .inr ⟨none, mem_insert _ _, rfl⟩
        | some γ =>
          have h2 : ε ≤ |ext s (fun p ↦ e₂ p γ) (block (att l) s p)| := hγ
          rw [ext_block] at h2
          exact .inr ⟨some γ, mem_insert_of_mem _ ⟨γ, h2, rfl⟩, rfl⟩
      · have h2 : ε ≤ |ext s' (fun p ↦ γ.elim 1 (e₂ p)) (block (att l) s p)| := hγ
        rw [ext_block_of_ne hs, abs_zero] at h2
        exact (not_lt.2 h2 hε).elim

theorem firstCountableTopology (hl : Continuous l) :
    FirstCountableTopology (Space (att l)) := by
  classical
  have hg := continuous_att (l := l) hl
  refine ⟨fun z ↦ ?_⟩
  rcases cases (att l) z with ⟨⟨s, k⟩, rfl⟩ | ⟨s, p, rfl⟩
  · obtain ⟨O, hO⟩ := (𝓝 ((s, k) : S × K)).exists_antitone_basis
    let U : ℕ → Set (Space (att l)) := fun n ↦ proj (att l) ⁻¹' O n \ range (block (att l) s)
    have hU : (𝓝 (base (att l) (s, k))).HasBasis (fun _ : ℕ ↦ True) U := by
      refine ⟨fun G ↦ ⟨fun hG ↦ ?_, ?_⟩⟩
      · obtain ⟨G', hG'G, hG', hbG⟩ := mem_nhds_iff.1 hG
        obtain ⟨Q, E, hQ, hbQ, hbase, hE⟩ := exists_nhds hG' hbG
        have hQ' : Q ∩ {x | x.1 ∉ E.erase s} ∈ 𝓝 ((s, k) : S × K) := by
          refine (hQ.inter ?_).mem_nhds ⟨hbQ, Finset.notMem_erase s E⟩
          exact (E.erase s).finite_toSet.isClosed.isOpen_compl.preimage continuous_fst
        obtain ⟨n, -, hn⟩ := hO.toHasBasis.mem_iff.1 hQ'
        refine ⟨n, trivial, fun y hy ↦ hG'G ?_⟩
        obtain ⟨hy1, hy2⟩ := hy
        rcases cases (att l) y with ⟨c, rfl⟩ | ⟨i, p, rfl⟩
        · exact hbase c (hn hy1).1
        · have h1 := hn hy1
          have his : i ≠ s := fun h ↦ hy2 (h ▸ ⟨p, rfl⟩)
          exact hE i (fun h ↦ h1.2 (Finset.mem_erase.2 ⟨his, h⟩)) p h1.1
      · rintro ⟨n, -, hn⟩
        refine mem_of_superset ?_ hn
        refine inter_mem ((continuous_proj _).continuousAt.preimage_mem_nhds
          (hO.toHasBasis.mem_of_mem trivial))
          ((isClopen_range_block hg s).1.isOpen_compl.mem_nhds ?_)
        rintro ⟨p, hp⟩
        exact block_ne_base (att l) s p _ hp
    exact hU.isCountablyGenerated
  · rw [← (isOpenEmbedding_block hg s).map_nhds_eq]
    infer_instance

/-- TBE-OP-2510: the covering dimension and the small inductive dimension of a first-countable
Eberlein compactum need not coincide. -/
theorem op2510 : ¬ Opit2Ch57To70.PasynkovFirstCountableEberleinCompactDimEqInd := by
  intro H
  obtain ⟨K, _, l, _, _, _, hK, hl, hlo, -, hfib⟩ := exists_open_map
  refine not_smallInductiveDimLe_one hl hlo hfib ((H (Space (att l))
    (compactSpace (continuous_att hl)) (t2Space) (eberleinCompactSpace hl)
    (firstCountableTopology hl) 1).1 (DimBasic.coveringDimLe_iff.2 ?_))
  exact Attach.coveringDimLe (continuous_att hl) (coveringDimLe_prod small_cantor hK)
    fun _ ↦ coveringDimLe_arc

end TopologyByExample.OpenProblems.Resolved.EberleinDouble
