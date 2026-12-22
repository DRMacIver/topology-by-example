/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import TopologyByExample.Cardinals.Operators

/-!
# Core parameterized families of infinite Hausdorff spaces and their cardinal profiles

This module establishes exact Classic Six cardinal-function profiles `(c, d, w, L, χ, |X|)` for
the foundational parameterized families of infinite Hausdorff spaces, along with the general
combinatorial theorems that power them:

* **Hausdorff–Fichtenholz–Kantorovich independent families** (`independentPair`) of cardinality
  `2 ^ #α` on an infinite set of size `#α`, with every finite Boolean combination infinite.
* **Hewitt–Marczewski–Pondiczery theorem** (`density_cantorCube_le`): for any infinite cardinals
  `λ` and `κ ≤ 2 ^ λ`, `d({0, 1} ^ κ) ≤ λ`.
* **Marczewski's theorem** (`cellularity_cantorCube`): every Cantor cube `{0, 1} ^ κ` satisfies
  the countable chain condition (`c({0, 1} ^ κ) = ℵ₀`), proved via the finite `Δ`-system lemma.
* **Core parameterized families** (all `Infinite` and `T2Space`):
  1. `DiscreteCard κ`: `(κ, κ, κ, κ, ℵ₀, κ)` for any infinite `κ`.
  2. `FortCard κ` (one-point compactification of discrete `κ`): `(κ, κ, κ, ℵ₀, κ, κ)`.
  3. `CantorCube κ` (`{0, 1} ^ κ`): `c = ℵ₀, L = ℵ₀, w = χ = κ, |X| = 2 ^ κ`, plus HMP for `d`.
  4. `SigmaZero κ` (finite-support subspace of `{0, 1} ^ κ`): `(ℵ₀, κ, κ, ℵ₀, κ, κ)` for every
     infinite `κ` in ZFC.
  5. `SubspaceCantor κ` (subspace of `{0, 1} ^ ω` of size `κ`, `ℵ₀ ≤ κ ≤ 𝔠`):
     `(ℵ₀, ℵ₀, ℵ₀, ℵ₀, ℵ₀, κ)`.
  6. `CountableDenseCube κ` (countable dense subspace of `{0, 1} ^ κ`, `ℵ₀ ≤ κ ≤ 𝔠`):
     `(ℵ₀, ℵ₀, κ, ℵ₀, κ, ℵ₀)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology Cardinal Filter Function

namespace TopologyByExample.Cardinals

universe u

/-! ### Independent families (Hausdorff–Fichtenholz–Kantorovich) -/

/-- The index type for an independent family on `α`, having the same cardinality as `α` whenever
`α` is infinite. -/
abbrev IndepCarrier (α : Type u) := (Finset α × Finset (Finset α)) × ULift.{u} ℕ

/-- The `s`-th member of the Hausdorff–Fichtenholz–Kantorovich independent family on
`IndepCarrier α`. -/
def indepSet {α : Type u} (s : Set α) : Set (IndepCarrier α) :=
  open scoped Classical in {p | p.1.1.filter (· ∈ s) ∈ p.1.2}

/-- Every finite Boolean combination of `{indepSet s | s : Set α}` is infinite. -/
theorem indepSet_bool_comb_infinite {α : Type u} (P N : Finset (Set α)) (hdisj : Disjoint P N) :
    ((⋂ s ∈ P, indepSet s) ∩ (⋂ t ∈ N, (indepSet t)ᶜ)).Infinite := by
  classical
  have hdiff : ∀ s : P, ∀ t : N, ∃ c : α, (c ∈ s.val ∧ c ∉ t.val) ∨ (c ∈ t.val ∧ c ∉ s.val) := by
    intro s t
    have hne : s.val ≠ t.val := fun h ↦
      Finset.disjoint_left.mp hdisj s.property (h ▸ t.property)
    by_contra hall
    push Not at hall
    apply hne
    ext c
    have hc := hall c
    tauto
  choose c hc using hdiff
  let F : Finset α :=
    (P.attach.biUnion fun s ↦ N.attach.image fun t ↦ c s t)
  let p0 : Finset α × Finset (Finset α) := (F, P.image fun s ↦ F.filter (· ∈ s))
  have hp0 : ∀ n : ℕ, (p0, ULift.up n) ∈ (⋂ s ∈ P, indepSet s) ∩ (⋂ t ∈ N, (indepSet t)ᶜ) := by
    intro n
    refine ⟨?_, ?_⟩
    · simp only [mem_iInter, indepSet, mem_ofPred_eq, p0]
      intro s hsP
      exact Finset.mem_image_of_mem _ hsP
    · simp only [mem_iInter, mem_compl_iff, indepSet, mem_ofPred_eq, p0, Finset.mem_image,
        not_exists, not_and]
      intro t htN s hsP heq
      have hmem : c ⟨s, hsP⟩ ⟨t, htN⟩ ∈ F := by
        refine Finset.mem_biUnion.mpr ⟨⟨s, hsP⟩, Finset.mem_attach _ _, ?_⟩
        exact Finset.mem_image.mpr ⟨⟨t, htN⟩, Finset.mem_attach _ _, rfl⟩
      have hiff : c ⟨s, hsP⟩ ⟨t, htN⟩ ∈ F.filter (· ∈ s) ↔
          c ⟨s, hsP⟩ ⟨t, htN⟩ ∈ F.filter (· ∈ t) := by rw [heq]
      simp only [Finset.mem_filter, hmem, true_and] at hiff
      rcases hc ⟨s, hsP⟩ ⟨t, htN⟩ with ⟨hs, ht⟩ | ⟨ht, hs⟩
      · exact ht (hiff.mp hs)
      · exact hs (hiff.mpr ht)
  exact Set.infinite_of_injective_forall_mem
    (f := fun n : ℕ ↦ (p0, ULift.up n))
    (fun _ _ h ↦ by simpa using congrArg (fun x ↦ x.2.down) h) hp0

/-- Cardinality of `IndepCarrier α` equals `#α` for any infinite `α`. -/
theorem mk_indepCarrier {α : Type u} [Infinite α] : #(IndepCarrier α) = #α := by
  have hfin : #(Finset α) = #α := Cardinal.mk_finset_of_infinite α
  have hfin2 : #(Finset (Finset α)) = #α := by
    have : Infinite (Finset α) := by
      rw [← Cardinal.aleph0_le_mk_iff, hfin]; exact Cardinal.aleph0_le_mk α
    rw [Cardinal.mk_finset_of_infinite, hfin]
  have hnat : #(ULift.{u} ℕ) = (ℵ₀ : Cardinal.{u}) := by
    rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
  rw [IndepCarrier, Cardinal.mk_prod, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
    Cardinal.lift_id, Cardinal.lift_id, hfin, hfin2, hnat,
    Cardinal.mul_eq_self (Cardinal.aleph0_le_mk α),
    Cardinal.mul_eq_max (Cardinal.aleph0_le_mk α) le_rfl,
    max_eq_left (Cardinal.aleph0_le_mk α)]

/-! ### Finite Δ-system lemma (for Marczewski's ccc theorem on Cantor cubes) -/

