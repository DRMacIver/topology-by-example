/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import all TopologyByExample.Cardinals.Inequalities
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.RadialMore
import all TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.TinyBundle061
public import TopologyByExample.Theorems.TelgarskyMenger
import all TopologyByExample.Theorems.TelgarskyMenger
public import TopologyByExample.Theorems.TinyBundle015

/-!
# `TopologyByExample.Theorems.LeafBundle027`

Sparse DAG bundle of 13 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.PiBounds
section _Consolidated_001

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

/-- Sequences from a set of size at most continuum still number at most continuum. -/
theorem seq_size (h : #X ≤ 𝔠) : #(ℕ → X) ≤ 𝔠 := by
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
  · simp only [mk_eq_zero, zero_le]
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

/-- Write Gδ singletons as intersections of sequences of open neighbourhoods. -/
theorem open_sequence (h : ∀ x : X, IsGδ ({x} : Set X)) :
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
  · simp only [mk_eq_zero, zero_le]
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

/-- Thin local π-bases under ccc to approximate the trace of an open set on D. -/
theorem thin (B : X → ℕ → Set X)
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
    simpa only [h, sUnion_empty, isClosed_empty, IsClosed.closure_eq,
        Set.not_nonempty_empty] using hne.mono hc
  obtain ⟨f, rfl⟩ := hA.exists_eq_range hn
  choose p hp using fun n ↦ (ha (mem_range_self (f := f) n)).2
  refine ⟨p, ?_⟩
  simpa only [hp, sUnion_range] using
    And.intro (sUnion_subset fun _ hu ↦ (ha hu).1) hc

/-- Enumerate a countable local π-base at each point. -/
theorem local_family [CountablePiCharacter X] (x : X) :
    ∃ B : ℕ → Set X, Sapirovskii.IsLocalPiBase x (range B) := by
  obtain ⟨B, hb, hc⟩ := CountablePiCharacter.out x
  obtain ⟨U, hu, -⟩ := hb.2 univ isOpen_univ (mem_univ x)
  obtain ⟨f, rfl⟩ := hc.exists_eq_range ⟨U, hu⟩
  exact ⟨f, hb⟩

/-- A regular ccc space of countable π-character has density at most continuum. -/
theorem piDensity [RegularSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) [CountablePiCharacter X] : Cardinals.density X ≤ 𝔠 := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · apply (Cardinals.density_le_of_dense dense_univ).trans
    simp [aleph0_le_continuum]
  choose B hb using local_family (X := X)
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
  exact (Cardinals.density_le_of_dense hD).trans (max_le aleph0_le_continuum hc)

/-- Countable local π-bases suffice for the continuum bound in a regular ccc space
with Gδ points. -/
theorem piCharacter [RegularSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (h : ∀ x : X, IsGδ ({x} : Set X)) [CountablePiCharacter X] : #X ≤ 𝔠 := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · simp only [mk_eq_zero, zero_le]
  choose B hb using local_family (X := X)
  obtain ⟨D, hD, hc'⟩ := Cardinals.exists_dense_mk_le_density X
  have hc := hc'.trans (piDensity hccc)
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

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.PiCofinite
section _Consolidated_002

/-!
# Retractions, compact tests and local π-bases in cofinite spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.HasCofiniteTopology

variable {X : Type*} [TopologicalSpace X] [HasCofiniteTopology X]

private theorem not_closed_compl (h : ¬ Finite X) (x : X) :
    ¬ IsClosed ({x}ᶜ : Set X) := by
  intro hc
  have ho : IsOpen ({x} : Set X) := isClosed_compl_iff.mp hc
  have hf := (out _).mp ho (singleton_nonempty x)
  exact h (finite_univ_iff.mp (by simpa using (finite_singleton x).union hf))

/-- Moving just one point gives a retraction with nonclosed range. -/
theorem not_closed_retracts (h : ¬ Finite X) : ¬ ClosedRetracts X := by
  classical
  intro hr
  have : Infinite X := not_finite_iff_infinite.mp h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  let f : X → X := fun z ↦ if z = x then y else z
  have hc : Continuous f := by
    apply continuous_def.mpr
    intro U hu
    apply (out _).mpr
    rintro ⟨z, hz⟩
    have hf := (out _).mp hu ⟨f z, hz⟩
    refine (hf.insert x).subset fun a ha ↦ ?_
    by_cases he : a = x
    · exact Or.inl he
    · exact Or.inr (by simpa only [mem_compl_iff, mem_preimage, he, ↓reduceIte, f] using ha)
  apply not_closed_compl h x
  refine hr.out _ f hc (fun z ↦ ?_) (fun z hz ↦ ite_eq_right (show z ≠ x from hz))
  change f z ≠ x
  unfold f
  split
  · exact hxy.symm
  · assumption

/-- Compact Hausdorff tests cannot detect nonclosed sets in an infinite cofinite space. -/
theorem not_k_three (h : ¬ Finite X) : ¬ CompactTests.KThree X := by
  intro hk
  have : Infinite X := not_finite_iff_infinite.mp h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  apply not_closed_compl h x
  apply hk.out
  intro K _ ht
  have : HasCofiniteTopology K := of_embedding IsEmbedding.subtypeVal
  have : Finite K := by
    by_contra hn
    have := hyperconnected hn
    have : Subsingleton K :=
      Set.subsingleton_of_univ_subsingleton PreirreducibleSpace.isPreirreducible_univ.subsingleton
    exact hn inferInstance
  exact (Set.toFinite _).isClosed

/-- The finite complements of a local π-base miss at most its base point. -/
theorem countable_of_pi [CountablePiCharacter X] : Countable X := by
  have : T1Space X := t1
  cases isEmpty_or_nonempty X with
  | inl h => infer_instance
  | inr h =>
    obtain ⟨x⟩ := h
    obtain ⟨B, ⟨ho, hb⟩, hc⟩ := CountablePiCharacter.out x
    have hu : (⋃ U ∈ B, Uᶜ).Countable := hc.biUnion fun U hU ↦
      ((out _).mp (ho U hU).1 (ho U hU).2).countable
    apply countable_univ_iff.mp
    refine (hu.insert x).mono fun y _ ↦ ?_
    by_cases he : y = x
    · exact Or.inl he
    obtain ⟨U, hU, hs⟩ :=
      hb _ isClosed_singleton.isOpen_compl (show x ∉ ({y} : Set X) from Ne.symm he)
    exact Or.inr (mem_iUnion₂.mpr ⟨U, hU, fun hy ↦ hs hy rfl⟩)

end TopologyByExample.HasCofiniteTopology

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.PiCompactHL
section _Consolidated_003

/-!
# Sequential compactness without separation assumptions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.SequenceLimits

open CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X]

private abbrev Indices := {s : Set ℕ // s.Infinite}

private def omitted (u : ℕ → X) (s : Indices) : Set X :=
  {x | ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ s.val ⊆* (u ⁻¹' W)ᶜ}

private theorem omitted_open (u : ℕ → X) (s : Indices) : IsOpen (omitted u s) := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro x ⟨W, hw, hx, hs⟩
  exact ⟨W, fun y hy ↦ ⟨W, hw, hy, hs⟩, hw, hx⟩

private theorem omitted_mono (u : ℕ → X) {s t : Indices} (h : t.val ⊆* s.val) :
    omitted u s ⊆ omitted u t := by
  rintro x ⟨W, hw, hx, hs⟩
  exact ⟨W, hw, hx, h.trans hs⟩

private theorem omitted_proper [CompactSpace X] (u : ℕ → X) (s : Indices) :
    ∃ x, x ∉ omitted u s := by
  by_contra! h
  unfold omitted at h
  simp only [mem_ofPred_eq] at h
  choose W ho hx ha using h
  obtain ⟨F, hf⟩ := isCompact_univ.elim_finite_subcover W ho fun x _ ↦
    mem_iUnion.mpr ⟨x, hx x⟩
  have hi := (almostSubset_biInter F.finite_toSet fun x _ ↦ ha x).infinite s.property
  obtain ⟨n, hn⟩ := hi.nonempty
  obtain ⟨x, hx, hw⟩ := mem_iUnion₂.mp (hf (mem_univ (u n)))
  exact mem_iInter₂.mp hn x hx hw

private def refines (u : ℕ → X) (s t : Indices) : Prop :=
  t.val ⊆* s.val ∧ omitted u s ⊂ omitted u t

private theorem below_chain (u : ℕ → X) (C : Set Indices) (hc : IsChain (refines u) C)
    (f : ℕ → C) : ∃ t : Indices, ∀ n, t.val ⊆* (f n).val.val := by
  classical
  let g (n : ℕ) := (f n).val.val
  have hd (s t : C) : s.val.val ⊆* t.val.val ∨ t.val.val ⊆* s.val.val := by
    by_cases he : s.val = t.val
    · rw [he]
      exact Or.inl .rfl
    exact (hc s.property t.property he).elim (fun h ↦ .inr h.1) (fun h ↦ .inl h.1)
  have hmin (F : Finset (Set ℕ)) (hf : ↑F ⊆ range g) :
      ∃ s : C, ∀ a ∈ F, s.val.val ⊆* a := by
    induction F using Finset.induction_on with
    | empty => exact ⟨f 0, by simp only [Finset.notMem_empty, IsEmpty.forall_iff, implies_true]⟩
    | @insert a F _ ih =>
      obtain ⟨n, rfl⟩ := hf (Finset.mem_insert_self a F)
      obtain ⟨s, hs⟩ := ih (fun _ h ↦ hf (Finset.mem_insert_of_mem h))
      rcases hd s (f n) with h | h
      · exact ⟨s, (Finset.forall_mem_insert _ _ _).mpr ⟨h, hs⟩⟩
      exact ⟨f n, (Finset.forall_mem_insert _ _ _).mpr ⟨.rfl, fun b hb ↦ h.trans (hs b hb)⟩⟩
  have hi : HasSFIP (range g) := by
    intro F hf
    obtain ⟨s, hs⟩ := hmin F hf
    exact (almostSubset_biInter F.finite_toSet hs).infinite s.val.property
  obtain ⟨t, ht, ht'⟩ := hasPseudoIntersection_of_countable hi (countable_range g)
  exact ⟨⟨t, ht⟩, fun n ↦ ht' _ (mem_range_self n)⟩

private theorem minimal [HereditarilyLindelofSpace X] (u : ℕ → X) :
    ∃ s : Indices, ∀ t : Indices, t.val ⊆* s.val → omitted u t ⊆ omitted u s := by
  have : Nonempty Indices := ⟨⟨univ, infinite_univ⟩⟩
  by_contra! h
  have hb (C : Set Indices) (hc : IsChain (refines u) C) (hne : C.Nonempty) :
      ∃ t, ∀ s ∈ C, refines u s t := by
    have := hne.to_subtype
    let U (s : C) := omitted u s.val
    obtain ⟨f, hf⟩ := (HereditarilyLindelofSpace.isLindelof (⋃ s, U s)).indexed_countable_subcover
      U (fun _ ↦ omitted_open _ _) Subset.rfl
    obtain ⟨t, ht⟩ := below_chain u C hc f
    have hsub (s) (hs : s ∈ C) : omitted u s ⊆ omitted u t :=
      (subset_iUnion U (⟨s, hs⟩ : C)).trans (hf.trans
        (iUnion_subset fun n ↦ omitted_mono u (ht n)))
    by_cases he : ∃ a ∈ C, ∀ z ∈ C, omitted u z ⊆ omitted u a
    · obtain ⟨a, ha, ha'⟩ := he
      obtain ⟨d, hd, hd'⟩ := h a
      refine ⟨d, fun z hz ↦ ⟨hd.trans ?_, (ha' z hz).trans (omitted_mono u hd),
        fun h ↦ hd' (h.trans (ha' z hz))⟩⟩
      by_cases hza : z = a
      · rw [hza]
      exact (hc hz ha hza).elim (fun h ↦ h.1)
        (fun h ↦ (h.2.2 (ha' z hz)).elim)
    push Not at he
    refine ⟨t, fun s hs ↦ ⟨?_, hsub s hs, ?_⟩⟩
    · obtain ⟨z, hz, hn⟩ := he s hs
      obtain ⟨x, hx, hx'⟩ := not_subset.mp hn
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hf (mem_iUnion.mpr ⟨⟨z, hz⟩, hx⟩))
      have hne : s ≠ (f n).val := by
        intro e
        rw [e] at hx'
        exact hx' hn
      exact (ht n).trans ((hc hs (f n).property hne).elim (fun h ↦ h.1)
        (fun h ↦ (hx' (h.2.1 hn)).elim))
    obtain ⟨z, hz, hn⟩ := he s hs
    exact fun h ↦ hn ((hsub z hz).trans h)
  obtain ⟨s, hs⟩ := exists_maximal_of_nonempty_chains_bounded hb
    (fun h k ↦ ⟨k.1.trans h.1, h.2.trans k.2⟩)
  obtain ⟨b, hb, hb'⟩ := h s
  exact hb' (hs b ⟨hb, omitted_mono u hb, hb'⟩).2.1

/-- A compact hereditarily Lindelöf space is sequentially compact. -/
theorem compactHL [CompactSpace X] [HereditarilyLindelofSpace X] : SeqCompactSpace X := by
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨s, hs⟩ := minimal u
  obtain ⟨x, hx⟩ := omitted_proper u s
  refine ⟨x, mem_univ _, exists_strictMono_tendsto_of_finite s.property ?_⟩
  intro W hw hxw
  by_contra hn
  let t : Indices := ⟨{n | n ∈ s.val ∧ u n ∉ W}, hn⟩
  exact hx (hs t (almostSubset_of_subset (fun _ h ↦ h.1))
    ⟨W, hw, hxw, almostSubset_of_subset (fun _ h ↦ h.2)⟩)

end TopologyByExample.SequenceLimits

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.PiCorson
section _Consolidated_004

/-!
# Corson embeddings from games with finite histories

Compactness turns control of pairs by finite histories into a system of
continuous retractions. Taking differences of coordinates along a well-ordered
chain of retractions gives countable supports by countable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.CorsonGames

universe u

variable {X : Type u} [TopologicalSpace X]

private structure Scheme (X : Type u) [TopologicalSpace X] where
  R : (n : ℕ) → (Fin n → X) → (Fin n → X) → Set (X × X)
  op : ∀ n a b, IsOpen (R n a b)
  diag : ∀ n a b x, (x, x) ∈ R n a b
  separate : ∀ (A : Set X) (x y : X), x ∈ closure A → y ∈ closure A →
    (∀ n a b, (∀ j, a j ∈ A) → (∀ j, b j ∈ A) → (x,y) ∈ R n a b) → x = y

private def agrees (F : Set C(X, ℝ)) (x y : X) := ∀ f ∈ F, f x = f y

private def separates (F : Set C(X, ℝ)) (A : Set X) :=
  ∀ x ∈ A, ∀ y ∈ A, agrees F x y → x = y

variable [CompactSpace X] [T2Space X]

private theorem finite_coords (R : Set (X × X)) (ho : IsOpen R) (hd : ∀ x, (x, x) ∈ R) :
    ∃ F : Set C(X, ℝ), F.Finite ∧ ∀ x y, agrees F x y → (x,y) ∈ R := by
  let U (f : C(X, ℝ)) := {p : X × X | f p.1 ≠ f p.2}
  have h : Rᶜ ⊆ ⋃ f, U f := by
    rintro ⟨x,y⟩ hx
    have hn : x ≠ y := by rintro rfl; exact hx (hd _)
    obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := x)) (isClosed_singleton (x := y))
      (disjoint_singleton_left.mpr hn)
    exact mem_iUnion.mpr ⟨f, fun he ↦ zero_ne_one
      ((h0 (mem_singleton x)).symm.trans (he.trans (h1 (mem_singleton y))))⟩
  obtain ⟨F, hf⟩ := ho.isClosed_compl.isCompact.elim_finite_subcover U
    (fun f ↦ isOpen_ne_fun (f.continuous.comp continuous_fst)
      (f.continuous.comp continuous_snd)) h
  refine ⟨↑F, F.finite_toSet, fun x y he ↦ ?_⟩
  by_contra hn
  obtain ⟨f, hf, hne⟩ := mem_iUnion₂.mp (hf hn)
  exact hne (he f hf)

private theorem make_coords (s : Scheme X) :
    ∃ F : Set X → Set C(X, ℝ), Monotone F ∧
      (∀ A : Set X, A.Countable → (F A).Countable) ∧
      (∀ A, separates (F A) (closure A)) ∧
      ∀ A f, f ∈ F A → ∃ T : Finset X, ↑T ⊆ A ∧ f ∈ F T := by
  classical
  choose H hh ht using fun n a b ↦ finite_coords _ (s.op n a b) (s.diag n a b)
  let F (A : Set X) := {f | ∃ n a b,
    (∀ j, a j ∈ A) ∧ (∀ j, b j ∈ A) ∧ f ∈ H n a b}
  refine ⟨F, ?_, ?_, ?_, ?_⟩
  · rintro A B h f ⟨n, a, b, ha, hb, hf⟩
    exact ⟨n, a, b, fun j ↦ h (ha j), fun j ↦ h (hb j), hf⟩
  · intro A ha
    have := ha.to_subtype
    have hc : (⋃ n, ⋃ a : Fin n → A, ⋃ b : Fin n → A,
        H n (Subtype.val ∘ a) (Subtype.val ∘ b)).Countable :=
      countable_iUnion fun n ↦ countable_iUnion fun a ↦ countable_iUnion fun b ↦
        (hh _ _ _).countable
    apply hc.mono
    rintro f ⟨n, a, b, ha, hb, hf⟩
    exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨fun j ↦ ⟨a j, ha j⟩,
      mem_iUnion.mpr ⟨fun j ↦ ⟨b j, hb j⟩, hf⟩⟩⟩
  · intro A x hx y hy he
    exact s.separate _ _ _ hx hy fun n a b ha hb ↦ ht _ _ _ _ _ fun f hf ↦
      he f ⟨n, a, b, ha, hb, hf⟩
  rintro A f ⟨n, a, b, ha, hb, hf⟩
  let T := (finite_range a).union (finite_range b)
  refine ⟨T.toFinset, ?_⟩
  rw [T.coe_toFinset]
  exact ⟨union_subset (range_subset_iff.mpr ha) (range_subset_iff.mpr hb), n, a, b,
    fun j ↦ .inl (mem_range_self j), fun j ↦ .inr (mem_range_self j), hf⟩

omit [T2Space X] in
private theorem witnesses (F : Set C(X, ℝ)) (hc : F.Countable) :
    ∃ W : Set X, W.Countable ∧ ∀ x, ∃ y ∈ closure W, agrees F x y := by
  have := hc.to_subtype
  let e : X → F → ℝ := fun x f ↦ f.val x
  obtain ⟨T, ht, hs, hd⟩ := exists_countable_dense_subset (range e)
  choose g hg using fun t : T ↦ hs t.property
  have := ht.to_subtype
  refine ⟨range g, countable_range _, fun x ↦ ?_⟩
  have he : Continuous e := continuous_pi fun f ↦ f.val.continuous
  have hcl : e x ∈ e '' closure (range g) := by
    apply closure_minimal _ (isClosed_closure.isCompact.image he).isClosed (hd (mem_range_self x))
    exact fun y hy ↦ ⟨g ⟨y, hy⟩, subset_closure (mem_range_self _), hg _⟩
  obtain ⟨y, hy, he'⟩ := hcl
  exact ⟨y, hy, fun f hf ↦ congrFun he'.symm ⟨f, hf⟩⟩

private def Good (W : Finset X → Set X) (A : Set X) :=
  ∀ T : Finset X, ↑T ⊆ A → W T ⊆ A

private structure Ret (F : Set X → Set C(X, ℝ)) (A : Set X) where
  r : X → X
  cont : Continuous r
  mem : ∀ x, r x ∈ closure A
  eq : ∀ x, agrees (F A) x (r x)

omit [T2Space X] in
private theorem retract {F : Set X → Set C(X, ℝ)} (hm : Monotone F)
    (hs : ∀ A, separates (F A) (closure A))
    (hf : ∀ A f, f ∈ F A → ∃ T : Finset X, ↑T ⊆ A ∧ f ∈ F T)
    {W : Finset X → Set X} (hw : ∀ T x, ∃ y ∈ closure (W T), agrees (F T) x y)
    {A : Set X} (ha : Good W A) : Nonempty (Ret F A) := by
  classical
  have hex (x : X) : ∃ y ∈ closure A, agrees (F A) x y := by
    let I := {T : Finset X // ↑T ⊆ A}
    let K (T : I) := closure A ∩ {y | agrees (F T.val) x y}
    let z : I := ⟨∅, by simp only [Finset.coe_empty, empty_subset]⟩
    have : Nonempty I := ⟨z⟩
    have hc (T : I) : IsClosed (K T) := by
      have he : {y | agrees (F T.val) x y} =
          ⋂ f ∈ F T.val, {y | f x = f y} := by ext y; simp only [agrees, mem_ofPred_eq, mem_iInter]
      unfold K
      rw [he]
      exact isClosed_closure.inter (isClosed_biInter fun f _ ↦
        isClosed_eq continuous_const f.continuous)
    have hd : Directed (· ⊇ ·) K := by
      intro a b
      let t : I := ⟨a.val ∪ b.val, by
        rw [Finset.coe_union]; exact union_subset a.property b.property⟩
      have he : (↑t.val : Set X) = ↑a.val ∪ ↑b.val := Finset.coe_union _ _
      exact ⟨t, fun y hy ↦ ⟨hy.1, fun f h ↦ hy.2 f (hm (he ▸ subset_union_left) h)⟩,
        fun y hy ↦ ⟨hy.1, fun f h ↦ hy.2 f (hm (he ▸ subset_union_right) h)⟩⟩
    have hne (T : I) : (K T).Nonempty := by
      obtain ⟨y, hy, he⟩ := hw T.val x
      exact ⟨y, closure_mono (ha _ T.property) hy, he⟩
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K hd hne
      (fun T ↦ (hc T).isCompact) hc
    refine ⟨y, (mem_iInter.mp hy z).1, fun f h ↦ ?_⟩
    obtain ⟨T, ht, h'⟩ := hf _ _ h
    exact (mem_iInter.mp hy ⟨T, ht⟩).2 f h'
  choose r hr he using hex
  let e : closure A → F A → ℝ := fun x f ↦ f.val x.val
  have hcont : Continuous e := continuous_pi fun f ↦ f.val.continuous.comp continuous_subtypeVal
  have : CompactSpace (closure A) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have hem := hcont.isClosedEmbedding fun x y h ↦ Subtype.ext
    (hs A x.val x.property y.val y.property fun f hf ↦ congrFun h ⟨f, hf⟩)
  refine ⟨r, ?_, hr, he⟩
  have hc : Continuous (fun x ↦ (⟨r x, hr x⟩ : closure A)) := by
    apply hem.isEmbedding.continuous_iff.mpr
    exact continuous_pi fun f ↦ f.val.continuous.congr (fun x ↦ he x f.val f.property)
  exact continuous_subtypeVal.comp hc

section Hull

variable {Y : Type u}

private theorem hull {W : Finset Y → Set Y} (hw : ∀ T, (W T).Countable) :
    ∃ H : Set Y → Set Y, Monotone H ∧ (∀ A, A ⊆ H A) ∧ (∀ A, Good W (H A)) ∧
      ∀ A, #(H A) ≤ max #A ℵ₀ := by
  classical
  let step (S : Set Y) := S ∪ ⋃ T : Finset Y, ⋃ (_ : ↑T ⊆ S), W T
  have sm : Monotone step := by
    intro S T h
    exact union_subset_union h (iUnion₂_mono' fun s hs ↦ ⟨s, hs.trans h, subset_rfl⟩)
  let A (S : Set Y) (n : ℕ) := step^[n] S
  have am (S) : Monotone (A S) := monotone_nat_of_le_succ fun n ↦ by
    unfold A
    rw [Function.iterate_succ_apply']
    exact subset_union_left
  have sg (S) : step S ⊆ ⋃ t : Finset S, (S ∪ W (t.image Subtype.val)) := by
    rintro y (hy | hy)
    · exact mem_iUnion.mpr ⟨∅, .inl hy⟩
    obtain ⟨T, hT, hy⟩ := mem_iUnion₂.mp hy
    let t := T.subtype (· ∈ S)
    refine mem_iUnion.mpr ⟨t, .inr ?_⟩
    have he : t.image Subtype.val = T := by
      ext x
      simp only [Finset.mem_image, Finset.mem_subtype, Subtype.exists, exists_and_left,
        exists_prop, exists_eq_right_right, and_iff_left_iff_imp, t]
      exact fun hx ↦ hT hx
    rwa [he]
  have bound {S : Set Y} {κ : Cardinal.{u}} (h : #S ≤ κ) (hk : ℵ₀ ≤ κ) : #(step S) ≤ κ := by
    have hf : #(Finset S) ≤ κ := by
      cases finite_or_infinite S with
      | inl _ => exact mk_le_aleph0.trans hk
      | inr _ => rwa [mk_finset_of_infinite]
    refine (mk_le_mk_of_subset (sg S)).trans ((mk_iUnion_le _).trans ?_)
    refine (mul_le_mul' hf (ciSup_le' fun t ↦ ?_)).trans (mul_eq_self hk).le
    exact (mk_union_le _ _).trans ((add_le_add h ((le_aleph0_iff_set_countable.mpr
      (hw _)).trans hk)).trans (add_eq_self hk).le)
  refine ⟨fun S ↦ ⋃ n, A S n, fun S T h ↦ iUnion_mono fun n ↦ sm.iterate n h,
    fun S ↦ subset_iUnion (A S) 0, ?_, ?_⟩
  · intro S T ht
    change ↑T ⊆ ⋃ n, A S n at ht
    rw [← sUnion_range] at ht
    obtain ⟨_, ⟨n, rfl⟩, hs⟩ := DirectedOn.exists_mem_subset_of_finite_of_subset_sUnion
      (range_nonempty (A S)) (am S).directed_le.directedOn_range T.finite_toSet ht
    apply Subset.trans _ (subset_iUnion (A S) (n+1))
    unfold A
    rw [Function.iterate_succ_apply']
    exact fun _ hy ↦ .inr (mem_iUnion₂.mpr ⟨T, hs, hy⟩)
  intro S
  have hk : ℵ₀ ≤ max #S ℵ₀ := le_max_right _ _
  have hb (n : ℕ) : #(A S n) ≤ max #S ℵ₀ := by
    induction n with
    | zero => exact le_max_left _ _
    | succ n ih =>
      unfold A
      rw [Function.iterate_succ_apply']
      exact bound ih hk
  have hle := mk_iUnion_le_lift (A S)
  simp only [lift_uzero, mk_nat, lift_aleph0] at hle
  apply hle.trans
  exact (mul_le_mul' hk (ciSup_le' hb)).trans (mul_eq_self hk).le

end Hull

private def Sparse (A : Set X) :=
  ∃ G : Set C(X, ℝ), separates G (closure A) ∧
    ∀ x ∈ closure A, {g ∈ G | g x ≠ 0}.Countable

section Chain

omit [CompactSpace X] [T2Space X]

variable {I : Type u} [LinearOrder I] [WellFoundedLT I] [Nonempty I]
  {F : Set X → Set C(X, ℝ)} {A : I → Set X} {Z : Set X}

private def before (A : I → Set X) (Z : Set X) (i : I) := Z ∪ ⋃ j < i, A j

omit [TopologicalSpace X] [WellFoundedLT I] [Nonempty I] in
private theorem before_finite (ha : Monotone A) (hz : ∀ i, Z ⊆ A i)
    (i : I) {T : Finset X} (ht : ↑T ⊆ before A Z i) :
    ↑T ⊆ Z ∨ ∃ j < i, ↑T ⊆ A j := by
  let D := insert Z (A '' Iio i)
  have hd : DirectedOn (· ⊆ ·) D := by
    rintro S (rfl | ⟨j, hj, rfl⟩) U hu
    · refine ⟨U, hu, ?_, subset_rfl⟩
      rcases hu with rfl | ⟨k, -, rfl⟩
      · exact subset_rfl
      exact hz _
    rcases hu with rfl | ⟨k, hk, rfl⟩
    · exact ⟨A j, .inr ⟨j, hj, rfl⟩, subset_rfl, hz _⟩
    exact ⟨A (max j k), .inr ⟨_, max_lt hj hk, rfl⟩, ha (le_max_left _ _), ha (le_max_right _ _)⟩
  have he : ⋃₀ D = before A Z i := by simp only [sUnion_insert, sUnion_image, mem_Iio, before, D]
  obtain ⟨_, (rfl | ⟨j, hj, rfl⟩), h⟩ :=
    DirectedOn.exists_mem_subset_of_finite_of_subset_sUnion (insert_nonempty _ _) hd
      T.finite_toSet (he.symm ▸ ht)
  · exact .inl h
  exact .inr ⟨j, hj, h⟩

omit [Nonempty I] in
private theorem count_changes [FrechetUrysohnSpace X] (hm : Monotone F)
    (hs : ∀ S, separates (F S) (closure S)) (ha : Monotone A) (hz : ∀ i, Z ⊆ A i)
    (r : ∀ i, Ret F (A i)) (q : ∀ i, Ret F (before A Z i))
    (x : X) (hx : x ∈ closure (⋃ i, A i)) :
    {i | (r i).r x ≠ (q i).r x}.Countable := by
  let B := {i | (r i).r x ≠ (q i).r x}
  have step (S : Set I) (y : X) (hy : y ∈ closure (Z ∪ ⋃ j ∈ S, A j))
      (he : ∀ j ∈ S, agrees (F (A j)) x y)
      (ih : ∀ j ∈ S, (B ∩ Iio j).Countable) : (B ∩ S).Countable := by
    obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp hy
    have hD (n : ℕ) : ∃ D : Set I, D.Countable ∧ ∀ i ∈ B ∩ S, i ∉ D → v n ∈ before A Z i := by
      rcases hv n with h | h
      · exact ⟨∅, countable_empty, fun i _ _ ↦ .inl h⟩
      obtain ⟨j, hj, hvj⟩ := mem_iUnion₂.mp h
      refine ⟨insert j (B ∩ Iio j), (ih j hj).insert _, fun i hi hn ↦ .inr ?_⟩
      refine mem_iUnion₂.mpr ⟨j, ?_, hvj⟩
      exact lt_of_not_ge fun h ↦ hn (h.eq_or_lt.elim (.inl ·) (fun h ↦ .inr ⟨hi.1, h⟩))
    choose D hd hvd using hD
    apply (countable_iUnion hd).mono
    intro i hi
    by_contra hn
    have hy' : y ∈ closure (before A Z i) :=
      mem_closure_of_tendsto ht (.of_forall fun n ↦ hvd n i hi (fun h ↦ hn (mem_iUnion.mpr ⟨n,h⟩)))
    have hb : before A Z i ⊆ A i :=
      union_subset (hz i) (iUnion₂_subset fun j hj ↦ ha hj.le)
    apply hi.1
    have e₁ : (r i).r x = y := hs _ _ ((r i).mem x) _ (closure_mono hb hy') fun f hf ↦
      ((r i).eq x f hf).symm.trans (he i hi.2 f hf)
    have e₂ : (q i).r x = y := hs _ _ ((q i).mem x) _ hy' fun f hf ↦
      ((q i).eq x f hf).symm.trans (he i hi.2 f (hm hb hf))
    exact e₁.trans e₂.symm
  have hi (i : I) : (B ∩ Iio i).Countable := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      exact step _ _ ((q i).mem x) (fun j hj f hf ↦ (q i).eq x f (hm
        (show A j ⊆ before A Z i from fun _ h ↦ .inr (mem_iUnion₂.mpr ⟨j,hj,h⟩)) hf)) ih
  have hu : (⋃ i, A i) ⊆ Z ∪ ⋃ j ∈ (univ : Set I), A j := by simp only [mem_univ, iUnion_true,
      le_sup_right]
  simpa only [ne_eq, subset_univ,
      inf_of_le_left] using step univ x (closure_mono hu hx) (fun _ _ _ _ ↦ rfl) (fun i _ ↦ hi i)

private theorem sparse_union [FrechetUrysohnSpace X] (hm : Monotone F)
    (hs : ∀ S, separates (F S) (closure S))
    (hf : ∀ S f, f ∈ F S → ∃ T : Finset X, ↑T ⊆ S ∧ f ∈ F T)
    (ha : Monotone A) (hz : ∀ i, Z ⊆ A i) (hc : (F Z).Countable)
    (r : ∀ i, Ret F (A i)) (q : ∀ i, Ret F (before A Z i))
    (ih : ∀ i, Sparse (A i)) : Sparse (⋃ i, A i) := by
  choose G hg ht using ih
  let d (i : I) (g : C(X, ℝ)) : C(X, ℝ) := ⟨fun x ↦ g ((r i).r x) - g ((q i).r x),
    (g.continuous.comp (r i).cont).sub (g.continuous.comp (q i).cont)⟩
  refine ⟨F Z ∪ ⋃ i, d i '' G i, ?_, ?_⟩
  · intro x hx y hy he
    have h (i : I) : agrees (F (A i)) x y := by
      induction i using WellFoundedLT.induction with
      | ind i ind =>
        have hq : (q i).r x = (q i).r y := by
          apply hs _ _ ((q i).mem x) _ ((q i).mem y)
          intro f h
          refine ((q i).eq x f h).symm.trans (Eq.trans ?_ ((q i).eq y f h))
          obtain ⟨T, hT, h'⟩ := hf _ _ h
          rcases before_finite ha hz _ hT with h | ⟨j, hj, h⟩
          · exact he _ (.inl (hm h h'))
          exact ind j hj f (hm h h')
        have hr : (r i).r x = (r i).r y := by
          apply hg i _ ((r i).mem x) _ ((r i).mem y)
          intro g h
          have hd := he (d i g) (.inr (mem_iUnion.mpr ⟨i, mem_image_of_mem _ h⟩))
          change g ((r i).r x) - g ((q i).r x) = g ((r i).r y) - g ((q i).r y) at hd
          rw [hq] at hd
          exact sub_left_injective hd
        intro f h
        exact ((r i).eq x f h).trans ((congrArg f hr).trans ((r i).eq y f h).symm)
    apply hs _ _ hx _ hy
    intro f h'
    obtain ⟨T, hT, hf'⟩ := hf _ _ h'
    rw [← sUnion_range] at hT
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := DirectedOn.exists_mem_subset_of_finite_of_subset_sUnion
      (range_nonempty A) ha.directed_le.directedOn_range T.finite_toSet hT
    exact h i f (hm hi hf')
  intro x hx
  have h := count_changes hm hs ha hz r q x hx
  let U (i : I) := {g ∈ G i | g ((r i).r x) ≠ 0} ∪ {g ∈ G i | g ((q i).r x) ≠ 0}
  have hu (i) : (d i '' U i).Countable := by
    have hb : before A Z i ⊆ A i :=
      union_subset (hz i) (iUnion₂_subset fun j hj ↦ ha hj.le)
    exact ((ht i _ ((r i).mem x)).union
      (ht i _ (closure_mono hb ((q i).mem x)))).image _
  apply (hc.union (h.biUnion fun i _ ↦ hu i)).mono
  rintro f ⟨hf', hn⟩
  rcases hf' with h | h
  · exact .inl h
  obtain ⟨i, g, hg', rfl⟩ := mem_iUnion.mp h
  change g ((r i).r x) - g ((q i).r x) ≠ 0 at hn
  refine .inr (mem_iUnion₂.mpr ⟨i, fun he ↦ hn (by rw [he, sub_self]), g, ?_, rfl⟩)
  by_cases hz : g ((r i).r x) = 0
  · exact .inr ⟨hg', fun h ↦ hn (by rw [hz, h, sub_self])⟩
  exact .inl ⟨hg', hz⟩

end Chain

private theorem corson [FrechetUrysohnSpace X] (s : Scheme X) : CorsonCompactSpace X := by
  classical
  obtain ⟨F, hm, hc, hs, hf⟩ := make_coords s
  choose W hw hd using fun T : Finset X ↦ witnesses _ (hc T T.countable_toSet)
  obtain ⟨H, hmH, hH, hg, hb⟩ := hull hw
  have main (κ : Cardinal.{u}) (S : Set X) (hk : #S = κ) : Sparse S := by
    induction κ using WellFoundedLT.induction generalizing S with
    | ind κ ih =>
      by_cases h : κ ≤ ℵ₀
      · have ht := hc _ (le_aleph0_iff_set_countable.mp (hk.trans_le h))
        exact ⟨F S, hs S, fun _ _ ↦ ht.mono fun _ h ↦ h.1⟩
      have hlt := lt_of_not_ge h
      let I := κ.ord.ToType
      let e : I ≃ S := Classical.choice (Cardinal.eq.mp ((mk_ord_toType κ).trans hk.symm))
      have : Nonempty I := by
        by_contra! hn
        exact h (by rw [← mk_ord_toType κ]; exact mk_le_aleph0)
      let f (i : I) := (e i).val
      let A (i : I) := H (f '' Iic i)
      let Z := H ∅
      have ha : Monotone A := fun _ _ h ↦ hmH (image_mono (Iic_subset_Iic.mpr h))
      have hz (i) : Z ⊆ A i := hmH (empty_subset _)
      have hi (i) : #(A i) < κ := by
        have h₁ : #(Iio i) < κ := (mk_Iio_lt i (by
          rw [mk_ord_toType, Ordinal.type_toType])).trans_eq (mk_ord_toType κ)
        have h₂ : #(Iic i) < κ := by
          rw [← insert_Iio]
          apply mk_insert_le.trans_lt
          have h₃ : ℵ₀ ≤ max #(Iio i) ℵ₀ := le_max_right _ _
          exact (add_le_add_left (le_max_left _ ℵ₀) 1).trans_lt
            ((add_one_eq h₃).trans_lt (max_lt h₁ hlt))
        exact (hb _).trans_lt (max_lt (mk_image_le.trans_lt h₂) hlt)
      have hz' : (F Z).Countable := hc _ (le_aleph0_iff_set_countable.mp
        ((hb ∅).trans (by simp only [mk_eq_zero, zero_le, sup_of_le_right, Std.le_refl])))
      have hg' (i) : Good W (before A Z i) := by
        intro T ht
        rcases before_finite ha hz i ht with h | ⟨j, hj, h⟩
        · exact (hg ∅ T h).trans subset_union_left
        exact (hg _ T h).trans (fun _ hy ↦ .inr (mem_iUnion₂.mpr ⟨j,hj,hy⟩))
      have hsub : S ⊆ ⋃ i, A i := by
        intro x hx
        obtain ⟨i, hi⟩ := e.surjective ⟨x,hx⟩
        exact mem_iUnion.mpr ⟨i, hH _ ⟨i, self_mem_Iic, congrArg Subtype.val hi⟩⟩
      let r (i) : Ret F (A i) := Classical.choice (retract hm hs hf hd (hg _))
      let q (i) : Ret F (before A Z i) := Classical.choice (retract hm hs hf hd (hg' i))
      obtain ⟨G, hG, hsp⟩ := sparse_union hm hs hf ha hz hz' r q
        (fun i ↦ ih _ (hi i) (A i) rfl)
      exact ⟨G, fun x hx y hy ↦ hG x (closure_mono hsub hx) y (closure_mono hsub hy),
        fun x hx ↦ hsp x (closure_mono hsub hx)⟩
  obtain ⟨G, hG, ht⟩ := main _ univ rfl
  rw [closure_univ] at hG ht
  let e (x : X) (g : G) := g.val x
  have he : Continuous e := continuous_pi fun g ↦ g.val.continuous
  refine ⟨inferInstance, inferInstance, G, e, (he.isClosedEmbedding ?_).isEmbedding, ?_⟩
  · exact fun x y h ↦ hG x trivial y trivial fun f hf ↦ congrFun h ⟨f,hf⟩
  intro x
  apply ((ht x trivial).preimage (Subtype.val_injective (p := (· ∈ G)))).mono
  exact fun g h ↦ ⟨g.property, h⟩


/-- A compact Hausdorff subspace of a W-group is Corson compact. -/
theorem group [h : EmbedsInWGroup X] : CorsonCompactSpace X := by
  have := EmbedsInWGroup.wSpace (X := X)
  have := WSpace.frechet (X := X)
  obtain ⟨G, t, hg, hw, e, he⟩ := h.out
  obtain ⟨g, htg⟩ := hg.out
  let : Group G := g
  have : IsTopologicalGroup G := htg
  obtain ⟨D, hd, hwin⟩ := hw.out 1
  let d (a b : X) := (e a)⁻¹ * e b
  let δ (p : X × X) := d p.1 p.2
  have hc : Continuous δ :=
    (he.continuous.comp continuous_fst).inv.mul (he.continuous.comp continuous_snd)
  let R (n : ℕ) (a b : Fin n → X) := δ ⁻¹' interior (D n (fun i ↦ d (a i) (b i)))
  refine corson ⟨R, fun _ _ _ ↦ isOpen_interior.preimage hc, ?_, ?_⟩
  · intro n a b x
    rw [show R n a b = _ from rfl, mem_preimage, mem_interior_iff_mem_nhds]
    simp only [δ, d, inv_mul_cancel]
    exact hd _ _
  intro A x y hx hy hxy
  by_contra hn
  obtain ⟨U, hu, heq⟩ := he.isInducing.isOpen_iff.mp
    (isClosed_singleton (x := y)).isOpen_compl
  have hx' : e x ∈ U := show x ∈ e ⁻¹' U from heq.symm ▸ hn
  have hy' : e y ∉ U := fun h ↦ (show y ∈ ({y}ᶜ : Set X) from heq ▸ h) rfl
  let L (w : G) := e x * w
  have hL : L ⁻¹' U ∈ 𝓝 (1 : G) :=
    (hu.preimage (continuous_const.mul continuous_id)).mem_nhds (by simpa [L])
  obtain ⟨K, hk, hcl, hku⟩ := exists_mem_nhds_isClosed_subset hL
  have hnot : δ (x,y) ∉ K := fun h ↦ hy' (by simpa [L, δ, d] using hku h)
  have hm : (x,y) ∈ closure (A ×ˢ A) := by rw [closure_prod_eq]; exact ⟨hx, hy⟩
  let V (n : ℕ) (a : Fin n → ↥(A ×ˢ A)) :=
    {z : ↥(A ×ˢ A) | δ z.val ∈ D n (fun i ↦ δ (a i).val) ∧ δ z.val ∉ K}
  have hv (n a) : (V n a).Nonempty := by
    let l := fun i : Fin n ↦ (a i).val.1
    let r := fun i : Fin n ↦ (a i).val.2
    have hh := hxy n l r (fun i ↦ (a i).property.1) (fun i ↦ (a i).property.2)
    obtain ⟨p, ⟨hp, hp'⟩, hpa⟩ := mem_closure_iff.mp hm _
      ((isOpen_interior.preimage hc).inter (hcl.preimage hc).isOpen_compl) ⟨hh, hnot⟩
    exact ⟨⟨p, hpa⟩, interior_subset hp, hp'⟩
  obtain ⟨s, hs⟩ := WSpace.play V hv
  have ht := hwin (fun n ↦ δ (s n).val) fun n ↦ (hs n).1
  obtain ⟨n, hn⟩ := (ht.eventually hk).exists
  exact (hs n).2 hn

/-- A compact Hausdorff proximal space is Corson compact. -/
theorem proximal [h : ProximalSpace X] : CorsonCompactSpace X := by
  have := ProximalSpace.wSpace (X := X)
  have := WSpace.frechet (X := X)
  obtain ⟨u, he, D, hd, hwin⟩ := h.out
  subst_vars
  choose E hm ho hs ht using fun n a ↦ comp_open_symm_mem_uniformity_sets (hd n a)
  refine corson ⟨fun n a _ ↦ E n a, fun n a _ ↦ ho n a,
    fun n a _ _ ↦ refl_mem_uniformity (hm n a), ?_⟩
  intro A x y hx hy hxy
  by_contra hn
  obtain ⟨U, V, hu, hv, hx', hy', huv⟩ := t2_separation hn
  obtain ⟨K, hk, hkc, hku⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx')
  obtain ⟨L, hl, hlc, hlv⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds hy')
  let B (n : ℕ) (a : Fin n → A) := {z | (x,z) ∈ E n (Subtype.val ∘ a)}
  have hB (n a) : B n a ∈ 𝓝 x ∧ B n a ∈ 𝓝 y := by
    have hb : IsOpen (B n a) := (ho n _).preimage (continuous_const.prodMk continuous_id)
    exact ⟨hb.mem_nhds (refl_mem_uniformity (hm _ _)),
      hb.mem_nhds (hxy n _ _ (fun i ↦ (a i).property) (fun i ↦ (a i).property))⟩
  let P (n : ℕ) (a : Fin n → A) :=
    match n with
    | 0 => B 0 Fin.elim0
    | n + 1 => B n (a ∘ Fin.castSucc)
  have hP (n a) : P n a ∈ 𝓝 x ∧ P n a ∈ 𝓝 y := by cases n <;> exact hB _ _
  let W (n : ℕ) := if n % 2 = 0 then K else L
  let R (n : ℕ) (a : Fin n → A) := {z : A | z.val ∈ B n a ∩ P n a ∩ W n}
  have hr (n a) : (R n a).Nonempty := by
    have hex : ((B n a ∩ P n a ∩ W n) ∩ A).Nonempty := by
      unfold W
      split
      · exact mem_closure_iff_nhds.mp hx _ (inter_mem (inter_mem (hB _ _).1 (hP _ _).1) hk)
      exact mem_closure_iff_nhds.mp hy _ (inter_mem (inter_mem (hB _ _).2 (hP _ _).2) hl)
    obtain ⟨z, hz, ha⟩ := hex
    exact ⟨⟨z, ha⟩, hz⟩
  obtain ⟨s, hσ⟩ := WSpace.play R hr
  let z := Subtype.val ∘ s
  have hz (n) : (z n, x) ∈ E n (past z n) :=
    have := hs n (past z n)
    SetRel.symm _ (hσ n).1.1
  obtain ⟨w, hw⟩ := hwin z (fun n ↦ ht n _ ⟨x, hz n, (hσ (n+1)).1.2⟩) x
    (fun n ↦ ht n _ ⟨x, hz n, refl_mem_uniformity (hm n _)⟩)
  have even : StrictMono (fun n : ℕ ↦ 2*n) := fun _ _ h ↦ by dsimp only; omega
  have odd : StrictMono (fun n : ℕ ↦ 2*n+1) := fun _ _ h ↦ by dsimp only; omega
  have hwK := hkc.mem_of_tendsto (hw.comp even.tendsto_atTop) (Eventually.of_forall fun n ↦
    show z (2*n) ∈ K by simpa [z, W] using (hσ (2*n)).2)
  have hwL := hlc.mem_of_tendsto (hw.comp odd.tendsto_atTop) (Eventually.of_forall fun n ↦
    show z (2*n+1) ∈ L by simpa [z, W, Nat.add_mod] using (hσ (2*n+1)).2)
  exact disjoint_left.mp huv (hku hwK) (hlv hwL)

end TopologyByExample.CorsonGames

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.PiCount4
section _Consolidated_005

/-!
# Countability and finiteness from maps, games and covers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Function Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace CountableEndomorphisms

private theorem no_choices [h : CountableEndomorphisms X] {ι : Type*} [Infinite ι]
    (f : Set ι → X → X) (hf : ∀ s, Continuous (f s)) (hi : Injective f) : False := by
  have := h.out
  have h' : Injective (fun s ↦ (⟨f s, hf s⟩ : C(X, X))) :=
    fun _ _ e ↦ hi (congrArg DFunLike.coe e)
  have := h'.countable
  have hc : Cardinal.mk (Set ι) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  rw [Cardinal.mk_set] at hc
  exact (Cardinal.cantor _).not_ge (hc.trans (Cardinal.aleph0_le_mk ι))

private theorem two_values [CountableEndomorphisms X] [Infinite X] {a b : X}
    (hne : a ≠ b) (hc : ∀ f : X → X, (∀ x, f x = a ∨ f x = b) → Continuous f) : False := by
  classical
  apply no_choices (ι := X) (fun s x ↦ if x ∈ s then a else b)
  · exact fun s ↦ hc _ fun x ↦ by split <;> simp
  · intro s t e
    ext x
    simpa only [ite_eq_left_iff, hne.symm, imp_false, Decidable.not_not,
        eq_iff_iff] using congrArg (fun f : X → X ↦ f x = a) e

private theorem separated [CountableEndomorphisms X] [Infinite X] : T0Space X := by
  apply (t0Space_iff_inseparable X).mpr
  intro a b hab
  by_contra hn
  apply two_values hn
  intro f hf
  apply continuous_def.mpr
  intro U hu
  have he (x : X) : f x ∈ U ↔ a ∈ U := by
    rcases hf x with h | h <;> rw [h]
    exact (hab.mem_open_iff hu).symm
  by_cases ha : a ∈ U
  · rw [eq_univ_of_forall (show ∀ x, x ∈ f ⁻¹' U from fun x ↦ (he x).mpr ha)]
    exact isOpen_univ
  · rw [eq_empty_of_forall_notMem (show ∀ x, x ∉ f ⁻¹' U from fun x h ↦ ha ((he x).mp h))]
    exact isOpen_empty

private theorem not_discrete [CountableEndomorphisms X] [Infinite X] (h : DiscreteTopology X) :
    False := by
  obtain ⟨a, b, hn⟩ := exists_pair_ne X
  exact two_values hn fun _ _ ↦ continuous_of_discreteTopology

/-- A countable clopen partition of the complement of a nonisolated point
gives uncountably many independent choices of collapsing maps. -/
theorem regular [CountableEndomorphisms X] [RegularSpace X] : Finite X := by
  classical
  by_contra hn
  have : Infinite X := ⟨hn⟩
  have : T0Space X := separated
  have : Countable X := countable_of_countableEndomorphisms
  have : NormalSpace X := normalSpace_of_paracompactSpace_of_regularSpace
  have : T4Space X := ⟨⟩
  have : TotallySeparatedSpace X := totallySeparatedSpace_of_countable
  obtain ⟨p, hp⟩ := not_forall.mp (show ¬ ∀ p : X, IsOpen ({p} : Set X) from
    fun h ↦ not_discrete (discreteTopology_iff_isOpen_singleton.mpr h))
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have hex (n : ℕ) : ∃ U : Set X, IsClopen U ∧ p ∉ U ∧ (e n ≠ p → e n ∈ U) := by
    by_cases h : e n = p
    · exact ⟨∅, isClopen_empty, notMem_empty _, fun h' ↦ (h' h).elim⟩
    obtain ⟨U, hu, hx, hy⟩ := exists_isClopen_of_totally_separated h
    exact ⟨U, hu, hy, fun _ ↦ hx⟩
  choose U hu hpU heU using hex
  let V (n : ℕ) := U n \ ⋃ k ∈ Iio n, U k
  have hv (n : ℕ) : IsClopen (V n) :=
    (hu n).inter ((finite_Iio n).isClopen_biUnion fun k _ ↦ hu k).compl
  have unique {x : X} {i j : ℕ} (hi : x ∈ V i) (hj : x ∈ V j) : i = j :=
    le_antisymm (le_of_not_gt fun h ↦ hi.2 (mem_iUnion₂.mpr ⟨j, h, hj.1⟩))
      (le_of_not_gt fun h ↦ hj.2 (mem_iUnion₂.mpr ⟨i, h, hi.1⟩))
  let I := {n | (V n).Nonempty}
  have cover (x : X) (hx : x ≠ p) : ∃ i : I, x ∈ V i := by
    have hex : ∃ n, x ∈ U n := by
      obtain ⟨n, rfl⟩ := he x
      exact ⟨n, heU n hx⟩
    have hm : x ∈ V (Nat.find hex) := by
      refine ⟨Nat.find_spec hex, ?_⟩
      intro h
      obtain ⟨k, hk, h'⟩ := mem_iUnion₂.mp h
      exact Nat.find_min hex hk h'
    exact ⟨⟨_, x, hm⟩, hm⟩
  have : Infinite I := by
    constructor
    intro h
    have hc := (finite_coe_iff.mp h).isClopen_biUnion (fun i _ ↦ hv i)
    have heq : (⋃ i ∈ I, V i)ᶜ = {p} := by
      ext x
      constructor
      · intro hx
        by_contra h
        obtain ⟨i, hi⟩ := cover x h
        exact hx (mem_iUnion₂.mpr ⟨i, i.property, hi⟩)
      · rintro rfl h
        obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp h
        exact hpU i hi.1
    exact hp (heq ▸ hc.compl.isOpen)
  let f (s : Set I) (x : X) := if ∃ i ∈ s, x ∈ V i then p else x
  have heq (s : Set I) (i : I) {x : X} (hx : x ∈ V i) :
      f s x = if i ∈ s then p else x := by
    have h : (∃ j ∈ s, x ∈ V j) ↔ i ∈ s := by
      refine ⟨?_, fun hi ↦ ⟨i, hi, hx⟩⟩
      rintro ⟨j, hj, hxj⟩
      exact (show j = i from Subtype.ext (unique hxj hx)) ▸ hj
    simp only [f, h]
  apply no_choices f
  · intro s
    apply continuous_iff_continuousAt.mpr
    intro x
    by_cases h : x = p
    · subst x
      have hf : f s p = p := by simp only [Subtype.exists, exists_and_right, ite_self, f]
      rw [ContinuousAt, hf]
      exact fun W hw ↦ mem_map.mpr (mem_of_superset hw fun y hy ↦ by
        change f s y ∈ W
        unfold f
        split
        · exact mem_of_mem_nhds hw
        · exact hy)
    obtain ⟨i, hi⟩ := cover x h
    have ht := (hv i).isOpen.mem_nhds hi
    by_cases e : i ∈ s
    · exact (continuousAt_const (y := p)).congr_of_eventuallyEq
        (Filter.eventually_of_mem ht fun y hy ↦ (heq s i hy).trans (ite_eq_left e))
    · exact continuousAt_id.congr_of_eventuallyEq
        (Filter.eventually_of_mem ht fun y hy ↦ (heq s i hy).trans (ite_eq_right e))
  · intro s t h
    ext i
    obtain ⟨x, hx⟩ := i.property
    have hne : x ≠ p := fun he ↦ hpU i (he ▸ hx.1)
    simpa only [heq s i hx, ite_eq_left_iff, hne, imp_false, Decidable.not_not, heq t i hx,
        eq_iff_iff] using congrArg (fun g : X → X ↦ g x = p) h

private theorem chain [CountableEndomorphisms X] (r : X → X → Prop)
    (tr : ∀ {x y z}, r x y → r y z → r x z)
    (hc : ∀ f : X → X, (∀ x y, r x y → r (f x) (f y)) → Continuous f)
    (a : ℕ → X) (ha : ∀ i j, r (a i) (a j) ↔ i ≤ j) : False := by
  classical
  have hi : Injective a := fun i j he ↦ le_antisymm
    ((ha i j).mp (he ▸ (ha i i).mpr le_rfl)) ((ha j i).mp (he ▸ (ha i i).mpr le_rfl))
  let P (x : X) := ∃ n, ¬r (a n) x
  let k (s : Set ℕ) (n : ℕ) := 2*n + if n - 1 ∈ s then 1 else 0
  have hm (s : Set ℕ) : Monotone (k s) := by
    intro n m h
    rcases h.eq_or_lt with rfl | e
    · exact le_rfl
    unfold k
    split <;> split <;> omega
  let f (s : Set ℕ) (x : X) := if h : P x then a (k s (Nat.find h)) else x
  apply no_choices f
  · intro s
    apply hc
    intro x y h
    unfold f
    split
    next hx =>
      split
      next hy =>
        refine (ha _ _).mpr (hm s (Nat.find_min' hx ?_))
        exact fun e ↦ Nat.find_spec hy (tr e h)
      next hy => exact of_not_not fun e ↦ hy ⟨_, e⟩
    next hx =>
      split
      next hy =>
        obtain ⟨n, hn⟩ := hy
        exact (hx ⟨n, fun he ↦ hn (tr he h)⟩).elim
      next => exact h
  · intro s t e
    ext n
    have hp : P (a n) := ⟨n+1, fun h ↦ (Nat.not_succ_le_self n) ((ha _ _).mp h)⟩
    have he : Nat.find hp = n+1 := by
      apply le_antisymm (Nat.find_min' hp (fun h ↦ (Nat.not_succ_le_self n) ((ha _ _).mp h)))
      exact Nat.succ_le_of_lt (lt_of_not_ge fun h ↦ Nat.find_spec hp ((ha _ _).mpr h))
    have heq := congrFun e (a n)
    simp only [f, dite_eq_left hp, he] at heq
    have h := hi heq
    by_cases es : n ∈ s <;> by_cases et : n ∈ t <;> simp [es, et, k] at h ⊢

private theorem continuous_of_rel [AlexandrovDiscrete X] (f : X → X)
    (h : ∀ x y, x ⤳ y → f x ⤳ f y) : Continuous f :=
  continuous_def.mpr fun _ hu ↦ isOpen_iff_forall_specializes.mpr fun x y he hy ↦
    isOpen_iff_forall_specializes.mp hu _ _ (h x y he) hy

/-- An infinite specialization order gives independent choices along a chain
or on an antichain. -/
theorem alexandrov [CountableEndomorphisms X] [AlexandrovDiscrete X] : Finite X := by
  classical
  by_contra hn
  have : Infinite X := ⟨hn⟩
  have : T0Space X := separated
  let u := Infinite.natEmbedding X
  let r (x y : X) := x ⤳ y
  have : IsTrans X r := ⟨fun _ _ _ h h' ↦ Specializes.trans h h'⟩
  have : IsTrans X (flip r) := ⟨fun _ _ _ h h' ↦ Specializes.trans h' h⟩
  have key (a : ℕ ↪ X) (i j : ℕ) (h : a i ⤳ a j) (h' : a j ⤳ a i) : i = j :=
    a.injective (h.antisymm h').eq
  obtain ⟨g, hg | hg⟩ := exists_increasing_or_nonincreasing_subseq r u
  · let a := g.toEmbedding.trans u
    apply chain r (fun h h' ↦ Specializes.trans h h') continuous_of_rel a
    intro i j
    refine ⟨fun h ↦ le_of_not_gt fun e ↦ e.ne' (key a i j h (hg _ _ e)), ?_⟩
    intro h
    rcases h.eq_or_lt with rfl | hh
    · exact specializes_rfl
    exact hg _ _ hh
  let b := g.toEmbedding.trans u
  obtain ⟨k, hk | hk⟩ := exists_increasing_or_nonincreasing_subseq (flip r) b
  · let a := k.toEmbedding.trans b
    apply chain (flip r) (fun h h' ↦ Specializes.trans h' h)
      (fun f h ↦ continuous_of_rel f (fun x y ↦ h y x)) a
    intro i j
    refine ⟨fun h ↦ le_of_not_gt fun e ↦ e.ne' (key a i j (hk _ _ e) h), ?_⟩
    intro h
    rcases h.eq_or_lt with rfl | hn
    · exact specializes_rfl
    exact hk _ _ hn
  let a := k.toEmbedding.trans b
  have he (i j : ℕ) (h : a i ⤳ a j) : i = j := by
    rcases lt_trichotomy i j with e | e | e
    · exact (hg _ _ (k.strictMono e) h).elim
    · exact e
    · exact (hk _ _ e h).elim
  by_cases h : ∃ x y : X, x ⤳ y ∧ x ≠ y
  · obtain ⟨p, q, hp, hne⟩ := h
    let f (s : Set ℕ) (x : X) := if ∃ i ∈ s, x ⤳ a i then p else q
    apply no_choices f
    · intro s
      apply continuous_of_rel
      intro x y hxy
      unfold f
      split <;> split <;> try first | exact specializes_rfl | exact hp
      next hx hy =>
        obtain ⟨i, hi, h⟩ := hy
        exact (hx ⟨i, hi, hxy.trans h⟩).elim
    · have hf (s : Set ℕ) (i : ℕ) : f s (a i) = p ↔ i ∈ s := by
        have H : (∃ j ∈ s, a i ⤳ a j) ↔ i ∈ s := by
          refine ⟨?_, fun hi ↦ ⟨i, hi, specializes_rfl⟩⟩
          rintro ⟨j, hj, hij⟩
          exact (he _ _ hij).symm ▸ hj
        simp only [H, ite_eq_left_iff, hne.symm, imp_false, Decidable.not_not, f]
      intro s t e
      ext i
      rw [← hf s i, ← hf t i, e]
  · apply not_discrete (X := X)
    apply discreteTopology_iff_isOpen_singleton.mpr
    exact fun x ↦ isOpen_iff_forall_specializes.mpr fun y z hy hz ↦
      (show y = z by by_contra he; exact h ⟨_, _, hy, he⟩).symm ▸ hz

end CountableEndomorphisms

/-- At each fixed scale, only countably many members of a well-ordered cover
can first cover a point together with its ball at that scale. -/
theorem Develop.hereditary_of_symm_extent [Develop.Symmetrizable X]
    (h : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : HereditarilyLindelofSpace X := by
  classical
  obtain ⟨B, _, hsym, ha, hd, ho⟩ := Develop.Symmetrizable.out (X := X)
  constructor
  intro S _
  apply isLindelof_iff_countable_subcover.mpr
  intro ι U hu hc
  let first (x : X) (i : ι) := x ∈ U i ∧ ∀ j, x ∈ U j → ¬WellOrderingRel j i
  have hfirst (x : X) (hx : x ∈ ⋃ i, U i) : ∃ i, first x i :=
    (WellOrderingRel.isWellOrder (α := ι)).wf.has_min {i | x ∈ U i} (mem_iUnion.mp hx)
  let A (n : ℕ) := {i | ∃ x, first x i ∧ B n x ⊆ U i}
  have count (n : ℕ) : (A n).Countable := by
    choose x hx hb using fun i : A n ↦ show ∃ x, first x i ∧ B n x ⊆ U i from i.property
    have key {i j : A n} (h : x i = x j) : i = j := by
      apply Subtype.ext
      rcases trichotomous_of WellOrderingRel i.val j.val with e | e | e
      · exact ((hx j).2 _ (h ▸ (hx i).1) e).elim
      · exact e
      · exact ((hx i).2 _ (h.symm ▸ (hx j).1) e).elim
    have thin (y : X) : ∃ k, ∀ i j, x i ∈ B k y → x j ∈ B k y → x i = x j := by
      by_cases hy : y ∈ ⋃ i, U i
      · obtain ⟨j, hj⟩ := hfirst y hy
        obtain ⟨m, hm⟩ := (ho _).mp (hu j) y hj.1
        have single (i : A n) (hi : x i ∈ B (max n m) y) : i.val = j := by
          rcases trichotomous_of WellOrderingRel i.val j with e | e | e
          · exact (hj.2 _ (hb i (hsym _ _ _ (ha y (le_max_left _ _) hi))) e).elim
          · exact e
          · exact ((hx i).2 _ (hm (ha y (le_max_right _ _) hi)) e).elim
        exact ⟨max n m, fun i l hi hl ↦ congrArg x
          (Subtype.ext ((single i hi).trans (single l hl).symm))⟩
      · exact ⟨n, fun i _ hi _ ↦ (hy (mem_iUnion.mpr ⟨i, hb i (hsym _ _ _ hi)⟩)).elim⟩
    have hcount : (range x).Countable := by
      by_contra hn
      obtain ⟨y, hy⟩ := h _ hn
      let W := (range x \ {y})ᶜ
      have hw : IsOpen W := by
        apply (ho W).mpr
        intro z hz
        obtain ⟨k, hk⟩ := thin z
        by_cases he : ∃ i, x i ∈ B k z ∧ x i ≠ y
        · obtain ⟨i, hi, hne⟩ := he
          have hzi : z ≠ x i := fun e ↦ hz ⟨⟨i, e.symm⟩, e.symm ▸ hne⟩
          obtain ⟨l, hl⟩ := not_forall.mp (mt (hd z (x i)) hzi)
          refine ⟨max k l, fun w hw hbad ↦ ?_⟩
          obtain ⟨⟨j, rfl⟩, -⟩ := hbad
          exact hl ((hk j i (ha z (le_max_left _ _) hw) hi) ▸ (ha z (le_max_right _ _) hw))
        · refine ⟨k, fun w hw hbad ↦ ?_⟩
          obtain ⟨⟨j, rfl⟩, hne⟩ := hbad
          exact he ⟨j, hw, hne⟩
      obtain ⟨w, ⟨hw, hxw⟩, hne⟩ := accPt_iff_nhds.mp hy W
        (hw.mem_nhds (fun e ↦ e.2 rfl))
      exact hw ⟨hxw, hne⟩
    have := hcount.to_subtype
    exact countable_coe_iff.mp (Equiv.ofInjective x (fun _ _ e ↦ key e)).injective.countable
  refine ⟨⋃ n, A n, countable_iUnion count, fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := hfirst x (hc hx)
  obtain ⟨n, hn⟩ := (ho _).mp (hu i) x hi.1
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨n, x, hi, hn⟩, hi.1⟩

open CardinalFunctions.SuccessorStages Cardinal

/-- At a point which is not Gδ, the neighbourhood strategy would produce
an uncountable discrete family converging along every increasing sequence. -/
theorem WSpace.gdelta_of_spread {Y : Type*} [TopologicalSpace Y] [WSpace Y] [T2Space Y]
    [CountableSpread Y] (x : Y) : IsGδ ({x} : Set Y) := by
  classical
  by_contra hn
  obtain ⟨U, hu, hw⟩ := WSpace.out x
  let I := Stage (ℵ₀ : Cardinal.{0})
  let D := {y : Y // y ≠ x}
  have step (a : I) (p : Iio a → D) : ∃ y : D, (∀ i, (p i).val ≠ y.val) ∧
      ∀ n (t : Fin n → Iio a), y.val ∈ U n (fun k ↦ (p (t k)).val) := by
    have : Countable (Iio a) := (le_aleph0_iff_set_countable.mp (cardinal_Iio_le a)).to_subtype
    let V (i : Iio a) := ({(p i).val} : Set Y)ᶜ
    let W (t : Σ n, Fin n → Iio a) := interior (U t.1 (fun k ↦ (p (t.2 k)).val))
    have hg : IsGδ ((⋂ i, V i) ∩ ⋂ t, W t) :=
      (IsGδ.iInter (s := V) fun _ ↦ isClosed_singleton.isOpen_compl.isGδ).inter
        (IsGδ.iInter (s := W) fun _ ↦ isOpen_interior.isGδ)
    have hx : x ∈ ((⋂ i, V i) ∩ ⋂ t, W t) :=
      ⟨mem_iInter.mpr fun i ↦ (p i).property.symm,
        mem_iInter.mpr fun t ↦ mem_interior_iff_mem_nhds.mpr (hu _ _)⟩
    obtain ⟨y, hy, hy'⟩ := not_subset.mp (show ¬ ((⋂ i, V i) ∩ ⋂ t, W t) ⊆ {x} from
      fun hs ↦ hn ((subset_antisymm hs (singleton_subset_iff.mpr hx)) ▸ hg))
    exact ⟨⟨y, hy'⟩, fun i ↦ Ne.symm (mem_iInter.mp hy.1 i),
      fun n t ↦ interior_subset (mem_iInter.mp hy.2 ⟨n, t⟩)⟩
  choose pick hne hp using step
  let y : I → D := wellFounded_lt.fix fun a old ↦ pick a (fun b ↦ old b.val b.property)
  have he (j : I) : y j = pick j (fun b ↦ y b.val) := by
    unfold y
    rw [WellFounded.fix_eq]
  have ne {i j : I} (h : i < j) : (y i).val ≠ (y j).val := by
    rw [he j]
    exact hne _ (fun b ↦ y b.val) ⟨i, h⟩
  have inj : Injective (fun i ↦ (y i).val) := by
    intro i j e
    exact (lt_trichotomy i j).elim (fun h ↦ (ne h e).elim)
      (fun h ↦ h.elim id fun h ↦ (ne h e.symm).elim)
  have fin (V : Set Y) (hv : V ∈ 𝓝 x) : {i : I | (y i).val ∉ V}.Finite := by
    let A := {i : I | (y i).val ∉ V}
    by_contra hn
    have : Infinite A := ⟨fun h ↦ hn (finite_coe_iff.mp h)⟩
    obtain ⟨f, hf | hf⟩ := Infinite.exists_strictMono_or_strictAnti A
    · let s (n : ℕ) := (y (f n)).val
      have hs (n : ℕ) : s n ∈ U n (past s n) := by
        change (y (f n)).val ∈ _
        rw [he (f n)]
        exact hp _ (fun b ↦ y b.val) n (fun k ↦ ⟨f k, hf k.isLt⟩)
      obtain ⟨n, hn⟩ := (hw s hs).eventually hv |>.exists
      exact (f n).property hn
    · exact not_strictAnti_of_wellFoundedLT f hf
  have sep (i : I) : ∃ V : Set Y, IsOpen V ∧ ∀ j, (y j).val ∈ V ↔ i = j := by
    obtain ⟨u, v, hu, hv, hi, hx, hd⟩ := t2_separation (y i).property
    let Z := (fun j ↦ (y j).val) '' {j | (y j).val ∉ v}
    have hz : Z.Finite := (fin v (hv.mem_nhds hx)).image _
    refine ⟨u \ (Z \ {(y i).val}), hu.sdiff hz.sdiff.isClosed, fun j ↦ ?_⟩
    refine ⟨fun h ↦ ?_, by rintro rfl; exact ⟨hi, fun h ↦ h.2 rfl⟩⟩
    by_contra hne
    exact h.2 ⟨⟨j, disjoint_left.mp hd h.1, rfl⟩, fun e ↦ hne (inj e.symm)⟩
  choose V hv hmem using sep
  have := CountableSpread.countable_index (fun i ↦ (y i).val) V hv hmem
  have hl : #I ≤ ℵ₀ := mk_le_aleph0
  rw [cardinal_stage] at hl
  exact (Order.lt_succ _).not_ge hl

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.PiLarge
section _Consolidated_006

/-!
# Discrete and indiscrete spaces of cardinality at least continuum

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Cardinal Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Take the other factor in the indiscrete product theorem to be a singleton. -/
theorem locallyInjectivelyPathConnectedSpace_of_large_indiscrete [IndiscreteTopology X]
    (h : ¬ #X < 𝔠) :
    LocallyInjectivelyPathConnectedSpace X :=
  (Homeomorph.locallyInjectivelyPathConnectedSpace_iff (Homeomorph.prodUnique X Unit)).mp
    (locallyInjectivelyPathConnectedSpace_indiscrete_prod_of_not_small h)

/-- The whole space witnesses the required size. -/
theorem closedDiscreteContinuum_of_large_discrete [DiscreteTopology X] (h : ¬ #X < 𝔠) :
    ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  ⟨Set.univ, isClosed_univ, isDiscrete_univ_iff.mpr inferInstance, by
    rw [mk_univ]
    exact le_of_not_gt h⟩

end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.PiLimits
section _Consolidated_007

/-!
# Sequences, well-ordered nets and countable compactness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SequenceLimits

variable {X : Type*} [TopologicalSpace X]

private theorem cofinal {I : Type*} [LinearOrder I] [Nonempty I] {D : Set I}
    (hd : D.Countable) (h : ∀ i : I, ∃ d ∈ D, i ≤ d) :
    ∃ s : ℕ → I, Tendsto s atTop atTop := by
  obtain ⟨i, hi, -⟩ := h (Classical.arbitrary I)
  have : Nonempty D := ⟨⟨i, hi⟩⟩
  have := hd.to_subtype
  obtain ⟨s, hs⟩ := exists_seq_tendsto (atTop : Filter D)
  refine ⟨fun n ↦ s n, tendsto_atTop.2 fun j ↦ ?_⟩
  obtain ⟨d, hd, hj⟩ := h j
  exact (hs.eventually (eventually_ge_atTop (⟨d, hd⟩ : D))).mono fun _ h ↦ hj.trans h

/-- Countable neighbourhoods reduce well-ordered convergence to sequences. -/
theorem sequential [LocallyCountableSpace X] [RadialMore.Pseudo X] : SequentialSpace X := by
  constructor
  intro A ha
  apply RadialMore.Pseudo.out
  intro S hne ord hw hs x ht
  obtain ⟨U, hu, hc⟩ := LocallyCountableSpace.out x
  obtain ⟨b, hb⟩ := eventually_atTop.1 (ht hu)
  obtain ⟨s, ht'⟩ := cofinal (hc.preimage (Subtype.val_injective (p := (· ∈ S))))
    fun i ↦ ⟨max b i, hb _ (le_max_left _ _), le_max_right _ _⟩
  exact ha (fun n ↦ hs (s n).property) (ht.comp ht')

/-- Sequential discreteness rules out escaping a countable union of closed sets. -/
theorem pspace [SequentiallyDiscreteSpace X] [RadialMore.Pseudo X] : PSpace X := by
  constructor
  intro A ha
  obtain ⟨U, hu, rfl⟩ := ha.eq_iInter_nat
  apply isClosed_compl_iff.mp
  apply RadialMore.Pseudo.out
  intro S hne ord hw hs x ht hx
  choose b hb using fun n ↦ eventually_atTop.1
    (ht ((hu n).mem_nhds (mem_iInter.mp hx n)))
  have hc (i : S) : ∃ d ∈ range b, i ≤ d := by
    by_contra! h
    exact hs i.property (mem_iInter.mpr fun n ↦ hb n i (h _ (mem_range_self n)).le)
  obtain ⟨s, ht'⟩ := cofinal (countable_range b) hc
  obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ (ht.comp ht')).exists
  change (s n).val = x at hn
  exact hs (s n).property (hn.symm ▸ hx)

/-- Intersect a countably compact set with a convergent sequence and its limit. -/
theorem stronglyKC [SequentialSpace X] [UniqueSequentialLimitsSpace X] : StronglyKCSpace X := by
  have := kcSpace_of_sequentialSpace_uniqueSequentialLimitsSpace (X := X)
  constructor
  intro A ha
  refine IsSeqClosed.isClosed fun u x hu ht ↦ ?_
  have hc : (A ∩ insert x (range u)).Countable :=
    ((countable_range u).insert x).mono inter_subset_right
  have hk := KCSpace.isClosed_of_isCompact _ ht.isCompact_insert_range
  have hcc : IsCountablyCompact (A ∩ insert x (range u)) := by
    refine IsCountablyCompact.of_seq_clusterPt fun v hv ↦ ?_
    obtain ⟨a, ha, hp⟩ := ha.seq_clusterPt v (hv.mono fun _ h ↦ h.1)
    exact ⟨a, ⟨ha, hk.mem_of_mapClusterPt hp (hv.mono fun _ h ↦ h.2)⟩, hp⟩
  have hc' := KCSpace.isClosed_of_isCompact _ (hc.isLindelof.isCompact hcc)
  exact (hc'.mem_of_tendsto ht (.of_forall fun n ↦
    ⟨hu n, mem_insert_of_mem _ (mem_range_self n)⟩)).1

/-- Histories in a countable dense subset suffice to produce a local base. -/
theorem first [WSpace X] [RegularSpace X] [SeparableSpace X] : FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have := hc.to_subtype
  obtain ⟨U, hu, hw⟩ := WSpace.out x
  let B (p : Σ n : ℕ, Fin n → D) := interior (U p.1 (Subtype.val ∘ p.2))
  suffices (𝓝 x).HasBasis (fun _ ↦ True) B from this.isCountablyGenerated
  constructor
  intro V
  refine ⟨fun hv ↦ ?_, fun ⟨p, _, hp⟩ ↦ mem_of_superset (interior_mem_nhds.mpr (hu _ _)) hp⟩
  obtain ⟨F, hf, hf', hs⟩ := exists_mem_nhds_isClosed_subset hv
  by_contra! h
  have he (n : ℕ) (t : Fin n → D) : {y : D | y.val ∈ B ⟨n, t⟩ ∧ y.val ∉ F}.Nonempty := by
    obtain ⟨y, hy, hy'⟩ := not_subset.mp (h ⟨n, t⟩ trivial)
    obtain ⟨z, hz, hD⟩ := hd.inter_open_nonempty (B ⟨n, t⟩ ∩ Fᶜ)
      (isOpen_interior.inter hf'.isOpen_compl) ⟨y, hy, fun h ↦ hy' (hs h)⟩
    exact ⟨⟨z, hD⟩, hz⟩
  obtain ⟨s, hplay⟩ := WSpace.play _ he
  have ht := hw (Subtype.val ∘ s) fun n ↦ interior_subset (hplay n).1
  obtain ⟨n, hn⟩ := (ht.eventually hf).exists
  exact (hplay n).2 hn

end TopologyByExample.SequenceLimits

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.PiKSpaces
section _Consolidated_008

/-!
# Compact tests and separation

Closedness tests on compact Hausdorff subspaces can be compared with tests using maps
from arbitrary compact Hausdorff spaces by studying their images. In a locally Hausdorff
space one can instead restrict each map to small compact neighbourhoods in the domain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.CompactTests

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A singleton restricts to a closed subset of each Hausdorff test. -/
theorem three_t1 [h : KThree X] : T1Space X where
  t1 x := h.out _ fun _ _ _ ↦ ((finite_singleton x).preimage Subtype.val_injective.injOn).isClosed

/-- A retraction sends the compact portion of a test that maps back into the test
onto its intersection with the retract. -/
theorem one_kc_closedRetracts [CompactlyCoherentSpace X] [KCSpace X] : ClosedRetracts X where
  out A f hf hfa hid := by
    apply (CompactlyCoherentSpace.isClosed_iff A).mpr
    intro K hk
    have hc := KCSpace.isClosed_of_isCompact _ hk
    have ht := (hk.inter_right (hc.preimage hf)).image hf
    have he : (Subtype.val : K → X) ⁻¹' A = Subtype.val ⁻¹' (f '' (K ∩ f ⁻¹' K)) := by
      ext x
      exact ⟨fun hx ↦ ⟨x, ⟨x.property, show f x ∈ K from (hid hx).symm ▸ x.property⟩, hid hx⟩,
        fun ⟨y, _, hy⟩ ↦ show x.val ∈ A from hy ▸ hfa y⟩
    rw [he]
    exact (KCSpace.isClosed_of_isCompact _ ht).preimage continuous_subtypeVal

/-- Two points have a common compact neighbourhood in which they can be separated. -/
theorem weak_k1h_t2 [WeaklyLocallyCompactSpace X] [h : KOneHausdorff X] : T2Space X := by
  apply t2Space_iff_disjoint_nhds.mpr
  intro x y hxy
  obtain ⟨A, ha, hax⟩ := exists_compact_mem_nhds x
  obtain ⟨B, hb, hby⟩ := exists_compact_mem_nhds y
  let K := A ∪ B
  have := h.out K (ha.union hb)
  have hx : K ∈ 𝓝 x := mem_of_superset hax subset_union_left
  have hy : K ∈ 𝓝 y := mem_of_superset hby subset_union_right
  let a : K := ⟨x, mem_of_mem_nhds hx⟩
  let b : K := ⟨y, mem_of_mem_nhds hy⟩
  have hd := (disjoint_map Subtype.val_injective).mpr
    (disjoint_nhds_nhds.mpr (show a ≠ b from fun he ↦ hxy (congrArg Subtype.val he)))
  rw [map_nhds_subtypeVal, map_nhds_subtypeVal] at hd
  exact (nhdsWithin_eq_nhds.mpr hx) ▸ (nhdsWithin_eq_nhds.mpr hy) ▸ hd

/-- Pull back a range along a test map by projecting the closed coincidence relation. -/
theorem two_k2h_cgwh [CompactlyGeneratedSpace X] [h : KTwoHausdorff X] :
    CompactlyGeneratedSpace X ∧ WeakHausdorffSpace X := by
  refine ⟨inferInstance, ⟨?_⟩⟩
  intro K _ _ _ f hf
  apply CompactlyGeneratedSpace.isClosed'
  intro L _ _ _ g hg
  have hc := h.out (L × K) _ _ (hg.comp continuous_fst) (hf.comp continuous_snd)
  have he : g ⁻¹' range f = Prod.fst '' {z : L × K | g z.1 = f z.2} := by
    ext x
    exact ⟨fun ⟨y, hy⟩ ↦ ⟨(x, y), hy.symm, rfl⟩, fun ⟨⟨_, y⟩, he, rfl⟩ ↦
      ⟨y, Eq.symm he⟩⟩
  rw [he]
  exact isClosedMap_fst_of_compactSpace _ hc

/-- A closed map from a compact Hausdorff space separates the fibres over distinct
points of its range when these fibres are closed. -/
theorem t2_range_of_weakHausdorff [WeakHausdorffSpace X] {K : Type*} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] {f : K → X} (hf : Continuous f) : T2Space (range f) where
  t2 x y hxy := by
    have : T1Space X := t1_of_weakHausdorff
    have hc : IsClosed (f ⁻¹' {x.val}) := isClosed_singleton.preimage hf
    have hd : IsClosed (f ⁻¹' {y.val}) := isClosed_singleton.preimage hf
    obtain ⟨U, V, hu, hv, hU, hV, hdj⟩ := normal_separation hc hd
      (disjoint_left.mpr fun _ hx hy ↦ hxy (Subtype.ext ((Eq.symm hx).trans hy)))
    have hcl := WeakHausdorffSpace.isClosedMap hf
    refine ⟨_, _, (hcl _ hu.isClosed_compl).isOpen_compl.preimage continuous_subtypeVal,
      (hcl _ hv.isClosed_compl).isOpen_compl.preimage continuous_subtypeVal,
      fun ⟨_, hk, he⟩ ↦ hk (hU he), fun ⟨_, hk, he⟩ ↦ hk (hV he), ?_⟩
    apply disjoint_left.mpr
    rintro ⟨_, k, rfl⟩ h₁ h₂
    exact disjoint_left.mp hdj (show k ∈ U from by_contra fun hn ↦ h₁ ⟨k, hn, rfl⟩)
      (by_contra fun hn ↦ h₂ ⟨k, hn, rfl⟩)

/-- In a CGWH space the compact Hausdorff test maps have Hausdorff images. -/
theorem cgwh_three (h : CompactlyGeneratedSpace X ∧ WeakHausdorffSpace X) : KThree X where
  out A ha := by
    have := h.1
    have := h.2
    apply CompactlyGeneratedSpace.isClosed'
    intro K _ _ _ f hf
    exact (ha _ (isCompact_range hf) (t2_range_of_weakHausdorff hf)).preimage hf.rangeFactorization

/-- A compact set meets each closed Hausdorff test in a compact set. -/
theorem cgwh_kc (h : CompactlyGeneratedSpace X ∧ WeakHausdorffSpace X) : KCSpace X where
  isClosed_of_isCompact A ha := by
    have := h.2
    apply (cgwh_three h).out
    intro K hk _
    have := isCompact_iff_compactSpace.mp hk
    have hc : IsClosed K := by
      simpa using WeakHausdorffSpace.isClosed_range (continuous_subtypeVal (p := (· ∈ K)))
    apply IsCompact.isClosed
    rw [IsEmbedding.subtypeVal.isCompact_iff, Subtype.image_preimage_coe]
    exact ha.inter_left hc

private theorem isClosed_preimage_of_local [h : LocallyHausdorffSpace X] {A : Set X}
    (ha : ∀ K : Set X, IsCompact K → T2Space K → IsClosed ((Subtype.val : K → X) ⁻¹' A))
    {Y : Type*} [TopologicalSpace Y] [LocallyCompactSpace Y] {f : Y → X} (hf : Continuous f) :
    IsClosed (f ⁻¹' A) := by
  apply isOpen_compl_iff.mp
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  obtain ⟨U, hu, ht⟩ := h.out (f y)
  obtain ⟨K, hyk, hku, hk⟩ := LocallyCompactSpace.local_compact_nhds y _
    (hf.continuousAt.preimage_mem_nhds hu)
  have hc := ha _ (hk.image hf) (IsEmbedding.inclusion (image_subset_iff.mpr hku)).t2Space
  let g : K → f '' K := fun z ↦ ⟨f z, mem_image_of_mem _ z.property⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  let z : K := ⟨y, mem_of_mem_nhds hyk⟩
  rw [← nhdsWithin_eq_nhds.mpr hyk, ← show map Subtype.val (𝓝 z) = 𝓝[K] y from
    map_nhds_subtypeVal z, mem_map]
  exact (hc.preimage hg).isOpen_compl.mem_nhds hy

/-- Local compactness supplies compact neighbourhoods inside Hausdorff neighbourhoods. -/
theorem locallyHausdorff_three [LocallyHausdorffSpace X] [LocallyCompactSpace X] : KThree X :=
  ⟨fun _ ha ↦ isClosed_preimage_of_local ha continuous_id⟩

/-- Each point in a compact Hausdorff domain has a compact neighbourhood with Hausdorff image. -/
theorem locallyHausdorff_two_three [LocallyHausdorffSpace X] [CompactlyGeneratedSpace X] :
    KThree X where
  out _ ha := CompactlyGeneratedSpace.isClosed' fun _ _ _ _ _ hf ↦ isClosed_preimage_of_local ha hf

/-- Saturating the compact stages makes them cofinal even without separation axioms. -/
theorem omega_hemi_of_arbitrary (h : KOmega false X) : Hemicompact X := by
  obtain ⟨K, hm, hk, -, hu, ht⟩ := h.out
  refine ⟨fun n ↦ nhdsKer (K n), fun n ↦ (hk n).nhdsKer, fun A ha ↦ ?_⟩
  by_contra hn
  push Not at hn
  choose x hx hnot using fun n ↦ not_subset.mp (hn n)
  have hmiss {i n : ℕ} (hin : i ≤ n) {y : X} (hy : y ∈ K i) : y ∉ closure {x n} :=
    fun hc ↦ hnot n (mem_nhdsKer_iff_specializes.mpr
      ⟨y, hm hin hy, specializes_iff_mem_closure.mpr hc⟩)
  let F (m : ℕ) := ⋃ n ≥ m, closure {x n}
  have hcl (m : ℕ) : IsClosed (F m) := by
    apply ht
    intro i
    have he : (Subtype.val : K i → X) ⁻¹' F m =
        ⋃ n ∈ Set.Ico m i, (Subtype.val : K i → X) ⁻¹' closure {x n} := by
      ext y
      constructor
      · intro hy
        obtain ⟨n, hn, hc⟩ := mem_iUnion₂.mp (show y.val ∈ F m from hy)
        exact mem_iUnion₂.mpr ⟨n, ⟨hn, lt_of_not_ge fun h ↦ hmiss h y.property hc⟩, hc⟩
      · intro hy
        obtain ⟨n, hn, hc⟩ := mem_iUnion₂.mp hy
        exact mem_iUnion₂.mpr ⟨n, hn.1, hc⟩
    rw [he]
    exact (Set.finite_Ico m i).isClosed_biUnion fun _ _ ↦
      isClosed_closure.preimage continuous_subtypeVal
  have hcov : A ⊆ ⋃ m, (F m)ᶜ := by
    intro y _
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show y ∈ ⋃ i, K i from hu ▸ trivial)
    refine mem_iUnion.mpr ⟨i, fun hc ↦ ?_⟩
    obtain ⟨n, hn, hc⟩ := mem_iUnion₂.mp hc
    exact hmiss hn hi hc
  have hmono : Monotone fun m ↦ (F m)ᶜ := by
    intro i j hij
    apply compl_subset_compl.mpr
    exact iUnion₂_subset fun n hn _ hy ↦ mem_iUnion₂.mpr ⟨n, hij.trans hn, hy⟩
  obtain ⟨m, hm⟩ := ha.elim_directed_cover _ (fun i ↦ (hcl i).isOpen_compl) hcov
    hmono.directed_le
  exact hm (hx m) (mem_iUnion₂.mpr ⟨m, le_rfl, subset_closure rfl⟩)

end TopologyByExample.CompactTests

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.PiPaths
section _Consolidated_009

/-!
# Paths and sequences under local separation conditions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {x y : X}

private theorem erase (p : Path x y) (hxy : x ≠ y)
    (hR : IsClosed {t : unitInterval × unitInterval | p t.1 = p t.2}) :
    ∃ r : Path x y, Function.Injective r := by
  let s := Setoid.ker (p : unitInterval → X)
  let Q := Quotient s
  let π : unitInterval → Q := Quotient.mk s
  let f : Q → X := Quotient.lift (p : unitInterval → X) fun _ _ h ↦ h
  have hf : Continuous f := Continuous.quotient_lift p.continuous _
  have hi : Function.Injective f := by
    intro a b hab
    refine Quotient.inductionOn₂ a b (fun _ _ h ↦ ?_) hab
    exact Quotient.sound h
  have : T2Space Q := SatH.t2Space_of_isClosed_coincidence hR
  let q : Path (π 0) (π 1) := ⟨⟨π, continuous_quotient_mk'⟩, rfl, rfl⟩
  have hne : π 0 ≠ π 1 := fun e ↦ hxy
    (p.source.symm.trans ((show p 0 = p 1 from Quotient.exact e).trans p.target))
  obtain ⟨r, hr, -⟩ := PathLoopErasure.path_contains_injective q hne
  exact ⟨(r.map hf).cast p.source.symm p.target.symm, hi.comp hr⟩

/-- Unique limits suffice to erase loops in paths. -/
theorem arc_of_us [PathPreconnectedSpace X] [UniqueSequentialLimitsSpace X] :
    InjectivelyPathConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  exact erase p hxy (SatH.isClosed_coincidence_of_uniqueSequentialLimits p.continuous)

private theorem erase_weak [WeakHausdorffSpace X] (p : Path x y) (hxy : x ≠ y) :
    ∃ r : Path x y, Function.Injective r := by
  have : T2Space (range p) := CompactTests.t2_range_of_weakHausdorff p.continuous
  have hc := p.continuous.rangeFactorization
  apply erase p hxy
  simpa only [Function.comp_apply, Set.rangeFactorization, Subtype.mk.injEq] using
    isClosed_eq (hc.comp continuous_fst) (hc.comp continuous_snd)

/-- In a weak Hausdorff space an injective path embeds its domain. -/
theorem embedded_of_weak [PathPreconnectedSpace X] [WeakHausdorffSpace X] :
    ArcConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  obtain ⟨r, hr⟩ := erase_weak p hxy
  exact ⟨r, (IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨r.continuous, hr, WeakHausdorffSpace.isClosedMap r.continuous⟩).isEmbedding⟩

/-- A weak Hausdorff Rothberger space has only constant paths. -/
theorem no_paths_rothberger (h : CoverGames.Wins .point .one .sequence X)
    [WeakHausdorffSpace X] : TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  by_contra hxy
  obtain ⟨r, hr⟩ := erase_weak p hxy
  exact SatI.no_injective_path r hr h

/-- Take path components inside Hausdorff neighbourhoods. -/
theorem local_embedded [LocallyPathConnectedSpace X] [LocallyHausdorffSpace X] :
    LocallyArcConnectedSpace X := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨s, hs, ht⟩ := LocallyHausdorffSpace.out x
  obtain ⟨W, hw, hwo, hxw⟩ := mem_nhds_iff.mp hs
  let V := pathComponentIn (U ∩ W) x
  have hV : IsPathConnected V := isPathConnected_pathComponentIn ⟨hx, hxw⟩
  have : PathConnectedSpace V := isPathConnected_iff_pathConnectedSpace.mp hV
  have hvs : V ⊆ s := pathComponentIn_subset.trans (inter_subset_right.trans hw)
  have : T2Space V := (IsEmbedding.inclusion hvs).t2Space
  have : InjectivelyPathConnectedSpace V := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  exact ⟨V, (hU.inter hwo).pathComponentIn x, mem_pathComponentIn_self ⟨hx, hxw⟩,
    pathComponentIn_subset.trans inter_subset_left, EmbeddedArcs.of_arc⟩

/-- Local Hausdorffness suffices to rule out nontrivial convergent sequences. -/
theorem seq_of_local_ed [ExtremallyDisconnected X] [LocallyHausdorffSpace X] :
    SequentiallyDiscreteSpace X := by
  refine ⟨fun u x hu ↦ ?_⟩
  obtain ⟨s, hs, ht⟩ := LocallyHausdorffSpace.out x
  obtain ⟨W, hw, hwo, hxw⟩ := mem_nhds_iff.mp hs
  have : T2Space W := (IsEmbedding.inclusion hw).t2Space
  have : ExtremallyDisconnected W :=
    ExtremallyDisconnected.of_isOpenEmbedding hwo.isOpenEmbedding_subtypeVal
  have : SequentiallyDiscreteSpace W := SequentiallyDiscreteSpace.of_extremallyDisconnected
  by_contra hne
  rw [not_eventually] at hne
  obtain ⟨φ, hφ, ha⟩ := extraction_of_frequently_atTop
    (hne.and_eventually (hu.eventually (hwo.mem_nhds hxw)))
  let v : ℕ → W := fun n ↦ ⟨u (φ n), (ha n).2⟩
  have hv : Tendsto v atTop (𝓝 (⟨x, hxw⟩ : W)) :=
    tendsto_subtype_rng.mpr (hu.comp hφ.tendsto_atTop)
  obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto v _ hv).exists
  exact (ha n).1 (congrArg Subtype.val hn)

/-- A compact path image is countable in a locally countable space. -/
theorem no_paths_locally_countable [LocallyCountableSpace X] [T1Space X] :
    TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  choose N hN hc using (LocallyCountableSpace.out (X := X))
  obtain ⟨t, -, ht⟩ := (isCompact_range p.continuous).elim_nhds_subcover N fun x _ ↦ hN x
  have hcnt : (range p).Countable := (t.countable_toSet.biUnion fun x _ ↦ hc x).mono ht
  have := hcnt.to_subtype
  let f := Set.rangeFactorization p
  have hj : Joined (f 0) (f 1) := ⟨⟨⟨f, p.continuous.rangeFactorization⟩, rfl, rfl⟩⟩
  exact p.source.symm.trans ((congrArg Subtype.val (Joined.eq_of_countable hj)).trans p.target)

end TopologyByExample

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.PiLocalCharts
section _Consolidated_010

/-!
# Separation and closed partitions from local hypotheses

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.LocalCharts

variable {X : Type*} [TopologicalSpace X]

/-- A point outside every chart boundary separates from all other points. -/
theorem hausdorff [HomogeneousSpace X] [LindelofSpace X] [LocallyHausdorffSpace X]
    [BaireSpace X] : T2Space X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  let : Nonempty X := ⟨x⟩
  have charts (z : X) : ∃ U : Set X, IsOpen U ∧ z ∈ U ∧ T2Space U := by
    obtain ⟨s, hs, ht⟩ := LocallyHausdorffSpace.out z
    obtain ⟨U, hu, ho, hz⟩ := mem_nhds_iff.mp hs
    exact ⟨U, ho, hz, (IsEmbedding.inclusion hu).t2Space⟩
  choose U ho hm ht using charts
  obtain ⟨r, hr, hc⟩ := isLindelof_univ.elim_countable_subcover U ho
    (fun z _ ↦ mem_iUnion.mpr ⟨z, hm z⟩)
  let := hr.to_subtype
  have hd (i : r) : Dense (U i ∪ (closure (U i))ᶜ) := by
    intro z
    by_cases hz : z ∈ closure (U i)
    · exact closure_mono subset_union_left hz
    · exact subset_closure (Or.inr hz)
  obtain ⟨p, hp⟩ := (dense_iInter_of_isOpen
    (fun i : r ↦ (ho i).union isClosed_closure.isOpen_compl) hd).nonempty
  obtain ⟨e, he⟩ := HomogeneousSpace.out x p
  obtain ⟨i, hi, hy⟩ := mem_iUnion₂.mp (hc (mem_univ (e y)))
  have hx : e x ∈ U i ∪ (closure (U i))ᶜ := he.symm ▸ mem_iInter.mp hp ⟨i, hi⟩
  rcases hx with hx | hx
  · obtain ⟨a, b, ha, hb, hxa, hyb, hab⟩ := t2_separation
      (show (⟨e x, hx⟩ : U i) ≠ ⟨e y, hy⟩ from
        fun h ↦ hxy (e.injective (congrArg Subtype.val h)))
    exact ⟨_, _, ((ho i).isOpenMap_subtypeVal _ ha).preimage e.continuous,
      ((ho i).isOpenMap_subtypeVal _ hb).preimage e.continuous,
      ⟨_, hxa, rfl⟩, ⟨_, hyb, rfl⟩,
      (disjoint_image_of_injective Subtype.val_injective hab).preimage e⟩
  · exact ⟨_, _, isClosed_closure.isOpen_compl.preimage e.continuous,
      (ho i).preimage e.continuous, hx, hy,
      Set.disjoint_left.mpr fun _ h k ↦ h (subset_closure k)⟩

/-- Closed countable partitions are locally constant on compact connected neighbourhoods. -/
theorem sigma [WeaklyLocallyCompactSpace X] [PreconnectedSpace X] [LocallyConnectedSpace X]
    [T2Space X] : RadialMore.SigmaConnected X := by
  refine ⟨fun f hf x y ↦ ?_⟩
  have ho : IsOpen {z | f z = f x} := by
    refine isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_
    obtain ⟨K, hk, hzk⟩ := exists_compact_mem_nhds z
    let U := connectedComponentIn (interior K) z
    have hzu : z ∈ U := mem_connectedComponentIn (mem_interior_iff_mem_nhds.mpr hzk)
    refine ⟨U, ?_, isOpen_interior.connectedComponentIn, hzu⟩
    have hc : IsCompact (closure U) :=
      hk.closure_of_subset ((connectedComponentIn_subset _ _).trans interior_subset)
    have hd : Pairwise (Function.onFun Disjoint (fun n ↦ {w | f w = n})) :=
      fun _ _ h ↦ Set.disjoint_left.mpr fun _ ha hb ↦ h (ha.symm.trans hb)
    have hs := IsPreconnected.subsingleton_setOf_inter_nonempty hf hd
      isPreconnected_connectedComponentIn.closure hc (fun w _ ↦ mem_iUnion.mpr ⟨f w, rfl⟩)
    exact fun w hw ↦ hs ⟨w, subset_closure hw, rfl⟩ ⟨z, subset_closure hzu, hz⟩
  have h : IsClopen {z | f z = f x} := ⟨hf _, ho⟩
  exact Eq.symm (show y ∈ {z | f z = f x} by rw [h.eq_univ ⟨x, rfl⟩]; trivial)

end TopologyByExample.LocalCharts

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.PiSelection
section _Consolidated_011

/-!
# Moving between point, finite and compact targets in selection games

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] {k : Kind} {m : Memory}

private theorem compact_iff_omega [AnticompactSpace X] (U : Set (Set X)) :
    Covers .compact U ↔ Covers .omega U :=
  ⟨fun h s hs ↦ h s (show s.Finite from hs).isCompact,
   fun h s hs ↦ h s (AnticompactSpace.finite_of_isCompact s hs)⟩

private theorem legal_iff_omega [AnticompactSpace X] (U : Set (Set X)) :
    Legal .compact U ↔ Legal .omega U := by
  simp only [Legal, ne_eq, reduceCtorEq, not_false_eq_true, forall_const, compact_iff_omega]

/-- In an anticompact space the two countable subcover problems coincide. -/
theorem kLindelof_of_anticompact [AnticompactSpace X] (h : CountableSubcover .omega X) :
    CountableSubcover .compact X where
  out U hU := by
    obtain ⟨V, hs, hc, hv⟩ := h.out U ((legal_iff_omega U).mp hU)
    exact ⟨V, hs, hc, (compact_iff_omega V).mpr hv⟩

/-- Enumerate the centres of a countable cover by least neighbourhoods. -/
theorem markov_of_alexandrov_lindelof [AlexandrovDiscrete X] [LindelofSpace X] :
    Wins .point .one .current X := by
  cases isEmpty_or_nonempty X with
  | inl h => exact markov_of_countable
  | inr h =>
    obtain ⟨s, hs, hc⟩ := isLindelof_univ.elim_countable_subcover
      (fun x : X ↦ nhdsKer {x}) (fun _ ↦ isOpen_nhdsKer)
      (fun x _ ↦ mem_iUnion.mpr ⟨x, subset_nhdsKer rfl⟩)
    obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp hs
    apply markov_of_sequence f
    intro x
    obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (hc (mem_univ x))
    obtain ⟨n, rfl⟩ := hf hy
    exact ⟨n, fun _ ho hmem ↦ nhdsKer_singleton_subset_iff_mem_nhds.mpr
      (ho.mem_nhds hmem) hx⟩

private def unions (U : Set (Set X)) : Set (Set X) :=
  {u | ∃ V ⊆ U, V.Finite ∧ ⋃₀ V = u}

private theorem unions_legal (hk : ∀ s : Set X, k.target s → IsCompact s)
    {U : Set (Set X)} (h : Legal .point U) (hn : univ ∉ unions U) : Legal k (unions U) := by
  refine ⟨⟨_, ∅, empty_subset _, finite_empty, rfl⟩, ?_, fun _ ↦ hn, ?_⟩
  · rintro _ ⟨V, hv, -, rfl⟩
    exact isOpen_sUnion fun u hu ↦ h.2.1 u (hv hu)
  · intro s hs
    have hcov : s ⊆ ⋃ u ∈ U, u := by
      intro x _
      obtain ⟨u, hu, hx⟩ := h.2.2.2 {x} ⟨x, rfl⟩
      exact mem_iUnion₂.mpr ⟨u, hu, hx rfl⟩
    obtain ⟨V, hv, hf, hc⟩ := (hk s hs).elim_finite_subcover_image (c := id) h.2.1 hcov
    exact ⟨_, ⟨V, hv, hf, rfl⟩, by simpa only [id_eq, sUnion_eq_biUnion] using hc⟩

omit [TopologicalSpace X] in
private theorem flatten_finite {U W : Set (Set X)} (h : W ⊆ unions U) (hf : W.Finite) :
    ∃ V ⊆ U, V.Finite ∧ ⋃₀ W ⊆ ⋃₀ V := by
  choose A ha hb he using fun w : W ↦ show ∃ V ⊆ U, V.Finite ∧ ⋃₀ V = w.val from h w.property
  have := hf.to_subtype
  refine ⟨⋃ w, A w, iUnion_subset ha, finite_iUnion hb, ?_⟩
  rintro x ⟨w, hw, hx⟩
  exact sUnion_mono (subset_iUnion A ⟨w, hw⟩) ((he ⟨w, hw⟩).symm ▸ hx)

private theorem point_of_finite_choices (hk : ∀ s : Set X, k.target s → IsCompact s)
    (hs : ∀ x : X, k.target {x}) (hm : ∀ n, m.sees n n) (h : Wins k .fin m X) :
    Wins .point .fin m X := by
  classical
  obtain ⟨F, he, hw⟩ := h.out
  by_cases ht : ∀ U : Set (Set X), Legal .point U → univ ∈ unions U
  · choose! V hv hf hc using fun U hu ↦
      show ∃ V ⊆ U, V.Finite ∧ ⋃₀ V = univ from ht U hu
    refine ⟨fun U n ↦ V (U n), fun U W n e ↦ congrArg V (e n (hm n)), fun U hu ↦
      ⟨fun n ↦ ⟨hv _ (hu n), hf _ (hu n)⟩, ?_⟩⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨u, hu', hx⟩ := (show x ∈ ⋃₀ V (U 0) from (hc _ (hu 0)).symm ▸ mem_univ x)
    exact ⟨u, mem_iUnion.mpr ⟨0, hu'⟩, singleton_subset_iff.mpr hx⟩
  push Not at ht
  obtain ⟨D, hd, hn⟩ := ht
  let T (U : Set (Set X)) := if univ ∈ unions U then unions D else unions U
  have hl (U : Set (Set X)) (hu : Legal .point U) : Legal k (T U) := by
    unfold T
    split_ifs with e
    · exact unions_legal hk hd hn
    · exact unions_legal hk hu e
  have hp (U W : Set (Set X)) (hw : W ⊆ T U) (hf : W.Finite) :
      ∃ V ⊆ U, V.Finite ∧ ⋃₀ W ⊆ ⋃₀ V := by
    unfold T at hw
    split_ifs at hw with e
    · obtain ⟨V, hv, hfin, heq⟩ := e
      exact ⟨V, hv, hfin, heq.symm ▸ subset_univ _⟩
    · exact flatten_finite hw hf
  choose! V hv hf hc using hp
  refine ⟨fun U n ↦ V (U n) (F (T ∘ U) n), ?_, fun U hu ↦ ?_⟩
  · intro U W n e
    exact congrArg₂ V (e n (hm n)) (he _ _ _ fun i hi ↦ congrArg T (e i hi))
  obtain ⟨hr, hcov⟩ := hw (T ∘ U) (fun n ↦ hl _ (hu n))
  refine ⟨fun n ↦ ⟨hv _ _ (hr n).1 (hr n).2, hf _ _ (hr n).1 (hr n).2⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨u, hu', hx⟩ := hcov {x} (hs x)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu'
  obtain ⟨v, hv', hxv⟩ := hc _ _ (hr n).1 (hr n).2 (mem_sUnion.mpr ⟨u, hn, hx rfl⟩)
  exact ⟨v, mem_iUnion.mpr ⟨n, hv'⟩, singleton_subset_iff.mpr hxv⟩

/-- Finite unions turn a point cover without finite subcover into an ω-cover. -/
theorem menger_of_omega (h : Wins .omega .fin .sequence X) : Wins .point .fin .sequence X :=
  point_of_finite_choices (k := .omega) (fun s hs ↦ (show s.Finite from hs).isCompact)
    finite_singleton (fun _ ↦ trivial) h

/-- Finite unions turn a point cover without finite subcover into a k-cover. -/
theorem markovMenger_of_markovK (h : Wins .compact .fin .current X) :
    Wins .point .fin .current X :=
  point_of_finite_choices (k := .compact) (fun _ hs ↦ hs) (fun _ ↦ isCompact_singleton)
    (fun _ ↦ rfl) h

private def controls (V : Set (Set X)) (W : Set X) (n : ℕ) : Prop :=
  ∀ l : List X, l.length = n → (∀ x ∈ l, x ∈ W) → ∃ u ∈ V, ∀ x ∈ l, x ∈ u

private def relative (K : Set X) : Prop :=
  ∀ U : Set (Set X), Legal .point U → ∃ V ⊆ U, V.Finite ∧ K ⊆ ⋃₀ V

private theorem control (K : Set X) (hr : relative K) (n : ℕ) (U : Set (Set X))
    (ho : ∀ u ∈ U, IsOpen u) (hc : Covers .omega U) :
    ∃ V ⊆ U, V.Finite ∧ ∃ W, K ⊆ W ∧ (IsCompact K → IsOpen W) ∧ controls V W n := by
  induction n generalizing U with
  | zero =>
    obtain ⟨u, hu, -⟩ := hc ∅ finite_empty
    refine ⟨{u}, singleton_subset_iff.mpr hu, finite_singleton _, univ, subset_univ _,
      fun _ ↦ isOpen_univ, fun l hl _ ↦ ⟨u, rfl, ?_⟩⟩
    simp only [List.length_eq_zero_iff.mp hl, List.not_mem_nil, IsEmpty.forall_iff, implies_true]
  | succ n ih =>
    have h (x : X) : Covers .omega {u ∈ U | x ∈ u} := by
      intro s hs
      obtain ⟨u, hu, he⟩ := hc (insert x s) ((show s.Finite from hs).insert x)
      exact ⟨u, ⟨hu, he (mem_insert _ _)⟩, (subset_insert _ _).trans he⟩
    choose V hv hf W hw hopen hctrl using fun x ↦
      ih {u ∈ U | x ∈ u} (fun u hu ↦ ho u hu.1) (h x)
    let J (x : X) := ⋂ u ∈ V x, u
    have hj (x : X) : IsOpen (J x) := (hf x).isOpen_biInter fun u hu ↦ ho u (hv x hu).1
    have hx (x : X) : x ∈ J x := mem_iInter₂.mpr fun _ hu ↦ (hv x hu).2
    obtain ⟨A, ha, hfa⟩ : ∃ A : Set X, A.Finite ∧ K ⊆ ⋃ x ∈ A, J x := by
      by_cases he : Nonempty X
      · obtain ⟨M, hm, hfm, hkm⟩ := hr (range J)
          ⟨range_nonempty _, forall_mem_range.mpr hj, by simp,
            by rintro _ ⟨x, rfl⟩; exact ⟨J x, mem_range_self _, singleton_subset_iff.mpr (hx x)⟩⟩
        choose a heq using fun u : M ↦ hm u.property
        have := hfm.to_subtype
        have hk : K ⊆ ⋃ x ∈ range a, J x := by
          intro x hK
          obtain ⟨u, hu, hxu⟩ := hkm hK
          exact mem_iUnion₂.mpr ⟨a ⟨u, hu⟩, mem_range_self _, (heq ⟨u, hu⟩).symm ▸ hxu⟩
        exact ⟨_, finite_range a, hk⟩
      · exact ⟨∅, finite_empty, fun x ↦ (he ⟨x⟩).elim⟩
    refine ⟨⋃ i ∈ A, V i, iUnion₂_subset fun i _ u hu ↦ (hv i hu).1,
      ha.biUnion (fun i _ ↦ hf i), (⋃ i ∈ A, J i) ∩ ⋂ i ∈ A, W i,
      subset_inter hfa (subset_iInter₂ fun i _ ↦ hw i), fun hk ↦
        (isOpen_biUnion fun i _ ↦ hj i).inter (ha.isOpen_biInter fun i _ ↦ hopen i hk), ?_⟩
    rintro (_ | ⟨x, l⟩) hl hs
    · simp only [List.length_nil, Nat.right_eq_add, Nat.add_eq_zero_iff, one_ne_zero,
        and_false] at hl
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs x (by simp only [List.mem_cons, true_or])).1
    obtain ⟨u, hu, hux⟩ := hctrl i l (by simpa using hl) fun y hy ↦
      mem_iInter₂.mp (hs y (by simp only [List.mem_cons, hy, or_true])).2 i hi
    refine ⟨u, mem_iUnion₂.mpr ⟨i, hi, hu⟩, fun y hy ↦ ?_⟩
    rcases List.mem_cons.mp hy with rfl | hy
    · exact mem_iInter₂.mp hxi u hu
    · exact hux y hy

private theorem compact_relative {K : Set X} (h : IsCompact K) : relative K := by
  intro U hu
  have hcov : K ⊆ ⋃ u ∈ U, u := by
    intro x _
    obtain ⟨u, hm, hx⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
    exact mem_iUnion₂.mpr ⟨u, hm, hx rfl⟩
  obtain ⟨V, hv, hf, hc⟩ := h.elim_finite_subcover_image (c := id) hu.2.1 hcov
  exact ⟨V, hv, hf, by simpa only [id_eq, sUnion_eq_biUnion] using hc⟩

private theorem thin_lists (h : CountableSubcover .compact X) (n : ℕ)
    {U : Set (Set X)} (hu : Legal .omega U) :
    ∃ V ⊆ U, V.Countable ∧ controls V univ n := by
  let A := {W : Set X | IsOpen W ∧ ∃ V ⊆ U, V.Finite ∧ controls V W n}
  have ha : Covers .compact A := by
    intro K hk
    obtain ⟨V, hv, hf, W, hw, ho, hc⟩ := control K (compact_relative hk) n U hu.2.1 hu.2.2.2
    exact ⟨W, ⟨ho hk, V, hv, hf, hc⟩, hw⟩
  by_cases ht : univ ∈ A
  · obtain ⟨-, V, hv, hf, hc⟩ := ht
    exact ⟨V, hv, hf.countable, hc⟩
  obtain ⟨W, hw, -⟩ := ha ∅ isCompact_empty
  obtain ⟨B, hb, hbc, hcov⟩ := h.out A ⟨⟨W, hw⟩, fun _ hx ↦ hx.1, fun _ ↦ ht, ha⟩
  choose V hv hf hc using fun W : B ↦ (hb W.property).2
  have := hbc.to_subtype
  refine ⟨⋃ i, V i, iUnion_subset hv, countable_iUnion fun i ↦ (hf i).countable, ?_⟩
  intro l hl _
  obtain ⟨W, hW, hsub⟩ := hcov {x | x ∈ l} l.finite_toSet.isCompact
  obtain ⟨u, hu, hx⟩ := hc ⟨W, hW⟩ l hl (fun _ h ↦ hsub h)
  exact ⟨u, mem_iUnion.mpr ⟨_, hu⟩, hx⟩

/-- A k-Lindelöf space has countable ω-subcovers. -/
theorem omegaLindelof_of_k (h : CountableSubcover .compact X) :
    CountableSubcover .omega X where
  out U hu := by
    classical
    choose V hv hc he using fun n ↦ thin_lists h n hu
    refine ⟨⋃ n, V n, iUnion_subset hv, countable_iUnion hc, ?_⟩
    intro s hs
    let l := (show s.Finite from hs).toFinset.toList
    obtain ⟨u, hu', hsub⟩ := he l.length l rfl fun _ _ ↦ mem_univ _
    exact ⟨u, mem_iUnion.mpr ⟨_, hu'⟩, fun x hx ↦ hsub x (by simpa [l])⟩

/-- With finite compact sets, a Markov Menger strategy gives one for the k-game. -/
theorem markovK_of_anticompact [AnticompactSpace X] (h : Wins .point .fin .current X) :
    Wins .compact .fin .current X := by
  classical
  obtain ⟨s, hs, hr⟩ := (sigmaRelative_of_markov h).out
  let K (n : ℕ) := ⋃ i ∈ Iic n, s i
  have hk (n : ℕ) : relative (K n) := by
    intro U hu
    choose V hv hf hc using fun i ↦ hr i U hu
    exact ⟨⋃ i ∈ Iic n, V i, iUnion₂_subset fun i _ ↦ hv i,
      (finite_Iic n).biUnion (fun i _ ↦ hf i),
      iUnion₂_subset fun i hi ↦ (hc i).trans (sUnion_mono (fun _ h ↦ mem_iUnion₂.mpr ⟨i, hi, h⟩))⟩
  have hp (t : ℕ × ℕ) (U : Set (Set X)) (hu : Legal .compact U) :
      ∃ V ⊆ U, V.Finite ∧ controls V (K t.1) t.2 := by
    obtain ⟨V, hv, hf, W, hw, -, hc⟩ := control _ (hk t.1) t.2 U hu.2.1
      ((compact_iff_omega U).mp hu.2.2.2)
    exact ⟨V, hv, hf, fun l hl hh ↦ hc l hl fun x hx ↦ hw (hh x hx)⟩
  choose! V hv hf hc using hp
  refine ⟨fun U n ↦ V n.unpair (U n), fun _ _ n he ↦ congrArg _ (he n rfl),
    fun U hu ↦ ⟨fun n ↦ ⟨hv _ _ (hu n), hf _ _ (hu n)⟩, ?_⟩⟩
  intro A hA
  have ha := AnticompactSpace.finite_of_isCompact _ hA
  choose f hf' using fun x ↦ mem_iUnion.mp (hs.symm ▸ mem_univ x : x ∈ ⋃ i, s i)
  obtain ⟨n, hn⟩ := (ha.image f).bddAbove
  let l := ha.toFinset.toList
  have hl (x : X) : x ∈ l ↔ x ∈ A := by simp only [Finset.mem_toList, Finite.mem_toFinset, l]
  obtain ⟨u, hu', hx⟩ := hc (n, l.length) _ (hu (Nat.pair n l.length)) l rfl fun x hxl ↦
    mem_iUnion₂.mpr ⟨f x, hn (mem_image_of_mem f ((hl x).mp hxl)), hf' x⟩
  exact ⟨u, mem_iUnion.mpr ⟨Nat.pair n l.length, by simpa only [Nat.unpair_pair] using hu'⟩,
    fun x hxa ↦ hx x ((hl x).mpr hxa)⟩

end TopologyByExample.CoverGames

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.PiMenger
section _Consolidated_012

/-!
# Menger strategies and compact exhaustions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CoverGames

open SatE CompactTests

variable {X : Type*} [TopologicalSpace X]

private theorem compact_blocks {x : X} {U D : ℕ → Set X} (hu : (𝓝 x).HasAntitoneBasis U)
    (hd : ∀ n, D n ⊆ U n) (hf : ∀ n, (D n).Finite) : IsCompact (insert x (⋃ n, D n)) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} W hw hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_insert _ _))
  obtain ⟨N, hN⟩ := hu.mem_iff.mp ((hw i).mem_nhds hi)
  have he : (⋃ n ∈ Iio N, D n).Finite := (finite_Iio N).biUnion fun n _ ↦ hf n
  obtain ⟨s, hs⟩ := he.isCompact.elim_finite_subcover W hw
    (fun y hy ↦ hc (.inr (iUnion₂_subset (fun n _ ↦ subset_iUnion D n) hy)))
  refine ⟨insert i s, fun y hy ↦ mem_iUnion₂.mpr ?_⟩
  rcases hy with rfl | hy
  · exact ⟨i, Finset.mem_insert_self _ _, hi⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  rcases lt_or_ge n N with h | h
  · obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp (hs (mem_iUnion₂.mpr ⟨n, h, hn⟩))
    exact ⟨j, Finset.mem_insert_of_mem hj, hy⟩
  · exact ⟨i, Finset.mem_insert_self _ _, hN (hu.antitone h (hd n hn))⟩

/-- The omitted points in finite selections from co-singleton covers force compact
neighbourhoods at every point of a first-countable T₁ k-Menger space. -/
theorem hemi_of_first_kMenger [T1Space X] [FirstCountableTopology X]
    (h : Wins .compact .fin .sequence X) : Hemicompact X := by
  have : LindelofSpace X := menger_lindelof (point_of_finite_choices (k := .compact)
    (fun _ hs ↦ hs) (fun _ ↦ isCompact_singleton) (fun _ ↦ trivial) h)
  suffices WeaklyLocallyCompactSpace X by
    have := sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace (X := X)
    exact weak_sigma_hemi
  constructor
  intro x
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  by_contra! hn
  let V (n : ℕ) := (fun y ↦ ({y} : Set X)ᶜ) '' U n
  have hv (n : ℕ) : Legal .compact (V n) := by
    refine ⟨⟨_, mem_image_of_mem _ (mem_of_mem_nhds (hu.mem n))⟩, ?_, ?_, ?_⟩
    · rintro _ ⟨y, -, rfl⟩
      exact isClosed_singleton.isOpen_compl
    · rintro _ ⟨y, -, he⟩
      change ({y} : Set X)ᶜ = univ at he
      exact (show y ∈ ({y} : Set X)ᶜ by rw [he]; trivial) rfl
    · intro K hk
      obtain ⟨y, hy, hy'⟩ := not_subset.mp
        (show ¬ U n ⊆ K from fun hs ↦ hn K hk (mem_of_superset (hu.mem n) hs))
      exact ⟨_, mem_image_of_mem _ hy, fun z hz he ↦ hy' ((show z = y from he) ▸ hz)⟩
  obtain ⟨F, -, hw⟩ := h.out
  obtain ⟨hf, hc⟩ := hw V hv
  have : Nonempty X := ⟨x⟩
  choose! y hy he using fun n w (hw : w ∈ F V n) ↦
    show ∃ y ∈ U n, ({y} : Set X)ᶜ = w from (hf n).1 hw
  have hk := compact_blocks (D := fun n ↦ y n '' F V n) hu
    (fun n ↦ image_subset_iff.mpr fun w hw ↦ hy n w hw)
    (fun n ↦ (show (F V n).Finite from (hf n).2).image _)
  obtain ⟨w, hw, hsub⟩ := hc _ hk
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  have hyw := hsub (.inr (mem_iUnion.mpr ⟨n, mem_image_of_mem (y n) hn⟩))
  have hmiss : y n w ∈ ({y n w} : Set X)ᶜ := (he n w hn).symm ▸ hyw
  exact hmiss rfl

/-- A regular Markov k-Menger space has a cofinal sequence of compact sets. -/
theorem hemi_of_regular_markovK [RegularSpace X] (h : Wins .compact .fin .current X) :
    Hemicompact X := by
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨fun _ ↦ univ, fun _ ↦ isCompact_univ, fun A _ ↦ ⟨0, subset_univ A⟩⟩
  obtain ⟨F, he, hw⟩ := h.out
  let R (n : ℕ) := {x : X | ∀ U, Legal .compact U → x ∈ ⋃₀ F (fun _ ↦ U) n}
  have hr (n : ℕ) (U : Set (Set X)) (hu : Legal .point U) :
      ∃ V ⊆ U, V.Finite ∧ R n ⊆ ⋃₀ V := by
    by_cases e : univ ∈ unions U
    · obtain ⟨V, hv, hf, hc⟩ := e
      exact ⟨V, hv, hf, hc.symm ▸ subset_univ _⟩
    have hl := unions_legal (k := .compact) (fun _ hs ↦ hs) hu e
    obtain ⟨hs, hf⟩ := (hw (fun _ ↦ unions U) (fun _ ↦ hl)).1 n
    obtain ⟨V, hv, hf, hc⟩ := flatten_finite hs hf
    exact ⟨V, hv, hf, fun _ hx ↦ hc (hx _ hl)⟩
  choose! V hv hf hc using hr
  let G (n : ℕ) (p : ℕ → Set (Set X)) (m : ℕ) := V n (p m)
  refine ⟨fun n ↦ kset (G n) (fun _ ↦ ∅) 0, fun n ↦ isCompact_kset hX
    (fun p hp m ↦ ⟨hv n _ (hp m), hf n _ (hp m)⟩) (by simp), ?_⟩
  intro K hk
  have hex : ∃ n, K ⊆ R n := by
    by_contra! hn
    have hmiss (n : ℕ) : ∃ U, Legal .compact U ∧ ¬ K ⊆ ⋃₀ F (fun _ ↦ U) n := by
      by_contra! h'
      exact hn n fun _ hx U hu ↦ h' U hu hx
    choose U hu hbad using hmiss
    obtain ⟨u, hu', hs⟩ := (hw U hu).2 K hk
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu'
    rw [he U (fun _ ↦ U n) n (by rintro i (rfl : i = n); rfl)] at hn
    exact hbad n fun _ hx ↦ ⟨u, hn, hs hx⟩
  obtain ⟨n, hn⟩ := hex
  refine ⟨n, fun x hx ↦ mem_iInter.mpr fun U ↦ subset_closure ?_⟩
  simpa only [resp, G, extend_of_le le_rfl] using hc n _ U.property (hn hx)

variable [SecondCountableTopology X] [Nonempty X]

private theorem basic_refinement {U : Set (Set X)} (hu : Legal .point U) :
    ∃ V ⊆ countableBasis X, Legal .point V ∧ ∀ v ∈ V, ∃ u ∈ U, v ⊆ u := by
  let V := {v ∈ countableBasis X | ∃ u ∈ U, v ⊆ u}
  have h (x : X) : ∃ v ∈ V, x ∈ v := by
    obtain ⟨u, hu', hx⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
    obtain ⟨v, hv, hxv, hs⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
      (hx rfl) (hu.2.1 _ hu')
    exact ⟨v, ⟨hv, u, hu', hs⟩, hxv⟩
  obtain ⟨v, hv, -⟩ := h (Classical.arbitrary X)
  refine ⟨V, fun _ hw ↦ hw.1, ⟨⟨v, hv⟩, fun _ hw ↦ (isBasis_countableBasis X).isOpen hw.1,
    fun he ↦ (he rfl).elim, ?_⟩, fun _ hw ↦ hw.2⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨u, hu, hx⟩ := h x
  exact ⟨u, hu, singleton_subset_iff.mpr hx⟩

omit [Nonempty X] in
/-- A tree of basic covers with one branch for each possible sequence of responses
reduces a winning strategy to a Markov strategy in a second-countable space. -/
theorem markov_of_second_strategic (h : Wins .point .fin .history X) :
    Wins .point .fin .current X := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · exact markov_of_countable.finite
  obtain ⟨F, hF, hw⟩ := h.out
  have hF' : ∀ U V n, (∀ i, i ≤ n → U i = V i) → F U n = F V n := fun U V n he ↦ hF U V n he
  let D := {U : Set (Set X) // Legal .point U ∧ U ⊆ countableBasis X}
  have : Nonempty D := by
    obtain ⟨V, hv, hl, -⟩ := basic_refinement
      (legal_range hX (fun _ ↦ isOpen_univ) (fun x ↦ mem_univ x))
    exact ⟨⟨V, hl, hv⟩⟩
  let w (p : ℕ → Set (Set X)) (n : ℕ) (u : D) := F (extend p n u.val) n
  have hsel (p : ℕ → Set (Set X)) (n : ℕ) (hp : ∀ i < n, Legal .point (p i)) (u : D) :
      w p n u ⊆ u.val ∧ (w p n u).Finite := by
    obtain ⟨hs, hf⟩ := (hw _ (extend_legal hp u.property.1)).1 n
    exact ⟨by simpa only [w, extend_of_le le_rfl] using hs, hf⟩
  have hrep (p : ℕ → Set (Set X)) (n : ℕ) (hp : ∀ i < n, Legal .point (p i)) :
      ∃ e : ℕ → D, ∀ u : D, ∃ k, w p n (e k) = w p n u := by
    have hc : (range (w p n)).Countable := by
      apply (countable_ofPred_finite_subset (countable_countableBasis X)).mono
      rintro _ ⟨u, rfl⟩
      exact ⟨(hsel p n hp u).2, (hsel p n hp u).1.trans u.property.2⟩
    obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp hc
    choose! a ha using fun k (hk : f k ∈ range (w p n)) ↦ show ∃ u, w p n u = f k from hk
    refine ⟨a, fun u ↦ ?_⟩
    obtain ⟨k, hk⟩ := hf (mem_range_self u)
    exact ⟨k, (ha k ⟨u, hk.symm⟩).trans hk⟩
  choose! e he using hrep
  let c (p : ℕ → Set (Set X)) (n k : ℕ) := (e p n k).val
  have hl : ∀ p n k, (∀ i < n, Legal .point (p i)) → Legal .point (c p n k) :=
    fun p n k _ ↦ (e p n k).property.1
  let R (s : List ℕ) := {x | ∀ u : D, x ∈ ⋃₀ w (node c s) s.length u}
  have hc (x : X) : ∃ s, x ∈ R s := by
    by_contra! hx
    have hk (s : List ℕ) : ∃ k,
        x ∉ resp F (node c s) s.length (c (node c s) s.length k) := by
      obtain ⟨u, hu⟩ := not_forall.mp (hx s)
      obtain ⟨k, hku⟩ := he _ _ (node_legal hl s) u
      refine ⟨k, ?_⟩
      change x ∉ ⋃₀ w (node c s) s.length (e (node c s) s.length k)
      rwa [hku]
    choose g hg using hk
    obtain ⟨u, hu, hxu⟩ := (hw (play c g) (play_legal g hl)).2 {x} ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    rw [response_play hF', play_def (c := c) (g := g) (n := n)] at hn
    have := hg (path g n)
    rw [length_path] at this
    exact this ⟨u, hn, hxu rfl⟩
  obtain ⟨a, ha⟩ := exists_surjective_nat (List ℕ)
  suffices SigmaRelative X from markov_of_sigmaRelative
  refine ⟨fun n ↦ R (a n), eq_univ_of_forall fun x ↦ ?_, fun n U hu ↦ ?_⟩
  · obtain ⟨s, hs⟩ := hc x
    obtain ⟨n, rfl⟩ := ha s
    exact mem_iUnion.mpr ⟨n, hs⟩
  · obtain ⟨V, hv, hlv, hr⟩ := basic_refinement hu
    let d : D := ⟨V, hlv, hv⟩
    choose! b hb hsub using hr
    obtain ⟨hs, hf⟩ := hsel _ _ (node_legal hl (a n)) d
    refine ⟨_, image_subset_iff.mpr (fun v h ↦ hb v (hs h)), hf.image b, fun x hx ↦ ?_⟩
    obtain ⟨v, hv, hxv⟩ := hx d
    exact ⟨_, mem_image_of_mem b hv, hsub v (hs hv) hxv⟩

end TopologyByExample.CoverGames

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.PiWellBased
section _Consolidated_013

/-!
# Countable neighbourhood traces in well-based spaces and P-spaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem small_trace {x : X}
    (h : ∀ {I : Type u} [Countable I] (U : I → Set X), (∀ i, U i ∈ 𝓝 x) → ⋂ i, U i ∈ 𝓝 x)
    {s : Set X} (hc : s.Countable) : (𝓝[s] x).IsCountablyGenerated := by
  let A := s \ (𝓝 x).ker
  have := (hc.mono (show A ⊆ s from sdiff_subset)).to_subtype
  have he (y : A) : ∃ U ∈ 𝓝 x, y.val ∉ U := by
    simpa [Filter.mem_ker] using y.property.2
  choose U hu hy using he
  have hb : (𝓝[s] x).HasBasis (fun _ : Unit ↦ True) (fun _ ↦ s ∩ (𝓝 x).ker) := by
    refine hasBasis_iff.mpr fun V ↦ ⟨fun hv ↦ ?_, ?_⟩
    · obtain ⟨W, hw, hs⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hv
      exact ⟨(), trivial, fun _ ha ↦ hs ⟨Filter.mem_ker.mp ha.2 _ hw, ha.1⟩⟩
    · rintro ⟨_, _, hs⟩
      refine mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr ⟨_, h U hu, fun y ha ↦ hs ⟨ha.2, ?_⟩⟩
      by_contra hn
      exact hy ⟨y, ha.2, hn⟩ (mem_iInter.mp ha.1 _)
  exact hb.isCountablyGenerated

/-- A well-ordered base is countably generated or closed under countable intersections
after passing to the neighbourhood filter. -/
theorem RadialMore.WellBased.alphaOne [RadialMore.WellBased X] : Alpha.Space .one X := by
  apply Alpha.of_countably_generated
  intro x s hc
  by_cases h : (𝓝 x).IsCountablyGenerated
  · infer_instance
  exact small_trace (fun U hu ↦ RadialMore.inter (RadialMore.WellBased.out x) h hu) hc

/-- Countable intersections of open sets suffice for simultaneous diagonalisation. -/
theorem PSpace.alphaOne [PSpace X] : Alpha.Space .one X := by
  apply Alpha.of_countably_generated
  intro x s hc
  refine small_trace ?_ hc
  intro I _ U hu
  choose V hv ho hx using fun i ↦ mem_nhds_iff.mp (hu i)
  exact mem_of_superset ((PSpace.isOpen_iInter V ho).mem_nhds (mem_iInter.mpr hx)) (iInter_mono hv)

/-- In an R₀ space of countable π-character, a well-ordered local base can be thinned
to a countable one. -/
theorem RadialMore.WellBased.firstCountable [RadialMore.WellBased X]
    [CountablePiCharacter X] [R0Space X] : FirstCountableTopology X where
  nhds_generated_countable x := by
    by_contra hn
    obtain ⟨B, ⟨ho, hb⟩, hc⟩ := CountablePiCharacter.out x
    have := hc.to_subtype
    have he (b : B) : ∃ U ∈ 𝓝 x, ¬ b.val ⊆ U := by
      by_contra! h
      obtain ⟨hopen, y, hy⟩ := ho _ b.property
      have hxy : x ⤳ y := specializes_iff_mem_closure.mpr (by
        rw [R0Space.closure_singleton]
        exact Filter.mem_ker.mpr fun V hv ↦ h V hv hy)
      have hx := hxy.mem_open hopen hy
      have ha : (𝓝 x).HasBasis (fun _ : Unit ↦ True) (fun _ ↦ b.val) :=
        hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ⟨(), trivial, h U hu⟩,
          fun ⟨_, _, hs⟩ ↦ mem_of_superset (hopen.mem_nhds hx) hs⟩
      exact hn ha.isCountablyGenerated
    choose U hu hmiss using he
    obtain ⟨V, hv, hvo, hx⟩ := mem_nhds_iff.mp
      (RadialMore.inter (RadialMore.WellBased.out x) hn hu)
    obtain ⟨b, hB, hs⟩ := hb _ hvo hx
    exact hmiss ⟨b, hB⟩ (hs.trans (hv.trans (iInter_subset U _)))

end TopologyByExample

end
end _Consolidated_013
