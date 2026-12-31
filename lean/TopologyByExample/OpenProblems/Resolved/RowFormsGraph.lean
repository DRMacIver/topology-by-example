/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RowForms
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Algebra.Group.Subgroup
import Mathlib.Topology.Sequences

/-!
# A graph with countable changes under CH

At each countable ordinal choose a new character on a Boolean cube. In the
product of this cube and the power of the two-element group indexed by the
countable ordinals, take the graph of all the characters and allow countably
many changes to its second component.

Under CH we can arrange to capture sequences by prescribing convergent
subsequences on countably many coordinates, then using the construction of
finite forms to preserve convergence at every later coordinate. We use
double sequences to treat a sequence of sets at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RowForms

/-- The cube of character values. -/
abbrev Y := OmegaOne → F
/-- The ambient product containing the graph. -/
abbrev P := K × Y
/-- An array of points in the ambient product. -/
abbrev Matrix := ℕ × ℕ → P
/-- A list of Boolean characters indexed by countable ordinals. -/
abbrev Family := OmegaOne → K →+ F

/-- The graph enlarged by arbitrary changes on countably many coordinates. -/
def group (χ : Family) : AddSubgroup P where
  carrier := {p | {i | p.2 i ≠ χ i p.1}.Countable}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy
    refine (Set.Countable.union hx hy).mono fun i hi ↦ ?_
    by_contra h
    have ha : x.2 i = χ i x.1 := not_ne_iff.mp fun ha ↦ h (Or.inl ha)
    have hb : y.2 i = χ i y.1 := not_ne_iff.mp fun hb ↦ h (Or.inr hb)
    exact hi (by simp [ha, hb])
  neg_mem' := by
    intro x hx
    refine Set.Countable.mono ?_ hx
    intro i hi h
    exact hi (by simp [show x.2 i = χ i x.1 from h])

/-- A countable array in the graph has a selection converging in the graph,
with row indices tending to infinity. If each row accumulates at zero, we
can insist that the limit be zero. -/
def Captures (χ : Family) : Prop :=
  ∀ a : Matrix, (∀ i, a i ∈ group χ) →
    ∃ (t : ℕ → ℕ × ℕ) (p : P), Tendsto (Prod.fst ∘ t) atTop atTop ∧ p ∈ group χ ∧
      Tendsto (a ∘ t) atTop (𝓝 p) ∧
      ((∀ n : ℕ, (0 : P) ∈ closure (range fun m ↦ a (n, m))) → p = 0)

/-- The characters are eventually zero along each row of coordinate vectors.
Different characters have disjoint supports in all sufficiently late rows.
Each list of cutoffs fails to bound the supports of some character on every row. -/
structure Rows (χ : Family) : Prop where
  zero (α : OmegaOne) (r : ℕ) : ∀ᶠ k in atTop, χ α (unit r k) = 0
  disjoint {α β : OmegaOne} (h : β < α) :
    ∀ᶠ r in atTop, ∀ k, χ α (unit r k) ≠ 0 → χ β (unit r k) = 0
  large (f : ℕ → ℕ) : ∃ α, ∀ r, ∃ k ≥ f r, χ α (unit r k) ≠ 0
  active (α : OmegaOne) (r : ℕ) : ∃ k, χ α (unit r k) ≠ 0

