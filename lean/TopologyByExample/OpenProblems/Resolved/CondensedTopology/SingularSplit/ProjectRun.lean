/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ProjectAttempts
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Sequence.Append
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Compact sets outside the model give a run

Finitely many ranked sets of reals, which need not belong to the model, have finite
approximations at every level. At level `n` we list in each cylinder of length `n` the point of
least index, exactly if it belongs to the model, and by its first `n` digits otherwise. These
approximations form a run of the system of approximations.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project

open Forcing Forcing.TransitiveModel Forcing.FSFrame Filter SplitModel.TraceFamily

variable {V : Set ZFSet.{u}} [TransitiveModel V] {x y s : ZFSet.{u}}

theorem agree_restrict (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x) (n : ℕ) :
    Agree (zfNat n) (restrict x (zfNat n)) x := fun _ hk ↦
  apply_restrict (isFunction_of_isFunc hx)
    (dom_eq_of_isFunc hx ▸ isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hk) hk

theorem real_not_node (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x) : x ∉ rndBinSeqs := fun h ↦ by
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.1 h
  have he : n = ZFSet.omega := (dom_eq_of_isFunc hf).symm.trans (dom_eq_of_isFunc hx)
  exact ZFSet.mem_irrefl _ (he ▸ hn)

/-- Ranked sets of reals which fit the data: points of the model are allowed, forbidden nodes are
avoided and all requirements are met. -/
structure Fits (D : Data V) (K : ZFSet.{u} → ZFSet.{u}) (idx : ZFSet.{u} → ZFSet.{u} → ℕ)
    (ρ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) : Prop where
  fin : {j | j ∈ D.J}.Finite
  real : ∀ j ∈ D.J, ∀ x ∈ K j, ZFSet.IsFunc ZFSet.omega (zfNat 2) x
  rank : ∀ j ∈ D.J, Ranking (K j) (idx j) (ρ j) D.δ
  old : ∀ j ∈ D.J, ∀ x ∈ K j, x ∈ V → ZFSet.pair j x ∈ D.O
  safe : ∀ j ∈ D.J, ∀ x ∈ K j, ∀ s, ZFSet.pair j s ∈ D.U → ¬ s ⊆ x
  meets : ∀ n ∈ D.N, ∃ j ∈ D.J, ∃ x ∈ K j, ∃ s ∈ rndBinSeqs,
    ZFSet.pair n (ZFSet.pair j s) ∈ D.W ∧ s ⊆ x

namespace Fits

variable {D : Data V} {K : ZFSet.{u} → ZFSet.{u}} {idx : ZFSet.{u} → ZFSet.{u} → ℕ}
  {ρ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}} {c : ZFSet.{u} → ℕ} {j i z : ZFSet.{u}} {m n : ℕ}

open Classical in
/-- The known part of a point at a given level. -/
def known (V : Set ZFSet.{u}) (n : ℕ) (x : ZFSet.{u}) : ZFSet.{u} :=
  if x ∈ V then x else restrict x (zfNat n)

/-- The entry belonging to a point. -/
def item (V : Set ZFSet.{u}) (c : ZFSet.{u} → ℕ) (idx : ZFSet.{u} → ZFSet.{u} → ℕ)
    (ρ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (n : ℕ) (j x : ZFSet.{u}) : ZFSet.{u} :=
  entry (zfNat (Nat.pair (c j) (idx j x))) j (ρ j x) (known V n x)

/-- A point of least index in its cylinder. -/
def Top (K : ZFSet.{u} → ZFSet.{u}) (idx : ZFSet.{u} → ZFSet.{u} → ℕ) (n : ℕ)
    (j x : ZFSet.{u}) : Prop :=
  x ∈ K j ∧ ∀ z ∈ K j, Agree (zfNat n) x z → idx j x ≤ idx j z

omit [TransitiveModel V] in
theorem known_subset : known V n x ⊆ x := by
  unfold known
  split_ifs
  exacts [fun _ h ↦ h, fun _ h ↦ (mem_restrict.1 h).1]

omit [TransitiveModel V] in
theorem agree_known (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x) :
    Agree (zfNat n) (known V n x) x := by
  unfold known
  split_ifs
  exacts [fun _ _ ↦ rfl, agree_restrict hx n]

omit [TransitiveModel V] in
theorem known_mono (h : m ≤ n) : known V m x ⊆ known V n x := by
  unfold known
  split_ifs
  · exact fun _ h ↦ h
  intro z hz
  obtain ⟨hz, k, hk, b, rfl⟩ := mem_restrict.1 hz
  exact pair_mem_restrict.2 ⟨hz, zfNat_subset_iff.2 h hk⟩

omit [TransitiveModel V] in
theorem known_node (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x) :
    known V n x ∈ rndBinSeqs ↔ x ∉ V := by
  unfold known
  split_ifs with h
  · exact ⟨fun h' ↦ (real_not_node hx h').elim, fun h' ↦ (h' h).elim⟩
  exact ⟨fun _ ↦ h, fun _ ↦ restrict_mem_rndBinSeqs_of_cantor hx n⟩

