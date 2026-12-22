/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.Consolidated.GeneralLayer013

/-!
# Countable partial colour assignments

A countable cover admits a disjoint open refinement by adding the colouring
by chosen cover members to each neighbourhood. Countably many refinements
of a cover separating the centres cannot give finite order everywhere:
a closing-off argument produces infinitely many centres with compatible
assignments.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.CompatibleColours

open CardinalFunctions.CountableSpread

/-- A set larger than the continuum. -/
abbrev I := Set ℝ

/-- A countable colouring of the index set. -/
abbrev Colour := I → ℕ

/-- Any assignment of countably many colourings to each index admits an
infinite countable family whose evaluations agree on all common tests. -/
theorem compatible (T : I → Set Colour) (hc : ∀ i, (T i).Countable) :
    ∃ M : Set I, M.Countable ∧ M.Infinite ∧
      ∀ i ∈ M, ∀ j ∈ M, ∀ c ∈ T i, c ∈ T j → c i = c j := by
  classical
  let p (i : I) (c : Colour) := if c ∈ T i then some (c i) else none
  let D (s : ℕ → I) := ⋃ n, T (s n)
  let V (s : ℕ → I) (v : D s → Option ℕ) :=
    {i : I | i ∉ range s ∧ ∀ c : D s, p i c.val = v c}
  let pick (s : ℕ → I) (v : D s → Option ℕ) :=
    if h : (V s v).Nonempty then h.choose else ∅
  let F (s : ℕ → I) := range (pick s)
  have hF (s) : #(F s) ≤ 𝔠 := by
    have : Countable (D s) := (countable_iUnion fun n ↦ hc (s n)).to_subtype
    apply mk_range_le.trans
    rw [mk_arrow, lift_id, lift_id]
    exact (power_le_power_right (mk_le_aleph0.trans aleph0_le_continuum)).trans
      ((power_le_power_left continuum_ne_zero mk_le_aleph0).trans_eq continuum_power_aleph0)
  obtain ⟨H, h0, hsize, hclosed⟩ :=
    exists_closed_under aleph0_le_continuum continuum_power_aleph0 F hF ∅
  obtain ⟨a, ha⟩ : ∃ a, a ∉ H := by
    by_contra! h
    have hle : #I ≤ 𝔠 := by simpa [eq_univ_of_forall h] using hsize
    exact (cantor 𝔠).not_ge (by simpa [I, mk_set, mk_real] using hle)
  let R := T a ∩ ⋃ i ∈ H, T i
  have hR : R.Countable := (hc a).mono inter_subset_left
  choose! b hb hT using fun c (hc : c ∈ R) ↦ mem_iUnion₂.mp hc.2
  let P (i : I) := i ∈ H ∧ ∀ c ∈ R, p i c = p a c
  let Q (i j : I) := i ≠ j ∧ ∀ c ∈ T i, c ∈ T j → c i = c j
  have step (A : Finset I) (hA : ∀ i ∈ A, P i) : ∃ j, P j ∧ ∀ i ∈ A, Q i j := by
    let B := insert (∅ : I) ((A : Set I) ∪ b '' R)
    have hB : B.Countable := (A.countable_toSet.union (hR.image b)).insert _
    have hsub : B ⊆ H := insert_subset h0 (union_subset
      (fun i hi ↦ (hA i hi).1) (image_subset_iff.mpr hb))
    obtain ⟨s, hs⟩ := hB.exists_eq_range (insert_nonempty _ _)
    have hin (i : I) (hi : i ∈ B) : T i ⊆ D s := by
      obtain ⟨n, rfl⟩ := hs ▸ hi
      exact subset_iUnion (fun k ↦ T (s k)) n
    have hr : R ⊆ D s := fun c h ↦
      hin _ (mem_insert_of_mem _ (Or.inr (mem_image_of_mem _ h))) (hT c h)
    let v (c : D s) := p a c.val
    have hne : (V s v).Nonempty := ⟨a, fun h ↦ ha (hsub (hs.symm ▸ h)), fun _ ↦ rfl⟩
    let j := pick s v
    have hj : j ∈ V s v := by simp only [j, pick, dite_eq_left hne]; exact hne.choose_spec
    have hjH : j ∈ H := hclosed s (fun n ↦ hsub (hs.symm ▸ mem_range_self n))
      (mem_range_self v)
    refine ⟨j, ⟨hjH, fun c h ↦ hj.2 ⟨c, hr h⟩⟩, fun i hi ↦ ?_⟩
    have hib : i ∈ B := mem_insert_of_mem _ (Or.inl hi)
    refine ⟨fun he ↦ hj.1 (he ▸ hs ▸ hib), fun c hci hcj ↦ ?_⟩
    have hja : p j c = p a c := hj.2 ⟨c, hin _ hib hci⟩
    have hca : c ∈ T a := by
      by_contra hn
      simp [p, hcj, hn] at hja
    have hij : p i c = p j c := ((hA i hi).2 _ ⟨hca, mem_iUnion₂.mpr
      ⟨_, (hA i hi).1, hci⟩⟩).trans hja.symm
    simpa [p, hci, hcj] using hij
  obtain ⟨f, _, hf⟩ := exists_seq_of_forall_finset_exists P Q step
  have hi : Function.Injective f := by
    intro m n he
    rcases lt_trichotomy m n with h | h | h
    · exact ((hf _ _ h).1 he).elim
    · exact h
    exact ((hf _ _ h).1 he.symm).elim
  refine ⟨range f, countable_range _, infinite_range_of_injective hi, ?_⟩
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ c hci hcj
  rcases lt_trichotomy i j with h | rfl | h
  · exact (hf _ _ h).2 _ hci hcj
  · rfl
  exact ((hf _ _ h).2 _ hcj hci).symm

