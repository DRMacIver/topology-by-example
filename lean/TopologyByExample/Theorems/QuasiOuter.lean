/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiDefs
public import TopologyByExample.Theorems.CompactOuterCharacter
import Mathlib.Order.KonigLemma
import Mathlib.Tactic.Linarith

/-!
# Compact sets and convergent play

Finite subcovers of the replies to moves marked in a compact set give a
finitely branching tree of plays. The intersection of the level covers is a
compact enlargement of countable character. For a compatible quasi-metric
the compact set itself already has countable character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Forward thickenings give a countable outer base at each compact set. -/
theorem QuasiMetrizableSpace.countableCharacter (h : QuasiMetrizableSpace X)
    {K : Set X} (hk : IsCompact K) : (𝓝ˢ K).IsCountablyGenerated := by
  obtain ⟨q⟩ := h
  let B (n : ℕ) := {y | ∃ x ∈ K, q.d x y < 1 / (n + 1 : ℝ)}
  suffices (𝓝ˢ K).HasBasis (fun _ ↦ True) B from this.isCountablyGenerated
  refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
  · by_contra! hn
    have step (n : ℕ) : ∃ x ∈ K, ∃ y ∉ U, q.d x y < 1 / (n + 1 : ℝ) := by
      obtain ⟨y, ⟨x, hx, hd⟩, hy⟩ := not_subset.mp (hn n trivial)
      exact ⟨x, hx, y, hy, hd⟩
    choose x hx y hy hd using step
    obtain ⟨z, hz, hcl⟩ :=
      hk.exists_mapClusterPt_of_frequently (f := x) (l := atTop)
        (Eventually.of_forall hx).frequently
    obtain ⟨ε, he, hs⟩ := (q.basis z).mem_iff.mp (mem_nhdsSet_iff_forall.mp hu z hz)
    have ht : ∀ᶠ n : ℕ in atTop, 1 / (n + 1 : ℝ) < ε / 2 :=
      tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds (half_pos he))
    obtain ⟨n, h₁, h₂⟩ := ((mapClusterPt_iff_frequently.mp hcl _
      ((q.basis z).mem_of_mem (half_pos he))).and_eventually ht).exists
    change q.d z (x n) < ε / 2 at h₁
    exact hy n (hs (show q.d z (y n) < ε by linarith [hd n, q.triangle z (x n) (y n)]))
  · rintro ⟨n, -, hn⟩
    exact mem_nhdsSet_iff_forall.mpr fun x hx ↦ mem_of_superset
      ((q.basis x).mem_of_mem (show (0 : ℝ) < 1 / (n + 1 : ℝ) by positivity))
      fun y hy ↦ hn ⟨x, hx, hy⟩

/-- Every quasi-metrizable space is of countable type. -/
theorem QuasiMetrizableSpace.countableType (h : QuasiMetrizableSpace X) : CountableTypeSpace X :=
  fun K hk ↦ ⟨K, Subset.rfl, hk, h.countableCharacter hk⟩

namespace ConvergentlyStronglyChoquetSpace

private abbrev History (X : Type*) (n : ℕ) := Fin n → X × Set X

private def cut {n m : ℕ} (h : n ≤ m) (t : History X m) : History X n := t ∘ Fin.castLE h

variable (V : (n : ℕ) → (Fin n → X × Set X) → X × Set X → Set X)

private def region : (n : ℕ) → History X n → Set X
  | 0, _ => univ
  | n + 1, t => interior (V n (cut (Nat.le_succ n) t) (t (Fin.last n)))

