/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.DirectSum.Basic
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Data.Set.Countable
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.SetTheory.Cardinal.Aleph
import Mathlib.Algebra.Group.Subgroup.Finite
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Recursions of length `ω₁` and graphs in products of Boolean groups

Two tools. First, recursions along a well-ordered type of size `ℵ₁` with countable initial
segments, together with a book-keeping function that lists every element of a set of size at most
`ℵ₁` cofinally often. Secondly, a countable recursion inside a product `Q × H` of Boolean groups:
given countably many subgroups `D` and an open set `O` accumulating at `0`, it finds a subgroup
`K` with `K \ {0} ⊆ O` that meets every subgroup `D` above every point of a countable subgroup of
`H`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.GraphSubgroups

/-! ### Recursions of length `ω₁` -/

/-- A well-ordered type of size `ℵ₁` with countable initial segments. -/
theorem exists_index : ∃ (I : Type) (_ : LinearOrder I) (_ : WellFoundedLT I),
    #I = (ℵ₁ : Cardinal.{0}) ∧ ∀ i : I, (Iio i).Countable := by
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt (ℵ₁ : Cardinal.{0}).out
  refine ⟨_, _, inferInstance, mk_out _, fun i ↦ ?_⟩
  have h : #(Iio i) < Order.succ ℵ₀ :=
    (mk_Iio_lt i hord).trans_eq ((mk_out _).trans succ_aleph0.symm)
  exact le_aleph0_iff_set_countable.1 (Order.lt_succ_iff.1 h)

section Index

variable {I : Type} [LinearOrder I]

