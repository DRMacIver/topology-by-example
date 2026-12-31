/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RowForms
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Compactness.Compact

/-!
# Finite support tests for families of Boolean characters

For a group of characters consider all positions occurring in vectors of
bounded weight killed by every character. We control this set as characters
are required to vanish at more points. Compactness of the sets of bounded
weight lets us preserve the bounds at countable limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.Masks

open RowForms

/-- Positions in the array of generators. -/
abbrev I := ℕ × ℕ

/-- Additive subgroups of the group of Boolean characters. -/
abbrev Dual := AddSubgroup (K →+ F)

/-- Small sets of positions. -/
structure Rule where
  /-- The subsets of positions belonging to the ideal. -/
  small : Set I → Prop
  mono {S T : Set I} : small T → S ⊆ T → small S
  union {S T : Set I} : small S → small T → small (S ∪ T)
  rows (p : ℕ) : small {i | i.1 < p}

theorem Rule.finite (J : Rule) {S : Set I} (h : S.Finite) : J.small S := by
  obtain ⟨p, hp⟩ := (h.image Prod.fst).bddAbove
  exact J.mono (J.rows (p + 1)) fun i hi ↦ Nat.lt_succ_of_le (hp (mem_image_of_mem _ hi))

/-- At most `d` nonzero entries. -/
def Light (d : ℕ) (x : K) := ∃ s : Finset I, s.card ≤ d ∧ ∀ i ∉ s, x i = 0

theorem Light.mono {d e : ℕ} {x : K} (h : Light d x) (he : d ≤ e) : Light e x := by
  obtain ⟨s, hs, hx⟩ := h
  exact ⟨s, hs.trans he, hx⟩

theorem Light.sub {d e : ℕ} {x y : K} (hx : Light d x) (hy : Light e y) :
    Light (d + e) (x - y) := by
  obtain ⟨s, hs, ha⟩ := hx
  obtain ⟨t, ht, hb⟩ := hy
  refine ⟨s ∪ t, (Finset.card_union_le _ _).trans (Nat.add_le_add hs ht), fun i hi ↦ ?_⟩
  rw [Pi.sub_apply, ha i (fun h ↦ hi (Finset.mem_union_left _ h)),
    hb i (fun h ↦ hi (Finset.mem_union_right _ h)), sub_zero]

theorem closed_light (d : ℕ) : IsClosed {x | Light d x} := by
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  let S := {i | x i ≠ 0}
  have bound (s : Finset I) (hs : (s : Set I) ⊆ S) : s.card ≤ d := by
    have ho : IsOpen (⋂ i ∈ s, {y : K | y i ≠ 0}) :=
      isOpen_biInter_finset fun i _ ↦ isClosed_singleton.isOpen_compl.preimage (continuous_apply i)
    obtain ⟨y, hy, t, ht, he⟩ := mem_closure_iff.mp hx _ ho
      (mem_iInter₂.mpr fun _ hi ↦ hs hi)
    exact (Finset.card_le_card fun i hi ↦ by_contra
      fun hn ↦ mem_iInter₂.mp hy i hi (he i hn)).trans ht
  have hf : S.Finite := by
    by_contra hi
    obtain ⟨s, hs, he⟩ := (show S.Infinite from hi).exists_subset_card_eq (d + 1)
    exact Nat.not_succ_le_self d (he.ge.trans (bound s hs))
  exact ⟨hf.toFinset, bound _ (by simp), fun i hi ↦
    not_ne_iff.mp fun h ↦ hi (hf.mem_toFinset.mpr h)⟩

/-- Restrict a family of characters by imposing zero values on a set. -/
def cut (L : Dual) (A : Set K) : Dual where
  carrier := {f | f ∈ L ∧ ∀ x ∈ A, f x = 0}
  zero_mem' := ⟨L.zero_mem, fun _ _ ↦ rfl⟩
  add_mem' := fun ha hb ↦ ⟨L.add_mem ha.1 hb.1,
    fun x hx ↦ by rw [AddMonoidHom.add_apply, ha.2 x hx, hb.2 x hx, zero_add]⟩
  neg_mem' := fun ha ↦ ⟨L.neg_mem ha.1, fun x hx ↦ by rw [AddMonoidHom.neg_apply, ha.2 x hx,
    neg_zero]⟩

/-- The common kernel. -/
def Silent (L : Dual) (x : K) := ∀ f ∈ L, f x = 0

