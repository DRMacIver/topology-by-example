/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.CountableSpread
public import Mathlib.Topology.GDelta.Basic
import TopologyByExample.Theorems.SuccessorCardinalStages
import all TopologyByExample.Cardinals.Inequalities

/-!
# Cardinality bounds by closing under countable operations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.PiBounds

open CardinalFunctions.SuccessorStages

universe u

variable {X : Type u}

private theorem seq_size (h : #X ≤ 𝔠) : #(ℕ → X) ≤ 𝔠 := by
  rw [mk_arrow, lift_id', mk_nat, lift_aleph0]
  exact (power_le_power_right h).trans_eq continuum_power_aleph0

private theorem union_size {ι : Type u} (h : #ι ≤ 𝔠) (A : ι → Set X)
    (ha : ∀ i, #(A i) ≤ 𝔠) : #(⋃ i, A i) ≤ 𝔠 :=
  (mk_iUnion_le A).trans ((mul_le_mul' h (ciSup_le' ha)).trans_eq
    (mul_eq_self aleph0_le_continuum))

private theorem close_countable (S : Set X) (hs : #S ≤ 𝔠)
    (f : (ℕ → X) → (ℕ → ℕ × ℕ) → X) :
    ∃ D : Set X, S ⊆ D ∧ #D ≤ 𝔠 ∧ ∀ x : ℕ → X, (∀ n, x n ∈ D) → ∀ k, f x k ∈ D := by
  classical
  let step (A : Set X) := S ∪ range (fun p : (ℕ → A) × (ℕ → ℕ × ℕ) ↦
    f (fun n ↦ (p.1 n).val) p.2)
  have hb (A : Set X) (ha : #A ≤ 𝔠) : #(step A) ≤ 𝔠 := by
    have hp : #((ℕ → A) × (ℕ → ℕ × ℕ)) ≤ 𝔠 := by
      rw [mk_prod, lift_uzero]
      exact (mul_le_mul' (seq_size ha)
        ((Cardinal.lift_le.mpr (seq_size
          (mk_le_aleph0.trans aleph0_le_continuum : #(ℕ × ℕ) ≤ 𝔠))).trans_eq
          lift_continuum)).trans_eq (mul_eq_self aleph0_le_continuum)
    exact (mk_union_le _ _).trans ((add_le_add hs (mk_range_le.trans hp)).trans_eq
      (add_eq_self aleph0_le_continuum))
  let I := Stage (ℵ₀ : Cardinal.{u})
  let A : I → Set X := wellFounded_lt.fix fun a old ↦ step (⋃ b : Iio a, old b.val b.property)
  let B (a : I) := ⋃ b : Iio a, A b.val
  have he (a : I) : A a = step (B a) := by
    unfold A
    rw [WellFounded.fix_eq]
  have hA (a : I) : #(A a) ≤ 𝔠 := by
    induction a using (wellFounded_lt : WellFounded ((· < ·) : I → _ → Prop)).induction with
    | h a ih =>
      rw [he]
      exact hb _ (union_size ((cardinal_Iio_le a).trans aleph0_le_continuum)
        _ (fun b ↦ ih b.val b.property))
  have hi : #I ≤ 𝔠 := (cardinal_stage _).trans_le (Order.succ_le_of_lt aleph0_lt_continuum)
  refine ⟨⋃ a, A a, ?_, union_size hi A hA, ?_⟩
  · obtain ⟨a⟩ := nonempty_stage (le_refl (ℵ₀ : Cardinal.{u}))
    exact (show S ⊆ A a by rw [he]; exact subset_union_left).trans (subset_iUnion A a)
  · intro x hx k
    choose g hg using fun n ↦ mem_iUnion.mp (hx n)
    obtain ⟨a, ha⟩ := exists_strict_upper_bound le_rfl
      (show #(range g) ≤ ℵ₀ from le_aleph0_iff_set_countable.mpr (countable_range g)) Subtype.val
    have hx' (n : ℕ) : x n ∈ B a := mem_iUnion.mpr
      ⟨⟨g n, ha ⟨g n, mem_range_self n⟩⟩, hg n⟩
    refine mem_iUnion.mpr ⟨a, ?_⟩
    rw [he]
    exact Or.inr ⟨⟨fun n ↦ ⟨x n, hx' n⟩, k⟩, rfl⟩

variable [TopologicalSpace X]

/-- Unique limits keep the sequential closure of a small dense set small. -/
theorem sequential [SequentialSpace X] [UniqueSequentialLimitsSpace X]
    (h : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · simp
  obtain ⟨S, hd, hs⟩ := Cardinals.exists_dense_mk_le_density X
  choose! l hl using fun (u : ℕ → X) (hu : ∃ p : X, Tendsto u atTop (𝓝 p)) ↦ hu
  obtain ⟨D, hsd, hc, hf⟩ := close_countable S (hs.trans h) (fun u _ ↦ l u)
  have hcl : IsClosed D := by
    apply SequentialSpace.isClosed_of_seq
    intro u p hu hp
    have he : l u = p := UniqueSequentialLimitsSpace.eq_of_tendsto (hl u ⟨p, hp⟩) hp
    exact he ▸ hf u hu (fun _ ↦ (0, 0))
  rw [← hcl.closure_eq, (hd.mono hsd).closure_eq, mk_univ] at hc
  exact hc

private theorem pattern {X : Type u} [Nonempty X] (c : X → X → ℕ × ℕ)
    (h : ¬ #X ≤ 𝔠) :
    ∃ (x : Stage (ℵ₀ : Cardinal.{u}) → X) (y : X),
      (∀ i, x i ≠ y) ∧ ∀ i j, i < j → x i ≠ x j ∧ c (x i) (x j) = c (x i) y := by
  classical
  let z := Classical.arbitrary X
  choose! f hf using fun (u : ℕ → X) (k : ℕ → ℕ × ℕ)
    (hk : ∃ y, ∀ n, u n ≠ y ∧ c (u n) y = k n) ↦ hk
  obtain ⟨D, hz, hc, hd⟩ := close_countable {z}
    ((mk_singleton z).trans_le (one_le_aleph0.trans aleph0_le_continuum)) f
  obtain ⟨y, hy⟩ := not_forall.mp (show ¬ ∀ y, y ∈ D from fun e ↦
    h (by rwa [eq_univ_of_forall e, mk_univ] at hc))
  let I := Stage (ℵ₀ : Cardinal.{u})
  have hex (a : I) (p : Iio a → D) : ∃ t : D,
      ∀ b : Iio a, (p b : X) ≠ t.val ∧ c (p b) t = c (p b) y := by
    rcases isEmpty_or_nonempty (Iio a) with he | he
    · exact ⟨⟨z, hz rfl⟩, fun b ↦ isEmptyElim b⟩
    have : Countable (Iio a) := le_aleph0_iff_set_countable.mp (cardinal_Iio_le a) |>.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat (Iio a)
    let u (n : ℕ) : X := p (e n)
    let k (n : ℕ) := c (u n) y
    refine ⟨⟨f u k, hd u (fun n ↦ (p (e n)).property) k⟩, fun b ↦ ?_⟩
    obtain ⟨n, rfl⟩ := he b
    exact hf u k ⟨y, fun i ↦ ⟨fun eq ↦ hy (eq ▸ (p (e i)).property), rfl⟩⟩ n
  choose pick hp using hex
  let x : I → D := wellFounded_lt.fix fun a old ↦ pick a (fun b ↦ old b.val b.property)
  have he (j : I) : x j = pick j (fun b ↦ x b.val) := by
    unfold x
    rw [WellFounded.fix_eq]
  refine ⟨fun i ↦ x i, y, fun i h ↦ hy (h ▸ (x i).property), fun i j hij ↦ ?_⟩
  dsimp only
  rw [he j]
  exact hp j (fun b ↦ x b.val) ⟨i, hij⟩

private theorem open_sequence (h : ∀ x : X, IsGδ ({x} : Set X)) :
    ∃ U : X → ℕ → Set X, (∀ x n, IsOpen (U x n)) ∧ (∀ x n, x ∈ U x n) ∧
      ∀ x y, x ≠ y → ∃ n, y ∉ U x n := by
  choose U ho he using fun x ↦ (h x).eq_iInter_nat
  refine ⟨U, ho, fun x ↦ mem_iInter.mp ((he x) ▸ (mem_singleton x) :
    x ∈ ⋂ n, U x n), fun x y hn ↦ ?_⟩
  by_contra! h'
  exact hn (show y ∈ ({x} : Set X) from (he x).symm ▸ mem_iInter.mpr h').symm

/-- The two indices separating a pair of points yield an uncountable discrete
subspace if the size of the space exceeds the continuum. -/
theorem spread (h : ∀ x : X, IsGδ ({x} : Set X)) [CountableSpread X] : #X ≤ 𝔠 := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · simp
  by_contra hn
  obtain ⟨U, ho, hx, hs⟩ := open_sequence h
  choose! k hk using hs
  let c (x y : X) := (k x y, k y x)
  obtain ⟨x, y, hy, hc⟩ := pattern c hn
  let I := Stage (ℵ₀ : Cardinal.{u})
  let A (p : ℕ × ℕ) := {i : I | c (x i) y = p}
  have ha (p : ℕ × ℕ) : (A p).Countable := by
    apply countable_coe_iff.mp
    apply CountableSpread.countable_index (fun i : A p ↦ x i)
      (fun i ↦ U (x i) p.1 ∩ U (x i) p.2) (fun _ ↦ (ho _ _).inter (ho _ _))
    have he (i j : A p) (hij : i < j) : c (x i) (x j) = p := (hc _ _ hij).2.trans i.property
    have ne (i j : A p) (hij : i < j) : x i ≠ x j := (hc _ _ hij).1
    intro i j
    refine ⟨fun h ↦ ?_, by rintro rfl; exact ⟨hx _ _, hx _ _⟩⟩
    rcases lt_trichotomy i j with hij | hij | hij
    · have h' := h.1
      rw [← congrArg Prod.fst (he i j hij)] at h'
      exact (hk _ _ (ne i j hij) h').elim
    · exact hij
    · have h' := h.2
      rw [← congrArg Prod.snd (he j i hij)] at h'
      exact (hk _ _ (ne j i hij).symm h').elim
  have hall : (univ : Set I).Countable := (countable_iUnion ha).mono fun i _ ↦
    mem_iUnion.mpr ⟨c (x i) y, rfl⟩
  have hle := le_aleph0_iff_set_countable.mpr hall
  rw [mk_univ, cardinal_stage] at hle
  exact (Order.lt_succ _).not_ge hle

private theorem thin (B : X → ℕ → Set X)
    (hb : ∀ x, Sapirovskii.IsLocalPiBase x (range (B x)))
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (D V : Set X) (hv : IsOpen V) (hne : (V ∩ D).Nonempty) :
    ∃ p : ℕ → D × ℕ, (⋃ n, B (p n).1 (p n).2) ⊆ V ∧
      V ∩ D ⊆ closure (⋃ n, B (p n).1 (p n).2) := by
  classical
  let C := {U : Set X | U ⊆ V ∧ ∃ p : D × ℕ, B p.1 p.2 = U}
  obtain ⟨A, ha, hd, hm⟩ := Cardinals.exists_maximal_pairwiseDisjoint_subset C
  have hA : A.Countable := by
    apply hccc A _ hd
    intro U hu
    obtain ⟨p, rfl⟩ := (ha hu).2
    exact (hb p.1).1 _ (mem_range_self _)
  have hc : V ∩ D ⊆ closure (⋃₀ A) := by
    intro x hx
    by_contra hn
    obtain ⟨U, ⟨n, rfl⟩, hs⟩ := (hb x).2 _ (hv.inter isClosed_closure.isOpen_compl)
      ⟨hx.1, hn⟩
    have hmem : B x n ∈ A := hm _ ⟨hs.trans inter_subset_left, ⟨⟨x, hx.2⟩, n⟩, rfl⟩
      (fun W hw ↦ disjoint_left.mpr fun _ hy hy' ↦ (hs hy).2 (subset_closure ⟨W, hw, hy'⟩))
    obtain ⟨y, hy⟩ := ((hb x).1 _ (mem_range_self n)).2
    exact (hs hy).2 (subset_closure ⟨_, hmem, hy⟩)
  have hn : A.Nonempty := by
    by_contra! h
    simpa [h] using hne.mono hc
  obtain ⟨f, rfl⟩ := hA.exists_eq_range hn
  choose p hp using fun n ↦ (ha (mem_range_self (f := f) n)).2
  refine ⟨p, ?_⟩
  simpa only [hp, sUnion_range] using
    And.intro (sUnion_subset fun _ hu ↦ (ha hu).1) hc

/-- Countable local π-bases suffice for the continuum bound in a regular ccc space
with Gδ points. -/
theorem piCharacter [RegularSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (h : ∀ x : X, IsGδ ({x} : Set X)) [CountablePiCharacter X] : #X ≤ 𝔠 := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · simp
  have hex (x : X) : ∃ B : ℕ → Set X, Sapirovskii.IsLocalPiBase x (range B) := by
    obtain ⟨B, hb, hc⟩ := CountablePiCharacter.out x
    obtain ⟨U, hu, -⟩ := hb.2 univ isOpen_univ (mem_univ x)
    obtain ⟨f, rfl⟩ := hc.exists_eq_range ⟨U, hu⟩
    exact ⟨f, hb⟩
  choose B hb using hex
  choose! f hf using fun (x : ℕ → X) (k : ℕ → ℕ × ℕ)
    (ht : ∃ y, y ∉ closure (⋃ n, B (x n) (k n).1)) ↦ ht
  let z := hX.some
  obtain ⟨D, hz, hc, hd⟩ := close_countable {z}
    ((mk_singleton z).trans_le (one_le_aleph0.trans aleph0_le_continuum)) f
  have hD : Dense D := by
    intro x
    by_contra hn
    obtain ⟨K, hk, hcl, hs⟩ := exists_mem_nhds_isClosed_subset
      (isClosed_closure.isOpen_compl.mem_nhds hn)
    have hsub : D ⊆ Kᶜ := fun _ hy hk' ↦ hs hk' (subset_closure hy)
    obtain ⟨p, hp, hcov⟩ := thin B hb hccc D Kᶜ hcl.isOpen_compl ⟨z, hsub (hz rfl), hz rfl⟩
    have hm : x ∉ closure (⋃ n, B (p n).1 (p n).2) :=
      fun he ↦ closure_minimal (hp.trans (compl_subset_compl.mpr interior_subset))
        isOpen_interior.isClosed_compl he (mem_interior_iff_mem_nhds.mpr hk)
    have hmem := hd (fun n ↦ (p n).1) (fun n ↦ (p n).1.property) (fun n ↦ ((p n).2, 0))
    exact hf (fun n ↦ (p n).1) (fun n ↦ ((p n).2, 0)) ⟨x, hm⟩ (hcov ⟨hsub hmem, hmem⟩)
  obtain ⟨U, ho, hx, hs⟩ := open_sequence h
  let W (p : ℕ → D × ℕ) := closure (⋃ n, B (p n).1 (p n).2)
  have hcode (x : X) (n : ℕ) : ∃ p, x ∈ W p ∧ W p ⊆ U x n := by
    obtain ⟨K, hk, hcl, hs⟩ := exists_mem_nhds_isClosed_subset ((ho x n).mem_nhds (hx x n))
    have hi : x ∈ interior K := mem_interior_iff_mem_nhds.mpr hk
    obtain ⟨p, hp, hcov⟩ := thin B hb hccc D _ isOpen_interior
      (hD.inter_open_nonempty _ isOpen_interior ⟨x, hi⟩)
    refine ⟨p, ?_, (closure_minimal (hp.trans interior_subset) hcl).trans hs⟩
    exact closure_minimal hcov isClosed_closure (hD.open_subset_closure_inter isOpen_interior hi)
  choose p hp hsub using hcode
  have hinj : Function.Injective p := by
    intro x y he
    by_contra hn
    obtain ⟨n, hn⟩ := hs x y hn
    exact hn (hsub x n (he.symm ▸ hp y n))
  apply (mk_le_of_injective hinj).trans
  apply seq_size
  apply seq_size
  rw [mk_prod, lift_uzero, mk_nat, lift_aleph0]
  exact (mul_le_mul' hc aleph0_le_continuum).trans_eq (mul_eq_self aleph0_le_continuum)

end TopologyByExample.PiBounds
