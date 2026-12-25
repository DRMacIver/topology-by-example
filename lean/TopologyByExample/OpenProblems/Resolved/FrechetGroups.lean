/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.Resolved.CountableSupports
import TopologyByExample.Spaces.OmegaOne

/-!
# A Fréchet–Urysohn topological group that is not countably metacompact

There is a symmetric function `h` on pairs of countable ordinals such that for every `β` and `K`
only finitely many `α < β` have `h α β ≤ K`. The space `X` consists of the pairs `(α, n)` of a
countable ordinal and a natural number, and of the sequences `p = (α_n, c_n)` with distinct `α_n`
and `max c_n c_m ≤ h α_n α_m`, which are isolated. A basic neighbourhood of `(α, n)` contains the
sequences `p` with `α_n = α` and `c_n ≥ k`. Every point of `X` lies in only countably many basic
sets, and every system of open sets around the sets of pairs with second coordinate at least `n`
has a common point. The space `X` is a closed subspace of a group of functions with countable
support.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CountableSupports

open FrontierMined

private theorem exists_enum (β : OmegaOne) : ∃ e : OmegaOne → ℕ, InjOn e (Iio β) :=
  by
  exact Set.countable_iff_exists_injOn.mp (OmegaOne.countable_Iio β)

private def enum (β : OmegaOne) : OmegaOne → ℕ := (exists_enum β).choose

private def ht (α β : OmegaOne) : ℕ := enum (max α β) (min α β)

private theorem ht_comm (α β : OmegaOne) : ht α β = ht β α := by
  rw [ht, ht, max_comm, min_comm]

private theorem finite_low (β : OmegaOne) (K : ℕ) : {α | α < β ∧ ht α β < K}.Finite := by
  refine Set.Finite.of_finite_image ((finite_Iio K).subset ?_)
    ((exists_enum β).choose_spec.mono fun α h ↦ h.1)
  rintro _ ⟨α, ⟨h1, h2⟩, rfl⟩
  rw [ht, max_eq_right h1.le, min_eq_left h1.le] at h2
  exact h2