theorem Top.mono (h : Top K idx m j x) (hmn : m ≤ n) : Top K idx n j x :=
  ⟨h.1, fun z hz ha ↦ h.2 z hz (ha.of_le hmn)⟩

omit [TransitiveModel V] in
theorem eventually_known (hs : s ∈ rndBinSeqs) (hsx : s ⊆ x) :
    ∀ᶠ n : ℕ in atTop, s ⊆ known V n x := by
  by_cases h : x ∈ V
  · exact Eventually.of_forall fun n ↦ by simpa [known, h] using hsx
  simpa [known, h] using extend_prefix hs hsx

variable (h : Fits D K idx ρ)
include h

/-- Every point is eventually a point of least index. -/
theorem eventually_top (hj : j ∈ D.J) (hx : x ∈ K j) : ∀ᶠ n : ℕ in atTop, Top K idx n j x := by
  obtain ⟨-, m, hm⟩ := (h.rank j hj).limit (h.real j hj) (h.real j hj x hx)
    fun n ↦ ⟨x, hx, fun _ _ ↦ rfl⟩
  exact eventually_atTop.2 ⟨m, fun n hn ↦ ⟨hx, hm n hn⟩⟩

/-- Two points of least index in the same cylinder are equal. -/
theorem top_unique (hj : j ∈ D.J) (hx : Top K idx n j x) (hy : Top K idx n j y)
    (ha : Agree (zfNat n) x y) : x = y :=
  (h.rank j hj).inj _ hx.1 _ hy.1 ((hx.2 y hy.1 ha).antisymm (hy.2 x hx.1 ha.symm))

/-- There are finitely many points of least index at each level. -/
theorem finite_top (hj : j ∈ D.J) : {x | Top K idx n j x}.Finite := by
  refine Set.Finite.of_injOn (f := fun x ↦ restrict x (zfNat n))
    (t := {s | s ∈ rndBinSeqs.{u} ∧ dom s ⊆ zfNat n}) (fun x hx ↦ ?_) (fun x hx y hy he ↦ ?_)
    (BinarySequence.finite_level n)
  · exact ⟨restrict_mem_rndBinSeqs_of_cantor (h.real j hj x hx.1) n,
      fun _ h ↦ (ZFSet.mem_inter.1 (dom_restrict ▸ h)).2⟩
  have h1 := h.real j hj x hx.1
  have h2 := h.real j hj y hy.1
  refine h.top_unique hj hx hy ((restrict_subset_iff h1 h2).1 ?_)
  rw [show restrict x (zfNat n) = restrict y (zfNat n) from he]
  exact fun _ h ↦ (mem_restrict.1 h).1

/-- The finite set of entries at a level. -/
theorem exists_entries (c : ZFSet.{u} → ℕ) (n : ℕ) : ∃ f ∈ finSubsetsIn V D.box,
    ∀ z, z ∈ f ↔ ∃ j ∈ D.J, ∃ x, Top K idx n j x ∧ z = item V c idx ρ n j x := by
  obtain ⟨f, hf, hm⟩ := exists_mem_finSubsetsIn (M := V) D.box_mem
    (S := ⋃ j ∈ {j | j ∈ D.J}, item V c idx ρ n j '' {x | Top K idx n j x})
    (h.fin.biUnion fun j hj ↦ (h.finite_top hj).image _) fun z hz ↦ by
      obtain ⟨j, hj, x, hx, rfl⟩ := Set.mem_iUnion₂.1 hz
      have hr := h.real j hj x hx.1
      refine ZFSet.pair_mem_prod.2 ⟨zfNat_mem_omega _, ZFSet.pair_mem_prod.2
        ⟨ZFSet.pair_mem_prod.2 ⟨hj, (h.rank j hj).mem x hx.1⟩, ZFSet.mem_union.2 ?_⟩⟩
      by_cases hv : x ∈ V
      · refine Or.inr ?_
        rw [known, ite_eq_left hv]
        exact mem_cantorRealsIn.2 ⟨hv, hr⟩
      exact Or.inl ((known_node hr).2 hv)
  refine ⟨f, hf, fun z ↦ (hm z).trans ?_⟩
  simp only [Set.mem_iUnion, Set.mem_image, Set.mem_ofPred_eq, exists_prop, eq_comm (a := z)]

