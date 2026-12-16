/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.BranchSums
public import TopologyByExample.Cardinals.ClassicSixWitnesses
public import TopologyByExample.Cardinals.LargeContinuumBernstein
public import TopologyByExample.Cardinals.LargePowerMarkedVec
public import TopologyByExample.Cardinals.LargePowerTree
public import TopologyByExample.Cardinals.RankedCubeWitness
public import TopologyByExample.Cardinals.SpacesGchFrontier
public import TopologyByExample.Cardinals.SparseTwin003
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.CoreCoverage`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.LargePowerWalk
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.LargePowerMarkers
section _Consolidated_002

/-!
# Finite sets of labelled coordinates with compatible unions

Use the walk coloring to constrain the simultaneous heights of labels
on different coordinates. Give each finite set a fresh marker and increase
colors to allow its own marker at arbitrary height. We show that among
more than κ many compatible finite sets there are two whose union is
compatible. This is the chain condition for the ensuing topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.ColorWalk

/-- A finite set of labelled coordinates. A coordinate may occur at
several heights. -/
abbrev Labels (κ : Cardinal.{0}) := Finset (SuccOrdIdx κ × ℕ)

variable {κ : Cardinal.{0}}

/-- A finite set satisfies the coloring bounds if the smaller height
of two labels on distinct coordinates never exceeds their color. -/
def Good (d : SuccOrdIdx κ → SuccOrdIdx κ → ℕ) (p : Labels κ) : Prop :=
  ∀ x ∈ p, ∀ y ∈ p, x.1 ≠ y.1 → min x.2 y.2 ≤ d x.1 y.1

theorem Good.mono {d : SuccOrdIdx κ → SuccOrdIdx κ → ℕ} {p q : Labels κ}
    (h : Good d p) (hs : q ⊆ p) : Good d q :=
  fun x hx y hy ↦ h x (hs hx) y (hs hy)

/-- A high coloring with a supply of distinct markers for finite sets. -/
structure Scheme (κ : Cardinal.{0}) where
  /-- Color of a pair. -/
  d : SuccOrdIdx κ → SuccOrdIdx κ → ℕ
  /-- The color is symmetric. -/
  symm : ∀ α β, d α β = d β α
  /-- Arbitrarily high cross colors. -/
  high : High d
  /-- The fresh coordinate for every finite set. -/
  mark : Labels κ ↪ SuccOrdIdx κ
  /-- The marker does not already occur in its set. -/
  fresh : ∀ p, ∀ x ∈ p, mark p ≠ x.1
  /-- The marker can be added at any height. -/
  allows : ∀ p, ∀ x ∈ p, x.2 ≤ d (mark p) x.1

theorem mk_labels (hk : ℵ₀ ≤ κ) : #(Labels κ) = Order.succ κ := by
  have hlo := hk.trans (Order.le_succ κ)
  have : Infinite (SuccOrdIdx κ) := aleph0_le_mk_iff.mp (by rwa [mk_succOrdIdx])
  rw [Labels, mk_finset_of_infinite, mk_prod, lift_id, lift_id, mk_nat, mk_succOrdIdx,
    mul_eq_max hlo le_rfl, max_eq_left hlo]

private theorem markers (hk : ℵ₀ ≤ κ) :
    ∃ m : Labels κ ↪ SuccOrdIdx κ, ∀ p, ∀ x ∈ p, m p ≠ x.1 := by
  have hlo := hk.trans (Order.le_succ κ)
  have he : #(Labels κ × ℕ) = #(SuccOrdIdx κ) := by
    rw [mk_prod, lift_id, lift_id, mk_nat, mk_labels hk, mk_succOrdIdx,
      mul_eq_max hlo le_rfl, max_eq_left hlo]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  have h (p : Labels κ) : ∃ n : ℕ, ∀ x ∈ p, e (p, n) ≠ x.1 := by
    have hi : Injective (fun n : ℕ ↦ e (p, n)) :=
      fun _ _ h ↦ congrArg Prod.snd (e.injective h)
    obtain ⟨n, hn⟩ := ((p.image Prod.fst).finite_toSet.preimage hi.injOn).exists_notMem
    exact ⟨n, fun x hx he ↦ hn (Finset.mem_image.mpr ⟨x, hx, he.symm⟩)⟩
  choose n hn using h
  exact ⟨⟨fun p ↦ e (p, n p), fun _ _ he ↦ congrArg Prod.fst (e.injective he)⟩, hn⟩

/-- Increasing colors preserves every lower bound supplied by the walk
coloring, so the marker requirements can be imposed simultaneously. -/
theorem exists_scheme (hk : ℵ₀ ≤ κ) : Nonempty (Scheme κ) := by
  obtain ⟨d, hsym, hd⟩ := exists_high hk
  obtain ⟨m, hm⟩ := markers hk
  let H : SuccOrdIdx κ → ℕ := extend m (fun p ↦ p.sup Prod.snd) (fun _ ↦ 0)
  refine ⟨⟨fun a b ↦ max (d a b) (max (H a) (H b)), ?_, ?_, m, hm, ?_⟩⟩
  · intro a b
    rw [hsym a b, max_comm (H a)]
  · intro A ha n
    obtain ⟨a, ha, b, hb, hna, hnb, h⟩ := hd A ha n
    exact ⟨a, ha, b, hb, hna, hnb, fun α hα β hβ ↦
      ⟨(h α hα β hβ).1, (h α hα β hβ).2.trans (le_max_left _ _)⟩⟩
  · intro p x hx
    refine le_trans ?_ ((le_max_left _ _).trans (le_max_right _ _))
    rw [show H (m p) = p.sup Prod.snd from m.injective.extend_apply _ _ _]
    exact Finset.le_sup (f := Prod.snd) hx

theorem Scheme.insert_good (s : Scheme κ) {p : Labels κ} (hp : Good s.d p) (n : ℕ) :
    Good s.d (insert (s.mark p, n) p) := by
  intro x hx y hy hne
  rcases Finset.mem_insert.mp hx with rfl | hx <;> rcases Finset.mem_insert.mp hy with rfl | hy
  · exact absurd rfl hne
  · exact (min_le_right _ _).trans (s.allows p y hy)
  · rw [s.symm]
    exact (min_le_left _ _).trans (s.allows p x hx)
  · exact hp x hx y hy hne

private theorem fiber_bound (hk : ℵ₀ ≤ κ) {I J : Type} (f : I → J) (hj : #J ≤ κ)
    (hf : ∀ j, #{i | f i = j} ≤ κ) : #I ≤ κ := by
  have h : (univ : Set I) ⊆ ⋃ j, {i | f i = j} := fun i _ ↦ mem_iUnion.mpr ⟨f i, rfl⟩
  rw [← mk_univ]
  exact (mk_le_mk_of_subset h).trans ((mk_iUnion_le _).trans
    ((mul_le_mul' hj (ciSup_le' hf)).trans (mul_eq_self hk).le))

private theorem good_of_cross (s : Scheme κ) {p q : Labels κ} (hp : Good s.d p)
    (hq : Good s.d q) (h : ∀ x ∈ p, ∀ y ∈ q, min x.2 y.2 ≤ s.d x.1 y.1) :
    Good s.d (p ∪ q) := by
  intro x hx y hy hne
  rcases Finset.mem_union.mp hx with hx | hx <;> rcases Finset.mem_union.mp hy with hy | hy
  · exact hp x hx y hy hne
  · exact h x hx y hy
  · rw [s.symm, min_comm]
    exact h y hy x hx
  · exact hq x hx y hy hne

private theorem good_of_erase {d : SuccOrdIdx κ → SuccOrdIdx κ → ℕ} {p q : Labels κ}
    {z : SuccOrdIdx κ × ℕ} (hp : Good d p) (hq : Good d q) (hz : z ∈ p) (hz' : z ∈ q)
    (h : Good d (p.erase z ∪ q.erase z)) : Good d (p ∪ q) := by
  intro x hx y hy hne
  by_cases he : x = z
  · subst x
    rcases Finset.mem_union.mp hy with hy | hy
    · exact hp z hz y hy hne
    · exact hq z hz' y hy hne
  by_cases he' : y = z
  · subst y
    rcases Finset.mem_union.mp hx with hx | hx
    · exact hp x hx z hz hne
    · exact hq x hx z hz' hne
  rw [← Finset.erase_union_distrib] at h
  exact h x (Finset.mem_erase.mpr ⟨he, hx⟩) y (Finset.mem_erase.mpr ⟨he', hy⟩) hne

/-- At fixed bounds on size and height, incompatible sets form a small
family. Cofinal supports contradict the high coloring. Otherwise split by
a common label and apply induction after erasing that label. -/
private theorem bounded_incompatible (hk : ℵ₀ ≤ κ) (s : Scheme κ) (m n : ℕ)
    {I : Type} (f : I → Labels κ) (hg : ∀ i, Good s.d (f i))
    (hn : ∀ i, ∀ x ∈ f i, x.2 ≤ n) (hm : ∀ i, (f i).card ≤ m)
    (hs : ∀ i j, Good s.d (f i ∪ f j) → i = j) : #I ≤ κ := by
  induction m generalizing I with
  | zero =>
    have : Subsingleton I := ⟨fun i j ↦ hs i j (by
      rw [Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero (hm i)), Finset.empty_union]
      exact hg j)⟩
    exact (lt_aleph0_of_finite I).le.trans hk
  | succ m ih =>
    by_cases he : ∃ i, f i = ∅
    · obtain ⟨i, hi⟩ := he
      have hall (j : I) : i = j := hs i j (by rw [hi, Finset.empty_union]; exact hg j)
      have : Subsingleton I := ⟨fun j k ↦ (hall j).symm.trans (hall k)⟩
      exact (lt_aleph0_of_finite I).le.trans hk
    let B (i : I) := (f i).image Prod.fst
    by_cases hc : CofinalBlocks (range B)
    · obtain ⟨_, ⟨i, rfl⟩, _, ⟨j, rfl⟩, hi, -, h⟩ := s.high _ hc n
      have hij : i = j := hs i j (good_of_cross s (hg i) (hg j) fun x hx y hy ↦
        (min_le_left _ _).trans ((hn i x hx).trans
          (h _ (Finset.mem_image_of_mem _ hx) _ (Finset.mem_image_of_mem _ hy)).2))
      subst j
      obtain ⟨x, hx⟩ := hi
      exact absurd (h x hx x hx).1 (lt_irrefl _)
    unfold CofinalBlocks at hc
    push Not at hc
    obtain ⟨γ, hγ⟩ := hc
    have hsmall (i : I) : ∃ x : Iic γ × ℕ, (x.1.val, x.2) ∈ f i := by
      have hne := Finset.ne_empty_iff_nonempty.mp (show f i ≠ ∅ from fun h ↦ he ⟨i, h⟩)
      obtain ⟨a, ha, hal⟩ := hγ (B i) (mem_range_self i) (hne.image _)
      obtain ⟨⟨b, k⟩, hb, rfl⟩ := Finset.mem_image.mp ha
      exact ⟨⟨⟨b, hal⟩, k⟩, hb⟩
    choose z hz using hsmall
    have hj : #(Iic γ × ℕ) ≤ κ := by
      rw [mk_prod, lift_id, lift_id, mk_nat]
      exact (mul_le_mul' (mk_Iic_succOrdIdx_le hk γ) hk).trans (mul_eq_self hk).le
    refine fiber_bound hk z hj fun a ↦ ?_
    let J := {i | z i = a}
    let w := (a.1.val, a.2)
    have hw (i : J) : w ∈ f i.val := by
      simpa only [show z i.val = a from i.property] using hz i.val
    refine ih (fun i : J ↦ (f i.val).erase w)
      (fun i ↦ (hg i.val).mono (Finset.erase_subset _ _))
      (fun i x hx ↦ hn _ _ (Finset.mem_of_mem_erase hx)) ?_ ?_
    · intro i
      rw [Finset.card_erase_of_mem (hw i)]
      exact Nat.sub_le_iff_le_add.mpr (hm i.val)
    · exact fun i j h ↦ Subtype.ext
        (hs i.val j.val (good_of_erase (hg _) (hg _) (hw i) (hw j) h))

/-- A family of good sets with pairwise bad unions has size at most κ. -/
theorem incompatible_le (hk : ℵ₀ ≤ κ) (s : Scheme κ) {I : Type} (f : I → Labels κ)
    (hg : ∀ i, Good s.d (f i)) (hs : ∀ i j, Good s.d (f i ∪ f j) → i = j) : #I ≤ κ := by
  let b (i : I) := ((f i).card, (f i).sup Prod.snd)
  apply fiber_bound hk b ((Cardinal.mk_le_aleph0 (α := ℕ × ℕ)).trans hk)
  intro a
  refine bounded_incompatible hk s a.1 a.2 (fun i ↦ f i.val) (fun i ↦ hg i.val)
    ?_ ?_ (fun i j h ↦ Subtype.ext (hs _ _ h))
  · intro i x hx
    rw [← i.property]
    exact Finset.le_sup (f := Prod.snd) hx
  · intro i
    exact (congrArg Prod.fst i.property).le

end TopologyByExample.Cardinals.ColorWalk

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.LargePowerColorSpace
section _Consolidated_003

/-!
# First-countable spaces of successor size and smaller cellularity

A point is a nonempty finite set of labelled coordinates satisfying the
walk coloring bound. Its basic neighbourhoods require every other point
to extend that set and to include its marker with a sufficiently high
label. Distinct points separate by taking heights above the color of their
two markers. Too many disjoint open sets would give incompatible finite
sets, contrary to the coloring theorem.

The singleton labels witness the full Lindelöf degree, and all coordinates
must occur in any dense family. A discrete summand fixes the exact cellularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals

namespace ColorWalk

variable {κ : Cardinal.{0}}

/-- Nonempty finite sets of labels satisfying the pairwise color bounds. -/
@[ext]
structure Point (s : Scheme κ) where
  /-- The labels at the point. -/
  val : Labels κ
  /-- Every point carries at least one label. -/
  ne : val.Nonempty
  /-- Pairwise compatibility. -/
  good : Good s.d val

variable {s : Scheme κ}

/-- Basic neighbourhoods require a high label at the marker of the centre. -/
def basic (p : Point s) (n : ℕ) : Set (Point s) :=
  {q | q = p ∨ (p.val ⊆ q.val ∧ ∃ k ≥ n, (s.mark p.val, k) ∈ q.val)}

theorem self_mem (p : Point s) (n : ℕ) : p ∈ basic p n := Or.inl rfl

theorem subset_of_mem {p q : Point s} {n : ℕ} (h : q ∈ basic p n) : p.val ⊆ q.val := by
  rcases h with rfl | h
  · exact Finset.Subset.refl _
  · exact h.1

theorem basic_mono (p : Point s) {m n : ℕ} (hmn : m ≤ n) : basic p n ⊆ basic p m := by
  rintro q (rfl | ⟨h, k, hk, hx⟩)
  · exact self_mem _ _
  · exact Or.inr ⟨h, k, hmn.trans hk, hx⟩

instance : TopologicalSpace (Point s) where
  IsOpen U := ∀ p ∈ U, ∃ n, basic p n ⊆ U
  isOpen_univ p _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hU hV p hp := by
    obtain ⟨n, hn⟩ := hU p hp.1
    obtain ⟨m, hm⟩ := hV p hp.2
    exact ⟨max n m, subset_inter ((basic_mono _ (le_max_left _ _)).trans hn)
      ((basic_mono _ (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion S hS p hp := by
    obtain ⟨U, hu, hp⟩ := mem_sUnion.mp hp
    obtain ⟨n, hn⟩ := hS U hu p hp
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

theorem open_iff {U : Set (Point s)} :
    IsOpen U ↔ ∀ p ∈ U, ∃ n, basic p n ⊆ U := Iff.rfl

theorem open_basic (p : Point s) (n : ℕ) : IsOpen (basic p n) := by
  apply open_iff.mpr
  rintro q (rfl | ⟨h, k, hk, hx⟩)
  · exact ⟨n, Set.Subset.rfl⟩
  refine ⟨0, fun r hr ↦ ?_⟩
  have hs := subset_of_mem hr
  exact Or.inr ⟨Finset.Subset.trans h hs, k, hk, hs hx⟩

private theorem eq_of_high {p q : Point s} {n : ℕ} (h : q ∈ basic p n)
    (hn : q.val.sup Prod.snd < n) : q = p := by
  rcases h with he | ⟨-, k, hk, hx⟩
  · exact he
  · exact absurd (hk.trans (Finset.le_sup (f := Prod.snd) hx)) hn.not_ge

instance : T2Space (Point s) where
  t2 p q hpq := by
    let a := s.mark p.val
    let b := s.mark q.val
    let n := max (max (p.val.sup Prod.snd) (q.val.sup Prod.snd)) (s.d a b) + 1
    have hpa : p.val.sup Prod.snd < n := Nat.lt_succ_of_le
      ((le_max_left _ _).trans (le_max_left _ _))
    have hqb : q.val.sup Prod.snd < n := Nat.lt_succ_of_le
      ((le_max_right _ _).trans (le_max_left _ _))
    have hc : s.d a b < n := Nat.lt_succ_of_le (le_max_right _ _)
    refine ⟨_, _, open_basic p n, open_basic q n, self_mem _ _, self_mem _ _, ?_⟩
    rw [Set.disjoint_left]
    intro r hp hq
    rcases hp with rfl | ⟨-, k, hk, hx⟩
    · exact hpq (eq_of_high hq hpa)
    rcases hq with rfl | ⟨-, l, hl, hy⟩
    · exact hqb.not_ge (hk.trans (Finset.le_sup (f := Prod.snd) hx))
    have hab : a ≠ b := fun he ↦ hpq (Point.ext (s.mark.injective he))
    exact hc.not_ge ((le_min hk hl).trans (r.good _ hx _ hy hab))

theorem character_eq (s : Scheme κ) : character (Point s) = ℵ₀ := by
  refine le_antisymm ?_ (aleph0_le_character _)
  rw [character_le_iff le_rfl]
  intro p
  refine ⟨range (basic p), ?_, ?_, mk_range_le.trans mk_nat.le⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨open_basic _ _, self_mem _ _⟩
  · intro U ho hp
    obtain ⟨n, hn⟩ := open_iff.mp ho p hp
    exact ⟨_, mem_range_self n, hn⟩

theorem cellularity_le (hk : ℵ₀ ≤ κ) (s : Scheme κ) : cellularity (Point s) ≤ κ := by
  rw [cellularity_le_iff hk]
  intro S ho hd
  have h (U : S) : ∃ p : Point s, ∃ n, basic p n ⊆ U.val := by
    obtain ⟨x, hx⟩ := (ho _ U.property).2
    exact ⟨x, open_iff.mp (ho _ U.property).1 x hx⟩
  choose p n hsub using h
  let f (U : S) := insert (s.mark (p U).val, n U) (p U).val
  refine incompatible_le hk s f (fun U ↦ s.insert_good (p U).good (n U)) ?_
  intro U V hgood
  by_contra hne
  let q : Point s := ⟨f U ∪ f V, (Finset.insert_nonempty _ _).mono
    (Finset.subset_union_left), hgood⟩
  have hq (W : S) (hw : f W ⊆ q.val) : q ∈ W.val :=
    hsub W (Or.inr ⟨Finset.Subset.trans (Finset.subset_insert _ _) hw, n W, le_rfl,
      hw (Finset.mem_insert_self _ _)⟩)
  have hdisj := hd U.property V.property (fun h ↦ hne (Subtype.ext h))
  exact Set.disjoint_left.mp hdisj (hq U Finset.subset_union_left)
    (hq V Finset.subset_union_right)

/-- The singleton at height zero over each coordinate. -/
def singletonPoint (s : Scheme κ) (α : SuccOrdIdx κ) : Point s where
  val := {(α, 0)}
  ne := Finset.singleton_nonempty _
  good := by
    intro x hx y hy
    rw [Finset.mem_singleton] at hx hy
    exact fun hne ↦ absurd (congrArg Prod.fst (hx.trans hy.symm)) hne

theorem singleton_injective (s : Scheme κ) : Injective (singletonPoint s) := by
  intro α β h
  have he : ({(α, 0)} : Labels κ) = {(β, 0)} := congrArg Point.val h
  exact congrArg Prod.fst (Finset.singleton_injective he)

theorem infinite (hk : ℵ₀ ≤ κ) (s : Scheme κ) : Infinite (Point s) := by
  have : Infinite (SuccOrdIdx κ) := aleph0_le_mk_iff.mp (by
    rw [mk_succOrdIdx]
    exact hk.trans (Order.le_succ κ))
  exact Infinite.of_injective _ (singleton_injective s)

theorem card_eq (hk : ℵ₀ ≤ κ) (s : Scheme κ) : card (Point s) = Order.succ κ := by
  have := infinite hk s
  rw [card_eq_mk]
  refine le_antisymm ?_ ((mk_succOrdIdx κ).ge.trans (mk_le_of_injective (singleton_injective s)))
  have hi : Injective (Point.val (s := s)) := fun _ _ h ↦ Point.ext h
  exact (mk_le_of_injective hi).trans_eq (mk_labels hk)

/-- Every coordinate occurs in at least one member of a dense family. -/
theorem density_eq (hk : ℵ₀ ≤ κ) (s : Scheme κ) : density (Point s) = Order.succ κ := by
  refine le_antisymm ((density_le_card _).trans (card_eq hk s).le) ?_
  obtain ⟨D, hd, hm⟩ := exists_dense_mk_le_density (Point s)
  let F (p : D) : Set (SuccOrdIdx κ) := ↑(p.val.val.image Prod.fst)
  have hall : (univ : Set (SuccOrdIdx κ)) ⊆ ⋃ p, F p := by
    intro α _
    let x := singletonPoint s α
    obtain ⟨q, hq, hD⟩ := hd.inter_open_nonempty (basic x 0) (open_basic _ _)
      ⟨x, self_mem _ _⟩
    refine mem_iUnion.mpr ⟨⟨q, hD⟩, ?_⟩
    exact Finset.mem_image.mpr ⟨(α, 0), subset_of_mem hq (Finset.mem_singleton_self _), rfl⟩
  have hfin (p : D) : #(F p) ≤ density (Point s) :=
    (lt_aleph0_iff_set_finite.mpr (Finset.finite_toSet _)).le.trans (aleph0_le_density _)
  rw [← mk_succOrdIdx, ← mk_univ]
  exact (mk_le_mk_of_subset hall).trans ((mk_iUnion_le _).trans
    ((mul_le_mul' hm (ciSup_le' hfin)).trans (mul_eq_self (aleph0_le_density _)).le))

theorem weight_eq (hk : ℵ₀ ≤ κ) (s : Scheme κ) : weight (Point s) = Order.succ κ := by
  refine le_antisymm ((weight_le_max_card_character _).trans ?_)
    ((density_eq hk s).ge.trans (density_le_weight _))
  rw [card_eq hk, character_eq, max_eq_left (hk.trans (Order.le_succ κ))]

/-- At height one the basic cover can cover a height-zero singleton
only with its own basic neighbourhood. -/
theorem lindelofDegree_eq (hk : ℵ₀ ≤ κ) (s : Scheme κ) :
    lindelofDegree (Point s) = Order.succ κ := by
  refine le_antisymm ((lindelofDegree_le_card _).trans (card_eq hk s).le) ?_
  have hcov : (⋃ p : Point s, basic p 1) = Set.univ :=
    eq_univ_of_forall fun p ↦ mem_iUnion.mpr ⟨p, self_mem p 1⟩
  obtain ⟨J, hj, hJ⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl
    (fun p ↦ open_basic p 1) hcov
  simp only [lift_id] at hj
  have hmem (α : SuccOrdIdx κ) : singletonPoint s α ∈ J := by
    have hx : singletonPoint s α ∈ ⋃ p ∈ J, basic p 1 := hJ.symm ▸ mem_univ _
    obtain ⟨p, hp, h⟩ := mem_iUnion₂.mp hx
    have he := eq_of_high h (by simp [singletonPoint])
    exact he.symm ▸ hp
  let f (α : SuccOrdIdx κ) : J := ⟨singletonPoint s α, hmem α⟩
  have hi : Injective f := fun _ _ h ↦ singleton_injective s (congrArg Subtype.val h)
  exact (mk_succOrdIdx κ).ge.trans ((mk_le_of_injective hi).trans hj)

end ColorWalk

/-- For every infinite κ a first-countable Hausdorff space has cellularity κ
and density, weight, Lindelöf degree and cardinality all equal to κ⁺. -/
theorem exists_walk_space {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![κ, Order.succ κ, Order.succ κ, Order.succ κ, ℵ₀, Order.succ κ] := by
  obtain ⟨s⟩ := ColorWalk.exists_scheme hk
  have := ColorWalk.infinite hk s
  have := DiscreteCard.infinite hk
  refine ⟨ColorWalk.Point s ⊕ DiscreteCard κ, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum]
  fin_cases i <;> simp [classicSixVec, ColorWalk.cellularity_le hk, ColorWalk.density_eq hk,
    ColorWalk.weight_eq hk, ColorWalk.lindelofDegree_eq hk, ColorWalk.character_eq,
    ColorWalk.card_eq hk, DiscreteCard.cellularity_eq hk, DiscreteCard.density_eq hk,
    DiscreteCard.weight_eq hk, DiscreteCard.lindelofDegree_eq hk, DiscreteCard.character_eq,
    DiscreteCard.card_eq hk, Order.le_succ κ]

assert_standard_axioms exists_walk_space

end TopologyByExample.Cardinals

end
end _Consolidated_003

-- Source: TopologyByExample.Cardinals.LargePowerCore
section _Consolidated_004

/-!
# Five orders from marked sets and walks on ordinals

The four profiles previously obtained using higher Souslin trees all have
examples in ZFC, using marked finite subsets of binary cubes. A colouring
on the successor of the continuum removes another consistency hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- Adjust the Lindelöf degree without changing the other five values. -/
theorem MarkedCube.exists_sum {κ μ ν : Cardinal.{0}} (hν : ℵ₀ ≤ ν) (hle : ν ≤ κ)
    (hk : κ ≤ μ) (hμ : μ ≤ 2 ^ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![κ, μ, μ, ν, κ, 2 ^ κ] := by
  obtain ⟨X, t, hi, ht, hv⟩ := exists_vec_of_le (hν.trans hle) hk hμ
  have : Infinite (DiscreteCard ν) := DiscreteCard.infinite hν
  have hd : classicSixVec (DiscreteCard ν) = ![ν, ν, ν, ν, ℵ₀, ν] := by
    funext i
    fin_cases i <;> simp [classicSixVec, DiscreteCard.cellularity_eq hν,
      DiscreteCard.density_eq hν, DiscreteCard.weight_eq hν, DiscreteCard.lindelofDegree_eq hν,
      DiscreteCard.character_eq, DiscreteCard.card_eq hν]
  refine ⟨X ⊕ DiscreteCard ν, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, hv, hd]
  fin_cases i <;> simp [hle, hν, hν.trans hle, hle.trans hk, (hle.trans hk).trans hμ]

private theorem marked_rank (i j : ℕ) (hle : j ≤ i) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = denseRankNat8 ![0, 1, i, i+1, i+1, j, i, i+1] := by
  obtain ⟨X, t, hi, ht, hv⟩ := MarkedCube.exists_sum (aleph0_le_bethChain j)
    (bethChain_strictMono.monotone hle) (cantor _).le le_rfl
  refine ⟨X, t, hi, ht, ?_⟩
  rw [← denseRank8_comp_strictMono bethChain_strictMono]
  congr 1
  funext a
  fin_cases a
  · exact bethChain_zero.symm
  · exact bethChain_one.symm
  · exact congrFun hv 0
  · exact congrFun hv 1
  · exact congrFun hv 2
  · exact congrFun hv 3
  · exact congrFun hv 4
  · exact congrFun hv 5

/-- All four orders have examples without the tree hypothesis. -/
theorem markedRanks_realised {r : Rank8} (hr : r ∈ bucketBRanksLit) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  simp only [bucketBRanksLit, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl | rfl
  · exact marked_rank 1 0 (by decide)
  · exact marked_rank 2 0 (by decide)
  · exact marked_rank 2 1 (by decide)
  · exact marked_rank 3 2 (by decide)

/-- The larger Lindelöf degree of the two first-countable orders. -/
def walkRank : Rank8 := ⟨0, 1, 1, 2, 2, 2, 0, 2⟩

theorem walkRank_realised :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = walkRank := by
  obtain ⟨X, t, hi, ht, hv⟩ := exists_walk_space aleph0_le_continuum
  refine ⟨X, t, hi, ht, ?_⟩
  have he : classicEightVec X = fun i ↦
      succChain ((![0, 1, 1, 2, 2, 2, 0, 2] : Fin 8 → ℕ) i) := by
    funext i
    fin_cases i
    · rfl
    · rfl
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [he, denseRank8_comp_strictMono succChain_strictMono]
  rfl

assert_standard_axioms MarkedCube.exists_sum
assert_standard_axioms markedRanks_realised
assert_standard_axioms walkRank_realised

end TopologyByExample.Cardinals

end
end _Consolidated_004

-- Source: TopologyByExample.Cardinals.CoreCoverage
section _Consolidated_005

/-!
# Accounting for all Classic Six profiles allowed by GCH

All but one of the profiles allowed by GCH have witnesses in ZFC. One
first-countable space with the remaining profile suffices for equality
under GCH. That profile is realised under GCH by
`TopologyByExample.Cardinals.Coverage.smallDegree_of_gch`, so no further
hypothesis beyond GCH is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Coverage

/-- The existence question for one profile of an infinite Hausdorff space. -/
def Realised (r : Rank8) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
    denseRank8 (classicEightVec X) = r

/-- The profile with countable cellularity, Lindelöf degree and character,
and with density, weight and size equal to the continuum. -/
def firstCountable : Rank8 := ⟨0, 1, 0, 1, 1, 0, 0, 1⟩

/-- The finite-label refinement of the reals has this profile in ZFC. -/
theorem firstCountable_realised : Realised firstCountable := by
  obtain ⟨X, t, hi, ht, hv⟩ := BernsteinLabels.exists_vec
  refine ⟨X, t, hi, ht, ?_⟩
  have he : classicEightVec X = fun i ↦
      bethChain ((![0, 1, 0, 1, 1, 0, 0, 1] : Fin 8 → ℕ) i) := by
    funext i
    fin_cases i
    · rfl
    · exact bethChain_one.symm
    · exact congrFun hv 0
    · exact (congrFun hv 1).trans bethChain_one.symm
    · exact (congrFun hv 2).trans bethChain_one.symm
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact (congrFun hv 5).trans bethChain_one.symm
  rw [he, denseRank8_comp_strictMono bethChain_strictMono]
  decide

/-- The order with more than continuum many isolated points and L = 𝔠. -/
def high : Rank8 := ⟨0, 1, 2, 2, 2, 1, 0, 2⟩

/-- First countable with c = L = 𝔠 and d = w = |X| strictly larger. -/
def smallDegree : Rank8 := ⟨0, 1, 1, 2, 2, 1, 0, 2⟩

/-- A single system of countable neighbourhoods suffices under CH. -/
theorem smallDegree_realised (h : (𝔠 : Cardinal.{0}) = aleph 1)
    (h₁ : ExistsBucketD1Witness) : Realised smallDegree := by
  obtain ⟨W⟩ := h₁
  refine ⟨BucketD1Space W, inferInstance, inferInstance, inferInstance, ?_⟩
  have hv := classicSixVec_bucketD1 h W
  let f : ℕ → Cardinal.{0} := fun i ↦ aleph i
  have hf : StrictMono f := fun _ _ hlt ↦ aleph_lt_aleph.mpr (by exact_mod_cast hlt)
  have he : classicEightVec (BucketD1Space W) =
      fun i ↦ f ((![0, 1, 1, 2, 2, 1, 0, 2] : Fin 8 → ℕ) i) := by
    funext i
    fin_cases i
    · exact aleph_zero.symm
    · exact h.trans (by simp [f])
    · exact (congrFun hv 0).trans (by simp [f])
    · exact (congrFun hv 1).trans (by simp [f])
    · exact (congrFun hv 2).trans (by simp [f])
    · exact (congrFun hv 3).trans (by simp [f])
    · exact (congrFun hv 4).trans (by simp [f])
    · exact (congrFun hv 5).trans (by simp [f])
  rw [he, denseRank8_comp_strictMono hf]
  rfl

/-- Witnesses beyond the original 277 unconditional sums. -/
def newRanks := BranchCube.apexRank :: branchFortRank :: firstCountable :: high ::
  walkRank :: (RankedCube.ranks ++ IndependentCube.ranks ++ bucketBRanksLit)

/-- Profiles with unconditional witnesses. -/
def zfc : List Rank8 := zfcWitnessRanks ++ newRanks

/-- The whole list, including the remaining first-countable profile. -/
def core := zfc ++ [smallDegree]

private def extras := newRanks ++ [smallDegree]

private theorem checks :
    (extras.map Rank8.key).Nodup ∧
    (zfcWitnessRanks.all fun r ↦ !(extras.map Rank8.key).contains r.key) = true ∧
    (extras.all fun r ↦ r.isDense && r.isZfcCore && r.isGchRule) = true := by
  decide +kernel

private theorem split_core : core = zfcWitnessRanks ++ extras := by
  simp only [core, zfc, extras, List.append_assoc]

theorem core_nodup : core.Nodup := by
  rw [split_core]
  refine List.nodup_append.mpr
    ⟨zfcWitnessRanks_nodup, List.Nodup.of_map _ checks.1, ?_⟩
  intro x hx y hy e
  subst y
  have hn := List.all_eq_true.mp checks.2.1 x hx
  have hmem := List.mem_map_of_mem (f := Rank8.key) hy
  simp [hmem] at hn

private theorem valid {r : Rank8} (hr : r ∈ core) :
    r ∈ zfcCandidates ∧ r.isGchRule = true := by
  rw [split_core, List.mem_append] at hr
  rcases hr with h | h
  · obtain ⟨X, t, hi, ht, rfl⟩ := zfcWitnessRanks_realised h
    exact ⟨denseRank8_mem_zfcCandidates X,
      List.all_eq_true.mp zfcWitnessRanks_summary.2.2 _ h⟩
  · have ha := List.all_eq_true.mp checks.2.2 r h
    simp only [Bool.and_eq_true] at ha
    exact ⟨mem_zfcCandidates_of_valid r ha.1.1 ha.1.2, ha.2⟩

theorem zfc_length : zfc.length = 303 := by
  rw [zfc, List.length_append, zfcWitnessRanks_length]
  rfl

theorem core_length : core.length = 304 := by
  rw [core, List.length_append, zfc_length]
  rfl

/-- In ZFC the two parts partition the candidate list exactly, independently of
the set-theoretic hypotheses that produce their witnesses. -/
theorem core_perm : core.Perm gchCandidates := by
  have hsub : core ⊆ gchCandidates := by
    intro r hr
    exact List.mem_filter.mpr (valid hr)
  exact (List.subperm_of_subset core_nodup hsub).perm_of_length_le
    (by rw [core_length, gchCandidates_length])

theorem zfc_nodup : zfc.Nodup := (List.nodup_append.mp core_nodup).1

theorem zfc_isGchRule {r : Rank8} (hr : r ∈ zfc) : r.isGchRule = true :=
  (valid (List.mem_append_left _ hr)).2

theorem zfc_isChRule {r : Rank8} (hr : r ∈ zfc) : r.isChRule = true := by
  have hvalid := zfc_isGchRule hr
  simp only [Bool.and_eq_true, Rank8.isGchRule, Rank8.isChRule] at hvalid ⊢
  exact hvalid.1.1.1.1.1.1

theorem zfc_realised {r : Rank8} (hr : r ∈ zfc) : Realised r := by
  rcases List.mem_append.mp hr with hr | hr
  · exact zfcWitnessRanks_realised hr
  rcases List.mem_cons.mp hr with rfl | hr
  · exact BranchCube.apexRank_realised
  rcases List.mem_cons.mp hr with rfl | hr
  · exact branchFortRank_realised
  rcases List.mem_cons.mp hr with rfl | hr
  · exact firstCountable_realised
  rcases List.mem_cons.mp hr with rfl | hr
  · exact NodeTree.rank_realised
  rcases List.mem_cons.mp hr with rfl | hr
  · exact walkRank_realised
  rcases List.mem_append.mp hr with hr | hr
  · exact (List.mem_append.mp hr).elim RankedCube.ranks_realised IndependentCube.ranks_realised
  exact markedRanks_realised hr

theorem core_realised (h : Realised smallDegree) {r : Rank8} (hr : r ∈ core) :
    Realised r := by
  rcases List.mem_append.mp hr with hr | hr
  · exact zfc_realised hr
  rwa [List.mem_singleton.mp hr]

/-- Exact classification under GCH when the last profile is realised. -/
theorem realised_iff (h : GCH.{0}) (h₁ : Realised smallDegree) {r : Rank8} :
    Realised r ↔ r ∈ gchCandidates := by
  constructor
  · rintro ⟨X, t, hi, hT, rfl⟩
    exact denseRank8_mem_gchCandidates X h
  · exact fun hr ↦ core_realised h₁ (core_perm.mem_iff.mpr hr)

theorem zfc_lower : 303 ≤ realisedRows.ncard := by
  rw [← zfc_length]
  exact length_le_realisedRows_ncard zfc zfc_nodup (fun _ hr ↦ zfc_realised hr)

/-- Even without GCH the last profile would give a 304th example. -/
theorem core_lower (h : Realised smallDegree) : 304 ≤ realisedRows.ncard := by
  rw [← core_length]
  exact length_le_realisedRows_ncard core core_nodup (fun _ ↦ core_realised h)

/-- If the remaining profile is impossible, the other 303 exhaust the GCH list. -/
theorem exact_of_missing (h : GCH.{0}) (hm : ¬ Realised smallDegree) :
    realisedRows.ncard = 303 := by
  have hcover (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X] :
      denseRank8 (classicEightVec X) ∈ zfc := by
    have hmemb := core_perm.mem_iff.mpr (denseRank8_mem_gchCandidates X h)
    rcases List.mem_append.mp hmemb with hr | hr
    · exact hr
    exact (hm ⟨X, inferInstance, inferInstance, inferInstance, List.mem_singleton.mp hr⟩).elim
  refine le_antisymm ?_ zfc_lower
  calc
    realisedRows.ncard ≤ ((zfc.map Rank8.row).toFinset : Set (Fin 40 → Bool)).ncard :=
      Set.ncard_le_ncard (realisedRows_subset_list zfc hcover) (Finset.finite_toSet _)
    _ = (zfc.map Rank8.row).toFinset.card := Set.ncard_coe_finset _
    _ ≤ (zfc.map Rank8.row).length := List.toFinset_card_le _
    _ = 303 := by rw [List.length_map, zfc_length]

/-- The exact GCH count reduces to one first-countable space. -/
theorem core_exact (h : GCH.{0}) : realisedRows.ncard = 304 ↔ Realised smallDegree := by
  constructor
  · intro he
    by_contra hn
    exact absurd (he.symm.trans (exact_of_missing h hn)) (by decide)
  exact fun hr ↦ le_antisymm (realisedRows_ncard_le_gch h) (core_lower hr)

assert_standard_axioms core_perm
assert_standard_axioms realised_iff
assert_standard_axioms zfc_lower
assert_standard_axioms firstCountable_realised
assert_standard_axioms smallDegree_realised
assert_standard_axioms exact_of_missing
assert_standard_axioms core_exact

end TopologyByExample.Cardinals.Coverage

end
end _Consolidated_005
