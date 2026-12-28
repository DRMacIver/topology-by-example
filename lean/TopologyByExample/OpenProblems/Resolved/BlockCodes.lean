/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlockTowersProps
public import TopologyByExample.OpenProblems.Resolved.TauTrace
import TopologyByExample.OpenProblems.Resolved.TauPuncture
import TopologyByExample.OpenProblems.Resolved.SplitTau

/-!
# Covers of towers

A tower of sets of natural numbers that uniformizes sequences of open sets is regarded as a
subspace of the Cantor space. Every open ω-cover of it contains two disjoint τ-covers, but the
sets given by the coordinates form an open τ-cover without a γ-subcover. For two towers that
separate intervals, the open sets given by intervals show that finite selections from γ-covers of
the union of the towers need not be τ-covers, also after taking unions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.BlockSequences

open SelectionPrinciples TauSelections

/-- The set with a given indicator function. -/
def supp (x : ℕ → Bool) : Set ℕ := {n | x n = true}

theorem char_supp (x : ℕ → Bool) : char (supp x) = x :=
  funext fun n ↦ by rw [Bool.eq_iff_iff, char_eq_true]; rfl

theorem supp_char (t : Set ℕ) : supp (char t) = t := ext fun _ ↦ char_eq_true

theorem supp_mem_fam {x : ℕ → Bool} {U : Set (ℕ → Bool)} : supp x ∈ fam U ↔ x ∈ U := by
  rw [fam, mem_ofPred_eq, char_supp]

/-- A family of sets that is closed under finite changes has members with a given initial part. -/
theorem IsTower.exists_prefix {S : Set (Set ℕ)} (hS : IsTower S) (k : ℕ) (A : Set ℕ) :
    ∃ t ∈ S, ∀ n < k, (n ∈ t ↔ n ∈ A) := by
  obtain ⟨t, ht⟩ := hS.nonempty
  refine ⟨{n | (n < k ∧ n ∈ A) ∨ (k ≤ n ∧ n ∈ t)}, hS.same t ht _ ?_, fun n hn ↦ ?_⟩
  · filter_upwards [eventually_ge_atTop k] with n hn
    simp [hn, hn.not_gt]
  · simp [hn, hn.not_ge]

variable {X : Type} [TopologicalSpace X] {r : X → ℕ → Bool} {S : Set (Set ℕ)}

/-- Every open ω-cover of a tower contains a sequence of distinct sets the even and the odd part
of which are τ-families. -/
theorem exists_two_tauFamilies [SecondCountableTopology X] (hr : IsInducing r)
    (hS : IsTower S) (hrS : ∀ x, supp (r x) ∈ S) (hrs : ∀ t ∈ S, ∃ x, supp (r x) = t)
    {𝒰 : Set (Set X)} (h𝒰 : 𝒰 ∈ omegaCovers X) :
    ∃ U : ℕ → Set X, Function.Injective U ∧ (∀ j, U j ∈ 𝒰) ∧
      ∀ c : Bool, IsTauFamily fun j ↦ U (2 * j + c.toNat) := by
  classical
  obtain ⟨V, hV, hVω, hVc⟩ := omegaCovers_countable h𝒰
  have hVi : V.Infinite := fun hf ↦ by
    obtain ⟨u, hu, -⟩ := hVω.2.finite_subset_avoid ∅ hf
    exact hu.2 hu.1
  obtain ⟨G, hG, rfl⟩ := SplitTau.exists_enumeration hVc hVi
  choose O hO hOG using fun n ↦ hr.isOpen_iff.mp (hVω.1.isOpen _ (mem_range_self n))
  have hmem (x n) : supp (r x) ∈ fam (O n) ↔ x ∈ G n := by rw [supp_mem_fam, ← hOG n]; rfl
  have hX : Nonempty X := h𝒰.1.toIsCover.nonempty_type
  choose! p hp using hrs
  obtain ⟨n, hn, hni, hnc⟩ := hS.uniform O hO fun F hF hFS hfin ↦ by
    obtain ⟨u, ⟨⟨n, rfl⟩, hn⟩, hu⟩ := hVω.2.finite_subset_avoid (hF.toFinset.image p) (hfin.image G)
    refine hn (mem_image_of_mem G fun t ht ↦ ?_)
    rw [← hp t (hFS ht), hmem]
    exact hu (Finset.mem_coe.mpr (Finset.mem_image_of_mem p (hF.mem_toFinset.mpr ht)))
  refine ⟨fun j ↦ G (n j), hG.comp hn.injective, fun j ↦ hV (mem_range_self _), fun c ↦
    ⟨fun x ↦ ?_, fun x y ↦ ?_⟩⟩
  · simpa only [hmem] using hni _ (hrS x) c
  · have hφ : Tendsto (fun j ↦ 2 * j + c.toNat) atTop atTop :=
      tendsto_atTop_mono (fun j ↦ show j ≤ 2 * j + c.toNat by lia) tendsto_id
    have key (x y : X)
        (h : ∀ᶠ j in atTop, supp (r x) ∈ fam (O (n j)) → supp (r y) ∈ fam (O (n j))) :
        {j | x ∈ G (n (2 * j + c.toNat)) ∧ y ∉ G (n (2 * j + c.toNat))}.Finite := by
      have h1 := hφ.eventually h
      simp only [hmem] at h1
      rw [← Nat.cofinite_eq_atTop] at h1
      exact h1.subset fun j hj hj' ↦ hj.2 (hj' hj.1)
    exact (hnc _ (hrS x) _ (hrS y)).imp (key x y) (key y x)

