/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.ProfilesMultiPart02
import TopologyByExample.OpenProblems.Resolved.BooleanSupportTightness
import Mathlib.Data.List.OfFn
import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# Compacta whose density exceeds cellularity times tightness

Take an infinite alphabet of size κ ≥ 𝔠 with κ < κ^ℵ₀. A point is a set of sequences
using at most n + 1 letters at coordinate n. Each point contains at most 𝔠 sequences,
while the points of a dense family must together contain every sequence.

To bound cellularity, record the lengths and the finite sets of prefixes of the positive
requirements in basic open sets. For sufficiently long prefixes, two basic open sets with
the same record intersect. Their positive requirements can be combined since the early
projections agree, and the later bounds exceed the total number of requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Cardinal Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.CompactNarrowSupports

private theorem alphabet : ∃ α : Type, 𝔠 ≤ #α ∧ #α < #(ℕ → α) := by
  let f (n : ℕ) : Cardinal.{0} := beth n
  let κ := ⨆ n, f n
  have hκ : 𝔠 ≤ κ := by
    have h : f 1 = 𝔠 := by
      unfold f
      rw [Nat.cast_one, ← zero_add (1 : Ordinal), beth_add_one, beth_zero,
        two_power_aleph0]
    exact h.ge.trans (le_ciSup (f := f) bddAbove_of_small 1)
  refine ⟨κ.out, ?_, ?_⟩
  · rwa [mk_out]
  rw [mk_arrow, lift_id, lift_id, mk_nat, mk_out]
  have hk := aleph0_lt_continuum.le.trans hκ
  have hc : κ.ord.cof ≤ ℵ₀ := by
    by_contra! ht
    have hlt (n : ℕ) : f n < κ := by
      apply lt_of_lt_of_le _ (le_ciSup (f := f) bddAbove_of_small (n + 1))
      exact beth_strictMono (by exact_mod_cast Nat.lt_succ_self n)
    exact lt_irrefl κ (iSup_lt_of_lt_cof_ord (by rwa [mk_nat]) hlt)
  exact (lt_power_cof_ord hk).trans_le
    (power_le_power_left (aleph0_pos.trans_le hk).ne' hc)

variable {α : Type}

private def allowed (S : Set (ℕ → α)) : Prop :=
  ∀ (n : ℕ) (F : Finset α), (∀ a ∈ F, ∃ x ∈ S, x n = a) → F.card ≤ n + 1

private def space (α : Type) : Set ((ℕ → α) → Bool) :=
  {u | allowed {x | u x = true}}

private theorem compact : IsCompact (space α) := by
  apply IsClosed.isCompact
  apply isClosed_of_closure_subset
  intro u hu n F hF
  let V (a : α) := ⋃ x : ℕ → α, ⋃ (_ : x n = a), {v : (ℕ → α) → Bool | v x = true}
  have ho (a : α) : IsOpen (V a) := by
    refine isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ ?_
    exact (isOpen_discrete ({true} : Set Bool)).preimage
      (show Continuous (fun v : (ℕ → α) → Bool ↦ v x) from continuous_apply x)
  have hm : u ∈ ⋂ a ∈ F, V a := by
    apply mem_iInter₂.mpr
    intro a ha
    obtain ⟨x, hx, he⟩ := hF a ha
    exact mem_iUnion₂.mpr ⟨x, he, hx⟩
  obtain ⟨v, hv, h⟩ := mem_closure_iff.mp hu _ (F.finite_toSet.isOpen_biInter fun a _ ↦ ho a) hm
  apply h n F
  intro a ha
  obtain ⟨x, he, hx⟩ := mem_iUnion₂.mp (mem_iInter₂.mp hv a ha)
  exact ⟨x, hx, he⟩

private theorem support_bound (u : (ℕ → α) → Bool) (hu : u ∈ space α) :
    #{x | u x = true} ≤ 𝔠 := by
  let P (n : ℕ) := {a : α | ∃ x, u x = true ∧ x n = a}
  have hf (n : ℕ) : (P n).Finite := by
    by_contra h
    obtain ⟨F, hs, he⟩ := Set.Infinite.exists_subset_card_eq h (n + 2)
    have := hu n F (fun _ ha ↦ hs ha)
    omega
  choose f hf' using fun n ↦ @Countable.exists_injective_nat (P n) (hf n).countable.to_subtype
  let code (x : {x | u x = true}) (n : ℕ) := f n ⟨x.val n, x.val, x.property, rfl⟩
  have hi : Injective code := by
    intro x y h
    exact Subtype.ext (funext fun n ↦ congrArg Subtype.val (hf' n (congrFun h n)))
  apply (mk_le_of_injective hi).trans
  rw [mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]

open Classical in
private noncomputable def indicator (F : Finset (ℕ → α)) : (ℕ → α) → Bool := fun x ↦ decide (x ∈ F)

private theorem mem_indicator {F : Finset (ℕ → α)} (h : allowed (F : Set (ℕ → α))) :
    indicator F ∈ space α := by
  classical
  change allowed {x | indicator F x = true}
  simpa only [indicator, decide_eq_true_eq, Finset.setOfPred_mem] using h

private theorem density (hα : 𝔠 ≤ #α) (hlarge : #α < #(ℕ → α)) :
    #α < topDensity (space α) := by
  classical
  obtain ⟨D, hd, he⟩ : ∃ D : Set (space α), Dense D ∧ #D = topDensity (space α) :=
    csInf_mem (s := {κ : Cardinal.{0} | ∃ D : Set (space α), Dense D ∧ #D = κ})
      ⟨_, univ, dense_univ, rfl⟩
  let S (u : D) := {x | u.val.val x = true}
  have hc : (⋃ u, S u) = Set.univ := by
    apply eq_univ_of_forall
    intro x
    have hs : indicator {x} ∈ space α := by
      apply mem_indicator
      intro n F hF
      have hsub : F ⊆ {x n} := by
        intro a ha
        obtain ⟨y, hy, rfl⟩ := hF a ha
        rw [Finset.mem_coe, Finset.mem_singleton] at hy
        simp [hy]
      exact (Finset.card_le_card hsub).trans (by simp)
    have ho : IsOpen {u : space α | u.val x = true} :=
      (isOpen_discrete ({true} : Set Bool)).preimage
        (show Continuous (fun u : space α ↦ u.val x) from
          (continuous_apply x).comp continuous_subtypeVal)
    obtain ⟨u, hud, hu⟩ := hd.exists_mem_open ho ⟨⟨_, hs⟩, by simp [indicator]⟩
    exact mem_iUnion.mpr ⟨⟨u, hud⟩, hu⟩
  by_contra! hle
  apply hlarge.not_ge
  calc
    #(ℕ → α) = #(⋃ u, S u) := by rw [hc, mk_univ]
    _ ≤ #D * ⨆ u, #(S u) := mk_iUnion_le S
    _ ≤ #α * #α := mul_le_mul' (he.le.trans hle)
      (ciSup_le' fun u ↦ (support_bound u.val.val u.val.property).trans hα)
    _ = #α := mul_eq_self (aleph0_lt_continuum.le.trans hα)

private def word (m : ℕ) (x : ℕ → α) : List α := List.ofFn fun i : Fin m ↦ x i

private theorem agree {m n : ℕ} {x y : ℕ → α} (he : word m x = word m y) (hn : n < m) :
    x n = y n :=
  congrFun (List.ofFn_injective he) ⟨n, hn⟩

private theorem separates (I : Finset (ℕ → α)) :
    ∀ᶠ m in atTop, ∀ x ∈ I, ∀ y ∈ I, word m x = word m y → x = y := by
  refine (eventually_all_finset I).mpr fun x _ ↦ (eventually_all_finset I).mpr fun y _ ↦ ?_
  by_cases h : x = y
  · exact Eventually.of_forall fun _ _ ↦ h
  obtain ⟨n, hn⟩ := Function.ne_iff.mp h
  exact (eventually_gt_atTop n).mono fun _ hm he ↦ (hn (agree he hm)).elim

open Classical in
/-- A finite positive condition forcing membership while allowing extensions
which introduce no new prefixes of a prescribed length. -/
private structure Condition (U : Set (space α)) where
  F : Finset (ℕ → α)
  m : ℕ
  bound : 2 * F.card ≤ m
  ok : allowed (F : Set (ℕ → α))
  forces : ∀ G : Finset (ℕ → α), F ⊆ G → G.image (word m) ⊆ F.image (word m) →
    ∀ h : indicator G ∈ space α, (⟨indicator G, h⟩ : space α) ∈ U

private theorem condition_exists {U : Set (space α)} (ho : IsOpen U) (hne : U.Nonempty) :
    Nonempty (Condition U) := by
  classical
  obtain ⟨u, hu⟩ := hne
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨I, W, hw, hs⟩ := isOpen_pi_iff.mp hv u.val hu
  let F := I.filter fun x ↦ u.val x = true
  obtain ⟨m, hsep, hm⟩ := ((separates I).and (eventually_ge_atTop (2 * F.card))).exists
  refine ⟨⟨F, m, hm, ?_, ?_⟩⟩
  · intro n s h
    apply u.property n s
    intro a ha
    obtain ⟨x, hx, rfl⟩ := h a ha
    exact ⟨x, (Finset.mem_filter.mp hx).2, rfl⟩
  intro G hfg hword hg
  apply hs
  intro x hx
  change indicator G x ∈ W x
  suffices indicator G x = u.val x by rw [this]; exact (hw x hx).2
  have hmem : x ∈ G ↔ u.val x = true := by
    constructor
    · intro h
      obtain ⟨y, hy, he⟩ := Finset.mem_image.mp (hword (Finset.mem_image_of_mem _ h))
      obtain ⟨hyi, hyt⟩ := Finset.mem_filter.mp hy
      exact hsep y hyi x hx he ▸ hyt
    exact fun h ↦ hfg (Finset.mem_filter.mpr ⟨hx, h⟩)
  simp [indicator, hmem]

open Classical in
private noncomputable def Condition.record {U : Set (space α)} (p : Condition U) :
    ℕ × Finset (List α) := (p.m, p.F.image (word p.m))

open Classical in
private theorem union_allowed {U V : Set (space α)} (p : Condition U) (q : Condition V)
    (he : p.record = q.record) : allowed ((p.F ∪ q.F : Finset (ℕ → α)) : Set (ℕ → α)) := by
  classical
  have hm : p.m = q.m := congrArg Prod.fst he
  have hw : p.F.image (word p.m) = q.F.image (word p.m) := by
    rw [hm]
    have h : p.F.image (word p.m) = q.F.image (word q.m) := congrArg Prod.snd he
    rwa [hm] at h
  intro n F hF
  by_cases hn : n < p.m
  · apply p.ok n F
    intro a ha
    obtain ⟨x, hx, rfl⟩ := hF a ha
    rcases Finset.mem_union.mp hx with h | h
    · exact ⟨x, h, rfl⟩
    obtain ⟨y, hy, hey⟩ := Finset.mem_image.mp
      (hw.symm ▸ Finset.mem_image_of_mem (word p.m) h : word p.m x ∈ p.F.image (word p.m))
    exact ⟨y, hy, agree hey hn⟩
  have hsub : F ⊆ (p.F ∪ q.F).image (fun x ↦ x n) := fun a ha ↦ by
    obtain ⟨x, hx, rfl⟩ := hF a ha
    exact Finset.mem_image_of_mem _ hx
  apply (Finset.card_le_card hsub).trans
  apply Finset.card_image_le.trans
  apply (Finset.card_union_le _ _).trans
  have := p.bound
  have := q.bound
  omega

private theorem intersect {U V : Set (space α)} (p : Condition U) (q : Condition V)
    (he : p.record = q.record) : (U ∩ V).Nonempty := by
  classical
  have hm : p.m = q.m := congrArg Prod.fst he
  have hw : p.F.image (word p.m) = q.F.image (word q.m) := congrArg Prod.snd he
  let G := p.F ∪ q.F
  have hG : indicator G ∈ space α := mem_indicator (union_allowed p q he)
  refine ⟨⟨_, hG⟩, p.forces G Finset.subset_union_left ?_ hG,
    q.forces G Finset.subset_union_right ?_ hG⟩
  · rw [hm] at hw ⊢
    simp [G, Finset.image_union, hw]
  rw [hm] at hw
  simp [G, Finset.image_union, hw]

private theorem cell [Infinite α] : topCellularity (space α) ≤ #α := by
  apply csSup_le'
  rintro _ ⟨U, ho, hd, rfl⟩
  let p (u : U) := Classical.choice (condition_exists (ho _ u.property).1 (ho _ u.property).2)
  have hi : Injective (fun u ↦ (p u).record) := by
    intro u v he
    by_contra hne
    obtain ⟨x, hx, hy⟩ := intersect (p u) (p v) he
    exact Set.disjoint_left.mp (hd u.property v.property (fun h ↦ hne (Subtype.ext h))) hx hy
  apply (mk_le_of_injective hi).trans
  rw [mk_prod, lift_id, lift_id, mk_nat, mk_finset_of_infinite, mk_list_eq_mk]
  exact (mul_le_mul' (aleph0_le_mk α) le_rfl).trans (mul_eq_self (aleph0_le_mk α)).le

/-- TBE-OP-0212. The compactum gives the strict product inequality in ZFC.
The established equivalence normalizes cellularity and tightness to the same cardinal. -/
public theorem op0212 :
    PearlTopologyProceedings1.PearlA06CompactCellularityTightnessLtDensityZfc := by
  obtain ⟨α, hc, hlarge⟩ := alphabet
  have hα := aleph0_lt_continuum.le.trans hc
  have : Infinite α := aleph0_le_mk_iff.mp hα
  have : CompactSpace (space α) := isCompact_iff_compactSpace.mp compact
  have ht : topTightness (space α) ≤ #α :=
    BooleanSupportTightness.bound _ hα fun u hu ↦ (support_bound u hu).trans hc
  apply Solutions.AgyProfilesEquiv7.op1680_iff_op0212.mp
  refine ⟨space α, inferInstance, inferInstance, inferInstance, ?_⟩
  exact lt_of_le_of_lt ((mul_le_mul' cell ht).trans (mul_eq_self hα).le) (density hc hlarge)

end TopologyByExample.OpenProblems.Resolved.CompactNarrowSupports
