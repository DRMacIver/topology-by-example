/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalPairs.Kernel
public import TopologyByExample.Spaces.VerticalPairs.Pins
public import TopologyByExample.Spaces.BiconnectedGroups.Example
public import Mathlib.Topology.Maps.Proper.Basic
public import TopologyByExample.Theorems.SparseTwin022

/-!
# Selecting a point in every obstruction

List the closed sets whose projections contain an interval and which
miss the reserved pairs. At each stage each earlier choice rules out at
most two candidates, one through its abscissa and one through a curve.
The marked abscissas themselves exclude only countably many candidates.
These estimates do not require the continuum to be regular.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function Cardinal TopologicalSpace

namespace TopologyByExample.VerticalPairs

/-! ## Choosing independent points of a closed plane set

A closed set missing the marked pairs and with a large projection still
has continuum many points, with no two on one vertical and no two on any
one of the distinguished graphs. Apply Mycielski's theorem to the closed
kernel with locally large projections.
-/

namespace Layout

variable (M : Layout) {F K : Set (ℝ × ℝ)}

/-- At unmarked abscissas this is the unique graph through the point, if one exists. -/
def tag (p : ℝ × ℝ) : Branch := invFun (fun t ↦ M.height t p.1) p.2

theorem tag_eq {p : ℝ × ℝ} (hp : p.1 ∉ range M.pos) {t : Branch}
    (h : p.2 = M.height t p.1) : M.tag p = t := by
  unfold tag
  rw [h]
  exact leftInverse_invFun (M.height_injective hp) _

private theorem trace_meagre (hc : IsClosed F) (hd : Disjoint F M.pins) (t : Branch) :
    IsMeagre {x : ℝ | (x, M.height t x) ∈ F} := by
  refine IsNowhereDense.isMeagre ?_
  apply (hc.preimage (continuous_id.prodMk (M.continuous t))).isNowhereDense_iff.mpr
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨n, hn⟩ := M.full _ isOpen_interior ⟨x, hx⟩
  have hm := interior_subset (hn (node t n) rfl)
  exact disjoint_left.mp hd hm (M.pin_branch t n)

private def bad (K : Set (ℝ × ℝ)) : Set (Bool → K) :=
  {u | (u true).val.1 = (u false).val.1 ∨
    ∃ t, (u true).val.2 = M.height t (u true).val.1 ∧
      (u false).val.2 = M.height t (u false).val.1}

private theorem bad_closed (K : Set (ℝ × ℝ)) : IsClosed (M.bad K) := by
  let H (b : Bool) := {q : (Bool → K) × Branch |
    (q.1 b).val.2 = M.height q.2 (q.1 b).val.1}
  have cv (b : Bool) : Continuous (fun u : Bool → K ↦ (u b).val) :=
    continuous_subtypeVal.comp (continuous_apply b)
  have ch (b : Bool) : IsClosed (H b) := isClosed_eq ((cv b).comp continuous_fst).snd
    (M.height_cont.comp (continuous_snd.prodMk ((cv b).comp continuous_fst).fst))
  have e : M.bad K = {u : Bool → K | (u true).val.1 = (u false).val.1} ∪
      Prod.fst '' (H true ∩ H false) := by
    ext u
    simp [bad, H]
  rw [e]
  exact (isClosed_eq (cv true).fst (cv false).fst).union
    (isClosedMap_fst_of_compactSpace _ ((ch true).inter (ch false)))

