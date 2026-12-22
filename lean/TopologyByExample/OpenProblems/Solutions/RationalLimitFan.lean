/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Spaces.SparseTwin005
import all TopologyByExample.Theorems.CoverGames

/-!
# A finite-dimensional σ-relatively compact space without a compact exhaustion

An almost disjoint family of sequences on the real line has tips coloured
by their rational limits. A single extra point can miss only finitely many
tips of each colour. Compact sets meet only finitely many colours, forcing
their traces on the isolated real line to be nowhere dense in its usual topology.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RationalFan

private def Converges (s : Set ℝ) (q : ℚ) : Prop :=
  ∀ U ∈ 𝓝 (q : ℝ), (s \ U).Finite

private def valid (s : Set ℝ) := s.Infinite ∧ ∃ q, Converges s q

private theorem mad :
    ∃ A : Set (Set ℝ), (∀ s ∈ A, valid s) ∧ A.Pairwise (fun s t ↦ (s ∩ t).Finite) ∧
      ∀ t, valid t → ∃ s ∈ A, (s ∩ t).Infinite :=
  exists_restricted_maximal_almostDisjoint valid fun _ h ↦ h.1

private abbrev Tip := ↥mad.choose

private def color (i : Tip) : ℚ := (mad.choose_spec.1 _ i.property).2.choose

private theorem almost {i j : Tip} (h : i ≠ j) : (i.val ∩ j.val).Finite :=
  mad.choose_spec.2.1 i.property j.property (fun he ↦ h (Subtype.ext he))

