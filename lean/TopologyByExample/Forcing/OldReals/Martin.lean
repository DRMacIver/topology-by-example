/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OldReals.Basic
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.MartinAxiom.Approximation
import TopologyByExample.Forcing.PartitionForcing.Width

/-!
# Localisation from Martin's axiom

A condition consists of a finite slalom and a finite family of functions to capture on
all later rows. Requiring the length of the slalom to be at least twice the size of this
family makes two conditions with the same slalom compatible. Thus the forcing is
σ-linked. Martin's axiom at `ℵ₁` gives a single slalom capturing any family of at most
`ℵ₁` functions, all inside the transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

noncomputable section

universe u

namespace TopologyByExample.Forcing.OldReals

open TransitiveModel PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A s t F G n : ZFSet.{u}}

/-- Finite slaloms of width at most `n + 1` in row `n`. -/
private def stems (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ∀ n ∈ dom s, HasInjectionIn V (apply s n) (insert n n))
    (finSeqs (finSubsetsIn V ZFSet.omega))

/-- The width restriction on finite sequences is definable in the model. -/
private theorem stems_mem : stems V ∈ V :=
  sep_mem_of_definable (by zfdef [definable_hasInjectionIn (V := V)])
    (finSeqs_mem_of_mem (finSubsetsIn_mem omega_mem))

/-- The empty sequence is a stem. -/
private theorem empty_mem_stems : ∅ ∈ stems V := by
  refine ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, ZFSet.empty_subset _,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
  rw [dom_empty]
  exact fun _ h ↦ (ZFSet.notMem_empty _ h).elim

/-- Finite sets of naturals and finite sequences of these are countable in the model. -/
private theorem stems_countable : IsCountableIn V (stems V) :=
  isCountableIn_of_subset stems_mem (finSeqs_mem_of_mem (finSubsetsIn_mem omega_mem))
    ZFSet.sep_subset (isCountableIn_of_hasInjectionIn
      (finSeqs_mem_of_mem (finSubsetsIn_mem omega_mem)) (finSeqs_mem_of_mem omega_mem)
      (hasInjectionIn_finSeqs_map (finSubsetsIn_mem omega_mem) omega_mem
        isCountableIn_finSubsetsIn_omega) isCountableIn_finSeqs_omega)

/-- The domain, range and width bounds of a stem. -/
private theorem stem_spec (hs : s ∈ stems V) :
    dom s ∈ ZFSet.omega ∧ ZFSet.IsFunc (dom s) (finSubsetsIn V ZFSet.omega) s ∧
      ∀ n ∈ dom s, HasInjectionIn V (apply s n) (insert n n) := by
  obtain ⟨hs, hb⟩ := ZFSet.mem_sep.mp hs
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hs
  rw [dom_eq_of_isFunc hf] at hb ⊢
  exact ⟨hm, hf, hb⟩

