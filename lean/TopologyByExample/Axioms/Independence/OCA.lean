/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.Axioms.Independence.NSVTower
public import TopologyByExample.Forcing.Examples.OCAModel
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN

/-!
# Todorčević's Open Coloring Axiom at `ℵ₁` (`OCA(ℵ₁)`): faithfulness and independence

The forcing library formalizes Todorčević's Open Coloring Axiom on subsets of Baire space `ω^ω` of
cardinality at most `ℵ₁` by the closed first-order sentence `ocaAleph1Sentence`, equivalent in
every transitive model `M` of ZFC to `OCAAleph1In M`
(`TopologyByExample.Forcing.Examples.OCAModel`).

This file introduces the matching Lean-level proposition `TopologyByExample.SetTheory.OCAAleph1`
(and proves that full `SetTheory.OCA` implies `SetTheory.OCAAleph1`), establishes faithfulness at
the ambient universe `Set.univ : Set ZFSet.{0}`, and packages its ZFC independence and Model 8
joint consistency:

* `SetTheory.OCAAleph1`: for every `X ⊆ (ℕ → ℕ)` of size `#X ≤ ℵ₁` and every symmetric open
  `K₀ ⊆ (ℕ → ℕ) × (ℕ → ℕ)`, either `X` has an uncountable `K₀`-homogeneous subset or `X` is a
  countable union of `K₁`-homogeneous subsets.
* `SetTheory.ocaAleph1_of_oca`: `SetTheory.OCA → SetTheory.OCAAleph1`.
* `ocaAleph1In_univ_iff` and `satisfies_ocaAleph1Sentence_univ_iff`:
  `Satisfies Set.univ ocaAleph1Sentence ↔ SetTheory.OCAAleph1`.
* `ocaAleph1IndependentOfZFC`: `IndependentOfZFC SetTheory.OCAAleph1` (Model 8 vs Model 6).
* `model8ConsistentWithZFC`: Model 8 (`OCAAleph1 ∧ MA(ℵ₁) ∧ 𝔠 = ℵ₂ ∧ ¬ExistsNSVTower`).

What these bundles certify is the independence/consistency of `ocaAleph1Sentence`. Note that
`OCAAleph1` is restricted to subspaces of `ℕ → ℕ` of size `≤ ℵ₁`, which is strictly weaker than
full `SetTheory.OCA` on arbitrary separable metric spaces when `𝔠 > ℵ₁` unless additional lifting
is proved.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.SetTheory

/-- **Todorčević's Open Coloring Axiom at `ℵ₁` (`OCA(ℵ₁)`)**: for every subset `X ⊆ (ℕ → ℕ)` of
Baire space of cardinality `#X ≤ ℵ₁` and every symmetric open subset `K₀ ⊆ (ℕ → ℕ) × (ℕ → ℕ)`,
either `X` has an uncountable `K₀`-homogeneous subset, or `X` is covered by countably many
`K₁`-homogeneous subsets. -/
def OCAAleph1 : Prop :=
  ∀ (X : Set (ℕ → ℕ)), #X ≤ Cardinal.aleph 1 →
    ∀ (K₀ : Set ((ℕ → ℕ) × (ℕ → ℕ))),
      IsOpen K₀ → (∀ x y, (x, y) ∈ K₀ → (y, x) ∈ K₀) →
      (∃ H : Set (ℕ → ℕ), H ⊆ X ∧ ¬ H.Countable ∧
        ∀ x ∈ H, ∀ y ∈ H, x ≠ y → (x, y) ∈ K₀) ∨
      (∃ C : ℕ → Set (ℕ → ℕ), X ⊆ ⋃ n, C n ∧
        ∀ n, ∀ x ∈ C n, ∀ y ∈ C n, x ≠ y → (x, y) ∉ K₀)

/-- Full `OCA` on arbitrary separable metric spaces implies `OCAAleph1` on subspaces of Baire space
`ℕ → ℕ`. -/
theorem ocaAleph1_of_oca (hOCA : OCA) : OCAAleph1 := by
  intro X _ K₀ hK₀open hK₀symm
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

/-! ### Finite prefixes and cylinders in Baire space `ℕ → ℕ` -/

private theorem zfNat_lt_iff_mem {m n : ℕ} :
    zfNat.{0} m ∈ zfNat.{0} n ↔ m < n := by
  rw [zfNat_eq_toZFSet, zfNat_eq_toZFSet, Ordinal.toZFSet_mem_toZFSet_iff, Nat.cast_lt]