private theorem book (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (s : OmegaOne → Matrix) (b : OmegaOne → ℕ → ℕ),
      ∀ (a : Matrix), (∀ i, {β | (a i).2 β ≠ 0}.Countable) →
        ∀ f : ℕ → ℕ, ∃ α, s α = a ∧ b α = f ∧ ∀ i, ∀ β ≥ α, (a i).2 β = 0 := by
  classical
  let Code := OmegaOne × (ℕ × ℕ → K) × (ℕ × ℕ → ℕ → F) × (ℕ → ℕ)
  have hΩ : #OmegaOne = 𝔠 := by simp [OmegaOne, hCH]
  have hc : #(Code × OmegaOne) ≤ #OmegaOne := by
    simp [Code, K, F, hΩ, mk_prod, ZMod.card, mul_eq_self aleph0_le_continuum]
  obtain ⟨e⟩ := hc
  let d : OmegaOne → Code × OmegaOne := Function.invFun e
  have hd : Function.Surjective d := Function.invFun_surjective e.injective
  have aux (β : OmegaOne) : ∃ j : Iio β → ℕ, Function.Injective j := by
    have := (OmegaOne.countable_Iio β).to_subtype
    exact exists_injective_nat _
  choose j hj using aux
  let decode (c : Code) (i : ℕ × ℕ) : P :=
    (c.2.1 i, fun ν ↦ if h : ν < c.1 then c.2.2.1 i (j c.1 ⟨ν, h⟩) else 0)
  refine ⟨fun α ↦ decode (d α).1, fun α ↦ (d α).1.2.2.2, fun a ha f ↦ ?_⟩
  obtain ⟨β, hb⟩ := OmegaOne.bddAbove_of_countable (countable_iUnion ha)
  obtain ⟨γ, hg⟩ := exists_gt β
  let c : Code := (γ, fun i ↦ (a i).1, fun i ↦ Function.extend (j γ)
    (fun ν ↦ (a i).2 ν.val) 0, f)
  obtain ⟨η, hη⟩ := OmegaOne.bddAbove_of_countable
    ((OmegaOne.countable_Iic γ).image (Prod.snd ∘ d))
  obtain ⟨δ, hδ⟩ := exists_gt η
  obtain ⟨α, hα⟩ := hd (c, δ)
  have hγα : γ < α := lt_of_not_ge fun h ↦
    hδ.not_ge (hη ⟨α, h, congrArg Prod.snd hα⟩)
  have h0 (i : ℕ × ℕ) {ν : OmegaOne} (h : γ ≤ ν) : (a i).2 ν = 0 :=
    not_ne_iff.mp fun h' ↦ (hg.trans_le h).not_ge (hb (mem_iUnion.mpr ⟨i, h'⟩))
  refine ⟨α, ?_, congrArg (fun x : Code × OmegaOne ↦ x.1.2.2.2) hα,
    fun i _ h ↦ h0 i (hγα.le.trans h)⟩
  dsimp only
  rw [hα]
  funext i
  refine Prod.ext rfl (funext fun ν ↦ ?_)
  change (if h : ν < γ then c.2.2.1 i (j γ ⟨ν, h⟩) else 0) = (a i).2 ν
  split
  · rename_i h
    exact (hj γ).extend_apply (fun ν ↦ (a i).2 ν.val) 0 ⟨ν, h⟩
  exact (h0 i (le_of_not_gt (by assumption))).symm

private abbrev Small (α : OmegaOne) := K × (Iio α → F)

private def view {α : OmegaOne} (c : Iio α → K →+ F) (p : P) : Small α :=
  (p.1, fun β ↦ c β p.1 + p.2 β)

private def Accept {α : OmegaOne} (c : Iio α → K →+ F) (a : Matrix) (z : ℕ → K) : Prop :=
  ∃ (t : ℕ → ℕ × ℕ) (p : Small α), Tendsto (Prod.fst ∘ t) atTop atTop ∧
    Tendsto (fun n ↦ view c (a (t n))) atTop (𝓝 p) ∧
    ((∀ n : ℕ, (0 : Small α) ∈ closure (range fun m ↦ view c (a (n, m)))) → p = 0) ∧
    ∀ n, z n = (a (t n)).1 - p.1