/-- Every uncountable family of finite subsets of `α` of fixed size `n` contains an uncountable
`Δ`-system (proved by induction on `n`). -/
private theorem exists_delta_system_of_size {α : Type u} [DecidableEq α] :
    ∀ (n : ℕ) (S : Set (Finset α)), ¬ S.Countable → (∀ F ∈ S, F.card = n) →
      ∃ (R : Finset α) (T : Set (Finset α)), T ⊆ S ∧ ¬ T.Countable ∧
        ∀ F ∈ T, ∀ G ∈ T, F ≠ G → F ∩ G = R := by
  intro n
  induction n with
  | zero =>
    intro S hS hcard
    have hsub : S ⊆ {∅} := fun F hF ↦ Finset.card_eq_zero.mp (hcard F hF)
    exact absurd ((Set.countable_singleton ∅).mono hsub) hS
  | succ n ih =>
    intro S hS hcard
    by_cases hpoint : ∃ x : α, ¬ {F ∈ S | x ∈ F}.Countable
    · obtain ⟨x, hx⟩ := hpoint
      let S' : Set (Finset α) := (fun F : Finset α ↦ F.erase x) '' {F ∈ S | x ∈ F}
      have hinj : Set.InjOn (fun F : Finset α ↦ F.erase x) {F ∈ S | x ∈ F} := by
        intro F hF G hG heq
        have h1 : insert x (F.erase x) = F := Finset.insert_erase hF.2
        have h2 : insert x (G.erase x) = G := Finset.insert_erase hG.2
        have heq' : F.erase x = G.erase x := heq
        rw [← h1, ← h2, heq']
      have hS'unc : ¬ S'.Countable := fun hcnt ↦ by
        have hmk : #({F ∈ S | x ∈ F}) = #S' := (Cardinal.mk_image_eq_of_injOn _ _ hinj).symm
        exact hx (Cardinal.le_aleph0_iff_set_countable.mp
          (hmk.le.trans (Cardinal.le_aleph0_iff_set_countable.mpr hcnt)))
      have hS'card : ∀ F' ∈ S', F'.card = n := by
        rintro _ ⟨F, ⟨hFS, hxF⟩, rfl⟩
        rw [Finset.card_erase_of_mem hxF, hcard F hFS]
        simp only [add_tsub_cancel_right]
      obtain ⟨R, T', hT'sub, hT'unc, hT'delta⟩ := ih S' hS'unc hS'card
      let T : Set (Finset α) := {F ∈ S | x ∈ F ∧ F.erase x ∈ T'}
      have hTsub : T ⊆ S := fun _ h ↦ h.1
      have hTimg : (fun F : Finset α ↦ F.erase x) '' T = T' := by
        ext F'
        constructor
        · rintro ⟨F, ⟨_, _, hFT'⟩, rfl⟩; exact hFT'
        · intro hFT'
          rcases hT'sub hFT' with ⟨F, ⟨hFS, hxF⟩, rfl⟩
          exact ⟨F, ⟨hFS, hxF, hFT'⟩, rfl⟩
      have hTunc : ¬ T.Countable := fun hcnt ↦ hT'unc (hTimg ▸ hcnt.image _)
      refine ⟨insert x R, T, hTsub, hTunc, fun F hF G hG hne ↦ ?_⟩
      have hne' : F.erase x ≠ G.erase x := fun h ↦ hne (hinj ⟨hF.1, hF.2.1⟩ ⟨hG.1, hG.2.1⟩ h)
      have hdelta := hT'delta (F.erase x) hF.2.2 (G.erase x) hG.2.2 hne'
      ext y
      simp only [Finset.mem_inter, Finset.mem_insert]
      by_cases hyx : y = x
      · subst hyx; simp only [hF.2.1, hG.2.1, and_self, true_or]
      · have hy' : y ∈ F.erase x ∩ G.erase x ↔ y ∈ R := by rw [hdelta]
        simp only [Finset.mem_inter, Finset.mem_erase, hyx, ne_eq, not_false_eq_true,
          true_and] at hy'
        simp only [hy', hyx, false_or]
    · push Not at hpoint
      let P : Set (Set (Finset α)) := {M | M ⊆ S ∧ M.Pairwise fun F G ↦ Disjoint F G}
      have hzorn : ∃ m, Maximal (· ∈ P) m := by
        refine zorn_subset P fun c hcP hchain ↦ ?_
        refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
        · rintro F ⟨m, hmc, hFm⟩; exact (hcP hmc).1 hFm
        · rintro F ⟨m₁, hm₁, hF⟩ G ⟨m₂, hm₂, hG⟩ hne
          rcases hchain.total hm₁ hm₂ with hle | hle
          · exact (hcP hm₂).2 (hle hF) hG hne
          · exact (hcP hm₁).2 hF (hle hG) hne
      obtain ⟨M, hMmax⟩ := hzorn
      obtain ⟨hMsub, hMdisj⟩ := hMmax.prop
      have hMunc : ¬ M.Countable := by
        intro hMcnt
        let U : Set α := ⋃ F ∈ M, (F : Set α)
        have hUcnt : U.Countable := hMcnt.biUnion fun F _ ↦ F.countable_toSet
        have hScov : S ⊆ ⋃ x ∈ U, {F ∈ S | x ∈ F} := by
          intro F hFS
          by_contra hnone
          simp only [mem_iUnion, mem_ofPred_eq, not_exists, not_and] at hnone
          have hdisjF : ∀ G ∈ M, Disjoint F G := by
            intro G hGM
            rw [Finset.disjoint_left]
            intro x hxF hxG
            exact hnone x (mem_biUnion hGM hxG) hFS hxF
          have hFnotM : F ∉ M := by
            intro hFM
            have hd := hdisjF F hFM
            have hneF : F.Nonempty := Finset.card_pos.mp (by rw [hcard F hFS]; omega)
            rcases hneF with ⟨x, hxF⟩
            exact Finset.disjoint_left.mp hd hxF hxF
          have hins : insert F M ∈ P := by
            refine ⟨insert_subset hFS hMsub, ?_⟩
            rintro A (rfl | hA) B (rfl | hB) hne
            · exact absurd rfl hne
            · exact hdisjF B hB
            · exact (hdisjF A hA).symm
            · exact hMdisj hA hB hne
          exact hFnotM (hMmax.eq_of_le hins (subset_insert F M) ▸ mem_insert F M)
        have hUunion : (⋃ x ∈ U, {F ∈ S | x ∈ F}).Countable :=
          hUcnt.biUnion fun x _ ↦ hpoint x
        exact hS (hUunion.mono hScov)
      refine ⟨∅, M, hMsub, hMunc, fun F hF G hG hne ↦ ?_⟩
      exact Finset.disjoint_iff_inter_eq_empty.mp (hMdisj hF hG hne)

/-- Any uncountable family of finite subsets of `α` contains an uncountable `Δ`-system. -/
theorem exists_uncountable_delta_system {α : Type u} [DecidableEq α] {S : Set (Finset α)}
    (hS : ¬ S.Countable) :
    ∃ (R : Finset α) (T : Set (Finset α)), T ⊆ S ∧ ¬ T.Countable ∧
      ∀ F ∈ T, ∀ G ∈ T, F ≠ G → F ∩ G = R := by
  have hcov : S ⊆ ⋃ n : ℕ, {F ∈ S | F.card = n} := fun F hF ↦ mem_iUnion.mpr ⟨F.card, hF, rfl⟩
  have hex : ∃ n : ℕ, ¬ {F ∈ S | F.card = n}.Countable := by
    by_contra hall
    push Not at hall
    exact hS ((Set.countable_iUnion hall).mono hcov)
  obtain ⟨n, hn⟩ := hex
  obtain ⟨R, T, hTsub, hTunc, hTdelta⟩ :=
    exists_delta_system_of_size n {F ∈ S | F.card = n} hn (fun _ h ↦ h.2)
  exact ⟨R, T, hTsub.trans (fun _ h ↦ h.1), hTunc, hTdelta⟩

/-! ### Classic Six profile vector -/

/-- The Classic Six cardinal-function vector `(c, d, w, L, χ, |X|)` of a topological space `X`. -/
noncomputable def classicSixVec (X : Type u) [TopologicalSpace X] : Fin 6 → Cardinal.{u}
  | 0 => cellularity X
  | 1 => density X
  | 2 => weight X
  | 3 => lindelofDegree X
  | 4 => character X
  | 5 => card X

/-- Tropical (max-additive) law for the Classic Six vector under disjoint sum. -/
theorem classicSixVec_sum (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (i : Fin 6) :
    classicSixVec (X ⊕ Y) i = max (classicSixVec X i) (classicSixVec Y i) := by
  fin_cases i
  · exact cellularity_sum X Y
  · exact density_sum X Y
  · exact weight_sum X Y
  · exact lindelofDegree_sum X Y
  · exact character_sum X Y
  · exact card_sum X Y

/-! ### Family 1: Discrete space `DiscreteCard κ` -/

/-- The discrete space of cardinality `κ` (for `ℵ₀ ≤ κ`). -/
def DiscreteCard (κ : Cardinal.{u}) : Type u := κ.out

namespace DiscreteCard

instance (κ : Cardinal.{u}) : TopologicalSpace (DiscreteCard κ) := ⊥

instance (κ : Cardinal.{u}) : DiscreteTopology (DiscreteCard κ) := ⟨rfl⟩

instance (κ : Cardinal.{u}) : T2Space (DiscreteCard κ) := inferInstance

theorem infinite {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) : Infinite (DiscreteCard κ) := by
  rw [← Cardinal.aleph0_le_mk_iff]
  change ℵ₀ ≤ #κ.out
  rwa [Cardinal.mk_out]

theorem card_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    card (DiscreteCard κ) = κ := by
  have : Infinite (DiscreteCard κ) := infinite hκ
  rw [card_eq_mk]; exact Cardinal.mk_out κ

theorem cellularity_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    cellularity (DiscreteCard κ) = κ := by
  refine le_antisymm ((cellularity_le_card _).trans (card_eq hκ).le) ?_
  let φ : DiscreteCard κ → Set (DiscreteCard κ) := fun x ↦ {x}
  have hopen : ∀ u ∈ range φ, IsOpen u ∧ u.Nonempty := by
    rintro _ ⟨x, rfl⟩; exact ⟨isOpen_discrete {x}, ⟨x, rfl⟩⟩
  have hdisj : (range φ).PairwiseDisjoint id := by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
    exact Set.disjoint_singleton.mpr (fun h ↦ hne (congrArg φ h))
  calc
    κ = #(DiscreteCard κ) := (Cardinal.mk_out κ).symm
    _ = #(range φ) := (Cardinal.mk_range_eq φ singleton_injective).symm
    _ ≤ cellularity (DiscreteCard κ) := mk_le_cellularity hopen hdisj

theorem density_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    density (DiscreteCard κ) = κ :=
  le_antisymm ((density_le_card _).trans (card_eq hκ).le)
    ((cellularity_eq hκ).ge.trans (cellularity_le_density _))

theorem weight_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    weight (DiscreteCard κ) = κ := by
  refine le_antisymm ?_ ((density_eq hκ).ge.trans (density_le_weight _))
  rw [weight_le_iff hκ]
  refine ⟨range (fun x : DiscreteCard κ ↦ ({x} : Set (DiscreteCard κ))), ?_,
    Cardinal.mk_range_le.trans (Cardinal.mk_out κ).le⟩
  refine isTopologicalBasis_of_isOpen_of_nhds (by rintro _ ⟨x, rfl⟩; exact isOpen_discrete _) ?_
  intro x U hxU _
  exact ⟨{x}, ⟨x, rfl⟩, rfl, singleton_subset_iff.mpr hxU⟩

theorem lindelofDegree_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    lindelofDegree (DiscreteCard κ) = κ := by
  refine le_antisymm ((lindelofDegree_le_card _).trans (card_eq hκ).le) ?_
  have hcov : ⋃₀ (range (fun x : DiscreteCard κ ↦ ({x} : Set (DiscreteCard κ)))) = Set.univ := by
    ext x; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨{x}, ⟨x, rfl⟩, rfl⟩⟩
  obtain ⟨V, hVsub, hVcard, hVcov⟩ :=
    exists_subcover_mk_le_lindelofDegree (by rintro _ ⟨x, rfl⟩; exact isOpen_discrete _) hcov
  have hmem : ∀ x : DiscreteCard κ, ({x} : Set (DiscreteCard κ)) ∈ V := by
    intro x
    rcases mem_sUnion.mp (hVcov.symm ▸ mem_univ x) with ⟨v, hvV, hxv⟩
    rcases hVsub hvV with ⟨y, rfl⟩
    rwa [mem_singleton_iff.mp hxv]
  have hinj : Injective (fun x : DiscreteCard κ ↦ (⟨{x}, hmem x⟩ : V)) :=
    fun _ _ h ↦ singleton_injective (congrArg Subtype.val h)
  exact (Cardinal.mk_out κ).symm.trans_le ((Cardinal.mk_le_of_injective hinj).trans hVcard)

theorem character_eq (κ : Cardinal.{u}) : character (DiscreteCard κ) = (ℵ₀ : Cardinal.{u}) :=
  character_eq_aleph0_iff.mpr inferInstance

end DiscreteCard

/-! ### Family 2: Fort space `FortCard κ` (one-point compactification of discrete `κ`) -/

/-- The Fort space on `κ`: `Option κ.out` with `some x` isolated and neighborhoods of `none`
cofinite. It is compact Hausdorff of cardinality `κ`. -/
def FortCard (κ : Cardinal.{u}) : Type u := Option κ.out

namespace FortCard

instance (κ : Cardinal.{u}) : TopologicalSpace (FortCard κ) where
  IsOpen s := (none : FortCard κ) ∈ s → sᶜ.Finite
  isOpen_univ := fun _ ↦ by simp only [compl_univ, finite_empty]
  isOpen_inter s t hs ht hmem := by
    rw [compl_inter]
    exact (hs hmem.1).union (ht hmem.2)
  isOpen_sUnion S hS hmem := by
    rcases mem_sUnion.mp hmem with ⟨s, hsS, hns⟩
    exact (hS s hsS hns).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hsS))

theorem isOpen_iff {κ : Cardinal.{u}} {s : Set (FortCard κ)} :
    IsOpen s ↔ (none : FortCard κ) ∈ s → sᶜ.Finite := Iff.rfl

instance (κ : Cardinal.{u}) : T2Space (FortCard κ) where
  t2 := by
    rintro (a | a) (b | b) hne
    · exact absurd rfl hne
    · refine ⟨({some b} : Set (FortCard κ))ᶜ, {some b}, ?_, ?_,
        (fun h ↦ by cases mem_singleton_iff.mp h), rfl, disjoint_compl_left⟩
      · rw [isOpen_iff]; intro _; rw [compl_compl]; exact finite_singleton _
      · rw [isOpen_iff]; intro h; cases mem_singleton_iff.mp h
    · refine ⟨{some a}, ({some a} : Set (FortCard κ))ᶜ, ?_, ?_,
        rfl, (fun h ↦ by cases mem_singleton_iff.mp h), disjoint_compl_right⟩
      · rw [isOpen_iff]; intro h; cases mem_singleton_iff.mp h
      · rw [isOpen_iff]; intro _; rw [compl_compl]; exact finite_singleton _
    · refine ⟨{some a}, {some b}, ?_, ?_, rfl, rfl, Set.disjoint_singleton.mpr hne⟩
      · rw [isOpen_iff]; intro h; cases mem_singleton_iff.mp h
      · rw [isOpen_iff]; intro h; cases mem_singleton_iff.mp h

instance (κ : Cardinal.{u}) : CompactSpace (FortCard κ) where
  isCompact_univ := by
    rw [isCompact_iff_finite_subcover]
    intro ι U hUopen hcov
    have hnone : (none : FortCard κ) ∈ ⋃ i, U i := hcov (mem_univ none)
    rcases mem_iUnion.mp hnone with ⟨i₀, hi₀⟩
    have hfin : (U i₀)ᶜ.Finite := (isOpen_iff.mp (hUopen i₀)) hi₀
    have hpick : ∀ x : ((U i₀)ᶜ : Set (FortCard κ)), ∃ i : ι, x.val ∈ U i := fun x ↦
      mem_iUnion.mp (hcov (mem_univ x.val))
    choose f hf using hpick
    classical
    let s : Finset ι := insert i₀ (hfin.toFinset.attach.image fun x ↦
      f ⟨x.val, hfin.mem_toFinset.mp x.property⟩)
    refine ⟨s, fun x _ ↦ ?_⟩
    by_cases hx : x ∈ U i₀
    · exact mem_biUnion (Finset.mem_insert_self i₀ _) hx
    · have hx' : x ∈ hfin.toFinset := hfin.mem_toFinset.mpr hx
      refine mem_biUnion (Finset.mem_insert_of_mem (Finset.mem_image.mpr
        ⟨⟨x, hx'⟩, Finset.mem_attach _ _, rfl⟩)) (hf ⟨x, hx⟩)

theorem infinite {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) : Infinite (FortCard κ) := by
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  exact Infinite.of_injective (Option.some : κ.out → FortCard κ) (Option.some_injective _)

theorem card_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    card (FortCard κ) = κ := by
  have : Infinite (FortCard κ) := infinite hκ
  rw [card_eq_mk]
  change #(Option κ.out) = κ
  rw [Cardinal.mk_option, Cardinal.mk_out]
  exact (Cardinal.add_eq_max hκ).trans (max_eq_left (Cardinal.one_le_aleph0.trans hκ))

theorem cellularity_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    cellularity (FortCard κ) = κ := by
  refine le_antisymm ((cellularity_le_card _).trans (card_eq hκ).le) ?_
  let φ : κ.out → Set (FortCard κ) := fun x ↦ {some x}
  have hopen : ∀ u ∈ range φ, IsOpen u ∧ u.Nonempty := by
    rintro _ ⟨x, rfl⟩
    exact ⟨isOpen_iff.mpr (fun h ↦ by cases mem_singleton_iff.mp h), ⟨some x, rfl⟩⟩
  have hdisj : (range φ).PairwiseDisjoint id := by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
    exact Set.disjoint_singleton.mpr (fun h ↦ hne (congrArg φ (Option.some_injective _ h)))
  have hinj : Injective φ := fun _ _ h ↦ Option.some_injective _ (singleton_injective h)
  calc
    κ = #κ.out := (Cardinal.mk_out κ).symm
    _ = #(range φ) := (Cardinal.mk_range_eq φ hinj).symm
    _ ≤ cellularity (FortCard κ) := mk_le_cellularity hopen hdisj

theorem density_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    density (FortCard κ) = κ :=
  le_antisymm ((density_le_card _).trans (card_eq hκ).le)
    ((cellularity_eq hκ).ge.trans (cellularity_le_density _))

theorem lindelofDegree_eq (κ : Cardinal.{u}) :
    lindelofDegree (FortCard κ) = (ℵ₀ : Cardinal.{u}) :=
  lindelofDegree_compact (FortCard κ)

theorem character_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    character (FortCard κ) = κ := by
  refine le_antisymm ?_ ?_
  · rw [character_le_iff hκ]
    rintro (x | x)
    · let B : Set (Set (FortCard κ)) :=
        range fun F : Finset κ.out ↦ ((Option.some : κ.out → FortCard κ) '' (F : Set κ.out))ᶜ
      have hfin : #(Finset κ.out) = κ := by
        have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
        rw [Cardinal.mk_finset_of_infinite, Cardinal.mk_out]
      refine ⟨B, ?_, ?_, Cardinal.mk_range_le.trans hfin.le⟩
      · rintro _ ⟨F, rfl⟩
        refine ⟨isOpen_iff.mpr (fun _ ↦ by
          rw [compl_compl]; exact F.finite_toSet.image (Option.some : κ.out → FortCard κ)), ?_⟩
        rintro ⟨a, _, ha⟩
        cases ha
      · intro U hU hnone
        have hUfin : Uᶜ.Finite := (isOpen_iff.mp hU) hnone
        have hpre : ((Option.some : κ.out → FortCard κ) ⁻¹' Uᶜ).Finite :=
          hUfin.preimage (Option.some_injective _).injOn
        let F : Finset κ.out := hpre.toFinset
        refine ⟨((Option.some : κ.out → FortCard κ) '' (F : Set κ.out))ᶜ, ⟨F, rfl⟩, fun p hp ↦ ?_⟩
        by_contra hpU
        rcases p with _ | a
        · exact hpU hnone
        · apply hp
          exact ⟨a, hpre.mem_toFinset.mpr hpU, rfl⟩
    · refine ⟨{ {some x} }, ?_, ?_, by
        simp only [mk_fintype, Fintype.card_unique, Nat.cast_one]
        exact Cardinal.one_le_aleph0.trans hκ⟩
      · rintro _ rfl; exact ⟨isOpen_iff.mpr (fun h ↦ by cases mem_singleton_iff.mp h), rfl⟩
      · intro U _ hxU; exact ⟨{some x}, rfl, singleton_subset_iff.mpr hxU⟩
  · -- Lower bound: `localCharacter (FortCard κ) none ≥ κ`.
    obtain ⟨B, hopen, hbase, hcard⟩ :=
      exists_nhds_basis_mk_eq_localCharacter (X := FortCard κ) (none : FortCard κ)
    have hcov : (Set.univ : Set κ.out) ⊆
        ⋃ b : B, (Option.some : κ.out → FortCard κ) ⁻¹' b.valᶜ := by
      intro x _
      have hUopen : IsOpen (({some x} : Set (FortCard κ))ᶜ) :=
        isOpen_iff.mpr (fun _ ↦ by rw [compl_compl]; exact finite_singleton _)
      obtain ⟨b, hbB, hbsub⟩ := hbase ({some x} : Set (FortCard κ))ᶜ hUopen
        (fun h ↦ by cases mem_singleton_iff.mp h)
      refine mem_iUnion.mpr ⟨⟨b, hbB⟩, ?_⟩
      intro hmem
      exact hbsub hmem rfl
    have hfinB : ∀ b : B, #((Option.some : κ.out → FortCard κ) ⁻¹' b.valᶜ : Set κ.out) ≤
        (ℵ₀ : Cardinal.{u}) := by
      intro b
      have hb : (b.valᶜ).Finite :=
        (isOpen_iff.mp (hopen b.val b.property).1) (hopen b.val b.property).2
      have hpre : ((Option.some : κ.out → FortCard κ) ⁻¹' b.valᶜ).Finite :=
        hb.preimage (Option.some_injective _).injOn
      have : Finite ((Option.some : κ.out → FortCard κ) ⁻¹' b.valᶜ : Set κ.out) := hpre.to_subtype
      exact (Cardinal.lt_aleph0_of_finite _).le
    have hle : κ ≤ #B * (ℵ₀ : Cardinal.{u}) := by
      calc
        κ = #(Set.univ : Set κ.out) := by rw [Cardinal.mk_univ, Cardinal.mk_out]
        _ ≤ #(⋃ b : B, ((Option.some : κ.out → FortCard κ) ⁻¹' b.valᶜ : Set κ.out)) :=
          Cardinal.mk_le_mk_of_subset hcov
        _ ≤ #B * (ℵ₀ : Cardinal.{u}) := by
          let g : (Σ b : B, ((Option.some : κ.out → FortCard κ) ⁻¹' b.valᶜ : Set κ.out)) →
              (⋃ b : B, ((Option.some : κ.out → FortCard κ) ⁻¹' b.valᶜ : Set κ.out)) :=
            fun p ↦ ⟨p.2.val, mem_iUnion.mpr ⟨p.1, p.2.property⟩⟩
          have hsurj : Surjective g := by
            rintro ⟨a, ha⟩
            rcases mem_iUnion.mp ha with ⟨b, hb⟩
            exact ⟨⟨b, ⟨a, hb⟩⟩, rfl⟩
          calc
            #(⋃ b : B, ((Option.some : κ.out → FortCard κ) ⁻¹' b.valᶜ : Set κ.out)) ≤ _ :=
              Cardinal.mk_le_of_surjective hsurj
            _ = Cardinal.sum (fun b : B ↦
                #((Option.some : κ.out → FortCard κ) ⁻¹' b.valᶜ : Set κ.out)) :=
              Cardinal.mk_sigma _
            _ ≤ Cardinal.sum (fun _ : B ↦ (ℵ₀ : Cardinal.{u})) := Cardinal.sum_le_sum _ _ hfinB
            _ = #B * (ℵ₀ : Cardinal.{u}) := by
              rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
    calc
      κ ≤ #B * (ℵ₀ : Cardinal.{u}) := hle
      _ ≤ character (FortCard κ) * (ℵ₀ : Cardinal.{u}) :=
        mul_le_mul' (hcard.symm ▸ localCharacter_le_character (X := FortCard κ) (none : FortCard κ))
          le_rfl
      _ = character (FortCard κ) :=
        (Cardinal.mul_eq_max (aleph0_le_character _) le_rfl).trans
          (max_eq_left (aleph0_le_character _))

theorem weight_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    weight (FortCard κ) = κ := by
  refine le_antisymm ?_ ((density_eq hκ).ge.trans (density_le_weight _))
  exact (weight_le_max_card_character _).trans (max_le (card_eq hκ).le (character_eq hκ).le)

end FortCard

/-! ### Family 3: Cantor cube `CantorCube κ` -/

/-- The Cantor cube `{0, 1} ^ κ` with the product topology. -/
def CantorCube (κ : Cardinal.{u}) : Type u := κ.out → Bool

namespace CantorCube

instance (κ : Cardinal.{u}) : TopologicalSpace (CantorCube κ) :=
  inferInstanceAs (TopologicalSpace (κ.out → Bool))

instance (κ : Cardinal.{u}) : CompactSpace (CantorCube κ) :=
  inferInstanceAs (CompactSpace (κ.out → Bool))

instance (κ : Cardinal.{u}) : T2Space (CantorCube κ) :=
  inferInstanceAs (T2Space (κ.out → Bool))

instance (κ : Cardinal.{u}) : RegularSpace (CantorCube κ) :=
  inferInstanceAs (RegularSpace (κ.out → Bool))

theorem infinite {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) : Infinite (CantorCube κ) := by
  rw [← Cardinal.aleph0_le_mk_iff]
  change ℵ₀ ≤ #(κ.out → Bool)
  rw [Cardinal.mk_arrow, Cardinal.mk_out, Cardinal.mk_bool, Cardinal.lift_ofNat,
    Cardinal.lift_uzero]
  exact hκ.trans (Cardinal.cantor κ).le

theorem card_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    card (CantorCube κ) = (2 : Cardinal.{u}) ^ κ := by
  have : Infinite (CantorCube κ) := infinite hκ
  rw [card_eq_mk]
  change #(κ.out → Bool) = 2 ^ κ
  rw [Cardinal.mk_arrow, Cardinal.mk_out, Cardinal.mk_bool, Cardinal.lift_ofNat,
    Cardinal.lift_uzero]

theorem lindelofDegree_eq (κ : Cardinal.{u}) :
    lindelofDegree (CantorCube κ) = (ℵ₀ : Cardinal.{u}) :=
  lindelofDegree_compact (CantorCube κ)

/-- **Marczewski's theorem**: every Cantor cube `{0, 1} ^ κ` satisfies the countable chain
condition (`c({0, 1} ^ κ) = ℵ₀`). -/
theorem cellularity_eq (κ : Cardinal.{u}) :
    cellularity (CantorCube κ) = (ℵ₀ : Cardinal.{u}) := by
  rw [cellularity_eq_aleph0_iff]
  intro S hopen hdisj
  by_contra hSunc
  -- Inside each nonempty open `u ∈ S`, pick a finite cylinder `{f | ∀ i ∈ F u, f i = g u i}`.
  have hcyl : ∀ u : S, ∃ (F : Finset κ.out) (g : κ.out → Bool),
      {f : CantorCube κ | ∀ i ∈ F, f i = g i} ⊆ u.val := by
    intro u
    rcases (hopen u.val u.property).2 with ⟨f₀, hf₀⟩
    obtain ⟨I, t, ht, hsub⟩ := isOpen_pi_iff.mp (hopen u.val u.property).1 f₀ hf₀
    refine ⟨I, f₀, fun f hf ↦ hsub fun i hi ↦ ?_⟩
    rw [hf i hi]
    exact (ht i hi).2
  choose F g hFg using hcyl
  -- Distinct members of `S` cannot share the same `F` and the same restriction of `g` to `F`.
  -- Group by `F`: if some `F₀` occurs uncountably often, since `F₀ → Bool` is finite, two
  -- distinct `u₁, u₂` agree on `F₀`, contradicting disjointness!
  have hFfin_fib : ∀ F₀ : Finset κ.out, {u : S | F u = F₀}.Countable := by
    intro F₀
    let restrict : {u : S | F u = F₀} → (F₀ → Bool) := fun u i ↦ g u.val i.val
    have hinj : Injective restrict := by
      intro u₁ u₂ h
      by_contra hne
      have hne' : u₁.val.val ≠ u₂.val.val := fun heq ↦ hne (Subtype.ext (Subtype.ext heq))
      have hd := hdisj u₁.val.property u₂.val.property hne'
      have h1 : g u₁.val ∈ u₁.val.val := hFg u₁.val (fun _ _ ↦ rfl)
      have h2 : g u₁.val ∈ u₂.val.val := hFg u₂.val fun i hi ↦ by
        have hi' : i ∈ F₀ := u₂.property ▸ hi
        exact congrFun h ⟨i, hi'⟩
      exact Set.disjoint_left.mp hd h1 h2
    have : Finite (F₀ → Bool) := inferInstance
    have : Finite {u : S | F u = F₀} := Finite.of_injective restrict hinj
    exact Set.to_countable _
  have hrange_unc : ¬ (range F).Countable := by
    intro hcnt
    have hcov : (Set.univ : Set S) ⊆ ⋃ F₀ ∈ range F, {u : S | F u = F₀} :=
      fun u _ ↦ mem_biUnion ⟨u, rfl⟩ rfl
    have huniv_cnt : (Set.univ : Set S).Countable :=
      (hcnt.biUnion fun F₀ _ ↦ hFfin_fib F₀).mono hcov
    have hScnt : S.Countable := by
      rw [Set.countable_univ_iff] at huniv_cnt
      exact Set.countable_coe_iff.mp huniv_cnt
    exact hSunc hScnt
  classical
  obtain ⟨R, T, hTsub, hTunc, hTdelta⟩ := exists_uncountable_delta_system hrange_unc
  choose u hu using fun t : T ↦ hTsub t.property
  -- Pigeonhole on the finite type `R → Bool`!
  let resR : T → (R → Bool) := fun t i ↦ g (u t) i.val
  have hnot_inj : ¬ Injective resR := by
    intro hinj
    have : Finite (R → Bool) := inferInstance
    have : Finite T := Finite.of_injective resR hinj
    exact hTunc (Set.to_countable T)
  rw [Injective] at hnot_inj
  push Not at hnot_inj
  obtain ⟨t₁, t₂, heqR, hneT⟩ := hnot_inj
  have hneF : t₁.val ≠ t₂.val := fun h ↦ hneT (Subtype.ext h)
  have hneU : (u t₁).val ≠ (u t₂).val := fun h ↦
    hneF (by rw [← hu t₁, ← hu t₂, Subtype.ext h])
  have hdelta := hTdelta t₁.val t₁.property t₂.val t₂.property hneF
  -- Build a common point `f` agreeing with `g (u t₁)` on `t₁` and `g (u t₂)` on `t₂`.
  classical
  let f : CantorCube κ := fun i ↦ if i ∈ t₁.val then g (u t₁) i else g (u t₂) i
  have hf1 : f ∈ (u t₁).val := hFg (u t₁) fun i hi ↦ by
    have hi' : i ∈ t₁.val := hu t₁ ▸ hi
    simp only [hi', ↓reduceIte, f]
  have hf2 : f ∈ (u t₂).val := hFg (u t₂) fun i hi ↦ by
    have hi' : i ∈ t₂.val := hu t₂ ▸ hi
    by_cases hi1 : i ∈ t₁.val
    · have hiR : i ∈ R := by rw [← hdelta]; exact Finset.mem_inter.mpr ⟨hi1, hi'⟩
      simpa [f, hi1] using congrFun heqR ⟨i, hiR⟩
    · simp only [hi1, ↓reduceIte, f]
  exact Set.disjoint_left.mp (hdisj (u t₁).property (u t₂).property hneU) hf1 hf2

/-- **Hewitt–Marczewski–Pondiczery theorem** for Cantor cubes: if `ℵ₀ ≤ μ` and `κ ≤ 2 ^ μ`,
then `density (CantorCube κ) ≤ μ`. -/
theorem density_le_of_le_two_pow {κ μ : Cardinal.{u}} (hμ : (ℵ₀ : Cardinal.{u}) ≤ μ)
    (hκ : κ ≤ (2 : Cardinal.{u}) ^ μ) :
    density (CantorCube κ) ≤ μ := by
  rw [density_le_iff hμ]
  have hle : #κ.out ≤ #(Set μ.out) := by
    rw [Cardinal.mk_out, Cardinal.mk_set, Cardinal.mk_out]; exact hκ
  obtain ⟨e⟩ := Cardinal.lift_mk_le.{u, u}.mp (Cardinal.lift_le.mpr hle)
  have : Infinite μ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hμ
  classical
  let φ : IndepCarrier μ.out → CantorCube κ := fun p i ↦ decide (p ∈ indepSet (e i))
  refine ⟨range φ, ?_, Cardinal.mk_range_le.trans (by rw [mk_indepCarrier, Cardinal.mk_out])⟩
  rw [dense_iff_inter_open]
  intro U hU ⟨f₀, hf₀⟩
  obtain ⟨I, t, ht, hsub⟩ := isOpen_pi_iff.mp hU f₀ hf₀
  let P : Finset (Set μ.out) := (I.filter fun i ↦ f₀ i = true).image e
  let N : Finset (Set μ.out) := (I.filter fun i ↦ f₀ i = false).image e
  have hPN : Disjoint P N := by
    rw [Finset.disjoint_left]
    intro s hsP hsN
    rcases Finset.mem_image.mp hsP with ⟨i, hi, rfl⟩
    rcases Finset.mem_image.mp hsN with ⟨j, hj, hij⟩
    have heq : i = j := e.injective hij.symm
    subst heq
    have h1 := (Finset.mem_filter.mp hi).2
    have h2 := (Finset.mem_filter.mp hj).2
    rw [h1] at h2; cases h2
  obtain ⟨p, hpP, hpN⟩ := (indepSet_bool_comb_infinite P N hPN).nonempty
  refine ⟨φ p, hsub fun i hi ↦ ?_, ⟨p, rfl⟩⟩
  have hval : φ p i = f₀ i := by
    cases hfi : f₀ i
    · have hiN : e i ∈ N := Finset.mem_image.mpr ⟨i, Finset.mem_filter.mpr ⟨hi, hfi⟩, rfl⟩
      have hnot : p ∉ indepSet (e i) := mem_iInter₂.mp hpN (e i) hiN
      simp only [hnot, decide_false, φ]
    · have hiP : e i ∈ P := Finset.mem_image.mpr ⟨i, Finset.mem_filter.mpr ⟨hi, hfi⟩, rfl⟩
      have hmem : p ∈ indepSet (e i) := mem_iInter₂.mp hpP (e i) hiP
      simp only [hmem, decide_true, φ]
  rw [hval]
  exact (ht i hi).2

theorem weight_le {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    weight (CantorCube κ) ≤ κ := by
  rw [weight_le_iff hκ]
  let cyl : (Σ F : Finset κ.out, (F → Bool)) → Set (CantorCube κ) :=
    fun p ↦ {f | ∀ i : p.1, f i.val = p.2 i}
  refine ⟨range cyl, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨⟨F, g⟩, rfl⟩
      have heq : cyl ⟨F, g⟩ =
          ⋂ i ∈ F, (fun f : CantorCube κ ↦ f i) ⁻¹' {b | ∀ h : i ∈ F, b = g ⟨i, h⟩} := by
        ext f; simp only [Subtype.forall, mem_ofPred_eq, preimage_ofPred_eq, mem_iInter,
            Subsingleton.forall₂_iff, cyl]
      rw [heq]
      exact isOpen_biInter_finset fun i _ ↦ (isOpen_discrete _).preimage (continuous_apply i)
    · intro f₀ U hf₀ hU
      obtain ⟨I, t, ht, hsub⟩ := isOpen_pi_iff.mp hU f₀ hf₀
      refine ⟨cyl ⟨I, fun i ↦ f₀ i.val⟩, ⟨⟨I, fun i ↦ f₀ i.val⟩, rfl⟩, fun _ ↦ rfl,
        fun f hf ↦ hsub fun i hi ↦ ?_⟩
      rw [hf ⟨i, hi⟩]
      exact (ht i hi).2
  · have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
    calc
      #(range cyl) ≤ #(Σ F : Finset κ.out, (F → Bool)) := Cardinal.mk_range_le
      _ = Cardinal.sum (fun F : Finset κ.out ↦ #(F → Bool)) := Cardinal.mk_sigma _
      _ ≤ Cardinal.sum (fun _ : Finset κ.out ↦ (ℵ₀ : Cardinal.{u})) :=
        Cardinal.sum_le_sum _ _ fun F ↦ (Cardinal.lt_aleph0_of_finite _).le
      _ = #(Finset κ.out) * (ℵ₀ : Cardinal.{u}) := by
        rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
      _ = κ * (ℵ₀ : Cardinal.{u}) := by rw [Cardinal.mk_finset_of_infinite, Cardinal.mk_out]
      _ = κ := (Cardinal.mul_eq_max hκ le_rfl).trans (max_eq_left hκ)

theorem localCharacter_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ)
    (f₀ : CantorCube κ) : localCharacter (CantorCube κ) f₀ = κ := by
  refine le_antisymm ((localCharacter_le_character f₀).trans
    ((character_le_weight _).trans (weight_le hκ))) ?_
  obtain ⟨B, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter f₀
  -- Each `b ∈ B` contains a finite cylinder around `f₀` on some `F b : Finset κ.out`.
  have hcyl : ∀ b : B, ∃ F : Finset κ.out,
      {f : CantorCube κ | ∀ i ∈ F, f i = f₀ i} ⊆ b.val := by
    intro b
    obtain ⟨I, t, ht, hsub⟩ :=
      isOpen_pi_iff.mp (hopen b.val b.property).1 f₀ (hopen b.val b.property).2
    exact ⟨I, fun f hf ↦ hsub fun i hi ↦ hf i hi ▸ (ht i hi).2⟩
  choose F hF using hcyl
  have hcov : (Set.univ : Set κ.out) ⊆ ⋃ b : B, (F b : Set κ.out) := by
    intro i _
    have hUopen : IsOpen ({f : CantorCube κ | f i = f₀ i}) :=
      IsOpen.preimage (continuous_apply i : Continuous fun f : CantorCube κ ↦ f i)
        (isOpen_discrete ({f₀ i} : Set Bool))
    obtain ⟨b, hbB, hbsub⟩ := hbase _ hUopen rfl
    refine mem_iUnion.mpr ⟨⟨b, hbB⟩, ?_⟩
    by_contra hiF
    classical
    let f₁ : CantorCube κ := Function.update f₀ i (!f₀ i)
    have hf₁ : f₁ ∈ b := hF ⟨b, hbB⟩ fun j hj ↦ by
      have hji : j ≠ i := fun h ↦ hiF (h ▸ hj)
      exact Function.update_of_ne hji (!f₀ i) f₀
    have hbad : f₁ i = f₀ i := hbsub hf₁
    rw [show f₁ i = !f₀ i from Function.update_self i (!f₀ i) f₀] at hbad
    cases h : f₀ i <;> rw [h] at hbad <;> cases hbad
  have hfinF : ∀ b : B, #(F b : Set κ.out) ≤ (ℵ₀ : Cardinal.{u}) :=
    fun b ↦ (Cardinal.lt_aleph0_of_finite _).le
  have hle : κ ≤ #B * (ℵ₀ : Cardinal.{u}) := by
    calc
      κ = #(Set.univ : Set κ.out) := by rw [Cardinal.mk_univ, Cardinal.mk_out]
      _ ≤ #(⋃ b : B, (F b : Set κ.out)) := Cardinal.mk_le_mk_of_subset hcov
      _ ≤ #B * (ℵ₀ : Cardinal.{u}) := by
        let g : (Σ b : B, (F b : Set κ.out)) → (⋃ b : B, (F b : Set κ.out)) :=
          fun p ↦ ⟨p.2.val, mem_iUnion.mpr ⟨p.1, p.2.property⟩⟩
        have hsurj : Surjective g := by
          rintro ⟨a, ha⟩
          rcases mem_iUnion.mp ha with ⟨b, hb⟩
          exact ⟨⟨b, ⟨a, hb⟩⟩, rfl⟩
        calc
          #(⋃ b : B, (F b : Set κ.out)) ≤ _ := Cardinal.mk_le_of_surjective hsurj
          _ = Cardinal.sum (fun b : B ↦ #(F b : Set κ.out)) := Cardinal.mk_sigma _
          _ ≤ Cardinal.sum (fun _ : B ↦ (ℵ₀ : Cardinal.{u})) := Cardinal.sum_le_sum _ _ hfinF
          _ = #B * (ℵ₀ : Cardinal.{u}) := by
            rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
  by_cases hBinf : (ℵ₀ : Cardinal.{u}) ≤ #B
  · rw [← hcard]
    exact hle.trans ((Cardinal.mul_eq_max hBinf le_rfl).trans (max_eq_left hBinf)).le
  · push Not at hBinf
    exfalso
    have : Finite B := Cardinal.lt_aleph0_iff_finite.mp hBinf
    have : Finite (⋃ b : B, (F b : Set κ.out)) := Set.finite_iUnion fun b ↦ (F b).finite_toSet
    have hfinK : Finite κ.out :=
      Finite.of_injective (fun x : κ.out ↦ (⟨x, hcov (mem_univ x)⟩ : ⋃ b : B, (F b : Set κ.out)))
        fun _ _ h ↦ congrArg Subtype.val h
    have hlt : #κ.out < (ℵ₀ : Cardinal.{u}) := Cardinal.lt_aleph0_of_finite _
    rw [Cardinal.mk_out] at hlt
    exact not_lt.mpr hκ hlt

theorem character_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    character (CantorCube κ) = κ := by
  refine le_antisymm ((character_le_weight _).trans (weight_le hκ)) ?_
  have hloc := localCharacter_eq hκ (fun _ ↦ false)
  exact hloc.ge.trans (localCharacter_le_character (X := CantorCube κ) (fun _ ↦ false))

theorem weight_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    weight (CantorCube κ) = κ :=
  le_antisymm (weight_le hκ) ((character_eq hκ).ge.trans (character_le_weight _))

end CantorCube

/-! ### Family 4: Finite-support subspace `SigmaZero κ` -/

/-- The finite-support subspace `Σ₀(κ) = {f ∈ {0, 1} ^ κ | {i | f i = true}.Finite}` of the
Cantor cube `CantorCube κ`. It is `σ`-compact, ccc, and has `d = w = χ = |X| = κ` in ZFC! -/
def SigmaZero (κ : Cardinal.{u}) : Type u :=
  {f : CantorCube κ // ({i : κ.out | f i = true}).Finite}

namespace SigmaZero

instance (κ : Cardinal.{u}) : TopologicalSpace (SigmaZero κ) :=
  inferInstanceAs (TopologicalSpace {f : CantorCube κ // ({i : κ.out | f i = true}).Finite})

instance (κ : Cardinal.{u}) : T2Space (SigmaZero κ) :=
  inferInstanceAs (T2Space {f : CantorCube κ // ({i : κ.out | f i = true}).Finite})

/-- `SigmaZero κ` is dense in `CantorCube κ`. -/
theorem dense (κ : Cardinal.{u}) :
    Dense ({f : CantorCube κ | ({i : κ.out | f i = true}).Finite}) := by
  rw [dense_iff_inter_open]
  intro U hU ⟨f₀, hf₀⟩
  obtain ⟨I, t, ht, hsub⟩ := isOpen_pi_iff.mp hU f₀ hf₀
  classical
  let f : CantorCube κ := fun i ↦ if i ∈ I then f₀ i else false
  refine ⟨f, hsub fun i hi ↦ ?_, ?_⟩
  · have hfi : f i = f₀ i := ite_eq_left hi
    rw [hfi]; exact (ht i hi).2
  · refine I.finite_toSet.subset fun i hi ↦ ?_
    by_contra hiI
    have hfi : f i = false := ite_eq_right hiI
    have htrue : f i = true := hi
    rw [hfi] at htrue; cases htrue

theorem infinite {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) : Infinite (SigmaZero κ) := by
  classical
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  let φ : κ.out → SigmaZero κ := fun i ↦
    ⟨fun j ↦ decide (j = i), by
      have : {j : κ.out | decide (j = i) = true} = {i} := by ext j; simp
      rw [this]; exact finite_singleton i⟩
  refine Infinite.of_injective φ fun i j h ↦ ?_
  have heq := congrFun (congrArg Subtype.val h) i
  simpa [φ] using heq

theorem card_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    card (SigmaZero κ) = κ := by
  have : Infinite (SigmaZero κ) := infinite hκ
  rw [card_eq_mk]
  classical
  let e : SigmaZero κ ≃ Finset κ.out :=
    { toFun := fun f ↦ f.property.toFinset
      invFun := fun F ↦ ⟨fun i ↦ decide (i ∈ F), by
        have : {i : κ.out | decide (i ∈ F) = true} = (F : Set κ.out) := by ext i; simp only [
            decide_eq_true_eq, SetLike.setOfPred_mem_eq, SetLike.mem_coe]
        rw [this]; exact F.finite_toSet⟩
      left_inv := fun f ↦ by
        apply Subtype.ext; funext i
        cases h : f.val i <;> simp [h]
      right_inv := fun F ↦ by ext i; simp }
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  rw [Cardinal.mk_congr e, Cardinal.mk_finset_of_infinite, Cardinal.mk_out]

theorem cellularity_eq (κ : Cardinal.{u}) :
    cellularity (SigmaZero κ) = (ℵ₀ : Cardinal.{u}) := by
  change cellularity {f : CantorCube κ | ({i : κ.out | f i = true}).Finite} = ℵ₀
  rw [cellularity_dense_subtype (dense κ), CantorCube.cellularity_eq κ]

/-- `SigmaZero κ` is `σ`-compact, hence Lindelöf (`L = ℵ₀`). -/
instance (κ : Cardinal.{u}) : SigmaCompactSpace (SigmaZero κ) := by
  classical
  let K : ℕ → Set (SigmaZero κ) := fun n ↦ {f | f.property.toFinset.card ≤ n}
  refine ⟨⟨K, ?_, ?_⟩⟩
  · intro n
    -- `Subtype.val '' K n` is closed in compact `CantorCube κ`, hence compact.
    let L : Set (CantorCube κ) :=
      {f | ∀ F : Finset κ.out, F.card = n + 1 → ∃ i ∈ F, f i = false}
    have hLclosed : IsClosed L := by
      have hEq : L = ⋂ (F : Finset κ.out) (_ : F.card = n + 1),
          ⋃ i ∈ F, (fun f : CantorCube κ ↦ f i) ⁻¹' {false} := by
        ext f; simp only [mem_ofPred_eq, mem_iInter, mem_iUnion, mem_preimage, mem_singleton_iff,
            exists_prop, L]
      rw [hEq]
      exact isClosed_iInter fun F ↦ isClosed_iInter fun _ ↦
        isClosed_biUnion_finset fun i _ ↦ (isClosed_discrete {false}).preimage (continuous_apply i)
    have himg : Subtype.val '' K n = L := by
      ext f
      constructor
      · rintro ⟨⟨f, hf⟩, hcard, rfl⟩ F hFcard
        by_contra hall
        push Not at hall
        have hsub : F ⊆ hf.toFinset := fun i hiF ↦ by
          rw [Set.Finite.mem_toFinset]
          change f i = true
          cases hfi : f i
          · exact absurd hfi (hall i hiF)
          · rfl
        have hle := Finset.card_le_card hsub
        have hcard' : hf.toFinset.card ≤ n := hcard
        omega
      · intro hfL
        have hfin : ({i : κ.out | f i = true}).Finite := by
          by_contra hinf
          obtain ⟨F, hFsub, hFcard⟩ := Set.Infinite.exists_subset_card_eq hinf (n + 1)
          obtain ⟨i, hiF, hfi⟩ := hfL F hFcard
          have htrue : f i = true := hFsub hiF
          rw [htrue] at hfi; cases hfi
        refine ⟨⟨f, hfin⟩, ?_, rfl⟩
        change hfin.toFinset.card ≤ n
        by_contra hgt
        push Not at hgt
        obtain ⟨F, hFsub, hFcard⟩ := Finset.exists_subset_card_eq (Nat.succ_le_of_lt hgt)
        obtain ⟨i, hiF, hfi⟩ := hfL F hFcard
        have htrue : f i = true := hfin.mem_toFinset.mp (hFsub hiF)
        rw [htrue] at hfi; cases hfi
    have hKcomp : IsCompact (Subtype.val '' K n) := himg ▸ hLclosed.isCompact
    exact (⟨rfl⟩ : Topology.IsInducing (Subtype.val : SigmaZero κ → CantorCube κ)).isCompact_iff.mpr
      hKcomp
  · ext f
    simp only [mem_iUnion, mem_univ, iff_true]
    exact ⟨f.property.toFinset.card,
      show f.property.toFinset.card ≤ f.property.toFinset.card from le_rfl⟩

theorem lindelofDegree_eq (κ : Cardinal.{u}) :
    lindelofDegree (SigmaZero κ) = (ℵ₀ : Cardinal.{u}) :=
  lindelofDegree_sigmaCompact (SigmaZero κ)

theorem density_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    density (SigmaZero κ) = κ := by
  refine le_antisymm ((density_le_card _).trans (card_eq hκ).le) ?_
  obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_le_density (SigmaZero κ)
  -- Every coordinate `i : κ.out` must lie in the support of some `f ∈ D`.
  have hcov : (Set.univ : Set κ.out) ⊆ ⋃ f : D, {i : κ.out | f.val.val i = true} := by
    intro i _
    have hopen : IsOpen ({f : SigmaZero κ | f.val i = true}) :=
      (IsOpen.preimage (continuous_apply i : Continuous fun f : CantorCube κ ↦ f i)
        (isOpen_discrete ({true} : Set Bool))).preimage continuous_subtypeVal
    classical
    let f₀ : SigmaZero κ := ⟨fun j ↦ decide (j = i), by
      have : {j : κ.out | decide (j = i) = true} = {i} := by ext j; simp only [decide_eq_true_eq,
          ofPred_eq_eq_singleton, mem_singleton_iff]
      rw [this]; exact finite_singleton i⟩
    obtain ⟨f, hfopen, hfD⟩ :=
      hD.inter_open_nonempty _ hopen ⟨f₀, show f₀.val i = true by simp [f₀]⟩
    exact mem_iUnion.mpr ⟨⟨f, hfD⟩, hfopen⟩
  have hfinS : ∀ f : D, #({i : κ.out | f.val.val i = true}) ≤ (ℵ₀ : Cardinal.{u}) := by
    intro f
    have : Finite {i : κ.out | f.val.val i = true} := f.val.property.to_subtype
    exact (Cardinal.lt_aleph0_of_finite _).le
  have hle : κ ≤ #D * (ℵ₀ : Cardinal.{u}) := by
    calc
      κ = #(Set.univ : Set κ.out) := by rw [Cardinal.mk_univ, Cardinal.mk_out]
      _ ≤ #(⋃ f : D, {i : κ.out | f.val.val i = true}) := Cardinal.mk_le_mk_of_subset hcov
      _ ≤ #D * (ℵ₀ : Cardinal.{u}) := by
        let g : (Σ f : D, ({i : κ.out | f.val.val i = true})) →
            (⋃ f : D, {i : κ.out | f.val.val i = true}) :=
          fun p ↦ ⟨p.2.val, mem_iUnion.mpr ⟨p.1, p.2.property⟩⟩
        have hsurj : Surjective g := by
          rintro ⟨a, ha⟩
          rcases mem_iUnion.mp ha with ⟨f, hf⟩
          exact ⟨⟨f, ⟨a, hf⟩⟩, rfl⟩
        calc
          #(⋃ f : D, {i : κ.out | f.val.val i = true}) ≤ _ := Cardinal.mk_le_of_surjective hsurj
          _ = Cardinal.sum (fun f : D ↦ #({i : κ.out | f.val.val i = true})) := Cardinal.mk_sigma _
          _ ≤ Cardinal.sum (fun _ : D ↦ (ℵ₀ : Cardinal.{u})) := Cardinal.sum_le_sum _ _ hfinS
          _ = #D * (ℵ₀ : Cardinal.{u}) := by
            rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
  calc
    κ ≤ #D * (ℵ₀ : Cardinal.{u}) := hle
    _ ≤ density (SigmaZero κ) * (ℵ₀ : Cardinal.{u}) := mul_le_mul' hDcard le_rfl
    _ = density (SigmaZero κ) :=
      (Cardinal.mul_eq_max (aleph0_le_density _) le_rfl).trans
        (max_eq_left (aleph0_le_density _))

theorem character_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    character (SigmaZero κ) = κ := by
  refine le_antisymm ?_ ?_
  · change character {f : CantorCube κ | ({i : κ.out | f i = true}).Finite} ≤ κ
    exact (character_subtype_le _).trans (CantorCube.character_eq hκ).le
  · let z : SigmaZero κ := ⟨fun _ ↦ false, by simp⟩
    have hloc : localCharacter (SigmaZero κ) z = κ := by
      change localCharacter {f : CantorCube κ | ({i : κ.out | f i = true}).Finite} z = κ
      rw [localCharacter_dense_subtype (dense κ) z, CantorCube.localCharacter_eq hκ]
    exact hloc.ge.trans (localCharacter_le_character z)

theorem weight_eq {κ : Cardinal.{u}} (hκ : (ℵ₀ : Cardinal.{u}) ≤ κ) :
    weight (SigmaZero κ) = κ := by
  refine le_antisymm ?_ ((density_eq hκ).ge.trans (density_le_weight _))
  change weight {f : CantorCube κ | ({i : κ.out | f i = true}).Finite} ≤ κ
  exact (weight_subtype_le _).trans (CantorCube.weight_eq hκ).le

end SigmaZero

/-! ### Family 5: Subspace of the Cantor set of cardinality `κ` (`ℵ₀ ≤ κ ≤ 𝔠`) -/

/-- Helper: `κ ≤ #(CantorCube ℵ₀)` whenever `κ ≤ 𝔠`. -/
theorem le_mk_cantorCube_aleph0 {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    κ ≤ #(CantorCube (ℵ₀ : Cardinal.{u})) := by
  have : Infinite (CantorCube (ℵ₀ : Cardinal.{u})) := CantorCube.infinite le_rfl
  rw [← card_eq_mk, CantorCube.card_eq le_rfl, Cardinal.two_power_aleph0]
  exact hκ

/-- Underlying subset of `CantorCube ℵ₀` of cardinality `κ` (for `κ ≤ 𝔠`). -/
noncomputable def subspaceCantorSet (κ : Cardinal.{u}) (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    Set (CantorCube (ℵ₀ : Cardinal.{u})) :=
  (Cardinal.le_mk_iff_exists_set.mp (le_mk_cantorCube_aleph0 hκ)).choose

/-- A subspace of the Cantor set `{0, 1} ^ ℵ₀` of cardinality `κ` (for `ℵ₀ ≤ κ ≤ 𝔠`).
It is second countable, hence `c = d = w = L = χ = ℵ₀` and `|X| = κ`. -/
abbrev SubspaceCantor (κ : Cardinal.{u}) (hκ : κ ≤ (𝔠 : Cardinal.{u})) : Type u :=
  subspaceCantorSet κ hκ

namespace SubspaceCantor

theorem card_eq {κ : Cardinal.{u}} (hinf : (ℵ₀ : Cardinal.{u}) ≤ κ)
    (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    card (SubspaceCantor κ hκ) = κ := by
  have hmk : #(subspaceCantorSet κ hκ) = κ :=
    (Cardinal.le_mk_iff_exists_set.mp (le_mk_cantorCube_aleph0 hκ)).choose_spec
  simp only [card, hmk, hinf, sup_of_le_right]

theorem infinite {κ : Cardinal.{u}} (hinf : (ℵ₀ : Cardinal.{u}) ≤ κ)
    (hκ : κ ≤ (𝔠 : Cardinal.{u})) : Infinite (SubspaceCantor κ hκ) := by
  rw [← Cardinal.aleph0_le_mk_iff]
  have hmk : #(subspaceCantorSet κ hκ) = κ :=
    (Cardinal.le_mk_iff_exists_set.mp (le_mk_cantorCube_aleph0 hκ)).choose_spec
  rwa [hmk]

theorem weight_eq {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    weight (SubspaceCantor κ hκ) = (ℵ₀ : Cardinal.{u}) :=
  le_antisymm ((weight_subtype_le (subspaceCantorSet κ hκ)).trans (CantorCube.weight_eq le_rfl).le)
    (aleph0_le_weight _)

theorem cellularity_eq {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    cellularity (SubspaceCantor κ hκ) = (ℵ₀ : Cardinal.{u}) :=
  le_antisymm ((cellularity_le_density _).trans ((density_le_weight _).trans (weight_eq hκ).le))
    (aleph0_le_cellularity _)

theorem density_eq {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    density (SubspaceCantor κ hκ) = (ℵ₀ : Cardinal.{u}) :=
  le_antisymm ((density_le_weight _).trans (weight_eq hκ).le) (aleph0_le_density _)

theorem lindelofDegree_eq {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    lindelofDegree (SubspaceCantor κ hκ) = (ℵ₀ : Cardinal.{u}) :=
  le_antisymm ((lindelofDegree_le_weight _).trans (weight_eq hκ).le) (aleph0_le_lindelofDegree _)

theorem character_eq {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    character (SubspaceCantor κ hκ) = (ℵ₀ : Cardinal.{u}) :=
  le_antisymm ((character_le_weight _).trans (weight_eq hκ).le) (aleph0_le_character _)

end SubspaceCantor

/-! ### Family 6: Countable dense subspace of `CantorCube κ` (`ℵ₀ ≤ κ ≤ 𝔠`) -/

/-- Underlying countable dense subset of `CantorCube κ` (for `κ ≤ 𝔠`). -/
noncomputable def countableDenseCubeSet (κ : Cardinal.{u}) (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    Set (CantorCube κ) :=
  ((density_le_iff le_rfl).mp (CantorCube.density_le_of_le_two_pow le_rfl
    (Cardinal.two_power_aleph0.symm ▸ hκ))).choose

/-- A countably infinite dense subspace of `CantorCube κ` (for `ℵ₀ ≤ κ ≤ 𝔠`), obtained from
Hewitt–Marczewski–Pondiczery. Its exact Classic Six vector is `(ℵ₀, ℵ₀, κ, ℵ₀, κ, ℵ₀)`. -/
abbrev CountableDenseCube (κ : Cardinal.{u}) (hκ : κ ≤ (𝔠 : Cardinal.{u})) : Type u :=
  countableDenseCubeSet κ hκ

namespace CountableDenseCube

theorem dense_spec (κ : Cardinal.{u}) (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    Dense (countableDenseCubeSet κ hκ) ∧ #(countableDenseCubeSet κ hκ) ≤ (ℵ₀ : Cardinal.{u}) :=
  ((density_le_iff le_rfl).mp (CantorCube.density_le_of_le_two_pow le_rfl
    (Cardinal.two_power_aleph0.symm ▸ hκ))).choose_spec

theorem infinite {κ : Cardinal.{u}} (hinf : (ℵ₀ : Cardinal.{u}) ≤ κ)
    (hκ : κ ≤ (𝔠 : Cardinal.{u})) : Infinite (CountableDenseCube κ hκ) := by
  by_contra hfin
  rw [not_infinite_iff_finite] at hfin
  have hD := (dense_spec κ hκ).1
  have hcl : IsClosed (countableDenseCubeSet κ hκ) := (Set.toFinite _).isClosed
  have huniv : countableDenseCubeSet κ hκ = Set.univ := by
    rw [← hcl.closure_eq, hD.closure_eq]
  have hcube_fin : Finite (CantorCube κ) := by
    have : Finite (Set.univ : Set (CantorCube κ)) := huniv ▸ hfin
    exact Finite.of_equiv _ (Equiv.Set.univ (CantorCube κ))
  exact not_finite_iff_infinite.mpr (CantorCube.infinite hinf) hcube_fin

theorem card_eq {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    card (CountableDenseCube κ hκ) = (ℵ₀ : Cardinal.{u}) :=
  le_antisymm (max_le le_rfl (dense_spec κ hκ).2) (aleph0_le_card _)

theorem cellularity_eq {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    cellularity (CountableDenseCube κ hκ) = (ℵ₀ : Cardinal.{u}) :=
  le_antisymm ((cellularity_le_card _).trans (card_eq hκ).le) (aleph0_le_cellularity _)

theorem density_eq {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    density (CountableDenseCube κ hκ) = (ℵ₀ : Cardinal.{u}) :=
  le_antisymm ((density_le_card _).trans (card_eq hκ).le) (aleph0_le_density _)

theorem lindelofDegree_eq {κ : Cardinal.{u}} (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    lindelofDegree (CountableDenseCube κ hκ) = (ℵ₀ : Cardinal.{u}) :=
  le_antisymm ((lindelofDegree_le_card _).trans (card_eq hκ).le) (aleph0_le_lindelofDegree _)

theorem character_eq {κ : Cardinal.{u}} (hinf : (ℵ₀ : Cardinal.{u}) ≤ κ)
    (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    character (CountableDenseCube κ hκ) = κ := by
  refine le_antisymm
    ((character_subtype_le (countableDenseCubeSet κ hκ)).trans (CantorCube.character_eq hinf).le)
    ?_
  have : Infinite (CountableDenseCube κ hκ) := infinite hinf hκ
  obtain ⟨x⟩ := (inferInstance : Nonempty (CountableDenseCube κ hκ))
  have hloc : localCharacter (CountableDenseCube κ hκ) x = κ := by
    rw [localCharacter_dense_subtype (dense_spec κ hκ).1 x, CantorCube.localCharacter_eq hinf]
  exact hloc.ge.trans (localCharacter_le_character x)

theorem weight_eq {κ : Cardinal.{u}} (hinf : (ℵ₀ : Cardinal.{u}) ≤ κ)
    (hκ : κ ≤ (𝔠 : Cardinal.{u})) :
    weight (CountableDenseCube κ hκ) = κ :=
  le_antisymm
    ((weight_subtype_le (countableDenseCubeSet κ hκ)).trans (CantorCube.weight_eq hinf).le)
    ((character_eq hinf hκ).ge.trans (character_le_weight _))

end CountableDenseCube

end TopologyByExample.Cardinals