private theorem codeNatFunFamily_mem_iff {F : Set (ℕ → ℕ)} {x : ZFSet.{0}} :
    x ∈ codeNatFunFamily F ↔ ∃ f ∈ F, codeNatFun f = x := by
  rw [codeNatFunFamily, ZFSet.mem_sep]
  exact ⟨And.right, fun ⟨f, hf, hEq⟩ => ⟨hEq ▸ codeNatFun_mem_omegaFunsIn f, f, hf, hEq⟩⟩

/-- Code the length-`n` prefix of `f : ℕ → ℕ` as a `ZFSet` finite sequence in `finSeqs ω`. -/
def codeNatPrefix (f : ℕ → ℕ) (n : ℕ) : ZFSet.{0} :=
  ZFSet.range fun i : Fin n => ZFSet.pair (zfNat.{0} i.val) (zfNat.{0} (f i.val))

theorem pair_mem_codeNatPrefix_iff {f : ℕ → ℕ} {n : ℕ} {x y : ZFSet.{0}} :
    ZFSet.pair x y ∈ codeNatPrefix f n ↔
      ∃ i < n, x = zfNat.{0} i ∧ y = zfNat.{0} (f i) := by
  rw [codeNatPrefix, ZFSet.mem_range]
  constructor
  · rintro ⟨i, hi⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi.symm
    exact ⟨i.val, i.isLt, rfl, rfl⟩
  · rintro ⟨i, hi, rfl, rfl⟩
    exact ⟨⟨i, hi⟩, rfl⟩

theorem codeNatPrefix_mem_finSeqs (f : ℕ → ℕ) (n : ℕ) :
    codeNatPrefix f n ∈ finSeqs ZFSet.omega.{0} := by
  refine mem_finSeqs.mpr ⟨zfNat.{0} n, zfNat_mem_omega n, ⟨fun p hp => ?_, fun x hx => ?_⟩⟩
  · obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_lt_iff_mem.mpr i.isLt, zfNat_mem_omega (f i.val)⟩
  · have hxW : x ∈ ZFSet.omega.{0} :=
      isOrdinal_omega.isTransitive.mem_trans hx (zfNat_mem_omega n)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hxW
    have hi : i < n := zfNat_lt_iff_mem.mp hx
    refine ⟨zfNat.{0} (f i), pair_mem_codeNatPrefix_iff.mpr ⟨i, hi, rfl, rfl⟩, fun y hy => ?_⟩
    obtain ⟨j, _, hij, rfl⟩ := pair_mem_codeNatPrefix_iff.mp hy
    rw [zfNat_injective hij]

theorem codeNatPrefix_subset_codeNatFun_iff {f g : ℕ → ℕ} {n : ℕ} :
    codeNatPrefix f n ⊆ codeNatFun g ↔ ∀ i < n, g i = f i := by
  constructor
  · intro hsub i hi
    have hp : ZFSet.pair (zfNat.{0} i) (zfNat.{0} (f i)) ∈ codeNatFun g :=
      hsub (pair_mem_codeNatPrefix_iff.mpr ⟨i, hi, rfl, rfl⟩)
    obtain ⟨m, him, hval⟩ := pair_mem_codeNatFun_iff.mp hp
    have hm : i = m := zfNat_injective him
    subst hm
    exact (zfNat_injective hval).symm
  · intro hagree p hp
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hp
    rw [← hagree i.val i.isLt]
    exact pair_mem_codeNatFun_iff.mpr ⟨i.val, rfl, rfl⟩

/-- The cylinder in Baire space `ℕ → ℕ` determined by a finite sequence `s ∈ finSeqs ω`. -/
def baireCylinder (s : ZFSet.{0}) : Set (ℕ → ℕ) :=
  {f | s ⊆ codeNatFun f}

