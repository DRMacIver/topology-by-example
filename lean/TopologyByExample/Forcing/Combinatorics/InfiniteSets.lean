/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability
import Mathlib.Data.Set.Finite.Lemmas

/-!
# Infinite subsets of `ω` and almost inclusion

Almost inclusion of subsets of `ω` is transitive and compatible with intersections, and a set which
almost contains an infinite set is infinite. In a transitive model every infinite subset of `ω` is
split into two disjoint infinite sets, and countably many sets which decrease modulo finite sets
have an infinite pseudointersection.

* `AlmostSubset.trans`, `AlmostSubset.inter`, `IsInfiniteSubOmega.mono_almost`;
* `exists_disjoint_infinite_split`;
* `exists_pseudointersection`, `exists_pseudointersection_of_decreasing`.

This file was written by Gemini (Google's AI model), Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X Y Z : ZFSet.{u}}

/-- Maximum of two natural numbers in `ZFSet.omega`. -/
theorem omega_max {N₀ N₁ : ZFSet.{u}} (hN₀ : N₀ ∈ ZFSet.omega) (hN₁ : N₁ ∈ ZFSet.omega) :
    ∃ N ∈ ZFSet.omega, (∀ x ∈ ZFSet.omega, N ∈ x → N₀ ∈ x ∧ N₁ ∈ x) := by
  have ho := isOrdinal_omega.{u}
  rcases (ho.mem hN₀).mem_trichotomous (ho.mem hN₁) with h | rfl | h
  · exact ⟨N₁, hN₁, fun x hx h' ↦ ⟨(ho.mem hx).mem_trans h h', h'⟩⟩
  · exact ⟨N₀, hN₀, fun _ _ h ↦ ⟨h, h⟩⟩
  · exact ⟨N₀, hN₀, fun x hx h' ↦ ⟨h', (ho.mem hx).mem_trans h h'⟩⟩

theorem AlmostSubset.of_subset (h : X ⊆ Y) : AlmostSubset X Y :=
  ⟨_, ZFSet.omega_zero, fun _ hx _ ↦ h hx⟩

theorem AlmostSubset.inter (h : AlmostSubset X Y) (h' : AlmostSubset X Z)
    (hs : X ⊆ ZFSet.omega) : AlmostSubset X (Y ∩ Z) := by
  obtain ⟨a, ha, ha'⟩ := h
  obtain ⟨b, hb, hb'⟩ := h'
  obtain ⟨c, hc, hd⟩ := omega_max ha hb
  exact ⟨c, hc, fun k hk hck ↦ ZFSet.mem_inter.mpr
    ⟨ha' k hk (hd _ (hs hk) hck).1, hb' k hk (hd _ (hs hk) hck).2⟩⟩

theorem AlmostSubset.trans (h : AlmostSubset X Y) (h' : AlmostSubset Y Z)
    (hs : X ⊆ ZFSet.omega) : AlmostSubset X Z := by
  obtain ⟨a, ha, ha'⟩ := h
  obtain ⟨b, hb, hb'⟩ := h'
  obtain ⟨c, hc, hd⟩ := omega_max ha hb
  exact ⟨c, hc, fun k hk hck ↦ hb' k (ha' k hk (hd _ (hs hk) hck).1) (hd _ (hs hk) hck).2⟩

theorem IsInfiniteSubOmega.mono_almost (h : IsInfiniteSubOmega X) (hs : AlmostSubset X Y)
    (hy : Y ⊆ ZFSet.omega) : IsInfiniteSubOmega Y := by
  obtain ⟨a, ha, ha'⟩ := hs
  refine ⟨hy, fun n hn ↦ ?_⟩
  obtain ⟨c, hc, hd⟩ := omega_max ha hn
  obtain ⟨k, hk, hck⟩ := h.2 c hc
  obtain ⟨hak, hnk⟩ := hd _ (h.1 hk) hck
  exact ⟨k, ha' k hk hak, hnk⟩

/-- The set of all natural numbers is infinite. -/
theorem isInfinite_omega : IsInfiniteSubOmega ZFSet.omega.{u} :=
  ⟨subset_rfl, fun _ hn ↦ ⟨_, ZFSet.omega_succ hn, ZFSet.mem_insert _ _⟩⟩

theorem definable2_almostSubset : Definable2 M AlmostSubset := by
  unfold AlmostSubset
  zfdef

theorem definable1_infiniteSubOmega : Definable1 M IsInfiniteSubOmega := by
  unfold IsInfiniteSubOmega
  zfdef

/-- An infinite set is not almost contained in each of two disjoint sets. -/
theorem IsInfiniteSubOmega.not_almostSubset_of_inter (hX : IsInfiniteSubOmega X) (hd : Y ∩ Z = ∅)
    (h : AlmostSubset X Y) : ¬ AlmostSubset X Z := fun h' ↦ by
  have he := h.inter h' hX.1
  rw [hd] at he
  obtain ⟨n, hn, -⟩ := (hX.mono_almost he (ZFSet.empty_subset _)).2 _ ZFSet.omega_zero
  exact ZFSet.notMem_empty n hn

/-- A sequence of natural numbers which increases at every step is given by a strictly monotone
function on `ℕ`. -/
theorem exists_strictMono_of_step {f : ZFSet.{u} → ZFSet.{u}}
    (hf : ∀ n ∈ ZFSet.omega, f n ∈ ZFSet.omega) (h : ∀ n ∈ ZFSet.omega, f n ∈ f (insert n n)) :
    ∃ v : ℕ → ℕ, StrictMono v ∧ ∀ n, f (zfNat n) = zfNat (v n) := by
  choose v hv using fun n : ℕ ↦ mem_omega_iff.mp (hf _ (zfNat_mem_omega n))
  refine ⟨v, strictMono_nat_of_lt_succ fun n ↦ zfNat_mem_iff.mp ?_, hv⟩
  rw [← hv, ← hv]
  exact h _ (zfNat_mem_omega n)

/-- Any infinite `S ⊆ ω` in `M` is split into two disjoint infinite subsets in `M`. -/
theorem exists_disjoint_infinite_split {S : ZFSet.{u}} (hSM : S ∈ M)
    (hSinf : IsInfiniteSubOmega S) :
    ∃ S₀ ∈ M, ∃ S₁ ∈ M, S₀ ⊆ S ∧ S₁ ⊆ S ∧ S₀ ∩ S₁ = ∅ ∧
      IsInfiniteSubOmega S₀ ∧ IsInfiniteSubOmega S₁ := by
  have h2 : zfNat.{u} 2 ∈ M := trans omega_mem (zfNat_mem_omega 2)
  have h0 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr Nat.zero_lt_two
  have h1 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr Nat.one_lt_two
  have h01 : zfNat.{u} 0 ≠ zfNat 1 := fun h ↦ ZFSet.mem_irrefl _ (h ▸ zfNat_mem_iff.mpr zero_lt_one)
  obtain ⟨x, hx, -⟩ := hSinf.2 _ ZFSet.omega_zero
  -- an increasing sequence in `S`, whose members are put into the two sets alternately
  obtain ⟨h, hh, hhf, -, hhs⟩ := exists_sequence_of_definable (prod_mem hSM h2)
    (ZFSet.pair_mem_prod.mpr ⟨hx, h0⟩) (R := fun _ p q ↦ ∃ a ∈ S, ∃ b ∈ S, ∃ i ∈ zfNat.{u} 2,
      ∃ j ∈ zfNat.{u} 2, p = ZFSet.pair a i ∧ q = ZFSet.pair b j ∧ a ∈ b ∧ ¬ i = j) (by zfdef)
    fun _ _ p hp ↦ by
      obtain ⟨a, ha, i, hi, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨b, hb, hab⟩ := hSinf.2 a (hSinf.1 ha)
      obtain ⟨j, hj, hij⟩ : ∃ j ∈ zfNat.{u} 2, ¬ i = j := by
        by_cases he : i = zfNat 0
        · exact ⟨_, h1, he ▸ h01⟩
        · exact ⟨_, h0, he⟩
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hb, hj⟩, a, ha, b, hb, i, hi, j, hj, rfl, rfl, hab, hij⟩
  choose v i hi hvS hv using fun n : ℕ ↦ (show ∃ k : ℕ, ∃ i ∈ zfNat.{u} 2, zfNat k ∈ S ∧
      apply h (zfNat n) = ZFSet.pair (zfNat k) i by
    obtain ⟨a, ha, i, hi, he⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hhf (zfNat_mem_omega n))
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hSinf.1 ha)
    exact ⟨k, i, hi, ha, he⟩)
  have hstep (n : ℕ) : v n < v (n + 1) ∧ i n ≠ i (n + 1) := by
    obtain ⟨a, -, b, -, i', -, j', -, h1, h2, h3, h4⟩ := hhs _ (zfNat_mem_omega n)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hv n).symm.trans h1)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hv (n + 1)).symm.trans h2)
    exact ⟨zfNat_mem_iff.mp h3, h4⟩
  have hm : StrictMono v := strictMono_nat_of_lt_succ fun n ↦ (hstep n).1
  have hran {a c : ZFSet.{u}} : ZFSet.pair a c ∈ ran h ↔ ∃ n, a = zfNat (v n) ∧ c = i n := by
    rw [mem_ran_iff (isFunction_of_isFunc hhf), dom_eq_of_isFunc hhf, exists_mem_omega]
    exact exists_congr fun n ↦ by rw [hv, ZFSet.pair_inj]
  have hinf {c : ZFSet.{u}} (hc : c ∈ zfNat.{u} 2) :
      IsInfiniteSubOmega (ZFSet.sep (fun a ↦ ZFSet.pair a c ∈ ran h) S) := by
    refine ⟨fun a ha ↦ hSinf.1 (ZFSet.mem_sep.mp ha).1, forall_mem_omega.mpr fun m ↦ ?_⟩
    obtain ⟨n, hn, rfl⟩ : ∃ n, m < n ∧ c = i n := by
      by_contra! hno
      have h1 := hno (m + 1) (by omega)
      have h2 := hno (m + 1 + 1) (by omega)
      have h3 := (hstep (m + 1)).2
      simp only [mem_zfNat_two_iff] at hc hi
      rcases hc with rfl | rfl <;> rcases hi (m + 1) with h | h <;>
        rcases hi (m + 1 + 1) with h' | h' <;> simp_all
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hvS n, hran.mpr ⟨n, rfl, rfl⟩⟩,
      zfNat_mem_iff.mpr (hn.trans_le (hm.le_apply))⟩
  have hran' := ran_mem hh
  have h0M := trans h2 h0
  have h1M := trans h2 h1
  refine ⟨_, sep_mem_of_definable (by zfdef) hSM, _, sep_mem_of_definable (by zfdef) hSM,
    ZFSet.sep_subset, ZFSet.sep_subset, (ZFSet.eq_empty _).mpr fun a ha ↦ ?_, hinf h0, hinf h1⟩
  obtain ⟨ha, ha'⟩ := ZFSet.mem_inter.mp ha
  obtain ⟨n, rfl, hn⟩ := hran.mp (ZFSet.mem_sep.mp ha).2
  obtain ⟨m, he, hm'⟩ := hran.mp (ZFSet.mem_sep.mp ha').2
  exact h01 (hn.trans ((congrArg i (hm.injective (zfNat_injective he))).trans hm'.symm))

/-- Let `R` be a definable relation between the members of a countable set `I` and the natural
numbers, such that for any finitely many `i ∈ I` there are arbitrarily large `n` with `R i n` for
each of them. Then there is an infinite set `P` such that for every `i ∈ I` almost all `n ∈ P`
satisfy `R i n`. -/
theorem exists_pseudointersection {I : ZFSet.{u}} (hI : I ∈ M) (hc : IsCountableIn M I)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (h : ∀ K : Set ZFSet.{u}, K.Finite → (∀ i ∈ K, i ∈ I) →
      ∀ N ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, N ∈ n ∧ ∀ i ∈ K, R i n) :
    ∃ P ∈ M, IsInfiniteSubOmega P ∧ ∀ i ∈ I, ∃ N ∈ ZFSet.omega, ∀ n ∈ P, N ∈ n → R i n := by
  obtain ⟨e, he, hef, hei⟩ := hc
  obtain ⟨p, hp, hpf, -, hps⟩ := exists_sequence_of_definable (M := M) omega_mem ZFSet.omega_zero
    (R := fun k a b ↦ a ∈ b ∧ ∀ i ∈ I, apply e i ∈ insert k k → R i b) (by zfdef [hR])
    fun k hk a ha ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
      have hK : {i | i ∈ I ∧ apply e i ∈ insert (zfNat m) (zfNat m)}.Finite :=
        Set.Finite.of_injOn (f := apply e) (fun i hi ↦ hi.2)
          (fun i hi j hj ↦ IsInjection.apply_inj ⟨hef, hei⟩ hi.1 hj.1) (finite_zfNat (m + 1))
      obtain ⟨n, hn, han, hnR⟩ := h _ hK (fun i hi ↦ hi.1) a ha
      exact ⟨n, hn, han, fun i hi hk ↦ hnR i ⟨hi, hk⟩⟩
  obtain ⟨v, hv, hpv⟩ := exists_strictMono_of_step (fun n ↦ apply_mem_codomain hpf)
    fun n hn ↦ (hps n hn).1
  have hran {n : ZFSet.{u}} : n ∈ ran p ↔ ∃ j, n = zfNat (v j) := by
    rw [mem_ran_iff (isFunction_of_isFunc hpf), dom_eq_of_isFunc hpf, exists_mem_omega]
    exact exists_congr fun j ↦ by rw [hpv]
  refine ⟨ran p, ran_mem hp, ⟨fun n hn ↦ ?_, forall_mem_omega.mpr fun n ↦ ?_⟩, fun i hi ↦ ?_⟩
  · obtain ⟨j, rfl⟩ := hran.mp hn
    exact zfNat_mem_omega _
  · exact ⟨_, hran.mpr ⟨n + 1, rfl⟩, zfNat_mem_iff.mpr (Nat.lt_of_succ_le hv.le_apply)⟩
  · obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain hef hi)
    refine ⟨_, zfNat_mem_omega (v m), fun n hn hmn ↦ ?_⟩
    obtain ⟨j, rfl⟩ := hran.mp hn
    have hj := hv.lt_iff_lt.mp (zfNat_mem_iff.mp hmn)
    obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_zero_of_lt hj)
    rw [← hpv]
    refine (hps _ (zfNat_mem_omega k)).2 i hi ?_
    rw [hm]
    exact zfNat_mem_iff.mpr hj