theorem mem_tauCovers_of_two {𝒰 : Set (Set X)} (h𝒰 : 𝒰 ∈ openCovers X) {U : ℕ → Set X}
    (hU : Function.Injective U) (hU𝒰 : ∀ j, U j ∈ 𝒰) (c : Bool)
    (h : IsTauFamily fun j ↦ U (2 * j + c.toNat)) :
    range (fun j ↦ U (2 * j + c.toNat)) ∈ tauCovers X := by
  have : Nonempty X := h𝒰.toIsCover.nonempty_type
  refine range_mem_tauCovers (fun E ↦ ?_) (fun j ↦ h𝒰.isOpen _ (hU𝒰 _))
    (fun j hj ↦ h𝒰.not_univ (hj ▸ hU𝒰 _)) h
  exact (finite_singleton E).preimage (hU.comp fun i j hij ↦ by simpa using hij).injOn

/-- Every open ω-cover of a tower contains a τ-cover. -/
theorem omega_tau [SecondCountableTopology X] (hr : IsInducing r) (hS : IsTower S)
    (hrS : ∀ x, supp (r x) ∈ S) (hrs : ∀ t ∈ S, ∃ x, supp (r x) = t) {𝒰 : Set (Set X)}
    (h𝒰 : 𝒰 ∈ omegaCovers X) : ∃ 𝒱 ⊆ 𝒰, 𝒱 ∈ tauCovers X := by
  obtain ⟨U, hU, hU𝒰, hUτ⟩ := exists_two_tauFamilies hr hS hrS hrs h𝒰
  exact ⟨_, range_subset_iff.mpr fun j ↦ hU𝒰 _, mem_tauCovers_of_two h𝒰.1 hU hU𝒰 true (hUτ true)⟩

/-- Every open ω-cover of a tower splits into two families that contain τ-covers. -/
theorem split_omega_tau [SecondCountableTopology X] (hr : IsInducing r) (hS : IsTower S)
    (hrS : ∀ x, supp (r x) ∈ S) (hrs : ∀ t ∈ S, ∃ x, supp (r x) = t) {𝒰 : Set (Set X)}
    (h𝒰 : 𝒰 ∈ omegaCovers X) :
    ∃ 𝒰₁ 𝒰₂ : Set (Set X), Disjoint 𝒰₁ 𝒰₂ ∧ 𝒰₁ ∪ 𝒰₂ = 𝒰 ∧
      (∃ 𝒱₁ ⊆ 𝒰₁, 𝒱₁ ∈ tauCovers X) ∧ ∃ 𝒱₂ ⊆ 𝒰₂, 𝒱₂ ∈ tauCovers X := by
  obtain ⟨U, hU, hU𝒰, hUτ⟩ := exists_two_tauFamilies hr hS hrS hrs h𝒰
  obtain ⟨𝒰₁, 𝒰₂, hd, hu, h1, h2⟩ := SplitTau.exists_partition hU (range_subset_iff.mpr hU𝒰)
    {n | n % 2 = 0}
  refine ⟨𝒰₁, 𝒰₂, hd, hu, ⟨_, ?_, mem_tauCovers_of_two h𝒰.1 hU hU𝒰 false (hUτ false)⟩,
    ⟨_, ?_, mem_tauCovers_of_two h𝒰.1 hU hU𝒰 true (hUτ true)⟩⟩
  · exact range_subset_iff.mpr fun j ↦ h1 (mem_image_of_mem U (by simp))
  · refine range_subset_iff.mpr fun j ↦ h2 (mem_image_of_mem U fun h ↦ ?_)
    simp only [Bool.toNat_true, mem_ofPred_eq] at h
    lia