/-- A countable support equipped with a countable partial assignment. -/
structure Assignment where
  /-- Indices at whose centres this point can appear. -/
  support : Set I
  /-- There are at most countably many such centres. -/
  small : support.Countable
  /-- A partial assignment of values to colourings. -/
  value : Colour → Option ℕ
  /-- Its domain is countable. -/
  countable : {c | value c ≠ none}.Countable

/-- The isolated assignments and the centres. -/
inductive Space
  /-- An isolated partial assignment. -/
  | dot : Assignment → Space
  /-- A centre. -/
  | centre : I → Space

open Space

instance : Nonempty Space := ⟨centre ∅⟩
instance : Nontrivial Space := ⟨centre ∅, centre univ, fun h ↦ univ_nonempty.ne_empty
  (centre.inj h).symm⟩

/-- The assignment agrees with a centre on each listed test. -/
def Good (d : Assignment) (i : I) (F : Finset Colour) : Prop :=
  ∀ c ∈ F, d.value c = some (c i)

open Classical in
instance : TopologicalSpace Space where
  IsOpen U := ∀ i, centre i ∈ U → ∃ F : Finset Colour,
    ∀ d : Assignment, i ∈ d.support → Good d i F → dot d ∈ U
  isOpen_univ := fun _ _ ↦ ⟨∅, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv := by
    intro i hi
    obtain ⟨F, hf⟩ := hu i hi.1
    obtain ⟨G, hg⟩ := hv i hi.2
    exact ⟨F ∪ G, fun d h h' ↦
      ⟨hf d h (fun c hc ↦ h' c (Finset.mem_union_left _ hc)),
        hg d h (fun c hc ↦ h' c (Finset.mem_union_right _ hc))⟩⟩
  isOpen_sUnion S hs := by
    rintro i ⟨U, hu, hi⟩
    obtain ⟨F, hf⟩ := hs U hu i hi
    exact ⟨F, fun d h h' ↦ mem_sUnion_of_mem (hf d h h') hu⟩

private def star (i : I) (F : Finset Colour) : Set Space :=
  {x | match x with
    | centre j => i = j
    | dot d => i ∈ d.support ∧ Good d i F}

private theorem open_star (i : I) (F : Finset Colour) : IsOpen (star i F) :=
  fun j hj ↦ ⟨F, fun d h h' ↦ (show i = j from hj).symm ▸
    (show dot d ∈ star j F from ⟨h, h'⟩)⟩

private theorem open_dot (d : Assignment) : IsOpen ({dot d} : Set Space) :=
  fun _ h ↦ by cases h

instance : T1Space Space where
  t1 x := by
    classical
    apply isOpen_compl_iff.mp
    intro i _
    cases x with
    | centre j => exact ⟨∅, fun _ _ _ h ↦ by cases h⟩
    | dot d =>
      have hu : ¬(Set.univ : Set Colour).Countable := by
        let f (j : ℝ) : Colour := fun i ↦ if j ∈ i then 1 else 0
        have hi : Function.Injective f := by
          intro j k he
          by_contra h
          simpa [f, Ne.symm h] using congrFun he {j}
        intro h
        exact (not_countable_univ (α := ℝ)) ((h.preimage hi).mono (subset_univ _))
      obtain ⟨c, _, hc⟩ := not_subset.mp
        (show ¬univ ⊆ {c | d.value c ≠ none} from fun hs ↦ hu (d.countable.mono hs))
      refine ⟨{c}, fun e _ h he ↦ ?_⟩
      have hed : e = d := dot.inj he
      subst e
      exact hc (show d.value c ≠ none by rw [h c (Finset.mem_singleton_self _)]; simp)

private theorem realize (T : I → Set Colour) (hc : ∀ i, (T i).Countable) :
    ∃ d : Assignment, d.support.Infinite ∧ ∀ i ∈ d.support, ∀ c ∈ T i, d.value c = some (c i) := by
  classical
  obtain ⟨M, hm, hi, he⟩ := compatible T hc
  let D := ⋃ i ∈ M, T i
  have hs : D.Countable := hm.biUnion (fun i _ ↦ hc i)
  choose! f hf hT using fun c (h : c ∈ D) ↦ mem_iUnion₂.mp h
  let v (c : Colour) := if c ∈ D then some (c (f c)) else none
  have hv : {c | v c ≠ none}.Countable := hs.mono (fun c h ↦ by
    by_contra hn
    exact h (ite_eq_right hn))
  refine ⟨⟨M, hm, v, hv⟩, hi, fun i h c h' ↦ ?_⟩
  have hd : c ∈ D := mem_iUnion₂.mpr ⟨i, h, h'⟩
  change v c = _
  rw [show v c = some (c (f c)) from ite_eq_left hd]
  exact congrArg some (he _ (hf c hd) i h c (hT c hd) h')

/-- Each centre needs one neighbourhood and every assignment has countable support. -/
theorem metaLindelof : MetaLindelofSpace Space := by
  constructor
  intro U ho hc
  choose W hw hm using Refinements.member hc
  let V (x : Space) : Set Space := match x with
    | dot d => {dot d}
    | centre i => W (centre i) ∩ star i ∅
  have hv : OpenRefinement U (range V) := by
    refine ⟨forall_mem_range.mpr ?_, eq_univ_of_forall ?_, forall_mem_range.mpr ?_⟩
    · rintro (d|i)
      · exact open_dot d
      exact (ho _ (hw _)).inter (open_star _ _)
    · intro x
      refine mem_sUnion_of_mem (show x ∈ V x from ?_) (mem_range_self _)
      cases x with
      | dot => rfl
      | centre => exact ⟨hm _, rfl⟩
    intro x
    refine ⟨_, hw x, ?_⟩
    cases x with
    | dot => exact singleton_subset_iff.mpr (hm _)
    | centre => exact inter_subset_left
  refine ⟨fun _ ↦ _, fun _ ↦ hv, fun x ↦ ?_⟩
  have hx : {y | x ∈ V y}.Countable := by
    cases x with
    | dot d =>
      refine ((d.small.image centre).insert (dot d)).mono ?_
      rintro (e|i) h
      · exact Or.inl (Eq.symm h)
      exact Or.inr (mem_image_of_mem _ h.2.1)
    | centre i =>
      refine (countable_singleton (centre i)).mono ?_
      rintro (e|j) h
      · cases h
      exact congrArg centre h.2
  refine (hx.image V).mono ?_
  rintro _ ⟨⟨y, rfl⟩, hy⟩
  exact ⟨_, hy, rfl⟩

/-- Label the chosen cover members by naturals. Requiring agreement at this
one extra colouring makes different labels disjoint. -/
theorem countablyParacompact : CountablyParacompactSpace Space := by
  classical
  constructor
  intro U hu ho hc
  have hm (x : Space) : ∃ u : U, x ∈ u.val := by
    obtain ⟨u, h, hx⟩ := Refinements.member hc x
    exact ⟨⟨u, h⟩, hx⟩
  choose W hw using hm
  let : Encodable U := hu.toEncodable
  let e : U → ℕ := Encodable.encode
  have he : Function.Injective e := Encodable.encode_injective
  let c : Colour := fun i ↦ e (W (centre i))
  let fits (d : Assignment) (u : U) := d.value c = some (e u) ∧ dot d ∈ u.val
  let pick (d : Assignment) :=
    if h : ∃ u, fits d u then h.choose else W (dot d)
  let g (x : Space) := match x with
    | centre i => W (centre i)
    | dot d => pick d
  have hg (x : Space) : x ∈ (g x).val := by
    cases x with
    | centre => exact hw _
    | dot d =>
      change dot d ∈ (pick d).val
      unfold pick
      split
      · rename_i h
        exact h.choose_spec.2
      exact hw _
  have hf (d : Assignment) (u : U) (h : fits d u) : pick d = u := by
    have hh : ∃ v, fits d v := ⟨_, h⟩
    rw [show pick d = hh.choose from dite_eq_left hh]
    exact he (Option.some.inj (hh.choose_spec.1.symm.trans h.1))
  let V (u : U) := g ⁻¹' {u}
  have hv (u) : IsOpen (V u) := by
    intro i hi
    have heq : W (centre i) = u := hi
    subst u
    obtain ⟨F, hF⟩ := ho _ (W (centre i)).property i (hw _)
    refine ⟨insert c F, fun d h h' ↦ hf _ _ ⟨h' _ (Finset.mem_insert_self _ _), ?_⟩⟩
    exact hF d h (fun t ht ↦ h' t (Finset.mem_insert_of_mem ht))
  refine ⟨range V, forall_mem_range.mpr hv, eq_univ_of_forall ?_, ?_, forall_mem_range.mpr ?_⟩
  · intro x
    exact mem_sUnion_of_mem (show x ∈ V (g x) from rfl) (mem_range_self _)
  · intro x
    refine ⟨V (g x), (hv _).mem_nhds rfl, ?_⟩
    apply (finite_singleton (⟨V (g x), mem_range_self _⟩ : range V)).subset
    rintro ⟨_, ⟨u, rfl⟩⟩ ⟨y, hy, hy'⟩
    exact Subtype.ext (congrArg V ((show g y = u from hy).symm.trans hy'))
  intro u
  refine ⟨u.val, u.property, fun x hx ↦ ?_⟩
  exact (show g x = u from hx) ▸ hg x

/-- The cover separating the centres cannot be refined to finite order
at each point in countably many steps. -/
theorem not_submetacompact : ¬SubmetacompactSpace Space := by
  intro h
  let U := {u : Set Space | IsOpen u ∧ ∀ i j, centre i ∈ u → centre j ∈ u → i = j}
  have hc : ⋃₀ U = univ := by
    apply eq_univ_of_forall
    rintro (d | i)
    · exact mem_sUnion_of_mem (mem_singleton (dot d))
        ⟨open_dot d, fun _ _ h ↦ by cases h⟩
    exact mem_sUnion_of_mem (show centre i ∈ star i ∅ from rfl)
      ⟨open_star _ _, fun _ _ hj hk ↦ (show i = _ from hj).symm.trans hk⟩
  obtain ⟨V, hv, hp⟩ := h.refineCover U (fun _ hu ↦ hu.1) hc
  choose W hw hm using fun n i ↦ Refinements.member (hv n).cover (centre i)
  choose F hf using fun n i ↦ (hv n).isOpen _ (hw n i) i (hm n i)
  let T (i : I) := ⋃ n, (F n i : Set Colour)
  obtain ⟨d, hd, he⟩ := realize T (fun i ↦
    countable_iUnion fun n ↦ (F n i).countable_toSet)
  obtain ⟨n, hn⟩ := hp (dot d)
  have hi : Function.Injective (W n) := by
    intro i j h
    obtain ⟨u, hu, hs⟩ := (hv n).refines _ (hw n i)
    exact hu.2 i j (hs (hm n i)) (hs (h.symm ▸ hm n j))
  apply hd
  exact (hn.preimage hi.injOn).subset fun i h ↦
    ⟨hw n i, hf n i d h (fun c hc ↦ he i h c (mem_iUnion.mpr ⟨n, hc⟩))⟩

end TopologyByExample.CompatibleColours