/-- Positions occurring in invisible vectors of weight at most `d`. -/
def bad (L : Dual) (d : ℕ) : Set I :=
  {i | ∃ x, Light d x ∧ Silent L x ∧ x i ≠ 0}

/-- Small exceptional sets at every finite weight. -/
def Safe (J : Rule) (L : Dual) := ∀ d, J.small (bad L d)

/-- All the characters are continuous. -/
def Nice (L : Dual) := ∀ f ∈ L, Continuous f

variable {J : Rule} {L : Dual} {A : Set K} {x y : K}

theorem Nice.cut (h : Nice L) (A : Set K) : Nice (cut L A) := fun f hf ↦ h f hf.1

theorem Silent.sub (hx : Silent L x) (hy : Silent L y) : Silent L (x - y) :=
  fun f hf ↦ by rw [map_sub, hx f hf, hy f hf, sub_zero]

theorem cut_step (h : Silent (cut L (insert x A)) y) :
    Silent (cut L A) y ∨ Silent (cut L A) (y - x) := by
  classical
  by_cases hy : Silent (cut L A) y
  · exact Or.inl hy
  unfold Silent at hy
  push Not at hy
  obtain ⟨f, hf, hfy⟩ := hy
  have aux (g : K →+ F) (hg : g ∈ cut L A) (he : g x = 0) : g y = 0 :=
    h g ⟨hg.1, forall_mem_insert.mpr ⟨he, hg.2⟩⟩
  have hfx : f x ≠ 0 := fun h ↦ hfy (aux f hf h)
  refine Or.inr fun g hg ↦ ?_
  rw [map_sub, sub_eq_zero]
  by_cases hx : g x = 0
  · exact (aux g hg hx).trans hx.symm
  have one : ∀ a : F, a ≠ 0 → a = 1 := by decide
  have he := aux (g - f) ((cut L A).sub_mem hg hf) (by
    rw [AddMonoidHom.sub_apply, one _ hx, one _ hfx, sub_self])
  rw [AddMonoidHom.sub_apply, sub_eq_zero, one _ hfy] at he
  exact he.trans (one _ hx).symm

theorem Safe.restrict (h : Safe J L) (ha : A.Finite) : Safe J (cut L A) := by
  classical
  induction A, ha using Set.Finite.induction_on with
  | empty =>
    intro d
    refine J.mono (h d) ?_
    rintro i ⟨x, hx, hy, hi⟩
    exact ⟨x, hx, fun f hf ↦ hy f ⟨hf, by simp⟩, hi⟩
  | @insert x A _ _ ih =>
    intro d
    by_cases he : ∃ z, Light d z ∧ Silent (cut L A) (z - x)
    · obtain ⟨z, ⟨s, hs, hz⟩, he⟩ := he
      refine J.mono (J.union (ih (d + d)) (J.finite s.finite_toSet)) ?_
      rintro i ⟨y, hy, h, hi⟩
      refine or_iff_not_imp_right.mpr fun hn ↦ ?_
      rcases cut_step h with h | h
      · exact ⟨y, hy.mono (Nat.le_add_right _ _), h, hi⟩
      have hyz := h.sub he
      rw [sub_sub_sub_cancel_right] at hyz
      exact ⟨y - z, hy.sub ⟨s, hs, hz⟩, hyz, by rw [Pi.sub_apply, hz i hn, sub_zero]; exact hi⟩
    refine J.mono (ih d) ?_
    rintro i ⟨y, hy, h, hi⟩
    exact ⟨y, hy, (cut_step h).resolve_right fun h ↦ he ⟨y, hy, h⟩, hi⟩

private theorem classes (L : Dual) (ha : A.Finite) :
    ∃ S : Set K, S.Finite ∧ ∀ y, Silent (cut L A) y →
      ∃ z ∈ S, Silent L (y - z) ∧ Silent (cut L A) z := by
  classical
  suffices h : ∃ S : Set K, S.Finite ∧ ∀ y, Silent (cut L A) y → ∃ z ∈ S, Silent L (y - z) by
    obtain ⟨S, hs, he⟩ := h
    refine ⟨S, hs, fun y hy ↦ ?_⟩
    obtain ⟨z, hz, h⟩ := he y hy
    refine ⟨z, hz, h, fun f hf ↦ ?_⟩
    have hh := h f hf.1
    rwa [map_sub, hy f hf, sub_eq_zero, eq_comm] at hh
  induction A, ha using Set.Finite.induction_on with
  | empty =>
    exact ⟨{0}, finite_singleton _, fun y hy ↦ ⟨0, rfl, by
      rw [sub_zero]
      exact fun f hf ↦ hy f ⟨hf, by simp⟩⟩⟩
  | @insert x A _ _ ih =>
    obtain ⟨S, hs, he⟩ := ih
    refine ⟨S ∪ (fun z ↦ x + z) '' S, hs.union (hs.image _), fun y hy ↦ ?_⟩
    rcases cut_step hy with h | h
    · obtain ⟨z, hz, he⟩ := he _ h
      exact ⟨z, Or.inl hz, he⟩
    obtain ⟨z, hz, he⟩ := he _ h
    exact ⟨x + z, Or.inr ⟨z, hz, rfl⟩, by rw [← sub_sub]; exact he⟩