/-- Only finitely many points are far from few points of an uncountable set. -/
private theorem finite_exceptional {B : Set OmegaOne} (hB : ¬ B.Countable) (K : ℕ) :
    {α | {β ∈ B | β ≠ α ∧ K ≤ ht α β}.Countable}.Finite := by
  by_contra hinf
  let g := Set.Infinite.natEmbedding _ hinf
  let S : Set OmegaOne := range fun n ↦ (g n).val
  have hS : ∀ α ∈ S, {β ∈ B | β ≠ α ∧ K ≤ ht α β}.Countable := by
    rintro _ ⟨n, rfl⟩
    exact (g n).property
  have hSc : S.Countable := countable_range _
  have hSi : S.Infinite :=
    infinite_range_of_injective (Subtype.val_injective.comp g.injective)
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hSc
  have h1 : (Iic γ ∪ ⋃ α ∈ S, {β ∈ B | β ≠ α ∧ K ≤ ht α β}).Countable :=
    (OmegaOne.countable_Iic γ).union (hSc.biUnion hS)
  obtain ⟨β, hβB, hβ⟩ := not_subset.mp fun h ↦ hB (h1.mono h)
  rw [mem_union, not_or] at hβ
  refine hSi ((finite_low β K).subset fun α hα ↦ ?_)
  have h2 : α < β := (hγ hα).trans_lt (not_le.mp hβ.1)
  refine ⟨h2, not_le.mp fun h3 ↦ hβ.2 (mem_iUnion₂.mpr ⟨α, hα, hβB, h2.ne', h3⟩)⟩

/-- The recursion step. -/
private theorem exists_step (n : ℕ) (K : ℕ → ℕ) (B : ℕ → Set OmegaOne)
    (hB : ∀ m, ¬ (B m).Countable) :
    ∃ α ∈ B n, ∀ m, ¬ {β ∈ B m | β ≠ α ∧ K m ≤ ht α β}.Countable := by
  have h1 : (⋃ m, {α | {β ∈ B m | β ≠ α ∧ K m ≤ ht α β}.Countable}).Countable :=
    countable_iUnion fun m ↦ (finite_exceptional (hB m) (K m)).countable
  obtain ⟨α, hα, h2⟩ := not_subset.mp fun h ↦ hB n (h1.mono h)
  exact ⟨α, hα, fun m h ↦ h2 (mem_iUnion.mpr ⟨m, h⟩)⟩

private theorem exists_selection (K : ℕ → ℕ) (B : ℕ → Set OmegaOne)
    (hB : ∀ m, ¬ (B m).Countable) :
    ∃ a : ℕ → OmegaOne, (∀ n, a n ∈ B n) ∧
      ∀ n m, n ≠ m → a n ≠ a m ∧ max (K n) (K m) ≤ ht (a n) (a m) := by
  let T := {B : ℕ → Set OmegaOne // ∀ m, ¬ (B m).Countable}
  choose p hp hp' using fun (n : ℕ) (C : T) ↦
    exists_step n (fun m ↦ max (K n) (K m)) C.val C.property
  let s : ℕ → T := fun n ↦ Nat.rec ⟨B, hB⟩ (fun n C ↦ ⟨_, hp' n C⟩) n
  have hs (n m : ℕ) : (s (n + 1)).val m =
      {β ∈ (s n).val m | β ≠ p n (s n) ∧ max (K n) (K m) ≤ ht (p n (s n)) β} := rfl
  have hanti (m : ℕ) : Antitone fun n ↦ (s n).val m := antitone_nat_of_succ_le fun n ↦ by
    rw [hs]
    exact sep_subset _ _
  have hlt (n m : ℕ) (h : n < m) :
      p n (s n) ≠ p m (s m) ∧ max (K n) (K m) ≤ ht (p n (s n)) (p m (s m)) := by
    have h1 := hanti m (Nat.succ_le_of_lt h) (hp m (s m))
    change _ ∈ (s (n + 1)).val m at h1
    rw [hs] at h1
    exact ⟨h1.2.1.symm, h1.2.2⟩
  refine ⟨fun n ↦ p n (s n), fun n ↦ hanti n (Nat.zero_le n) (hp n (s n)), fun n m h ↦ ?_⟩
  rcases lt_or_gt_of_ne h with h | h
  · exact hlt n m h
  · rw [max_comm, ht_comm]
    exact ⟨(hlt m n h).1.symm, (hlt m n h).2⟩

/-! ### The space -/

/-- The isolated points. -/
private def Seq : Type :=
  {p : ℕ → OmegaOne × ℕ // ∀ n m, n ≠ m → (p n).1 ≠ (p m).1 ∧
    max (p n).2 (p m).2 ≤ ht (p n).1 (p m).1}

/-- The basic sets. -/
private def nbd (k : ℕ) : (OmegaOne × ℕ) ⊕ Seq → Set ((OmegaOne × ℕ) ⊕ Seq)
  | .inl a => {y | y = .inl a ∨ ∃ p : Seq, y = .inr p ∧ (p.val a.2).1 = a.1 ∧ k ≤ (p.val a.2).2}
  | .inr p => {.inr p}

private theorem inl_mem {k : ℕ} {a b : OmegaOne × ℕ} : Sum.inl a ∈ nbd k (.inl b) ↔ a = b := by
  simp [nbd]

private theorem inr_mem {k : ℕ} {p : Seq} {b : OmegaOne × ℕ} :
    Sum.inr p ∈ nbd k (.inl b) ↔ (p.val b.2).1 = b.1 ∧ k ≤ (p.val b.2).2 := by
  simp [nbd]

private theorem mem_inr {k : ℕ} {p : Seq} {y} : y ∈ nbd k (.inr p) ↔ y = .inr p := Iff.rfl

private theorem self_mem (k : ℕ) (x) : x ∈ nbd k x := by
  rcases x with a | p
  · exact inl_mem.mpr rfl
  · exact mem_inr.mpr rfl

private theorem nbd_anti (x) : Antitone fun k ↦ nbd k x := by
  intro k j hkj y hy
  rcases x with a | p
  · rcases y with b | q
    · exact inl_mem.mpr (inl_mem.mp hy)
    · exact inr_mem.mpr ⟨(inr_mem.mp hy).1, hkj.trans (inr_mem.mp hy).2⟩
  · exact hy

private theorem inr_notMem (p : Seq) (a : OmegaOne × ℕ) :
    Sum.inr p ∉ nbd ((p.val a.2).2 + 1) (.inl a) := fun h ↦
  absurd (inr_mem.mp h).2 (Nat.not_succ_le_self _)

private theorem nbd_disjoint (x y) (hxy : x ≠ y) : ∃ k, Disjoint (nbd k x) (nbd k y) := by
  rcases x with a | p
  · rcases y with b | q
    · refine ⟨ht a.1 b.1 + 1, disjoint_left.mpr fun z hz hz' ↦ ?_⟩
      rcases z with c | r
      · exact hxy (congrArg _ ((inl_mem.mp hz).symm.trans (inl_mem.mp hz')))
      have h1 := inr_mem.mp hz
      have h2 := inr_mem.mp hz'
      by_cases hn : a.2 = b.2
      · refine hxy (congrArg _ (Prod.ext ?_ hn))
        rw [← h1.1, ← h2.1, hn]
      · have h3 := (r.property _ _ hn).2
        rw [h1.1, h2.1] at h3
        have h4 := h1.2.trans ((le_max_left _ _).trans h3)
        omega
    · exact ⟨_, disjoint_right.mpr fun z hz ↦ mem_inr.mp hz ▸ inr_notMem q a⟩
  · rcases y with b | q
    · exact ⟨_, disjoint_left.mpr fun z hz ↦ mem_inr.mp hz ▸ inr_notMem p b⟩
    · exact ⟨0, disjoint_left.mpr fun z hz hz' ↦ hxy ((mem_inr.mp hz).symm.trans hz')⟩

private theorem nbd_clopen (a k x) : ∃ j, nbd j a ⊆ nbd k x ∨ Disjoint (nbd j a) (nbd k x) := by
  by_cases hax : a = x
  · exact ⟨k, .inl (hax ▸ Subset.rfl)⟩
  rcases a with a | p
  · rcases x with b | q
    · by_cases hn : a.2 = b.2
      · refine ⟨0, .inr (disjoint_left.mpr fun z hz hz' ↦ hax ?_)⟩
        rcases z with c | r
        · exact congrArg _ ((inl_mem.mp hz).symm.trans (inl_mem.mp hz'))
        · refine congrArg _ (Prod.ext ?_ hn)
          rw [← (inr_mem.mp hz).1, ← (inr_mem.mp hz').1, hn]
      · refine ⟨ht a.1 b.1 + 1, .inr (disjoint_left.mpr fun z hz hz' ↦ ?_)⟩
        rcases z with c | r
        · exact hax (congrArg _ ((inl_mem.mp hz).symm.trans (inl_mem.mp hz')))
        have h1 := inr_mem.mp hz
        have h3 := (r.property _ _ hn).2
        rw [h1.1, (inr_mem.mp hz').1] at h3
        have h4 := h1.2.trans ((le_max_left _ _).trans h3)
        omega
    · exact ⟨_, .inr (disjoint_right.mpr fun z hz ↦ mem_inr.mp hz ▸ inr_notMem q a)⟩
  · by_cases h : Sum.inr p ∈ nbd k x
    · exact ⟨0, .inl fun z hz ↦ mem_inr.mp hz ▸ h⟩
    · exact ⟨0, .inr (disjoint_left.mpr fun z hz ↦ mem_inr.mp hz ▸ h)⟩

private theorem nbd_countable (y) :
    {i : ℕ × ((OmegaOne × ℕ) ⊕ Seq) | y ∈ nbd i.1 i.2}.Countable := by
  rcases y with b | p
  · refine (countable_range fun k : ℕ ↦ (k, (Sum.inl b : (OmegaOne × ℕ) ⊕ Seq))).mono ?_
    rintro ⟨k, a | q⟩ h
    · exact ⟨k, by rw [inl_mem.mp h]⟩
    · exact absurd (show Sum.inl _ = Sum.inr _ from h) Sum.inl_ne_inr
  · refine ((countable_range fun k : ℕ ↦ (k, (Sum.inr p : (OmegaOne × ℕ) ⊕ Seq))).union
      (countable_range fun k : ℕ × ℕ ↦
        (k.1, (Sum.inl ((p.val k.2).1, k.2) : (OmegaOne × ℕ) ⊕ Seq)))).mono ?_
    rintro ⟨k, a | q⟩ h
    · exact .inr ⟨(k, a.2), congrArg (fun c ↦ (k, (Sum.inl (c, a.2) : (OmegaOne × ℕ) ⊕ Seq)))
        (inr_mem.mp h).1⟩
    · exact .inl ⟨k, congrArg (fun c ↦ (k, c)) (show Sum.inr p = Sum.inr q from h)⟩

private theorem exists_frechet_group : ∃ (G : Type) (_ : TopologicalSpace G),
    AdmitsTopologicalGroupStructure G ∧ FrechetUrysohnSpace G ∧ T1Space G ∧
      ¬ CountablyMetacompactSpace G := by
  refine exists_group self_mem nbd_anti nbd_disjoint nbd_clopen nbd_countable
    (F := fun n ↦ Sum.inl '' {a : OmegaOne × ℕ | n ≤ a.2})
    (fun m n h ↦ image_mono fun a ha ↦ h.trans ha) ?_ (fun n x hx ↦ ⟨0, ?_⟩) fun k ↦ ?_
  · refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨a, -, rfl⟩ := mem_iInter.mp hx 0
    obtain ⟨b, hb, hab⟩ := mem_iInter.mp hx (a.2 + 1)
    rw [Sum.inl_injective hab] at hb
    exact Nat.not_succ_le_self _ hb
  · refine disjoint_right.mpr ?_
    rintro _ ⟨a, ha, rfl⟩ h
    rcases x with b | p
    · exact hx ⟨a, ha, by rw [inl_mem.mp h]⟩
    · exact absurd (show Sum.inl _ = Sum.inr _ from h) Sum.inl_ne_inr
  · have h1 (n : ℕ) : ∃ K, ¬ {α | k n (.inl (α, n)) = K}.Countable := by
      by_contra! h
      refine not_countable_univ (α := OmegaOne) ((countable_iUnion h).mono fun α _ ↦ ?_)
      exact mem_iUnion.mpr ⟨_, rfl⟩
    choose K hK using h1
    obtain ⟨a, haB, ha⟩ := exists_selection K _ hK
    refine ⟨.inr ⟨fun n ↦ (a n, K n), ha⟩, fun n ↦ ⟨.inl (a n, n), ⟨(a n, n), le_refl n, rfl⟩, ?_⟩⟩
    exact inr_mem.mpr ⟨rfl, (haB n).le⟩

/-- There is a Fréchet–Urysohn topological group that is not countably metacompact. -/
public theorem op7804 : Curated100Frontier7804 := by
  obtain ⟨G, _, h1, h2, -, h4⟩ := exists_frechet_group
  exact ⟨G, inferInstance, h1, h2, h4⟩

/-- There is a sequential topological group that is not countably metacompact. -/
public theorem op8171 : Curated100Frontier8171 := by
  obtain ⟨G, _, h1, h2, -, h4⟩ := exists_frechet_group
  exact ⟨G, inferInstance, h1, inferInstance, h4⟩

/-- There is a countably tight topological group that is not countably metacompact. -/
public theorem op8614 : Curated100Frontier8614 := by
  obtain ⟨G, _, h1, h2, -, h4⟩ := exists_frechet_group
  exact ⟨G, inferInstance, h1, countablyTightSpace_of_frechetUrysohnSpace, h4⟩

/-- There is a radial topological group that is not countably metacompact. -/
public theorem op9293 : Curated100Frontier9293 := by
  obtain ⟨G, _, h1, h2, h3, h4⟩ := exists_frechet_group
  exact ⟨G, inferInstance, h1, radialSpace_of_frechetUrysohnSpace, h4⟩

end TopologyByExample.OpenProblems.Resolved.CountableSupports