/-- A new row meets a promise if it contains the corresponding value. -/
private def Covers (V : Set ZFSet.{u}) [TransitiveModel V] (z f : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ b ∈ finSubsetsIn V ZFSet.omega,
    z = ZFSet.pair n b → apply f n ∈ b

/-- Fulfilment of a promise on one row is definable. -/
private theorem covers_definable : Definable2 V (Covers V) := by
  have := finSubsetsIn_mem (M := V) omega_mem
  unfold Covers
  zfdef

/-- Reserve enough space to combine two sets of promises. -/
private def Fits (V : Set ZFSet.{u}) (s F : ZFSet.{u}) : Prop :=
  HasInjectionIn V (ZFSet.prod (zfNat 2) F) (dom s)

/-- Cardinal comparison with a finite ordinal is absolute. -/
private theorem injection_into_nat_iff (hF : F ∈ V) (hn : n ∈ ZFSet.omega) :
    HasInjectionIn V F n ↔ size F ≤ size n := by
  refine hasInjectionIn_iff_size hF (trans omega_mem hn) ?_
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  rw [size_zfNat]
  exact ENat.natCast_ne_top _

/-- The length of the stem must be at least twice the number of promises. -/
private theorem fits_iff (hs : s ∈ stems V) (hF : F ∈ V) :
    Fits V s F ↔ size F + size F ≤ size (dom s) := by
  rw [Fits, injection_into_nat_iff (prod_mem (trans omega_mem (zfNat_mem_omega 2)) hF)
    (stem_spec hs).1, size_prod, size_zfNat, Nat.cast_ofNat, two_mul]

/-- A relation defined by separation lies in the corresponding product. -/
private theorem pairSep_subset {X Y : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop} :
    ZFSet.pairSep R X Y ⊆ ZFSet.prod X Y := by
  intro z hz
  obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩

/-- Restrict the finite promise forcing to pairs with sufficiently long stems. -/
private def poset (ha : A ∈ V) : ForcingPoset V :=
  (finitePromisePoset stems_mem empty_mem_stems ha covers_definable).restrictTo
    (ZFSet.pairSep (Fits V) (stems V) (finSubsetsIn V A))
    (pairSep_mem (by unfold Fits; zfdef [definable_hasInjectionIn (V := V)]) stems_mem
      (finSubsetsIn_mem ha))
    pairSep_subset
    (by
      refine pair_mem_pairSep.mpr ⟨empty_mem_stems, empty_mem_finSubsetsIn ha,
        (fits_iff empty_mem_stems (empty_mem V)).mpr ?_⟩
      have hz : size (∅ : ZFSet.{u}) = 0 := size_zfNat 0
      rw [dom_empty, hz, add_zero])

variable {ha : A ∈ V}

/-- Membership in the restricted partial order. -/
private theorem mem_poset :
    ZFSet.pair s F ∈ (poset ha).P ↔ s ∈ stems V ∧ F ∈ finSubsetsIn V A ∧ Fits V s F :=
  pair_mem_pairSep

/-- A stronger condition adds promises and meets every old promise on the new rows. -/
private theorem le_iff (hp : ZFSet.pair s F ∈ (poset ha).P)
    (hq : ZFSet.pair t G ∈ (poset ha).P) :
    (poset ha).Le (ZFSet.pair s F) (ZFSet.pair t G) ↔
      t ⊆ s ∧ G ⊆ F ∧ ∀ z ∈ s, z ∉ t → ∀ f ∈ G, Covers V z f := by
  obtain ⟨hs, hF, -⟩ := mem_poset.mp hp
  obtain ⟨ht, hG, -⟩ := mem_poset.mp hq
  refine ForcingPoset.restrictTo_le_iff.trans ?_
  rw [finitePromisePoset_le_iff]
  exact ⟨fun ⟨_, _, _, _, _, _, h⟩ ↦ h, fun h ↦ ⟨hp, hq, hs, hF, ht, hG, h⟩⟩

/-- If the family has size at most `ℵ₁`, so does the forcing. -/
private theorem poset_small (hi : HasInjectionIn V A (aleph1In V)) :
    HasInjectionIn V (poset ha).P (aleph1In V) := by
  let Q := finitePromisePoset stems_mem empty_mem_stems ha covers_definable
  exact hasInjectionIn_trans (poset ha).P_mem Q.P_mem aleph1In_mem
    (hasInjectionIn_of_subset (poset ha).P_mem pairSep_subset)
    (hasInjectionIn_finitePromisePoset aleph1In_mem isCardinalIn_aleph1In
      omega_subset_aleph1In stems_countable hi)

/-- At a new coordinate, use the finite image of the family of promises. -/
private theorem next_row (ha : A ∈ V) (hA : A ⊆ omegaFunsIn V)
    (hs : s ∈ stems V) (hF : F ∈ finSubsetsIn V A)
    (hsize : size F ≤ size (dom s)) (hn : n ∈ ZFSet.omega) :
    ∃ b ∈ finSubsetsIn V ZFSet.omega, HasInjectionIn V b (insert n n) ∧
      (n ∈ dom s → b = apply s n) ∧ (n ∉ dom s → ∀ f ∈ F, apply f n ∈ b) := by
  obtain ⟨hd, hf, hw⟩ := stem_spec hs
  by_cases h : n ∈ dom s
  · exact ⟨_, apply_mem_codomain hf h, hw n h, fun _ ↦ rfl, fun h' ↦ (h' h).elim⟩
  have hle := ((isOrdinal_omega.mem hn).notMem_iff_subset (isOrdinal_omega.mem hd)).mp h
  obtain ⟨b, hb, he⟩ := exists_mem_finSubsetsIn (M := V) omega_mem
    ((finite_of_mem_finSubsetsIn ha hF).image (apply · n)) (by
      rintro _ ⟨f, hfF, rfl⟩
      have hf := hA (subset_of_mem_finSubsetsIn ha hF hfF)
      exact apply_mem_codomain (mem_omegaFunsIn.mp hf).2 hn)
  refine ⟨b, hb, ?_, fun h' ↦ (h h').elim, fun _ f hfF ↦ (he _).mpr ⟨f, hfF, rfl⟩⟩
  have hb' : size b ≤ size F := by
    rw [size, show {k | k ∈ b} = _ from Set.ext he]
    exact Set.encard_image_le _ _
  exact (injection_into_nat_iff (mem_of_mem_finSubsetsIn omega_mem hb) (ZFSet.omega_succ hn)).mpr
    (hb'.trans (hsize.trans (size_mono (hle.trans fun _ h ↦ ZFSet.mem_insert_of_mem _ h))))

/-- Extend the stem through `n`, meeting `F` on new rows and making room for `G`. -/
private theorem extend_stem (ha : A ∈ V) (hA : A ⊆ omegaFunsIn V)
    (hs : s ∈ stems V) (hF : F ∈ finSubsetsIn V A) (hG : G ∈ finSubsetsIn V A)
    (hFG : F ⊆ G) (hsize : size F ≤ size (dom s)) (hn : n ∈ ZFSet.omega) :
    ∃ t, ZFSet.pair t G ∈ (poset ha).P ∧ n ∈ dom t ∧
      ∀ K ⊆ F, ZFSet.pair s K ∈ (poset ha).P →
        (poset ha).Le (ZFSet.pair t G) (ZFSet.pair s K) := by
  obtain ⟨hd, hf, -⟩ := stem_spec hs
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m, hm⟩ := mem_omega_iff.mp hd
  obtain ⟨k, hk⟩ := (finite_of_mem_finSubsetsIn ha hG).exists_encard_eq_coe
  let d := zfNat.{u} (max m (max (k + k) (i + 1)))
  have hdω : d ∈ ZFSet.omega := zfNat_mem_omega _
  have hsd : dom s ⊆ d := by rw [hm]; exact zfNat_subset_iff.mpr (le_max_left _ _)
  have hid : zfNat i ∈ d := zfNat_mem_iff.mpr
    (Nat.lt_of_succ_le ((le_max_right _ _).trans (le_max_right _ _)))
  have hsV := trans stems_mem hs
  have hFV := mem_of_mem_finSubsetsIn ha hF
  obtain ⟨t, -, ht, hr⟩ := exists_selector_of_definable (trans omega_mem hdω)
    (finSubsetsIn_mem (M := V) omega_mem)
    (P := fun j b ↦ HasInjectionIn V b (insert j j) ∧
      (j ∈ dom s → b = apply s j) ∧ (j ∉ dom s → ∀ f ∈ F, apply f j ∈ b))
    (by zfdef [definable_hasInjectionIn (V := V)])
    fun _ hj ↦ next_row ha hA hs hF hsize (isOrdinal_omega.isTransitive _ hdω hj)
  have htd := dom_eq_of_isFunc ht
  have hts : t ∈ stems V := ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨d, hdω, ht⟩,
    fun j hj ↦ (hr j (htd ▸ hj)).1⟩
  have hp : ZFSet.pair t G ∈ (poset ha).P := by
    refine mem_poset.mpr ⟨hts, hG, (fits_iff hts (mem_of_mem_finSubsetsIn ha hG)).mpr ?_⟩
    rw [htd, show size G = ↑k from hk, size_zfNat]
    exact_mod_cast (le_max_left (k + k) (i + 1)).trans (le_max_right m _)
  refine ⟨t, hp, htd.symm ▸ hid, fun K hK hq ↦
    (le_iff hp hq).mpr ⟨?_, hK.trans hFG, ?_⟩⟩
  · intro z hz
    obtain ⟨j, hj, b, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    rw [← apply_eq_of_mem (isFunction_of_isFunc hf) hz, ← (hr j (hsd hj)).2.1 hj]
    exact pair_apply_mem (isFunction_of_isFunc ht) (htd.symm ▸ hsd hj)
  · rintro z hz hzs f hfK j - b - rfl
    have hj := (ZFSet.pair_mem_prod.mp (ht.1 hz)).1
    have he := apply_eq_of_mem (isFunction_of_isFunc ht) hz
    rw [← he]
    refine (hr j hj).2.2 (fun h ↦ hzs ?_) f (hK hfK)
    rw [← he, (hr j hj).2.1 h]
    exact pair_apply_mem (isFunction_of_isFunc hf) h

/-- The two families of promises together have size at most the length of the common stem. -/
private theorem compatible (hA : A ⊆ omegaFunsIn V)
    (hp : ZFSet.pair s F ∈ (poset ha).P) (hq : ZFSet.pair s G ∈ (poset ha).P) :
    (poset ha).Compat (ZFSet.pair s F) (ZFSet.pair s G) := by
  obtain ⟨hs, hF, hb⟩ := mem_poset.mp hp
  obtain ⟨-, hG, hc⟩ := mem_poset.mp hq
  have hU := union_mem_finSubsetsIn ha hF hG
  have hsize : size (F ∪ G) ≤ size (dom s) := by
    have h : size (F ∪ G) ≤ size F + size G :=
      (Set.encard_le_encard fun _ hx ↦ ZFSet.mem_union.mp hx).trans
        (Set.encard_union_le {x | x ∈ F} {x | x ∈ G})
    refine h.trans ?_
    rcases le_total (size F) (size G) with h | h
    · exact (add_le_add h le_rfl).trans ((fits_iff hs (mem_of_mem_finSubsetsIn ha hG)).mp hc)
    · exact (add_le_add le_rfl h).trans ((fits_iff hs (mem_of_mem_finSubsetsIn ha hF)).mp hb)
  obtain ⟨t, hr, -, h⟩ := extend_stem ha hA hs hU hU subset_rfl hsize ZFSet.omega_zero
  exact ⟨_, hr, h F (fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)) hp,
    h G (fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)) hq⟩

