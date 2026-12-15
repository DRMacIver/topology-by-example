/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# The Scott topology on the power set of `ω₁`

`TopologyByExample.ScottPowerSetOmegaOne` is the power set of `ω₁` ordered by inclusion with its
Scott topology, whose basic open sets are the principal upper sets `{A | F ⊆ A}` for finite
`F ⊆ ω₁`.

It is a $B$-space and a $d$-space, compact, connected and $T_0$ but not $T_1$. It is not radial:
the finite sets accumulate at the whole of `ω₁`, but no well-ordered family of finite sets converges
to it. If a family `(s t)` of finite sets converges to `ω₁`, every point `ξ` lies in all terms
beyond some `β ξ`, so the finite sets `G t = {ξ | β ξ ≤ t}` increase with `t` and exhaust `ω₁`;
the union of those of size at most `n` has at most `n` points, so `ω₁` would be a countable union
of finite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The power set of `ω₁` with the Scott topology of inclusion: `U` is open when every member of
`U` contains a finite set all of whose supersets are in `U`. -/
@[ext]
structure ScottPowerSetOmegaOne : Type where
  /-- The underlying set of countable ordinals. -/
  val : Set OmegaOne

namespace ScottPowerSetOmegaOne

instance : TopologicalSpace ScottPowerSetOmegaOne where
  IsOpen U :=
    ∀ A ∈ U, ∃ F : Finset OmegaOne, (F : Set OmegaOne) ⊆ A.val ∧
      ∀ B : ScottPowerSetOmegaOne, (F : Set OmegaOne) ⊆ B.val → B ∈ U
  isOpen_univ _ _ := ⟨∅, by simp, fun _ _ ↦ trivial⟩
  isOpen_inter s t hs ht A hA := by
    classical
    obtain ⟨F₁, hF₁A, hF₁s⟩ := hs A hA.1
    obtain ⟨F₂, hF₂A, hF₂t⟩ := ht A hA.2
    refine ⟨F₁ ∪ F₂, ?_, fun B hB ↦ ?_⟩
    · rw [Finset.coe_union]
      exact union_subset hF₁A hF₂A
    · rw [Finset.coe_union] at hB
      exact ⟨hF₁s B (subset_union_left.trans hB), hF₂t B (subset_union_right.trans hB)⟩
  isOpen_sUnion S hS A hA := by
    obtain ⟨U, hUS, hAU⟩ := hA
    obtain ⟨F, hFA, hFU⟩ := hS U hUS A hAU
    exact ⟨F, hFA, fun B hB ↦ ⟨U, hUS, hFU B hB⟩⟩

instance : Nonempty ScottPowerSetOmegaOne := ⟨⟨∅⟩⟩

/-- Every basic upper set `{B | F ⊆ B.val}` is open. -/
theorem isOpen_finset_upper (F : Finset OmegaOne) :
    IsOpen {B : ScottPowerSetOmegaOne | (F : Set OmegaOne) ⊆ B.val} :=
  fun _ hA ↦ ⟨F, hA, fun _ hB ↦ hB⟩

/-- The specialisation order is inclusion. -/
theorem specLE_iff {A B : ScottPowerSetOmegaOne} : SpecLE A B ↔ A.val ⊆ B.val := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · intro h n hnA
    have hmem := h {C | (({n} : Finset OmegaOne) : Set OmegaOne) ⊆ C.val}
      (isOpen_finset_upper {n}) (by simpa using hnA)
    simpa using hmem
  · intro hAB U hU hAU
    obtain ⟨F, hFA, hFU⟩ := hU A hAU
    exact hFU B (hFA.trans hAB)

/-- The space is $T_0$. -/
instance instT0Space : T0Space ScottPowerSetOmegaOne :=
  (t0Space_iff_inseparable ScottPowerSetOmegaOne).2 fun A B hAB ↦ by
    have h1 : A.val ⊆ B.val := specLE_iff.1 (specLE_iff_specializes.2 hAB.symm.specializes)
    have h2 : B.val ⊆ A.val := specLE_iff.1 (specLE_iff_specializes.2 hAB.specializes)
    exact ScottPowerSetOmegaOne.ext (Subset.antisymm h1 h2)

