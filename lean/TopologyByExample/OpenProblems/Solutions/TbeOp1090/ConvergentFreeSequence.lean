/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
public import TopologyByExample.OpenProblems.Solutions.Sapirovskii.Mapping

/-!
# Convergent free sequences of length `ω₁`

A sequence `x : ω₁ → X` is *free* if for every `α` the closures of `x '' [0, α)` and
`x '' [α, ω₁)` are disjoint. This file proves that in a compact Hausdorff space in which every
nonempty closed set contains a point of countable `π`-character (relative to that closed set), every
free sequence of length `ω₁` yields one that converges. Combined with Arhangel'skiĭ's free-sequence
theorem and Šapirovskiĭ's mapping theorem this gives the case of the theorem of Juhász and
Szentmiklóssy in which no closed subspace maps continuously onto the Cantor cube `2^{ω₁}`.

The argument works directly in the set `Z` of complete accumulation points of the tails of the free
sequence, `Z = ⋂ α, closure (x '' [α, ω₁))`, and needs no irreducible map: a point `p ∈ Z` with a
countable local `π`-base in `Z` is the limit of a free sequence of points chosen in suitable
closed sets shrinking to `p`.

## Main results

* `exists_tendsto_freeSequence_of_freeSequence`: a free sequence gives a convergent free sequence
  when every nonempty closed set has a point of countable `π`-character in it.
* `exists_tendsto_freeSequence_of_not_countablyTight`: a compact Hausdorff space that is not
  countably tight, and has no closed subspace mapping onto `2^{ω₁}`, contains a convergent free
  sequence of length `ω₁`.

## References

