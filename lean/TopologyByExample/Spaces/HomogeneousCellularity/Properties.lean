/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousCellularity.DeltaSystem
public import TopologyByExample.Spaces.HomogeneousCellularity.Homogeneity
public import TopologyByExample.Theorems.SeparatedActions
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CompactGroupCcc

/-!
# Topological properties and cardinal invariants of `RowSpace κ`

For every infinite cardinal `κ`, we prove that `RowSpace κ` is:
* compact, Hausdorff, zero-dimensional (`ZeroDimensionalSpace`), and totally separated;
* homogeneous (`HomogeneousSpace`) and strongly 2-homogeneous (`StronglyTwoHomogeneousSpace`);
* of cellularity `κ` (`cellularity_le_kappa`, `exists_pairwiseDisjoint_open_kappa`) and weight
  `2^κ` (`exists_clopen_basis_rowSpace`, `weight_basis_ge_lambda`);
* infinite, disconnected, and with a non-torsion homeomorphism group (via copy-index shifts);
* for `ℵ₀ < κ`, failing the countable chain condition (and hence admitting no compatible
  topological group structure by `compact_t2_admitsGroup_implies_ccc`).

We also package `HomogeneousCellularityAlephOne := RowSpace (Order.succ ℵ₀)` for the main space
library.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set TopologicalSpace

namespace TopologyByExample.HomogeneousCellularity

/-! ### 1. Clopen basis, zero-dimensionality, and strong 2-homogeneity -/

/-- `RowSpace κ` has a clopen basis of cardinality at most `2^κ`. -/
theorem exists_clopen_basis_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ∃ ℬ : Set (Set (RowSpace κ)),
      IsTopologicalBasis ℬ ∧ (∀ U ∈ ℬ, IsClopen U) ∧ #ℬ ≤ lambdaCard κ := by
  classical
  let f : Finset (Row κ × ValIdx κ × Bool) → Set (RowSpace κ) :=
    fun c => {x : RowSpace κ | ({c} : Formula (Row κ) (ValIdx κ)).eval x.val}
  refine ⟨range f, ?_, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨c, rfl⟩
      exact ((Formula.isClopen_eval ({c} : Formula (Row κ) (ValIdx κ))).preimage
        continuous_subtypeVal).isOpen
    · intro x U hx hU
      obtain ⟨W, hW_open, hW_eq⟩ := isOpen_induced_iff.mp hU
      have hxW : x.val ∈ W := by rwa [← mem_preimage, hW_eq]
      obtain ⟨c, hcx, hcW⟩ := Formula.exists_clause_subset_of_isOpen hW_open hxW
      refine ⟨f c, ⟨c, rfl⟩, hcx, fun y hy => ?_⟩
      have hyW : y.val ∈ W := hcW hy
      rwa [← mem_preimage, hW_eq] at hyW
  · rintro _ ⟨c, rfl⟩
    exact (Formula.isClopen_eval ({c} : Formula (Row κ) (ValIdx κ))).preimage continuous_subtypeVal
  · have hlam : ℵ₀ ≤ lambdaCard κ := aleph0_le_lambdaCard κ hκ
    have hlit : #(Row κ × ValIdx κ × Bool) ≤ lambdaCard κ := by
      simp only [Cardinal.mk_prod, Cardinal.lift_id, mk_row κ hκ, mk_valIdx, Cardinal.mk_bool]
      have h1 : κ * 2 ≤ lambdaCard κ := by
        calc κ * 2 ≤ lambdaCard κ * lambdaCard κ := by
              gcongr
              · exact le_of_lt (kappa_lt_lambdaCard κ)
              · exact le_trans (le_of_lt (Cardinal.natCast_lt_aleph0 (n := 2))) hlam
          _ = lambdaCard κ := Cardinal.mul_eq_self hlam
      calc lambdaCard κ * (κ * 2) ≤ lambdaCard κ * lambdaCard κ := by gcongr
        _ = lambdaCard κ := Cardinal.mul_eq_self hlam
    have hinf : Infinite (Row κ × ValIdx κ × Bool) := by
      rw [Cardinal.infinite_iff]
      have hne_v : Nonempty (ValIdx κ) := by
        rw [← Cardinal.mk_ne_zero_iff, mk_valIdx]
        exact (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 0)) hκ).ne'
      obtain ⟨i₀⟩ := hne_v
      have hle : lambdaCard κ ≤ #(Row κ × ValIdx κ × Bool) := by
        rw [← mk_row κ hκ]
        exact Cardinal.mk_le_of_injective (f := fun r => (r, i₀, true))
          (fun _ _ h => (Prod.mk.inj h).1)
      exact hlam.trans hle
    calc #(range f)
        ≤ #(Finset (Row κ × ValIdx κ × Bool)) := Cardinal.mk_range_le
      _ = #(Row κ × ValIdx κ × Bool) := Cardinal.mk_finset_of_infinite _
      _ ≤ lambdaCard κ := hlit

/-- `RowSpace κ` is zero-dimensional. -/
theorem zeroDimensionalSpace_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ZeroDimensionalSpace (RowSpace κ) := by
  obtain ⟨ℬ, hℬ_basis, hℬ_clopen, _⟩ := exists_clopen_basis_rowSpace hκ
  exact ZeroDimensionalSpace.of_isTopologicalBasis hℬ_clopen hℬ_basis