/-- Countable subsets of the index set are bounded. -/
theorem exists_gt (hI : #I = (ℵ₁ : Cardinal.{0})) (hc : ∀ i : I, (Iio i).Countable) {S : Set I}
    (hS : S.Countable) : ∃ i, ∀ s ∈ S, s < i := by
  by_contra! hcon
  have h1 : (univ : Set I) ⊆ ⋃ s ∈ S, insert s (Iio s) := fun i _ ↦ by
    obtain ⟨s, hs, hle⟩ := hcon i
    refine mem_iUnion₂.2 ⟨s, hs, ?_⟩
    rcases hle.eq_or_lt with rfl | h
    exacts [mem_insert _ _, mem_insert_of_mem _ h]
  have h2 : (univ : Set I).Countable :=
    (hS.biUnion fun s _ ↦ (hc s).insert s).mono h1
  have h3 : #I ≤ ℵ₀ := mk_le_aleph0_iff.2 (countable_univ_iff.1 h2)
  rw [hI] at h3
  exact absurd aleph0_lt_aleph_one h3.not_gt

/-- A function on the index set that takes each value cofinally often. -/
theorem exists_bookkeeping (hI : #I = (ℵ₁ : Cardinal.{0})) (hc : ∀ i : I, (Iio i).Countable)
    {T : Type} [Nonempty T] (hT : #T ≤ (ℵ₁ : Cardinal.{0})) :
    ∃ u : I → T, ∀ t i, ∃ j, i ≤ j ∧ u j = t := by
  have hprod : #(T × I) = #I := by
    rw [mk_prod, lift_id, lift_id, hI]
    exact Cardinal.mul_eq_right aleph0_lt_aleph_one.le hT (mk_ne_zero T)
  obtain ⟨φ⟩ := Cardinal.eq.1 hprod
  refine ⟨fun i ↦ (φ.symm i).1, fun t i ↦ ?_⟩
  by_contra! hcon
  have h1 : range (fun k ↦ φ (t, k)) ⊆ Iio i := by
    rintro _ ⟨k, rfl⟩
    by_contra h
    exact hcon _ (not_lt.1 h) (by simp)
  have h2 : (univ : Set I).Countable := by
    have h3 := ((hc i).mono h1).preimage_of_injOn (f := fun k ↦ φ (t, k))
      (fun a _ b _ hab ↦ (Prod.ext_iff.1 (φ.injective hab)).2)
    exact h3.mono fun k _ ↦ (mem_range_self k : φ (t, k) ∈ range fun k ↦ φ (t, k))
  have h3 : #I ≤ ℵ₀ := mk_le_aleph0_iff.2 (countable_univ_iff.1 h2)
  rw [hI] at h3
  exact absurd aleph0_lt_aleph_one h3.not_gt

/-- Recursion on a well-order: if a good value exists whenever all earlier values are good, and
goodness depends only on earlier values, there is a function all of whose values are good. -/
theorem exists_recursion [WellFoundedLT I] {X : Type*} [Nonempty X]
    (P : I → (I → X) → X → Prop)
    (hP : ∀ i f g x, (∀ j < i, f j = g j) → P i f x → P i g x)
    (h : ∀ i f, (∀ j < i, P j f (f j)) → ∃ x, P i f x) : ∃ f : I → X, ∀ i, P i f (f i) := by
  classical
  let ext (i : I) (p : ∀ j, j < i → X) : I → X := fun j ↦
    if hj : j < i then p j hj else Classical.arbitrary X
  let Φ (i : I) (p : ∀ j, j < i → X) : X :=
    if hx : ∃ x, P i (ext i p) x then hx.choose else Classical.arbitrary X
  let f : I → X := WellFoundedLT.fix Φ
  have hf (i) : f i = Φ i fun j _ ↦ f j := WellFoundedLT.fix_eq Φ i
  refine ⟨f, fun i ↦ ?_⟩
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    have he (j) (hj : j < i) : f j = ext i (fun j _ ↦ f j) j := by simp [ext, hj]
    have hx : ∃ x, P i (ext i fun j _ ↦ f j) x := by
      obtain ⟨x, hx⟩ := h i f ih
      exact ⟨x, hP i _ _ x he hx⟩
    have h1 : f i = hx.choose := by rw [hf]; exact dite_eq_left hx
    rw [h1]
    exact hP i _ _ _ (fun j hj ↦ (he j hj).symm) hx.choose_spec

end Index

/-! ### Graph-like subgroups of a product -/

section Graph

variable {Q H : Type*} [AddCommGroup Q] [AddCommGroup H]

/-- The partial subgroups of the construction. -/
structure Stage (C : AddSubgroup H) (O : Set (Q × H)) (K : AddSubgroup (Q × H)) : Prop where
  finite : (K : Set (Q × H)).Finite
  snd_mem : ∀ g ∈ K, g.2 ∈ C
  mem_open : ∀ g ∈ K, g ≠ 0 → g ∈ O ∧ g.1 ≠ 0

variable {C : AddSubgroup H} {O : Set (Q × H)} {𝒟 : Set (AddSubgroup (Q × H))}

/-- One step of the construction. -/
theorem Stage.exists_extension (h2 : ∀ g : Q × H, g + g = 0)
    (hdir : ∀ D ∈ 𝒟, ∀ D' ∈ 𝒟, ∃ E ∈ 𝒟, E ≤ D ⊓ D')
    (hJ : ∀ D ∈ 𝒟, ∀ h : H, ∀ S : Finset Q, ∃ q ∉ S, (q, h) ∈ D)
    (hO : ∀ g ∈ O, ∃ D ∈ 𝒟, ∀ d ∈ D, g + d ∈ O) (hcl : ∀ D ∈ 𝒟, ∃ g ∈ O, g ∈ D)
    {K : AddSubgroup (Q × H)} (hK : Stage C O K) {D : AddSubgroup (Q × H)} (hD : D ∈ 𝒟) {h : H}
    (hh : h ∈ C) :
    ∃ K' : AddSubgroup (Q × H), Stage C O K' ∧ K ≤ K' ∧ ∃ q ≠ 0, (q, h) ∈ K' ∧ (q, h) ∈ D := by
  classical
  obtain ⟨E, hE, hED, hEK⟩ : ∃ E ∈ 𝒟, E ≤ D ∧ ∀ k ∈ K, k ≠ 0 → ∀ d ∈ E, k + d ∈ O := by
    have h : ∀ S : Finset (Q × H), (∀ k ∈ S, k ∈ O) →
        ∃ E ∈ 𝒟, E ≤ D ∧ ∀ k ∈ S, ∀ d ∈ E, k + d ∈ O := by
      intro S
      induction S using Finset.induction_on with
      | empty => exact fun _ ↦ ⟨D, hD, le_rfl, by simp⟩
      | insert a S _ ih =>
        intro hS
        obtain ⟨E, hE, hED, hES⟩ := ih fun k hk ↦ hS k (Finset.mem_insert_of_mem hk)
        obtain ⟨A, hA, hAO⟩ := hO a (hS a (Finset.mem_insert_self a S))
        obtain ⟨E', hE', hle⟩ := hdir E hE A hA
        refine ⟨E', hE', (hle.trans inf_le_left).trans hED, fun k hk d hd ↦ ?_⟩
        rcases Finset.mem_insert.1 hk with rfl | hk
        exacts [hAO d (hle hd).2, hES k hk d (hle hd).1]
    obtain ⟨E, hE, hED, hES⟩ := h (hK.finite.toFinset.erase 0) fun k hk ↦ by
      have hk' := Finset.mem_erase.1 hk
      exact (hK.mem_open k (hK.finite.mem_toFinset.1 hk'.2) hk'.1).1
    exact ⟨E, hE, hED, fun k hk hk0 ↦
      hES k (Finset.mem_erase.2 ⟨hk0, hK.finite.mem_toFinset.2 hk⟩)⟩
  obtain ⟨g, hgO, hgE⟩ := hcl E hE
  obtain ⟨A, hA, hAO⟩ := hO g hgO
  obtain ⟨E', hE', hle⟩ := hdir E hE A hA
  obtain ⟨q, hq, hqE⟩ := hJ E' hE' (h - g.2) (hK.finite.toFinset.image fun k ↦ k.1 - g.1)
  let k₀ : Q × H := (g.1 + q, h)
  have hk₀ : k₀ = g + (q, h - g.2) := Prod.ext rfl (by simp [k₀])
  have hk₀O : k₀ ∈ O := hk₀ ▸ hAO _ (hle hqE).2
  have hk₀E : k₀ ∈ E := hk₀ ▸ add_mem hgE (hle hqE).1
  have hne : ∀ k ∈ K, k.1 ≠ k₀.1 := fun k hk hkk ↦ hq <| Finset.mem_image.2
    ⟨k, hK.finite.mem_toFinset.2 hk, by simp [hkk, k₀]⟩
  have hneg (x : Q × H) : -x = x := neg_eq_of_add_eq_zero_left (h2 x)
  have hsum : ∀ k ∈ K, (k + k₀ ∈ O) ∧ (k + k₀).1 ≠ 0 := fun k hk ↦ by
    refine ⟨?_, fun h0 ↦ hne k hk ?_⟩
    · by_cases hk0 : k = 0
      · simpa [hk0] using hk₀O
      · exact hEK k hk hk0 _ hk₀E
    · have h1 : k₀.1 + k₀.1 = 0 := congrArg Prod.fst (h2 k₀)
      exact add_right_cancel (h0.trans h1.symm)
  let K' : AddSubgroup (Q × H) :=
    { carrier := {x | x ∈ K ∨ x + k₀ ∈ K}
      zero_mem' := Or.inl K.zero_mem
      add_mem' := by
        rintro a b (ha | ha) (hb | hb)
        · exact Or.inl (add_mem ha hb)
        · exact Or.inr (by rw [add_assoc]; exact add_mem ha hb)
        · exact Or.inr (by rw [add_right_comm]; exact add_mem ha hb)
        · refine Or.inl ?_
          have := add_mem ha hb
          rwa [add_add_add_comm, h2 k₀, add_zero] at this
      neg_mem' := by
        intro a ha
        change -a ∈ K ∨ -a + k₀ ∈ K
        rwa [hneg a] }
  have hmem {x} (hx : x + k₀ ∈ K) : x = x + k₀ + k₀ := by rw [add_assoc, h2, add_zero]
  refine ⟨K', ⟨?_, ?_, ?_⟩, fun x hx ↦ Or.inl hx, k₀.1, ?_, Or.inr ?_, hED hk₀E⟩
  · refine (hK.finite.union (hK.finite.image (· + k₀))).subset ?_
    rintro x (hx | hx)
    exacts [Or.inl hx, Or.inr ⟨_, hx, (hmem hx).symm⟩]
  · rintro x (hx | hx)
    · exact hK.snd_mem x hx
    · rw [hmem hx]
      exact add_mem (hK.snd_mem _ hx) hh
  · rintro x (hx | hx) hx0
    · exact hK.mem_open x hx hx0
    · rw [hmem hx]
      exact hsum _ hx
  · exact fun h0 ↦ hne 0 K.zero_mem h0.symm
  · change k₀ + k₀ ∈ K
    rw [h2]; exact K.zero_mem

/-- The countable recursion. -/
theorem exists_subgroup (h2 : ∀ g : Q × H, g + g = 0) (hC : (C : Set H).Countable)
    (h𝒟 : 𝒟.Countable) (hne : 𝒟.Nonempty)
    (hdir : ∀ D ∈ 𝒟, ∀ D' ∈ 𝒟, ∃ E ∈ 𝒟, E ≤ D ⊓ D')
    (hJ : ∀ D ∈ 𝒟, ∀ h : H, ∀ S : Finset Q, ∃ q ∉ S, (q, h) ∈ D)
    (hO : ∀ g ∈ O, ∃ D ∈ 𝒟, ∀ d ∈ D, g + d ∈ O) (hcl : ∀ D ∈ 𝒟, ∃ g ∈ O, g ∈ D) :
    ∃ K : AddSubgroup (Q × H), (∀ g ∈ K, g.2 ∈ C) ∧ (∀ g ∈ K, g ≠ 0 → g ∈ O ∧ g.1 ≠ 0) ∧
      ∀ h ∈ C, ∀ D ∈ 𝒟, ∃ q ≠ 0, (q, h) ∈ K ∧ (q, h) ∈ D := by
  have : Countable C := hC.to_subtype
  have : Countable 𝒟 := h𝒟.to_subtype
  have : Nonempty 𝒟 := hne.to_subtype
  obtain ⟨r, hr⟩ := exists_surjective_nat (C × 𝒟)
  have hext (n : ℕ) (K : {K : AddSubgroup (Q × H) // Stage C O K}) :
      ∃ K' : {K : AddSubgroup (Q × H) // Stage C O K}, K.val ≤ K'.val ∧
        ∃ q ≠ 0, (q, (r n).1.val) ∈ K'.val ∧ (q, (r n).1.val) ∈ (r n).2.val := by
    obtain ⟨K', h1, h3⟩ := K.property.exists_extension h2 hdir hJ hO hcl (r n).2.property
      (r n).1.property
    exact ⟨⟨K', h1⟩, h3⟩
  choose! s hs1 hs2 using hext
  have h0 : Stage C O (⊥ : AddSubgroup (Q × H)) :=
    ⟨by simp, by simp +contextual [C.zero_mem],
      fun g hg hg0 ↦ absurd (AddSubgroup.mem_bot.1 hg) hg0⟩
  let K : ℕ → {K : AddSubgroup (Q × H) // Stage C O K} := fun n ↦ Nat.rec ⟨⊥, h0⟩ s n
  have hmono : Monotone fun n ↦ (K n).val := monotone_nat_of_le_succ fun n ↦ hs1 n (K n)
  have hmem {g} : g ∈ ⨆ n, (K n).val ↔ ∃ n, g ∈ (K n).val :=
    AddSubgroup.mem_iSup_of_directed hmono.directed_le
  refine ⟨⨆ n, (K n).val, fun g hg ↦ ?_, fun g hg ↦ ?_, fun h hh D hD ↦ ?_⟩
  · obtain ⟨n, hn⟩ := hmem.1 hg
    exact (K n).property.snd_mem g hn
  · obtain ⟨n, hn⟩ := hmem.1 hg
    exact (K n).property.mem_open g hn
  · obtain ⟨n, hn⟩ := hr (⟨h, hh⟩, ⟨D, hD⟩)
    obtain ⟨q, hq, h1, h3⟩ := hs2 n (K n)
    rw [hn] at h1 h3
    exact ⟨q, hq, hmem.2 ⟨n + 1, h1⟩, h3⟩

end Graph

end TopologyByExample.OpenProblems.Resolved.GraphSubgroups