* I. Juhász and Z. Szentmiklóssy, *Convergent free sequences in compact spaces*,
  Proc. Amer. Math. Soc. 116 (1992) 1153–1160 (main theorem, in the case in which no closed
  subspace maps onto `2^{ω₁}`, which uses Šapirovskiĭ's theorem). The proof was consulted in
  Z. Szentmiklóssy's DSc dissertation, §1.1, not in the original paper.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

universe u

/-- A recursion on `ω₁` with countable look-back: for every `R` there is `ξ` with
`R β (ξ β) ≤ ξ α` whenever `β < α`. -/
theorem exists_omegaOne_rec_bound (R : OmegaOne → OmegaOne → OmegaOne) :
    ∃ ξ : OmegaOne → OmegaOne, ∀ α β, β < α → R β (ξ β) ≤ ξ α := by
  have hb : ∀ s : Set OmegaOne, s.Countable → ∃ b, ∀ a ∈ s, a ≤ b :=
    fun s hs ↦ OmegaOne.bddAbove_of_countable hs
  choose! bnd hbnd using hb
  let ξ : OmegaOne → OmegaOne := (wellFounded_lt (α := OmegaOne)).fix
    (fun α rec ↦ bnd (range fun b : Iio α ↦ R b (rec b b.property)))
  refine ⟨ξ, fun α β hβ ↦ ?_⟩
  have hξ : ξ α = bnd (range fun b : Iio α ↦ R b (ξ b)) :=
    WellFounded.fix_eq _ _ _
  have := (OmegaOne.countable_Iio α).to_subtype
  rw [hξ]
  exact hbnd _ (countable_range _) _ ⟨⟨β, hβ⟩, rfl⟩

section Core

variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- The core construction: `x` is free, `W α` its tail closures, `Z = ⋂ W α`, and `p ∈ Z` is
approximated by a countable family of pairs `B i ⊆ C i` (open, closed) with each `B i` meeting `Z`
and every neighbourhood of `p` containing the trace on `Z` of some `C i`. -/
theorem exists_tendsto_freeSequence_of_family (x : OmegaOne → X)
    (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    {ι : Type*} [Countable ι] (B C : ι → Set X) (hBo : ∀ i, IsOpen (B i))
    (hCc : ∀ i, IsClosed (C i)) (hBC : ∀ i, B i ⊆ C i) (p : X)
    (hp : ∀ α, p ∈ closure (x '' Ici α))
    (hBZ : ∀ i, (B i ∩ ⋂ α, closure (x '' Ici α)).Nonempty)
    (hCp : ∀ U : Set X, IsOpen U → p ∈ U → ∃ i, C i ∩ ⋂ α, closure (x '' Ici α) ⊆ U) :
    ∃ y : OmegaOne → X,
      (∀ α, Disjoint (closure (y '' Iio α)) (closure (y '' Ici α))) ∧ Tendsto y atTop (𝓝 p) := by
  classical
  set W : OmegaOne → Set X := fun α ↦ closure (x '' Ici α)
  set Z : Set X := ⋂ α, W α
  have hWc : ∀ α, IsClosed (W α) := fun α ↦ isClosed_closure
  have hWanti : Antitone W := fun α β h ↦ closure_mono (image_mono (Ici_subset_Ici.2 h))
  have hxW : ∀ α β, α ≤ β → x β ∈ W α := fun α β h ↦ subset_closure ⟨β, h, rfl⟩
  have hpZ : p ∈ Z := mem_iInter.2 hp
  -- (K): an open set meeting `Z` contains `x β` for unboundedly many `β`.
  have hK : ∀ G : Set X, IsOpen G → (G ∩ Z).Nonempty → ∀ γ, ∃ β, γ ≤ β ∧ x β ∈ G := by
    rintro G hG ⟨z, hzG, hzZ⟩ γ
    obtain ⟨_, hw, ⟨β, hβ, rfl⟩⟩ :=
      mem_closure_iff.1 (mem_iInter.1 hzZ γ) G hG hzG
    exact ⟨β, hβ, hw⟩
  -- The families `𝒰 α` and the closed sets `F α`.
  let 𝒰 : OmegaOne → Set (Set X) := fun α ↦
    {U | IsOpen U ∧ p ∈ U ∧ ∀ i, C i ∩ Z ⊆ U → C i ∩ W α ⊆ U}
  let F : OmegaOne → Set X := fun α ↦ ⋂ U : 𝒰 α, closure (U : Set X)
  have h𝒰mono : ∀ α β, α ≤ β → 𝒰 α ⊆ 𝒰 β := by
    rintro α β h U ⟨hUo, hpU, hU⟩
    exact ⟨hUo, hpU, fun i hi ↦ (inter_subset_inter_right _ (hWanti h)).trans (hU i hi)⟩
  have hFanti : ∀ α β, α ≤ β → F β ⊆ F α := by
    intro α β h y hy
    exact mem_iInter.2 fun U ↦ mem_iInter.1 hy ⟨U, h𝒰mono α β h U.property⟩
  have huniv : ∀ α, univ ∈ 𝒰 α := fun α ↦ ⟨isOpen_univ, mem_univ _, fun _ _ ↦ subset_univ _⟩
  have hinter : ∀ α, ∀ U ∈ 𝒰 α, ∀ V ∈ 𝒰 α, U ∩ V ∈ 𝒰 α := by
    rintro α U ⟨hUo, hpU, hU⟩ V ⟨hVo, hpV, hV⟩
    refine ⟨hUo.inter hVo, ⟨hpU, hpV⟩, fun i hi ↦ subset_inter ?_ ?_⟩
    · exact hU i (hi.trans inter_subset_left)
    · exact hV i (hi.trans inter_subset_right)
  -- (b): the sets `F α` shrink to `p`.
  have hb : ∀ U : Set X, IsOpen U → p ∈ U → ∃ α, F α ⊆ U := by
    intro U hUo hpU
    obtain ⟨t, htn, htc, htU⟩ := exists_mem_nhds_isClosed_subset (hUo.mem_nhds hpU)
    set U' := interior t
    have hU'o : IsOpen U' := isOpen_interior
    have hpU' : p ∈ U' := mem_interior_iff_mem_nhds.2 htn
    have hU'U : closure U' ⊆ U :=
      (closure_minimal interior_subset htc).trans htU
    have hα : ∀ i, ∃ α, C i ∩ Z ⊆ U' → C i ∩ W α ⊆ U' := by
      intro i
      by_cases hi : C i ∩ Z ⊆ U'
      · have hdir : Directed (· ⊇ ·) fun α ↦ C i ∩ W α := fun α β ↦
          ⟨max α β, inter_subset_inter_right _ (hWanti (le_max_left _ _)),
            inter_subset_inter_right _ (hWanti (le_max_right _ _))⟩
        have hcl : ∀ α, IsClosed (C i ∩ W α) := fun α ↦ (hCc i).inter (hWc α)
        have hsub : (⋂ α, C i ∩ W α) ⊆ U' := by
          rw [← inter_iInter]; exact hi
        obtain ⟨α, hα⟩ := exists_subset_nhds_of_isCompact' hdir
          (fun α ↦ (hcl α).isCompact) hcl (hU'o.mem_nhdsSet.2 hsub)
        exact ⟨α, fun _ ↦ hα⟩
      · exact ⟨Classical.arbitrary _, fun h ↦ (hi h).elim⟩
    choose α hα using hα
    obtain ⟨α₀, hα₀⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
    have hU'mem : U' ∈ 𝒰 α₀ := ⟨hU'o, hpU', fun i hi ↦
      (inter_subset_inter_right _ (hWanti (hα₀ ⟨i, rfl⟩))).trans (hα i hi)⟩
    exact ⟨α₀, (iInter_subset (fun U : 𝒰 α₀ ↦ closure (U : Set X)) ⟨U', hU'mem⟩).trans hU'U⟩
  -- (c): points of `F α ∩ W ξ` in the closure of an initial segment of `x`.
  have hc : ∀ α ξ, ∃ η, ξ ≤ η ∧ ∃ y, y ∈ F α ∧ y ∈ W ξ ∧ y ∈ closure (x '' Iio η) := by
    intro α ξ
    have hβ : ∀ i, ∃ β, max α ξ ≤ β ∧ x β ∈ B i := fun i ↦ hK (B i) (hBo i) (hBZ i) _
    choose β hβle hβB using hβ
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range β)
    obtain ⟨η, hη⟩ := exists_gt (max b ξ)
    have hβη : ∀ i, β i < η := fun i ↦ (hb ⟨i, rfl⟩).trans_lt ((le_max_left _ _).trans_lt hη)
    set K := closure (x '' Iio η)
    let t : 𝒰 α → Set X := fun U ↦ closure (U : Set X) ∩ W ξ ∩ K
    have htc : ∀ U, IsClosed (t U) := fun U ↦
      (isClosed_closure.inter (hWc ξ)).inter isClosed_closure
    have : Nonempty (𝒰 α) := ⟨⟨univ, huniv α⟩⟩
    have hne : (⋂ U, t U).Nonempty := by
      refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed t ?_ ?_
        (fun U ↦ (htc U).isCompact) htc
      · intro U V
        refine ⟨⟨U ∩ V, hinter α U U.property V V.property⟩, ?_, ?_⟩
        · exact inter_subset_inter_left _
            (inter_subset_inter_left _ (closure_mono inter_subset_left))
        · exact inter_subset_inter_left _
            (inter_subset_inter_left _ (closure_mono inter_subset_right))
      · rintro ⟨U, hUo, hpU, hU⟩
        obtain ⟨i, hi⟩ := hCp U hUo hpU
        have hαβ : α ≤ β i := (le_max_left _ _).trans (hβle i)
        have hξβ : ξ ≤ β i := (le_max_right _ _).trans (hβle i)
        exact ⟨x (β i), ⟨subset_closure (hU i hi ⟨hBC i (hβB i), hxW _ _ hαβ⟩),
          hxW _ _ hξβ⟩, subset_closure ⟨β i, hβη i, rfl⟩⟩
    obtain ⟨y, hy⟩ := hne
    rw [mem_iInter] at hy
    exact ⟨η, (le_max_right _ _).trans hη.le, y, mem_iInter.2 fun U ↦ (hy U).1.1,
      (hy ⟨univ, huniv α⟩).1.2, (hy ⟨univ, huniv α⟩).2⟩
  -- The new sequence.
  choose η hξη y hyF hyW hyK using hc
  obtain ⟨ξ, hξ⟩ := exists_omegaOne_rec_bound η
  have hξmono : Monotone ξ := by
    intro β α h
    rcases h.lt_or_eq with h | rfl
    · exact (hξη β (ξ β)).trans (hξ α β h)
    · exact le_rfl
  refine ⟨fun α ↦ y α (ξ α), fun β ↦ ?_, ?_⟩
  · refine (hfree (ξ β)).mono ?_ ?_
    · refine closure_minimal ?_ isClosed_closure
      rintro _ ⟨γ, hγ, rfl⟩
      exact closure_mono (image_mono (Iio_subset_Iio (hξ β γ hγ))) (hyK γ (ξ γ))
    · refine closure_minimal ?_ (hWc _)
      rintro _ ⟨γ, hγ, rfl⟩
      exact hWanti (hξmono hγ) (hyW γ (ξ γ))
  · refine tendsto_nhds.2 fun U hUo hpU ↦ ?_
    obtain ⟨α₀, hα₀⟩ := hb U hUo hpU
    exact mem_atTop_sets.2 ⟨α₀, fun α hα ↦ hα₀ (hFanti α₀ α hα (hyF α (ξ α)))⟩

/-- A free sequence of length `ω₁` in a compact Hausdorff space gives a convergent free sequence of
length `ω₁`, provided every nonempty closed set `F` contains a point with a countable local
`π`-base in `F`. -/
theorem exists_tendsto_freeSequence_of_freeSequence (x : OmegaOne → X)
    (hfree : ∀ α, Disjoint (closure (x '' Iio α)) (closure (x '' Ici α)))
    (hπ : ∀ F : Set X, IsClosed F → F.Nonempty →
      ∃ z : F, ∃ 𝒱 : Set (Set F), Sapirovskii.IsLocalPiBase z 𝒱 ∧ 𝒱.Countable) :
    ∃ y : OmegaOne → X, ∃ p : X,
      (∀ α, Disjoint (closure (y '' Iio α)) (closure (y '' Ici α))) ∧
        Tendsto y atTop (𝓝 p) := by
  classical
  set Z : Set X := ⋂ α, closure (x '' Ici α)
  have hZc : IsClosed Z := isClosed_iInter fun _ ↦ isClosed_closure
  have hZne : Z.Nonempty := by
    refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ ?_
      (fun α ↦ ⟨x α, subset_closure ⟨α, le_refl α, rfl⟩⟩)
      (fun _ ↦ isClosed_closure.isCompact) fun _ ↦ isClosed_closure
    intro α β
    exact ⟨max α β, closure_mono (image_mono (Ici_subset_Ici.2 (le_max_left _ _))),
      closure_mono (image_mono (Ici_subset_Ici.2 (le_max_right _ _)))⟩
  obtain ⟨z, 𝒱, ⟨h𝒱o, h𝒱b⟩, h𝒱c⟩ := hπ Z hZc hZne
  have : Countable 𝒱 := h𝒱c.to_subtype
  have hpair : ∀ V : 𝒱, ∃ B C : Set X, IsOpen B ∧ IsClosed C ∧ B ⊆ C ∧ (B ∩ Z).Nonempty ∧
      ∀ w : Z, (w : X) ∈ C → w ∈ (V : Set Z) := by
    rintro ⟨V, hV⟩
    obtain ⟨hVo, q, hq⟩ := h𝒱o V hV
    obtain ⟨t, hto, rfl⟩ := isOpen_induced_iff.1 hVo
    obtain ⟨s, hsn, hsc, hst⟩ := exists_mem_nhds_isClosed_subset (hto.mem_nhds hq)
    exact ⟨interior s, s, isOpen_interior, hsc, interior_subset,
      ⟨q, mem_interior_iff_mem_nhds.2 hsn, q.property⟩, fun w hw ↦ hst hw⟩
  choose B C hBo hCc hBC hBZ hCV using hpair
  obtain ⟨y, hy, hyt⟩ := exists_tendsto_freeSequence_of_family x hfree B C hBo hCc hBC z
    (fun α ↦ mem_iInter.1 z.property α) hBZ (by
      intro U hUo hpU
      obtain ⟨V, hV, hVU⟩ := h𝒱b (Subtype.val ⁻¹' U) (hUo.preimage continuous_subtypeVal) hpU
      exact ⟨⟨V, hV⟩, fun w ⟨hwC, hwZ⟩ ↦ hVU (hCV ⟨V, hV⟩ ⟨w, hwZ⟩ hwC)⟩)
  exact ⟨y, z, hy, hyt⟩

end Core

/-- **Juhász–Szentmiklóssy** (1992), in the case in which no closed subspace maps continuously
onto the Cantor cube `2^{ω₁}`: a compact Hausdorff space that is not countably tight contains a
free sequence of length `ω₁` converging to a point. -/
theorem exists_tendsto_freeSequence_of_not_countablyTight {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hnt : ¬ CountablyTightSpace X)
    (hX : ¬ ∃ Y : Set X, IsClosed Y ∧
      ∃ φ : Y → OmegaOne → Bool, Continuous φ ∧ Function.Surjective φ) :
    ∃ y : OmegaOne → X, ∃ p : X,
      (∀ α, Disjoint (closure (y '' Iio α)) (closure (y '' Ici α))) ∧
        Tendsto y atTop (𝓝 p) := by
  obtain ⟨x, hx⟩ := CompactHausdorff.compact_t2_not_countablyTight_exists_free_sequence hnt
  exact exists_tendsto_freeSequence_of_freeSequence x hx fun F hF hne ↦
    Sapirovskii.exists_countable_isLocalPiBase_of_not_surjective_cube_omegaOne
      (Sapirovskii.not_surjective_cube_of_not_isClosed_surjective_cantorCube hX) hF hne

end TopologyByExample.OpenProblems.Solutions.TbeOp1090