/-- `RowSpace κ` is strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneousSpace_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    StronglyTwoHomogeneousSpace (RowSpace κ) := by
  have : ZeroDimensionalSpace (RowSpace κ) := zeroDimensionalSpace_rowSpace hκ
  have : HomogeneousSpace (RowSpace κ) := homogeneousSpace_rowSpace hκ
  exact stronglyTwoHomogeneous_of_totallySeparated

/-! ### 2. Weight lower bound, disconnectedness, and infiniteness -/

/-- A single-row point with `x r = BlankOr.val i` and `blank` elsewhere, for a row `r`
whose formula for every `i` is `Formula.top`. -/
noncomputable def singleTopPoint {κ : Cardinal.{0}} (α₀ : Level κ)
    (hpsi : ∀ _i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
      s.level < α₀)
    (c : CopyIdx κ) (i : ValIdx κ) : RowSpace κ := by
  classical
  let r₀ := Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi c
  refine ⟨fun s => if s = r₀ then BlankOr.val i else BlankOr.blank, fun s j hsj => ?_⟩
  by_cases hsr : s = r₀
  · subst hsr
    simp only [↓reduceIte] at hsj
    rw [Row.formula_mkOfLevel_eval]
    exact Formula.eval_top _
  · simp only [hsr, ↓reduceIte] at hsj
    exact (BlankOr.blank_ne_val j hsj).elim

/-- Every topological basis of `RowSpace κ` has cardinality at least `2^κ`. -/
theorem weight_basis_ge_lambda {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    {ℬ : Set (Set (RowSpace κ))} (hℬ : IsTopologicalBasis ℬ) :
    lambdaCard κ ≤ #ℬ := by
  classical
  have hne_L : Nonempty (Level κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_level]
    exact (lt_of_le_of_lt zero_le (Order.lt_succ κ)).ne'
  have hne_V : Nonempty (ValIdx κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_valIdx]
    exact (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 0)) hκ).ne'
  obtain ⟨α₀⟩ := hne_L
  obtain ⟨i₀⟩ := hne_V
  have hpsi : ∀ _i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
      s.level < α₀ := fun _ _ hs => by simp at hs
  let r : CopyIdx κ → Row κ := Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi
  have hr_inj : Function.Injective r := Row.mkOfLevel_injective_copy α₀ _ hpsi
  let U : CopyIdx κ → Set (RowSpace κ) := fun c => {x : RowSpace κ | x.val (r c) = BlankOr.val i₀}
  have hU_clopen : ∀ c, IsClopen (U c) := fun c =>
    (BlankOr.isClopen_singleton_val i₀).preimage
      ((continuous_apply (r c)).comp continuous_subtypeVal)
  have hU_inj : Function.Injective U := by
    intro c₁ c₂ hEq
    by_contra hne
    let x := singleTopPoint α₀ hpsi c₁ i₀
    have hx₁ : x ∈ U c₁ := by simp [U, x, singleTopPoint, r]
    have hx₂ : x ∉ U c₂ := by
      have hrne : r c₂ ≠ r c₁ := fun h => hne (hr_inj h).symm
      simp [U, x, singleTopPoint, r, hrne, BlankOr.blank_ne_val]
    exact hx₂ (hEq ▸ hx₁)
  have hfin_cov : ∀ c : CopyIdx κ, ∃ t : Finset ℬ, U c = ⋃ b ∈ t, b.val := by
    intro c
    have hU_comp : IsCompact (U c) := (hU_clopen c).isClosed.isCompact
    have hpt : ∀ x ∈ U c, ∃ b : ℬ, x ∈ b.val ∧ b.val ⊆ U c := by
      intro x hx
      obtain ⟨V, hVℬ, hxV, hVU⟩ := hℬ.exists_subset_of_mem_open hx (hU_clopen c).isOpen
      exact ⟨⟨V, hVℬ⟩, hxV, hVU⟩
    choose fb hfb_x hfb_sub using hpt
    obtain ⟨t, ht⟩ := hU_comp.elim_finite_subcover
      (fun x : U c => (fb x.val x.property).val)
      (fun x => hℬ.isOpen (fb x.val x.property).property)
      (fun x hx => mem_iUnion.mpr ⟨⟨x, hx⟩, hfb_x x hx⟩)
    refine ⟨t.image (fun x => fb x.val x.property), subset_antisymm ?_ ?_⟩
    · intro x hx
      have := ht hx
      simp only [mem_iUnion, exists_prop] at this ⊢
      obtain ⟨y, hyt, hxy⟩ := this
      exact ⟨fb y.val y.property, Finset.mem_image_of_mem _ hyt, hxy⟩
    · intro x hx
      simp only [mem_iUnion, exists_prop] at hx
      obtain ⟨b, hbt, hxb⟩ := hx
      obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hbt
      exact hfb_sub y.val y.property hxb
  choose cov hcov using hfin_cov
  have hcov_inj : Function.Injective cov := by
    intro c₁ c₂ hEq
    apply hU_inj
    rw [hcov c₁, hcov c₂, hEq]
  have hle : lambdaCard κ ≤ #(Finset ℬ) := by
    rw [← mk_copyIdx κ]
    exact Cardinal.mk_le_of_injective hcov_inj
  by_cases hfin : #ℬ < ℵ₀
  · exfalso
    have : Finite ℬ := Cardinal.lt_aleph0_iff_finite.mp hfin
    let : Fintype ℬ := Fintype.ofFinite ℬ
    have hlt : #(Finset ℬ) < ℵ₀ := Cardinal.lt_aleph0_of_finite (Finset ℬ)
    exact not_lt_of_ge (hκ.trans (le_of_lt (kappa_lt_lambdaCard κ))) (hlt.trans_le' hle)
  · push Not at hfin
    have : Infinite ℬ := Cardinal.infinite_iff.mpr hfin
    rwa [Cardinal.mk_finset_of_infinite ℬ] at hle

/-- `RowSpace κ` is infinite (for infinite `κ`). -/
theorem not_finite_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) : ¬ Finite (RowSpace κ) := by
  intro hfin
  have hne_L : Nonempty (Level κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_level]
    exact (lt_of_le_of_lt zero_le (Order.lt_succ κ)).ne'
  have hne_V : Nonempty (ValIdx κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_valIdx]
    exact (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 0)) hκ).ne'
  obtain ⟨α₀⟩ := hne_L
  obtain ⟨i₀⟩ := hne_V
  have hpsi : ∀ _i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
      s.level < α₀ := fun _ _ hs => by simp at hs
  have hinj : Function.Injective (fun c : CopyIdx κ => singleTopPoint α₀ hpsi c i₀) := by
    intro c₁ c₂ hEq
    by_contra hne
    have h1 := congrFun (congrArg Subtype.val hEq)
      (Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi c₁)
    have hrne : Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi c₁ ≠
        Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi c₂ :=
      fun h => hne (Row.mkOfLevel_injective_copy α₀ _ hpsi h)
    simp only [singleTopPoint, ↓reduceIte, hrne] at h1
    exact BlankOr.blank_ne_val i₀ h1.symm
  have hle : lambdaCard κ ≤ #(RowSpace κ) := by
    rw [← mk_copyIdx κ]
    exact Cardinal.mk_le_of_injective hinj
  exact not_lt_of_ge (aleph0_le_lambdaCard κ hκ |>.trans hle)
    (Cardinal.lt_aleph0_of_finite (RowSpace κ))