theorem isOpen_baireCylinder {s : ZFSet.{0}} (hs : s ∈ finSeqs ZFSet.omega.{0}) :
    IsOpen (baireCylinder s) := by
  obtain ⟨wn, hwn, hsFunc⟩ := mem_finSeqs.mp hs
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hwn
  have hval : ∀ i : Fin n, ∃ k : ℕ, apply s (zfNat.{0} i.val) = zfNat.{0} k := fun i =>
    mem_omega_iff.mp (apply_mem_codomain hsFunc (zfNat_lt_iff_mem.mpr i.isLt))
  have hEq : baireCylinder s = ⋂ i : Fin n, {f : ℕ → ℕ | f i.val = (hval i).choose} := by
    ext f
    simp only [baireCylinder, Set.mem_ofPred_eq, Set.mem_iInter]
    constructor
    · intro hsub i
      have hpair : ZFSet.pair (zfNat.{0} i.val) (apply s (zfNat.{0} i.val)) ∈ s :=
        pair_apply_mem (isFunction_of_isFunc hsFunc)
          ((dom_eq_of_isFunc hsFunc).symm ▸ (zfNat_lt_iff_mem.mpr i.isLt))
      have hin := hsub hpair
      rw [(hval i).choose_spec] at hin
      obtain ⟨m, him, hfk⟩ := pair_mem_codeNatFun_iff.mp hin
      have hm : i.val = m := zfNat_injective him
      rw [← hm] at hfk
      exact (zfNat_injective hfk).symm
    · intro hcoord p hp
      obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hp)
      have hxW : x ∈ ZFSet.omega.{0} :=
        isOrdinal_omega.isTransitive.mem_trans hx (zfNat_mem_omega n)
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hxW
      have hi : i < n := zfNat_lt_iff_mem.mp hx
      have hyEq : apply s (zfNat.{0} i) = y := apply_eq_of_mem (isFunction_of_isFunc hsFunc) hp
      rw [← hyEq, (hval ⟨i, hi⟩).choose_spec, ← hcoord ⟨i, hi⟩]
      exact pair_mem_codeNatFun_iff.mpr ⟨i, rfl, rfl⟩
  rw [hEq]
  refine isOpen_iInter_of_finite fun i => ?_
  exact show IsOpen ((fun f : ℕ → ℕ => f i.val) ⁻¹' {(hval i).choose}) from
    (isOpen_discrete ({(hval i).choose} : Set ℕ)).preimage (continuous_apply i.val)

theorem exists_prefix_prod_subset_of_isOpen {K₀ : Set ((ℕ → ℕ) × (ℕ → ℕ))}
    (hK₀ : IsOpen K₀) {f g : ℕ → ℕ} (hfg : (f, g) ∈ K₀) :
    ∃ n : ℕ, baireCylinder (codeNatPrefix f n) ×ˢ baireCylinder (codeNatPrefix g n) ⊆ K₀ := by
  have hnhds : K₀ ∈ nhds (f, g) := hK₀.mem_nhds hfg
  rw [nhds_prod_eq, Filter.mem_prod_iff] at hnhds
  obtain ⟨U, hU, V, hV, hUV⟩ := hnhds
  rw [nhds_pi, Filter.mem_pi] at hU hV
  obtain ⟨I, hIfin, sU, hsU, hIU⟩ := hU
  obtain ⟨J, hJfin, sV, hsV, hJV⟩ := hV
  let S : Finset ℕ := hIfin.toFinset ∪ hJfin.toFinset
  let n : ℕ := S.sup id + 1
  refine ⟨n, fun ⟨f', g'⟩ ⟨hf', hg'⟩ => hUV ⟨hIU ?_, hJV ?_⟩⟩
  · intro i hiI
    have hiS : i ∈ S := Finset.mem_union_left _ (hIfin.mem_toFinset.mpr hiI)
    have hin : i < n := Nat.lt_succ_of_le (Finset.le_sup (f := id) hiS)
    have heq : f' i = f i := (codeNatPrefix_subset_codeNatFun_iff.mp hf') i hin
    dsimp only
    rw [heq]
    exact mem_of_mem_nhds (hsU i)
  · intro j hjJ
    have hjS : j ∈ S := Finset.mem_union_right _ (hJfin.mem_toFinset.mpr hjJ)
    have hjn : j < n := Nat.lt_succ_of_le (Finset.le_sup (f := id) hjS)
    have heq : g' j = g j := (codeNatPrefix_subset_codeNatFun_iff.mp hg') j hjn
    dsimp only
    rw [heq]
    exact mem_of_mem_nhds (hsV j)

/-! ### Faithfulness and independence of `OCAAleph1` -/

/-- `OCAAleph1In` evaluated in the ambient universe `Set.univ : Set ZFSet.{0}` agrees with
`SetTheory.OCAAleph1`. -/
theorem ocaAleph1In_univ_iff :
    OCAAleph1In (Set.univ : Set ZFSet.{0}) ↔ OCAAleph1 := by
  constructor
  · intro hOCA X hXcard K₀ hK₀open hK₀symm
    let X_zf := codeNatFunFamily X
    have hXsub :
        X_zf ⊆ TransitiveModel.funsIn (Set.univ : Set ZFSet.{0}) ZFSet.omega ZFSet.omega := by
      rw [oca_funsIn_omega_eq_omegaFunsIn]
      exact codeNatFunFamily_subset X
    have hXinj :
        HasInjectionIn (Set.univ : Set ZFSet.{0}) X_zf (aleph1In (Set.univ : Set ZFSet.{0})) := by
      rw [hasInjectionIn_univ_iff, card_aleph1In_univ]
      have hcard : ZFSet.card X_zf = #X :=
        card_eq_of_mem_iff_image codeNatFun_injective fun x => codeNatFunFamily_mem_iff
      exact hcard.le.trans hXcard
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
    rcases hOCA X_zf (Set.mem_univ _) hXsub hXinj B (Set.mem_univ _) ZFSet.sep_subset hBsymm with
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
  · intro hOCA X_zf _ hXsub hXinj B _ hBsub hBsymm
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
    have hXcard : #X ≤ Cardinal.aleph 1 := by
      rw [hasInjectionIn_univ_iff, card_aleph1In_univ] at hXinj
      have hcard : ZFSet.card X_zf = #X := by
        rw [← hXeq]
        exact card_eq_of_mem_iff_image codeNatFun_injective fun x => codeNatFunFamily_mem_iff
      exact hcard ▸ hXinj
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
    rcases hOCA X hXcard K₀ hK₀open hK₀symm with ⟨H, hHsub, hHunc, hHhom⟩ | ⟨C, hCcov, hChom⟩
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

