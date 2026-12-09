/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.TodorcevicStrongS
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
public import TopologyByExample.Theorems.CompactHausdorffBatch7Yakovlev
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Separation

/-!
# Batch 9 literature exclusion theorems for compact Hausdorff spaces

This file formalizes exclusion theorems for compact Hausdorff spaces — in particular completely
normal ccc compacta and Corson compacta — across ZFC, `2^{ℵ₁} ≠ 𝔠` (and its strengthenings `CH`
and `◇`), and `MA(ℵ₁)`:

1. **Šapirovskiĭ's bounds for completely normal ccc compacta (ZFC)**:
   * `compact_t2_completelyNormal_ccc_weightAtMostContinuum`: every compact Hausdorff completely
     normal space satisfying the countable chain condition has weight at most `𝔠`.
   * `weightAtMostContinuum_ccc_card_regularOpen_le_continuum` and
     `compact_t2_completelyNormal_ccc_card_regularOpen_le_continuum`: every ccc space of weight at
     most `𝔠` — and hence every compact Hausdorff completely normal ccc space — has at most `𝔠`
     regular open sets.
2. **Countable spread and hereditary Lindelöfness of Corson compacta under `2^{ℵ₁} ≠ 𝔠`**:
   * `two_pow_mk_discrete_le_card_regularOpen_of_completelyNormal` (ZFC): in any completely normal
     space, every discrete subset `D` satisfies `2 ^ #D ≤ |RO(X)|`.
   * `compact_t2_completelyNormal_ccc_discrete_countable_of_not_two_pow_aleph_one_eq_c`: under
     `2^{ℵ₁} ≠ 𝔠`, every compact Hausdorff completely normal ccc space has countable spread (every
     discrete subspace is countable).
   * `not_two_pow_aleph_one_eq_c_compact_t2_ccc_completelyNormal_countablyTight` (and its `CH`
     corollary): under `2^{ℵ₁} ≠ 𝔠`, every compact Hausdorff completely normal ccc space has
     countable tightness (combining countable spread with Arhangel'skiĭ's free-sequence theorem).
   * `exists_uncountable_discrete_of_hereditarilyMetaLindelof_not_hereditarilyLindelof` and
     `corsonCompact_hereditarilyLindelof_of_discrete_countable` (ZFC): via Yakovlev's theorem,
     every Corson compactum of countable spread is hereditarily Lindelöf.
   * `not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_hereditarilyLindelof`,
     `not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_perfectlyNormal`, and
     `not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_hereditarilyParacompact` (with `CH`
     and `◇` corollaries): under `2^{ℵ₁} ≠ 𝔠`, every completely normal ccc Corson compactum is
     hereditarily Lindelöf, perfectly normal, and hereditarily paracompact.
3. **Hereditary paracompactness reduction and `MA(ℵ₁)` for ccc Corson compacta**:
   * `hereditarilyParacompactSpace_iff_open_paracompact` (ZFC): a space is hereditarily paracompact
     if and only if every open subspace is paracompact.
   * `maAlephOne_corsonCompact_ccc_metrizable`,
     `maAlephOne_corsonCompact_ccc_perfectlyNormal`, and
     `maAlephOne_corsonCompact_ccc_hereditarilyParacompact`: under `MA(ℵ₁)`, every ccc Corson
     compactum is metrizable (hence perfectly normal and hereditarily paracompact).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Ordinal TopologicalSpace Function Order
open scoped TopologyByExample

namespace TopologyByExample.CompactHausdorff

universe u

/-! ## Part 1: Šapirovskiĭ's weight and regular-open bounds (ZFC) -/

