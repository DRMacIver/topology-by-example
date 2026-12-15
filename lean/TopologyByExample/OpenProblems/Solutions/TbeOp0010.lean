/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.SetTheoreticFlagship

/-!
# Completely separable MAD family under CH (TBE-OP-0010)

Formalizes the Continuum Hypothesis construction of a completely separable maximal almost disjoint
(MAD) family on `ℕ` (S. H. Hechler, *Short complete nested sequences in βℕ \ ℕ and small maximal
almost-disjoint families*, General Topology and its Applications 2 (1972), 139–149; P. Erdős and
S. Shelah, *Separability properties of almost-disjoint families of sets*, Israel J. Math. 12
(1972), 207–214).

Starting from a countably infinite partition of `ℕ` into infinite slices
`slice n = range (Nat.pair n)`, we enumerate `Set ℕ` in order type `ω₁` under CH (`𝔠 = ℵ₁`). At
stage `α < ω₁`, whenever the `α`-th subset `X` is not covered up to a finite set by finitely many
previously chosen family members, diagonalization over the countably many earlier members produces
an infinite subset `a ⊆ X` almost disjoint from all earlier members. The resulting family is
infinite, pairwise almost disjoint, completely separable, and therefore maximal.

Combined with `TopologyByExample.Forcing.chIndependentOfZFC`, this yields a consistent positive
resolution (`side: consistent`) of `TBE-OP-0010` (`ErdosShelahCompletelySeparableMad`).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0010

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.SetTheoreticFlagship
open TopologyByExample.CardinalCharacteristics

/-- Well-ordered index type of order type `ω₁` in `Type 0`. -/
private abbrev Omega1 : Type := (Cardinal.aleph.{0} 1).ord.ToType

private theorem mk_Omega1 : #Omega1 = ℵ₁ := by
  rw [Cardinal.mk_toType, Cardinal.card_ord]

private theorem countable_Iio_Omega1 (α : Omega1) : (Set.Iio α).Countable := by
  rw [← Cardinal.le_aleph0_iff_set_countable]
  let o : Ordinal.{0} := (Ordinal.ToType.mk.symm α).val
  have ho : o < (Cardinal.aleph.{0} 1).ord := (Ordinal.ToType.mk.symm α).property
  have hcard : #(Set.Iio α) = o.card := by
    have heq : #(Set.Iio α) = #o.ToType := by
      refine Cardinal.mk_congr
        ⟨fun x => Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm x.val).val,
            Ordinal.ToType.mk.symm.strictMono x.property⟩,
          fun y => ⟨Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm y).val,
            (Ordinal.ToType.mk.symm y).property.trans ho⟩, ?_⟩, ?_, ?_⟩
      · change Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm y).val, _⟩ < α
        rw [← Ordinal.ToType.mk.symm.strictMono.lt_iff_lt, OrderIso.symm_apply_apply]
        exact (Ordinal.ToType.mk.symm y).property
      · intro x; ext; simp
      · intro y; apply Ordinal.ToType.mk.symm.injective; ext; simp
    rw [heq, Cardinal.mk_toType]
  rw [hcard]
  exact Cardinal.lt_aleph_one_iff.mp (Cardinal.lt_ord.mp ho)

/-- Base pairwise-disjoint family of infinite subsets of `ℕ`. -/
private def slice (n : ℕ) : Set ℕ := range (Nat.pair n)

private theorem infinite_slice (n : ℕ) : (slice n).Infinite :=
  infinite_range_of_injective fun _ _ h => (Prod.mk.inj (Nat.unpair_pair n _ ▸
    Nat.unpair_pair n _ ▸ congrArg Nat.unpair h)).2

private theorem disjoint_slice {m n : ℕ} (hmn : m ≠ n) : Disjoint (slice m) (slice n) := by
  rw [disjoint_left]
  rintro _ ⟨a, rfl⟩ ⟨b, hab⟩
  have h := congrArg Nat.unpair hab
  rw [Nat.unpair_pair, Nat.unpair_pair] at h
  exact hmn (Prod.mk.inj h).1.symm

