/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesGchFrontier

/-!
# A coloring by walks at an infinite successor cardinal

For every cofinal family of finite blocks in κ⁺ and every natural number n,
some two blocks have all cross colors at least n. This is a finite version
of Todorčević's coloring theorem in *Walks on Ordinals and Their Characteristics*,
Theorem 6.3.6. See also Lambie-Hanson and Rinot, *Knaster and friends I*,
Corollary 4.8, https://arxiv.org/abs/1809.08480.

The walk from β down to α steps first to the point in [α, β) of least
rank in a chosen injection of β into κ. A counting argument gives
arbitrarily long intervals of targets on which the first step stays
constant for every starting point in some higher block. Adjoin those
first steps to the blocks and induct on the required walk length.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.ColorWalk

variable {κ : Cardinal.{0}}

/-- A family with a nonempty finite block entirely above each cutoff. -/
def CofinalBlocks (A : Set (Finset (SuccOrdIdx κ))) : Prop :=
  ∀ γ, ∃ b ∈ A, b.Nonempty ∧ ∀ β ∈ b, γ < β

/-- Two strictly ordered blocks can be found with arbitrarily high
colors on all cross pairs. -/
def High (d : SuccOrdIdx κ → SuccOrdIdx κ → ℕ) : Prop :=
  ∀ A : Set (Finset (SuccOrdIdx κ)), CofinalBlocks A → ∀ n : ℕ,
    ∃ a ∈ A, ∃ b ∈ A, a.Nonempty ∧ b.Nonempty ∧
      ∀ α ∈ a, ∀ β ∈ b, α < β ∧ n ≤ d α β

variable (hk : ℵ₀ ≤ κ)

private def enumeration (β : SuccOrdIdx κ) : Iio β ↪ OrdIdx κ :=
  ((Cardinal.le_def _ _).mp ((mk_Iio_succOrdIdx_le β).trans_eq (mk_ordIdx κ).symm)).some

include hk in
private theorem nonempty_idx : Nonempty (OrdIdx κ) := by
  have : Infinite (OrdIdx κ) := aleph0_le_mk_iff.mp (by rwa [mk_ordIdx])
  infer_instance

private def label (hk : ℵ₀ ≤ κ) (β α : SuccOrdIdx κ) : OrdIdx κ :=
  if h : α < β then enumeration β ⟨α, h⟩ else (nonempty_idx hk).some

private theorem label_injective {β α γ : SuccOrdIdx κ} (ha : α < β) (hg : γ < β)
    (he : label hk β α = label hk β γ) : α = γ := by
  rw [label, label, dite_eq_left ha, dite_eq_left hg] at he
  exact congrArg Subtype.val ((enumeration β).injective he)

/-- The first step down from β towards α. -/
private def step (hk : ℵ₀ ≤ κ) (α β : SuccOrdIdx κ) : SuccOrdIdx κ :=
  if h : α < β then argminOn (label hk β) (Ico α β) ⟨α, le_rfl, h⟩ else β

private theorem step_mem {α β : SuccOrdIdx κ} (h : α < β) : step hk α β ∈ Ico α β := by
  rw [step, dite_eq_left h]
  exact argminOn_mem _ _ _

private theorem label_le {α β γ : SuccOrdIdx κ} (h : γ ∈ Ico α β) :
    label hk β (step hk α β) ≤ label hk β γ := by
  rw [step, dite_eq_left (h.1.trans_lt h.2)]
  exact not_lt.mp (not_lt_argminOn _ _ h)

private theorem label_mono {α δ β : SuccOrdIdx κ} (ha : α ≤ δ) (hb : δ < β) :
    label hk β (step hk α β) ≤ label hk β (step hk δ β) :=
  label_le hk ⟨ha.trans (step_mem hk hb).1, (step_mem hk hb).2⟩

private theorem step_eq_of_between {α δ ε β : SuccOrdIdx κ}
    (h₁ : α ≤ δ) (h₂ : δ ≤ ε) (h₃ : ε < β) (he : step hk α β = step hk ε β) :
    step hk δ β = step hk ε β := by
  have hd := h₂.trans_lt h₃
  exact label_injective hk (step_mem hk hd).2 (step_mem hk h₃).2
    (le_antisymm (label_mono hk h₂ h₃) (he ▸ label_mono hk h₁ hd))

/-- Number of strict steps required to reach α from β, zero if β ≤ α. -/
private def walk (hk : ℵ₀ ≤ κ) (α β : SuccOrdIdx κ) : ℕ :=
  if h : α < β then walk hk α (step hk α β) + 1 else 0
termination_by β
decreasing_by exact (step_mem hk h).2

