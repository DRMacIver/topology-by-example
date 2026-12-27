/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Extend
public import TopologyByExample.Forcing.PartitionQSet.Limit
public import TopologyByExample.Forcing.PartitionQSet.Start
public import TopologyByExample.Forcing.PartitionTight.Submodel
import Mathlib.Order.Filter.Finite

/-!
# The coding forcing preserves the lines

Consider a forcing whose conditions are partial functions with a requirement on each row of an
almost disjoint family. This is the one-step preservation theorem for such a forcing. It applies to
the forcing which codes a set by a tower.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionQSet

open TransitiveModel PartitionTight BoundedQSet Encodable PPointLimit PartitionForcing
open LaverHitting (positive truth_positive positive_submodel)

variable {M : CTM.{u}} {θ N C Ω B A e Y X : ZFSet.{u}} {G : Set ZFSet.{u}} {ℓ : Line.{u}}

/-- If the trees given by the full tables in the submodel meet the line, then all positive trees in
the generic extension of the submodel meet the line. -/
theorem fast_of_tables {Q : ForcingPoset M.carrier} (h : ArithModel M.carrier θ N)
    (hpow : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ) (hP : Q.P ∈ N) (hl : Q.le ∈ N)
    (h1 : Q.one ∈ N) (hC : C ∈ N) (hΩ : Ω ∈ N) (hG : IsGeneric Q G)
    (hT : ∀ T ∈ N, FullTable Q C Ω T → ∃ v, Meets C ℓ (genTree G T) v) :
    Fast C Ω ℓ (reals (genericSubmodel Q N G)) := by
  intro S hS hpos
  obtain ⟨τ, hτ, hn, hv⟩ := (mem_genericSubmodel_iff _ hG.one_mem).mp
    (show natSet (encode '' S) ∈ _ from hS)
  have hm := h.model
  have hτM := hm.trans hτ
  have hX : positive Q τ ∈ N :=
    positive_submodel hm.mem hm.regular hm.omega hm.elem.2.2 hpow hP hl h1 hτ
  have hread : {w | ∃ r ∈ G, ZFSet.pair r (nd w) ∈ positive Q τ} = S := by
    ext w
    refine (truth_positive hG hτM hn (nd_mem_omega w)).symm.trans ?_
    rw [hv, nd, zfNat_mem_natSet, encode_injective.mem_set_image]
  have hd := decides_positive Q hτM hn
  obtain ⟨a, haG, ha⟩ := exists_mem_posSet hd hG (hm.trans (h.stepSet_mem hC hΩ)) (hm.trans hΩ)
    (hm.trans hX) (hread.symm ▸ hpos)
  obtain ⟨v, hmeet⟩ := hT _ (filled_mem h hP hl hC hΩ hX) (fullTable_filled hd)
  have htree : genTree G (filled Q C Ω (positive Q τ)) = S := by
    rw [← hread]
    ext w
    exact genTree_filled hd hG haG ha
  rw [htree] at hmeet
  obtain ⟨w', hw', h1, -⟩ := hmeet 0
  refine ⟨v, ?_, hmeet⟩
  clear hmeet
  induction w' using List.reverseRecOn with
  | nil => rwa [List.prefix_nil.mp h1]
  | append_singleton w' x ih =>
    rcases List.prefix_concat_iff.mp h1 with rfl | h1
    · exact hw'
    · exact ih (hpos.closed w' x List.nil_prefix hw') h1

/-- Among nodes with bounded initial segments there are infinitely many with the same one. -/
theorem exists_common {u : ℕ → Node} {n₀ m c : ℕ} (h : ∀ k, n₀ ≤ k → encode ((u k).take m) ≤ c) :
    ∃ t : Node, ∀ l, ∃ k, l ≤ k ∧ n₀ ≤ k ∧ (u k).take m = t := by
  by_contra! hno
  have h1 : ∀ j ∈ {j | j ≤ c}, ∀ᶠ k in Filter.atTop, encode ((u k).take m) ≠ j := by
    intro j _
    obtain ⟨t, rfl⟩ := exists_encode j
    obtain ⟨l, hl⟩ := hno t
    filter_upwards [Filter.eventually_ge_atTop (max l n₀)] with k hk he
    exact hl k (le_of_max_le_left hk) (le_of_max_le_right hk) (encode_injective he)
  obtain ⟨k, hk, h2⟩ := ((Filter.eventually_ge_atTop n₀).and
    ((Set.finite_le_nat c).eventually_all.mpr h1)).exists
  exact h2 _ (h k hk) rfl

section Generic

