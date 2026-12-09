/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0051.Bookkeeping
public import TopologyByExample.OpenProblems.Solutions.TbeOp0051.LimitSeparation

/-!
# Tomita's construction: thinning the index set

Given a `TestEmbedding E` of the free group into a Hausdorff abelian topological group, we choose
by transfinite recursion over `Kap` a set `I` of generator indices, containing all the indices of
the two bad sequences, such that

* every injective sequence supported in `I` is the task of some stage `ρ` with `genIdx ρ ∈ I`;
* along no free ultrafilter do both bad sequences converge (through `e`) to images of elements
  supported in `I`.

At stage `α` the recursion looks at the sequence `stageSeq α`; if all its supports lie among the
indices chosen so far, it adds a generator `genIdx σ` whose task is that sequence, avoiding a set
`Jpre` of fewer than continuum forbidden indices. The forbidden indices are witnesses: for each
free ultrafilter `U` that first becomes bad (in the sense of `badUltrafilters`) at a stage `μ`,
some index in the support of one of the two limits that has not been chosen up to stage `μ`
(`wit`). Such a witness exists because a bad ultrafilter for the indices chosen up to `μ` would
otherwise, after eliminating the generator added at stage `μ`, be bad at an earlier stage or for
the bad indices alone. Since a witness is never chosen later, the limits of the bad sequences
along any free ultrafilter cannot both be supported in the final set.

This is Step 6 of the proof of the case `M = 1` of Theorem 10 of A. H. Tomita, *A van Douwen-like
ZFC theorem for small powers of countably compact groups without non-trivial convergent
sequences*, Topology Appl. 259 (2019) 347–364 (arXiv:1909.03357). Tomita's conditions on the
recursion are reorganised here as the existence of witnesses (`wit_spec`), the fact that they are
never chosen (`wit_notMem_thinSet`) and the cardinal bounds (`mk_Ipre_lt`, `mk_Jpre_lt`); the
bookkeeping by `stageSeq` replaces Tomita's choice of the least admissible index.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology
open scoped Cardinal

namespace TopologyByExample.Tomita

noncomputable section

variable {P : Type} [AddCommGroup P] [TopologicalSpace P] (E : TestEmbedding P)

/-! ## Chosen limits of the bad sequences -/

open scoped Classical in
/-- A chosen limit (through `e`) of the `n`-th bad sequence along `U`, if there is one. -/
def badLim (n : Fin 2) (U : Ultrafilter ℕ) : Free :=
  if h : ∃ ℓ, Tendsto (fun i => E.e (bad n i)) (U : Filter ℕ) (𝓝 (E.e ℓ)) then h.choose else 0