private theorem meets {S : Set ℝ} {q : ℚ} (hq : (q : ℝ) ∈ interior (closure S)) :
    ∃ i : Tip, color i = q ∧ (i.val ∩ S).Infinite := by
  have h : (q : ℝ) ∈ closure (S \ {(q : ℝ)}) := by
    apply mem_closure_iff.mpr
    intro V hv hqv
    have ht := inter_mem (hv.mem_nhds hqv) (isOpen_interior.mem_nhds hq)
    obtain ⟨z, hz, hne⟩ := Filter.nonempty_of_mem
      (inter_mem (mem_nhdsWithin_of_mem_nhds ht)
        (self_mem_nhdsWithin : {(q : ℝ)}ᶜ ∈ 𝓝[≠] (q : ℝ)))
    obtain ⟨x, ⟨hx, hn⟩, hs⟩ := mem_closure_iff.mp (interior_subset hz.2)
      _ (hv.sdiff isClosed_singleton) ⟨hz.1, hne⟩
    exact ⟨x, hx, hs, hn⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp h
  have hv : valid (range u) := by
    refine ⟨fun hf ↦ ?_, q, fun _ h ↦ Solomon.finite_range_diff_of_tendsto ht h⟩
    obtain ⟨n, hn⟩ := hf.isClosed.mem_of_tendsto ht (Eventually.of_forall (mem_range_self (f := u)))
    exact (hu n).2 hn
  obtain ⟨s, hs, hi⟩ := mad.choose_spec.2.2 _ hv
  let i : Tip := ⟨s, hs⟩
  refine ⟨i, ?_, hi.mono (inter_subset_inter_right _ (range_subset_iff.mpr fun n ↦ (hu n).1))⟩
  by_contra hn
  obtain ⟨U, V, ho, hp, ha, hb, hd⟩ := t2_separation (show (color i : ℝ) ≠ q by exact_mod_cast hn)
  have ha' : Converges s (color i) := (mad.choose_spec.1 _ hs).2.choose_spec
  apply hi
  refine ((ha' U (ho.mem_nhds ha)).union
    (Solomon.finite_range_diff_of_tendsto ht (hp.mem_nhds hb))).subset fun x hx ↦ ?_
  by_cases hx' : x ∈ U
  · exact Or.inr ⟨hx.2, fun h ↦ disjoint_left.mp hd hx' h⟩
  exact Or.inl ⟨hx.1, hx'⟩

private inductive Point
  | pt (x : ℝ)
  | tip (i : Tip)
  | apex

open Point

private def Good (U : Set Point) : Prop :=
  (∀ i, tip i ∈ U → {x ∈ i.val | pt x ∉ U}.Finite) ∧
  (apex ∈ U → (∀ q, {i | color i = q ∧ tip i ∉ U}.Finite) ∧
    ∃ F : Set Tip, F.Finite ∧ ∀ x, pt x ∉ U → ∃ i ∈ F, x ∈ i.val)

private instance : TopologicalSpace Point where
  IsOpen := Good
  isOpen_univ := by
    refine ⟨by simp, fun _ ↦ ⟨by simp, ∅, finite_empty, by simp⟩⟩
  isOpen_inter U V hu hv := by
    constructor
    · intro i h
      refine ((hu.1 i h.1).union (hv.1 i h.2)).subset ?_
      rintro x ⟨hx, hn⟩
      by_cases h' : pt x ∈ U
      · exact Or.inr ⟨hx, fun hh ↦ hn ⟨h', hh⟩⟩
      exact Or.inl ⟨hx, h'⟩
    intro h
    obtain ⟨a, F, hf, hF⟩ := hu.2 h.1
    obtain ⟨b, G, hg, hG⟩ := hv.2 h.2
    refine ⟨fun q ↦ ((a q).union (b q)).subset ?_, F ∪ G, hf.union hg, ?_⟩
    · rintro i ⟨hi, hn⟩
      by_cases h' : tip i ∈ U
      · exact Or.inr ⟨hi, fun hh ↦ hn ⟨h', hh⟩⟩
      exact Or.inl ⟨hi, h'⟩
    intro x hx
    by_cases h' : pt x ∈ U
    · obtain ⟨i, hi, hix⟩ := hG x fun h ↦ hx ⟨h', h⟩
      exact ⟨i, Or.inr hi, hix⟩
    obtain ⟨i, hi, hix⟩ := hF x h'
    exact ⟨i, Or.inl hi, hix⟩
  isOpen_sUnion S hs := by
    constructor
    · intro i h
      obtain ⟨U, hu, hi⟩ := mem_sUnion.mp h
      exact ((hs U hu).1 i hi).subset fun _ hx ↦ ⟨hx.1, fun hn ↦ hx.2 (mem_sUnion_of_mem hn hu)⟩
    intro h
    obtain ⟨U, hu, ha⟩ := mem_sUnion.mp h
    obtain ⟨a, F, hf, hF⟩ := (hs U hu).2 ha
    exact ⟨fun q ↦ (a q).subset fun _ hx ↦ ⟨hx.1, fun hn ↦ hx.2 (mem_sUnion_of_mem hn hu)⟩,
      F, hf, fun x hx ↦ hF x fun hn ↦ hx (mem_sUnion_of_mem hn hu)⟩

private def piece (i : Tip) : Set Point := insert (tip i) (pt '' i.val)

private theorem compact_piece (i : Tip) : IsCompact (piece i) := by
  classical
  apply isCompact_iff_finite_subcover.mpr
  intro _ U ho hc
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hc (mem_insert _ _))
  have hf : (piece i \ U j).Finite := by
    apply (((ho j).1 i hj).image pt).subset
    rintro _ ⟨(rfl | ⟨x, hx, rfl⟩), hn⟩
    · exact (hn hj).elim
    exact ⟨x, ⟨hx, hn⟩, rfl⟩
  obtain ⟨F, hF⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hc)
  refine ⟨insert j F, fun x hx ↦ ?_⟩
  by_cases h : x ∈ U j
  · exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_self _ _, h⟩
  obtain ⟨k, hk, hkx⟩ := mem_iUnion₂.mp (hF ⟨hx, h⟩)
  exact mem_iUnion₂.mpr ⟨k, Finset.mem_insert_of_mem hk, hkx⟩

