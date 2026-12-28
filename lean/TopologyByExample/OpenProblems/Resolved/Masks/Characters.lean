/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Masks.Detect
public import TopologyByExample.OpenProblems.Resolved.RowFormsGraph

/-!
# Character selection under the continuum hypothesis

At each countable ordinal consider one array and one set of positions.
Choose a null sequence from the array if each row accumulates at zero for
the previous characters. Protect all such sequences as we add characters
to detect sets of positions outside the relevant ideal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal
namespace TopologyByExample.OpenProblems.Resolved.Masks

open RowForms

/-- The two selection tasks treated by the recursion. -/
inductive Task
  | frechet
  | alphaTwo
  deriving DecidableEq

/-- The exceptional sets appropriate for a selection task. -/
def Task.rule : Task → Rule
  | .frechet => fewRows
  | .alphaTwo => boundedColumns

/-- Countable arrays of elements of the group, used for the selection requests. -/
abbrev Table := ℕ → ℕ → K

/-- The first task needs a selection only for a single repeated row. -/
def Task.admits {X : Type} (m : Task) (a : ℕ → ℕ → X) := m = .frechet → ∀ n, a n = a 0

/-- The graph of all characters over a point. -/
def liftPoint (χ : Family) (x : K) : P := (x, fun β ↦ χ β x)

/-- Limits of rows, detection of positive sets, and selection from arrays. -/
structure Solution (m : Task) (χ : Family) : Prop where
  rows : ∀ α r, ∀ᶠ k in atTop, χ α (unit r k) = 0
  detects : ∀ S : Set I, (∀ α, {i ∈ S | χ α (unit i.1 i.2) ≠ 0}.Finite) → m.rule.small S
  chooses : ∀ a : Table, m.admits a →
    (∀ n, (0 : P) ∈ closure (range (liftPoint χ ∘ a n))) →
    ∃ z : ℕ → K, (∀ n, z n ∈ range (a n)) ∧ Tendsto (liftPoint χ ∘ z) atTop (𝓝 0)

private abbrev Part (α : OmegaOne) := K × (Iio α → F)
private abbrev Node := (K →+ F) × (ℕ → K)
private abbrev before {α : OmegaOne} (s : Iio α → Node) := range fun i ↦ (s i).2

private def view {α : OmegaOne} (s : Iio α → Node) (x : K) : Part α :=
  (x, fun i ↦ (s i).1 x)

private def Pick (m : Task) (a : Table) {α : OmegaOne} (s : Iio α → Node)
    (z : ℕ → K) : Prop :=
  m.admits a → (∀ n, (0 : Part α) ∈ closure (range (view s ∘ a n))) →
    (∀ n, z n ∈ range (a n)) ∧ Tendsto (view s ∘ z) atTop (𝓝 0)

private theorem choose_seq {m : Task} (a : Table) {α : OmegaOne} (s : Iio α → Node)
    (h : Suitable m.rule (before s)) :
    ∃ z, Pick m a s z ∧ Tendsto z atTop (𝓝 0) ∧ Suitable m.rule (insert z (before s)) := by
  classical
  have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  by_cases hx : m.admits a ∧ ∀ n, (0 : Part α) ∈ closure (range (view s ∘ a n))
  swap
  · refine ⟨0, fun ha hb ↦ (hx ⟨ha, hb⟩).elim, tendsto_const_nhds, ?_⟩
    intro B hb hf p d
    apply m.rule.mono (h (B ∩ before s) inter_subset_right (hf.inter_of_left _) p d)
    rintro i ⟨x, ha, he, hi⟩
    refine ⟨x, ha, fun f hF ↦ he f ⟨hF.1, hF.2.1, fun z hz k ↦ ?_⟩, hi⟩
    rcases hb hz with h | h
    · rw [show z = 0 from h]
      exact map_zero _
    exact hF.2.2 z ⟨hz, h⟩ k
  obtain ⟨V, hv⟩ := (𝓝 (0 : Part α)).exists_antitone_basis
  have aux (n k : ℕ) : ∃ j, view s (a n j) ∈ V k := by
    obtain ⟨_, h, j, rfl⟩ := mem_closure_iff_nhds.mp (hx.2 n) _ (hv.mem k)
    exact ⟨j, h⟩
  choose j hj using aux
  let b (n k : ℕ) := a n (j (if m = .frechet then 0 else n) k)
  have hb (n k) : view s (b n k) ∈ V k := by
    by_cases h : m = .frechet
    · unfold b
      rw [ite_eq_left h, hx.1 h n]
      exact hj _ _
    unfold b
    rw [ite_eq_right h]
    exact hj _ _
  have ht (n : ℕ) : Tendsto (b n) atTop (𝓝 0) :=
    (show Tendsto (view s ∘ b n) atTop (𝓝 0) from hv.tendsto (hb n)).fst_nhds
  have st : Strategy m.rule b := by
    cases m with
    | frechet =>
      have he : b = fun _ ↦ b 0 := funext fun n ↦ by simp [b, hx.1 rfl n]
      rw [he]
      exact repeat_strategy _
    | alphaTwo => exact column_strategy ht
  obtain ⟨g, hg, hs⟩ := choose_points h (countable_range _) ht st
  have htg : Tendsto (fun n ↦ view s (b n (g n))) atTop (𝓝 0) :=
    hv.tendsto fun n ↦ hv.antitone (hg n) (hb n _)
  exact ⟨fun n ↦ b n (g n), fun _ _ ↦ ⟨fun _ ↦ ⟨_, rfl⟩, htg⟩, htg.fst_nhds, hs⟩

