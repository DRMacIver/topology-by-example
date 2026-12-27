/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.OCA
public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.OpenColouring.Statement

/-!
# `TopologyByExample.Axioms.OCAReduction`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Axioms.Independence.OCAFull
section _Consolidated_001

/-!
# Todorčević's Open Coloring Axiom on subsets of Baire space

`SetTheory.OCABaire` is the Open Coloring Axiom for arbitrary subsets of Baire space `ℕ → ℕ`: it is
`SetTheory.OCAAleph1` without the restriction `#X ≤ ℵ₁`. This file proves faithfulness of the
first-order sentence `ocaSentence` (`TopologyByExample.Forcing.OCAIn`) at the ambient universe
`Set.univ : Set ZFSet.{0}`, exactly as for `OCAAleph1`.

## Main results

* `SetTheory.OCABaire`: the statement.
* `SetTheory.ocaBaire_of_oca`: `OCA → OCABaire`; `SetTheory.ocaAleph1_of_ocaBaire`.
* `ocaIn_univ_iff`: `OCAIn Set.univ ↔ OCABaire`.
* `satisfies_ocaSentence_univ_iff`: `Satisfies Set.univ ocaSentence ↔ OCABaire`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.SetTheory

/-- **Todorčević's Open Coloring Axiom for subsets of Baire space**: for every `X ⊆ (ℕ → ℕ)` and
every symmetric open `K₀ ⊆ (ℕ → ℕ) × (ℕ → ℕ)`, either `X` has an uncountable `K₀`-homogeneous
subset, or `X` is covered by countably many `K₁`-homogeneous subsets. -/
def OCABaire : Prop :=
  ∀ (X : Set (ℕ → ℕ)) (K₀ : Set ((ℕ → ℕ) × (ℕ → ℕ))),
    IsOpen K₀ → (∀ x y, (x, y) ∈ K₀ → (y, x) ∈ K₀) →
    (∃ H : Set (ℕ → ℕ), H ⊆ X ∧ ¬ H.Countable ∧
      ∀ x ∈ H, ∀ y ∈ H, x ≠ y → (x, y) ∈ K₀) ∨
    (∃ C : ℕ → Set (ℕ → ℕ), X ⊆ ⋃ n, C n ∧
      ∀ n, ∀ x ∈ C n, ∀ y ∈ C n, x ≠ y → (x, y) ∉ K₀)

/-- The axiom for all subsets of Baire space implies it for those of size `≤ ℵ₁`. -/
theorem ocaAleph1_of_ocaBaire (h : OCABaire) : OCAAleph1 :=
  fun X _ K₀ hK₀open hK₀symm => h X K₀ hK₀open hK₀symm

/-- Full `OCA` on separable metric spaces implies `OCABaire`. -/
theorem ocaBaire_of_oca (hOCA : OCA) : OCABaire := by
  intro X K₀ hK₀open hK₀symm
  let : MetricSpace (ℕ → ℕ) := TopologicalSpace.metrizableSpaceMetric (ℕ → ℕ)
  let K₀' : Set (X × X) := (fun p : X × X => (p.1.val, p.2.val)) ⁻¹' K₀
  have hK₀'open : IsOpen K₀' :=
    hK₀open.preimage (continuous_subtypeVal.prodMap continuous_subtypeVal)
  have hK₀'symm : ∀ x y : X, (x, y) ∈ K₀' → (y, x) ∈ K₀' := fun x y h => hK₀symm x.val y.val h
  rcases hOCA X K₀' hK₀'open hK₀'symm with ⟨H, hHunc, hHhom⟩ | ⟨C, hCcov, hChom⟩
  · left
    refine ⟨Subtype.val '' H, Subtype.coe_image_subset X H, ?_, ?_⟩
    · intro hcnt
      exact hHunc ((hcnt.preimage Subtype.val_injective).mono (Set.subset_preimage_image _ _))
    · rintro _ ⟨x, hxH, rfl⟩ _ ⟨y, hyH, rfl⟩ hne
      exact hHhom x hxH y hyH (fun h => hne (congrArg Subtype.val h))
  · right
    refine ⟨fun n => Subtype.val '' C n, ?_, ?_⟩
    · intro x hx
      have hxU : (⟨x, hx⟩ : X) ∈ ⋃ n, C n := by rw [hCcov]; trivial
      obtain ⟨n, hxn⟩ := Set.mem_iUnion.mp hxU
      exact Set.mem_iUnion.mpr ⟨n, ⟨x, hx⟩, hxn, rfl⟩
    · rintro n _ ⟨x, hxC, rfl⟩ _ ⟨y, hyC, rfl⟩ hne
      exact hChom n x hxC y hyC (fun h => hne (congrArg Subtype.val h))