/-- `RowSpace κ` is disconnected (for infinite `κ`). -/
theorem not_preconnected_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ¬ PreconnectedSpace (RowSpace κ) := by
  intro hconn
  obtain ⟨ℬ, hℬ_basis, hℬ_clopen, _⟩ := exists_clopen_basis_rowSpace hκ
  have hinf : Infinite (RowSpace κ) := not_finite_iff_infinite.mp (not_finite_rowSpace hκ)
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (RowSpace κ)
  obtain ⟨U, hUℬ, hxU, hUsub⟩ := hℬ_basis.exists_subset_of_mem_open
    (show x ∈ ({y} : Set _)ᶜ from hxy) isOpen_compl_singleton
  have hUcl : IsClopen U := hℬ_clopen U hUℬ
  have hyU : y ∉ U := fun hy => hUsub hy rfl
  have hsub := hconn.isPreconnected_univ U Uᶜ hUcl.isOpen hUcl.compl.isOpen
    (fun z _ => em (z ∈ U))
    ⟨x, mem_univ x, hxU⟩ ⟨y, mem_univ y, hyU⟩
  obtain ⟨z, _, hzU, hzc⟩ := hsub
  exact hzc hzU

/-! ### 3. Cellularity `c(RowSpace κ) = κ` -/

private noncomputable def supportClosureStep {κ : Cardinal.{0}} [DecidableEq (Row κ)]
    (x : RowSpace κ) (r : Row κ) (rec : ∀ s : Row κ, s.level < r.level → Finset (Row κ)) :
    Finset (Row κ) :=
  match x.val r with
  | none => {r}
  | some i =>
    insert r ((r.formula i).support.attach.biUnion fun s =>
      rec s.val (Row.level_lt_of_mem_support r i s.property))

private noncomputable def supportClosure {κ : Cardinal.{0}} [DecidableEq (Row κ)]
    (x : RowSpace κ) : Row κ → Finset (Row κ) :=
  WellFounded.fix (InvImage.wf Row.level wellFounded_lt) (supportClosureStep x)

private theorem supportClosure_eq {κ : Cardinal.{0}} [DecidableEq (Row κ)]
    (x : RowSpace κ) (r : Row κ) :
    supportClosure x r =
      match x.val r with
      | none => {r}
      | some i =>
        insert r ((r.formula i).support.attach.biUnion fun s => supportClosure x s.val) :=
  WellFounded.fix_eq (InvImage.wf Row.level wellFounded_lt) (supportClosureStep x) r

private theorem mem_supportClosure_self {κ : Cardinal.{0}} [DecidableEq (Row κ)]
    (x : RowSpace κ) (r : Row κ) : r ∈ supportClosure x r := by
  rw [supportClosure_eq]
  cases x.val r with
  | none => exact Finset.mem_singleton_self r
  | some i => exact Finset.mem_insert_self r _