/-- The chosen limit is a limit as soon as there is one. -/
theorem tendsto_badLim {n : Fin 2} {U : Ultrafilter ℕ} {ℓ : Free}
    (h : Tendsto (fun i => E.e (bad n i)) (U : Filter ℕ) (𝓝 (E.e ℓ))) :
    Tendsto (fun i => E.e (bad n i)) (U : Filter ℕ) (𝓝 (E.e (badLim E n U))) := by
  have h' : ∃ ℓ, Tendsto (fun i => E.e (bad n i)) (U : Filter ℕ) (𝓝 (E.e ℓ)) := ⟨ℓ, h⟩
  rw [badLim, dite_eq_left h']
  exact h'.choose_spec

/-- In a Hausdorff group the chosen limit is the limit. -/
theorem badLim_eq [T2Space P] {n : Fin 2} {U : Ultrafilter ℕ} {ℓ : Free}
    (h : Tendsto (fun i => E.e (bad n i)) (U : Filter ℕ) (𝓝 (E.e ℓ))) : badLim E n U = ℓ :=
  tendsto_bad_unique E (tendsto_badLim E h) h

/-- Once `U` is bad for some index set, it is bad for `I` exactly when a nonzero combination of
the chosen limits is supported in `I`. -/
theorem mem_badUltrafilters_iff [T2Space P] {I I' : Set Idx} {U : Ultrafilter ℕ}
    (hU : U ∈ badUltrafilters E I') :
    U ∈ badUltrafilters E I ↔
      ∃ r : Fin 2 → ℤ, r ≠ 0 ∧ r 0 • badLim E 0 U + r 1 • badLim E 1 U ∈ supported I := by
  obtain ⟨hc, ℓ₀, ℓ₁, h₀, h₁, -⟩ := hU
  constructor
  · rintro ⟨-, m₀, m₁, g₀, g₁, r, hr, hs⟩
    rw [badLim_eq E g₀, badLim_eq E g₁]
    exact ⟨r, hr, hs⟩
  · rintro ⟨r, hr, hs⟩
    exact ⟨hc, _, _, tendsto_badLim E h₀, tendsto_badLim E h₁, r, hr, hs⟩

/-! ## Histories -/

/-- The generator indices chosen at the stages in `S` by the history `r`. -/
def chosen (r : Kap → Option Kap) (S : Set Kap) : Set Idx :=
  {x | ∃ ν ∈ S, ∃ σ, r ν = some σ ∧ x = genIdx σ}

/-- The indices available after stage `μ`: the bad indices and those chosen up to `μ`. -/
def Ihist (r : Kap → Option Kap) (μ : Kap) : Set Idx :=
  Set.range badIdx ∪ chosen r (Set.Iic μ)

/-- The indices available before stage `α`: the bad indices and those chosen before `α`. -/
def Ipre (r : Kap → Option Kap) (α : Kap) : Set Idx :=
  Set.range badIdx ∪ chosen r (Set.Iio α)

/-- `U` becomes bad exactly at stage `μ` of the history `r`. -/
def IsFirst (r : Kap → Option Kap) (U : Ultrafilter ℕ) (μ : Kap) : Prop :=
  U ∈ badUltrafilters E (Ihist r μ) ∧ ∀ ν < μ, U ∉ badUltrafilters E (Ihist r ν)

open scoped Classical in
/-- An index in the support of one of the chosen limits along `U` that is not available after
stage `μ`, if there is one. -/
def wit (r : Kap → Option Kap) (U : Ultrafilter ℕ) (μ : Kap) : Idx :=
  if h : ∃ s, s ∉ Ihist r μ ∧ (s ∈ (badLim E 0 U).support ∨ s ∈ (badLim E 1 U).support) then
    h.choose
  else badIdx (0, 0)

/-- The indices forbidden at stage `α`: the witnesses of the ultrafilters that became bad before
stage `α`. -/
def Jpre (r : Kap → Option Kap) (α : Kap) : Set Idx :=
  {s | ∃ μ < α, ∃ U, IsFirst E r U μ ∧ s = wit E r U μ}

open scoped Classical in
/-- The choice at stage `α`, given the available indices `A` and the forbidden indices `B`. -/
def stepOf (α : Kap) (A B : Set Idx) : Option Kap :=
  if h : (∀ k, ↑((stageSeq α).val k).support ⊆ A) ∧
      ∃ σ, task σ = some (stageSeq α) ∧ genIdx σ ∉ B then
    some h.2.choose
  else none

/-- The choice at stage `α` given the history `r`. -/
def step (α : Kap) (r : Kap → Option Kap) : Option Kap :=
  stepOf α (Ipre r α) (Jpre E r α)

/-- The history of the recursion. -/
def thinRec : Kap → Option Kap :=
  wellFounded_lt.fix fun α rec => step E α fun ν => if h : ν < α then rec ν h else none

/-- The final index set. -/
def thinSet : Set Idx :=
  Set.range badIdx ∪ chosen (thinRec E) Set.univ

/-! ## The recursion equation -/

/-- The chosen indices depend only on the history at the stages in `S`. -/
theorem chosen_congr {r r' : Kap → Option Kap} {S : Set Kap} (h : ∀ ν ∈ S, r ν = r' ν) :
    chosen r S = chosen r' S := by
  ext x
  constructor
  · rintro ⟨ν, hν, σ, hσ, rfl⟩
    exact ⟨ν, hν, σ, by rw [← h ν hν]; exact hσ, rfl⟩
  · rintro ⟨ν, hν, σ, hσ, rfl⟩
    exact ⟨ν, hν, σ, by rw [h ν hν]; exact hσ, rfl⟩

/-- The chosen indices are monotone in the set of stages. -/
theorem chosen_mono (r : Kap → Option Kap) {S S' : Set Kap} (h : S ⊆ S') :
    chosen r S ⊆ chosen r S' := by
  rintro x ⟨ν, hν, σ, hσ, rfl⟩
  exact ⟨ν, h hν, σ, hσ, rfl⟩

/-- The available indices grow with the stage. -/
theorem Ihist_mono (r : Kap → Option Kap) {ν μ : Kap} (h : ν ≤ μ) : Ihist r ν ⊆ Ihist r μ :=
  Set.union_subset_union_right _ (chosen_mono r (Set.Iic_subset_Iic.mpr h))

/-- Indices available after stage `μ` are available before any later stage. -/
theorem Ihist_subset_Ipre (r : Kap → Option Kap) {μ α : Kap} (h : μ < α) :
    Ihist r μ ⊆ Ipre r α :=
  Set.union_subset_union_right _ (chosen_mono r (Set.Iic_subset_Iio.mpr h))

/-- The indices available before stage `α` depend only on the history before `α`. -/
theorem Ipre_congr {r r' : Kap → Option Kap} {α : Kap} (h : ∀ ν < α, r ν = r' ν) :
    Ipre r α = Ipre r' α := by
  rw [Ipre, Ipre, chosen_congr fun ν hν => h ν hν]

/-- The indices available after stage `μ` depend only on the history up to `μ`. -/
theorem Ihist_congr {r r' : Kap → Option Kap} {μ : Kap} (h : ∀ ν ≤ μ, r ν = r' ν) :
    Ihist r μ = Ihist r' μ := by
  rw [Ihist, Ihist, chosen_congr fun ν hν => h ν hν]

/-- Becoming bad at stage `μ` depends only on the available indices up to `μ`. -/
theorem isFirst_congr {r r' : Kap → Option Kap} {U : Ultrafilter ℕ} {μ : Kap}
    (h : ∀ ν ≤ μ, Ihist r ν = Ihist r' ν) : IsFirst E r U μ ↔ IsFirst E r' U μ := by
  unfold IsFirst
  rw [h μ le_rfl]
  refine and_congr_right' (forall₂_congr fun ν hν => ?_)
  rw [h ν hν.le]

/-- The witness at stage `μ` depends only on the indices available after `μ`. -/
theorem wit_congr {r r' : Kap → Option Kap} {U : Ultrafilter ℕ} {μ : Kap}
    (h : Ihist r μ = Ihist r' μ) : wit E r U μ = wit E r' U μ := by
  unfold wit
  rw [h]

/-- The forbidden indices at stage `α` depend only on the history before `α`. -/
theorem Jpre_congr {r r' : Kap → Option Kap} {α : Kap} (h : ∀ ν < α, r ν = r' ν) :
    Jpre E r α = Jpre E r' α := by
  have hI : ∀ μ < α, Ihist r μ = Ihist r' μ := fun μ hμ =>
    Ihist_congr fun ν hν => h ν (lt_of_le_of_lt hν hμ)
  ext s
  simp only [Jpre, Set.mem_ofPred_eq]
  refine exists_congr fun μ => and_congr_right fun hμ => exists_congr fun U => ?_
  rw [isFirst_congr E fun ν hν => hI ν (lt_of_le_of_lt hν hμ), wit_congr E (hI μ hμ)]

/-- The step at stage `α` depends only on the history before `α`. -/
theorem step_congr {r r' : Kap → Option Kap} {α : Kap} (h : ∀ ν < α, r ν = r' ν) :
    step E α r = step E α r' := by
  rw [step, step, Ipre_congr h, Jpre_congr E h]

/-- The recursion equation. -/
theorem thinRec_eq (α : Kap) : thinRec E α = step E α (thinRec E) := by
  conv_lhs => rw [thinRec, WellFounded.fix_eq]
  refine step_congr E fun ν hν => ?_
  rw [dite_eq_left hν]
  rfl

/-- A choice of the step is a task for the stage's sequence and is not forbidden. -/
theorem stepOf_eq_some {α σ : Kap} {A B : Set Idx} (h : stepOf α A B = some σ) :
    task σ = some (stageSeq α) ∧ genIdx σ ∉ B := by
  unfold stepOf at h
  split_ifs at h with hc
  obtain rfl := Option.some.inj h
  exact hc.2.choose_spec

/-- The step chooses an index when its conditions can be met. -/
theorem exists_stepOf_eq_some {α : Kap} {A B : Set Idx}
    (hA : ∀ k, ↑((stageSeq α).val k).support ⊆ A)
    (hB : ∃ σ, task σ = some (stageSeq α) ∧ genIdx σ ∉ B) : ∃ σ, stepOf α A B = some σ := by
  unfold stepOf
  rw [dite_eq_left ⟨hA, hB⟩]
  exact ⟨_, rfl⟩

/-- A choice of the recursion is a task for the stage's sequence, avoiding the forbidden
indices. -/
theorem thinRec_spec {α σ : Kap} (h : thinRec E α = some σ) :
    task σ = some (stageSeq α) ∧ genIdx σ ∉ Jpre E (thinRec E) α := by
  rw [thinRec_eq, step] at h
  exact stepOf_eq_some h

/-! ## Cardinal bounds -/

/-- Fewer than continuum indices are chosen before any stage. -/
theorem mk_chosen_Iio_lt (r : Kap → Option Kap) (α : Kap) : #(chosen r (Set.Iio α)) < 𝔠 := by
  have hsub : chosen r (Set.Iio α) ⊆
      Set.range (fun ν : Set.Iio α => genIdx ((r ν).getD ν)) := by
    rintro x ⟨ν, hν, σ, hσ, rfl⟩
    exact ⟨⟨ν, hν⟩, by simp [hσ]⟩
  exact (Cardinal.mk_le_mk_of_subset hsub).trans_lt
    (Cardinal.mk_range_le.trans_lt (mk_Iio_kap_lt α))

/-- Fewer than continuum indices are available before any stage. -/
theorem mk_Ipre_lt (r : Kap → Option Kap) (α : Kap) : #(Ipre r α) < 𝔠 :=
  (Cardinal.mk_union_le _ _).trans_lt <| Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum
    mk_range_badIdx_lt (mk_chosen_Iio_lt r α)

/-- An ultrafilter becomes bad at no more than one stage. -/
theorem IsFirst.unique {r : Kap → Option Kap} {U : Ultrafilter ℕ} {μ μ' : Kap}
    (h : IsFirst E r U μ) (h' : IsFirst E r U μ') : μ = μ' := by
  rcases lt_trichotomy μ μ' with hlt | heq | hgt
  · exact absurd h.1 (h'.2 μ hlt)
  · exact heq
  · exact absurd h'.1 (h.2 μ' hgt)

/-- Fewer than continuum indices are forbidden at any stage. -/
theorem mk_Jpre_lt [IsTopologicalAddGroup P] (r : Kap → Option Kap) (α : Kap) :
    #(Jpre E r α) < 𝔠 := by
  classical
  let g : badUltrafilters E (Ipre r α) → Idx := fun U =>
    if h : ∃ μ, IsFirst E r U μ then wit E r U h.choose else badIdx (0, 0)
  have hsub : Jpre E r α ⊆ Set.range g := by
    rintro s ⟨μ, hμ, U, hU, rfl⟩
    refine ⟨⟨U, badUltrafilters_mono E (Ihist_subset_Ipre r hμ) hU.1⟩, ?_⟩
    have hex : ∃ μ, IsFirst E r U μ := ⟨μ, hU⟩
    simp only [g, dite_eq_left hex]
    rw [IsFirst.unique E hex.choose_spec hU]
  exact (Cardinal.mk_le_mk_of_subset hsub).trans_lt <| Cardinal.mk_range_le.trans_lt <|
    (mk_badUltrafilters_le E _).trans_lt (mk_supported_lt (mk_Ipre_lt r α))

/-- When the supports of the stage's sequence are available, the step chooses an index. -/
theorem exists_step_eq_some [IsTopologicalAddGroup P] {r : Kap → Option Kap} {α : Kap}
    (hA : ∀ k, ↑((stageSeq α).val k).support ⊆ Ipre r α) : ∃ σ, step E α r = some σ := by
  obtain ⟨σ, hσY, hσ⟩ := exists_task_eq (stageSeq α) (Y := genIdx ⁻¹' Jpre E r α)
    ((Cardinal.mk_preimage_of_injective _ _ genIdx_injective).trans_lt (mk_Jpre_lt E r α))
  exact exists_stepOf_eq_some hA ⟨σ, hσ, hσY⟩

/-! ## Witnesses -/

/-- A finite set of available indices lies among the bad indices or is available after a single
stage. -/
theorem finite_subset_chosen {r : Kap → Option Kap} {S : Set Kap} {F : Finset Idx}
    (hF : ↑F ⊆ Set.range badIdx ∪ chosen r S) :
    ↑F ⊆ Set.range badIdx ∨ ∃ ν ∈ S, ↑F ⊆ Ihist r ν := by
  classical
  induction F using Finset.induction_on with
  | empty => exact Or.inl (by simp)
  | insert x F _ ih =>
    rw [Finset.coe_insert, Set.insert_subset_iff] at hF
    rw [Finset.coe_insert]
    rcases ih hF.2 with h | ⟨ν, hν, h⟩
    · rcases hF.1 with hx | ⟨ν', hν', σ, hσ, rfl⟩
      · exact Or.inl (Set.insert_subset hx h)
      · exact Or.inr ⟨ν', hν', Set.insert_subset (Or.inr ⟨ν', le_refl ν', σ, hσ, rfl⟩)
          (h.trans Set.subset_union_left)⟩
    · rcases hF.1 with hx | ⟨ν', hν', σ, hσ, rfl⟩
      · exact Or.inr ⟨ν, hν, Set.insert_subset (Or.inl hx) h⟩
      · rcases le_total ν ν' with hle | hle
        · exact Or.inr ⟨ν', hν', Set.insert_subset (Or.inr ⟨ν', le_refl ν', σ, hσ, rfl⟩)
            (h.trans (Ihist_mono r hle))⟩
        · exact Or.inr ⟨ν, hν, Set.insert_subset (Or.inr ⟨ν', hle, σ, hσ, rfl⟩) h⟩

/-- At most one index becomes available at stage `μ`. -/
theorem exists_Ihist_subset_insert (r : Kap → Option Kap) (μ : Kap) :
    ∃ g, Ihist r μ ⊆ insert g (Ipre r μ) := by
  cases hμ : r μ with
  | none =>
    refine ⟨badIdx (0, 0), fun x hx => Or.inr ?_⟩
    rcases hx with hx | ⟨ν, hν, σ, hσ, rfl⟩
    · exact Or.inl hx
    · refine Or.inr ⟨ν, lt_of_le_of_ne (Set.mem_Iic.mp hν) ?_, σ, hσ, rfl⟩
      rintro rfl
      rw [hμ] at hσ
      cases hσ
  | some τ =>
    refine ⟨genIdx τ, fun x hx => ?_⟩
    rcases hx with hx | ⟨ν, hν, σ, hσ, rfl⟩
    · exact Or.inr (Or.inl hx)
    · rcases lt_or_eq_of_le (Set.mem_Iic.mp hν) with hlt | rfl
      · exact Or.inr (Or.inr ⟨ν, hlt, σ, hσ, rfl⟩)
      · rw [hμ] at hσ
        obtain rfl := Option.some.inj hσ
        exact Or.inl rfl

/-- Some nonzero combination of two elements of the free group vanishes at a given index. -/
theorem exists_combo_apply_eq_zero (ℓ₀ ℓ₁ : Free) (g : Idx) :
    ∃ r : Fin 2 → ℤ, r ≠ 0 ∧ (r 0 • ℓ₀ + r 1 • ℓ₁) g = 0 := by
  by_cases hc : ℓ₀ g = 0 ∧ ℓ₁ g = 0
  · refine ⟨![1, 0], fun h => by simpa using congrFun h 0, ?_⟩
    simp [hc.1]
  · refine ⟨![ℓ₁ g, -ℓ₀ g], fun h => hc ⟨?_, ?_⟩, ?_⟩
    · simpa using congrFun h 1
    · simpa using congrFun h 0
    · simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Finsupp.coe_add, Finsupp.coe_smul,
        Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      ring

/-- (K1) An ultrafilter that becomes bad at stage `μ` has a witness: an index in the support of
one of the two limits that is not available after stage `μ`. -/
theorem wit_spec [IsTopologicalAddGroup P] [T2Space P] {r : Kap → Option Kap}
    {U : Ultrafilter ℕ} {μ : Kap} (h : IsFirst E r U μ) :
    wit E r U μ ∉ Ihist r μ ∧
      (wit E r U μ ∈ (badLim E 0 U).support ∨ wit E r U μ ∈ (badLim E 1 U).support) := by
  have hex : ∃ s, s ∉ Ihist r μ ∧
      (s ∈ (badLim E 0 U).support ∨ s ∈ (badLim E 1 U).support) := by
    by_contra hno
    have h₀ : badLim E 0 U ∈ supported (Ihist r μ) := mem_supported.mpr fun s hs => by
      by_contra hsI
      exact hno ⟨s, hsI, Or.inl hs⟩
    have h₁ : badLim E 1 U ∈ supported (Ihist r μ) := mem_supported.mpr fun s hs => by
      by_contra hsI
      exact hno ⟨s, hsI, Or.inr hs⟩
    obtain ⟨g, hg⟩ := exists_Ihist_subset_insert r μ
    obtain ⟨c, hc, hcg⟩ := exists_combo_apply_eq_zero (badLim E 0 U) (badLim E 1 U) g
    set v := c 0 • badLim E 0 U + c 1 • badLim E 1 U with hv
    have hvI : v ∈ supported (Ihist r μ) :=
      (supported _).add_mem ((supported _).zsmul_mem h₀ _) ((supported _).zsmul_mem h₁ _)
    have hvpre : ↑v.support ⊆ Set.range badIdx ∪ chosen r (Set.Iio μ) := by
      intro x hx
      rcases hg (mem_supported.mp hvI hx) with rfl | hx'
      · exact absurd hcg (Finsupp.mem_support_iff.mp hx)
      · exact hx'
    rcases finite_subset_chosen hvpre with hb | ⟨ν, hν, hb⟩
    · have hU : U ∈ badUltrafilters E (Set.range badIdx) :=
        (mem_badUltrafilters_iff E h.1).mpr ⟨c, hc, mem_supported.mpr hb⟩
      rw [badUltrafilters_range_badIdx] at hU
      exact hU
    · exact h.2 ν hν ((mem_badUltrafilters_iff E h.1).mpr ⟨c, hc, mem_supported.mpr hb⟩)
  rw [wit, dite_eq_left hex]
  exact hex.choose_spec

/-- (K2) A witness is never chosen. -/
theorem wit_notMem_thinSet [IsTopologicalAddGroup P] [T2Space P] {U : Ultrafilter ℕ} {μ : Kap}
    (h : IsFirst E (thinRec E) U μ) : wit E (thinRec E) U μ ∉ thinSet E := by
  have hw := (wit_spec E h).1
  rintro (hx | ⟨ν, -, σ, hσ, hx⟩)
  · exact hw (Or.inl hx)
  · rcases le_or_gt ν μ with hle | hlt
    · exact hw (Or.inr ⟨ν, hle, σ, hσ, hx⟩)
    · exact (thinRec_spec E hσ).2 ⟨μ, hlt, U, h, hx.symm⟩

/-! ## The thinned index set -/

/-- Tomita's thinning: a set `I` of indices containing the bad indices such that every injective
sequence supported in `I` is the task of a stage `ρ` with `genIdx ρ ∈ I`, while along no free
ultrafilter do both bad sequences converge to images of elements supported in `I`. -/
theorem exists_thinning {P : Type} [AddCommGroup P] [TopologicalSpace P]
    [IsTopologicalAddGroup P] [T2Space P] (E : TestEmbedding P) :
    ∃ I : Set Idx, Set.range badIdx ⊆ I ∧
      (∀ h : Seq, (∀ k, ↑(h.val k).support ⊆ I) → ∃ ρ, task ρ = some h ∧ genIdx ρ ∈ I) ∧
      (∀ U : Ultrafilter ℕ, (U : Filter ℕ) ≤ cofinite → ∀ ℓ₀ ℓ₁ : Free,
        ℓ₀ ∈ supported I → ℓ₁ ∈ supported I →
        Tendsto (fun i => E.e (bad 0 i)) (U : Filter ℕ) (𝓝 (E.e ℓ₀)) →
        ¬ Tendsto (fun i => E.e (bad 1 i)) (U : Filter ℕ) (𝓝 (E.e ℓ₁))) := by
  classical
  obtain ⟨ν₀, -⟩ := exists_gt_of_countable (Set.countable_empty : (∅ : Set Kap).Countable)
  refine ⟨thinSet E, Set.subset_union_left, ?_, ?_⟩
  · intro h hh
    let f : Idx → Kap := fun x =>
      if hx : ∃ ν σ, thinRec E ν = some σ ∧ x = genIdx σ then hx.choose else ν₀
    let S : Set Idx := ⋃ k, ↑(h.val k).support
    have hS : S.Countable :=
      Set.countable_iUnion fun k => (h.val k).support.finite_toSet.countable
    obtain ⟨β, hβ⟩ := exists_gt_of_countable (hS.image f)
    obtain ⟨α, hβα, hα⟩ := exists_stageSeq_eq h β
    have hsupp : ∀ k, ↑((stageSeq α).val k).support ⊆ Ipre (thinRec E) α := by
      intro k x hx
      rw [hα] at hx
      rcases hh k hx with hx' | ⟨ν, -, σ, hσ, rfl⟩
      · exact Or.inl hx'
      · have hex : ∃ ν σ', thinRec E ν = some σ' ∧ genIdx σ = genIdx σ' := ⟨ν, σ, hσ, rfl⟩
        have hfx : f (genIdx σ) = hex.choose := dite_eq_left hex
        obtain ⟨σ', hσ', heq⟩ := hex.choose_spec
        have hlt : f (genIdx σ) < β := hβ _ ⟨genIdx σ, Set.mem_iUnion.mpr ⟨k, hx⟩, rfl⟩
        rw [hfx] at hlt
        exact Or.inr ⟨hex.choose, hlt.trans hβα, σ', hσ', heq⟩
    obtain ⟨σ, hσ⟩ := exists_step_eq_some E hsupp
    rw [← thinRec_eq] at hσ
    exact ⟨σ, by rw [(thinRec_spec E hσ).1, hα], Or.inr ⟨α, Set.mem_univ _, σ, hσ, rfl⟩⟩
  · intro U hU ℓ₀ ℓ₁ hℓ₀ hℓ₁ h₀ h₁
    rw [mem_supported] at hℓ₀ hℓ₁
    have hμ : ∃ μ, U ∈ badUltrafilters E (Ihist (thinRec E) μ) := by
      obtain ⟨μ, hμ⟩ : ∃ μ, ↑ℓ₀.support ⊆ Ihist (thinRec E) μ := by
        rcases finite_subset_chosen (S := Set.univ) hℓ₀ with hb | ⟨μ, -, hb⟩
        · exact ⟨ν₀, hb.trans Set.subset_union_left⟩
        · exact ⟨μ, hb⟩
      refine ⟨μ, hU, ℓ₀, ℓ₁, h₀, h₁, ![1, 0], fun h => by simpa using congrFun h 0, ?_⟩
      simpa [mem_supported] using hμ
    obtain ⟨μ, hμU, hmin⟩ :=
      wellFounded_lt.has_min {μ | U ∈ badUltrafilters E (Ihist (thinRec E) μ)} hμ
    have hfirst : IsFirst E (thinRec E) U μ := ⟨hμU, fun ν hν hνU => hmin ν hνU hν⟩
    obtain ⟨-, hw⟩ := wit_spec E hfirst
    rw [badLim_eq E h₀, badLim_eq E h₁] at hw
    exact wit_notMem_thinSet E hfirst (hw.elim (fun h => hℓ₀ h) (fun h => hℓ₁ h))

end

end TopologyByExample.Tomita
