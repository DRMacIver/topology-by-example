/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.OpenProblems.Resolved.CountableDiagonal
import TopologyByExample.Spaces.VanDouwenProperties
import Mathlib.Data.LawfulXor.Basic
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Tactic

/-!
# A homogeneous van Douwen space under CH

Regard the naturals as a Boolean group under xor. For every set that escapes
finite unions of earlier rows, and every desired label, add a suitable subset
and its whole orbit under translations. Pairwise almost disjointness lets us
read off the labels unambiguously. The translations act by homeomorphisms of
the van Douwen topology determined by these labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal TopologicalSpace
open TopologyByExample.MADSlicing TopologyByExample.VanDouwen

namespace TopologyByExample.OpenProblems.Resolved.ProfileEquivariant

noncomputable section

private def shift (g : ℕ) (S : Set ℕ) := (g ^^^ ·) ⁻¹' S

@[simp] private lemma shift_zero (S : Set ℕ) : shift 0 S = S := by
  ext
  simp [shift]

private lemma shift_add (g h : ℕ) (S : Set ℕ) :
    shift g (shift h S) = shift (g ^^^ h) S := by
  ext x
  simp only [shift, mem_preimage, ← xor_assoc, xor_comm h g]

private lemma shift_finite (g : ℕ) {S : Set ℕ} (hs : S.Finite) : (shift g S).Finite :=
  hs.preimage (xor_right_involutive g).injective.injOn

private lemma shift_infinite (g : ℕ) {S : Set ℕ} (hs : S.Infinite) : (shift g S).Infinite := by
  intro hf
  have h := shift_finite g hf
  rw [shift_add, Nat.xor_self, shift_zero] at h
  exact hs h

private abbrev Row := ℕ × Set ℕ

private def family (C : Set Row) : Set (Set ℕ) :=
  ⋃ a ∈ C, range fun g ↦ shift g a.2

private lemma member {C : Set Row} {a : Row} (ha : a ∈ C) (g : ℕ) :
    shift g a.2 ∈ family C :=
  mem_iUnion₂.mpr ⟨a, ha, mem_range_self g⟩

private lemma family_mono {C D : Set Row} (h : C ⊆ D) : family C ⊆ family D := by
  intro S hs
  obtain ⟨a, ha, g, rfl⟩ := mem_iUnion₂.mp hs
  exact member (h ha) g

private def Compatible (a b : Row) : Prop :=
  (a = b → a.2.Infinite) ∧
    ∀ g : ℕ, (a ≠ b ∨ g ≠ 0) → (a.2 ∩ shift g b.2).Finite

private lemma flip (a b : Row) (h : Compatible a b) : Compatible b a := by
  refine ⟨fun he ↦ he.symm ▸ h.1 he.symm, fun g hg ↦ ?_⟩
  have hf := shift_finite g (h.2 g (hg.imp_left Ne.symm))
  change (shift g a.2 ∩ shift g (shift g b.2)).Finite at hf
  rwa [shift_add, Nat.xor_self, shift_zero, inter_comm] at hf

private def Escapes (S : Set ℕ) (U : Set (Set ℕ)) : Prop :=
  ∀ F ⊆ U, F.Finite → (S \ ⋃₀ F).Infinite