private theorem supportClosure_closed {κ : Cardinal.{0}} [DecidableEq (Row κ)]
    (x : RowSpace κ) :
    ∀ (r s : Row κ) (i : ValIdx κ),
      s ∈ supportClosure x r → x.val s = BlankOr.val i →
      (s.formula i).support ⊆ supportClosure x r := by
  intro r
  refine WellFounded.induction
    (C := fun r => ∀ (s : Row κ) (i : ValIdx κ),
      s ∈ supportClosure x r → x.val s = BlankOr.val i →
      (s.formula i).support ⊆ supportClosure x r)
    (InvImage.wf Row.level wellFounded_lt) r fun r ih s i hs hxsi => ?_
  rw [supportClosure_eq] at hs ⊢
  cases hxr : x.val r with
  | none =>
    simp only [hxr] at hs
    rw [Finset.mem_singleton.mp hs] at hxsi
    exact (BlankOr.blank_ne_val i (hxr.symm.trans hxsi)).elim
  | some j =>
    simp only [hxr] at hs ⊢
    rcases Finset.mem_insert.mp hs with rfl | hs_bi
    · have hij : j = i := BlankOr.val_injective (hxr.symm.trans hxsi)
      subst hij
      intro u hu
      exact Finset.mem_insert_of_mem (Finset.mem_biUnion.mpr
        ⟨⟨u, hu⟩, Finset.mem_attach _ _, mem_supportClosure_self x u⟩)
    · obtain ⟨t, _, hst⟩ := Finset.mem_biUnion.mp hs_bi
      have hsub := ih t.val (Row.level_lt_of_mem_support r j t.property) s i hst hxsi
      intro u hu
      exact Finset.mem_insert_of_mem (Finset.mem_biUnion.mpr
        ⟨t, Finset.mem_attach _ _, hsub hu⟩)