private theorem closed_silent (h : Nice L) : IsClosed {x | Silent L x} := by
  simp only [Silent, ofPred_forall]
  exact isClosed_iInter fun f ↦ isClosed_iInter fun hf ↦ isClosed_eq (h f hf) continuous_const

private theorem closed_mod (h : Nice L) {S : Set K} (hc : IsClosed S) (z : K) :
    IsClosed {x | ∃ y ∈ S, Silent L (y - x - z)} := by
  let B := {p : K × K | p.2 ∈ S ∧ Silent L (p.2 - p.1 - z)}
  have hb : IsClosed B := (hc.preimage continuous_snd).inter ((closed_silent h).preimage
    ((continuous_snd.sub continuous_fst).sub continuous_const))
  have he : {x | ∃ y ∈ S, Silent L (y - x - z)} = Prod.fst '' B := by
    ext x
    constructor
    · rintro ⟨y, hy, he⟩
      exact ⟨(x, y), ⟨hy, he⟩, rfl⟩
    rintro ⟨⟨_, y⟩, ⟨hy, he⟩, rfl⟩
    exact ⟨y, hy, he⟩
  rw [he]
  exact (hb.isCompact.image continuous_fst).isClosed


/-- The extra positions needed to account for a new vector. -/
def extra (L : Dual) (d : ℕ) (x : K) : Set I :=
  {i | i ∉ bad L (d + d + (d + d)) ∧
    ∃ y, Light (d + d) y ∧ Silent L (y - x) ∧ y i ≠ 0}