private theorem sparse {U : Set (Set ℕ)} {S : Set ℕ} (hu : U.Countable)
    (hs : Escapes S U) :
    ∃ B ⊆ S, B.Infinite ∧ (∀ A ∈ U, (B ∩ A).Finite) ∧
      ∀ g ≠ 0, (B ∩ shift g B).Finite := by
  let E := hu.finiteExhaustion
  have pick (n m : ℕ) : ∃ k ∈ S \ ⋃₀ E n, ∀ g ≤ n, ∀ j ≤ m, k ≠ g ^^^ j := by
    have he : E n ⊆ U := (subset_iUnion (fun i ↦ E i) n).trans E.iUnion_eq.subset
    obtain ⟨k, hk, hn⟩ := (hs _ he (E.finite n)).exists_notMem_finite
      (((finite_Iic n).prod (finite_Iic m)).image fun p ↦ p.1 ^^^ p.2)
    exact ⟨k, hk, fun g hg j hj h ↦ hn ⟨(g, j), ⟨hg, hj⟩, h.symm⟩⟩
  choose f hf avoid using pick
  let a : ℕ → ℕ := Nat.rec (f 0 0) f
  have hinc : StrictMono a := by
    apply strictMono_nat_of_lt_succ
    intro i
    by_contra! h
    exact avoid i (a i) 0 (Nat.zero_le _) (a (i + 1)) h (zero_xor _).symm
  have hmem (i : ℕ) : a i ∈ S \ ⋃₀ E i.pred := by
    cases i with
    | zero => exact hf 0 0
    | succ i => exact hf i (a i)
  refine ⟨range a, range_subset_iff.mpr fun i ↦ (hmem i).1,
    infinite_range_of_injective hinc.injective, ?_, ?_⟩
  · intro A ha
    have he : A ∈ ⋃ n, E n := by rw [E.iUnion_eq]; exact ha
    obtain ⟨n, hn⟩ := mem_iUnion.mp he
    apply ((finite_Iic n).image a).subset
    rintro _ ⟨⟨i, rfl⟩, hi⟩
    refine ⟨i, mem_Iic.mpr (le_of_not_gt fun h ↦ (hmem i).2 ⟨A, E.mono ?_ hn, hi⟩), rfl⟩
    rw [Nat.pred_eq_sub_one]
    omega
  intro g hg
  have small (i j : ℕ) (h : j < i) (he : a i = g ^^^ a j) : i ≤ g := by
    by_contra! hgi
    cases i with
    | zero => omega
    | succ i => exact avoid i (a i) g (by omega) (a j) (hinc.monotone (by omega)) he
  apply ((finite_Iic g).image a).subset
  rintro _ ⟨⟨i, rfl⟩, j, hj⟩
  refine ⟨i, ?_, rfl⟩
  rcases lt_trichotomy i j with h | rfl | h
  · exact h.le.trans (small j i h hj)
  · exact (hg (xor_right_eq_self_iff.mp hj.symm)).elim
  exact small i j h ((xor_eq_iff_right_eq _ _ _).mp hj.symm)

private def System (C : Set Row) : Prop :=
  (∀ a ∈ C, ∀ b ∈ C, Compatible a b) ∧
    ∀ n : ℕ, ∀ S, Escapes S (family C) → ∃ a ∈ C, a.1 = n ∧ a.2 ⊆ S