/-- The space is not $T_1$: the empty set specialises to the whole set. -/
theorem not_t1Space : ¬ T1Space ScottPowerSetOmegaOne := by
  intro h
  have h1 : SpecLE (⟨∅⟩ : ScottPowerSetOmegaOne) ⟨univ⟩ := specLE_iff.2 (empty_subset _)
  have h2 := (specLE_iff_specializes.1 h1).eq
  exact absurd (congrArg ScottPowerSetOmegaOne.val h2) (by simp)

/-- The space is a $B$-space. -/
instance instBSpace : BSpace ScottPowerSetOmegaOne where
  exists_open_saturation U hU A hAU := by
    obtain ⟨F, hFA, hFU⟩ := hU A hAU
    have hsat : saturation ({⟨(F : Set OmegaOne)⟩} : Set ScottPowerSetOmegaOne) =
        {B : ScottPowerSetOmegaOne | (F : Set OmegaOne) ⊆ B.val} := by
      ext B
      simp [saturation_singleton_eq, specLE_iff]
    refine ⟨⟨(F : Set OmegaOne)⟩, hFU ⟨(F : Set OmegaOne)⟩ Subset.rfl, ?_, ?_⟩
    · rw [hsat]; exact isOpen_finset_upper F
    · rw [hsat]; exact hFA

/-- The space is a $d$-space. -/
instance instDSpace : DSpace ScottPowerSetOmegaOne where
  t0 := inferInstance
  exists_lub_and_mem_closure D hDne hDdir := by
    let S : ScottPowerSetOmegaOne := ⟨⋃ A ∈ D, A.val⟩
    refine ⟨S, ⟨fun A hAD ↦ specLE_iff.2 (subset_biUnion_of_mem hAD),
      fun u hu ↦ specLE_iff.2 (iUnion₂_subset fun A hAD ↦ specLE_iff.1 (hu A hAD))⟩, ?_⟩
    rw [mem_closure_iff]
    intro U hU hSU
    obtain ⟨F, hFS, hFU⟩ := hU S hSU
    have hbound : ∀ s : Finset OmegaOne, (s : Set OmegaOne) ⊆ S.val →
        ∃ B ∈ D, (s : Set OmegaOne) ⊆ B.val := by
      intro s
      classical
      induction s using Finset.induction_on with
      | empty =>
        intro _
        obtain ⟨A₀, hA₀⟩ := hDne
        exact ⟨A₀, hA₀, by simp⟩
      | @insert n s _ ih =>
        intro hs
        have hns : n ∈ S.val := hs (Finset.mem_coe.2 (Finset.mem_insert_self n s))
        obtain ⟨A₁, hA₁D, hnA₁⟩ := mem_iUnion₂.1 hns
        obtain ⟨A₂, hA₂D, hsA₂⟩ := ih ((Finset.coe_subset.2 (Finset.subset_insert n s)).trans hs)
        obtain ⟨B, hBD, h1B, h2B⟩ := hDdir A₁ hA₁D A₂ hA₂D
        refine ⟨B, hBD, ?_⟩
        rw [Finset.coe_insert]
        exact insert_subset (specLE_iff.1 h1B hnA₁) (hsA₂.trans (specLE_iff.1 h2B))
    obtain ⟨B, hBD, hFB⟩ := hbound F hFS
    exact ⟨B, hFU B hFB, hBD⟩

/-- The space is compact: the only open set containing `∅` is the whole space. -/
instance instCompactSpace : CompactSpace ScottPowerSetOmegaOne where
  isCompact_univ := by
    have hsat : saturation ({⟨∅⟩} : Set ScottPowerSetOmegaOne) = univ := by
      ext B
      simp [saturation_singleton_eq, specLE_iff]
    rw [← hsat]
    exact isCompact_saturation_singleton (⟨∅⟩ : ScottPowerSetOmegaOne)

/-- Every nonempty open set contains the whole set `ω₁`. -/
theorem top_mem_of_nonempty {U : Set ScottPowerSetOmegaOne} (hU : IsOpen U) (hne : U.Nonempty) :
    (⟨univ⟩ : ScottPowerSetOmegaOne) ∈ U := by
  obtain ⟨A, hA⟩ := hne
  obtain ⟨F, _, hF⟩ := hU A hA
  exact hF _ (subset_univ _)