private theorem exists_finite_witness {κ : Cardinal.{0}} {U : Set (RowSpace κ)}
    (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ (x : RowSpace κ) (F : Finset (Row κ)),
      (∀ (y : Row κ → BlankOr (ValIdx κ)), (∀ r ∈ F, y r = x.val r) →
        ∀ r ∈ F, ∀ i : ValIdx κ, y r = BlankOr.val i → (r.formula i).eval y) ∧
      (∀ (y : RowSpace κ), (∀ r ∈ F, y.val r = x.val r) → y ∈ U) := by
  classical
  obtain ⟨x, hxU⟩ := hne
  obtain ⟨W, hW_open, hW_eq⟩ := isOpen_induced_iff.mp hU
  have hxW : x.val ∈ W := by rwa [← mem_preimage, hW_eq]
  obtain ⟨c, hcx, hcW⟩ := Formula.exists_clause_subset_of_isOpen hW_open hxW
  let F : Finset (Row κ) := (c.image Prod.fst).biUnion (supportClosure x)
  refine ⟨x, F, ?_, ?_⟩
  · intro y hyF r hrF i hyri
    have hxri : x.val r = BlankOr.val i := (hyF r hrF).symm.trans hyri
    have hsat := x.property r i hxri
    refine (Formula.eval_congr (r.formula i) ?_).mp hsat
    intro s hs
    obtain ⟨r₀, hr₀c, hrr₀⟩ := Finset.mem_biUnion.mp hrF
    have hs_cl : s ∈ supportClosure x r₀ := supportClosure_closed x r₀ r i hrr₀ hxri hs
    have hsF : s ∈ F := Finset.mem_biUnion.mpr ⟨r₀, hr₀c, hs_cl⟩
    exact (hyF s hsF).symm
  · intro y hyF
    have hcy : ({c} : Formula (Row κ) (ValIdx κ)).eval y.val := by
      refine (Formula.eval_congr ({c} : Formula (Row κ) (ValIdx κ)) ?_).mp hcx
      intro s hs
      have hsc : s ∈ c.image Prod.fst := by
        simpa [Formula.support] using hs
      have hsF : s ∈ F := Finset.mem_biUnion.mpr ⟨s, hsc, mem_supportClosure_self x s⟩
      exact (hyF s hsF).symm
    have hyW : y.val ∈ W := hcW hcy
    rwa [← mem_preimage, hW_eq] at hyW

/-- Every pairwise disjoint family of nonempty open subsets of `RowSpace κ` has size `≤ κ`. -/
theorem cellularity_le_kappa {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    {𝒰 : Set (Set (RowSpace κ))} (h𝒰_open : ∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty)
    (h𝒰_disj : 𝒰.PairwiseDisjoint id) : #𝒰 ≤ κ := by
  classical
  by_contra hgt
  push Not at hgt
  have hsucc : Order.succ κ ≤ #𝒰 := Order.succ_le_of_lt hgt
  have hreg : (Order.succ κ).IsRegular := Cardinal.isRegular_succ hκ
  have hunc : ℵ₀ < Order.succ κ := lt_of_le_of_lt hκ (Order.lt_succ κ)
  have hwit : ∀ U : 𝒰, ∃ (x : RowSpace κ) (F : Finset (Row κ)),
      (∀ (y : Row κ → BlankOr (ValIdx κ)), (∀ r ∈ F, y r = x.val r) →
        ∀ r ∈ F, ∀ i : ValIdx κ, y r = BlankOr.val i → (r.formula i).eval y) ∧
      (∀ (y : RowSpace κ), (∀ r ∈ F, y.val r = x.val r) → y ∈ U.val) :=
    fun U => exists_finite_witness (h𝒰_open U.val U.property).1 (h𝒰_open U.val U.property).2
  choose x F hF_sat hF_mem using hwit
  let I : Set 𝒰 := Set.univ
  have hI : Order.succ κ ≤ #I := by simpa [I] using hsucc
  obtain ⟨J, _, hJ_card, Δ, hΔ⟩ := exists_delta_system hreg hunc I F hI
  have hD_mk : #(BlankOr (ValIdx κ)) = κ := by
    change #(Option (ValIdx κ)) = κ
    rw [Cardinal.mk_option, mk_valIdx, Cardinal.add_one_eq hκ]
  have hfun_lt : #(Δ → BlankOr (ValIdx κ)) < Order.succ κ := by
    rw [Cardinal.mk_pi]
    calc Cardinal.prod (fun _ : Δ => #(BlankOr (ValIdx κ)))
        = κ ^ #(Δ : Set (Row κ)) := by simp [hD_mk]
      _ = κ ^ (Δ.card : Cardinal.{0}) := by
          have hmk : #(Δ : Set (Row κ)) = (Δ.card : Cardinal.{0}) := by simp
          rw [hmk]
      _ ≤ κ := by
          have hpow : ∀ n : ℕ, κ ^ (n : Cardinal.{0}) ≤ κ := by
            intro n
            induction n with
            | zero =>
              simp only [Nat.cast_zero, power_zero]
              exact le_trans (le_of_lt (Cardinal.natCast_lt_aleph0 (n := 1))) hκ
            | succ m ih =>
              rw [Nat.cast_succ, Cardinal.power_add, power_one]
              calc κ ^ (m : Cardinal.{0}) * κ ≤ κ * κ := by gcongr
                _ = κ := Cardinal.mul_eq_self hκ
          exact hpow Δ.card
      _ < Order.succ κ := Order.lt_succ κ
  let restrictΔ : J → (Δ → BlankOr (ValIdx κ)) := fun U r => (x U.val).val r.val
  obtain ⟨f₀, hf₀⟩ := exists_fiber_card_ge_of_isRegular hreg hfun_lt hJ_card restrictΔ
  have htwo : (2 : Cardinal.{0}) ≤ #{U : J // restrictΔ U = f₀} :=
    (le_of_lt (lt_trans (Cardinal.natCast_lt_aleph0 (n := 2)) hunc)).trans hf₀
  have hnontriv : Nontrivial {U : J // restrictΔ U = f₀} := by
    rw [← Cardinal.one_lt_iff_nontrivial]
    exact lt_of_lt_of_le (by norm_num) htwo
  obtain ⟨⟨U₁, hU₁⟩, ⟨U₂, hU₂⟩, hne⟩ := exists_pair_ne {U : J // restrictΔ U = f₀}
  have hneU : U₁.val ≠ U₂.val := fun h => hne (Subtype.ext (Subtype.ext h))
  have hneSet : U₁.val.val ≠ U₂.val.val := fun h => hneU (Subtype.ext h)
  have hinter : F U₁.val ∩ F U₂.val = Δ := hΔ U₁.val U₁.property U₂.val U₂.property hneU
  let yRaw : Row κ → BlankOr (ValIdx κ) := fun r =>
    if r ∈ F U₁.val then (x U₁.val).val r
    else if r ∈ F U₂.val then (x U₂.val).val r
    else BlankOr.blank
  have hy₁ : ∀ r ∈ F U₁.val, yRaw r = (x U₁.val).val r := fun r hr => by
    simp [yRaw, hr]
  have hy₂ : ∀ r ∈ F U₂.val, yRaw r = (x U₂.val).val r := fun r hr => by
    by_cases hr₁ : r ∈ F U₁.val
    · have hrΔ : r ∈ Δ := hinter ▸ Finset.mem_inter.mpr ⟨hr₁, hr⟩
      have h1 := congrFun hU₁ ⟨r, hrΔ⟩
      have h2 := congrFun hU₂ ⟨r, hrΔ⟩
      simp only [yRaw, hr₁, ↓reduceIte]
      exact h1.trans h2.symm
    · simp [yRaw, hr₁, hr]
  let y : RowSpace κ := ⟨yRaw, fun r i hyri => by
    by_cases hr₁ : r ∈ F U₁.val
    · exact hF_sat U₁.val yRaw hy₁ r hr₁ i hyri
    · by_cases hr₂ : r ∈ F U₂.val
      · exact hF_sat U₂.val yRaw hy₂ r hr₂ i hyri
      · simp only [yRaw, hr₁, hr₂, ↓reduceIte] at hyri
        exact (BlankOr.blank_ne_val i hyri).elim⟩
  have hyU₁ : y ∈ U₁.val.val := hF_mem U₁.val y hy₁
  have hyU₂ : y ∈ U₂.val.val := hF_mem U₂.val y hy₂
  exact Set.disjoint_left.mp (h𝒰_disj U₁.val.property U₂.val.property hneSet) hyU₁ hyU₂

/-- There exists a pairwise disjoint family of `κ` nonempty open subsets of `RowSpace κ`. -/
theorem exists_pairwiseDisjoint_open_kappa {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ∃ 𝒰 : Set (Set (RowSpace κ)),
      (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ := by
  classical
  have hne_L : Nonempty (Level κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_level]
    exact (lt_of_le_of_lt zero_le (Order.lt_succ κ)).ne'
  have hne_C : Nonempty (CopyIdx κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_copyIdx]
    exact (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 0)) (aleph0_le_lambdaCard κ hκ)).ne'
  obtain ⟨α₀⟩ := hne_L
  obtain ⟨c₀⟩ := hne_C
  have hpsi : ∀ _i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
      s.level < α₀ := fun _ _ hs => by simp at hs
  let r₀ : Row κ := Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi c₀
  let V : ValIdx κ → Set (RowSpace κ) := fun i => {x : RowSpace κ | x.val r₀ = BlankOr.val i}
  have hV_inj : Function.Injective V := by
    intro i₁ i₂ hEq
    have hx₁ : singleTopPoint α₀ hpsi c₀ i₁ ∈ V i₁ := by
      simp [V, singleTopPoint, r₀]
    have hx₂ : singleTopPoint α₀ hpsi c₀ i₁ ∈ V i₂ := hEq ▸ hx₁
    simp only [V, singleTopPoint, r₀, mem_ofPred_eq, ↓reduceIte] at hx₂
    exact BlankOr.val_injective hx₂
  refine ⟨range V, ?_, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨((BlankOr.isClopen_singleton_val i).preimage
      ((continuous_apply r₀).comp continuous_subtypeVal)).isOpen,
      ⟨singleTopPoint α₀ hpsi c₀ i, by simp [V, singleTopPoint, r₀]⟩⟩
  · rintro _ ⟨i₁, rfl⟩ _ ⟨i₂, rfl⟩ hne
    rw [Function.onFun, id_eq, id_eq, Set.disjoint_left]
    intro x hx₁ hx₂
    have heq : i₁ = i₂ := BlankOr.val_injective (hx₁.symm.trans hx₂)
    exact hne (by rw [heq])
  · rw [Cardinal.mk_range_eq V hV_inj, mk_valIdx]

/-- When `ℵ₀ < κ`, `RowSpace κ` does not satisfy the countable chain condition. -/
theorem not_ccc_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ < κ) :
    ¬ (∀ S : Set (Set (RowSpace κ)),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  obtain ⟨𝒰, h𝒰_open, h𝒰_disj, h𝒰_mk⟩ := exists_pairwiseDisjoint_open_kappa (le_of_lt hκ)
  have hcnt : 𝒰.Countable := hccc 𝒰 h𝒰_open h𝒰_disj
  have hle : #𝒰 ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr hcnt
  exact not_lt_of_ge (h𝒰_mk ▸ hle) hκ

/-! ### 4. Non-torsion homeomorphism group via copy-index shifts -/

private lemma formula_map_comp_id {R V : Type} (e : R ≃ R) (φ : Formula R V) :
    (φ.map e).map e.symm = φ := by
  classical
  ext cl
  simp only [Formula.map, Finset.mem_image]
  constructor
  · rintro ⟨_, ⟨cl'', hcl'', rfl⟩, rfl⟩
    convert hcl'' using 1
    ext l
    simp only [Finset.mem_image]
    constructor
    · rintro ⟨_, ⟨l', hl', rfl⟩, rfl⟩; simpa using hl'
    · intro hl; exact ⟨(e l.1, l.2.1, l.2.2), ⟨l, hl, rfl⟩, by simp⟩
  · intro hcl
    refine ⟨_, ⟨cl, hcl, rfl⟩, ?_⟩
    ext l
    simp only [Finset.mem_image]
    constructor
    · rintro ⟨_, ⟨l', hl', rfl⟩, rfl⟩; simpa using hl'
    · intro hl; exact ⟨(e l.1, l.2.1, l.2.2), ⟨l, hl, rfl⟩, by simp⟩

private noncomputable def formulaEquiv {R V : Type} (e : R ≃ R) :
    (V → Formula R V) ≃ (V → Formula R V) where
  toFun φ i := (φ i).map e
  invFun φ i := (φ i).map e.symm
  left_inv φ := funext fun i => formula_map_comp_id e (φ i)
  right_inv φ := funext fun i => formula_map_comp_id e.symm (φ i)

/-- Any permutation `σ : CopyIdx κ ≃ CopyIdx κ` lifts recursively to `RowAt κ α`. -/
private noncomputable def permRowAt {κ : Cardinal.{0}} (σ : CopyIdx κ ≃ CopyIdx κ) :
    ∀ α : Level κ, RowAt κ α ≃ RowAt κ α :=
  WellFounded.fix wellFounded_lt fun α rec =>
    let prevEquiv : (Σ β : {β : Level κ // β < α}, RowAt κ β.val) ≃
        (Σ β : {β : Level κ // β < α}, RowAt κ β.val) :=
      Equiv.sigmaCongrRight fun β => rec β.val β.property
    (RowAt.equiv κ α).trans (((formulaEquiv prevEquiv).prodCongr σ).trans (RowAt.equiv κ α).symm)

private noncomputable def permRow {κ : Cardinal.{0}} (σ : CopyIdx κ ≃ CopyIdx κ) :
    Row κ ≃ Row κ :=
  Equiv.sigmaCongrRight (permRowAt σ)

private theorem permRow_eval {κ : Cardinal.{0}} (σ : CopyIdx κ ≃ CopyIdx κ)
    (r : Row κ) (i : ValIdx κ) (x : Row κ → BlankOr (ValIdx κ)) :
    ((permRow σ r).formula i).eval x ↔ (r.formula i).eval (x ∘ permRow σ) := by
  have hfix : permRowAt σ r.1 =
      (RowAt.equiv κ r.1).trans
        (((formulaEquiv (Equiv.sigmaCongrRight fun β : {β : Level κ // β < r.1} =>
          permRowAt σ β.val)).prodCongr σ).trans (RowAt.equiv κ r.1).symm) :=
    WellFounded.fix_eq wellFounded_lt _ r.1
  rw [Row.formula, Row.formula, Formula.eval_map, Formula.eval_map]
  change ((((RowAt.equiv κ r.1) (permRowAt σ r.1 r.2)).1 i).eval (x ∘ prevToRow)) ↔ _
  rw [hfix]
  simp only [Equiv.trans_apply, Equiv.apply_symm_apply, Equiv.prodCongr_apply, Prod.map_fst,
    formulaEquiv, Equiv.coe_fn_mk, Formula.eval_map]
  rfl

private theorem permRow_mkOfLevel_top {κ : Cardinal.{0}} (σ : CopyIdx κ ≃ CopyIdx κ)
    (α₀ : Level κ)
    (hpsi : ∀ _i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
      s.level < α₀)
    (c : CopyIdx κ) :
    permRow σ (Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi c) =
      Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (σ c) := by
  have hfix : permRowAt σ α₀ =
      (RowAt.equiv κ α₀).trans
        (((formulaEquiv (Equiv.sigmaCongrRight fun β : {β : Level κ // β < α₀} =>
          permRowAt σ β.val)).prodCongr σ).trans (RowAt.equiv κ α₀).symm) :=
    WellFounded.fix_eq wellFounded_lt _ α₀
  change (⟨α₀, permRowAt σ α₀ ((RowAt.equiv κ α₀).symm _)⟩ : Row κ) =
    ⟨α₀, (RowAt.equiv κ α₀).symm _⟩
  congr 1
  rw [hfix]
  simp only [Equiv.trans_apply, Equiv.apply_symm_apply, Equiv.prodCongr_apply, Prod.map_apply,
    formulaEquiv, Equiv.coe_fn_mk]
  congr 1

/-- The autohomeomorphism of `RowSpace κ` induced by a permutation `σ : CopyIdx κ ≃ CopyIdx κ`. -/
private noncomputable def permHomeo {κ : Cardinal.{0}} (σ : CopyIdx κ ≃ CopyIdx κ) :
    RowSpace κ ≃ₜ RowSpace κ where
  toFun x := ⟨fun r => x.val ((permRow σ).symm r), fun r i hri => by
    have hsat := x.property ((permRow σ).symm r) i hri
    have h := (permRow_eval σ ((permRow σ).symm r) i (fun s => x.val ((permRow σ).symm s))).mpr
    simp only [Equiv.apply_symm_apply] at h
    exact h (by
      have hcomp : (fun s => x.val ((permRow σ).symm s)) ∘ permRow σ = x.val := by
        ext s; simp
      rwa [hcomp])⟩
  invFun x := ⟨fun r => x.val (permRow σ r), fun r i hri => by
    have hsat := x.property (permRow σ r) i hri
    exact (permRow_eval σ r i x.val).mp hsat⟩
  left_inv x := by ext r; simp
  right_inv x := by ext r; simp
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    rw [continuous_pi_iff]
    intro r
    exact (continuous_apply ((permRow σ).symm r)).comp continuous_subtypeVal
  continuous_invFun := by
    refine Continuous.subtype_mk ?_ _
    rw [continuous_pi_iff]
    intro r
    exact (continuous_apply (permRow σ r)).comp continuous_subtypeVal

/-- `RowSpace κ` does not have a torsion homeomorphism group. -/
theorem not_torsionHomeomorphismGroup_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ¬ TorsionHomeomorphismGroup (RowSpace κ) := by
  intro htors
  classical
  have hinfC : Infinite (CopyIdx κ) := by
    rw [Cardinal.infinite_iff, mk_copyIdx]
    exact aleph0_le_lambdaCard κ hκ
  -- Embed `ℤ` into `CopyIdx κ` and define a shift permutation `σ` of infinite order.
  have hleZ : #ℤ ≤ #(CopyIdx κ) := by
    rw [Cardinal.mk_int, mk_copyIdx]
    exact aleph0_le_lambdaCard κ hκ
  obtain ⟨emb⟩ := (Cardinal.le_def _ _).mp hleZ
  let σ_fun : CopyIdx κ → CopyIdx κ := fun c =>
    if h : ∃ z : ℤ, emb z = c then emb (h.choose + 1) else c
  let σ_inv : CopyIdx κ → CopyIdx κ := fun c =>
    if h : ∃ z : ℤ, emb z = c then emb (h.choose - 1) else c
  have hσ_emb : ∀ z : ℤ, σ_fun (emb z) = emb (z + 1) := by
    intro z
    have hex : ∃ w : ℤ, emb w = emb z := ⟨z, rfl⟩
    simp only [σ_fun, hex, ↓reduceDIte]
    congr 1
    exact congrArg (· + 1) (emb.injective hex.choose_spec)
  have hσinv_emb : ∀ z : ℤ, σ_inv (emb z) = emb (z - 1) := by
    intro z
    have hex : ∃ w : ℤ, emb w = emb z := ⟨z, rfl⟩
    simp only [σ_inv, hex, ↓reduceDIte]
    congr 1
    exact congrArg (· - 1) (emb.injective hex.choose_spec)
  let σ : CopyIdx κ ≃ CopyIdx κ :=
    { toFun := σ_fun
      invFun := σ_inv
      left_inv := fun c => by
        by_cases h : ∃ z : ℤ, emb z = c
        · obtain ⟨z, rfl⟩ := h
          rw [hσ_emb, hσinv_emb]
          simp
        · simp [σ_fun, σ_inv, h]
      right_inv := fun c => by
        by_cases h : ∃ z : ℤ, emb z = c
        · obtain ⟨z, rfl⟩ := h
          rw [hσinv_emb, hσ_emb]
          simp
        · simp [σ_fun, σ_inv, h] }
  -- Check that `(permHomeo σ)^[n]` shifts `singleTopPoint (emb 0)` to `singleTopPoint (emb n)`!
  have hne_L : Nonempty (Level κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_level]
    exact (lt_of_le_of_lt zero_le (Order.lt_succ κ)).ne'
  have hne_V : Nonempty (ValIdx κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_valIdx]
    exact (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 0)) hκ).ne'
  obtain ⟨α₀⟩ := hne_L
  obtain ⟨i₀⟩ := hne_V
  have hpsi : ∀ _i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
      s.level < α₀ := fun _ _ hs => by simp at hs
  have hshift_one : ∀ z : ℤ,
      permHomeo σ (singleTopPoint α₀ hpsi (emb z) i₀) =
        singleTopPoint α₀ hpsi (emb (z + 1)) i₀ := by
    intro z
    ext r
    change (singleTopPoint α₀ hpsi (emb z) i₀).val ((permRow σ).symm r) =
      (singleTopPoint α₀ hpsi (emb (z + 1)) i₀).val r
    have hiff : (permRow σ).symm r = Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (emb z) ↔
        r = Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (emb (z + 1)) := by
      rw [Equiv.symm_apply_eq, permRow_mkOfLevel_top]
      change r = Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (σ_fun (emb z)) ↔ _
      rw [hσ_emb]
    simp only [singleTopPoint, hiff]
  have hshift_nat : ∀ n : ℕ,
      (permHomeo σ : RowSpace κ → RowSpace κ)^[n] (singleTopPoint α₀ hpsi (emb 0) i₀) =
        singleTopPoint α₀ hpsi (emb (n : ℤ)) i₀ := by
    intro n
    induction n with
    | zero => simp
    | succ m ih =>
      rw [Function.iterate_succ_apply', ih, hshift_one, Nat.cast_succ]
  obtain ⟨n, hn_pos, hn_id⟩ := htors.out (permHomeo σ)
  have hEq : singleTopPoint α₀ hpsi (emb (n : ℤ)) i₀ = singleTopPoint α₀ hpsi (emb 0) i₀ := by
    rw [← hshift_nat n, hn_id, id_eq]
  have hval := congrFun (congrArg Subtype.val hEq)
    (Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (emb (n : ℤ)))
  have hrne : Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (emb (n : ℤ)) ≠
      Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (emb 0) := by
    intro h
    have h0 : (n : ℤ) = 0 := emb.injective (Row.mkOfLevel_injective_copy α₀ _ hpsi h)
    omega
  simp only [singleTopPoint, ↓reduceIte, hrne] at hval
  exact BlankOr.blank_ne_val i₀ hval.symm

/-! ### 5. Concrete space instance `HomogeneousCellularityAlephOne` (`κ = ℵ₁`) -/

/-- The homogeneous zero-dimensional compact Hausdorff space of cellularity `ℵ₁` and weight
`2^{ℵ₁}` (`RowSpace (Order.succ ℵ₀)`). -/
abbrev HomogeneousCellularityAlephOne : Type 0 := RowSpace (Order.succ ℵ₀)

namespace HomogeneousCellularityAlephOne

theorem aleph0_lt : (ℵ₀ : Cardinal.{0}) < Order.succ ℵ₀ := Order.lt_succ ℵ₀

theorem aleph0_le : (ℵ₀ : Cardinal.{0}) ≤ Order.succ ℵ₀ := le_of_lt aleph0_lt

instance : CompactSpace HomogeneousCellularityAlephOne := inferInstance

instance : T2Space HomogeneousCellularityAlephOne := inferInstance

instance : ZeroDimensionalSpace HomogeneousCellularityAlephOne :=
  zeroDimensionalSpace_rowSpace aleph0_le

instance : HomogeneousSpace HomogeneousCellularityAlephOne :=
  homogeneousSpace_rowSpace aleph0_le

instance : StronglyTwoHomogeneousSpace HomogeneousCellularityAlephOne :=
  stronglyTwoHomogeneousSpace_rowSpace aleph0_le

theorem not_ccc :
    ¬ (∀ S : Set (Set HomogeneousCellularityAlephOne),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  not_ccc_rowSpace aleph0_lt

theorem not_finite : ¬ Finite HomogeneousCellularityAlephOne :=
  not_finite_rowSpace aleph0_le

theorem not_preconnected : ¬ PreconnectedSpace HomogeneousCellularityAlephOne :=
  not_preconnected_rowSpace aleph0_le

theorem not_torsionHomeomorphismGroup :
    ¬ TorsionHomeomorphismGroup HomogeneousCellularityAlephOne :=
  not_torsionHomeomorphismGroup_rowSpace aleph0_le

end HomogeneousCellularityAlephOne

end TopologyByExample.HomogeneousCellularity
