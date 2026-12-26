/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.Theorems.TinyBundle002
import TopologyByExample.OpenProblems.Resolved.GroupableFamily

/-!
# Groupable large covers and the principle `U_fin(𝒪, Ω)`

Tsaban asks whether a set `X` of real numbers satisfies `U_fin(𝒪, Ω)` if and only if every countable
large open cover of `X` is `ω`-groupable. We show that the continuum hypothesis implies a negative
answer. The set `X` is the image of the dominating family of `GroupableFamily` under an
embedding of the Baire space in the real line. Its countable large covers are `ω`-groupable. As the
family is dominating, `X` does not satisfy `U_fin(𝒪, Ω)`; it is not even a Menger space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.GroupableCovers

open FastBranches SelectionPrinciples Opit2Ch01To17
open PiNat (res)

/-! ### Groupings by intervals -/

section Intervals

variable {X : Type} {u : ℕ → Set X}

private theorem grouping (hu : Function.Injective u) {b : ℕ → ℕ} (hb : StrictMono b)
    (hb0 : b 0 = 0) : ∃ F : ℕ → Finset (Set X), (∀ n, ∀ U ∈ F n, U ∈ range u) ∧
      Pairwise (fun m n ↦ Disjoint (F m) (F n)) ∧ (⋃ n, (F n : Set (Set X))) = range u ∧
      ∀ n, (⋃ U ∈ F n, U) = ⋃ k ∈ Ico (b n) (b (n + 1)), u k := by
  classical
  have h1 : ∀ m n, m < n → ∀ k ∈ Ico (b m) (b (m + 1)), k ∉ Ico (b n) (b (n + 1)) :=
    fun m n hmn k hk hk' ↦
      not_le.2 hk.2 ((hb.monotone (Nat.succ_le_of_lt hmn)).trans hk'.1)
  refine ⟨fun n ↦ (Finset.Ico (b n) (b (n + 1))).image u, fun n U hU ↦ ?_, fun m n hmn ↦ ?_, ?_,
    fun n ↦ ?_⟩
  · obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 hU
    exact mem_range_self k
  · refine Finset.disjoint_left.2 fun U hU hU' ↦ ?_
    obtain ⟨k, hk, rfl⟩ := Finset.mem_image.1 hU
    obtain ⟨l, hl, hlk⟩ := Finset.mem_image.1 hU'
    obtain rfl := hu hlk
    rw [Finset.mem_Ico] at hk hl
    rcases hmn.lt_or_gt with h | h
    · exact h1 m n h _ hk hl
    · exact h1 n m h _ hl hk
  · refine Subset.antisymm (iUnion_subset fun n U hU ↦ ?_) ?_
    · obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hU)
      exact mem_range_self k
    · rintro _ ⟨k, rfl⟩
      have h2 : ∃ n, k < b (n + 1) := ⟨k, Nat.lt_of_succ_le (hb.le_apply)⟩
      classical
      refine mem_iUnion.2 ⟨Nat.find h2, Finset.mem_coe.2 (Finset.mem_image_of_mem u
        (Finset.mem_Ico.2 ⟨?_, Nat.find_spec h2⟩))⟩
      rcases hn : Nat.find h2 with _ | n
      · rw [hb0]
        exact Nat.zero_le _
      · exact not_lt.1 (Nat.find_min h2 (hn ▸ Nat.lt_succ_self n))
  · ext x
    simp

