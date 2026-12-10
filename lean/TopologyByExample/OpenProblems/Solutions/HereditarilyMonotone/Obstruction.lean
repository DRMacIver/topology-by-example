/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import TopologyByExample.OpenProblems.QagtPartQ2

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
    ext a; simp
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
      (by simpa [compl_ofPred, not_lt] using (hcl α).isOpen_compl)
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
  have hT : IsOpen T := by simpa [compl_ofPred, not_lt] using (hcl α).isOpen_compl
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
    isOpen_interior.inter (by simpa [compl_ofPred, not_lt] using (hcl _).isOpen_compl)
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