private theorem bad_thin (hc : IsClosed F) (hd : Disjoint F M.pins)
    (hk : K ⊆ F) (hl : Large K) : IsNowhereDense (M.bad K) := by
  rw [(M.bad_closed K).isNowhereDense_iff]
  refine eq_empty_of_forall_notMem fun u hu ↦ ?_
  obtain ⟨U, hU, hs⟩ := isOpen_pi_iff'.mp isOpen_interior u hu
  obtain ⟨p, hp, hp'⟩ := hl.avoid (hU true).1 ⟨_, (hU true).2⟩
    (meagre_countable (countable_range M.pos))
  obtain ⟨q, hq, hq'⟩ := hl.avoid (hU false).1 ⟨_, (hU false).2⟩
    ((meagre_singleton p.val.1).union (M.trace_meagre hc hd (M.tag p.val)))
  have hm : (fun b : Bool ↦ if b then p else q) ∈ univ.pi U := by
    rintro (_ | _) _
    · exact hq
    exact hp
  rcases interior_subset (hs hm) with he | ⟨t, he, he'⟩
  · exact hq' (Or.inl he.symm)
  refine hq' (Or.inr ?_)
  change (q.val.1, M.height (M.tag p.val) q.val.1) ∈ F
  rw [M.tag_eq hp' he, ← show q.val.2 = M.height t q.val.1 from he']
  exact hk q.property

theorem candidates (hc : IsClosed F) (hi : (interior (Prod.fst '' F)).Nonempty)
    (hd : Disjoint F M.pins) :
    ∃ f : Branch → ℝ × ℝ, (∀ a, f a ∈ F) ∧ Injective (fun a ↦ (f a).1) ∧
      ∀ t, {a | (f a).2 = M.height t (f a).1}.Subsingleton := by
  obtain ⟨K, hk, hkc, hne, hl⟩ := exists_kernel hc hi
  have : Nonempty K := hne.to_subtype
  have : PerfectSpace K := hl.perfect
  have : IsCompletelyMetrizableSpace K := hkc.isCompletelyMetrizableSpace
  obtain ⟨f, _, hf⟩ := BiconnectedGroups.mycielski (fun _ : Unit ↦ M.bad K)
    (fun _ ↦ M.bad_closed K) (fun _ ↦ M.bad_thin hc hd hk hl)
  have sep {a b : Branch} (h : a ≠ b) :
      (fun i : Bool ↦ f (if i then a else b)) ∉ M.bad K := by
    refine hf () (fun i : Bool ↦ if i then a else b) ?_
    intro i j
    cases i <;> cases j <;> simp [h, h.symm]
  refine ⟨fun a ↦ (f a).val, fun a ↦ hk (f a).property, ?_, ?_⟩
  · intro a b h
    exact Classical.byContradiction fun hne ↦ sep hne (Or.inl h)
  intro t a ha b hb
  exact Classical.byContradiction fun hne ↦ sep hne (Or.inr ⟨t, ha, hb⟩)

end Layout

open BernsteinRecursion

namespace Layout

variable (M : Layout)

private def listing : Index ≃ (ℕ → ℝ × ℝ) :=
  Classical.choice (Cardinal.eq.mp (by
    rw [cardinal_index]
    simp [mk_real, continuum_power_aleph0]))

private def target (a : Index) := closure (range (listing a))

private def needed (a : Index) : Prop :=
  (interior (Prod.fst '' target a)).Nonempty ∧ Disjoint (target a) M.pins