/-- **Compact sets outside the model give a run.** -/
theorem exists_run : ∃ g, D.attempts.Run g := by
  classical
  obtain ⟨c, hc⟩ : ∃ c : ZFSet.{u} → ℕ, ∀ i ∈ D.J, ∀ j ∈ D.J, c i = c j → i = j := by
    obtain ⟨c, hc⟩ := Set.countable_iff_exists_injOn.1 h.fin.countable
    exact ⟨c, fun i hi j hj he ↦ hc hi hj he⟩
  choose f hf hfm using h.exists_entries c
  let σ (n : ℕ) := ZFSet.pair (zfNat n) (f n)
  have hname {m n : ℕ} {i j x y} (hi : i ∈ D.J) (hj : j ∈ D.J) (hx : x ∈ K i) (hy : y ∈ K j)
      (he : ent (item V c idx ρ m i x) = ent (item V c idx ρ n j y)) : i = j ∧ x = y := by
    simp only [item, ent_entry] at he
    obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.1 (zfNat_injective he)
    obtain rfl := hc i hi j hj h1
    exact ⟨rfl, (h.rank i hi).inj _ hx _ hy h2⟩
  have hsub (n : ℕ) : σ n ∈ D.attempts.T := by
    refine D.mem_conditions.2 ⟨zfNat_mem_omega n, hf n, fun z hz ↦ ?_, fun z hz s hs hU hsz ↦ ?_,
      fun z hz w hw he ↦ ?_⟩
    · obtain ⟨j, hj, x, hx, rfl⟩ := (hfm n z).1 hz
      have hr := h.real j hj x hx.1
      simp only [item, pnt_entry, crd_entry]
      by_cases hv : x ∈ V
      · refine Or.inr ?_
        rw [known, ite_eq_left hv]
        exact h.old j hj x hx.1 hv
      refine Or.inl ⟨(known_node hr).2 hv, ?_⟩
      rw [known, ite_eq_right hv]
      exact dom_eq_of_isFunc (isFunc_restrict_of_subset hr
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n)))
    · obtain ⟨j, hj, x, hx, rfl⟩ := (hfm n z).1 hz
      simp only [item, pnt_entry, crd_entry] at hU hsz
      exact h.safe j hj x hx.1 s hU fun _ h' ↦ known_subset (hsz h')
    obtain ⟨j, hj, x, hx, rfl⟩ := (hfm n z).1 hz
    obtain ⟨i, hi, y, hy, rfl⟩ := (hfm n w).1 hw
    rcases he with he | ⟨he, ha⟩
    · obtain ⟨rfl, rfl⟩ := hname hj hi hx.1 hy.1 he
      rfl
    simp only [item, pnt_entry, crd_entry] at he ha
    subst he
    rw [h.top_unique hj hx hy ((agree_known (h.real j hj x hx.1)).symm.trans
      (ha.trans (agree_known (h.real j hj y hy.1))))]
  have hle {m n : ℕ} (hmn : m ≤ n) : Data.Stronger (σ n) (σ m) := by
    simp only [Data.Stronger, σ, pairFst_pair, pairSnd_pair]
    refine ⟨zfNat_subset_iff.2 hmn, fun z hz ↦ ?_, fun w hw ↦ ?_⟩
    · obtain ⟨j, hj, x, hx, rfl⟩ := (hfm m z).1 hz
      refine ⟨_, (hfm n _).2 ⟨j, hj, x, hx.mono hmn, rfl⟩, ?_⟩
      simp only [Data.Extends, item, ent_entry, crd_entry, rnk_entry, pnt_entry,
        known_node (h.real j hj x hx.1), imp_self, and_true, true_and]
      exact known_mono hmn
    obtain ⟨j, hj, x, hx, rfl⟩ := (hfm n w).1 hw
    obtain ⟨y, hy, hxy, hl⟩ := exists_top (x := x) (n := m) (idx j) ⟨x, hx.1, fun _ _ ↦ rfl⟩
    refine ⟨_, (hfm m _).2 ⟨j, hj, y, ⟨hy, hl⟩, rfl⟩, ?_⟩
    simp only [Data.Under, item, ent_entry, crd_entry, rnk_entry, pnt_entry, true_and]
    by_cases he : x = y
    · exact Or.inl (by rw [he])
    refine Or.inr ⟨(h.rank j hj).drop m y hy x hx.1 hxy.symm hl he, ?_⟩
    have h1 := (agree_known (V := V) (n := n) (h.real j hj x hx.1)).of_le hmn
    exact (agree_known (h.real j hj y hy)).trans (hxy.symm.trans h1.symm)
  have hev {j x p} (hj : j ∈ D.J) (hx : x ∈ K j) (hp : p ∈ x) (m₀ : ℕ) :
      ∃ m ≥ m₀, item V c idx ρ m j x ∈ f m ∧ p ∈ known V m x := by
    obtain ⟨k, hk, b, hb, rfl⟩ := ZFSet.mem_prod.1 ((h.real j hj x hx).1 hp)
    obtain ⟨k, rfl⟩ := mem_omega_iff.1 hk
    obtain ⟨m, h1, h2⟩ := ((h.eventually_top hj hx).and
      (eventually_ge_atTop (max m₀ (k + 1)))).exists
    refine ⟨m, (le_max_left _ _).trans h2, (hfm m _).2 ⟨j, hj, x, h1, rfl⟩, ?_⟩
    unfold known
    split_ifs
    · exact hp
    exact pair_mem_restrict.2 ⟨hp, zfNat_mem_iff.2 ((le_max_right m₀ _).trans h2)⟩
  refine ⟨Set.range σ, ?_, ?_, ?_, ?_, ?_⟩
  · rintro - ⟨n, rfl⟩
    exact hsub n
  · rintro - ⟨m, rfl⟩ - ⟨n, rfl⟩
    exact ⟨_, ⟨max m n, rfl⟩, hle (le_max_left _ _), hle (le_max_right _ _)⟩
  · intro r hr
    obtain ⟨r, rfl⟩ := mem_omega_iff.1 hr
    by_cases hN : zfNat r ∈ D.N
    · obtain ⟨j, hj, x, hx, s, hs, hW, hsx⟩ := h.meets _ hN
      obtain ⟨n, ⟨h1, h2⟩, h3⟩ := (((h.eventually_top hj hx).and
        (eventually_known (V := V) hs hsx)).and (eventually_ge_atTop r)).exists
      refine ⟨_, ⟨n, rfl⟩, ?_⟩
      simp only [Data.attempts, σ, pairFst_pair, pairSnd_pair]
      refine ⟨zfNat_subset_iff.2 h3, fun _ ↦ ⟨_, (hfm n _).2 ⟨j, hj, x, h1, rfl⟩, s, hs, ?_⟩⟩
      simpa only [item, crd_entry, pnt_entry] using ⟨hW, h2⟩
    refine ⟨_, ⟨r, rfl⟩, ?_⟩
    simp only [Data.attempts, σ, pairFst_pair, pairSnd_pair]
    exact ⟨fun _ h ↦ h, fun h ↦ (hN h).elim⟩
  · rintro - ⟨m, rfl⟩ e he ⟨z, hz, rfl, hzf⟩ k hk
    simp only [σ, pairSnd_pair] at hz
    obtain ⟨j, hj, x, hx, rfl⟩ := (hfm m z).1 hz
    have hr := h.real j hj x hx.1
    obtain ⟨n, hn, h1, h2⟩ := hev hj hx.1 (pair_apply_mem_of_isFunc hr hk) m
    refine ⟨_, apply_mem_codomain hr hk, _, ⟨n, rfl⟩, _,
      by simpa [σ, pairSnd_pair] using h1, ?_, ?_⟩
    · simp only [item, ent_entry]
    simpa only [item, pnt_entry] using h2
  rintro - ⟨m, rfl⟩ e he ⟨z, hz, rfl, hzf⟩ hmem
  simp only [σ, pairSnd_pair] at hz
  obtain ⟨j, hj, x, hx, rfl⟩ := (hfm m z).1 hz
  have hr := h.real j hj x hx.1
  simp only [item, pnt_entry, known_node hr] at hzf
  refine hzf ?_
  convert hmem using 1
  ext p
  rw [Attempts.value, ZFSet.mem_sep]
  constructor
  · intro hp
    obtain ⟨n, hn, h1, h2⟩ := hev hj hx.1 hp 0
    refine ⟨hr.1 hp, _, ⟨n, rfl⟩, _, by simpa [σ, pairSnd_pair] using h1, ?_, ?_⟩
    · simp only [item, ent_entry]
    simpa only [item, pnt_entry] using h2
  rintro ⟨-, -, ⟨n, rfl⟩, w, hw, hwe, hp⟩
  simp only [σ, pairSnd_pair] at hw
  obtain ⟨i, hi, y, hy, rfl⟩ := (hfm n w).1 hw
  obtain ⟨rfl, rfl⟩ := hname hi hj hy.1 hx.1 hwe
  simp only [item, pnt_entry] at hp
  exact known_subset hp

end Fits

assert_standard_axioms Fits.exists_run

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project