/-- The partition can be changed such that all unions are the whole space, or none. -/
private theorem exists_regrouping {a : ℕ → ℕ} (ha : StrictMono a)
    (hu : ∀ n, u n ≠ univ) : ∃ b : ℕ → ℕ, StrictMono b ∧ b 0 = 0 ∧
      ((∀ n, ⋃ k ∈ Ico (b n) (b (n + 1)), u k = univ) ∨
        (∀ n, ⋃ k ∈ Ico (b n) (b (n + 1)), u k ≠ univ) ∧
          ∃ N, ∀ i ≥ N, ∃ n, b n = a i ∧ b (n + 1) = a (i + 1)) := by
  by_cases h : {i | ⋃ k ∈ Ico (a i) (a (i + 1)), u k = univ}.Infinite
  · let φ := Nat.nth fun i ↦ ⋃ k ∈ Ico (a i) (a (i + 1)), u k = univ
    have hφ : StrictMono φ := Nat.nth_strictMono h
    have hφu (n) : ⋃ k ∈ Ico (a (φ n)) (a (φ n + 1)), u k = univ := Nat.nth_mem_of_infinite h n
    let b : ℕ → ℕ := fun n ↦ if n = 0 then 0 else a (φ n)
    have hbs (n) : b (n + 1) = a (φ (n + 1)) := ite_eq_right (Nat.succ_ne_zero n)
    have hble (n) : b n ≤ a (φ n) := by
      by_cases hn : n = 0
      · exact (ite_eq_left hn).trans_le (Nat.zero_le _)
      · exact (ite_eq_right hn).le
    refine ⟨b, strictMono_nat_of_lt_succ fun n ↦ ?_, rfl, Or.inl fun n ↦ ?_⟩
    · rw [hbs]
      exact (hble n).trans_lt (ha (hφ (Nat.lt_succ_self n)))
    · refine univ_subset_iff.1 ((hφu n).symm.subset.trans (biUnion_subset_biUnion_left ?_))
      refine Ico_subset_Ico (hble n) ?_
      rw [hbs]
      exact ha.monotone (Nat.succ_le_of_lt (hφ (Nat.lt_succ_self n)))
  · obtain ⟨M, hM⟩ := (not_infinite.1 h).bddAbove
    let N := M + 1
    have hN : ∀ i ≥ N, ⋃ k ∈ Ico (a i) (a (i + 1)), u k ≠ univ := fun i hi h1 ↦
      absurd (hM (show i ∈ {i | _} from h1)) (by omega)
    let b : ℕ → ℕ := fun n ↦ if n ≤ a N then n else a (N + (n - a N))
    have hb1 {n} (hn : n ≤ a N) : b n = n := ite_eq_left hn
    have hb2 {n} (hn : a N ≤ n) : b n = a (N + (n - a N)) := by
      rcases hn.eq_or_lt with rfl | hn
      · rw [hb1 le_rfl, Nat.sub_self, Nat.add_zero]
      · exact ite_eq_right (not_le.2 hn)
    have hb3 {n} (hn : a N ≤ n) : b (n + 1) = a (N + (n - a N) + 1) := by
      rw [hb2 (hn.trans (Nat.le_succ n))]
      congr 1
      omega
    refine ⟨b, strictMono_nat_of_lt_succ fun n ↦ ?_, hb1 (Nat.zero_le _), Or.inr ⟨fun n ↦ ?_, N,
      fun i hi ↦ ⟨a N + (i - N), ?_, ?_⟩⟩⟩
    · rcases lt_or_ge n (a N) with hn | hn
      · rw [hb1 hn.le, hb1 hn]
        exact Nat.lt_succ_self n
      · rw [hb2 hn, hb3 hn]
        exact ha (Nat.lt_succ_self _)
    · rcases lt_or_ge n (a N) with hn | hn
      · rw [hb1 hn.le, hb1 hn]
        rw [show Ico n (n + 1) = {n} by ext k; simp only [mem_Ico, mem_singleton_iff]; omega,
          biUnion_singleton]
        exact hu n
      · rw [hb2 hn, hb3 hn]
        exact hN _ (Nat.le_add_right _ _)
    · rw [hb2 (Nat.le_add_right _ _)]
      congr 1
      omega
    · rw [hb3 (Nat.le_add_right _ _)]
      congr 1
      omega

end Intervals

/-! ### The set of reals -/