/-- A countable sequence of infinite sets which decreases modulo finite sets has an infinite
pseudointersection. -/
theorem exists_pseudointersection_of_decreasing {α T : ZFSet.{u}} (hα : α ∈ M)
    (ho : ZFSet.IsOrdinal α) (hc : IsCountableIn M α) (hT : T ∈ M)
    (h1 : ∀ β ∈ α, IsInfiniteSubOmega (apply T β))
    (h2 : ∀ β ∈ α, ∀ γ ∈ β, AlmostSubset (apply T β) (apply T γ)) :
    ∃ P ∈ M, IsInfiniteSubOmega P ∧ ∀ β ∈ α, AlmostSubset P (apply T β) := by
  refine exists_pseudointersection hα hc (R := fun β n ↦ n ∈ apply T β) (by zfdef)
    fun K hK hKα N hN ↦ ?_
  obtain ⟨S, hS, hSK⟩ : ∃ S, IsInfiniteSubOmega S ∧ ∀ i ∈ K, AlmostSubset S (apply T i) := by
    rcases K.eq_empty_or_nonempty with rfl | hne
    · exact ⟨_, isInfinite_omega, fun _ h ↦ h.elim⟩
    · obtain ⟨β, hβ, hmax⟩ := Set.exists_max_image K ZFSet.rank hK hne
      refine ⟨_, h1 β (hKα β hβ), fun i hi ↦ ?_⟩
      rcases (ho.mem (hKα i hi)).mem_trichotomous (ho.mem (hKα β hβ)) with h | rfl | h
      · exact h2 β (hKα β hβ) i h
      · exact .of_subset subset_rfl
      · exact absurd (ZFSet.rank_lt_of_mem h) (hmax i hi).not_gt
  choose! f hf hfs using hSK
  obtain ⟨m, hm, hmb⟩ := exists_omega_bound_finite ((hK.image f).insert N) fun x hx ↦ by
    rcases hx with rfl | ⟨i, hi, rfl⟩
    exacts [hN, hf i hi]
  obtain ⟨n, hn, hmn⟩ := hS.2 m hm
  have hnω := hS.1 hn
  have ht {x : ZFSet.{u}} (hx : x ∈ m) : x ∈ n := (isOrdinal_omega.mem hnω).mem_trans hx hmn
  exact ⟨n, hnω, ht (hmb N (.inl rfl)), fun i hi ↦ hfs i hi n hn (ht (hmb _ (.inr ⟨i, hi, rfl⟩)))⟩

end TopologyByExample.Forcing