end TopologyByExample.SetTheory

namespace TopologyByExample.Forcing

open SetTheory

private theorem codeNatFunFamily_mem_iff {F : Set (ℕ → ℕ)} {x : ZFSet.{0}} :
    x ∈ codeNatFunFamily F ↔ ∃ f ∈ F, codeNatFun f = x := by
  rw [codeNatFunFamily, ZFSet.mem_sep]
  exact ⟨And.right, fun ⟨f, hf, hEq⟩ => ⟨hEq ▸ codeNatFun_mem_omegaFunsIn f, f, hf, hEq⟩⟩

/-- `OCAIn` evaluated in the ambient universe `Set.univ : Set ZFSet.{0}` agrees with
`SetTheory.OCABaire`. -/
theorem ocaIn_univ_iff :
    OCAIn (Set.univ : Set ZFSet.{0}) ↔ OCABaire := by
  constructor
  · intro hOCA X K₀ hK₀open hK₀symm
    let X_zf := codeNatFunFamily X
    have hXsub :
        X_zf ⊆ TransitiveModel.funsIn (Set.univ : Set ZFSet.{0}) ZFSet.omega ZFSet.omega := by
      rw [oca_funsIn_omega_eq_omegaFunsIn]
      exact codeNatFunFamily_subset X
    let B : ZFSet.{0} := ZFSet.sep
      (fun pr => ∃ s ∈ finSeqs ZFSet.omega.{0}, ∃ t ∈ finSeqs ZFSet.omega.{0},
        pr = ZFSet.pair s t ∧ baireCylinder s ×ˢ baireCylinder t ⊆ K₀)
      (ZFSet.prod (finSeqs ZFSet.omega.{0}) (finSeqs ZFSet.omega.{0}))
    have hBsymm : OCABasisSymm B := by
      intro s t hst
      obtain ⟨hprod, s', hs', t', ht', hEq, hsub⟩ := ZFSet.mem_sep.mp hst
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht', hs'⟩, t, ht', s, hs', rfl, ?_⟩
      rintro ⟨f, g⟩ ⟨hf, hg⟩
      exact hK₀symm g f (hsub ⟨hg, hf⟩)
    have hBiff : ∀ f g : ℕ → ℕ, OCAOpenPair B (codeNatFun f) (codeNatFun g) ↔ (f, g) ∈ K₀ := by
      intro f g
      constructor
      · rintro ⟨s, _, t, _, hst, hsf, htg⟩
        obtain ⟨_, s', _, t', _, hEq, hsub⟩ := ZFSet.mem_sep.mp hst
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact hsub ⟨hsf, htg⟩
      · intro hfg
        obtain ⟨n, hsub⟩ := exists_prefix_prod_subset_of_isOpen hK₀open hfg
        refine ⟨codeNatPrefix f n, codeNatPrefix_mem_finSeqs f n,
          codeNatPrefix g n, codeNatPrefix_mem_finSeqs g n, ?_,
          codeNatPrefix_subset_codeNatFun_iff.mpr fun _ _ => rfl,
          codeNatPrefix_subset_codeNatFun_iff.mpr fun _ _ => rfl⟩
        exact ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨codeNatPrefix_mem_finSeqs f n, codeNatPrefix_mem_finSeqs g n⟩,
           codeNatPrefix f n, codeNatPrefix_mem_finSeqs f n,
           codeNatPrefix g n, codeNatPrefix_mem_finSeqs g n, rfl, hsub⟩
    rcases hOCA X_zf (Set.mem_univ _) hXsub B (Set.mem_univ _) ZFSet.sep_subset hBsymm with
      ⟨H_zf, -, hHsub, hHunc, hHhom⟩ | ⟨C_zf, -, hCfunc, hCcov, hChom⟩
    · left
      let H : Set (ℕ → ℕ) := {f | codeNatFun f ∈ H_zf}
      have hHcard : ZFSet.card H_zf = #H := by
        refine card_eq_of_mem_iff_image codeNatFun_injective fun x => ?_
        constructor
        · intro hx
          obtain ⟨f, _, rfl⟩ := codeNatFunFamily_mem_iff.mp (hHsub hx)
          exact ⟨f, hx, rfl⟩
        · rintro ⟨f, hf, rfl⟩
          exact hf
      refine ⟨H, fun f hf => codeNatFun_mem_codeNatFunFamily_iff.mp (hHsub hf), ?_, ?_⟩
      · intro hcnt
        rw [isCountableIn_univ_iff, hHcard] at hHunc
        exact hHunc (Cardinal.le_aleph0_iff_set_countable.mpr hcnt)
      · intro f hf g hg hne
        exact (hBiff f g).mp (hHhom _ hf _ hg (fun h => hne (codeNatFun_injective h)))
    · right
      let C : ℕ → Set (ℕ → ℕ) := fun n => {f | codeNatFun f ∈ apply C_zf (zfNat.{0} n)}
      refine ⟨C, fun f hf => ?_, fun n f hf g hg hne hfg => ?_⟩
      · obtain ⟨wn, hwn, hfC⟩ := hCcov (codeNatFun f) (codeNatFun_mem_codeNatFunFamily_iff.mpr hf)
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hwn
        exact Set.mem_iUnion.mpr ⟨n, hfC⟩
      · exact hChom (zfNat.{0} n) (zfNat_mem_omega n) _ hf _ hg
          (fun h => hne (codeNatFun_injective h)) ((hBiff f g).mpr hfg)
  · intro hOCA X_zf _ hXsub B _ hBsub hBsymm
    rw [oca_funsIn_omega_eq_omegaFunsIn] at hXsub
    let X : Set (ℕ → ℕ) := {f | codeNatFun f ∈ X_zf}
    have hXeq : codeNatFunFamily X = X_zf := by
      ext x
      rw [codeNatFunFamily_mem_iff]
      constructor
      · rintro ⟨f, hf, rfl⟩
        exact hf
      · intro hx
        refine ⟨decodeNatFun x, ?_, codeNatFun_decodeNatFun (hXsub hx)⟩
        change codeNatFun (decodeNatFun x) ∈ X_zf
        rwa [codeNatFun_decodeNatFun (hXsub hx)]
    let K₀ : Set ((ℕ → ℕ) × (ℕ → ℕ)) :=
      {p | OCAOpenPair B (codeNatFun p.1) (codeNatFun p.2)}
    have hK₀open : IsOpen K₀ := by
      have hEq : K₀ = ⋃ pr : {pr : ZFSet.{0} // pr ∈ B},
          ⋃ s : {s : ZFSet.{0} // s ∈ finSeqs ZFSet.omega.{0}},
          ⋃ t : {t : ZFSet.{0} // t ∈ finSeqs ZFSet.omega.{0}},
          ⋃ (_ : pr.val = ZFSet.pair s.val t.val),
            baireCylinder s.val ×ˢ baireCylinder t.val := by
        ext ⟨f, g⟩
        simp only [K₀, Set.mem_ofPred_eq, Set.mem_iUnion, OCAOpenPair, Set.mem_prod, baireCylinder]
        constructor
        · rintro ⟨s, hs, t, ht, hst, hsf, htg⟩
          exact ⟨⟨ZFSet.pair s t, hst⟩, ⟨s, hs⟩, ⟨t, ht⟩, rfl, hsf, htg⟩
        · rintro ⟨⟨pr, hpr⟩, ⟨s, hs⟩, ⟨t, ht⟩, rfl, hsf, htg⟩
          exact ⟨s, hs, t, ht, hpr, hsf, htg⟩
      rw [hEq]
      refine isOpen_iUnion fun _ => isOpen_iUnion fun s => isOpen_iUnion fun t =>
        isOpen_iUnion fun _ =>
          (isOpen_baireCylinder s.property).prod (isOpen_baireCylinder t.property)
    have hK₀symm : ∀ f g, (f, g) ∈ K₀ → (g, f) ∈ K₀ := fun f g h =>
      oca_openPair_symm hBsymm h
    rcases hOCA X K₀ hK₀open hK₀symm with ⟨H, hHsub, hHunc, hHhom⟩ | ⟨C, hCcov, hChom⟩
    · left
      refine ⟨codeNatFunFamily H, Set.mem_univ _, ?_, ?_, ?_⟩
      · intro x hx
        obtain ⟨f, hfH, rfl⟩ := codeNatFunFamily_mem_iff.mp hx
        exact hHsub hfH
      · rw [isCountableIn_univ_iff]
        have hcard : ZFSet.card (codeNatFunFamily H) = #H :=
          card_eq_of_mem_iff_image codeNatFun_injective fun x => codeNatFunFamily_mem_iff
        rw [hcard, Cardinal.le_aleph0_iff_set_countable]
        exact hHunc
      · intro x hx y hy hne
        obtain ⟨f, hfH, rfl⟩ := codeNatFunFamily_mem_iff.mp hx
        obtain ⟨g, hgH, rfl⟩ := codeNatFunFamily_mem_iff.mp hy
        exact hHhom f hfH g hgH (fun h => hne (congrArg codeNatFun h))
    · right
      let C_zf : ZFSet.{0} := funGraph ZFSet.omega.{0} fun wn =>
        codeNatFunFamily (C (mem_omega_iff.mp wn.property).choose ∩ X)
      have hCapp : ∀ n : ℕ, apply C_zf (zfNat.{0} n) = codeNatFunFamily (C n ∩ X) := fun n => by
        rw [apply_funGraph _ (zfNat_mem_omega n)]
        have hEq : (mem_omega_iff.mp (zfNat_mem_omega n)).choose = n :=
          zfNat_injective (mem_omega_iff.mp (zfNat_mem_omega n)).choose_spec.symm
        rw [hEq]
      refine ⟨C_zf, Set.mem_univ _,
        isFunc_funGraph fun wn => mem_powersetIn_univ.mpr fun x hx => ?_,
        fun x hx => ?_, fun wn hwn x hx y hy hne => ?_⟩
      · obtain ⟨f, ⟨_, hfX⟩, rfl⟩ := codeNatFunFamily_mem_iff.mp hx
        exact hfX
      · rw [← hXeq] at hx
        obtain ⟨f, hfX, rfl⟩ := codeNatFunFamily_mem_iff.mp hx
        obtain ⟨n, hfn⟩ := Set.mem_iUnion.mp (hCcov hfX)
        refine ⟨zfNat.{0} n, zfNat_mem_omega n, ?_⟩
        rw [hCapp n, codeNatFun_mem_codeNatFunFamily_iff]
        exact ⟨hfn, hfX⟩
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hwn
        rw [hCapp n] at hx hy
        obtain ⟨f, ⟨hfC, _⟩, rfl⟩ := codeNatFunFamily_mem_iff.mp hx
        obtain ⟨g, ⟨hgC, _⟩, rfl⟩ := codeNatFunFamily_mem_iff.mp hy
        exact hChom n f hfC g hgC (fun h => hne (congrArg codeNatFun h))


/-- The sentence `ocaSentence`, read in the universe `ZFSet.{0}`, says `SetTheory.OCABaire`. -/
theorem satisfies_ocaSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) ocaSentence ↔ OCABaire :=
  satisfies_ocaSentence.trans ocaIn_univ_iff

end TopologyByExample.Forcing

end
end _Consolidated_001

-- Source: TopologyByExample.Axioms.OCAReduction
section _Consolidated_002

/-!
# Reducing the Open Coloring Axiom to subsets of Baire space

Todorčević's Open Coloring Axiom for separable metric spaces (`SetTheory.OCA`) follows from the
axiom for subsets of Baire space (`SetTheory.OCABaire`). A separable metric space `X` is second
countable; fix an enumeration `e : ℕ → Set X` of a countable base `b` and send `x` to the
characteristic sequence `Φ x n = [x ∈ e n]`. The map `Φ` is injective, and for an open symmetric
`K₀ ⊆ X × X` the set
`O = ⋃ {(f, g) | f n = 1 ∧ g m = 1 : e n ×ˢ e m ⊆ K₀}`
is open in Baire space squared and satisfies `(Φ x, Φ y) ∈ O ↔ (x, y) ∈ K₀`. Symmetrising `O`
gives an open symmetric colouring of `Φ[X]` whose homogeneous sets pull back to those of `X`.

## Main results

* `SetTheory.oca_of_ocaBaire`: `OCABaire → OCA`.
* `SetTheory.ocaBaire_iff_oca`: the two statements are equivalent.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SetTheory

/-- **Reduction of separable metric spaces to Baire space**: `OCABaire` implies `OCA`. -/
theorem oca_of_ocaBaire (h : OCABaire) : OCA := by
  intro X _ _ K₀ hK₀open hK₀symm
  rcases isEmpty_or_nonempty X with hX | hX
  · right
    exact ⟨fun _ => ∅, by ext x; exact hX.elim x, fun _ x => by simp⟩
  obtain ⟨b, hbc, -, hbase⟩ := TopologicalSpace.exists_countable_basis X
  have hbne : b.Nonempty := by
    obtain ⟨x⟩ := hX
    obtain ⟨U, hU, hxU, -⟩ := hbase.exists_subset_of_mem_open (Set.mem_univ x) isOpen_univ
    exact ⟨U, hU⟩
  obtain ⟨e, he⟩ := hbc.exists_eq_range hbne
  have hbase' : TopologicalSpace.IsTopologicalBasis (Set.range e) := he ▸ hbase
  classical
  let Φ : X → ℕ → ℕ := fun x n => if x ∈ e n then 1 else 0
  have hΦ1 : ∀ x n, Φ x n = 1 ↔ x ∈ e n := fun x n => by
    by_cases hx : x ∈ e n <;> simp [Φ, hx]
  have hΦinj : Function.Injective Φ := by
    intro x y hxy
    by_contra hne
    obtain ⟨U, hU, hxU, hUy⟩ : ∃ U ∈ Set.range e, x ∈ U ∧ U ⊆ ({y}ᶜ : Set X) :=
      hbase'.exists_subset_of_mem_open (show x ∈ ({y}ᶜ : Set X) from hne)
        isOpen_compl_singleton
    obtain ⟨n, rfl⟩ := hU
    have h1 : y ∈ e n := by
      rw [← hΦ1, ← hxy, hΦ1]; exact hxU
    exact hUy h1 rfl
  let O : Set ((ℕ → ℕ) × (ℕ → ℕ)) :=
    ⋃ (n : ℕ) (m : ℕ) (_ : e n ×ˢ e m ⊆ K₀), {p | p.1 n = 1} ∩ {p | p.2 m = 1}
  have hOopen : IsOpen O := by
    refine isOpen_iUnion fun n => isOpen_iUnion fun m => isOpen_iUnion fun _ => ?_
    refine IsOpen.inter ?_ ?_
    · exact show IsOpen ((fun p : (ℕ → ℕ) × (ℕ → ℕ) => p.1 n) ⁻¹' {1}) from
        (isOpen_discrete ({1} : Set ℕ)).preimage ((continuous_apply n).comp continuous_fst)
    · exact show IsOpen ((fun p : (ℕ → ℕ) × (ℕ → ℕ) => p.2 m) ⁻¹' {1}) from
        (isOpen_discrete ({1} : Set ℕ)).preimage ((continuous_apply m).comp continuous_snd)
  have hO : ∀ x y, (Φ x, Φ y) ∈ O ↔ (x, y) ∈ K₀ := by
    intro x y
    constructor
    · intro hxy
      simp only [O, Set.mem_iUnion, Set.mem_inter_iff, Set.mem_ofPred_eq] at hxy
      obtain ⟨n, m, hsub, hx, hy⟩ := hxy
      exact hsub ⟨(hΦ1 x n).mp hx, (hΦ1 y m).mp hy⟩
    · intro hxy
      obtain ⟨s, ⟨u, hu, v, hv, rfl⟩, hxyS, hsK⟩ :=
        (hbase'.prod hbase').exists_subset_of_mem_open hxy hK₀open
      obtain ⟨n, rfl⟩ := hu
      obtain ⟨m, rfl⟩ := hv
      simp only [O, Set.mem_iUnion, Set.mem_inter_iff, Set.mem_ofPred_eq]
      exact ⟨n, m, hsK, (hΦ1 x n).mpr hxyS.1, (hΦ1 y m).mpr hxyS.2⟩
  let K₀' : Set ((ℕ → ℕ) × (ℕ → ℕ)) := O ∩ Prod.swap ⁻¹' O
  have hK₀'open : IsOpen K₀' := hOopen.inter (hOopen.preimage continuous_swap)
  have hK₀'symm : ∀ f g, (f, g) ∈ K₀' → (g, f) ∈ K₀' := fun f g hfg => ⟨hfg.2, hfg.1⟩
  have hK : ∀ x y, (Φ x, Φ y) ∈ K₀' ↔ (x, y) ∈ K₀ := by
    intro x y
    refine ⟨fun hxy => (hO x y).mp hxy.1, fun hxy => ⟨(hO x y).mpr hxy, ?_⟩⟩
    exact (hO y x).mpr (hK₀symm x y hxy)
  rcases h (Set.range Φ) K₀' hK₀'open hK₀'symm with ⟨H, hHsub, hHunc, hHhom⟩ | ⟨C, hCcov, hChom⟩
  · left
    refine ⟨Φ ⁻¹' H, fun hcnt => hHunc ?_, ?_⟩
    · refine (hcnt.image Φ).mono fun f hf => ?_
      obtain ⟨x, rfl⟩ := hHsub hf
      exact ⟨x, hf, rfl⟩
    · intro x hx y hy hne
      exact (hK x y).mp (hHhom _ hx _ hy fun h => hne (hΦinj h))
  · right
    refine ⟨fun n => Φ ⁻¹' C n, ?_, fun n x hx y hy hne hxy => ?_⟩
    · ext x
      simp only [Set.mem_iUnion, Set.mem_preimage, Set.mem_univ, iff_true]
      exact Set.mem_iUnion.mp (hCcov ⟨x, rfl⟩)
    · exact hChom n _ hx _ hy (fun h => hne (hΦinj h)) ((hK x y).mpr hxy)

/-- The Open Coloring Axiom for separable metric spaces is equivalent to its restriction to
subsets of Baire space. -/
theorem ocaBaire_iff_oca : OCABaire ↔ OCA :=
  ⟨oca_of_ocaBaire, ocaBaire_of_oca⟩

end TopologyByExample.SetTheory

end
end _Consolidated_002