/-- A tower has an open τ-cover without a γ-subcover. -/
theorem exists_tauCover_no_gamma (hr : Continuous r) (hS : IsTower S)
    (hrS : ∀ x, supp (r x) ∈ S) (hrs : ∀ t ∈ S, ∃ x, supp (r x) = t) :
    ∃ 𝒰 ∈ tauCovers X, ∀ 𝒱 ⊆ 𝒰, 𝒱 ∉ gammaCovers X := by
  have hX : Nonempty X := by
    obtain ⟨t, ht⟩ := hS.nonempty
    exact ⟨(hrs t ht).choose⟩
  let O (n : ℕ) : Set X := {x | n ∈ supp (r x)}
  have hO (n) : IsOpen (O n) := (isOpen_discrete {true}).preimage
    ((continuous_apply n).comp hr)
  have hOi : Function.Injective O := fun n m hnm ↦ by
    obtain ⟨t, ht, htn⟩ := hS.exists_prefix (n + m + 1) {n}
    obtain ⟨x, rfl⟩ := hrs t ht
    have h1 : x ∈ O n := (htn n (by lia)).mpr rfl
    rw [hnm] at h1
    exact ((htn m (by lia)).mp h1).symm
  have hOne (n) : O n ≠ univ := fun h ↦ by
    obtain ⟨t, ht, htn⟩ := hS.exists_prefix (n + 1) ∅
    obtain ⟨x, rfl⟩ := hrs t ht
    exact (htn n (by lia)).mp (h ▸ mem_univ x : x ∈ O n)
  have key (x y : X) (h : Almost (supp (r x)) (supp (r y))) : {n | x ∈ O n ∧ y ∉ O n}.Finite := by
    rw [Almost, ← Nat.cofinite_eq_atTop] at h
    exact h.subset fun n hn hn' ↦ hn.2 (hn' hn.1)
  refine ⟨range O, range_mem_tauCovers (fun E ↦ (finite_singleton E).preimage hOi.injOn) hO hOne
    ⟨fun x ↦ hS.infinite _ (hrS x), fun x y ↦ (hS.chain _ (hrS x) _ (hrS y)).imp (key x y)
      (key y x)⟩, fun 𝒱 h𝒱 hγ ↦ ?_⟩
  have hP : {n | O n ∈ 𝒱}.Infinite := by
    intro hf
    refine hγ.2.infinite ((hf.image O).subset fun u hu ↦ ?_)
    obtain ⟨n, rfl⟩ := h𝒱 hu
    exact mem_image_of_mem O hu
  obtain ⟨t, ht, htP⟩ := hS.unbounded _ hP
  obtain ⟨x, rfl⟩ := hrs t ht
  refine htP ?_
  have h1 := (hγ.2.finite_missing x).preimage hOi.injOn
  rw [Almost, ← Nat.cofinite_eq_atTop]
  exact h1.subset fun n hn ↦ by
    simp only [mem_compl_iff, mem_ofPred_eq, Classical.not_imp] at hn
    exact ⟨hn.1, hn.2⟩

/-- The points of a space of sets that meet an interval. -/
def hit (r : X → ℕ → Bool) (p : ℕ × ℕ) : Set X := {x | Meets (supp (r x)) p}

theorem isOpen_hit (hr : Continuous r) (p : ℕ × ℕ) : IsOpen (hit r p) := by
  have h : hit r p = ⋃ m, ⋃ _ : p.1 ≤ m ∧ m < p.2, {x | r x m = true} := by
    ext x
    simp only [hit, Meets, supp, mem_ofPred_eq, mem_iUnion, exists_prop]
    exact exists_congr fun m ↦ and_comm
  rw [h]
  exact isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦ (isOpen_discrete {true}).preimage
    ((continuous_apply m).comp hr)

omit [TopologicalSpace X] in
theorem hit_ne_univ (hS : IsTower S) (hrs : ∀ t ∈ S, ∃ x, supp (r x) = t) (p : ℕ × ℕ) :
    hit r p ≠ univ := fun h ↦ by
  obtain ⟨t, ht, htn⟩ := hS.exists_prefix p.2 ∅
  obtain ⟨x, rfl⟩ := hrs t ht
  obtain ⟨m, hm, -, hmp⟩ : x ∈ hit r p := h ▸ mem_univ x
  exact (htn m hmp).mp hm

