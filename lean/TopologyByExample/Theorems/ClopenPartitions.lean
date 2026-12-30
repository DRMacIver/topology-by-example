/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.SparseTwin042
import TopologyByExample.Theorems.TinyBundle005
import Mathlib.Tactic.TypeStar

/-!
# Clopen partitions under fixed-point-free homeomorphisms

Suppose a space has only countably many homeomorphisms. For a given clopen partition,
a homeomorphism moves points out of only finitely many parts. Otherwise one could
swap infinitely many disjoint pairs of clopen subsets independently. If the homeomorphism
is fixed-point-free then it acts nontrivially on every remaining part, so the partition
is finite.

There is also a finiteness result for spaces with finitely many orbits of periodic
homeomorphisms. Infinitely many parts meeting a common orbit would permit clopen cycles
of unbounded finite lengths, giving a homeomorphism of infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.ClopenPartitions

open OpenProblems.Solutions.ClopenTranslationSwap

variable {X I : Type*} [TopologicalSpace X] {f : X → I}

private theorem finite_labels [CountableHomeomorphismGroup X] {U : Set X}
    (h : ∀ s : Set I, ∃ g : X ≃ₜ X, ∀ x ∈ U, g x ≠ x ↔ f x ∈ s) : (f '' U).Finite := by
  classical
  have := CountableHomeomorphismGroup.out (X := X)
  obtain ⟨g, hg⟩ := exists_surjective_nat (X ≃ₜ X)
  by_contra hi
  let e := (show (f '' U).Infinite from hi).natEmbedding
  choose x hx he using fun n : ℕ ↦ (e n).property
  let s := (f ∘ x) '' {n | g n (x n) = x n}
  obtain ⟨a, ha⟩ := h s
  obtain ⟨n, rfl⟩ := hg a
  have hs : f (x n) ∈ s ↔ g n (x n) = x n := by
    refine ⟨?_, fun hfix ↦ ⟨n, hfix, rfl⟩⟩
    rintro ⟨m, hm, hmn⟩
    have : m = n := e.injective (Subtype.ext ((he m).symm.trans (hmn.trans (he n))))
    exact this ▸ hm
  exact not_iff_self ((ha _ (hx n)).trans hs)