/-- The sentence `ocaAleph1Sentence`, read in the universe `ZFSet.{0}`, says
`SetTheory.OCAAleph1`. -/
theorem satisfies_ocaAleph1Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) ocaAleph1Sentence ↔ OCAAleph1 :=
  satisfies_ocaAleph1Sentence.trans ocaAleph1In_univ_iff

/-- **ZFC independence of `OCA(ℵ₁)`**: `ocaAleph1Sentence`, which in `ZFSet.{0}` says
`SetTheory.OCAAleph1`, holds in Model 8 (`OCA(ℵ₁) + MA(ℵ₁)`) and fails in Model 6
(`MA(ℵ₁) + NSV`). -/
def ocaAleph1IndependentOfZFC : IndependentOfZFC OCAAleph1 where
  sentence := ocaAleph1Sentence
  isSentence := isSentence_ocaAleph1Sentence
  faithful := satisfies_ocaAleph1Sentence_univ_iff
  model := by
    obtain ⟨M, hOCA, _⟩ := exists_ctm_model8_oca_aleph1_ma_aleph1.{0}
    exact ⟨M, satisfies_ocaAleph1Sentence.mpr hOCA⟩
  model_not := by
    obtain ⟨M₆, hMA, _, _, _, _, _, _, _, _, hNSV⟩ := exists_ctm_model6_nsv_ma_aleph1.{0}
    exact ⟨M₆, fun hSat =>
      ocaAleph1In_and_maAleph1In_implies_not_existsNSVTowerIn
        (satisfies_ocaAleph1Sentence.mp hSat) hMA hNSV⟩

/-- **Model 8 (`OCA(ℵ₁) + MA(ℵ₁) + c = ℵ₂ + ¬NSV`)**: a single countable transitive model of ZFC
satisfies `OCAAleph1`, `MA(ℵ₁)`, `𝔠 = ℵ₂`, and `¬ ExistsNSVTower` simultaneously. -/
def model8ConsistentWithZFC :
    ConsistentWithZFC
      (OCAAleph1 ∧ MartinsAxiomKappa (Cardinal.aleph 1) ∧
        Cardinal.continuum.{0} = Cardinal.aleph 2 ∧ ¬ OrdinalCombinatorics.ExistsNSVTower) :=
  ocaAleph1IndependentOfZFC.toConsistentWithZFC.and
    (martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC.and
      (continuumEqAleph2IndependentOfZFC.toConsistentWithZFC.and
        existsNSVTowerIndependentOfZFC.neg.toConsistentWithZFC
        (by
          obtain ⟨M, _, _, hC2, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNotNSV⟩ :=
            exists_ctm_model8_oca_aleph1_ma_aleph1.{0}
          exact ⟨M, satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
            fun h => hNotNSV (satisfies_existsNSVTowerSentence.mp h)⟩))
      (by
        obtain ⟨M, _, hMA, hC2, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNotNSV⟩ :=
          exists_ctm_model8_oca_aleph1_ma_aleph1.{0}
        exact ⟨M, satisfies_martinAxiomAleph1Sentence_iff.mpr hMA,
          satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
          fun h => hNotNSV (satisfies_existsNSVTowerSentence.mp h)⟩))
    (by
      obtain ⟨M, hOCA, hMA, hC2, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hNotNSV⟩ :=
        exists_ctm_model8_oca_aleph1_ma_aleph1.{0}
      exact ⟨M, satisfies_ocaAleph1Sentence.mpr hOCA,
        satisfies_martinAxiomAleph1Sentence_iff.mpr hMA,
        satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
        fun h => hNotNSV (satisfies_existsNSVTowerSentence.mp h)⟩)

end TopologyByExample.Forcing
