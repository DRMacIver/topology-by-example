/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Theorems.EventualBounds

/-!
# TBE-OP-0020: `𝔡 = ℵ₁` implies `𝔞 = ℵ₁`

Roitman's problem (*Open Problems in Topology II*, Ch. 19, Problem 12, p. 183) asks whether
`𝔡 = ℵ₁` implies `𝔞 = ℵ₁`. We prove `RoitmanDEqAleph1ImpliesAEqAleph1`: it does, in ZFC. This is
Theorem 1.1 of J. de J. Pelayo Gómez, *𝔡 = ω₁ implies 𝔞 = ω₁*, arXiv:2610.00639v1 (2026), an
unrefereed preprint. The formal proof follows the recursion of Sections 3 and 4 of that paper.

From a dominating family of size `ℵ₁` we index functions `dd β` (`β < ω₁`) so that every function
is eventually dominated by `dd β` for uncountably many `β`, and fix a bijection
`e : ω₁ ≃ ω₁ × ω₁`. Each `dd γ` determines a partition of `ℕ` into finite intervals
`block (dd γ) j`. Stage `ξ`, with `e ξ = (α, β)`, has to deal with the set `gset a α (dd β)`.
This is the set of points that lie below `dd β k` whenever they lie in the `k`-th earlier member
`a η`, `η < α`. If `α ≤ ξ` and this set misses only finitely many intervals of the `α`-th
partition, the new member `a ξ` contains its trace on infinitely many of those intervals.
Maximality follows: if an infinite `y` were almost disjoint from every member, two applications
of domination would give a stage whose member meets `y` infinitely often.

The formal proof departs from the paper's argument in a few places. These changes are the
agents' own:
* The paper keeps reserved index sets `R^α_ξ`, decreasing modulo finite sets, with
  pseudo-intersections at limit stages. Here the invariant `Inv` has finite character instead:
  for each `γ` and each finite set `F` of indices `≥ γ` already built, infinitely many intervals
  of the `γ`-th partition miss every member indexed by `F`. Limit stages are then automatic
  (`Inv.of_lt`).
* Eventual domination is used throughout, in place of a pointwise dominating family normalised by
  `d(n) ≥ n`. The intervals are defined so that this normalisation is not needed.
* The paper's well-ordering `Γ` of `ω₁ × ω₁` with `Γ(α, β) ≥ α` is replaced by an arbitrary
  bijection, using the fact that each dominating function occurs uncountably often.
* A stage acts when its set misses only finitely many intervals. The paper's test is whether the
  set meets infinitely many reserved intervals.
Only Theorem 1.1 is formalised, not the paper's preservation and indestructibility results.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0020

open Set Cardinal Function Filter
open TopologyByExample (OmegaOne)

/-! ### Interval partitions of `ℕ` -/