include hk in
private theorem bound {I : Type} (hi : #I ≤ κ) (f : I → SuccOrdIdx κ) :
    ∃ γ, ∀ i, f i < γ := by
  obtain ⟨γ, hγ⟩ := exists_strict_upper_bound_succOrdIdx hk ((mk_range_le (f := f)).trans hi)
  exact ⟨γ, fun i ↦ hγ _ (mem_range_self i)⟩

include hk in
/-- Choose κ successive intervals, with right endpoints prescribed by
a function of their left endpoints. -/
private theorem intervals (D : SuccOrdIdx κ → SuccOrdIdx κ) :
    ∃ g : OrdIdx κ → SuccOrdIdx κ, ∀ i j, i < j → D (g i) < g j := by
  have hb (j : OrdIdx κ) : #(Iio j) ≤ κ :=
    (mk_subtype_le _).trans_eq (mk_ordIdx κ)
  let F (j : OrdIdx κ) (p : ∀ i, i < j → SuccOrdIdx κ) :=
    (bound hk (hb j) (fun i ↦ D (p i.val i.property))).choose
  let g := wellFounded_lt.fix F
  refine ⟨g, fun i j hij ↦ ?_⟩
  have he : g j = F j (fun k _ ↦ g k) := WellFounded.fix_eq _ _ _
  rw [he]
  exact (bound hk (hb j) (fun k ↦ D (g k.val))).choose_spec ⟨i, hij⟩

/-- One fixed upper bound for the labels of arbitrarily high cutoffs. -/
private theorem uniform_bound {A : Set (Finset (SuccOrdIdx κ))} (hA : CofinalBlocks A) :
    ∃ j : OrdIdx κ, ∀ γ : SuccOrdIdx κ, ∃ η > γ, ∃ b ∈ A,
      b.Nonempty ∧ ∀ β ∈ b, η < β ∧ label hk β η ≤ j := by
  by_contra! h
  choose γ hγ using h
  obtain ⟨η, hη⟩ := bound hk (mk_ordIdx κ).le γ
  obtain ⟨b, hb, hne, hβ⟩ := hA η
  obtain ⟨β, _, hmax⟩ := b.exists_max_image (fun x ↦ label hk x η) hne
  obtain ⟨x, hx, hlt⟩ := hγ _ η (hη (label hk β η)) b hb hne
  exact (hmax x hx).not_gt (hlt (hβ x hx))

/-- For every requested right endpoint past a fixed cutoff, one can find
a higher block whose walks have constant first step throughout the interval. -/
private theorem stable {A : Set (Finset (SuccOrdIdx κ))} (hA : CofinalBlocks A) :
    ∃ γ, ∀ δ, γ < δ → ∃ b ∈ A, b.Nonempty ∧
      ∀ β ∈ b, δ < β ∧ step hk γ β = step hk δ β := by
  classical
  obtain ⟨j, hj⟩ := uniform_bound hk hA
  by_contra! h
  choose D hD hd using h
  obtain ⟨g, hg⟩ := intervals hk D
  obtain ⟨γ, hγ⟩ := bound hk (mk_ordIdx κ).le (fun i ↦ D (g i))
  obtain ⟨η, hη, b, hb, hne, hβ⟩ := hj γ
  have hb' (i : OrdIdx κ) (x : b) : D (g i) < x.val :=
    (hγ i).trans (hη.trans (hβ _ x.property).1)
  have change (i : OrdIdx κ) : ∃ x : b,
      label hk x.val (step hk (g i) x.val) < label hk x.val (step hk (D (g i)) x.val) := by
    obtain ⟨x, hx, hne'⟩ := hd (g i) b hb hne
    have hx' := hb' i ⟨x, hx⟩
    refine ⟨⟨x, hx⟩, lt_of_le_of_ne (label_mono hk (hD _).le hx') ?_⟩
    intro he
    exact hne' hx' (label_injective hk (step_mem hk ((hD _).trans hx')).2
      (step_mem hk hx').2 he)
  choose x hx using change
  have hle (i : OrdIdx κ) : label hk (x i).val (step hk (g i) (x i).val) ≤ j := by
    have hi : g i ≤ η := ((hD _).trans ((hγ i).trans hη)).le
    have hβi := hβ _ (x i).property
    exact (label_le hk ⟨hi, hβi.1⟩).trans hβi.2
  let f : OrdIdx κ → (b × Iic j) := fun i ↦ ⟨x i, ⟨_, hle i⟩⟩
  have hn (i k : OrdIdx κ) (hik : i < k) : f i ≠ f k := by
    intro he
    have he₁ : x i = x k := congrArg Prod.fst he
    have he₂ : label hk (x i).val (step hk (g i) (x i).val) =
        label hk (x k).val (step hk (g k) (x k).val) := congrArg (fun p ↦ p.2.val) he
    rw [← he₁] at he₂
    exact (hx i).not_ge (he₂.symm ▸
      label_mono hk (hg i k hik).le ((hD _).trans (hb' k (x i))))
  have hinj : Injective f := by
    intro i k he
    rcases lt_trichotomy i k with h | h | h
    · exact absurd he (hn i k h)
    · exact h
    · exact absurd he.symm (hn k i h)
  have hI : #(Iic j) < κ := by
    have hlt := Cardinal.mk_Iic_lt j (by rw [mk_ordIdx, Ordinal.type_toType])
      ((mk_ordIdx κ).symm ▸ hk)
    rwa [mk_ordIdx] at hlt
  have hf := mk_le_of_injective hinj
  rw [mk_ordIdx, mk_prod, lift_id, lift_id] at hf
  exact (Cardinal.mul_lt_of_lt hk ((lt_aleph0_of_finite b).trans_le hk) hI).not_ge hf

/-- Enlarge each chosen block by a lower cutoff and its first steps to
that cutoff. Each application of the induction hypothesis to the enlarged
blocks pays for one further step between the original blocks. -/
private theorem high_walk : High (walk hk) := by
  classical
  intro A hA n
  induction n generalizing A with
  | zero =>
    obtain ⟨γ, -⟩ := exists_strict_upper_bound_succOrdIdx hk
      (show #(∅ : Set (SuccOrdIdx κ)) ≤ κ by simp)
    obtain ⟨a, ha, hne, -⟩ := hA γ
    obtain ⟨b, hb, hne', hβ⟩ := hA (a.max' hne)
    exact ⟨a, ha, b, hb, hne, hne', fun α hα x hx ↦
      ⟨(a.le_max' α hα).trans_lt (hβ x hx), Nat.zero_le _⟩⟩
  | succ n ih =>
    obtain ⟨γ, hγ⟩ := stable hk hA
    choose b hb hne hstep using fun i : Ioi γ ↦ hγ i.val i.property
    let E (i : Ioi γ) := insert i.val (b i ∪ (b i).image (step hk i.val))
    have hcof : CofinalBlocks (range E) := by
      intro α
      obtain ⟨δ, hd⟩ := exists_strict_upper_bound_succOrdIdx hk
        (show #({γ, α} : Set (SuccOrdIdx κ)) ≤ κ from
          (Cardinal.lt_aleph0_iff_set_finite.mpr (by simp)).le.trans hk)
      let i : Ioi γ := ⟨δ, hd γ (by simp)⟩
      have hai : α < i.val := hd α (by simp)
      refine ⟨E i, mem_range_self _, Finset.insert_nonempty _ _, fun x hx ↦ ?_⟩
      rw [Finset.mem_insert] at hx
      rcases hx with rfl | hx
      · exact hai
      rcases Finset.mem_union.mp hx with hx | hx
      · exact hai.trans (hstep i x hx).1
      obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hx
      exact hai.trans_le (step_mem hk (hstep i y hy).1).1
    obtain ⟨_, ⟨i, rfl⟩, _, ⟨j, rfl⟩, -, -, hc⟩ := ih _ hcof
    refine ⟨b i, hb i, b j, hb j, hne i, hne j, ?_⟩
    intro α ha β hβ
    have hα : α ∈ E i := Finset.mem_insert_of_mem (Finset.mem_union_left _ ha)
    have hαj : α < j.val := (hc α hα _ (Finset.mem_insert_self _ _)).1
    have hβj := hstep j β hβ
    have hlt := hαj.trans hβj.1
    have he := step_eq_of_between hk (i.property.trans (hstep i α ha).1).le hαj.le hβj.1 hβj.2
    refine ⟨hlt, ?_⟩
    rw [walk, dite_eq_left hlt, he]
    exact Nat.succ_le_succ (hc α hα _ (Finset.mem_insert_of_mem
      (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hβ)))).2

include hk in
/-- The symmetrised walk length is unbounded across finite blocks on
every infinite successor cardinal. -/
theorem exists_high :
    ∃ d : SuccOrdIdx κ → SuccOrdIdx κ → ℕ, (∀ α β, d α β = d β α) ∧ High d := by
  refine ⟨fun α β ↦ max (walk hk α β) (walk hk β α), fun _ _ ↦ max_comm _ _, ?_⟩
  intro A ha n
  obtain ⟨a, ha, b, hb, hna, hnb, h⟩ := high_walk hk A ha n
  exact ⟨a, ha, b, hb, hna, hnb, fun α hα β hβ ↦
    ⟨(h α hα β hβ).1, (h α hα β hβ).2.trans (le_max_left _ _)⟩⟩

end TopologyByExample.Cardinals.ColorWalk