/-- The map to stems is injective on each antichain. -/
private theorem poset_ccc (hA : A ⊆ omegaFunsIn V) : HasCCC V (poset ha) := by
  intro C hC hanti
  have hfin := finSubsetsIn_mem ha
  refine isCountableIn_of_hasInjectionIn hC stems_mem
    (hasInjectionIn_of_selector hC stems_mem
      (P := fun p s ↦ ∃ F ∈ finSubsetsIn V A, p = ZFSet.pair s F)
      (by zfdef) ?_ ?_) stems_countable
  · intro p hp
    obtain ⟨s, hs, F, hF, rfl, -⟩ := ZFSet.mem_pairSep.mp (hanti.1 hp)
    exact ⟨s, hs, F, hF, rfl⟩
  · rintro p hp q hq s - ⟨F, -, rfl⟩ ⟨G, -, rfl⟩
    exact by_contra fun hne ↦ hanti.2 _ hp _ hq hne (compatible hA (hanti.1 hp) (hanti.1 hq))

/-- Meet the dense sets asking for a long stem and a given finite set of promises. -/
private theorem exists_ma_filter (h : MartinAxiomAleph1In V) (ha : A ∈ V)
    (hA : A ⊆ omegaFunsIn V) (hi : HasInjectionIn V A (aleph1In V)) :
    ∃ H ∈ V, H ⊆ (poset ha).P ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, (poset ha).Le r p ∧ (poset ha).Le r q) ∧
      ∀ n ∈ ZFSet.omega, ∀ B ∈ finSubsetsIn V A,
        ∃ s F, ZFSet.pair s F ∈ H ∧ n ∈ dom s ∧ B ⊆ F := by
  have hf : HasFiltersFor V (poset ha) (aleph1In V) :=
    h _ (poset_ccc hA) (poset_small hi)
  have h1 := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hS := stems_mem (V := V)
  have hfin := finSubsetsIn_mem ha
  have hI := hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In omega_subset_aleph1In
    hω hfin (hasInjectionIn_of_subset hω omega_subset_aleph1In)
    (hasInjectionIn_finSubsetsIn ha h1 isCardinalIn_aleph1In omega_subset_aleph1In hi)
  obtain ⟨H, hH, hHP, -, -, hd, hm⟩ := hf.exists_filter h1 (prod_mem hω hfin) hI
    (R := fun i p ↦ ∃ n ∈ ZFSet.omega, ∃ B ∈ finSubsetsIn V A,
      ∃ s ∈ stems V, ∃ F ∈ finSubsetsIn V A, i = ZFSet.pair n B ∧ p = ZFSet.pair s F ∧
        n ∈ dom s ∧ B ⊆ F) (by zfdef) fun i hi p hp ↦ by
      obtain ⟨n, hn, B, hB, rfl⟩ := ZFSet.mem_prod.mp hi
      obtain ⟨s, hs, F, hF, rfl, hb⟩ := ZFSet.mem_pairSep.mp hp
      have hsize := (fits_iff hs (mem_of_mem_finSubsetsIn ha hF)).mp hb
      have hu := union_mem_finSubsetsIn ha hF hB
      obtain ⟨t, ht, hnt, hle⟩ := extend_stem ha hA hs hF hu
        (fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)) (le_self_add.trans hsize) hn
      exact ⟨_, hle F subset_rfl hp, n, hn, B, hB, t, (mem_poset.mp ht).1, _, hu,
        rfl, rfl, hnt, fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩
  refine ⟨H, hH, hHP, hd, fun n hn B hB ↦ ?_⟩
  obtain ⟨p, hp, j, -, C, -, s, -, F, -, he, rfl, hjs, hCF⟩ :=
    hm _ (ZFSet.pair_mem_prod.mpr ⟨hn, hB⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨s, F, hp, hjs, hCF⟩

/-- Martin's axiom at `ℵ₁` gives a slalom of width at most `n + 1` eventually
capturing each member of a family of at most `ℵ₁` functions in the model. -/
public theorem localizes_of_MA (h : MartinAxiomAleph1In V) {A : ZFSet.{u}} (ha : A ∈ V)
    (hs : A ⊆ omegaFunsIn V) (hi : HasInjectionIn V A (aleph1In V)) :
    ∃ T ∈ V, LocalizesIn V A T := by
  obtain ⟨H, hH, hHP, hd, hm⟩ := exists_ma_filter h ha hs hi
  have hS := stems_mem (V := V)
  have hfin := finSubsetsIn_mem ha
  have together {s F t G : ZFSet.{u}} (hp : ZFSet.pair s F ∈ H) (hq : ZFSet.pair t G ∈ H) :
      ∃ u K, ZFSet.pair u K ∈ H ∧ s ⊆ u ∧ t ⊆ u ∧
        ∀ z ∈ u, z ∉ s → ∀ f ∈ F, Covers V z f := by
    obtain ⟨r, hr, hrp, hrq⟩ := hd _ hp _ hq
    obtain ⟨u, -, K, -, rfl, -⟩ := ZFSet.mem_pairSep.mp (hHP hr)
    obtain ⟨hsu, -, hcov⟩ := (le_iff (hHP hr) (hHP hp)).mp hrp
    exact ⟨u, K, hr, hsu, ((le_iff (hHP hr) (hHP hq)).mp hrq).1, hcov⟩
  let T := ZFSet.pairSep (fun n k ↦ ∃ s ∈ stems V, ∃ F ∈ finSubsetsIn V A,
    ZFSet.pair s F ∈ H ∧ n ∈ dom s ∧ k ∈ apply s n) ZFSet.omega ZFSet.omega
  have hT : T ∈ V := pairSep_mem (by zfdef) omega_mem omega_mem
  have through (n) (hn : n ∈ ZFSet.omega) : ∃ s F, ZFSet.pair s F ∈ H ∧ n ∈ dom s := by
    obtain ⟨s, F, hp, hns, -⟩ := hm n hn _ (empty_mem_finSubsetsIn ha)
    exact ⟨s, F, hp, hns⟩
  refine ⟨T, hT, pairSep_subset, fun n hn ↦ ?_, fun f hf ↦ ?_⟩
  · -- Directedness makes the row independent of the chosen condition.
    obtain ⟨s, F, hp, hns⟩ := through n hn
    obtain ⟨hs, hF, -⟩ := mem_poset.mp (hHP hp)
    obtain ⟨-, hsf, hw⟩ := stem_spec hs
    obtain ⟨hb, hsub, -⟩ := (mem_finSubsetsIn omega_mem).mp (apply_mem_codomain hsf hns)
    refine ⟨_, hb, hsub, hw n hns, fun k hk ↦ ⟨?_, fun h ↦
      pair_mem_pairSep.mpr ⟨hn, hk, s, hs, F, hF, hp, hns, h⟩⟩⟩
    intro hnk
    obtain ⟨-, -, t, ht, G, -, hq, hnt, hkt⟩ := pair_mem_pairSep.mp hnk
    obtain ⟨u, K, hr, hsu, htu, -⟩ := together hp hq
    have huf := (stem_spec (mem_poset.mp (hHP hr)).1).2.1
    have he := (isFunction_of_isFunc huf).2 n _ _
      (hsu (pair_apply_mem (isFunction_of_isFunc hsf) hns))
      (htu (pair_apply_mem (isFunction_of_isFunc (stem_spec ht).2.1) hnt))
    exact he.symm ▸ hkt
  · -- After the promise is made, every later row contains the required value.
    obtain ⟨s, F, hp, -, hF⟩ := hm _ ZFSet.omega_zero _ (singleton_mem_finSubsetsIn ha hf)
    refine ⟨dom s, (stem_spec (mem_poset.mp (hHP hp)).1).1, fun n hn hsn ↦ ?_⟩
    obtain ⟨t, G, hq, hnt⟩ := through n hn
    obtain ⟨u, K, hr, -, htu, hcov⟩ := together hp hq
    obtain ⟨hu, hK, -⟩ := mem_poset.mp (hHP hr)
    have hun := finSeqs_subset_dom_of_subset htu hnt
    have huf := (stem_spec hu).2.1
    have hnew : ZFSet.pair n (apply u n) ∉ s :=
      fun h ↦ ZFSet.mem_irrefl n (hsn (mem_dom.mpr ⟨_, h⟩))
    have hk := hcov _ (pair_apply_mem (isFunction_of_isFunc huf) hun) hnew f
      (hF (ZFSet.mem_singleton.mpr rfl)) n hn _ (apply_mem_codomain huf hun) rfl
    exact pair_mem_pairSep.mpr ⟨hn, apply_mem_codomain (mem_omegaFunsIn.mp (hs hf)).2 hn,
      u, hu, K, hK, hr, hun, hk⟩

end TopologyByExample.Forcing.OldReals