/-- The endpoints of the interval partition of `ℕ` attached to `d`. -/
def endpt (d : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | j + 1 => max (d (endpt d j)) (endpt d j) + 1

/-- The `j`-th interval of the partition of `ℕ` attached to `d`. -/
def block (d : ℕ → ℕ) (j : ℕ) : Set ℕ := Ico (endpt d j) (endpt d (j + 1))

/-- Consecutive endpoints increase. -/
theorem endpt_lt_succ (d : ℕ → ℕ) (j : ℕ) : endpt d j < endpt d (j + 1) := by
  simp only [endpt]; omega

/-- The endpoints are strictly increasing. -/
theorem endpt_strictMono (d : ℕ → ℕ) : StrictMono (endpt d) :=
  strictMono_nat_of_lt_succ (endpt_lt_succ d)

/-- The `j`-th endpoint is at least `j`. -/
theorem le_endpt (d : ℕ → ℕ) (j : ℕ) : j ≤ endpt d j := (endpt_strictMono d).le_apply

/-- Points of the `j`-th interval are at least `j`. -/
theorem le_of_mem_block {d : ℕ → ℕ} {j x : ℕ} (h : x ∈ block d j) : j ≤ x :=
  (le_endpt d j).trans h.1

/-- Every interval is nonempty. -/
theorem block_nonempty (d : ℕ → ℕ) (j : ℕ) : (block d j).Nonempty :=
  ⟨endpt d j, le_rfl, endpt_lt_succ d j⟩

/-- Every interval is finite. -/
theorem block_finite (d : ℕ → ℕ) (j : ℕ) : (block d j).Finite := finite_Ico _ _

/-- A point bounded by `d` lands in the next interval. -/
theorem mem_block_of_le {d : ℕ → ℕ} {j x : ℕ} (h₁ : endpt d j ≤ x)
    (h₂ : x ≤ d (endpt d j)) : x ∈ block d j := by
  refine ⟨h₁, ?_⟩
  simp only [endpt]; omega

/-- A set meeting infinitely many intervals of a partition is infinite. -/
theorem infinite_of_meets {d : ℕ → ℕ} {S : Set ℕ} {T : Set ℕ} (hT : T.Infinite)
    (h : ∀ j ∈ T, (S ∩ block d j).Nonempty) : S.Infinite := by
  intro hS
  obtain ⟨M, hM⟩ := hS.bddAbove
  obtain ⟨j, hjT, hj⟩ := hT.exists_gt M
  obtain ⟨x, hxS, hx⟩ := h j hjT
  have := hM hxS
  have := le_of_mem_block hx
  omega

/-- A finite set meets only finitely many intervals. -/
theorem finite_meets {d : ℕ → ℕ} {Z : Set ℕ} (hZ : Z.Finite) :
    {j | (Z ∩ block d j).Nonempty}.Finite := by
  obtain ⟨M, hM⟩ := hZ.bddAbove
  refine (finite_Iic M).subset ?_
  rintro j ⟨x, hxZ, hx⟩
  exact (le_of_mem_block hx).trans (hM hxZ)

/-! ### Enumerations of countable initial segments -/

/-- `Iio α` is countable, so it has an enumeration by `ℕ` (with `none` allowed). -/
theorem exists_enum (α : OmegaOne) : ∃ s : ℕ → Option OmegaOne,
    (∀ k η, s k = some η → η < α) ∧ ∀ η < α, ∃ k, s k = some η := by
  have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  obtain ⟨u, hu⟩ := exists_surjective_nat (Option (Iio α))
  refine ⟨fun k => (u k).map Subtype.val, ?_, ?_⟩
  · intro k η h
    obtain ⟨⟨η', hη'⟩, -, rfl⟩ := Option.map_eq_some_iff.mp h
    exact hη'
  · intro η hη
    obtain ⟨k, hk⟩ := hu (some ⟨η, hη⟩)
    exact ⟨k, by simp [hk]⟩

/-- An enumeration of `Iio α` (with `none` allowed). -/
noncomputable def enum (α : OmegaOne) : ℕ → Option OmegaOne := Classical.choose (exists_enum α)

/-- The enumeration only lists indices below `α`. -/
theorem enum_lt {α η : OmegaOne} {k : ℕ} (h : enum α k = some η) : η < α :=
  (Classical.choose_spec (exists_enum α)).1 k η h

/-- The enumeration lists every index below `α`. -/
theorem exists_enum_eq {α η : OmegaOne} (h : η < α) : ∃ k, enum α k = some η :=
  (Classical.choose_spec (exists_enum α)).2 η h

/-- The `k`-th member of the family `{a η | η < α}`. -/
noncomputable def cset (a : OmegaOne → Set ℕ) (α : OmegaOne) (k : ℕ) : Set ℕ :=
  (enum α k).elim ∅ a

/-- The set of points lying below `g k` whenever they lie in the `k`-th member of
`{a η | η < α}`. -/
noncomputable def gset (a : OmegaOne → Set ℕ) (α : OmegaOne) (g : ℕ → ℕ) : Set ℕ :=
  {x | ∀ k, x ∈ cset a α k → x < g k}

/-- `cset a α` depends only on the values of `a` below `α`. -/
theorem cset_congr {a a' : OmegaOne → Set ℕ} {α : OmegaOne} (h : ∀ η < α, a η = a' η) (k : ℕ) :
    cset a α k = cset a' α k := by
  unfold cset
  cases hk : enum α k with
  | none => rfl
  | some η => exact h η (enum_lt hk)

/-- `gset a α g` depends only on the values of `a` below `α`. -/
theorem gset_congr {a a' : OmegaOne → Set ℕ} {α : OmegaOne} (h : ∀ η < α, a η = a' η)
    (g : ℕ → ℕ) : gset a α g = gset a' α g := by
  simp only [gset, cset_congr h]

/-- `gset a α g` is almost disjoint from every `a η` with `η < α`. -/
theorem gset_inter_finite (a : OmegaOne → Set ℕ) {α η : OmegaOne} (h : η < α) (g : ℕ → ℕ) :
    (gset a α g ∩ a η).Finite := by
  obtain ⟨k, hk⟩ := exists_enum_eq h
  refine (finite_Iio (g k)).subset ?_
  rintro x ⟨hx, hxη⟩
  exact hx k (by simp [cset, hk, hxη])

/-! ### The invariant and the successor step -/

section Construction

variable (dd : OmegaOne → ℕ → ℕ) (e : OmegaOne ≃ OmegaOne × OmegaOne)

/-- The invariant of the construction on the indices in `P`. -/
def Inv (a : OmegaOne → Set ℕ) (P : Set OmegaOne) : Prop :=
  (∀ η ∈ P, (a η).Infinite) ∧ (∀ η ∈ P, ∀ η' ∈ P, η ≠ η' → (a η ∩ a η').Finite) ∧
    ∀ (γ : OmegaOne) (F : Finset OmegaOne), (∀ η ∈ F, η ∈ P ∧ γ ≤ η) →
      {j | ∀ η ∈ F, Disjoint (a η) (block (dd γ) j)}.Infinite

/-- The invariant depends only on the values on `P`. -/
theorem Inv.congr {a a' : OmegaOne → Set ℕ} {P : Set OmegaOne} (h : ∀ η ∈ P, a η = a' η)
    (ha : Inv dd a P) : Inv dd a' P := by
  obtain ⟨h1, h2, h3⟩ := ha
  refine ⟨fun η hη => h η hη ▸ h1 η hη, fun η hη η' hη' hne => ?_, fun γ F hF => ?_⟩
  · rw [← h η hη, ← h η' hη']; exact h2 η hη η' hη' hne
  · refine (h3 γ F hF).mono fun j hj η hη => ?_
    rw [← h η (hF η hη).1]; exact hj η hη

/-- The invariant passes to limits: it holds below `ξ` once it holds up to each
`η < ξ`. -/
theorem Inv.of_lt {a : OmegaOne → Set ℕ} {ξ : OmegaOne} (h : ∀ η < ξ, Inv dd a (Iic η)) :
    Inv dd a (Iio ξ) := by
  refine ⟨fun η hη => (h η hη).1 η (mem_Iic.2 le_rfl), fun η hη η' hη' hne => ?_, fun γ F hF => ?_⟩
  · exact (h (max η η') (max_lt hη hη')).2.1 η (mem_Iic.2 (le_max_left _ _)) η'
      (mem_Iic.2 (le_max_right _ _)) hne
  · rcases F.eq_empty_or_nonempty with rfl | hne
    · simpa using infinite_univ
    · have hm := (hF _ (F.max'_mem hne)).1
      exact (h _ hm).2.2 γ F fun η hη => ⟨F.le_max' η hη, (hF η hη).2⟩

/-- The condition under which stage `ξ` must catch the set `gset a α (dd β)`. -/
def Cond (a : OmegaOne → Set ℕ) (ξ : OmegaOne) : Prop :=
  (e ξ).1 ≤ ξ ∧ {j | Disjoint (gset a (e ξ).1 (dd (e ξ).2)) (block (dd (e ξ).1) j)}.Finite

/-- The successor step, given the interval partition index `ρ` and the set `H` to work in. -/
theorem exists_step_core (b : OmegaOne → Set ℕ) (ξ : OmegaOne) (hb : Inv dd b (Iio ξ))
    (ρ : OmegaOne) (H : Set ℕ) (hH : ∀ η < ρ, (H ∩ b η).Finite)
    (hHc : {j | ¬ (H ∩ block (dd ρ) j).Nonempty}.Finite) :
    ∃ S ⊆ H, Inv dd (update b ξ S) (Iic ξ) ∧ {j | H ∩ block (dd ρ) j ⊆ S}.Infinite := by
  obtain ⟨Ex, hEx⟩ : ∃ Ex : ℕ → Finset OmegaOne,
      Ex = fun m => (Finset.range m).biUnion fun k => (enum ξ k).toFinset := ⟨_, rfl⟩
  have Ex_lt : ∀ {m η}, η ∈ Ex m → η < ξ := by
    intro m η h
    simp only [hEx, Finset.mem_biUnion, Option.mem_toFinset, Option.mem_def] at h
    obtain ⟨k, -, hk⟩ := h
    exact enum_lt hk
  have Ex_mono : Monotone Ex := by
    intro m m' hmm' η h
    simp only [hEx, Finset.mem_biUnion, Finset.mem_range] at h ⊢
    obtain ⟨k, hk, h⟩ := h
    exact ⟨k, by omega, h⟩
  have Ex_cover : ∀ F : Finset OmegaOne, (∀ η ∈ F, η < ξ) → ∃ m, F ⊆ Ex m := by
    intro F hF
    induction F using Finset.induction_on with
    | empty => exact ⟨0, by simp⟩
    | insert η F hηF ih =>
      obtain ⟨m, hm⟩ := ih fun x hx => hF x (Finset.mem_insert_of_mem hx)
      obtain ⟨k, hk⟩ := exists_enum_eq (hF η (Finset.mem_insert_self _ _))
      refine ⟨max m (k + 1), ?_⟩
      intro x hx
      rcases Finset.mem_insert.mp hx with rfl | hx
      · apply Ex_mono (le_max_right m (k + 1))
        simp only [hEx, Finset.mem_biUnion, Finset.mem_range, Option.mem_toFinset,
          Option.mem_def]
        exact ⟨k, by omega, hk⟩
      · exact Ex_mono (le_max_left _ _) (hm hx)
  obtain ⟨v, hv⟩ := (OmegaOne.countable_Iic ξ).exists_eq_range ⟨ξ, (mem_Iic.2 le_rfl)⟩
  obtain ⟨γs, hγs⟩ : ∃ γs : ℕ → OmegaOne, γs = fun n => v n.unpair.1 := ⟨_, rfl⟩
  obtain ⟨Fs, hFs⟩ : ∃ Fs : ℕ → Finset OmegaOne,
      Fs = fun n => (Ex n).filter fun η => γs n ≤ η := ⟨_, rfl⟩
  obtain ⟨Es, hEs⟩ : ∃ Es : ℕ → Finset OmegaOne,
      Es = fun n => (Ex n).filter fun η => ρ ≤ η := ⟨_, rfl⟩
  have hJ : ∀ n lo, ∃ j, ((H ∩ block (dd ρ) j).Nonempty ∧
      ∀ η ∈ Es n, Disjoint (b η) (block (dd ρ) j)) ∧ lo ≤ endpt (dd ρ) j := by
    intro n lo
    have hinf := (hb.2.2 ρ (Es n) fun η hη => by
      simp only [hEs, Finset.mem_filter] at hη; exact ⟨Ex_lt hη.1, hη.2⟩).sdiff hHc
    obtain ⟨j, hj, hlo⟩ := hinf.exists_gt lo
    exact ⟨j, ⟨not_not.mp hj.2, hj.1⟩, hlo.le.trans (le_endpt _ _)⟩
  have hI : ∀ n lo, ∃ i, (∀ η ∈ Fs n, Disjoint (b η) (block (dd (γs n)) i)) ∧
      lo ≤ endpt (dd (γs n)) i := by
    intro n lo
    have hinf := hb.2.2 (γs n) (Fs n) fun η hη => by
      simp only [hFs, Finset.mem_filter] at hη; exact ⟨Ex_lt hη.1, hη.2⟩
    obtain ⟨i, hi, hlo⟩ := hinf.exists_gt lo
    exact ⟨i, hi, hlo.le.trans (le_endpt _ _)⟩
  choose J hJ hJle using hJ
  choose II hI hIle using hI
  obtain ⟨lo, -, hlos⟩ : ∃ lo : ℕ → ℕ, lo 0 = 0 ∧ ∀ n, lo (n + 1) =
      endpt (dd (γs n)) (II n (endpt (dd ρ) (J n (lo n) + 1)) + 1) :=
    ⟨fun n => Nat.rec 0 (fun n l => endpt (dd (γs n)) (II n (endpt (dd ρ) (J n l + 1)) + 1)) n,
      rfl, fun n => rfl⟩
  obtain ⟨j, hjdef⟩ : ∃ j : ℕ → ℕ, ∀ n, j n = J n (lo n) := ⟨_, fun _ => rfl⟩
  obtain ⟨i, hidef⟩ : ∃ i : ℕ → ℕ, ∀ n, i n = II n (endpt (dd ρ) (j n + 1)) :=
    ⟨_, fun _ => rfl⟩
  have hJn : ∀ n, (H ∩ block (dd ρ) (j n)).Nonempty ∧
      ∀ η ∈ Es n, Disjoint (b η) (block (dd ρ) (j n)) := fun n => by
    rw [hjdef]; exact hJ n (lo n)
  have hIn : ∀ n, ∀ η ∈ Fs n, Disjoint (b η) (block (dd (γs n)) (i n)) := fun n => by
    rw [hidef]; exact hI n _
  have f1 : ∀ n, lo n ≤ endpt (dd ρ) (j n) := fun n => by rw [hjdef]; exact hJle n (lo n)
  have f2 : ∀ n, endpt (dd ρ) (j n + 1) ≤ endpt (dd (γs n)) (i n) := fun n => by
    rw [hidef]; exact hIle n _
  have f3 : ∀ n, lo (n + 1) = endpt (dd (γs n)) (i n + 1) := fun n => by
    rw [hlos, hidef, hjdef]
  have f4 : ∀ n, endpt (dd (γs n)) (i n) < lo (n + 1) := fun n => by
    rw [f3]; exact endpt_lt_succ _ _
  have f5 : ∀ n, endpt (dd ρ) (j n) < endpt (dd ρ) (j n + 1) := fun n => endpt_lt_succ _ _
  have lo_strict : StrictMono lo := strictMono_nat_of_lt_succ fun n => by
    have := f1 n; have := f2 n; have := f4 n; have := f5 n; omega
  have j_strict : StrictMono j := strictMono_nat_of_lt_succ fun n => by
    have h1 : endpt (dd ρ) (j n) < endpt (dd ρ) (j (n + 1)) := by
      have := f1 (n + 1); have := f2 n; have := f4 n; have := f5 n; omega
    exact (endpt_strictMono _).lt_iff_lt.mp h1
  set S : Set ℕ := ⋃ n, H ∩ block (dd ρ) (j n) with hS
  have hSH : S ⊆ H := iUnion_subset fun n => inter_subset_left
  have hblockS : ∀ n, H ∩ block (dd ρ) (j n) ⊆ S :=
    fun n => subset_iUnion (fun n => H ∩ block (dd ρ) (j n)) n
  have hSinf : S.Infinite := by
    refine infinite_of_meets (d := dd ρ) (infinite_range_of_injective j_strict.injective) ?_
    rintro _ ⟨n, rfl⟩
    obtain ⟨x, hx⟩ := (hJn n).1
    exact ⟨x, hblockS n hx, hx.2⟩
  have hSdisj : ∀ n, Disjoint S (block (dd (γs n)) (i n)) := by
    intro n
    rw [Set.disjoint_left]
    intro x hxS hx
    simp only [hS, mem_iUnion] at hxS
    obtain ⟨m, hxm⟩ := hxS
    have a1 : endpt (dd ρ) (j m) ≤ x := hxm.2.1
    have a2 : x < endpt (dd ρ) (j m + 1) := hxm.2.2
    have b1 : endpt (dd (γs n)) (i n) ≤ x := hx.1
    have b2 : x < endpt (dd (γs n)) (i n + 1) := hx.2
    have c1 := f1 m; have c2 := f2 m; have c3 := f4 m; have c4 := f1 n; have c5 := f2 n
    have c6 := f5 n; have c7 := f3 n
    rcases lt_trichotomy m n with hmn | rfl | hmn
    · have := lo_strict.monotone (by omega : m + 1 ≤ n); omega
    · omega
    · have := lo_strict.monotone (by omega : n + 1 ≤ m); omega
  have hSad : ∀ η < ξ, (S ∩ b η).Finite := by
    intro η hη
    by_cases hρη : ρ ≤ η
    · obtain ⟨N, hN⟩ := Ex_cover {η} (by simpa using hη)
      refine ((Finset.range N).finite_toSet.biUnion
        fun n _ => block_finite (dd ρ) (j n)).subset ?_
      rintro x ⟨hxS, hxη⟩
      simp only [hS, mem_iUnion] at hxS
      obtain ⟨n, hxn⟩ := hxS
      simp only [mem_iUnion, Finset.coe_range, mem_Iio, exists_prop]
      refine ⟨n, ?_, hxn.2⟩
      by_contra hn
      have hmem : η ∈ Es n := by
        simp only [hEs, Finset.mem_filter]
        exact ⟨Ex_mono (by omega) (hN (Finset.mem_singleton_self η)), hρη⟩
      exact Set.disjoint_left.mp ((hJn n).2 η hmem) hxη hxn.2
    · exact (hH η (not_le.mp hρη)).subset (inter_subset_inter_left _ hSH)
  refine ⟨S, hSH, ⟨?_, ?_, ?_⟩, ?_⟩
  · intro η hη
    rcases eq_or_ne η ξ with rfl | hne
    · simpa using hSinf
    · rw [update_of_ne hne]; exact hb.1 η (lt_of_le_of_ne hη hne)
  · intro η hη η' hη' hne
    by_cases h1 : η = ξ <;> by_cases h2 : η' = ξ
    · exact absurd (h1.trans h2.symm) hne
    · subst h1; rw [update_self, update_of_ne h2]; exact hSad η' (lt_of_le_of_ne hη' h2)
    · subst h2; rw [update_self, update_of_ne h1, inter_comm]
      exact hSad η (lt_of_le_of_ne hη h1)
    · rw [update_of_ne h1, update_of_ne h2]
      exact hb.2.1 η (lt_of_le_of_ne hη h1) η' (lt_of_le_of_ne hη' h2) hne
  · intro γ F hF
    by_cases hγ : γ ≤ ξ
    · obtain ⟨k, rfl⟩ : γ ∈ range v := hv ▸ hγ
      obtain ⟨m, hm⟩ := Ex_cover (F.erase ξ) fun η hη =>
        lt_of_le_of_ne (hF η (Finset.mem_of_mem_erase hη)).1 (Finset.ne_of_mem_erase hη)
      obtain ⟨nn, hnn⟩ : ∃ nn : ℕ → ℕ, nn = fun t => Nat.pair k (m + t) := ⟨_, rfl⟩
      have hnn_strict : StrictMono nn := fun t t' h => by
        rw [hnn]; exact Nat.pair_lt_pair_right k (by omega)
      have hγn : ∀ t, γs (nn t) = v k := fun t => by simp [hγs, hnn, Nat.unpair_pair]
      have hi_strict : StrictMono fun t => i (nn t) := by
        intro t t' htt'
        have hlt := hnn_strict htt'
        have h1 := f4 (nn t); have h2 := f1 (nn t'); have h3 := f2 (nn t')
        have h4 := f5 (nn t')
        have h5 := lo_strict.monotone (by omega : nn t + 1 ≤ nn t')
        rw [hγn] at h1 h3
        have : endpt (dd (v k)) (i (nn t)) < endpt (dd (v k)) (i (nn t')) := by omega
        exact (endpt_strictMono _).lt_iff_lt.mp this
      refine (infinite_range_of_injective hi_strict.injective).mono ?_
      rintro _ ⟨t, rfl⟩ η hη
      rcases eq_or_ne η ξ with rfl | hne
      · rw [update_self]; have := hSdisj (nn t); rwa [hγn] at this
      · rw [update_of_ne hne]
        have hmem : η ∈ Fs (nn t) := by
          simp only [hFs, Finset.mem_filter, hγn]
          refine ⟨Ex_mono ?_ (hm (Finset.mem_erase.mpr ⟨hne, hη⟩)), (hF η hη).2⟩
          have := Nat.right_le_pair k (m + t); simp only [hnn]; omega
        have := hIn (nn t) η hmem
        rwa [hγn] at this
    · have hF0 : F = ∅ := Finset.eq_empty_of_forall_notMem fun η hη =>
        hγ ((hF η hη).2.trans (hF η hη).1)
      subst hF0; simpa using infinite_univ
  · exact (infinite_range_of_injective j_strict.injective).mono
      (by rintro _ ⟨n, rfl⟩; exact hblockS n)

/-- The successor step of the construction. -/
theorem exists_step (b : OmegaOne → Set ℕ) (ξ : OmegaOne) (hb : Inv dd b (Iio ξ)) :
    ∃ S : Set ℕ, Inv dd (update b ξ S) (Iic ξ) ∧ (Cond dd e b ξ →
      {j | gset b (e ξ).1 (dd (e ξ).2) ∩ block (dd (e ξ).1) j ⊆ S}.Infinite) := by
  by_cases hc : Cond dd e b ξ
  · have hfin : {j | ¬ (gset b (e ξ).1 (dd (e ξ).2) ∩ block (dd (e ξ).1) j).Nonempty}.Finite :=
      hc.2.subset fun j hj =>
        Set.disjoint_iff_inter_eq_empty.mpr (Set.not_nonempty_iff_eq_empty.mp hj)
    obtain ⟨S, -, hS, hS'⟩ := exists_step_core dd b ξ hb (e ξ).1 _
      (fun η hη => gset_inter_finite b hη _) hfin
    exact ⟨S, hS, fun _ => hS'⟩
  · obtain ⟨S, -, hS, -⟩ := exists_step_core dd b ξ hb ⊥ univ
      (fun η hη => absurd hη not_lt_bot) (by simp [block_nonempty])
    exact ⟨S, hS, fun h => absurd h hc⟩

open scoped Classical in
/-- The value chosen at stage `ξ` from the earlier values `b`. -/
noncomputable def stepVal (ξ : OmegaOne) (b : OmegaOne → Set ℕ) : Set ℕ :=
  if h : Inv dd b (Iio ξ) then Classical.choose (exists_step dd e b ξ h) else ∅

open scoped Classical in
/-- The almost disjoint family, defined by recursion on `ω₁`. -/
noncomputable def fam : OmegaOne → Set ℕ :=
  wellFounded_lt.fix fun ξ rec => stepVal dd e ξ fun η => if h : η < ξ then rec η h else ∅

/-- The recursion equation of `fam`. -/
theorem fam_eq (ξ : OmegaOne) :
    fam dd e ξ = stepVal dd e ξ fun η => if _ : η < ξ then fam dd e η else ∅ := by
  rw [fam, WellFounded.fix_eq]

/-- Every initial segment of `fam` satisfies the invariant, and stage `ξ` catches its set
when `Cond` holds. -/
theorem fam_spec (ξ : OmegaOne) : Inv dd (fam dd e) (Iic ξ) ∧ (Cond dd e (fam dd e) ξ →
    {j | gset (fam dd e) (e ξ).1 (dd (e ξ).2) ∩ block (dd (e ξ).1) j ⊆ fam dd e ξ}.Infinite) := by
  induction ξ using WellFoundedLT.induction
  rename_i ξ ih
  obtain ⟨b, hb⟩ : ∃ b : OmegaOne → Set ℕ, b = fun η => if _ : η < ξ then fam dd e η else ∅ :=
    ⟨_, rfl⟩
  have hbξ : ∀ η < ξ, b η = fam dd e η := fun η h => by simp [hb, h]
  have hInvb : Inv dd b (Iio ξ) :=
    (Inv.of_lt dd fun η h => (ih η h).1).congr dd fun η h => (hbξ η h).symm
  have heq : fam dd e ξ = Classical.choose (exists_step dd e b ξ hInvb) := by
    rw [fam_eq, ← hb]; simp [stepVal, hInvb]
  obtain ⟨h1, h2⟩ := Classical.choose_spec (exists_step dd e b ξ hInvb)
  rw [← heq] at h1 h2
  have hagree : ∀ η ∈ Iic ξ, update b ξ (fam dd e ξ) η = fam dd e η := by
    intro η hη
    rcases eq_or_ne η ξ with rfl | hne
    · simp
    · rw [update_of_ne hne]; exact hbξ η (lt_of_le_of_ne hη hne)
  refine ⟨h1.congr dd hagree, fun hc => ?_⟩
  have hg : ∀ η < (e ξ).1, b η = fam dd e η := fun η h => hbξ η (lt_of_lt_of_le h hc.1)
  have hc' : Cond dd e b ξ := by
    refine ⟨hc.1, ?_⟩; rw [gset_congr hg]; exact hc.2
  have := h2 hc'
  rwa [gset_congr hg] at this

/-- No infinite set is almost disjoint from every member of the family. -/
theorem not_almostDisjoint_all
    (hdd : ∀ g : ℕ → ℕ, ¬ {β | ∃ N, ∀ n ≥ N, g n ≤ dd β n}.Countable)
    (y : Set ℕ) (hy : y.Infinite) (had : ∀ η, (y ∩ fam dd e η).Finite) : False := by
  set a := fam dd e with ha
  choose nxt hnxt hnxtlt using fun n => hy.exists_gt n
  have hne : ∀ s : Set OmegaOne, ¬ s.Countable → s.Nonempty :=
    fun s hs => Set.ne_empty_iff_nonempty.1 fun h => hs (h ▸ countable_empty)
  obtain ⟨α, N, hN⟩ := hne _ (hdd nxt)
  have hmeet : ∀ j ≥ N, (y ∩ block (dd α) j).Nonempty := by
    intro j hj
    refine ⟨nxt (endpt (dd α) j), hnxt _, mem_block_of_le (hnxtlt _).le ?_⟩
    exact hN _ (hj.trans (le_endpt _ _))
  have hfin : ∀ k, (y ∩ cset a α k).Finite := by
    intro k
    unfold cset
    cases enum α k with
    | none => simp
    | some η => exact had η
  have htr : ∀ k, ∃ t, ∀ x ∈ y ∩ cset a α k, x < t := by
    intro k
    obtain ⟨M, hM⟩ := (hfin k).bddAbove
    exact ⟨M + 1, fun x hx => Nat.lt_succ_of_le (hM hx)⟩
  choose t ht using htr
  have hbad : {β | e.symm (α, β) < α}.Countable := by
    refine (OmegaOne.countable_Iio α).preimage (f := fun β => e.symm (α, β)) ?_
    intro β β' h
    simpa using congrArg Prod.snd (e.symm.injective h)
  obtain ⟨β, ⟨M, hM⟩, hβ⟩ := hne ({β | ∃ N, ∀ n ≥ N, t n ≤ dd β n} \
      {β | e.symm (α, β) < α}) fun h => hdd t ((h.union hbad).mono fun x hx => by
    by_cases hxt : x ∈ {β | e.symm (α, β) < α}
    · exact Or.inr hxt
    · exact Or.inl ⟨hx, hxt⟩)
  have heξ : e (e.symm (α, β)) = (α, β) := e.apply_symm_apply _
  set ξ := e.symm (α, β) with hξ
  set G := gset a α (dd β) with hG
  have hyG : (y \ G).Finite := by
    refine ((Finset.range M).finite_toSet.biUnion fun k _ => hfin k).subset ?_
    rintro x ⟨hxy, hxG⟩
    obtain ⟨k, hk, hlt⟩ : ∃ k, x ∈ cset a α k ∧ ¬ x < dd β k := by
      by_contra hc
      simp only [not_exists, not_and, not_not] at hc
      exact hxG (by rw [hG]; exact fun k hk => hc k hk)
    simp only [mem_iUnion, Finset.coe_range, mem_Iio, exists_prop]
    refine ⟨k, ?_, hxy, hk⟩
    by_contra hkM
    exact hlt ((ht k x ⟨hxy, hk⟩).trans_le (hM k (by omega)))
  obtain ⟨B, hB⟩ := hyG.bddAbove
  have hinG : ∀ j, N + B < j → ∀ x ∈ y ∩ block (dd α) j, x ∈ G := by
    intro j hj x hx
    by_contra hxG
    have := hB ⟨hx.1, hxG⟩
    have := le_of_mem_block hx.2
    omega
  have hcond : Cond dd e a ξ := by
    simp only [Cond, heξ]
    refine ⟨not_lt.mp hβ, (finite_Iic (N + B)).subset fun j hj => ?_⟩
    by_contra hjB
    simp only [mem_Iic, not_le] at hjB
    obtain ⟨x, hx⟩ := hmeet j (by omega)
    exact Set.disjoint_left.mp hj (hinG j hjB x hx) hx.2
  have hT := (fam_spec dd e ξ).2 hcond
  simp only [heξ] at hT
  refine (infinite_of_meets (d := dd α) (hT.sdiff (finite_Iic (N + B))) ?_) (had ξ)
  rintro j ⟨hjT, hjB⟩
  simp only [mem_Iic, not_le] at hjB
  obtain ⟨x, hx⟩ := hmeet j (by omega)
  exact ⟨x, ⟨hx.1, hjT ⟨hinG j hjB x hx, hx.2⟩⟩, hx.2⟩

end Construction

/-- `ω₁` has cardinality `ℵ₁`. -/
theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  unfold OmegaOne
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- **Pelayo Gómez's theorem.** If `𝔡 = ℵ₁` then `𝔞 = ℵ₁`. -/
theorem proved : SetTheoreticFlagship.RoitmanDEqAleph1ImpliesAEqAleph1 := by
  intro hd
  obtain ⟨D, hD, hDcard⟩ := CardinalCharacteristics.exists_dominating_cardinal_eq
  rw [hd] at hDcard
  obtain ⟨enumD⟩ : Nonempty (OmegaOne ≃ D) := Cardinal.eq.mp (mk_omegaOne.trans hDcard.symm)
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ OmegaOne × OmegaOne) := by
    refine Cardinal.eq.mp ?_
    rw [Cardinal.mk_prod, Cardinal.lift_id, mk_omegaOne,
      Cardinal.mul_eq_self (Cardinal.aleph0_le_aleph 1)]
  set dd : OmegaOne → ℕ → ℕ := fun β => (enumD (e β).1 : ℕ → ℕ) with hdd_def
  have hdd : ∀ g : ℕ → ℕ, ¬ {β | ∃ N, ∀ n ≥ N, g n ≤ dd β n}.Countable := by
    intro g hc
    obtain ⟨f, hf, hgf⟩ := hD g
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp hgf
    set α₀ := enumD.symm ⟨f, hf⟩
    have hinj : Injective fun γ : OmegaOne => e.symm (α₀, γ) := fun γ γ' h => by
      simpa using congrArg Prod.snd (e.symm.injective h)
    have hsub : range (fun γ : OmegaOne => e.symm (α₀, γ)) ⊆ {β | ∃ N, ∀ n ≥ N, g n ≤ dd β n} := by
      rintro _ ⟨γ, rfl⟩
      refine ⟨N, fun n hn => ?_⟩
      simp only [hdd_def, Equiv.apply_symm_apply, α₀]
      exact hN n hn
    have hcount : (univ : Set OmegaOne).Countable := by
      simpa using (hc.mono hsub).preimage hinj
    exact not_countable (countable_univ_iff.mp hcount)
  set a := fam dd e with ha
  have hinf : ∀ η, (a η).Infinite := fun η => (fam_spec dd e η).1.1 η (mem_Iic.2 le_rfl)
  have had : ∀ η η', η ≠ η' → (a η ∩ a η').Finite := fun η η' hne =>
    (fam_spec dd e (max η η')).1.2.1 η (mem_Iic.2 (le_max_left _ _)) η'
      (mem_Iic.2 (le_max_right _ _)) hne
  have hinj : Injective a := fun η η' h => by
    by_contra hne
    have := had η η' hne
    rw [h, inter_self] at this
    exact hinf η' this
  have hMAD : CardinalCharacteristics.IsMADFamily (range a) := by
    refine ⟨infinite_range_of_injective hinj, ⟨?_, ?_⟩, fun A' hA' hsub => ?_⟩
    · rintro _ ⟨η, rfl⟩; exact hinf η
    · rintro _ ⟨η, rfl⟩ _ ⟨η', rfl⟩ hne
      exact had η η' fun h => hne (h ▸ rfl)
    · refine Subset.antisymm (fun y hy => ?_) hsub
      by_contra hny
      exact not_almostDisjoint_all dd e hdd y (hA'.1 y hy) fun η =>
        hA'.2 y hy (a η) (hsub ⟨η, rfl⟩) fun h => hny ⟨η, h.symm⟩
  refine le_antisymm ?_ CardinalCharacteristics.aleph_one_le_almostDisjointNumber
  calc CardinalCharacteristics.almostDisjointNumber ≤ #(range a) :=
        CardinalCharacteristics.almostDisjointNumber_le_of_witness hMAD
    _ = ℵ₁ := by rw [Cardinal.mk_range_eq a hinj, mk_omegaOne]

end TopologyByExample.OpenProblems.Solutions.TbeOp0020