omit [TopologicalSpace X] in
theorem hit_injOn (hS : IsTower S) (hrs : ∀ t ∈ S, ∃ x, supp (r x) = t) :
    InjOn (hit r) {p | p.1 < p.2} := by
  -- a point that meets the first interval only
  have key {p q : ℕ × ℕ} (hp : p.1 < p.2) (h : q.2 < p.2 ∨ q.2 = p.2 ∧ p.1 < q.1) :
      hit r p ≠ hit r q := fun he ↦ by
    let a := if q.2 < p.2 then p.2 - 1 else p.1
    obtain ⟨t, ht, htn⟩ := hS.exists_prefix p.2 {a}
    obtain ⟨x, rfl⟩ := hrs t ht
    have ha : p.1 ≤ a ∧ a < p.2 := by
      simp only [a]
      split_ifs <;> lia
    have h1 : x ∈ hit r p := ⟨a, (htn a ha.2).mpr rfl, ha⟩
    rw [he] at h1
    obtain ⟨m, hm, hm1, hm2⟩ := h1
    have h2 : m = a := (htn m (by lia)).mp hm
    simp only [a] at h2
    split_ifs at h2 <;> lia
  intro p hp q hq he
  by_contra hne
  rcases lt_trichotomy p.2 q.2 with h | h | h
  · exact key hq (.inl h) he.symm
  · rcases lt_trichotomy p.1 q.1 with h' | h' | h'
    · exact key hp (.inr ⟨h.symm, h'⟩) he
    · exact hne (Prod.ext h' h)
    · exact key hq (.inr ⟨h, h'⟩) he.symm
  · exact key hp (.inl h) he

/-- For two towers that separate intervals, the sets given by a family of intervals with finite
sections do not form a τ-cover. -/
theorem not_tauCover {T : Bool → Set (Set ℕ)} (hT : ∀ c, IsTower (T c))
    (hsep : ∀ W : Set (ℕ × ℕ), (∀ m, {p ∈ W | p.1 = m}.Finite) →
      (∃ c, ∃ t ∈ T c, {p ∈ W | Meets t p}.Finite) ∨
      ∃ t ∈ T true, ∃ t' ∈ T false, {p ∈ W | Meets t p ∧ ¬Meets t' p}.Infinite ∧
        {p ∈ W | Meets t' p ∧ ¬Meets t p}.Infinite)
    (hrs : ∀ c, ∀ t ∈ T c, ∃ x, supp (r x) = t) {W : Set (ℕ × ℕ)} (hW : ∀ p ∈ W, p.1 < p.2)
    (hWf : ∀ m, {p ∈ W | p.1 = m}.Finite) {𝒲 : Set (Set X)}
    (h𝒲 : ∀ u : Set X, u.Nonempty → (u ∈ 𝒲 ↔ ∃ p ∈ W, hit r p = u)) : 𝒲 ∉ tauCovers X := by
  intro hτ
  have key (q : Set X → Prop) (hq : ∀ u, q u → u.Nonempty) (hf : {u ∈ 𝒲 | q u}.Finite) :
      {p ∈ W | q (hit r p)}.Finite := by
    refine Finite.of_finite_image (f := hit r) (hf.subset ?_)
      ((hit_injOn (hT true) (hrs true)).mono fun p hp ↦ hW p hp.1)
    rintro _ ⟨p, hp, rfl⟩
    exact ⟨(h𝒲 _ (hq _ hp.2)).mpr ⟨p, hp.1, rfl⟩, hp.2⟩
  rcases hsep W hWf with ⟨c, t, ht, h⟩ | ⟨t, ht, t', ht', h, h'⟩
  · obtain ⟨x, rfl⟩ := hrs c t ht
    refine hτ.2.1 x ((h.image (hit r)).subset fun u hu ↦ ?_)
    obtain ⟨p, hp, rfl⟩ := (h𝒲 u ⟨x, hu.2⟩).mp hu.1
    exact mem_image_of_mem _ ⟨hp, hu.2⟩
  · obtain ⟨x, rfl⟩ := hrs _ t ht
    obtain ⟨y, rfl⟩ := hrs _ t' ht'
    rcases hτ.2.2 x y with hf | hf
    · exact h (key (fun u ↦ x ∈ u ∧ y ∉ u) (fun u hu ↦ ⟨x, hu.1⟩) hf)
    · exact h' (key (fun u ↦ y ∈ u ∧ x ∉ u) (fun u hu ↦ ⟨y, hu.1⟩) hf)

end TopologyByExample.OpenProblems.Resolved.BlockSequences
