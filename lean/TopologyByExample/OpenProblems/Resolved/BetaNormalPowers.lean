/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Theorems.DenseProduct
import TopologyByExample.Theorems.SparseTwin006
import TopologyByExample.Theorems.TinyBundle045

/-!
# Spaces with β-normal powers are compact

Let `X` be a `T₁` space all of whose powers are β-normal. Closed subspaces of the powers are then
β-normal as well.

If `X` is not countably compact, then the product of uncountably many copies of `ℕ` is a closed
subspace of a power. Let `Aᵢ` be the set of functions that take every value other than `i` at most
once. The sets `A₀` and `A₁` are closed and disjoint. They have no open neighbourhoods with disjoint
closures, even if only `A₀ ⊆ cl U` and `A₁ ⊆ cl V` is required, since the closures of open sets are
determined by countably many coordinates.

If `X` is countably compact and not compact, let `C` be a family of closed sets with the finite
intersection property and empty intersection. For a finite set `s` of indices take a point `x_s` in
the intersection of the `C γ` with `γ ∈ s`, and let `p_s` be the pair of `x_s` and the
characteristic function of `{s}`. In the closure `K` of the set of all `p_s` these points are
isolated. Consider the closed sets `K × {1}` and `{(x, e, t) | (x, e) ∈ K, t γ = 1 → x ∈ C γ}`. A
neighbourhood of `(p_s, 1)` depends on a finite set of coordinates `t γ`; adding these repeatedly
to `s` gives a sequence whose cluster points show that the two closed sets cannot be separated as
required. This settles the part of TBE-OP-3081 on β-normality, a question of Arhangel'skii and
Ludwig; the corresponding theorem for normality is due to Noble.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BetaNormalPowers

open PearlTopologyProceedings2