private theorem injective_slice : Function.Injective slice := by
  intro m n h
  by_contra hmn
  exact disjoint_left.mp (disjoint_slice hmn) ⟨0, rfl⟩ (h ▸ ⟨0, rfl⟩)

/-- Diagonalization lemma: given a countable family `ℬ ⊆ Set ℕ` and a set `X ⊆ ℕ` not covered up
to a finite set by finitely many members of `ℬ`, there is an infinite `a ⊆ X` almost disjoint from
every member of `ℬ`. -/
private theorem exists_infinite_subset_ad (ℬ : Set (Set ℕ)) (hℬ : ℬ.Countable) (X : Set ℕ)
    (hX : ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ ℬ → (X \ ⋃ b ∈ F, b).Infinite) :
    ∃ a : Set ℕ, a.Infinite ∧ a ⊆ X ∧ ∀ b ∈ ℬ, AlmostDisjoint a b := by
  classical
  by_cases hne : ℬ.Nonempty
  · have : Nonempty ℬ := hne.to_subtype
    have : Countable ℬ := hℬ.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat ℬ
    have hpick : ∀ (n m : ℕ), ∃ k : ℕ, m < k ∧ k ∈ X ∧ ∀ i < n, k ∉ (e i).val := by
      intro n m
      let F : Finset (Set ℕ) := (Finset.range n).image fun i => (e i).val
      have hFsub : (↑F : Set (Set ℕ)) ⊆ ℬ := by
        intro s hs
        rw [Finset.mem_coe, Finset.mem_image] at hs
        obtain ⟨i, _, rfl⟩ := hs
        exact (e i).property
      have hinf : (X \ ⋃ b ∈ F, b).Infinite := hX F hFsub
      obtain ⟨k, hk, hgt⟩ := hinf.exists_gt m
      refine ⟨k, hgt, hk.1, fun i hi hki => hk.2 ?_⟩
      exact mem_iUnion₂.mpr ⟨(e i).val, Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr hi, rfl⟩, hki⟩
    let x : ℕ → ℕ := Nat.rec (hpick 0 0).choose fun n prev => (hpick (n + 1) prev).choose
    have hx0 : x 0 ∈ X := (hpick 0 0).choose_spec.2.1
    have hxstep : ∀ n, x n < x (n + 1) ∧ x (n + 1) ∈ X ∧ ∀ i < n + 1, x (n + 1) ∉ (e i).val :=
      fun n => (hpick (n + 1) (x n)).choose_spec
    have hmono : StrictMono x := strictMono_nat_of_lt_succ fun n => (hxstep n).1
    refine ⟨range x, infinite_range_of_injective hmono.injective, ?_, ?_⟩
    · rintro _ ⟨n, rfl⟩
      cases n with
      | zero => exact hx0
      | succ n => exact (hxstep n).2.1
    · intro b hb
      obtain ⟨i, hi⟩ := he ⟨b, hb⟩
      have hsub : range x ∩ b ⊆ x '' (Iic i) := by
        rintro _ ⟨⟨n, rfl⟩, hnb⟩
        refine ⟨n, ?_, rfl⟩
        by_contra hgt
        have hlt : i < n := lt_of_not_ge hgt
        cases n with
        | zero => omega
        | succ m =>
          exact (hxstep m).2.2 i hlt (by simpa [hi] using hnb)
      exact ((finite_Iic i).image x).subset hsub
  · have hℬempty : ℬ = ∅ := not_nonempty_iff_eq_empty.mp hne
    have hXinf : X.Infinite := by
      simpa using hX ∅ (by simp)
    exact ⟨X, hXinf, Subset.rfl, fun b hb => (hℬempty ▸ hb).elim⟩