private theorem relative : CoverGames.SigmaRelative Point := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat ℚ
  let S (n : ℕ) := insert apex (range pt ∪ tip '' {i | color i = e n})
  refine ⟨S, eq_univ_of_forall ?_, ?_⟩
  · rintro (x|i|_)
    · exact mem_iUnion.mpr ⟨0, Or.inr (Or.inl (mem_range_self x))⟩
    · obtain ⟨n, hn⟩ := he (color i)
      exact mem_iUnion.mpr ⟨n, Or.inr (Or.inr ⟨i, hn.symm, rfl⟩)⟩
    exact mem_iUnion.mpr ⟨0, Or.inl rfl⟩
  intro n U hu
  have hc (x : Point) : ∃ u ∈ U, x ∈ u := by
    obtain ⟨u, h, hx⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
    exact ⟨u, h, hx rfl⟩
  obtain ⟨u, h, ha⟩ := hc apex
  obtain ⟨b, F, hf, hF⟩ := (hu.2.1 _ h).2 ha
  have hk := (hf.isCompact_biUnion (fun i _ ↦ compact_piece i)).union
    (((b (e n)).image tip).isCompact)
  obtain ⟨G, hG⟩ := hk.elim_finite_subcover (fun v : U ↦ v.val)
    (fun v ↦ hu.2.1 _ v.property) (by
      intro x _
      obtain ⟨v, hv, hx⟩ := hc x
      exact mem_iUnion.mpr ⟨⟨v, hv⟩, hx⟩)
  refine ⟨insert u (Subtype.val '' (G : Set U)), insert_subset h
    (image_subset_iff.mpr fun v _ ↦ v.property), (G.finite_toSet.image _).insert _, ?_⟩
  intro x hx
  by_cases hx' : x ∈ u
  · exact mem_sUnion.mpr ⟨_, Or.inl rfl, hx'⟩
  have hmem : x ∈ (⋃ i ∈ F, piece i) ∪ tip '' {i | color i = e n ∧ tip i ∉ u} := by
    rcases hx with rfl | (⟨r, rfl⟩ | ⟨i, hi, rfl⟩)
    · exact (hx' ha).elim
    · obtain ⟨i, hi, hr⟩ := hF r hx'
      exact Or.inl (mem_iUnion₂.mpr ⟨i, hi, Or.inr ⟨_, hr, rfl⟩⟩)
    exact Or.inr ⟨i, ⟨hi, hx'⟩, rfl⟩
  obtain ⟨v, hv, hvx⟩ := mem_iUnion₂.mp (hG hmem)
  exact mem_sUnion.mpr ⟨v.val, Or.inr (mem_image_of_mem _ hv), hvx⟩

private theorem missing_tip {K : Set Point} (hk : IsCompact K) {i : Tip}
    (hi : tip i ∉ K) : (i.val ∩ pt ⁻¹' K).Finite := by
  let U : Set Point := (piece i)ᶜ
  have ho : IsOpen U := by
    constructor
    · intro j hj
      have hn : j ≠ i := by rintro rfl; exact hj (mem_insert _ _)
      apply (almost hn).subset
      simp [U, piece]
    intro _
    refine ⟨fun q ↦ (finite_singleton i).subset ?_, {i}, finite_singleton _, ?_⟩
    · rintro j ⟨_, hj⟩
      simpa [U, piece] using hj
    intro x hx
    exact ⟨i, rfl, by simpa [U, piece] using hx⟩
  let V (r : ℝ) : Set Point := U ∪ {pt r}
  have hv (r) : IsOpen (V r) := ho.union (show IsOpen {pt r} from
    ⟨by simp, by simp⟩)
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover V hv (by
    intro y hy
    by_cases hm : y ∈ U
    · exact mem_iUnion.mpr ⟨0, Or.inl hm⟩
    have he : y ∈ piece i := not_not.mp hm
    rcases he with rfl | ⟨r, _, rfl⟩
    · exact (hi hy).elim
    exact mem_iUnion.mpr ⟨r, Or.inr rfl⟩)
  apply F.finite_toSet.subset
  intro x hx
  obtain ⟨r, hr, hx'⟩ := mem_iUnion₂.mp (hF hx.2)
  have he := pt.inj (hx'.resolve_left (fun hn ↦ hn (Or.inr ⟨_, hx.1, rfl⟩)))
  exact he.symm ▸ hr

private theorem few_colors {K : Set Point} (hk : IsCompact K) :
    (color '' (tip ⁻¹' K)).Finite := by
  classical
  let D := color '' (tip ⁻¹' K)
  choose f hf he using fun q : D ↦ q.property
  let U := (tip '' range f)ᶜ
  have ho : IsOpen U := by
    constructor
    · intro i _
      simp [U]
    intro _
    refine ⟨fun q ↦ ?_, ∅, finite_empty, by simp [U]⟩
    apply Set.Subsingleton.finite
    rintro i ⟨h, hi⟩ j ⟨h', hj⟩
    obtain ⟨a, ha⟩ : i ∈ range f := by simpa [U] using hi
    obtain ⟨b, hb⟩ : j ∈ range f := by simpa [U] using hj
    subst i j
    have hab : a = b := Subtype.ext ((he a).symm.trans (h.trans (h'.symm.trans (he b))))
    rw [hab]
  let W (q : ℚ) : Set Point := U ∪ range pt ∪ tip '' {i | color i = q}
  have hw (q) : IsOpen (W q) := by
    unfold W
    rw [union_assoc]
    exact ho.union (show IsOpen (range pt ∪ tip '' {i | color i = q}) from
      ⟨by simp, by simp⟩)
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover W hw (by
    rintro (x|i|_) _
    · exact mem_iUnion.mpr ⟨0, Or.inl (Or.inr (mem_range_self x))⟩
    · exact mem_iUnion.mpr ⟨color i, Or.inr ⟨i, rfl, rfl⟩⟩
    exact mem_iUnion.mpr ⟨0, by simp [U, W]⟩)
  apply s.finite_toSet.subset
  intro q hq
  let a : D := ⟨q, hq⟩
  obtain ⟨r, hr, hr'⟩ := mem_iUnion₂.mp (hs (hf a))
  have eq : color (f a) = r := by
    have hm : tip (f a) ∉ U := fun h ↦ h (mem_image_of_mem _ (mem_range_self a))
    simpa [W, hm] using hr'
  have eq' : q = r := (he a).symm.trans eq
  exact eq'.symm ▸ hr

private theorem no_exhaustion : ¬ SigmaCompactSpace Point := by
  rintro ⟨⟨K, hk, hu⟩⟩
  have he : ⋃ n, closure (pt ⁻¹' K n) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp (show pt x ∈ ⋃ n, K n by rw [hu]; trivial)
    exact mem_iUnion.mpr ⟨n, subset_closure hn⟩
  obtain ⟨n, x, hx⟩ := nonempty_interior_of_iUnion_of_closed (fun _ ↦ isClosed_closure) he
  let D := color '' (tip ⁻¹' K n)
  have hd : D.Finite := few_colors (hk n)
  have hn : (interior (closure (pt ⁻¹' K n)) \ ((↑) : ℚ → ℝ) '' D).Nonempty :=
    ((infinite_of_mem_nhds x (isOpen_interior.mem_nhds hx)).sdiff (hd.image _)).nonempty
  obtain ⟨_, ⟨hm, hmiss⟩, q, rfl⟩ := Rat.denseRange_cast.inter_open_nonempty _
    (isOpen_interior.sdiff (hd.image _).isClosed) hn
  obtain ⟨i, hi, hs⟩ := meets hm
  have ht : tip i ∉ K n := fun h ↦ hmiss ⟨q, ⟨i, h, hi⟩, rfl⟩
  exact hs (missing_tip (hk n) ht)

private theorem dimension : DimAtMostOneSpace Point := by
  classical
  constructor
  intro m U ho hu
  choose g hg using fun x ↦ mem_iUnion.mp (show x ∈ ⋃ i, U i by rw [hu]; trivial)
  let a := g apex
  let T := {i | tip i ∉ U a}
  have hc : T.Countable := by
    have hf := ((ho a).2 (hg apex)).1
    apply (countable_iUnion fun q ↦ (hf q).countable).mono
    intro i hi
    exact mem_iUnion.mpr ⟨color i, rfl, hi⟩
  obtain ⟨e, hinj⟩ := hc.to_subtype.exists_injective_nat
  let J (i : T) : Set T := {j | e j < e i}
  have hj (i) : (J i).Finite := (finite_lt_nat (e i)).preimage hinj.injOn
  let B (i : T) : Set Point := insert (tip i.val)
    (pt '' {x ∈ i.val.val | ∀ j ∈ J i, x ∉ j.val.val})
  have hb (i) : IsOpen (B i) := by
    constructor
    · intro k hk
      have he : k = i.val := by simpa [B] using hk
      subst k
      apply ((hj i).biUnion (fun j hj' ↦ almost (i := i.val) (j := j.val)
        (fun he' ↦ (ne_of_lt (show e j < e i from hj'))
          (congrArg e (Subtype.ext he'.symm))))).subset
      rintro x ⟨hx, hn⟩
      by_contra hh
      exact hn (Or.inr ⟨x, ⟨hx, fun j hj' h ↦ hh (mem_iUnion₂.mpr ⟨j, hj', hx, h⟩)⟩, rfl⟩)
    simp [B]
  have hd {i j : T} {x} (hi : x ∈ B i) (hj' : x ∈ B j) : i = j := by
    cases x with
    | apex => simp [B] at hi
    | tip k =>
      have hk : k = i.val := by simpa [B] using hi
      have hk' : k = j.val := by simpa [B] using hj'
      exact Subtype.ext (hk.symm.trans hk')
    | pt x =>
      have hi' : x ∈ i.val.val ∧ ∀ k ∈ J i, x ∉ k.val.val := by simpa [B] using hi
      have hj'' : x ∈ j.val.val ∧ ∀ k ∈ J j, x ∉ k.val.val := by simpa [B] using hj'
      exact hinj (le_antisymm (le_of_not_gt fun h ↦ hi'.2 j h hj''.1)
        (le_of_not_gt fun h ↦ hj''.2 i h hi'.1))
  let V (r : Fin m) := U r ∩ ⋃ i : T, ⋃ (_ : g (tip i.val) = r), B i
  let R (r : Fin m) := {x | x ∈ range pt ∧ x ∉ ⋃ j, V j ∧ g x = r}
  let A (r : Fin m) := if r = a then U a else ∅
  have hv (r) : IsOpen (V r) :=
    (ho r).inter (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hb i)
  have hr (r) : IsOpen (R r) := by
    constructor
    · intro i hi
      obtain ⟨_, h⟩ := hi.1
      contradiction
    intro h
    obtain ⟨_, he⟩ := h.1
    contradiction
  have ha (r) : IsOpen (A r) := by
    unfold A
    split
    · exact ho _
    · exact isOpen_empty
  refine ⟨fun r ↦ A r ∪ (V r ∪ R r), fun r ↦ (ha r).union ((hv r).union (hr r)), ?_, ?_, ?_⟩
  · intro r
    apply union_subset
    · unfold A
      split
      · subst r; exact subset_rfl
      exact empty_subset _
    exact union_subset inter_subset_left fun x hx ↦ hx.2.2 ▸ hg x
  · refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    by_cases h : x ∈ U a
    · exact ⟨a, Or.inl (by simpa [A] using h)⟩
    cases x with
    | apex => exact (h (hg apex)).elim
    | tip i =>
      exact ⟨_, Or.inr (Or.inl ⟨hg (tip i),
        mem_iUnion₂.mpr ⟨⟨i, h⟩, rfl, Or.inl rfl⟩⟩)⟩
    | pt x =>
      by_cases hm : pt x ∈ ⋃ j, V j
      · obtain ⟨j, hj'⟩ := mem_iUnion.mp hm
        exact ⟨j, Or.inr (Or.inl hj')⟩
      exact ⟨_, Or.inr (Or.inr ⟨mem_range_self _, hm, rfl⟩)⟩
  intro x
  change ({r | x ∈ A r} ∪ {r | x ∈ V r ∪ R r}).ncard ≤ 1 + 1
  apply (ncard_union_le _ _).trans
  apply Nat.add_le_add <;> apply ncard_le_one_iff_subsingleton.mpr
  · apply (show ({a} : Set (Fin m)).Subsingleton from subsingleton_singleton).anti
    intro i hi
    by_contra hn
    have h' : i ≠ a := hn
    simpa [A, h'] using (show x ∈ A i from hi)
  rintro r (h|h) s (k|k)
  · obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp h.2
    obtain ⟨j, hj', hn⟩ := mem_iUnion₂.mp k.2
    obtain rfl := hd hm hn
    exact hi.symm.trans hj'
  · exact (k.2.1 (mem_iUnion.mpr ⟨_, h⟩)).elim
  · exact (h.2.1 (mem_iUnion.mpr ⟨_, k⟩)).elim
  exact h.2.2.symm.trans k.2.2

/-- TBE-OP-11369. A cover of order at most two suffices in this example. -/
public theorem rationalFan_11369 : OpenProblems.FrontierMined.RankedTriple0527 :=
  ⟨Point, inferInstance, ⟨1, dimension.out⟩, no_exhaustion, relative⟩

end TopologyByExample.RationalFan
