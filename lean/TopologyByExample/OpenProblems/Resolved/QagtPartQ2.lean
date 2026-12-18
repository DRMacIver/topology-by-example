/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster, Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Tactic
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Topology.UniformSpace.DiscreteUniformity
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.Spaces.SequentialFan

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.QagtPartQ2`

Consolidated from 18 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HereditarilyMonotone/Obstruction.lean
section _Consolidated_001

/-!
# `ω₁`-obstructions to monotone retractability

An *`ω₁`-obstruction* on a space `Y` is an ordinal index `idx : Y → Ordinal` such that every
initial segment `{y | idx y < α}` is closed, every tail `{y | α ≤ idx y}` is a countable union of
closed sets, and every countable subset of `Y` is exceeded in index by some point of `Y`
(`Obstruction`). This file proves:

* `not_isMonotonicallySokolovSpace`: a space with an obstruction is not monotonically Sokolov.
  Grow countable families `ℱ₀ ⊆ ℱ₁ ⊆ ⋯` of closed sets: `ℱₙ₊₁` adds to `ℱₙ` a closed cover of the
  tail beyond the indices of chosen points of the members of the network `N ℱₙ`. For the union
  `ℱ` and the supremum `α` of these bounds, the retraction `r ℱ` maps into the initial segment
  below `α` (its range has the external network `N ℱ = ⋃ N ℱₙ`, whose members all meet that
  segment), while a point of index at least `α` lies in a member of every tail cover and is kept
  in it by `r ℱ`, so its image has index at least `α`.
* `not_isMonotonicallyRetractable`: a space with an obstruction is not monotonically retractable,
  by the same scheme with countable sets `A₀ ⊆ A₁ ⊆ ⋯` that collect a point of each nonempty
  `M ∩ F` with `M` in the network of `Aₙ` and `F` among the closed sets collected so far.
* `separableSpace_of_forall_not_obstruction`: a regular space none of whose subspaces carries an
  obstruction is separable. Every discrete subset is countable, since an uncountable discrete set
  contains a left-separated sequence of length `ω₁`, which is an obstruction there. If the space
  is not separable, it contains a left-separated sequence `Y` of length `ω₁`; an open cover of a
  tail of `Y` by neighbourhoods with closures inside the tail has a countable subcover, since
  otherwise a recursion of length `ω₁` produces an uncountable discrete set. So the tails are
  countable unions of closed sets and `Y` is an obstruction.

## References and sources

* V. V. Tkachuk, *Sixteen years of `C_p`-theory*, Questions and Answers in General Topology 35
  (2017), 1–48: Problems 49 and 50, p. 28, and Definitions 4.3, 4.4, 4.19, 5.18 and 5.22 (read).

Positive answers are reported to appear in F. Casarrubias-Segura and R. Rojas-Hernández,
*Hereditarily monotonically Sokolov spaces have countable network weight*, Topology Appl. 260
(2019), 178–188. That paper was not obtained and was not read; the proof here is self-contained
and may differ from the published one.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Ordinal TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.HereditarilyMonotone

universe u

/-! ### Countable ordinals -/

/-- A countable set of countable ordinals has a strict upper bound below `ω₁`. -/
theorem exists_lt_omega_one_forall_lt {S : Set (Ordinal.{u})} (hS : S.Countable)
    (hS₁ : ∀ s ∈ S, s < ω₁) : ∃ β < ω₁, ∀ s ∈ S, s < β := by
  have : Countable S := hS.to_subtype
  refine ⟨⨆ s : S, Order.succ (s : Ordinal), Ordinal.iSup_lt_omega_one fun s =>
    (Cardinal.isSuccLimit_omega 1).succ_lt (hS₁ s s.property), fun s hs => ?_⟩
  exact (Order.lt_succ s).trans_le (Ordinal.le_iSup (fun s : S => Order.succ (s : Ordinal)) ⟨s, hs⟩)

/-- The countable ordinals form an uncountable set. -/
theorem not_countable_Iio_omega_one : ¬ (Iio (ω₁ : Ordinal.{u})).Countable := fun h => by
  obtain ⟨β, hβ, hlt⟩ := exists_lt_omega_one_forall_lt h fun _ hs => hs
  exact lt_irrefl β (hlt β hβ)

/-- Recursion of length `ω₁`: if every countable set `S` admits a point `a` with `good S a`, then
there is a sequence `f` with `good (f '' Iio β) (f β)` for every countable ordinal `β`. -/
theorem exists_omega_one_seq {α : Type u} (good : Set α → α → Prop)
    (h : ∀ S : Set α, S.Countable → ∃ a, good S a) :
    ∃ f : Ordinal.{u} → α, ∀ β < ω₁, good (f '' Iio β) (f β) := by
  classical
  let F : ∀ o : Ordinal.{u}, (∀ p < o, α) → α := fun o rec =>
    if hS : {a | ∃ p, ∃ hp : p < o, rec p hp = a}.Countable then (h _ hS).choose
    else (h ∅ countable_empty).choose
  refine ⟨wellFounded_lt.fix F, fun β hβ => ?_⟩
  have hset : {a | ∃ p, ∃ hp : p < β, wellFounded_lt.fix F p = a} =
      wellFounded_lt.fix F '' Iio β := by
    ext a; simp only [exists_prop, mem_ofPred_eq, mem_image, mem_Iio]
  have hc : (wellFounded_lt.fix F '' Iio β).Countable :=
    (Cardinal.countable_Iio_of_lt_omega_one hβ).image _
  rw [wellFounded_lt.fix_eq]
  simp only [F, hset, hc, ↓reduceDIte]
  exact (h _ hc).choose_spec

/-! ### Obstructions -/

/-- An *`ω₁`-obstruction* on a space `Y`: an ordinal index `idx` on `Y` whose initial segments
`{y | idx y < α}` are closed, whose tails `{y | α ≤ idx y}` are countable unions of closed sets,
and which is cofinal over every countable subset of `Y`. -/
def Obstruction (Y : Type u) [TopologicalSpace Y] : Prop :=
  ∃ idx : Y → Ordinal.{u}, (∀ α, IsClosed {y | idx y < α}) ∧
    (∀ α, ∃ 𝒞 : Set (Set Y), 𝒞.Countable ∧ (∀ F ∈ 𝒞, IsClosed F) ∧ ⋃₀ 𝒞 = {y | α ≤ idx y}) ∧
    ∀ S : Set Y, S.Countable → ∃ y, ∀ s ∈ S, idx s < idx y

variable {Y : Type u}

/-- A strict upper bound for the indices of the points of a set. -/
def bound (idx : Y → Ordinal.{u}) (S : Set Y) : Ordinal.{u} :=
  ⨆ s : S, Order.succ (idx s)

/-- Every point of `S` has index below `bound idx S`. -/
theorem lt_bound (idx : Y → Ordinal.{u}) {S : Set Y} {s : Y} (hs : s ∈ S) :
    idx s < bound idx S :=
  (Order.lt_succ _).trans_le (Ordinal.le_iSup (fun s : S => Order.succ (idx s)) ⟨s, hs⟩)

/-- `bound idx S` is at most any strict upper bound of the indices of `S`. -/
theorem bound_le (idx : Y → Ordinal.{u}) {S : Set Y} {a : Ordinal}
    (h : ∀ s ∈ S, idx s < a) : bound idx S ≤ a :=
  Ordinal.iSup_le fun s => Order.succ_le_of_lt (h s s.property)

/-- One chosen point from each nonempty member of a family. -/
def samples (𝒩 : Set (Set Y)) : Set Y :=
  range fun M : {M : 𝒩 // (M : Set Y).Nonempty} => M.property.some

/-- The samples of a countable family form a countable set. -/
theorem samples_countable {𝒩 : Set (Set Y)} (h : 𝒩.Countable) : (samples 𝒩).Countable := by
  have : Countable 𝒩 := h.to_subtype
  exact countable_range _

/-- Every nonempty member of a family contains one of its samples. -/
theorem exists_mem_samples {𝒩 : Set (Set Y)} {M : Set Y} (hM : M ∈ 𝒩) (hne : M.Nonempty) :
    ∃ s ∈ samples 𝒩, s ∈ M :=
  ⟨_, ⟨⟨⟨M, hM⟩, hne⟩, rfl⟩, hne.some_mem⟩

variable [TopologicalSpace Y]

/-- **Lemma A.** A space carrying an `ω₁`-obstruction is not monotonically Sokolov. -/
theorem not_isMonotonicallySokolovSpace (hY : Obstruction Y) :
    ¬ IsMonotonicallySokolovSpace Y := by
  rintro ⟨-, r, N, h1, h2, h3⟩
  obtain ⟨idx, hcl, hfs, hcof⟩ := hY
  choose 𝒞 h𝒞c h𝒞cl h𝒞 using hfs
  -- the samples of the nonempty members of `N ℱ`, and the bound of their indices
  let S : Set (Set Y) → Set Y := fun ℱ => samples (N ℱ)
  let a : Set (Set Y) → Ordinal.{u} := fun ℱ => bound idx (S ℱ)
  let ℱ : ℕ → Set (Set Y) := fun n => Nat.rec ∅ (fun _ ℱ => ℱ ∪ 𝒞 (a ℱ)) n
  have hℱs : ∀ n, ℱ (n + 1) = ℱ n ∪ 𝒞 (a (ℱ n)) := fun _ => rfl
  have hℱ : ∀ n, (ℱ n).Countable ∧ ∀ F ∈ ℱ n, IsClosed F := by
    intro n
    induction n with
    | zero => exact ⟨countable_empty, fun _ h => h.elim⟩
    | succ n ih =>
      rw [hℱs]
      exact ⟨ih.1.union (h𝒞c _), fun F hF => hF.elim (ih.2 F) (h𝒞cl _ F)⟩
  have hmono : Monotone ℱ := monotone_nat_of_le_succ fun n => by
    rw [hℱs]; exact subset_union_left
  set ℱω := ⋃ n, ℱ n
  have hωc : ℱω.Countable := countable_iUnion fun n => (hℱ n).1
  have hωcl : ∀ F ∈ ℱω, IsClosed F := by
    intro F hF; obtain ⟨n, hn⟩ := mem_iUnion.mp hF; exact (hℱ n).2 F hn
  obtain ⟨hrc, -, hrF, -, hnet⟩ := h1 ℱω hωc hωcl
  have hN : N ℱω = ⋃ n, N (ℱ n) := h3 ℱ hmono hℱ
  set α := ⨆ n, a (ℱ n)
  have hα : ∀ n, a (ℱ n) ≤ α := Ordinal.le_iSup (fun n => a (ℱ n))
  -- (i) the range of the retraction lies in the initial segment below `α`
  have hrange : ∀ x, idx (r ℱω x) < α := by
    intro x
    by_contra hx
    obtain ⟨M, hM, hzM, hMU⟩ := hnet _ (mem_range_self x) {y | α ≤ idx y}
      (by simpa only [compl_ofPred, not_lt] using (hcl α).isOpen_compl)
      (not_lt.mp hx)
    rw [hN] at hM
    obtain ⟨n, hn⟩ := mem_iUnion.mp hM
    obtain ⟨s, hs, hsM⟩ := exists_mem_samples hn ⟨_, hzM⟩
    exact absurd ((lt_bound idx hs).trans_le (hα n)) (not_lt.mpr (hMU hsM))
  -- (ii) a point beyond `α` is mapped beyond `α`
  obtain ⟨y, hy⟩ := hcof (⋃ n, S (ℱ n)) (countable_iUnion fun n =>
    samples_countable (h1 _ (hℱ n).1 (hℱ n).2).2.2.2.1)
  have hya : α ≤ idx y := Ordinal.iSup_le fun n =>
    bound_le idx fun s hs => hy s (mem_iUnion.mpr ⟨n, hs⟩)
  refine absurd (hrange y) (not_lt.mpr (Ordinal.iSup_le fun n => ?_))
  have hyT : y ∈ ⋃₀ 𝒞 (a (ℱ n)) := by rw [h𝒞]; exact (hα n).trans hya
  obtain ⟨F, hF, hyF⟩ := hyT
  have hFω : F ∈ ℱω := mem_iUnion.mpr ⟨n + 1, by rw [hℱs]; exact Or.inr hF⟩
  have := hrF F hFω ⟨y, hyF, rfl⟩
  have hsub : F ⊆ {y | a (ℱ n) ≤ idx y} := h𝒞 (a (ℱ n)) ▸ subset_sUnion_of_mem hF
  exact hsub this

/-- **Lemma B.** A space carrying an `ω₁`-obstruction is not monotonically retractable. -/
theorem not_isMonotonicallyRetractable (hY : Obstruction Y) :
    ¬ IsMonotonicallyRetractable Y := by
  rintro ⟨-, r, N, h1, h2, h3⟩
  obtain ⟨idx, hcl, hfs, hcof⟩ := hY
  choose 𝒞 h𝒞c h𝒞cl h𝒞 using hfs
  -- add samples of the sets `M ∩ F`, then the closed covers of the tail beyond the new points
  let step : Set Y × Set (Set Y) → Set Y × Set (Set Y) := fun p =>
    let A' := p.1 ∪ samples (image2 (· ∩ ·) (N p.1) p.2)
    (A', p.2 ∪ 𝒞 (bound idx A'))
  let st : ℕ → Set Y × Set (Set Y) := fun n =>
    Nat.rec ((∅, {Set.univ}) : Set Y × Set (Set Y)) (fun _ p => step p) n
  have hst : ∀ n, st (n + 1) = step (st n) := fun _ => rfl
  have hinv : ∀ n, (st n).1.Countable ∧ (st n).2.Countable ∧ ∀ F ∈ (st n).2, IsClosed F := by
    intro n
    induction n with
    | zero =>
      refine ⟨countable_empty, countable_singleton _, fun F hF => ?_⟩
      rw [show F = Set.univ from hF]; exact isClosed_univ
    | succ n ih =>
      rw [hst]
      have hA' : ((st n).1 ∪ samples (image2 (· ∩ ·) (N (st n).1) (st n).2)).Countable :=
        ih.1.union (samples_countable (((h1 _ ih.1).2.2.2.1).image2 ih.2.1 _))
      exact ⟨hA', ih.2.1.union (h𝒞c _), fun F hF => hF.elim (ih.2.2 F) (h𝒞cl _ F)⟩
  set A : ℕ → Set Y := fun n => (st n).1
  set ℱ : ℕ → Set (Set Y) := fun n => (st n).2
  have hAs : ∀ n, samples (image2 (· ∩ ·) (N (A n)) (ℱ n)) ⊆ A (n + 1) := fun n => by
    simp only [A, hst]; exact subset_union_right
  have hℱs : ∀ n, 𝒞 (bound idx (A (n + 1))) ⊆ ℱ (n + 1) := fun n => by
    simp only [A, ℱ, hst]; exact subset_union_right
  have hAmono : Monotone A := monotone_nat_of_le_succ fun n => by
    simp only [A, hst]; exact subset_union_left
  have hℱmono : Monotone ℱ := monotone_nat_of_le_succ fun n => by
    simp only [ℱ, hst]; exact subset_union_left
  set Aω := ⋃ n, A n
  have hAωc : Aω.Countable := countable_iUnion fun n => (hinv n).1
  obtain ⟨-, hidem, hAr, -, hnet⟩ := h1 Aω hAωc
  have hN : N Aω = ⋃ n, N (A n) := h3 A hAmono fun n => (hinv n).1
  have hfix : ∀ x ∈ Aω, r Aω x = x := by
    intro x hx; obtain ⟨z, rfl⟩ := hAr hx; exact hidem z
  -- the retraction keeps every point in the closure of `Aω ∩ F`, for `F` a collected closed set
  have hkey : ∀ u k, ∀ F ∈ ℱ k, u ∈ F → r Aω u ∈ closure (Aω ∩ F) := by
    intro u k F hF hu
    refine mem_closure_iff.mpr fun W hW hrW => ?_
    obtain ⟨M, hM, huM, hMW⟩ := hnet u W hW hrW
    rw [hN] at hM
    obtain ⟨n, hn⟩ := mem_iUnion.mp hM
    have hMm : M ∈ N (A (max n k)) :=
      h2 _ _ (hinv n).1 (hinv _).1 (hAmono (le_max_left n k)) hn
    obtain ⟨s, hs, hsMF⟩ := exists_mem_samples (mem_image2_of_mem hMm
      (hℱmono (le_max_right n k) hF)) (show (M ∩ F).Nonempty from ⟨u, huM, hu⟩)
    have hsMF' : s ∈ M ∩ F := hsMF
    have hsA : s ∈ Aω := mem_iUnion.mpr ⟨max n k + 1, hAs _ hs⟩
    exact ⟨s, hfix s hsA ▸ hMW ⟨s, hsMF'.1, rfl⟩, hsA, hsMF'.2⟩
  set α := ⨆ n, bound idx (A (n + 1))
  have hα : ∀ n, bound idx (A (n + 1)) ≤ α := Ordinal.le_iSup (fun n => bound idx (A (n + 1)))
  have hAα : Aω ⊆ {y | idx y < α} := by
    intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact (lt_bound idx (hAmono n.le_succ hn)).trans_le (hα n)
  obtain ⟨y, hy⟩ := hcof Aω hAωc
  have hya : ∀ n, bound idx (A (n + 1)) ≤ idx y := fun n =>
    bound_le idx fun s hs => hy s (mem_iUnion.mpr ⟨n + 1, hs⟩)
  have hr : idx (r Aω y) < α := by
    have h0 : Set.univ ∈ ℱ 0 := rfl
    have := hkey y 0 Set.univ h0 trivial
    rw [inter_univ] at this
    exact closure_minimal hAα (hcl α) this
  refine absurd hr (not_lt.mpr (Ordinal.iSup_le fun n => ?_))
  have hyT : y ∈ ⋃₀ 𝒞 (bound idx (A (n + 1))) := by rw [h𝒞]; exact hya n
  obtain ⟨F, hF, hyF⟩ := hyT
  have hsub : F ⊆ {y | bound idx (A (n + 1)) ≤ idx y} := h𝒞 _ ▸ subset_sUnion_of_mem hF
  have hFc : IsClosed F := h𝒞cl _ F hF
  exact hsub (closure_minimal inter_subset_right hFc (hkey y (n + 1) F (hℱs n hF) hyF))

/-! ### Lemma C: no obstructions in subspaces gives separability -/

section LemmaC

variable {X : Type u} [TopologicalSpace X]

/-- A left-separated sequence of length `ω₁` inside a set `A` that is not in the closure of any
of its countable subsets. The subspace `Y` is indexed by `idx` with closed initial segments,
countable proper initial segments, and indices cofinal over countable subsets. -/
theorem exists_leftSeparated (A : Set X)
    (hA : ∀ S : Set X, S.Countable → S ⊆ A → ¬ A ⊆ closure S) :
    ∃ (Y : Set X) (idx : Y → Ordinal.{u}), Y ⊆ A ∧ (∀ α, IsClosed {y | idx y < α}) ∧
      (∀ S : Set Y, S.Countable → ∃ y, ∀ s ∈ S, idx s < idx y) ∧ (∀ y, idx y < ω₁) ∧
      ∀ β < ω₁, {y | idx y < β}.Countable := by
  classical
  obtain ⟨f, hf⟩ := exists_omega_one_seq (fun S x => x ∈ A ∧ x ∉ closure (S ∩ A)) fun S hS => by
    by_contra h
    push Not at h
    exact hA _ (hS.mono inter_subset_left) inter_subset_right h
  have hfA : ∀ β < ω₁, f β ∈ A := fun β hβ => (hf β hβ).1
  have hsep : ∀ β < ω₁, f β ∉ closure (f '' Iio β) := by
    intro β hβ h
    have hsub : f '' Iio β ⊆ f '' Iio β ∩ A := by
      rintro _ ⟨γ, hγ, rfl⟩; exact ⟨⟨γ, hγ, rfl⟩, hfA γ (hγ.trans hβ)⟩
    exact (hf β hβ).2 (closure_mono hsub h)
  have hne : ∀ γ β, γ < β → β < ω₁ → f γ ≠ f β := fun γ β hγ hβ h =>
    hsep β hβ (subset_closure ⟨γ, hγ, h⟩)
  have hinj : InjOn f (Iio ω₁) := by
    intro γ hγ β hβ h
    rcases lt_trichotomy γ β with hlt | heq | hgt
    · exact absurd h (hne γ β hlt hβ)
    · exact heq
    · exact absurd h.symm (hne β γ hgt hγ)
  set Y := f '' Iio ω₁
  let idx : Y → Ordinal.{u} := fun y => invFunOn f (Iio ω₁) y
  have hidx : ∀ y : Y, idx y < ω₁ ∧ f (idx y) = y := fun y =>
    ⟨invFunOn_mem y.property, invFunOn_eq y.property⟩
  have hidxf : ∀ β (hβ : β < ω₁), idx ⟨f β, β, hβ, rfl⟩ = β := fun β hβ =>
    hinj (hidx _).1 hβ (hidx _).2
  have hidxinj : Function.Injective idx := fun y z h =>
    Subtype.ext ((hidx y).2.symm.trans (h ▸ (hidx z).2))
  refine ⟨Y, idx, ?_, fun α => ?_, fun S hS => ?_, fun y => (hidx y).1, fun β hβ => ?_⟩
  · rintro _ ⟨β, hβ, rfl⟩; exact hfA β hβ
  · have : {y : Y | idx y < α} = Subtype.val ⁻¹' closure (f '' Iio α) := by
      ext y
      refine ⟨fun h => subset_closure ⟨idx y, h, (hidx y).2⟩, fun h => ?_⟩
      by_contra hα
      refine hsep (idx y) (hidx y).1 ?_
      rw [(hidx y).2]
      exact closure_mono (image_mono (Iio_subset_Iio (not_lt.mp hα))) h
    rw [this]; exact isClosed_closure.preimage continuous_subtypeVal
  · obtain ⟨β, hβ, hlt⟩ := exists_lt_omega_one_forall_lt (hS.image idx)
      (by rintro _ ⟨y, -, rfl⟩; exact (hidx y).1)
    exact ⟨⟨f β, β, hβ, rfl⟩, fun s hs => (hidxf β hβ).symm ▸ hlt _ (mem_image_of_mem _ hs)⟩
  · exact (Cardinal.countable_Iio_of_lt_omega_one hβ).preimage hidxinj

/-- If no subspace of `X` carries an `ω₁`-obstruction, every discrete subset of `X` is
countable. -/
theorem countable_of_discrete (hno : ∀ Y : Set X, ¬ Obstruction Y) {D : Set X}
    (hD : ∀ d ∈ D, ∃ U, IsOpen U ∧ d ∈ U ∧ U ∩ D ⊆ {d}) : D.Countable := by
  by_contra hDc
  obtain ⟨Y, idx, hYD, hcl, hcof, -, -⟩ := exists_leftSeparated D fun S hS hSD hDS => by
    refine hDc (hS.mono fun d hd => ?_)
    obtain ⟨U, hU, hdU, hUD⟩ := hD d hd
    obtain ⟨s, hsU, hsS⟩ := mem_closure_iff.mp (hDS hd) U hU hdU
    exact (show s = d from hUD ⟨hsU, hSD hsS⟩) ▸ hsS
  have : DiscreteTopology Y := discreteTopology_iff_isOpen_singleton.mpr fun y => by
    obtain ⟨U, hU, hyU, hUD⟩ := hD y (hYD y.property)
    convert hU.preimage continuous_subtypeVal
    ext z
    refine ⟨fun h => h ▸ hyU, fun h => Subtype.ext (hUD ⟨h, hYD z.property⟩)⟩
  refine hno Y ⟨idx, hcl, fun α =>
    ⟨{ {y | α ≤ idx y} }, countable_singleton _, ?_, sUnion_singleton _⟩, hcof⟩
  rintro F rfl; exact isClosed_discrete _

/-- **Lemma C.** A regular space none of whose subspaces carries an `ω₁`-obstruction is
separable. -/
theorem separableSpace_of_forall_not_obstruction [RegularSpace X]
    (hno : ∀ Y : Set X, ¬ Obstruction Y) : SeparableSpace X := by
  by_contra hsep
  obtain ⟨Y, idx, -, hcl, hcof, hω, hcnt⟩ := exists_leftSeparated (univ : Set X)
    fun S hS _ hSd => hsep ⟨S, hS, dense_iff_closure_eq.mpr (univ_subset_iff.mp hSd)⟩
  refine hno Y ⟨idx, hcl, fun α => ?_, hcof⟩
  set T := {y : Y | α ≤ idx y}
  have hT : IsOpen T := by simpa only [compl_ofPred, not_lt] using (hcl α).isOpen_compl
  have hK : ∀ t : Y, ∃ K : Set Y, t ∈ T → K ∈ 𝓝 t ∧ IsClosed K ∧ K ⊆ T := fun t => by
    by_cases ht : t ∈ T
    · obtain ⟨K, hK, hKc, hKT⟩ := exists_mem_nhds_isClosed_subset (hT.mem_nhds ht)
      exact ⟨K, fun _ => ⟨hK, hKc, hKT⟩⟩
    · exact ⟨∅, fun h => absurd h ht⟩
  choose K hK using hK
  -- by regularity and countable spread, countably many of the sets `K t` cover `T`
  suffices h : ∃ C : Set Y, C.Countable ∧ C ⊆ T ∧ T ⊆ ⋃ c ∈ C, K c by
    obtain ⟨C, hC, hCT, hTC⟩ := h
    refine ⟨K '' C, hC.image K, ?_, subset_antisymm ?_ ?_⟩
    · rintro _ ⟨c, hc, rfl⟩; exact (hK c (hCT hc)).2.1
    · rintro y ⟨_, ⟨c, hc, rfl⟩, hy⟩; exact (hK c (hCT hc)).2.2 hy
    · intro y hy
      obtain ⟨c, hc, hyc⟩ := mem_iUnion₂.mp (hTC hy)
      exact ⟨K c, ⟨c, hc, rfl⟩, hyc⟩
  by_contra H
  push Not at H
  obtain ⟨g, hg⟩ := exists_omega_one_seq
    (fun S z => z ∈ T ∧ (∀ w ∈ S, w ∈ T → z ∉ K w) ∧ ∀ w ∈ S, idx w < idx z) fun S hS => by
      obtain ⟨β, hβ, hlt⟩ := exists_lt_omega_one_forall_lt (hS.image idx)
        (by rintro _ ⟨y, -, rfl⟩; exact hω y)
      obtain ⟨z, hzT, hz⟩ := not_subset.mp (H ((S ∪ {y | idx y < β}) ∩ T)
        ((hS.union (hcnt β hβ)).mono inter_subset_left) inter_subset_right)
      simp only [mem_iUnion, not_exists] at hz
      have hβz : β ≤ idx z := by
        by_contra h
        exact hz z ⟨Or.inr (not_le.mp h), hzT⟩ (mem_of_mem_nhds (hK z hzT).1)
      exact ⟨z, hzT, fun w hw hwT => hz w ⟨Or.inl hw, hwT⟩,
        fun w hw => (hlt _ (mem_image_of_mem _ hw)).trans_le hβz⟩
  have hmono : ∀ η θ, η < θ → θ < ω₁ → idx (g η) < idx (g θ) := fun η θ h hθ =>
    (hg θ hθ).2.2 (g η) ⟨η, h, rfl⟩
  have hinj : InjOn (fun η => (g η : X)) (Iio ω₁) := by
    intro η hη θ hθ h
    rcases lt_trichotomy η θ with hlt | heq | hgt
    · exact absurd (Subtype.ext h ▸ hmono η θ hlt hθ) (lt_irrefl _)
    · exact heq
    · exact absurd (Subtype.ext h ▸ hmono θ η hgt hη) (lt_irrefl _)
  refine not_countable_Iio_omega_one ((mapsTo_image _ _).countable_of_injOn hinj
    (countable_of_discrete hno ?_))
  rintro _ ⟨η, hη, rfl⟩
  have hO : IsOpen (interior (K (g η)) ∩ {y | idx (g η) ≤ idx y}) :=
    isOpen_interior.inter (by simpa only [compl_ofPred, not_lt] using (hcl _).isOpen_compl)
  obtain ⟨U, hU, hUO⟩ := isOpen_induced_iff.mp hO
  have hgO : ∀ θ, g θ ∈ interior (K (g η)) ∩ {y | idx (g η) ≤ idx y} ↔ (g θ : X) ∈ U :=
    fun θ => by rw [← hUO]; rfl
  refine ⟨U, hU, (hgO η).mp ⟨mem_interior_iff_mem_nhds.mpr (hK _ (hg η hη).1).1,
    show idx (g η) ≤ idx (g η) from le_rfl⟩, ?_⟩
  rintro _ ⟨hxU, θ, hθ, rfl⟩
  obtain ⟨hθK, hθi⟩ := (hgO θ).mpr hxU
  rcases lt_trichotomy θ η with hlt | heq | hgt
  · exact absurd (hmono θ η hlt hη) (not_lt.mpr hθi)
  · exact heq ▸ rfl
  · exact absurd (interior_subset hθK) ((hg θ hθ).2.1 (g η) ⟨η, hgt, rfl⟩ (hg η hη).1)

/-- A space whose copy `univ` has a countable network has a countable network. -/
theorem hasCountableNetwork_of_univ (h : HasCountableNetwork (univ : Set X)) :
    HasCountableNetwork X := by
  obtain ⟨N, hN, hnet⟩ := h
  refine ⟨image Subtype.val '' N, hN.image _, fun U hU x hx => ?_⟩
  obtain ⟨M, hM, hxM, hMU⟩ := hnet _ (hU.preimage continuous_subtypeVal) ⟨x, trivial⟩ hx
  exact ⟨_, mem_image_of_mem _ hM, ⟨_, hxM, rfl⟩, image_subset_iff.mpr hMU⟩

end LemmaC

end TopologyByExample.OpenProblems.Solutions.HereditarilyMonotone

end
end _Consolidated_001

-- Source: TbeOp0316/Perfect.lean
section _Consolidated_002

/-!
# Perfect maps from Lindelöf spaces

A Lindelöf Čech-complete space admits a perfect surjection onto a subspace of
the Hilbert cube. Separate the space from each closed piece of its Čech remainder
using countably many continuous functions. Every fiber of the resulting compact
map that meets the space is contained in it. The square is Lindelöf as well,
since products of proper maps are proper.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

open Set Topology TopologicalSpace QagtPartQ2

private theorem lindelof_of_proper {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [LindelofSpace Y] {p : X → Y} (hp : IsProperMap p) : LindelofSpace X := by
  classical
  refine isLindelof_univ_iff.mp (isLindelof_iff_countable_subcover.mpr ?_)
  intro ι U ho hc
  choose F hF using fun y : Y ↦
    (hp.isCompact_preimage (isCompact_singleton (x := y))).elim_finite_subcover
      U ho ((subset_univ _).trans hc)
  let V (y : Y) := (p '' (⋃ i ∈ F y, U i)ᶜ)ᶜ
  have hv (y) : IsOpen (V y) := (hp.isClosedMap _
    (isOpen_biUnion fun i _ ↦ ho i).isClosed_compl).isOpen_compl
  have he : univ ⊆ ⋃ y, V y := by
    refine fun y _ ↦ mem_iUnion.mpr ⟨y, ?_⟩
    rintro ⟨x, hx, hxy⟩
    exact hx (hF y hxy)
  obtain ⟨S, hs, h⟩ := isLindelof_univ.elim_countable_subcover V hv he
  refine ⟨⋃ y ∈ S, (F y : Set ι), hs.biUnion fun y _ ↦ (F y).countable_toSet, ?_⟩
  intro x _
  obtain ⟨y, hys, hy⟩ := mem_iUnion₂.mp (h (mem_univ (p x)))
  have hx : x ∈ ⋃ i ∈ F y, U i := by
    by_contra hn
    exact hy ⟨x, hn, rfl⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨y, hys, hi⟩, hxi⟩

private theorem to_range {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {p : X → Y} (hp : Continuous p)
    (hc : ∀ S : Set X, IsClosed S → ∃ T : Set Y, IsClosed T ∧
      ∀ x : X, p x ∈ T ↔ p x ∈ p '' S)
    (hk : ∀ y, IsCompact (p ⁻¹' {y})) : IsPerfectMap (rangeFactorization p) := by
  refine ⟨hp.subtype_mk _, fun S hS ↦ ?_, ?_, fun y ↦ ?_⟩
  · obtain ⟨T, hT, h⟩ := hc S hS
    convert hT.preimage (continuous_subtypeVal (p := fun x ↦ x ∈ range p)) using 1
    ext ⟨_, x, rfl⟩
    rw [mem_preimage, h x]
    exact ⟨fun ⟨z, hz, he⟩ ↦ ⟨z, hz, congrArg Subtype.val he⟩,
      fun ⟨z, hz, he⟩ ↦ ⟨z, hz, Subtype.ext he⟩⟩
  · rintro ⟨_, x, rfl⟩
    exact ⟨x, rfl⟩
  · convert hk y.val using 1
    exact Set.ext fun _ ↦ Subtype.ext_iff

/-- A perfect metric image of a Lindelöf space can be taken inside the Hilbert cube.
The corresponding perfect map on squares gives the Lindelöf condition there. -/
public theorem map_of_pspace {G : Type} [TopologicalSpace G] [LindelofSpace G]
    (h : IsParacompactPSpace G) :
    ∃ p : G → (ℕ → unitInterval), Continuous p ∧ IsClosedMap (rangeFactorization p) ∧
      (∀ y, IsCompact (p ⁻¹' {y})) ∧ LindelofSpace (G × G) := by
  obtain ⟨_, M, t, f, hm, hf, hc, hs, hk⟩ := h
  have : LindelofSpace M := isLindelof_univ_iff.mp (by
    simpa only [image_univ, hs.range_eq] using isLindelof_univ.image hf)
  let _ := metrizableSpaceMetric M
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := M)
  have hp : IsProperMap f :=
    isProperMap_iff_isClosedMap_and_compact_fibers.mpr ⟨hf, hc, hk⟩
  have compact (y) : IsCompact ((e ∘ f) ⁻¹' {y}) := by
    by_cases hy : y ∈ range e
    · obtain ⟨z, rfl⟩ := hy
      convert hk z using 1
      exact Set.ext fun x ↦ he.injective.eq_iff
    · have ht : (e ∘ f) ⁻¹' {y} = ∅ :=
        eq_empty_of_forall_notMem fun x hx ↦ hy ⟨f x, hx⟩
      rw [ht]
      exact isCompact_empty
  refine ⟨e ∘ f, he.continuous.comp hf,
    (to_range (he.continuous.comp hf) ?_ compact).2.1, compact,
    lindelof_of_proper (hp.prodMap hp)⟩
  intro S hS
  obtain ⟨T, hT, heT⟩ := he.isInducing.isClosed_iff.mp (hc _ hS)
  refine ⟨T, hT, fun x ↦ ?_⟩
  rw [image_comp, Function.comp_apply, he.injective.mem_set_image]
  exact show f x ∈ e ⁻¹' T ↔ f x ∈ f '' S by rw [heT]

/-- Realize Čech completeness by a countable family of functions such that no
fiber meets both the space and its remainder. -/
private theorem separate_remainder {G : Type} [TopologicalSpace G] [LindelofSpace G]
    (h : IsCechComplete G) :
    ∃ f : StoneCech G → ℕ → unitInterval, Continuous f ∧
      ∀ x : G, ∀ z, f z = f (stoneCechUnit x) → z ∈ range stoneCechUnit := by
  classical
  obtain ⟨_, h⟩ := h
  obtain ⟨O, ho, he⟩ := h.eq_iInter_nat
  let e : G → StoneCech G := stoneCechUnit
  have hx (n : ℕ) (x : G) : e x ∈ O n :=
    mem_iInter.mp (he ▸ (mem_range_self x : e x ∈ range e)) n
  choose u hu hz hone using fun n x ↦
    CompletelyRegularSpace.completely_regular (e x) _ (ho n).isClosed_compl
      (not_not.mpr (hx n x))
  let V (n : ℕ) (x : G) := {y : G | u n x (e y) ≠ 1}
  have hv (n x) : IsOpen (V n x) :=
    isOpen_ne_fun ((hu n x).comp continuous_stoneCechUnit) continuous_const
  have hc (n) : univ ⊆ ⋃ x, V n x :=
    fun x _ ↦ mem_iUnion.mpr ⟨x, show u n x (e x) ≠ 1 by rw [hz]; exact zero_ne_one⟩
  choose S hs hS using fun n ↦ isLindelof_univ.elim_countable_subcover (V n) (hv n) (hc n)
  let D := insert (0 : C(StoneCech G, unitInterval))
    (⋃ n : ℕ, (fun x ↦ (⟨u n x, hu n x⟩ : C(StoneCech G, unitInterval))) '' S n)
  have hd : D.Countable := (countable_iUnion fun n ↦ (hs n).image _).insert _
  obtain ⟨a, ha⟩ := hd.exists_eq_range (insert_nonempty _ _)
  refine ⟨fun z i ↦ a i z, continuous_pi fun i ↦ (a i).continuous, fun x z h ↦ ?_⟩
  rw [he]
  refine mem_iInter.mpr fun n ↦ ?_
  obtain ⟨y, hy, hne⟩ := mem_iUnion₂.mp (hS n (mem_univ x))
  have hm : (⟨u n y, hu n y⟩ : C(StoneCech G, unitInterval)) ∈ D :=
    Or.inr (mem_iUnion.mpr ⟨n, mem_image_of_mem _ hy⟩)
  obtain ⟨i, hi⟩ := ha ▸ hm
  have heq : a i z = a i (e x) := congrFun h i
  rw [hi] at heq
  by_contra hn
  exact hne (heq.symm.trans (hone n y hn))

/-- A Čech-complete Lindelöf space has a perfect map onto a subspace of the
Hilbert cube, and its square is Lindelöf. -/
public theorem map_of_cech {G : Type} [TopologicalSpace G] [LindelofSpace G]
    (h : IsCechComplete G) :
    ∃ p : G → (ℕ → unitInterval), Continuous p ∧ IsClosedMap (rangeFactorization p) ∧
      (∀ y, IsCompact (p ⁻¹' {y})) ∧ LindelofSpace (G × G) := by
  obtain ⟨f, hf, he⟩ := separate_remainder h
  have hG := h.1
  let e : G → StoneCech G := stoneCechUnit
  let p := f ∘ e
  have hp : Continuous p := hf.comp continuous_stoneCechUnit
  have hk (y) : IsCompact (p ⁻¹' {y}) := by
    by_cases hy : y ∈ range p
    · obtain ⟨x, rfl⟩ := hy
      exact isEmbedding_stoneCechUnit.isInducing.isCompact_preimage'
        (isClosed_singleton.preimage hf).isCompact (fun z hz ↦ he x z hz)
    · have ht : p ⁻¹' {y} = ∅ := eq_empty_of_forall_notMem fun x hx ↦ hy ⟨x, hx⟩
      rw [ht]
      exact isCompact_empty
  have hpr : IsPerfectMap (rangeFactorization p) := by
    refine to_range hp ?_ hk
    intro S hS
    obtain ⟨T, hT, hTS⟩ := isEmbedding_stoneCechUnit.isInducing.isClosed_iff.mp hS
    refine ⟨f '' T, hf.isClosedMap _ hT, fun x ↦ ⟨?_, ?_⟩⟩
    · rintro ⟨z, hz, hez⟩
      obtain ⟨y, rfl⟩ := he x z hez
      exact ⟨y, hTS ▸ (show y ∈ e ⁻¹' T from hz), hez⟩
    · rintro ⟨y, hy, hey⟩
      rw [← hTS] at hy
      exact ⟨e y, hy, hey⟩
  exact map_of_pspace ⟨hG, range p, inferInstance, rangeFactorization p, inferInstance, hpr⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0316

end _Consolidated_002

-- Source: TbeOp0545.lean
section _Consolidated_003

/-!
# TBE-OP-0545: A compact Hausdorff space whose denumerable uniform box power is not normal

This file disproves `QagtPartQ2.NyikosWilliamsCompactUniformBoxPowerNormal` (Williams 2001;
Nyikos, *Proximal and semi-proximal spaces*, Q&A in General Topology 32(2) (2014), Problem 1,
p. 80) in ZFC.

## Proof overview

Let `Ω := TopologyByExample.OmegaOne` (the first uncountable ordinal `ω₁` as a `Type 0` type)
and let `X := Ω → Bool` carry the product uniformity of the discrete uniformity on `Bool`.
Then `X` is a compact Hausdorff uniform space (with its unique compatible uniformity).

Under the uniform box power topology `uniformBoxPowerTopology X` on `ℕ → X`, a set `S` is open
if and only if every `x ∈ S` admits a finite `F : Finset Ω` such that every `y : ℕ → X`
agreeing with `x` on `F` at all `n : ℕ` lies in `S`. Consequently, the map
`emb : (Ω → ℕ) → (ℕ → X)` given by `emb f n α := decide (n = f α)` is a closed topological
embedding of the Tychonoff product `ℕ^{ω₁}` into `(ℕ → X, uniformBoxPowerTopology X)`.

We pull back A. H. Stone's (1948) non-separable disjoint closed sets `H₀, H₁ ⊆ ℕ^{ω₁}`—where
`H_b` consists of functions taking every value `n ≠ b` at most once—along `emb` to disjoint
closed subsets `emb '' H₀` and `emb '' H₁` of `(ℕ → X, uniformBoxPowerTopology X)` and prove
by countable recursion that they admit no disjoint open neighborhoods.

## Main result

* `disproved`: `¬ NyikosWilliamsCompactUniformBoxPowerNormal`.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0545

open Filter Set Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.QagtPartQ2

/-- Discrete uniformity on `Bool`, inducing the discrete topology. -/
private abbrev boolDiscUnif : UniformSpace Bool := ⊥

/-- The Cantor cube `2^{ω₁}` as a `Type 0` uniform space with the product uniformity. -/
private abbrev CantorCube : Type := OmegaOne → Bool

@[instance_reducible]
private def cantorCubeUnif : UniformSpace CantorCube :=
  @Pi.uniformSpace OmegaOne (fun _ => Bool) (fun _ => boolDiscUnif)

private lemma cantorCube_compact :
    @CompactSpace CantorCube cantorCubeUnif.toTopologicalSpace := by
  let _ : UniformSpace Bool := boolDiscUnif
  have _ : DiscreteTopology Bool := ⟨rfl⟩
  exact Pi.compactSpace

private lemma cantorCube_t2 :
    @T2Space CantorCube cantorCubeUnif.toTopologicalSpace := by
  let _ : UniformSpace Bool := boolDiscUnif
  have _ : DiscreteTopology Bool := ⟨rfl⟩
  exact Pi.t2Space

/-- Finite-coordinate entourage on `CantorCube`. -/
private def coordEnt (F : Finset OmegaOne) : Set (CantorCube × CantorCube) :=
  {p | ∀ α ∈ F, p.1 α = p.2 α}

private lemma uniformity_cantorCube_eq :
    @uniformity CantorCube cantorCubeUnif =
      ⨅ α : OmegaOne,
        comap (fun p : CantorCube × CantorCube => (p.1 α, p.2 α))
          (𝓟 {q : Bool × Bool | q.1 = q.2}) := by
  exact @Pi.uniformity OmegaOne (fun _ => Bool) (fun _ => boolDiscUnif)

private lemma coordEnt_mem_uniformity (F : Finset OmegaOne) :
    coordEnt F ∈ @uniformity CantorCube cantorCubeUnif := by
  rw [uniformity_cantorCube_eq]
  rw [show coordEnt F = ⋂ α ∈ (F : Set OmegaOne),
      (fun p : CantorCube × CantorCube => (p.1 α, p.2 α)) ⁻¹' {q : Bool × Bool | q.1 = q.2} by
    ext ⟨u, v⟩
    simp only [coordEnt, mem_ofPred_eq, SetLike.mem_coe, preimage_ofPred_eq, mem_iInter]]
  exact (biInter_mem F.finite_toSet).2 fun α _ =>
    mem_iInf_of_mem α (preimage_mem_comap (mem_principal_self _))

private lemma exists_coordEnt_of_mem_uniformity {D : Set (CantorCube × CantorCube)}
    (hD : D ∈ @uniformity CantorCube cantorCubeUnif) :
    ∃ F : Finset OmegaOne, coordEnt F ⊆ D := by
  rw [uniformity_cantorCube_eq, mem_iInf] at hD
  rcases hD with ⟨I, hIfin, V, hV, hsub⟩
  refine ⟨hIfin.toFinset, fun p hp => ?_⟩
  rw [hsub, mem_iInter]
  intro ⟨α, hα⟩
  have hVα := hV ⟨α, hα⟩
  rw [mem_comap] at hVα
  rcases hVα with ⟨W, hW, hWsub⟩
  rw [mem_principal] at hW
  exact hWsub (hW (hp α (hIfin.mem_toFinset.2 hα)))

/-- Generating family for `uniformBoxPowerTopology CantorCube`. -/
private def uboxGen : Set (Set (ℕ → CantorCube)) :=
  {S | ∀ x ∈ S, ∃ D ∈ @uniformity CantorCube cantorCubeUnif,
    ∀ y : ℕ → CantorCube, (∀ n : ℕ, (x n, y n) ∈ D) → y ∈ S}

private lemma isOpen_ubox_iff {S : Set (ℕ → CantorCube)} :
    @IsOpen (ℕ → CantorCube) (@uniformBoxPowerTopology CantorCube cantorCubeUnif) S ↔
      S ∈ uboxGen := by
  constructor
  · intro hS
    induction hS with
    | basic T hT => exact hT
    | univ =>
      intro x _
      exact ⟨univ, @univ_mem _ (@uniformity CantorCube cantorCubeUnif), fun _ _ => trivial⟩
    | inter T₁ T₂ _ _ ih₁ ih₂ =>
      intro x ⟨hx₁, hx₂⟩
      rcases ih₁ x hx₁ with ⟨D₁, hD₁, h₁⟩
      rcases ih₂ x hx₂ with ⟨D₂, hD₂, h₂⟩
      exact ⟨D₁ ∩ D₂, @inter_mem _ (@uniformity CantorCube cantorCubeUnif) _ _ hD₁ hD₂,
        fun y hy => ⟨h₁ y fun n => (hy n).1, h₂ y fun n => (hy n).2⟩⟩
    | sUnion 𝒮 _ ih =>
      intro x ⟨T, hT, hxT⟩
      rcases ih T hT x hxT with ⟨D, hD, h⟩
      exact ⟨D, hD, fun y hy => ⟨T, hT, h y hy⟩⟩
  · intro hS
    exact GenerateOpen.basic S hS

/-- Closed embedding `ℕ^{ω₁} ↪ (ℕ → CantorCube)`. -/
private def emb (f : OmegaOne → ℕ) : ℕ → CantorCube :=
  fun n α => decide (n = f α)

private lemma emb_injective : Function.Injective emb := by
  intro f g hfg
  funext α
  have h := congrFun (congrFun hfg (f α)) α
  simpa only [emb, decide_true, true_eq_decide_iff] using h

private lemma exists_finset_of_isOpen_mem_emb {U : Set (ℕ → CantorCube)}
    (hU : @IsOpen (ℕ → CantorCube) (@uniformBoxPowerTopology CantorCube cantorCubeUnif) U)
    {f : OmegaOne → ℕ} (hf : emb f ∈ U) :
    ∃ F : Finset OmegaOne, ∀ g : OmegaOne → ℕ, (∀ α ∈ F, g α = f α) → emb g ∈ U := by
  rcases isOpen_ubox_iff.1 hU (emb f) hf with ⟨D, hD, hDU⟩
  rcases exists_coordEnt_of_mem_uniformity hD with ⟨F, hFD⟩
  refine ⟨F, fun g hg => hDU (emb g) fun n => hFD ?_⟩
  intro α hα
  simp only [emb, hg α hα]

/-- A. H. Stone's closed sets `H₀` and `H₁` in `ℕ^{ω₁}`: every value other than `b` appears at
most once. -/
private def stoneSet (b : ℕ) : Set (OmegaOne → ℕ) :=
  {f | ∀ n : ℕ, n ≠ b → ∀ α₁ α₂ : OmegaOne, f α₁ = n → f α₂ = n → α₁ = α₂}

private lemma isClosed_image_stoneSet (b : ℕ) :
    @IsClosed (ℕ → CantorCube) (@uniformBoxPowerTopology CantorCube cantorCubeUnif)
      (emb '' stoneSet b) := by
  let _ : TopologicalSpace (ℕ → CantorCube) := @uniformBoxPowerTopology CantorCube cantorCubeUnif
  rw [← isOpen_compl_iff]
  apply isOpen_ubox_iff.2
  intro x hx
  by_cases hrep : ∀ α : OmegaOne, ∃ k : ℕ, ∀ n : ℕ, x n α = decide (n = k)
  · choose f hf using hrep
    have hxf : x = emb f := by
      funext n α
      exact hf α n
    have hnot : f ∉ stoneSet b := fun hfmem => hx ⟨f, hfmem, hxf.symm⟩
    simp only [stoneSet, mem_ofPred_eq, not_forall] at hnot
    rcases hnot with ⟨k, hkb, α₁, α₂, h₁, h₂, hne⟩
    refine ⟨coordEnt {α₁, α₂}, coordEnt_mem_uniformity _, fun y hy => ?_⟩
    rintro ⟨g, hg, rfl⟩
    have hg₁ : g α₁ = k := by
      have h := hy k α₁ (by simp only [Finset.mem_insert, Finset.mem_singleton, true_or])
      rw [hxf] at h
      have h' : k = g α₁ := by simpa only [emb, h₁, decide_true, true_eq_decide_iff] using h
      exact h'.symm
    have hg₂ : g α₂ = k := by
      have h := hy k α₂ (by simp only [Finset.mem_insert, Finset.mem_singleton, or_true])
      rw [hxf] at h
      have h' : k = g α₂ := by simpa only [emb, h₂, decide_true, true_eq_decide_iff] using h
      exact h'.symm
    exact hne (hg k hkb α₁ α₂ hg₁ hg₂)
  · push Not at hrep
    rcases hrep with ⟨α, hα⟩
    refine ⟨coordEnt {α}, coordEnt_mem_uniformity _, fun y hy => ?_⟩
    rintro ⟨g, _, rfl⟩
    rcases hα (g α) with ⟨n, hn⟩
    exact hn (hy n α (by simp only [Finset.mem_singleton]))

private lemma disjoint_image_stoneSets :
    Disjoint (emb '' stoneSet 0) (emb '' stoneSet 1) := by
  rw [Set.disjoint_left]
  rintro _ ⟨f, hf₀, rfl⟩ ⟨g, hg₁, hfg⟩
  have hfeq : g = f := emb_injective hfg
  subst hfeq
  have hinj : Function.Injective g := by
    intro α₁ α₂ h
    by_cases h0 : g α₁ = 0
    · exact hg₁ 0 (by decide) α₁ α₂ h0 (h.symm.trans h0)
    · exact hf₀ (g α₁) h0 α₁ α₂ rfl h.symm
  exact not_countable_univ (Set.countable_univ_iff.2 (Function.Injective.countable hinj))

/-- State of Stone's countable recursion: a finite domain `F` and an injection `val : Ω → ℕ` on `F`
taking values `≥ 2`. -/
private structure RecState where
  F : Finset OmegaOne
  val : OmegaOne → ℕ
  ge_two : ∀ α ∈ F, 2 ≤ val α
  inj : Set.InjOn val F

private lemma extend_recState (st : RecState) (E : Finset OmegaOne) :
    ∃ st' : RecState,
      st'.F = st.F ∪ E ∧
      (∀ α ∈ st.F, st'.val α = st.val α) := by
  classical
  let D : Finset OmegaOne := E \ st.F
  let M : ℕ := max 2 ((st.F.image st.val).sup id + 1)
  let e := Fintype.equivFin ↥D
  let val' : OmegaOne → ℕ := fun α =>
    if hα : α ∈ st.F then st.val α
    else if hD : α ∈ D then M + (e ⟨α, hD⟩).val
    else 0
  have hge : ∀ α ∈ st.F ∪ E, 2 ≤ val' α := by
    intro α hα
    by_cases h1 : α ∈ st.F
    · simp only [val', h1, ↓reduceDIte]
      exact st.ge_two α h1
    · have hD : α ∈ D := Finset.mem_sdiff.2 ⟨(Finset.mem_union.1 hα).resolve_left h1, h1⟩
      simp only [val', h1, hD, ↓reduceDIte]
      omega
  have hltM : ∀ α ∈ st.F, st.val α < M := by
    intro α hα
    have hle : st.val α ≤ (st.F.image st.val).sup id :=
      Finset.le_sup (f := id) (Finset.mem_image_of_mem st.val hα)
    omega
  have hinj : Set.InjOn val' (st.F ∪ E : Finset OmegaOne) := by
    intro α₁ hα₁ α₂ hα₂ heq
    by_cases h1 : α₁ ∈ st.F <;> by_cases h2 : α₂ ∈ st.F
    · simp only [val', h1, h2, ↓reduceDIte] at heq
      exact st.inj h1 h2 heq
    · have hD₂ : α₂ ∈ D := Finset.mem_sdiff.2 ⟨(Finset.mem_union.1 hα₂).resolve_left h2, h2⟩
      simp only [val', h1, h2, hD₂, ↓reduceDIte] at heq
      have := hltM α₁ h1
      omega
    · have hD₁ : α₁ ∈ D := Finset.mem_sdiff.2 ⟨(Finset.mem_union.1 hα₁).resolve_left h1, h1⟩
      simp only [val', h1, hD₁, h2, ↓reduceDIte] at heq
      have := hltM α₂ h2
      omega
    · have hD₁ : α₁ ∈ D := Finset.mem_sdiff.2 ⟨(Finset.mem_union.1 hα₁).resolve_left h1, h1⟩
      have hD₂ : α₂ ∈ D := Finset.mem_sdiff.2 ⟨(Finset.mem_union.1 hα₂).resolve_left h2, h2⟩
      simp only [val', h1, hD₁, h2, hD₂, ↓reduceDIte] at heq
      have hfin : e ⟨α₁, hD₁⟩ = e ⟨α₂, hD₂⟩ := Fin.ext (Nat.add_left_cancel heq)
      exact congrArg Subtype.val (e.injective hfin)
  exact ⟨⟨st.F ∪ E, val', hge, hinj⟩, rfl, fun α hα => by simp [val', hα]⟩

private lemma not_normal_ubox_cantorCube :
    ¬ @NormalSpace (ℕ → CantorCube) (@uniformBoxPowerTopology CantorCube cantorCubeUnif) := by
  let _ : TopologicalSpace (ℕ → CantorCube) := @uniformBoxPowerTopology CantorCube cantorCubeUnif
  intro hNorm
  obtain ⟨U, V, hU, hV, hH₀U, hH₁V, hUV⟩ :=
    normal_separation (isClosed_image_stoneSet 0) (isClosed_image_stoneSet 1)
      disjoint_image_stoneSets
  have hstep : ∀ st : RecState, ∃ (E : Finset OmegaOne) (st' : RecState),
      (∀ g : OmegaOne → ℕ,
        (∀ α ∈ E, g α = if α ∈ st.F then st.val α else 0) → emb g ∈ U) ∧
      st'.F = st.F ∪ E ∧
      (∀ α ∈ st.F, st'.val α = st.val α) := by
    intro st
    classical
    let x : OmegaOne → ℕ := fun α => if α ∈ st.F then st.val α else 0
    have hx : x ∈ stoneSet 0 := by
      intro n hn α₁ α₂ h₁ h₂
      have hα₁ : α₁ ∈ st.F := by
        by_contra hc
        simp only [hc, ↓reduceIte, x] at h₁
        exact hn h₁.symm
      have hα₂ : α₂ ∈ st.F := by
        by_contra hc
        simp only [hc, ↓reduceIte, x] at h₂
        exact hn h₂.symm
      simp only [x, hα₁, hα₂, ↓reduceIte] at h₁ h₂
      exact st.inj hα₁ hα₂ (h₁.trans h₂.symm)
    obtain ⟨E, hEU⟩ := exists_finset_of_isOpen_mem_emb hU (hH₀U ⟨x, hx, rfl⟩)
    obtain ⟨st', hF', hval'⟩ := extend_recState st E
    exact ⟨E, st', hEU, hF', hval'⟩
  choose stepE stepSt hstepU hstepF hstepVal using hstep
  let st : ℕ → RecState := Nat.rec
    ⟨∅, fun _ => 0, fun _ h => False.elim (Finset.notMem_empty _ h),
      fun _ h => False.elim (Finset.notMem_empty _ h)⟩
    (fun _ prev => stepSt prev)
  have hF_mono : ∀ {m n : ℕ}, m ≤ n → (st m).F ⊆ (st n).F := by
    intro m n hmn
    induction hmn with
    | refl => exact Finset.Subset.refl _
    | step _ ih =>
      refine Finset.Subset.trans ih ?_
      change (st _).F ⊆ (stepSt (st _)).F
      rw [hstepF]
      exact Finset.subset_union_left
  have hval_coh : ∀ {m n : ℕ}, m ≤ n → ∀ α ∈ (st m).F, (st n).val α = (st m).val α := by
    intro m n hmn
    induction hmn with
    | refl => intro _ _; rfl
    | step hle ih =>
      intro α hα
      have hα' : α ∈ (st _).F := hF_mono hle hα
      exact (hstepVal (st _) α hα').trans (ih α hα)
  classical
  let y : OmegaOne → ℕ := fun α =>
    if h : ∃ k : ℕ, α ∈ (st k).F then (st (Nat.find h)).val α else 1
  have hy_eq : ∀ k : ℕ, ∀ α ∈ (st k).F, y α = (st k).val α := by
    intro k α hα
    have hex : ∃ m : ℕ, α ∈ (st m).F := ⟨k, hα⟩
    simp only [y, hex, ↓reduceDIte]
    have hle : Nat.find hex ≤ k := Nat.find_min' hex hα
    exact (hval_coh hle α (Nat.find_spec hex)).symm
  have hy : y ∈ stoneSet 1 := by
    intro n hn α₁ α₂ h₁ h₂
    have hex₁ : ∃ k : ℕ, α₁ ∈ (st k).F := by
      by_contra hc
      simp only [y, hc, ↓reduceDIte] at h₁
      exact hn h₁.symm
    have hex₂ : ∃ k : ℕ, α₂ ∈ (st k).F := by
      by_contra hc
      simp only [y, hc, ↓reduceDIte] at h₂
      exact hn h₂.symm
    rcases hex₁ with ⟨k₁, hk₁⟩
    rcases hex₂ with ⟨k₂, hk₂⟩
    let k := max k₁ k₂
    have hmem₁ : α₁ ∈ (st k).F := hF_mono (le_max_left _ _) hk₁
    have hmem₂ : α₂ ∈ (st k).F := hF_mono (le_max_right _ _) hk₂
    rw [hy_eq k α₁ hmem₁] at h₁
    rw [hy_eq k α₂ hmem₂] at h₂
    exact (st k).inj hmem₁ hmem₂ (h₁.trans h₂.symm)
  obtain ⟨B, hBV⟩ := exists_finset_of_isOpen_mem_emb hV (hH₁V ⟨y, hy, rfl⟩)
  let idx : OmegaOne → ℕ := fun α =>
    if h : ∃ m : ℕ, α ∈ (st m).F then Nat.find h else 0
  let k : ℕ := B.sup idx
  have hBk : ∀ α ∈ B, (∃ m : ℕ, α ∈ (st m).F) → α ∈ (st k).F := by
    intro α hα hex
    have hle : Nat.find hex ≤ k := by
      have : idx α ≤ k := Finset.le_sup (f := idx) hα
      simpa [idx, hex] using this
    exact hF_mono hle (Nat.find_spec hex)
  let E : Finset OmegaOne := stepE (st k)
  let xk : OmegaOne → ℕ := fun α => if α ∈ (st k).F then (st k).val α else 0
  let g : OmegaOne → ℕ := fun α => if α ∈ E then xk α else y α
  have hgU : emb g ∈ U :=
    hstepU (st k) g fun α hα => by
      have hαE : α ∈ E := hα
      simp only [hαE, ↓reduceIte, g, xk]
  have hgV : emb g ∈ V := by
    apply hBV g
    intro α hα
    by_cases hE : α ∈ E
    · have hmemF : α ∈ (st (k + 1)).F := by
        change α ∈ (stepSt (st k)).F
        rw [hstepF]
        exact Finset.mem_union_right _ hE
      have hmemFk : α ∈ (st k).F := hBk α hα ⟨k + 1, hmemF⟩
      simp only [g, hE, ↓reduceIte, xk, hmemFk]
      exact (hy_eq k α hmemFk).symm
    · simp only [hE, ↓reduceIte, g]
  exact Set.disjoint_left.1 hUV hgU hgV

/-- **Disproof of TBE-OP-0545 (`NyikosWilliamsCompactUniformBoxPowerNormal`)**:
the denumerable uniform box power of the compact Hausdorff Cantor cube `2^{ω₁}` is not normal. -/
theorem disproved : ¬ NyikosWilliamsCompactUniformBoxPowerNormal := by
  intro h
  have hNorm := @h CantorCube cantorCubeUnif cantorCube_compact cantorCube_t2
  exact not_normal_ubox_cantorCube hNorm

end TopologyByExample.OpenProblems.Solutions.TbeOp0545

end
end _Consolidated_003

-- Source: TbeOp0750.lean
section _Consolidated_004

/-!
# A countable product with Fréchet–Urysohn finite subproducts (TBE-OP-0750)

For Problem 18 of P. Nyikos, *Proximal and semi-proximal spaces*, take the sequential fan
at index zero and discrete two-point spaces at every other index. Lucas Wiman reported
this example in
[issue #46](https://github.com/DRMacIver/topology-by-example/issues/46#issuecomment-7533345659)
and noted an earlier
[Lean proof](https://github.com/DRMacIver/topology-by-example/issues/46#issuecomment-7533800291).
The formalization here was written independently.

Mark each point on spine `m` by setting the `(m + 1)`-st coordinate to true and all other
binary coordinates to false. The vertex with all bits false lies in the closure of these
marked points. A convergent sequence in the fan meets only finitely many spines, so the
marks prevent a sequence of these points from converging to that vertex in the product.

The fan is noncompact since it meets infinitely many spines. This leaves the compact
family question TBE-OP-4953 and the compact power question TBE-OP-4954 untouched.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0750

open SequentialFan

/-- The slices over a discrete second factor are open copies of the first factor. -/
private theorem frechet_prod_discrete (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    [FrechetUrysohnSpace X] [DiscreteTopology Y] : FrechetUrysohnSpace (X × Y) := by
  refine ⟨fun s ⟨x, y⟩ h ↦ ?_⟩
  have hx : x ∈ closure {z : X | (z, y) ∈ s} := by
    refine mem_closure_iff.2 fun U hU hxu ↦ ?_
    obtain ⟨⟨z, w⟩, ⟨hz, hw⟩, hzw⟩ :=
      mem_closure_iff.1 h _ (hU.prod (isOpen_discrete {y})) ⟨hxu, rfl⟩
    have : w = y := hw
    subst w
    exact ⟨z, hz, hzw⟩
  obtain ⟨u, hu, hlim⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hx
  exact ⟨fun n ↦ (u n, y), hu, hlim.prodMk_nhds tendsto_const_nhds⟩

/-- Only the factor at zero is a fan. -/
private def Factor : ℕ → Type
  | 0 => SequentialFan
  | _ + 1 => Bool

/-- The fan topology at zero and the discrete topology elsewhere. -/
private instance factorTopology : (i : ℕ) → TopologicalSpace (Factor i)
  | 0 => inferInstanceAs (TopologicalSpace SequentialFan)
  | _ + 1 => inferInstanceAs (TopologicalSpace Bool)

/-- Each positive index contributes a discrete factor. -/
private theorem discrete_factor {i : ℕ} (hi : i ≠ 0) : DiscreteTopology (Factor i) := by
  cases i with
  | zero => exact False.elim (hi rfl)
  | succ i => exact inferInstanceAs (DiscreteTopology Bool)

/-- A finite subproduct is discrete or splits as a fan times a discrete space. -/
private theorem frechet_finite (F : Finset ℕ) :
    FrechetUrysohnSpace (∀ i : F, Factor i.val) := by
  by_cases h : 0 ∈ F
  · let j : F := ⟨0, h⟩
    let : ∀ i : {i : F // i ≠ j}, DiscreteTopology (Factor i.val.val) :=
      fun i ↦ discrete_factor (fun he ↦ i.property (Subtype.ext he))
    let : FrechetUrysohnSpace (Factor j.val) := inferInstanceAs (FrechetUrysohnSpace SequentialFan)
    let := frechet_prod_discrete (Factor j.val) (∀ i : {i : F // i ≠ j}, Factor i.val.val)
    exact (Homeomorph.piSplitAt j fun i ↦ Factor i.val).isInducing.frechetUrysohnSpace
  · let : ∀ i : F, DiscreteTopology (Factor i.val) :=
      fun i ↦ discrete_factor (fun he ↦ h (he ▸ i.property))
    infer_instance

/-- A point of the full product, given its fan coordinate and all its binary coordinates. -/
private def point (x : SequentialFan) (bits : ℕ → Bool) : ∀ i, Factor i
  | 0 => x
  | i + 1 => bits i

/-- Mark a point by a single true bit. -/
private def mark (m : ℕ) (x : SequentialFan) := point x (fun i ↦ decide (i = m))

/-- Each marked point on a spine carries that spine's index. -/
private def marked : Set (∀ i, Factor i) := {x | ∃ m n, x = mark m (pt m n)}

/-- First let the points on each spine tend to the vertex, then let the mark escape. -/
private theorem vertex_mem_closure :
    point vertex (fun _ ↦ false) ∈ closure marked := by
  have h (m : ℕ) : mark m vertex ∈ closure marked := by
    refine mem_closure_of_tendsto (f := fun n ↦ mark m (pt m n)) (b := atTop)
      (tendsto_pi_nhds.2 ?_) (Eventually.of_forall fun n ↦ ⟨m, n, rfl⟩)
    rintro (_ | i)
    · exact tendsto_pt_vertex m Function.injective_id
    · exact tendsto_const_nhds
  refine isClosed_closure.mem_of_tendsto (f := fun m ↦ mark m vertex) (b := atTop)
    (tendsto_pi_nhds.2 ?_) (Eventually.of_forall h)
  rintro (_ | i)
  · exact tendsto_const_nhds
  · refine tendsto_nhds_of_eventually_eq ((eventually_gt_atTop i).mono fun m hm ↦ ?_)
    exact decide_eq_false hm.ne

/-- Compactness of a convergent sequence bounds its spine indices, while convergence of
the bits to false eventually excludes each of those finitely many indices. -/
private theorem not_frechet : ¬ FrechetUrysohnSpace (∀ i, Factor i) := by
  intro h
  obtain ⟨u, hu, hlim⟩ := h.closure_subset_seqClosure marked vertex_mem_closure
  have hfan : Tendsto (fun k ↦ u k 0) atTop (𝓝 vertex) := tendsto_pi_nhds.1 hlim 0
  obtain ⟨N, hN⟩ := exists_spine_bound_of_isCompact hfan.isCompact_insert_range
  have hbits : ∀ᶠ k in atTop, ∀ i ∈ Iio N, u k (i + 1) = false := by
    refine (eventually_all_finite (finite_Iio N)).2 fun i _ ↦ ?_
    exact (tendsto_pi_nhds.1 hlim (i + 1)) ((isOpen_discrete ({false} : Set Bool)).mem_nhds rfl)
  obtain ⟨k, hk⟩ := hbits.exists
  obtain ⟨m, n, hmn⟩ := hu k
  have hb : u k 0 ∈ initialSpines N := hN (mem_insert_of_mem _ (mem_range_self k))
  rw [hmn] at hb hk
  have hm : m < N := pt_mem_initialSpines.mp hb
  have : decide (m = m) = false := hk m hm
  simp only [decide_true, Bool.true_eq_false] at this

/-- Nyikos's Problem 18 admits an unconditional example with one sequential fan. -/
theorem nyikosZfcCountableProductFrechetNotFrechet :
    QagtPartQ2.NyikosZfcCountableProductFrechetNotFrechet := by
  refine ⟨Factor, factorTopology, ?_, frechet_finite, not_frechet⟩
  rintro (_ | i)
  · exact inferInstanceAs (T35Space SequentialFan)
  · exact inferInstanceAs (T35Space Bool)

end TopologyByExample.OpenProblems.Solutions.TbeOp0750

end
end _Consolidated_004

-- Source: TbeOp0809/Basic.lean
section _Consolidated_005

/-!
# Wijsman subspaces on a separated set

In the Wijsman topology we retain all distance probes in the ambient space. Only the
sets being probed are restricted to a separated family of points. The finite tests below
are a variant of the window construction for TBE-OP-2247 with explicit rational margins.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0809

open Set Metric Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2

/-- Indexing a uniformly separated subset. -/
structure Spaced (I X : Type) [MetricSpace X] where
  /-- Locations in the metric space. -/
  pt : I → X
  /-- Uniform positive lower bound on distance between distinct indices. -/
  sep : ∃ ε : ℝ, 0 < ε ∧ Pairwise fun i j ↦ ε ≤ dist (pt i) (pt j)

/-- A test in the ambient space with a positive buffer. -/
structure Probe (X : Type) where
  /-- Test centre. -/
  x : X
  /-- Inner radius. -/
  r : ℚ
  /-- Outer radius. -/
  s : ℚ
  /-- There is room between the two bounds. -/
  gap : (r : ℝ) < s

variable {X I : Type} [MetricSpace X]

/-- Points close to the centre. -/
@[expose] def near (f : Spaced I X) (p : Probe X) := {i | dist p.x (f.pt i) ≤ p.r}

/-- A slightly larger trace. -/
@[expose] def trace (f : Spaced I X) (p : Probe X) := {i | dist p.x (f.pt i) < p.s}

/-- The inner trace is contained in the outer trace. -/
theorem near_sub (f : Spaced I X) (p : Probe X) : near f p ⊆ trace f p :=
  fun _ h ↦ lt_of_le_of_lt h p.gap

/-- Distinct indices give distinct points. -/
theorem Spaced.inj (f : Spaced I X) : Injective f.pt := by
  obtain ⟨ε, hε, h⟩ := f.sep
  intro i j hij
  by_contra ne
  exact hε.not_ge (by simpa only [hij, dist_self] using h ne)

/-- Every subset of the indexed family is closed in the ambient space. -/
theorem Spaced.closed (f : Spaced I X) (A : Set I) : IsClosed (f.pt '' A) := by
  obtain ⟨ε, hε, h⟩ := f.sep
  apply Metric.isClosed_of_pairwise_le_dist hε
  rintro _ ⟨i, _, rfl⟩ _ ⟨j, _, rfl⟩ ne
  exact h (ne ∘ congrArg f.pt)

/-- A nonempty part of the separated set, with the relative Wijsman topology. -/
@[ext] structure Spot (f : Spaced I X) where
  /-- Indices present. -/
  s : Set I
  /-- At least one point occurs. -/
  ne : s.Nonempty

variable {f : Spaced I X}

/-- Equip the underlying set of the hyperspace with the Wijsman topology. -/
local instance wTop : TopologicalSpace (VietorisHyperspace X) := wijsmanTopology X

/-- Realization as a nonempty closed subset of the ambient space. -/
def realize (A : Spot f) : VietorisHyperspace X :=
  ⟨f.pt '' A.s, f.closed A.s, A.ne.image _⟩

/-- The relative Wijsman topology with every ambient probe. -/
instance : TopologicalSpace (Spot f) := induced realize (wijsmanTopology X)

/-- Distance to a varying nonempty closed set is a Wijsman coordinate. -/
theorem eval_cont (x : X) :
    Continuous[wijsmanTopology X, _] (fun A : VietorisHyperspace X ↦ infDist x A.val) := by
  have h : Continuous (fun A : VietorisHyperspace X ↦ fun y ↦ sInf (dist y '' A.val)) :=
    continuous_induced_dom
  exact ((continuous_apply x).comp h).congr fun A ↦
    (isGLB_infDist A.property.2).csInf_eq (A.property.2.image _)

/-- Restricting a distance coordinate to the indexed family preserves continuity. -/
theorem spot_cont (x : X) :
    Continuous (fun A : Spot f ↦ infDist x (f.pt '' A.s)) :=
  (eval_cont x).comp (continuous_induced_dom (f := realize))

/-- All nonempty subsets of the indexed family form a closed Wijsman subspace. -/
theorem closed_spots (f : Spaced I X) [Nonempty I] :
    @IsClosedEmbedding _ _ _ (wijsmanTopology X) (realize (f := f)) := by
  refine ⟨⟨⟨rfl⟩, ?_⟩, ?_⟩
  · intro A B h
    exact Spot.ext (Set.image_injective.mpr f.inj (congrArg Subtype.val h))
  have hc : IsClosed (range f.pt) := by simpa only [image_univ] using f.closed univ
  have he : range (realize (f := f)) =
      ⋂ x : X, {A : VietorisHyperspace X | infDist x (range f.pt) ≤ infDist x A.val} := by
    ext A
    constructor
    · rintro ⟨B, rfl⟩
      refine mem_iInter.mpr fun x ↦ (le_infDist (realize B).property.2).mpr ?_
      rintro _ ⟨i, _, rfl⟩
      exact infDist_le_dist_of_mem (mem_range_self i)
    · intro h
      have sub : A.val ⊆ range f.pt := by
        intro x hx
        apply (hc.mem_iff_infDist_zero (range_nonempty f.pt)).mpr
        exact le_antisymm ((mem_iInter.mp h x).trans (infDist_zero_of_mem hx).le)
          infDist_nonneg
      have im := image_preimage_eq_of_subset sub
      have hn : (f.pt ⁻¹' A.val).Nonempty :=
        Set.image_nonempty.mp (im.symm ▸ A.property.2)
      exact ⟨⟨_, hn⟩, Subtype.ext im⟩
  rw [he]
  exact isClosed_iInter fun x ↦ isClosed_le continuous_const (eval_cont x)

/-- Normality passes to this closed subspace. -/
theorem normal_spots (f : Spaced I X) [Nonempty I]
    (hn : @NormalSpace (VietorisHyperspace X) (wijsmanTopology X)) :
    NormalSpace (Spot f) :=
  (closed_spots f).normalSpace

/-- Containing a given indexed point is a closed condition. -/
theorem closed_bit (i : I) : IsClosed {A : Spot f | i ∈ A.s} := by
  have e : {A : Spot f | i ∈ A.s} = {A | infDist (f.pt i) (f.pt '' A.s) = 0} := by
    ext A
    change i ∈ A.s ↔ infDist _ _ = 0
    rw [← (f.closed A.s).mem_iff_infDist_zero (A.ne.image f.pt)]
    exact (f.inj.mem_set_image).symm
  rw [e]
  exact isClosed_eq (spot_cont _) continuous_const

/-- Omitting a given indexed point is a closed condition as well. -/
theorem closed_miss (i : I) : IsClosed {A : Spot f | i ∉ A.s} := by
  obtain ⟨ε, hε, h⟩ := f.sep
  have e : {A : Spot f | i ∉ A.s} = {A | ε ≤ infDist (f.pt i) (f.pt '' A.s)} := by
    ext A
    change i ∉ A.s ↔ ε ≤ infDist _ _
    constructor
    · intro hi
      apply (le_infDist (A.ne.image f.pt)).mpr
      rintro _ ⟨j, hj, rfl⟩
      exact h (fun he ↦ hi (he.symm ▸ hj))
    · intro he hi
      exact hε.not_ge (he.trans (infDist_zero_of_mem (mem_image_of_mem f.pt hi)).le)
  rw [e]
  exact isClosed_le continuous_const (spot_cont _)

/-- An arbitrary conjunction of closed conditions is closed. -/
theorem closed_all {Z : Type} [TopologicalSpace Z] {J : Sort*} {p : Z → J → Prop}
    (h : ∀ j, IsClosed {z | p z j}) : IsClosed {z | ∀ j, p z j} := by
  rw [ofPred_forall (fun j z ↦ p z j)]
  exact isClosed_iInter h

/-- Two closed conditions can be imposed together. -/
theorem closed_and {Z : Type} [TopologicalSpace Z] {p q : Z → Prop}
    (h : IsClosed {z | p z}) (k : IsClosed {z | q z}) :
    IsClosed {z | p z ∧ q z} := h.inter k

/-- An implication is closed if the premise is open and the conclusion closed. -/
theorem closed_imp {Z : Type} [TopologicalSpace Z] {p q : Z → Prop}
    (h : IsClosed {z | ¬p z}) (k : IsClosed {z | q z}) :
    IsClosed {z | p z → q z} := by
  simp only [imp_iff_not_or]
  exact h.union k

/-- Sufficient tests for an open neighborhood. -/
structure Tests (A : Spot f) (U : Set (Spot f)) where
  /-- Positive witnesses. -/
  F : Set I
  /-- Finitely many hits. -/
  fin : F.Finite
  /-- True at the specified point. -/
  sub : F ⊆ A.s
  /-- Negative tests. -/
  T : Finset (Probe X)
  /-- Negative tests have a uniform buffer at this point. -/
  safe : ∀ p ∈ T, (p.s : ℝ) < infDist p.x (f.pt '' A.s)
  /-- The tests indeed suffice. -/
  capture : ∀ B : Spot f, F ⊆ B.s → (∀ p ∈ T, Disjoint (near f p) B.s) → B ∈ U

/-- A finite set of witnesses and finitely many buffered tests suffice locally. -/
theorem getTests {U : Set (Spot f)} (hu : IsOpen U) {A : Spot f} (ha : A ∈ U) :
    Nonempty (Tests A U) := by
  classical
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hv
  let d (A : Spot f) (x : X) := infDist x (f.pt '' A.s)
  have eq (B : Spot f) (x : X) : sInf (dist x '' (realize B).val) = d B x :=
    (isGLB_infDist (realize B).property.2).csInf_eq ((realize B).property.2.image _)
  have mem (B : Spot f) : d B ∈ W ↔ realize B ∈
      (fun C : VietorisHyperspace X ↦ fun x ↦ sInf (dist x '' C.val)) ⁻¹' W := by
    simp only [mem_preimage, eq]
  obtain ⟨J, G, hg, hsub⟩ := isOpen_pi_iff.mp hw (d A) ((mem A).mpr ha)
  have aux (i : ↥J) : ∃ j : I, ∃ p : Probe X, p.x = i.val ∧ j ∈ A.s ∧
      (p.s : ℝ) < d A i ∧ ∀ z : ℝ, p.r ≤ z → z ≤ dist i.val (f.pt j) → z ∈ G i := by
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp (hg i i.property).1 _ (hg i i.property).2
    obtain ⟨r, hr, hr'⟩ := exists_rat_btwn (sub_lt_self (d A i) hδ)
    obtain ⟨s, hs, hs'⟩ := exists_rat_btwn hr'
    obtain ⟨_, ⟨j, hj, rfl⟩, hdist⟩ := (infDist_lt_iff (A.ne.image f.pt)).mp
      (lt_add_of_pos_right (d A i) hδ)
    refine ⟨j, ⟨i, r, s, hs⟩, rfl, hj, hs', fun z hz hz' ↦ hball ?_⟩
    change (r : ℝ) ≤ z at hz
    rw [mem_ball, Real.dist_eq, abs_lt]
    exact ⟨by linarith, by linarith⟩
  choose j p hp hj hs hcap using aux
  refine ⟨⟨range j, finite_range _, ?_, Finset.univ.image p, ?_, ?_⟩⟩
  · rintro _ ⟨i, rfl⟩
    exact hj i
  · intro q hq
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hq
    rw [hp]
    exact hs i
  · intro B hB hT
    apply (mem B).mp
    apply hsub
    intro x hx
    let i : ↥J := ⟨x, hx⟩
    apply hcap i
    · apply (le_infDist (B.ne.image f.pt)).mpr
      rintro _ ⟨k, hk, rfl⟩
      have hn : k ∉ near f (p i) := fun h ↦
        disjoint_left.mp (hT _ (Finset.mem_image_of_mem p (Finset.mem_univ i))) h hk
      change ¬dist (p i).x (f.pt k) ≤ _ at hn
      rw [hp] at hn
      exact (not_le.mp hn).le
    · exact infDist_le_dist_of_mem (mem_image_of_mem _ (hB (mem_range_self i)))

variable {A : Spot f} {U : Set (Spot f)}

/-- The enlarged negative tests miss the current point. -/
theorem Tests.avoid (t : Tests A U) {p : Probe X} (hp : p ∈ t.T) :
    Disjoint (trace f p) A.s := by
  refine disjoint_left.mpr fun i hi ha ↦ ?_
  exact (lt_of_lt_of_le (t.safe p hp)
    (infDist_le_dist_of_mem (mem_image_of_mem f.pt ha))).not_ge (le_of_lt hi)

/-- Removing points while retaining the positive witnesses preserves membership. -/
theorem Tests.down (t : Tests A U) {B : Spot f} (hb : t.F ⊆ B.s)
    (hs : B.s ⊆ A.s) : B ∈ U :=
  t.capture B hb fun _ hp ↦ (t.avoid hp).mono (near_sub _ _) hs

/-- The negative tests alone define a neighborhood after a small tightening. -/
theorem Tests.lower (t : Tests A U) :
    ∃ V : Set (Spot f), IsOpen V ∧ A ∈ V ∧
      ∀ B ∈ V, ∀ p ∈ t.T, Disjoint (near f p) B.s := by
  refine ⟨⋂ p : ↥t.T, {B : Spot f | (p.val.s : ℝ) < infDist p.val.x (f.pt '' B.s)},
    isOpen_iInter_of_finite (fun _ ↦ isOpen_lt continuous_const (spot_cont _)),
    mem_iInter.mpr (fun p ↦ t.safe _ p.property), ?_⟩
  intro B hb p hp
  apply disjoint_left.mpr
  intro i hi h
  have hd : (p.s : ℝ) < dist p.x (f.pt i) :=
    lt_of_lt_of_le (mem_iInter.mp hb ⟨p, hp⟩) (infDist_le_dist_of_mem (mem_image_of_mem _ h))
  exact (p.gap.trans hd).not_ge hi

/-- The normality assumption, with probes from all of the ambient metric space. -/
abbrev WNormal (X : Type) [MetricSpace X] :=
  @NormalSpace (VietorisHyperspace X) (wijsmanTopology X)

/-- A small indexing type for the countable ordinals. -/
abbrev O := OmegaOne

/-- Countably many exclusions cannot exhaust an uncountable set. -/
theorem fresh {J : Type} {S T : Set J} (h : ¬ S.Countable) (k : T.Countable) :
    ∃ j ∈ S, j ∉ T :=
  not_subset.mp (fun sub ↦ h (k.mono sub))

/-- An uncountable set admits an injection from the countable ordinals. -/
theorem many {J : Type} {S : Set J} (h : ¬ S.Countable) :
    ∃ a : O → J, Injective a ∧ ∀ i, a i ∈ S := by
  open Cardinal Ordinal in
    have he : Cardinal.mk O ≤ Cardinal.mk S := by
      change #(ω₁ : Ordinal.{0}).ToType ≤ _
      rw [Cardinal.mk_toType, Ordinal.card_omega, Cardinal.aleph_one_le_iff]
      exact lt_of_not_ge fun hle ↦ h (Cardinal.mk_le_aleph0_iff.mp hle)
    obtain ⟨e⟩ := he
    exact ⟨fun i ↦ (e i).val, Subtype.val_injective.comp e.injective,
      fun i ↦ (e i).property⟩

/-- The range of such an injection is uncountable. -/
theorem many_range {J : Type} {a : O → J} (h : Injective a) : ¬ (range a).Countable := by
  intro hc
  have sub : (univ : Set O) ⊆ a ⁻¹' range a := fun i _ ↦ ⟨i, rfl⟩
  exact not_countable_univ (Countable.mono sub (hc.preimage h))

/-- Countable ordinals can index uncountably many copies of each request. -/
theorem repeat_requests : Nonempty (O ≃ O × O) := by
  open Cardinal in
    apply Cardinal.eq.mp
    rw [mk_prod, lift_id, mul_eq_self (aleph0_le_mk O)]

/-- At each stage prescribe a countable set to avoid at all later stages. -/
theorem select {J K : Type} (bad : J → Set K) (small : ∀ j, (bad j).Countable)
    (P : O → Set K → J → Prop) (step : ∀ i N, N.Countable → ∃ j, P i N j) :
    ∃ g : O → J, ∀ i, P i (⋃ k, ⋃ _ : k < i, bad (g k)) (g i) := by
  let hist (i : O) (g : ∀ k : O, k < i → J) := ⋃ k, ⋃ h : k < i, bad (g k h)
  have hc (i : O) (g : ∀ k : O, k < i → J) : (hist i g).Countable :=
    (OmegaOne.countable_Iio i).biUnion fun k h ↦ small (g k h)
  let F (i : O) (g : ∀ k : O, k < i → J) := (step i _ (hc i g)).choose
  let g := wellFounded_lt.fix F
  refine ⟨g, fun i ↦ ?_⟩
  have he : g i = F i (fun k _ ↦ g k) := wellFounded_lt.fix_eq F i
  exact he.symm ▸ (step i _ (hc i (fun k _ ↦ g k))).choose_spec

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0809

end
end _Consolidated_005

-- Source: TbeOp1056.lean
section _Consolidated_006

/-!
# TBE-OP-1056: a connected infinite box product of Hausdorff spaces

Question 3.2 of V. A. Chatyrko and Y. Nyagahakwa (Questions Answers Gen. Topology 33 (2015))
asks whether there is an infinite family of nondegenerate connected Hausdorff spaces whose box
product is connected. V. A. Chatyrko answered yes (*The (dis)connectedness of products of
Hausdorff spaces in the box topology*, Comment. Math. Univ. Carolin. 62 (2021), 483–489, read
directly). Call a space *Brown* if the closures of any two nonempty open sets meet. His
Proposition 4.1 says that a box product of Brown spaces is Brown, by the following argument:
two nonempty open sets of the box product contain basic boxes `∏ Bᵢ` and `∏ Cᵢ`, the closure of
a box contains the product of the closures, and a point of `cl Bᵢ ∩ cl Cᵢ` chosen in each
coordinate lies in both closures. A Brown space is connected, and his Corollary 4.4 lists the
Kirch space among the Hausdorff Brown spaces, so every box power of the Kirch space is
connected.

This file formalizes that argument (`TbeOp1056.connectedSpace_box`) and applies it to
countably many copies of `TopologyByExample.KirchSpace`, which the library proves Hausdorff,
preconnected and Brown.

## Main results

* `TbeOp1056.closure_inter_closure_nonempty_box`: a box product of Brown spaces is Brown.
* `TbeOp1056.proved`: some infinite box product of nontrivial connected Hausdorff spaces is
  connected.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1056

open TopologyByExample.OpenProblems.QagtPartQ2

variable {ι : Type} {X : ι → Type} [∀ i, TopologicalSpace (X i)]

/-- Every point of an open set of the box product lies in a basic open box inside the set. -/
theorem exists_box_subset {o : Set (∀ i, X i)} (ho : IsOpen[boxProductTopology X] o)
    {x : ∀ i, X i} (hx : x ∈ o) :
    ∃ W : ∀ i, Set (X i), (∀ i, IsOpen (W i)) ∧ (∀ i, x i ∈ W i) ∧
      {f : ∀ i, X i | ∀ i, f i ∈ W i} ⊆ o := by
  change TopologicalSpace.GenerateOpen _ o at ho
  revert hx
  induction ho with
  | basic s hs =>
    intro hx
    obtain ⟨W, hW, rfl⟩ := hs
    exact ⟨W, hW, hx, subset_rfl⟩
  | univ => exact fun _ ↦ ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ trivial, subset_univ _⟩
  | inter s t _ _ ihs iht =>
    intro hx
    obtain ⟨W, hW, hxW, hWs⟩ := ihs hx.1
    obtain ⟨W', hW', hxW', hWt⟩ := iht hx.2
    exact ⟨fun i ↦ W i ∩ W' i, fun i ↦ (hW i).inter (hW' i), fun i ↦ ⟨hxW i, hxW' i⟩,
      fun f hf ↦ ⟨hWs fun i ↦ (hf i).1, hWt fun i ↦ (hf i).2⟩⟩
  | sUnion S _ ih =>
    intro hx
    obtain ⟨s, hsS, hxs⟩ := hx
    obtain ⟨W, hW, hxW, hWs⟩ := ih s hsS hxs
    exact ⟨W, hW, hxW, hWs.trans (subset_sUnion_of_mem hsS)⟩

/-- In the box topology, the closure of a box contains the product of the closures. -/
theorem mem_closure_box {U : ∀ i, Set (X i)} {x : ∀ i, X i} (hx : ∀ i, x i ∈ closure (U i)) :
    x ∈ @closure _ (boxProductTopology X) {f : ∀ i, X i | ∀ i, f i ∈ U i} := by
  refine (@mem_closure_iff _ (boxProductTopology X) _ _).2 fun o ho hxo ↦ ?_
  obtain ⟨W, hW, hxW, hWo⟩ := exists_box_subset ho hxo
  choose y hy using fun i ↦ mem_closure_iff.1 (hx i) (W i) (hW i) (hxW i)
  exact ⟨y, hWo fun i ↦ (hy i).1, fun i ↦ (hy i).2⟩

/-- **Chatyrko, Proposition 4.1.** If in every factor the closures of any two nonempty open
sets meet, then the same holds in the box product. -/
theorem closure_inter_closure_nonempty_box
    (h : ∀ i, ∀ U V : Set (X i), IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
      (closure U ∩ closure V).Nonempty) :
    ∀ U V : Set (∀ i, X i), IsOpen[boxProductTopology X] U → IsOpen[boxProductTopology X] V →
      U.Nonempty → V.Nonempty →
      (@closure _ (boxProductTopology X) U ∩ @closure _ (boxProductTopology X) V).Nonempty := by
  intro U V hU hV ⟨u, hu⟩ ⟨v, hv⟩
  obtain ⟨B, hB, huB, hBU⟩ := exists_box_subset hU hu
  obtain ⟨C, hC, hvC, hCV⟩ := exists_box_subset hV hv
  choose z hz using fun i ↦ h i (B i) (C i) (hB i) (hC i) ⟨u i, huB i⟩ ⟨v i, hvC i⟩
  exact ⟨z, mem_of_subset_of_mem (@closure_mono _ (boxProductTopology X) _ _ hBU)
      (mem_closure_box fun i ↦ (hz i).1),
    mem_of_subset_of_mem (@closure_mono _ (boxProductTopology X) _ _ hCV)
      (mem_closure_box fun i ↦ (hz i).2)⟩

/-- A box product of nonempty spaces in which the closures of any two nonempty open sets meet is
connected. -/
theorem connectedSpace_box [∀ i, Nonempty (X i)]
    (h : ∀ i, ∀ U V : Set (X i), IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
      (closure U ∩ closure V).Nonempty) :
    @ConnectedSpace (∀ i, X i) (boxProductTopology X) :=
  @ConnectedSpace.mk _ (boxProductTopology X)
    (@preconnectedSpace_of_closure_inter_closure _ (boxProductTopology X)
      (closure_inter_closure_nonempty_box h)) inferInstance

/-- The Kirch space has two distinct points. -/
instance : Nontrivial KirchSpace :=
  ⟨⟨ArithProgSpace.mk 1 one_pos, ArithProgSpace.mk 2 two_pos, fun h ↦ by
    simpa only [ArithProgSpace.val_mk, OfNat.one_ne_ofNat] using congrArg ArithProgSpace.val h⟩⟩

/-- **TBE-OP-1056** holds: the box product of countably many copies of the Kirch space is a
connected infinite box product of nontrivial connected Hausdorff spaces. -/
theorem proved : ChatyrkoNyagahakwaConnectedHausdorffBoxProduct :=
  ⟨ℕ, inferInstance, fun _ ↦ KirchSpace, fun _ ↦ inferInstance,
    fun _ ↦ ⟨inferInstance, inferInstance, ⟨inferInstance⟩⟩,
    connectedSpace_box fun _ ↦ KirchSpace.closure_inter_closure_nonempty⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1056

end
end _Consolidated_006

-- Source: TbeOp1286/Basic.lean
section _Consolidated_007

/-!
# A universal analytic ideal on `ℕ`: the construction

Finite binary strings are coded by natural numbers, and the string `c ↾ n` of the first `n`
values of `c : ℕ → Bool` gives the node `node c n`. The set of codes
`D ⊆ (ℕ → Bool) × (ℕ → ℕ) × (ℕ → Bool)` is closed, and every nonempty analytic subset of
`ℕ → Bool` is a section `{a | ∃ w, (c, w, a) ∈ D}` of it. The ideal `universalIdeal` is
generated by the finite sets and by the sets `node c '' a` with `(c, w, a) ∈ D`. It is a proper
ideal containing the finite sets, it is analytic, and every analytic ideal `J` is isomorphic to its
restriction to the branch `range (node c)` for a code `c` of `J`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Encodable MeasureTheory
open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1286

/-! ### Finite prefixes and nodes -/

/-- The list of the first `n` values of a sequence. -/
def pre {α : Type*} (x : ℕ → α) (n : ℕ) : List α :=
  List.ofFn fun i : Fin n => x i

/-- The list `pre x n` has length `n`. -/
@[simp] lemma length_pre {α : Type*} (x : ℕ → α) (n : ℕ) : (pre x n).length = n := by
  simp only [pre, List.length_ofFn]

/-- Sequences with the same first `n` values agree below `n`. -/
lemma apply_eq_of_pre_eq {α : Type*} {x y : ℕ → α} {n i : ℕ} (h : pre x n = pre y n)
    (hi : i < n) : x i = y i :=
  congrFun (List.ofFn_inj.1 h) ⟨i, hi⟩

/-- The node of the binary tree (coded in `ℕ`) given by the first `n` values of `c`. -/
def node (c : ℕ → Bool) (n : ℕ) : ℕ :=
  encode (pre c n)

/-- The length of the binary string coded by `k` (or `0` if `k` codes none). -/
def lenOf (k : ℕ) : ℕ :=
  ((decode k : Option (List Bool)).map List.length).getD 0

/-- The node `node c n` codes a string of length `n`. -/
@[simp] lemma lenOf_node (c : ℕ → Bool) (n : ℕ) : lenOf (node c n) = n := by
  simp only [lenOf, node, encodek, Option.map_some, length_pre, Option.getD_some]

/-- Equal nodes lie on the same level. -/
lemma eq_of_node_eq {c c' : ℕ → Bool} {n m : ℕ} (h : node c n = node c' m) : n = m := by
  simpa only [lenOf_node] using congrArg lenOf h

/-- Each branch meets each level in one node. -/
lemma node_injective (c : ℕ → Bool) : Function.Injective (node c) :=
  fun _ _ h => eq_of_node_eq h

/-- Two distinct branches share only finitely many nodes. -/
lemma exists_bound_of_ne {c c' : ℕ → Bool} (h : c ≠ c') :
    ∃ N, ∀ n, node c n = node c' n → n ≤ N := by
  obtain ⟨i, hi⟩ := Function.ne_iff.1 h
  refine ⟨i, fun n hn => ?_⟩
  by_contra hlt
  exact hi (apply_eq_of_pre_eq (encode_injective hn) (not_le.1 hlt))

/-- The code of the first `n` values depends continuously on the sequence. -/
lemma continuous_encode_pre {α : Type*} [TopologicalSpace α] [DiscreteTopology α]
    [Encodable α] (n : ℕ) : Continuous fun x : ℕ → α => encode (pre x n) := by
  have : Continuous fun x : ℕ → α => fun i : Fin n => x i :=
    continuous_pi fun i => continuous_apply _
  exact (continuous_of_discreteTopology (f := fun v : Fin n → α => encode (List.ofFn v))).comp
    this

/-- The node at level `n` depends continuously on the branch. -/
lemma continuous_node (n : ℕ) : Continuous fun c : ℕ → Bool => node c n :=
  continuous_encode_pre n

/-! ### The universal closed set of codes -/

/-- The ambient space of codes `(c, w, a)`. -/
abbrev G : Type := (ℕ → Bool) × (ℕ → ℕ) × (ℕ → Bool)

/-- The index of the pair of prefixes `(w ↾ n, a ↾ n)` of the code `g = (c, w, a)`. -/
def idx (g : G) (n : ℕ) : ℕ :=
  encode (pre g.2.1 n, pre g.2.2 n)

/-- The index `idx g n` depends continuously on `g`. -/
lemma continuous_idx (n : ℕ) : Continuous fun g : G => idx g n := by
  have : Continuous fun g : G => ((fun i : Fin n => g.2.1 i), fun i : Fin n => g.2.2 i) := by
    fun_prop
  exact (continuous_of_discreteTopology
    (f := fun v : (Fin n → ℕ) × (Fin n → Bool) => encode (List.ofFn v.1, List.ofFn v.2))).comp
    this

/-- The closed set of codes: `(c, w, a)` with `c` accepting every pair of prefixes of `(w, a)`. -/
def D : Set G :=
  {g | ∀ n, g.1 (idx g n) = true}

/-- The set of codes `D` is closed. -/
lemma isClosed_D : IsClosed D := by
  have : D = ⋂ n, ⋂ m, ((fun g : G => idx g n) ⁻¹' {m}ᶜ ∪ {g : G | g.1 m = true}) := by
    ext g
    simp only [D, mem_ofPred_eq, mem_iInter, mem_union, mem_preimage, mem_compl_iff,
      mem_singleton_iff]
    exact ⟨fun h n m => by_cases (fun hm : idx g n = m => Or.inr (hm ▸ h n)) Or.inl,
      fun h n => (h n (idx g n)).resolve_left (not_not.2 rfl)⟩
  rw [this]
  refine isClosed_iInter fun n => isClosed_iInter fun m => IsClosed.union ?_ ?_
  · exact (isClosed_discrete _).preimage (continuous_idx n)
  · exact isClosed_eq ((continuous_apply m).comp continuous_fst) continuous_const

/-- If `x n` agrees with `y` below `n` for every `n`, then `x n` tends to `y`. -/
lemma tendsto_of_pre {α : Type*} [TopologicalSpace α] [DiscreteTopology α] {x : ℕ → ℕ → α}
    {y : ℕ → α} (h : ∀ n, pre (x n) n = pre y n) : Tendsto x atTop (𝓝 y) := by
  refine tendsto_pi_nhds.2 fun i => ?_
  rw [nhds_discrete, tendsto_pure]
  filter_upwards [eventually_gt_atTop i] with n hn
  exact apply_eq_of_pre_eq (h n) hn

/-- The code of a continuous map `h : (ℕ → ℕ) → (ℕ → Bool)`: it accepts `(s, t)` when some
`w` extending `s` has `h w` extending `t`. -/
noncomputable def code (h : (ℕ → ℕ) → ℕ → Bool) (k : ℕ) : Bool := by
  classical
  exact decide (∃ s : List ℕ, ∃ t : List Bool, encode (s, t) = k ∧
    ∃ w, pre w s.length = s ∧ pre (h w) s.length = t)

/-- The code of `h` accepts `(s, t)` exactly when some `w` extending `s` has `h w`
extending `t`. -/
lemma code_encode (h : (ℕ → ℕ) → ℕ → Bool) (s : List ℕ) (t : List Bool) :
    code h (encode (s, t)) = true ↔ ∃ w, pre w s.length = s ∧ pre (h w) s.length = t := by
  classical
  simp only [code, decide_eq_true_eq]
  constructor
  · rintro ⟨s', t', he, hw⟩
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 (encode_injective he)
    exact hw
  · exact fun hw => ⟨s, t, rfl, hw⟩

/-- Every continuous image of Baire space in `ℕ → Bool` is a section of `D`. -/
lemma section_code {h : (ℕ → ℕ) → ℕ → Bool} (hh : Continuous h) (a : ℕ → Bool) :
    (∃ w, (code h, w, a) ∈ D) ↔ a ∈ range h := by
  simp only [D, mem_ofPred_eq, idx, code_encode, length_pre]
  constructor
  · rintro ⟨w, hw⟩
    choose v hv using hw
    have h1 : Tendsto v atTop (𝓝 w) := tendsto_of_pre fun n => (hv n).1
    have h2 : Tendsto (fun n => h (v n)) atTop (𝓝 a) := tendsto_of_pre fun n => (hv n).2
    exact ⟨w, tendsto_nhds_unique ((hh.tendsto w).comp h1) h2⟩
  · rintro ⟨w, rfl⟩
    exact ⟨w, fun n => ⟨w, rfl, rfl⟩⟩

/-! ### The ideal -/

/-- The set of nodes of the branch `c` at the levels in `A`. -/
def E (c : ℕ → Bool) (A : Set ℕ) : Set ℕ :=
  node c '' A

/-- Membership in a branch set, read off from the level of the node. -/
lemma mem_E_iff {c a : ℕ → Bool} {n : ℕ} :
    n ∈ E c {m | a m = true} ↔ a (lenOf n) = true ∧ node c (lenOf n) = n := by
  constructor
  · rintro ⟨m, hm, rfl⟩
    simpa only [lenOf_node, and_true, mem_ofPred_eq] using hm
  · exact fun h => ⟨lenOf n, h.1, h.2⟩

/-- The ideal generated by the finite sets and the sets `E c a` for codes `(c, w, a) ∈ D`. -/
def universalIdeal : Set (Set ℕ) :=
  {S | ∃ (H : Finset ℕ) (k : ℕ) (g : Fin k → G), (∀ j, g j ∈ D) ∧
    S ⊆ ↑H ∪ ⋃ j, E (g j).1 {m | (g j).2.2 m = true} }

/-- The key estimate: if a branch set `E c A` is covered by a finite set and finitely many
branch sets, then `A` is covered by a finite set and the level sets of the branches equal to
`c`. -/
lemma key {c : ℕ → Bool} {A : Set ℕ} {H : Finset ℕ} {k : ℕ} {cs : Fin k → ℕ → Bool}
    {As : Fin k → Set ℕ} (h : E c A ⊆ ↑H ∪ ⋃ j, E (cs j) (As j)) :
    ∃ F : Set ℕ, F.Finite ∧ ∀ n ∈ A, n ∈ F ∨ ∃ j, cs j = c ∧ n ∈ As j := by
  refine ⟨{n | node c n ∈ H} ∪ ⋃ j, {n | cs j ≠ c ∧ node c n = node (cs j) n}, ?_, ?_⟩
  · refine (H.finite_toSet.preimage (node_injective c).injOn).union
      (finite_iUnion fun j => ?_)
    by_cases hj : cs j = c
    · simp only [hj, ne_eq, not_true_eq_false, and_true, ofPred_false, finite_empty]
    · obtain ⟨N, hN⟩ := exists_bound_of_ne (Ne.symm hj)
      exact (finite_Iic N).subset fun n hn => hN n hn.2
  · intro n hn
    rcases h ⟨n, hn, rfl⟩ with hH | hU
    · exact Or.inl (Or.inl hH)
    · obtain ⟨j, m, hm, hmn⟩ := mem_iUnion.1 hU
      have : m = n := eq_of_node_eq hmn
      subst this
      by_cases hj : cs j = c
      · exact Or.inr ⟨j, hj, hm⟩
      · exact Or.inl (Or.inr (mem_iUnion.2 ⟨j, hj, hmn.symm⟩))

/-- An ideal contains every finite union of its members. -/
lemma biUnion_mem {J : Set (Set ℕ)} (hJ : IsIdealOnNat J) {ι : Type*} (s : Finset ι)
    (f : ι → Set ℕ) (hf : ∀ i ∈ s, f i ∈ J) : (⋃ i ∈ s, f i) ∈ J := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty] using hJ.1
  | insert i s hi ih =>
    rw [Finset.set_biUnion_insert]
    exact hJ.2.2.1 _ (hf i (Finset.mem_insert_self i s)) _
      (ih fun x hx => hf x (Finset.mem_insert_of_mem hx))

/-- An ideal on `ℕ` containing the singletons contains every finite set. -/
lemma finite_mem {J : Set (Set ℕ)} (hJ : IsIdealOnNat J) {F : Set ℕ} (hF : F.Finite) :
    F ∈ J := by
  have := biUnion_mem hJ hF.toFinset (fun n => {n}) fun n _ => hJ.2.2.2.1 n
  simpa only [Finite.mem_toFinset, biUnion_of_singleton] using this

/-- Membership of a branch set in `universalIdeal`, for a code `c` of an analytic ideal. -/
lemma E_mem_iff {J : Set (Set ℕ)} (hJ : IsIdealOnNat J) {c : ℕ → Bool}
    (hc : ∀ a : ℕ → Bool, (∃ w, (c, w, a) ∈ D) ↔ {n | a n = true} ∈ J) (A : Set ℕ) :
    E c A ∈ universalIdeal ↔ A ∈ J := by
  classical
  constructor
  · rintro ⟨H, k, g, hg, hsub⟩
    obtain ⟨F, hF, hA⟩ := key hsub
    have hmem : ∀ j, (if (g j).1 = c then {m | (g j).2.2 m = true} else ∅) ∈ J := by
      intro j
      split_ifs with hj
      · exact (hc _).1 ⟨(g j).2.1, hj ▸ hg j⟩
      · exact hJ.1
    refine hJ.2.1 (F ∪ ⋃ j ∈ (Finset.univ : Finset (Fin k)),
      if (g j).1 = c then {m | (g j).2.2 m = true} else ∅)
      (hJ.2.2.1 _ (finite_mem hJ hF) _ (biUnion_mem hJ _ _ fun j _ => hmem j)) A ?_
    intro n hn
    rcases hA n hn with h | ⟨j, hj, hm⟩
    · exact Or.inl h
    · exact Or.inr (mem_biUnion (Finset.mem_univ j) (by simpa [hj] using hm))
  · intro hA
    obtain ⟨w, hw⟩ := (hc fun n => decide (n ∈ A)).2 (by simpa using hA)
    refine ⟨∅, 1, fun _ => (c, w, fun n => decide (n ∈ A)), fun _ => hw, ?_⟩
    intro n hn
    exact Or.inr (mem_iUnion.2 ⟨0, by simpa [E] using hn⟩)

/-- The family `universalIdeal` is a proper ideal containing the finite sets. -/
lemma isIdealOnNat_universalIdeal : IsIdealOnNat universalIdeal := by
  classical
  refine ⟨⟨∅, 0, Fin.elim0, fun j => j.elim0, by simp⟩, ?_, ?_, ?_, ?_⟩
  · rintro A ⟨H, k, g, hg, hA⟩ B hB
    exact ⟨H, k, g, hg, hB.trans hA⟩
  · rintro A ⟨H, k, g, hg, hA⟩ B ⟨H', k', g', hg', hB⟩
    refine ⟨H ∪ H', k + k', Fin.append g g', fun j => ?_, ?_⟩
    · refine Fin.addCases (fun j => ?_) (fun j => ?_) j
      · simpa only [Fin.append_left] using hg j
      · simpa only [Fin.append_right] using hg' j
    · rintro n (hn | hn)
      · rcases hA hn with h | h
        · exact Or.inl (by simp only [Finset.coe_union, mem_union, h, SetLike.mem_coe, true_or])
        · obtain ⟨j, hj⟩ := mem_iUnion.1 h
          exact Or.inr (mem_iUnion.2 ⟨Fin.castAdd k' j, by simpa only [Fin.append_left] using hj⟩)
      · rcases hB hn with h | h
        · exact Or.inl (by simp only [Finset.coe_union, mem_union, SetLike.mem_coe, h, or_true])
        · obtain ⟨j, hj⟩ := mem_iUnion.1 h
          exact Or.inr (mem_iUnion.2 ⟨Fin.natAdd k j, by simpa only [Fin.append_right] using hj⟩)
  · intro n
    exact ⟨{n}, 0, Fin.elim0, fun j => j.elim0, by simp⟩
  · rintro ⟨H, k, g, hg, hU⟩
    have : Infinite (ℕ → Bool) :=
      Infinite.of_injective (fun n m => decide (m = n)) fun n m h => by
        simpa only [decide_true, true_eq_decide_iff] using congrFun h n
    obtain ⟨b, hb⟩ := Infinite.exists_notMem_finset (Finset.univ.image fun j => (g j).1)
    obtain ⟨F, hF, hA⟩ := key (c := b) (A := univ) (fun x _ => hU (mem_univ x))
    refine infinite_univ (hF.subset fun n _ => ?_)
    rcases hA n (mem_univ n) with h | ⟨j, hj, -⟩
    · exact h
    · exact absurd (Finset.mem_image.2 ⟨j, Finset.mem_univ j, hj⟩) hb

/-! ### Analyticity -/

/-- The closed set of pairs `(f, g)` witnessing that `{n | f n}` is covered by `H` and the
branch sets of the codes `g j`. -/
def Z (H : Finset ℕ) (k : ℕ) : Set ((ℕ → Bool) × (Fin k → G)) :=
  (⋂ j, (fun p : (ℕ → Bool) × (Fin k → G) => p.2 j) ⁻¹' D) ∩
    ⋂ n, ({p | p.1 n = false} ∪ ({_p | n ∈ H} ∪
      ⋃ j, ({p | (p.2 j).2.2 (lenOf n) = true} ∩ {p | node (p.2 j).1 (lenOf n) = n})))

/-- The set `Z H k` is closed. -/
lemma isClosed_Z (H : Finset ℕ) (k : ℕ) : IsClosed (Z H k) := by
  refine IsClosed.inter (isClosed_iInter fun j => isClosed_D.preimage (by fun_prop))
    (isClosed_iInter fun n => ?_)
  refine IsClosed.union (isClosed_eq (by fun_prop) continuous_const)
    (IsClosed.union isClosed_const (isClosed_iUnion_of_finite fun j => ?_))
  refine IsClosed.inter (isClosed_eq ?_ continuous_const) (isClosed_eq ?_ continuous_const)
  · exact (continuous_apply _).comp (by fun_prop)
  · exact (continuous_node _).comp (by fun_prop)

/-- The ideal `universalIdeal`, as a set of reals, is the union of the projections of the
sets `Z H k`. -/
lemma idealAsCantorSet_universalIdeal :
    idealAsCantorSet universalIdeal = ⋃ (H : Finset ℕ) (k : ℕ), Prod.fst '' Z H k := by
  ext f
  simp only [idealAsCantorSet, universalIdeal, mem_ofPred_eq, mem_iUnion, mem_image,
    Prod.exists, exists_and_right, exists_eq_right]
  refine exists_congr fun H => exists_congr fun k => exists_congr fun g => ?_
  simp only [Z, mem_inter_iff, mem_iInter, mem_preimage, mem_union, mem_ofPred_eq,
    subset_def, Finset.mem_coe, mem_iUnion, ← mem_E_iff]
  refine and_congr Iff.rfl (forall_congr' fun n => ?_)
  cases f n <;> simp

/-- The space of pairs `(f, g)` carrying the sets `Z H k` is Polish. -/
lemma polishSpace_prod (k : ℕ) : PolishSpace ((ℕ → Bool) × (Fin k → G)) := by
  have : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (Fin k → G)) := inferInstance
  have : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (Fin k → G)) := inferInstance
  infer_instance

/-- The ideal `universalIdeal` is analytic. -/
lemma analyticSet_universalIdeal : AnalyticSet (idealAsCantorSet universalIdeal) := by
  rw [idealAsCantorSet_universalIdeal]
  refine AnalyticSet.iUnion fun H => AnalyticSet.iUnion fun k => ?_
  have := polishSpace_prod k
  exact (isClosed_Z H k).analyticSet.image_of_continuous continuous_fst

/-- An analytic set in Mathlib's sense is analytic in the sense of `IsAnalyticSet`. -/
lemma isAnalyticSet_of_analyticSet {X : Type*} [TopologicalSpace X] {s : Set X}
    (hs : AnalyticSet s) : IsAnalyticSet s := by
  rcases s.eq_empty_or_nonempty with rfl | hne
  · exact Or.inl rfl
  obtain ⟨β, _, _, f, hf, rfl⟩ := analyticSet_iff_exists_polishSpace_range.1 hs
  have : Nonempty β := by
    obtain ⟨_, b, _⟩ := hne
    exact ⟨b⟩
  obtain ⟨g, hg, hsurj⟩ := PolishSpace.exists_nat_nat_continuous_surjective β
  exact Or.inr ⟨f ∘ g, hf.comp hg, hsurj.range_comp f⟩

/-- The ideal `universalIdeal` is analytic, in the sense of `IsAnalyticSet`. -/
lemma isAnalyticSet_universalIdeal : IsAnalyticSet (idealAsCantorSet universalIdeal) :=
  isAnalyticSet_of_analyticSet analyticSet_universalIdeal

end TopologyByExample.OpenProblems.Solutions.TbeOp1286

end
end _Consolidated_007

-- Source: TbeOp1835/Hyper.lean
section _Consolidated_008

/-!
# A criterion for a non-Baire Wijsman hyperspace

Let `(Y, d)` be a metric space, and let `U = B(u, ρ)` be an open ball covered by sets `F n`, each
of which has dense complement. Suppose that for every `n` there are points `p n k` such that
`d(p n k, z) ≤ 1` for every `z ∈ F n`, and such that every finite set `E` missing `F n` lies at
distance more than `1` from some `p n k`. Then the hyperspace of nonempty closed subsets of `Y`
with the Wijsman topology is not a Baire space (`not_baireSpace_wijsman`).

Indeed the sets `G n = {A | d(p n k, A) > 1 for some k}` are Wijsman-open, and dense because
every closed set is Wijsman-approximated by finite sets missing `F n`; a closed set in every
`G n` misses every `F n`, hence misses `U`, while the closed sets meeting `U` form a nonempty
Wijsman-open set.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Metric Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1835

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2

variable {Y : Type*} [MetricSpace Y]

/-- The distance from a point to a nonempty closed set, as it enters the Wijsman topology. -/
noncomputable def wdist (A : VietorisHyperspace Y) (x : Y) : ℝ :=
  sInf ((fun a : Y => dist x a) '' A.val)

/-- The distance to a fixed point is continuous for the Wijsman topology. -/
theorem continuous_wdist (x : Y) :
    Continuous[wijsmanTopology Y, _] (fun A : VietorisHyperspace Y => wdist A x) := by
  let _ : TopologicalSpace (VietorisHyperspace Y) := wijsmanTopology Y
  have h : Continuous (fun (A : VietorisHyperspace Y) (y : Y) =>
      sInf ((fun a : Y => dist y a) '' A.val)) := continuous_induced_dom
  exact (continuous_apply x).comp h

/-- The distance to a closed set is at most the distance to any of its points. -/
theorem wdist_le (A : VietorisHyperspace Y) {x a : Y} (ha : a ∈ A.val) : wdist A x ≤ dist x a :=
  csInf_le ⟨0, by rintro _ ⟨b, _, rfl⟩; exact dist_nonneg⟩ ⟨a, ha, rfl⟩

/-- A strict upper bound for the distance to a set is beaten by one of its points. -/
theorem exists_lt_of_wdist_lt {A : VietorisHyperspace Y} {x : Y} {c : ℝ} (h : wdist A x < c) :
    ∃ a ∈ A.val, dist x a < c := by
  obtain ⟨_, ⟨a, ha, rfl⟩, h⟩ := exists_lt_of_csInf_lt (A.property.2.image _) h
  exact ⟨a, ha, h⟩

/-- A lower bound for the distances to all points of a set bounds the distance to it. -/
theorem le_wdist {A : VietorisHyperspace Y} {x : Y} {c : ℝ} (h : ∀ a ∈ A.val, c ≤ dist x a) :
    c ≤ wdist A x :=
  le_csInf (A.property.2.image _) (by rintro _ ⟨a, ha, rfl⟩; exact h a ha)

/-- The distance to a finite set exceeds a strict lower bound for the distances to
its points. -/
theorem lt_wdist_of_finite {A : VietorisHyperspace Y} (hA : A.val.Finite) {x : Y} {c : ℝ}
    (h : ∀ a ∈ A.val, c < dist x a) : c < wdist A x := by
  obtain ⟨a, ha, hax⟩ := (A.property.2.image (fun a : Y => dist x a)).csInf_mem (hA.image _)
  change c < sInf _
  rw [← hax]
  exact h a ha

/-- **A non-Baire Wijsman hyperspace.** If a ball `B(u, ρ)` is covered by sets `F n` with dense
complements, and for each `n` the points `p n k` are within `1` of `F n` but some `p n k` is
farther than `1` from any given finite set missing `F n`, then the Wijsman hyperspace is not
Baire. -/
theorem not_baireSpace_wijsman {u : Y} {ρ : ℝ} (hρ : 0 < ρ) {F : ℕ → Set Y}
    (hUF : ∀ y, dist y u < ρ → ∃ n, y ∈ F n)
    (hF : ∀ n (y : Y) (ε : ℝ), 0 < ε → ∃ e, e ∉ F n ∧ dist y e < ε) (p : ℕ → ℕ → Y)
    (hp₁ : ∀ n k, ∀ z ∈ F n, dist (p n k) z ≤ 1)
    (hp₂ : ∀ n (E : Set Y), E.Finite → (∀ e ∈ E, e ∉ F n) → ∃ k, ∀ e ∈ E, 1 < dist (p n k) e) :
    ¬ @BaireSpace (VietorisHyperspace Y) (wijsmanTopology Y) := by
  let : TopologicalSpace (VietorisHyperspace Y) := wijsmanTopology Y
  intro hB
  let G : ℕ → Set (VietorisHyperspace Y) := fun n => ⋃ k, {A | 1 < wdist A (p n k)}
  have hGo : ∀ n, IsOpen (G n) := fun n => isOpen_iUnion fun k =>
    isOpen_lt continuous_const (continuous_wdist _)
  have hGd : ∀ n, Dense (G n) := by
    intro n
    rw [dense_iff_inter_open]
    rintro V hV ⟨A, hAV⟩
    obtain ⟨S, hS, rfl⟩ := isOpen_induced_iff.1 hV
    have hSn := hS.mem_nhds hAV
    rw [nhds_pi, Filter.mem_pi] at hSn
    obtain ⟨I, hI, t, ht, hIt⟩ := hSn
    have hev : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x ∈ I, ∀ y : ℝ, |y - wdist A x| < ε → y ∈ t x := by
      refine (eventually_all_finite hI).2 fun x _ => ?_
      obtain ⟨ε, hε, hεt⟩ := Metric.mem_nhds_iff.1 (ht x)
      filter_upwards [Ioo_mem_nhdsGT hε] with η hη y hy
      exact hεt (by rw [mem_ball, Real.dist_eq]; exact hy.trans hη.2)
    obtain ⟨ε, hεI, hε⟩ := (hev.and self_mem_nhdsWithin).exists
    have hε : (0 : ℝ) < ε := hε
    have hε3 : 0 < ε / 3 := by positivity
    choose a haA ha using fun x =>
      exists_lt_of_wdist_lt (show wdist A x < wdist A x + ε / 3 by linarith)
    have hnd : ∀ y : Y, ∃ e, e ∉ F n ∧ dist y e < ε / 3 := fun y => hF n y _ hε3
    choose e he hde using hnd
    obtain ⟨a₀, ha₀⟩ := A.property.2
    let S₀ : Set Y := insert a₀ (a '' I)
    have hS₀A : ∀ s ∈ S₀, s ∈ A.val := by
      rintro s (rfl | ⟨y, _, rfl⟩)
      exacts [ha₀, haA y]
    have hE : (e '' S₀).Finite := ((hI.image a).insert a₀).image e
    let B : VietorisHyperspace Y := ⟨e '' S₀, hE.isClosed, (insert_nonempty _ _).image e⟩
    obtain ⟨k, hk⟩ := hp₂ n (e '' S₀) hE (by rintro _ ⟨s, _, rfl⟩; exact he s)
    refine ⟨B, hIt fun x hx => hεI x hx _ ?_, mem_iUnion.2 ⟨k, lt_wdist_of_finite hE hk⟩⟩
    change |wdist B x - wdist A x| < ε
    have hup : wdist B x ≤ wdist A x + 2 * ε / 3 := by
      calc wdist B x ≤ dist x (e (a x)) :=
            wdist_le B ⟨a x, mem_insert_of_mem _ ⟨x, hx, rfl⟩, rfl⟩
        _ ≤ dist x (a x) + dist (a x) (e (a x)) := dist_triangle _ _ _
        _ ≤ wdist A x + 2 * ε / 3 := by linarith [ha x, hde (a x)]
    have hlo : wdist A x - ε / 3 ≤ wdist B x := by
      refine le_wdist ?_
      rintro _ ⟨s, hs, rfl⟩
      have h1 : wdist A x ≤ dist x s := wdist_le A (hS₀A s hs)
      have h2 := dist_triangle x (e s) s
      have h3 := hde s
      rw [dist_comm] at h3
      linarith
    rw [abs_lt]
    constructor <;> linarith
  let O : Set (VietorisHyperspace Y) :=
    ⋃ (x : Y) (r : ℝ) (_ : ∀ y, dist x y < r → dist y u < ρ), {A | wdist A x < r}
  have hOo : IsOpen O := isOpen_iUnion fun x => isOpen_iUnion fun r => isOpen_iUnion fun _ =>
    isOpen_lt (continuous_wdist _) continuous_const
  have hOne : O.Nonempty := by
    refine ⟨⟨{u}, isClosed_singleton, singleton_nonempty u⟩,
      mem_iUnion₂.2 ⟨u, ρ, mem_iUnion.2 ⟨fun y hy => by rwa [dist_comm], ?_⟩⟩⟩
    change wdist _ u < ρ
    calc wdist _ u ≤ dist u u := wdist_le _ (mem_singleton u)
      _ < ρ := by simpa only [dist_self] using hρ
  obtain ⟨A, hAO, hAG⟩ :=
    (dense_iInter_of_isOpen_nat hGo hGd).inter_open_nonempty O hOo hOne
  simp only [O, mem_iUnion] at hAO
  obtain ⟨x, r, hrU, hA⟩ := hAO
  obtain ⟨a, haA, hxa⟩ := exists_lt_of_wdist_lt hA
  obtain ⟨n, hn⟩ := hUF a (hrU a hxa)
  obtain ⟨k, hk⟩ := mem_iUnion.1 (mem_iInter.1 hAG n)
  have h1 : wdist A (p n k) ≤ dist (p n k) a := wdist_le A haA
  have h2 := hp₁ n k a hn
  change 1 < wdist A (p n k) at hk
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1835

end
end _Consolidated_008

-- Source: TbeOp1838.lean
section _Consolidated_009

/-!
# A nonmetrizable submetrizable proximal space

Add one point to a discrete grid with uncountably many rows and countably many columns.
A basic neighbourhood there omits finitely many rows and columns. Observing just the
columns gives a coarser metrizable topology. In the proximal game, player A remembers
every row and column visited so far. Revisiting an observed coordinate eventually freezes
the play, while a play escaping all rows and columns converges to the added point.
The entourages are decreasing equivalence relations, so taking their fourth powers as
in Nyikos's game does not change them (Definition 1.3 of *Proximal and semi-proximal spaces*).

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1838

private inductive Point
  | inf
  | cell (r : ℝ) (c : ℕ)

private abbrev Key := ℝ ⊕ ℕ

private def keys : Point → Finset Key
  | .inf => ∅
  | .cell r c => {Sum.inl r, Sum.inr c}

private def obs (k : Key) (p : Point) : Point := if k ∈ keys p then p else .inf

private structure Label where
  val : Point

private instance : UniformSpace Label := ⊥
private instance : DiscreteUniformity Label := ⟨rfl⟩

private def code (p : Point) (k : Key) : Label := ⟨obs k p⟩
private instance : UniformSpace Point := UniformSpace.comap code inferInstance

private theorem inducing : IsUniformInducing code := ⟨rfl⟩

private theorem uc (k : Key) : UniformContinuous (fun p ↦ code p k) :=
  (Pi.uniformContinuous_proj (fun _ : Key ↦ Label) k).comp inducing.uniformContinuous

private def cols (p : Point) (c : ℕ) : Label := code p (.inr c)

private theorem cols_inj : Injective cols := by
  intro p q eq
  have he (c : ℕ) := congrArg Label.val (congrFun eq c)
  cases p with
  | inf =>
    cases q with
    | inf => rfl
    | cell r c => simpa only [reduceCtorEq, cols, code, obs, keys, Finset.notMem_empty, ↓reduceIte,
        Finset.mem_insert, Finset.mem_singleton, or_true] using he c
  | cell r c =>
    have h := he c
    change obs (.inr c) (.cell r c) = obs (.inr c) q at h
    have hleft : obs (.inr c) (.cell r c) = .cell r c := by simp only [obs, keys,
        Finset.mem_insert, reduceCtorEq, Finset.mem_singleton, or_true, ↓reduceIte]
    rw [hleft] at h
    by_cases hk : Sum.inr c ∈ keys q
    · simpa only [obs, hk, ↓reduceIte] using h
    · simp only [obs, hk, ↓reduceIte, reduceCtorEq] at h

private theorem code_inj : Injective code :=
  fun _ _ h ↦ cols_inj (funext fun c ↦ congrFun h (.inr c))

private theorem submetric : QagtPartQ2.IsSubmetrizable Point :=
  ⟨induced cols inferInstance, (continuous_pi fun c ↦ (uc (.inr c)).continuous).le_induced,
    @IsEmbedding.metrizableSpace _ _ (induced cols inferInstance) _ _ _
      cols_inj.isEmbedding_induced⟩

private theorem basic {U : Set Point} (hU : U ∈ 𝓝 Point.inf) :
    ∃ F : Set Key, F.Finite ∧ ∀ p : Point, (∀ k ∈ F, obs k p = .inf) → p ∈ U := by
  rw [inducing.isInducing.nhds_eq_comap, mem_comap] at hU
  obtain ⟨V,hV,hsub⟩ := hU
  rw [nhds_pi, Filter.mem_pi] at hV
  obtain ⟨F,hF,S,hS,hinc⟩ := hV
  refine ⟨F,hF,fun p hp ↦ hsub (hinc ?_)⟩
  intro k hk
  have e : code p k = code .inf k := congrArg Label.mk ((hp k hk).trans (by simp [obs,keys]))
  rw [e]
  exact mem_of_mem_nhds (hS k)

private theorem nonmetric : ¬ MetrizableSpace Point := by
  intro _
  obtain ⟨U,hU⟩ := (𝓝 Point.inf).exists_antitone_basis
  choose F hF hsub using fun n ↦ basic (hU.mem n)
  have hc := (countable_iUnion fun n ↦ (hF n).countable).preimage
    (Sum.inl_injective (α := ℝ) (β := ℕ))
  obtain ⟨r,hr⟩ := nonempty_compl.mpr (fun h ↦ not_countable_univ (α := ℝ) (h ▸ hc))
  let V := {p : Point | code p (.inl r) = code .inf (.inl r)}
  have hn : V ∈ 𝓝 Point.inf := ((uc (.inl r)).continuous.isOpen_preimage _
    (isOpen_discrete {code .inf (.inl r)})).mem_nhds rfl
  obtain ⟨n,hn⟩ := hU.mem_iff.mp hn
  obtain ⟨c,hc⟩ := ((hF n).preimage (Sum.inr_injective (α := ℝ) (β := ℕ)).injOn).exists_notMem
  have hmem : Point.cell r c ∈ U n := hsub n _ (by
    intro k hk
    have hr' : Sum.inl r ∉ F n := fun h ↦ hr (mem_iUnion.mpr ⟨n,h⟩)
    have hc' : Sum.inr c ∉ F n := hc
    have ha : k ≠ .inl r := fun e ↦ hr' (e ▸ hk)
    have hb : k ≠ .inr c := fun e ↦ hc' (e ▸ hk)
    simp only [obs, keys, Finset.mem_insert, ha, Finset.mem_singleton, hb, or_self, ↓reduceIte])
  have he := congrArg Label.val (hn hmem)
  simp only [code, obs, keys, Finset.mem_insert, Finset.mem_singleton, reduceCtorEq, or_false,
      ↓reduceIte, Finset.notMem_empty] at he

private def kernel (k : Key) : Set (Point × Point) := {z | obs k z.1 = obs k z.2}

private theorem kernel_mem (k : Key) : kernel k ∈ uniformity Point := by
  filter_upwards [uc k (DiscreteUniformity.relId_mem_uniformity Label)] with z hz
  exact congrArg Label.val hz

private def play (n : ℕ) (h : Fin n → Point) : Set (Point × Point) :=
  ⋂ j, ⋂ k ∈ keys (h j), kernel k

/-- The strategy also meets the decreasing-entourage and fourth-power rules in the
printed game. Every move is an equivalence relation. -/
private theorem legal_entourages (x : ℕ → Point) :
    let R (n : ℕ) := play n (fun j ↦ x j.val)
    Antitone R ∧ ∀ n, Equivalence (fun a b ↦ (a,b) ∈ R n) := by
  constructor
  · intro n m h z hm
    apply mem_iInter.mpr
    intro j
    exact mem_iInter.mp hm (⟨j.val,j.isLt.trans_le h⟩ : Fin m)
  · intro n
    have spec (a b : Point) : (a,b) ∈ play n (fun j ↦ x j.val) ↔
        ∀ j : Fin n, ∀ k ∈ keys (x j.val), obs k a = obs k b := by
      simp only [play, kernel, mem_iInter, mem_ofPred_eq, Sum.forall]
    exact ⟨fun a ↦ (spec a a).mpr (fun _ _ _ ↦ rfl),
      fun hab ↦ (spec _ _).mpr (fun j k hk ↦ ((spec _ _).mp hab j k hk).symm),
      fun hab hbc ↦ (spec _ _).mpr (fun j k hk ↦
        ((spec _ _).mp hab j k hk).trans ((spec _ _).mp hbc j k hk))⟩

private theorem winning : QagtPartQ2.ProximalPlayerAWins Point := by
  refine ⟨play,fun n h ↦ Filter.iInter_mem.mpr (fun j ↦ (biInter_finset_mem _).mpr
    (fun k _ ↦ kernel_mem k)),fun x legal ↦ Or.inr ?_⟩
  have ev (k : Key) : ∃ p, ∀ᶠ n in atTop, obs k (x n) = p := by
    by_cases h : ∃ j, k ∈ keys (x j)
    · obtain ⟨j,hj⟩ := h
      refine ⟨obs k (x (j+1)), eventually_atTop.mpr ⟨j+1,?_⟩⟩
      intro n hn
      induction n, hn using Nat.le_induction with
      | base => rfl
      | succ n hn ih =>
        have h := mem_iInter.mp (legal n) (⟨j,by omega⟩ : Fin n)
        exact (mem_iInter₂.mp h k hj).symm.trans ih
    · exact ⟨.inf, Eventually.of_forall fun n ↦ by
        simp only [obs, show k ∉ keys (x n) from fun hk ↦ h ⟨n, hk⟩, ↓reduceIte]⟩
  choose p hp using ev
  by_cases h : ∃ k, p k ≠ .inf
  · obtain ⟨k,hk⟩ := h
    refine ⟨p k,tendsto_nhds_of_eventually_eq ?_⟩
    filter_upwards [hp k] with n hn
    unfold obs at hn
    split at hn
    · exact hn
    · exact (hk hn.symm).elim
  · refine ⟨.inf,inducing.isInducing.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr ?_)⟩
    intro k
    have hk : p k = .inf := by_contra fun hh ↦ h ⟨k,hh⟩
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [hp k] with n hn
    change code (x n) k = code .inf k
    exact congrArg Label.mk (hn.trans (hk.trans (by simp [obs,keys])))

/-- Nyikos's Problem 9 has a negative answer. -/
theorem disproved : ¬ QagtPartQ2.NyikosSubmetrizableProximalMetrizable := by
  intro h
  have emb : IsEmbedding code := ⟨inducing.isInducing,code_inj⟩
  exact nonmetric (h Point ⟨_,rfl,⟨emb.t2Space, winning⟩⟩ submetric)

end TopologyByExample.OpenProblems.Solutions.TbeOp1838

end
end _Consolidated_009

-- Source: TbeOp2247/Window.lean
section _Consolidated_010

/-!
# Finite tests for Wijsman neighborhoods

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2247

open Set Filter Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2 Metric

variable {X Y : Type} [MetricSpace X] [MetricSpace Y]

/-- The Wijsman topology on the hyperspace, used locally in this file. -/
local instance instWijsmanWindow : TopologicalSpace (VietorisHyperspace Y) :=
  wijsmanTopology Y

private theorem coordinate (y : Y) :
    Continuous (fun F : VietorisHyperspace Y ↦ infDist y F.val) := by
  have h : Continuous (fun F : VietorisHyperspace Y ↦
      fun x : Y ↦ sInf (dist x '' F.val)) := continuous_induced_dom
  apply ((continuous_apply y).comp h).congr
  intro F
  exact (isGLB_infDist F.property.2).csInf_eq (F.property.2.image _)

/-- Closed sets hitting an open set form a Wijsman-open family. -/
theorem open_hits {O : Set Y} (hO : IsOpen O) :
    IsOpen {F : VietorisHyperspace Y | (F.val ∩ O).Nonempty} := by
  rw [isOpen_iff_forall_mem_open]
  rintro A ⟨y, hy, hyO⟩
  obtain ⟨r, hr, hrO⟩ := Metric.isOpen_iff.mp hO y hyO
  refine ⟨{F | infDist y F.val < r}, ?_, isOpen_lt (coordinate y) continuous_const, ?_⟩
  · intro F hF
    obtain ⟨z, hz, hz'⟩ := (infDist_lt_iff F.property.2).mp hF
    exact ⟨z, hz, hrO (by simpa only [mem_ball, dist_comm] using hz')⟩
  · simpa only [mem_ofPred_eq, infDist_zero_of_mem hy, gt_iff_lt] using hr

/-- Finite hit conditions and buffered lower distance bounds inside a neighborhood. -/
structure Window (Y : Type) [MetricSpace Y] (A : VietorisHyperspace Y)
    (U : Set (VietorisHyperspace Y)) where
  /-- Open sets that the eventual closed set must hit. -/
  needs : Finset (Set Y)
  /-- Even an unrestricted neighborhood retains a nonemptiness test. -/
  inhabited : needs.Nonempty
  /-- Each test is open and hits the current closed set. -/
  tests : ∀ O ∈ needs, IsOpen O ∧ (A.val ∩ O).Nonempty
  /-- Open lower-distance restrictions on the hyperspace. -/
  lower : Set (VietorisHyperspace Y)
  /-- The restrictions hold in a neighborhood of the current set. -/
  neighborhood : IsOpen[wijsmanTopology Y] lower ∧ A ∈ lower
  /-- Closed region containing all allowable points. -/
  safe : Set Y
  /-- Limits of allowable points remain allowable. -/
  closed_safe : IsClosed safe
  /-- The lower tests imply containment. -/
  inside : ∀ F ∈ lower, F.val ⊆ safe
  /-- Region with room to spare in the lower tests. -/
  room : Set Y
  /-- Each point of the current set has room. -/
  room_nhds : IsOpen room ∧ A.val ⊆ room
  /-- Sets formed inside the buffered region pass the lower tests. -/
  free : ∀ F : VietorisHyperspace Y, F.val ⊆ room → F ∈ lower
  /-- The closed region and the finite hit requirements imply the original tests. -/
  capture : ∀ F : VietorisHyperspace Y, F.val ⊆ safe →
    (∀ O ∈ needs, (F.val ∩ O).Nonempty) → F ∈ U

/-- Every Wijsman neighborhood admits buffered finite tests. -/
theorem window_exists {A : VietorisHyperspace Y} {U : Set (VietorisHyperspace Y)}
    (hU : IsOpen U) (hA : A ∈ U) : Nonempty (Window Y A U) := by
  classical
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  let v (y : Y) := infDist y A.val
  have eqv (F : VietorisHyperspace Y) (y : Y) : sInf (dist y '' F.val) = infDist y F.val :=
    (isGLB_infDist F.property.2).csInf_eq (F.property.2.image _)
  have hv : v ∈ V := by simpa only [mem_preimage, eqv, v] using hA
  obtain ⟨I, G, hG, hsub⟩ := isOpen_pi_iff.mp hV v hv
  choose r hr hball using fun i : ↥I ↦
    Metric.isOpen_iff.mp (hG i i.property).1 (v i) (hG i i.property).2
  let O (i : ↥I) := ball (i : Y) (v i + r i / 2)
  let needs := insert (univ : Set Y) (Finset.univ.image O)
  let safe := ⋂ i : ↥I, {y : Y | v i - r i / 2 ≤ dist (i : Y) y}
  let room := ⋂ i : ↥I, {y : Y | v i - r i / 3 < dist (i : Y) y}
  let lower := ⋂ i : ↥I, {F : VietorisHyperspace Y | v i - r i / 2 < infDist (i : Y) F.val}
  refine ⟨⟨needs, ⟨univ, Finset.mem_insert_self ..⟩, ?_, lower, ⟨?_, ?_⟩,
    safe, ?_, ?_, room, ⟨?_, ?_⟩, ?_, ?_⟩⟩
  · intro S hS
    simp only [needs, Finset.mem_insert, Finset.mem_image, Finset.mem_univ, true_and] at hS
    rcases hS with rfl | ⟨i, rfl⟩
    · exact ⟨isOpen_univ, by simpa only [subset_univ, inf_of_le_left] using A.property.2⟩
    · obtain ⟨z, hz, hz'⟩ := (infDist_lt_iff A.property.2).mp
        (show v i < v i + r i / 2 by linarith [hr i])
      exact ⟨isOpen_ball, z, hz, by simpa only [mem_ball, dist_comm, O] using hz'⟩
  · exact isOpen_iInter_of_finite fun i ↦ isOpen_lt continuous_const (coordinate (i : Y))
  · exact mem_iInter.mpr fun i ↦ show v i - r i / 2 < v i by linarith [hr i]
  · exact isClosed_iInter fun i ↦ isClosed_le continuous_const (continuous_const.dist continuous_id)
  · intro F hF y hy
    exact mem_iInter.mpr fun i ↦ (mem_iInter.mp hF i).le.trans (infDist_le_dist_of_mem hy)
  · exact isOpen_iInter_of_finite fun i ↦
      isOpen_lt continuous_const (continuous_const.dist continuous_id)
  · intro y hy
    refine mem_iInter.mpr fun i ↦ ?_
    have h : v i ≤ dist (i : Y) y := infDist_le_dist_of_mem hy
    change v i - r i / 3 < dist (i : Y) y
    linarith [hr i]
  · intro F hF
    refine mem_iInter.mpr fun i ↦ ?_
    have h : v i - r i / 3 ≤ infDist (i : Y) F.val :=
      (le_infDist F.property.2).mpr fun _ hy ↦ (mem_iInter.mp (hF hy) i).le
    change v i - r i / 2 < infDist (i : Y) F.val
    linarith [hr i]
  · intro F hsafe hhit
    apply hsub
    intro y hy
    let i : ↥I := ⟨y, hy⟩
    apply hball i
    change sInf (dist y '' F.val) ∈ ball (v i) (r i)
    rw [eqv, mem_ball, Real.dist_eq, abs_lt]
    have h₁ : v i - r i / 2 ≤ infDist y F.val :=
      (le_infDist F.property.2).mpr fun _ hz ↦ mem_iInter.mp (hsafe hz) i
    obtain ⟨z, hz, hzo⟩ := hhit (O i)
      (Finset.mem_insert_of_mem (Finset.mem_image_of_mem O (Finset.mem_univ i)))
    have h₂ : dist y z < v i + r i / 2 := by simpa [O, mem_ball, dist_comm, i] using hzo
    have h₃ : infDist y F.val ≤ dist y z := infDist_le_dist_of_mem hz
    change -r i < infDist y F.val - v i ∧ infDist y F.val - v i < r i
    constructor <;> linarith [hr i]

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2247

end
end _Consolidated_010

-- Source: TbeOp2248/ChoquetCovers.lean
section _Consolidated_011

/-!
# Locally finite covers extracted from a strong Choquet strategy

Each set in the cover comes with a legal finite history. Refining the responses to all
sufficiently small next moves gives the following cover and a parent map between the levels.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public noncomputable section

open Set Metric Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

private abbrev Move (X : Type) := X × Set X
private abbrev Strategy (X : Type) := (n : ℕ) → (Fin (n + 1) → Move X) → Set X

private def answer {X : Type} (σ : Strategy X) (m : ℕ → Move X) (n : ℕ) :=
  σ n (fun i => m i.val)

private theorem answer_congr {X : Type} (σ : Strategy X) {a b : ℕ → Move X} {n : ℕ}
    (h : ∀ k ≤ n, a k = b k) : answer σ a n = answer σ b n :=
  congrArg (σ n) (funext fun i => h _ (Nat.le_of_lt_succ i.isLt))

private def Legal {X : Type} [TopologicalSpace X] (σ : Strategy X) (m : ℕ → Move X) (n : ℕ) :=
  (∀ k ≤ n, IsOpen (m k).2 ∧ (m k).1 ∈ (m k).2) ∧
    ∀ k < n, (m (k + 1)).2 ⊆ answer σ m k

private def radius (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

private theorem radius_pos (n : ℕ) : 0 < radius n := by dsimp only [radius]; positivity

private structure Level {X : Type} [MetricSpace X] (σ : Strategy X) (n : ℕ) where
  m : X → ℕ → Move X
  piece : X → Set X
  op : ∀ i, IsOpen (piece i)
  cover : ∀ x, ∃ i, x ∈ piece i
  fin : LocallyFinite piece
  sub : ∀ i, piece i ⊆ answer σ (m i) n
  legal : ∀ i, Legal σ (m i) n
  size : ∀ i, (m i n).2 ⊆ ball (m i n).1 (radius n)

private def Valid {X : Type} [TopologicalSpace X] (σ : Strategy X) :=
  ∀ m n, Legal σ m n → IsOpen (answer σ m n) ∧
    (m n).1 ∈ answer σ m n ∧ answer σ m n ⊆ (m n).2

private theorem makeLevel {X : Type} [MetricSpace X] {σ : Strategy X} (hσ : Valid σ)
    (n : ℕ) (m : X → ℕ → Move X) (hm : ∀ i, Legal σ (m i) n)
    (hpt : ∀ i, (m i n).1 = i)
    (hsz : ∀ i, (m i n).2 ⊆ ball (m i n).1 (radius n)) :
    ∃ T : Level σ n, T.m = m := by
  have hr (i : X) := hσ (m i) n (hm i)
  have cov : ⋃ i, answer σ (m i) n = univ := iUnion_eq_univ_iff.mpr fun x =>
    ⟨x, by simpa only [hpt] using (hr x).2.1⟩
  obtain ⟨U, ho, hcov, hf, hsub⟩ := precise_refinement _ (fun i => (hr i).1) cov
  exact ⟨⟨m, U, ho, iUnion_eq_univ_iff.mp hcov, hf, hsub, hm, hsz⟩, rfl⟩

private def initial {X : Type} [MetricSpace X] {σ : Strategy X} (hσ : Valid σ) : Level σ 0 := by
  let m (x : X) (_ : ℕ) : Move X := (x, ball x (radius 0))
  exact (makeLevel hσ 0 m (fun i => ⟨fun _ _ => ⟨isOpen_ball, mem_ball_self (radius_pos 0)⟩,
    fun _ h => (Nat.not_lt_zero _ h).elim⟩) (fun _ => rfl) (fun _ => Subset.rfl)).choose

private structure Step {X : Type} [MetricSpace X] {σ : Strategy X} {n : ℕ} (T : Level σ n) where
  child : Level σ (n + 1)
  parent : X → X
  sub : ∀ i, child.piece i ⊆ T.piece (parent i)
  compatible : ∀ i k, k ≤ n → child.m i k = T.m (parent i) k

private def step {X : Type} [MetricSpace X] {σ : Strategy X} (hσ : Valid σ) {n : ℕ}
    (T : Level σ n) : Step T := by
  classical
  choose p hp using T.cover
  let U (i : X) := T.piece (p i) ∩ ball i (radius (n + 1))
  let m (i : X) := update (T.m (p i)) (n + 1) (i, U i)
  have pre (i : X) (k : ℕ) (hk : k ≤ n) : m i k = T.m (p i) k :=
    update_of_ne (by omega) ..
  have last (i : X) : m i (n + 1) = (i, U i) := update_self ..
  have legal (i : X) : Legal σ (m i) (n + 1) := by
    constructor
    · intro k hk
      rcases hk.eq_or_lt with rfl | hlt
      · rw [last]
        exact ⟨(T.op _).inter isOpen_ball, hp i, mem_ball_self (radius_pos _)⟩
      · rw [pre _ _ (by omega)]
        exact (T.legal _).1 k (by omega)
    · intro k hk
      rw [answer_congr σ (fun j hj => pre i j (by omega))]
      rcases (show k ≤ n by omega).eq_or_lt with rfl | hlt
      · rw [last]
        exact inter_subset_left.trans (T.sub _)
      · rw [pre _ _ (by omega)]
        exact (T.legal _).2 _ hlt
  have e := makeLevel hσ (n + 1) m legal (fun i => by rw [last])
    (fun i => by rw [last]; exact inter_subset_right)
  let C := e.choose
  have eqm : C.m = m := e.choose_spec
  refine ⟨C, p, fun i => ?_, fun i k hk => eqm ▸ pre i k hk⟩
  apply (C.sub i).trans
  apply (hσ _ _ (C.legal i)).2.2.trans
  rw [eqm, last]
  exact inter_subset_left

private def levels {X : Type} [MetricSpace X] {σ : Strategy X} (hσ : Valid σ) :
    (n : ℕ) → Level σ n
  | 0 => initial hσ
  | n + 1 => (step hσ (levels hσ n)).child

/-- A strong Choquet strategy gives locally finite refining covers. Along every coherent
branch, all sets in the covers approach one common point of the original space. -/
theorem exists_choquet_covers {X : Type} [MetricSpace X] (h : QagtPartQ2.IsStronglyChoquet X) :
    ∃ (U : ℕ → X → Set X) (p : ℕ → X → X),
      (∀ n i, IsOpen (U n i)) ∧ (∀ n x, ∃ i, x ∈ U n i) ∧
      (∀ n, LocallyFinite (U n)) ∧ (∀ n i, U (n + 1) i ⊆ U n (p n i)) ∧
      ∀ (a : ℕ → X), (∀ n, p n (a (n + 1)) = a n) →
        ∃ x, ∀ n y, y ∈ U n (a n) → dist y x ≤ 2 / ((n : ℝ) + 1) := by
  rcases h with ⟨σ, hσ⟩
  have hv : Valid σ := fun m n hl => (hσ (fun i => (m i).1) (fun i => (m i).2)).1 n hl.1 hl.2
  let T := levels hv
  let P (n : ℕ) := step hv (T n)
  refine ⟨fun n => (T n).piece, fun n => (P n).parent, fun n => (T n).op, fun n => (T n).cover,
    fun n => (T n).fin, fun n => (P n).sub, ?_⟩
  intro a ha
  let m (k : ℕ) := (T k).m (a k) k
  have he (k n : ℕ) (hkn : k ≤ n) : (T n).m (a n) k = m k := by
    induction n, hkn using Nat.le_induction with
    | base => rfl
    | succ n hn ih =>
      exact ((P n).compatible _ _ hn).trans
        ((congrArg (fun j => (T n).m j k) (ha n)).trans ih)
  have hAns (n : ℕ) : answer σ ((T n).m (a n)) n = answer σ m n :=
    answer_congr σ (fun k hk => he k n hk)
  have ok : ∀ n, IsOpen (m n).2 ∧ (m n).1 ∈ (m n).2 := fun n => ((T n).legal _).1 n le_rfl
  have nested (n : ℕ) : (m (n + 1)).2 ⊆ answer σ m n := by
    apply ((T (n + 1)).legal (a (n + 1))).2 n (by omega) |>.trans
    exact (answer_congr σ (fun k hk => he k (n + 1) (by omega))).subset
  obtain ⟨x, hx⟩ := (hσ (fun i => (m i).1) (fun i => (m i).2)).2 ok nested
  refine ⟨x, fun n y hy => ?_⟩
  have incl := ((hv _ _ ((T n).legal (a n))).2.2).trans ((T n).size (a n))
  have hy' := incl ((T n).sub _ hy)
  have hm : x ∈ answer σ m n := mem_iInter.mp hx n
  have hx' := incl (by rwa [hAns n])
  have hdist := dist_triangle_right y x ((T n).m (a n) n).1
  change dist y _ < 1 / _ at hy'
  change dist x _ < 1 / _ at hx'
  apply (hdist.trans (add_le_add hy'.le hx'.le)).trans_eq
  ring

end TopologyByExample.OpenProblems.Solutions.TbeOp2248

end
end _Consolidated_011

-- Source: TbeOp2248/ChoquetInheritance.lean
section _Consolidated_012

/-!
# Strong Choquet games on G-delta subspaces

Lift each open move to the ambient space and intersect it with the preceding response and the
current member of the G-delta presentation. A common point of the ambient responses then
belongs to the embedded space.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

private abbrev Moves (X : Type) := ℕ → X × Set X

private abbrev Replies (Y : Type) := (n : ℕ) → (Fin (n + 1) → Y × Set Y) → Set Y

private def rooms {X Y : Type} (e : X → Y) (O : Set X → Set Y) (G : ℕ → Set Y)
    (σ : Replies Y) (m : Moves X) : (n : ℕ) → Set Y
  | 0 => O (m 0).2 ∩ G 0
  | n + 1 => (O (m (n + 1)).2 ∩ G (n + 1)) ∩
      σ n (fun i => (e (m i.val).1, rooms e O G σ m i.val))
termination_by n => n
decreasing_by exact i.isLt

private def reply {X Y : Type} (e : X → Y) (O : Set X → Set Y) (G : ℕ → Set Y)
    (σ : Replies Y) (m : Moves X) (n : ℕ) : Set Y :=
  σ n (fun i => (e (m i.val).1, rooms e O G σ m i.val))

private theorem rooms_eq {X Y : Type} (e : X → Y) (O : Set X → Set Y) (G : ℕ → Set Y)
    (σ : Replies Y) {m m' : Moves X} (n : ℕ) (hm : ∀ k ≤ n, m k = m' k) :
    rooms e O G σ m n = rooms e O G σ m' n := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    cases n with
    | zero => rw [rooms, rooms, hm 0 le_rfl]
    | succ n =>
      rw [rooms, rooms, hm _ le_rfl]
      congr 1
      apply congrArg (σ n)
      funext i
      have he := hm i.val (by omega)
      exact Prod.ext (congrArg (fun z : X × Set X => e z.1) he)
        (ih _ (by omega) (fun k hk => hm k (by omega)))

private theorem reply_eq {X Y : Type} (e : X → Y) (O : Set X → Set Y) (G : ℕ → Set Y)
    (σ : Replies Y) {m m' : Moves X} (n : ℕ) (hm : ∀ k ≤ n, m k = m' k) :
    reply e O G σ m n = reply e O G σ m' n := by
  apply congrArg (σ n)
  funext i
  have he := hm i.val (by omega)
  exact Prod.ext (congrArg (fun z : X × Set X => e z.1) he)
    (rooms_eq _ _ _ _ _ (fun k hk => hm k (by omega)))

/-- The strong Choquet property is inherited by an embedded G-delta subspace. -/
theorem stronglyChoquet_of_embedding {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsEmbedding f) (hr : IsGδ (range f))
    (hy : QagtPartQ2.IsStronglyChoquet Y) : QagtPartQ2.IsStronglyChoquet X := by
  classical
  obtain ⟨σ, hs⟩ := hy
  obtain ⟨G, hg, hG⟩ := hr.eq_iInter_nat
  let O (U : Set X) := if h : IsOpen U then (hf.isInducing.isOpen_iff.mp h).choose else ∅
  have op (U : Set X) (h : IsOpen U) : IsOpen (O U) ∧ f ⁻¹' O U = U := by
    simpa only [O, dite_eq_left h] using (hf.isInducing.isOpen_iff.mp h).choose_spec
  have fG (x : X) (n : ℕ) : f x ∈ G n := mem_iInter.mp (hG ▸ mem_range_self x) n
  let τ (n : ℕ) (u : Fin (n + 1) → X × Set X) :=
    f ⁻¹' reply f O G σ (fun k => u ⟨min k n, by omega⟩) n
  refine ⟨τ, fun x U => ?_⟩
  let m : Moves X := fun n => (x n, U n)
  let A := rooms f O G σ m
  let B := reply f O G σ m
  let V (n : ℕ) := τ n (fun i => (x i.val, U i.val))
  have tr (n : ℕ) : V n = f ⁻¹' B n := by
    apply congrArg (preimage f)
    apply reply_eq
    intro k hk
    simp only [min_eq_left hk, m]
  have link (n : ℕ) : A (n + 1) = (O (U (n + 1)) ∩ G (n + 1)) ∩ B n := by
    dsimp only [A, B, m, reply]
    rw [rooms]
  have nest (n : ℕ) : A (n + 1) ⊆ B n := link n ▸ inter_subset_right
  have subO (n : ℕ) : A n ⊆ O (U n) ∩ G n := by
    cases n with
    | zero => change rooms _ _ _ _ _ 0 ⊆ _; rw [rooms]
    | succ n => rw [link]; exact inter_subset_left
  have ok (n : ℕ) (hU : ∀ i ≤ n, IsOpen (U i) ∧ x i ∈ U i)
      (hn : ∀ i < n, U (i + 1) ⊆ V i) : IsOpen (A n) ∧ f (x n) ∈ A n := by
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      have hm := op _ (hU n le_rfl).1
      have hp : f (x n) ∈ O (U n) := (Set.ext_iff.mp hm.2 _).mpr (hU n le_rfl).2
      cases n with
      | zero =>
        change IsOpen (rooms _ _ _ _ _ 0) ∧ _ ∈ rooms _ _ _ _ _ 0
        rw [rooms]
        exact ⟨hm.1.inter (hg 0), hp, fG _ _⟩
      | succ n =>
        have hk := (hs (fun k => f (x k)) A).1 n
          (fun i hi => ih i (by omega) (fun k hk => hU k (by omega))
            (fun k hk => hn k (by omega))) (fun i _ => nest i)
        rw [link]
        exact ⟨(hm.1.inter (hg _)).inter hk.1, ⟨hp, fG _ _⟩,
          (Set.ext_iff.mp (tr n) _).mp (hn n (by omega) (hU _ le_rfl).2)⟩
  constructor
  · intro n hU hn
    have hB := (hs (fun k => f (x k)) A).1 n
      (fun k hk => ok k (fun j hj => hU j (by omega)) (fun j hj => hn j (by omega)))
      (fun i _ => nest i)
    change IsOpen (V n) ∧ x n ∈ V n ∧ V n ⊆ U n
    rw [tr]
    refine ⟨hB.1.preimage hf.continuous, hB.2.1, ?_⟩
    rw [← (op _ (hU n le_rfl).1).2]
    exact preimage_mono (hB.2.2.trans ((subO n).trans inter_subset_left))
  · intro hU hn
    have hA (n : ℕ) := ok n (fun i _ => hU i) (fun i _ => hn i)
    obtain ⟨y, hy⟩ := (hs (fun k => f (x k)) A).2 hA nest
    have hyB (n : ℕ) : y ∈ B n := mem_iInter.mp hy n
    have hyr : y ∈ range f := by
      rw [hG]
      apply mem_iInter.mpr
      intro n
      have hh := (hs (fun k => f (x k)) A).1 n (fun i _ => hA i) (fun i _ => nest i)
      exact (subO n (hh.2.2 (hyB n))).2
    obtain ⟨z, rfl⟩ := hyr
    refine ⟨z, mem_iInter.mpr fun n => ?_⟩
    change z ∈ V n
    rw [tr]
    exact hyB n

end TopologyByExample.OpenProblems.Solutions.TbeOp2248

end
end _Consolidated_012

-- Source: TbeOp2248/ProbeSingletons.lean
section _Consolidated_013

/-!
# Detecting the singletons of a closed subspace in a Wijsman topology

The distance coordinates from the probes give neighborhoods of a target singleton in which
every closed set is confined to a small ball. Such neighborhoods at countably many scales
make the singleton embedding of the closed target a G-delta embedding.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

variable {X : Type} [MetricSpace X]

/-- The distance-coordinate topology on the closed sets of the given topological space. -/
@[instance_reducible] def distanceTopology (D : X → X → ℝ) :
    TopologicalSpace (VietorisHyperspace X) :=
  TopologicalSpace.induced
    (fun F : VietorisHyperspace X ↦ fun p ↦ sInf (D p '' F.val)) inferInstance

private def sing (x : X) : VietorisHyperspace X := ⟨{x}, isClosed_singleton, singleton_nonempty x⟩

/-- A distance probe for every member of a dense family of centers makes the singleton
copy of the closed target a G-delta subspace in the distance-coordinate topology. -/
theorem singleton_target {Y P : Set X} (hY : IsClosed Y) (c : P → Y) (hc : DenseRange c)
    (D : X → X → ℝ) (hD : ∀ x, Continuous (D x)) (hn : ∀ p x, 0 ≤ D p x)
    (upper : ∀ (p : P) (x : X), D p x ≤ 1 - min (dist x (c p).val) (1 / 4))
    (lower : ∀ (p : P) (y : Y), 1 - min (dist y.val (c p).val) (1 / 4) ≤ D p y) :
    ∃ f : Y → VietorisHyperspace X,
      @IsEmbedding _ _ _ (distanceTopology D) f ∧ @IsGδ _ (distanceTopology D) (range f) := by
  let : TopologicalSpace (VietorisHyperspace X) := distanceTopology D
  let f (y : Y) := sing y.val
  let g (F : VietorisHyperspace X) (x : X) := sInf (D x '' F.val)
  have eval (y : Y) (x : X) : g (f y) x = D x y := by simp only [sing, image_singleton,
      csInf_singleton, g, f]
  have hsing : Continuous f := by
    apply continuous_induced_rng.mpr
    apply continuous_pi
    intro x
    exact ((hD x).comp continuous_subtypeVal).congr fun y ↦ (eval y x).symm
  have hinj : Function.Injective f := by
    intro x y h
    exact Subtype.ext (singleton_injective (congrArg Subtype.val h))
  have obtainU (y : Y) (ε : ℝ) (he : 0 < ε) :
      ∃ U : Set (VietorisHyperspace X), IsOpen U ∧ f y ∈ U ∧
        ∀ F ∈ U, ∀ z ∈ F.val, dist y.val z < ε := by
    let r := min (ε / 4) (1 / 8)
    have hr : 0 < r := lt_min (by positivity) (by norm_num)
    obtain ⟨p, hp⟩ := hc.exists_dist_lt y hr
    change dist y.val (c p).val < r at hp
    let U := {F : VietorisHyperspace X | 1 - r < g F p}
    have hg : Continuous g := continuous_induced_dom
    refine ⟨U, isOpen_lt continuous_const ((continuous_apply p.val).comp hg), ?_, ?_⟩
    · change 1 - r < g (f y) p
      rw [eval]
      linarith [lower p y, min_le_left (dist y.val (c p).val) (1 / 4)]
    · intro F hF z hz
      change 1 - r < g F p at hF
      have hb : BddBelow (D p.val '' F.val) :=
        ⟨0, by rintro _ ⟨a, -, rfl⟩; exact hn _ _⟩
      have hle : g F p ≤ D p z := csInf_le hb (mem_image_of_mem _ hz)
      have hsmall : min (dist z (c p).val) (1 / 4) < r := by linarith [upper p z]
      rcases min_lt_iff.mp hsmall with hs | hs
      · linarith [dist_triangle_right y.val z (c p).val, min_le_left (ε / 4) (1 / 8)]
      · linarith [min_le_right (ε / 4) (1 / 8)]
  have hemb : IsEmbedding f := by
    apply IsEmbedding.mk' f hinj
    intro y
    apply le_antisymm _ (map_le_iff_le_comap.mp hsing.continuousAt)
    apply nhds_basis_ball.ge_iff.mpr
    intro r hr
    obtain ⟨U, hU, hy, hsub⟩ := obtainU y r hr
    apply mem_of_superset (preimage_mem_comap (hU.mem_nhds hy))
    intro z hz
    exact mem_ball.mpr (dist_comm z y ▸ hsub (f z) hz _ (mem_singleton _))
  choose U hU hmem hrestrict using fun (y : Y) (n : ℕ) ↦
    obtainU y (1 / (n + 1 : ℝ)) (by positivity)
  refine ⟨f, hemb, ?_⟩
  have heq : range f = ⋂ n, ⋃ y, U y n := by
    ext F
    constructor
    · rintro ⟨y, rfl⟩
      exact mem_iInter.mpr fun n ↦ mem_iUnion.mpr ⟨y, hmem y n⟩
    · intro h
      obtain ⟨a, ha⟩ := F.property.2
      have close (n : ℕ) : ∃ y : Y, ∀ z ∈ F.val, dist y.val z < 1 / (n + 1 : ℝ) := by
        obtain ⟨y, hy⟩ := mem_iUnion.mp (mem_iInter.mp h n)
        exact ⟨y, hrestrict y n F hy⟩
      have haY : a ∈ Y := by
        rw [← hY.closure_eq, Metric.mem_closure_iff]
        intro ε hε
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
        obtain ⟨y, hy⟩ := close n
        exact ⟨y, y.property, dist_comm a y.val ▸ (hy a ha).trans hn⟩
      refine ⟨⟨a, haY⟩, Subtype.ext (Subset.antisymm (singleton_subset_iff.mpr ha) ?_)⟩
      intro b hb
      apply mem_singleton_iff.mpr
      apply dist_eq_zero.mp
      by_contra! H
      have hd : 0 < dist b a := lt_of_le_of_ne dist_nonneg (Ne.symm H)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hd)
      obtain ⟨y, hy⟩ := close n
      linarith [dist_triangle_left b a y.val, hy a ha, hy b hb]
  rw [heq]
  exact IsGδ.iInter_of_isOpen fun n ↦ isOpen_iUnion fun y ↦ hU y n

end TopologyByExample.OpenProblems.Solutions.TbeOp2248

end
end _Consolidated_013

-- Source: TbeOp2421.lean
section _Consolidated_014

/-!
# The image of a Dugundji compactum under a quotient map `G → G/H` need not be Dugundji

We disprove `QagtPartQ2.ArhangelskiiQuotientImageDugundjiCompact`, the question whether, for a
Hausdorff topological group `G`, a compact subgroup `H` and the quotient map `q : G → G/H`, the
image `q(F)` of every Dugundji compactum `F ⊆ G` is a Dugundji compactum. Here a compact
Hausdorff space is Dugundji when it is an absolute extensor for compact spaces of covering
dimension zero.

## Construction

Let `C₂` be the group of order two, `I = ℝ` and `J = (I ⊕ I) ⊕ 1`. Take `G = C₂ ^ J`, a compact
Hausdorff topological group, `H` the subgroup of functions trivial on `I ⊕ I` (of order two),
`Q = C₂ ^ (I ⊕ I)` and `q : G → Q` the restriction map. It is continuous and has a continuous
section, so it is a quotient map, and its fibres are the cosets of `H`.

Let `F` consist of the `g ∈ G` with `g(*) = 1` that are trivial on the right copy of `I`, together
with those with `g(*) ≠ 1` that are trivial on the left copy.

* In a space of covering dimension zero two disjoint closed sets are separated by a clopen set:
  a refinement of order at most one of the cover by their complements consists of pairwise
  disjoint, hence clopen, sets, and the union of those meeting the first set separates them.
  Extending coordinatewise, every cube `C₂ ^ K` is Dugundji.
* `F` is a retract of `G` (trivialise the right or the left copy according to the value at `*`),
  so `F` is Dugundji.
* `q(F)` is the set `W` of points of `Q` trivial on one of the two copies. If `W` were Dugundji, the
  identity of `W` would extend to a retraction `r : Q → W`, since `Q` has covering dimension zero.
  Let `aᵢ` and `bⱼ` be the points of `Q` that are non-trivial only at the left coordinate `i`,
  respectively the right coordinate `j`. By continuity of `r` at `aᵢ ∈ W` there is a finite set
  `Sᵢ` of coordinates such that `r(x)` is non-trivial at the left coordinate `i` whenever `x`
  agrees with `aᵢ` on `Sᵢ`; similarly `Tⱼ` for `bⱼ`. As `I` is uncountable, some right coordinate
  `j` lies outside `S_{e(n)}` for every `n`, where `e : ℕ → I` is injective, and then some
  `i = e(n)` has its left coordinate outside the finite set `Tⱼ`. The point `aᵢ bⱼ` then agrees
  with `aᵢ` on `Sᵢ` and with `bⱼ` on `Tⱼ`, so `r(aᵢ bⱼ)` is non-trivial on both copies, and is not
  in `W`.

## References and sources

* A. V. Arhangel'skii, *Coset spaces, algebraically structured mappings, and problems on
  homogeneity, 1*, Questions and Answers in General Topology 35 (2017), Problem 5.2, p. 96
  (read).

The answer is elementary for the question as printed (here `H` has order two). No published
source recording it was found. The construction was proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean; the
presentation (cube retract, clopen separation) is the agents' own. Not claimed as new (it may
well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2421

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2

/-! ### Clopen separation in spaces of covering dimension zero -/

/-- In a space of covering dimension `0`, two disjoint closed sets are separated by a clopen
set. -/
theorem exists_isClopen_of_coveringDimLe_zero {Z : Type*} [TopologicalSpace Z]
    (hZ : CoveringDimLe 0 Z) {A B : Set Z} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : Disjoint A B) : ∃ O : Set Z, IsClopen O ∧ A ⊆ O ∧ Disjoint O B := by
  classical
  obtain ⟨m, V, hV, hcov, hord⟩ := hZ 2 ![Aᶜ, Bᶜ]
    (fun i ↦ by fin_cases i <;> simp [hA.isOpen_compl, hB.isOpen_compl])
    (by
      refine eq_univ_of_forall fun x ↦ ?_
      by_cases hx : x ∈ A
      · exact mem_iUnion.2 ⟨1, by simpa using disjoint_left.1 hAB hx⟩
      · exact mem_iUnion.2 ⟨0, by simpa using hx⟩)
  have hdisj : ∀ x j j', x ∈ V j → x ∈ V j' → j = j' := fun x _ _ hj hj' ↦
    (Set.ncard_le_one_iff (toFinite _)).1 (hord x) hj hj'
  have hcov' : ∀ x, ∃ j, x ∈ V j := fun x ↦ mem_iUnion.1 (hcov ▸ mem_univ x)
  -- The members of the refinement are pairwise disjoint and cover, hence clopen.
  have hclopen : ∀ j, IsClopen (V j) := by
    intro j
    refine ⟨?_, (hV j).1⟩
    have : (V j)ᶜ = ⋃ j' ∈ ({j}ᶜ : Set (Fin m)), V j' := by
      ext x
      simp only [mem_compl_iff, mem_iUnion, mem_singleton_iff, exists_prop]
      constructor
      · intro hx
        obtain ⟨j', hj'⟩ := hcov' x
        exact ⟨j', fun h ↦ hx (h ▸ hj'), hj'⟩
      · rintro ⟨j', hne, hj'⟩ hx
        exact hne (hdisj x j' j hj' hx)
    rw [← isOpen_compl_iff, this]
    exact isOpen_biUnion fun j' _ ↦ (hV j').1
  refine ⟨⋃ j, if (V j ∩ A).Nonempty then V j else ∅,
    isClopen_iUnion_of_finite fun j ↦ ?_, fun x hx ↦ ?_, disjoint_left.2 fun x hx hxB ↦ ?_⟩
  · split_ifs
    · exact hclopen j
    · exact isClopen_empty
  · obtain ⟨j, hj⟩ := hcov' x
    exact mem_iUnion.2 ⟨j, by rw [ite_eq_left ⟨x, hj, hx⟩]; exact hj⟩
  · obtain ⟨j, hj⟩ := mem_iUnion.1 hx
    split_ifs at hj with hne
    · obtain ⟨y, hyV, hyA⟩ := hne
      obtain ⟨i, hi⟩ := (hV j).2
      fin_cases i
      · exact (by simpa using hi : V j ⊆ Aᶜ) hyV hyA
      · exact (by simpa using hi : V j ⊆ Bᶜ) hj hxB
    · exact hj

/-! ### Cubes over the group of order two -/

/-- The group of order two, written multiplicatively, with the discrete topology. -/
abbrev C2 := Multiplicative (ZMod 2)

/-- The non-identity element of `C2`. -/
def u : C2 := Multiplicative.ofAdd 1

/-- Every element of `C2` is `1` or `u`. -/
theorem c2_cases (m : C2) : m = 1 ∨ m = u := by
  revert m
  decide

/-- The element `u` is not the identity. -/
theorem u_ne_one : u ≠ 1 := by
  decide

/-- Cubes `K → C2` are absolute extensors for spaces of covering dimension `0`. -/
theorem cube_extend {K Z : Type*} [TopologicalSpace Z] (hZ : CoveringDimLe 0 Z) {C : Set Z}
    (hC : IsClosed C) (f : C → K → C2) (hf : Continuous f) :
    ∃ g : Z → K → C2, Continuous g ∧ ∀ c : C, g c = f c := by
  classical
  have hcl : ∀ (k : K) (m : C2), IsClosed (((↑) : C → Z) '' {c | f c k = m}) := fun k _ ↦
    hC.isClosedEmbedding_subtypeVal.isClosedMap _
      (isClosed_singleton.preimage ((continuous_apply k).comp hf))
  have hsep : ∀ k, ∃ O : Set Z, IsClopen O ∧ ((↑) : C → Z) '' {c | f c k = u} ⊆ O ∧
      Disjoint O (((↑) : C → Z) '' {c | f c k = 1}) := fun k ↦
    exists_isClopen_of_coveringDimLe_zero hZ (hcl k u) (hcl k 1) (by
      refine disjoint_left.2 ?_
      rintro _ ⟨c, hc, rfl⟩ ⟨c', hc', hcc'⟩
      rw [Subtype.val_injective hcc'] at hc'
      exact u_ne_one (hc.symm.trans hc'))
  choose O hO hAO hOB using hsep
  refine ⟨fun z k ↦ if z ∈ O k then u else 1, continuous_pi fun k ↦ ?_,
    fun c ↦ funext fun k ↦ ?_⟩
  · exact continuous_const.if (fun a ha ↦ by simp [(hO k).frontier_eq] at ha) continuous_const
  · change (if (c : Z) ∈ O k then u else 1) = f c k
    rcases c2_cases (f c k) with h | h
    · rw [ite_eq_right fun hc ↦ disjoint_left.1 (hOB k) hc ⟨c, h, rfl⟩, h]
    · rw [ite_eq_left (hAO k ⟨c, h, rfl⟩), h]

/-- Every open set of a cube `ι → C2` containing `f` contains all the points agreeing with `f` on
some finite set of coordinates. -/
theorem exists_finset_of_isOpen {ι : Type*} {U : Set (ι → C2)} (hU : IsOpen U) {f : ι → C2}
    (hf : f ∈ U) : ∃ S : Finset ι, ∀ x : ι → C2, (∀ s ∈ S, x s = f s) → x ∈ U := by
  obtain ⟨S, t, ht, hsub⟩ := isOpen_pi_iff.1 hU f hf
  exact ⟨S, fun x hx ↦ hsub fun s hs ↦ by rw [hx s hs]; exact (ht s hs).2⟩

/-! ### The group, the subgroup and the quotient -/

/-- The coordinates of the cube `G`: two copies of `ℝ` and one extra point. -/
abbrev J := (ℝ ⊕ ℝ) ⊕ Unit

/-- The compact group `G = C2 ^ J`. -/
abbrev G := J → C2

/-- The quotient cube `Q = C2 ^ (ℝ ⊕ ℝ)`. -/
abbrev Q := ℝ ⊕ ℝ → C2

/-- The restriction map `q : G → Q`. -/
def q (g : G) : Q := fun x ↦ g (Sum.inl x)

/-- The subgroup of `G` of functions trivial on `ℝ ⊕ ℝ`, of order two. -/
def H : Subgroup G where
  carrier := {g | ∀ x, g (Sum.inl x) = 1}
  mul_mem' {a b} ha hb x := by simp only [Pi.mul_apply, ha x, hb x, mul_one]
  one_mem' _ := rfl
  inv_mem' {a} ha x := by simp only [Pi.inv_apply, ha x, inv_one]

/-- The subgroup `H` is compact. -/
theorem isCompact_H : IsCompact (H : Set G) := by
  refine IsClosed.isCompact ?_
  change IsClosed {g : G | ∀ x, g (Sum.inl x) = 1}
  simp only [ofPred_forall]
  exact isClosed_iInter fun x ↦ isClosed_eq (continuous_apply _) continuous_const

/-- The restriction map is a quotient map: it has a continuous section. -/
theorem isQuotientMap_q : IsQuotientMap q := by
  refine IsQuotientMap.of_inverse (f := fun y : Q ↦ (Sum.elim y 1 : G)) ?_ ?_ fun _ ↦ rfl
  · refine continuous_pi fun j ↦ ?_
    rcases j with x | t
    · exact continuous_apply x
    · exact continuous_const
  · exact continuous_pi fun x ↦ continuous_apply _

/-- The fibres of `q` are the cosets of `H`. -/
theorem q_eq_iff (g₁ g₂ : G) : q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H := by
  change _ ↔ ∀ x, (g₁⁻¹ * g₂) (Sum.inl x) = 1
  simp only [Pi.mul_apply, Pi.inv_apply, inv_mul_eq_one, funext_iff, q]

/-! ### The Dugundji compactum `F` -/

/-- The subset `F` of `G`: points with value `1` at the extra coordinate that are trivial on the
right copy of `ℝ`, and points with value `u` there that are trivial on the left copy. -/
def F : Set G :=
  {g | g (Sum.inr ()) = 1 ∧ ∀ i, g (Sum.inl (Sum.inr i)) = 1} ∪
    {g | g (Sum.inr ()) = u ∧ ∀ i, g (Sum.inl (Sum.inl i)) = 1}

/-- Trivialise the right copy of `ℝ`. -/
def killRight (g : G) : G :=
  Sum.elim (Sum.elim (fun i ↦ g (Sum.inl (Sum.inl i))) 1) fun t ↦ g (Sum.inr t)

/-- Trivialise the left copy of `ℝ`. -/
def killLeft (g : G) : G :=
  Sum.elim (Sum.elim 1 fun i ↦ g (Sum.inl (Sum.inr i))) fun t ↦ g (Sum.inr t)

/-- The retraction of `G` onto `F`. -/
def retr (g : G) : G :=
  if g (Sum.inr ()) = 1 then killRight g else killLeft g

/-- Trivialising the right copy is continuous. -/
theorem continuous_killRight : Continuous killRight := by
  refine continuous_pi fun j ↦ ?_
  rcases j with (i | i) | t
  · exact continuous_apply _
  · exact continuous_const
  · exact continuous_apply _

/-- Trivialising the left copy is continuous. -/
theorem continuous_killLeft : Continuous killLeft := by
  refine continuous_pi fun j ↦ ?_
  rcases j with (i | i) | t
  · exact continuous_const
  · exact continuous_apply _
  · exact continuous_apply _

/-- The retraction is continuous. -/
theorem continuous_retr : Continuous retr := by
  have hcl : IsClopen {g : G | g (Sum.inr ()) = 1} :=
    (isClopen_discrete {(1 : C2)}).preimage (continuous_apply _)
  exact continuous_killRight.if (fun a ha ↦ by simp [hcl.frontier_eq] at ha) continuous_killLeft

/-- The retraction takes values in `F`. -/
theorem retr_mem (g : G) : retr g ∈ F := by
  unfold retr
  split_ifs with h
  · exact Or.inl ⟨h, fun _ ↦ rfl⟩
  · exact Or.inr ⟨(c2_cases _).resolve_left h, fun _ ↦ rfl⟩

/-- The retraction fixes `F`. -/
theorem retr_fix (g : G) (hg : g ∈ F) : retr g = g := by
  rcases hg with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · rw [retr, ite_eq_left h1]
    funext j
    rcases j with (i | i) | t
    · rfl
    · exact (h2 i).symm
    · rfl
  · rw [retr, ite_eq_right (h1 ▸ u_ne_one)]
    funext j
    rcases j with (i | i) | t
    · exact (h2 i).symm
    · rfl
    · rfl

/-- The set `F` is closed in `G`. -/
theorem isClosed_F : IsClosed F := by
  have : F = {g | retr g = g} :=
    Set.ext fun g ↦ ⟨retr_fix g, fun h ↦ by have := retr_mem g; rwa [h] at this⟩
  rw [this]
  exact isClosed_eq continuous_retr continuous_id

/-- The set `F` is a Dugundji compactum, as a retract of the cube `G`. -/
theorem isDugundjiCompact_F : IsDugundjiCompact F := by
  refine ⟨isCompact_iff_compactSpace.1 isClosed_F.isCompact, inferInstance, ?_⟩
  intro Z _ _ _ hZ C hC f hf
  obtain ⟨g, hg, hgf⟩ := cube_extend hZ hC (fun c ↦ (f c : G)) (continuous_subtypeVal.comp hf)
  refine ⟨fun z ↦ ⟨retr (g z), retr_mem _⟩, (continuous_retr.comp hg).subtype_mk _,
    fun c ↦ Subtype.ext ?_⟩
  change retr (g c) = f c
  rw [hgf c]
  exact retr_fix _ (f c).property

/-! ### The image `q '' F` is not Dugundji -/

/-- The cube `Q` has covering dimension `0`. -/
theorem coveringDimLe_zero_Q : CoveringDimLe 0 Q := by
  intro k U hUo hUcov
  obtain ⟨V, hVo, hVU, hVcov, hord⟩ :=
    TopologyByExample.PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := Q)
      k U hUo hUcov
  exact ⟨k, V, fun j ↦ ⟨hVo j, j, hVU j⟩, hVcov, hord⟩

/-- The image `q '' F` is not a Dugundji compactum. -/
theorem not_isDugundjiCompact_image : ¬ IsDugundjiCompact (q '' F) := by
  classical
  rintro ⟨hcpt, -, hext⟩
  have hWc : IsClosed (q '' F) := (isCompact_iff_compactSpace.2 hcpt).isClosed
  obtain ⟨r, hr, hrid⟩ :=
    hext Q inferInstance inferInstance coveringDimLe_zero_Q _ hWc id continuous_id
  have hrc : Continuous fun x ↦ (r x : Q) := continuous_subtypeVal.comp hr
  have hfix : ∀ y ∈ q '' F, (r y : Q) = y := fun y hy ↦ congrArg Subtype.val (hrid ⟨y, hy⟩)
  -- Every point of `q '' F` is trivial on one of the two copies of `ℝ`.
  have hrW : ∀ x, (∀ i, (r x : Q) (Sum.inl i) = 1) ∨ (∀ j, (r x : Q) (Sum.inr j) = 1) := by
    intro x
    obtain ⟨g, hg, hgx⟩ := (r x).property
    rcases hg with ⟨-, h⟩ | ⟨-, h⟩
    · exact Or.inr fun j ↦ by rw [← hgx]; exact h j
    · exact Or.inl fun i ↦ by rw [← hgx]; exact h i
  have ha : ∀ i : ℝ, Pi.mulSingle (Sum.inl i) u ∈ q '' F := fun i ↦
    ⟨Sum.elim (Pi.mulSingle (Sum.inl i) u) 1,
      Or.inl ⟨rfl, fun _ ↦ Pi.mulSingle_eq_of_ne (by simp) _⟩, rfl⟩
  have hb : ∀ j : ℝ, Pi.mulSingle (Sum.inr j) u ∈ q '' F := fun j ↦
    ⟨Sum.elim (Pi.mulSingle (Sum.inr j) u) fun _ ↦ u,
      Or.inr ⟨rfl, fun _ ↦ Pi.mulSingle_eq_of_ne (by simp) _⟩, rfl⟩
  -- Continuity of `r` at the points `aᵢ` and `bⱼ`.
  have hS : ∀ i : ℝ, ∃ S : Finset (ℝ ⊕ ℝ), ∀ x : Q,
      (∀ s ∈ S, x s = (Pi.mulSingle (Sum.inl i) u : Q) s) → (r x : Q) (Sum.inl i) = u := by
    intro i
    obtain ⟨S, hS⟩ := exists_finset_of_isOpen ((isOpen_discrete {u}).preimage
      ((continuous_apply (Sum.inl i)).comp hrc)) (by
        change (r _ : Q) (Sum.inl i) = u
        rw [hfix _ (ha i)]
        simp only [Pi.mulSingle_eq_same])
    exact ⟨S, hS⟩
  have hT : ∀ j : ℝ, ∃ T : Finset (ℝ ⊕ ℝ), ∀ x : Q,
      (∀ s ∈ T, x s = (Pi.mulSingle (Sum.inr j) u : Q) s) → (r x : Q) (Sum.inr j) = u := by
    intro j
    obtain ⟨S, hS⟩ := exists_finset_of_isOpen ((isOpen_discrete {u}).preimage
      ((continuous_apply (Sum.inr j)).comp hrc)) (by
        change (r _ : Q) (Sum.inr j) = u
        rw [hfix _ (hb j)]
        simp only [Pi.mulSingle_eq_same])
    exact ⟨S, hS⟩
  choose S hS using hS
  choose T hT using hT
  -- The point `aᵢ bⱼ` is sent outside `q '' F` when `j ∉ Sᵢ` and `i ∉ Tⱼ`.
  have hc : ∀ i j : ℝ, Sum.inr j ∉ S i → Sum.inl i ∉ T j → False := by
    intro i j hj hi
    have h1 := hS i (Pi.mulSingle (Sum.inl i) u * Pi.mulSingle (Sum.inr j) u) fun s hs ↦ by
      have hne : s ≠ Sum.inr j := fun h ↦ hj (h ▸ hs)
      rw [Pi.mul_apply, Pi.mulSingle_eq_of_ne hne, mul_one]
    have h2 := hT j (Pi.mulSingle (Sum.inl i) u * Pi.mulSingle (Sum.inr j) u) fun s hs ↦ by
      have hne : s ≠ Sum.inl i := fun h ↦ hi (h ▸ hs)
      rw [Pi.mul_apply, Pi.mulSingle_eq_of_ne hne, one_mul]
    rcases hrW (Pi.mulSingle (Sum.inl i) u * Pi.mulSingle (Sum.inr j) u) with h | h
    · exact u_ne_one (h1.symm.trans (h i))
    · exact u_ne_one (h2.symm.trans (h j))
  have hcount : {j : ℝ | ∃ n : ℕ, Sum.inr j ∈ S n}.Countable := by
    have : {j : ℝ | ∃ n : ℕ, Sum.inr j ∈ S n} =
        ⋃ n : ℕ, Sum.inr ⁻¹' (S n : Set (ℝ ⊕ ℝ)) := by
      ext
      simp only [mem_ofPred_eq, mem_iUnion, mem_preimage, SetLike.mem_coe]
    rw [this]
    exact countable_iUnion fun n ↦
      ((S n).finite_toSet.preimage Sum.inr_injective.injOn).countable
  obtain ⟨j, hj⟩ : ∃ j : ℝ, ∀ n : ℕ, Sum.inr j ∉ S n := by
    by_contra! h
    exact Cardinal.not_countable_real (hcount.mono fun j _ ↦ h j)
  obtain ⟨n, hn⟩ := ((T j).finite_toSet.preimage
    (f := fun n : ℕ ↦ (Sum.inl (n : ℝ) : ℝ ⊕ ℝ))
    (Sum.inl_injective.comp Nat.cast_injective).injOn).exists_notMem
  exact hc n j (hj n) hn

/-- The answer to Arhangel'skii's question is negative: the image of a Dugundji compactum under
the quotient map `G → G/H` by a compact (here finite) subgroup need not be Dugundji. -/
theorem disproved : ¬ QagtPartQ2.ArhangelskiiQuotientImageDugundjiCompact := fun h ↦
  not_isDugundjiCompact_image (h G H Q q inferInstance inferInstance isCompact_H isQuotientMap_q
    q_eq_iff F isDugundjiCompact_F)

end TopologyByExample.OpenProblems.Solutions.TbeOp2421

end
end _Consolidated_014

-- Source: TbeOp2737.lean
section _Consolidated_015

/-!
# TBE-OP-2737: Monotone Sokolov property of the `ω`-modification of a scattered compactum

We prove `QagtPartQ2.TkachukScatteredCompactOmegaModMonotonicallySokolov` (Tkachuk, *Sixteen years
of `C_p`-theory*, QAGT 35(1), Problem 51, p. 29): for every compact Hausdorff scattered space `K`,
its `ω`-modification `(K, omegaModTopology K)` is monotonically Sokolov.

## Proof Overview

1. **Zero-dimensionality and `T35Space`:** Every compact Hausdorff scattered space `K` is totally
   disconnected (any preconnected subset with ≥ 2 points has a relatively isolated point whose
   regular neighborhood splits it), hence has a basis of clopen sets. Therefore `omegaModTopology K`
   has a clopen basis of countable intersections of `K`-clopen sets, making it Hausdorff and
   zero-dimensional, hence `T35Space`.
2. **Cantor–Bendixson rank:** Define `cbDeriv S : Ordinal.{0} → Set K` on `K`-clopen subsets `S`
   by transfinite recursion (`S`, `{x ∈ A | AccPt x (𝓟 A)}`, and intersections at limits). By
   `ScatteredSpace K`, `cbRank S := sInf {β | cbDeriv S β = ∅}` exists; for nonempty `K`-clopen
   `S`, compactness forces `cbRank S = α + 1` with `cbDeriv S α` finite and nonempty, and any
   `K`-clopen `T ⊆ S` avoiding `cbDeriv S α` satisfies `cbRank T < cbRank S`.
3. **Well-founded induction on `cbRank S`:** On every `K`-clopen `S`, construct an ambient
   retraction operator `r^S` and countable monotone `ω`-continuous range-superset operator `D^S`
   for countable `τ_ω`-closed families `ℱ`. Splitting `S` into a finite `K`-clopen partition
   isolating each point of `cbDeriv S α` reduces to `cbDeriv S α = {p}`. Fixing once for each
   `τ_ω`-closed `F ∌ p` a sequence `W_k(F)` of `K`-clopen neighborhoods of `p` with
   `⋂ k, W_k(F) ⊆ Fᶜ`, we partition `S` into `G = S ∩ ⋂_{F ∈ ℱ, p ∉ F, k} W_k(F)` (retracted to
   `p`) and countably many pairwise disjoint `K`-clopen slices `S_j ⊆ S \ {p}` belonging to the
   monotone `ω`-continuous family `𝒮(ℱ)` of finite differences of `S \ W_k(F)`. Setting
   `D^S(ℱ) = {p} ∪ ⋃_{T ∈ 𝒮(ℱ)} D^T(ℱ)` and `N(ℱ) = { {c} | c ∈ D^{univ}(ℱ) }` proves
   `IsMonotonicallySokolovSpace`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2737

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2
open Set Topology Filter Cardinal

section ZeroDimAndOmegaMod

variable {K : Type} [tK : TopologicalSpace K]

/-- Every compact Hausdorff scattered space is totally disconnected. -/
lemma totallyDisconnected_of_compact_t2_scattered [CompactSpace K] [T2Space K]
    [ScatteredSpace K] : TotallyDisconnectedSpace K := by
  refine ⟨fun s _ hs x hx y hy ↦ ?_⟩
  by_contra hne
  have hnotpp : ¬ Preperfect s := fun hpp ↦ by
    have hempty := ScatteredSpace.eq_empty_of_preperfect s hpp
    rw [hempty] at hx
    exact hx
  have hex_iso : ∃ a ∈ s, ¬ AccPt a (𝓟 s) := by
    by_contra hall
    push Not at hall
    exact hnotpp hall
  obtain ⟨a, has, ha_notacc⟩ := hex_iso
  rw [accPt_iff_nhds] at ha_notacc
  push Not at ha_notacc
  obtain ⟨U, hU_nhds, hU_only⟩ := ha_notacc
  obtain ⟨V, hV_nhds, hV_closed, hV_sub⟩ := exists_mem_nhds_isClosed_subset hU_nhds
  obtain ⟨W, hW_sub, hW_open, haW⟩ := mem_nhds_iff.mp hV_nhds
  let B : Set K := (closure W)ᶜ
  have hB_open : IsOpen B := isClosed_closure.isOpen_compl
  have hclW_sub : closure W ⊆ U :=
    subset_trans (closure_minimal hW_sub hV_closed) hV_sub
  have hcov : s ⊆ W ∪ B := by
    intro z hzs
    by_cases hza : z = a
    · exact Or.inl (hza ▸ haW)
    · refine Or.inr ?_
      intro hzcl
      exact hza (hU_only z ⟨hclW_sub hzcl, hzs⟩)
  have hb_ex : ∃ b ∈ s, b ≠ a := by
    by_cases hxa : x = a
    · exact ⟨y, hy, fun hya ↦ hne (hxa.trans hya.symm)⟩
    · exact ⟨x, hx, hxa⟩
  obtain ⟨b, hbs, hba⟩ := hb_ex
  have hbB : b ∈ B := fun hbcl ↦ hba (hU_only b ⟨hclW_sub hbcl, hbs⟩)
  obtain ⟨z, hzs, hzW, hzB⟩ := hs W B hW_open hB_open hcov ⟨a, has, haW⟩ ⟨b, hbs, hbB⟩
  exact hzB (subset_closure hzW)

/-- Every point of a compact Hausdorff scattered space has a clopen neighborhood base. -/
lemma exists_isClopen_mem_subset [CompactSpace K] [T2Space K] [ScatteredSpace K]
    {x : K} {U : Set K} (hU : IsOpen U) (hxU : x ∈ U) :
    ∃ W : Set K, IsClopen W ∧ x ∈ W ∧ W ⊆ U := by
  have : TotallyDisconnectedSpace K := totallyDisconnected_of_compact_t2_scattered
  have hcc : connectedComponent x = {x} := connectedComponent_eq_singleton x
  let C : Set (Set K) := {W : Set K | IsClopen W ∧ x ∈ W}
  have hinter : ⋂₀ C = {x} := by
    rw [← hcc, connectedComponent_eq_iInter_isClopen x]
    ext y
    simp only [mem_sInter, mem_ofPred_eq, mem_iInter, C]
    exact ⟨fun h ⟨W, hW⟩ ↦ h W hW, fun h W hW ↦ h ⟨W, hW⟩⟩
  have hcov : Uᶜ ⊆ ⋃ W : C, (W.val)ᶜ := by
    intro y hy
    have hyx : y ≠ x := fun h ↦ hy (h ▸ hxU)
    have hnot : y ∉ ⋂₀ C := by rw [hinter]; exact hyx
    rw [mem_sInter] at hnot
    push Not at hnot
    obtain ⟨W, hWC, hyW⟩ := hnot
    exact mem_iUnion.mpr ⟨⟨W, hWC⟩, hyW⟩
  obtain ⟨F, hFcov⟩ := hU.isClosed_compl.isCompact.elim_finite_subcover
    (fun W : C ↦ (W.val)ᶜ) (fun W ↦ W.prop.1.isClosed.isOpen_compl) hcov
  let W : Set K := ⋂ V ∈ F, V.val
  refine ⟨W, ?_, ?_, ?_⟩
  · exact isClopen_biInter_finset fun V _ ↦ V.prop.1
  · simp only [W, mem_iInter]
    intro V _
    exact V.prop.2
  · intro y hyW
    by_contra hyU
    obtain ⟨V, hVF, hyV⟩ := mem_iUnion₂.mp (hFcov hyU)
    exact hyV (mem_iInter₂.mp hyW V hVF)

/-- Every `G_δ` neighborhood of `x` in a compact Hausdorff scattered space contains a countable
intersection of `K`-clopen neighborhoods of `x`. -/
lemma exists_iInter_isClopen_subset_isGδ [CompactSpace K] [T2Space K] [ScatteredSpace K]
    {x : K} {G : Set K} (hG : IsGδ G) (hxG : x ∈ G) :
    ∃ W : ℕ → Set K, (∀ n, IsClopen (W n) ∧ x ∈ W n) ∧ (⋂ n, W n) ⊆ G := by
  obtain ⟨f, hfo, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hG
  have hchoose : ∀ n : ℕ, ∃ W : Set K, IsClopen W ∧ x ∈ W ∧ W ⊆ f n := fun n ↦
    exists_isClopen_mem_subset (hfo n) (mem_iInter.mp hxG n)
  choose W hWcl hWx hWsub using hchoose
  exact ⟨W, fun n ↦ ⟨hWcl n, hWx n⟩, iInter_mono hWsub⟩

/-- Every `omegaModTopology K`-open neighborhood of `x` contains a countable intersection of
`K`-clopen neighborhoods of `x`. -/
lemma exists_iInter_isClopen_subset_omegaOpen [CompactSpace K] [T2Space K] [ScatteredSpace K]
    {x : K} {U : Set K} (hU : @IsOpen K (omegaModTopology K) U) (hxU : x ∈ U) :
    ∃ W : ℕ → Set K, (∀ n, IsClopen (W n) ∧ x ∈ W n) ∧ (⋂ n, W n) ⊆ U := by
  induction hU with
  | basic G hG =>
    exact exists_iInter_isClopen_subset_isGδ hG hxU
  | univ =>
    exact ⟨fun _ ↦ univ, fun _ ↦ ⟨isClopen_univ, trivial⟩, subset_univ _⟩
  | inter s t _ _ ihs iht =>
    obtain ⟨W₁, hW₁, hsub₁⟩ := ihs hxU.1
    obtain ⟨W₂, hW₂, hsub₂⟩ := iht hxU.2
    refine ⟨fun n ↦ W₁ n ∩ W₂ n,
      fun n ↦ ⟨(hW₁ n).1.inter (hW₂ n).1, (hW₁ n).2, (hW₂ n).2⟩, ?_⟩
    intro y hy
    exact ⟨hsub₁ (mem_iInter.mpr fun n ↦ (mem_iInter.mp hy n).1),
      hsub₂ (mem_iInter.mpr fun n ↦ (mem_iInter.mp hy n).2)⟩
  | sUnion S _ ih =>
    obtain ⟨s, hsS, hxs⟩ := hxU
    obtain ⟨W, hW, hsub⟩ := ih s hsS hxs
    exact ⟨W, hW, subset_trans hsub (subset_sUnion_of_mem hsS)⟩

/-- `omegaModTopology K` is finer than the original topology on `K`. -/
lemma omegaModTopology_le : omegaModTopology K ≤ tK := by
  intro U hU
  exact TopologicalSpace.isOpen_generateFrom_of_mem hU.isGδ

/-- Every countable intersection of `K`-clopen sets is clopen in `omegaModTopology K`. -/
lemma isClopen_omega_iInter_isClopen {W : ℕ → Set K} (hW : ∀ n, IsClopen (W n)) :
    @IsClopen K (omegaModTopology K) (⋂ n, W n) := by
  refine ⟨?_, ?_⟩
  · have hc : IsClosed (⋂ n, W n) := isClosed_iInter fun n ↦ (hW n).isClosed
    exact (@isOpen_compl_iff K _ (omegaModTopology K)).mp
      (omegaModTopology_le _ hc.isOpen_compl)
  · exact TopologicalSpace.isOpen_generateFrom_of_mem
      (IsGδ.iInter_of_isOpen fun n ↦ (hW n).isOpen)

/-- `(K, omegaModTopology K)` is Tychonoff (`T35Space`) whenever `K` is compact Hausdorff
scattered. -/
lemma t35Space_omegaMod [CompactSpace K] [T2Space K] [ScatteredSpace K] :
    @T35Space K (omegaModTopology K) := by
  have hT2 : @T2Space K (omegaModTopology K) := t2Space_antitone omegaModTopology_le inferInstance
  have hT0 : @T0Space K (omegaModTopology K) :=
    @T1Space.t0Space K (omegaModTopology K) (@T2Space.t1Space K (omegaModTopology K) hT2)
  have hCR : @CompletelyRegularSpace K (omegaModTopology K) := by
    refine @CompletelyRegularSpace.mk K (omegaModTopology K) ?_
    intro x F hFc hxF
    obtain ⟨W, hW, hsub⟩ := exists_iInter_isClopen_subset_omegaOpen
      ((@isOpen_compl_iff K F (omegaModTopology K)).mpr hFc) hxF
    let H : Set K := ⋂ n, W n
    have hHcl : @IsClopen K (omegaModTopology K) H :=
      isClopen_omega_iInter_isClopen fun n ↦ (hW n).1
    have hxH : x ∈ H := mem_iInter.mpr fun n ↦ (hW n).2
    classical
    let f : K → unitInterval := fun y ↦ if y ∈ H then 0 else 1
    have hfcont : @Continuous K unitInterval (omegaModTopology K) _ f := by
      rw [@continuous_def K unitInterval (omegaModTopology K) _]
      intro U _
      have heq : f ⁻¹' U = (if (0 : unitInterval) ∈ U then H else ∅) ∪
          (if (1 : unitInterval) ∈ U then Hᶜ else ∅) := by
        ext y
        by_cases hyH : y ∈ H <;> simp [f, hyH]
      rw [heq]
      refine @IsOpen.union K _ _ (omegaModTopology K) ?_ ?_
      · split_ifs
        · exact hHcl.2
        · exact @isOpen_empty K (omegaModTopology K)
      · split_ifs
        · exact (@isOpen_compl_iff K H (omegaModTopology K)).mpr hHcl.1
        · exact @isOpen_empty K (omegaModTopology K)
    refine ⟨f, hfcont, by simp only [hxH, ↓reduceIte, f], fun y hyF ↦ ?_⟩
    have hyH : y ∉ H := fun hy ↦ hsub hy hyF
    simp only [hyH, ↓reduceIte, Pi.one_apply, f]
  exact @T35Space.mk K (omegaModTopology K) hT0 hCR

end ZeroDimAndOmegaMod

section CantorBendixson

variable {K : Type} [tK : TopologicalSpace K]

/-- Transfinite Cantor–Bendixson derivatives of a subset `S ⊆ K`. -/
noncomputable def cbDeriv (S : Set K) (β : Ordinal.{0}) : Set K :=
  Ordinal.limitRecOn β S
    (fun _ A ↦ {x ∈ A | AccPt x (𝓟 A)})
    (fun α _ f ↦ ⋂ γ : Set.Iio α, f γ.val γ.prop)

lemma cbDeriv_zero (S : Set K) : cbDeriv S 0 = S :=
  Ordinal.limitRecOn_zero _ _ _

lemma cbDeriv_add_one (S : Set K) (β : Ordinal.{0}) :
    cbDeriv S (β + 1) = {x ∈ cbDeriv S β | AccPt x (𝓟 (cbDeriv S β))} :=
  Ordinal.limitRecOn_add_one β _ _ _

lemma cbDeriv_limit (S : Set K) {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) :
    cbDeriv S α = ⋂ γ : Set.Iio α, cbDeriv S γ.val :=
  Ordinal.limitRecOn_limit α _ _ _ hα

lemma cbDeriv_antitone (S : Set K) : Antitone (cbDeriv S) := by
  intro β γ hβγ
  induction γ using Ordinal.limitRecOn generalizing β with
  | zero =>
    have hβ0 : β = 0 := le_antisymm hβγ (bot_le : 0 ≤ β)
    rw [hβ0]
  | add_one δ ih =>
    rcases eq_or_lt_of_le hβγ with rfl | hlt
    · exact subset_rfl
    · have hle : β ≤ δ := Order.le_of_lt_succ (by simpa [Order.succ_eq_add_one] using hlt)
      rw [cbDeriv_add_one]
      exact subset_trans (fun _ hx ↦ hx.1) (ih hle)
  | limit α hα ih =>
    rcases eq_or_lt_of_le hβγ with rfl | hlt
    · exact subset_rfl
    · rw [cbDeriv_limit S hα]
      exact iInter_subset (fun γ : Set.Iio α ↦ cbDeriv S γ.val) ⟨β, hlt⟩

lemma isClosed_cbDeriv {S : Set K} (hS : IsClosed S) (β : Ordinal.{0}) :
    IsClosed (cbDeriv S β) := by
  induction β using Ordinal.limitRecOn with
  | zero => rw [cbDeriv_zero]; exact hS
  | add_one δ ih =>
    rw [cbDeriv_add_one, ← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hx
    by_cases hxA : x ∈ cbDeriv S δ
    · have hnotacc' : ¬ AccPt x (𝓟 (cbDeriv S δ)) := fun h ↦ hx ⟨hxA, h⟩
      have hnotacc : ¬ AccPt x (𝓟 (cbDeriv S δ)) := hnotacc'
      rw [accPt_iff_nhds] at hnotacc
      push Not at hnotacc
      obtain ⟨U, hU_nhds, hU_only⟩ := hnotacc
      refine mem_of_superset hU_nhds fun y hyU hy ↦ ?_
      have hyx : y = x := hU_only y ⟨hyU, hy.1⟩
      exact hnotacc' (by rw [← hyx]; exact hy.2)
    · exact mem_of_superset (ih.isOpen_compl.mem_nhds hxA) fun y hyA hy ↦ hyA hy.1
  | limit α hα ih =>
    rw [cbDeriv_limit S hα]
    exact isClosed_iInter fun γ ↦ ih γ.val γ.prop

lemma cbDeriv_inter_of_isOpen {T S : Set K} (hT : IsOpen T) (hTS : T ⊆ S) (β : Ordinal.{0}) :
    cbDeriv T β = T ∩ cbDeriv S β := by
  induction β using Ordinal.limitRecOn with
  | zero =>
    rw [cbDeriv_zero, cbDeriv_zero, inter_eq_left.mpr hTS]
  | add_one δ ih =>
    rw [cbDeriv_add_one, cbDeriv_add_one, ih]
    ext x
    simp only [mem_ofPred_eq, mem_inter_iff]
    constructor
    · rintro ⟨⟨hxT, hxS⟩, hacc⟩
      exact ⟨hxT, hxS, hacc.mono (principal_mono.mpr inter_subset_right)⟩
    · rintro ⟨hxT, hxS, hacc⟩
      refine ⟨⟨hxT, hxS⟩, ?_⟩
      rw [accPt_iff_nhds] at hacc ⊢
      intro U hU
      obtain ⟨y, ⟨⟨hyU, hyT⟩, hyS⟩, hyne⟩ := hacc (U ∩ T) (inter_mem hU (hT.mem_nhds hxT))
      exact ⟨y, ⟨hyU, hyT, hyS⟩, hyne⟩
  | limit α hα ih =>
    rw [cbDeriv_limit T hα, cbDeriv_limit S hα]
    ext x
    simp only [mem_iInter, mem_inter_iff]
    have h0 : (0 : Ordinal.{0}) < α := hα.bot_lt
    constructor
    · intro h
      have hx0 := (ih 0 h0) ▸ h ⟨0, h0⟩
      exact ⟨hx0.1, fun γ ↦ ((ih γ.val γ.prop) ▸ h γ).2⟩
    · rintro ⟨hxT, hS⟩ γ
      rw [ih γ.val γ.prop]
      exact ⟨hxT, hS γ⟩

/-- In a scattered space, `cbDeriv S` eventually vanishes. -/
lemma exists_cbDeriv_eq_empty [ScatteredSpace K] (S : Set K) :
    ∃ β : Ordinal.{0}, cbDeriv S β = ∅ := by
  by_contra hne
  push Not at hne
  have hstep : ∀ β : Ordinal.{0}, ∃ x ∈ cbDeriv S β, x ∉ cbDeriv S (β + 1) := by
    intro β
    have hnotpp : ¬ Preperfect (cbDeriv S β) := fun hpp ↦
      (hne β).ne_empty (ScatteredSpace.eq_empty_of_preperfect _ hpp)
    have hex : ∃ x ∈ cbDeriv S β, ¬ AccPt x (𝓟 (cbDeriv S β)) := by
      by_contra hall; push Not at hall; exact hnotpp hall
    obtain ⟨x, hx, hnotacc⟩ := hex
    exact ⟨x, hx, by rw [cbDeriv_add_one]; exact fun h ↦ hnotacc h.2⟩
  choose f hf_in hf_not using hstep
  let κ : Cardinal.{0} := Order.succ (#K)
  let g : κ.out → K := fun a ↦ f (Ordinal.typein WellOrderingRel a)
  have hginj : Function.Injective g := by
    intro a₁ a₂ heq
    dsimp only [g] at heq
    by_contra hne_a
    rcases trichotomous_of WellOrderingRel a₁ a₂ with hlt | h | hlt
    · have holt : Ordinal.typein WellOrderingRel a₁ < Ordinal.typein WellOrderingRel a₂ :=
        (Ordinal.typein_lt_typein WellOrderingRel).mpr hlt
      have hsub : cbDeriv S (Ordinal.typein WellOrderingRel a₂) ⊆
          cbDeriv S (Ordinal.typein WellOrderingRel a₁ + 1) :=
        cbDeriv_antitone S (by simpa [Order.succ_eq_add_one] using Order.succ_le_of_lt holt)
      exact hf_not _ (heq ▸ hsub (hf_in _))
    · exact hne_a h
    · have holt : Ordinal.typein WellOrderingRel a₂ < Ordinal.typein WellOrderingRel a₁ :=
        (Ordinal.typein_lt_typein WellOrderingRel).mpr hlt
      have hsub : cbDeriv S (Ordinal.typein WellOrderingRel a₁) ⊆
          cbDeriv S (Ordinal.typein WellOrderingRel a₂ + 1) :=
        cbDeriv_antitone S (by simpa [Order.succ_eq_add_one] using Order.succ_le_of_lt holt)
      exact hf_not _ (heq.symm ▸ hsub (hf_in _))
  have hcard : #(κ.out) ≤ #K := Cardinal.mk_le_of_injective hginj
  rw [Cardinal.mk_out] at hcard
  exact not_lt_of_ge hcard (Order.lt_succ (#K))

/-- Cantor–Bendixson rank of `S ⊆ K`: least ordinal `β` with `cbDeriv S β = ∅`. -/
noncomputable def cbRank (S : Set K) : Ordinal.{0} :=
  sInf {β : Ordinal.{0} | cbDeriv S β = ∅}

lemma cbDeriv_cbRank_eq_empty [ScatteredSpace K] (S : Set K) :
    cbDeriv S (cbRank S) = ∅ :=
  csInf_mem (show {β : Ordinal.{0} | cbDeriv S β = ∅}.Nonempty from exists_cbDeriv_eq_empty S)

lemma cbRank_le_of_cbDeriv_eq_empty {S : Set K} {β : Ordinal.{0}} (h : cbDeriv S β = ∅) :
    cbRank S ≤ β :=
  csInf_le (OrderBot.bddBelow _) h

lemma cbDeriv_nonempty_of_lt_cbRank {S : Set K} {β : Ordinal.{0}} (h : β < cbRank S) :
    (cbDeriv S β).Nonempty := by
  by_contra hempty
  rw [Set.not_nonempty_iff_eq_empty] at hempty
  exact not_le_of_gt h (cbRank_le_of_cbDeriv_eq_empty hempty)

/-- For a nonempty closed subset `S` of a compact scattered space, `cbRank S = α + 1`
where `cbDeriv S α` is nonempty and finite. -/
lemma cbRank_eq_succ_and_finite [CompactSpace K] [ScatteredSpace K]
    {S : Set K} (hSclosed : IsClosed S) (hSne : S.Nonempty) :
    ∃ α : Ordinal.{0}, cbRank S = α + 1 ∧
      (cbDeriv S α).Nonempty ∧ (cbDeriv S α).Finite := by
  have hne0 : cbRank S ≠ 0 := by
    intro h0
    have := cbDeriv_cbRank_eq_empty S
    rw [h0, cbDeriv_zero] at this
    exact hSne.ne_empty this
  have hnotlim : ¬ Order.IsSuccLimit (cbRank S) := by
    intro hlim
    have hdir : Directed (· ⊇ ·) (fun β : Set.Iio (cbRank S) ↦ cbDeriv S β.val) := by
      intro β₁ β₂
      refine ⟨⟨max β₁.val β₂.val, Set.mem_Iio.mpr (max_lt β₁.prop β₂.prop)⟩,
        cbDeriv_antitone S (le_max_left _ _), cbDeriv_antitone S (le_max_right _ _)⟩
    have : Nonempty (Set.Iio (cbRank S)) := ⟨⟨0, hlim.bot_lt⟩⟩
    have hne_inter : (⋂ β : Set.Iio (cbRank S), cbDeriv S β.val).Nonempty :=
      IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        (fun β : Set.Iio (cbRank S) ↦ cbDeriv S β.val) hdir
        (fun β : Set.Iio (cbRank S) ↦ cbDeriv_nonempty_of_lt_cbRank β.prop)
        (fun β : Set.Iio (cbRank S) ↦ (isClosed_cbDeriv hSclosed β.val).isCompact)
        (fun β : Set.Iio (cbRank S) ↦ isClosed_cbDeriv hSclosed β.val)
    rw [← cbDeriv_limit S hlim, cbDeriv_cbRank_eq_empty S] at hne_inter
    exact hne_inter.ne_empty rfl
  rcases Ordinal.zero_or_succ_or_isSuccLimit (cbRank S) with h0 | ⟨α, hα⟩ | hlim
  · exact absurd h0 hne0
  · have hαeq : cbRank S = α + 1 := by
      rw [← hα, Order.succ_eq_add_one]
    have hαlt : α < cbRank S := by
      rw [hαeq, ← Order.succ_eq_add_one]
      exact Order.lt_succ α
    have hαne : (cbDeriv S α).Nonempty := cbDeriv_nonempty_of_lt_cbRank hαlt
    have hαfin : (cbDeriv S α).Finite := by
      have hsucc_empty : cbDeriv S (α + 1) = ∅ := hαeq ▸ cbDeriv_cbRank_eq_empty S
      have hiso : ∀ x ∈ cbDeriv S α,
          ∃ U : Set K, IsOpen U ∧ x ∈ U ∧ U ∩ cbDeriv S α = {x} := by
        intro x hx
        have hnotacc : ¬ AccPt x (𝓟 (cbDeriv S α)) := by
          intro hacc
          have : x ∈ cbDeriv S (α + 1) := by rw [cbDeriv_add_one]; exact ⟨hx, hacc⟩
          rw [hsucc_empty] at this
          exact this
        rw [accPt_iff_nhds] at hnotacc
        push Not at hnotacc
        obtain ⟨V, hVnhds, hVonly⟩ := hnotacc
        obtain ⟨U, hUV, hUo, hxU⟩ := mem_nhds_iff.mp hVnhds
        refine ⟨U, hUo, hxU, ?_⟩
        ext y
        exact ⟨fun ⟨hyU, hyA⟩ ↦ hVonly y ⟨hUV hyU, hyA⟩, fun hy ↦ hy ▸ ⟨hxU, hx⟩⟩
      choose U hUo hxU hUint using hiso
      have hcov : cbDeriv S α ⊆ ⋃ x : cbDeriv S α, U x.val x.prop :=
        fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxU x hx⟩
      obtain ⟨F, hFcov⟩ := (isClosed_cbDeriv hSclosed α).isCompact.elim_finite_subcover
        (fun x : cbDeriv S α ↦ U x.val x.prop) (fun x ↦ hUo x.val x.prop) hcov
      have hsub : cbDeriv S α ⊆ (Subtype.val '' (F : Set (cbDeriv S α))) := by
        intro x hx
        obtain ⟨y, hyF, hxy⟩ := mem_iUnion₂.mp (hFcov hx)
        have heq : x = y.val := by
          have : x ∈ U y.val y.prop ∩ cbDeriv S α := ⟨hxy, hx⟩
          rw [hUint y.val y.prop] at this
          exact this
        exact ⟨y, hyF, heq.symm⟩
      exact (F.finite_toSet.image Subtype.val).subset hsub
    exact ⟨α, hαeq, hαne, hαfin⟩
  · exact absurd hlim hnotlim

lemma cbRank_lt_of_clopen_disjoint_top {T S : Set K} {α : Ordinal.{0}}
    (hT : IsOpen T) (hTS : T ⊆ S) (hSrank : cbRank S = α + 1)
    (hdisj : Disjoint T (cbDeriv S α)) : cbRank T < cbRank S := by
  have hTα : cbDeriv T α = ∅ := by
    rw [cbDeriv_inter_of_isOpen hT hTS α]
    exact Set.disjoint_iff_inter_eq_empty.mp hdisj
  have hlt : α < cbRank S := by
    rw [hSrank, ← Order.succ_eq_add_one]
    exact Order.lt_succ α
  exact lt_of_le_of_lt (cbRank_le_of_cbDeriv_eq_empty hTα) hlt

end CantorBendixson

section MonotoneSokolovInduction

variable {K : Type} [tK : TopologicalSpace K]

/-- Ambient monotone Sokolov retraction and range-superset data on a subset `S ⊆ K`,
operating on countable `omegaModTopology K`-closed families. -/
def HasMonoSokolovData (S : Set K) : Prop :=
  ∃ (r : Set (Set K) → K → K) (D : Set (Set K) → Set K),
    (∀ ℱ : Set (Set K), ℱ.Countable → (∀ F ∈ ℱ, @IsClosed K (omegaModTopology K) F) →
      (∀ x ∈ S, @ContinuousAt K K (omegaModTopology K) (omegaModTopology K) (r ℱ) x) ∧
      (∀ x ∈ S, r ℱ x ∈ S) ∧
      (∀ x ∈ S, r ℱ (r ℱ x) = r ℱ x) ∧
      (∀ F ∈ ℱ, ∀ x ∈ F ∩ S, r ℱ x ∈ F) ∧
      (D ℱ).Countable ∧ (∀ x ∈ S, r ℱ x ∈ D ℱ)) ∧
    (∀ ℱ₁ ℱ₂ : Set (Set K), ℱ₁.Countable → ℱ₂.Countable →
      (∀ F ∈ ℱ₁, @IsClosed K (omegaModTopology K) F) →
      (∀ F ∈ ℱ₂, @IsClosed K (omegaModTopology K) F) →
      ℱ₁ ⊆ ℱ₂ → D ℱ₁ ⊆ D ℱ₂) ∧
    (∀ ℱ : ℕ → Set (Set K), Monotone ℱ →
      (∀ n, (ℱ n).Countable ∧ ∀ F ∈ ℱ n, @IsClosed K (omegaModTopology K) F) →
      D (⋃ n, ℱ n) = ⋃ n, D (ℱ n))

/-- Finite `K`-clopen partition isolating each point of a finite subset `A ⊆ S`. -/
lemma exists_clopen_partition_of_finite [CompactSpace K] [T2Space K] [ScatteredSpace K]
    {S A : Set K} (hS : IsClopen S) (hAS : A ⊆ S) (hAfin : A.Finite) (hAne : A.Nonempty) :
    ∃ (n : ℕ) (P : Fin (n + 1) → Set K) (p : Fin (n + 1) → K),
      (∀ i, IsClopen (P i) ∧ P i ⊆ S ∧ p i ∈ P i ∧ P i ∩ A = {p i}) ∧
      Pairwise (fun i j ↦ Disjoint (P i) (P j)) ∧
      ⋃ i, P i = S := by
  classical
  have hAne_fin : hAfin.toFinset.Nonempty := by
    obtain ⟨a, ha⟩ := hAne
    exact ⟨a, hAfin.mem_toFinset.mpr ha⟩
  let F : Finset K := hAfin.toFinset
  have hFcard : 0 < F.card := Finset.card_pos.mpr hAne_fin
  obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hFcard)
  let e : Fin (n + 1) ≃ F := (Fintype.equivFinOfCardEq (by simp [hn])).symm
  let p : Fin (n + 1) → K := fun i ↦ (e i).val
  have hpA : ∀ i, p i ∈ A := fun i ↦ hAfin.mem_toFinset.mp (e i).prop
  have hpinj : Function.Injective p := fun i j h ↦ e.injective (Subtype.ext h)
  have hpsurj : ∀ a ∈ A, ∃ i, p i = a := fun a ha ↦
    ⟨e.symm ⟨a, hAfin.mem_toFinset.mpr ha⟩, by simp only [Equiv.apply_symm_apply, p]⟩
  have hchoose : ∀ i : Fin (n + 1), ∃ U : Set K, IsClopen U ∧ p i ∈ U ∧ U ⊆ S ∧
      ∀ j : Fin (n + 1), j ≠ i → p j ∉ U := by
    intro i
    let O : Set K := S \ (A \ {p i})
    have hOopen : IsOpen O := hS.isOpen.sdiff (hAfin.subset sdiff_subset).isClosed
    have hpO : p i ∈ O := ⟨hAS (hpA i), fun h ↦ h.2 rfl⟩
    obtain ⟨U, hUcl, hpU, hUO⟩ := exists_isClopen_mem_subset hOopen hpO
    refine ⟨U, hUcl, hpU, subset_trans hUO sdiff_subset, fun j hji hpjU ↦ ?_⟩
    exact (hUO hpjU).2 ⟨hpA j, fun h ↦ hji (hpinj h)⟩
  choose U hUcl hpU hUS hUavoid using hchoose
  let Q : Fin (n + 1) → Set K := fun i ↦ U i \ ⋃ j : Fin (n + 1), if j < i then U j else ∅
  have hQcl : ∀ i, IsClopen (Q i) := fun i ↦
    (hUcl i).diff (isClopen_iUnion_of_finite fun j ↦ by
      split_ifs
      · exact hUcl j
      · exact isClopen_empty)
  have hQsub : ∀ i, Q i ⊆ S := fun i ↦ subset_trans sdiff_subset (hUS i)
  have hpQ : ∀ i, p i ∈ Q i := fun i ↦ by
    refine ⟨hpU i, ?_⟩
    simp only [mem_iUnion, not_exists]
    intro j
    split_ifs with hji
    · exact hUavoid j i (ne_of_gt hji)
    · exact notMem_empty _
  have hQdisj : Pairwise fun i j ↦ Disjoint (Q i) (Q j) := by
    intro i j hij
    rw [Set.disjoint_left]
    intro x hxi hxj
    rcases lt_or_gt_of_ne hij with hlt | hgt
    · exact hxj.2 (mem_iUnion.mpr ⟨i, by simp only [hlt, ↓reduceIte, hxi.1]⟩)
    · exact hxi.2 (mem_iUnion.mpr ⟨j, by simp only [hgt, ↓reduceIte, hxj.1]⟩)
  let R : Set K := S \ ⋃ i : Fin (n + 1), Q i
  have hRcl : IsClopen R := hS.diff (isClopen_iUnion_of_finite hQcl)
  let P : Fin (n + 1) → Set K := fun i ↦ if i = 0 then Q 0 ∪ R else Q i
  refine ⟨n, P, p, ?_, ?_, ?_⟩
  · intro i
    refine ⟨?_, ?_, ?_, ?_⟩
    · dsimp only [P]; split_ifs
      · exact (hQcl 0).union hRcl
      · exact hQcl i
    · dsimp only [P]; split_ifs
      · exact union_subset (hQsub 0) sdiff_subset
      · exact hQsub i
    · dsimp only [P]; split_ifs with hi0
      · exact Or.inl (hi0 ▸ hpQ i)
      · exact hpQ i
    · ext x
      simp only [mem_inter_iff, mem_singleton_iff]
      constructor
      · rintro ⟨hxP, hxA⟩
        obtain ⟨j, rfl⟩ := hpsurj x hxA
        by_cases hji : j = i
        · exact congrArg p hji
        · exfalso
          dsimp only [P] at hxP
          split_ifs at hxP with hi0
          · rcases hxP with hxQ0 | hxR
            · exact Set.disjoint_left.mp (hQdisj (hi0 ▸ hji)) (hpQ j) hxQ0
            · exact hxR.2 (mem_iUnion.mpr ⟨j, hpQ j⟩)
          · exact Set.disjoint_left.mp (hQdisj hji) (hpQ j) hxP
      · rintro rfl
        refine ⟨?_, hpA i⟩
        dsimp only [P]; split_ifs with hi0
        · exact Or.inl (hi0 ▸ hpQ i)
        · exact hpQ i
  · intro i j hij
    rw [Set.disjoint_left]
    intro x hxi hxj
    dsimp only [P] at hxi hxj
    by_cases hi0 : i = 0 <;> by_cases hj0 : j = 0 <;> simp only [hi0, hj0, ↓reduceIte] at hxi hxj
    · exact hij (hi0.trans hj0.symm)
    · rcases hxi with hxQ0 | hxR
      · exact Set.disjoint_left.mp (hQdisj (hi0 ▸ hij)) hxQ0 hxj
      · exact hxR.2 (mem_iUnion.mpr ⟨j, hxj⟩)
    · rcases hxj with hxQ0 | hxR
      · exact Set.disjoint_left.mp (hQdisj (hj0 ▸ hij)) hxi hxQ0
      · exact hxR.2 (mem_iUnion.mpr ⟨i, hxi⟩)
    · exact Set.disjoint_left.mp (hQdisj hij) hxi hxj
  · ext x
    simp only [mem_iUnion]
    constructor
    · rintro ⟨i, hxi⟩
      dsimp only [P] at hxi
      split_ifs at hxi
      · exact union_subset (hQsub 0) sdiff_subset hxi
      · exact hQsub i hxi
    · intro hxS
      by_cases hmem : x ∈ ⋃ i : Fin (n + 1), Q i
      · obtain ⟨i, hxi⟩ := mem_iUnion.mp hmem
        refine ⟨i, ?_⟩
        dsimp only [P]; split_ifs with hi0
        · exact Or.inl (hi0 ▸ hxi)
        · exact hxi
      · exact ⟨0, by simp [P, R, hxS, hmem]⟩

/-- Gluing `HasMonoSokolovData` across a finite pairwise disjoint `K`-clopen partition. -/
lemma hasMonoSokolovData_of_finite_clopen_partition
    {S : Set K} {n : ℕ} {P : Fin (n + 1) → Set K}
    (hPcl : ∀ i, IsClopen (P i))
    (hPdisj : Pairwise fun i j ↦ Disjoint (P i) (P j))
    (hPcov : ⋃ i, P i = S)
    (hPdata : ∀ i, HasMonoSokolovData (P i)) :
    HasMonoSokolovData S := by
  classical
  choose rP DP hPmain hPmono hPcont using hPdata
  let r : Set (Set K) → K → K := fun ℱ x ↦
    if hx : ∃ i, x ∈ P i then rP hx.choose ℱ x else x
  let D : Set (Set K) → Set K := fun ℱ ↦ ⋃ i, DP i ℱ
  have hr_eq : ∀ (ℱ : Set (Set K)) (i : Fin (n + 1)) {x : K},
      x ∈ P i → r ℱ x = rP i ℱ x := by
    intro ℱ i x hxi
    have hex : ∃ j, x ∈ P j := ⟨i, hxi⟩
    dsimp only [r]
    simp only [hex, ↓reduceDIte]
    have heq : hex.choose = i := by
      by_contra hne
      exact Set.disjoint_left.mp (hPdisj hne) hex.choose_spec hxi
    rw [heq]
  refine ⟨r, D, ?_, ?_, ?_⟩
  · intro ℱ hℱcnt hℱcl
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro x hxS
      obtain ⟨i, hxi⟩ := mem_iUnion.mp (hPcov.symm ▸ hxS)
      have hPi_om : @IsOpen K (omegaModTopology K) (P i) :=
        omegaModTopology_le _ (hPcl i).isOpen
      have heq_ev : r ℱ =ᶠ[@nhds K (omegaModTopology K) x] rP i ℱ :=
        Filter.eventually_of_mem (@IsOpen.mem_nhds K (omegaModTopology K) _ _ hPi_om hxi)
          fun y hy ↦ hr_eq ℱ i hy
      exact @ContinuousAt.congr K K (omegaModTopology K) (omegaModTopology K) _ _ _
        ((hPmain i ℱ hℱcnt hℱcl).1 x hxi) heq_ev.symm
    · intro x hxS
      obtain ⟨i, hxi⟩ := mem_iUnion.mp (hPcov.symm ▸ hxS)
      rw [hr_eq ℱ i hxi, ← hPcov]
      exact mem_iUnion.mpr ⟨i, (hPmain i ℱ hℱcnt hℱcl).2.1 x hxi⟩
    · intro x hxS
      obtain ⟨i, hxi⟩ := mem_iUnion.mp (hPcov.symm ▸ hxS)
      have hrx : rP i ℱ x ∈ P i := (hPmain i ℱ hℱcnt hℱcl).2.1 x hxi
      rw [hr_eq ℱ i hxi, hr_eq ℱ i hrx]
      exact (hPmain i ℱ hℱcnt hℱcl).2.2.1 x hxi
    · intro F hFℱ x ⟨hxF, hxS⟩
      obtain ⟨i, hxi⟩ := mem_iUnion.mp (hPcov.symm ▸ hxS)
      rw [hr_eq ℱ i hxi]
      exact (hPmain i ℱ hℱcnt hℱcl).2.2.2.1 F hFℱ x ⟨hxF, hxi⟩
    · exact countable_iUnion fun i ↦ (hPmain i ℱ hℱcnt hℱcl).2.2.2.2.1
    · intro x hxS
      obtain ⟨i, hxi⟩ := mem_iUnion.mp (hPcov.symm ▸ hxS)
      rw [hr_eq ℱ i hxi]
      exact mem_iUnion.mpr ⟨i, (hPmain i ℱ hℱcnt hℱcl).2.2.2.2.2 x hxi⟩
  · intro ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12
    exact iUnion_mono fun i ↦ hPmono i ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12
  · intro ℱ hmono hℱ
    ext x
    simp only [D, mem_iUnion]
    constructor
    · rintro ⟨i, hxi⟩
      rw [hPcont i ℱ hmono hℱ] at hxi
      obtain ⟨m, hxm⟩ := mem_iUnion.mp hxi
      exact ⟨m, i, hxm⟩
    · rintro ⟨m, i, hxm⟩
      refine ⟨i, ?_⟩
      rw [hPcont i ℱ hmono hℱ]
      exact mem_iUnion.mpr ⟨m, hxm⟩

/-- Finite-difference slice `(S \ W F k) \ ⋃ q ∈ L, (S \ W q.1 q.2)`. -/
def sliceOf (S : Set K) (W : Set K → ℕ → Set K)
    (F : Set K) (k : ℕ) (L : List (Set K × ℕ)) : Set K :=
  (S \ W F k) \ ⋃ q ∈ L, (S \ W q.1 q.2)

/-- Monotone `ω`-continuous family of finite-difference `K`-clopen slices inside `S \ {p}`. -/
def sliceFamily (S : Set K) (p : K) (W : Set K → ℕ → Set K)
    (ℱ : Set (Set K)) : Set (Set K) :=
  {T | ∃ (F : Set K) (k : ℕ) (L : List (Set K × ℕ)),
    (F ∈ ℱ ∧ p ∉ F) ∧ (∀ q ∈ L, q.1 ∈ ℱ ∧ p ∉ q.1) ∧ T = sliceOf S W F k L}

lemma sliceFamily_prop {S : Set K} {p : K} {W : Set K → ℕ → Set K}
    (hScl : IsClopen S) (hWcl : ∀ F k, IsClopen (W F k) ∧ p ∈ W F k)
    (ℱ : Set (Set K)) {T : Set K} (hT : T ∈ sliceFamily S p W ℱ) :
    IsClopen T ∧ T ⊆ S ∧ p ∉ T := by
  rcases hT with ⟨F, k, L, _, _, rfl⟩
  refine ⟨(hScl.diff (hWcl F k).1).diff ?_,
    subset_trans sdiff_subset sdiff_subset,
    fun hp ↦ hp.1.2 (hWcl F k).2⟩
  have heq : (⋃ q ∈ L, S \ W q.1 q.2) =
      ⋃ i : Fin L.length, S \ W (L[i]).1 (L[i]).2 := by
    ext x
    simp only [mem_iUnion, List.mem_iff_getElem]
    exact ⟨fun ⟨q, ⟨i, hi, hqi⟩, hx⟩ ↦ ⟨⟨i, hi⟩, hqi ▸ hx⟩,
      fun ⟨⟨i, hi⟩, hx⟩ ↦ ⟨L[i], ⟨i, hi, rfl⟩, hx⟩⟩
  rw [heq]
  exact isClopen_iUnion_of_finite fun i ↦ hScl.diff (hWcl (L[i]).1 (L[i]).2).1

omit tK in
lemma sliceFamily_countable {S : Set K} {p : K} {W : Set K → ℕ → Set K}
    {ℱ : Set (Set K)} (hℱcnt : ℱ.Countable) : (sliceFamily S p W ℱ).Countable := by
  have : Countable ℱ := hℱcnt.to_subtype
  let g : (ℱ × ℕ) × List (ℱ × ℕ) → Set K :=
    fun ⟨⟨F, k⟩, L⟩ ↦ sliceOf S W F.val k (L.map fun q ↦ (q.1.val, q.2))
  refine (Set.countable_range g).mono ?_
  rintro T ⟨F, k, L, ⟨hFℱ, _⟩, hL, rfl⟩
  have hL_ex : ∃ L' : List (ℱ × ℕ), L'.map (fun q ↦ (q.1.val, q.2)) = L := by
    induction L with
    | nil => exact ⟨[], rfl⟩
    | cons q qs ih =>
      obtain ⟨L', hL'⟩ := ih fun r hr ↦ hL r (List.mem_cons_of_mem q hr)
      exact ⟨(⟨q.1, (hL q List.mem_cons_self).1⟩, q.2) :: L', by simp [hL']⟩
  obtain ⟨L', hL'⟩ := hL_ex
  exact ⟨((⟨F, hFℱ⟩, k), L'), by simp only [hL', g]⟩

omit tK in
lemma sliceFamily_mono {S : Set K} {p : K} {W : Set K → ℕ → Set K}
    {ℱ₁ ℱ₂ : Set (Set K)} (h12 : ℱ₁ ⊆ ℱ₂) :
    sliceFamily S p W ℱ₁ ⊆ sliceFamily S p W ℱ₂ := by
  rintro T ⟨F, k, L, ⟨hF, hpF⟩, hL, rfl⟩
  exact ⟨F, k, L, ⟨h12 hF, hpF⟩, fun q hq ↦ ⟨h12 (hL q hq).1, (hL q hq).2⟩, rfl⟩

omit tK in
lemma sliceFamily_iUnion {S : Set K} {p : K} {W : Set K → ℕ → Set K}
    {ℱ : ℕ → Set (Set K)} (hmono : Monotone ℱ) :
    sliceFamily S p W (⋃ n, ℱ n) = ⋃ n, sliceFamily S p W (ℱ n) := by
  ext T
  constructor
  · rintro ⟨F, k, L, ⟨hF, hpF⟩, hL, rfl⟩
    obtain ⟨n₀, hn₀⟩ := mem_iUnion.mp hF
    have hL_bound : ∃ N : ℕ, ∀ q ∈ L, q.1 ∈ ℱ N := by
      induction L with
      | nil => exact ⟨0, by simp only [List.not_mem_nil, IsEmpty.forall_iff, implies_true]⟩
      | cons q qs ih =>
        obtain ⟨N₁, hN₁⟩ := mem_iUnion.mp (hL q List.mem_cons_self).1
        obtain ⟨N₂, hN₂⟩ := ih fun r hr ↦ hL r (List.mem_cons_of_mem q hr)
        refine ⟨max N₁ N₂, fun r hr ↦ ?_⟩
        rcases List.mem_cons.mp hr with rfl | hr'
        · exact hmono (le_max_left _ _) hN₁
        · exact hmono (le_max_right _ _) (hN₂ r hr')
    obtain ⟨N, hN⟩ := hL_bound
    exact mem_iUnion.mpr ⟨max n₀ N, F, k, L, ⟨hmono (le_max_left _ _) hn₀, hpF⟩,
      fun q hq ↦ ⟨hmono (le_max_right _ _) (hN q hq), (hL q hq).2⟩, rfl⟩
  · intro hT
    obtain ⟨n, hn⟩ := mem_iUnion.mp hT
    exact sliceFamily_mono (subset_iUnion ℱ n) hn

/-- Construction of a single retraction `f : K → K` on `S` for a countable `τ_ω`-closed family
`ℱ`, given fixed neighborhood sequences `W` around `p` and recursive retractions `rT` on slices. -/
lemma exists_retraction_singleton_top
    {S : Set K} {p : K} {W : Set K → ℕ → Set K}
    {rT : Set K → Set (Set K) → K → K} {DT : Set K → Set (Set K) → Set K}
    (hScl : IsClopen S) (hpS : p ∈ S)
    (hWcl : ∀ F k, IsClopen (W F k) ∧ p ∈ W F k)
    (hWsub : ∀ F, (@IsClosed K (omegaModTopology K) F ∧ p ∉ F) → (⋂ k, W F k) ⊆ Fᶜ)
    (hTspec : ∀ T, IsClopen T → T ⊆ S → p ∉ T →
      ∀ ℱ : Set (Set K), ℱ.Countable → (∀ F ∈ ℱ, @IsClosed K (omegaModTopology K) F) →
        (∀ x ∈ T, @ContinuousAt K K (omegaModTopology K) (omegaModTopology K) (rT T ℱ) x) ∧
        (∀ x ∈ T, rT T ℱ x ∈ T) ∧
        (∀ x ∈ T, rT T ℱ (rT T ℱ x) = rT T ℱ x) ∧
        (∀ F ∈ ℱ, ∀ x ∈ F ∩ T, rT T ℱ x ∈ F) ∧
        (∀ x ∈ T, rT T ℱ x ∈ DT T ℱ))
    {ℱ : Set (Set K)} (hℱcnt : ℱ.Countable)
    (hℱcl : ∀ F ∈ ℱ, @IsClosed K (omegaModTopology K) F) :
    ∃ f : K → K,
      (∀ x ∈ S, @ContinuousAt K K (omegaModTopology K) (omegaModTopology K) f x) ∧
      (∀ x ∈ S, f x ∈ S) ∧
      (∀ x ∈ S, f (f x) = f x) ∧
      (∀ F ∈ ℱ, ∀ x ∈ F ∩ S, f x ∈ F) ∧
      (∀ x ∈ S, f x ∈ ({p} ∪ ⋃ T ∈ sliceFamily S p W ℱ, DT T ℱ)) := by
  classical
  let A : Set (Set K × ℕ) := {q | q.1 ∈ ℱ ∧ p ∉ q.1}
  by_cases hAne : A.Nonempty
  · have hAcnt : A.Countable :=
      (hℱcnt.prod countable_univ).mono fun q hq ↦ Set.mem_prod.mpr ⟨hq.1, Set.mem_univ _⟩
    obtain ⟨e, he⟩ := hAcnt.exists_eq_range hAne
    have he_mem : ∀ j, (e j).1 ∈ ℱ ∧ p ∉ (e j).1 := fun j ↦ by
      have h1 : e j ∈ A := by rw [he]; exact mem_range_self j
      exact h1
    let V : ℕ → Set K := fun j ↦ W (e j).1 (e j).2
    let G : Set K := S ∩ ⋂ j : ℕ, V j
    let Sl : ℕ → Set K := fun j ↦ sliceOf S W (e j).1 (e j).2 ((List.range j).map e)
    have hSl_mem : ∀ j, Sl j ∈ sliceFamily S p W ℱ := fun j ↦ by
      refine ⟨(e j).1, (e j).2, (List.range j).map e, he_mem j, ?_, rfl⟩
      intro q hq
      obtain ⟨i, _, rfl⟩ := List.mem_map.mp hq
      exact he_mem i
    have hSl_eq : ∀ j x, x ∈ Sl j ↔ x ∈ S ∧ x ∉ V j ∧ ∀ i < j, x ∈ V i := by
      intro j x
      simp only [Sl, sliceOf, V, Set.mem_sdiff, Set.mem_iUnion₂, List.mem_map, List.mem_range]
      constructor
      · rintro ⟨⟨hxS, hxVj⟩, hnot⟩
        refine ⟨hxS, hxVj, fun i hij ↦ ?_⟩
        by_contra hxi
        exact hnot ⟨e i, ⟨i, hij, rfl⟩, hxS, hxi⟩
      · rintro ⟨hxS, hxVj, hprev⟩
        refine ⟨⟨hxS, hxVj⟩, ?_⟩
        rintro ⟨_, ⟨i, hij, rfl⟩, _, hxi⟩
        exact hxi (hprev i hij)
    have hG_om : @IsOpen K (omegaModTopology K) G :=
      @IsOpen.inter K (omegaModTopology K) _ _ (omegaModTopology_le _ hScl.isOpen)
        (isClopen_omega_iInter_isClopen fun j ↦ (hWcl (e j).1 (e j).2).1).2
    have hSl_om : ∀ j, @IsOpen K (omegaModTopology K) (Sl j) := fun j ↦
      omegaModTopology_le _ (sliceFamily_prop hScl hWcl ℱ (hSl_mem j)).1.isOpen
    have hG_disj : ∀ j, Disjoint G (Sl j) := fun j ↦ by
      rw [Set.disjoint_left]
      intro x hxG hxSl
      exact ((hSl_eq j x).mp hxSl).2.1 (mem_iInter.mp hxG.2 j)
    have hSl_disj : Pairwise fun j₁ j₂ ↦ Disjoint (Sl j₁) (Sl j₂) := by
      intro j₁ j₂ hne
      rw [Set.disjoint_left]
      intro x hx1 hx2
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · exact ((hSl_eq j₁ x).mp hx1).2.1 (((hSl_eq j₂ x).mp hx2).2.2 j₁ hlt)
      · exact ((hSl_eq j₂ x).mp hx2).2.1 (((hSl_eq j₁ x).mp hx1).2.2 j₂ hgt)
    have hpG : p ∈ G := ⟨hpS, mem_iInter.mpr fun j ↦ (hWcl (e j).1 (e j).2).2⟩
    have hcov : ∀ x ∈ S, x ∈ G ∨ ∃ j, x ∈ Sl j := by
      intro x hxS
      by_cases hxG : x ∈ G
      · exact Or.inl hxG
      · refine Or.inr ?_
        have hex : ∃ j, x ∉ V j := by
          by_contra hall
          push Not at hall
          exact hxG ⟨hxS, mem_iInter.mpr hall⟩
        let j := Nat.find hex
        refine ⟨j, (hSl_eq j x).mpr ⟨hxS, Nat.find_spec hex, fun i hij ↦ ?_⟩⟩
        by_contra hxi
        exact Nat.find_min hex hij hxi
    let f : K → K := fun x ↦ if hx : ∃ j, x ∈ Sl j then rT (Sl hx.choose) ℱ x else p
    have hf_G : ∀ x ∈ G, f x = p := fun x hxG ↦ by
      have hnot : ¬ ∃ j, x ∈ Sl j := fun ⟨j, hxj⟩ ↦ Set.disjoint_left.mp (hG_disj j) hxG hxj
      dsimp only [f]
      simp only [hnot, ↓reduceDIte]
    have hf_Sl : ∀ j {x}, x ∈ Sl j → f x = rT (Sl j) ℱ x := fun j x hxj ↦ by
      have hex : ∃ i, x ∈ Sl i := ⟨j, hxj⟩
      dsimp only [f]
      simp only [hex, ↓reduceDIte]
      have heq : hex.choose = j := by
        by_contra hne
        exact Set.disjoint_left.mp (hSl_disj hne) hex.choose_spec hxj
      rw [heq]
    refine ⟨f, ?_, ?_, ?_, ?_, ?_⟩
    · intro x hxS
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · have hev : f =ᶠ[@nhds K (omegaModTopology K) x] fun _ ↦ p :=
          Filter.eventually_of_mem (@IsOpen.mem_nhds K (omegaModTopology K) _ _ hG_om hxG) hf_G
        exact @ContinuousAt.congr K K (omegaModTopology K) (omegaModTopology K) _ _ _
          (@continuousAt_const K K (omegaModTopology K) (omegaModTopology K) x p) hev.symm
      · have hev : f =ᶠ[@nhds K (omegaModTopology K) x] rT (Sl j) ℱ :=
          Filter.eventually_of_mem
            (@IsOpen.mem_nhds K (omegaModTopology K) _ _ (hSl_om j) hxj) fun y hy ↦ hf_Sl j hy
        have hpr := sliceFamily_prop hScl hWcl ℱ (hSl_mem j)
        exact @ContinuousAt.congr K K (omegaModTopology K) (omegaModTopology K) _ _ _
          ((hTspec (Sl j) hpr.1 hpr.2.1 hpr.2.2 ℱ hℱcnt hℱcl).1 x hxj) hev.symm
    · intro x hxS
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · rw [hf_G x hxG]; exact hpS
      · rw [hf_Sl j hxj]
        have hpr := sliceFamily_prop hScl hWcl ℱ (hSl_mem j)
        exact hpr.2.1 ((hTspec (Sl j) hpr.1 hpr.2.1 hpr.2.2 ℱ hℱcnt hℱcl).2.1 x hxj)
    · intro x hxS
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · rw [hf_G x hxG, hf_G p hpG]
      · have hpr := sliceFamily_prop hScl hWcl ℱ (hSl_mem j)
        have hsp := hTspec (Sl j) hpr.1 hpr.2.1 hpr.2.2 ℱ hℱcnt hℱcl
        rw [hf_Sl j hxj, hf_Sl j (hsp.2.1 x hxj)]
        exact hsp.2.2.1 x hxj
    · intro F hFℱ x ⟨hxF, hxS⟩
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · rw [hf_G x hxG]
        by_contra hpF
        have hxW : x ∈ ⋂ k, W F k := mem_iInter.mpr fun k ↦ by
          have hmemA : (F, k) ∈ A := ⟨hFℱ, hpF⟩
          rw [he] at hmemA
          obtain ⟨j, hj⟩ := hmemA
          have hxj := mem_iInter.mp hxG.2 j
          simpa only [hj, V] using hxj
        exact hWsub F ⟨hℱcl F hFℱ, hpF⟩ hxW hxF
      · rw [hf_Sl j hxj]
        have hpr := sliceFamily_prop hScl hWcl ℱ (hSl_mem j)
        exact (hTspec (Sl j) hpr.1 hpr.2.1 hpr.2.2 ℱ hℱcnt hℱcl).2.2.2.1 F hFℱ x ⟨hxF, hxj⟩
    · intro x hxS
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · rw [hf_G x hxG]; exact Or.inl rfl
      · rw [hf_Sl j hxj]
        have hpr := sliceFamily_prop hScl hWcl ℱ (hSl_mem j)
        have hmem := (hTspec (Sl j) hpr.1 hpr.2.1 hpr.2.2 ℱ hℱcnt hℱcl).2.2.2.2 x hxj
        exact Or.inr (mem_iUnion₂.mpr ⟨Sl j, hSl_mem j, hmem⟩)
  · refine ⟨fun _ ↦ p, fun _ _ ↦ @continuousAt_const K K (omegaModTopology K)
      (omegaModTopology K) _ _, fun _ _ ↦ hpS, fun _ _ ↦ rfl, ?_, fun _ _ ↦ Or.inl rfl⟩
    intro F hFℱ _ _
    by_contra hpF
    exact hAne ⟨(F, 0), hFℱ, hpF⟩

/-- Single-top-point induction step: if `S` is `K`-clopen with `p ∈ S` and every `K`-clopen
`T ⊆ S` avoiding `p` has `HasMonoSokolovData T`, then `HasMonoSokolovData S`. -/
lemma hasMonoSokolovData_of_singleton_top [CompactSpace K] [T2Space K] [ScatteredSpace K]
    {S : Set K} {p : K} (hScl : IsClopen S) (hpS : p ∈ S)
    (hIH : ∀ T : Set K, IsClopen T → T ⊆ S → p ∉ T → HasMonoSokolovData T) :
    HasMonoSokolovData S := by
  classical
  have hW_ex : ∀ F : Set K, ∃ W : ℕ → Set K,
      (∀ k, IsClopen (W k) ∧ p ∈ W k) ∧
      ((@IsClosed K (omegaModTopology K) F ∧ p ∉ F) → (⋂ k, W k) ⊆ Fᶜ) := by
    intro F
    by_cases h : @IsClosed K (omegaModTopology K) F ∧ p ∉ F
    · obtain ⟨W, hW, hsub⟩ := exists_iInter_isClopen_subset_omegaOpen
        ((@isOpen_compl_iff K F (omegaModTopology K)).mpr h.1) h.2
      exact ⟨W, hW, fun _ ↦ hsub⟩
    · exact ⟨fun _ ↦ univ, fun _ ↦ ⟨isClopen_univ, trivial⟩, fun h' ↦ absurd h' h⟩
  choose W hWcl hWsub using hW_ex
  have hSub_ex : ∀ T : Set K, ∃ (rT : Set (Set K) → K → K) (DT : Set (Set K) → Set K),
      (IsClopen T ∧ T ⊆ S ∧ p ∉ T) →
      (∀ ℱ : Set (Set K), ℱ.Countable → (∀ F ∈ ℱ, @IsClosed K (omegaModTopology K) F) →
        (∀ x ∈ T, @ContinuousAt K K (omegaModTopology K) (omegaModTopology K) (rT ℱ) x) ∧
        (∀ x ∈ T, rT ℱ x ∈ T) ∧
        (∀ x ∈ T, rT ℱ (rT ℱ x) = rT ℱ x) ∧
        (∀ F ∈ ℱ, ∀ x ∈ F ∩ T, rT ℱ x ∈ F) ∧
        (DT ℱ).Countable ∧ (∀ x ∈ T, rT ℱ x ∈ DT ℱ)) ∧
      (∀ ℱ₁ ℱ₂ : Set (Set K), ℱ₁.Countable → ℱ₂.Countable →
        (∀ F ∈ ℱ₁, @IsClosed K (omegaModTopology K) F) →
        (∀ F ∈ ℱ₂, @IsClosed K (omegaModTopology K) F) →
        ℱ₁ ⊆ ℱ₂ → DT ℱ₁ ⊆ DT ℱ₂) ∧
      (∀ ℱ : ℕ → Set (Set K), Monotone ℱ →
        (∀ n, (ℱ n).Countable ∧ ∀ F ∈ ℱ n, @IsClosed K (omegaModTopology K) F) →
        DT (⋃ n, ℱ n) = ⋃ n, DT (ℱ n)) := by
    intro T
    by_cases h : IsClopen T ∧ T ⊆ S ∧ p ∉ T
    · obtain ⟨rT, DT, h1, h2, h3⟩ := hIH T h.1 h.2.1 h.2.2
      exact ⟨rT, DT, fun _ ↦ ⟨h1, h2, h3⟩⟩
    · exact ⟨fun _ x ↦ x, fun _ ↦ ∅, fun h' ↦ absurd h' h⟩
  choose rT DT hTspec using hSub_ex
  let D : Set (Set K) → Set K := fun ℱ ↦ {p} ∪ ⋃ T ∈ sliceFamily S p W ℱ, DT T ℱ
  have hr_ex : ∀ ℱ : Set (Set K), ∃ f : K → K,
      (ℱ.Countable ∧ ∀ F ∈ ℱ, @IsClosed K (omegaModTopology K) F) →
      (∀ x ∈ S, @ContinuousAt K K (omegaModTopology K) (omegaModTopology K) f x) ∧
      (∀ x ∈ S, f x ∈ S) ∧
      (∀ x ∈ S, f (f x) = f x) ∧
      (∀ F ∈ ℱ, ∀ x ∈ F ∩ S, f x ∈ F) ∧
      (∀ x ∈ S, f x ∈ D ℱ) := by
    intro ℱ
    by_cases hℱ : ℱ.Countable ∧ ∀ F ∈ ℱ, @IsClosed K (omegaModTopology K) F
    · obtain ⟨f, hf⟩ := exists_retraction_singleton_top hScl hpS hWcl hWsub
        (fun T hTcl hTS hpT ℱ' hℱ'c hℱ'cl ↦ by
          have h1 := (hTspec T ⟨hTcl, hTS, hpT⟩).1 ℱ' hℱ'c hℱ'cl
          exact ⟨h1.1, h1.2.1, h1.2.2.1, h1.2.2.2.1, h1.2.2.2.2.2⟩) hℱ.1 hℱ.2
      exact ⟨f, fun _ ↦ hf⟩
    · exact ⟨fun x ↦ x, fun h' ↦ absurd h' hℱ⟩
  choose r hr_spec using hr_ex
  refine ⟨r, D, ?_, ?_, ?_⟩
  · intro ℱ hℱcnt hℱcl
    have hmain := hr_spec ℱ ⟨hℱcnt, hℱcl⟩
    refine ⟨hmain.1, hmain.2.1, hmain.2.2.1, hmain.2.2.2.1, ?_, hmain.2.2.2.2⟩
    refine (countable_singleton p).union ((sliceFamily_countable hℱcnt).biUnion fun T hT ↦ ?_)
    exact ((hTspec T (sliceFamily_prop hScl hWcl ℱ hT)).1 ℱ hℱcnt hℱcl).2.2.2.2.1
  · intro ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12
    refine union_subset_union_right {p} ?_
    rintro x hx
    obtain ⟨T, hT1, hxT⟩ := mem_iUnion₂.mp hx
    refine mem_iUnion₂.mpr ⟨T, sliceFamily_mono h12 hT1, ?_⟩
    exact (hTspec T (sliceFamily_prop hScl hWcl ℱ₁ hT1)).2.1 ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12 hxT
  · intro ℱ hmono hℱ
    have hUcnt : (⋃ n, ℱ n).Countable := countable_iUnion fun n ↦ (hℱ n).1
    have hUcl : ∀ F ∈ ⋃ n, ℱ n, @IsClosed K (omegaModTopology K) F := by
      rintro F hF
      obtain ⟨n, hn⟩ := mem_iUnion.mp hF
      exact (hℱ n).2 F hn
    ext x
    constructor
    · rintro (rfl | hx)
      · exact mem_iUnion.mpr ⟨0, Or.inl rfl⟩
      · obtain ⟨T, hT, hxT⟩ := mem_iUnion₂.mp hx
        rw [sliceFamily_iUnion hmono] at hT
        obtain ⟨n₀, hn₀⟩ := mem_iUnion.mp hT
        have hTpr := sliceFamily_prop hScl hWcl (ℱ n₀) hn₀
        rw [(hTspec T hTpr).2.2 ℱ hmono hℱ] at hxT
        obtain ⟨n₁, hn₁⟩ := mem_iUnion.mp hxT
        let n := max n₀ n₁
        refine mem_iUnion.mpr ⟨n, Or.inr (mem_iUnion₂.mpr ⟨T,
          sliceFamily_mono (hmono (le_max_left _ _)) hn₀, ?_⟩)⟩
        exact (hTspec T hTpr).2.1 (ℱ n₁) (ℱ n) (hℱ n₁).1 (hℱ n).1 (hℱ n₁).2 (hℱ n).2
          (hmono (le_max_right _ _)) hn₁
    · intro hx
      obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      rcases hn with rfl | hxT
      · exact Or.inl rfl
      · obtain ⟨T, hTn, hxDT⟩ := mem_iUnion₂.mp hxT
        refine Or.inr (mem_iUnion₂.mpr ⟨T, sliceFamily_mono (subset_iUnion ℱ n) hTn, ?_⟩)
        exact (hTspec T (sliceFamily_prop hScl hWcl (ℱ n) hTn)).2.1 (ℱ n) (⋃ m, ℱ m)
          (hℱ n).1 hUcnt (hℱ n).2 hUcl (subset_iUnion ℱ n) hxDT

/-- Well-founded induction on `cbRank S` proving `HasMonoSokolovData S` for every `K`-clopen `S`. -/
lemma hasMonoSokolovData_of_isClopen [CompactSpace K] [T2Space K] [ScatteredSpace K] :
    ∀ (θ : Ordinal.{0}) (S : Set K), IsClopen S → cbRank S = θ → HasMonoSokolovData S := by
  intro θ
  induction θ using WellFoundedLT.induction with
  | ind θ ih =>
    intro S hScl hSrank
    by_cases hSne : S.Nonempty
    · obtain ⟨α, hαeq, hαne, hαfin⟩ := cbRank_eq_succ_and_finite hScl.isClosed hSne
      have hαsub : cbDeriv S α ⊆ S := by
        have h0 : (0 : Ordinal.{0}) ≤ α := bot_le
        have h1 := cbDeriv_antitone S h0
        rwa [cbDeriv_zero] at h1
      obtain ⟨n, P, p, hPinfo, hPdisj, hPcov⟩ :=
        exists_clopen_partition_of_finite hScl hαsub hαfin hαne
      refine hasMonoSokolovData_of_finite_clopen_partition (fun i ↦ (hPinfo i).1) hPdisj hPcov ?_
      intro i
      refine hasMonoSokolovData_of_singleton_top (hPinfo i).1 (hPinfo i).2.2.1 ?_
      intro T hTcl hTP hpT
      have hdisj : Disjoint T (cbDeriv S α) := by
        rw [Set.disjoint_left]
        intro x hxT hxα
        have hxp : x = p i := by
          have : x ∈ P i ∩ cbDeriv S α := ⟨hTP hxT, hxα⟩
          rw [(hPinfo i).2.2.2] at this
          exact this
        exact hpT (hxp ▸ hxT)
      have hTrank : cbRank T < θ :=
        hSrank ▸ cbRank_lt_of_clopen_disjoint_top hTcl.isOpen
          (subset_trans hTP (hPinfo i).2.1) hαeq hdisj
      exact ih (cbRank T) hTrank T hTcl rfl
    · rw [Set.not_nonempty_iff_eq_empty] at hSne
      subst hSne
      refine ⟨fun _ x ↦ x, fun _ ↦ ∅, ?_, fun _ _ _ _ _ _ _ ↦ subset_rfl,
        fun _ _ _ ↦ by simp only [iUnion_empty]⟩
      intro _ _ _
      exact ⟨fun _ h ↦ h.elim, fun _ h ↦ h.elim, fun _ h ↦ h.elim,
        fun _ _ _ h ↦ h.2.elim, countable_empty, fun _ h ↦ h.elim⟩

end MonotoneSokolovInduction

/-- **TBE-OP-2737** is true: the `ω`-modification of every scattered compact Hausdorff space
is monotonically Sokolov. -/
theorem proved : QagtPartQ2.TkachukScatteredCompactOmegaModMonotonicallySokolov := by
  intro K tK hcomp hT2 hscat
  refine ⟨t35Space_omegaMod, ?_⟩
  obtain ⟨r, D, hmain, hmono, hcont⟩ :=
    hasMonoSokolovData_of_isClopen (cbRank (univ : Set K)) univ isClopen_univ rfl
  let N : Set (Set K) → Set (Set K) := fun ℱ ↦ (fun c : K ↦ ({c} : Set K)) '' D ℱ
  refine ⟨r, N, ?_, ?_, ?_⟩
  · intro ℱ hℱcnt hℱcl
    obtain ⟨hrc, _, hrid, hrF, hDcnt, hrD⟩ := hmain ℱ hℱcnt hℱcl
    refine ⟨?_, fun x ↦ hrid x trivial, ?_, hDcnt.image _, ?_⟩
    · rw [@continuous_iff_continuousAt K K (omegaModTopology K) (omegaModTopology K)]
      exact fun x ↦ hrc x trivial
    · rintro F hF _ ⟨x, hxF, rfl⟩
      exact hrF F hF x ⟨hxF, trivial⟩
    · rintro y ⟨x, rfl⟩ U _ hyU
      exact ⟨{r ℱ x}, ⟨r ℱ x, hrD x trivial, rfl⟩, rfl, singleton_subset_iff.mpr hyU⟩
  · intro ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12
    exact image_mono (hmono ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12)
  · intro ℱ hℱmono hℱ
    dsimp only [N]
    rw [hcont ℱ hℱmono hℱ, image_iUnion]

end TopologyByExample.OpenProblems.Solutions.TbeOp2737

end
end _Consolidated_015

-- Source: TbeOp2848/ClopenSums.lean
section _Consolidated_016

/-!
# Homeomorphisms built from discrete sums

These gluing and absorption lemmas are used for the transversals in Question 1.1 of Buzyakova
and West.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2848

open Set Topology Function

/-- An injective map out of a discrete sum is an open embedding if each slice is one. -/
theorem openEmbedding_of_slices {ι A X : Type*} [TopologicalSpace ι] [DiscreteTopology ι]
    [TopologicalSpace A] [TopologicalSpace X] (g : ι × A → X) (hi : Injective g)
    (ho : ∀ i, IsOpenEmbedding (fun a => g (i, a))) : IsOpenEmbedding g := by
  refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
    ⟨continuous_prod_of_discrete_left.mpr (fun i => (ho i).continuous), hi, ?_⟩
  intro U hU
  have he : g '' U = ⋃ i, (fun a => g (i, a)) '' ((fun a => (i, a)) ⁻¹' U) := by
    ext x
    simp only [mem_image, mem_iUnion, mem_preimage, Prod.exists]
  rw [he]
  exact isOpen_iUnion fun i => (ho i).isOpenMap _ (hU.preimage (by fun_prop))

end TopologyByExample.OpenProblems.Solutions.TbeOp2848

end
end _Consolidated_016

-- Source: TbeOp3883.lean
section _Consolidated_017

/-!
# Hereditarily monotonically retractable spaces have a countable network

We prove `QagtPartQ2.TkachukHereditarilyMonotonicallyRetractableCosmic`, a positive answer to
Tkachuk's question whether a Tychonoff space all of whose subspaces are monotonically retractable
has a countable network.

No subspace carries an `ω₁`-obstruction, since a space with one is not monotonically retractable,
so the space is separable. For a countable dense set `D`, the retraction `r D` fixes every point
of `D` (they lie in its range), so it is the identity, and its countable network `N D` is then a
countable network of the whole space.

## References and sources

* V. V. Tkachuk, *Sixteen years of `C_p`-theory*, Questions and Answers in General Topology 35
  (2017), 1–48: Problems 49 and 50, p. 28, and Definitions 4.3, 4.4, 4.19, 5.18 and 5.22 (read).

Positive answers are reported to appear in F. Casarrubias-Segura and R. Rojas-Hernández,
*Hereditarily monotonically Sokolov spaces have countable network weight*, Topology Appl. 260
(2019), 178–188. That paper was not obtained and was not read; the proof here is self-contained
and may differ from the published one.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace TopologyByExample.OpenProblems.QagtPartQ2
open TopologyByExample.OpenProblems.Solutions.HereditarilyMonotone

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3883

/-- A Tychonoff space all of whose subspaces are monotonically retractable has a countable
network (Tkachuk's Problem 49). -/
theorem proved : TkachukHereditarilyMonotonicallyRetractableCosmic := by
  intro X _ _ hY
  have : SeparableSpace X := separableSpace_of_forall_not_obstruction fun Y h =>
    not_isMonotonicallyRetractable h (hY Y)
  have : SeparableSpace (univ : Set X) :=
    (Homeomorph.Set.univ X).symm.surjective.denseRange.separableSpace
      (Homeomorph.Set.univ X).symm.continuous
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense (univ : Set X)
  obtain ⟨-, r, N, h1, -, -⟩ := hY univ
  obtain ⟨hrc, hidem, hDr, hNc, hnet⟩ := h1 D hDc
  have hr : r D = id := hrc.ext_on hD continuous_id fun d hd => by
    obtain ⟨z, rfl⟩ := hDr hd; exact hidem z
  refine hasCountableNetwork_of_univ ⟨_, hNc, fun U hU x hx => ?_⟩
  obtain ⟨M, hM, hxM, hMU⟩ := hnet x U hU (by rw [hr]; exact hx)
  exact ⟨M, hM, hxM, by rwa [hr, image_id] at hMU⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3883

end
end _Consolidated_017

-- Source: ProblemImplications.lean
section _Consolidated_018

/-!
# The omega-modification of a scattered Sokolov compactum

Evgenii Pavlov's solution of TBE-OP-2737 applies to every scattered compact
Hausdorff space, so the Sokolov hypothesis in TBE-OP-3890 can be dropped.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.ProblemImplications

open QagtPartQ2

/-- Tkachuk's Problem 53 follows from Problem 51 by dropping the Sokolov hypothesis. -/
public theorem op3890 : TkachukScatteredSokolovCompactOmegaModMonotonicallySokolov :=
  fun K _ hcompact hHausdorff hscattered _ ↦ TbeOp2737.proved K hcompact hHausdorff hscattered

end TopologyByExample.OpenProblems.Solutions.ProblemImplications

end _Consolidated_018