/-- In a ccc space, every family of open sets contains a countable subfamily whose union is dense
in the union of the whole family. -/
private theorem ccc_exists_countable_dense_subfamily_b9 {X : Type u} [TopologicalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    {𝒰 : Set (Set X)} (h𝒰o : ∀ U ∈ 𝒰, IsOpen U) :
    ∃ 𝒞 ⊆ 𝒰, 𝒞.Countable ∧ ⋃₀ 𝒰 ⊆ closure (⋃₀ 𝒞) := by
  classical
  let Good : Set (Set X) := {V : Set X | IsOpen V ∧ V.Nonempty ∧ ∃ U ∈ 𝒰, V ⊆ U}
  obtain ⟨M, ⟨hMG, hMdisj⟩, hMmax⟩ :=
    zorn_subset {M : Set (Set X) | M ⊆ Good ∧ M.PairwiseDisjoint id} fun c hc hchain ↦ by
      refine ⟨⋃₀ c, ⟨sUnion_subset fun M hMc ↦ (hc hMc).1, ?_⟩,
        fun M hMc ↦ subset_sUnion_of_mem hMc⟩
      intro U₁ hU₁ U₂ hU₂ hne
      rcases mem_sUnion.1 hU₁ with ⟨M₁, hM₁c, hU₁M₁⟩
      rcases mem_sUnion.1 hU₂ with ⟨M₂, hM₂c, hU₂M₂⟩
      rcases hchain.total hM₁c hM₂c with h12 | h21
      · exact (hc hM₂c).2 (h12 hU₁M₁) hU₂M₂ hne
      · exact (hc hM₁c).2 hU₁M₁ (h21 hU₂M₂) hne
  have hMc : M.Countable := hccc M (fun V hVM ↦ ⟨(hMG hVM).1, (hMG hVM).2.1⟩) hMdisj
  have hpick : ∀ V : M, ∃ U ∈ 𝒰, V.val ⊆ U := fun V ↦ (hMG V.property).2.2
  choose Uof hUof𝒰 hVsubU using hpick
  let 𝒞 : Set (Set X) := range Uof
  have h𝒞c : 𝒞.Countable := by
    have : Countable M := hMc.to_subtype
    exact countable_range Uof
  refine ⟨𝒞, by rintro _ ⟨V, rfl⟩; exact hUof𝒰 V, h𝒞c, fun x hx ↦ ?_⟩
  rcases mem_sUnion.1 hx with ⟨U, hU𝒰, hxU⟩
  rw [mem_closure_iff]
  intro O hOo hxO
  by_contra hno
  let V : Set X := O ∩ U
  have hVgood : V ∈ Good := ⟨hOo.inter (h𝒰o U hU𝒰), ⟨x, hxO, hxU⟩, U, hU𝒰, inter_subset_right⟩
  have hdisj : ∀ W ∈ M, Disjoint V W := fun W hWM ↦ by
    rw [disjoint_left]
    intro y hyV hyW
    have hy𝒞 : y ∈ ⋃₀ 𝒞 := mem_sUnion.2 ⟨Uof ⟨W, hWM⟩, ⟨⟨W, hWM⟩, rfl⟩, hVsubU ⟨W, hWM⟩ hyW⟩
    exact hno ⟨y, hyV.1, hy𝒞⟩
  have hM' : insert V M ⊆ Good ∧ (insert V M).PairwiseDisjoint id := by
    refine ⟨insert_subset hVgood hMG, ?_⟩
    rw [pairwiseDisjoint_insert]
    exact ⟨hMdisj, fun W hWM _ ↦ hdisj W hWM⟩
  have hVM : V ∈ M := (hMmax hM' (subset_insert V M)) (mem_insert V M)
  have hx𝒞 : x ∈ ⋃₀ 𝒞 := mem_sUnion.2 ⟨Uof ⟨V, hVM⟩, ⟨⟨V, hVM⟩, rfl⟩, hVsubU ⟨V, hVM⟩ ⟨hxO, hxU⟩⟩
  exact hno ⟨x, hxO, hx𝒞⟩

/-- **Šapirovskiĭ's weight bound for completely normal ccc compacta (ZFC)**: every compact
Hausdorff completely normal space satisfying the countable chain condition has weight at most
`𝔠`. -/
theorem compact_t2_completelyNormal_ccc_weightAtMostContinuum {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : WeightAtMostContinuum X :=
  compact_t2_ccc_not_containsBetaNat_weightAtMostContinuum hccc
    (fun hβ ↦ containsBetaNat_not_completelyNormal (X := X) (h := hβ) inferInstance)

/-- Every ccc space of weight at most `𝔠` has at most `𝔠` regular open sets (ZFC). -/
theorem weightAtMostContinuum_ccc_card_regularOpen_le_continuum {X : Type u} [TopologicalSpace X]
    [hw : WeightAtMostContinuum X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    #{U : Set X // interior (closure U) = U} ≤ Cardinal.lift.{u, 0} Cardinal.continuum := by
  classical
  obtain ⟨ℬ, hℬbasis, hℬcard⟩ := hw.out
  let regOpen : (ULift.{u} ℕ → Option ℬ) → Set X := fun f ↦
    interior (closure (⋃ n : ULift.{u} ℕ, match f n with | some B => B.val | none => ∅))
  have hmem_range : ∀ U : {U : Set X // interior (closure U) = U}, U.val ∈ range regOpen := by
    intro U
    have hUo : IsOpen U.val := U.property ▸ isOpen_interior
    let 𝒰 : Set (Set X) := {B ∈ ℬ | B ⊆ U.val}
    have h𝒰o : ∀ B ∈ 𝒰, IsOpen B := fun B hB ↦ hℬbasis.isOpen hB.1
    have h𝒰cov : ⋃₀ 𝒰 = U.val := by
      refine Subset.antisymm (sUnion_subset fun B hB ↦ hB.2) fun x hxU ↦ ?_
      obtain ⟨B, hBℬ, hxB, hBU⟩ := hℬbasis.exists_subset_of_mem_open hxU hUo
      exact mem_sUnion.2 ⟨B, ⟨hBℬ, hBU⟩, hxB⟩
    obtain ⟨𝒞, h𝒞𝒰, h𝒞c, h𝒞dense⟩ := ccc_exists_countable_dense_subfamily_b9 hccc h𝒰o
    have hclEq : closure (⋃₀ 𝒞) = closure U.val := by
      apply Subset.antisymm
      · exact closure_mono (sUnion_subset fun B hB ↦ (h𝒞𝒰 hB).2)
      · exact closure_minimal (h𝒰cov ▸ h𝒞dense) isClosed_closure
    have hf_ex : ∃ f : ULift.{u} ℕ → Option ℬ,
        (⋃ n : ULift.{u} ℕ, match f n with | some B => B.val | none => ∅) = ⋃₀ 𝒞 := by
      by_cases h𝒞ne : 𝒞.Nonempty
      · have : Countable 𝒞 := h𝒞c.to_subtype
        have : Nonempty 𝒞 := h𝒞ne.to_subtype
        obtain ⟨enum, henum⟩ := exists_surjective_nat 𝒞
        refine ⟨fun n ↦ some ⟨(enum n.down).val, (h𝒞𝒰 (enum n.down).property).1⟩, ?_⟩
        ext z
        simp only [mem_iUnion, mem_sUnion]
        constructor
        · rintro ⟨n, hz⟩
          exact ⟨(enum n.down).val, (enum n.down).property, hz⟩
        · rintro ⟨B, hB𝒞, hzB⟩
          obtain ⟨k, hk⟩ := henum ⟨B, hB𝒞⟩
          exact ⟨ULift.up k, by rwa [congrArg Subtype.val hk]⟩
      · have h𝒞e : 𝒞 = ∅ := not_nonempty_iff_eq_empty.1 h𝒞ne
        subst h𝒞e
        exact ⟨fun _ ↦ none, by simp⟩
    obtain ⟨f, hfEq⟩ := hf_ex
    refine ⟨f, ?_⟩
    change interior (closure _) = U.val
    rw [hfEq, hclEq, U.property]
  choose φ hφ using hmem_range
  have hφ_inj : Injective φ := fun U₁ U₂ hEq ↦ Subtype.ext <| by
    rw [← hφ U₁, ← hφ U₂, hEq]
  have hnat : #(ULift.{u} ℕ) = (ℵ₀ : Cardinal.{u}) := by
    rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
  have hOpt : #(Option ℬ) ≤ (𝔠 : Cardinal.{u}) := by
    rw [Cardinal.mk_option]
    calc
      #ℬ + 1 ≤ 𝔠 + 𝔠 :=
        add_le_add hℬcard (one_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)
      _ = 𝔠 := Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le
  rw [Cardinal.lift_continuum]
  calc
    #{U : Set X // interior (closure U) = U} ≤ #(ULift.{u} ℕ → Option ℬ) :=
      Cardinal.mk_le_of_injective hφ_inj
    _ = #(Option ℬ) ^ #(ULift.{u} ℕ) := by
      rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id]
    _ = #(Option ℬ) ^ (ℵ₀ : Cardinal.{u}) := by rw [hnat]
    _ ≤ (𝔠 : Cardinal.{u}) ^ (ℵ₀ : Cardinal.{u}) := Cardinal.power_le_power_right hOpt
    _ = (2 ^ (ℵ₀ : Cardinal.{u})) ^ (ℵ₀ : Cardinal.{u}) := by rw [Cardinal.two_power_aleph0]
    _ = 2 ^ ((ℵ₀ : Cardinal.{u}) * ℵ₀) := by rw [← Cardinal.power_mul]
    _ = 2 ^ (ℵ₀ : Cardinal.{u}) := by rw [Cardinal.mul_eq_self le_rfl]
    _ = (𝔠 : Cardinal.{u}) := Cardinal.two_power_aleph0

/-- **Šapirovskiĭ's regular-open bound (ZFC)**: every compact Hausdorff completely normal space
satisfying the countable chain condition has at most `𝔠` regular open sets. -/
theorem compact_t2_completelyNormal_ccc_card_regularOpen_le_continuum {X : Type u}
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    #{U : Set X // interior (closure U) = U} ≤ Cardinal.lift.{u, 0} Cardinal.continuum := by
  have : WeightAtMostContinuum X :=
    compact_t2_completelyNormal_ccc_weightAtMostContinuum hccc
  exact weightAtMostContinuum_ccc_card_regularOpen_le_continuum hccc

/-! ## Part 2: Complete normality, countable spread, and Corson compacta under `2^{ℵ₁} ≠ 𝔠` -/

/-- For any set `U`, `interior (closure U)` is regular open. -/
private lemma interior_closure_regularOpen {X : Type u} [TopologicalSpace X] (U : Set X) :
    interior (closure (interior (closure U))) = interior (closure U) := by
  apply Subset.antisymm
  · exact interior_mono (closure_minimal interior_subset isClosed_closure)
  · exact interior_maximal subset_closure isOpen_interior

/-- In any completely normal space `X`, every discrete subset `D` satisfies
`2 ^ #D ≤ |RO(X)|` (ZFC). -/
theorem two_pow_mk_discrete_le_card_regularOpen_of_completelyNormal {X : Type u}
    [TopologicalSpace X] [hcn : CompletelyNormalSpace X] {D : Set X} [hdisc : DiscreteTopology D] :
    (2 : Cardinal.{u}) ^ #D ≤ #{U : Set X // interior (closure U) = U} := by
  classical
  have hiso : ∀ d : D, ∃ O : Set X, IsOpen O ∧ Subtype.val ⁻¹' O = {d} := fun d ↦
    isOpen_induced_iff.1 (isOpen_discrete ({d} : Set D))
  choose Oof hOof hOeq using hiso
  have hsep : ∀ A : Set D, ∃ U V : Set X,
      IsOpen U ∧ IsOpen V ∧ Subtype.val '' A ⊆ U ∧ Subtype.val '' Aᶜ ⊆ V ∧ Disjoint U V := by
    intro A
    have h1 : Disjoint (closure (Subtype.val '' A)) (Subtype.val '' Aᶜ) := by
      rw [disjoint_left]
      rintro _ hx ⟨d, hd, rfl⟩
      have hdO : d.val ∈ Oof d := by
        have : d ∈ Subtype.val ⁻¹' Oof d := (hOeq d).symm ▸ mem_singleton d
        exact this
      obtain ⟨y, hyO, ⟨a, haA, rfl⟩⟩ := mem_closure_iff.1 hx (Oof d) (hOof d) hdO
      have had : a = d := mem_singleton_iff.1 (hOeq d ▸ hyO)
      exact hd (had ▸ haA)
    have h2 : Disjoint (Subtype.val '' A) (closure (Subtype.val '' Aᶜ)) := by
      rw [disjoint_left]
      rintro _ ⟨a, haA, rfl⟩ hx
      have haO : a.val ∈ Oof a := by
        have : a ∈ Subtype.val ⁻¹' Oof a := (hOeq a).symm ▸ mem_singleton a
        exact this
      obtain ⟨y, hyO, ⟨d, hdAc, rfl⟩⟩ := mem_closure_iff.1 hx (Oof a) (hOof a) haO
      have hda : d = a := mem_singleton_iff.1 (hOeq a ▸ hyO)
      exact hdAc (hda.symm ▸ haA)
    have hdisj := hcn.completely_normal h1 h2
    obtain ⟨S, hS, T, hT, hST⟩ := Filter.disjoint_iff.1 hdisj
    refine ⟨interior S, interior T, isOpen_interior, isOpen_interior, ?_, ?_,
      hST.mono interior_subset interior_subset⟩
    · intro x hx
      exact mem_interior_iff_mem_nhds.2 (mem_nhdsSet_iff_forall.1 hS x hx)
    · intro x hx
      exact mem_interior_iff_mem_nhds.2 (mem_nhdsSet_iff_forall.1 hT x hx)
  choose Uof Vof hUo hVo hAU hAV hUV using hsep
  let φ : Set D → {U : Set X // interior (closure U) = U} :=
    fun A ↦ ⟨interior (closure (Uof A)), interior_closure_regularOpen (Uof A)⟩
  have hφ_inj : Injective φ := by
    intro A₁ A₂ hEq
    have hW : interior (closure (Uof A₁)) = interior (closure (Uof A₂)) := congrArg Subtype.val hEq
    have hsub : ∀ {B₁ B₂ : Set D},
        interior (closure (Uof B₁)) = interior (closure (Uof B₂)) → B₁ ⊆ B₂ := by
      intro B₁ B₂ hEqB d hd₁
      by_contra hd₂
      have hmem₁ : d.val ∈ interior (closure (Uof B₁)) :=
        interior_maximal subset_closure (hUo B₁) (hAU B₁ ⟨d, hd₁, rfl⟩)
      have hmem₂ : d.val ∈ closure (Uof B₂) := interior_subset (hEqB ▸ hmem₁)
      have hmemV : d.val ∈ Vof B₂ := hAV B₂ ⟨d, hd₂, rfl⟩
      exact disjoint_left.1 ((hUV B₂).closure_left (hVo B₂)) hmem₂ hmemV
    exact Subset.antisymm (hsub hW) (hsub hW.symm)
  calc
    (2 : Cardinal.{u}) ^ #D = #(Set D) := (Cardinal.mk_set (α := D)).symm
    _ ≤ #{U : Set X // interior (closure U) = U} := Cardinal.mk_le_of_injective hφ_inj

/-- Under `2^{ℵ₁} ≠ 𝔠`, every discrete subset of a compact Hausdorff completely normal ccc space
is countable (countable spread). -/
theorem compact_t2_completelyNormal_ccc_discrete_countable_of_not_two_pow_aleph_one_eq_c
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (h : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum))
    {D : Set X} [DiscreteTopology D] : D.Countable := by
  by_contra hnc
  have hgt : (ℵ₀ : Cardinal.{u}) < #D := by
    by_contra hle
    exact hnc (Cardinal.le_aleph0_iff_set_countable.1 (not_lt.1 hle))
  have hale1 : Cardinal.lift.{u, 0} (Cardinal.aleph 1) ≤ #D := by
    have hsucc : Order.succ (ℵ₀ : Cardinal.{u}) ≤ #D := Order.succ_le_of_lt hgt
    have hEq : Order.succ (ℵ₀ : Cardinal.{u}) = Cardinal.lift.{u, 0} (Cardinal.aleph 1) := by
      rw [← Cardinal.succ_aleph0, Cardinal.lift_succ, Cardinal.lift_aleph0]
    exact hEq ▸ hsucc
  have hbound : (2 : Cardinal.{u}) ^ Cardinal.lift.{u, 0} (Cardinal.aleph 1) ≤
      Cardinal.lift.{u, 0} Cardinal.continuum :=
    (Cardinal.power_le_power_left two_ne_zero hale1).trans <|
      (two_pow_mk_discrete_le_card_regularOpen_of_completelyNormal (D := D)).trans
        (compact_t2_completelyNormal_ccc_card_regularOpen_le_continuum hccc)
  have hle : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 ≤ 𝔠 := Cardinal.lift_le.1 (by
    simpa only [Cardinal.lift_power, Cardinal.lift_ofNat] using hbound)
  have hge : (𝔠 : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ Cardinal.aleph 1 := by
    rw [← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left two_ne_zero Cardinal.aleph0_lt_aleph_one.le
  exact h (le_antisymm hle hge)

/-- Under `2^{ℵ₁} ≠ 𝔠`, every compact Hausdorff completely normal space satisfying the countable
chain condition is countably tight (combining Šapirovskiĭ's regular-open bound, countable spread,
and Arhangel'skiĭ's free-sequence theorem). -/
theorem not_two_pow_aleph_one_eq_c_compact_t2_ccc_completelyNormal_countablyTight
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (h : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) :
    CountablyTightSpace X := by
  by_contra hnt
  obtain ⟨x, hx⟩ := compact_t2_not_countablyTight_exists_free_sequence hnt
  have hx_not_cl : ∀ α : OmegaOne, x α ∉ closure (x '' {β : OmegaOne | β ≠ α}) := by
    intro α hmem
    have hsplit : x '' {β : OmegaOne | β ≠ α} = (x '' Iio α) ∪ (x '' Ioi α) := by
      ext z
      simp only [mem_image, mem_ofPred_eq, mem_union, mem_Iio, mem_Ioi]
      constructor
      · rintro ⟨β, hβα, rfl⟩
        rcases lt_or_gt_of_ne hβα with hlt | hgt
        · exact Or.inl ⟨β, hlt, rfl⟩
        · exact Or.inr ⟨β, hgt, rfl⟩
      · rintro (⟨β, hlt, rfl⟩ | ⟨β, hgt, rfl⟩)
        · exact ⟨β, ne_of_lt hlt, rfl⟩
        · exact ⟨β, ne_of_gt hgt, rfl⟩
    rw [hsplit, closure_union] at hmem
    rcases hmem with hleft | hright
    · exact disjoint_left.1 (hx α) hleft (subset_closure ⟨α, mem_Ici.2 le_rfl, rfl⟩)
    · have hIoi : Ioi α = Ici (Order.succ α) := by
        ext β; simp only [mem_Ioi, mem_Ici]; exact Order.succ_le_iff.symm
      rw [hIoi] at hright
      exact disjoint_left.1 (hx (Order.succ α))
        (subset_closure ⟨α, mem_Iio.2 (Order.lt_succ α), rfl⟩) hright
  have hx_inj : Injective x := by
    intro α β hEq
    by_contra hne
    exact hx_not_cl β (subset_closure ⟨α, hne, hEq⟩)
  have : DiscreteTopology (range x) := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, α, rfl⟩
    have hnot : x α ∉ closure (x '' {β : OmegaOne | β ≠ α}) := hx_not_cl α
    rw [isOpen_induced_iff]
    refine ⟨(closure (x '' {β : OmegaOne | β ≠ α}))ᶜ, isClosed_closure.isOpen_compl, ?_⟩
    ext ⟨y, β, rfl⟩
    simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
    constructor
    · intro hmem
      by_contra hne
      exact hmem (subset_closure ⟨β, fun heq ↦ hne (Subtype.ext (congrArg x heq)), rfl⟩)
    · intro hEq
      have hβα : β = α := hx_inj (congrArg Subtype.val hEq)
      subst hβα
      exact hnot
  have hcnt : (range x).Countable :=
    compact_t2_completelyNormal_ccc_discrete_countable_of_not_two_pow_aleph_one_eq_c hccc h
  have hle : #(range x) ≤ (ℵ₀ : Cardinal.{u}) := Cardinal.le_aleph0_iff_set_countable.2 hcnt
  have hmk : #(range x) = Cardinal.lift.{u, 0} (Cardinal.aleph 1) := by
    have h1 := (Equiv.ofInjective x hx_inj).symm.lift_cardinal_eq
    have hΩ : #OmegaOne = Cardinal.aleph 1 := TodorcevicStrongSSpace.cardinality
    simpa only [Cardinal.lift_id', hΩ] using h1
  rw [hmk] at hle
  have hle0 : Cardinal.aleph 1 ≤ (ℵ₀ : Cardinal.{0}) :=
    Cardinal.lift_le.1 (by simpa only [Cardinal.lift_aleph0] using hle)
  exact not_le_of_gt Cardinal.aleph0_lt_aleph_one hle0

/-- Under `CH`, every compact Hausdorff completely normal ccc space is countably tight. -/
theorem ch_compact_t2_ccc_completelyNormal_countablyTight
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    CountablyTightSpace X :=
  not_two_pow_aleph_one_eq_c_compact_t2_ccc_completelyNormal_countablyTight hccc
    (fun h ↦ (Cardinal.cantor (Cardinal.aleph 1)).ne' (hCH ▸ h))

/-- Every hereditarily meta-Lindelöf space that is not hereditarily Lindelöf contains an
uncountable discrete subspace (of cardinality `ℵ₁`) (ZFC). -/
theorem exists_uncountable_discrete_of_hereditarilyMetaLindelof_not_hereditarilyLindelof
    {X : Type u} [TopologicalSpace X]
    (hml : ∀ (𝒰 : Set (Set X)), (∀ U ∈ 𝒰, IsOpen U) →
      ∃ (κ : Type u) (V : κ → Set X),
        (∀ k, IsOpen (V k)) ∧ (∀ k, ∃ U ∈ 𝒰, V k ⊆ U) ∧
        (∀ x : X, {k : κ | x ∈ V k}.Countable) ∧ (⋃ k, V k) = ⋃₀ 𝒰)
    (hnhl : ¬HereditarilyLindelofSpace X) :
    ∃ D : Set X, DiscreteTopology D ∧ #D = Cardinal.lift.{u, 0} (Cardinal.aleph 1) := by
  classical
  have hex : ∃ S : Set X, ¬IsLindelof S := by
    by_contra hall
    push Not at hall
    exact hnhl ⟨fun S _ ↦ hall S⟩
  obtain ⟨S, hSnl⟩ := hex
  have hcov : ∃ (𝒰 : Set (Set X)), (∀ U ∈ 𝒰, IsOpen U) ∧ S ⊆ ⋃₀ 𝒰 ∧
      ∀ 𝒱 ⊆ 𝒰, 𝒱.Countable → ¬(S ⊆ ⋃₀ 𝒱) := by
    by_contra hall
    push Not at hall
    apply hSnl
    rw [isLindelof_iff_countable_subcover]
    intro ι U hUo hScov
    obtain ⟨𝒱, h𝒱sub, h𝒱cnt, hScov'⟩ := hall (range U)
      (by rintro _ ⟨i, rfl⟩; exact hUo i) (by rwa [sUnion_range])
    have hpick : ∀ W : 𝒱, ∃ i : ι, U i = W.val := fun W ↦ h𝒱sub W.property
    choose idx hidx using hpick
    have : Countable 𝒱 := h𝒱cnt.to_subtype
    refine ⟨range idx, countable_range idx, fun y hyS ↦ ?_⟩
    obtain ⟨W, hW𝒱, hyW⟩ := mem_sUnion.1 (hScov' hyS)
    exact mem_iUnion₂.2 ⟨idx ⟨W, hW𝒱⟩, mem_range_self _, by rwa [hidx ⟨W, hW𝒱⟩]⟩
  obtain ⟨𝒰, h𝒰o, hScov, hnocnt⟩ := hcov
  obtain ⟨κ, V, hVo, hVref, hVpc, hVcov⟩ := hml 𝒰 h𝒰o
  choose Uof hUof𝒰 hVsubU using hVref
  have hSsubV : S ⊆ ⋃ k : κ, V k := hVcov.symm ▸ hScov
  have hne_diff : ∀ K : Set κ, K.Countable → (S \ ⋃ k ∈ K, V k).Nonempty := by
    intro K hKcnt
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
    apply hnocnt (Uof '' K) (by rintro _ ⟨k, _, rfl⟩; exact hUof𝒰 k) (hKcnt.image Uof)
    intro y hyS
    obtain ⟨k, hkK, hyVk⟩ := mem_iUnion₂.1 (hemp hyS)
    exact mem_sUnion.2 ⟨Uof k, ⟨k, hkK, rfl⟩, hVsubU k hyVk⟩
  let recStep (α : OmegaOne) (f : ∀ β < α, X) : X :=
    let K : Set κ := ⋃ β : Iio α, {k : κ | f β.val β.property ∈ V k}
    if h : (S \ ⋃ k ∈ K, V k).Nonempty then Classical.choose h
    else Classical.choose (hne_diff ∅ countable_empty)
  let x : OmegaOne → X := wellFounded_lt.fix recStep
  have hx_eq : ∀ α : OmegaOne, x α = recStep α (fun β _ ↦ x β) :=
    fun α ↦ wellFounded_lt.fix_eq recStep α
  have hx_prop : ∀ α : OmegaOne,
      x α ∈ S ∧ ∀ β < α, ∀ k : κ, x β ∈ V k → x α ∉ V k := by
    intro α
    let K : Set κ := ⋃ β : Iio α, {k : κ | x β.val ∈ V k}
    have hKcnt : K.Countable := by
      have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
      exact countable_iUnion fun β ↦ hVpc (x β.val)
    have hne : (S \ ⋃ k ∈ K, V k).Nonempty := hne_diff K hKcnt
    have hspec := Classical.choose_spec hne
    have hval : x α = Classical.choose hne := by
      rw [hx_eq α]
      dsimp only [recStep]
      exact dite_eq_left_of_eq_true (eq_true hne)
    rw [hval]
    refine ⟨hspec.1, fun β hβα k hβVk hαVk ↦ hspec.2 ?_⟩
    exact mem_iUnion₂.2 ⟨k, mem_iUnion.2 ⟨⟨β, mem_Iio.2 hβα⟩, hβVk⟩, hαVk⟩
  have hpickV : ∀ α : OmegaOne, ∃ k : κ, x α ∈ V k := fun α ↦
    mem_iUnion.1 (hSsubV (hx_prop α).1)
  choose kof hkof using hpickV
  have huniq : ∀ α β : OmegaOne, x β ∈ V (kof α) → β = α := by
    intro α β hmem
    rcases lt_trichotomy β α with hlt | rfl | hgt
    · exact ((hx_prop α).2 β hlt (kof α) hmem (hkof α)).elim
    · rfl
    · exact ((hx_prop β).2 α hgt (kof α) (hkof α) hmem).elim
  have hx_inj : Injective x := fun α β hEq ↦ huniq β α (hEq ▸ hkof β)
  have hdisc : DiscreteTopology (range x) := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, α, rfl⟩
    rw [isOpen_induced_iff]
    refine ⟨V (kof α), hVo (kof α), ?_⟩
    ext ⟨_, β, rfl⟩
    simp only [mem_preimage, mem_singleton_iff]
    constructor
    · intro hmem
      exact Subtype.ext (congrArg x (huniq α β hmem))
    · intro hEq
      have hβα : β = α := hx_inj (congrArg Subtype.val hEq)
      exact hβα ▸ hkof α
  refine ⟨range x, hdisc, ?_⟩
  have h1 := (Equiv.ofInjective x hx_inj).symm.lift_cardinal_eq
  have hΩ : #OmegaOne = Cardinal.aleph 1 := TodorcevicStrongSSpace.cardinality
  simpa only [Cardinal.lift_id', hΩ] using h1

/-- Every Corson compactum of countable spread (every discrete subspace is countable) is
hereditarily Lindelöf (ZFC, via Yakovlev's theorem). -/
theorem corsonCompact_hereditarilyLindelof_of_discrete_countable {X : Type u} [TopologicalSpace X]
    [CorsonCompactSpace X] (hspread : ∀ D : Set X, DiscreteTopology D → D.Countable) :
    HereditarilyLindelofSpace X := by
  by_contra hnhl
  have hml : ∀ (𝒰 : Set (Set X)), (∀ U ∈ 𝒰, IsOpen U) →
      ∃ (κ : Type u) (V : κ → Set X),
        (∀ k, IsOpen (V k)) ∧ (∀ k, ∃ U ∈ 𝒰, V k ⊆ U) ∧
        (∀ x : X, {k : κ | x ∈ V k}.Countable) ∧ (⋃ k, V k) = ⋃₀ 𝒰 := by
    intro 𝒰 h𝒰o
    obtain ⟨κ, V, hVo, hVref, hVpc, hVcov⟩ :=
      corsonCompact_hereditarilyMetaLindelof (X := X) (I := 𝒰) (U := Subtype.val)
        (fun U ↦ h𝒰o U.val U.property)
    refine ⟨κ, V, hVo, fun k ↦ ?_, hVpc, by simpa only [sUnion_eq_iUnion] using hVcov⟩
    obtain ⟨U, hsub⟩ := hVref k
    exact ⟨U.val, U.property, hsub⟩
  obtain ⟨D, hdisc, hmk⟩ :=
    exists_uncountable_discrete_of_hereditarilyMetaLindelof_not_hereditarilyLindelof hml hnhl
  have hDcnt : D.Countable := hspread D hdisc
  have hle : Cardinal.lift.{u, 0} (Cardinal.aleph 1) ≤ (ℵ₀ : Cardinal.{u}) :=
    hmk ▸ Cardinal.le_aleph0_iff_set_countable.2 hDcnt
  have h0 : Cardinal.aleph 1 ≤ (ℵ₀ : Cardinal.{0}) := Cardinal.lift_le.1 (by
    simpa only [Cardinal.lift_aleph0] using hle)
  exact not_lt_of_ge h0 Cardinal.aleph0_lt_aleph_one

/-- Under `2^{ℵ₁} ≠ 𝔠`, every completely normal ccc Corson compactum is hereditarily Lindelöf. -/
theorem not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_hereditarilyLindelof
    {X : Type u} [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (h : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) :
    HereditarilyLindelofSpace X := by
  have : CompactSpace X := corsonCompact_compact
  have : T2Space X := corsonCompact_t2
  exact corsonCompact_hereditarilyLindelof_of_discrete_countable fun D hdisc ↦
    @compact_t2_completelyNormal_ccc_discrete_countable_of_not_two_pow_aleph_one_eq_c X _ _ _ _
      hccc h D hdisc

/-- Under `2^{ℵ₁} ≠ 𝔠`, every completely normal ccc Corson compactum is perfectly normal. -/
theorem not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_perfectlyNormal
    {X : Type u} [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (h : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) :
    PerfectlyNormalSpace X := by
  have : CompactSpace X := corsonCompact_compact
  have : T2Space X := corsonCompact_t2
  have : HereditarilyLindelofSpace X :=
    not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_hereditarilyLindelof hccc h
  exact perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

/-- Under `2^{ℵ₁} ≠ 𝔠`, every completely normal ccc Corson compactum is hereditarily
paracompact. -/
theorem not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_hereditarilyParacompact
    {X : Type u} [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (h : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) :
    HereditarilyParacompactSpace X := by
  have : CompactSpace X := corsonCompact_compact
  have : T2Space X := corsonCompact_t2
  have : HereditarilyLindelofSpace X :=
    not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_hereditarilyLindelof hccc h
  exact hereditarilyLindelof_regular_hereditarilyParacompact

/-- Under `CH`, every completely normal ccc Corson compactum is perfectly normal. -/
theorem ch_corson_ccc_completelyNormal_perfectlyNormal
    {X : Type u} [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    PerfectlyNormalSpace X :=
  not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_perfectlyNormal hccc
    (fun h ↦ (Cardinal.cantor (Cardinal.aleph 1)).ne' (hCH ▸ h))

/-- Under `CH`, every completely normal ccc Corson compactum is hereditarily paracompact. -/
theorem ch_corson_ccc_completelyNormal_hereditarilyParacompact
    {X : Type u} [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    HereditarilyParacompactSpace X :=
  not_two_pow_aleph_one_eq_c_corson_ccc_completelyNormal_hereditarilyParacompact hccc
    (fun h ↦ (Cardinal.cantor (Cardinal.aleph 1)).ne' (hCH ▸ h))

/-- Under `◇`, every completely normal ccc Corson compactum is perfectly normal. -/
theorem diamond_corson_ccc_completelyNormal_perfectlyNormal
    {X : Type u} [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hDiam : OrdinalCombinatorics.Diamond) :
    PerfectlyNormalSpace X :=
  ch_corson_ccc_completelyNormal_perfectlyNormal hccc (SetTheory.ch_of_diamond hDiam)

/-- Under `◇`, every completely normal ccc Corson compactum is hereditarily paracompact. -/
theorem diamond_corson_ccc_completelyNormal_hereditarilyParacompact
    {X : Type u} [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hDiam : OrdinalCombinatorics.Diamond) :
    HereditarilyParacompactSpace X :=
  ch_corson_ccc_completelyNormal_hereditarilyParacompact hccc (SetTheory.ch_of_diamond hDiam)

/-! ## Part 3: Open-subspace paracompactness reduction and `MA(ℵ₁)` for ccc Corson compacta -/

/-- A topological space is hereditarily paracompact if and only if every open subspace is
paracompact (ZFC). -/
theorem hereditarilyParacompactSpace_iff_open_paracompact {X : Type u} [TopologicalSpace X] :
    HereditarilyParacompactSpace X ↔ ∀ U : Set X, IsOpen U → ParacompactSpace U := by
  constructor
  · intro h U _
    exact h.out U
  · intro hopen
    refine ⟨fun S ↦ ⟨fun α s hs hcov ↦ ?_⟩⟩
    have hOex : ∀ i : α, ∃ O : Set X, IsOpen O ∧ Subtype.val ⁻¹' O = s i := fun i ↦
      isOpen_induced_iff.1 (hs i)
    choose O hOo hOeq using hOex
    let W : Set X := ⋃ i : α, O i
    have hWo : IsOpen W := isOpen_iUnion hOo
    have : ParacompactSpace W := hopen W hWo
    have hWcov : (⋃ i : α, (Subtype.val ⁻¹' O i : Set W)) = Set.univ := by
      ext ⟨x, hxW⟩
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      exact mem_iUnion.1 hxW
    obtain ⟨β, t, hto, htcov, htlf, htref⟩ :=
      ParacompactSpace.locallyFinite_refinement α (fun i ↦ (Subtype.val ⁻¹' O i : Set W))
        (fun i ↦ (hOo i).preimage continuous_subtypeVal) hWcov
    have hSW : S ⊆ W := by
      intro x hxS
      have hmem : (⟨x, hxS⟩ : S) ∈ ⋃ i : α, s i := hcov.symm ▸ mem_univ _
      obtain ⟨i, hi⟩ := mem_iUnion.1 hmem
      rw [← hOeq i] at hi
      exact mem_iUnion.2 ⟨i, hi⟩
    let emb : S → W := fun x ↦ ⟨x.val, hSW x.property⟩
    have hemb_cont : Continuous emb := continuous_subtypeVal.subtype_mk _
    refine ⟨β, fun j ↦ emb ⁻¹' t j, fun j ↦ (hto j).preimage hemb_cont, ?_, ?_, fun j ↦ ?_⟩
    · ext x
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      exact mem_iUnion.1 (htcov.symm ▸ mem_univ (emb x))
    · intro x
      obtain ⟨u, hu, hfin⟩ := htlf (emb x)
      refine ⟨emb ⁻¹' u, hemb_cont.continuousAt hu, hfin.subset ?_⟩
      rintro j ⟨y, hy1, hy2⟩
      exact ⟨emb y, hy1, hy2⟩
    · obtain ⟨i, hi⟩ := htref j
      refine ⟨i, fun x hx ↦ ?_⟩
      rw [← hOeq i]
      exact hi hx

/-- Under `MA(ℵ₁)`, every Corson compactum satisfying the countable chain condition is
metrizable (combining Šapirovskiĭ's theorem with `corsonCompact_separable_metrizable`). -/
theorem maAlephOne_corsonCompact_ccc_metrizable_of_sapirovskii {X : Type u} [TopologicalSpace X]
    [CorsonCompactSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    MetrizableSpace X := by
  have : CompactSpace X := corsonCompact_compact
  have : T2Space X := corsonCompact_t2
  have : FrechetUrysohnSpace X := corsonCompact_frechetUrysohn
  have : CountablyTightSpace X := sequential_countablyTight
  have : SeparableSpace X := maAlephOne_compact_t2_ccc_countablyTight_separable hccc hMA
  exact corsonCompact_separable_metrizable

/-- Under `MA(ℵ₁)`, every Corson compactum satisfying the countable chain condition is perfectly
normal. -/
theorem maAlephOne_corsonCompact_ccc_perfectlyNormal {X : Type u} [TopologicalSpace X]
    [CorsonCompactSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    PerfectlyNormalSpace X := by
  have : MetrizableSpace X := maAlephOne_corsonCompact_ccc_metrizable_of_sapirovskii hccc hMA
  let := metrizableSpaceMetric X
  infer_instance

/-- Under `MA(ℵ₁)`, every Corson compactum satisfying the countable chain condition is
hereditarily paracompact. -/
theorem maAlephOne_corsonCompact_ccc_hereditarilyParacompact {X : Type u} [TopologicalSpace X]
    [CorsonCompactSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    HereditarilyParacompactSpace X := by
  have : MetrizableSpace X := maAlephOne_corsonCompact_ccc_metrizable_of_sapirovskii hccc hMA
  exact metrizable_hereditarilyParacompact

end TopologyByExample.CompactHausdorff