private theorem through_code {V : Set (ℕ → ℕ)} (hV : IsOpen V) (z : ℕ → ℕ) :
    Through {t | ∀ y n, res y n = t → y ∈ V} z ↔ z ∈ V := by
  refine ⟨fun ⟨n, hn⟩ ↦ hn z n rfl, fun hz ↦ ?_⟩
  obtain ⟨_, ⟨y, n, rfl⟩, hzy, hyV⟩ :=
    (PiNat.isTopologicalBasis_cylinders fun _ : ℕ ↦ ℕ).exists_subset_of_mem_open hz hV
  rw [PiNat.cylinder_eq_res] at hzy hyV
  refine ⟨n, fun y' m h ↦ hyV ?_⟩
  have hm : m = n := by
    have := congrArg List.length h
    rwa [PiNat.res_length, PiNat.res_length] at this
  subst hm
  exact h.trans hzy

section Space

variable (x : OmegaOne → ℕ → ℕ)

/-- The set of real numbers which codes a family in the Baire space. -/
@[expose] noncomputable def carrier : Set ℝ := range fun α ↦ baireReal (x α)

/-- The points of the set. -/
private noncomputable def pt (α : OmegaOne) : carrier x := ⟨baireReal (x α), mem_range_self α⟩

private theorem pt_surjective : Function.Surjective (pt x) := by
  rintro ⟨_, α, rfl⟩
  exact ⟨α, rfl⟩

private theorem exists_code {U : Set (carrier x)} (hU : IsOpen U) :
    ∃ C : Set (List ℕ), ∀ α, Through C (x α) ↔ pt x α ∈ U := by
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hU
  exact ⟨_, fun α ↦ through_code (hO.preimage isEmbedding_baireReal.continuous) (x α)⟩