theorem extra_size (L : Dual) (d : ℕ) (x : K) :
    ∃ s : Finset I, s.card ≤ d + d ∧ extra L d x ⊆ s := by
  by_cases h : (extra L d x).Nonempty
  · obtain ⟨_, _, y, ⟨s, hs, hy⟩, he, _⟩ := h
    refine ⟨s, hs, ?_⟩
    rintro i ⟨hn, z, hz, h, hi⟩
    by_contra hn'
    have hv := h.sub he
    rw [sub_sub_sub_cancel_right] at hv
    exact hn ⟨_, hz.sub ⟨s, hs, hy⟩, hv, by rw [Pi.sub_apply, hy i hn', sub_zero]; exact hi⟩
  exact ⟨∅, Nat.zero_le _, fun i hi ↦ (h ⟨i, hi⟩).elim⟩

theorem extra_avoids (h : Nice L) (d : ℕ) (i : I) :
    ∀ᶠ x in 𝓝 (0 : K), i ∉ extra L d x := by
  by_cases hi : i ∈ bad L (d + d + (d + d))
  · exact Eventually.of_forall fun _ he ↦ he.1 hi
  have hc := closed_mod h ((closed_light (d + d)).inter
    ((isClosed_discrete ({0} : Set F)ᶜ).preimage (continuous_apply i))) 0
  have hm : (0 : K) ∈ {x | ∃ y ∈ {u | Light (d + d) u} ∩
      ((fun v : K ↦ v i) ⁻¹' ({0} : Set F)ᶜ), Silent L (y - x - 0)}ᶜ := by
    rintro ⟨y, ⟨hy, he⟩, hh⟩
    rw [sub_zero, sub_zero] at hh
    exact hi ⟨y, Light.mono hy (Nat.le_add_right _ _), hh, he⟩
  filter_upwards [hc.isOpen_compl.mem_nhds hm] with x hx
  rintro ⟨_, y, hy, he, hi⟩
  exact hx ⟨y, ⟨hy, hi⟩, by rwa [sub_zero]⟩

theorem grow (hl : Nice L) (ha : A.Finite) (d : ℕ) :
    ∀ᶠ x in 𝓝 (0 : K), bad (cut L (insert x A)) d ⊆
      bad (cut L A) d ∪ bad L (d + d + (d + d)) ∪ extra L d x := by
  obtain ⟨S, hs, he⟩ := classes L ha
  have aux (z : K) : ∀ᶠ x in 𝓝 (0 : K), (∃ y, Light d y ∧ Silent L (y - x - z)) →
      ∃ u, Light d u ∧ Silent L (u - z) := by
    by_cases h : ∃ u, Light d u ∧ Silent L (u - z)
    · exact Eventually.of_forall fun _ _ ↦ h
    have hc := closed_mod hl (closed_light d) z
    have hm : (0 : K) ∈ {x | ∃ y ∈ {u | Light d u}, Silent L (y - x - z)}ᶜ := by
      rintro ⟨y, hy, he⟩
      exact h ⟨y, hy, by rwa [sub_zero] at he⟩
    filter_upwards [hc.isOpen_compl.mem_nhds hm] with x hx h'
    exact (hx h').elim
  filter_upwards [hs.eventually_all.mpr fun z _ ↦ aux z] with x hx
  rintro i ⟨y, hy, hv, hi⟩
  rcases cut_step hv with h | h
  · exact Or.inl (Or.inl ⟨y, hy, h, hi⟩)
  obtain ⟨z, hz, he, hz'⟩ := he _ h
  obtain ⟨u, hu, hu'⟩ := hx z hz ⟨y, hy, he⟩
  refine or_iff_not_imp_left.mpr fun hn ↦ ⟨fun h ↦ hn (Or.inr h), y - u, hy.sub hu, ?_, ?_⟩
  · have hh := he.sub hu'
    rwa [sub_sub_sub_cancel_right, sub_right_comm] at hh
  have hz'' : Silent (cut L A) u := by
    intro f hf
    have hh := hu' f hf.1
    rwa [map_sub, hz' f hf, sub_zero] at hh
  have hui : u i = 0 := not_ne_iff.mp fun h ↦ hn (Or.inl ⟨u, hu, hz'', h⟩)
  rwa [Pi.sub_apply, hui, sub_zero]

/-- A finite set of surviving characters already protects any currently detected
position. Later points can be required to belong to their common kernel. -/
theorem protect (hl : Nice L) (d : ℕ) (i : I) :
    ∃ V ∈ 𝓝 (0 : K), ∀ S ⊆ V, i ∉ bad L d → i ∉ bad (cut L S) d := by
  classical
  by_cases h : i ∈ bad L d
  · exact ⟨univ, univ_mem, fun _ _ hn ↦ (hn h).elim⟩
  let D := {y | Light d y} ∩ ((fun v : K ↦ v i) ⁻¹' ({0} : Set F)ᶜ)
  have hd : IsCompact D := ((closed_light d).inter
    ((isClosed_discrete ({0} : Set F)ᶜ).preimage (continuous_apply i))).isCompact
  let U (f : L) := {x | f.val x ≠ 0}
  have hu (f : L) : IsOpen (U f) := isClosed_singleton.isOpen_compl.preimage (hl _ f.property)
  have hc : D ⊆ ⋃ f, U f := by
    rintro y ⟨hy, hi⟩
    by_contra hn
    exact h ⟨y, hy, fun f hf ↦ not_ne_iff.mp fun he ↦ hn (mem_iUnion.mpr ⟨⟨f, hf⟩, he⟩), hi⟩
  obtain ⟨s, hs⟩ := hd.elim_finite_subcover U hu hc
  let V := ⋂ f ∈ s, {x | f.val x = 0}
  have hv : V ∈ 𝓝 (0 : K) := by
    refine (isOpen_biInter_finset fun f _ ↦
      (isOpen_discrete ({0} : Set F)).preimage (hl _ f.property)).mem_nhds ?_
    exact mem_iInter₂.mpr fun f _ ↦ map_zero f.val
  refine ⟨V, hv, fun S hS _ ↦ ?_⟩
  rintro ⟨y, hy, he, hi⟩
  obtain ⟨f, hf, hn⟩ := mem_iUnion₂.mp (hs (show y ∈ D from ⟨hy, hi⟩))
  exact hn (he f.val ⟨f.property, fun x hx ↦ mem_iInter₂.mp (hS hx) f hf⟩)

end TopologyByExample.OpenProblems.Resolved.Masks