private structure Stage (m : Task) (a : Table) (S : Set I) {α : OmegaOne}
    (s : Iio α → Node) (q : Node) : Prop where
  picked : Pick m a s q.2
  null : Tendsto q.2 atTop (𝓝 0)
  suitable : Suitable m.rule (insert q.2 (before s))
  kills : ∀ z ∈ insert q.2 (before s), ∀ᶠ k in atTop, q.1 (z k) = 0
  rows : ∀ r, ∀ᶠ k in atTop, q.1 (unit r k) = 0
  detects : {i ∈ S | q.1 (unit i.1 i.2) ≠ 0}.Finite → m.rule.small S

private theorem recursion (m : Task) (a : OmegaOne → Table) (S : OmegaOne → Set I) :
    ∃ p : OmegaOne → Node, ∀ α,
      Stage m (a α) (S α) (α := α) (fun i ↦ p i.val) (p α) := by
  classical
  let Valid {α : OmegaOne} (s : Iio α → Node) :=
    Suitable m.rule (before s) ∧ ∀ i, Tendsto (s i).2 atTop (𝓝 0)
  have step (α : OmegaOne) (s : Iio α → Node) :
      ∃ q, Valid s → Stage m (a α) (S α) s q := by
    by_cases h : Valid s
    swap
    · exact ⟨0, fun hv ↦ (h hv).elim⟩
    have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
    obtain ⟨z, hp, hz, hs⟩ := choose_seq (a α) s h.1
    have hn : ∀ u ∈ insert z (before s), Tendsto u atTop (𝓝 0) := by
      rintro u (rfl | ⟨i, rfl⟩)
      · exact hz
      exact h.2 i
    obtain ⟨χ, he, hr, hd⟩ := detect hs ((countable_range _).insert _) hn (S α)
    exact ⟨(χ, z), fun _ ↦ ⟨hp, hz, hs, he, hr, hd⟩⟩
  obtain ⟨p, hp⟩ := select (E := Node)
    (fun α s q ↦ Valid s → Stage m (a α) (S α) s q) step
  refine ⟨p, fun α ↦ ?_⟩
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    refine hp α ⟨?_, fun i ↦ (ih i i.property).null⟩
    intro B hb hf
    by_cases h : B.Nonempty
    · choose i hi using fun z : B ↦ hb z.property
      have : Finite B := hf.to_subtype
      let _ := Fintype.ofFinite B
      obtain ⟨u, hu⟩ := h
      obtain ⟨z, _, hm⟩ := Finset.univ.exists_max_image i ⟨⟨u, hu⟩, Finset.mem_univ _⟩
      refine (ih (i z) (i z).property).suitable B ?_ hf
      intro x hx
      let v : B := ⟨x, hx⟩
      rcases (hm v (Finset.mem_univ _)).eq_or_lt with he | hl
      · exact Or.inl ((hi v).symm.trans (congrArg (fun b ↦ (p b.val).2) he))
      exact Or.inr ⟨⟨(i v).val, hl⟩, hi v⟩
    exact suitable_empty _ B (fun x hx ↦ (h ⟨x, hx⟩).elim) hf

/-- The continuum hypothesis suffices to select the characters meeting both the
convergence requirements and the prescribed restrictions on coordinate vectors. -/
theorem exists_solution (m : Task) (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ χ, Solution m χ := by
  have hc : #(Table × Set I) ≤ #OmegaOne := by
    have hΩ : #OmegaOne = 𝔠 := by simp [OmegaOne, hCH]
    simp [Table, I, K, F, hΩ, mk_prod, ZMod.card, mul_eq_self aleph0_le_continuum]
  obtain ⟨e⟩ := hc
  let b : OmegaOne → Table × Set I := Function.invFun e
  have hb : Function.Surjective b := Function.invFun_surjective e.injective
  obtain ⟨p, hp⟩ := recursion m (Prod.fst ∘ b) (Prod.snd ∘ b)
  let χ (α : OmegaOne) := (p α).1
  refine ⟨χ, fun α ↦ (hp α).rows, fun S h ↦ ?_, fun a ha h ↦ ?_⟩
  · obtain ⟨α, hα⟩ := hb (0, S)
    have hd := (hp α).detects
    simp only [Function.comp_apply, hα] at hd
    exact hd (h α)
  obtain ⟨α, hα⟩ := hb (a, ∅)
  have hsel := (hp α).picked
  simp only [Function.comp_apply, hα] at hsel
  let proj (x : P) : Part α := (x.1, fun i ↦ x.2 i)
  have hc : Continuous proj :=
    continuous_fst.prodMk (continuous_pi fun i ↦ (continuous_apply i.val).comp continuous_snd)
  obtain ⟨hr, ht⟩ := hsel ha fun n ↦ by
    have hv := image_closure_subset_closure_image hc (mem_image_of_mem _ (h n))
    rw [← range_comp] at hv
    exact hv
  refine ⟨(p α).2, hr, Tendsto.prodMk_nhds ht.fst_nhds (tendsto_pi_nhds.mpr ?_)⟩
  intro β
  rcases lt_trichotomy β α with hl | rfl | hg
  · exact tendsto_pi_nhds.mp ht.snd_nhds ⟨β, hl⟩
  · exact tendsto_const_nhds.congr' (((hp β).kills _ (mem_insert _ _)).mono fun _ h ↦ h.symm)
  exact tendsto_const_nhds.congr' (((hp β).kills _
    (Or.inr ⟨⟨α, hg⟩, rfl⟩)).mono fun _ h ↦ h.symm)

end TopologyByExample.OpenProblems.Resolved.Masks