private theorem finite_crossing [CountableHomeomorphismGroup X]
    (hf : ∀ s, IsClopen (f ⁻¹' s)) (e : X ≃ₜ X) (t : Set I) :
    (f '' {x | f x ∉ t ∧ f (e x) ∈ t}).Finite := by
  let U := {x | f x ∉ t ∧ f (e x) ∈ t}
  have hu : IsClopen U := (hf t).compl.inter ((hf t).preimage e.continuous)
  apply finite_labels
  intro s
  let V := U ∩ f ⁻¹' s
  have hv : IsClopen V := hu.inter (hf s)
  have hd (z) (hz : z ∈ V) : e z ∉ V := fun h ↦ h.1.1 hz.1.2
  refine ⟨clopenSwap e V hv hd, fun x hx ↦ ?_⟩
  constructor
  · intro hne
    by_contra hs
    apply hne
    apply clopenSwap_apply_of_not_mem
    · exact fun h ↦ hs h.2
    · intro h
      exact hx.1 (e.apply_symm_apply x ▸ h.1.2)
  · intro hs he
    rw [clopenSwap_apply_of_mem e V hv hd (show x ∈ V from ⟨hx, hs⟩)] at he
    exact hx.1 (he ▸ hx.2)

/-- A homeomorphism can move points out of only finitely many parts of a clopen partition. -/
theorem finite_moved_parts [CountableHomeomorphismGroup X] (hf : ∀ s, IsClopen (f ⁻¹' s))
    (e : X ≃ₜ X) : (f '' {x | f x ≠ f (e x)}).Finite := by
  classical
  by_contra hi
  let P := fun x ↦ f x ≠ f (e x)
  let R := fun x y ↦ f y ≠ f x ∧ f y ≠ f (e x) ∧ f (e y) ≠ f x
  have hstep (s : Finset X) (_ : ∀ x ∈ s, P x) : ∃ y, P y ∧ ∀ x ∈ s, R x y := by
    let t := f '' (s : Set X) ∪ (f ∘ e) '' (s : Set X)
    have ht : t.Finite := (s.finite_toSet.image _).union (s.finite_toSet.image _)
    obtain ⟨_, ⟨y, hy, rfl⟩, hn⟩ := (show (f '' {x | P x}).Infinite from hi).exists_notMem_finite
      (ht.union (finite_crossing hf e t))
    have h₁ : f y ∉ t := fun h ↦ hn (Or.inl h)
    have h₂ : f (e y) ∉ t := fun h ↦ hn (Or.inr ⟨y, ⟨h₁, h⟩, rfl⟩)
    exact ⟨y, hy, fun x hx ↦ ⟨fun h ↦ h₁ (.inl ⟨x, hx, h.symm⟩),
      fun h ↦ h₁ (.inr ⟨x, hx, h.symm⟩), fun h ↦ h₂ (.inl ⟨x, hx, h.symm⟩)⟩⟩
  obtain ⟨x, hp, hr⟩ := exists_seq_of_forall_finset_exists P R hstep
  let t := range (f ∘ e ∘ x)
  have hnot (i : ℕ) : f (x i) ∉ t := by
    rintro ⟨j, h⟩
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact (hr i j hij).2.2 h
    · exact hp i h.symm
    · exact (hr j i hji).2.1 h.symm
  have hinj : Function.Injective (f ∘ x) := by
    intro i j h
    exact le_antisymm (le_of_not_gt fun hji ↦ (hr j i hji).1 h)
      (le_of_not_gt fun hij ↦ (hr i j hij).1 h.symm)
  apply (infinite_range_of_injective hinj).not_finite
  refine (finite_crossing hf e t).subset ?_
  rintro _ ⟨i, rfl⟩
  exact ⟨x i, ⟨hnot i, ⟨i, rfl⟩⟩, rfl⟩

open Classical in
private theorem patch (e : X ≃ₜ X) {A : Set X} (ha : IsClopen A)
    (he : ∀ x, e x ∈ A ↔ x ∈ A) : ∃ g : X ≃ₜ X, ∀ x, g x = if x ∈ A then e x else x := by
  classical
  let g (a : X ≃ₜ X) := fun x ↦ if x ∈ A then a x else x
  have hc (a : X ≃ₜ X) : Continuous (g a) :=
    Continuous.if (fun x hx ↦ by simp [ha.frontier_eq] at hx) a.continuous continuous_id
  have hs (x : X) : e.symm x ∈ A ↔ x ∈ A := by simpa using (he (e.symm x)).symm
  refine ⟨⟨⟨g e, g e.symm, ?_, ?_⟩, hc e, hc e.symm⟩, fun x ↦ rfl⟩
  · intro x
    by_cases hx : x ∈ A <;> simp [g, hx, he]
  · intro x
    by_cases hx : x ∈ A <;> simp [g, hx, hs]

/-- A fixed-point-free homeomorphism in a countable homeomorphism group
forces every partition into open sets to be finite. -/
theorem finite_range [CountableHomeomorphismGroup X]
    (h : ¬HomeomorphismFixedPointProperty X) (hf : IsLocallyConstant f) :
    (range f).Finite := by
  obtain ⟨e, he⟩ : ∃ e : X ≃ₜ X, ∀ x, e x ≠ x := by
    by_contra! he
    exact h ⟨he⟩
  have hc (s) : IsClopen (f ⁻¹' s) := ⟨⟨hf sᶜ⟩, hf s⟩
  let t := f '' {x | f x ≠ f (e x)} ∪ f '' {x | f x ≠ f (e.symm x)}
  have ht : t.Finite := (finite_moved_parts hc e).union (finite_moved_parts hc e.symm)
  have hk : (f '' (f ⁻¹' tᶜ)).Finite := by
    apply finite_labels
    intro s
    have hinv (x) : e x ∈ f ⁻¹' (tᶜ ∩ s) ↔ x ∈ f ⁻¹' (tᶜ ∩ s) := by
      constructor
      · intro hx
        have heq : f (e x) = f x := by
          by_contra hn
          exact hx.1 (.inr ⟨e x, by simpa using hn, rfl⟩)
        change f x ∈ tᶜ ∩ s
        exact heq ▸ (show f (e x) ∈ tᶜ ∩ s from hx)
      · intro hx
        have heq : f x = f (e x) := by_contra fun hn ↦ hx.1 (.inl ⟨x, hn, rfl⟩)
        change f (e x) ∈ tᶜ ∩ s
        exact heq ▸ (show f x ∈ tᶜ ∩ s from hx)
    obtain ⟨g, hg⟩ := patch e (hc _) hinv
    exact ⟨g, fun x hx ↦ by
      rw [hg]
      by_cases hs : f x ∈ s <;> simp [hs, he, show f x ∉ t from hx]⟩
  refine (ht.union hk).subset ?_
  rintro _ ⟨x, rfl⟩
  exact or_iff_not_imp_left.mpr fun hn ↦ ⟨x, hn, rfl⟩

private abbrev Block := Σ n : ℕ, Fin (n + 1)

open Fin.NatCast in
private theorem cycles [TorsionHomeomorphismGroup X] (g : X → Block)
    (hg : IsLocallyConstant g) (p : X) (e : Block → X ≃ₜ X)
    (he : ∀ i, g (e i p) = i) : False := by
  classical
  let B (n : ℕ) := ⋂ i : Fin (n + 1), e ⟨n, i⟩ ⁻¹' {x | g x = ⟨n, i⟩}
  have hb (n) : IsClopen (B n) :=
    isClopen_iInter_of_finite fun i ↦ (hg.isClopen_fiber _).preimage (e ⟨n, i⟩).continuous
  have hmem (i : Block) {x : X} (hx : x ∈ B i.1) : g (e i x) = i :=
    mem_iInter.mp hx i.2
  let d (u : Block → Block) (x : X) :=
    if (e (g x)).symm x ∈ B (g x).1 then e (u (g x)) ((e (g x)).symm x) else x
  have hd (u) (i : Block) {x : X} (hx : x ∈ B i.1) : d u (e i x) = e (u i) x := by
    simp [d, hmem i hx, hx]
  have hc (u) : Continuous (d u) := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    let i := g x
    have hi : IsClopen {y | (e i).symm y ∈ B i.1} :=
      (hb i.1).preimage (e i).symm.continuous
    have ha : Continuous (fun y ↦
        if (e i).symm y ∈ B i.1 then e (u i) ((e i).symm y) else y) :=
      Continuous.if (fun _ h ↦ by simp [hi.frontier_eq] at h)
        ((e _).continuous.comp (e i).symm.continuous) continuous_id
    apply ha.continuousAt.congr
    filter_upwards [(IsLocallyConstant.iff_eventually_eq g).mp hg x] with y hy
    simp [d, hy, i]
  have hl (u v : Block → Block) (hu : ∀ i, (u i).1 = i.1)
      (hv : Function.LeftInverse v u) : Function.LeftInverse (d v) (d u) := by
    intro x
    by_cases hx : (e (g x)).symm x ∈ B (g x).1
    · have hy : (e (g x)).symm x ∈ B (u (g x)).1 := (hu (g x)).symm ▸ hx
      rw [show d u x = e (u (g x)) ((e (g x)).symm x) from ite_eq_left hx, hd v _ hy, hv]
      exact (e (g x)).apply_symm_apply x
    · simp [d, hx]
  let a (i : Block) : Block := ⟨i.1, i.2 + 1⟩
  let b (i : Block) : Block := ⟨i.1, i.2 - 1⟩
  let h : X ≃ₜ X := ⟨⟨d a, d b, hl a b (fun _ ↦ rfl) (fun i ↦ by simp [a, b]),
      hl b a (fun _ ↦ rfl) (fun i ↦ by simp [a, b])⟩, hc a, hc b⟩
  obtain ⟨n, hn, hper⟩ := TorsionHomeomorphismGroup.out h
  have hp : p ∈ B n := mem_iInter.mpr fun _ ↦ he _
  have hiter (m : ℕ) : h^[m] (e ⟨n, 0⟩ p) = e ⟨n, Nat.cast m⟩ p := by
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Function.iterate_succ_apply', ih, Nat.cast_succ]
      exact hd a ⟨n, Nat.cast m⟩ hp
  have heq : e ⟨n, Nat.cast n⟩ p = e ⟨n, 0⟩ p := (hiter n).symm.trans (congrFun hper _)
  have hi := congrArg g heq
  rw [he, he] at hi
  have hzero := congrArg (fun i : Block ↦ i.2.val) hi
  exact hn.ne' (by simpa [Nat.mod_eq_of_lt (Nat.lt_succ_self n)] using hzero)

/-- Every locally constant function takes only finitely many values on each orbit
when every homeomorphism has finite order. -/
theorem finite_orbit_labels [TorsionHomeomorphismGroup X] (hf : IsLocallyConstant f) (p : X) :
    (range fun e : X ≃ₜ X ↦ f (e p)).Finite := by
  by_contra hi
  obtain ⟨k, hk⟩ := Countable.exists_injective_nat Block
  let E := (show (range fun e : X ≃ₜ X ↦ f (e p)).Infinite from hi).natEmbedding
  choose e he using fun i : Block ↦ (E (k i)).property
  let t := fun i ↦ f (e i p)
  have ht : Function.Injective t := fun i j h ↦
    hk (E.injective (Subtype.ext ((he i).symm.trans (h.trans (he j)))))
  exact cycles _ (hf.comp (Function.invFun t)) p e (Function.leftInverse_invFun ht)

/-- With finitely many orbits of periodic homeomorphisms, every partition into
open sets is finite. -/
theorem finite_range_of_torsion [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X]
    (hf : IsLocallyConstant f) : (range f).Finite := by
  obtain ⟨s, hs, hcov⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  refine (hs.biUnion (fun p _ ↦ finite_orbit_labels hf p)).subset ?_
  rintro _ ⟨x, rfl⟩
  obtain ⟨p, hp, e, rfl⟩ := hcov x
  exact mem_iUnion₂.mpr ⟨p, hp, ⟨e, rfl⟩⟩


/-- In a strongly zero-dimensional space, finite images of locally constant natural-valued
functions suffice for pseudocompactness. -/
theorem pseudocompact_of_finite_range [StronglyZeroDimensionalSpace X]
    (h : ∀ g : X → ℕ, IsLocallyConstant g → (range g).Finite) : PseudocompactSpace X := by
  classical
  constructor
  intro f
  have hd (n : ℕ) : Disjoint {x | |f x| ≤ (n : ℝ)} {x | (n : ℝ) + 1 ≤ |f x|} :=
    disjoint_left.mpr fun _ h₁ h₂ ↦ (lt_add_one (n : ℝ)).not_ge (le_trans h₂ h₁)
  choose U ho hin hout using fun n : ℕ ↦ StronglyZeroDimensionalSpace.out _ _
    (ZeroSets.isZeroSet_le f.continuous.abs n)
    (ZeroSets.isZeroSet_ge f.continuous.abs (n + 1)) (hd n)
  have hex (x : X) : ∃ n, x ∈ U n := by
    obtain ⟨n, hn⟩ := exists_nat_gt |f x|
    exact ⟨n, hin n hn.le⟩
  let g := fun x ↦ Nat.find (hex x)
  have hg : IsLocallyConstant g := by
    refine (IsLocallyConstant.iff_eventually_eq _).mpr fun x ↦ ?_
    have hx : x ∈ U (g x) := Nat.find_spec (hex x)
    have hx' : x ∈ ⋂ i ∈ Finset.range (g x), (U i)ᶜ :=
      mem_iInter₂.mpr fun i hi ↦ Nat.find_min (hex x) (Finset.mem_range.mp hi)
    have he := isOpen_biInter_finset (s := Finset.range (g x))
      (fun i _ ↦ (ho i).compl.isOpen)
    filter_upwards [(ho _).isOpen.mem_nhds hx, he.mem_nhds hx'] with y hy hy'
    exact (Nat.find_eq_iff (hex y)).mpr ⟨hy,
      fun i hi ↦ mem_iInter₂.mp hy' i (Finset.mem_range.mpr hi)⟩
  obtain ⟨N, hN⟩ := (h g hg).bddAbove
  have hb (x : X) : |f x| ≤ (N : ℝ) + 1 := by
    have hlt : |f x| < (g x : ℝ) + 1 :=
      lt_of_not_ge fun hn ↦ hout (g x) hn (Nat.find_spec (hex x))
    exact hlt.le.trans (add_le_add_left (Nat.cast_le.mpr (hN (mem_range_self x))) _)
  exact ⟨⟨N + 1, forall_mem_range.mpr fun x ↦ (abs_le.mp (hb x)).2⟩,
    ⟨-(N + 1), forall_mem_range.mpr fun x ↦ (abs_le.mp (hb x)).1⟩⟩

/-- Clopen separation and a fixed-point-free homeomorphism in a countable group
imply pseudocompactness. -/
theorem pseudocompact [CountableHomeomorphismGroup X] [StronglyZeroDimensionalSpace X]
    (h : ¬HomeomorphismFixedPointProperty X) : PseudocompactSpace X :=
  pseudocompact_of_finite_range fun _ ↦ finite_range h

/-- Clopen separation and finitely many orbits under periodic homeomorphisms
imply pseudocompactness. -/
theorem pseudocompact_of_torsion [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X]
    [StronglyZeroDimensionalSpace X] : PseudocompactSpace X :=
  pseudocompact_of_finite_range fun _ ↦ finite_range_of_torsion

end TopologyByExample.ClopenPartitions