private theorem small_selection {X : Type} [TopologicalSpace X] [CompactSpace X]
    [FirstCountableTopology X] [Zero X] (a : ℕ × ℕ → X) :
    ∃ (t : ℕ → ℕ × ℕ) (p : X), Tendsto (Prod.fst ∘ t) atTop atTop ∧
      Tendsto (a ∘ t) atTop (𝓝 p) ∧
      ((∀ n : ℕ, (0 : X) ∈ closure (range fun m ↦ a (n, m))) → p = 0) := by
  by_cases h : ∀ n : ℕ, (0 : X) ∈ closure (range fun m ↦ a (n, m))
  · obtain ⟨U, hu⟩ := (𝓝 (0 : X)).exists_antitone_basis
    have aux (n : ℕ) : ∃ m, a (n, m) ∈ U n := by
      obtain ⟨_, hm, m, rfl⟩ := mem_closure_iff_nhds.mp (h n) _ (hu.mem n)
      exact ⟨m, hm⟩
    choose g hg using aux
    exact ⟨fun n ↦ (n, g n), 0, tendsto_id, hu.tendsto hg, fun _ ↦ rfl⟩
  obtain ⟨p, _, hp⟩ := isCompact_univ.isCountablyCompact.seq_clusterPt
    (fun n ↦ a (n, 0)) (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨t, ht, hp⟩ := hp.tendsto_subseq
  exact ⟨fun n ↦ (t n, 0), p, ht.tendsto_atTop, hp, fun hn ↦ (h hn).elim⟩

private theorem choose_null {α : OmegaOne} (c : Iio α → K →+ F) (a : Matrix)
    {U : Set (ℕ → K)} (hu : U.Countable) (hU : Good U) :
    ∃ z : ℕ → K, Accept c a z ∧ Good (insert z U) ∧ Tendsto z atTop (𝓝 0) := by
  have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  obtain ⟨t, p, ht, hp, he⟩ := small_selection (view c ∘ a)
  let z (n : ℕ) := (a (t n)).1 - p.1
  have hz : Tendsto z atTop (𝓝 0) := by
    simpa only [z, view, Function.comp_apply, sub_self] using hp.fst_nhds.sub_const p.1
  obtain ⟨u, hu', hg⟩ := thin hu hU hz
  exact ⟨z ∘ u, ⟨t ∘ u, p, ht.comp hu', hp.comp hu', he, fun _ ↦ rfl⟩, hg, hz.comp hu'⟩

private abbrev Node := (K →+ F) × (ℕ → K)

private def Valid {α : OmegaOne} (s : Iio α → Node) : Prop :=
  Good (range fun i ↦ (s i).2) ∧ (∀ i, Tendsto (s i).2 atTop (𝓝 0)) ∧
    ∀ i r, ∀ᶠ k in atTop, (s i).1 (unit r k) = 0

private structure Stage {α : OmegaOne} (a : Matrix) (f : ℕ → ℕ)
    (s : Iio α → Node) (q : Node) : Prop where
  good : Good (insert q.2 (range fun i ↦ (s i).2))
  null : Tendsto q.2 atTop (𝓝 0)
  accepts : Accept (fun i ↦ (s i).1) a q.2
  kills : ∀ z ∈ insert q.2 (range fun i ↦ (s i).2), ∀ᶠ n in atTop, q.1 (z n) = 0
  zero : ∀ r, ∀ᶠ k in atTop, q.1 (unit r k) = 0
  large : ∀ r, ∃ k ≥ f r, q.1 (unit r k) ≠ 0
  disjoint : ∀ i, ∀ᶠ r in atTop, ∀ k, q.1 (unit r k) ≠ 0 → (s i).1 (unit r k) = 0

private theorem build_stage {α : OmegaOne} (a : Matrix) (f : ℕ → ℕ)
    (s : Iio α → Node) (h : Valid s) : ∃ q, Stage a f s q := by
  classical
  have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  obtain ⟨j, hj⟩ := exists_injective_nat (Iio α)
  let S (r : ℕ) := j ⁻¹' Iic r
  have hs (r : ℕ) : (S r).Finite := (finite_Iic r).preimage hj.injOn
  have aux (r : ℕ) :
      ∃ m ≥ f r, ∀ k ≥ m, ∀ i ∈ S r, (s i).1 (unit r k) = 0 := by
    have he := ((hs r).eventually_all.mpr (fun i _ ↦ h.2.2 i r))
    obtain ⟨m, hm⟩ := eventually_atTop.mp he
    exact ⟨max m (f r), le_max_right _ _, fun k hk ↦ hm k ((le_max_left _ _).trans hk)⟩
  choose g hg he using aux
  obtain ⟨z, ha, hgood, hz⟩ := choose_null (fun i ↦ (s i).1) a (countable_range _) h.1
  have hn : ∀ u ∈ insert z (range fun i ↦ (s i).2), Tendsto u atTop (𝓝 0) := by
    rintro u (rfl | ⟨i, rfl⟩)
    · exact hz
    exact h.2.1 i
  obtain ⟨χ, hχ, hr⟩ := character ((countable_range _).insert _) hgood hn g
  refine ⟨(χ, z), hgood, hz, ha, hχ, fun r ↦ (hr r).1, fun r ↦ ?_, fun i ↦ ?_⟩
  · obtain ⟨k, hk, hk', _⟩ := (hr r).2
    exact ⟨k, (hg r).trans hk, hk'⟩
  filter_upwards [eventually_ge_atTop (j i)] with r hi k hk
  obtain ⟨_, _, _, hz'⟩ := (hr r).2
  exact he r k (le_of_not_gt fun h ↦ hk (hz' k h)) i hi

private theorem recursion (a : OmegaOne → Matrix) (f : OmegaOne → ℕ → ℕ) :
    ∃ q : OmegaOne → Node, ∀ α, Stage (α := α) (a α) (f α) (fun i ↦ q i.val) (q α) := by
  classical
  obtain ⟨q, hq⟩ := select (I := OmegaOne) (E := Node)
    (fun α s p ↦ Valid s → Stage (a α) (f α) s p) (by
      intro α s
      by_cases h : Valid s
      · obtain ⟨p, hp⟩ := build_stage (a α) (f α) s h
        exact ⟨p, fun _ ↦ hp⟩
      exact ⟨0, fun hh ↦ (h hh).elim⟩)
  refine ⟨q, fun α ↦ ?_⟩
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    refine hq α ⟨?_, fun i ↦ (ih i i.property).null, fun i ↦ (ih i i.property).zero⟩
    intro r B hb hf
    by_cases h : B.Nonempty
    · choose i hi using fun z : B ↦ hb z.property
      have : Finite B := hf.to_subtype
      let _ := Fintype.ofFinite B
      obtain ⟨u, hu⟩ := h
      obtain ⟨z, _, hm⟩ := Finset.univ.exists_max_image i ⟨⟨u, hu⟩, Finset.mem_univ _⟩
      refine (ih (i z) (i z).property).good r B ?_ hf
      intro u hu
      let v : B := ⟨u, hu⟩
      have hle : i v ≤ i z := hm v (Finset.mem_univ _)
      rcases hle.eq_or_lt with he | hl
      · exact Or.inl ((hi v).symm.trans (congrArg (fun b ↦ (q b.val).2) he))
      exact Or.inr ⟨⟨(i v).val, hl⟩, hi v⟩
    exact good_empty r B (fun u hu ↦ (h ⟨u, hu⟩).elim) hf

private def proj (α : OmegaOne) (p : P) : Small α := (p.1, fun β ↦ p.2 β)

private theorem lift_selection (χ : Family) (a : Matrix) (α : OmegaOne)
    (h : ∀ i, ∀ β ≥ α, (a i).2 β = χ β (a i).1)
    {t : ℕ → ℕ × ℕ} {p : Small α}
    (ht : Tendsto (fun n ↦ proj α (a (t n))) atTop (𝓝 p))
    (he : ∀ β ≥ α, ∀ᶠ n in atTop, χ β ((a (t n)).1 - p.1) = 0) :
    ∃ y ∈ group χ, Tendsto (a ∘ t) atTop (𝓝 y) ∧ (p = 0 → y = 0) := by
  let b (β : OmegaOne) := if h : β < α then p.2 ⟨β, h⟩ else χ β p.1
  refine ⟨(p.1, b), ?_, ht.fst_nhds.prodMk_nhds (tendsto_pi_nhds.mpr ?_), ?_⟩
  · refine (OmegaOne.countable_Iio α).mono fun β hβ ↦ ?_
    exact lt_of_not_ge fun h ↦ hβ (dite_eq_right h.not_gt)
  · intro β
    by_cases hβ : β < α
    · change Tendsto (fun n ↦ (a (t n)).2 β) atTop (𝓝 (b β))
      rw [show b β = p.2 ⟨β, hβ⟩ from dite_eq_left hβ]
      exact tendsto_pi_nhds.mp ht.snd_nhds ⟨β, hβ⟩
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [he β (le_of_not_gt hβ)] with n hn
    rw [show b β = _ from dite_eq_right hβ, h _ _ (le_of_not_gt hβ)]
    rwa [map_sub, sub_eq_zero, eq_comm] at hn
  · intro hp
    subst p
    refine Prod.ext rfl (funext fun β ↦ ?_)
    change b β = 0
    simp [b]

/-- The character family required for the group construction. -/
theorem exists_family (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ χ : Family, Rows χ ∧ Captures χ := by
  obtain ⟨s, f, hb⟩ := book hCH
  obtain ⟨q, hq⟩ := recursion s f
  let χ (α : OmegaOne) := (q α).1
  refine ⟨χ, ⟨fun α ↦ (hq α).zero, fun {α β} h ↦ (hq α).disjoint ⟨β, h⟩, ?_, ?_⟩, ?_⟩
  · intro g
    obtain ⟨α, _, ha, _⟩ := hb 0 (by simp) g
    exact ⟨α, ha ▸ (hq α).large⟩
  · intro α r
    obtain ⟨k, _, hk⟩ := (hq α).large r
    exact ⟨k, hk⟩
  intro a ha
  let u (i : ℕ × ℕ) : P := ((a i).1, fun β ↦ (a i).2 β - χ β (a i).1)
  have hu (i) : {β | (u i).2 β ≠ 0}.Countable := by
    change {β | (a i).2 β - χ β (a i).1 ≠ 0}.Countable
    simp_rw [Ne, sub_eq_zero]
    exact ha i
  obtain ⟨α, hα, _, he⟩ := hb u hu 0
  obtain ⟨t, p, ht, hp, hz, hw⟩ := (hq α).accepts
  have hv (i) : view (α := α) (fun j ↦ (q j.val).1) (s α i) = proj α (a i) := by
    rw [hα]
    exact Prod.ext rfl (funext fun β ↦ add_sub_cancel _ _)
  simp_rw [hv] at hp hz
  rw [hα] at hw
  have h (i) (β) (hβ : β ≥ α) : (a i).2 β = χ β (a i).1 := sub_eq_zero.mp (he i β hβ)
  have he' (β) (hβ : β ≥ α) : ∀ᶠ n in atTop, χ β ((a (t n)).1 - p.1) = 0 := by
    have hm : (q α).2 ∈ insert (q β).2 (range fun i : Iio β ↦ (q i.val).2) := by
      rcases hβ.eq_or_lt with rfl | hlt
      · exact mem_insert _ _
      exact Or.inr ⟨⟨α, hlt⟩, rfl⟩
    filter_upwards [(hq β).kills _ hm] with n hn
    rw [hw n] at hn
    exact hn
  obtain ⟨y, hy, ht', h0⟩ := lift_selection χ a α h hp he'
  refine ⟨t, y, ht, hy, ht', fun hr ↦ h0 (hz fun n ↦ ?_)⟩
  have hproj : Continuous (proj α) :=
    continuous_fst.prodMk (continuous_pi fun i ↦ (continuous_apply i.val).comp continuous_snd)
  rw [show (0 : Small α) = proj α 0 from rfl]
  have hmem := image_closure_subset_closure_image hproj (mem_image_of_mem _ (hr n))
  rw [← range_comp] at hmem
  exact hmem

end TopologyByExample.OpenProblems.Resolved.RowForms