/-- The space is connected: any two nonempty open sets meet at the whole set. -/
instance instConnectedSpace : ConnectedSpace ScottPowerSetOmegaOne where
  isPreconnected_univ := by
    refine (IsPreirreducible.isPreconnected ?_)
    intro u v hu hv ⟨a, _, ha⟩ ⟨b, _, hb⟩
    exact ⟨⟨univ⟩, trivial, top_mem_of_nonempty hu ⟨a, ha⟩, top_mem_of_nonempty hv ⟨b, hb⟩⟩
  toNonempty := inferInstance

/-- If a net of finite sets converges to `ω₁`, then it has a tail containing each given point. -/
private theorem exists_tail {S : Type} [LinearOrder S] [Nonempty S] {s : S → Set OmegaOne}
    (h : Tendsto (fun t ↦ (⟨s t⟩ : ScottPowerSetOmegaOne)) atTop (𝓝 ⟨univ⟩)) (ξ : OmegaOne) :
    ∃ b : S, ∀ t, b ≤ t → ξ ∈ s t := by
  have hopen := isOpen_finset_upper {ξ}
  have hmem : (⟨univ⟩ : ScottPowerSetOmegaOne) ∈
      {B : ScottPowerSetOmegaOne | (({ξ} : Finset OmegaOne) : Set OmegaOne) ⊆ B.val} := by
    simp
  have := h (hopen.mem_nhds hmem)
  simpa [eventually_atTop] using this

/-- The space is not radial: the finite sets accumulate at `ω₁`, but no net of finite sets
converges to it. -/
theorem not_radialSpace : ¬ RadialSpace ScottPowerSetOmegaOne := by
  intro hR
  obtain ⟨S, hne, hlin, -, hSA, hlim⟩ := hR.out
    {A : ScottPowerSetOmegaOne | A.val.Finite} ⟨univ⟩ (by
      rw [mem_closure_iff]
      intro U hU hx
      obtain ⟨F, -, hF⟩ := hU _ hx
      exact ⟨⟨(F : Set OmegaOne)⟩, hF _ (by simp), F.finite_toSet⟩)
  classical
  let s : S → Set OmegaOne := fun t ↦ t.val.val
  have hfin : ∀ t : S, (s t).Finite := fun t ↦ hSA t.property
  have htend : Tendsto (fun t : S ↦ (⟨s t⟩ : ScottPowerSetOmegaOne)) atTop (𝓝 ⟨univ⟩) := by
    simpa [s] using hlim
  choose β hβ using exists_tail htend
  let G : S → Set OmegaOne := fun t ↦ {ξ | β ξ ≤ t}
  have hGs : ∀ t, G t ⊆ s t := fun t ξ hξ ↦ hβ ξ t hξ
  have hGfin : ∀ t, (G t).Finite := fun t ↦ (hfin t).subset (hGs t)
  have hGmono : ∀ {t t'}, t ≤ t' → G t ⊆ G t' := fun h ξ hξ ↦ le_trans hξ h
  let H : ℕ → Set OmegaOne := fun n ↦ {ξ | ∃ t, β ξ ≤ t ∧ (G t).ncard ≤ n}
  have hH : ∀ n, (H n).Finite := by
    intro n
    by_contra hinf
    obtain ⟨T, hTsub, hTcard⟩ := Set.Infinite.exists_subset_card_eq hinf (n + 1)
    have hex : ∀ ξ ∈ T, ∃ t, β ξ ≤ t ∧ (G t).ncard ≤ n := fun ξ hξ ↦ hTsub hξ
    choose! t ht using hex
    have hTne : T.Nonempty := by
      rw [← Finset.card_pos, hTcard]; omega
    obtain ⟨x, hxT, hxmax⟩ := Finset.exists_max_image T t hTne
    have hsub : (T : Set OmegaOne) ⊆ G (t x) := fun ξ hξ ↦
      le_trans (ht ξ hξ).1 (hxmax ξ hξ)
    have := Set.ncard_le_ncard hsub (hGfin _)
    rw [Set.ncard_coe_finset, hTcard] at this
    have := (ht x hxT).2
    omega
  have hcover : (univ : Set OmegaOne) ⊆ ⋃ n, H n := by
    intro ξ _
    exact mem_iUnion.2 ⟨(G (β ξ)).ncard, β ξ, le_rfl, le_rfl⟩
  have hcount : (univ : Set OmegaOne).Countable :=
    (countable_iUnion fun n ↦ (hH n).countable).mono hcover
  exact not_countable_univ hcount

end ScottPowerSetOmegaOne

end TopologyByExample