private theorem betaNormal_of_isClosedEmbedding {Y Z : Type} [TopologicalSpace Y]
    [TopologicalSpace Z] {f : Y → Z} (hf : IsClosedEmbedding f) (h : IsBetaNormal Z) :
    IsBetaNormal Y := by
  intro A B hA hB hAB
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := h (f '' A) (f '' B) (hf.isClosedMap A hA)
    (hf.isClosedMap B hB) (disjoint_image_of_injective hf.injective hAB)
  have key {A : Set Y} {U : Set Z} (h : f '' A ⊆ closure (f '' A ∩ U)) :
      A ⊆ closure (A ∩ f ⁻¹' U) := by
    intro a ha
    have h1 := h (mem_image_of_mem f ha)
    rw [← image_inter_preimage] at h1
    rwa [hf.isInducing.closure_eq_preimage_closure_image]
  refine ⟨f ⁻¹' U, f ⁻¹' V, hU.preimage hf.continuous, hV.preimage hf.continuous, key hAU,
    key hBV, ?_⟩
  exact (hUV.preimage f).mono (hf.continuous.closure_preimage_subset U)
    (hf.continuous.closure_preimage_subset V)

/-! ### Countable compactness -/

/-- The functions that take every value other than `i` at most once. -/
private def almostInj (I : Type) (i : ℕ) : Set (I → ℕ) :=
  {u | ∀ α β, α ≠ β → u α = u β → u α = i}

private theorem isClosed_almostInj (I : Type) (i : ℕ) : IsClosed (almostInj I i) := by
  have : almostInj I i = ⋂ (α : I) (β : I) (_ : α ≠ β),
      (fun u : I → ℕ => (u α, u β)) ⁻¹' {p | p.1 = p.2 → p.1 = i} := by
    ext u
    simp [almostInj]
  rw [this]
  exact isClosed_iInter fun α => isClosed_iInter fun β => isClosed_iInter fun _ =>
    (isClosed_discrete _).preimage (by fun_prop)

private theorem not_betaNormal_nat (I : Type) [Uncountable I] : ¬ IsBetaNormal (I → ℕ) := by
  classical
  intro h
  have hdis : Disjoint (almostInj I 0) (almostInj I 1) := by
    refine disjoint_left.mpr fun u h0 h1 => ?_
    have hinj : Function.Injective u := by
      intro α β hαβ
      by_contra hne
      have h2 := h0 α β hne hαβ
      have h3 := h1 α β hne hαβ
      lia
    exact not_countable hinj.countable
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    h _ _ (isClosed_almostInj I 0) (isClosed_almostInj I 1) hdis
  obtain ⟨S, hS, hSU⟩ := DenseProduct.exists_countable_control hU
  have := hS.to_subtype
  obtain ⟨ρ, hρ⟩ := exists_injective_nat S
  let y (i : ℕ) (α : I) : ℕ := if h : α ∈ S then ρ ⟨α, h⟩ + 2 else i
  have hy1 (i : ℕ) (α : I) (h : α ∈ S) : y i α = ρ ⟨α, h⟩ + 2 := dite_eq_left h
  have hy2 (i : ℕ) (α : I) (h : α ∉ S) : y i α = i := dite_eq_right h
  have hy (i : ℕ) : y i ∈ almostInj I i := by
    intro α β hne hαβ
    by_cases hα : α ∈ S
    · by_cases hβ : β ∈ S
      · refine (hne ?_).elim
        rw [hy1 i α hα, hy1 i β hβ] at hαβ
        exact congrArg Subtype.val (hρ (Nat.add_right_cancel hαβ))
      · exact hαβ.trans (hy2 i β hβ)
    · exact hy2 i α hα
  have h0 : y 0 ∈ closure U := closure_mono inter_subset_right (hAU (hy 0))
  have h1 : y 1 ∈ closure V := closure_mono inter_subset_right (hBV (hy 1))
  refine disjoint_left.mp hUV (hSU (y 0) (y 1) (fun α hα => ?_) h0) h1
  rw [hy1 0 α hα, hy1 1 α hα]

private theorem countablyCompact {X : Type} [TopologicalSpace X] [T1Space X]
    (h : ∀ κ : Type, IsBetaNormal (κ → X)) : CountablyCompactSpace X := by
  by_contra hX
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_nat_of_not_countablyCompact hX
  have : Uncountable ℝ := inferInstance
  exact not_betaNormal_nat ℝ (betaNormal_of_isClosedEmbedding
    (IsClosedEmbedding.piMap fun _ : ℝ => hf) (h ℝ))

/-! ### Compactness -/

/-- The product of `X` with a Cantor cube is a closed subspace of a power of `X`. -/
private theorem betaNormal_prod {X : Type} [TopologicalSpace X] [T1Space X] [Nontrivial X]
    (h : ∀ κ : Type, IsBetaNormal (κ → X)) (J I : Type) :
    IsBetaNormal ((X × (J → Bool)) × (I → Bool)) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let f : Bool → X := fun i => cond i a b
  have hf : IsClosedEmbedding f := by
    refine .of_continuous_injective_isClosedMap continuous_of_discreteTopology ?_ fun S _ =>
      ((toFinite S).image f).isClosed
    intro i j hij
    cases i <;> cases j
    · rfl
    · exact (hab hij.symm).elim
    · exact (hab hij).elim
    · rfl
  have h1 : IsClosedEmbedding (Prod.map (Prod.map id (Pi.map fun _ : J => f))
      (Pi.map fun _ : I => f) : (X × (J → Bool)) × (I → Bool) → (X × (J → X)) × (I → X)) :=
    ((IsClosedEmbedding.id).prodMap (.piMap fun _ => hf)).prodMap (.piMap fun _ => hf)
  let e : ((Unit ⊕ J) ⊕ I → X) ≃ₜ (X × (J → X)) × (I → X) :=
    Homeomorph.sumArrowHomeomorphProdArrow.trans
      ((Homeomorph.sumArrowHomeomorphProdArrow.trans
        ((Homeomorph.funUnique Unit X).prodCongr (.refl _))).prodCongr (.refl _))
  exact betaNormal_of_isClosedEmbedding (e.symm.isClosedEmbedding.comp h1) (h _)

private theorem compact {X : Type} [TopologicalSpace X] [T1Space X] [Nontrivial X]
    (h : ∀ κ : Type, IsBetaNormal (κ → X)) : CompactSpace X := by
  classical
  have := countablyCompact h
  refine compactSpace_of_finite_subfamily_closed fun {I} C hC hempty => ?_
  by_contra! hfip
  choose x hx using hfip
  let P (s : Finset I) : X × (Finset I → Bool) := (x s, fun s' => decide (s' = s))
  let K : Set (X × (Finset I → Bool)) := closure (range P)
  have hopen (s : Finset I) : IsOpen {p : X × (Finset I → Bool) | p.2 s = true} :=
    (isOpen_discrete {true}).preimage
      (by fun_prop : Continuous fun p : X × (Finset I → Bool) => p.2 s)
  -- the points `P s` are isolated in `K`
  have hiso (s : Finset I) (p : X × (Finset I → Bool)) (hp : p ∈ K) (hs : p.2 s = true) :
      p = P s := by
    have h1 : p ∈ closure ({p : X × (Finset I → Bool) | p.2 s = true} ∩ range P) :=
      (hopen s).inter_closure ⟨hs, hp⟩
    have h2 : {p : X × (Finset I → Bool) | p.2 s = true} ∩ range P ⊆ {P s} := by
      rintro _ ⟨hs, s', rfl⟩
      have : s = s' := of_decide_eq_true hs
      rw [this]
      exact mem_singleton _
    exact closure_minimal h2 isClosed_singleton h1
  let A : Set ((X × (Finset I → Bool)) × (I → Bool)) := {q | q.1 ∈ K ∧ ∀ γ, q.2 γ = true}
  let B : Set ((X × (Finset I → Bool)) × (I → Bool)) :=
    {q | q.1 ∈ K ∧ ∀ γ, q.2 γ = false ∨ q.1.1 ∈ C γ}
  have hc (γ : I) (b : Bool) :
      IsClosed {q : (X × (Finset I → Bool)) × (I → Bool) | q.2 γ = b} :=
    (isClosed_discrete {b}).preimage
      (by fun_prop : Continuous fun q : (X × (Finset I → Bool)) × (I → Bool) => q.2 γ)
  have hA : IsClosed A := by
    have : A = Prod.fst ⁻¹' K ∩ ⋂ γ,
        {q : (X × (Finset I → Bool)) × (I → Bool) | q.2 γ = true} := by
      ext q
      simp only [A, mem_ofPred_eq, mem_inter_iff, mem_preimage, mem_iInter]
    rw [this]
    exact (isClosed_closure.preimage continuous_fst).inter (isClosed_iInter fun γ => hc γ true)
  have hB : IsClosed B := by
    have : B = Prod.fst ⁻¹' K ∩ ⋂ γ,
        ({q : (X × (Finset I → Bool)) × (I → Bool) | q.2 γ = false} ∪
          (fun q => q.1.1) ⁻¹' C γ) := by
      ext q
      simp only [B, mem_ofPred_eq, mem_inter_iff, mem_preimage, mem_iInter, mem_union]
    rw [this]
    exact (isClosed_closure.preimage continuous_fst).inter (isClosed_iInter fun γ =>
      (hc γ false).union ((hC γ).preimage (continuous_fst.comp continuous_fst)))
  have hAB : Disjoint A B := by
    refine disjoint_left.mpr fun q h1 h2 => ?_
    have : q.1.1 ∈ ⋂ γ, C γ := mem_iInter.mpr fun γ =>
      (h2.2 γ).resolve_left (by rw [h1.2 γ]; decide)
    rw [hempty] at this
    exact this
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := betaNormal_prod h (Finset I) I A B hA hB hAB
  have hPA (s : Finset I) : (P s, fun _ => true) ∈ A :=
    ⟨subset_closure (mem_range_self s), fun _ => rfl⟩
  have hPs (s : Finset I) : (P s).2 s = true := decide_eq_true rfl
  have hPU (s : Finset I) : (P s, fun _ => true) ∈ U := by
    obtain ⟨⟨p, t⟩, hs, ⟨hp, ht⟩, hq⟩ := mem_closure_iff.mp (hAU (hPA s)) _
      ((hopen s).preimage continuous_fst) (hPs s)
    obtain rfl := hiso s p hp hs
    obtain rfl : t = fun _ => true := funext ht
    exact hq
  have hG (s : Finset I) : ∃ G : Finset I, ∀ t : I → Bool, (∀ γ ∈ G, t γ = true) →
      (P s, t) ∈ U := by
    have h1 : (fun t : I → Bool => (P s, t)) ⁻¹' U ∈ 𝓝 fun _ => true :=
      (hU.preimage (by fun_prop)).mem_nhds (hPU s)
    rw [nhds_pi, Filter.mem_pi] at h1
    obtain ⟨G, hG, t, ht, hsub⟩ := h1
    refine ⟨hG.toFinset, fun u hu => hsub fun γ hγ => ?_⟩
    rw [hu γ (hG.mem_toFinset.mpr hγ)]
    exact mem_of_mem_nhds (ht γ)
  choose G hG using hG
  let s (n : ℕ) : Finset I := n.rec ∅ fun _ s => s ∪ G s
  have hs (n : ℕ) : s (n + 1) = s n ∪ G (s n) := rfl
  have hsm : Monotone s := monotone_nat_of_le_succ fun n => by
    rw [hs]
    exact Finset.subset_union_left
  let T : Set I := {γ | ∃ n, γ ∈ s n}
  let t : I → Bool := T.boolIndicator
  have htU (n : ℕ) : (P (s n), t) ∈ U := hG _ t fun γ hγ =>
    (T.mem_iff_boolIndicator γ).mp ⟨n + 1, by rw [hs]; exact Finset.mem_union_right _ hγ⟩
  have : CountablyCompactSpace (X × (Finset I → Bool)) :=
    countablyCompactSpace_prod_of_compact_right
  obtain ⟨q, -, hq⟩ := (CountablyCompactSpace.isCountablyCompact_univ
    (E := X × (Finset I → Bool))).seq_clusterPt (fun n => P (s n)) (by simp)
  have hclos {S : Set (X × (Finset I → Bool))} (hS : ∀ᶠ n in atTop, P (s n) ∈ S) :
      q ∈ closure S := mem_closure_iff_clusterPt.mpr
    (ClusterPt.mono hq (tendsto_principal.mpr hS))
  have hqU : (q, t) ∈ closure U := by
    have h1 : q ∈ closure ((fun p => (p, t)) ⁻¹' U) := hclos (.of_forall htU)
    exact (by fun_prop : Continuous fun p : X × (Finset I → Bool) =>
      (p, t)).closure_preimage_subset U h1
  have hqB : (q, t) ∈ B := by
    refine ⟨hclos (S := range P) (.of_forall fun n => mem_range_self _) , fun γ => ?_⟩
    rcases Classical.em (γ ∈ T) with ⟨m, hm⟩ | hγ
    · right
      have h1 : IsClosed (Prod.fst ⁻¹' C γ : Set (X × (Finset I → Bool))) :=
        (hC γ).preimage continuous_fst
      have h2 := hclos (S := Prod.fst ⁻¹' C γ) ((eventually_ge_atTop m).mono fun n hn =>
        mem_iInter₂.mp (hx (s n)) γ (hsm hn hm))
      rwa [h1.closure_eq] at h2
    · exact Or.inl ((T.notMem_iff_boolIndicator γ).mp hγ)
  exact disjoint_left.mp hUV hqU (closure_mono inter_subset_right (hBV hqB))

/-- A `T₁` space all of whose powers are β-normal is compact. -/
theorem op3081 : OxfordLudwigQ6AllPowersBetaNormalImpliesCompact := by
  intro X _ _ h
  rcases subsingleton_or_nontrivial X with hX | hX
  · infer_instance
  · exact compact h

end TopologyByExample.OpenProblems.Resolved.BetaNormalPowers