private theorem stage (a : Index) (old : ∀ b, b < a → ℝ × ℝ) :
    ∃ p : ℝ × ℝ, M.needed a → p ∈ target a ∧ p.1 ∉ range M.pos ∧
      ∀ b (hb : b < a), p.1 ≠ (old b hb).1 ∧ p.2 ≠ M.height (M.tag (old b hb)) p.1 := by
  classical
  by_cases hn : M.needed a
  swap
  · exact ⟨(0, 0), fun h ↦ (hn h).elim⟩
  obtain ⟨f, hf, hinj, hthin⟩ := M.candidates isClosed_closure hn.1 hn.2
  let X := invFun (fun i ↦ (f i).1)
  have hx (i) : X (f i).1 = i := leftInverse_invFun hinj _
  let T (t : Branch) := {i | (f i).2 = M.height t (f i).1}
  let Y (t : Branch) := if h : (T t).Nonempty then h.choose else default
  have hy (i t) (h : (f i).2 = M.height t (f i).1) : Y t = i := by
    have hne : (T t).Nonempty := ⟨i, h⟩
    rw [show Y t = hne.choose from dite_eq_left hne]
    exact hthin t hne.choose_spec h
  let B := range (fun b : Iio a ↦ X (old b b.property).1)
  let C := range (fun b : Iio a ↦ Y (M.tag (old b b.property)))
  let D := range (fun m : Mark ↦ X (M.pos m))
  have hD : #D ≤ ℵ₀ := mk_le_aleph0_iff.mpr (countable_range _).to_subtype
  have hs : #(B ∪ C ∪ D : Set Branch) < 𝔠 := (mk_union_le _ _).trans_lt
    (add_lt_of_lt aleph0_lt_continuum.le
      ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_continuum.le
        (mk_range_le.trans_lt (cardinal_initial a)) (mk_range_le.trans_lt (cardinal_initial a))))
      (hD.trans_lt aleph0_lt_continuum))
  obtain ⟨i, -, hi⟩ := exists_outside (by simp [Branch] : #(univ : Set Branch) = 𝔠) hs
  refine ⟨f i, fun _ ↦ ⟨hf i, ?_, ?_⟩⟩
  · rintro ⟨m, he⟩
    exact hi (Or.inr ⟨m, (congrArg X he).trans (hx i)⟩)
  intro b hb
  refine ⟨fun he ↦ hi (Or.inl (Or.inl ⟨⟨b, hb⟩, (congrArg X he.symm).trans (hx i)⟩)), ?_⟩
  exact fun he ↦ hi (Or.inl (Or.inr ⟨⟨b, hb⟩, hy _ _ he⟩))

private def pick : Index → ℝ × ℝ :=
  wellFounded_lt.fix fun a old ↦ (M.stage a old).choose

private theorem spec (a : Index) (h : M.needed a) :
    M.pick a ∈ target a ∧ (M.pick a).1 ∉ range M.pos ∧
      ∀ b < a, (M.pick a).1 ≠ (M.pick b).1 ∧
        (M.pick a).2 ≠ M.height (M.tag (M.pick b)) (M.pick a).1 := by
  rw [pick, WellFounded.fix_eq]
  exact (M.stage a (fun b _ ↦ M.pick b)).choose_spec h

theorem selection :
    ∃ S : Set (ℝ × ℝ), (∀ p ∈ S, p.1 ∉ range M.pos) ∧ InjOn Prod.fst S ∧
      (∀ t, {p ∈ S | p.2 = M.height t p.1}.Subsingleton) ∧
      ∀ F : Set (ℝ × ℝ), IsClosed F → (interior (Prod.fst '' F)).Nonempty →
        Disjoint F M.pins → (F ∩ S).Nonempty := by
  refine ⟨M.pick '' {a | M.needed a}, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨a, ha, rfl⟩
    exact (M.spec a ha).2.1
  · rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ he
    rcases lt_trichotomy a b with h | rfl | h
    · exact (((M.spec b hb).2.2 a h).1 he.symm).elim
    · rfl
    exact (((M.spec a ha).2.2 b h).1 he).elim
  · rintro t _ ⟨⟨a, ha, rfl⟩, he⟩ _ ⟨⟨b, hb, rfl⟩, he'⟩
    rcases lt_trichotomy a b with h | rfl | h
    · exact (((M.spec b hb).2.2 a h).2
        ((M.tag_eq (M.spec a ha).2.1 he).symm ▸ he')).elim
    · rfl
    exact (((M.spec a ha).2.2 b h).2
      ((M.tag_eq (M.spec b hb).2.1 he').symm ▸ he)).elim
  intro F hc hi hd
  have : Nonempty F := (hi.mono interior_subset).of_image.to_subtype
  obtain ⟨s, hs⟩ := exists_dense_seq F
  obtain ⟨a, ha⟩ := listing.surjective (Subtype.val ∘ s)
  have he : target a = F := by
    rw [target, ha, range_comp, hc.isClosedEmbedding_subtypeVal.closure_image_eq,
      hs.closure_range, image_univ, Subtype.range_val]
  have hn : M.needed a := by rw [needed, he]; exact ⟨hi, hd⟩
  exact ⟨M.pick a, he ▸ (M.spec a hn).1, a, hn, rfl⟩

end Layout

end TopologyByExample.VerticalPairs