private lemma exists_system (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : ∃ C, System C := by
  have ht : #Row ≤ 𝔠 := by
    rw [Row, mk_prod, lift_id, lift_id, mk_nat, mk_set_nat]
    exact (mul_le_mul' aleph0_le_continuum le_rfl).trans_eq
      (Cardinal.mul_eq_self aleph0_le_continuum)
  have step (t : Row) (A : Set Row) (_ : ∅ ⊆ A) (hc : A.Countable)
      (he : Escapes t.2 (family A)) :
      ∃ x : Row, (x.1 = t.1 ∧ x.2 ⊆ t.2) ∧ Compatible x x ∧ ∀ y ∈ A, Compatible x y := by
    have hf : (family A).Countable := hc.biUnion fun _ _ ↦ countable_range _
    obtain ⟨B, hb, hi, hd, hs⟩ := sparse hf he
    refine ⟨(t.1, B), ⟨rfl, hb⟩, ⟨fun _ ↦ hi,
      fun g h ↦ hs g (h.resolve_left (not_not.mpr rfl))⟩, ?_⟩
    intro y hy
    exact ⟨fun _ ↦ hi, fun g _ ↦ hd _ (member hy g)⟩
  obtain ⟨C, _, hc, hd⟩ := CountableDiagonal.build ch ht countable_empty Compatible flip
    (by simp) (fun t A ↦ Escapes t.2 (family A))
    (fun t x ↦ x.1 = t.1 ∧ x.2 ⊆ t.2)
    (fun _ _ _ h he F hf ↦ he F (hf.trans (family_mono h))) step
  exact ⟨C, hc, fun n S ↦ hd (n, S)⟩

variable {C : Set Row}

private lemma clash (h : System C) {a b : Row} (ha : a ∈ C) (hb : b ∈ C)
    {g k : ℕ} (hi : (shift g a.2 ∩ shift k b.2).Infinite) : a = b ∧ g = k := by
  by_contra! hn
  have hx : a ≠ b ∨ (g ^^^ k) ≠ 0 := by
    by_cases e : a = b
    · exact Or.inr (mt xor_eq_zero_iff.mp (hn e))
    exact Or.inl e
  have hi' := shift_infinite g hi
  change (shift g (shift g a.2) ∩ shift g (shift k b.2)).Infinite at hi'
  rw [shift_add, shift_add, Nat.xor_self, shift_zero] at hi'
  exact hi' ((h.1 _ ha _ hb).2 _ hx)

private lemma mad (h : System C) : IsMaximalAlmostDisjointFamily (family C) := by
  constructor
  · constructor
    · intro A hA
      obtain ⟨a, ha, g, rfl⟩ := mem_iUnion₂.mp hA
      exact shift_infinite g ((h.1 _ ha _ ha).1 rfl)
    intro A hA B hB hn
    obtain ⟨a, ha, g, rfl⟩ := mem_iUnion₂.mp hA
    obtain ⟨b, hb, k, rfl⟩ := mem_iUnion₂.mp hB
    by_contra hi
    obtain ⟨rfl, rfl⟩ := clash h ha hb hi
    exact hn rfl
  intro S hs
  by_contra! hd
  have he : Escapes S (family C) := by
    intro F hf hfin
    apply (hs.sdiff (hfin.biUnion fun a ha ↦ hd a (hf ha))).mono
    rintro x ⟨hx, hn⟩
    refine ⟨hx, ?_⟩
    rintro ⟨A, ha, hA⟩
    exact hn (mem_iUnion₂.mpr ⟨A, ha, hA, hx⟩)
  obtain ⟨a, ha, _, he⟩ := h.2 0 _ he
  have hmem := member ha 0
  rw [shift_zero] at hmem
  exact (h.1 _ ha _ ha).1 rfl ((hd _ hmem).subset (subset_inter Subset.rfl he))

private lemma numerous (h : System C) : (family C).Infinite := by
  obtain ⟨A, hA, _⟩ := (mad h).meets_infinite _ (infinite_univ (α := ℕ))
  obtain ⟨a, ha, g, rfl⟩ := mem_iUnion₂.mp hA
  have hinj : Function.Injective (fun g ↦ shift g a.2) := by
    intro i j he
    exact (clash h ha ha (g := i) (k := j) (by
      change shift i a.2 = shift j a.2 at he
      rw [he, inter_self]
      exact (mad h).infinite_members _ (member ha j))).2
  exact (infinite_range_of_injective hinj).mono (range_subset_iff.mpr (member ha))

private lemma labels (h : System C) : ∃ L : Set ℕ → ℕ,
    ∀ a ∈ C, ∀ g : ℕ, L (shift g a.2) = g ^^^ a.1 := by
  classical
  let f (p : C × ℕ) := shift p.2 p.1.val.2
  have hf : Function.Injective f := by
    rintro ⟨⟨a, ha⟩, g⟩ ⟨⟨b, hb⟩, k⟩ he
    change shift g a.2 = shift k b.2 at he
    have hi : (shift g a.2 ∩ shift k b.2).Infinite := by
      rw [he, inter_self]
      exact (mad h).infinite_members _ (member hb k)
    obtain ⟨rfl, rfl⟩ := clash h ha hb hi
    rfl
  exact ⟨Function.extend f (fun p ↦ p.2 ^^^ p.1.val.1) 0,
    fun a ha g ↦ hf.extend_apply _ _ (⟨a, ha⟩, g)⟩

private lemma data (h : System C) : ∃ d : LabelledFamily, ∀ A ∈ d.family, ∀ g : ℕ,
    shift g A ∈ d.family ∧ d.label (shift g A) = g ^^^ d.label A := by
  obtain ⟨L, hl⟩ := labels h
  have cap (n) : Captures (family C) {A | A ∈ family C ∧ L A = n} univ := by
    intro S _ hs
    let F := support {A | A ∈ family C ∧ L A = n} S
    change F.Infinite
    intro hf
    have hsub : F ⊆ family C := fun _ ha ↦ ha.1.1
    have hp := hs.sdiff_sUnion (mad h).toIsAlmostDisjointFamily hf hsub
    obtain ⟨a, ha, he, ht⟩ := h.2 n (S \ ⋃₀ F)
      (fun _ hF hfin ↦ hp.infinite_sdiff_sUnion (mad h).toIsAlmostDisjointFamily hfin hF)
    have hmem := member ha 0
    rw [shift_zero] at hmem
    have hlab : L a.2 = n := by simpa [he] using hl a ha 0
    have hi := (mad h).infinite_members _ hmem
    have hF : a.2 ∈ F := ⟨⟨hmem, hlab⟩, hi.mono (subset_inter Subset.rfl
      (ht.trans sdiff_subset))⟩
    obtain ⟨x, hx⟩ := hi.nonempty
    exact (ht hx).2 ⟨a.2, hF, hx⟩
  refine ⟨⟨family C, mad h, numerous h, L, cap⟩, ?_⟩
  intro A hA g
  obtain ⟨a, ha, k, rfl⟩ := mem_iUnion₂.mp hA
  change shift g (shift k a.2) ∈ family C ∧ L (shift g (shift k a.2)) = g ^^^ L (shift k a.2)
  rw [shift_add, hl _ ha, hl _ ha, xor_assoc]
  exact ⟨member ha _, rfl⟩

private lemma homogeneous (d : LabelledFamily) (h : ∀ A ∈ d.family, ∀ g : ℕ,
    shift g A ∈ d.family ∧ d.label (shift g A) = g ^^^ d.label A) :
    IsHomogeneousSpace (Space d) := by
  let u : Space d → ℕ := fun x ↦ x
  let f (g : ℕ) : Space d → Space d := fun x ↦ g ^^^ (u x)
  have hc (g) : Continuous (f g) := by
    apply continuous_generateFrom_iff.mpr
    rintro _ ⟨A, ha, B, hb, rfl⟩
    obtain ⟨hm, he⟩ := h A ha g
    apply isOpen_generateFrom_of_mem
    refine ⟨shift g A, hm, shift g B, preimage_mono hb, ?_⟩
    ext x
    change ¬ (g ^^^ (u x) = d.label A ∨ g ^^^ (u x) ∈ B) ↔
      ¬ ((u x) = d.label (shift g A) ∨ g ^^^ (u x) ∈ B)
    rw [he, xor_eq_iff_right_eq]
  intro x y
  let g := (u y) ^^^ (u x)
  have inv : Function.Involutive (f g) := xor_right_involutive g
  exact ⟨⟨⟨f g, f g, inv, inv⟩, hc g, hc g⟩, xor_cancel_right (u y) (u x)⟩

/-- Under CH the labelled van Douwen construction can be made homogeneous. -/
public theorem op1849 (ch : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    SpmAndArxivSurveys.VanDouwenZfcCompactCountableHomogeneousAntiHausdorffUslFrechet := by
  obtain ⟨C, hc⟩ := exists_system ch
  obtain ⟨d, h⟩ := data hc
  exact ⟨Space d, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, homogeneous d h,
    fun _ _ hu hne hv hne' ↦ (infinite_inter_of_isOpen d hu hv hne hne').nonempty,
    fun _ _ _ ↦ unique_sequential_limits d⟩

assert_standard_axioms op1849

end

end TopologyByExample.OpenProblems.Resolved.ProfileEquivariant