/-- Under CH (`𝔠 = ℵ₁`), there exists a completely separable MAD family on `ℕ` (Hechler 1972;
Erdős–Shelah 1972). -/
theorem completely_separable_mad_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ErdosShelahCompletelySeparableMad := by
  classical
  have hle : #(Set ℕ) ≤ #Omega1 := by
    rw [Cardinal.mk_set_nat, hCH, mk_Omega1]
  obtain ⟨ιinj⟩ : Nonempty (Set ℕ ↪ Omega1) := by rwa [← Cardinal.le_def]
  let enumX : Omega1 → Set ℕ := Function.invFun ιinj
  have henumX : Function.Surjective enumX :=
    Function.LeftInverse.surjective (Function.leftInverse_invFun ιinj.injective)
  let base : Set (Set ℕ) := range slice
  have hbase_count : base.Countable := countable_range slice
  -- Transfinite recursion building `A : Omega1 → Option (Set ℕ)`.
  let stageFamily (α : Omega1) (prev : ∀ β : Omega1, β < α → Option (Set ℕ)) : Set (Set ℕ) :=
    base ∪ {a : Set ℕ | ∃ β : Omega1, ∃ h : β < α, prev β h = some a}
  have hstage_count : ∀ α prev, (stageFamily α prev).Countable := by
    intro α prev
    refine hbase_count.union ?_
    have hIio : (Set.Iio α).Countable := countable_Iio_Omega1 α
    have : Countable (Set.Iio α) := hIio.to_subtype
    have hsub : {a : Set ℕ | ∃ β : Omega1, ∃ h : β < α, prev β h = some a} ⊆
        (fun x : Set.Iio α => (prev x.val x.property).getD ∅) '' univ := by
      rintro a ⟨β, hβα, hprev⟩
      exact ⟨⟨β, hβα⟩, trivial, by simp [hprev]⟩
    exact (countable_univ.image _).mono hsub
  let step : ∀ α : Omega1, (∀ β : Omega1, β < α → Option (Set ℕ)) → Option (Set ℕ) :=
    fun α prev =>
      if h : ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ stageFamily α prev →
          (enumX α \ ⋃ b ∈ F, b).Infinite then
        some (exists_infinite_subset_ad (stageFamily α prev)
          (hstage_count α prev) (enumX α) h).choose
      else
        none
  let A : Omega1 → Option (Set ℕ) := (wellFounded_lt (α := Omega1)).fix step
  let stageA (α : Omega1) : Set (Set ℕ) :=
    base ∪ {a : Set ℕ | ∃ β : Omega1, β < α ∧ A β = some a}
  have hA_fix : ∀ α : Omega1, A α = step α (fun β _ => A β) := fun α =>
    WellFounded.fix_eq (wellFounded_lt (α := Omega1)) step α
  have hA_some : ∀ {α : Omega1} {a : Set ℕ}, A α = some a →
      a.Infinite ∧ a ⊆ enumX α ∧ ∀ b ∈ stageA α, AlmostDisjoint a b := by
    intro α a hAa
    rw [hA_fix α] at hAa
    dsimp only [step] at hAa
    split_ifs at hAa with hcond
    have heq : a = (exists_infinite_subset_ad (stageFamily α (fun β _ => A β))
        (hstage_count α (fun β _ => A β)) (enumX α) hcond).choose := (Option.some.inj hAa).symm
    subst heq
    have hspec := (exists_infinite_subset_ad (stageFamily α (fun β _ => A β))
        (hstage_count α (fun β _ => A β)) (enumX α) hcond).choose_spec
    exact ⟨hspec.1, hspec.2.1, fun b hb => hspec.2.2 b (by simpa [stageFamily, stageA] using hb)⟩
  have hA_of_uncovered : ∀ α : Omega1,
      (∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ stageA α →
        (enumX α \ ⋃ b ∈ F, b).Infinite) →
      ∃ a : Set ℕ, A α = some a ∧ a ⊆ enumX α := by
    intro α hcond
    have hcond' : ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ stageFamily α (fun β _ => A β) →
        (enumX α \ ⋃ b ∈ F, b).Infinite := by
      simpa [stageFamily, stageA] using hcond
    have hAa : A α = some (exists_infinite_subset_ad (stageFamily α (fun β _ => A β))
        (hstage_count α (fun β _ => A β)) (enumX α) hcond').choose := by
      rw [hA_fix α]
      dsimp only [step]
      exact dite_eq_left hcond'
    exact ⟨_, hAa, (hA_some hAa).2.1⟩
  let 𝒜 : Set (Set ℕ) := base ∪ {a : Set ℕ | ∃ α : Omega1, A α = some a}
  have hstage_sub : ∀ α : Omega1, stageA α ⊆ 𝒜 := by
    intro α b hb
    rcases hb with hb | ⟨β, _, hAβ⟩
    · exact Or.inl hb
    · exact Or.inr ⟨β, hAβ⟩
  have h𝒜_inf : 𝒜.Infinite := (infinite_range_of_injective injective_slice).mono subset_union_left
  have h𝒜_ad : IsAlmostDisjointFamily 𝒜 := by
    refine ⟨?_, ?_⟩
    · rintro a (⟨n, rfl⟩ | ⟨α, hAa⟩)
      · exact infinite_slice n
      · exact (hA_some hAa).1
    · rintro a ha b hb hne
      rcases ha with ⟨m, rfl⟩ | ⟨α, hAa⟩ <;> rcases hb with ⟨n, rfl⟩ | ⟨β, hAb⟩
      · have hmn : m ≠ n := fun h => hne (congrArg slice h)
        change (slice m ∩ slice n).Finite
        rw [(disjoint_slice hmn).inter_eq]
        exact finite_empty
      · have had := (hA_some hAb).2.2 (slice m) (Or.inl ⟨m, rfl⟩)
        simpa [AlmostDisjoint, inter_comm] using had
      · exact (hA_some hAa).2.2 (slice n) (Or.inl ⟨n, rfl⟩)
      · rcases lt_trichotomy α β with hlt | rfl | hgt
        · have had := (hA_some hAb).2.2 a (Or.inr ⟨α, hlt, hAa⟩)
          simpa [AlmostDisjoint, inter_comm] using had
        · exact absurd (Option.some.inj (hAa.symm.trans hAb)) hne
        · exact (hA_some hAa).2.2 b (Or.inr ⟨β, hgt, hAb⟩)
  have h𝒜_cs : ∀ X : Set ℕ,
      (∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 → (X \ ⋃ a ∈ F, a).Infinite) →
      ∃ a ∈ 𝒜, a ⊆ X := by
    intro X hX
    obtain ⟨α, rfl⟩ := henumX X
    obtain ⟨a, hAa, haX⟩ := hA_of_uncovered α fun F hF => hX F (hF.trans (hstage_sub α))
    exact ⟨a, Or.inr ⟨α, hAa⟩, haX⟩
  have h𝒜_mad : IsMADFamily 𝒜 := by
    refine ⟨h𝒜_inf, h𝒜_ad, ?_⟩
    intro 𝒜' h𝒜'ad hsub
    apply Subset.antisymm _ hsub
    intro X hX'
    by_contra hXnot
    have hXinf : X.Infinite := h𝒜'ad.1 X hX'
    have huncov : ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 → (X \ ⋃ a ∈ F, a).Infinite := by
      intro F hF
      have hfin : (X ∩ ⋃ a ∈ F, a).Finite := by
        rw [inter_iUnion₂]
        exact F.finite_toSet.biUnion fun a ha =>
          h𝒜'ad.2 X hX' a (hsub (hF ha)) (fun heq => hXnot (heq ▸ hF ha))
      have heq : X \ ⋃ a ∈ F, a = X \ (X ∩ ⋃ a ∈ F, a) := by
        ext n; simp
      rw [heq]
      exact hXinf.sdiff hfin
    obtain ⟨a, ha𝒜, haX⟩ := h𝒜_cs X huncov
    have hfin : (X ∩ a).Finite := h𝒜'ad.2 X hX' a (hsub ha𝒜) (fun heq => hXnot (heq ▸ ha𝒜))
    rw [inter_eq_right.mpr haX] at hfin
    exact h𝒜_ad.1 a ha𝒜 hfin
  exact ⟨𝒜, h𝒜_mad, h𝒜_cs⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0010