/-- A finite tree level covering `K n` allows one to cover the smaller
target `K (n + 1)` by finitely many replies. -/
private theorem levelsBetween (hv : ∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2)
    (K : ℕ → Set X)
    (shrink : ∀ n (G : K n → Set X), (∀ i, IsOpen (G i)) → K n ⊆ ⋃ i, G i →
      ∃ s : Finset (K n), K (n + 1) ⊆ ⋃ i ∈ s, G i) :
    ∃ F : (n : ℕ) → Set (History X n), (∀ n, (F n).Finite) ∧
      (∀ n, K n ⊆ ⋃ t ∈ F n, region V n t) ∧
      (∀ n t, t ∈ F (n + 1) →
        cut (Nat.le_succ n) t ∈ F n ∧
        (t (Fin.last n)).2 ∈ 𝓝 (t (Fin.last n)).1 ∧
        (t (Fin.last n)).2 = region V n (cut (Nat.le_succ n) t)) ∧
      ∀ n t, t ∈ F (n + 1) → (t (Fin.last n)).1 ∈ K n := by
  classical
  let Level (n : ℕ) := {F : Set (History X n) // F.Finite ∧ K n ⊆ ⋃ t ∈ F, region V n t}
  let start : Level 0 := ⟨{Fin.elim0}, finite_singleton _, by simp [region]⟩
  have step (n : ℕ) (F : Level n) : ∃ G : Level (n + 1), ∀ t ∈ G.val,
      cut (Nat.le_succ n) t ∈ F.val ∧
      (t (Fin.last n)).2 ∈ 𝓝 (t (Fin.last n)).1 ∧
      (t (Fin.last n)).2 = region V n (cut (Nat.le_succ n) t) ∧
      (t (Fin.last n)).1 ∈ K n := by
    choose t ht hx using fun x : K n ↦ mem_iUnion₂.mp (F.property.2 x.property)
    let p (x : K n) := (x.val, region V n (t x))
    let b (x : K n) := Fin.snoc (α := fun _ ↦ X × Set X) (t x) (p x)
    have hc (x) : cut (Nat.le_succ n) (b x) = t x := by
      funext i
      exact Fin.snoc_castSucc (α := fun _ ↦ X × Set X) _ _ _
    have hl (x) : b x (Fin.last n) = p x := Fin.snoc_last _ _
    have hp (x) : (p x).2 ∈ 𝓝 (p x).1 := by
      have ho : IsOpen (region V n (t x)) := by cases n <;> simp [region]
      exact ho.mem_nhds (hx x)
    have hcov : K n ⊆ ⋃ x : K n, region V (n + 1) (b x) := by
      intro y hy
      let x : K n := ⟨y, hy⟩
      refine mem_iUnion.mpr ⟨x, ?_⟩
      rw [region, hc, hl]
      exact mem_interior_iff_mem_nhds.mpr (hv n _ _ (hp x)).1
    obtain ⟨s, hs⟩ := shrink n _ (fun _ ↦ isOpen_interior) hcov
    refine ⟨⟨b '' (s : Set (K n)), s.finite_toSet.image b, ?_⟩, ?_⟩
    · simpa only [biUnion_image, Finset.mem_coe, region] using hs
    · rintro _ ⟨x, _, rfl⟩
      rw [hc, hl]
      exact ⟨ht x, hp x, rfl, x.property⟩
  choose nextLevel hn using step
  let L : (n : ℕ) → Level n := Nat.rec start nextLevel
  refine ⟨fun n ↦ (L n).val, fun n ↦ (L n).property.1, fun n ↦ (L n).property.2,
    fun n t ht ↦ ?_, fun n t ht ↦ (hn n (L n) t ht).2.2.2⟩
  obtain ⟨ht', hm, he, -⟩ := hn n (L n) t ht
  exact ⟨ht', hm, he⟩

private theorem levels (hv : ∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2)
    {K : Set X} (hk : IsCompact K) :
    ∃ F : (n : ℕ) → Set (History X n), (∀ n, (F n).Finite) ∧
      (∀ n, K ⊆ ⋃ t ∈ F n, region V n t) ∧
      ∀ n t, t ∈ F (n + 1) →
        cut (Nat.le_succ n) t ∈ F n ∧
        (t (Fin.last n)).2 ∈ 𝓝 (t (Fin.last n)).1 ∧
        (t (Fin.last n)).2 = region V n (cut (Nat.le_succ n) t) := by
  obtain ⟨F, hf, hc, hp, -⟩ := levelsBetween V hv (fun _ ↦ K)
    (fun _ G ho hcov ↦ hk.elim_finite_subcover G ho hcov)
  exact ⟨F, hf, hc, hp⟩

omit [TopologicalSpace X] in
private theorem branch (A : (n : ℕ) → Set (History X n)) (hf : ∀ n, (A n).Finite)
    (hn : ∀ n, (A n).Nonempty)
    (hp : ∀ n t, t ∈ A (n + 1) → cut (Nat.le_succ n) t ∈ A n) :
    ∃ p : ℕ → X × Set X, ∀ n, (fun i : Fin n ↦ p i) ∈ A n := by
  have hc {i j} (h : i ≤ j) (t : History X j) (ht : t ∈ A j) : cut h t ∈ A i := by
    induction h with
    | refl => exact ht
    | step _ ih => exact ih _ (hp _ _ ht)
  let π {i j} (h : i ≤ j) (t : A j) : A i := ⟨cut h t, hc h _ t.property⟩
  have (i : ℕ) : Nonempty (A i) := (hn i).to_subtype
  have (i : ℕ) : Finite (A i) := (hf i).to_subtype
  obtain ⟨f, h⟩ := exists_seq_forall_proj_of_forall_finite (α := fun i ↦ A i) π
    (fun _ _ ↦ rfl) (fun _ _ _ _ _ _ ↦ rfl) (fun _ _ ↦ toFinite _)
  refine ⟨fun i ↦ (f (i + 1)).val (Fin.last i), fun n ↦ ?_⟩
  suffices (fun i : Fin n ↦ (f (i.val + 1)).val (Fin.last i.val)) = (f n).val by
    rw [this]
    exact (f n).property
  funext i
  exact congrArg (fun t ↦ t.val (Fin.last i.val)) (h i.isLt).symm

/-- The intersection of the unions of the levels of a finitely branching
tree of plays is compact and has countable outer character. -/
private theorem compactTree
    (hv : ∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2)
    (hw : ∀ p : ℕ → X × Set X, (∀ n, (p n).2 ∈ 𝓝 (p n).1) →
      (∀ n, (p (n + 1)).2 ⊆ V n (fun i ↦ p i) (p n)) →
      ∃ x, (∀ n, x ∈ (p n).2) ∧ ∀ U ∈ 𝓝 x, ∃ n, (p n).2 ⊆ U)
    (F : (n : ℕ) → Set (History X n)) (hf : ∀ n, (F n).Finite)
    (hp : ∀ n t, t ∈ F (n + 1) →
      cut (Nat.le_succ n) t ∈ F n ∧
      (t (Fin.last n)).2 ∈ 𝓝 (t (Fin.last n)).1 ∧
      (t (Fin.last n)).2 = region V n (cut (Nat.le_succ n) t)) :
    IsCompact (⋂ n, ⋃ t ∈ F n, region V n t) ∧
      (𝓝ˢ (⋂ n, ⋃ t ∈ F n, region V n t)).IsCountablyGenerated := by
  classical
  let W (n) := ⋃ t ∈ F n, region V n t
  let L := ⋂ n, W n
  have compactCover {ι : Type u} (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
      (hu : L ⊆ ⋃ i, U i) : ∃ n, ∃ s : Finset ι, W n ⊆ ⋃ i ∈ s, U i := by
    by_contra! hn
    let A (n) := {t ∈ F n | ∀ s : Finset ι, ¬ region V n t ⊆ ⋃ i ∈ s, U i}
    have ha (n) : (A n).Nonempty := by
      by_contra he
      have hall : ∀ t : F n, ∃ s : Finset ι, region V n t.val ⊆ ⋃ i ∈ s, U i := by
        intro t
        by_contra! ht
        exact he ⟨t, t.property, ht⟩
      choose S hs using hall
      have : Fintype (F n) := (hf n).fintype
      apply hn n (Finset.univ.biUnion S)
      intro x hx
      obtain ⟨t, ht, hx⟩ := mem_iUnion₂.mp hx
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs ⟨t, ht⟩ hx)
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_biUnion.mpr ⟨⟨t, ht⟩, Finset.mem_univ _, hi⟩, hxi⟩
    have hc' (n) (t) (ht : t ∈ A (n + 1)) : cut (Nat.le_succ n) t ∈ A n := by
      obtain ⟨hf', hm, he⟩ := hp _ _ ht.1
      refine ⟨hf', fun s hs ↦ ht.2 s ?_⟩
      rw [region]
      exact interior_subset.trans ((hv _ _ _ hm).2.trans (he.symm ▸ hs))
    obtain ⟨p, hb⟩ := branch A (fun n ↦ (hf n).subset fun _ ht ↦ ht.1) ha hc'
    have hm (n) : (p n).2 ∈ 𝓝 (p n).1 := (hp n _ (hb (n + 1)).1).2.1
    have he (n) : (p n).2 = region V n (fun i ↦ p i) := (hp n _ (hb (n + 1)).1).2.2
    obtain ⟨x, hx, hbase⟩ := hw p hm fun n ↦ by
      rw [he (n + 1), region]
      exact interior_subset
    have hxL : x ∈ L := mem_iInter.mpr fun n ↦ mem_iUnion₂.mpr
      ⟨_, (hb n).1, (he n) ▸ hx n⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hu hxL)
    obtain ⟨n, hsub⟩ := hbase _ ((ho i).mem_nhds hi)
    rw [he] at hsub
    exact (hb n).2 {i} (hsub.trans (subset_biUnion_of_mem (Finset.mem_singleton_self i)))
  refine ⟨isCompact_iff_finite_subcover.mpr ?_, ?_⟩
  · intro ι U ho hu
    obtain ⟨n, s, hs⟩ := compactCover U ho hu
    exact ⟨s, (iInter_subset W n).trans hs⟩
  · suffices (𝓝ˢ L).HasBasis (fun _ ↦ True) W from this.isCountablyGenerated
    refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
    · obtain ⟨O, ho, hlo, hou⟩ := mem_nhdsSet_iff_exists.mp hu
      obtain ⟨n, s, hs⟩ := compactCover (fun _ : ULift.{u} Unit ↦ O) (fun _ ↦ ho)
        (hlo.trans (subset_iUnion (fun _ : ULift.{u} Unit ↦ O) ⟨()⟩))
      exact ⟨n, trivial, hs.trans (iUnion₂_subset fun _ _ ↦ hou)⟩
    · rintro ⟨n, -, hs⟩
      have ho : IsOpen (W n) := isOpen_biUnion fun t _ ↦ by cases n <;> simp [region]
      exact mem_of_superset (ho.mem_nhdsSet.mpr (iInter_subset W n)) hs

/-- A convergent winning strategy yields compact enlargements with countable
outer bases, without any separation hypothesis. -/
theorem countableType (h : ConvergentlyStronglyChoquetSpace X) : CountableTypeSpace X := by
  intro K hk
  obtain ⟨V, hv, hw⟩ := h
  obtain ⟨F, hf, hc, hp⟩ := levels V hv hk
  obtain ⟨hl, hb⟩ := compactTree V hv hw F hf hp
  exact ⟨_, subset_iInter hc, hl, hb⟩

end ConvergentlyStronglyChoquetSpace

end TopologyByExample