variable {q : ZFSet.{u}} {D T l r : ℕ → ZFSet.{u}} {v : ℕ → Node} {K a H : ℕ → ZFSet.{u}}
  {E : ℕ → List ℕ} {Q : ForcingPoset M.carrier} {W : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Generic sets containing a condition have members below it which are defined on a given finite
set. -/
theorem exists_full_mem (S : RowCoding M.carrier B A e Q.P W)
    (hle : ∀ a ∈ Q.P, ∀ b ∈ Q.P, Q.Le a b ↔ a ⊆ b) (hG : IsGeneric Q G) (hq : q ∈ G) (F : List ℕ) :
    ∃ s ∈ G, s ∈ Q.P ∧ s ⊆ q ∧ Full e s F := by
  have h1 := definable_free S.meme
  have h2 : setOf.{u} F ∈ M.carrier := setOf_mem F
  obtain ⟨s, hs, h3, h4⟩ := hG.meets_definable_denseBelow hq
    (Q := fun s ↦ ∀ k ∈ setOf.{u} F, ¬ Free e s k) (by zfdef [h1]) fun s hs _ ↦ by
      obtain ⟨t, ht, hts, h⟩ := exists_full S hs F
      exact ⟨t, ht, (hle t ht s hs).mpr hts, forall_setOf.mpr h⟩
  exact ⟨s, hs, hG.subset hs, (hle s (hG.subset hs) q (hG.subset hq)).mp h4, forall_setOf.mp h3⟩

namespace Run

variable (R : Run M.carrier C Ω Q.P Q.le A e N ℓ D T l r v K a H E q)
  (hG : IsGeneric Q G) (hqG : q ∈ G)

include R hG hqG

/-- The tables of the tasks give trees which meet the line. -/
theorem meets_task (S : RowCoding M.carrier B A e Q.P W)
    (hle : ∀ a ∈ Q.P, ∀ b ∈ Q.P, Q.Le a b ↔ a ⊆ b) (n : ℕ) :
    ∃ t, Meets C ℓ (genTree G (T n)) t := by
  obtain ⟨c, hc⟩ := (R.next n).treat.root
  have h1 (k : ℕ) : ∃ u, n + 1 ≤ k → Under (v (n + 1)).length u (v k) ∧
      encode (u.take (v (n + 1)).length) ≤ c ∧ u ∈ genTree G (T n) := by
    by_cases hk : n + 1 ≤ k
    · obtain ⟨k, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
      obtain ⟨s, hs, hsP, hsq, hf⟩ := exists_full_mem S hle hG hqG (E (k + 1))
      obtain ⟨u, h2, h3, h4⟩ := hc s hsP _ (R.table_anti hk (R.pair_mem hsP hsq hf))
      exact ⟨u, fun _ ↦ ⟨h2, h3, s, hs, h4⟩⟩
    · exact ⟨[], fun h ↦ (hk h).elim⟩
  choose u hu using h1
  obtain ⟨t, ht⟩ := exists_common fun k hk ↦ (hu k hk).2.1
  refine ⟨t, fun j ↦ ?_⟩
  obtain ⟨k, hjk, hk, rfl⟩ := ht j
  obtain ⟨h2, -, h3⟩ := hu k hk
  obtain ⟨h4, h5⟩ := R.on hk
  have h6 : ((u k).take (v (n + 1)).length).length = (v (n + 1)).length := by
    rw [List.length_take, h2.1]
    exact min_eq_left h4.length_le
  refine ⟨u k, h3, List.take_prefix _ _, h2.1 ▸ hjk.trans (R.length k), ?_⟩
  rw [h6]
  exact h5.under h2 le_rfl

/-- The tree of the first table meets the line. -/
theorem meets_start (S : RowCoding M.carrier B A e Q.P W)
    (hle : ∀ a ∈ Q.P, ∀ b ∈ Q.P, Q.Le a b ↔ a ⊆ b) {T₀ : ZFSet.{u}} {w : Node} {c : ℕ}
    (hw : v 0 = w) (hK : K 0 = shade Q.P T₀ w w.length c) :
    Meets C ℓ (genTree G T₀) w := by
  intro j
  obtain ⟨s, hs, hsP, hsq, hf⟩ := exists_full_mem S hle hG hqG (E (j + 1))
  have h1 := R.table_anti (Nat.zero_le (j + 1)) (R.pair_mem hsP hsq hf)
  rw [hK] at h1
  obtain ⟨-, u, h2, h3, -, h4⟩ := mem_shade.mp h1
  have h5 := (R.on (Nat.zero_le (j + 1))).2
  rw [hw] at h5
  exact ⟨u, ⟨s, hs, h4⟩, h2, h3.1 ▸ (Nat.le_succ j).trans (R.length _), h5.under h3 le_rfl⟩

end Run

end Generic

/-- A forcing with a single condition preserves the lines. -/
theorem preservesLines_of_single {Q : ForcingPoset M.carrier} (h : ∀ p ∈ Q.P, p = Q.one)
    (C Ω B X : ZFSet.{u}) : PreservesLines M.carrier Q C Ω B X := by
  intro θ N ℓ hN hpow hP hl hC hΩ _ _ _ hF p hp hpP T hT w hTt hm
  have h1 : Q.one ∈ N := h p hpP ▸ hp
  have hne := hN.nonempty
  have htree {G : Set ZFSet.{u}} (hG : IsGeneric Q G) (T : ZFSet.{u}) :
      treeAt Q.P Q.le T Q.one = genTree G T := by
    ext w
    constructor
    · rintro ⟨r, hr, -, h2⟩
      exact ⟨Q.one, hG.one_mem, h r hr ▸ h2⟩
    · rintro ⟨r, hr, h2⟩
      exact ⟨r, hG.subset hr, Q.le_one r (hG.subset hr), h2⟩
  refine ⟨p, Q.le_refl p hpP, ⟨hpP, fun D _ hD hdense r hr ↦ ?_⟩, fun G hG hpG ↦ ⟨?_, ?_⟩⟩
  · obtain ⟨d, hd, hdr⟩ := hdense r hr.mem_left
    have hrP := hr.mem_left
    refine ⟨d, ZFSet.mem_inter.mpr ⟨hd, (h d (hD hd)).symm ▸ h1⟩, r, hrP, Q.le_refl r hrP, ?_⟩
    rw [h d (hD hd), h r hrP]
    exact Q.le_refl _ Q.one_mem_P
  · refine fast_of_tables hN hpow hP hl h1 hC hΩ hG fun T hT hfull ↦ ?_
    obtain ⟨r, hr, h2⟩ := hfull.root _ Q.one_mem_P
    obtain ⟨v, -, hv⟩ := hF _ (ar_iff.mp <| hN.ar (R := fun x ↦ ∃ r ∈ Q.P,
      ZFSet.pair r Q.one ∈ Q.le ∧ ZFSet.pair r x ∈ T) (by bdef hne) fun _ ↦ Iff.rfl)
        (hfull.table.positive (preord_poset Q) Q.one_mem_P ⟨r, hr.mem_left, hr, h2⟩)
    exact ⟨v, htree hG T ▸ hv⟩
  · rw [h p hpP] at hm
    exact htree hG T ▸ hm

/-- **One-step preservation.** Suppose that the conditions are partial functions with a requirement
on each row of `A`, ordered by inclusion. Then the forcing preserves the lines, for submodels which
contain a parameter for `A`. The requirements need not be parameters. -/
theorem preservesLines_of_rowCoding {Q : ForcingPoset M.carrier}
    {W : ZFSet.{u} → ZFSet.{u} → Prop} (S : RowCoding M.carrier B A e Q.P W)
    (hle : ∀ a ∈ Q.P, ∀ b ∈ Q.P, Q.Le a b ↔ a ⊆ b) (hone : Q.one = rndBinSeqs)
    (hX : ∀ θ N, ArithModel M.carrier θ N → X ∈ N → A ∈ N ∧ e ∈ N ∧ rndBinSeqs.{u} ∈ N) :
    PreservesLines M.carrier Q C Ω B X := by
  intro θ N ℓ h hpow hPN hl hC hΩ hBN hXN hℓ hF p hp hpP T hT w hTt hm
  obtain ⟨hAN, heN, hr⟩ := hX θ N h hXN
  have hP : Params N Q.P A e := ⟨hPN, hAN, heN, hr, fun r hr ↦ S.sub_one hr⟩
  have hmod := h.model
  have hne := h.nonempty
  obtain ⟨g, H, hH, hs⟩ := exists_start h hP hle hl hp hpP hT hTt hm
  obtain ⟨τ, hτ, D, U, l, htask, hτi, hall⟩ := exists_tasks hle h hPN hl hC hΩ
  obtain ⟨r, v, K, a, G₀, E, hr0, hv0, hK0, hst, hnext, q, hq, hlim⟩ :=
    exists_run S hle h hP hBN hC hΩ hℓ hF hτ htask hτi hs hH
  have R : Run M.carrier C Ω Q.P Q.le A e N ℓ D U l r v K a G₀ E q := ⟨htask, hst, hnext, hq, hlim⟩
  have t₀ := htask 0
  have hqP : q ∈ Q.P := R.limit_mem S h hℓ fun i hi hi1 ↦ by
    obtain ⟨n, -, -, hn⟩ := hall _ _ i ⟨t₀.memD, t₀.dense, t₀.memT, t₀.table, t₀.root, hi, hi1⟩
    exact ⟨n, hn⟩
  have hqp : q ⊆ p := hr0 ▸ R.sub 0
  refine ⟨q, (hle q hqP p hpP).mpr hqp, ⟨hqP, fun D' hD' hsub hdense s hs ↦ ?_⟩,
    fun G hG hqG ↦ ⟨?_, R.meets_start hG hqG S hle hv0 hK0⟩⟩
  · have hsP := hs.mem_left
    have hsq := (hle s hsP q hqP).mp hs
    let D₁ := ZFSet.sep (fun s ↦ ∃ d ∈ D', ∀ z ∈ s, z ∈ d) Q.P
    have hD₁ : D₁ ∈ N := sep_mem_model hmod hPN (by bdef hne)
    obtain ⟨n, hn, -, -⟩ := hall D₁ _ _ ⟨hD₁, ⟨ZFSet.sep_subset, fun r hr s hs hsr ↦ by
      obtain ⟨-, d, hd, h1⟩ := ZFSet.mem_sep.mp hr
      exact ZFSet.mem_sep.mpr ⟨hs, d, hd, fun z hz ↦ h1 z (hsr hz)⟩, fun r hr _ ↦ by
        obtain ⟨d, hd, hdr⟩ := hdense r hr
        exact ⟨d, ZFSet.mem_sep.mpr ⟨hsub hd, d, hd, fun _ h ↦ h⟩, (hle d (hsub hd) r hr).mp hdr⟩⟩,
          t₀.memT, t₀.table, t₀.root, t₀.meml, t₀.index⟩
    obtain ⟨d, hd, hdN, s', hs', hss, hsd⟩ := R.generic S h hP ⟨n, hn⟩ hsP hsq
    obtain ⟨-, d', hd', h1⟩ := ZFSet.mem_sep.mp hd
    obtain ⟨d', hd'N, h2⟩ := hmod.pick (sep_mem_model hmod hD' (R := fun x ↦ ∀ z ∈ d, z ∈ x)
      (by bdef hne)) ⟨d', ZFSet.mem_sep.mpr ⟨hd', h1⟩⟩
    obtain ⟨hd', h2⟩ := ZFSet.mem_sep.mp h2
    exact ⟨d', ZFSet.mem_inter.mpr ⟨hd', hd'N⟩, s', hs', (hle s' hs' s hsP).mpr hss,
      (hle s' hs' d' (hsub hd')).mpr fun z hz ↦ h2 z (hsd hz)⟩
  · refine fast_of_tables h hpow hPN hl (hone ▸ hr) hC hΩ hG fun T hT hfull ↦ ?_
    obtain ⟨n, -, rfl, -⟩ := hall _ T _ ⟨t₀.memD, t₀.dense, hT, hone ▸ hfull.table, fun s hs ↦ by
      obtain ⟨s', h1, h2⟩ := hfull.root s hs
      exact ⟨s', h1.mem_left, (hle s' h1.mem_left s hs).mp h1, h2⟩, t₀.meml, t₀.index⟩
    exact R.meets_task hG hqG S hle n

/-- **One-step preservation.** The forcing which codes a set by a tower preserves the lines, for
submodels which contain a parameter for the tower. The coded set need not be a parameter. -/
theorem preservesLines_codePoset {hB : B ∈ M.carrier} {hA : A ∈ M.carrier} {he : e ∈ M.carrier}
    {hY : Y ∈ M.carrier} (hX : ∀ θ N, ArithModel M.carrier θ N → X ∈ N →
      A ∈ N ∧ e ∈ N ∧ rndBinSeqs.{u} ∈ N) :
    PreservesLines M.carrier (codePoset M.carrier aleph1In_mem hB hA he hY) C Ω B X := by
  by_cases hset : IsCode e ∧ IsTower M.carrier (aleph1In M.carrier) B A
  · exact preservesLines_of_rowCoding (Setting.coding ⟨hB, hA, he, hY, hset.1, hset.2⟩)
      (fun a ha b hb ↦ codePoset_le.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨ha, hb, h⟩⟩) rfl hX
  · exact preservesLines_of_single (fun p hp ↦ (mem_codeP.mp hp).2.resolve_right fun h ↦ hset h.1)
      C Ω B X

end TopologyByExample.Forcing.PartitionQSet