/-- Every countable large cover is `ω`-groupable. -/
private theorem groupable (hx : ∀ C : ℕ → Set (List ℕ), (∀ α, (indices C (x α)).Infinite) →
      ∃ a : ℕ → ℕ, StrictMono a ∧ a 0 = 0 ∧ ∀ S, (caught C a x S).Infinite)
    {𝒰 : Set (Set (carrier x))} (h𝒰 : 𝒰 ∈ largeCovers (carrier x)) (hc : 𝒰.Countable) :
    ∃ F : ℕ → Finset (Set (carrier x)),
      (∀ n, ∀ U ∈ F n, U ∈ 𝒰) ∧ Pairwise (fun m n ↦ Disjoint (F m) (F n)) ∧
      (⋃ n, (F n : Set (Set (carrier x)))) = 𝒰 ∧
      ((∀ n, (⋃ U ∈ F n, U) = univ) ∨
        range (fun n ↦ ⋃ U ∈ F n, U) ∈ omegaCovers (carrier x)) := by
  classical
  obtain ⟨hcov, hlarge⟩ := h𝒰
  have hinf : 𝒰.Infinite := (hlarge (pt x (Classical.arbitrary _))).mono (sep_subset _ _)
  have := hc.to_subtype
  have := hinf.to_subtype
  obtain ⟨e⟩ := nonempty_equiv_of_countable (α := ℕ) (β := 𝒰)
  let u (n : ℕ) : Set (carrier x) := (e n).val
  have hu : Function.Injective u := Subtype.val_injective.comp e.injective
  have hr : range u = 𝒰 := by
    rw [show u = Subtype.val ∘ e from rfl, e.surjective.range_comp, Subtype.range_val]
  have huo (n) : IsOpen (u n) := hcov.isOpen _ (e n).property
  choose C hC using fun n ↦ exists_code x (huo n)
  obtain ⟨a, ha, -, hS⟩ := hx C fun α h ↦ by
    refine hlarge (pt x α) ((h.image u).subset ?_)
    rintro U ⟨hU, hα⟩
    obtain ⟨n, rfl⟩ := hr.symm.subset hU
    exact ⟨n, (hC n α).2 hα, rfl⟩
  obtain ⟨b, hb, hb0, hbu⟩ := exists_regrouping (u := u) ha fun n h ↦
    hcov.not_univ (h ▸ (e n).property)
  obtain ⟨F, h1, h2, h3, h4⟩ := grouping hu hb hb0
  refine ⟨F, fun n U hU ↦ hr ▸ h1 n U hU, h2, h3.trans hr, ?_⟩
  simp only [h4]
  refine hbu.imp_right fun ⟨hne, N, hN⟩ ↦ ?_
  have hfin (T : Finset (carrier x)) : ∃ U ∈ range fun n ↦ ⋃ k ∈ Ico (b n) (b (n + 1)), u k,
      (T : Set (carrier x)) ⊆ U := by
    obtain ⟨s, hs⟩ := (pt_surjective x).hasRightInverse
    obtain ⟨i, hi, hNi⟩ := (hS (T.image s)).exists_gt N
    obtain ⟨n, hn, hn'⟩ := hN i hNi.le
    refine ⟨_, ⟨n, rfl⟩, fun p hp ↦ ?_⟩
    obtain ⟨k, hk, hkp⟩ := hi (s p) (Finset.mem_image_of_mem s hp)
    rw [hC, hs p] at hkp
    exact mem_iUnion₂.2 ⟨k, by rwa [hn, hn'], hkp⟩
  have hcover : IsCover (range fun n ↦ ⋃ k ∈ Ico (b n) (b (n + 1)), u k) :=
    ⟨range_nonempty _, fun p ↦ by simpa using hfin {p}, fun ⟨n, hn⟩ ↦ hne n hn⟩
  refine ⟨⟨hcover, ?_⟩, ⟨hcover, hfin⟩⟩
  rintro _ ⟨n, rfl⟩
  exact isOpen_biUnion fun k _ ↦ huo k

/-- A dominating family does not satisfy `U_fin(𝒪, Ω)`. -/
private theorem not_selectionUfin (hx : ∀ g : ℕ → ℕ, ∃ α, ∃ N, ∀ n ≥ N, g n ≤ x α n) :
    ¬ SelectionUfin (openCovers (carrier x)) (omegaCovers (carrier x)) := by
  classical
  have hA : {n | ∀ m, ∃ α, m < x α n}.Infinite := by
    intro h
    have h1 : ∀ n, ∃ m, n ∉ {n | ∀ m, ∃ α, m < x α n} → ∀ α, x α n ≤ m := fun n ↦ by
      by_cases hn : n ∈ {n | ∀ m, ∃ α, m < x α n}
      · exact ⟨0, fun h ↦ (h hn).elim⟩
      · simp only [mem_ofPred_eq, not_forall, not_exists, not_lt] at hn
        obtain ⟨m, hm⟩ := hn
        exact ⟨m, fun _ ↦ hm⟩
    choose m hm using h1
    obtain ⟨α, N, hN⟩ := hx fun n ↦ m n + 1
    obtain ⟨M, hM⟩ := h.bddAbove
    have h2 := hN (N + M + 1) (by omega)
    have h3 := hm (N + M + 1) (fun h4 ↦ absurd (hM h4) (by omega)) α
    omega
  let ν' := hA.natEmbedding
  let ν (k : ℕ) : ℕ := ν' k
  have hν : Function.Injective ν := Subtype.val_injective.comp ν'.injective
  have hνA (k m) : ∃ α, m < x α (ν k) := (ν' k).property m
  let V (k m : ℕ) : Set (carrier x) := {p | ∃ α, p = pt x α ∧ x α (ν k) ≤ m}
  have hV {k m α} : pt x α ∈ V k m ↔ x α (ν k) ≤ m := by
    refine ⟨fun ⟨β, hβ, h⟩ ↦ ?_, fun h ↦ ⟨α, rfl, h⟩⟩
    have h1 : (pt x α : ℝ) = pt x β := by rw [hβ]
    change baireReal (x α) = baireReal (x β) at h1
    rwa [isEmbedding_baireReal.injective h1]
  have hmono (k) : Monotone (V k) := fun m n h p ⟨α, hp, hα⟩ ↦ ⟨α, hp, hα.trans h⟩
  have hne (k m) : V k m ≠ univ := fun h ↦ by
    obtain ⟨α, hα⟩ := hνA k m
    exact not_le.2 hα (hV.1 (h ▸ mem_univ (pt x α)))
  have hVo (k m) : IsOpen (V k m) := by
    have h0 : Continuous fun z : ℕ → ℕ ↦ z (ν k) := continuous_apply (ν k)
    have h1 : IsOpen {z : ℕ → ℕ | z (ν k) ≤ m} := (isOpen_discrete (Iic m)).preimage h0
    obtain ⟨O, hO, hOV⟩ := isEmbedding_baireReal.isInducing.isOpen_iff.1 h1
    refine isOpen_induced_iff.2 ⟨O, hO, Set.ext fun p ↦ ?_⟩
    obtain ⟨α, rfl⟩ := pt_surjective x p
    rw [hV]
    exact Set.ext_iff.1 hOV (x α)
  have hfin {k} {ℱ : Set (Set (carrier x))} (h : ℱ.Finite) (hℱ : ℱ ⊆ range (V k)) :
      ∃ m, ⋃₀ ℱ ⊆ V k m := by
    choose! i hi using fun U (hU : U ∈ ℱ) ↦ hℱ hU
    obtain ⟨m, hm⟩ := (h.image i).bddAbove
    exact ⟨m, sUnion_subset fun U hU ↦
      (hi U hU).symm.subset.trans (hmono k (hm (mem_image_of_mem i hU)))⟩
  intro h
  obtain ⟨ℱ, hℱ, hω⟩ := h (fun k ↦ range (V k)) fun k ↦ ⟨⟨⟨range_nonempty _, fun p ↦ by
    obtain ⟨α, rfl⟩ := pt_surjective x p
    exact ⟨_, ⟨x α (ν k), rfl⟩, hV.2 le_rfl⟩, fun ⟨m, hm⟩ ↦ hne k m hm⟩, by
    rintro _ ⟨m, rfl⟩
    exact hVo k m⟩, fun F hF h ↦ by
    obtain ⟨m, hm⟩ := hfin F.finite_toSet hF
    exact hne k m (univ_subset_iff.1 (h ▸ hm))⟩
  choose m hm using fun k ↦ hfin (hℱ k).1 (hℱ k).2
  choose y hy using fun k ↦ (ne_univ_iff_exists_notMem _).1 (hne k (m k))
  obtain ⟨α, N, hN⟩ := hx fun n ↦ if h : ∃ k, ν k = n then m h.choose + 1 else 0
  have hsmall : {k | ν k < N}.Finite := (finite_lt_nat N).preimage hν.injOn
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := hω.2.finite_subset (insert (pt x α) (hsmall.toFinset.image y))
  rcases lt_or_ge (ν k) N with h1 | h1
  · exact hy k (hm k (hk (Finset.mem_coe.2 (Finset.mem_insert_of_mem
      (Finset.mem_image_of_mem y (hsmall.mem_toFinset.2 h1))))))
  · have h2 := hV.1 (hm k (hk (Finset.mem_coe.2 (Finset.mem_insert_self _ _))))
    have h3 := hN _ h1
    have h4 : ∃ l, ν l = ν k := ⟨k, rfl⟩
    rw [dite_eq_left h4, hν h4.choose_spec] at h3
    omega

end Space

/-- TBE-OP-2609: under the continuum hypothesis there is a set of real numbers which does not
satisfy `U_fin(𝒪, Ω)`, but all of whose countable large open covers are `ω`-groupable. -/
theorem not_op2609_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ TsabanUfinOpenOmegaEqualsLargeOmegaGroupable := by
  intro h
  obtain ⟨x, h1, h2⟩ := exists_family hCH
  exact not_selectionUfin x h1 ((h (carrier x)).2 fun 𝒰 h𝒰 hc ↦ ⟨h𝒰.1, groupable x h2 h𝒰 hc⟩)

end TopologyByExample.OpenProblems.Resolved.GroupableCovers
